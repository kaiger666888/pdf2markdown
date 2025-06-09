• Clarification of / refinement of sequence

• Clarification of / refinement of Timesync message transmission and debouncing

• Incorporation of validation findings for "Secured Time Synchronization"

• Support for "Secured Time Synchronization" added

reception delay

validation

tionHandleId and

5

1 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• Support for rate corrected Sync

• CAN HW timestamping added

• Minor content changes, clarifications

• Hysteresis added for sequence counter

• Time Validation updated for gateways

• Time out handling of Synchronized and Offset Time messages corrected

• Post build variant value corrected for CanTSynGlobalTimeMasterConfirma-

CanTSynGlobalTimeSlaveHandleId

Synchronization over CAN

counter validation

behavior

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 674

• Clarification regarding messages with

• Clarification regarding cyclic operation

• Clarification regarding transmission and

• Changed Document Status from Final to

• Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

• Time Validation (draft)

stuck sequence counter

reception of User Bytes

published

added

entry after timebase startup

• Additional minor corrections /

details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Offset message formats changed

• Extended Offset message formats

• Immediate Time Synchronization

• CanTSyn\_SetTransmissionMode

• Minor corrections / clarifications /

• Various enhancements and corrections

message transmission

changed to return "void"

editorial changes

• Initial Release

2 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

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

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-17-0) 18

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Module Handling](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Interrupt Handling](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Initialization](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.3 Error Handling](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Message Format](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1 SYNC and FUP Message](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.3.2 Offset Messages](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.2.1 Normal Offset Messages](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.3.2.2 Extended Offset messages](#page-25-0) . . . . . . . . . . . . . . 26

[7.4 Acting as Time Master](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.1 SYNC and FUP message processing](#page-30-0) . . . . . . . . . . . . . 31 [7.4.2 OFS message processing](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [7.4.3 Transmission mode](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4.4 Debouncing of Timesync message transmission](#page-34-1) . . . . . . . 35 [7.4.4.1 Debouncing per PDU](#page-34-2) . . . . . . . . . . . . . . . . . . 35 [7.4.4.2 Debouncing across multiple domains and busses](#page-36-0) . . 37 [7.4.5 Immediate Time Synchronization](#page-37-0) . . . . . . . . . . . . . . . . 38

[7.4.6 Calculation and Assembling of Time Synchronization Mes-](#page-39-0)

4 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[sages](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[7.4.6.1 Global Time Calculation](#page-39-1) . . . . . . . . . . . . . . . . 40 [7.4.6.2 OVS Calculation](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [7.4.6.3 SGW Calculation](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [7.4.6.4 Sequence Counter Calculation](#page-43-1) . . . . . . . . . . . . 44 [7.4.6.5 CRC Calculation](#page-43-2) . . . . . . . . . . . . . . . . . . . . 44

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.4.6.6 ICV Generation](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [7.4.6.7 Message Assembling](#page-46-0) . . . . . . . . . . . . . . . . . . 47

[sages](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54

[7.5.3.1 Global Time Calculation](#page-53-1) . . . . . . . . . . . . . . . . 54 [7.5.3.2 OVS Consideration](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [7.5.3.3 SGW Calculation](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [7.5.3.4 Sequence Counter Validation](#page-57-2) . . . . . . . . . . . . . 58 [7.5.3.5 CRC Validation](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [7.5.3.6 ICV Verification](#page-62-1) . . . . . . . . . . . . . . . . . . . . . 63 [7.5.3.7 Message Disassembling](#page-65-0) . . . . . . . . . . . . . . . . 66

[7.5 Acting as Time Slave](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.5.1 SYNC and FUP message processing](#page-47-1) . . . . . . . . . . . . . 48 [7.5.2 OFS and OFNS message processing](#page-50-0) . . . . . . . . . . . . . 51 [7.5.2.1 CRC Validation of OFS messages](#page-50-1) . . . . . . . . . . 51 [7.5.2.2 CRC Validation of OFNS messages](#page-50-2) . . . . . . . . . 51 [7.5.2.3 ICV Verification of Extended OFS Messages](#page-51-0) . . . . 52 [7.5.2.4 General](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53

[7.5.3 Validation and Disassembling of Time Synchronization Mes-](#page-53-0)

[7.6 Time Recording](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.6.1 Global Time Precision Measurement](#page-66-1) . . . . . . . . . . . . . . 67 [7.6.2 Time Validation](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.7 Security Events](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.8 Error Classification](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.8.1 Development Errors](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.8.2 Runtime Errors](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.8.3 Transient Faults](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.8.4 Production Errors](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.8.5 Extended Production Errors](#page-70-3) . . . . . . . . . . . . . . . . . . . 71

[8 API specification](#page-71-0) 72

5 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[8.1 Imported types](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2 Type definitions](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.1 CanTSyn\\_ConfigType](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . 72 [8.2.2 CanTSyn\\_TransmissionModeType](#page-72-0) . . . . . . . . . . . . . . . 73 [8.3 Function definitions](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.1 CanTSyn\\_Init](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.2 CanTSyn\\_GetVersionInfo](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.3.3 CanTSyn\\_SetTransmissionMode](#page-73-1) . . . . . . . . . . . . . . . . 74 [8.4 Callback notifications](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.4.1 CanTSyn\\_RxIndication](#page-74-1) . . . . . . . . . . . . . . . . . . . . . 75 [8.4.2 CanTSyn\\_TxConfirmation](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [8.4.3 CanTSyn\\_IcvGenerationIndication](#page-76-0) . . . . . . . . . . . . . . . 77 [8.4.4 CanTSyn\\_IcvVerificationIndication](#page-77-0) . . . . . . . . . . . . . . . 78 [8.5 Scheduled functions](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.5.1 CanTSyn\\_MainFunction](#page-78-0) . . . . . . . . . . . . . . . . . . . . . 79 [8.6 Expected interfaces](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79

[8.6.1 Mandatory interfaces](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . 79 [8.6.2 Optional interfaces](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . . 79

[9 Sequence diagrams](#page-81-0) 82

[10 Configuration specification](#page-87-0) 88

[A Not applicable requirements](#page-127-0) 128

[B Change history of AUTOSAR traceable items](#page-128-0) 129

6 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[lease R23-11](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [B.1.1 Added Specification Items in R23-11](#page-128-2) . . . . . . . . . . . . . . 129 [B.1.2 Changed Specification Items in R23-11](#page-128-3) . . . . . . . . . . . . 129 [B.1.3 Deleted Specification Items in R23-11](#page-129-0) . . . . . . . . . . . . . 130 [B.1.4 Added Constraints in R23-11](#page-129-1) . . . . . . . . . . . . . . . . . . 130 [B.1.5 Changed Constraints in R23-11](#page-129-2) . . . . . . . . . . . . . . . . 130 [B.1.6 Deleted Constraints in R23-11](#page-129-3) . . . . . . . . . . . . . . . . . 130

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-128-1)

[10.1 How to read this chapter](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2 Containers and configuration parameters](#page-87-2) . . . . . . . . . . . . . . . . . 88 [10.2.1 Variants](#page-87-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.2 CanTSyn](#page-87-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.3 CanTSynGeneral](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.4 CanTSynSecurityEventRefs](#page-92-0) . . . . . . . . . . . . . . . . . . 93 [10.2.5 CanTSynGlobalTimeDomain](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [10.2.6 CanTSynGlobalTimeSyncDataIDList](#page-97-0) . . . . . . . . . . . . . . 98 [10.2.7 CanTSynGlobalTimeSyncDataIDListElement](#page-99-0) . . . . . . . . . 100 [10.2.8 CanTSynGlobalTimeFupDataIDList](#page-100-0) . . . . . . . . . . . . . . 101 [10.2.9 CanTSynGlobalTimeFupDataIDListElement](#page-101-0) . . . . . . . . . 102 [10.2.10 CanTSynGlobalTimeOfsDataIDList](#page-102-0) . . . . . . . . . . . . . . 103 [10.2.11 CanTSynGlobalTimeOfsDataIDListElement](#page-103-0) . . . . . . . . . . 104 [10.2.12 CanTSynGlobalTimeOfnsDataIDList](#page-104-0) . . . . . . . . . . . . . . 105 [10.2.13 CanTSynGlobalTimeOfnsDataIDListElement](#page-105-0) . . . . . . . . . 106 [10.2.14 CanTSynGlobalTimeMaster](#page-106-0) . . . . . . . . . . . . . . . . . . 107 [10.2.15 CanTSynGlobalTimeMasterPdu](#page-111-0) . . . . . . . . . . . . . . . . 112 [10.2.16 CanTSynGlobalTimeTxIcvGeneration](#page-112-0) . . . . . . . . . . . . . 113 [10.2.17 CanTSynGlobalTimeSlave](#page-117-0) . . . . . . . . . . . . . . . . . . . 118 [10.2.18 CanTSynGlobalTimeSlavePdu](#page-121-0) . . . . . . . . . . . . . . . . . 122 [10.2.19 CanTSynGlobalTimeRxIcvVerification](#page-121-1) . . . . . . . . . . . . . 122 [10.3 Constraints](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.4 Published Information](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 127

[9.1 Enable Egress Timestamping](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . 82 [9.2 CAN Time Synchronization \(Time Master\)](#page-82-0) . . . . . . . . . . . . . . . . 83 [9.3 CAN Time Synchronization \(Time Slave\)](#page-84-0) . . . . . . . . . . . . . . . . . 85 [9.4 CAN Secure Time Synchronization \(Time Master, Time Slave\)](#page-86-0) . . . . . 87

<span id="page-6-0"></span>**1 Introduction and functional overview**

CAN specific effects like arbitration and BSW specific delays.

The concept proposes a two-step mechanism:

when the message was actually received.

takes a timestamp.

ing side.

The [CanTSyn](#page-8-1) module handles the distribution of time information over CAN buses.

Just transmitting the time information from the master to the slaves in a broadcast CAN message has the disadvantage that the time value becomes inaccurate due to

• In a first broadcast message (the so-called SYNC message), the second portion of the time information (t0r) is transmitted. The transmitting ECU, i.e. the Time Master, uses CAN low-level mechanisms like the "CAN transmit confirmation" to detect the point in time (t1r) when the message was actually transmitted, i.e. it

A receiving ECU, i.e. the Time Slave, receives the message and uses CAN lowlevel mechanisms like the "CAN receive indication" to detect the point in time (t2r)

• In a second broadcast message (the so-called Follow-Up (FUP) message), the Time Master transmits the offset between the time information transmitted in the previous SYNC message and the actual detected transmission time. No timestamp is taken for the FUP message, neither on the transmitting nor on the receiv-

• The Time Slave can now combine the information within the SYNC and within the FUP message and with its previously taken timestamp for the received SYNC message and determine the transmitted time information in a more precise way

<span id="page-6-1"></span>**Figure 1.1: CAN Time Synchronization Mechanism**

7 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

by just receiving one message and omitting timestamps.

[Figure](#page-6-1) [1.1](#page-6-1) shows the CAN Time Synchronization mechanism.

In addition, the [CanTSyn](#page-8-1) module supports the distribution of time information over CAN buses with security. The figure below shows the time provider modules interface with

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

8 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the security modules in the AUTOSAR Layered Architecture.

**Architecture**

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation Description**

GTM Global Time Master

<span id="page-8-4"></span>BswM BSW Mode Manager module

<span id="page-8-7"></span><span id="page-8-5"></span>CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

<span id="page-8-6"></span>Det Default Error Tracer module

<span id="page-8-17"></span><span id="page-8-16"></span><span id="page-8-15"></span><span id="page-8-9"></span>FVM Freshness Value Manager ICV Integrity Check Value

MAC Message Authentication Code OFNS message Offset adjustment message OFS message Offset Synchronization message

<span id="page-8-14"></span><span id="page-8-12"></span><span id="page-8-2"></span>StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

Timesync Time Synchronization

<span id="page-8-13"></span><span id="page-8-8"></span>OVS Overflow Seconds value (field in FUP message) SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

9 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-8-10"></span><span id="page-8-3"></span>DLC Data Length Code DoS Denial of Service CanIf CAN interface module FUP message Follow-Up message FV Freshness Value

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-8-1"></span>CanTSyn Time Synchronization over CAN module

<span id="page-8-11"></span>CAN FD Controller Area Network (CAN) - Flexible Data Rate

Debounce Time Minimum gap between two TX messages with the same PDU

sary [\[2\]](#page-9-4).

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-9-3). For general terms and abbreviations refer to the AUTOSAR Glos-

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CRCLibrary

<span id="page-9-9"></span>[7] Specification of Crypto Service Manager

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-9-7"></span>[5] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-9-10"></span>[8] Specification of Intrusion Detection System Manager

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

sidered additionally and as required specification for [CanTSyn](#page-8-1).

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-9-5) SWS BSW

Thus, the General Specification on Basic Software (SWS BSW General) shall be con-

10 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-8"></span>[6] Specification of CRC Routines

<span id="page-9-2"></span>**3.2 Related specification**

General], which is also valid for [CanTSyn](#page-8-1).

<span id="page-9-4"></span>[2] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

CAN busses, due to below reasons.

CanFD channels.

system the ECUs are connected to.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

reference clock with a worst-case accuracy of 2µs.

1. The Time Base in the SYNC and OFS messages is limited to 32 bit, wherefore

2. Time Masters, Time Gateways and Time Slaves shall work with a Time Base

3. The authentication protection mechanism of the time is not supported on classic

leave the security vulnerabilities (e.g., cryptographic attacks, DoS).

Automotive systems requiring a common Time Base for ECUs regardless of which bus

11 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• The authentication protection mechanism is complex to achieve on classic CAN busses due to payload limitation and any solution incorporated will

• Today's ECUs in vehicle E/E architecture supports both classic CAN and

the maximum supported time value is 4294967295 seconds (2<sup>32</sup>-1).

<span id="page-10-1"></span>**4.1 Limitations**

CanTSyn\_GetVersionInfo

«derived\_generic\_interface» CanTSyn\_RxIndication

«derived\_generic\_interface» CanTSyn\_TxConfirmation

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«optional»

«optional»

«optional»

CanTSyn\_Init

CanTSyn\_SetTransmissionMode

CanTSyn\_Types

CanTSyn\_MainFunction

StbM\_CanSetSlaveTimingData

StbM\_CanSetMasterTimingData

CanIf\_EnableEgressTimeStamp

CanIf\_GetCurrentTime

CanIf\_GetEgressTimeStamp

CanIf\_GetIngressTimeStamp

«optional»

«optional»

«optional»

«optional»

«optional»

Csm\_SignatureGenerate

IdsM\_SetSecurityEventWithContextData

<span id="page-11-0"></span>**5 Dependencies to other modules**

StbM\_GetOffset

StbM\_GetTimeBaseUpdateCounter

StbM\_BusSetGlobalTime

StbM\_GetTimeBaseStatus

StbM\_GetCurrentVirtualLocalTime

Crc\_CalculateCRC8H2F

StbM\_GetCurrentTime

Det\_ReportError

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«mandatory»

«derived\_generic\_interface» CanIf\_Transmit

Det\_ReportRuntimeError

StbM\_GetTxFreshness

StbM\_GetTxFreshnessTruncData

StbM\_GetRxFreshness

Csm\_SignatureVerify

Csm\_MacVerify

The Time Synchronization over CAN ([CanTSyn](#page-8-1)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-8-2)), the CAN Interface ([CanIf](#page-8-3)), the BSW Mode Manager ([BswM](#page-8-4)), the Crypto Service Manager ([CSM](#page-8-5)) and the Default Error Tracer ([Det](#page-8-6)).

> «module» CanTSyn

StbM\_SPduTxConfirmation Csm\_MacGenerate

**Figure 5.1: Module dependencies of the [CanTSyn](#page-8-1) module**

12 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• StbM -

[Mode](#page-73-2))

• CSM -

<span id="page-12-0"></span>**5.1 File structure**

[\[3\]](#page-9-5).

[\[3\]](#page-9-5).

<span id="page-12-1"></span>**5.1.1 Code file structure**

<span id="page-12-2"></span>**5.1.2 Header file structure**

**–** Get and set the current time value

• CanIf - Receiving and transmitting messages

• DET - Reporting of development errors

**–** Generation of ICV for Time Master

**–** Verification of ICV for Time Slave

• IdsM - Reporting of security events

• BswM - Coordination of network access (via [CanTSyn\\_SetTransmission-](#page-73-2)

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

13 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**–** Get FV from FVM

[\[SWS\\_CanTSyn\\_00205\]](#page-69-2)

[\[SWS\\_CanTSyn\\_00003\]](#page-18-3)

[\[SWS\\_CanTSyn\\_00003\]](#page-18-3)

[\[SWS\\_CanTSyn\\_00137\]](#page-66-3) [\[SWS\\_CanTSyn\\_00138\]](#page-66-4) [\[SWS\\_CanTSyn\\_00139\]](#page-67-0) [\[SWS\\_CanTSyn\\_00140\]](#page-67-1) [\[SWS\\_CanTSyn\\_00141\]](#page-67-2) [\[SWS\\_CanTSyn\\_00142\]](#page-68-3)

[\[SWS\\_CanTSyn\\_00025\]](#page-30-1) [\[SWS\\_CanTSyn\\_00026\]](#page-30-2) [\[SWS\\_CanTSyn\\_00028\]](#page-30-3) [\[SWS\\_CanTSyn\\_00032\]](#page-31-0) [\[SWS\\_CanTSyn\\_00035\]](#page-32-1) [\[SWS\\_CanTSyn\\_00036\]](#page-32-2) [\[SWS\\_CanTSyn\\_00038\]](#page-32-3) [\[SWS\\_CanTSyn\\_00043\]](#page-34-3) [\[SWS\\_CanTSyn\\_00044\]](#page-34-4) [\[SWS\\_CanTSyn\\_00117\]](#page-37-1) [\[SWS\\_CanTSyn\\_00118\]](#page-37-2) [\[SWS\\_CanTSyn\\_00119\]](#page-38-0) [\[SWS\\_CanTSyn\\_00120\]](#page-38-1) [\[SWS\\_CanTSyn\\_00121\]](#page-39-2) [\[SWS\\_CanTSyn\\_00122\]](#page-39-3) [\[SWS\\_CanTSyn\\_00123\]](#page-35-0) [\[SWS\\_CanTSyn\\_00124\]](#page-35-1) [\[SWS\\_CanTSyn\\_00125\]](#page-35-2) [\[SWS\\_CanTSyn\\_00136\]](#page-30-4) [\[SWS\\_CanTSyn\\_00220\]](#page-39-4) [\[SWS\\_CanTSyn\\_00228\]](#page-37-3) [\[SWS\\_CanTSyn\\_00229\]](#page-37-4) [\[SWS\\_CanTSyn\\_00230\]](#page-37-5) [\[SWS\\_CanTSyn\\_00231\]](#page-35-3) [\[SWS\\_CanTSyn\\_00232\]](#page-36-1) [\[SWS\\_CanTSyn\\_00233\]](#page-36-2)

[\[SWS\\_CanTSyn\\_00064\]](#page-49-0) [\[SWS\\_CanTSyn\\_00072\]](#page-52-1) [\[SWS\\_CanTSyn\\_00133\]](#page-57-3) [\[SWS\\_CanTSyn\\_00135\]](#page-17-4)

[\[SWS\\_CanTSyn\\_00007\]](#page-18-4) [\[SWS\\_CanTSyn\\_00015\]](#page-21-0) [\[SWS\\_CanTSyn\\_00016\]](#page-21-1) [\[SWS\\_CanTSyn\\_00017\]](#page-21-2) [\[SWS\\_CanTSyn\\_00018\]](#page-22-0) [\[SWS\\_CanTSyn\\_00031\]](#page-31-1) [\[SWS\\_CanTSyn\\_00041\]](#page-33-0) [\[SWS\\_CanTSyn\\_00048\]](#page-43-3) [\[SWS\\_CanTSyn\\_00049\]](#page-43-4) [\[SWS\\_CanTSyn\\_00050\]](#page-43-5) [\[SWS\\_CanTSyn\\_00054\]](#page-43-6) [\[SWS\\_CanTSyn\\_00055\]](#page-43-7) [\[SWS\\_CanTSyn\\_00056\]](#page-46-1) [\[SWS\\_CanTSyn\\_00111\]](#page-26-0) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_CanTSyn\\_00126\]](#page-24-1) [\[SWS\\_CanTSyn\\_00127\]](#page-24-2) [\[SWS\\_CanTSyn\\_00128\]](#page-24-3) [\[SWS\\_CanTSyn\\_00129\]](#page-25-1) [\[SWS\\_CanTSyn\\_00221\]](#page-59-0) [\[SWS\\_CanTSyn\\_00222\]](#page-59-1) [\[SWS\\_CanTSyn\\_00223\]](#page-60-0) [\[SWS\\_CanTSyn\\_00224\]](#page-60-1) [\[SWS\\_CanTSyn\\_00225\]](#page-61-0) [\[SWS\\_CanTSyn\\_00226\]](#page-61-1) [\[SWS\\_CanTSyn\\_00227\]](#page-61-2)

The following tables reference the requirements specified in [\[1,](#page-9-3) RS TimeSync] and [\[4,](#page-9-6) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-13-7"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_CanTSyn\\_00201\]](#page-68-1) [\[SWS\\_CanTSyn\\_00204\]](#page-68-2)

<span id="page-13-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

Base with a configurable startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide measurement data to the application

trigger Time Base Synchronization

provide the Time Base after reception of a valid Timesync/TS messages

support means to protect the Time

5

14 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

synchronization protocol

<span id="page-13-2"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

startup value.

<span id="page-13-5"></span>**[RS\_TS\_20031]** The Timesync over CAN module shall

<span id="page-13-1"></span>**[RS\_TS\_20032]** The Timesync over CAN module shall

<span id="page-13-4"></span>**[RS\_TS\_20033]** The Timesync over CAN module shall

transmission

value

<span id="page-13-3"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-13-6"></span>**[RS\_TS\_00034]** The Implementation of Time

not fulfilled by this document.

[\[SWS\\_CanTSyn\\_00027\]](#page-30-5) [\[SWS\\_CanTSyn\\_00033\]](#page-31-2) [\[SWS\\_CanTSyn\\_00037\]](#page-32-4) [\[SWS\\_CanTSyn\\_00042\]](#page-34-5) [\[SWS\\_CanTSyn\\_00057\]](#page-47-2) [\[SWS\\_CanTSyn\\_00060\]](#page-48-0) [\[SWS\\_CanTSyn\\_00061\]](#page-48-1) [\[SWS\\_CanTSyn\\_00062\]](#page-48-2) [\[SWS\\_CanTSyn\\_00063\]](#page-49-1) [\[SWS\\_CanTSyn\\_00064\]](#page-49-0) [\[SWS\\_CanTSyn\\_00065\]](#page-50-3) [\[SWS\\_CanTSyn\\_00068\]](#page-51-1) [\[SWS\\_CanTSyn\\_00071\]](#page-52-2) [\[SWS\\_CanTSyn\\_00072\]](#page-52-1) [\[SWS\\_CanTSyn\\_00076\]](#page-58-0) [\[SWS\\_CanTSyn\\_00077\]](#page-59-2) [\[SWS\\_CanTSyn\\_00078\]](#page-59-3) [\[SWS\\_CanTSyn\\_00079\]](#page-59-4) [\[SWS\\_CanTSyn\\_00080\]](#page-62-2) [\[SWS\\_CanTSyn\\_00084\]](#page-62-3) [\[SWS\\_CanTSyn\\_00085\]](#page-62-4) [\[SWS\\_CanTSyn\\_00087\]](#page-66-5) [\[SWS\\_CanTSyn\\_00088\]](#page-18-5) [\[SWS\\_CanTSyn\\_00109\]](#page-47-3) [\[SWS\\_CanTSyn\\_00110\]](#page-48-3) [\[SWS\\_CanTSyn\\_00113\]](#page-50-4) [\[SWS\\_CanTSyn\\_00114\]](#page-51-2) [\[SWS\\_CanTSyn\\_00115\]](#page-66-6) [\[SWS\\_CanTSyn\\_00116\]](#page-53-2) [\[SWS\\_CanTSyn\\_00133\]](#page-57-3) [\[SWS\\_CanTSyn\\_00143\]](#page-59-5) [\[SWS\\_CanTSyn\\_00221\]](#page-59-0) [\[SWS\\_CanTSyn\\_00222\]](#page-59-1) [\[SWS\\_CanTSyn\\_00223\]](#page-60-0) [\[SWS\\_CanTSyn\\_00224\]](#page-60-1) [\[SWS\\_CanTSyn\\_00225\]](#page-61-0) [\[SWS\\_CanTSyn\\_00226\]](#page-61-1) [\[SWS\\_CanTSyn\\_00227\]](#page-61-2)

[\[SWS\\_CanTSyn\\_00008\]](#page-19-0) [\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00011\]](#page-20-1) [\[SWS\\_CanTSyn\\_00015\]](#page-21-0) [\[SWS\\_CanTSyn\\_00016\]](#page-21-1) [\[SWS\\_CanTSyn\\_00017\]](#page-21-2) [\[SWS\\_CanTSyn\\_00018\]](#page-22-0) [\[SWS\\_CanTSyn\\_00025\]](#page-30-1) [\[SWS\\_CanTSyn\\_00026\]](#page-30-2) [\[SWS\\_CanTSyn\\_00027\]](#page-30-5) [\[SWS\\_CanTSyn\\_00028\]](#page-30-3) [\[SWS\\_CanTSyn\\_00029\]](#page-31-3) [\[SWS\\_CanTSyn\\_00030\]](#page-43-8) [\[SWS\\_CanTSyn\\_00031\]](#page-31-1) [\[SWS\\_CanTSyn\\_00032\]](#page-31-0) [\[SWS\\_CanTSyn\\_00033\]](#page-31-2) [\[SWS\\_CanTSyn\\_00043\]](#page-34-3) [\[SWS\\_CanTSyn\\_00044\]](#page-34-4) [\[SWS\\_CanTSyn\\_00047\]](#page-42-1) [\[SWS\\_CanTSyn\\_00048\]](#page-43-3) [\[SWS\\_CanTSyn\\_00049\]](#page-43-4) [\[SWS\\_CanTSyn\\_00050\]](#page-43-5) [\[SWS\\_CanTSyn\\_00054\]](#page-43-6) [\[SWS\\_CanTSyn\\_00055\]](#page-43-7) [\[SWS\\_CanTSyn\\_00056\]](#page-46-1) [\[SWS\\_CanTSyn\\_00057\]](#page-47-2) [\[SWS\\_CanTSyn\\_00058\]](#page-47-4) [\[SWS\\_CanTSyn\\_00059\]](#page-47-5) [\[SWS\\_CanTSyn\\_00060\]](#page-48-0) [\[SWS\\_CanTSyn\\_00061\]](#page-48-1) [\[SWS\\_CanTSyn\\_00062\]](#page-48-2) [\[SWS\\_CanTSyn\\_00063\]](#page-49-1) [\[SWS\\_CanTSyn\\_00075\]](#page-57-4) [\[SWS\\_CanTSyn\\_00076\]](#page-58-0) [\[SWS\\_CanTSyn\\_00078\]](#page-59-3) [\[SWS\\_CanTSyn\\_00079\]](#page-59-4) [\[SWS\\_CanTSyn\\_00080\]](#page-62-2) [\[SWS\\_CanTSyn\\_00084\]](#page-62-3) [\[SWS\\_CanTSyn\\_00085\]](#page-62-4) [\[SWS\\_CanTSyn\\_00086\]](#page-65-1) [\[SWS\\_CanTSyn\\_00087\]](#page-66-5) [\[SWS\\_CanTSyn\\_00090\]](#page-71-4) [\[SWS\\_CanTSyn\\_00091\]](#page-71-5) [\[SWS\\_CanTSyn\\_00092\]](#page-72-3) [\[SWS\\_CanTSyn\\_00093\]](#page-72-4) [\[SWS\\_CanTSyn\\_00094\]](#page-73-3) [\[SWS\\_CanTSyn\\_00095\]](#page-73-4) [\[SWS\\_CanTSyn\\_00096\]](#page-74-2) [\[SWS\\_CanTSyn\\_00099\]](#page-75-1) [\[SWS\\_CanTSyn\\_00102\]](#page-78-4) [\[SWS\\_CanTSyn\\_00103\]](#page-78-5) [\[SWS\\_CanTSyn\\_00105\]](#page-78-6) [\[SWS\\_CanTSyn\\_00106\]](#page-79-0) [\[SWS\\_CanTSyn\\_00109\]](#page-47-3) [\[SWS\\_CanTSyn\\_00110\]](#page-48-3) [\[SWS\\_CanTSyn\\_00144\]](#page-54-0) [\[SWS\\_CanTSyn\\_00145\]](#page-55-0) [\[SWS\\_CanTSyn\\_00146\]](#page-55-1) [\[SWS\\_CanTSyn\\_00147\]](#page-55-2) [\[SWS\\_CanTSyn\\_00148\]](#page-56-0) [\[SWS\\_CanTSyn\\_00149\]](#page-40-0) [\[SWS\\_CanTSyn\\_00150\]](#page-40-1) [\[SWS\\_CanTSyn\\_00151\]](#page-41-0) [\[SWS\\_CanTSyn\\_00152\]](#page-41-1) [\[SWS\\_CanTSyn\\_00153\]](#page-41-2) [\[SWS\\_CanTSyn\\_00154\]](#page-42-2)

[\[SWS\\_CanTSyn\\_00206\]](#page-66-7)

5

15 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

4

**Requirement Description Satisfied by**

detect and handle timeout and integrity errors in the Time Synchronization protocol

support a protocol for precise time measurement and synchronization

<span id="page-14-0"></span>**[RS\_TS\_20034]** The Timesync over CAN module shall

<span id="page-14-1"></span>**[RS\_TS\_20035]** The Timesync over CAN module shall

over CAN

[\[SWS\\_CanTSyn\\_00030\]](#page-43-8) [\[SWS\\_CanTSyn\\_00035\]](#page-32-1) [\[SWS\\_CanTSyn\\_00036\]](#page-32-2) [\[SWS\\_CanTSyn\\_00037\]](#page-32-4) [\[SWS\\_CanTSyn\\_00038\]](#page-32-3) [\[SWS\\_CanTSyn\\_00039\]](#page-33-1) [\[SWS\\_CanTSyn\\_00040\]](#page-33-2) [\[SWS\\_CanTSyn\\_00041\]](#page-33-0) [\[SWS\\_CanTSyn\\_00042\]](#page-34-5) [\[SWS\\_CanTSyn\\_00043\]](#page-34-3) [\[SWS\\_CanTSyn\\_00044\]](#page-34-4) [\[SWS\\_CanTSyn\\_00046\]](#page-42-3) [\[SWS\\_CanTSyn\\_00048\]](#page-43-3) [\[SWS\\_CanTSyn\\_00049\]](#page-43-4) [\[SWS\\_CanTSyn\\_00050\]](#page-43-5) [\[SWS\\_CanTSyn\\_00054\]](#page-43-6) [\[SWS\\_CanTSyn\\_00055\]](#page-43-7) [\[SWS\\_CanTSyn\\_00056\]](#page-46-1) [\[SWS\\_CanTSyn\\_00065\]](#page-50-3) [\[SWS\\_CanTSyn\\_00066\]](#page-50-5) [\[SWS\\_CanTSyn\\_00067\]](#page-50-6) [\[SWS\\_CanTSyn\\_00068\]](#page-51-1) [\[SWS\\_CanTSyn\\_00069\]](#page-51-3) [\[SWS\\_CanTSyn\\_00070\]](#page-51-4) [\[SWS\\_CanTSyn\\_00071\]](#page-52-2) [\[SWS\\_CanTSyn\\_00074\]](#page-56-1) [\[SWS\\_CanTSyn\\_00077\]](#page-59-2) [\[SWS\\_CanTSyn\\_00078\]](#page-59-3) [\[SWS\\_CanTSyn\\_00079\]](#page-59-4) [\[SWS\\_CanTSyn\\_00080\]](#page-62-2) [\[SWS\\_CanTSyn\\_00085\]](#page-62-4) [\[SWS\\_CanTSyn\\_00086\]](#page-65-1) [\[SWS\\_CanTSyn\\_00087\]](#page-66-5) [\[SWS\\_CanTSyn\\_00111\]](#page-26-0) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_CanTSyn\\_00113\]](#page-50-4) [\[SWS\\_CanTSyn\\_00114\]](#page-51-2) [\[SWS\\_CanTSyn\\_00126\]](#page-24-1) [\[SWS\\_CanTSyn\\_00127\]](#page-24-2) [\[SWS\\_CanTSyn\\_00128\]](#page-24-3) [\[SWS\\_CanTSyn\\_00129\]](#page-25-1) [\[SWS\\_CanTSyn\\_00206\]](#page-66-7)

[\[SWS\\_CanTSyn\\_00011\]](#page-20-1) [\[SWS\\_CanTSyn\\_00012\]](#page-20-2) [\[SWS\\_CanTSyn\\_00013\]](#page-20-3) [\[SWS\\_CanTSyn\\_00014\]](#page-20-4)

[\[SWS\\_CanTSyn\\_00108\]](#page-87-5) [\[SWS\\_CanTSyn\\_00135\]](#page-17-4)

[\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00015\]](#page-21-0) [\[SWS\\_CanTSyn\\_00016\]](#page-21-1) [\[SWS\\_CanTSyn\\_00017\]](#page-21-2) [\[SWS\\_CanTSyn\\_00018\]](#page-22-0) [\[SWS\\_CanTSyn\\_00036\]](#page-32-2) [\[SWS\\_CanTSyn\\_00041\]](#page-33-0) [\[SWS\\_CanTSyn\\_00055\]](#page-43-7) [\[SWS\\_CanTSyn\\_00071\]](#page-52-2) [\[SWS\\_CanTSyn\\_00072\]](#page-52-1) [\[SWS\\_CanTSyn\\_00077\]](#page-59-2) [\[SWS\\_CanTSyn\\_00085\]](#page-62-4) [\[SWS\\_CanTSyn\\_00111\]](#page-26-0) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_CanTSyn\\_00130\]](#page-23-1) [\[SWS\\_CanTSyn\\_00131\]](#page-23-2)

[\[SWS\\_CanTSyn\\_00144\]](#page-54-0) [\[SWS\\_CanTSyn\\_00147\]](#page-55-2) [\[SWS\\_CanTSyn\\_00150\]](#page-40-1) [\[SWS\\_CanTSyn\\_00152\]](#page-41-1)

[\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00056\]](#page-46-1) [\[SWS\\_CanTSyn\\_00086\]](#page-65-1) [\[SWS\\_CanTSyn\\_00087\]](#page-66-5) [\[SWS\\_CanTSyn\\_00155\]](#page-22-1) [\[SWS\\_CanTSyn\\_00156\]](#page-23-4) [\[SWS\\_CanTSyn\\_00157\]](#page-26-2) [\[SWS\\_CanTSyn\\_00158\]](#page-27-0) [\[SWS\\_CanTSyn\\_00159\]](#page-31-4) [\[SWS\\_CanTSyn\\_00160\]](#page-33-3) [\[SWS\\_CanTSyn\\_00161\]](#page-44-1) [\[SWS\\_CanTSyn\\_00162\]](#page-44-2) [\[SWS\\_CanTSyn\\_00163\]](#page-44-3) [\[SWS\\_CanTSyn\\_00164\]](#page-44-4) [\[SWS\\_CanTSyn\\_00165\]](#page-44-5) [\[SWS\\_CanTSyn\\_00166\]](#page-44-6) [\[SWS\\_CanTSyn\\_00167\]](#page-44-7) [\[SWS\\_CanTSyn\\_00168\]](#page-44-8) [\[SWS\\_CanTSyn\\_00169\]](#page-45-0) [\[SWS\\_CanTSyn\\_00170\]](#page-45-1) [\[SWS\\_CanTSyn\\_00171\]](#page-45-2) [\[SWS\\_CanTSyn\\_00172\]](#page-45-3) [\[SWS\\_CanTSyn\\_00173\]](#page-45-4) [\[SWS\\_CanTSyn\\_00174\]](#page-45-5) [\[SWS\\_CanTSyn\\_00175\]](#page-45-6) [\[SWS\\_CanTSyn\\_00176\]](#page-46-2) [\[SWS\\_CanTSyn\\_00177\]](#page-46-3) [\[SWS\\_CanTSyn\\_00178\]](#page-47-6) [\[SWS\\_CanTSyn\\_00179\]](#page-48-4) [\[SWS\\_CanTSyn\\_00180\]](#page-48-5) [\[SWS\\_CanTSyn\\_00181\]](#page-48-6) [\[SWS\\_CanTSyn\\_00182\]](#page-49-2) [\[SWS\\_CanTSyn\\_00183\]](#page-49-3) [\[SWS\\_CanTSyn\\_00184\]](#page-51-5) [\[SWS\\_CanTSyn\\_00185\]](#page-51-6) [\[SWS\\_CanTSyn\\_00186\]](#page-52-3) [\[SWS\\_CanTSyn\\_00187\]](#page-52-4) [\[SWS\\_CanTSyn\\_00188\]](#page-62-5) 5

[\[SWS\\_CanTSyn\\_00132\]](#page-23-3)

[\[SWS\\_CanTSyn\\_00153\]](#page-41-2)

4

**Requirement Description Satisfied by**

use the time measurement and synchronization protocol to transmit and receive an offset value

<span id="page-15-4"></span>**[RS\_TS\_20036]** The Timesync over CAN module shall

<span id="page-15-3"></span>**[RS\_TS\_20037]** The Timesync over CAN module shall

<span id="page-15-1"></span>**[RS\_TS\_20068]** The Timesync over CAN module shall

<span id="page-15-5"></span>**[RS\_TS\_20070]** The Timesync over CAN module shall

<span id="page-15-2"></span>**[RS\_TS\_20073]** The Timesync over CAN module shall

timestamping

<span id="page-15-0"></span>**[RS\_TS\_20038]** The Timesync over CAN module

support user specific data within the

Synchronization for CAN to support different roles for a Time Base

support classic CAN and CAN FD

support hardware and software

support means to secure the Time Synchronization protocol

5

16 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

time measurement and synchronization protocol

configuration shall allow the Implementation of Time

[\[SWS\\_CanTSyn\\_91003\]](#page-77-2)

[\[SWS\\_CanTSyn\\_00203\]](#page-77-3)

[\[SWS\\_CanTSyn\\_CONSTR\\_00001\]](#page-126-2) [\[SWS\\_CanTSyn\\_CONSTR\\_00002\]](#page-126-3)

[\[SWS\\_CanTSyn\\_00088\]](#page-18-5) [\[SWS\\_CanTSyn\\_00097\]](#page-74-3) [\[SWS\\_CanTSyn\\_00100\]](#page-75-2) [\[SWS\\_CanTSyn\\_00134\]](#page-74-4) [\[SWS\\_CanTSyn\\_00202\]](#page-76-2) [\[SWS\\_CanTSyn\\_00203\]](#page-77-3)

[\[SWS\\_CanTSyn\\_00134\]](#page-74-4) [\[SWS\\_CanTSyn\\_00202\]](#page-76-2)

4 [\[SWS\\_CanTSyn\\_00189\]](#page-63-0) [\[SWS\\_CanTSyn\\_00190\]](#page-63-1) [\[SWS\\_CanTSyn\\_00191\]](#page-63-2) [\[SWS\\_CanTSyn\\_00193\]](#page-63-3) [\[SWS\\_CanTSyn\\_00194\]](#page-64-0) [\[SWS\\_CanTSyn\\_00195\]](#page-64-1) [\[SWS\\_CanTSyn\\_00196\]](#page-64-2) [\[SWS\\_CanTSyn\\_00197\]](#page-64-3) [\[SWS\\_CanTSyn\\_00198\]](#page-64-4) [\[SWS\\_CanTSyn\\_00199\]](#page-64-5) [\[SWS\\_CanTSyn\\_00200\]](#page-64-6) [\[SWS\\_CanTSyn\\_00206\]](#page-66-7) [\[SWS\\_CanTSyn\\_00207\]](#page-49-4) [\[SWS\\_CanTSyn\\_00208\]](#page-52-5) [\[SWS\\_CanTSyn\\_00209\]](#page-52-6) [\[SWS\\_CanTSyn\\_00210\]](#page-46-4) [\[SWS\\_CanTSyn\\_00211\]](#page-46-5) [\[SWS\\_CanTSyn\\_00212\]](#page-46-6) [\[SWS\\_CanTSyn\\_00213\]](#page-46-7) [\[SWS\\_CanTSyn\\_00214\]](#page-46-8) [\[SWS\\_CanTSyn\\_00215\]](#page-65-2) [\[SWS\\_CanTSyn\\_00216\]](#page-65-3) [\[SWS\\_CanTSyn\\_00217\]](#page-65-4) [\[SWS\\_CanTSyn\\_00218\]](#page-65-5) [\[SWS\\_CanTSyn\\_00219\]](#page-65-6) [\[SWS\\_CanTSyn\\_91002\]](#page-76-1)

4

<span id="page-16-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_CanTSyn\\_00097\]](#page-74-3) [\[SWS\\_CanTSyn\\_00100\]](#page-75-2)

<span id="page-16-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CanTSyn\\_00089\]](#page-69-3) [\[SWS\\_CanTSyn\\_91001\]](#page-70-4) **Table 6.1: RequirementsTracing**

17 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Requirement Description Satisfied by**

Modules shall check passed API

parameters for validity

<span id="page-16-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

This chapter defines the behavior of the Time Synchronization over CAN. The API of the module is defined in chapter [8,](#page-71-0) while the configuration is defined in chapter [10.](#page-87-0)

The Time Synchronization over CAN is responsible to realize the CAN specific Time

Time Synchronization principles and common wording is described in the SWS Syn-

This section contains description of auxiliary functionality of the Time Synchronization

<span id="page-17-4"></span>**[SWS\_CanTSyn\_00135]** dIf CanTSyn calls an API of the [StbM](#page-8-2), it shall use the Time Base ID of the Time Base referenced via the parameter [CanTSynSynchronized-](#page-95-0)[TimeBaseRef](#page-95-0) of the corresponding Time Domain.c*[\(RS\\_TS\\_20032,](#page-13-1) [RS\\_TS\\_20038\)](#page-15-0)*

When transmitting or receiving a SYNC message, the current value of the Virtual Local

• or in polling mode in the main function (Note: it is strongly recommended not to

Any delay between the occurrence of the interrupt itself and the determination of the current Virtual Local Time worsens the precision of either the transmitted or received

Therefore, it is inevitable that these RX indication / TX confirmation callbacks establish a protection against interruptions immediately after being called (if called in context of the RX / TX interrupt with interrupt nesting disabled, this is implicitly ensured by the

Thereafter only the necessary checks shall be made to determine that the message is a SYNC message (and to determine the Time Base ID if necessary). Once the Time Base ID and the SYNC message type are confirmed the current value of the Virtual Local Time is obtained from a function call to the [StbM](#page-8-2) (still in the context of locked

18 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Time needs to be captured in the RX indication / TX confirmation callbacks

• either in interrupt mode in context of the RX / TX interrupt

use polling mode for Time Slaves).

chronized Time-Base Manager [\[5\]](#page-9-7) and RS Time Synchronization [\[1\]](#page-9-3).

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Overview**

over CAN.

Time Base.

controller).

Synchronization protocol.

<span id="page-17-2"></span>**7.2 Module Handling**

<span id="page-17-3"></span>**7.2.1 Interrupt Handling**

interrupts). Afterwards the interruption protection can be removed without having a

As a consequence it might be possible that a snapshot of the Virtual Local Time is taken although the subsequent frame checks (e.g., [CRC](#page-8-7) validation, [SC](#page-8-8) validation) might

The Time Synchronization over CAN is initialized via [CanTSyn\\_Init](#page-72-5). Except for [CanTSyn\\_GetVersionInfo](#page-73-5) and [CanTSyn\\_Init](#page-72-5), the API functions of the Time Synchronization over CAN may only be called when the module has been properly initial-

<span id="page-18-3"></span>**[SWS\_CanTSyn\_00003]** dA call to [CanTSyn\\_Init](#page-72-5) initializes all internal variables and

<span id="page-18-4"></span>**[SWS\_CanTSyn\_00007]** dThe Sequence Counter ([SC](#page-8-8)) shall be initialized with 0.c

<span id="page-18-5"></span>**[SWS\_CanTSyn\_00088]** dOn errors and exceptions, the CanTSyn module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20034,](#page-14-0)*

SYNC, FUP, OFS and OFNS messages are assigned to a dedicated message type

SYNC, FUP, OFS and OFNS messages of the same Time Domain share the same CAN ID by using a multiplexed signal group. For different Time Domains the same CAN ID may be used if Timesync messages are sent by the same Time Master or Time Gateway. For different Time Domains different CAN IDs shall be used if Timesync messages are sent by different Time Masters or Time Gateways. The multiplexer is

The usage of a [CRC](#page-8-7) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle CRC protected Timesync messages if the receiver does not support the CRC calculation. Hence it might be possible, that a receiver is just using the given Time Base value without evaluating the

19 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

sets the Time Synchronization over CAN to the initialized state.

negative impact on the precision.

c*[\(RS\\_TS\\_00003,](#page-13-2) [RS\\_TS\\_00004\)](#page-13-3)*

<span id="page-18-0"></span>**7.2.2 Initialization**

*[\(RS\\_TS\\_20033\)](#page-13-4)*

<span id="page-18-1"></span>**7.2.3 Error Handling**

*[SRS\\_BSW\\_00323\)](#page-16-0)*

"TimeSync".

[CRC](#page-8-7).

<span id="page-18-2"></span>**7.3 Message Format**

located at byte 0, named as Type.

ized.

fail and thus the snapshot becomes superfluous.

SYNC, FUP, OFS and OFNS messages can be secured by [ICV](#page-8-9), that provides the integrity and authenticity protection of these messages. The authentication of time is

The usage of a [ICV](#page-8-9) is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle ICV protected Time Synchronization messages if the receiver does not support the [ICV](#page-8-9) calculation. Hence it might be possible, that a receiver is just using the given Time Base value without

To ensure the greater performance of the system, the [ICV](#page-8-9) is included only in FUP message. However, the data used for [ICV](#page-8-9) calculation includes the payload of SYNC and FUP messages. Similarly for the offset messages, the [ICV](#page-8-9) is included in extended

<span id="page-19-0"></span>**[SWS\_CanTSyn\_00008]** dThe byte order for time value signals in Time Synchroniza-

<span id="page-19-1"></span>**[SWS\_CanTSyn\_00010]** dFor classic CAN the [DLC](#page-8-10) of SYNC, FUP, OFS and OFNS

• and [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is [ICV\\_NOT\\_SUPPORTED](#page-108-1)

• and [CanTSynRxIcvVerificationType](#page-119-0) is [ICV\\_NOT\\_VERIFIED](#page-119-1),

**–** [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is [ICV\\_SUPPORTED](#page-108-2)

**–** or [CanTSynRxIcvVerificationType](#page-119-0) is [ICV\\_IGNORED](#page-119-2)

**–** or [CanTSynRxIcvVerificationType](#page-119-0) is [ICV\\_OPTIONAL](#page-119-3)

**–** or [CanTSynRxIcvVerificationType](#page-119-0) is [ICV\\_VERIFIED](#page-119-4),

<span id="page-19-2"></span>**Message Type Message Type CRC ICV Message Layout**

**Field Value protected secured**

the [DLC](#page-8-10) of SYNC, FUP, OFS and OFNS messages shall be variable up to 64.c*[\(RS\\_-](#page-14-1)*

Depending on the message type and whether CRC protection and ICV verification is supported, the CanTSyn defines the message type field values as given in [Table](#page-19-2) [7.1.](#page-19-2) For details of the message layout refer to the subsequent sections. What is obvious from the table is, that SYNC, normal OFS and OFNS message are never ICV secured.

20 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

supported for extended CAN only.

tion messages is "Big Endian".c*[\(RS\\_TS\\_20035\)](#page-14-1)*

• [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE

• [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE

*[TS\\_20035,](#page-14-1) [RS\\_TS\\_20068,](#page-15-1) [RS\\_TS\\_20073\)](#page-15-2)*

the [DLC](#page-8-10) of SYNC, FUP, OFS and OFNS messages shall be 16.

evaluating the [ICV](#page-8-9).

OFS message.

For [CAN FD,](#page-8-11) if

For [CAN FD,](#page-8-11) if

• and

messages shall be 8.

0x10 SYNC no no [\[SWS\\_CanTSyn\\_00015\]](#page-21-0) 0x20 SYNC yes no [\[SWS\\_CanTSyn\\_00017\]](#page-21-2) 0x18 FUP no no [\[SWS\\_CanTSyn\\_00016\]](#page-21-1) 0x28 FUP yes no [\[SWS\\_CanTSyn\\_00018\]](#page-22-0) 0x78 FUP no yes [\[SWS\\_CanTSyn\\_00155\]](#page-22-1) 0x88 FUP yes yes [\[SWS\\_CanTSyn\\_00156\]](#page-23-4) 0x34 OFS no no [\[SWS\\_CanTSyn\\_00126\]](#page-24-1) 0x44 OFS yes no [\[SWS\\_CanTSyn\\_00127\]](#page-24-2) 0x3C OFNS no no [\[SWS\\_CanTSyn\\_00128\]](#page-24-3) 0x4C OFNS yes no [\[SWS\\_CanTSyn\\_00129\]](#page-25-1) 0x54 Extended OFS no no [\[SWS\\_CanTSyn\\_00111\]](#page-26-0) 0x64 Extended OFS yes no [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) 0x94 Extended OFS no yes [\[SWS\\_CanTSyn\\_00157\]](#page-26-2) 0xA4 Extended OFS yes yes [\[SWS\\_CanTSyn\\_00158\]](#page-27-0)

**Table 7.1: Message Types supported by CanTSyn**

<span id="page-20-1"></span>**[SWS\_CanTSyn\_00011]** dDepending on its type Time Synchronization messages may

<span id="page-20-2"></span>**[SWS\_CanTSyn\_00012]** dUser Data shall be read consistently from incoming Time

<span id="page-20-3"></span>**[SWS\_CanTSyn\_00013]** dUser Data shall be written consistently to outgoing Time

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the [StbM](#page-8-2), the remaining User Data Fields

<span id="page-20-4"></span>**[SWS\_CanTSyn\_00014]** dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall

StbM\_UserDataType.userDataLength shall be set to the Time Synchronization

The message layout of the normal SYNC and FUP messages is defined by the follow-

• [\[SWS\\_CanTSyn\\_00016\]](#page-21-1): ["FUP message format - not CRC protected, not ICV](#page-21-5)

21 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• [\[SWS\\_CanTSyn\\_00015\]](#page-21-0): ["SYNC message format - not CRC protected"](#page-21-3)

• [\[SWS\\_CanTSyn\\_00017\]](#page-21-2): ["SYNC message format - CRC protected"](#page-21-4)

Synchronization messages that contain User Data Fields.c*[\(RS\\_TS\\_20037\)](#page-15-3)*

match (User Byte 0 mapped to StbM\_UserDataType.userByte0, etc.).

message type specific number of User Bytes.c*[\(RS\\_TS\\_20037\)](#page-15-3)*

contain User Data according to the given message format.

Synchronization messages that contain User Data Fields.

shall be set to 0 (default value).c*[\(RS\\_TS\\_20037\)](#page-15-3)*

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20037\)](#page-15-3)*

<span id="page-20-0"></span>**7.3.1 SYNC and FUP Message**

ing requirements:

[secured"](#page-21-5)

• [\[SWS\\_CanTSyn\\_00018\]](#page-22-0): ["FUP message format - CRC protected, not ICV se-](#page-22-2)

• [\[SWS\\_CanTSyn\\_00155\]](#page-22-1): ["FUP message format - not CRC protected, ICV se-](#page-22-3)

• [\[SWS\\_CanTSyn\\_00156\]](#page-23-4): ["FUP message format - CRC protected, ICV secured"](#page-23-5)

depending on whether the payload is [CRC](#page-8-7) protected and/or [ICV](#page-8-9) secured or not.

<span id="page-21-3"></span>**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeSec 32 bit LSB of the

<span id="page-21-4"></span>**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeSec 32 bit LSB of the

3..0 [SC](#page-8-8) 0..15 Sequence Counter

If [CanTSynUseExtendedMsgFormat](#page-95-1) = TRUE:

**Table 7.3: SYNC message format - CRC protected**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

22 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

3..0 [SC](#page-8-8) 0..15 Sequence Counter

3..0 [SC](#page-8-8) 0..15 Sequence Counter

If [CanTSynUseExtendedMsgFormat](#page-95-1) = TRUE:

**Table 7.2: SYNC message format - not CRC protected**

[cured"](#page-22-2)

[cured"](#page-22-3)

<span id="page-21-0"></span>**[SWS\_CanTSyn\_00015]** d

<span id="page-21-2"></span>**[SWS\_CanTSyn\_00017]** d

1 [CRC](#page-8-7)

<span id="page-21-5"></span><span id="page-21-1"></span>**[SWS\_CanTSyn\_00016]** d

**Note:** SYNC messages are not [ICV](#page-8-9) secured.

0 Type 0x10 1 User Byte 1 default: 0

3 User Byte 0 default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-15-1)*

0 Type 0x20

3 User Byte 0 default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-15-1)*

0 Type 0x18 1 User Byte 2 default: 0

3 7..3 reserved default: 0

AUTOSAR CP R23-11

48 bits seconds part of the time

48 bits seconds part of the time

SyncToSubDomain = 1

1..0 [OVS](#page-8-13) Overflow of seconds

4-7 SyncTimeNSec 32 bit time value

If [CanTSynUseExtendedMsgFormat](#page-95-1) = TRUE:

**Table 7.4: FUP message format - not CRC protected, not ICV secured**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 bit time value

If [CanTSynUseExtendedMsgFormat](#page-95-1) = TRUE:

**Table 7.5: FUP message format - CRC protected, not ICV secured**

<span id="page-22-3"></span>**Byte Bit Position Field Name Field Value Range Description**

2 [SGW](#page-8-12) SyncToGTM = 0

10 FV FV 10+FVL(in bytes) ICV ICV

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 bit time value

**Table 7.6: FUP message format - not CRC protected, ICV secured**

23 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

3..0 [SC](#page-8-8) 0..15 Sequence Counter

1..0 [OVS](#page-8-13) Overflow of seconds

SyncToSubDomain = 1

3..0 [SC](#page-8-8) 0..15 Sequence Counter

1..0 [OVS](#page-8-13) Overflow of seconds

6..0 FVL 0..64 FV Length in bits

5..0 ICVL 0..54 ICV Length in bytes

SyncToSubDomain = 1

2 [SGW](#page-8-12) SyncToGTM = 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-15-1)*

0 Type 0x28

3 7..3 reserved default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-15-1)*

0 Type 0x78 1 User Byte 2 default: 0

3 7..3 reserved default: 0

8 7 reserved always 0

9 7..6 reserved always 0

<span id="page-22-1"></span>**[SWS\_CanTSyn\_00155]**{DRAFT} d

2 [SGW](#page-8-12) SyncToGTM = 0

<span id="page-22-2"></span><span id="page-22-0"></span>**[SWS\_CanTSyn\_00018]** d

1 [CRC](#page-8-7)

AUTOSAR CP R23-11

in nanoseconds

in nanoseconds

in nanoseconds

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-23-0"></span>**7.3.2 Offset Messages**

the same PDU, etc.).

c*[\(RS\\_TS\\_20068\)](#page-15-1)*

<span id="page-23-4"></span>**[SWS\_CanTSyn\_00156]**{DRAFT} d

1 [CRC](#page-8-7)

0 Type 0x88

3 7..3 reserved default: 0

8 7 reserved always 0

9 7..6 reserved always 0

<span id="page-23-5"></span>**Byte Bit Position Field Name Field Value Range Description**

2 [SGW](#page-8-12) SyncToGTM = 0

10 FV FV 10+FVL(in bytes) ICV ICV

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 bit time value

**Table 7.7: FUP message format - CRC protected, ICV secured**

Offset messages can be multiplexed with the Time Synchronization messages (using

For Classic CAN (CAN 2.0) two different Offset messages are used, OFS and OFNS.

For [CAN FD,](#page-8-11) if [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, the content of OFS and OFNS is merged into a single Extended OFS message (variants with and without a

<span id="page-23-3"></span>**[SWS\_CanTSyn\_00132]** d[CanTSynUseExtendedMsgFormat](#page-95-1) shall always be

<span id="page-23-1"></span>**[SWS\_CanTSyn\_00130]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, then the Normal Offset Message Format shall be used, i.e., Offset Messages with message

<span id="page-23-2"></span>**[SWS\_CanTSyn\_00131]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, then the Extended Offset Message Format shall be used, i.e., Offset Messages with message

24 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[CRC](#page-8-7) field exist as well). Also, there are variants with and without a [ICV](#page-8-9) field.

For both of them there are variants with and without a [CRC](#page-8-7) field.

**Note:** For Normal Offset Message Format refer to chapter [7.3.2.1](#page-24-0)

FALSE for CAN 2.0 buses.c*[\(RS\\_TS\\_20068\)](#page-15-1)*

Type 0x34, 0x44, 0x3C and 0x4C.

3..0 [SC](#page-8-8) 0..15 Sequence Counter

1..0 [OVS](#page-8-13) Overflow of seconds

6..0 FVL 0..64 FV Length in bits

5..0 ICVL 0..54 ICV Length in bytes

SyncToSubDomain = 1

AUTOSAR CP R23-11

in nanoseconds

in seconds

in seconds

Type 0x54, 0x64, 0x94 and 0xA4.

<span id="page-24-0"></span>**7.3.2.1 Normal Offset Messages**

<span id="page-24-4"></span><span id="page-24-1"></span>**[SWS\_CanTSyn\_00126]** d

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036\)](#page-15-4)*

1 [CRC](#page-8-7)

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036\)](#page-15-4)*

<span id="page-24-2"></span>**[SWS\_CanTSyn\_00127]** d

<span id="page-24-5"></span><span id="page-24-3"></span>**[SWS\_CanTSyn\_00128]** d

**Note:** For Extended Offset Message Format refer to chapter [7.3.2.2](#page-25-0)

The message layout of the normal OFS/OFNS messages is defined by the following

• [\[SWS\\_CanTSyn\\_00126\]](#page-24-1): ["OFS message format - not CRC protected"](#page-24-4)

• [\[SWS\\_CanTSyn\\_00128\]](#page-24-3): ["OFS message format - CRC protected"](#page-24-5)

• [\[SWS\\_CanTSyn\\_00129\]](#page-25-1): ["OFNS message format - CRC protected"](#page-25-2)

**Byte Bit Position Field Name Field Value Range Description**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-8) Sequence Counter

4-7 OfsTimeSec 32 bit offset time value

**Table 7.9: OFS message format - CRC protected**

25 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-8) Sequence Counter

4-7 OfsTimeSec 32 bit offset time value

**Table 7.8: OFS message format - not CRC protected**

depending on whether the payload is [CRC](#page-8-7) protected or not.

**Note:** Normal OFS/OFNS messages are not [ICV](#page-8-9) secured.

0 Type 0x34 1 User Byte 1 default: 0

3 User Byte 0 default: 0

0 Type 0x44

3 User Byte 0 default: 0

• [\[SWS\\_CanTSyn\\_00127\]](#page-24-2): ["OFNS message format - not CRC protected"](#page-25-3)

c*[\(RS\\_TS\\_20068\)](#page-15-1)*

requirements:

<span id="page-25-3"></span>**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-8) 0..15 Sequence Counter

4-7 OfsTimeNSec 32 bit offset time value

**Table 7.10: OFNS message format - not CRC protected**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-8) Sequence Counter

4-7 OfsTimeNSec 32 bit offset time value

**Table 7.11: OFNS message format - CRC protected**

The message layout of Extended OFS messages (i.e., for [CAN FD](#page-8-11) PDUs, if

• [\[SWS\\_CanTSyn\\_00111\]](#page-26-0): ["Extended OFS message format - not CRC protected,](#page-26-3)

• [\[SWS\\_CanTSyn\\_00112\]](#page-26-1): ["Extended OFS message format - CRC protected, not](#page-26-4)

• [\[SWS\\_CanTSyn\\_00157\]](#page-26-2): ["Extended OFS message format - not CRC protected,](#page-26-5)

• [\[SWS\\_CanTSyn\\_00158\]](#page-27-0): ["Extended OFS message format - CRC protected, ICV](#page-27-1)

26 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

depending on whether the payload is [CRC](#page-8-7) protected and/or [ICV](#page-8-9) secured or not.

SyncToSubDomain = 1

SyncToSubDomain = 1

0 Type 0x3C 1 User Byte 2 default: 0

3 7..1 reserved default: 0

0 Type 0x4C

3 7..1 reserved default: 0

0 [SGW](#page-8-12) SyncToGTM = 0

[CanTSynUseExtendedMsgFormat](#page-95-1) is set to TRUE) is as follows:

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036\)](#page-15-4)*

1 [CRC](#page-8-7)

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036\)](#page-15-4)*

[not ICV secured"](#page-26-3)

[ICV secured](#page-26-4) "

[ICV secured"](#page-26-5)

[secured"](#page-27-1)

<span id="page-25-0"></span>**7.3.2.2 Extended Offset messages**

<span id="page-25-2"></span><span id="page-25-1"></span>**[SWS\_CanTSyn\_00129]** d

0 SGW SyncToGTM = 0

AUTOSAR CP R23-11

in nanoseconds

in nanoseconds

in seconds

in seconds

in nanoseconds

in nanoseconds

A separate OFNS message is not required.

0 Type 0x54 1 User Byte 2 default: 0

3 7..1 reserved default: 0

 User Byte 0 default: 0 User Byte 1 default: 0 reserved default: 0 reserved default: 0

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

0 Type 0x64

3 7..1 reserved default: 0

 User Byte 0 default: 0 User Byte 1 default: 0 reserved default: 0 reserved default: 0

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

0 Type 0x94 1 User Byte 2 default: 0

<span id="page-26-2"></span>**[SWS\_CanTSyn\_00157]**{DRAFT} d

0 [SGW](#page-8-12) SyncToGTM = 0

0 [SGW](#page-8-12) SyncToGTM = 0

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-8) Sequence Counter

8-11 OfsTimeSec 32 bit offset time value

12-15 OfsTimeNSec 32 bit offset time value

**Table 7.12: Extended OFS message format - not CRC protected, not ICV secured**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain

3..0 [SC](#page-8-8) Sequence Counter

8-11 OfsTimeSec 32 bit offset time value

12-15 OfsTimeNSec 32 bit offset time value

**Table 7.13: Extended OFS message format - CRC protected, not ICV secured**

<span id="page-26-5"></span>**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

27 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

SyncToSubDomain = 1

SyncToSubDomain = 1

<span id="page-26-3"></span><span id="page-26-0"></span>**[SWS\_CanTSyn\_00111]** d

<span id="page-26-4"></span><span id="page-26-1"></span>**[SWS\_CanTSyn\_00112]** d

1 [CRC](#page-8-7)

3..0 [SC](#page-8-8) Sequence Counter

6..0 FVL 0..64 FV Length in bits

5..0 ICVL 0..46 ICV Length in bytes

3..0 [SC](#page-8-8) Sequence Counter

6..0 FVL 0..64 FV Length in bits

5..0 ICVL 0..46 ICV Length in bytes

SyncToSubDomain = 1

SyncToSubDomain = 1

3 7..1 reserved default: 0

 User Byte 0 default: 0 User Byte 1 default: 0 reserved default: 0 reserved default: 0

16 7 reserved always 0

17 7..6 reserved always 0

0 Type 0xA4

3 7..1 reserved default: 0

 User Byte 0 default: 0 User Byte 1 default: 0 reserved default: 0 reserved default: 0

16 7 reserved always 0

17 7..6 reserved always 0

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-27-0"></span>**[SWS\_CanTSyn\_00158]**{DRAFT} d

1 [CRC](#page-8-7)

0 [SGW](#page-8-12) SyncToGTM = 0

18 FV FV 18+FVL(in bytes) ICV ICV

8-11 OfsTimeSec 32 bit offset time value

12-15 OfsTimeNSec 32 bit offset time value

**Table 7.14: Extended OFS message format - not CRC protected, ICV secured**

<span id="page-27-1"></span>**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain

8-11 OfsTimeSec 32 bit offset time value

12-15 OfsTimeNSec 32 bit offset time value

**Table 7.15: Extended OFS message format - CRC protected, ICV secured**

28 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

0 [SGW](#page-8-12) SyncToGTM = 0

18 FV FV 18+FVL(in bytes) ICV ICV

AUTOSAR CP R23-11

in seconds

in seconds

in nanoseconds

in nanoseconds

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master (refer to [Figure](#page-28-1) [7.1\)](#page-28-1). A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for

<span id="page-28-1"></span>**Figure 7.1: Terminology Example**

The CanTSyn supports a fan-out of a given Time Base on several CAN busses in

**Note:** A separate configuration container [CanTSynGlobalTimeDomain](#page-94-1) needs to be configured for each CAN bus on which the CanTSyn transmits the Time Base for a given Time Domain - although those busses all belong to the same Time Domain.

[Figure](#page-29-0) [7.2](#page-29-0) illustrates the overall flow how a Time Master triggers the transmission of

29 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

parallel. Those busses all belong to the same Time Domain.

Timesync messages.

<span id="page-28-0"></span>**7.4 Acting as Time Master**

munication network, being a source for this Time Base.

one Time Base and Time Slave for another Time Base.

<span id="page-29-0"></span>**Figure 7.2: Time Master Timesync Message Transmission**

The details are given in the following subchapters. Also refer to the sequence diagrams [Figure](#page-82-1) [9.2](#page-82-1) and [Figure](#page-83-0) [9.3](#page-83-0) for the interaction with other BSW modules during

30 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

transmission of a SYNC/FUP message sequence.

<span id="page-30-4"></span>**[SWS\_CanTSyn\_00136]** dA Time Master shall transmit SYNC, FUP, OFS and OFNS messages by calling CanIf\_Transmit with the PduId derived via [CanTSynGlobal-](#page-111-1)

<span id="page-30-1"></span>**[SWS\_CanTSyn\_00025]** dA Time Master shall start each Time Synchronization se-

<span id="page-30-2"></span>**[SWS\_CanTSyn\_00026]** dA Time Master shall finish each Time Synchronization se-

<span id="page-30-5"></span>**[SWS\_CanTSyn\_00027]** dIf a transmission of a SYNC or FUP message fails [\(](#page-75-3) [CanTSyn\\_TxConfirmation](#page-75-3) is called with E\_NOT\_OK), CanTSyn shall reset the state machine to start with a new SYNC transmission again once it is due.c*[\(RS\\_TS\\_20034,](#page-14-0)*

<span id="page-30-3"></span>**[SWS\_CanTSyn\_00028]** dFor a Synchronized Time Domain (refer to [CanTSynGlob-](#page-94-1)

• and no transmission of the corresponding PDU is pending ([CanTSyn\\_TxCon-](#page-75-3)

• and syncTxCounter (if configured) is less than [CanTSynSyncTransmis-](#page-89-0)

• and the associated cyclicMsgResumeCounter is equal to or less than 0

then a Time Master shall periodically transmit SYNC messages with the cycle

The cyclic transmission shall be started in the earliest possible [CanTSyn\\_MainFunc](#page-78-7)[tion](#page-78-7) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20035\)](#page-14-1)*

• In the next [CanTSyn\\_MainFunction](#page-78-7), because GLOBAL\_TIME\_BASE is set out-

• In the current [CanTSyn\\_MainFunction](#page-78-7), when switching from immediate to cyclic transmission (because this decision is made inside the [CanTSyn\\_Main-](#page-78-7)

31 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Note:** No FUP message will be sent, if the SYNC message transmission fails.

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

• and [CanTSynGlobalTimeTxPeriod](#page-108-3) is unequal to 0

[firmation](#page-75-3) has been called with E\_OK or E\_NOT\_OK)

[TimePduRef](#page-111-1) of the corresponding Time Domain.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

quence for a Synchronized Time Base with a SYNC message.

quence for a Synchronized Time Base with a FUP message.

<span id="page-30-0"></span>**7.4.1 SYNC and FUP message processing**

c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20035\)](#page-14-1)*

• and the debounceCounter is 0

[sionsPerCycle](#page-89-0),

[CanTSynGlobalTimeTxPeriod](#page-108-3)

**Note:** "earliest possible" means:

[Function](#page-78-7)).

side the [CanTSyn\\_MainFunction](#page-78-7).

*[RS\\_TS\\_20035\)](#page-14-1)*

[alTimeDomain](#page-94-1)) if

0x10 0x18

0x20 0x28

0x10 0x78

0x20 0x88

SYNC message, FUP message, not CRC not CRC protected protected, ICV secured

SYNC message, FUP message, CRC CRC protected protected, ICV secured

SYNC message, FUP message, not CRC protected not CRC protected

SYNC message, FUP message, CRC protected CRC protected

<span id="page-31-3"></span>**[SWS\_CanTSyn\_00029]** dThe SYNC and FUP sequence shall not be interrupted, neither by Time Synchronization messages of the same Time Domain nor by Time Synchronization messages of other Time Domains if the same CAN ID is used for the Time

<span id="page-31-1"></span>**[SWS\_CanTSyn\_00031]** dIf the [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is [ICV\\_-](#page-108-1) [NOT\\_SUPPORTED](#page-108-1), then depending on [CanTSynGlobalTimeTxCrcSecured](#page-107-0) the

[CanTSynGlobalTimeTxCrcSecured](#page-107-0) **Value SYNC Message Type FUP Message Type**

**Table 7.16: Settings of CanTSynGlobalTimeTxCrcSecured for SYNC / FUP messages**

<span id="page-31-4"></span>**[SWS\_CanTSyn\_00159]**{DRAFT} dIf the [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is [ICV\\_SUPPORTED](#page-108-2) and [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, then dependin[g](#page-108-2) on [CanTSynGlobalTimeTxCrcSecured](#page-107-0) the SYNC / FUP message shall be of type:

[CanTSynGlobalTimeTxCrcSecured](#page-107-0) **Value SYNC Message Type FUP Message Type**

**Table 7.17: Settings of CanTSynGlobalTimeTxCrcSecured for SYNC / FUP messages**

<span id="page-31-0"></span>**[SWS\_CanTSyn\_00032]** dA transmitter of FUP messages (Time Master) is using as trigger condition for SYNC to FUP that the debounceCounter value reaches 0.c*[\(RS\\_-](#page-13-5)*

<span id="page-31-2"></span>**[SWS\_CanTSyn\_00033]** dEach transmission request of a SYNC message shall be

If [CanTSyn\\_TxConfirmation](#page-75-3) is not called within 2 sec after transmission request,

• wait until [CanTSyn\\_TxConfirmation](#page-75-3) is called (with E\_OK or E\_NOT\_OK) and

32 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Note:** Refer to chapter [7.4.4](#page-34-1) for the use of the debounceCounter.

Synchronization messages.c*[\(RS\\_TS\\_20035\)](#page-14-1)*

SYNC / FUP message shall be of type:

[CRC\\_NOT\\_SUPPORTED](#page-107-1)

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035\)](#page-14-1)*

[CRC\\_SUPPORTED](#page-107-2)

[CRC\\_NOT\\_SUPPORTED](#page-107-1)

[CRC\\_SUPPORTED](#page-107-2)

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

CanTSyn shall

*[TS\\_20031,](#page-13-5) [RS\\_TS\\_20035\)](#page-14-1)*

monitored for a transmit confirmation timeout.

**with ICV**

**without ICV**

• instead reset the state machine to start with a new SYNC transmission once it is

**Note:** A timeout of 2 sec is used to avoid an overflow of the OVS value in the FUP

<span id="page-32-1"></span>**[SWS\_CanTSyn\_00035]** dA Time Master shall start each Time Synchronization se-

<span id="page-32-2"></span>**[SWS\_CanTSyn\_00036]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, a Time Master shall finish each Time Synchronization sequence for an Offset Time Base with

**Note:** If [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, OFNS messages are not re-

<span id="page-32-4"></span>**[SWS\_CanTSyn\_00037]** dIf the transmission of an OFS or an OFNS message fails (i.e., [CanTSyn\\_TxConfirmation](#page-75-3) for the corresponding PDU is called with parameter result set to E\_NOT\_OK), the state machine shall be reset to start with a new OFS

<span id="page-32-3"></span>**[SWS\_CanTSyn\_00038]** dFor an Offset Time Domain (refer to [CanTSynGlobal-](#page-94-1)

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus of the referenced

• and no transmission of the corresponding PDU is pending ([CanTSyn\\_TxCon-](#page-75-3)

• and the associated cyclicMsgResumeCounter is equal to or less than 0

then a Time Master shall periodically transmit OFS messages with the cycle [CanTSyn-](#page-108-3)

The cyclic transmission shall be started in the earliest possible [CanTSyn\\_MainFunc](#page-78-7)[tion](#page-78-7) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20036\)](#page-15-4)*

33 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

an OFNS message.c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

transmission again (once it is due).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-15-4)*

Time Base [CanTSynSynchronizedTimeBaseRef](#page-95-0) is set

• and [CanTSynGlobalTimeTxPeriod](#page-108-3) is unequal to 0

[firmation](#page-75-3) has been called with E\_OK or E\_NOT\_OK)

• and the debounceCounter is 0

**Note:** No OFNS message will be sent, if the OFS message transmission fails

message (value range: 0 .. 3 sec), if [CanTSyn\\_TxConfirmation](#page-75-3) is called late.

• send no FUP message and

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-32-0"></span>**7.4.2 OFS message processing**

c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20036\)](#page-15-4)*

quence for an Offset Time Base with an OFS message.

due.

quired.

[TimeDomain](#page-94-1)) if

[GlobalTimeTxPeriod](#page-108-3).

**Note:** "earliest possible" means:

• In the next [CanTSyn\\_MainFunction](#page-78-7), because GLOBAL\_TIME\_BASE is set out-

• In the current [CanTSyn\\_MainFunction](#page-78-7), when switching from immediate to cyclic transmission (because this decision is made inside the [CanTSyn\\_Main-](#page-78-7)

<span id="page-33-1"></span>**[SWS\_CanTSyn\_00039]** dThe OFS and OFNS sequence shall not be interrupted, neither by Time Synchronization messages of the same Time Domain nor by Time Synchronization messages of other Time Domains if the same CAN ID is used for the Time

<span id="page-33-2"></span>**[SWS\_CanTSyn\_00040]** dA transmitter of OFNS messages (Time Master) is using as trigger condition for OFS to OFNS that the debounceCounter value reaches 0.c

<span id="page-33-0"></span>**[SWS\_CanTSyn\_00041]** dIf the [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is [ICV\\_-](#page-108-1) [NOT\\_SUPPORTED](#page-108-1), then depending on [CanTSynGlobalTimeTxCrcSecured](#page-107-0) the OFS

**Bus Type Value of Parameter OFS Message OFNS Message**

[CAN FD](#page-8-11) [CRC\\_NOT\\_SUPPORTED](#page-107-1) 0x54 Not Applicable

**Table 7.18: Settings of CanTSynGlobalTimeTxCrcSecured for OFS / OFNS messages**

• and [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is set to [ICV\\_SUPPORTED](#page-108-2)

• and [CanTSynGlobalTimeTxCrcSecured](#page-107-0) is set to [CRC\\_NOT\\_SUPPORTED](#page-107-1),

then the type of the OFS message shall be set to 0x94 (i.e., Ext OFS message - not

34 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CAN [CRC\\_NOT\\_SUPPORTED](#page-107-1) 0x34 0x3C

(CanTSyn- (Ext) OFS message, UseExtended- not CRC protected

= TRUE) (Ext) OFS message,

MsgFormat [CRC\\_SUPPORTED](#page-107-2) 0x64

• [CanTSynUseExtendedMsgFormat](#page-95-1) is set to TRUE

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

<span id="page-33-3"></span>**[SWS\_CanTSyn\_00160]**{DRAFT} dIf

CRC protected, ICV secured)

[CanTSynGlobalTimeTxCrcSecured](#page-107-0) **Type Type**

[CRC\\_SUPPORTED](#page-107-2) 0x44 0x4C

**Note:** Refer to chapter [7.4.4](#page-34-1) for the use of the debounceCounter.

side the [CanTSyn\\_MainFunction](#page-78-7).

Synchronization messages.c*[\(RS\\_TS\\_20036\)](#page-15-4)*

/ OFNS message shall be of type:

[Function](#page-78-7)).

*[\(RS\\_TS\\_20036\)](#page-15-4)*

**without ICV**

If

AUTOSAR CP R23-11

OFS message, OFNS message, not CRC protected not CRC protected

OFS message, OFNS message, CRC protected CRC protected

CRC protected

• [CanTSynUseExtendedMsgFormat](#page-95-1) is set to TRUE

protected, ICV secured)c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• send no OFNS message and

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-15-4)*

<span id="page-34-0"></span>**7.4.3 Transmission mode**

*[RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

<span id="page-34-2"></span>**7.4.4.1 Debouncing per PDU**

<span id="page-34-1"></span>**7.4.4 Debouncing of Timesync message transmission**

(and between OFS and OFNS messages respectively).

CanTSyn shall

due.

*[RS\\_TS\\_20036\)](#page-15-4)*

retrieved.

monitored for a transmit confirmation timeout.

• and [CanTSynGlobalTimeTxIcvSecured](#page-108-0) is set to [ICV\\_SUPPORTED](#page-108-2)

• and [CanTSynGlobalTimeTxCrcSecured](#page-107-0) is set to [CRC\\_SUPPORTED](#page-107-2),

then the type of the OFS message shall be set to 0xA4 (i.e., Ext OFS message - CRC

<span id="page-34-5"></span>**[SWS\_CanTSyn\_00042]** dEach transmission request of an OFS message shall be

If [CanTSyn\\_TxConfirmation](#page-75-3) is not called within 2 sec after transmission request,

• wait until [CanTSyn\\_TxConfirmation](#page-75-3) is called (with E\_OK or E\_NOT\_OK) and

• instead reset the state machine to start with a new OFS transmission once it is

**Note:** A reset of the state machine in the event of a timeout avoids, that a possibly outdated Offset Time is sent. Instead the latest Offset Time via StbM\_GetOffset is

<span id="page-34-3"></span>**[SWS\_CanTSyn\_00043]** dIf [CanTSyn\\_SetTransmissionMode\(Controller,](#page-73-2) [Mode\)](#page-73-2) is called and parameter Mode equals [CANTSYN\\_TX\\_OFF](#page-72-6), all transmit requests from CanTSyn shall be omitted on this CAN channel.c*[\(RS\\_TS\\_20031,](#page-13-5) [RS\\_TS\\_20035,](#page-14-1)*

<span id="page-34-4"></span>**[SWS\_CanTSyn\_00044]** dIf [CanTSyn\\_SetTransmissionMode\(Controller,](#page-73-2) [Mode\)](#page-73-2) is called and parameter Mode equals [CANTSYN\\_TX\\_ON](#page-72-7), all transmit requests from CanTSyn on this CAN channel shall be able to be transmitted.c*[\(RS\\_TS\\_20031,](#page-13-5)*

The CanTSyn debounces CAN Tx PDUs of a Time Master to avoid bursts of Timesync messages on the bus (e.g. if immediate transmission is enabled). This mechanism also defines the minimum interval between a SYNC and its corresponding FUP message

35 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

For each Tx PDU the CanTSyn maintains a debounceCounter. On each transmission of a Timesync message the debounce counter is (re-)loaded by the configured debounce time [CanTSynGlobalTimeDebounceTime](#page-107-3). The counter is decremented in each CanTSyn main cycle. Transmission of the same PDU can only be triggered, if the debounce counter has reached the value 0. Refer also to the overall sequence for

The CanTSyn does not support sharing of PDUs across domains and busses, i.e., the

However, the CanTSyn supports a separate mechanism to debounce the transmission of SYNC/OFS Messages across CAN busses (refer to chapter [7.4.4.2](#page-36-0) ["Debouncing](#page-36-0)

<span id="page-35-0"></span>**[SWS\_CanTSyn\_00123]**{OBSOLETE} dIf [CanTSynGlobalTimeDebounceTime](#page-107-3) is greater than 0 for a Time Base, CanTSyn shall always do debouncing for the corresponding Timesync PDUs as described below, otherwise CanTSyn shall not do any

• and the corresponding Timesync PDU has been successfully sent (i.e., [CanTSyn\\_TxConfirmation](#page-75-3) for the corresponding PDU is called with param-

then the CanTSyn shall set the PDU specific debounceCounter to [CanTSynGlob-](#page-107-3)

• and the debounceCounter for the corresponding Timesync PDU is greater than

then the CanTSyn shall decrement the debounceCounter value by [CanTSynMain-](#page-89-1)[FunctionPeriod](#page-89-1) on each invocation of [CanTSyn\\_MainFunction](#page-78-7)c*[\(RS\\_TS\\_20031\)](#page-13-5)*

**Note:** Since the decrement of the debounceCounter takes place in the [CanTSyn\\_-](#page-78-7) [MainFunction](#page-78-7) call but the start of the counter takes place when the Timesync PDU has been sent (either in the subsequent [CanTSyn\\_MainFunction](#page-78-7) call or in the transmit confirmation callback function) the effective debounce time will be equal or larger than [CanTSynGlobalTimeDebounceTime](#page-107-3). The extension of the debounce time

36 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the Timesync message transmission in [Figure](#page-29-0) [7.2.](#page-29-0)

[across multiple domains and busses"](#page-36-0)).

eter [result](#page-75-4) set to E\_OK),

[alTimeDebounceTime](#page-107-3)c*[\(RS\\_TS\\_20031\)](#page-13-5)*

<span id="page-35-3"></span>**[SWS\_CanTSyn\_00231]** dIf for a Time Domain

<span id="page-35-2"></span>**[SWS\_CanTSyn\_00125]** dIf for a Time Domain

<span id="page-35-1"></span>**[SWS\_CanTSyn\_00124]** dIf for a Time Domain

debouncing. c*[\(RS\\_TS\\_20031\)](#page-13-5)*

0,

same PDU ID should not be used for different time domains.

• [CanTSynGlobalTimeDebounceTime](#page-107-3) is greater than 0

• [CanTSynGlobalTimeDebounceTime](#page-107-3) is greater than 0

shall be limited to the value of [CanTSynMainFunctionPeriod](#page-89-1)

• [CanTSynGlobalTimeDebounceTime](#page-107-3) is greater than 0

• and the debounceCounter for the corresponding Timesync PDU is greater than

then CanTSyn shall defer the actual transmission of the Timesync message until de-

• and a new immediate or cyclic transmission of a SYNC or OFS message is re-

then the CanTSyn shall discard the pending request for that Time Domain.c*[\(RS\\_TS\\_-](#page-13-5)*

**Rationale:** While debouncing, there is no queuing of multiple transmission requests.

• and a new immediate or cyclic transmission of a SYNC or OFS message, respec-

CanTSyn shall defer the transmission of the SYNC or OFS message for that Time

**Rationale:** A SYNC/FUP or OFS/OFNS sequence is not interrupted, i.e., a new SYNC/OFS sequence will not be started until the previous one has been completed.

If SW timestamping is used the precision of the Global Time transmitted by the Time Master is affected by the transmission confirmation ISR delay/jitter. The effect increases if the Time Master transmits SYNC messages on various domains/buses, where the transmit confirmation interrupt is handled by the same core. In this case it is likely that several transmit confirmation interrupts are triggered almost simultaneously. As a result any but the first CanTSyn ISR execution gets delayed by the CanTSyn's ISR delay of the 'first' interrupt to be processed and its execution time but also by any other interrupt's ISR which is then processed directly after the first CanTSyn ISR and before the second one (e.g., due to interrupt priority). To avoid such burst transmissions of SYNC messages, the transmissions will be distributed across CanTSyn main

37 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Rationale:** While debouncing, a new transmission request should not get lost.

• a deferred SYNC or OFS message transmission request is pending

• and a transmission of a TimeSync message is requested,

• [CanTSynGlobalTimeDebounceTime](#page-107-3) is greater than 0

• [CanTSynGlobalTimeDebounceTime](#page-107-3) is greater than 0

<span id="page-36-0"></span>**7.4.4.2 Debouncing across multiple domains and busses**

• a deferred FUP or OFNS message transmission request is pending

bounceCounter is equal or less than 0.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

<span id="page-36-1"></span>**[SWS\_CanTSyn\_00232]** dIf for a Time Domain

<span id="page-36-2"></span>**[SWS\_CanTSyn\_00233]** dIf for a Time Domain

0

quested,

The latest request is the best one.

tively, is requested,

Domain.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

*[20031\)](#page-13-5)*

cycles, i.e., the number of simultaneous SYNC message transmissions per CanTSyn main cycle is limited. Refer also to the overall sequence for the Timesync message

• the CanTSyn module is configured as Time Master for at least one Time Domain

the CanTSyn module shall maintain a counter syncTxCounter that counts the SYNC message transmission requests per transmission SYNC message interval [CanTSyn-](#page-89-1)

<span id="page-37-4"></span>**[SWS\_CanTSyn\_00229]** dThe CanTSyn module shall set the syncTxCounter to 0

<span id="page-37-5"></span>**[SWS\_CanTSyn\_00230]** dThe CanTSyn module shall increment the syncTxCounter

In addition to the cyclic Timesync message transmission, an immediate message transmission might be required. [Figure](#page-29-0) [7.2](#page-29-0) illustrates how immediate and cyclic message

Depending on configuration, the CanTSyn module checks on each [CanTSyn\\_Main-](#page-78-7)[Function](#page-78-7) call the necessity for a Timesync message transmission for each Time

<span id="page-37-1"></span>**[SWS\_CanTSyn\_00117]** dIf [CanTSynImmediateTimeSync](#page-108-4) is set to TRUE for a Time Base, CanTSyn shall check on each [CanTSyn\\_MainFunction](#page-78-7) call by calling StbM\_GetTimeBaseUpdateCounter, if the timeBaseUpdateCounter of the cor-

• and syncTxCounter (if configured) is less than [CanTSynSyncTransmis-](#page-89-0)

• no transmission of the corresponding PDU is pending ([CanTSyn\\_TxConfirma-](#page-75-3)

38 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• and the timeBaseUpdateCounter of a Time Base has changed

• and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set

by 1 at each call to CanIf\_Transmit for a SYNC message.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

• and [CanTSynSyncTransmissionsPerCycle](#page-89-0) is greater than 0

at the start of each [CanTSyn\\_MainFunction](#page-78-7).c*[\(RS\\_TS\\_20031\)](#page-13-5)*

transmission in [Figure](#page-29-0) [7.2.](#page-29-0)

<span id="page-37-3"></span>**[SWS\_CanTSyn\_00228]** dIf

[MainFunctionPeriod](#page-89-1).c*[\(RS\\_TS\\_20031\)](#page-13-5)*

<span id="page-37-0"></span>**7.4.5 Immediate Time Synchronization**

Base, where a Master Port belongs to.

• and the debounceCounter is 0

<span id="page-37-2"></span>**[SWS\_CanTSyn\_00118]** dIf

[sionsPerCycle](#page-89-0)

responding Time Base has changed.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

• [CanTSynImmediateTimeSync](#page-108-4) is set to TRUE

[tion](#page-75-3) has been called with E\_OK or E\_NOT\_OK),

transmission align.

CanTSyn shall trigger an immediate transmission of Time Synchronization messages

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus or

In addition, to the actual trigger condition for an immediate transmission (refer to [\[SWS\\_CanTSyn\\_00118\]](#page-37-2) above) the parameter [CanTSynCyclicMsgResumeTime](#page-107-4) needs to be considered for immediate transmission. Refer also to the trigger condition for cyclic Timesync message transmissions (refer to [\[SWS\\_CanTSyn\\_00028\]](#page-30-3) and

Two main scenarios are relevant for configuration of [CanTSynCyclicMsgResume-](#page-107-4)

gered by the change of the timeBaseUpdateCounter.

• With [CanTSynCyclicMsgResumeTime](#page-107-4) and [CanTSynGlobalTimeTxPeriod](#page-108-3) both being configured as zero, a single shot mode is achieved that is solely trig-

• With [CanTSynCyclicMsgResumeTime](#page-107-4) greater than [CanTSynGlobal-](#page-108-3)[TimeTxPeriod](#page-108-3) a hold-over scenario in a Time Gateway can be configured:

**–** While Timesync messages are received from the Time Master side, the Timesync messages on the sub-busses are only triggered by immediate transmission, as cyclic transmission is suspended while cyclicMsgRe-

**–** If no Timesync messages from the Time Master side are received anymore and a timeout is detected, cyclic transmission takes over, as cyclic transmission is no longer suspended because cyclicMsgResumeCounter has

**–** If reception of Timesync messages from the Time Master side resumes, the Timesync messages on the sub-busses are again triggered by immediate transmission, as cyclic transmission is again suspended because of the

<span id="page-38-0"></span>**[SWS\_CanTSyn\_00119]**{OBSOLETE} dIf [CanTSynImmediateTimeSync](#page-108-4) is set to TRUE, cyclicMsgResumeCounter and [CanTSynCyclicMsgResumeTime](#page-107-4) shall be

• and an immediate transmission of a SYNC or OFS message has completed successfully (i.e., [CanTSyn\\_TxConfirmation](#page-75-3) returns E\_OK in parameter [result](#page-75-4))

then the CanTSyn shall set the counter cyclicMsgResumeCounter to [CanTSyn-](#page-107-4)

39 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[CyclicMsgResumeTime](#page-107-4) for the corresponding Time Domain.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

for the corresponding Time Base.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

StbM\_GetCurrentTime.

[Time](#page-107-4):

[\[SWS\\_CanTSyn\\_00038\]](#page-32-3), respectively).

sumeCounter is running.

cyclicMsgResumeCounter.

<span id="page-38-1"></span>**[SWS\_CanTSyn\_00120]** dIf for a Time Domain

• [CanTSynImmediateTimeSync](#page-108-4) is set to TRUE

• and [CanTSynCyclicMsgResumeTime](#page-107-4) is greater than 0

elapsed.

considered.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

<span id="page-39-3"></span>**[SWS\_CanTSyn\_00122]** dIf for a Time Domain cyclicMsgResumeCounter is greater than 0, then the CanTSyn shall discard cyclic Timesync message transmis-

<span id="page-39-4"></span>**[SWS\_CanTSyn\_00220]** dIf for a Time Domain cyclicMsgResumeCounter is greater than 0, then the CanTSyn shall decrement upon each invocation of [CanTSyn\\_-](#page-78-7) [MainFunction](#page-78-7) the cyclicMsgResumeCounter of the corresponding Time Domain

<span id="page-39-2"></span>**[SWS\_CanTSyn\_00121]** dIf the cyclicMsgResumeCounter is decremented to 0 or below, then the CanTSyn shall resume cyclic Timesync message transmission within the same [CanTSyn\\_MainFunction](#page-78-7) call by requesting either a SYNC or OFS mes-

**Rationale:** [\[SWS\\_CanTSyn\\_00121\]](#page-39-2) is to ensure, that the first cyclic transmission is requested in the same main function call in which also cyclicMsgResumeCounter reaches 0 (refer to term "earliest possible" main function in [\[SWS\\_CanTSyn\\_00028\]](#page-30-3) and [\[SWS\\_CanTSyn\\_00038\]](#page-32-3)). If the message is actually really transmitted depends

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

which are actually transmitted on the bus by the Time Master, this chapter defines and uses the following internal variables for calculation of the Global Time to be transmitted

• T0VLT: Virtual Local Time that corresponds to T0SYNC. Retrieved together with

• T1VLT: Egress timestamp of SYNC message relative to Virtual Local Time in

40 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-39-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

sion requests for that Time Domain.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

by [CanTSynMainFunctionPeriod](#page-89-1).c*[\(RS\\_TS\\_20031\)](#page-13-5)*

sage transmission.c*[\(RS\\_TS\\_20031\)](#page-13-5)*

also on the debounceCounter.

<span id="page-39-1"></span>**7.4.6.1 Global Time Calculation**

• SyncTimeSec

• SyncTimeNSec,

T0SYNC from [StbM](#page-8-2)

• [OVS](#page-8-13) and

[StbM](#page-8-2)

In addition to the message fields (refer to chapter [7.3\)](#page-18-2)

on the bus for Synchronized Time Domains:

• T0SYNC: Global Time retrieved from [StbM](#page-8-2)

• T0SYNC\_ns: Nanosecond part of T0SYNC

• T1CAN: Egress timestamp of SYNC message as captured by CAN controller HW

• T4: Correction value for T0SYNC, which accounts for the delay between retrieving the time tuple [T0SYNC;T0VLT] from [StbM](#page-8-2) and actually transmitting the SYNC

• TcurrentTime\_CAN: Current local time as read from CAN controller HW when TX con-

Refer to [Figure](#page-6-1) [1.1](#page-6-1) and to sequence diagram [Figure](#page-82-1) [9.2](#page-82-1) for a better understanding of all steps of the Global Time Calculation sequence of the Time Master as specified in

<span id="page-40-0"></span>**[SWS\_CanTSyn\_00149]**{DRAFT} dIf for a Synchronized Time Domain a cyclic or im-

1. get current Synchronized Time Base's Time Tuple as [T0SYNC;T0VLT] via StbM\_-

2. call CanIf\_Transmit with the seconds portion of T0SYNC written to Sync-

After a successful transmission of the SYNC message the CanTSyn captures the

<span id="page-40-1"></span>**[SWS\_CanTSyn\_00150]**{DRAFT} dUpon successful SYNC message TX confirmation for a Synchronized Time Domain and if no TX confirmation timeout has occurred (refer to [\[SWS\\_CanTSyn\\_00033\]](#page-31-2)) the Time Master shall within the TX confirmation routine [\(](#page-75-3)

**–** Retrieve T1CAN as egress timestamp from CAN controller HW value via

**–** Retrieve T1VLT as egress timestamp by reading current Virtual Local Time

**Note:** If SW timestamping is used, SW should immediately establish a protection against interruptions in the TX confirmation callback - unless interrupt nesting is disabled (when this is typically done implicitly by the controller). Any delay of StbM\_-

Based on the egress timestamps T1CAN and T1VLT, respectively, CanTSyn can calculate the delay between reading the tuple [T0SYNC;T0VLT] from [StbM](#page-8-2) via StbM\_GetCur-

41 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

rentTime and actual transmission of T0SYNC in the SYNC message on the bus.

T4, which accounts for that delay, is calculated in 3 different ways depending on

value via StbM\_GetCurrentVirtualLocalTime

mediate transmission of a SYNC message is requested, the Time Master shall

firmation interrupt for SYNC message is processed in CanTSyn

message on the bus.

GetCurrentTime and

TimeSec field of the message data.

egress timestamp of the SYNC message.

• if HW timestamping is enabled,

CanIf\_GetEgressTimeStamp

GetCurrentVirtualLocalTime would impair precision.

[CanTSyn\\_TxConfirmation](#page-75-3))

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-15-5)*

the requirements below.

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

• else

• whether HW timestamping is enabled or not and

or in the subsequent [CanTSyn\\_MainFunction](#page-78-7) invocation.

as the CanTSyn for Virtual Local Time

• calculate T4 = T0SYNC\_ns + (T1VLT - T0VLT)

<span id="page-41-0"></span>**[SWS\_CanTSyn\_00151]**{DRAFT} d

• HW timestamping is disabled,

<span id="page-41-1"></span>**[SWS\_CanTSyn\_00152]**{DRAFT} d

• HW timestamping is enabled and

• calculate T4 = T0SYNC\_ns + T1VLT - T0VLT,

the [StbM](#page-8-2) for Virtual Local Time T1CAN equals T1VLT.

1. establish a protection against interruptions

2. read TcurrentTime\_CAN via CanIf\_GetCurrentTime,

3. read T1VLT via StbM\_GetCurrentVirtualLocalTime,

[StbM](#page-8-2) for Virtual Local Time,

[\[SWS\\_CanTSyn\\_00150\]](#page-40-1)):

[\[SWS\\_CanTSyn\\_00150\]](#page-40-1))

with T1VLT = T1CAN

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-15-5)*

<span id="page-41-2"></span>**[SWS\_CanTSyn\_00153]**{DRAFT} d

• HW timestamping is enabled and

[StbM](#page-8-2) for Virtual Local Time,

[\[SWS\\_CanTSyn\\_00150\]](#page-40-1)):

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

If

If

If

• whether the [StbM](#page-8-2) is using for internal time measurement the same time source

This can be done either in the TX confirmation routine ([CanTSyn\\_TxConfirmation](#page-75-3))

CanTSyn shall after successful capture of the egress timestamp (refer to

• CanTSyn is using for internal time measurement the same time source as the

CanTSyn shall after successful capture of the egress timestamp (refer to

**Note:** In case CanTSyn uses for internal time measurement the same time source as

• CanTSyn is using for internal time measurement a different time source as the

CanTSyn shall after successful capture of the egress timestamp (refer to

42 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

4. release the protection against interruptions and

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-15-5)*

StbM\_GetCurrentVirtualLocalTime.

2. write the following data to the message:

sage is due, the Time Master shall

1. call CanIf\_Transmit and

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20036\)](#page-15-4)*

*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-42-0"></span>**7.4.6.2 OVS Calculation**

and hence the Global Time.

5. calculate T4 = T0SYNC\_ns + (T1VLT - T0VLT) - (TcurrentTime\_CAN - T1CAN)

(a) seconds portion of T4 (T4 >= 1s) to the [OVS](#page-8-13) field and

perform the following steps to distribute the Offset Time Base exactly:

• Write seconds portion of the Offset Time to the OfsTimeSec field

• Write nanoseconds portion of the Offset Time to the OfsTimeNSec field

<span id="page-42-1"></span>**[SWS\_CanTSyn\_00047]** d[OVS](#page-8-13) shall be set within FUP messages if the transmitter detects a nanosecond overflow greater than the defined range of StbM\_TimeStamp-Type.nanoseconds (refer to [\[SWS\\_CanTSyn\\_00154\]](#page-42-2)). The leftover part of seconds which does not fit into StbM\_TimeStampType.nanoseconds shall be written to [OVS](#page-8-13).c

43 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• Retrieve current Offset Time via StbM\_GetOffset

**Note:** OFS and OFNS messages are not time stamped.

(b) nanoseconds portion of T4 to the SyncTimeNSec field

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of T4

**Note:** The term TcurrentTime\_CAN - T1CAN compensates the interrupt delay from egress timestamping in HW until T1VLT can be sampled in [CanTSyn\\_TxConfirmation](#page-75-3) via

<span id="page-42-2"></span>**[SWS\_CanTSyn\_00154]**{DRAFT} dIf for a Synchronized Time Domain a FUP mes-

<span id="page-42-3"></span>**[SWS\_CanTSyn\_00046]** dThe transmitter of an Offset Time Base (Time Master) shall

<span id="page-43-8"></span>**[SWS\_CanTSyn\_00030]** dThe [SGW](#page-8-12) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the [SGW](#page-8-12) value shall be SyncToGTM. Otherwise the

<span id="page-43-3"></span>**[SWS\_CanTSyn\_00048]** dA Sequence Counter ([SC](#page-8-8)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 continuously on every transmission request of a SYNC or OFS message. It shall wrap around at 15 to 0 again.c

<span id="page-43-4"></span>**[SWS\_CanTSyn\_00049]** dThe Sequence Counter ([SC](#page-8-8)) value for a FUP message shall be set to the [SC](#page-8-8) value of the corresponding SYNC message. The [SC](#page-8-8) value for an OFNS message shall be set to the [SC](#page-8-8) value of the corresponding OFS message.c

<span id="page-43-5"></span>**[SWS\_CanTSyn\_00050]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8)

<span id="page-43-6"></span>**[SWS\_CanTSyn\_00054]** dThe DataID shall be calculated as DataID = DataIDList [SC], where DataIDList is given by configuration for each message type (refer to configuration containers [CanTSynGlobalTimeSyncDataIDList](#page-97-1), [CanTSynGlob](#page-100-1)[alTimeFupDataIDList](#page-100-1), [CanTSynGlobalTimeOfsDataIDList](#page-102-1) and [CanTSyn-](#page-104-1)[GlobalTimeOfnsDataIDList](#page-104-1)).c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-43-7"></span>**[SWS\_CanTSyn\_00055]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, the [CRC](#page-8-7) shall be calculated over Time Synchronization message byte 2 to byte 7 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and Data

If [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, the [CRC](#page-8-7) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID for Extended Timesync message formats, where byte 2 is applied first, followed by the other bytes in ascending

44 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[SGW](#page-8-12) value shall be set to SyncToSubDomain.c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

<span id="page-43-0"></span>**7.4.6.3 SGW Calculation**

<span id="page-43-2"></span>**7.4.6.5 CRC Calculation**

ID last.

order, and DataID last.

<span id="page-43-1"></span>**7.4.6.4 Sequence Counter Calculation**

*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

shall be used to calculate the [CRC](#page-8-7) if configured. c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

of data elements of Time Synchronization messages.

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

<span id="page-44-1"></span>**[SWS\_CanTSyn\_00161]**{DRAFT} dThe ICV shall be calculated over [SYNC](#page-8-14) payload, [FUP](#page-8-15) payload and [FV](#page-8-16) (based on configuration [CanTSynIcvGenerationFvIdRef](#page-114-0)) and

<span id="page-44-2"></span>**[SWS\_CanTSyn\_00162]**{DRAFT} dThe ICV shall be calculated over Extended OFS payload and [FV](#page-8-16) (based on configuration [CanTSynIcvGenerationFvIdRef](#page-114-0)) and is

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of [FV](#page-8-16) referenced in

<span id="page-44-3"></span>**[SWS\_CanTSyn\_00163]**{DRAFT} dWhen the [FV](#page-8-16) is referenced (refer [CanTSynIcv-](#page-114-0)[GenerationFvIdRef](#page-114-0)) and the configured truncated [FV](#page-8-16) length (StbMFreshness-ValueTruncLength) == [FV](#page-8-16) length (StbMFreshnessValueLength) in StbM, the Time Master shall call the StbM\_GetTxFreshness Api to obtain the [FV](#page-8-16) by using the

<span id="page-44-4"></span>**[SWS\_CanTSyn\_00164]**{DRAFT} dWhen the FV is referenced (refer [CanTSynIcv-](#page-114-0)[GenerationFvIdRef](#page-114-0)) and the configured truncated [FV](#page-8-16) length (StbMFreshness-ValueTruncLength) < FV length (StbMFreshnessValueLength), the Time Master shall call the StbM\_GetTxFreshnessTruncData Api to obtain the FV and the

<span id="page-44-5"></span>**[SWS\_CanTSyn\_00165]**{DRAFT} dWhen the [FV](#page-8-16) is not referenced (refer [CanTSyn-](#page-114-0)[IcvGenerationFvIdRef](#page-114-0)), the Time Master shall not include the [FV](#page-8-16) in the [ICV](#page-8-9) generation and fill 0 for FVL field in message types 0x78, 0x88, 0x94, 0xA4.c*[\(RS\\_-](#page-15-2)*

<span id="page-44-6"></span>**[SWS\_CanTSyn\_00166]**{DRAFT} dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct the message types 0x78, 0x88, 0x94, 0xA4 with the full [FV](#page-8-16), set the FVL to StbMFreshnessValueLength and use the full [FV](#page-8-16) in [ICV](#page-8-9) gen-

<span id="page-44-7"></span>**[SWS\_CanTSyn\_00167]**{DRAFT} dIf StbM\_GetTxFreshnessTruncData returns E\_OK, the Time Master shall construct the message types 0x78, 0x88, 0x94, 0xA4 with truncated [FV](#page-8-16), set the FVL to StbMFreshnessValueTruncLength and

<span id="page-44-8"></span>**[SWS\_CanTSyn\_00168]**{DRAFT} dIf StbM\_GetTxFreshness or StbM\_Get-TxFreshnessTruncData return a non-recoverable error code (i.e, E\_NOT\_OK), the

• stop the ICV generation and accordingly fill 0 for FVL and ICVL fields in message

• call Det\_ReportRuntimeError with the parameter ErrorId set to [CANTSYN\\_](#page-70-5)

45 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[E\\_FRESHNESSFAILURE](#page-70-5) (refer [\[SWS\\_CanTSyn\\_91001\]](#page-70-4)),

truncated FV by using the StbMFreshnessValueId.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-44-0"></span>**7.4.6.6 ICV Generation**

each Time Domain.

*[TS\\_20073\)](#page-15-2)*

eration.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

Time Master shall:

is included in the FUP message.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

StbMFreshnessValueId.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

use the full [FV](#page-8-16) in [ICV](#page-8-9) generation.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

types 0x78, 0x88, 0x94 and 0xA4,

included in the Extended OFS message.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• call IdsM\_SetSecurityEventWithContextData with the parameter EventId set to [SEV\\_TSYN\\_CAN\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-68-4) (refer

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of [CSM](#page-8-5) job used for [ICV](#page-8-9)

<span id="page-45-0"></span>**[SWS\_CanTSyn\_00169]**{DRAFT} dIf [CanTSynIcvGenerationBase](#page-113-0) for the Time Domain is configured to [ICV\\_MAC](#page-113-1), the Time Master shall call Csm\_MacGenerate to

<span id="page-45-1"></span>**[SWS\_CanTSyn\_00170]**{DRAFT} dIf [CanTSynIcvGenerationBase](#page-113-0) for the Time Domain is configured to [ICV\\_SIGNATURE](#page-113-2), the Time Master shall call Csm\_Signa-

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The CSM job used to generate the [ICV](#page-8-9) can be configured to synchronous or asyn-

<span id="page-45-2"></span>**[SWS\_CanTSyn\_00171]**{DRAFT} dIf the [CSM](#page-8-5) job used to generate [ICV](#page-8-9) is configured in synchronous behaviour, the Time Master shall disable [ICV](#page-8-9) generation timeout mon-

<span id="page-45-3"></span>**[SWS\_CanTSyn\_00172]**{DRAFT} dIf the [CanTSynIcvGenerationTimeout](#page-113-3) is set to 0, the Time Master shall not do the [ICV](#page-8-9) generation timeout monitoring.c*[\(RS\\_TS\\_-](#page-15-2)*

<span id="page-45-4"></span>**[SWS\_CanTSyn\_00173]**{DRAFT} dIf [CanTSynIcvGenerationTimeout](#page-113-3) is set to any value > 0 and Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK, the Time Master shall start the [CanTSynIcvGenerationTimeout](#page-113-3).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-45-5"></span>**[SWS\_CanTSyn\_00174]**{DRAFT} dIf [CanTSynIcvGenerationTimeout](#page-113-3) is set to any value > 0 and the [CanTSyn\\_IcvGenerationIndication](#page-76-3) callback is called, the Time Master shall stop the running [CanTSynIcvGenerationTimeout](#page-113-3).c*[\(RS\\_TS\\_-](#page-15-2)*

• the authentication build counter has reached the configuration value [CanTSyn-](#page-114-1)

• the verification of the ICV has returned a non-recoverable error such as returning

• or [CanTSynIcvGenerationTimeout](#page-113-3) expires before the notification of the

46 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-45-6"></span>**[SWS\_CanTSyn\_00175]**{DRAFT} dIf one of the following conditions is true:

[TxAuthenticationBuildAttempts](#page-114-1),

[CanTSyn\\_IcvGenerationIndication](#page-76-3) callback,

E\_NOT\_OK or KEY\_FAILURE,

then the Time Master shall

[\[SWS\\_CanTSyn\\_00204\]](#page-68-2))

generate the [ICV](#page-8-9) value.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

it does not require further calls to [CSM](#page-8-5)).

tureGenerate to generate the [ICV](#page-8-9) value.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

chronous behaviour.

itoring.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

*[20073\)](#page-15-2)*

*[20073\)](#page-15-2)*

generation.

• stop the [ICV](#page-8-9) generation and accordingly fill 0 for ICVL field in message types

• and call IdsM\_SetSecurityEventWithContextData with the parameters EventId set to [SEV\\_TSYN\\_CAN\\_ICV\\_GENERATION\\_FAILED](#page-68-5) (refer

<span id="page-46-2"></span>**[SWS\_CanTSyn\_00176]**{DRAFT} dWith the notification of the [CanTSyn\\_IcvGener](#page-76-3)[ationIndication](#page-76-3) callback and successful generation of [ICV](#page-8-9), the Time Master shall add the generated [ICV](#page-8-9) to the [ICV](#page-8-9) field in message types 0x78, 0x88, 0x94 and

<span id="page-46-3"></span>**[SWS\_CanTSyn\_00177]**{DRAFT} dIf the FV is referenced (refer [CanTSynIcvGen](#page-114-0)[erationFvIdRef](#page-114-0)), then the Time Master shall notify the successful transmission of messages of type 0x78, 0x88, 0x94 and 0xA4 to [FVM](#page-8-17) by calling StbM\_SPduTx-

<span id="page-46-4"></span>**[SWS\_CanTSyn\_00210]**{DRAFT} dFor every transmission of messages of type 0x78, 0x88, 0x94 and 0xA4 the Time Master shall maintain an authentication build counter

<span id="page-46-5"></span>**[SWS\_CanTSyn\_00211]**{DRAFT} dUpon the initial processing of messages of type 0x78, 0x88, 0x94 and 0xA4 the Time Master shall set the authentication build

<span id="page-46-6"></span>**[SWS\_CanTSyn\_00212]**{DRAFT} dWhen StbM\_GetTxFreshness or StbM\_Get-TxFreshnessTruncData return a recoverable error code (e.g., STBM\_E\_BUSY), then the Time Master shall increment the authentication build counter.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-46-7"></span>**[SWS\_CanTSyn\_00213]**{DRAFT} dWhen Csm\_MacGenerate or Csm\_Signature-Generate return a recoverable error code (e.g., E\_BUSY, QUEUE\_FULL), then the

• and the authentication build counter has not yet reached the configuration value

then the Time Master shall retry the freshness attempt and ICV calculation in the next

<span id="page-46-1"></span>**[SWS\_CanTSyn\_00056]** dFor each transmission of a Time Synchronization message

47 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Time Master shall increment the authentication build counter.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

0xA4 and transmit the [FUP](#page-8-15), Extended OFS message.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

(refer [CanTSynTxAuthenticationBuildAttempts](#page-114-1)).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

0x78, 0x88, 0x94 and 0xA4,

[\[SWS\\_CanTSyn\\_00204\]](#page-68-2))

Confirmation.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

counter to 0.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-46-8"></span>**[SWS\_CanTSyn\_00214]**{DRAFT} dIf

<span id="page-46-0"></span>**7.4.6.7 Message Assembling**

1. Calculate [OVS](#page-8-13) (FUP only)

• building the authenticated message has failed

call of [CanTSyn\\_MainFunction](#page-78-7).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

[CanTSynTxAuthenticationBuildAttempts](#page-114-1),

the CanTSyn module shall assemble the message as follows:

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

2. Calculate [SGW](#page-8-12) (FUP, OFNS and Extended OFS)

5. Calculate [CRC](#page-8-7) (configuration dependent)

within the related message

<span id="page-47-0"></span>**7.5 Acting as Time Slave**

[IDATED](#page-118-1).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

[IGNORED](#page-118-2).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

with ICV (Message type: 0x78, 0x88).

(Message type: Type: 0x18, 0x28).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-47-1"></span>**7.5.1 SYNC and FUP message processing**

ured to [CRC\\_VALIDATED](#page-119-5).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

priate position within the related message

c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20073\)](#page-15-2)*

4. Copy all data to the appropriate position within the related message

6. Fetch [FV](#page-8-16) (configuration dependent) and append FVL, ICVL and [FV](#page-8-16) in the appro-

7. Calculate [ICV](#page-8-9) (configuration dependent) and append in the appropriate position

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-47-2"></span>**[SWS\_CanTSyn\_00057]** dThe CanTSyn shall only accept a SYNC message with Type equal to 0x20 and a correct CRC value if [CanTSynRxCrcValidated](#page-118-0) is config-

<span id="page-47-4"></span>**[SWS\_CanTSyn\_00058]** dThe CanTSyn shall only accept a SYNC message with Type equal to 0x10 if [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_NOT\\_VAL-](#page-118-1)

<span id="page-47-5"></span>**[SWS\_CanTSyn\_00059]** dThe CanTSyn shall only accept a SYNC message with Type equal to 0x10 or 0x20 if [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_-](#page-118-2)

<span id="page-47-3"></span>**[SWS\_CanTSyn\_00109]** dThe CanTSyn shall only accept a SYNC message with Type equal to 0x10 or a SYNC message with Type equal to 0x20 and a correct

<span id="page-47-6"></span>**[SWS\_CanTSyn\_00178]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is configured to [ICV\\_VERIFIED](#page-119-4), the CanTSyn shall perform ICV verification for FUP messages

The CanTSyn shall consider ICV verification as failed for FUP messages without ICV

48 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[CRC](#page-8-7) value if [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_OPTIONAL](#page-118-3).

segment of a communication network, being a consumer for this Time Base.

3. Calculate [SC](#page-8-8)

<span id="page-48-4"></span>**[SWS\_CanTSyn\_00179]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is configured to [ICV\\_NOT\\_VERIFIED](#page-119-1), the CanTSyn shall not perform the ICV verification and

The CanTSyn shall consider ICV verification as failed for FUP messages with ICV

<span id="page-48-5"></span>**[SWS\_CanTSyn\_00180]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is config-

The CanTSyn shall ignore the ICV in FUP messages with ICV (Message type: 0x78,

<span id="page-48-6"></span>**[SWS\_CanTSyn\_00181]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is configured to [ICV\\_OPTIONAL](#page-119-3), the CanTSyn shall perform ICV verification for FUP messages

The CanTSyn shall not perform ICV verification for FUP messages without ICV (Mes-

<span id="page-48-0"></span>**[SWS\_CanTSyn\_00060]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_VALI-](#page-119-5)

<span id="page-48-1"></span>**[SWS\_CanTSyn\_00061]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_NOT\\_-](#page-118-1)

<span id="page-48-2"></span>**[SWS\_CanTSyn\_00062]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_IG-](#page-118-2)

<span id="page-48-3"></span>**[SWS\_CanTSyn\_00110]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_OP-](#page-118-3)

49 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• with a Sequence Counter identical to the value of the corresponding SYNC mes-

• with a Sequence Counter identical to the value of the corresponding SYNC mes-

• with a Sequence Counter identical to the value of the corresponding SYNC mes-

the FUP messages shall not contain an ICV value (Message type: 0x18, 0x28).

ured to [ICV\\_IGNORED](#page-119-2), the CanTSyn shall not perform the ICV verification.

(Message Type: 0x78, 0x88).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

with ICV (Message type: 0x78, 0x88).

• and Type equal to 0x28 or 0x88

• and Type equal to 0x18 or 0x78.

• and a correct [CRC](#page-8-7) value.

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

[TIONAL](#page-118-3), the CanTSyn shall only accept

[DATED](#page-119-5), the CanTSyn shall only accept a FUP message

[VALIDATED](#page-118-1), the CanTSyn shall only accept a FUP message

[NORED](#page-118-2), the CanTSyn shall only accept a FUP message

• and Type equal to 0x18, 0x28, 0x78 and 0x88.

0x88).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

sage type: 0x18, 0x28).

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

sage

sage

sage

• a FUP message with an identical Sequence Counter to the value of the corre-

• or a FUP message with an identical sequence counter to the value of the corresponding SYNC message and Type equal to 0x28 or 0x88 and a correct [CRC](#page-8-7)

<span id="page-49-1"></span>**[SWS\_CanTSyn\_00063]** dFor each configured Time Slave (refer to [CanTSynGlob](#page-117-1)[alTimeSlave](#page-117-1)) the CanTSyn module shall observe the reception timeout [CanTSyn-](#page-117-2)

If the reception timeout occurs the sequence shall be reset (i.e., waiting for a new

<span id="page-49-2"></span>**[SWS\_CanTSyn\_00182]**{DRAFT} dIf the SYNC message is received while the [CanTSynGlobalTimeFollowUpTimeout](#page-117-2) is running, the Time Slave shall discard the received SYNC message, reset the sequence (i.e. waiting for a new SYNC) and raise the security event [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_ERROR](#page-69-4) (refer

**Note:** The general timeout monitoring for the Time Base update is located in the [StbM](#page-8-2)

<span id="page-49-0"></span>**[SWS\_CanTSyn\_00064]** dFor a valid pair of SYNC and FUP messages with successfully validated set of values SyncTimeSec, [OVS](#page-8-13) and SyncTimeNSec a new Rx Time Tuple [TGRx;T2VLT] (refer to [\[5\]](#page-9-7)), consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated (refer to [\[SWS\\_CanTSyn\\_00146\]](#page-55-1), [\[SWS\\_CanTSyn\\_00147\]](#page-55-2), [\[SWS\\_CanTSyn\\_00148\]](#page-56-0)) and forwarded to the [StbM](#page-8-2) module

<span id="page-49-3"></span>**[SWS\_CanTSyn\_00183]**{DRAFT} dWhen for a Time Domain any SYNC or FUP message is received within [CanTSynGlobalTimeRxDebounceTime](#page-117-3) after the previous Timesync message of that Time Domain, then the Time Slave shall discard the received message and reset the sequence (i.e. waiting for a new SYNC).c*[\(RS\\_TS\\_-](#page-15-2)*

• for a Time Domain Security Event reporting is enabled ([CanTSynEnableSecu-](#page-88-1)

• and any SYNC or FUP message is received within [CanTSynGlobalTimeRxDe](#page-117-3)[bounceTime](#page-117-3) after the previous Timesync message of that Time Domain,

then the Time Slave shall raise the security event [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_-](#page-69-4) [ERROR](#page-69-4), i.e., call IdsM\_SetSecurityEventWithContextData with parameter securityEventId set to [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_ERROR](#page-69-4).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

**Rationale:** Intention of [\[SWS\\_CanTSyn\\_00182\]](#page-49-2) and [\[SWS\\_CanTSyn\\_00183\]](#page-49-3) is to improve robustness of the CanTSyn module against message sequence errors, specifi-

50 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

via StbM\_BusSetGlobalTime.c*[\(RS\\_TS\\_20032,](#page-13-1) [RS\\_TS\\_20034\)](#page-14-0)*

[GlobalTimeFollowUpTimeout](#page-117-2) between the SYNC and its FUP message.

sponding SYNC message and Type equal to 0x18 or 0x78

value.

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

SYNC message).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

[\[SWS\\_CanTSyn\\_00204\]](#page-68-2)).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

and not in the Timesync modules.

<span id="page-49-4"></span>**[SWS\_CanTSyn\_00207]**{DRAFT} dIf

[rityEventReporting](#page-88-1) is true)

*[20073\)](#page-15-2)*

cally injection of fake SYNC messages by an attacker. Note that this will not allow to

<span id="page-50-3"></span>**[SWS\_CanTSyn\_00065]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_VALI-](#page-119-5)

<span id="page-50-5"></span>**[SWS\_CanTSyn\_00066]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_NOT\\_-](#page-118-1) [VALIDATED](#page-118-1), the CanTSyn shall only accept an OFS message with Type equal to

<span id="page-50-6"></span>**[SWS\_CanTSyn\_00067]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_IG-](#page-118-2)[NORED](#page-118-2), the CanTSyn shall only accept an OFS message with Type equal to 0x34,

<span id="page-50-4"></span>**[SWS\_CanTSyn\_00113]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_OP-](#page-118-3)

• or an OFS message with Type equal to 0x44, 0x64 or 0xA4 and a correct [CRC](#page-8-7)

which result in a successful CRC validation of an OFNS messages by the CanTSyn. The CRC validation will fail for other combinations of the listed parameters/variables.

[CRC\\_NOT\\_VALIDATED](#page-118-1) 0x3C n/a [\[SWS\\_CanTSyn\\_00069\]](#page-51-3) [CRC\\_VALIDATED](#page-119-5) 0x4C x yes [\[SWS\\_CanTSyn\\_00068\]](#page-51-1)

51 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-50-7"></span>**Value of Parameter Message Message Message has Related [CanTSynRxCrcValidated](#page-118-0) Type contains CRC correct CRC Requirement**

filter out all possible fake SYNC scenarios.

<span id="page-50-0"></span>**7.5.2 OFS and OFNS message processing**

<span id="page-50-1"></span>**7.5.2.1 CRC Validation of OFS messages**

• with Type equal to 0x44, 0x64 or 0xA4

0x44, 0x54, 0x64, 0x94 or 0xA4.c*[\(RS\\_TS\\_20036\)](#page-15-4)*

• an OFS message with Type equal to 0x34, 0x54 or 0x94

• and a correct [CRC](#page-8-7) value.

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-15-4)*

0x34, 0x54 or 0x94.c*[\(RS\\_TS\\_20036\)](#page-15-4)*

[TIONAL](#page-118-3), the CanTSyn shall only accept

<span id="page-50-2"></span>**7.5.2.2 CRC Validation of OFNS messages**

[Table](#page-50-7) [7.19](#page-50-7) lists those combinations of the values for

• the parameter [CanTSynRxCrcValidated](#page-118-0),

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-15-4)*

• the message type byte

• and CRC correctness,

value.

[DATED](#page-119-5), the CanTSyn shall only accept an OFS message

[CRC\\_OPTIONAL](#page-118-3) 0x3C n/a [\[SWS\\_CanTSyn\\_00114\]](#page-51-2) [CRC\\_OPTIONAL](#page-118-3) 0x4C x yes [\[SWS\\_CanTSyn\\_00114\]](#page-51-2) [CRC\\_IGNORED](#page-118-2) 0x3C n/a [\[SWS\\_CanTSyn\\_00070\]](#page-51-4) [CRC\\_IGNORED](#page-118-2) 0x4C x don't care [\[SWS\\_CanTSyn\\_00070\]](#page-51-4)

**Table 7.19: Settings of CanTSynRxCrcValidated for OFNS messages**

<span id="page-51-1"></span>**[SWS\_CanTSyn\_00068]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_VAL-](#page-119-5)[IDATED](#page-119-5), then the CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to

<span id="page-51-3"></span>**[SWS\_CanTSyn\_00069]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_NOT\\_-](#page-118-1) [VALIDATED](#page-118-1), then the CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to

<span id="page-51-4"></span>**[SWS\_CanTSyn\_00070]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_IG-](#page-118-2)[NORED](#page-118-2), then the CanTSyn shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to

<span id="page-51-2"></span>**[SWS\_CanTSyn\_00114]** dIf [CanTSynRxCrcValidated](#page-118-0) is configured to [CRC\\_OP-](#page-118-3)

• an OFNS message with a Sequence Counter identical to the value of the corre-

• or an OFNS message with a identical Sequence Counter identical to the value of the corresponding OFS message and Type equal to 0x4C and a correct [CRC](#page-8-7)

<span id="page-51-5"></span>**[SWS\_CanTSyn\_00184]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is configured to [ICV\\_VERIFIED](#page-119-4), the CanTSyn shall perform ICV verification for Extended OFS

The CanTSyn shall consider ICV verification as failed for Extended OFS messages

<span id="page-51-6"></span>**[SWS\_CanTSyn\_00185]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is configured to [ICV\\_NOT\\_VERIFIED](#page-119-1), the CanTSyn shall not perform the ICV verification and the Extended OFS messages shall not contain an ICV value (Message type: 0x54,

52 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

0x4C and a correct [CRC](#page-8-7) value.c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-15-4)*

0x3C.c*[\(RS\\_TS\\_20036\)](#page-15-4)*

value.

0x64).

0x3C or 0x4C.c*[\(RS\\_TS\\_20036\)](#page-15-4)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-15-4)*

[TIONAL](#page-118-3), then the CanTSyn shall only accept

sponding OFS message and Type equal to 0x3C

<span id="page-51-0"></span>**7.5.2.3 ICV Verification of Extended OFS Messages**

messages with ICV messages (Message type: 0x94, 0xA4).

without ICV (Message type: 0x54, 0x64).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

The CanTSyn shall consider ICV verification as failed for Extended OFS messages

<span id="page-52-3"></span>**[SWS\_CanTSyn\_00186]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is config-

The CanTSyn shall ignore the ICV in Extended OFS messages with ICV (Message

<span id="page-52-4"></span>**[SWS\_CanTSyn\_00187]**{DRAFT} dIf [CanTSynRxIcvVerificationType](#page-119-0) is configured to [ICV\\_OPTIONAL](#page-119-3), the CanTSyn shall perform ICV verification for Extended OFS

The CanTSyn shall not perform ICV verification for Extended OFS messages without

<span id="page-52-2"></span>**[SWS\_CanTSyn\_00071]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, the CanTSyn shall observe for each configured Time Slave ([CanTSynGlobal-](#page-117-1)[TimeSlave](#page-117-1)) the reception timeout [CanTSynGlobalTimeFollowUpTimeout](#page-117-2) be-

If the reception timeout occurs the sequence shall be reset (i.e. waiting for a new OFS

**Note:** The general timeout monitoring for the Time Base update is located in the [StbM](#page-8-2)

<span id="page-52-1"></span>**[SWS\_CanTSyn\_00072]** dFor a valid pair of OFS and OFNS messages and if [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, the CanTSyn shall calculate a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, (according to [\[SWS\\_CanTSyn\\_00074\]](#page-56-1)) and forward it to the [StbM](#page-8-2)

If [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, the CanTSyn shall calculate a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, (according to [\[SWS\\_CanTSyn\\_00074\]](#page-56-1)) after receiving a valid Extended OFS message and forward it to the [StbM](#page-8-2) module via StbM\_BusSetGlobalTime.

<span id="page-52-5"></span>**[SWS\_CanTSyn\_00208]**{DRAFT} dDuring [CanTSynGlobalTimeRxDebounceTime](#page-117-3), when any OFS or OFNS message is received, then the Time Slave shall discard the received message and reset the sequence (i.e. waiting for a new OFS message).c

<span id="page-52-6"></span>**[SWS\_CanTSyn\_00209]**{DRAFT} dDuring [CanTSynGlobalTimeRxDebounceTime](#page-117-3),

53 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

ured to [ICV\\_IGNORED](#page-119-2), the CanTSyn shall not perform the ICV verification.

with ICV (Type: 0x94, 0xA4).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

messages with ICV (Message type: 0x94, 0xA4).

ICV (Message type: 0x54, 0x64).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

message).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

type: 0x94, 0xA4).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

tween the OFS and its OFNS message.

module via StbM\_BusSetGlobalTime.

c*[\(RS\\_TS\\_20032,](#page-13-1) [RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20068\)](#page-15-1)*

• any OFS or OFNS message is received

and not in the Timesync modules.

<span id="page-52-0"></span>**7.5.2.4 General**

*[\(RS\\_TS\\_20073\)](#page-15-2)*

if

• and Security Event reporting is enabled ([CanTSynEnableSecurityEventRe-](#page-88-1)

then the Time Slave shall raise the security event [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_-](#page-69-4)

<span id="page-53-2"></span>**[SWS\_CanTSyn\_00116]** dOn an invocation of StbM\_BusSetGlobalTime the parameter pathDelay of the measureDataPtr structure shall be set to 0.c*[\(RS\\_TS\\_-](#page-14-0)*

This chapter describes the workflow, how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd step).

which are actually received by the Time Slave on the bus from the Time Master, this chapter defines and uses the following internal variables for calculation of the Rx Time

• T0: Global Time (seconds portion) received from Time Master in SYNC message.

• T1VLT: Ingress timestamp of SYNC message as captured by HW in the CAN

• T2VLT: Virtual Local Time component of the Rx Time Tuple (equivalent to TV\_Rx

• T3VLT: Current time read out from CAN controller hardware - used for correlation

• T5VLT: Current virtual local time in StbM - used for correlation of StbM local time

• T4: Correction value for T0 as received from the Time Master. It is calculated

54 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

from values of [OVS](#page-8-13) and SyncTimeNSec field in the FUP message.

• TSRD: SYNC reception delay as difference between T3VLT and T1VLT.

<span id="page-53-0"></span>**7.5.3 Validation and Disassembling of Time Synchronization Messages**

In addition to the message fields (refer to chapter [section](#page-18-2) [7.3\)](#page-18-2)

controller or by SW in [CanTSyn\\_RxIndication](#page-74-5).

• TGRx : Global Time component of the Rx Time Tuple.

[porting](#page-88-1) is true)

<span id="page-53-1"></span>**7.5.3.1 Global Time Calculation**

Tuple for Synchronized Time Domains:

of StbM time and CAN HW clock.

• SyncTimeSec

• SyncTimeNSec,

in the StbM).

and CAN HW clock.

• [OVS](#page-8-13) and

[ERROR](#page-69-4).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

*[20034\)](#page-14-0)*

Refer to [Figure](#page-6-1) [1.1](#page-6-1) and to the sequence diagram in [Figure](#page-84-1) [9.4](#page-84-1) as well as to the flow chart in [Figure](#page-54-1) [7.3](#page-54-1) for a better understanding of all steps of the Global Time calculation

The figure for evaluating time sync is given below:

<span id="page-54-1"></span>**Figure 7.3: Evaluate Timesync message**

<span id="page-54-0"></span>**[SWS\_CanTSyn\_00144]**{DRAFT} dFor a Time Slave, on invocation of [CanTSyn\\_-](#page-74-5) [RxIndication](#page-74-5) for a SYNC message, and if [CanTSynHardwareTimestampSup-](#page-89-2)

2. and directly afterwards retrieve the reference time T1VLT for the SYNC message

**Note:** Once T1VLT has been retrieved, protection against interruptions may

3. set the T2VLT part of the Rx Time Tuple to the value of T1VLT (i.e., T2VLT = T1VLT)

55 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[port](#page-89-2) is set to FALSE, CanTSyn shall

4. set the SYNC reception delay TSRD to 0

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-15-5)*

be released

1. immediately establish a protection against interruption

via StbM\_GetCurrentVirtualLocalTime from the StbM

5. retrieve T0 from the SyncTimeSec field of the SYNC message

sequence of the Time Slave as specified in the requirements below.

**Note:** Immediate protection against interruptions means that there shall be no frame checks before (if called in context of the RX interrupt with interrupt nesting disabled, interrupt protection is typically implicitly ensured by the controller). Once the interrupts are locked, it is ok to check whether the received message is a SYNC message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., CRC validation, SC validation, etc.) shall be done before taking T1VLT. Once T1VLT has been sampled it is ok to remove the protection against interruptions and to make the necessary validations. This means that T1VLT will be taken even if the

<span id="page-55-0"></span>**[SWS\_CanTSyn\_00145]**{DRAFT} dFor a Time Slave, on invocation of [CanTSyn\\_-](#page-74-5) [RxIndication](#page-74-5) for a SYNC message, and if [CanTSynHardwareTimestampSup-](#page-89-2)

• retrieve T1VLT from the ingress timestamp of the SYNC message via CanIf\_-

<span id="page-55-1"></span>**[SWS\_CanTSyn\_00146]**{DRAFT} dFor a Time Slave, on invocation of [CanTSyn\\_-](#page-74-5)

• and if the StbM uses the CAN controller hardware counter as Virtual Local Time

• set T2VLT part of the Rx Time Tuple to the value of T1VLT (i.e., T2VLT = T1VLT)

<span id="page-55-2"></span>**[SWS\_CanTSyn\_00147]**{DRAFT} dFor a Time Slave, on invocation of [CanTSyn\\_-](#page-74-5)

• and if the StbM does not use the CAN controller hardware counter as Virtual

Local Time source for the Time Base (refer to StbMLocalTimeClock)

CanTSyn shall correlate the CAN HW time and the Virtual Local Time of the StbM by

2. retrieve the current time of the CAN controller hardware counter via CanIf\_-

56 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

GetCurrentTime and convert it to the Virtual Local Time T3VLT,

succeeding validations fail and thus making the snapshot superfluous.

• retrieve T0 from the SyncTimeSec field of the SYNC message

• and if [CanTSynHardwareTimestampSupport](#page-89-2) is set to TRUE

source for the Time Base (refer to StbMLocalTimeClock),

• and if [CanTSynHardwareTimestampSupport](#page-89-2) is set to TRUE

1. protect the following two steps against interruptions

[port](#page-89-2) is set to TRUE, CanTSyn shall

GetIngressTimeStamp

[RxIndication](#page-74-5) for a SYNC message

[RxIndication](#page-74-5) for a SYNC message,

applying the following sequence:

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

CanTSyn shall

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

• convert T1VLT to a representation in ns

• and set the SYNC reception delay TSRD to 0.

3. retrieve the current value of the Virtual Local Time of the corresponding Time Base in the StbM via StbM\_GetCurrentVirtualLocalTime as T5VLT,

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of

<span id="page-56-0"></span>**[SWS\_CanTSyn\_00148]**{DRAFT} dFor a Time Slave, on invocation of [CanTSyn\\_-](#page-74-5)

Either in the same Rx indication routine ([CanTSyn\\_RxIndication](#page-74-5)) or in the subse-

2. and forward the new Rx Time Tuple [TGRx; T2VLT] to the StbM via StbM\_Bus-

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of

<span id="page-56-1"></span>**[SWS\_CanTSyn\_00074]** dThe receiver of an Offset Time Base shall perform the fol-

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLo-

57 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

local instance of the Global Time, which depends on time tuple [TGRx;T2VLT].

1. Get seconds portion of the Offset Time out of OfsTimeSec

**Note:** OFS and OFNS messages are not time stamped.

2. Get nanoseconds portion of the Offset Time out of OfsTimeNSec

4. calculate the SYNC reception delay TSRD as (T3VLT - T1VLT)

5. T2VLT shall be calculated as T5VLT - TSRD

[RxIndication](#page-74-5) for a FUP message, CanTSyn shall

• and the SyncTimeSec field

2. and calculate T4 = OVS + SyncTimeSec

1. retrieve the following data from the FUP message

quent [CanTSyn\\_MainFunction](#page-78-7) invocation CanTSyn shall

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-15-5)*

the local instance of the Global Time.

• the OVS field

1. calculate TGRx as (T0 + T4).

lowing steps to assemble the Offset Time:

SetGlobalTime

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

calTime

c*[\(RS\\_TS\\_20036\)](#page-15-4)*

<span id="page-57-4"></span>**[SWS\_CanTSyn\_00075]** d[OVS](#page-8-13) (FUP only) shall be considered on the receiver side to retrieve the second portion of the received Synchronized Time Base.c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-57-3"></span>**[SWS\_CanTSyn\_00133]** dIf the [SGW](#page-8-12) value (FUP, OFNS and Extended OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it shall be set to FALSE.c*[\(RS\\_TS\\_20032,](#page-13-1) [RS\\_TS\\_20034\)](#page-14-0)*

[Figure](#page-58-1) [7.4](#page-58-1) illustrates the Sequence Counter validation of a Time Slave for SYNC and

58 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-57-0"></span>**7.5.3.2 OVS Consideration**

<span id="page-57-1"></span>**7.5.3.3 SGW Calculation**

OFS messages.

<span id="page-57-2"></span>**7.5.3.4 Sequence Counter Validation**

<span id="page-58-1"></span>**Figure 7.4: Sequence Counter Validation**

<span id="page-58-0"></span>**[SWS\_CanTSyn\_00076]** dThe Sequence Counter of each SYNC message must match to the Sequence Counter of the next incoming FUP message of the same Time Domain. Otherwise, the contents of the already received SYNC message shall be

59 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

discarded and the received FUP message shall be ignored.c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_-](#page-14-1)*

<span id="page-59-2"></span>**[SWS\_CanTSyn\_00077]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, the Sequence Counter of each OFS message must match to the Sequence Counter of the next incoming OFNS message of the same Time Domain. If the [SC](#page-8-8)s do not match, the received OFNS message shall be ignored and the contents of the already received OFS message shall be discarded.c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

<span id="page-59-3"></span>**[SWS\_CanTSyn\_00078]**{OBSOLETE} dThe Sequence Counter Jump Width between two consecutive SYNC or two consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to [CanTSynGlobalTimeSequence-](#page-118-4)[CounterJumpWidth](#page-118-4). Otherwise, a Time Slave shall ignore the respective SYNC /

If the [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-118-4) value is set to 0, the Time Slave shall not do Sequence Counter Jump Width checks.c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_-](#page-14-1)*

<span id="page-59-4"></span>**[SWS\_CanTSyn\_00079]**{OBSOLETE} dUpon reception of a SYNC (or OFS) message a Time Slave shall check the Sequence Counter of the received message per Time Domain against the configured value of [CanTSynGlobalTimeSequenceCounter-](#page-118-4)[JumpWidth](#page-118-4) (according to [\[SWS\\_CanTSyn\\_00078\]](#page-59-3)), unless it is the first message

• after a Time Base update timeout has been detected (TIMEOUT bit set in Time

<span id="page-59-5"></span>**[SWS\_CanTSyn\_00143]**{OBSOLETE} dWhile a Time Base Timeout is present (TIME-OUT bit is set in Time Base synchronization status timeBaseStatus), CanTSyn shall discard SYNC/FUP (or OFS/OFNS) messages until it has successfully validated (refer to [\[SWS\\_CanTSyn\\_00078\]](#page-59-3)) n consecutive SYNC/FUP (or OFS/OFNS) message pairs (n is given by the parameter [CanTSynGlobalTimeSequenceCounterHys-](#page-117-4)

<span id="page-59-0"></span>**[SWS\_CanTSyn\_00221]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if the message is the first SYNC (or OFS) message after startup, then a Time Slave shall consider the Sequence Counter value of the SYNC (or OFS) message as valid.c

**Rationale:** After startup it makes sense to skip the Sequence Counter check and allow the Sequence Counter of the Time Slave to synchronize to the one of the Time Master.

<span id="page-59-1"></span>**[SWS\_CanTSyn\_00222]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if the Sequence Counter check is disabled for SYNC (or OFS) messages (i.e., [CanTSyn-](#page-118-4)[GlobalTimeSequenceCounterJumpWidth](#page-118-4) == 0), then a Time Slave shall consider the Sequence Counter value of the SYNC (or OFS) message as valid.c*[\(RS\\_TS\\_-](#page-13-4)*

60 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Base synchronization status timeBaseStatus).

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

*[20035\)](#page-14-1)*

OFS message.

*[TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

• at Startup or

[teresis](#page-117-4)).c*[\(RS\\_TS\\_20034\)](#page-14-0)*

*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20034\)](#page-14-0)*

*[20033,](#page-13-4) [RS\\_TS\\_20034\)](#page-14-0)*

<span id="page-60-0"></span>**[SWS\_CanTSyn\_00223]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• and Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSe-](#page-118-4)

• and the Time Domain is not in timeout (i.e., TIMEOUT bit not set in Time Base

then a Time Slave shall check the difference value between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC (or respectively

If the difference value is greater than 0 and less or equal than [CanTSynGlobalTime-](#page-118-4)[SequenceCounterJumpWidth](#page-118-4), then a Time Slave shall consider the Sequence

This chapter specifies how to apply an optional hysteresis ([CanTSynGlobalTime-](#page-117-4)[SequenceCounterHysteresis](#page-117-4), refer to [\[SWS\\_CanTSyn\\_00227\]](#page-61-2)) to check if the Sequence Counter **value** is valid, i.e., if the Sequence Counter check is actually

This requires that a number of consecutive Sequence Counter **jump**s are valid. Requirements [\[SWS\\_CanTSyn\\_00224\]](#page-60-1), [\[SWS\\_CanTSyn\\_00225\]](#page-61-0) and [\[SWS\\_CanTSyn\\_00226\]](#page-61-1) specify when an individual Sequence Counter jump is

The hysteresis improves robustness against a scenario with a buggy master implementation or injection of invalid master messages, i.e., when the Sequence Counter increments by more than [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-118-4). In such a scenario (without any hysteresis) a message with any (also invalid) Sequence Counter value would cause the Time Slave to leave the Timeout state although the

<span id="page-60-1"></span>**[SWS\_CanTSyn\_00224]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-118-4)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the

61 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Sequence Counter is not incremented correctly. A hysteresis avoids this.

previous SYNC (or respectively OFS) message is 0,

Counter value as valid, else as invalid.c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20034\)](#page-14-0)*

• the message is not the first SYNC (or OFS) message after startup

[quenceCounterJumpWidth](#page-118-4) > 0)

**7.5.3.4.1 Sequence Counter Hysteresis**

OFS) message.

successful.

considered to be valid.

[CounterJumpWidth](#page-118-4) > 0)

nization status timeBaseStatus)

synchronization status timeBaseStatus),

then a Time Slave shall consider Sequence Counter jump as invalid.c*[\(RS\\_TS\\_-](#page-13-4)*

<span id="page-61-0"></span>**[SWS\_CanTSyn\_00225]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-118-4)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the message is the first SYNC (or OFS) message in Timeout for which the

a Time Slave shall consider the Sequence Counter jump as valid.c*[\(RS\\_TS\\_20033,](#page-13-4)*

**Rationale:** After a Timeout (e.g., due to a reset or disconnect of the Time Master) it is very likely that the Sequence Counter of the first received Timesync message is out of sync, i.e., the Sequence Counter difference exceeds [CanTSynGlobalTimeSe](#page-118-4)[quenceCounterJumpWidth](#page-118-4). To allow for faster re-synchronization of the Sequence Counter to the Time Master, the Sequence Counter of the first Timesync message is not checked for [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-118-4). However, a stuck Sequence Counter will always, i.e., also in this situation, be considered as invalid

<span id="page-61-1"></span>**[SWS\_CanTSyn\_00226]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-118-4)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is not stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the

• and the message is not the first SYNC (or OFS) message in Timeout for which

then a Time Slave shall check if value of the difference between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC (or respectively OFS) message exceeds the threshold [CanTSynGlobalTimeSequenceCoun-](#page-118-4)

If the difference value exceeds the threshold [CanTSynGlobalTimeSequenceCoun](#page-118-4)[terJumpWidth](#page-118-4), then a Time Slave shall consider the Sequence Counter jump as

<span id="page-61-2"></span>**[SWS\_CanTSyn\_00227]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

62 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

*[20033,](#page-13-4) [RS\\_TS\\_20034\)](#page-14-0)*

*[RS\\_TS\\_20034\)](#page-14-0)*

[CounterJumpWidth](#page-118-4) > 0)

nization status timeBaseStatus)

Sequence Counter is not stuck,

(refer to [\[SWS\\_CanTSyn\\_00224\]](#page-60-1)).

[CounterJumpWidth](#page-118-4) > 0)

previous message is not 0

[terJumpWidth](#page-118-4).

nization status timeBaseStatus)

the Sequence Counter is not stuck

invalid, else as valid.c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_20034\)](#page-14-0)*

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-118-4)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

a Time Slave shall check the number of consecutive valid Sequence Counter jumps (refer to requirements [\[SWS\\_CanTSyn\\_00224\]](#page-60-1), [\[SWS\\_CanTSyn\\_00225\]](#page-61-0) and

If the number of consecutive valid Sequence Counter jumps exceeds the value [CanTSynGlobalTimeSequenceCounterHysteresis](#page-117-4), a Time Slave shall consider the Sequence Counter value as valid, else as invalid.c*[\(RS\\_TS\\_20033,](#page-13-4) [RS\\_TS\\_-](#page-14-0)*

<span id="page-62-2"></span>**[SWS\_CanTSyn\_00080]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8)

<span id="page-62-3"></span>**[SWS\_CanTSyn\_00084]** dThe DataID shall be calculated as DataID = Data IDList[[SC](#page-8-8)], where DataIDList is given by configuration for each message Type.c

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-62-4"></span>**[SWS\_CanTSyn\_00085]** dIf [CanTSynUseExtendedMsgFormat](#page-95-1) is FALSE, the [CRC](#page-8-7) shall be calculated over Time Synchronization message byte 2 to byte 7 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and Data

If [CanTSynUseExtendedMsgFormat](#page-95-1) is TRUE, the [CRC](#page-8-7) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID for Extended Timesync message formats, where byte 2 is applied first, followed by the other bytes in ascending

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of [FV](#page-8-16) referenced in

<span id="page-62-5"></span>**[SWS\_CanTSyn\_00188]**{DRAFT} dWhen the [FV](#page-8-16) is referenced (refer [CanTSyn-](#page-124-0)[IcvVerificationFvIdRef](#page-124-0)) and FVL > 0 in the received FUP or Extended OFS

63 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20068\)](#page-15-1)*

[CounterJumpWidth](#page-118-4) > 0)

[\[SWS\\_CanTSyn\\_00226\]](#page-61-1))

<span id="page-62-0"></span>**7.5.3.5 CRC Validation**

*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

*[20034\)](#page-14-0)*

ID last.

order, and DataID last.

<span id="page-62-1"></span>**7.5.3.6 ICV Verification**

each Time Domain.

nization status timeBaseStatus)

shall be used to validate the [CRC](#page-8-7) if configured. c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-15-4)*

of data elements of time synchronization messages.

message, the Time Slave shall call the StbM\_GetRxFreshness Api to obtain the

• the StbMFreshnessValueId from the reference [CanTSynIcvVerifica-](#page-124-0)

• the StbMTruncatedFreshnessValue as received in the [FV](#page-8-16) field of the FUP

• the StbMTruncatedFreshnessValueLength as received in the FVL field of

• the StbMAuthVerifyAttempts as the number of failed verification attempts for

• the StbMFreshnessValueLength from the reference [CanTSynIcvVerifi-](#page-124-0)

<span id="page-63-0"></span>**[SWS\_CanTSyn\_00189]**{DRAFT} dWhen the FVL is 0 in the received FUP or Extended OFS message, the Time Slave shall not include the [FV](#page-8-16) in the ICV verification.c

<span id="page-63-1"></span>**[SWS\_CanTSyn\_00190]**{DRAFT} dWhen the [FV](#page-8-16) is not referenced (refer [CanTSyn-](#page-124-0)[IcvVerificationFvIdRef](#page-124-0)) and FVL > 0 in the received FUP or Extended OFS message, the Time Slave shall stop the ICV verification and consider ICV verification

<span id="page-63-2"></span>**[SWS\_CanTSyn\_00191]**{DRAFT} dIf StbM\_GetRxFreshness returns E\_OK, the

<span id="page-63-3"></span>**[SWS\_CanTSyn\_00193]**{DRAFT} dIf StbM\_GetRxFreshness returned a non-

• consider the ICV verification of a received FUP or Extended OFS message as

• call Det\_ReportRuntimeError with the parameter ErrorId set to [CANTSYN\\_](#page-70-5)

• and call IdsM\_SetSecurityEventWithContextData with the parameter EventId set to [SEV\\_TSYN\\_CAN\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-68-4) (refer to

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of [CSM](#page-8-5) job used for ICV

64 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the current message (ICV verification attempt counter)

Time Slave shall use the [FV](#page-8-16) in ICV verification.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

recoverable error code (i.e, E\_NOT\_OK), then the Time Slave shall

• drop the received FUP or Extended OFS message,

[E\\_FRESHNESSFAILURE](#page-70-5) (refer [\[SWS\\_CanTSyn\\_91001\]](#page-70-4)),

Freshness Value by using

[tionFvIdRef](#page-124-0)

the FUP message

[cationFvIdRef](#page-124-0)

as failed.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• stop the ICV verification,

[\[SWS\\_CanTSyn\\_00204\]](#page-68-2) )

message

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

*[\(RS\\_TS\\_20073\)](#page-15-2)*

failed

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

verification.

<span id="page-64-0"></span>**[SWS\_CanTSyn\_00194]**{DRAFT} dIf [CanTSynIcvVerificationBase](#page-122-0) for the Time Domain is configured to [ICV\\_MAC](#page-123-0), the Time Slave shall call Csm\_MacVerify to verify

<span id="page-64-1"></span>**[SWS\_CanTSyn\_00195]**{DRAFT} dIf [CanTSynIcvVerificationBase](#page-122-0) for the Time Domain is configured to [ICV\\_SIGNATURE](#page-123-1), the Time Slave shall call Csm\_Signa-

**Note:** The mode parameter is intentionally left open for the implementer to choose (i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since it

The [CSM](#page-8-5) job used to generate the ICV can be configured to synchronous or asyn-

<span id="page-64-2"></span>**[SWS\_CanTSyn\_00196]**{DRAFT} dThe ICV verification timeout observation is disabled, when the [CSM](#page-8-5) job to verify [ICV](#page-8-9) is configured in synchronous behaviour. In this case, the [CanTSynIcvVerificationTimeout](#page-123-2) shall be set to 0.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-64-3"></span>**[SWS\_CanTSyn\_00197]**{DRAFT} dIf Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK, the Time Slave shall start the [CanTSynIcvVerificationTimeout](#page-123-2).c

<span id="page-64-4"></span>**[SWS\_CanTSyn\_00198]**{DRAFT} dThe [CanTSynIcvVerificationTimeout](#page-123-2) shall be stopped with the notification of the [CanTSyn\\_IcvVerificationIndication](#page-77-4)

<span id="page-64-5"></span>**[SWS\_CanTSyn\_00199]**{DRAFT} dWhen Csm\_MacVerify or Csm\_SignatureVerify return a recoverable error code (e.g., E\_BUSY, QUEUE\_FULL),

• consider the verification of received FUP or Extended OFS message as failed

<span id="page-64-6"></span>**[SWS\_CanTSyn\_00200]**{DRAFT} dIf one of the following conditions is true:

[RxAuthenticationBuildAttempts](#page-123-3),

[CanTSynIcvVerificationAttempts](#page-122-1)

[CanTSyn\\_IcvVerificationIndication](#page-77-4) callback,

E\_NOT\_OK or KEY\_FAILURE,

then the Time Slave shall

• and increment the authentication build counter for this FUP or Extended OFS

• the authentication build counter has reached the configuration value [CanTSyn-](#page-123-3)

• the ICV verification attempt counter has reached the configuration value

• the verification of the ICV has returned a non-recoverable error such as returning

• [CanTSynIcvVerificationTimeout](#page-123-2) expires before the notification of the

65 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the ICV value.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

does not require further calls to [CSM](#page-8-5)).

chronous behaviour.

*[\(RS\\_TS\\_20073\)](#page-15-2)*

callback.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

then the Time Slave shall

message.

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

tureVerify to verify the ICV value.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• stop the ICV verification and consider the ICV verification as failed,

[CanTSynRxAuthenticationBuildAttempts](#page-123-3)).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• the verification of the authenticated message has failed

[CanTSynRxAuthenticationBuildAttempts](#page-123-3),

call of [CanTSyn\\_MainFunction](#page-78-7).c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• increment the ICV verification attempt counter

• and set the authentication build counter to 0.

[\[SWS\\_CanTSyn\\_00204\]](#page-68-2))

<span id="page-65-5"></span>**[SWS\_CanTSyn\_00218]**{DRAFT} dIf

invalid), then the Time Slave shall

<span id="page-65-0"></span>**7.5.3.7 Message Disassembling**

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

*[\(RS\\_TS\\_20073\)](#page-15-2)*

• and call IdsM\_SetSecurityEventWithContextData with the parameters EventId set to [SEV\\_TSYN\\_CAN\\_ICV\\_VERIFICATION\\_FAILED](#page-68-6) (refer to

<span id="page-65-2"></span>**[SWS\_CanTSyn\_00215]**{DRAFT} dFor every reception of messages that require ICV verification, the Time Slave shall maintain an authentication build counter (refer to

<span id="page-65-3"></span>**[SWS\_CanTSyn\_00216]**{DRAFT} dUpon the initial processing of messages that require ICV verification (i.e., upon the first attempt of a freshness and ICV check for each received message), the Time Slave shall set the authentication build counter to 0.c

<span id="page-65-4"></span>**[SWS\_CanTSyn\_00217]**{DRAFT} dWhen StbM\_GetRxFreshness returns a recoverable error code (e.g., STBM\_E\_BUSY), then the Time Slave shall increment the authentication build counter and shall not execute verification of the ICV.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

• and the authentication build counter has not yet reached the configuration value

then the Time Slave shall retry the freshness attempt and ICV verification in the next

<span id="page-65-6"></span>**[SWS\_CanTSyn\_00219]**{DRAFT} dIf the verification of the ICV could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was

**Note:** Resetting the authentication build counter will prevent dropping the authentica-

<span id="page-65-1"></span>**[SWS\_CanTSyn\_00086]** dFor each received Time Synchronization message the

66 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

tion process too early even though ICV verification attempts are still possible.

CanTSyn shall validate the message as follows (all conditions must match):

1. Type matches depending on the [CanTSynRxCrcValidated](#page-118-0) parameter

2. [SC](#page-8-8) value is valid (refer to [\[SWS\\_CanTSyn\\_00221\]](#page-59-0), [\[SWS\\_CanTSyn\\_00222\]](#page-59-1), [\[SWS\\_CanTSyn\\_00223\]](#page-60-0), [\[SWS\\_CanTSyn\\_00224\]](#page-60-1), [\[SWS\\_CanTSyn\\_00225\]](#page-61-0),

4. D matches to one of the configured Time Domains (given by parameter

5. SyncTimeNSec (FUP / OFNS / Extended OFS only) matches the defined range

6. [CRC](#page-8-7) (including DataID) matches depending on the [CanTSynRxCrcValidated](#page-118-0)

7. ICV matches depending on the [CanTSynRxIcvVerificationType](#page-119-0) parameter

<span id="page-66-5"></span>**[SWS\_CanTSyn\_00087]** dIf the validation of received Time Synchronization message is successful (refer to [\[SWS\\_CanTSyn\\_00086\]](#page-65-1)), the CanTSyn shall disassemble the message and forward the global time via StbM\_BusSetGlobalTime to StbM.c*[\(RS\\_-](#page-14-0)*

<span id="page-66-7"></span>**[SWS\_CanTSyn\_00206]** dIf the validation of the received Time Synchronization message has failed (refer to [\[SWS\\_CanTSyn\\_00086\]](#page-65-1)), the CanTSyn shall discard the received Time Synchronization message.c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_-](#page-15-2)*

<span id="page-66-6"></span>**[SWS\_CanTSyn\_00115]** dOn an invocation of StbM\_BusSetGlobalTime the pa-

<span id="page-66-3"></span>**[SWS\_CanTSyn\_00137]** dThe [CanTSyn](#page-8-1) shall support Time Validation, if [CanTSyn-](#page-90-0)

67 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• [CanTSynEnableTimeValidation](#page-94-3) for the Time Domain is enabled

rameter pathDelay of the measureDataPtr structure shall be set to 0.

[TimeValidationSupport](#page-90-0) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-13-6)*

• [CanTSynTimeValidationSupport](#page-90-0) is enabled and

[\[SWS\\_CanTSyn\\_00226\]](#page-61-1), [\[SWS\\_CanTSyn\\_00227\]](#page-61-2))

[CanTSynGlobalTimeDomainId](#page-94-2))

parameter

<span id="page-66-0"></span>**7.6 Time Recording**

c*[\(RS\\_TS\\_20034\)](#page-14-0)*

If

<span id="page-66-2"></span>**7.6.2 Time Validation**

<span id="page-66-4"></span>**[SWS\_CanTSyn\_00138]** d

*[20073\)](#page-15-2)*

of StbM\_TimeStampType.nanoseconds.

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-66-1"></span>**7.6.1 Global Time Precision Measurement**

*[TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-15-4) [RS\\_TS\\_20073\)](#page-15-2)*

3. D matches to the defined Time Domain range for each Type

[CanTSyn](#page-8-1) shall do time recording for Time Validation for that Time Domain

• and [CanTSyn](#page-8-1) is configured as Time Slave for that Time Domain,

• the sequence counter value from the transmitter (Time Master),

to [\[SWS\\_CanTSyn\\_00144\]](#page-54-0) and [\[SWS\\_CanTSyn\\_00145\]](#page-55-0))

• measureDataPtr→referenceLocalTimestamp and

• measureDataPtr→referenceGlobalTimestamp

to the function by the parameter measureDataPtr.

[\[SWS\\_CanTSyn\\_00137\]](#page-66-3) and [\[SWS\\_CanTSyn\\_00138\]](#page-66-4))

• time recording for Time Validation is enabled for a Time Domain (refer to

[CanTSyn](#page-8-1) shall call StbM\_CanSetSlaveTimingData upon successful reception of a

StbM\_CanSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-9-7)), which is required by StbM\_CanSetSlaveTimingData.

<span id="page-67-1"></span>**[SWS\_CanTSyn\_00140]** dUpon invocation of StbM\_CanSetSlaveTimingData

• the segment id of the physical channel on which the SYNC message has been received (refer to parameter [CanTSynGlobalTimeNetworkSegmentId](#page-94-4))

• T2VLT as syncIngressTimestamp for the SYNC message (refer to step 1 in [\[SWS\\_CanTSyn\\_00144\]](#page-54-0), [\[SWS\\_CanTSyn\\_00147\]](#page-55-2) and

• T0 + T4 as preciseOriginTimestamp received from the Time Master (refer

**Note:** The [CanTSyn](#page-8-1) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the [StbM](#page-8-2) via StbM\_CanSetSlaveTimingData internally (refer to [SWS\_StbM\_00471]

68 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

c*[\(RS\\_TS\\_00034\)](#page-13-6)*

FUP message.

c*[\(RS\\_TS\\_00034\)](#page-13-6)*

Struct members

in [\[5\]](#page-9-7)).

If

shall be passed as 0. c*[\(RS\\_TS\\_00034\)](#page-13-6)*

<span id="page-67-2"></span>**[SWS\_CanTSyn\_00141]** d

[CanTSyn](#page-8-1) shall pass following values

[\[SWS\\_CanTSyn\\_00148\]](#page-56-0)),

If

<span id="page-67-0"></span>**[SWS\_CanTSyn\_00139]** d

• time recording for Time Validation is enabled for a Time Domain (refer to

[CanTSyn](#page-8-1) shall call StbM\_CanSetMasterTimingData upon successful transmission

<span id="page-68-3"></span>**[SWS\_CanTSyn\_00142]** dUpon invocation of StbM\_CanSetMasterTimingData

• the segment id of the physical channel on which the SYNC message has been

• T1VLT as the syncEgressTimestamp of SYNC message (refer to [\[SWS\\_CanTSyn\\_00149\]](#page-40-0), [\[SWS\\_CanTSyn\\_00152\]](#page-41-1) and

• T0SYNC + (T1VLT - T0VLT) as precise preciseOriginTimestamp (refer to [\[SWS\\_CanTSyn\\_00149\]](#page-40-0), [\[SWS\\_CanTSyn\\_00151\]](#page-41-0), [\[SWS\\_CanTSyn\\_00152\]](#page-41-1)

<span id="page-68-1"></span>**[SWS\_CanTSyn\_00201]**{DRAFT} dIf security event reporting has been enabled for the CanTSyn module ([CanTSynEnableSecurityEventReporting](#page-88-1) = TRUE) the respective security events shall be reported to the IdsM [\[8\]](#page-9-10) via the interfaces defined in

The following table lists the security events which are standardized for the CanTSyn

5

69 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-68-6"></span><span id="page-68-5"></span>Failed to get freshness value from FvM 68

*Name Description ID* SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED ICV generation for a FUP or Extended OFS message has failed

SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED ICV verification of a FUP or Extended OFS message has failed

sent (refer to parameter [CanTSynGlobalTimeNetworkSegmentId](#page-94-4))

[\[SWS\\_CanTSyn\\_00137\]](#page-66-3) and [\[SWS\\_CanTSyn\\_00138\]](#page-66-4))

• the sequence counter as sent in the SYNC message

of a SYNC message). c*[\(RS\\_TS\\_00034\)](#page-13-6)*

c*[\(RS\\_TS\\_00034\)](#page-13-6)*

<span id="page-68-0"></span>**7.7 Security Events**

BSWGeneral [\[3\]](#page-9-5).c*[\(RS\\_Ids\\_00810\)](#page-13-7)*

together with their trigger conditions.

SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_

<span id="page-68-4"></span>AVAILABLE

[CanTSyn](#page-8-1) shall pass the following data

[\[SWS\\_CanTSyn\\_00153\]](#page-41-2)),

and [\[SWS\\_CanTSyn\\_00153\]](#page-41-2)),

to the function by the parameter measureDataPtr.

<span id="page-68-2"></span>**[SWS\_CanTSyn\_00204] Security events for CanTSyn** d

• and [CanTSyn](#page-8-1) is configured as Time Master for that Time Domain

AUTOSAR CP R23-11

66

67

<span id="page-69-4"></span>OFS and OFNS from the TimeMaster within (CanTSyn

4

The following table describes the context data which shall be reported for the respective

<span id="page-69-2"></span>**[SWS\_CanTSyn\_00205]**{DRAFT} **Context data of respective Security events of**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-9-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-69-3"></span>**[SWS\_CanTSyn\_00089] Definiton of development errors in module CanTSyn** d

<span id="page-69-9"></span><span id="page-69-8"></span><span id="page-69-7"></span><span id="page-69-5"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU CANTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state CANTSYN\_E\_UNINIT 0x02 A pointer is NULL CANTSYN\_E\_NULL\_POINTER 0x03 CanTSyn initialization failed CANTSYN\_E\_INIT\_FAILED 0x04 API called with invalid parameter CANTSYN\_E\_PARAM 0x05 Invalid Controller index CANTSYN\_E\_INV\_CTRL\_IDX 0x06

70 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

GlobalTimeFollowUpTimeout).

*Name Description ID*

SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR Failed to receive correct sequence of SYNC and FUP or

SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED Context Data (1 byte) - GlobalTimeDomainId SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED Context Data (1 byte) - GlobalTimeDomainId SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_AVAILABLE Context Data (1 byte) - GlobalTimeDomainId SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR Context Data (1 byte) - GlobalTimeDomainId

*Security Event Context Data*

c*[\(RS\\_Ids\\_00810\)](#page-13-7)*

security events:

c*[\(RS\\_Ids\\_00810\)](#page-13-7)*

BSW modules.

<span id="page-69-0"></span>**7.8 Error Classification**

the respective subsections below.

<span id="page-69-1"></span>**7.8.1 Development Errors**

<span id="page-69-6"></span>c*[\(SRS\\_BSW\\_00385\)](#page-16-1)*

**CanTSyn** d

AUTOSAR CP R23-11

69

<span id="page-70-4"></span>**[SWS\_CanTSyn\_91001] Definiton of runtime errors in module CanTSyn** d

<span id="page-70-5"></span>*Type of error Related error code Error value* No FV available from the FVM CANTSYN\_E\_FRESHNESSFAILURE 0x01

71 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-70-0"></span>**7.8.2 Runtime Errors**

c*[\(SRS\\_BSW\\_00385\)](#page-16-1)*

<span id="page-70-1"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-70-2"></span>**7.8.4 Production Errors**

There are no production errors.

<span id="page-70-3"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

<span id="page-71-0"></span>**8 API specification**

In this section all types included from the following files are listed:

Can Can\_GeneralTypes.h Can\_TimeStampType (draft)

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Eth Eth.h Eth\_RateDeviationStatusType (draft)

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_ResultType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Eth.h Eth\_RateDeviationType (draft)

StbM.h StbM\_VirtualLocalTimeType

Std\_Types.h Std\_VersionInfoType

<span id="page-71-5"></span>**[SWS\_CanTSyn\_00091] Definition of datatype CanTSyn\_ConfigType** d

<span id="page-71-6"></span>5

72 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Rte\_StbM\_Type.h StbM\_CanTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_CanTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

*Module Header File Imported Type*

<span id="page-71-4"></span>**[SWS\_CanTSyn\_00090] Definition of imported datatypes of module CanTSyn** d

<span id="page-71-1"></span>**8.1 Imported types**

ComStack\_Types

Csm

StbM

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-71-2"></span>**8.2 Type definitions**

*Kind* Structure

<span id="page-71-3"></span>**8.2.1 CanTSyn\_ConfigType**

*Name* CanTSyn\_ConfigType

*Elements* implementation specific

4

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-72-3"></span>**[SWS\_CanTSyn\_00092] Definition of datatype CanTSyn\_TransmissionModeType**

<span id="page-72-8"></span><span id="page-72-7"></span><span id="page-72-6"></span>CANTSYN\_TX\_ON – Transmission Enabled

*Range* CANTSYN\_TX\_OFF – Transmission Disabled

<span id="page-72-4"></span>**[SWS\_CanTSyn\_00093] Definition of API function CanTSyn\_Init** d

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over CAN.

<span id="page-72-5"></span>[const CanTSyn\\_ConfigType\\*](#page-71-6) configPtr

73 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

*Description* Handles the enabling and disabling of the transmission mode

*Description* This is the base type for the configuration of the Time Synchronization over CAN.

*Type* – *Comment* –

Synchronization over CAN.

<span id="page-72-0"></span>**8.2.2 CanTSyn\_TransmissionModeType**

*Name* CanTSyn\_TransmissionModeType

*Available via* CanTSyn.h

*Kind* Enumeration

*Available via* CanTSyn.h

<span id="page-72-1"></span>**8.3 Function definitions**

*Service Name* CanTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

*Syntax* void CanTSyn\_Init (

)

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-72-2"></span>**8.3.1 CanTSyn\_Init**

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

d

[CANTSYN\\_E\\_INIT\\_FAILED](#page-69-5) is reported as specified by [SWS\_BSW\_00050] in [\[3\]](#page-9-5). See

<span id="page-73-3"></span>**[SWS\_CanTSyn\_00094] Definition of API function CanTSyn\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-73-4"></span>**[SWS\_CanTSyn\_00095] Definition of API function CanTSyn\_SetTransmission**

Mode CANTSYN\_TX\_OFF CANTSYN\_TX\_ON

74 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-73-2"></span>[CanTSyn\\_TransmissionModeType](#page-72-8) Mode

<span id="page-73-5"></span>Std\_VersionInfoType\* versioninfo

section [7.2.2](#page-18-0) for details.

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

**Mode** d

*Available via* CanTSyn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-73-0"></span>**8.3.2 CanTSyn\_GetVersionInfo**

*Service Name* CanTSyn\_GetVersionInfo

)

<span id="page-73-1"></span>**8.3.3 CanTSyn\_SetTransmissionMode**

*Service Name* CanTSyn\_SetTransmissionMode

)

*Syntax* void CanTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the CAN channel

*Description* This API is used to turn on and off the TX capabilities of the CanTSyn.

*Syntax* void CanTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-74-4"></span>**[SWS\_CanTSyn\_00134]** dThe function [CanTSyn\\_SetTransmissionMode](#page-73-2) shall inform the [Det](#page-8-6), if development error detection is enabled (i.e., [CanTSynDevErrorDe](#page-88-2)[tect](#page-88-2) is set to TRUE) and if function call has failed because of the following reasons:

<span id="page-74-2"></span>**[SWS\_CanTSyn\_00096] Definition of callback function CanTSyn\_RxIndication** d

<span id="page-74-6"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

• Invalid CtrlIdx [\(CANTSYN\\_E\\_INV\\_CTRL\\_IDX\)](#page-69-6)

This is a list of functions provided for other modules.

• Invalid Mode [\(CANTSYN\\_E\\_PARAM\)](#page-69-7)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-2)*

<span id="page-74-0"></span>**8.4 Callback notifications**

<span id="page-74-1"></span>**8.4.1 CanTSyn\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

event of the CAN Driver.

[POINTER\)](#page-69-9)

*Sync/Async* Synchronous

*Service Name* CanTSyn\_RxIndication

*Syntax* void CanTSyn\_RxIndication (

)

<span id="page-74-5"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

• Invalid PDU ID [\(CANTSYN\\_E\\_INVALID\\_PDUID\)](#page-69-8)

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function [CanTSyn\\_RxIndication](#page-74-5) called by the CAN Interface and implemented by the [CanTSyn](#page-8-1) module. It is called in case of a receive indication

<span id="page-74-3"></span>**[SWS\_CanTSyn\_00097]** dThe callback function [CanTSyn\\_RxIndication](#page-74-5) shall inform the [Det](#page-8-6), if development error detection is enabled ([CanTSynDevErrorDetect](#page-88-2)

• [PduInfoPtr](#page-74-6) or SduDataPtr equals NULL\_PTR [\(CANTSYN\\_E\\_NULL\\_](#page-69-9)

75 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

is set to TRUE) and if function call has failed because of the following reasons:

• Until this service returns, the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. The CAN Interface guarantees that the number of configured bytes for this CanTSynRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use inter-

<span id="page-75-1"></span>**[SWS\_CanTSyn\_00099] Definition of callback function CanTSyn\_TxConfirmation**

<span id="page-75-4"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**Note:** The callback function [CanTSyn\\_TxConfirmation](#page-75-3) is called by the CAN Inter-

<span id="page-75-2"></span>**[SWS\_CanTSyn\_00100]** dThe callback function [CanTSyn\\_TxConfirmation](#page-75-3) shall inform the [Det](#page-8-6), if development error detection is enabled ([CanTSynDevErrorDetect](#page-88-2) is set to TRUE) and if the function call has failed because of the following reason:

• Invalid PDU ID [\(CANTSYN\\_E\\_INVALID\\_PDUID\)](#page-69-8), i.e., a PDU ID not configured

by parameter [CanTSynGlobalTimeMasterConfirmationHandleId](#page-111-2)

76 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-2)*

multiple CAN controller usage.

<span id="page-75-0"></span>**8.4.2 CanTSyn\_TxConfirmation**

*Service Name* CanTSyn\_TxConfirmation

)

*Syntax* void CanTSyn\_TxConfirmation (

<span id="page-75-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

face and implemented by the [CanTSyn](#page-8-1) module.

• The [CanTSyn](#page-8-1) module is initialized correctly.

rupt mode.

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

*Sync/Async* Synchronous

d

Caveats of [CanTSyn\\_RxIndication](#page-74-5):

• The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller usage.

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use inter-

<span id="page-76-1"></span>**[SWS\_CanTSyn\_91002]**{DRAFT} **Definition of API function CanTSyn\_IcvGenera-**

result Contains the result of the cryptographic operation.

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-2)*

Caveats of [CanTSyn\\_TxConfirmation](#page-75-3):

• The [CanTSyn](#page-8-1) module is initialized correctly.

<span id="page-76-0"></span>**8.4.3 CanTSyn\_IcvGenerationIndication**

)

*Service Name* CanTSyn\_IcvGenerationIndication (draft)

*Syntax* void CanTSyn\_IcvGenerationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

• jobId is invalid [\(CANTSYN\\_E\\_PARAM\)](#page-69-7)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-2)*

<span id="page-76-3"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the CanTSyn gets an indication and the result of ICV generation.

<span id="page-76-2"></span>**[SWS\_CanTSyn\_00202]**{DRAFT} dThe function [CanTSyn\\_IcvGenerationIndi](#page-76-3)[cation](#page-76-3) shall inform the DET, if development error detection is enabled ([CanTSynDe](#page-88-2)[vErrorDetect](#page-88-2) is set to TRUE) and if function call has failed because of the following

77 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

rupt mode.

**tionIndication** d

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

reasons:

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-77-0"></span>**8.4.4 CanTSyn\_IcvVerificationIndication**

)

*Service Name* CanTSyn\_IcvVerificationIndication (draft)

*Syntax* void CanTSyn\_IcvVerificationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

• jobId is invalid [\(CANTSYN\\_E\\_PARAM\)](#page-69-7)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-2)*

<span id="page-77-1"></span>**8.5 Scheduled functions**

<span id="page-77-4"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the CanTSyn gets an indication and the result of ICV verification.

<span id="page-77-3"></span>**[SWS\_CanTSyn\_00203]**{DRAFT} dThe function CanTSyn\_IcvVerificationIndication() shall inform the DET, if development error detection is enabled ([CanTSynDevEr](#page-88-2)[rorDetect](#page-88-2) is set to TRUE) and if function call has failed because of the following

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

78 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**tionIndication** d

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20073\)](#page-15-2)*

reasons:

reentrant.

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-77-2"></span>**[SWS\_CanTSyn\_91003]**{DRAFT} **Definition of API function CanTSyn\_IcvVerifica-**

result Contains the result of the cryptographic operation.

<span id="page-78-4"></span>**[SWS\_CanTSyn\_00102] Definition of scheduled function CanTSyn\_MainFunc-**

<span id="page-78-5"></span>**[SWS\_CanTSyn\_00103]** dThe frequency of invocations of [CanTSyn\\_MainFunc](#page-78-7)[tion](#page-78-7) is determined by the configuration parameter [CanTSynMainFunctionPe-](#page-89-1)

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-78-6"></span>**[SWS\_CanTSyn\_00105] Definition of mandatory interfaces in module CanTSyn** d

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

This section defines all interfaces, which are required to fulfill an optional functionality

79 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Time Base.

<span id="page-78-0"></span>**8.5.1 CanTSyn\_MainFunction**

*Service ID [hex]* 0x06

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

[riod](#page-89-1).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-78-7"></span>*Service Name* CanTSyn\_MainFunction

*Available via* CanTSyn\_SchM.h

<span id="page-78-1"></span>**8.6 Expected interfaces**

<span id="page-78-2"></span>**8.6.1 Mandatory interfaces**

ality of the module.

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

of the module.

<span id="page-78-3"></span>**8.6.2 Optional interfaces**

*Syntax* void CanTSyn\_MainFunction ( void )

*Description* Main function for cyclic call / resp. Timesync message transmission

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

**tion** d

service to activate egress time stamping on a

service to retrieve the current time value out of the

service to read back the egress time stamp on a dedicated message object. It needs to be called

service to reads back the ingress time stamp on a dedicated message object. It needs to be called

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

been configured then this callout shall be called.

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

security events with context data to the IdsM.

within the TxConfirmation() function.

within the RxIndication() function.

Polynomial 0x2F on Crc\_Length

generated with the given data.

location pointed by the result pointer.

is generated with the given data.

the Rx Time Tuple to the StbM.

Time Master to the StbM. **Tags:** atp.Status=draft

details to the StbM. **Tags:** atp.Status=draft

function call).

Offset Time and User Data.

dedicated message object. **Tags:** atp.Status=draft

HW registers.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

to by the MAC pointer.

IdsM.h This API is the application interface to report

<span id="page-79-0"></span>**[SWS\_CanTSyn\_00106] Definition of optional interfaces in module CanTSyn** d

CanIf\_EnableEgressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetCurrentTime (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetEgressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetIngressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

StbM\_CanSetMasterTimingData (draft) StbM\_CanTSyn.h Provides CAN Timesyn module specific data for a

StbM\_CanSetSlaveTimingData (draft) StbM\_CanTSyn.h Allows the CanTSyn Module to forward CAN specific

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

5

80 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Det\_ReportError Det.h Service to report development errors.

IdsM\_SetSecurityEventWithContext

Data

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

*API Function Header File Description*

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

current freshness value. **Tags:** atp.Status=draft

array, in big endian format. **Tags:** atp.Status=draft

the secured time sync message.

been initiated for transmission.

StbM.h This interface is used by the StbM to obtain the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

StbM\_GetRxFreshness (draft) StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness (draft) StbM.h This API returns the freshness value from the Most

StbM\_SPduTxConfirmation (draft) StbM.h This interface is used by the StbM to indicate that

81 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

*API Function Header File Description*

StbM\_GetTxFreshnessTruncData

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

(draft)

Can\_EnableEgressTimeStamp(Can\_HwHandleType)

<span id="page-81-0"></span>**9 Sequence diagrams**

«module» CanTSyn

<span id="page-81-1"></span>**9.1 Enable Egress Timestamping**

opt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == TRUE]

CanIf\_EnableEgressTimeStamp(PduIdType)

«module» CanIf

**Figure 9.1: Enable Egress Timestamping**

82 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

AUTOSAR CP R23-11

«module» Can

T0sync=seconds part of timeTuple->globalTime; T0sync\_ns=nanosecond part of timeTuple- >globalTime; T0vlt=timeTuplePtr->localTime

CanIf\_GetEgressTimeStamp(Std\_ReturnType, PduIdType,

CanTSyn\_TxConfirmation(SYNC)

CanIf\_Transmit(SYNC)

CanTSyn\_MainFunction()

T0diff = (T1vlt - T0vlt) - (TcurrentTime\_CAN - T1CAN)

TcurrentTime\_CAN=\*timeStampPtr

CanIf\_GetCurrentTime(Std\_ReturnType, uint8,

<span id="page-82-0"></span>**9.2 CAN Time Synchronization (Time Master)**

StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*,

«module» CanTSyn

«module» StbM

> - - -

-

-

 -

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

[Time Source of StbM == CAN controller free-running counter] [Time Source of StbM != CAN controller free-running counter]

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

StbM\_GetCurrentTime(Std\_ReturnType,

StbM\_UserDataType\*\*)

 # #

 ' ! \$

 - ! -

 -

 -

 -

 "#- -\$

[CanTSyn\_HardwareTimestampSupport == FALSE]

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

 %& --

alt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == TRUE]

alt Time Source of StbM

% --

 - 

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

> - -

# -

 - # "'- -

! \$

' # -

 ! - 

 

T4 = T0sync\_ns + T0diff

[T4 >= 1s]:

OVS = second portion of T4

SyncTimeNSec = nanosecond portion of T4

T0diff = T1vlt - T0vlt

T1VLT=\*localTimePtr

T1vlt=\*localTimePtr

T1vlt = T1CAN; T0diff = T1vlt - T0vlt

Can\_TimeStampType\*\*)

Can\_TimeStampType\*\*)

T1CAN =\*timeStampPtr

<span id="page-82-1"></span>()\*(+,( ,-+./+\*(0 -+ +(1 . 234(555

**Figure 9.2: CAN Time Synchronization (Time Master), Part 1**

83 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

AUTOSAR CP R23-11

«module» CanIf

CanIf\_Transmit(FUP)

measurementData={sequenceCounter, T1vlt, T0sync + T4, segmentId}

«module» CanTSyn


-

<span id="page-83-0"></span>**Figure 9.3: CAN Time Synchronization (Time Master), Part 2**

84 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

 

 

CanTSyn\_MainFunction()

-

StbM\_CanSetMasterTimingData(timeBaseId, &measurementData)

«module» StbM

opt

[Time Validation enabled]

AUTOSAR CP R23-11

«module» CanIf

) --

T0

T1vlt = \*localTimePtr; T2vlt = T1vlt; Tsrd = 0

' -

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

-

\*+

<span id="page-84-0"></span>**9.3 CAN Time Synchronization (Time Slave)**

 - -

( -

 - ( "#\$- -

! %

«module» CanIf

> - - -

alt Time Source of StbM

-

-

 &' --

alt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == FALSE]

> -

[Time Source of StbM != CAN controller free-running counter]

CanIf\_GetCurrentTime(Std\_ReturnType, uint8,

[Time Source of StbM == CAN controller free-running counter]

' (

> -!

CanTSyn\_RxIndication(FUP)

\$(-

!

 

<span id="page-84-1"></span>-./-01- 120340/-5 <sup>20</sup> 0-63 789-:::

**Figure 9.4: CAN Time Synchronization (Time Slave), Part 1**

85 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

; - 

-

T4

T2vlt = \*localTimePtr

T1vlt = \*timeStampPtr

T3vlt = \*timeStampPtr; Tsrd = T3vlt - T1vlt

T2vlt = T1vlt; Tsrd = 0

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

< <sup>=</sup> -

 (- 

>?&

+ (

, (

Can\_TimeStampType\*\*)

 ( -

-%  - ! 

CanTSyn\_RxIndication(SYNC)

 -

CanIf\_GetIngressTimeStamp(Std\_ReturnType, PduIdType, Can\_TimeStampType\*\*)

 -

 - "#\$- -%

[CanTSyn\_HardwareTimestampSupport == TRUE]

 -

«module» CanTSyn

AUTOSAR CP R23-11

«module» StbM

timeTuplePtr->globalTime = (T0+T4); timeTuplePtr->localTime = T2vlt

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeTupleType\*, const StbM\_UserDataType\*, const StbM\_MeasurementType\*)

measurementData= {sequenceCounter, T2vlt, T0+T4, 0, 0, segmentId}

StbM\_CanSetSlaveTimingData(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_CanTimeSlaveMeasurementType\*)

«module» CanTSyn

 
- 

**Figure 9.5: CAN Time Synchronization (Time Slave), Part 2**

86 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

 

CanTSyn\_MainFunction()

opt Time Validation enabled

-

«module» CanIf

AUTOSAR CP R23-11

«module» StbM

«module» StbM (Time Master): StbM

<span id="page-86-0"></span>**9.4 CAN Secure Time Synchronization (Time Master, Time Slave)**

CanTSyn\_RxIndication (SYNC)

Send SYNC message()

«module» CanTSyn (Time Slave): CanTSyn

«module» CanTSyn (Time Master): CanTSyn

CanTSyn\_MainFunction()

<<SWS / CDD>> FVM

«module» :Csm

> -

 

 

!

«module» StbM (Time Slave): StbM

StbM\_BusSetGlobalTime()

StbM\_GetRxFreshness()

CanTSync\_RxIndication(FUP)

Send FUP message()

Verify ICV in Followup\_Message()

CanTSyn\_IcvVerificationIndication()

 

AUTOSAR CP R23-11

«module» :Csm

" "#\$

!

 

%& ' !

! ( 

 

Compute T3VLT / T3CAN based on CanTSyn\_hardwareTimeStampSupportconfiguration()

**Figure 9.6: Secure Time Synchronization Sequence**

87 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CanTSyn\_MainFunction()

StbM\_SPduTxConfirmation()

Add ICV to FUP Message()

Generate ICV for FUP & SYNC data()

CanTSyn\_IcvGenerationIndication()

Construct the FUP Message()

StbM\_GetTxFreshnessTruncData()

CanTSyn\_MainFunction()

CanTSyn\_TxConfirmation (SYNC)

StbM\_GetCurrentTime()

Compute T4 and SyncTimeNSec() <<SWC / CDD>> FVM

 

<span id="page-87-0"></span>**10 Configuration specification**

<span id="page-87-1"></span>**10.1 How to read this chapter**

[CanTSyn](#page-8-1).

<span id="page-87-3"></span>**10.2.1 Variants**

<span id="page-87-4"></span>**10.2.2 CanTSyn**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-87-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-87-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-9-5).

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-87-5"></span>**[SWS\_CanTSyn\_00108]** dThe Time Synchronization over CAN shall support the con-

The module supports different post-build variants (previously known as post-build se-

**Description** Configuration of the Synchronized Time-base Manager (StbM) module with respect to global time handling on CAN.

88 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

figuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20038\)](#page-15-0)*

lectable configuration sets), but not post-build loadable configuration.

intend to leave Chapter [10.1](#page-87-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-126-1) specifies published information of the module [CanTSyn](#page-8-1).

<span id="page-87-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-71-0)

**SWS Item [ECUC\_CanTSyn\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-87-6"></span>**Module Name** CanTSyn

**Post-Build Variant Support** true

The CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the CanTSyn exists it is assumed that at least one global time

**Included Containers**

<span id="page-88-0"></span>**10.2.3 CanTSynGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_CanTSyn\_00003]**

**SWS Item [ECUC\_CanTSyn\_00002] Parameter Name** CanTSynDevErrorDetect **Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTSyn\_00055]**

**Parameter Name** CanTSynEnableSecurityEventReporting

**Container Name** CanTSynGeneral **Parent Container** [CanTSyn](#page-87-6)

**Container Name Multiplicity Scope / Dependency**

[CanTSynGeneral](#page-88-3) 1 This container holds the general parameters of the CAN-specific

[CanTSynGlobalTimeDomain](#page-94-1) 1..\* This represents the existence of a global time domain on CAN.

**Description** This container holds the general parameters of the CAN-specific Synchronized

<span id="page-88-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

5

89 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-88-1"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-88-3"></span>Time-base Manager

**Description** Switches the development error detection and notification on or off.

Synchronized Time-base Manager

domains and sub-domains.

domain exists.

<span id="page-89-2"></span>4

**Post-build time** –

**Description** Activate/Deactivate the hardware time stamping functionality of the CAN hardware.

**Link time** –

<span id="page-89-1"></span>**Post-build time** –

**Description** Schedule period of the main function CanTSyn\_MainFunction. Unit: [s].

**Link time** –

**Post-build time** –

<span id="page-89-0"></span>**Tags:** atp.Status=draft

**Description** Maximum number of SYNC message transmissions within one CanTSyn\_MainFunction

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

90 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

True: Timestamp is retrieved from the CAN hardware False: Timestamp is retrieved

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTSyn\_00019] Parameter Name** CanTSynMainFunctionPeriod

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_CanTSyn\_00088]**

**Parameter Name** CanTSynSyncTransmissionsPerCycle

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucFloatParamDef

**Value Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00054]**

**Parameter Name** CanTSynHardwareTimestampSupport

from the StbM

**Tags:** atp.Status=draft

<span id="page-90-0"></span>4

**Link time** –

**Post-build time** –

• true: Time Validation is enabled. • false: Time Validation is disabled

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (CanTSyn\_GetVersionInfo). True:

**Link time** –

**Post-build time** –

[CanTSynSecurityEventRefs](#page-92-1) 0..1 Container for the references to IdsMEvent elements representing

91 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTSyn\_00023] Parameter Name** CanTSynVersionInfoApi **Parent Container** [CanTSynGeneral](#page-88-3)

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00050] Parameter Name** CanTSynTimeValidationSupport

**Description** Switches support for Time Validation on or off.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

version information API activated False: version information API deactivated.

the security events that the CanTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if CanTSynEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be

extended by vendor-specific security events.

**Tags:** atp.Status=draft

CanTSynDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynMainFunctionPeriod: EcucFloatParamDef

CanTSynVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynTimeValidationSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynHardwareTimestampSupport: EcucBooleanParamDef

> lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

> > min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynSyncTransmissionsPerCycle: EcucIntegerParamDef

CanTSynEnableSecurityEventReporting: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

min = 0

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

**Figure 10.1: CanTSynGeneral**

92 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

+parameter

+parameter

+container

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-92-1"></span>that the CanTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if CanTSynEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

<span id="page-92-0"></span>**10.2.4 CanTSynSecurityEventRefs**

**Parent Container** [CanTSynGeneral](#page-88-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00057]**

**Parent Container** [CanTSynSecurityEventRefs](#page-92-1)

**Parameter Name** SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED

domain ID

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanTSyn\_00056] Container Name** CanTSynSecurityEventRefs

**SWS Item [ECUC\_CanTSyn\_00059]**

**Parent Container** [CanTSynSecurityEventRefs](#page-92-1)

**Type** Symbolic name reference to IdsMEvent

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Description** FV not available from FVM. Context data provides the respective domain ID.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** ICV generation for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

5

93 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name** SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_AVAILABLE

**Tags:** atp.Status=draft

4

**Description** ICV verification for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Failed to receive correct sequence of SYNC and FUP or OFS and OFNS from the Time Master within (CanTSynGlobalTimeFollowUpTimeout).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

94 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_CanTSyn\_00083]**

**Parent Container** [CanTSynSecurityEventRefs](#page-92-1)

**Parameter Name** SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00058]**

**Parent Container** [CanTSynSecurityEventRefs](#page-92-1)

**Parameter Name** SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED

domain ID.

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

<span id="page-94-0"></span>**10.2.5 CanTSynGlobalTimeDomain**

**Parent Container** [CanTSyn](#page-87-6)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_CanTSyn\_00052]**

**Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeNetworkSegmentId

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanTSyn\_00004] Container Name** CanTSynGlobalTimeDomain

**SWS Item [ECUC\_CanTSyn\_00051] Parameter Name** CanTSynEnableTimeValidation **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTSyn\_00005] Parameter Name** CanTSynGlobalTimeDomainId **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

<span id="page-94-2"></span>StbM.

**Description** This represents the existence of a global time domain on CAN. The CanTSyn module

hierarchy of domains and sub-domains.

**Description** Enables/disables time recording for Time Validation for a specific Time Domain.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the numerical identifier of the network on system level scope where this Global Time has been communicated on.

<span id="page-94-4"></span>5

95 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-94-1"></span>can administrate several global time domains at the same time that in itself form a

<span id="page-94-3"></span>If the CanTSyn exists it is assumed that at least one global time domain exists.

dependency: Only valid if CanTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the referenced Time Base in the

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches support for 16 Byte Timesync messages on or off (for CAN FD only)

**Link time** –

<span id="page-95-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Mandatory reference to the required synchronized time-base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Container Name Multiplicity Scope / Dependency**

<span id="page-95-1"></span>(depending on configuration)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0..1 The DataIDList for FUP messages ensures the identification of

authentication process.

5

96 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

data elements due to CRC calculation and message

• true: CAN FD support is active: use at least 16 byte for Timesync messages

• false: Classic CAN support is active: use always 8 byte for Timesync messages

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

[List](#page-100-1)

[CanTSynGlobalTimeFupDataID](#page-100-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00042] Parameter Name** CanTSynUseExtendedMsgFormat **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTSyn\_00022]**

**Parameter Name** CanTSynSynchronizedTimeBaseRef **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

parent container). If CanTSynGlobalTimeMaster container exists, the local ECU acts as a Time Master for the Time Domain.

data elements due to CRC calculation and message

container). If CanTSynGlobalTimeSlave container exists, the local ECU acts as a Time Slave for the Time Domain.

0..1 The DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation and message

0..1 The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message

authentication process.

authentication process.

authentication process.

4

[CanTSynGlobalTimeMaster](#page-106-1) 0..1 Configuration of a Time Master for a Time Domain (refer to

[CanTSynGlobalTimeOfsDataIDList](#page-102-1) 0..1 The DataIDList for OFS messages ensures the identification of

[CanTSynGlobalTimeSlave](#page-117-1) 0..1 Configuration of a Time Slave for a Time Domain (refer to parent

97 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

[List](#page-104-1)

[List](#page-97-1)

[CanTSynGlobalTimeOfnsDataID](#page-104-1)

[CanTSynGlobalTimeSyncDataID](#page-97-1)

+destination

upperMultiplicity = 1 CanTSynGlobalTimeFupDataIDList:

+subContainer

+parameter

upperMultiplicity = 1 CanTSynGlobalTimeOfnsDataIDList:

+parameter

+subContainer

+subContainer

CanTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynGlobalTimeDomainId: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynEnableTimeValidation: EcucBooleanParamDef

**Figure 10.2: CanTSynGlobalTimeDomain**

<span id="page-97-1"></span>5

98 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

lowerMultiplicity = 0

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-97-0"></span>**10.2.6 CanTSynGlobalTimeSyncDataIDList**

**SWS Item [ECUC\_CanTSyn\_00024]**

**Container Name** CanTSynGlobalTimeSyncDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucParamConfContainerDef

CanTSynUseExtendedMsgFormat: EcucBooleanParamDef

EcucParamConfContainerDef

CanTSynGlobalTimeSlave: EcucParamConfContainerDef

CanTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

4 **Description** The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication process.

**Link time** –

**Post-build time** –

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

**Pre-compile time** X All Variants

16 Element of the DataIDList for SYNC messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

CanTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.3: CanTSynGlobalTimeSyncDataIDList**

99 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[CanTSynGlobalTimeSyncDataID](#page-99-1)

**Configuration Parameters**

**Included Containers**

[ListElement](#page-99-1)

<span id="page-99-0"></span>**10.2.7 CanTSynGlobalTimeSyncDataIDListElement**

**Container Name** CanTSynGlobalTimeSyncDataIDListElement

**Parameter Name** CanTSynGlobalTimeSyncDataIDListIndex **Parent Container** [CanTSynGlobalTimeSyncDataIDListElement](#page-99-1)

**Description** Element of the DataIDList for SYNC messages ensures the identification of data

**Description** Index for the DataIDList for SYNC messages ensures the identification of data

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for SYNC messages ensures the identification of data elements

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

100 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-99-1"></span>elements due to CRC calculation and message authentication process.

elements due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Parent Container** [CanTSynGlobalTimeSyncDataIDList](#page-97-1)

**SWS Item [ECUC\_CanTSyn\_00028]**

**SWS Item [ECUC\_CanTSyn\_00029]**

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00030]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeSyncDataIDListValue **Parent Container** [CanTSynGlobalTimeSyncDataIDListElement](#page-99-1)

<span id="page-100-0"></span>**10.2.8 CanTSynGlobalTimeFupDataIDList**

**SWS Item [ECUC\_CanTSyn\_00025]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

[CanTSynGlobalTimeFupDataID](#page-101-1)

**Included Containers**

[ListElement](#page-101-1)

**Container Name** CanTSynGlobalTimeFupDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Container Name Multiplicity Scope / Dependency**

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDListElement: EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Description** The DataIDList for FUP messages ensures the identification of data elements due to CRC calculation and message authentication process.

**Link time** –

**Post-build time** –

<span id="page-100-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for FUP messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

CanTSynGlobalTimeFupDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeFupDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.4: CanTSynGlobalTimeFupDataIDList**

101 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

+parameter

<span id="page-101-0"></span>**10.2.9 CanTSynGlobalTimeFupDataIDListElement**

**Container Name** CanTSynGlobalTimeFupDataIDListElement

**Parameter Name** CanTSynGlobalTimeFupDataIDListIndex **Parent Container** [CanTSynGlobalTimeFupDataIDListElement](#page-101-1)

**Description** Element of the DataIDList for FUP messages ensures the identification of data

**Description** Index of the DataIDList for FUP messages ensures the identification of data elements

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for FUP messages ensures the identification of data elements

**Link time** –

**Post-build time** –

102 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

<span id="page-101-1"></span>elements due to CRC calculation and message authentication process.

**Parent Container** [CanTSynGlobalTimeFupDataIDList](#page-100-1)

**SWS Item [ECUC\_CanTSyn\_00031]**

**SWS Item [ECUC\_CanTSyn\_00032]**

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00033]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeFupDataIDListValue **Parent Container** [CanTSynGlobalTimeFupDataIDListElement](#page-101-1)

<span id="page-102-0"></span>**10.2.10 CanTSynGlobalTimeOfsDataIDList**

**SWS Item [ECUC\_CanTSyn\_00026]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[CanTSynGlobalTimeOfsDataIDList](#page-103-1)

**Configuration Parameters**

**Included Containers**

[Element](#page-103-1)

**Container Name** CanTSynGlobalTimeOfsDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Container Name Multiplicity Scope / Dependency**

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 16 upperMultiplicity = 16

lowerMultiplicity = 0 upperMultiplicity = 1

**Description** The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation and message authentication process.

**Link time** –

**Post-build time** –

<span id="page-102-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for OFS messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

CanTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.5: CanTSynGlobalTimeOfsDataIDList**

103 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-103-0"></span>**10.2.11 CanTSynGlobalTimeOfsDataIDListElement**

**Container Name** CanTSynGlobalTimeOfsDataIDListElement

**Parameter Name** CanTSynGlobalTimeOfsDataIDListIndex **Parent Container** [CanTSynGlobalTimeOfsDataIDListElement](#page-103-1)

**Description** Element of the DataIDList for OFS messages ensures the identification of data

**Description** Index of the DataIDList for OFS messages ensures the identification of data elements

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for OFS messages ensures the identification of data elements

**Link time** –

**Post-build time** –

104 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

<span id="page-103-1"></span>elements due to CRC calculation and message authentication process.

**Parent Container** [CanTSynGlobalTimeOfsDataIDList](#page-102-1)

**SWS Item [ECUC\_CanTSyn\_00034]**

**SWS Item [ECUC\_CanTSyn\_00035]**

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00036]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeOfsDataIDListValue **Parent Container** [CanTSynGlobalTimeOfsDataIDListElement](#page-103-1)

<span id="page-104-0"></span>**10.2.12 CanTSynGlobalTimeOfnsDataIDList**

**Container Name** CanTSynGlobalTimeOfnsDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**Container Name Multiplicity Scope / Dependency**

**Description** The DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation and message authentication process.

105 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Link time** –

**Post-build time** –

<span id="page-104-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for OFNS messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

**SWS Item [ECUC\_CanTSyn\_00041]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

[CanTSynGlobalTimeOfnsDataID](#page-105-1)

**Included Containers**

[ListElement](#page-105-1)

CanTSynGlobalTimeOfnsDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeOfnsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.6: CanTSynGlobalTimeOfnsDataIDList**

**Description** Element of the DataIDList for OFNS messages ensures the identification of data

<span id="page-105-1"></span>5

106 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

elements due to CRC calculation and message authentication process.

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDListElement: EcucParamConfContainerDef

<span id="page-105-0"></span>**10.2.13 CanTSynGlobalTimeOfnsDataIDListElement**

**Container Name** CanTSynGlobalTimeOfnsDataIDListElement

**Parameter Name** CanTSynGlobalTimeOfnsDataIDListIndex **Parent Container** [CanTSynGlobalTimeOfnsDataIDListElement](#page-105-1)

**Parent Container** [CanTSynGlobalTimeOfnsDataIDList](#page-104-1)

**SWS Item [ECUC\_CanTSyn\_00037]**

**SWS Item [ECUC\_CanTSyn\_00038]**

**Configuration Parameters**

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

4 **Description** Index of the DataIDList for OFNS messages ensures the identification of data elements

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-106-0"></span>**10.2.14 CanTSynGlobalTimeMaster**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CanTSyn\_00007] Container Name** CanTSynGlobalTimeMaster **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

Time Domain.

**SWS Item [ECUC\_CanTSyn\_00039]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeOfnsDataIDListValue **Parent Container** [CanTSynGlobalTimeOfnsDataIDListElement](#page-105-1)

**Type** EcucIntegerParamDef

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for OFNS messages ensures the identification of data elements

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Configuration of a Time Master for a Time Domain (refer to parent container). If Can

**Link time** –

**Post-build time** –

107 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

<span id="page-106-1"></span>TSynGlobalTimeMaster container exists, the local ECU acts as a Time Master for the

**SWS Item [ECUC\_CanTSyn\_00044] Parameter Name** CanTSynCyclicMsgResumeTime **Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_CanTSyn\_00015]**

**Type** EcucEnumerationParamDef

**Parameter Name** CanTSynGlobalTimeTxCrcSecured **Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**SWS Item [ECUC\_CanTSyn\_00045]**

**Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**Type** EcucFloatParamDef

**Parameter Name** CanTSynGlobalTimeDebounceTime

**Description** Defines the time where the 1st regular cycle time based message transmission takes

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a TX debounce time for SYNC, FUP, OFS and

**Link time** –

<span id="page-107-0"></span>**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

**Link time** –

**Post-build time** –

108 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-107-4"></span>place, after an immediate transmission before. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-107-3"></span>OFNS messages compared to a message before with the same PDU. Unit: seconds

<span id="page-107-1"></span>CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not supported.

<span id="page-107-2"></span>CRC\_SUPPORTED This represents a configuration where CRC is supported.

ICV\_NOT\_SUPPORTED The Timesync module shall not generate the ICV.

<span id="page-108-2"></span>ICV\_SUPPORTED The Timesync module shall generate the ICV.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-108-1"></span><span id="page-108-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_CanTSyn\_00111]**

**Type** EcucEnumerationParamDef

**Default value** [ICV\\_NOT\\_SUPPORTED](#page-108-1)

**SWS Item [ECUC\_CanTSyn\_00017] Parameter Name** CanTSynGlobalTimeTxPeriod **Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00043] Parameter Name** CanTSynImmediateTimeSync **Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**Parameter Name** CanTSynGlobalTimeTxIcvSecured **Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**Description** This parameter controls whether or not ICV generation shall be supported.

**Link time** –

<span id="page-108-3"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Can

**Link time** –

**Post-build time** –

109 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

**Description** This represents configuration of the TX period. Unit: seconds

<span id="page-108-4"></span>TSyn\_MainFunction().

**Tags:** atp.Status=draft

supposed to contain the global time information.

0..1 This container collects configuration that shall be used for ICV

**Included Containers**

[CanTSynGlobalTimeTxIcv](#page-112-1)

[Generation](#page-112-1)

**Container Name Multiplicity Scope / Dependency**

[CanTSynGlobalTimeMasterPdu](#page-111-3) 1 This container encloses the configuration of the PDU that is

generation.

110 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

CanTSynGlobalTimeTxPeriod: EcucFloatParamDef

CanTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

CanTSynImmediateTimeSync: EcucBooleanParamDef

CanTSynCyclicMsgResumeTime: EcucFloatParamDef

CanTSynGlobalTimeDebounceTime: EcucFloatParamDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynGlobalTimeTxIcvSecured: EcucEnumerationParamDef defaultValue = ICV\_NOT\_SUPPORTED

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: CanTSynGlobalTimeMaster**

111 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

min = 0 max = 4

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R23-11

CRC\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

ICV\_SUPPORTED: EcucEnumerationLiteralDef

ICV\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-111-0"></span>**10.2.15 CanTSynGlobalTimeMasterPdu**

**SWS Item [ECUC\_CanTSyn\_00009] Container Name** CanTSynGlobalTimeMasterPdu **Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**SWS Item [ECUC\_CanTSyn\_00008]**

**Parent Container** [CanTSynGlobalTimeMasterPdu](#page-111-3)

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00027] Parameter Name** CanTSynGlobalTimePduRef **Parent Container** [CanTSynGlobalTimeMasterPdu](#page-111-3)

**Description** This container encloses the configuration of the PDU that is supposed to contain the

**Description** This represents the handle ID of the PDU that contains the global time information.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

112 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The global time master of a global time domain acts as the sender of the Pdu while all

<span id="page-111-3"></span><span id="page-111-2"></span>global time information.

**Parameter Name** CanTSynGlobalTimeMasterConfirmationHandleId

<span id="page-111-1"></span>withAuto = true

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimePduRef: EcucReferenceDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.8: CanTSynGlobalTimePdu**

**Description** This container collects configuration that shall be used for ICV generation.

<span id="page-112-1"></span>5

113 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynGlobalTimeMasterConfirmationHandleId: EcucIntegerParamDef

+parameter +destination

<span id="page-112-0"></span>**10.2.16 CanTSynGlobalTimeTxIcvGeneration**

**Container Name** CanTSynGlobalTimeTxIcvGeneration

**SWS Item [ECUC\_CanTSyn\_00060]**

**Parent Container** [CanTSynGlobalTimeMaster](#page-106-1)

**Post-Build Variant Multiplicity** false

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true AUTOSAR CP R23-11

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-113-1"></span>ICV\_MAC Symmetric cryptography selection for the ICV generation.

<span id="page-113-2"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous behavior).

A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Length of ICV to be transmitted within Follow\_Up Message on the bus (in bytes).

5

114 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-113-3"></span>**Tags:** atp.Status=draft

<span id="page-113-0"></span>4

**Link time** – **Post-build time** –

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Tags:** atp.Status=draft

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_CanTSyn\_00063] Parameter Name** CanTSynIcvTxLength

**Type** EcucIntegerParamDef

**Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-112-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00065] Parameter Name** CanTSynIcvGenerationTimeout **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-112-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00062] Parameter Name** CanTSynIcvGenerationBase

**Type** EcucEnumerationParamDef

**Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-112-1)

<span id="page-114-1"></span>4

**Link time** –

**Post-build time** –

**Description** This parameter specifies the number of authentication build attempts that are to be

set, then only one ICV build attempt is done.

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

115 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-114-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

carried out when the generation of the ICV failed for a given FUP message. If zero is

**Range** 0 .. 54 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00064] Parameter Name** CanTSynIcvGenerationJobRef **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-112-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00061] Parameter Name** CanTSynIcvGenerationFvIdRef **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-112-1)

**SWS Item [ECUC\_CanTSyn\_00086]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynTxAuthenticationBuildAttempts **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-112-1)

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

116 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

+literal

+literal

CanTSynIcvGenerationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

+reference +destination

CanTSynIcvGenerationBase: EcucEnumerationParamDef

CanTSynIcvGenerationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

+reference +destination

CanTSynTxAuthenticationBuildAttempts: EcucIntegerParamDef

CanTSynIcvTxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynIcvGenerationTimeout: EcucFloatParamDef

**Figure 10.9: CanTSynGlobalTimeTxIcvGeneration**

117 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

min = 0 max = 54 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

ICV\_MAC: EcucEnumerationLiteralDef

(from StbM)

StbMFreshnessValue: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

ICV\_SIGNATURE: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

<span id="page-117-0"></span>**10.2.17 CanTSynGlobalTimeSlave**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00053]**

**Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Parameter Name** CanTSynGlobalTimeSequenceCounterHysteresis

**SWS Item [ECUC\_CanTSyn\_00068]**

**Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Type** EcucFloatParamDef

**Parameter Name** CanTSynGlobalTimeRxDebounceTime

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_CanTSyn\_00012] Container Name** CanTSynGlobalTimeSlave **Parent Container** [CanTSynGlobalTimeDomain](#page-94-1)

**SWS Item [ECUC\_CanTSyn\_00006]**

**Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Type** EcucFloatParamDef

**Parameter Name** CanTSynGlobalTimeFollowUpTimeout

<span id="page-117-2"></span>Unit:seconds

Time Domain.

**Description** Configuration of a Time Slave for a Time Domain (refer to parent container). If Can

**Link time** –

**Post-build time** –

**Description** Rx timeout for the follow-up message. This is only relevant for selected bus systems

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a RX debounce time for the Sync and FUP, OFS

**Link time** –

**Post-build time** –

<span id="page-117-4"></span>5

118 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

<span id="page-117-3"></span>and OFNS. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-117-1"></span>TSynGlobalTimeSlave container exists, the local ECU acts as a Time Slave for the

valid message pairs that are required by the Time Slave while being in Timeout state

4 **Description** CanTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Pre-compile time** X All Variants

<span id="page-118-4"></span>Sequence Counter between two SYNC resp. two OFS messages.

**Pre-compile time** X All Variants

<span id="page-118-2"></span>CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only Time

<span id="page-118-3"></span>CRC\_OPTIONAL The Timesync module accepts only Time

5

119 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

are ignored.

messages are ignored.

<span id="page-118-0"></span>Synchronization messages, which are CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

<span id="page-118-1"></span>Synchronization messages, which are not CRC secured. All other Time Synchronization

Synchronization messages which are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization messages

until a Time Tuple is forwarded to the StbM.

**Link time** –

**Post-build time** –

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap of the

**Link time** –

**Post-build time** –

**Description** Definition of whether or not validation of the CRC is supported.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_CanTSyn\_00021] Parameter Name** CanTSynRxCrcValidated **Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_CanTSyn\_00011]**

**Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeSequenceCounterJumpWidth

**Type** EcucIntegerParamDef

Synchronization messages, which are CRC secured and have the correct CRC. All other Time Synchronization messages are ignored.

<span id="page-119-0"></span>Synchronization messages, which are ICV secured (without actually validating the ICV) and those which are not ICV secured. That means, the Timesync module ignores the ICV.

Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

<span id="page-119-1"></span>**Tags:** atp.Status=draft

messages are ignored. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 This container collects configuration required for ICV verification.

supposed to contain the global time information.

<span id="page-119-5"></span>4

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV verification shall be supported.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Included Containers**

[Verification](#page-121-2)

[CanTSynGlobalTimeRxIcv](#page-121-2)

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00075] Parameter Name** CanTSynRxIcvVerificationType **Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

CRC\_VALIDATED The Timesync module accepts only Time

<span id="page-119-2"></span>ICV\_IGNORED The Timesync module accepts Time

ICV\_NOT\_VERIFIED The Timesync module accepts only Time

<span id="page-119-3"></span>ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

<span id="page-119-4"></span>ICV\_VERIFIED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[CanTSynGlobalTimeSlavePdu](#page-121-3) 1 This container encloses the configuration of the PDU that is

120 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

upperMultiplicity = 1 CanTSynGlobalTimeFollowUpTimeout:

+parameter

+literal

+literal

+subContainer

+literal

+literal

upperMultiplicity = 1 CanTSynGlobalTimeRxDebounceTime:

+parameter

+literal

+literal

+literal

+literal

upperMultiplicity = 1 CanTSynGlobalTimeSlavePdu:

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_IGNORED: EcucEnumerationLiteralDef

CanTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

CanTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynRxIcvVerificationType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.10: CanTSynGlobalTimeSlave**

121 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1

+parameter

+subContainer

+parameter

+parameter

+parameter

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

EcucFloatParamDef

CanTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ICV\_IGNORED: EcucEnumerationLiteralDef

ICV\_VERIFIED: EcucEnumerationLiteralDef

ICV\_NOT\_VERIFIED: EcucEnumerationLiteralDef

ICV\_OPTIONAL: EcucEnumerationLiteralDef

EcucFloatParamDef

min = 0.0 lowerMultiplicity = 1

min = 0 max = 4 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-121-0"></span>**10.2.18 CanTSynGlobalTimeSlavePdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-121-1"></span>**10.2.19 CanTSynGlobalTimeRxIcvVerification**

**Container Name** CanTSynGlobalTimeRxIcvVerification

**SWS Item [ECUC\_CanTSyn\_00076]**

**Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00027] Parameter Name** CanTSynGlobalTimePduRef **Parent Container** [CanTSynGlobalTimeSlavePdu](#page-121-3)

**SWS Item [ECUC\_CanTSyn\_00014] Container Name** CanTSynGlobalTimeSlavePdu **Parent Container** [CanTSynGlobalTimeSlave](#page-117-1)

**SWS Item [ECUC\_CanTSyn\_00013]**

**Parameter Name** CanTSynGlobalTimeSlaveHandleId **Parent Container** [CanTSynGlobalTimeSlavePdu](#page-121-3)

**Description** This container encloses the configuration of the PDU that is supposed to contain the

**Description** This represents the handle ID of the PDU that contains the global time information.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

<span id="page-121-2"></span>5

122 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The global time master of a global time domain acts as the sender of the Pdu while all

withAuto = true

<span id="page-121-3"></span>global time information.

4

**Link time** –

**Post-build time** –

**Description** Length of ICV to be used for verification of received ICV within FUP Message in Bytes.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter specifies the number of ICV verification attempts that are to be carried

**Pre-compile time** X All Variants

only one ICV verification attempt is done.

**Link time** –

**Post-build time** –

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

<span id="page-122-0"></span>5

123 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-122-1"></span>out when the verification of the ICV failed for a given FUP message. If zero is set, then

**Pre-compile time** X All Variants

**Description** This container collects configuration required for ICV verification. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_CanTSyn\_00079] Parameter Name** CanTSynIcvRxLength

**Type** EcucIntegerParamDef

**Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 54 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00078] Parameter Name** CanTSynIcvVerificationBase

**Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**SWS Item [ECUC\_CanTSyn\_00082] Parameter Name** CanTSynIcvVerificationAttempts **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**Type** EcucIntegerParamDef

**Configuration Parameters**

<span id="page-123-0"></span>ICV\_MAC Symmetric cryptography selection for the ICV verification.

<span id="page-123-1"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV verification.

**Tags:** atp.Status=draft

<span id="page-123-2"></span>**Tags:** atp.Status=draft

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous behavior).

A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

<span id="page-123-3"></span>carried out when the verification of the ICV failed for a given FUP message. If zero is

**Link time** –

**Post-build time** –

**Description** This parameter specifies the number of authentication build attempts that are to be

**Link time** –

**Post-build time** –

124 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00084]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynRxAuthenticationBuildAttempts **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00081] Parameter Name** CanTSynIcvVerificationTimeout **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_CanTSyn\_00077] Parameter Name** CanTSynIcvVerificationFvIdRef **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTSyn\_00080] Parameter Name** CanTSynIcvVerificationJobRef **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-121-2)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

125 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-124-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

+destination

+literal

+literal

+destination

CanTSynIcvVerificationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynIcvVerificationBase: EcucEnumerationParamDef

CanTSynIcvVerificationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynIcvRxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynIcvVerificationTimeout: EcucFloatParamDef

CanTSynIcvVerificationAttempts: EcucIntegerParamDef

CanTSynRxAuthenticationBuildAttempts: EcucIntegerParamDef

**Figure 10.11: CanTSynGlobalTimerxIcvVerification**

126 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

min = 0 max = 54 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R23-11

ICV\_MAC: EcucEnumerationLiteralDef

ICV\_SIGNATURE: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

<span id="page-126-2"></span>**[SWS\_CanTSyn\_CONSTR\_00001]**{DRAFT} dIf the CSM job used to generate ICV is configured in synchronous behaviour, the [CanTSynIcvGenerationTimeout](#page-113-3) shall

<span id="page-126-3"></span>**[SWS\_CanTSyn\_CONSTR\_00002]**{DRAFT} dIf the CSM job used to verify ICV is configured in synchronous behavior, the [CanTSynIcvVerificationTimeout](#page-123-2) shall be

127 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

For details, refer to the chapter 10.3 "Published Information" in [\[3\]](#page-9-5).

<span id="page-126-0"></span>**10.3 Constraints**

be set to 0.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

set to 0.c*[\(RS\\_TS\\_20073\)](#page-15-2)*

<span id="page-126-1"></span>**10.4 Published Information**

<span id="page-127-0"></span>**A Not applicable requirements**

*20075)*

<span id="page-127-1"></span>**[SWS\_CanTSyn\_NA\_00999]** dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-9-3) are not applicable to [CanTSyn](#page-8-1), because they refer either to network types other than CAN or to the Time Base Manager module.c*(RS\_TS\_00002, RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00007, RS\_TS\_00008, RS\_TS\_00009, RS\_TS\_00010, RS\_TS\_00011, RS\_TS\_00012, RS\_TS\_00013, RS\_- TS\_00014, RS\_TS\_00015, RS\_TS\_00016, RS\_TS\_00017, RS\_TS\_00018, RS\_- TS\_00019, RS\_TS\_00021, RS\_TS\_00024, RS\_TS\_00025, RS\_TS\_00026, RS\_- TS\_00027, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00032, RS\_- TS\_00033, RS\_TS\_00035, RS\_TS\_00036, RS\_TS\_00037, RS\_TS\_00038, RS\_- TS\_00039, RS\_TS\_00040, RS\_TS\_00041, RS\_TS\_00042, RS\_TS\_00043, RS\_- TS\_20039, RS\_TS\_20040, RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20043, RS\_- TS\_20044, RS\_TS\_20045, RS\_TS\_20046, RS\_TS\_20047, RS\_TS\_20048, RS\_- TS\_20051, RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054, RS\_TS\_20058, RS\_- TS\_20059, RS\_TS\_20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_20063, RS\_- TS\_20066, RS\_TS\_20069, RS\_TS\_20071, RS\_TS\_20072, RS\_TS\_20074, RS\_TS\_-*

128 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-128-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

[CanTSyn\\_00231\]](#page-35-3) [\[SWS\\_CanTSyn\\_00232\]](#page-36-1) [\[SWS\\_CanTSyn\\_00233\]](#page-36-2)

**AUTOSAR Release R23-11**

<span id="page-128-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-128-3"></span>**B.1.2 Changed Specification Items in R23-11**

[CanTSyn\\_NA\\_00999\]](#page-127-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-128-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_CanTSyn\\_00207\]](#page-49-4) [\[SWS\\_CanTSyn\\_00208\]](#page-52-5) [\[SWS\\_CanTSyn\\_00209\]](#page-52-6) [\[SWS\\_-](#page-46-4) [CanTSyn\\_00210\]](#page-46-4) [\[SWS\\_CanTSyn\\_00211\]](#page-46-5) [\[SWS\\_CanTSyn\\_00212\]](#page-46-6) [\[SWS\\_-](#page-46-7) [CanTSyn\\_00213\]](#page-46-7) [\[SWS\\_CanTSyn\\_00214\]](#page-46-8) [\[SWS\\_CanTSyn\\_00215\]](#page-65-2) [\[SWS\\_-](#page-65-3) [CanTSyn\\_00216\]](#page-65-3) [\[SWS\\_CanTSyn\\_00217\]](#page-65-4) [\[SWS\\_CanTSyn\\_00218\]](#page-65-5) [\[SWS\\_-](#page-65-6) [CanTSyn\\_00219\]](#page-65-6) [\[SWS\\_CanTSyn\\_00220\]](#page-39-4) [\[SWS\\_CanTSyn\\_00221\]](#page-59-0) [\[SWS\\_-](#page-59-1) [CanTSyn\\_00222\]](#page-59-1) [\[SWS\\_CanTSyn\\_00223\]](#page-60-0) [\[SWS\\_CanTSyn\\_00224\]](#page-60-1) [\[SWS\\_-](#page-61-0) [CanTSyn\\_00225\]](#page-61-0) [\[SWS\\_CanTSyn\\_00226\]](#page-61-1) [\[SWS\\_CanTSyn\\_00227\]](#page-61-2) [\[SWS\\_-](#page-37-3) [CanTSyn\\_00228\]](#page-37-3) [\[SWS\\_CanTSyn\\_00229\]](#page-37-4) [\[SWS\\_CanTSyn\\_00230\]](#page-37-5) [\[SWS\\_-](#page-35-3)

[\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00015\]](#page-21-0) [\[SWS\\_CanTSyn\\_00016\]](#page-21-1) [\[SWS\\_-](#page-21-2) [CanTSyn\\_00017\]](#page-21-2) [\[SWS\\_CanTSyn\\_00018\]](#page-22-0) [\[SWS\\_CanTSyn\\_00028\]](#page-30-3) [\[SWS\\_-](#page-31-1) [CanTSyn\\_00031\]](#page-31-1) [\[SWS\\_CanTSyn\\_00033\]](#page-31-2) [\[SWS\\_CanTSyn\\_00038\]](#page-32-3) [\[SWS\\_-](#page-33-0) [CanTSyn\\_00041\]](#page-33-0) [\[SWS\\_CanTSyn\\_00042\]](#page-34-5) [\[SWS\\_CanTSyn\\_00064\]](#page-49-0) [\[SWS\\_-](#page-51-1) [CanTSyn\\_00068\]](#page-51-1) [\[SWS\\_CanTSyn\\_00069\]](#page-51-3) [\[SWS\\_CanTSyn\\_00070\]](#page-51-4) [\[SWS\\_-](#page-59-3) [CanTSyn\\_00078\]](#page-59-3) [\[SWS\\_CanTSyn\\_00079\]](#page-59-4) [\[SWS\\_CanTSyn\\_00086\]](#page-65-1) [\[SWS\\_-](#page-71-4) [CanTSyn\\_00090\]](#page-71-4) [\[SWS\\_CanTSyn\\_00111\]](#page-26-0) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_-](#page-51-2) [CanTSyn\\_00114\]](#page-51-2) [\[SWS\\_CanTSyn\\_00118\]](#page-37-2) [\[SWS\\_CanTSyn\\_00119\]](#page-38-0) [\[SWS\\_-](#page-38-1) [CanTSyn\\_00120\]](#page-38-1) [\[SWS\\_CanTSyn\\_00121\]](#page-39-2) [\[SWS\\_CanTSyn\\_00122\]](#page-39-3) [\[SWS\\_-](#page-35-0) [CanTSyn\\_00123\]](#page-35-0) [\[SWS\\_CanTSyn\\_00124\]](#page-35-1) [\[SWS\\_CanTSyn\\_00125\]](#page-35-2) [\[SWS\\_-](#page-24-1) [CanTSyn\\_00126\]](#page-24-1) [\[SWS\\_CanTSyn\\_00127\]](#page-24-2) [\[SWS\\_CanTSyn\\_00128\]](#page-24-3) [\[SWS\\_-](#page-25-1) [CanTSyn\\_00129\]](#page-25-1) [\[SWS\\_CanTSyn\\_00139\]](#page-67-0) [\[SWS\\_CanTSyn\\_00141\]](#page-67-2) [\[SWS\\_-](#page-59-5) [CanTSyn\\_00143\]](#page-59-5) [\[SWS\\_CanTSyn\\_00147\]](#page-55-2) [\[SWS\\_CanTSyn\\_00148\]](#page-56-0) [\[SWS\\_-](#page-22-1) [CanTSyn\\_00155\]](#page-22-1) [\[SWS\\_CanTSyn\\_00156\]](#page-23-4) [\[SWS\\_CanTSyn\\_00157\]](#page-26-2) [\[SWS\\_-](#page-27-0) [CanTSyn\\_00158\]](#page-27-0) [\[SWS\\_CanTSyn\\_00159\]](#page-31-4) [\[SWS\\_CanTSyn\\_00160\]](#page-33-3) [\[SWS\\_-](#page-44-8) [CanTSyn\\_00168\]](#page-44-8) [\[SWS\\_CanTSyn\\_00175\]](#page-45-6) [\[SWS\\_CanTSyn\\_00177\]](#page-46-3) [\[SWS\\_-](#page-49-2) [CanTSyn\\_00182\]](#page-49-2) [\[SWS\\_CanTSyn\\_00183\]](#page-49-3) [\[SWS\\_CanTSyn\\_00193\]](#page-63-3) [\[SWS\\_-](#page-64-6) [CanTSyn\\_00200\]](#page-64-6) [\[SWS\\_CanTSyn\\_00204\]](#page-68-2) [\[SWS\\_CanTSyn\\_00205\]](#page-69-2) [\[SWS\\_-](#page-127-1)

129 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-129-0"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-129-1"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-129-2"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-129-3"></span>**B.1.6 Deleted Constraints in R23-11**

130 of 130 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_CONSTR\\_00002\]](#page-126-3)

[SWS\_CanTSyn\_00192]

none

none