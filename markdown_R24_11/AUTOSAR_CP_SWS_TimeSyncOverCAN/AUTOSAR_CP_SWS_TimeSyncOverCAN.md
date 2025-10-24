• Offset Time Domains removed

• Static link delay on CAN added

counter validation

• Changed lower layer from CanIf to

• CRC calculation specification corrected

• Clarification of / refinement of sequence

• Clarification of / refinement of Timesync message transmission and debouncing

• Incorporation of validation findings for "Secured Time Synchronization"

• Support for "Secured Time Synchronization" added

reception delay

validation

5

1 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• Support for rate corrected Sync

• CAN HW timestamping added

• Minor content changes, clarifications

• Hysteresis added for sequence counter

Synchronization over CAN

**Document Title** Specification of Time

**Document Change History**

LSduR

behavior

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

**Document Identification No** 674

• Time Validation updated for gateways

• Time out handling of Synchronized and Offset Time messages corrected

• Post build variant value corrected for CanTSynGlobalTimeMasterConfirma-

CanTSynGlobalTimeSlaveHandleId

• Clarification regarding messages with

• Clarification regarding cyclic operation

• Clarification regarding transmission and

• Changed Document Status from Final to

• Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For

tionHandleId and

• Time Validation (draft)

stuck sequence counter

reception of User Bytes

published

added

5

2 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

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

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

4

3 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• Initial Release

AUTOSAR Release Management

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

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

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-17-0) 18

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Module Handling](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Interrupt Handling](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Initialization](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.3 Error Handling](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Message Format](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1 SYNC and FUP Message](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [7.4 Acting as Time Master](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.1 SYNC and FUP message processing](#page-28-0) . . . . . . . . . . . . . 29 [7.4.2 Transmission mode](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.3 Debouncing of Timesync message transmission](#page-31-1) . . . . . . . 32 [7.4.3.1 Debouncing per PDU](#page-31-2) . . . . . . . . . . . . . . . . . . 32 [7.4.3.2 Debouncing across multiple domains and busses](#page-33-0) . . 34 [7.4.4 Immediate Time Synchronization](#page-34-0) . . . . . . . . . . . . . . . . 35

[7.4.5 Calculation and Assembling of Time Synchronization Mes-](#page-36-0)

[7.5 Acting as Time Slave](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.5.1 SYNC and FUP message processing](#page-48-0) . . . . . . . . . . . . . 49

5 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[sages](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37

[7.4.5.1 Global Time Calculation](#page-37-0) . . . . . . . . . . . . . . . . 38 [7.4.5.2 OVS Calculation](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [7.4.5.3 SGW Calculation](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42 [7.4.5.4 Sequence Counter Calculation](#page-41-1) . . . . . . . . . . . . 42 [7.4.5.5 CRC Calculation](#page-41-2) . . . . . . . . . . . . . . . . . . . . 42 [7.4.5.6 ICV Generation](#page-43-0) . . . . . . . . . . . . . . . . . . . . . 44 [7.4.5.7 Message Assembling](#page-47-0) . . . . . . . . . . . . . . . . . . 48

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[7.5.2 Validation and Disassembling of Time Synchronization Mes-](#page-51-0)

[7.6 Time Recording](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.6.1 Global Time Precision Measurement](#page-67-1) . . . . . . . . . . . . . . 68 [7.6.2 Time Validation](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.7 Security Events](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.8 Error Classification](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.8.1 Development Errors](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . 73 [7.8.2 Runtime Errors](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.8.3 Production Errors](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.8.4 Extended Production Errors](#page-73-2) . . . . . . . . . . . . . . . . . . . 74

[8 API specification](#page-74-0) 75

[9 Sequence diagrams](#page-85-0) 86

[10 Configuration specification](#page-91-0) 92

6 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[10.1 How to read this chapter](#page-91-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[9.1 Enable Egress Timestamping](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . 86 [9.2 CAN Time Synchronization \(Time Master\)](#page-86-0) . . . . . . . . . . . . . . . . 87 [9.3 CAN Time Synchronization \(Time Slave\)](#page-88-0) . . . . . . . . . . . . . . . . . 89 [9.4 CAN Secure Time Synchronization \(Time Master, Time Slave\)](#page-90-0) . . . . . 91

[8.1 Imported types](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [8.2 Type definitions](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.2.1 CanTSyn\\_ConfigType](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . 76 [8.2.2 CanTSyn\\_TransmissionModeType](#page-75-2) . . . . . . . . . . . . . . . 76 [8.3 Function definitions](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.1 CanTSyn\\_Init](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.2 CanTSyn\\_GetVersionInfo](#page-76-2) . . . . . . . . . . . . . . . . . . . . 77 [8.3.3 CanTSyn\\_SetTransmissionMode](#page-77-0) . . . . . . . . . . . . . . . . 78 [8.4 Callback notifications](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.4.1 CanTSyn\\_RxIndication](#page-78-1) . . . . . . . . . . . . . . . . . . . . . 79 [8.4.2 CanTSyn\\_TxConfirmation](#page-79-0) . . . . . . . . . . . . . . . . . . . 80 [8.4.3 CanTSyn\\_IcvGenerationIndication](#page-80-0) . . . . . . . . . . . . . . . 81 [8.4.4 CanTSyn\\_IcvVerificationIndication](#page-81-0) . . . . . . . . . . . . . . . 82 [8.5 Scheduled functions](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.5.1 CanTSyn\\_MainFunction](#page-82-1) . . . . . . . . . . . . . . . . . . . . . 83 [8.6 Expected interfaces](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.1 Mandatory interfaces](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . 83 [8.6.2 Optional interfaces](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . 84

[sages](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[7.5.2.1 Global Time Calculation](#page-52-0) . . . . . . . . . . . . . . . . 53 [7.5.2.2 OVS Consideration](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [7.5.2.3 SGW Calculation](#page-56-1) . . . . . . . . . . . . . . . . . . . . 57 [7.5.2.4 Sequence Counter Validation](#page-56-2) . . . . . . . . . . . . . 57 [7.5.2.5 CRC Validation](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [7.5.2.6 ICV Verification](#page-62-0) . . . . . . . . . . . . . . . . . . . . . 63 [7.5.2.7 Message Disassembling](#page-66-0) . . . . . . . . . . . . . . . . 67

[10.2 Containers and configuration parameters](#page-91-2) . . . . . . . . . . . . . . . . . 92 [10.2.1 Variants](#page-91-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.2 CanTSyn](#page-91-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.3 CanTSynGeneral](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2.4 CanTSynSecurityEventRefs](#page-98-0) . . . . . . . . . . . . . . . . . . 99 [10.2.5 CanTSynGlobalTimeDomain](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [10.2.6 CanTSynGlobalTimeSyncDataIDList](#page-104-0) . . . . . . . . . . . . . . 105 [10.2.7 CanTSynGlobalTimeSyncDataIDListElement](#page-105-0) . . . . . . . . . 106 [10.2.8 CanTSynGlobalTimeFupDataIDList](#page-107-0) . . . . . . . . . . . . . . 108 [10.2.9 CanTSynGlobalTimeFupDataIDListElement](#page-108-0) . . . . . . . . . 109 [10.2.10 CanTSynGlobalTimeMaster](#page-110-0) . . . . . . . . . . . . . . . . . . 111 [10.2.11 CanTSynGlobalTimeMasterPdu](#page-115-0) . . . . . . . . . . . . . . . . 116 [10.2.12 CanTSynGlobalTimeTxIcvGeneration](#page-117-0) . . . . . . . . . . . . . 118 [10.2.13 CanTSynGlobalTimeSlave](#page-121-0) . . . . . . . . . . . . . . . . . . . 122 [10.2.14 CanTSynGlobalTimeSlavePdu](#page-127-0) . . . . . . . . . . . . . . . . . 128 [10.2.15 CanTSynGlobalTimeRxIcvVerification](#page-128-0) . . . . . . . . . . . . . 129 [10.3 Constraints](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [10.4 Published Information](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 134

[A Not applicable requirements](#page-134-0) 135

[B Change history of AUTOSAR traceable items](#page-135-0) 136

[lease R24-11](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [B.1.1 Added Specification Items in R24-11](#page-135-2) . . . . . . . . . . . . . . 136 [B.1.2 Changed Specification Items in R24-11](#page-135-3) . . . . . . . . . . . . 136 [B.1.3 Deleted Specification Items in R24-11](#page-135-4) . . . . . . . . . . . . . 136 [B.1.4 Added Constraints in R24-11](#page-136-0) . . . . . . . . . . . . . . . . . . 137 [B.1.5 Changed Constraints in R24-11](#page-136-1) . . . . . . . . . . . . . . . . 137 [B.1.6 Deleted Constraints in R24-11](#page-136-2) . . . . . . . . . . . . . . . . . 137

[lease R23-11](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 138 [B.2.1 Added Specification Items in R23-11](#page-137-1) . . . . . . . . . . . . . . 138 [B.2.2 Changed Specification Items in R23-11](#page-137-2) . . . . . . . . . . . . 138 [B.2.3 Deleted Specification Items in R23-11](#page-137-3) . . . . . . . . . . . . . 138 [B.2.4 Added Constraints in R23-11](#page-138-0) . . . . . . . . . . . . . . . . . . 139 [B.2.5 Changed Constraints in R23-11](#page-138-1) . . . . . . . . . . . . . . . . 139 [B.2.6 Deleted Constraints in R23-11](#page-138-2) . . . . . . . . . . . . . . . . . 139

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-135-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-137-0)

7 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-7-0"></span>**1 Introduction and functional overview**

CAN specific effects like arbitration and BSW specific delays.

The concept proposes a two-step mechanism:

when the message was actually received.

takes a timestamp.

ing side.

The [CanTSyn](#page-9-1) module handles the distribution of time information over CAN buses.

Just transmitting the time information from the master to the slaves in a broadcast CAN message has the disadvantage that the time value becomes inaccurate due to

• In a first broadcast message (the so-called SYNC message), the second portion of the time information (t0r) is transmitted. The transmitting ECU, i.e. the Time Master, uses CAN low-level mechanisms like the "CAN transmit confirmation" to detect the point in time (t1r) when the message was actually transmitted, i.e. it

A receiving ECU, i.e. the Time Slave, receives the message and uses CAN lowlevel mechanisms like the "CAN receive indication" to detect the point in time (t2r)

• In a second broadcast message (the so-called Follow-Up (FUP) message), the Time Master transmits the offset between the time information transmitted in the previous SYNC message and the actual detected transmission time. No timestamp is taken for the FUP message, neither on the transmitting nor on the receiv-

• The Time Slave can now combine the information within the SYNC and within the FUP message and with its previously taken timestamp for the received SYNC message and determine the transmitted time information in a more precise way

<span id="page-7-1"></span>**Figure 1.1: CAN Time Synchronization Mechanism**

8 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

by just receiving one message and omitting timestamps.

[Figure](#page-7-1) [1.1](#page-7-1) shows the CAN Time Synchronization mechanism.

In addition, the [CanTSyn](#page-9-1) module supports the distribution of time information over CAN buses with security. The figure below shows the time provider modules interface with

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

9 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the security modules in the AUTOSAR Layered Architecture.

**Architecture**

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation Description**

GTM Global Time Master

<span id="page-9-5"></span>BswM BSW Mode Manager module

<span id="page-9-8"></span><span id="page-9-6"></span>CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

<span id="page-9-7"></span>Det Default Error Tracer module

<span id="page-9-18"></span><span id="page-9-17"></span><span id="page-9-16"></span><span id="page-9-10"></span>FVM Freshness Value Manager ICV Integrity Check Value LSduR L-SDU Router module

Timesync Time Synchronization

<span id="page-9-4"></span>MAC Message Authentication Code

<span id="page-9-15"></span><span id="page-9-13"></span><span id="page-9-2"></span>StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

<span id="page-9-14"></span><span id="page-9-9"></span>OVS Overflow Seconds value (field in FUP message) SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

<span id="page-9-11"></span><span id="page-9-3"></span>DLC Data Length Code DoS Denial of Service CanIf CAN interface module FUP message Follow-Up message FV Freshness Value

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-9-1"></span>CanTSyn Time Synchronization over CAN module

<span id="page-9-12"></span>CAN FD Controller Area Network (CAN) - Flexible Data Rate

Debounce Time Minimum gap between two TX messages with the same PDU

10 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

sary [\[2\]](#page-10-4).

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-10-3). For general terms and abbreviations refer to the AUTOSAR Glos-

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-3"></span>[1] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CRCLibrary

<span id="page-10-9"></span>[7] Specification of Crypto Service Manager

<span id="page-10-8"></span>[6] Specification of CRC Routines

<span id="page-10-2"></span>**3.2 Related specification**

General], which is also valid for [CanTSyn](#page-9-1).

<span id="page-10-5"></span>[3] General Specification of Basic Software Modules

<span id="page-10-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-10-7"></span>[5] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-10-10"></span>[8] Specification of Intrusion Detection System Manager

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

sidered additionally and as required specification for [CanTSyn](#page-9-1).

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-10-5) SWS BSW

Thus, the General Specification on Basic Software (SWS BSW General) shall be con-

11 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_FO\_TR\_Glossary

<span id="page-10-4"></span>[2] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

CAN busses, due to below reasons.

CanFD channels.

system the ECUs are connected to.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

1. The Time Base in the SYNC messages is limited to 32 bit, wherefore the maxi-

2. Time Masters, Time Gateways and Time Slaves shall work with a Time Base

3. The authentication protection mechanism of the time is not supported on classic

leave the security vulnerabilities (e.g., cryptographic attacks, DoS).

Automotive systems requiring a common Time Base for ECUs regardless of which bus

12 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• The authentication protection mechanism is complex to achieve on classic CAN busses due to payload limitation and any solution incorporated will

• Today's ECUs in vehicle E/E architecture supports both classic CAN and

mum supported time value is 4294967295 seconds (2<sup>32</sup>-1).

reference clock with a worst-case accuracy of 2µs.

<span id="page-11-1"></span>**4.1 Limitations**

CanTSyn\_GetVersionInfo

«derived\_generic\_interface» CanTSyn\_RxIndication

«derived\_generic\_interface» CanTSyn\_TxConfirmation

CanTSyn\_Init

CanTSyn\_SetTransmissionMode

StbM\_CanSetSlaveTimingData

CanTSyn\_IcvVerificationIndication

«realize»

«realize»

«realize»

«optional»

«optional»

«realize»

«optional»

«realize»

«realize»

«realize»

«realize»

«realize»

CanIf\_GetIngressTimeStamp

StbM\_CanSetMasterTimingData

CanIf\_EnableEgressTimeStamp

CanIf\_GetCurrentTime

CanIf\_GetEgressTimeStamp

Csm\_MacGenerate

Csm\_SignatureGenerate

«optional»

«optional»

«optional»

«optional»

<span id="page-12-0"></span>**5 Dependencies to other modules**

Default Error Tracer ([Det](#page-9-7)).

StbM\_BusSetGlobalTime

StbM\_GetTimeBaseStatus

StbM\_GetCurrentVirtualLocalTime

StbM\_GetTimeBaseUpdateCounter

StbM\_GetCurrentTime

Det\_ReportRuntimeError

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

«optional»

«optional»

«optional»

«optional»

«optional»

«derived\_generic\_interface»

StbM\_GetTxFreshness

StbM\_GetTxFreshnessTruncData

StbM\_GetRxFreshness

StbM\_SPduTxConfirmation

Csm\_SignatureVerify

Csm\_MacVerify

IdsM\_SetSecurityEventWithContextData

The Time Synchronization over CAN ([CanTSyn](#page-9-1)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-9-2)), the CAN Interface ([CanIf](#page-9-3)), the L-SDU Router [\(](#page-9-4) [LSduR](#page-9-4)), the BSW Mode Manager ([BswM](#page-9-5)), the Crypto Service Manager ([CSM](#page-9-6)) and the

> «module» CanTSyn

Crc\_CalculateCRC8H2F CanTSyn\_Types

Det\_ReportError CanTSyn\_MainFunction

LSduR\_CanTSynTransmit CanTSyn\_IcvGenerationIndication

«optional» «optional»

**Figure 5.1: Module dependencies of the [CanTSyn](#page-9-1) module**

13 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• StbM -

[Mode](#page-77-1))

• CSM -

<span id="page-13-0"></span>**5.1 File structure**

[\[3\]](#page-10-5).

[\[3\]](#page-10-5).

<span id="page-13-1"></span>**5.1.1 Code file structure**

<span id="page-13-2"></span>**5.1.2 Header file structure**

**–** Get and set the current time value

• LSduR - Receiving and transmitting messages

• DET - Reporting of development errors

**–** Generation of ICV for Time Master

**–** Verification of ICV for Time Slave

• IdsM - Reporting of security events

• CanIf - Accessing the clock unit in the CAN controller

• BswM - Coordination of network access (via [CanTSyn\\_SetTransmission-](#page-77-1)

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

14 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**–** Get FV from FVM

[\[SWS\\_CanTSyn\\_92001\]](#page-71-1) [\[SWS\\_CanTSyn\\_92002\]](#page-71-2)

[\[SWS\\_CanTSyn\\_00137\]](#page-68-1) [\[SWS\\_CanTSyn\\_00138\]](#page-68-2) [\[SWS\\_CanTSyn\\_00139\]](#page-68-3) [\[SWS\\_CanTSyn\\_00140\]](#page-68-4) [\[SWS\\_CanTSyn\\_00141\]](#page-69-0) [\[SWS\\_CanTSyn\\_00142\]](#page-69-1)

[\[SWS\\_CanTSyn\\_00025\]](#page-28-1) [\[SWS\\_CanTSyn\\_00026\]](#page-28-2) [\[SWS\\_CanTSyn\\_00028\]](#page-28-3) [\[SWS\\_CanTSyn\\_00032\]](#page-30-0) [\[SWS\\_CanTSyn\\_00043\]](#page-31-3) [\[SWS\\_CanTSyn\\_00044\]](#page-31-4) [\[SWS\\_CanTSyn\\_00117\]](#page-34-1) [\[SWS\\_CanTSyn\\_00118\]](#page-34-2) [\[SWS\\_CanTSyn\\_00120\]](#page-36-1) [\[SWS\\_CanTSyn\\_00121\]](#page-36-2) [\[SWS\\_CanTSyn\\_00122\]](#page-36-3) [\[SWS\\_CanTSyn\\_00124\]](#page-32-0) [\[SWS\\_CanTSyn\\_00125\]](#page-32-1) [\[SWS\\_CanTSyn\\_00136\]](#page-27-0) [\[SWS\\_CanTSyn\\_00220\]](#page-36-4) [\[SWS\\_CanTSyn\\_00228\]](#page-34-3) [\[SWS\\_CanTSyn\\_00229\]](#page-34-4) [\[SWS\\_CanTSyn\\_00230\]](#page-34-5) [\[SWS\\_CanTSyn\\_00231\]](#page-32-2) [\[SWS\\_CanTSyn\\_00232\]](#page-33-1)

[\[SWS\\_CanTSyn\\_00064\]](#page-51-1) [\[SWS\\_CanTSyn\\_00133\]](#page-56-3)

[\[SWS\\_CanTSyn\\_00007\]](#page-18-4) [\[SWS\\_CanTSyn\\_00015\]](#page-21-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-0) [\[SWS\\_CanTSyn\\_00017\]](#page-22-1) [\[SWS\\_CanTSyn\\_00018\]](#page-22-2) [\[SWS\\_CanTSyn\\_00031\]](#page-29-0) [\[SWS\\_CanTSyn\\_00048\]](#page-41-3) [\[SWS\\_CanTSyn\\_00049\]](#page-41-4) [\[SWS\\_CanTSyn\\_00050\]](#page-41-5) [\[SWS\\_CanTSyn\\_00054\]](#page-42-0) [\[SWS\\_CanTSyn\\_00055\]](#page-42-1) [\[SWS\\_CanTSyn\\_00056\]](#page-47-2) [\[SWS\\_CanTSyn\\_00221\]](#page-58-0) [\[SWS\\_CanTSyn\\_00222\]](#page-58-1) [\[SWS\\_CanTSyn\\_00223\]](#page-58-2) [\[SWS\\_CanTSyn\\_00224\]](#page-59-0) [\[SWS\\_CanTSyn\\_00225\]](#page-59-1) [\[SWS\\_CanTSyn\\_00226\]](#page-60-0) [\[SWS\\_CanTSyn\\_00227\]](#page-60-1) [\[SWS\\_CanTSyn\\_00236\]](#page-42-2)

[\[SWS\\_CanTSyn\\_92003\]](#page-72-2)

[\[SWS\\_CanTSyn\\_00003\]](#page-18-3)

[\[SWS\\_CanTSyn\\_00003\]](#page-18-3)

[\[SWS\\_CanTSyn\\_00233\]](#page-33-2)

[\[SWS\\_CanTSyn\\_00135\]](#page-17-4)

[\[SWS\\_CanTSyn\\_00237\]](#page-42-3)

5

15 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

The following tables reference the requirements specified in [\[1,](#page-10-3) RS TimeSync] and [\[4,](#page-10-6) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-14-7"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_CanTSyn\\_00204\]](#page-70-1) [\[SWS\\_CanTSyn\\_92000\]](#page-71-0)

<span id="page-14-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

Base with a configurable startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide measurement data to the application

trigger Time Base Synchronization

provide the Time Base after reception of a valid Timesync/TS messages

support means to protect the Time

synchronization protocol

<span id="page-14-2"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

startup value.

<span id="page-14-5"></span>**[RS\_TS\_20031]** The Timesync over CAN module shall

<span id="page-14-1"></span>**[RS\_TS\_20032]** The Timesync over CAN module shall

<span id="page-14-4"></span>**[RS\_TS\_20033]** The Timesync over CAN module shall

transmission

value

<span id="page-14-3"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-14-6"></span>**[RS\_TS\_00034]** The Implementation of Time

not fulfilled by this document.

[\[SWS\\_CanTSyn\\_00027\]](#page-28-4) [\[SWS\\_CanTSyn\\_00033\]](#page-30-1) [\[SWS\\_CanTSyn\\_00057\]](#page-48-1) [\[SWS\\_CanTSyn\\_00060\]](#page-49-0) [\[SWS\\_CanTSyn\\_00061\]](#page-49-1) [\[SWS\\_CanTSyn\\_00062\]](#page-50-0) [\[SWS\\_CanTSyn\\_00063\]](#page-50-1) [\[SWS\\_CanTSyn\\_00064\]](#page-51-1) [\[SWS\\_CanTSyn\\_00076\]](#page-58-3) [\[SWS\\_CanTSyn\\_00080\]](#page-61-1) [\[SWS\\_CanTSyn\\_00084\]](#page-61-2) [\[SWS\\_CanTSyn\\_00085\]](#page-61-3) [\[SWS\\_CanTSyn\\_00087\]](#page-67-2) [\[SWS\\_CanTSyn\\_00088\]](#page-18-5) [\[SWS\\_CanTSyn\\_00109\]](#page-48-2) [\[SWS\\_CanTSyn\\_00110\]](#page-50-2) [\[SWS\\_CanTSyn\\_00115\]](#page-67-3) [\[SWS\\_CanTSyn\\_00133\]](#page-56-3) [\[SWS\\_CanTSyn\\_00221\]](#page-58-0) [\[SWS\\_CanTSyn\\_00222\]](#page-58-1) [\[SWS\\_CanTSyn\\_00223\]](#page-58-2) [\[SWS\\_CanTSyn\\_00224\]](#page-59-0) [\[SWS\\_CanTSyn\\_00225\]](#page-59-1) [\[SWS\\_CanTSyn\\_00226\]](#page-60-0) [\[SWS\\_CanTSyn\\_00227\]](#page-60-1) [\[SWS\\_CanTSyn\\_00234\]](#page-61-4)

[\[SWS\\_CanTSyn\\_00008\]](#page-19-0) [\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00011\]](#page-20-0) [\[SWS\\_CanTSyn\\_00015\]](#page-21-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-0) [\[SWS\\_CanTSyn\\_00017\]](#page-22-1) [\[SWS\\_CanTSyn\\_00018\]](#page-22-2) [\[SWS\\_CanTSyn\\_00025\]](#page-28-1) [\[SWS\\_CanTSyn\\_00026\]](#page-28-2) [\[SWS\\_CanTSyn\\_00027\]](#page-28-4) [\[SWS\\_CanTSyn\\_00028\]](#page-28-3) [\[SWS\\_CanTSyn\\_00029\]](#page-29-1) [\[SWS\\_CanTSyn\\_00030\]](#page-41-6) [\[SWS\\_CanTSyn\\_00031\]](#page-29-0) [\[SWS\\_CanTSyn\\_00032\]](#page-30-0) [\[SWS\\_CanTSyn\\_00033\]](#page-30-1) [\[SWS\\_CanTSyn\\_00043\]](#page-31-3) [\[SWS\\_CanTSyn\\_00044\]](#page-31-4) [\[SWS\\_CanTSyn\\_00047\]](#page-40-1) [\[SWS\\_CanTSyn\\_00048\]](#page-41-3) [\[SWS\\_CanTSyn\\_00049\]](#page-41-4) [\[SWS\\_CanTSyn\\_00050\]](#page-41-5) [\[SWS\\_CanTSyn\\_00054\]](#page-42-0) [\[SWS\\_CanTSyn\\_00055\]](#page-42-1) [\[SWS\\_CanTSyn\\_00056\]](#page-47-2) [\[SWS\\_CanTSyn\\_00057\]](#page-48-1) [\[SWS\\_CanTSyn\\_00058\]](#page-48-3) [\[SWS\\_CanTSyn\\_00059\]](#page-48-4) [\[SWS\\_CanTSyn\\_00060\]](#page-49-0) [\[SWS\\_CanTSyn\\_00061\]](#page-49-1) [\[SWS\\_CanTSyn\\_00062\]](#page-50-0) [\[SWS\\_CanTSyn\\_00063\]](#page-50-1) [\[SWS\\_CanTSyn\\_00075\]](#page-56-4) [\[SWS\\_CanTSyn\\_00076\]](#page-58-3) [\[SWS\\_CanTSyn\\_00080\]](#page-61-1) [\[SWS\\_CanTSyn\\_00084\]](#page-61-2) [\[SWS\\_CanTSyn\\_00085\]](#page-61-3) [\[SWS\\_CanTSyn\\_00086\]](#page-66-1) [\[SWS\\_CanTSyn\\_00087\]](#page-67-2) [\[SWS\\_CanTSyn\\_00090\]](#page-74-2) [\[SWS\\_CanTSyn\\_00091\]](#page-75-3) [\[SWS\\_CanTSyn\\_00092\]](#page-75-4) [\[SWS\\_CanTSyn\\_00093\]](#page-76-3) [\[SWS\\_CanTSyn\\_00094\]](#page-76-4) [\[SWS\\_CanTSyn\\_00095\]](#page-77-2) [\[SWS\\_CanTSyn\\_00096\]](#page-78-2) [\[SWS\\_CanTSyn\\_00099\]](#page-79-1) [\[SWS\\_CanTSyn\\_00102\]](#page-82-4) [\[SWS\\_CanTSyn\\_00103\]](#page-82-5) [\[SWS\\_CanTSyn\\_00105\]](#page-83-1) [\[SWS\\_CanTSyn\\_00106\]](#page-83-2) [\[SWS\\_CanTSyn\\_00109\]](#page-48-2) [\[SWS\\_CanTSyn\\_00110\]](#page-50-2) [\[SWS\\_CanTSyn\\_00144\]](#page-53-0) [\[SWS\\_CanTSyn\\_00145\]](#page-54-0) [\[SWS\\_CanTSyn\\_00146\]](#page-54-1) [\[SWS\\_CanTSyn\\_00147\]](#page-55-0) [\[SWS\\_CanTSyn\\_00148\]](#page-55-1) [\[SWS\\_CanTSyn\\_00149\]](#page-37-1) [\[SWS\\_CanTSyn\\_00150\]](#page-38-0) [\[SWS\\_CanTSyn\\_00151\]](#page-38-1) [\[SWS\\_CanTSyn\\_00152\]](#page-39-0) [\[SWS\\_CanTSyn\\_00153\]](#page-39-1) [\[SWS\\_CanTSyn\\_00154\]](#page-40-2) [\[SWS\\_CanTSyn\\_00206\]](#page-67-4) [\[SWS\\_CanTSyn\\_00234\]](#page-61-4) [\[SWS\\_CanTSyn\\_00235\]](#page-62-1) [\[SWS\\_CanTSyn\\_00236\]](#page-42-2)

[\[SWS\\_CanTSyn\\_00235\]](#page-62-1)

[\[SWS\\_CanTSyn\\_00237\]](#page-42-3)

[\[SWS\\_CanTSyn\\_00011\]](#page-20-0) [\[SWS\\_CanTSyn\\_00012\]](#page-20-1) [\[SWS\\_CanTSyn\\_00013\]](#page-20-2) [\[SWS\\_CanTSyn\\_00014\]](#page-21-2)

[\[SWS\\_CanTSyn\\_00108\]](#page-91-5) [\[SWS\\_CanTSyn\\_00135\]](#page-17-4)

4

**Requirement Description Satisfied by**

detect and handle timeout and integrity errors in the Time Synchronization protocol

support a protocol for precise time measurement and synchronization

<span id="page-15-1"></span>**[RS\_TS\_20034]** The Timesync over CAN module shall

<span id="page-15-2"></span>**[RS\_TS\_20035]** The Timesync over CAN module shall

over CAN

<span id="page-15-3"></span>**[RS\_TS\_20037]** The Timesync over CAN module shall

<span id="page-15-0"></span>**[RS\_TS\_20038]** The Timesync over CAN module

support user specific data within the

Synchronization for CAN to support different roles for a Time Base

5

16 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

time measurement and synchronization protocol

configuration shall allow the Implementation of Time

[\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00015\]](#page-21-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-0) [\[SWS\\_CanTSyn\\_00017\]](#page-22-1) [\[SWS\\_CanTSyn\\_00018\]](#page-22-2) [\[SWS\\_CanTSyn\\_00055\]](#page-42-1) [\[SWS\\_CanTSyn\\_00085\]](#page-61-3) [\[SWS\\_CanTSyn\\_00234\]](#page-61-4) [\[SWS\\_CanTSyn\\_00235\]](#page-62-1) [\[SWS\\_CanTSyn\\_00236\]](#page-42-2)

[\[SWS\\_CanTSyn\\_00144\]](#page-53-0) [\[SWS\\_CanTSyn\\_00147\]](#page-55-0) [\[SWS\\_CanTSyn\\_00150\]](#page-38-0) [\[SWS\\_CanTSyn\\_00152\]](#page-39-0)

[\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00056\]](#page-47-2) [\[SWS\\_CanTSyn\\_00086\]](#page-66-1) [\[SWS\\_CanTSyn\\_00087\]](#page-67-2) [\[SWS\\_CanTSyn\\_00155\]](#page-23-0) [\[SWS\\_CanTSyn\\_00156\]](#page-23-1) [\[SWS\\_CanTSyn\\_00159\]](#page-30-2) [\[SWS\\_CanTSyn\\_00161\]](#page-43-1) [\[SWS\\_CanTSyn\\_00163\]](#page-43-2) [\[SWS\\_CanTSyn\\_00164\]](#page-43-3) [\[SWS\\_CanTSyn\\_00165\]](#page-43-4) [\[SWS\\_CanTSyn\\_00166\]](#page-43-5) [\[SWS\\_CanTSyn\\_00167\]](#page-44-0) [\[SWS\\_CanTSyn\\_00168\]](#page-44-1) [\[SWS\\_CanTSyn\\_00169\]](#page-44-2) [\[SWS\\_CanTSyn\\_00170\]](#page-44-3) [\[SWS\\_CanTSyn\\_00171\]](#page-45-0) [\[SWS\\_CanTSyn\\_00172\]](#page-45-1) [\[SWS\\_CanTSyn\\_00173\]](#page-45-2) [\[SWS\\_CanTSyn\\_00174\]](#page-45-3) [\[SWS\\_CanTSyn\\_00175\]](#page-45-4) [\[SWS\\_CanTSyn\\_00176\]](#page-46-0) [\[SWS\\_CanTSyn\\_00177\]](#page-46-1) [\[SWS\\_CanTSyn\\_00178\]](#page-48-5) [\[SWS\\_CanTSyn\\_00179\]](#page-48-6) [\[SWS\\_CanTSyn\\_00180\]](#page-49-2) [\[SWS\\_CanTSyn\\_00181\]](#page-49-3) [\[SWS\\_CanTSyn\\_00182\]](#page-50-3) [\[SWS\\_CanTSyn\\_00183\]](#page-51-2) [\[SWS\\_CanTSyn\\_00188\]](#page-62-2) [\[SWS\\_CanTSyn\\_00189\]](#page-63-0) [\[SWS\\_CanTSyn\\_00190\]](#page-63-1) [\[SWS\\_CanTSyn\\_00191\]](#page-63-2) [\[SWS\\_CanTSyn\\_00193\]](#page-63-3) [\[SWS\\_CanTSyn\\_00194\]](#page-64-0) [\[SWS\\_CanTSyn\\_00195\]](#page-64-1) [\[SWS\\_CanTSyn\\_00196\]](#page-64-2) [\[SWS\\_CanTSyn\\_00197\]](#page-64-3) [\[SWS\\_CanTSyn\\_00198\]](#page-64-4) [\[SWS\\_CanTSyn\\_00199\]](#page-64-5) [\[SWS\\_CanTSyn\\_00200\]](#page-65-0) [\[SWS\\_CanTSyn\\_00206\]](#page-67-4) [\[SWS\\_CanTSyn\\_00207\]](#page-51-3) [\[SWS\\_CanTSyn\\_00210\]](#page-46-2) [\[SWS\\_CanTSyn\\_00211\]](#page-46-3) [\[SWS\\_CanTSyn\\_00212\]](#page-46-4) [\[SWS\\_CanTSyn\\_00213\]](#page-46-5) [\[SWS\\_CanTSyn\\_00214\]](#page-47-3) [\[SWS\\_CanTSyn\\_00215\]](#page-65-1) [\[SWS\\_CanTSyn\\_00216\]](#page-65-2) [\[SWS\\_CanTSyn\\_00217\]](#page-65-3) [\[SWS\\_CanTSyn\\_00218\]](#page-66-2) [\[SWS\\_CanTSyn\\_00219\]](#page-66-3) [\[SWS\\_CanTSyn\\_91002\]](#page-80-1)

[\[SWS\\_CanTSyn\\_00237\]](#page-42-3)

[\[SWS\\_CanTSyn\\_00153\]](#page-39-1)

[\[SWS\\_CanTSyn\\_91003\]](#page-81-1)

[\[SWS\\_CanTSyn\\_00203\]](#page-81-3)

[\[SWS\\_CanTSyn\\_00088\]](#page-18-5) [\[SWS\\_CanTSyn\\_00097\]](#page-78-3) [\[SWS\\_CanTSyn\\_00100\]](#page-80-2) [\[SWS\\_CanTSyn\\_00134\]](#page-77-3) [\[SWS\\_CanTSyn\\_00202\]](#page-81-2) [\[SWS\\_CanTSyn\\_00203\]](#page-81-3)

[\[SWS\\_CanTSyn\\_00134\]](#page-77-3) [\[SWS\\_CanTSyn\\_00202\]](#page-81-2)

4

**Requirement Description Satisfied by**

support classic CAN and CAN FD

support hardware and software

support means to secure the Time Synchronization protocol

<span id="page-16-1"></span>**[RS\_TS\_20068]** The Timesync over CAN module shall

<span id="page-16-3"></span>**[RS\_TS\_20070]** The Timesync over CAN module shall

<span id="page-16-2"></span>**[RS\_TS\_20073]** The Timesync over CAN module shall

<span id="page-16-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

Modules shall check passed API

<span id="page-16-4"></span>**[SRS\_BSW\_00489]** Reporting of security events [\[SWS\\_CanTSyn\\_00201\]](#page-70-2)

<span id="page-16-6"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_CanTSyn\\_00097\]](#page-78-3) [\[SWS\\_CanTSyn\\_00100\]](#page-80-2)

<span id="page-16-5"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CanTSyn\\_00089\]](#page-72-3) [\[SWS\\_CanTSyn\\_91001\]](#page-73-3)

**Table 6.1: Requirements Tracing**

17 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

parameters for validity

timestamping

This chapter defines the behavior of the Time Synchronization over CAN. The API of the module is defined in chapter [8,](#page-74-0) while the configuration is defined in chapter [10.](#page-91-0)

The Time Synchronization over CAN is responsible to realize the CAN specific Time

Time Synchronization principles and common wording is described in the SWS Syn-

This section contains description of auxiliary functionality of the Time Synchronization

dIf CanTSyn calls an API of the [StbM](#page-9-2), it shall use the Time Base ID of the Time Base referenced via the parameter [CanTSynSynchronizedTimeBaseRef](#page-103-0) of the corre-

When transmitting or receiving a SYNC message, the current value of the Virtual Local

• or in polling mode in the main function (Note: it is strongly recommended not to

Any delay between the occurrence of the interrupt itself and the determination of the current Virtual Local Time worsens the precision of either the transmitted or received

Therefore, it is inevitable that these RX indication / TX confirmation callbacks establish a protection against interruptions immediately after being called (if called in context of the RX / TX interrupt with interrupt nesting disabled, this is implicitly ensured by the

18 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Time needs to be captured in the RX indication / TX confirmation callbacks

• either in interrupt mode in context of the RX / TX interrupt

chronized Time-Base Manager [\[5\]](#page-10-7) and RS Time Synchronization [\[1\]](#page-10-3).

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Overview**

over CAN.

Time Base.

controller).

Synchronization protocol.

<span id="page-17-2"></span>**7.2 Module Handling**

<span id="page-17-4"></span>**[SWS\_CanTSyn\_00135]**

sponding Time Domain.c

<span id="page-17-3"></span>**7.2.1 Interrupt Handling**

*Upstream requirements:* [RS\\_TS\\_20032,](#page-14-1) [RS\\_TS\\_20038](#page-15-0)

use polling mode for Time Slaves).

Thereafter only the necessary checks shall be made to determine that the message is a SYNC message (and to determine the Time Base ID if necessary). Once the Time Base ID and the SYNC message type are confirmed the current value of the Virtual Local Time is obtained from a function call to the [StbM](#page-9-2) (still in the context of locked interrupts). Afterwards the interruption protection can be removed without having a

As a consequence it might be possible that a snapshot of the Virtual Local Time is taken although the subsequent frame checks (e.g., [CRC](#page-9-8) validation, [SC](#page-9-9) validation) might

The Time Synchronization over CAN is initialized via [CanTSyn\\_Init](#page-76-5). Except for [CanTSyn\\_GetVersionInfo](#page-76-6) and [CanTSyn\\_Init](#page-76-5), the API functions of the Time Synchronization over CAN may only be called when the module has been properly initial-

dA call to [CanTSyn\\_Init](#page-76-5) initializes all internal variables and sets the Time Synchro-

dOn errors and exceptions, the CanTSyn module shall not modify its current module

SYNC and FUP messages are assigned to a dedicated message type "TimeSync".

19 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

negative impact on the precision.

<span id="page-18-0"></span>**7.2.2 Initialization**

<span id="page-18-3"></span>**[SWS\_CanTSyn\_00003]**

<span id="page-18-4"></span>**[SWS\_CanTSyn\_00007]**

<span id="page-18-1"></span>**7.2.3 Error Handling**

<span id="page-18-5"></span>**[SWS\_CanTSyn\_00088]**

<span id="page-18-2"></span>**7.3 Message Format**

ized.

c

fail and thus the snapshot becomes superfluous.

*Upstream requirements:* [RS\\_TS\\_00003,](#page-14-2) [RS\\_TS\\_00004](#page-14-3)

dThe Sequence Counter ([SC](#page-9-9)) shall be initialized with 0.c

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [SRS\\_BSW\\_00323](#page-16-0)

state but shall simply report the error event.c

nization over CAN to the initialized state.

*Upstream requirements:* [RS\\_TS\\_20033](#page-14-4)

SYNC and FUP messages of the same Time Domain share the same CAN ID by using a multiplexed signal group. For different Time Domains the same CAN ID may be used if Timesync messages are sent by the same Time Master or Time Gateway. For different Time Domains different CAN IDs shall be used if Timesync messages are sent by different Time Masters or Time Gateways. The multiplexer is located at byte 0,

The usage of a [CRC](#page-9-8) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle CRC protected Timesync messages if the receiver does not support the CRC calculation. Hence it might be possible, that a receiver is just using the given Time Base value without evaluating the

SYNC and FUP messages can be secured by [ICV](#page-9-10), that provides the integrity and authenticity protection of these messages. The authentication of time is supported for

The usage of a [ICV](#page-9-10) is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle ICV protected Time Synchronization messages if the receiver does not support the [ICV](#page-9-10) calculation. Hence it might be possible, that a receiver is just using the given Time Base value without

To ensure the greater performance of the system, the [ICV](#page-9-10) is included only in FUP message. However, the data used for [ICV](#page-9-10) calculation includes the payload of SYNC

dThe byte order for time value signals in Time Synchronization messages is "Big En-

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068,](#page-16-1) [RS\\_TS\\_20073](#page-16-2)

• [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE

the [DLC](#page-9-11) of SYNC and FUP messages shall be 16.

• [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE

dFor classic CAN the [DLC](#page-9-11) of SYNC and FUP messages shall be 8.

• and [CanTSynGlobalTimeTxIcvSecured](#page-112-0) is [ICV\\_NOT\\_SUPPORTED](#page-112-1)

20 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• and [CanTSynRxIcvVerificationType](#page-125-0) is [ICV\\_NOT\\_VERIFIED](#page-125-1),

named as Type.

extended CAN only.

evaluating the [ICV](#page-9-10).

and FUP messages.

dian".c

For [CAN FD](#page-9-12), if

For [CAN FD](#page-9-12), if

<span id="page-19-0"></span>**[SWS\_CanTSyn\_00008]**

<span id="page-19-1"></span>**[SWS\_CanTSyn\_00010]**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

[CRC](#page-9-8).

**–** [CanTSynGlobalTimeTxIcvSecured](#page-112-0) is [ICV\\_SUPPORTED](#page-112-2)

**–** or [CanTSynRxIcvVerificationType](#page-125-0) is [ICV\\_IGNORED](#page-125-2)

**–** or [CanTSynRxIcvVerificationType](#page-125-0) is [ICV\\_OPTIONAL](#page-125-3)

**–** or [CanTSynRxIcvVerificationType](#page-125-0) is [ICV\\_VERIFIED](#page-125-4),

**Message Type Message Type CRC ICV Message Layout**

Depending on the message type and whether CRC protection and ICV verification is supported, the CanTSyn defines the message type field values as given in [Table](#page-20-3) [7.1.](#page-20-3) For details of the message layout refer to the subsequent sections. What is obvious

0x10 SYNC no no [\[SWS\\_CanTSyn\\_00015\]](#page-21-1) 0x20 SYNC yes no [\[SWS\\_CanTSyn\\_00017\]](#page-22-1) 0x18 FUP no no [\[SWS\\_CanTSyn\\_00016\]](#page-22-0) 0x28 FUP yes no [\[SWS\\_CanTSyn\\_00018\]](#page-22-2) 0x78 FUP no yes [\[SWS\\_CanTSyn\\_00155\]](#page-23-0) 0x88 FUP yes yes [\[SWS\\_CanTSyn\\_00156\]](#page-23-1)

**Table 7.1: Message Types supported by CanTSyn**

dDepending on its type Time Synchronization messages may contain User Data ac-

dUser Data shall be read consistently from incoming Time Synchronization messages

dUser Data shall be written consistently to outgoing Time Synchronization messages

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the [StbM](#page-9-2), the remaining User Data Fields

21 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the [DLC](#page-9-11) of SYNC and FUP messages shall be variable up to 64.c

<span id="page-20-3"></span>from the table is, that SYNC messages are never ICV secured.

**Field Value protected secured**

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20037](#page-15-3)

• and

<span id="page-20-0"></span>**[SWS\_CanTSyn\_00011]**

<span id="page-20-1"></span>**[SWS\_CanTSyn\_00012]**

<span id="page-20-2"></span>**[SWS\_CanTSyn\_00013]**

c

cording to the given message format.

*Upstream requirements:* [RS\\_TS\\_20037](#page-15-3)

*Upstream requirements:* [RS\\_TS\\_20037](#page-15-3)

that contain User Data Fields.c

that contain User Data Fields.

shall be set to 0 (default value).c

dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0

StbM\_UserDataType.userDataLength shall be set to the Time Synchronization

The message layout of the normal SYNC and FUP messages is defined by the follow-

depending on whether the payload is [CRC](#page-9-8) protected and/or [ICV](#page-9-10) secured or not.

<span id="page-21-1"></span>**[SWS\_CanTSyn\_00015] SYNC message format - not CRC protected**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeSec 32 bit LSB of the

3..0 [SC](#page-9-9) 0..15 Sequence Counter

If [CanTSynUseExtendedMsgFormat](#page-102-0) = TRUE:

22 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

<span id="page-21-2"></span>**[SWS\_CanTSyn\_00014]**

*Upstream requirements:* [RS\\_TS\\_20037](#page-15-3)

<span id="page-21-0"></span>**7.3.1 SYNC and FUP Message**

• [\[SWS\\_CanTSyn\\_00015\]](#page-21-1)

• [\[SWS\\_CanTSyn\\_00017\]](#page-22-1)

• [\[SWS\\_CanTSyn\\_00016\]](#page-22-0)

• [\[SWS\\_CanTSyn\\_00018\]](#page-22-2)

• [\[SWS\\_CanTSyn\\_00155\]](#page-23-0)

• [\[SWS\\_CanTSyn\\_00156\]](#page-23-1)

**Note:** SYNC messages are not [ICV](#page-9-10) secured.

0 Type 0x10 1 User Byte 1 default: 0

3 User Byte 0 default: 0

8-15 reserved always 0

ing requirements:

d

c

mapped to StbM\_UserDataType.userByte0, etc.).

message type specific number of User Bytes.c

AUTOSAR CP R24-11

48 bits seconds part of the time

<span id="page-22-1"></span>**[SWS\_CanTSyn\_00017] SYNC message format - CRC protected** *Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeSec 32 bit LSB of the

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

2 [SGW](#page-9-13) SyncToGTM = 0

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

3..0 [SC](#page-9-9) 0..15 Sequence Counter

If [CanTSynUseExtendedMsgFormat](#page-102-0) = TRUE:

<span id="page-22-0"></span>**[SWS\_CanTSyn\_00016] FUP message format - not CRC protected, not ICV se-**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 bit time value

If [CanTSynUseExtendedMsgFormat](#page-102-0) = TRUE:

<span id="page-22-2"></span>**[SWS\_CanTSyn\_00018] FUP message format - CRC protected, not ICV secured**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

23 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

3..0 [SC](#page-9-9) 0..15 Sequence Counter

3..0 [SC](#page-9-9) 0..15 Sequence Counter

1..0 [OVS](#page-9-14) Overflow of seconds

SyncToSubDomain = 1

0 Type 0x20

3 User Byte 0 default: 0

8-15 reserved always 0

0 Type 0x18 1 User Byte 2 default: 0

3 7..3 reserved default: 0

8-15 reserved always 0

0 Type 0x28

3 7..3 reserved default: 0

1 [CRC](#page-9-8)

1 [CRC](#page-9-8)

d

c

d

c

d

**cured**

AUTOSAR CP R24-11

48 bits seconds part of the time

in nanoseconds

SyncToSubDomain = 1

3..0 [SC](#page-9-9) 0..15 Sequence Counter

1..0 [OVS](#page-9-14) Overflow of seconds

6..0 FVL 0..64 FV Length in bits

5..0 ICVL 0..54 ICV Length in bytes

3..0 [SC](#page-9-9) 0..15 Sequence Counter

1..0 [OVS](#page-9-14) Overflow of seconds

SyncToSubDomain = 1

SyncToSubDomain = 1

1..0 [OVS](#page-9-14) Overflow of seconds

4-7 SyncTimeNSec 32 bit time value

If [CanTSynUseExtendedMsgFormat](#page-102-0) = TRUE:

<span id="page-23-0"></span>**[SWS\_CanTSyn\_00155] FUP message format - not CRC protected, ICV secured**

**Byte Bit Position Field Name Field Value Range Description**

2 [SGW](#page-9-13) SyncToGTM = 0

10 FV FV 10+FVL(in bytes) ICV ICV

<span id="page-23-1"></span>**[SWS\_CanTSyn\_00156] FUP message format - CRC protected, ICV secured**

**Byte Bit Position Field Name Field Value Range Description**

2 [SGW](#page-9-13) SyncToGTM = 0

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 bit time value

24 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 bit time value

2 [SGW](#page-9-13) SyncToGTM = 0

8-15 reserved always 0

0 Type 0x78 1 User Byte 2 default: 0

3 7..3 reserved default: 0

8 7 reserved always 0

9 7..6 reserved always 0

0 Type 0x88

3 7..3 reserved default: 0

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

1 [CRC](#page-9-8)

c

d

c

d

AUTOSAR CP R24-11

in nanoseconds

in nanoseconds

in nanoseconds

6..0 FVL 0..64 FV Length in bits

5..0 ICVL 0..54 ICV Length in bytes

8 7 reserved always 0

9 7..6 reserved always 0

munication network, being a source for this Time Base.

one Time Base and Time Slave for another Time Base.

<span id="page-24-0"></span>**7.4 Acting as Time Master**

c

10 FV FV 10+FVL(in bytes) ICV ICV

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master (refer to [Figure](#page-24-1) [7.1\)](#page-24-1). A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for

<span id="page-24-1"></span>**Figure 7.1: Terminology Example**

The CanTSyn supports a fan-out of a given Time Base on several CAN busses in

25 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

parallel. Those busses all belong to the same Time Domain.

**Note:** A separate configuration container [CanTSynGlobalTimeDomain](#page-100-1) needs to be configured for each CAN bus on which the CanTSyn transmits the Time Base for a given Time Domain - although those busses all belong to the same Time Domain.

[Figure](#page-26-0) [7.2](#page-26-0) and [Figure](#page-27-1) [7.3](#page-27-1) illustrate the overall flow how a Time Master triggers the

26 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

transmission of Timesync messages.

-

[no]

Set syncTxCounter = 0

Go to next Time Domain for which CanTSyn is configured as Time Master

[yes]

If (CanTSynImmediateTimeSync == TRUE) && (cyclicMsgResumeCounter[TimeDomain] > 0): Decrement cyclicMsgResumeCounter[TimeDomain]

If (CanTSynGlobalTimeDebounceTime > 0) && (debounceCounter[TimeDomain] > 0): Decrement debounceCounter[TimeDomain]

If (CanTSynGlobalTimeTxPeriod > 0) && (cyclicCounter[TimeDomain] > 0): Decrement cyclicCounter[TimeDomain]

ongoing]

Timesync Message for Time Domain ongoing?

> debounceCounter [TimeDomain] == 0?

> > Tranistion from diagram part 2 A

 

Any Time Domain left for which CanTSyn is configured as a Time Master?

  -

[SYNC transmission completed (i.e., tx confirmation received)]

[FUP transmission completed (i.e., tx confirmation received)]

Set protocl state to "SYNC"

FUP Message Transmission for Time Domain successful?

[no] [yes]

<span id="page-26-0"></span>Transition to diagram part 2 B

!

[yes]

[no transmission [immediate]

 -

 - 

SYNC Message Transmission for Time Domain successful (i.e., tx confirmation returned E\_OK within CanTSynGlobalTimeFollowUpTimeout interval)?

> Set cyclicMsgResumeCounter [TimeDomain] = CanTSynCyclicMsgResumeTime

Set cyclicCounter[TimeDomain] = 0

Set debounceCounter[TimeDomain] = CanTSynGlobalTimeDebounceTime

> Transition to diagram part 2 C

Set protocol state to "FUP"

[ongoing and not completed yet (i.e., no tx confirmation received)]

[cyclic]

[no]

Type of message transmission?

[no]

**Figure 7.2: Time Master Timesync Message Transmission (Part 1)**

27 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CanTSynGlobalTimeTxPeriod > 0) && (cyclicCounter[TimeDomain] == 0) && (timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE)?

-

[no]

-

Transmit Cyclic SYNC Message

[yes]

syncTxCounter++

Set cyclicCounter[TimeDomain] = CanTSynGlobalTimeTxPeriod

Transition from diagram part 1 B

[yes]

[yes]

[yes]

Transmit Immediate SYNC Message

[yes]

syncTxCounter++

transmission of a SYNC/FUP message sequence.

 

-

[no]

 

[no]

syncTXCounter < CanTSynSyncTransmissionPerCycle?

> cyclicMsgResumeCounter [TimeDomain] == 0?

[yes] [no]

[no]

-

<span id="page-27-1"></span>**Figure 7.3: Time Master Timesync Message Transmission (Part 2)**

The details are given in the following subchapters. Also refer to the sequence diagrams [Figure](#page-86-1) [9.2](#page-86-1) and [Figure](#page-87-0) [9.3](#page-87-0) for the interaction with other BSW modules during

dA Time Master shall transmit SYNC and FUP messages by calling LSduR\_CanTSyn-Transmit with the PduId derived via [CanTSynGlobalTimePduRef](#page-116-0) of the corre-

28 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

 

Is protocol state == "SYNC"?

Transition to diagram part 1 A

> CanTSynImmediateTimeSync == TRUE?

[no]

timeBaseUpdateCounter [timeBaseId] changed && (timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE=?

 

-

-

<span id="page-27-0"></span>**[SWS\_CanTSyn\_00136]**

sponding Time Domain.c

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

 

AUTOSAR CP R24-11

Transition from diagram part 1 C

> Transmit FUP Message

 

 

<span id="page-28-0"></span>**7.4.1 SYNC and FUP message processing**

*Upstream requirements:* [RS\\_TS\\_20031,](#page-14-5) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20031,](#page-14-5) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20031,](#page-14-5) [RS\\_TS\\_20035](#page-15-2)

[tion](#page-82-6) call once the requirements above are fulfilled.c

SYNC transmission again once it is due.c

• and the debounceCounter is 0

dA Time Master shall start each Time Synchronization sequence for a Synchronized

dA Time Master shall finish each Time Synchronization sequence for a Synchronized

dIf a transmission of a SYNC or FUP message fails ([CanTSyn\\_TxConfirmation](#page-79-2) is called with E\_NOT\_OK), CanTSyn shall reset the state machine to start with a new

**Note:** No FUP message will be sent, if the SYNC message transmission fails.

dFor a Synchronized Time Domain (refer to [CanTSynGlobalTimeDomain](#page-100-1)) if

• and no transmission of the corresponding PDU is pending ([CanTSyn\\_TxCon-](#page-79-2)

• and syncTxCounter (if configured) is less than [CanTSynSyncTransmis-](#page-95-0)

• and the associated cyclicMsgResumeCounter is equal to or less than 0

then a Time Master shall periodically transmit SYNC messages with the cycle

The cyclic transmission shall be started in the earliest possible [CanTSyn\\_MainFunc-](#page-82-6)

29 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

• and [CanTSynGlobalTimeTxPeriod](#page-112-3) is unequal to 0

[firmation](#page-79-2) has been called with E\_OK or E\_NOT\_OK)

<span id="page-28-1"></span>**[SWS\_CanTSyn\_00025]**

<span id="page-28-2"></span>**[SWS\_CanTSyn\_00026]**

<span id="page-28-4"></span>**[SWS\_CanTSyn\_00027]**

<span id="page-28-3"></span>**[SWS\_CanTSyn\_00028]**

[sionsPerCycle](#page-95-0),

[CanTSynGlobalTimeTxPeriod](#page-112-3)

c

c

Time Base with a SYNC message.

Time Base with a FUP message.

• In the next [CanTSyn\\_MainFunction](#page-82-6), because GLOBAL\_TIME\_BASE is set out-

• In the current [CanTSyn\\_MainFunction](#page-82-6), when switching from immediate to cyclic transmission (because this decision is made inside the [CanTSyn\\_Main-](#page-82-6)

dThe SYNC and FUP sequence shall not be interrupted, neither by Time Synchronization messages of the same Time Domain nor by Time Synchronization messages of other Time Domains if the same CAN ID is used for the Time Synchronization mes-

**Configuration Message Type**

30 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

0x10 0x18

0x20 0x28

SYNC message, FUP message, not CRC protected not CRC protected

SYNC message, FUP message, CRC protected CRC protected

not ICV secured

not ICV secured

<span id="page-29-0"></span>**[SWS\_CanTSyn\_00031] Message types when ICV is not supported**

**CanTSynGlobalTime- CanTSynGlobalTime- SYNC FUP**

[CRC\\_SUPPORTED](#page-111-1)

**Note:** "earliest possible" means:

[Function](#page-82-6)).

<span id="page-29-1"></span>**[SWS\_CanTSyn\_00029]**

sages.c

d

c

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

side the [CanTSyn\\_MainFunction](#page-82-6).

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035](#page-15-2)

[ICV\\_NOT\\_SUPPORTED](#page-112-1) [CRC\\_NOT\\_SUPPORTED](#page-111-0)

**TxIcvSecured TxCrcSecured**

**Configuration Message Type**

[CRC\\_SUPPORTED](#page-111-1)

dA transmitter of FUP messages (Time Master) is using as trigger condition for SYNC

dEach transmission request of a SYNC message shall be monitored for a transmit

If [CanTSyn\\_TxConfirmation](#page-79-2) is not called within 2 sec after transmission request,

• wait until [CanTSyn\\_TxConfirmation](#page-79-2) is called (with E\_OK or E\_NOT\_OK) and

• instead reset the state machine to start with a new SYNC transmission once it is

31 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-30-2"></span>**[SWS\_CanTSyn\_00159] Message types when ICV is supported**

**Extended- TxIcvSecured TxCrcSecured**

true [ICV\\_SUPPORTED](#page-112-2) [CRC\\_NOT\\_SUPPORTED](#page-111-0)

**CanTSynUse- CanTSynGlobalTime- CanTSynGlobalTime- SYNC FUP**

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

d

c

**MsgFormat**

<span id="page-30-0"></span>**[SWS\_CanTSyn\_00032]**

<span id="page-30-1"></span>**[SWS\_CanTSyn\_00033]**

• send no FUP message and

confirmation timeout.

CanTSyn shall

due.

c

*Upstream requirements:* [RS\\_TS\\_20031,](#page-14-5) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

to FUP that the debounceCounter value reaches 0.c

**Note:** Refer to chapter [7.4.3](#page-31-1) for the use of the debounceCounter.

AUTOSAR CP R24-11

0x10 0x78 SYNC FUP message, message, not CRC not CRC protected protected, ICV secured

0x20 0x88 SYNC FUP message, message, CRC CRC protected protected, ICV secured

**Note:** A timeout of 2 sec is used to avoid an overflow of the OVS value in the FUP

dIf [CanTSyn\\_SetTransmissionMode\(Controller, Mode\)](#page-77-1) is called and parameter Mode equals [CANTSYN\\_TX\\_OFF](#page-75-5), all transmit requests from CanTSyn shall be

dIf [CanTSyn\\_SetTransmissionMode\(Controller, Mode\)](#page-77-1) is called and parameter Mode equals [CANTSYN\\_TX\\_ON](#page-75-6), all transmit requests from CanTSyn on this CAN

The CanTSyn debounces CAN Tx PDUs of a Time Master to avoid bursts of Timesync messages on the bus (e.g. if immediate transmission is enabled). This mechanism also defines the minimum interval between a SYNC and the corresponding FUP message.

For each Tx PDU the CanTSyn maintains a debounceCounter. On each transmission of a Timesync message the debounce counter is (re-)loaded by the configured debounce time [CanTSynGlobalTimeDebounceTime](#page-111-2). The counter is decremented in each CanTSyn main cycle. Transmission of the same PDU can only be triggered, if the debounce counter has reached the value 0. Refer also to the overall sequence for

The CanTSyn does not support sharing of PDUs across domains and busses, i.e., the

However, the CanTSyn supports a separate mechanism to debounce the transmission of SYNC messages across CAN busses (refer to chapter [7.4.3.2](#page-33-0) ["Debouncing across](#page-33-0)

32 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

message (value range: 0 .. 3 sec), if [CanTSyn\\_TxConfirmation](#page-79-2) is called late.

<span id="page-31-0"></span>**7.4.2 Transmission mode**

omitted on this CAN channel.c

*Upstream requirements:* [RS\\_TS\\_20031,](#page-14-5) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20031,](#page-14-5) [RS\\_TS\\_20035](#page-15-2)

<span id="page-31-1"></span>**7.4.3 Debouncing of Timesync message transmission**

the Timesync message transmission in [Figure](#page-26-0) [7.2](#page-26-0) and [Figure](#page-27-1) [7.3.](#page-27-1)

same PDU ID should not be used for different time domains.

channel shall be able to be transmitted.c

<span id="page-31-2"></span>**7.4.3.1 Debouncing per PDU**

[multiple domains and busses"](#page-33-0)).

<span id="page-31-3"></span>**[SWS\_CanTSyn\_00043]**

<span id="page-31-4"></span>**[SWS\_CanTSyn\_00044]**

<span id="page-32-0"></span>**[SWS\_CanTSyn\_00124]**

[alTimeDebounceTime](#page-111-2)c

<span id="page-32-2"></span>**[SWS\_CanTSyn\_00231]**

<span id="page-32-1"></span>**[SWS\_CanTSyn\_00125]**

dIf for a Time Domain

0

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

bounceCounter is equal or less than 0.c

dIf for a Time Domain

0,

dIf for a Time Domain

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

eter [result](#page-79-3) set to E\_OK),

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

• [CanTSynGlobalTimeDebounceTime](#page-111-2) is greater than 0

• [CanTSynGlobalTimeDebounceTime](#page-111-2) is greater than 0

[FunctionPeriod](#page-94-0) on each invocation of [CanTSyn\\_MainFunction](#page-82-6)c

shall be limited to the value of [CanTSynMainFunctionPeriod](#page-94-0)

• [CanTSynGlobalTimeDebounceTime](#page-111-2) is greater than 0

• and a transmission of a TimeSync message is requested,

• and the corresponding Timesync PDU has been successfully sent (i.e., [CanTSyn\\_TxConfirmation](#page-79-2) for the corresponding PDU is called with param-

then the CanTSyn shall set the PDU specific debounceCounter to [CanTSynGlob-](#page-111-2)

• and the debounceCounter for the corresponding Timesync PDU is greater than

then the CanTSyn shall decrement the debounceCounter value by [CanTSynMain-](#page-94-0)

**Note:** Since the decrement of the debounceCounter takes place in the [CanTSyn\\_-](#page-82-6) [MainFunction](#page-82-6) call but the start of the counter takes place when the Timesync PDU has been sent (either in the subsequent [CanTSyn\\_MainFunction](#page-82-6) call or in the transmit confirmation callback function) the effective debounce time will be equal or larger than [CanTSynGlobalTimeDebounceTime](#page-111-2). The extension of the debounce time

• and the debounceCounter for the corresponding Timesync PDU is greater than

then CanTSyn shall defer the actual transmission of the Timesync message until de-

33 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Rationale:** While debouncing, a new transmission request should not get lost.

<span id="page-33-1"></span>**[SWS\_CanTSyn\_00232]**

dIf for a Time Domain

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

The latest request is the best one.

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

transmission in [Figure](#page-26-0) [7.2](#page-26-0) and [Figure](#page-27-1) [7.3.](#page-27-1)

<span id="page-33-2"></span>**[SWS\_CanTSyn\_00233]**

dIf for a Time Domain

• [CanTSynGlobalTimeDebounceTime](#page-111-2) is greater than 0

• [CanTSynGlobalTimeDebounceTime](#page-111-2) is greater than 0

• a deferred FUP message transmission request is pending

will not be started until the previous one has been completed.

<span id="page-33-0"></span>**7.4.3.2 Debouncing across multiple domains and busses**

• a deferred SYNC message transmission request is pending

then the CanTSyn shall discard the pending request for that Time Domain.c

• and a new immediate or cyclic transmission of a SYNC message is requested,

**Rationale:** While debouncing, there is no queuing of multiple transmission requests.

• and a new immediate or cyclic transmission of a SYNC message is requested,

CanTSyn shall defer the transmission of the SYNC message for that Time Domain.c

**Rationale:** A SYNC/FUP sequence is not interrupted, i.e., a new SYNC/FUP sequence

If SW timestamping is used the precision of the Global Time transmitted by the Time Master is affected by the transmission confirmation ISR delay/jitter. The effect increases if the Time Master transmits SYNC messages on various domains/buses, where the transmit confirmation interrupt is handled by the same core. In this case it is likely that several transmit confirmation interrupts are triggered almost simultaneously. As a result any but the first CanTSyn ISR execution gets delayed by the CanTSyn's ISR delay of the 'first' interrupt to be processed and its execution time but also by any other interrupt's ISR which is then processed directly after the first CanTSyn ISR and before the second one (e.g., due to interrupt priority). To avoid such burst transmissions of SYNC messages, the transmissions will be distributed across CanTSyn main cycles, i.e., the number of simultaneous SYNC message transmissions per CanTSyn main cycle is limited. Refer also to the overall sequence for the Timesync message

34 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• the CanTSyn module is configured as Time Master for at least one Time Domain

the CanTSyn module shall maintain a counter syncTxCounter that counts the SYNC message transmission requests per transmission SYNC message interval [CanTSyn-](#page-94-0)

dThe CanTSyn module shall set the syncTxCounter to 0 at the start of each

dThe CanTSyn module shall increment the syncTxCounter by 1 at each call to LS-

In addition to the cyclic Timesync message transmission, an immediate message transmission might be required. [Figure](#page-26-0) [7.2](#page-26-0) and [Figure](#page-27-1) [7.3](#page-27-1) illustrate how immediate and

Depending on configuration, the CanTSyn module checks on each [CanTSyn\\_Main-](#page-82-6)[Function](#page-82-6) call the necessity for a Timesync message transmission for each Time

dIf [CanTSynImmediateTimeSync](#page-113-0) is set to TRUE for a Time Base, CanTSyn shall check on each [CanTSyn\\_MainFunction](#page-82-6) call by calling StbM\_GetTimeBaseUpdateCounter, if the timeBaseUpdateCounter of the corresponding Time Base

35 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• and [CanTSynSyncTransmissionsPerCycle](#page-95-0) is greater than 0

<span id="page-34-3"></span>**[SWS\_CanTSyn\_00228]**

[MainFunctionPeriod](#page-94-0).c

<span id="page-34-4"></span>**[SWS\_CanTSyn\_00229]**

[CanTSyn\\_MainFunction](#page-82-6).c

<span id="page-34-5"></span>**[SWS\_CanTSyn\_00230]**

dIf

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

duR\_CanTSynTransmit for a SYNC message.c

<span id="page-34-0"></span>**7.4.4 Immediate Time Synchronization**

cyclic message transmission align.

Base, where a Master Port belongs to.

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

<span id="page-34-1"></span>**[SWS\_CanTSyn\_00117]**

<span id="page-34-2"></span>**[SWS\_CanTSyn\_00118]**

has changed.c

dIf

• [CanTSynImmediateTimeSync](#page-113-0) is set to TRUE

[tion](#page-79-2) has been called with E\_OK or E\_NOT\_OK),

• and the debounceCounter is 0

[sionsPerCycle](#page-95-0)

StbM\_GetCurrentTime.

[Time](#page-110-1):

for the corresponding Time Base.c

• and the timeBaseUpdateCounter of a Time Base has changed

• and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set

• and syncTxCounter (if configured) is less than [CanTSynSyncTransmis-](#page-95-0)

• no transmission of the corresponding PDU is pending ([CanTSyn\\_TxConfirma-](#page-79-2)

CanTSyn shall trigger an immediate transmission of Time Synchronization messages

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus or

In addition, to the actual trigger condition for an immediate transmission (refer to [\[SWS\\_CanTSyn\\_00118\]](#page-34-2) above) the parameter [CanTSynCyclicMsgResumeTime](#page-110-1) needs to be considered for immediate transmission. Refer also to the trigger condition

Two main scenarios are relevant for configuration of [CanTSynCyclicMsgResume-](#page-110-1)

• With [CanTSynCyclicMsgResumeTime](#page-110-1) and [CanTSynGlobalTimeTxPeriod](#page-112-3) both being configured as zero, a single shot mode is achieved that is solely trig-

• With [CanTSynCyclicMsgResumeTime](#page-110-1) greater than [CanTSynGlobal-](#page-112-3)[TimeTxPeriod](#page-112-3) a hold-over scenario in a Time Gateway can be configured:

**–** While Timesync messages are received from the Time Master side, the Timesync messages on the sub-busses are only triggered by immediate transmission, as cyclic transmission is suspended while cyclicMsgRe-

**–** If no Timesync messages from the Time Master side are received anymore and a timeout is detected, cyclic transmission takes over, as cyclic transmission is no longer suspended because cyclicMsgResumeCounter has

**–** If reception of Timesync messages from the Time Master side resumes, the Timesync messages on the sub-busses are again triggered by immediate transmission, as cyclic transmission is again suspended because of the

36 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

for cyclic Timesync message transmissions (refer to [\[SWS\\_CanTSyn\\_00028\]](#page-28-3)).

gered by the change of the timeBaseUpdateCounter.

sumeCounter is running.

cyclicMsgResumeCounter.

elapsed.

<span id="page-36-1"></span>**[SWS\_CanTSyn\_00120]**

<span id="page-36-3"></span>**[SWS\_CanTSyn\_00122]**

<span id="page-36-4"></span>**[SWS\_CanTSyn\_00220]**

[FunctionPeriod](#page-94-0).c

<span id="page-36-2"></span>**[SWS\_CanTSyn\_00121]**

Domain.c

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

dIf for a Time Domain

*Upstream requirements:* [RS\\_TS\\_20031](#page-14-5)

• [CanTSynImmediateTimeSync](#page-113-0) is set to TRUE

• and [CanTSynCyclicMsgResumeTime](#page-110-1) is greater than 0

[CyclicMsgResumeTime](#page-110-1) for the corresponding Time Domain.c

• and an immediate transmission of a SYNC message has completed successfully

(i.e., [CanTSyn\\_TxConfirmation](#page-79-2) returns E\_OK in parameter [result](#page-79-3))

then the CanTSyn shall set the counter cyclicMsgResumeCounter to [CanTSyn-](#page-110-1)

dIf for a Time Domain cyclicMsgResumeCounter is greater than 0, then the CanTSyn shall discard cyclic Timesync message transmission requests for that Time

dIf for a Time Domain cyclicMsgResumeCounter is greater than 0, then the CanTSyn shall decrement upon each invocation of [CanTSyn\\_MainFunction](#page-82-6) the cyclicMsgResumeCounter of the corresponding Time Domain by [CanTSynMain-](#page-94-0)

dIf the cyclicMsgResumeCounter is decremented to 0 or below, then the CanTSyn shall resume cyclic Timesync message transmission within the same [CanTSyn\\_Main-](#page-82-6)

**Rationale:** [\[SWS\\_CanTSyn\\_00121\]](#page-36-2) is to ensure, that the first cyclic transmission is requested in the same main function call in which also cyclicMsgResumeCounter reaches 0 (refer to term "earliest possible" main function in [\[SWS\\_CanTSyn\\_00028\]](#page-28-3)). If the message is actually really transmitted depends also on the debounceCounter.

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

37 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[Function](#page-82-6) call by requesting either a SYNC message transmission.c

<span id="page-36-0"></span>**7.4.5 Calculation and Assembling of Time Synchronization Messages**

<span id="page-37-0"></span>**7.4.5.1 Global Time Calculation**

• SyncTimeSec

• SyncTimeNSec,

T0SYNC from [StbM](#page-9-2)

message on the bus.

the requirements below.

<span id="page-37-1"></span>**[SWS\_CanTSyn\_00149]**

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

GetCurrentTime and

message is requested, the Time Master shall

SyncTimeSec field of the message data.

• [OVS](#page-9-14) and

[StbM](#page-9-2)

In addition to the message fields (refer to chapter [7.3\)](#page-18-2)

on the bus for Synchronized Time Domains:

• T0SYNC: Global Time retrieved from [StbM](#page-9-2)

• T0SYNC\_ns: Nanosecond part of T0SYNC

which are actually transmitted on the bus by the Time Master, this chapter defines and uses the following internal variables for calculation of the Global Time to be transmitted

• T0VLT: Virtual Local Time that corresponds to T0SYNC. Retrieved together with

• T1VLT: Egress timestamp of SYNC message relative to Virtual Local Time in

• T1CAN: Egress timestamp of SYNC message as captured by CAN controller HW

• T4: Correction value for T0SYNC, which accounts for the delay between retrieving the time tuple [T0SYNC;T0VLT] from [StbM](#page-9-2) and actually transmitting the SYNC

• TcurrentTime\_CAN: Current local time as read from CAN controller HW when TX con-

Refer to [Figure](#page-7-1) [1.1](#page-7-1) and to sequence diagram [Figure](#page-86-1) [9.2](#page-86-1) for a better understanding of all steps of the Global Time Calculation sequence of the Time Master as specified in

dIf for a Synchronized Time Domain a cyclic or immediate transmission of a SYNC

1. get current Synchronized Time Base's Time Tuple as [T0SYNC;T0VLT] via StbM\_-

2. call LSduR\_CanTSynTransmit with the seconds portion of T0SYNC written to

38 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

firmation interrupt for SYNC message is processed in CanTSyn

After a successful transmission of the SYNC message the CanTSyn captures the

dUpon successful SYNC message TX confirmation for a Synchronized Time Domain and if no TX confirmation timeout has occurred (refer to [\[SWS\\_CanTSyn\\_00033\]](#page-30-1)) the Time Master shall within the TX confirmation routine ([CanTSyn\\_TxConfirmation](#page-79-2))

**–** Retrieve T1CAN as egress timestamp from CAN controller HW value via

**–** Retrieve T1VLT as egress timestamp by reading current Virtual Local Time

**Note:** If SW timestamping is used, SW should immediately establish a protection against interruptions in the TX confirmation callback - unless interrupt nesting is disabled (when this is typically done implicitly by the controller). Any delay of StbM\_-

Based on the egress timestamps T1CAN and T1VLT, respectively, CanTSyn can calculate the delay between reading the tuple [T0SYNC;T0VLT] from [StbM](#page-9-2) via StbM\_GetCur-

• whether the [StbM](#page-9-2) is using for internal time measurement the same time source

This can be done either in the TX confirmation routine ([CanTSyn\\_TxConfirmation](#page-79-2))

39 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

rentTime and actual transmission of T0SYNC in the SYNC message on the bus.

T4, which accounts for that delay, is calculated in 3 different ways depending on

value via StbM\_GetCurrentVirtualLocalTime

egress timestamp of the SYNC message.

• if HW timestamping is enabled,

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20070](#page-16-3)

CanIf\_GetEgressTimeStamp

GetCurrentVirtualLocalTime would impair precision.

• whether HW timestamping is enabled or not and

or in the subsequent [CanTSyn\\_MainFunction](#page-82-6) invocation.

as the CanTSyn for Virtual Local Time

<span id="page-38-1"></span>**[SWS\_CanTSyn\_00151]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

• HW timestamping is disabled,

<span id="page-38-0"></span>**[SWS\_CanTSyn\_00150]**

• else

c

d If *Status:* DRAFT

CanTSyn shall after successful capture of the egress timestamp (refer to

• CanTSyn is using for internal time measurement the same time source as the

CanTSyn shall after successful capture of the egress timestamp (refer to

**Note:** In case CanTSyn uses for internal time measurement the same time source as

• CanTSyn is using for internal time measurement a different time source as the

CanTSyn shall after successful capture of the egress timestamp (refer to

40 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00150\]](#page-38-0)):

<span id="page-39-0"></span>**[SWS\_CanTSyn\_00152]**

[\[SWS\\_CanTSyn\\_00150\]](#page-38-0))

<span id="page-39-1"></span>**[SWS\_CanTSyn\_00153]**

[\[SWS\\_CanTSyn\\_00150\]](#page-38-0)):

*Status:* DRAFT

with T1VLT = T1CAN

*Status:* DRAFT

c

d If

c

d If • calculate T4 = T0SYNC\_ns + (T1VLT - T0VLT)

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20070](#page-16-3)

• calculate T4 = T0SYNC\_ns + T1VLT - T0VLT,

the [StbM](#page-9-2) for Virtual Local Time T1CAN equals T1VLT.

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20070](#page-16-3)

1. establish a protection against interruptions

2. read TcurrentTime\_CAN via CanIf\_GetCurrentTime,

4. release the protection against interruptions and

3. read T1VLT via StbM\_GetCurrentVirtualLocalTime,

• HW timestamping is enabled and

[StbM](#page-9-2) for Virtual Local Time,

• HW timestamping is enabled and

[StbM](#page-9-2) for Virtual Local Time,

5. calculate T4 = T0SYNC\_ns + (T1VLT - T0VLT) - (TcurrentTime\_CAN - T1CAN)

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of T4

**Note:** The term TcurrentTime\_CAN - T1CAN compensates the interrupt delay from egress timestamping in HW until T1VLT can be sampled in [CanTSyn\\_TxConfirmation](#page-79-2) via

dIf for a Synchronized Time Domain a FUP message is due, the Time Master shall

d[OVS](#page-9-14) shall be set within FUP messages if the transmitter detects a nanosecond overflow greater than the defined range of StbM\_TimeStampType.nanoseconds (refer to [\[SWS\\_CanTSyn\\_00154\]](#page-40-2)). The leftover part of seconds which does not fit into StbM\_-

41 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

(a) seconds portion of T4 (T4 >= 1s) to the [OVS](#page-9-14) field and

(b) nanoseconds portion of T4 to the SyncTimeNSec field

c

c

and hence the Global Time.

<span id="page-40-2"></span>**[SWS\_CanTSyn\_00154]**

<span id="page-40-0"></span>**7.4.5.2 OVS Calculation**

<span id="page-40-1"></span>**[SWS\_CanTSyn\_00047]**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

TimeStampType.nanoseconds shall be written to [OVS](#page-9-14).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

StbM\_GetCurrentVirtualLocalTime.

1. call LSduR\_CanTSynTransmit and

2. write the following data to the message:

dThe [SGW](#page-9-13) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBase Status is not set the [SGW](#page-9-13) value shall be SyncToGTM. Otherwise the [SGW](#page-9-13) value shall

dA Sequence Counter ([SC](#page-9-9)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC messages and shall be incremented by 1 continuously on every transmission request of a SYNC mes-

dThe Sequence Counter ([SC](#page-9-9)) value for a FUP message shall be set to the [SC](#page-9-9) value of

dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-10-8) shall be used to calculate

42 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-41-0"></span>**7.4.5.3 SGW Calculation**

<span id="page-41-6"></span>**[SWS\_CanTSyn\_00030]**

<span id="page-41-3"></span>**[SWS\_CanTSyn\_00048]**

<span id="page-41-4"></span>**[SWS\_CanTSyn\_00049]**

<span id="page-41-2"></span>**7.4.5.5 CRC Calculation**

<span id="page-41-5"></span>**[SWS\_CanTSyn\_00050]**

the [CRC](#page-9-8) if configured.

c

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

<span id="page-41-1"></span>**7.4.5.4 Sequence Counter Calculation**

sage. It shall wrap around at 15 to 0 again.c

the corresponding SYNC message.c

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035](#page-15-2)

be set to SyncToSubDomain.c

<span id="page-42-0"></span>**[SWS\_CanTSyn\_00054]**

<span id="page-42-1"></span>**[SWS\_CanTSyn\_00055]**

[DataIDList](#page-107-1)).c

DataID last."c

**and FUP messages**

**FUP messages**

[CRC](#page-9-8)).

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035](#page-15-2)

of data elements of Time Synchronization messages.

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

other bytes in ascending order, and the DataID last."c

bytes in ascending order, and the DataID last.c

dThe DataID shall be calculated as DataID = DataIDList[SC], where DataIDList is given by configuration for each message type (refer to configuration containers [CanTSynGlobalTimeSyncDataIDList](#page-104-1) and [CanTSynGlobalTimeFup-](#page-107-1)

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

dIf [CanTSynUseExtendedMsgFormat](#page-102-0) is FALSE, CanTSyn shall generate the [CRC](#page-9-8) of SYNC and FUP Messages by calculating the [CRC](#page-9-8) over bytes 2 to 7 and the DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and the

<span id="page-42-2"></span>**[SWS\_CanTSyn\_00236] CRC generation for not ICV secured, extended SYNC**

dIf [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE, CanTSyn shall generate the [CRC](#page-9-8) of Extended SYNC and FUP Messages which are not [ICV](#page-9-10) secured by calculating the [CRC](#page-9-8) over bytes 2 to 15 and the DataID, where byte 2 is applied first, followed by the

<span id="page-42-3"></span>**[SWS\_CanTSyn\_00237] CRC generation for ICV secured, extended SYNC and**

dIf [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE, CanTSyn shall generate the [CRC](#page-9-8) of Extended SYNC and FUP Messages which are [ICV](#page-9-10) secured by calculating the [CRC](#page-9-8) over bytes 2 to 7 and the DataID, where byte 2 is applied first, followed by the other

**Note:** If [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE and the message is [ICV](#page-9-10) secured, bytes 8 to 15 are ignored for [CRC](#page-9-8) generation because for [ICV](#page-9-10) secured messages the [ICV](#page-9-10) will be calculated after the [CRC](#page-9-8) (i.e., it cannot be considered for the

43 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-43-0"></span>**7.4.5.6 ICV Generation**

<span id="page-43-1"></span>**[SWS\_CanTSyn\_00161]**

each Time Domain.

<span id="page-43-2"></span>**[SWS\_CanTSyn\_00163]**

<span id="page-43-3"></span>**[SWS\_CanTSyn\_00164]**

<span id="page-43-4"></span>**[SWS\_CanTSyn\_00165]**

types 0x78 and 0x88.c

<span id="page-43-5"></span>**[SWS\_CanTSyn\_00166]**

nessValueId.c

c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

• the [SYNC](#page-9-15) payload (byte 0 .. 7),

• the [FUP](#page-9-16) payload (byte 0 .. 9)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

Length and use the full [FV](#page-9-17) in [ICV](#page-9-10) generation.c

dThe CanTSyn shall calculate the [ICV](#page-9-10) using

• and the [FV](#page-9-17) (if configured by [CanTSynIcvGenerationFvIdRef](#page-120-0)).

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-10-7) for the configuration details of [FV](#page-9-17) referenced in

dWhen the [FV](#page-9-17) is referenced (refer [CanTSynIcvGenerationFvIdRef](#page-120-0)) and the configured truncated [FV](#page-9-17) length (StbMFreshnessValueTruncLength) == [FV](#page-9-17) length ( StbMFreshnessValueLength) in StbM, the Time Master shall call the StbM\_Get-

dWhen the FV is referenced (refer [CanTSynIcvGenerationFvIdRef](#page-120-0)) and the configured truncated [FV](#page-9-17) length (StbMFreshnessValueTruncLength) < FV length ( StbMFreshnessValueLength), the Time Master shall call the StbM\_GetTxFreshnessTruncData Api to obtain the FV and the truncated FV by using the StbMFresh-

dWhen the [FV](#page-9-17) is not referenced (refer [CanTSynIcvGenerationFvIdRef](#page-120-0)), the Time Master shall not include the [FV](#page-9-17) in the [ICV](#page-9-10) generation and fill 0 for FVL field in message

dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct the message types 0x78 and 0x88 with the full [FV](#page-9-17), set the FVL to StbMFreshnessValue-

44 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

TxFreshness Api to obtain the [FV](#page-9-17) by using the StbMFreshnessValueId.c

dIf StbM\_GetTxFreshnessTruncData returns E\_OK, the Time Master shall construct the message types 0x78 or 0x88 with truncated [FV](#page-9-17), set the FVL to StbM-

dIf StbM\_GetTxFreshness or StbM\_GetTxFreshnessTruncData return a non-

• stop the ICV generation and accordingly fill 0 for FVL and ICVL fields in message

• call Det\_ReportRuntimeError with the parameter ErrorId set to [CANTSYN\\_](#page-73-4)

• call IdsM\_SetSecurityEventWithContextData with the parameter EventId

Refer to the chapter 10.2.5 in [\[7\]](#page-10-9) for the configuration details of [CSM](#page-9-6) job used for [ICV](#page-9-10)

dIf [CanTSynIcvGenerationBase](#page-118-0) for the Time Domain is configured to [ICV\\_MAC](#page-118-1),

dIf [CanTSynIcvGenerationBase](#page-118-0) for the Time Domain is configured to [ICV\\_SIG-](#page-118-2)[NATURE](#page-118-2), the Time Master shall call Csm\_SignatureGenerate to generate the [ICV](#page-9-10)

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The CSM job used to generate the [ICV](#page-9-10) can be configured to synchronous or asyn-

45 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the Time Master shall call Csm\_MacGenerate to generate the [ICV](#page-9-10) value.c

FreshnessValueTruncLength and use the full [FV](#page-9-17) in [ICV](#page-9-10) generation.c

recoverable error code (i.e, E\_NOT\_OK), the Time Master shall:

set to [SEV\\_TSYN\\_CAN\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-70-3).

<span id="page-44-0"></span>**[SWS\_CanTSyn\_00167]**

<span id="page-44-1"></span>**[SWS\_CanTSyn\_00168]**

c

generation.

value.c

<span id="page-44-2"></span>**[SWS\_CanTSyn\_00169]**

<span id="page-44-3"></span>**[SWS\_CanTSyn\_00170]**

chronous behaviour.

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

types 0x78 and 0x88,

[E\\_FRESHNESSFAILURE](#page-73-4),

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

it does not require further calls to [CSM](#page-9-6)).

dIf the [CSM](#page-9-6) job used to generate [ICV](#page-9-10) is configured in synchronous behaviour, the Time

dIf the [CanTSynIcvGenerationTimeout](#page-119-0) is set to 0, the Time Master shall not do

dIf [CanTSynIcvGenerationTimeout](#page-119-0) is set to any value > 0 and Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK, the Time Master shall start the

dIf [CanTSynIcvGenerationTimeout](#page-119-0) is set to any value > 0 and the [CanTSyn\\_Icv-](#page-80-3)[GenerationIndication](#page-80-3) callback is called, the Time Master shall stop the running

• the authentication build counter has reached the configuration value [CanTSyn-](#page-119-1)

• the verification of the ICV has returned a non-recoverable error such as returning

• or [CanTSynIcvGenerationTimeout](#page-119-0) expires before the notification of the

• stop the [ICV](#page-9-10) generation and accordingly fill 0 for ICVL field in message types

• and call IdsM\_SetSecurityEventWithContextData with the parameter

46 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-45-0"></span>**[SWS\_CanTSyn\_00171]**

<span id="page-45-1"></span>**[SWS\_CanTSyn\_00172]**

<span id="page-45-2"></span>**[SWS\_CanTSyn\_00173]**

<span id="page-45-3"></span>**[SWS\_CanTSyn\_00174]**

<span id="page-45-4"></span>**[SWS\_CanTSyn\_00175]**

then the Time Master shall

0x78 and 0x88,

c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

[CanTSynIcvGenerationTimeout](#page-119-0).c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

[CanTSynIcvGenerationTimeout](#page-119-0).c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

dIf one of the following conditions is true:

E\_NOT\_OK or KEY\_FAILURE,

[TxAuthenticationBuildAttempts](#page-119-1),

[CanTSyn\\_IcvGenerationIndication](#page-80-3) callback,

EventId set to [SEV\\_TSYN\\_CAN\\_ICV\\_GENERATION\\_FAILED](#page-70-4).

the [ICV](#page-9-10) generation timeout monitoring.c

Master shall disable [ICV](#page-9-10) generation timeout monitoring.c

dWith the notification of the [CanTSyn\\_IcvGenerationIndication](#page-80-3) callback and successful generation of [ICV](#page-9-10), the Time Master shall add the generated [ICV](#page-9-10) to the

dIf the FV is referenced (refer [CanTSynIcvGenerationFvIdRef](#page-120-0)), then the Time Master shall notify the successful transmission of messages of type 0x78 and 0x88 to

dFor every transmission of messages of type 0x78 and 0x88 the Time Master shall maintain an authentication build counter (refer [CanTSynTxAuthenticationBuil-](#page-119-1)

dUpon the initial processing of messages of type 0x78 and 0x88 the Time Master shall

dWhen StbM\_GetTxFreshness or StbM\_GetTxFreshnessTruncData return a recoverable error code (e.g., STBM\_E\_BUSY), then the Time Master shall increment the

dWhen Csm\_MacGenerate or Csm\_SignatureGenerate return a recoverable error code (e.g., E\_BUSY, QUEUE\_FULL), then the Time Master shall increment the authen-

47 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[ICV](#page-9-10) field in message types 0x78 and 0x88 and transmit the [FUP](#page-9-16).c

<span id="page-46-0"></span>**[SWS\_CanTSyn\_00176]**

<span id="page-46-1"></span>**[SWS\_CanTSyn\_00177]**

<span id="page-46-2"></span>**[SWS\_CanTSyn\_00210]**

<span id="page-46-3"></span>**[SWS\_CanTSyn\_00211]**

<span id="page-46-4"></span>**[SWS\_CanTSyn\_00212]**

*Status:* DRAFT

authentication build counter.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

<span id="page-46-5"></span>**[SWS\_CanTSyn\_00213]**

tication build counter.c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

set the authentication build counter to 0.c

[dAttempts](#page-119-1)).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

[FVM](#page-9-18) by calling StbM\_SPduTxConfirmation.c

<span id="page-47-3"></span>**[SWS\_CanTSyn\_00214]**

dIf

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

call of [CanTSyn\\_MainFunction](#page-82-6).c

<span id="page-47-0"></span>**7.4.5.7 Message Assembling**

assemble the message as follows:

1. Calculate [OVS](#page-9-14) (FUP only)

2. Calculate [SGW](#page-9-13) (FUP only)

within the related message

<span id="page-47-1"></span>**7.5 Acting as Time Slave**

5. Calculate [CRC](#page-9-8) (configuration dependent)

priate position within the related message

<span id="page-47-2"></span>**[SWS\_CanTSyn\_00056]**

3. Calculate [SC](#page-9-9)

c

• building the authenticated message has failed

[CanTSynTxAuthenticationBuildAttempts](#page-119-1),

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20073](#page-16-2)

• and the authentication build counter has not yet reached the configuration value

then the Time Master shall retry the freshness attempt and ICV calculation in the next

dFor each transmission of a Time Synchronization message the CanTSyn module shall

6. Fetch [FV](#page-9-17) (configuration dependent) and append FVL, ICVL and [FV](#page-9-17) in the appro-

7. Calculate [ICV](#page-9-10) (configuration dependent) and append in the appropriate position

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

48 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

segment of a communication network, being a consumer for this Time Base.

4. Copy all data to the appropriate position within the related message

<span id="page-48-0"></span>**7.5.1 SYNC and FUP message processing**

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

dThe CanTSyn shall only accept a SYNC message with Type equal to 0x20 and a correct CRC value if [CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_VALIDATED](#page-124-1).c

dThe CanTSyn shall only accept a SYNC message with Type equal to 0x10 if

dThe CanTSyn shall only accept a SYNC message with Type equal to 0x10 or 0x20

dThe CanTSyn shall only accept a SYNC message with Type equal to 0x10 or a SYNC message with Type equal to 0x20 and a correct [CRC](#page-9-8) value if [CanTSynRxCrc-](#page-124-0)

dIf [CanTSynRxIcvVerificationType](#page-125-0) is configured to [ICV\\_VERIFIED](#page-125-4), the CanTSyn shall perform ICV verification for FUP messages with ICV (Message type:

The CanTSyn shall consider ICV verification as failed for FUP messages without ICV

dIf [CanTSynRxIcvVerificationType](#page-125-0) is configured to [ICV\\_NOT\\_VERIFIED](#page-125-1), the CanTSyn shall not perform the ICV verification and the FUP messages shall not con-

The CanTSyn shall consider ICV verification as failed for FUP messages with ICV

49 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_NOT\\_VALIDATED](#page-124-2).c

if [CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_IGNORED](#page-124-3).c

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

[Validated](#page-124-0) is configured to [CRC\\_OPTIONAL](#page-124-4).

<span id="page-48-1"></span>**[SWS\_CanTSyn\_00057]**

<span id="page-48-3"></span>**[SWS\_CanTSyn\_00058]**

<span id="page-48-4"></span>**[SWS\_CanTSyn\_00059]**

<span id="page-48-2"></span>**[SWS\_CanTSyn\_00109]**

<span id="page-48-5"></span>**[SWS\_CanTSyn\_00178]**

<span id="page-48-6"></span>**[SWS\_CanTSyn\_00179]**

0x78, 0x88).

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

(Message type: Type: 0x18, 0x28).c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

(Message Type: 0x78, 0x88).c

tain an ICV value (Message type: 0x18, 0x28).

c

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

dIf [CanTSynRxIcvVerificationType](#page-125-0) is configured to [ICV\\_IGNORED](#page-125-2), the

The CanTSyn shall ignore the ICV in FUP messages with ICV (Message type: 0x78,

dIf [CanTSynRxIcvVerificationType](#page-125-0) is configured to [ICV\\_OPTIONAL](#page-125-3), the CanTSyn shall perform ICV verification for FUP messages with ICV (Message type:

The CanTSyn shall not perform ICV verification for FUP messages without ICV (Mes-

dIf [CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_VALIDATED](#page-124-1), the CanTSyn shall

dIf [CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_NOT\\_VALIDATED](#page-124-2), the CanTSyn

50 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• with a Sequence Counter identical to the value of the corresponding SYNC mes-

• with a Sequence Counter identical to the value of the corresponding SYNC mes-

<span id="page-49-2"></span>**[SWS\_CanTSyn\_00180]**

<span id="page-49-3"></span>**[SWS\_CanTSyn\_00181]**

sage type: 0x18, 0x28).

<span id="page-49-0"></span>**[SWS\_CanTSyn\_00060]**

only accept a FUP message

sage

sage

0x88).c

0x78, 0x88).

c

c

c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

CanTSyn shall not perform the ICV verification.

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

• and Type equal to 0x28 or 0x88

• and a correct [CRC](#page-9-8) value.

shall only accept a FUP message

• and Type equal to 0x18 or 0x78.

<span id="page-49-1"></span>**[SWS\_CanTSyn\_00061]**

<span id="page-50-0"></span>**[SWS\_CanTSyn\_00062]**

only accept a FUP message

<span id="page-50-2"></span>**[SWS\_CanTSyn\_00110]**

sage

only accept

value.

SYNC message).c

<span id="page-50-3"></span>**[SWS\_CanTSyn\_00182]**

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

[CAN\\_MSG\\_SEQUENCE\\_ERROR](#page-70-5).c

and not in the Timesync modules.

<span id="page-50-1"></span>**[SWS\_CanTSyn\_00063]**

c

c

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

[out](#page-122-1) between the SYNC and its FUP message.

• and Type equal to 0x18, 0x28, 0x78 and 0x88.

dIf [CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_IGNORED](#page-124-3), the CanTSyn shall

dIf [CanTSynRxCrcValidated](#page-124-0) is configured to [CRC\\_OPTIONAL](#page-124-4), the CanTSyn shall

sponding SYNC message and Type equal to 0x18 or 0x78

• a FUP message with an identical Sequence Counter to the value of the corre-

• or a FUP message with an identical sequence counter to the value of the corresponding SYNC message and Type equal to 0x28 or 0x88 and a correct [CRC](#page-9-8)

dFor each configured Time Slave (refer to [CanTSynGlobalTimeSlave](#page-122-0)) the CanTSyn module shall observe the reception timeout [CanTSynGlobalTimeFollowUpTime-](#page-122-1)

If the reception timeout occurs the sequence shall be reset (i.e., waiting for a new

dIf the SYNC message is received while the [CanTSynGlobalTimeFollowUpTime](#page-122-1)[out](#page-122-1) is running, the Time Slave shall discard the received SYNC message, reset the sequence (i.e. waiting for a new SYNC) and raise the security event [SEV\\_TSYN\\_-](#page-70-5)

**Note:** The general timeout monitoring for the Time Base update is located in the [StbM](#page-9-2)

51 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• with a Sequence Counter identical to the value of the corresponding SYNC mes-

<span id="page-51-1"></span>**[SWS\_CanTSyn\_00064]**

<span id="page-51-2"></span>**[SWS\_CanTSyn\_00183]**

<span id="page-51-3"></span>**[SWS\_CanTSyn\_00207]**

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

quence (i.e. waiting for a new SYNC).c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

[rityEventReporting](#page-93-0) is true)

filter out all possible fake SYNC scenarios.

EventId set to [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_ERROR](#page-70-5).c

alTime.c

dIf

*Upstream requirements:* [RS\\_TS\\_20032,](#page-14-1) [RS\\_TS\\_20034](#page-15-1)

dFor a valid pair of SYNC and FUP messages with successfully validated set of values SyncTimeSec, [OVS](#page-9-14) and SyncTimeNSec a new Rx Time Tuple [TGRx;T2VLT] (refer to [\[5\]](#page-10-7)), consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated (refer to [\[SWS\\_CanTSyn\\_00146\]](#page-54-1), [\[SWS\\_CanTSyn\\_00147\]](#page-55-0), [\[SWS\\_CanTSyn\\_00148\]](#page-55-1)) and forwarded to the [StbM](#page-9-2) module via StbM\_BusSetGlob-

dWhen for a Time Domain any SYNC or FUP message is received within [CanTSyn-](#page-123-0)[GlobalTimeRxDebounceTime](#page-123-0) after the previous Timesync message of that Time Domain, then the Time Slave shall discard the received message and reset the se-

• for a Time Domain Security Event reporting is enabled ([CanTSynEnableSecu-](#page-93-0)

• and any SYNC or FUP message is received within [CanTSynGlobalTimeRxDe](#page-123-0)[bounceTime](#page-123-0) after the previous Timesync message of that Time Domain,

then the Time Slave shall raise the security event [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_-](#page-70-5) [ERROR](#page-70-5), i.e., call IdsM\_SetSecurityEventWithContextData with parameter

**Rationale:** Intention of [\[SWS\\_CanTSyn\\_00182\]](#page-50-3) and [\[SWS\\_CanTSyn\\_00183\]](#page-51-2) is to improve robustness of the CanTSyn module against message sequence errors, specifically injection of fake SYNC messages by an attacker. Note that this will not allow to

This chapter describes the workflow, how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd step).

52 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-51-0"></span>**7.5.2 Validation and Disassembling of Time Synchronization Messages**

<span id="page-52-0"></span>**7.5.2.1 Global Time Calculation**

Tuple for Synchronized Time Domains:

of StbM time and CAN HW clock.

• SyncTimeSec

• SyncTimeNSec,

in the StbM).

and CAN HW clock.

[gationDelay](#page-127-1)

requirements below.

• [OVS](#page-9-14) and

In addition to the message fields (refer to chapter [Section](#page-18-2) [7.3\)](#page-18-2)

controller or by SW in [CanTSyn\\_RxIndication](#page-78-4).

• TGRx : Global Time component of the Rx Time Tuple.

which are actually received by the Time Slave on the bus from the Time Master, this chapter defines and uses the following internal variables for calculation of the Rx Time

• T0: Global Time (seconds portion) received from Time Master in SYNC message.

• T1VLT: Ingress timestamp of SYNC message as captured by HW in the CAN

• T2VLT: Virtual Local Time component of the Rx Time Tuple (equivalent to TV\_Rx

• T3VLT: Current time read out from CAN controller hardware - used for correlation

• T5VLT: Current virtual local time in StbM - used for correlation of StbM local time

• T4: Correction value for T0 as received from the Time Master. It is calculated

• TPD: SYNC propagation delay as configured by [CanTSynGlobalTimePropa-](#page-127-1)

Refer to [Figure](#page-7-1) [1.1](#page-7-1) and to the sequence diagram in [Figure](#page-88-1) [9.4](#page-88-1) as well as to the flow chart for evaluating Timesync messages in [Figure](#page-53-1) [7.4](#page-53-1) for a better understanding of all steps of the Global Time calculation sequence of the Time Slave as specified in the

53 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

from values of [OVS](#page-9-14) and SyncTimeNSec field in the FUP message.

• TSRD: SYNC reception delay as difference between T3VLT and T1VLT.

Receive Timesyn Message

Time Source of StbM == CAN controller free running counter

 

 ! " "

## \$%&

-

[YES]

HW Timestamping?

[NO] [YES]

Retrieve the SyncTimeSec field of the SYNC message; T0 = SyncTimeSec

T2\_VLT = T1\_VLT

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20070](#page-16-3)

1. immediately establish a protection against interruption

via StbM\_GetCurrentVirtualLocalTime from the StbM

T\_SRD = 0

-

<span id="page-53-0"></span>**[SWS\_CanTSyn\_00144]**

be released

*Status:* DRAFT

Sample current local time of StbM: StbM\_GetVirtualLocalTime(&T1\_VLT)

T\_SRD = 0

T2\_VLT = T1\_VLT

 

Message Type

[SYNC] [FUP]

-

Retrieve HW timestamp T1\_VLT of SYNC message from the PDU's meta data item of type TIMETUPLE\_TYPE\_PTR

<span id="page-53-1"></span>**Figure 7.4: Evaluate Timesync message**

dFor a Time Slave, on invocation of [CanTSyn\\_RxIndication](#page-78-4) for a SYNC message,

2. and directly afterwards retrieve the reference time T1VLT for the SYNC message

**Note:** Once T1VLT has been retrieved, protection against interruptions may

54 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

and if [CanTSynHardwareTimestampSupport](#page-94-1) is set to FALSE, CanTSyn shall

 

 

[NO]

-

CanIf\_GetCurrentTime(&T3\_VLT); StbM\_GetCurrentVirtualLocalTime(&T5\_VLT)

T\_SRD = T3\_VLT - T1\_VLT

T2\_VLT = T5\_VLT - T\_SRD

 

Retrieve SyncTimeNSec and OVS fields of the FUP message; T4 = SyncTimeNSec + OVS

-

 

StbM\_BusSetGlobalTime (TGRx; T2\_VLT)

TGRx = T0 + T4 + T\_PD

3. set the T2VLT part of the Rx Time Tuple to the value of T1VLT (i.e., T2VLT = T1VLT)

**Note:** Immediate protection against interruptions means that there shall be no frame checks before (if called in context of the RX interrupt with interrupt nesting disabled, interrupt protection is typically implicitly ensured by the controller). Once the interrupts are locked, it is ok to check whether the received message is a SYNC message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., CRC validation, SC validation, etc.) shall be done before taking T1VLT. Once T1VLT has been sampled it is ok to remove the protection against interruptions and to make the necessary validations. This means that T1VLT will be taken even if the

dFor a Time Slave, on invocation of [CanTSyn\\_RxIndication](#page-78-4) for a SYNC message,

dFor a Time Slave, on invocation of [CanTSyn\\_RxIndication](#page-78-4) for a SYNC message

• set T2VLT part of the Rx Time Tuple to the value of T1VLT (i.e., T2VLT = T1VLT)

55 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• and if the StbM uses the CAN controller hardware counter as Virtual Local Time

• retrieve T1VLT from the meta data item of type TIMETUPLE\_TYPE\_PTR of the

and if [CanTSynHardwareTimestampSupport](#page-94-1) is set to TRUE, CanTSyn shall

• retrieve T0 from the SyncTimeSec field of the SYNC message

• and if [CanTSynHardwareTimestampSupport](#page-94-1) is set to TRUE

source for the Time Base (refer to StbMLocalTimeClock),

• and set the SYNC reception delay TSRD to 0.

5. retrieve T0 from the SyncTimeSec field of the SYNC message

succeeding validations fail and thus making the snapshot superfluous.

4. set the SYNC reception delay TSRD to 0

c

c

c

<span id="page-54-0"></span>**[SWS\_CanTSyn\_00145]**

<span id="page-54-1"></span>**[SWS\_CanTSyn\_00146]**

CanTSyn shall

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

PDU identified by parameter [RxPduId](#page-78-5)

• convert T1VLT to a representation in ns

<span id="page-55-0"></span>**[SWS\_CanTSyn\_00147]**

*Status:* DRAFT

applying the following sequence:

c

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20070](#page-16-3)

1. protect the following two steps against interruptions

5. T2VLT shall be calculated as T5VLT - TSRD

1. retrieve the following data from the FUP message

quent [CanTSyn\\_MainFunction](#page-82-6) invocation CanTSyn shall

• and the SyncTimeNSec field

1. calculate TGRx as (T0 + T4 + TPD).

2. and calculate T4 = OVS + SyncTimeNSec

the local instance of the Global Time.

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

<span id="page-55-1"></span>**[SWS\_CanTSyn\_00148]**

CanTSyn shall

*Status:* DRAFT

• the OVS field

SetGlobalTime

dFor a Time Slave, on invocation of [CanTSyn\\_RxIndication](#page-78-4) for a SYNC message,

Local Time source for the Time Base (refer to StbMLocalTimeClock)

CanTSyn shall correlate the CAN HW time and the Virtual Local Time of the StbM by

2. retrieve the current time of the CAN controller hardware counter via CanIf\_-

3. retrieve the current value of the Virtual Local Time of the corresponding Time Base in the StbM via StbM\_GetCurrentVirtualLocalTime as T5VLT,

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of

dFor a Time Slave, on invocation of [CanTSyn\\_RxIndication](#page-78-4) for a FUP message,

Either in the same Rx indication routine ([CanTSyn\\_RxIndication](#page-78-4)) or in the subse-

2. and forward the new Rx Time Tuple [TGRx; T2VLT] to the StbM via StbM\_Bus-

56 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

GetCurrentTime and convert it to the Virtual Local Time T3VLT,

4. calculate the SYNC reception delay TSRD as (T3VLT - T1VLT)

• and if the StbM does not use the CAN controller hardware counter as Virtual

• and if [CanTSynHardwareTimestampSupport](#page-94-1) is set to TRUE

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of

d[OVS](#page-9-14) (FUP only) shall be considered on the receiver side to retrieve the second portion

dIf the [SGW](#page-9-13) value (in the FUP message) is set to SyncToSubDomain, the SYNC\_TO\_- GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it shall be set

[Figure](#page-57-0) [7.5](#page-57-0) illustrates the Sequence Counter validation of a Time Slave for SYNC mes-

57 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

local instance of the Global Time, which depends on time tuple [TGRx;T2VLT].

c

<span id="page-56-0"></span>**7.5.2.2 OVS Consideration**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

of the received Synchronized Time Base.c

*Upstream requirements:* [RS\\_TS\\_20032,](#page-14-1) [RS\\_TS\\_20034](#page-15-1)

<span id="page-56-2"></span>**7.5.2.4 Sequence Counter Validation**

<span id="page-56-4"></span>**[SWS\_CanTSyn\_00075]**

<span id="page-56-1"></span>**7.5.2.3 SGW Calculation**

<span id="page-56-3"></span>**[SWS\_CanTSyn\_00133]**

to FALSE.c

sages.

Sequence Counter stuck? ((SC(n) - SC(n-1) == 0))

> 

Valid sequence counter (SC) jumps count ++

-

[yes]

<span id="page-57-0"></span>Final

**Figure 7.5: Sequence Counter Validation**

58 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Counter is valid Sequence Counter

 

Initial

Timeout Present? (TIMEOUT bit = 1)

 

-

-

 

 

[yes]

[no]

-

 

 

Sequence

[yes]

[no]

 

Sequence counter jump within valid range? ((SC(n) - SC(n-1)) > 0 AND (SC(n) - SC(n-1)) <= CanTSynGlobalTimeSequenceCounterJumpWidth)

[no]

[no]

[yes]

[no]

First Message after Startup?

Sequence Counter Jump Width Check enabled? (CanTSynGlobalTimeSequenceCounterJumpWidth > 0)

> Valid sequence counter (SC) jumps count = 1

[yes]

-

 

  AUTOSAR CP R24-11

First message in Timeout with non-stuck sequence counter

-

Valid sequence counter (SC) jumps count = 0

 

 

is not valid

[yes]

Valid sequence counter (SC) jumps count = 0

[yes]

-

 

 

Sequence Counter jump below threshold? ((SC(n) - SC(n-1)) <= CanTSynGlobalTimeSequenceCounterJumpWidth)

[no]

[no]

[no]

[yes]

Sequence Counter validation still in hysteresis? (Valid sequence counter (SC) jumps count < CanTSynGlobalTimeSequenceCounterHysteresis + 1)

<span id="page-58-3"></span>**[SWS\_CanTSyn\_00076]**

sage shall be ignored.c

<span id="page-58-0"></span>**[SWS\_CanTSyn\_00221]**

SYNC message as valid.c

<span id="page-58-1"></span>**[SWS\_CanTSyn\_00222]**

<span id="page-58-2"></span>**[SWS\_CanTSyn\_00223]**

*Status:* DRAFT

dUpon reception of a SYNC message, if

[quenceCounterJumpWidth](#page-123-1) > 0)

Counter value as valid, else as invalid.c

synchronization status timeBaseStatus),

SYNC

sage as valid.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

• the message is not the first SYNC message after startup

dThe Sequence Counter of each SYNC message must match to the Sequence Counter of the next incoming FUP message of the same Time Domain. Otherwise, the contents of the already received SYNC message shall be discarded and the received FUP mes-

dUpon reception of a SYNC message, if the message is the first SYNC message after startup, then a Time Slave shall consider the Sequence Counter value of the

**Rationale:** After startup it makes sense to skip the Sequence Counter check and allow the Sequence Counter of the Time Slave to synchronize to the one of the Time Master.

dUpon reception of a SYNC message, if the Sequence Counter check is disabled for

then a Time Slave shall consider the Sequence Counter value of the SYNC mes-

• and Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSe-](#page-123-1)

• and the Time Domain is not in timeout (i.e., TIMEOUT bit not set in Time Base

then a Time Slave shall check the difference value between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC message.

If the difference value is greater than 0 and less or equal than [CanTSynGlobalTime-](#page-123-1)[SequenceCounterJumpWidth](#page-123-1), then a Time Slave shall consider the Sequence

59 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

This chapter specifies how to apply an optional hysteresis ([CanTSynGlobalTime-](#page-123-2)[SequenceCounterHysteresis](#page-123-2), refer to [\[SWS\\_CanTSyn\\_00227\]](#page-60-1)) to check if the Sequence Counter **value** is valid, i.e., if the Sequence Counter check is actually

This requires that a number of consecutive Sequence Counter **jump**s are valid. Requirements [\[SWS\\_CanTSyn\\_00224\]](#page-59-0), [\[SWS\\_CanTSyn\\_00225\]](#page-59-1) and [\[SWS\\_CanTSyn\\_00226\]](#page-60-0) specify when an individual Sequence Counter jump is

The hysteresis improves robustness against a scenario with a buggy master implementation or injection of invalid master messages, i.e., when the Sequence Counter increments by more than [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-123-1). In such a scenario (without any hysteresis) a message with any (also invalid) Sequence Counter value would cause the Time Slave to leave the Timeout state although the

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-123-1)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-123-1)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the message is the first SYNC message in Timeout for which the Sequence

60 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Sequence Counter is not incremented correctly. A hysteresis avoids this.

then a Time Slave shall consider Sequence Counter jump as invalid.c

**7.5.2.4.1 Sequence Counter Hysteresis**

successful.

considered to be valid.

<span id="page-59-0"></span>**[SWS\_CanTSyn\_00224]**

<span id="page-59-1"></span>**[SWS\_CanTSyn\_00225]**

*Status:* DRAFT

*Status:* DRAFT

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-123-1) > 0)

nization status timeBaseStatus)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

previous SYNC message is 0,

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-123-1) > 0)

Counter is not stuck,

nization status timeBaseStatus)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

a Time Slave shall consider the Sequence Counter jump as valid.c

(refer to [\[SWS\\_CanTSyn\\_00224\]](#page-59-0)).

<span id="page-60-0"></span>**[SWS\_CanTSyn\_00226]**

*Status:* DRAFT

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-123-1) > 0)

previous message is not 0

quence Counter is not stuck

invalid, else as valid.c

<span id="page-60-1"></span>**[SWS\_CanTSyn\_00227]**

*Status:* DRAFT

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-123-1) > 0)

nization status timeBaseStatus)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

nization status timeBaseStatus)

*Upstream requirements:* [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034](#page-15-1)

**Rationale:** After a Timeout (e.g., due to a reset or disconnect of the Time Master) it is very likely that the Sequence Counter of the first received Timesync message is out of sync, i.e., the Sequence Counter difference exceeds [CanTSynGlobalTimeSe](#page-123-1)[quenceCounterJumpWidth](#page-123-1). To allow for faster re-synchronization of the Sequence Counter to the Time Master, the Sequence Counter of the first Timesync message is not checked for [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-123-1). However, a stuck Sequence Counter will always, i.e., also in this situation, be considered as invalid

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-123-1)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is not stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the

• and the message is not the first SYNC message in Timeout for which the Se-

then a Time Slave shall check if value of the difference between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC message

If the difference value exceeds the threshold [CanTSynGlobalTimeSequenceCoun](#page-123-1)[terJumpWidth](#page-123-1), then a Time Slave shall consider the Sequence Counter jump as

• Sequence Counter check is enabled (i.e., [CanTSynGlobalTimeSequence-](#page-123-1)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

61 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

exceeds the threshold [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-123-1).

a Time Slave shall check the number of consecutive valid Sequence Counter jumps (refer to requirements [\[SWS\\_CanTSyn\\_00224\]](#page-59-0), [\[SWS\\_CanTSyn\\_00225\]](#page-59-1) and

If the number of consecutive valid Sequence Counter jumps exceeds the value [CanTSynGlobalTimeSequenceCounterHysteresis](#page-123-2), a Time Slave shall consider

dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-10-8) shall be used to validate the

dThe DataID shall be calculated as DataID = DataIDList[[SC](#page-9-9)], where DataIDList

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

dIf [CanTSynUseExtendedMsgFormat](#page-102-0) is FALSE, CanTSyn shall validate the [CRC](#page-9-8) of SYNC and FUP Messages by calculating the [CRC](#page-9-8) over bytes 2 to 7 and the DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and the

<span id="page-61-4"></span>**[SWS\_CanTSyn\_00234] CRC validation of not ICV secured, extended SYNC and**

dIf [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE, CanTSyn shall validate the [CRC](#page-9-8) of Extended SYNC and FUP Messages which are not [ICV](#page-9-10) secured by calculating the [CRC](#page-9-8) over bytes 2 to 15 and the DataID, where byte 2 is applied first, followed by the

62 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the Sequence Counter value as valid, else as invalid.c

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035](#page-15-2)

is given by configuration for each message Type.c

of data elements of time synchronization messages.

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

other bytes in ascending order, and the DataID last.c

[\[SWS\\_CanTSyn\\_00226\]](#page-60-0))

<span id="page-61-0"></span>**7.5.2.5 CRC Validation**

<span id="page-61-1"></span>**[SWS\_CanTSyn\_00080]**

<span id="page-61-2"></span>**[SWS\_CanTSyn\_00084]**

<span id="page-61-3"></span>**[SWS\_CanTSyn\_00085]**

DataID last.c

**FUP messages**

[CRC](#page-9-8) if configured.

c

<span id="page-62-1"></span>**[SWS\_CanTSyn\_00235] CRC validation of ICV secured, extended SYNC and FUP**

dIf [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE, CanTSyn shall validate the [CRC](#page-9-8) of Extended SYNC and FUP Messages which are [ICV](#page-9-10) secured by calculating the [CRC](#page-9-8) over bytes 2 to 7 and the DataID, where byte 2 is applied first, followed by the other

**Note:** If [CanTSynUseExtendedMsgFormat](#page-102-0) is TRUE and the message is [ICV](#page-9-10) secured, bytes 8 to 15 are ignored for [CRC](#page-9-8) validation because for [ICV](#page-9-10) secured messages the [ICV](#page-9-10) will be calculated after the [CRC](#page-9-8) (i.e., it cannot be considered for the [CRC](#page-9-8)).

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-10-7) for the configuration details of [FV](#page-9-17) referenced in

then the Time Slave shall call the StbM\_GetRxFreshness Api to obtain the Freshness

• the StbMFreshnessValueId from the reference [CanTSynIcvVerifica-](#page-131-0)

• the StbMTruncatedFreshnessValue as received in the [FV](#page-9-17) field of the FUP

• the StbMTruncatedFreshnessValueLength as received in the FVL field of

• the StbMAuthVerifyAttempts as the number of failed verification attempts for

• the StbMFreshnessValueLength from the reference [CanTSynIcvVerifi-](#page-131-0)

63 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the current message (ICV verification attempt counter)

• the [FV](#page-9-17) is referenced (refer [CanTSynIcvVerificationFvIdRef](#page-131-0))

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20068](#page-16-1)

bytes in ascending order, and the DataID last.c

**messages**

<span id="page-62-0"></span>**7.5.2.6 ICV Verification**

<span id="page-62-2"></span>**[SWS\_CanTSyn\_00188]**

• and FVL > 0,

Value by using

in a received FUP message,

[tionFvIdRef](#page-131-0)

the FUP message

[cationFvIdRef](#page-131-0)

message

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

each Time Domain.

dWhen

c

dWhen the FVL is 0 in the received FUP, then the Time Slave shall not include the [FV](#page-9-17)

• the [FV](#page-9-17) is not referenced (refer [CanTSynIcvVerificationFvIdRef](#page-131-0))

then the Time Slave shall stop the ICV verification and consider ICV verification as

dIf StbM\_GetRxFreshness returns E\_OK, the Time Slave shall use the [FV](#page-9-17) in ICV

dIf StbM\_GetRxFreshness returned a non-recoverable error code (i.e, E\_NOT\_OK),

• call Det\_ReportRuntimeError with the parameter ErrorId set to [CANTSYN\\_](#page-73-4)

• and call IdsM\_SetSecurityEventWithContextData with the parameter

Refer to the chapter 10.2.5 in [\[7\]](#page-10-9) for the configuration details of [CSM](#page-9-6) job used for ICV

64 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• consider the ICV verification of a received FUP message as failed

EventId set to [SEV\\_TSYN\\_CAN\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-70-3).

<span id="page-63-0"></span>**[SWS\_CanTSyn\_00189]**

in the ICV verification.c

<span id="page-63-1"></span>**[SWS\_CanTSyn\_00190]**

• and FVL > 0,

<span id="page-63-2"></span>**[SWS\_CanTSyn\_00191]**

<span id="page-63-3"></span>**[SWS\_CanTSyn\_00193]**

then the Time Slave shall

in the received FUP,

dWhen

failed.c

verification.c

c

verification.

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

• stop the ICV verification,

[E\\_FRESHNESSFAILURE](#page-73-4),

• drop the received FUP message,

dIf [CanTSynIcvVerificationBase](#page-130-0) for the Time Domain is configured to [ICV\\_MAC](#page-130-1),

dIf [CanTSynIcvVerificationBase](#page-130-0) for the Time Domain is configured to [ICV\\_SIG-](#page-130-2)[NATURE](#page-130-2), the Time Slave shall call Csm\_SignatureVerify to verify the ICV value.c

**Note:** The mode parameter is intentionally left open for the implementer to choose (i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since it

The [CSM](#page-9-6) job used to generate the ICV can be configured to synchronous or asyn-

dThe ICV verification timeout observation is disabled, when the [CSM](#page-9-6) job to verify [ICV](#page-9-10) is configured in synchronous behaviour. In this case, the [CanTSynIcvVerification-](#page-130-3)

dIf Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK, the Time Slave shall

dThe [CanTSynIcvVerificationTimeout](#page-130-3) shall be stopped with the notification of

dWhen Csm\_MacVerify or Csm\_SignatureVerify return a recoverable error code

65 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

the Time Slave shall call Csm\_MacVerify to verify the ICV value.c

<span id="page-64-0"></span>**[SWS\_CanTSyn\_00194]**

<span id="page-64-1"></span>**[SWS\_CanTSyn\_00195]**

chronous behaviour.

<span id="page-64-2"></span>**[SWS\_CanTSyn\_00196]**

[Timeout](#page-130-3) shall be set to 0.c

<span id="page-64-3"></span>**[SWS\_CanTSyn\_00197]**

<span id="page-64-4"></span>**[SWS\_CanTSyn\_00198]**

<span id="page-64-5"></span>**[SWS\_CanTSyn\_00199]**

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

does not require further calls to [CSM](#page-9-6)).

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

start the [CanTSynIcvVerificationTimeout](#page-130-3).c

the [CanTSyn\\_IcvVerificationIndication](#page-81-4) callback.c

(e.g., E\_BUSY, QUEUE\_FULL), then the Time Slave shall

• consider the verification of received FUP message as failed

• and increment the authentication build counter for this FUP message.

• the authentication build counter has reached the configuration value [CanTSyn-](#page-130-4)

• the ICV verification attempt counter has reached the configuration value

• the verification of the ICV has returned a non-recoverable error such as returning

• [CanTSynIcvVerificationTimeout](#page-130-3) expires before the notification of the

• and call IdsM\_SetSecurityEventWithContextData with the parameter

dFor every reception of messages that require ICV verification, the Time Slave shall maintain an authentication build counter (refer to [CanTSynRxAuthentication-](#page-130-4)

dUpon the initial processing of messages that require ICV verification (i.e., upon the first attempt of a freshness and ICV check for each received message), the Time Slave

dWhen StbM\_GetRxFreshness returns a recoverable error code (e.g., STBM\_E\_BUSY), then the Time Slave shall increment the authentication build

66 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

c

c

<span id="page-65-0"></span>**[SWS\_CanTSyn\_00200]**

then the Time Slave shall

<span id="page-65-1"></span>**[SWS\_CanTSyn\_00215]**

[BuildAttempts](#page-130-4)).c

<span id="page-65-2"></span>**[SWS\_CanTSyn\_00216]**

<span id="page-65-3"></span>**[SWS\_CanTSyn\_00217]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

shall set the authentication build counter to 0.c

counter and shall not execute verification of the ICV.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

dIf one of the following conditions is true:

E\_NOT\_OK or KEY\_FAILURE,

[RxAuthenticationBuildAttempts](#page-130-4),

[CanTSynIcvVerificationAttempts](#page-129-0)

[CanTSyn\\_IcvVerificationIndication](#page-81-4) callback,

• stop the ICV verification and consider the ICV verification as failed,

EventId set to [SEV\\_TSYN\\_CAN\\_ICV\\_VERIFICATION\\_FAILED](#page-70-6).

<span id="page-66-2"></span>**[SWS\_CanTSyn\_00218]**

dIf

c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

call of [CanTSyn\\_MainFunction](#page-82-6).c

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

<span id="page-66-0"></span>**7.5.2.7 Message Disassembling**

<span id="page-66-1"></span>**[SWS\_CanTSyn\_00086]**

<span id="page-66-3"></span>**[SWS\_CanTSyn\_00219]**

*Status:* DRAFT

• the verification of the authenticated message has failed

[CanTSynRxAuthenticationBuildAttempts](#page-130-4),

• increment the ICV verification attempt counter

• and set the authentication build counter to 0.

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20073](#page-16-2)

[\[SWS\\_CanTSyn\\_00226\]](#page-60-0), [\[SWS\\_CanTSyn\\_00227\]](#page-60-1))

3. D matches to the defined Time Domain range for each Type

message as follows (all conditions must match):

[CanTSynGlobalTimeDomainId](#page-101-0))

• and the authentication build counter has not yet reached the configuration value

then the Time Slave shall retry the freshness attempt and ICV verification in the next

dIf the verification of the ICV could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), then the Time Slave shall

**Note:** Resetting the authentication build counter will prevent dropping the authentica-

dFor each received Time Synchronization message the CanTSyn shall validate the

2. [SC](#page-9-9) value is valid (refer to [\[SWS\\_CanTSyn\\_00221\]](#page-58-0), [\[SWS\\_CanTSyn\\_00222\]](#page-58-1), [\[SWS\\_CanTSyn\\_00223\]](#page-58-2), [\[SWS\\_CanTSyn\\_00224\]](#page-59-0), [\[SWS\\_CanTSyn\\_00225\]](#page-59-1),

4. D matches to one of the configured Time Domains (given by parameter

67 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

1. Type matches depending on the [CanTSynRxCrcValidated](#page-124-0) parameter

tion process too early even though ICV verification attempts are still possible.

5. SyncTimeNSec (FUP only) matches the defined range of StbM\_TimeStamp-

6. [CRC](#page-9-8) (including DataID) matches depending on the [CanTSynRxCrcValidated](#page-124-0)

7. ICV matches depending on the [CanTSynRxIcvVerificationType](#page-125-0) parameter

dIf the validation of received Time Synchronization message is successful (refer to [\[SWS\\_CanTSyn\\_00086\]](#page-66-1)), the CanTSyn shall disassemble the message and forward

dIf the validation of the received Time Synchronization message has failed (refer to [\[SWS\\_CanTSyn\\_00086\]](#page-66-1)), the CanTSyn shall discard the received Time Synchroniza-

dOn an invocation of StbM\_BusSetGlobalTime the parameter pathDelay of the measureDataPtr structure shall be set to the value of the propagation delay as con-

The CanTSyn provides all relevant information for Global Time Precision Measurement

68 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

*Upstream requirements:* [RS\\_TS\\_20034,](#page-15-1) [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20073](#page-16-2)

the global time via StbM\_BusSetGlobalTime to StbM.c

figured by [CanTSynGlobalTimePropagationDelay](#page-127-1).c

<span id="page-67-1"></span>**7.6.1 Global Time Precision Measurement**

via StbM\_BusSetGlobalTime to the StbM.

*Upstream requirements:* [RS\\_TS\\_20035,](#page-15-2) [RS\\_TS\\_20073](#page-16-2)

Type.nanoseconds.

parameter

<span id="page-67-2"></span>**[SWS\_CanTSyn\_00087]**

<span id="page-67-4"></span>**[SWS\_CanTSyn\_00206]**

<span id="page-67-3"></span>**[SWS\_CanTSyn\_00115]**

<span id="page-67-0"></span>**7.6 Time Recording**

*Upstream requirements:* [RS\\_TS\\_20034](#page-15-1)

tion message.c

c

dThe [CanTSyn](#page-9-1) shall support Time Validation, if [CanTSynTimeValidationSupport](#page-95-1)

<span id="page-68-0"></span>**7.6.2 Time Validation**

<span id="page-68-1"></span>**[SWS\_CanTSyn\_00137]**

<span id="page-68-2"></span>**[SWS\_CanTSyn\_00138]**

<span id="page-68-3"></span>**[SWS\_CanTSyn\_00139]**

FUP message.

<span id="page-68-4"></span>**[SWS\_CanTSyn\_00140]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-14-6)

set to TRUE.c

d If

c

d If

c

values

*Upstream requirements:* [RS\\_TS\\_00034](#page-14-6)

*Upstream requirements:* [RS\\_TS\\_00034](#page-14-6)

*Upstream requirements:* [RS\\_TS\\_00034](#page-14-6)

• [CanTSynTimeValidationSupport](#page-95-1) is enabled and

[\[SWS\\_CanTSyn\\_00137\]](#page-68-1) and [\[SWS\\_CanTSyn\\_00138\]](#page-68-2))

• and [CanTSyn](#page-9-1) is configured as Time Slave for that Time Domain,

• [CanTSynEnableTimeValidation](#page-101-1) for the Time Domain is enabled

• time recording for Time Validation is enabled for a Time Domain (refer to

[CanTSyn](#page-9-1) shall call StbM\_CanSetSlaveTimingData upon successful reception of a

StbM\_CanSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-10-7)), which is required by StbM\_CanSetSlaveTimingData.

dUpon invocation of StbM\_CanSetSlaveTimingData [CanTSyn](#page-9-1) shall pass following

69 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

• the sequence counter value from the transmitter (Time Master),

[CanTSyn](#page-9-1) shall do time recording for Time Validation for that Time Domain

• the segment id of the physical channel on which the SYNC message has been received (refer to parameter [CanTSynGlobalTimeNetworkSegmentId](#page-102-1))

• T2VLT as syncIngressTimestamp for the SYNC message (refer to step 1 in [\[SWS\\_CanTSyn\\_00144\]](#page-53-0), [\[SWS\\_CanTSyn\\_00147\]](#page-55-0) and

• T0 + T4 as preciseOriginTimestamp received from the Time Master (refer to [\[SWS\\_CanTSyn\\_00144\]](#page-53-0), [\[SWS\\_CanTSyn\\_00145\]](#page-54-0) and

**Note:** The [CanTSyn](#page-9-1) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the [StbM](#page-9-2) via StbM\_CanSetSlaveTimingData internally (refer to [SWS\_StbM\_00471]

• time recording for Time Validation is enabled for a Time Domain (refer to

[CanTSyn](#page-9-1) shall call StbM\_CanSetMasterTimingData upon successful transmission

dUpon invocation of StbM\_CanSetMasterTimingData [CanTSyn](#page-9-1) shall pass the fol-

70 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00148\]](#page-55-1)),

[\[SWS\\_CanTSyn\\_00148\]](#page-55-1))

to the function by the parameter measureDataPtr.

• measureDataPtr→referenceLocalTimestamp and

[\[SWS\\_CanTSyn\\_00137\]](#page-68-1) and [\[SWS\\_CanTSyn\\_00138\]](#page-68-2))

• the sequence counter as sent in the SYNC message

• and [CanTSyn](#page-9-1) is configured as Time Master for that Time Domain

• measureDataPtr→referenceGlobalTimestamp

• TPD as pathDelay

Struct members

c

in [\[5\]](#page-10-7)).

d If

c

lowing data

shall be passed as 0.

<span id="page-69-0"></span>**[SWS\_CanTSyn\_00141]**

of a SYNC message).

<span id="page-69-1"></span>**[SWS\_CanTSyn\_00142]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-14-6)

*Upstream requirements:* [RS\\_TS\\_00034](#page-14-6)

• the segment id of the physical channel on which the SYNC message has been

• T1VLT as the syncEgressTimestamp of SYNC message (refer to [\[SWS\\_CanTSyn\\_00149\]](#page-37-1), [\[SWS\\_CanTSyn\\_00152\]](#page-39-0) and

• T0SYNC + (T1VLT - T0VLT) as precise preciseOriginTimestamp (refer to [\[SWS\\_CanTSyn\\_00149\]](#page-37-1), [\[SWS\\_CanTSyn\\_00151\]](#page-38-1), [\[SWS\\_CanTSyn\\_00152\]](#page-39-0)

dIf security event reporting has been enabled for the CanTSyn module ([CanTSynEn](#page-93-0)[ableSecurityEventReporting](#page-93-0) = TRUE) the respective security events shall be

The following table lists the security events which are standardized for the CanTSyn

*Name Description ID* SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED ICV generation for a FUP message has failed. 66 SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED ICV verification of a FUP message has failed. 67

SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR Failed to receive correct sequence of SYNC and FUP from

Timeout).

The following tables specify the context data which shall be reported for the respective

71 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-70-6"></span><span id="page-70-4"></span>Failed to get freshness value from FvM. 68

69

<span id="page-70-5"></span>the TimeMaster within (CanTSynGlobalTimeFollowUp

reported to the IdsM [\[8\]](#page-10-10) via the interfaces defined in BSWGeneral [\[3\]](#page-10-5).c

<span id="page-70-1"></span>**[SWS\_CanTSyn\_00204] Security events for CanTSyn**

sent (refer to parameter [CanTSynGlobalTimeNetworkSegmentId](#page-102-1))

[\[SWS\\_CanTSyn\\_00153\]](#page-39-1)),

<span id="page-70-0"></span>**7.7 Security Events**

<span id="page-70-2"></span>**[SWS\_CanTSyn\_00201]**

c

d

c

<span id="page-70-3"></span>AVAILABLE

security events.

and [\[SWS\\_CanTSyn\\_00153\]](#page-39-1)),

*Upstream requirements:* [SRS\\_BSW\\_00489](#page-16-4)

together with their trigger conditions.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-14-7)

*Status:* DRAFT

SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_

to the function by the parameter measureDataPtr.

<span id="page-71-0"></span>**[SWS\_CanTSyn\_92000]Security event context data definition: SEV\_TSYN\_CAN\_**

<span id="page-71-1"></span>**[SWS\_CanTSyn\_92001]Security event context data definition: SEV\_TSYN\_CAN\_**

<span id="page-71-2"></span>**[SWS\_CanTSyn\_92002]Security event context data definition: SEV\_TSYN\_CAN\_**

72 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**ICV\_GENERATION\_FAILED** *Status:* DRAFT

*ID* 66

*Context Data Version* 1

GlobalTimeDomainId uint8

**ICV\_VERIFICATION\_FAILED** *Status:* DRAFT

*ID* 67

*Context Data Version* 1

GlobalTimeDomainId uint8

*ID* 68

*Context Data Version* 1

GlobalTimeDomainId uint8

**FRESHNESS\_NOT\_AVAILABLE** *Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-14-7)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-14-7)

d

c

d

c

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-14-7)

*SEV Name SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a FUP message has failed.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*Description* Failed to get freshness value from FvM.

*Description* ICV verification of a FUP message has failed.

<span id="page-72-2"></span>**[SWS\_CanTSyn\_92003]Security event context data definition: SEV\_TSYN\_CAN\_**

*Description* Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (CanTSyn

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-10-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-72-3"></span>**[SWS\_CanTSyn\_00089] Definiton of development errors in module CanTSyn**

<span id="page-72-8"></span><span id="page-72-7"></span><span id="page-72-6"></span><span id="page-72-4"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU CANTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state CANTSYN\_E\_UNINIT 0x02 A pointer is NULL CANTSYN\_E\_NULL\_POINTER 0x03 CanTSyn initialization failed CANTSYN\_E\_INIT\_FAILED 0x04 API called with invalid parameter CANTSYN\_E\_PARAM 0x05 Invalid Controller index CANTSYN\_E\_INV\_CTRL\_IDX 0x06

73 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**MSG\_SEQUENCE\_ERROR** *Status:* DRAFT

*ID* 69

*Context Data Version* 1

GlobalTimeDomainId uint8

<span id="page-72-0"></span>**7.8 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-16-5)

<span id="page-72-1"></span>**7.8.1 Development Errors**

BSW modules.

d

c

d

<span id="page-72-5"></span>c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-14-7)

*SEV Name SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR*

*Context Data Data Type Allowed Values*

GlobalTimeFollowUpTimeout).

<span id="page-73-3"></span>**[SWS\_CanTSyn\_91001] Definiton of runtime errors in module CanTSyn**

<span id="page-73-4"></span>*Type of error Related error code Error value* No FV available from the FVM CANTSYN\_E\_FRESHNESSFAILURE 0x01

74 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-73-0"></span>**7.8.2 Runtime Errors**

<span id="page-73-1"></span>**7.8.3 Production Errors**

There are no production errors.

<span id="page-73-2"></span>**7.8.4 Extended Production Errors**

There are no extended production errors.

d

c

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-16-5)

<span id="page-74-0"></span>**8 API specification**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Module Header File Imported Type*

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

75 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_CanTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_CanTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

In this section all types included from the following files are listed:

<span id="page-74-2"></span>**[SWS\_CanTSyn\_00090] Definition of imported datatypes of module CanTSyn**

<span id="page-74-1"></span>**8.1 Imported types**

d

Comtype

Csm

StbM

c

<span id="page-75-0"></span>**8.2 Type definitions**

d

c

d

c

*Elements*

<span id="page-75-1"></span>**8.2.1 CanTSyn\_ConfigType**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Name* CanTSyn\_ConfigType

<span id="page-75-7"></span>implementation specific *Type* –

*Comment* –

Synchronization over CAN.

<span id="page-75-2"></span>**8.2.2 CanTSyn\_TransmissionModeType**

*Name* CanTSyn\_TransmissionModeType

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Kind* Enumeration

*Available via* CanTSyn.h

*Kind* Structure

*Available via* CanTSyn.h

<span id="page-75-3"></span>**[SWS\_CanTSyn\_00091] Definition of datatype CanTSyn\_ConfigType**

*Description* This is the base type for the configuration of the Time Synchronization over CAN.

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-75-4"></span>**[SWS\_CanTSyn\_00092] Definition of datatype CanTSyn\_TransmissionModeType**

<span id="page-75-8"></span><span id="page-75-6"></span><span id="page-75-5"></span>CANTSYN\_TX\_ON – Transmission Enabled

76 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

*Range* CANTSYN\_TX\_OFF – Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

<span id="page-76-0"></span>**8.3 Function definitions**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Syntax* void CanTSyn\_Init (

)

*Service Name* CanTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

See section [7.2.2](#page-18-0) for details.

<span id="page-76-2"></span>**8.3.2 CanTSyn\_GetVersionInfo**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Service Name* CanTSyn\_GetVersionInfo

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* void CanTSyn\_GetVersionInfo (

<span id="page-76-3"></span>**[SWS\_CanTSyn\_00093] Definition of API function CanTSyn\_Init**

<span id="page-76-5"></span>[const CanTSyn\\_ConfigType\\*](#page-75-7) configPtr

[CANTSYN\\_E\\_INIT\\_FAILED](#page-72-4) is reported as specified by [SWS\_BSW\_00050] in [\[3\]](#page-10-5).

<span id="page-76-4"></span>**[SWS\_CanTSyn\_00094] Definition of API function CanTSyn\_GetVersionInfo**

<span id="page-76-6"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module. 5

77 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over CAN.

<span id="page-76-1"></span>**8.3.1 CanTSyn\_Init**

d

c

d

4

<span id="page-77-2"></span>**[SWS\_CanTSyn\_00095] Definition of API function CanTSyn\_SetTransmission**

Mode CANTSYN\_TX\_OFF CANTSYN\_TX\_ON

dThe function [CanTSyn\\_SetTransmissionMode](#page-77-1) shall inform the [Det](#page-9-7), if development error detection is enabled (i.e., [CanTSynDevErrorDetect](#page-93-1) is set to TRUE) and

78 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-77-1"></span>[CanTSyn\\_TransmissionModeType](#page-75-8) Mode

*Return value* None

c

**Mode**

d

c

c

*Available via* CanTSyn.h

*Description* Returns the version information of this module.

<span id="page-77-0"></span>**8.3.3 CanTSyn\_SetTransmissionMode**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Service Name* CanTSyn\_SetTransmissionMode

)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

<span id="page-77-3"></span>**[SWS\_CanTSyn\_00134]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the CAN channel

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337](#page-16-6)

if function call has failed because of the following reasons:

• Invalid CtrlIdx ([CANTSYN\\_E\\_INV\\_CTRL\\_IDX](#page-72-5))

• Invalid Mode ([CANTSYN\\_E\\_PARAM](#page-72-6))

*Description* This API is used to turn on and off the TX capabilities of the CanTSyn.

<span id="page-78-0"></span>**8.4 Callback notifications**

<span id="page-78-1"></span>**8.4.1 CanTSyn\_RxIndication**

d

c

c

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Service Name* CanTSyn\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

event of the CAN Driver.

<span id="page-78-3"></span>**[SWS\_CanTSyn\_00097]**

[POINTER](#page-72-8))

*Sync/Async* Synchronous

*Syntax* void CanTSyn\_RxIndication (

)

<span id="page-78-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337](#page-16-6)

• Invalid PDU ID ([CANTSYN\\_E\\_INVALID\\_PDUID](#page-72-7))

call has failed because of the following reasons:

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function [CanTSyn\\_RxIndication](#page-78-4) called by the CAN Interface and implemented by the [CanTSyn](#page-9-1) module. It is called in case of a receive indication

dThe callback function [CanTSyn\\_RxIndication](#page-78-4) shall inform the [Det](#page-9-7), if development error detection is enabled ([CanTSynDevErrorDetect](#page-93-1) is set to TRUE) and if function

• [PduInfoPtr](#page-78-6) or SduDataPtr equals NULL\_PTR ([CANTSYN\\_E\\_NULL\\_](#page-72-8)

79 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

This is a list of functions provided for other modules.

<span id="page-78-2"></span>**[SWS\_CanTSyn\_00096] Definition of callback function CanTSyn\_RxIndication**

<span id="page-78-6"></span><span id="page-78-5"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

• Until this service returns, the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. The CAN Interface guarantees that the number of configured bytes for this CanTSynRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use inter-

<span id="page-79-1"></span>**[SWS\_CanTSyn\_00099] Definition of callback function CanTSyn\_TxConfirmation**

<span id="page-79-3"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**Note:** The callback function [CanTSyn\\_TxConfirmation](#page-79-2) is called by the CAN Inter-

80 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Caveats of [CanTSyn\\_RxIndication](#page-78-4):

multiple CAN controller usage.

<span id="page-79-0"></span>**8.4.2 CanTSyn\_TxConfirmation**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

*Service Name* CanTSyn\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

*Sync/Async* Synchronous

)

*Syntax* void CanTSyn\_TxConfirmation (

<span id="page-79-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

face and implemented by the [CanTSyn](#page-9-1) module.

• The [CanTSyn](#page-9-1) module is initialized correctly.

rupt mode.

d

c

<span id="page-80-2"></span>**[SWS\_CanTSyn\_00100]**

rupt mode.

c

**cation**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337](#page-16-6)

function call has failed because of the following reason:

• The [CanTSyn](#page-9-1) module is initialized correctly.

<span id="page-80-0"></span>**8.4.3 CanTSyn\_IcvGenerationIndication**

*Service Name* CanTSyn\_IcvGenerationIndication

)

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanTSyn\_IcvGenerationIndication ( uint32 jobId,

<span id="page-80-3"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the CanTSyn gets an indication and the result of ICV generation.

81 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

result Contains the result of the cryptographic operation.

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

Caveats of [CanTSyn\\_TxConfirmation](#page-79-2):

dThe callback function [CanTSyn\\_TxConfirmation](#page-79-2) shall inform the [Det](#page-9-7), if development error detection is enabled ([CanTSynDevErrorDetect](#page-93-1) is set to TRUE) and if the

• Invalid PDU ID ([CANTSYN\\_E\\_INVALID\\_PDUID](#page-72-7)), i.e., a PDU ID not configured by

• The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller usage.

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use inter-

<span id="page-80-1"></span>**[SWS\_CanTSyn\_91002] Definition of API function CanTSyn\_IcvGenerationIndi-**

parameter [CanTSynGlobalTimeMasterConfirmationHandleId](#page-115-1)

<span id="page-81-2"></span>**[SWS\_CanTSyn\_00202]**

c

**cation**

d

c

c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337](#page-16-6)

function call has failed because of the following reasons:

• jobId is invalid ([CANTSYN\\_E\\_PARAM](#page-72-6))

<span id="page-81-0"></span>**8.4.4 CanTSyn\_IcvVerificationIndication**

*Service Name* CanTSyn\_IcvVerificationIndication

)

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

<span id="page-81-3"></span>**[SWS\_CanTSyn\_00203]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void CanTSyn\_IcvVerificationIndication ( uint32 jobId,

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337](#page-16-6)

call has failed because of the following reasons:

• jobId is invalid ([CANTSYN\\_E\\_PARAM](#page-72-6))

<span id="page-81-4"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the CanTSyn gets an indication and the result of ICV verification.

dThe function CanTSyn\_IcvVerificationIndication() shall inform the DET, if development error detection is enabled ([CanTSynDevErrorDetect](#page-93-1) is set to TRUE) and if function

82 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

result Contains the result of the cryptographic operation.

*Upstream requirements:* [RS\\_TS\\_20073](#page-16-2)

dThe function [CanTSyn\\_IcvGenerationIndication](#page-80-3) shall inform the DET, if development error detection is enabled ([CanTSynDevErrorDetect](#page-93-1) is set to TRUE) and if

<span id="page-81-1"></span>**[SWS\_CanTSyn\_91003] Definition of API function CanTSyn\_IcvVerificationIndi-**

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

<span id="page-82-4"></span>**[SWS\_CanTSyn\_00102] Definition of scheduled function CanTSyn\_MainFunc-**

dThe frequency of invocations of [CanTSyn\\_MainFunction](#page-82-6) is determined by the con-

Note: This section defines all interfaces, which are required to fulfill the core function-

83 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-82-0"></span>**8.5 Scheduled functions**

<span id="page-82-1"></span>**8.5.1 CanTSyn\_MainFunction**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

<span id="page-82-6"></span>*Service Name* CanTSyn\_MainFunction

*Available via* CanTSyn\_SchM.h

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

<span id="page-82-2"></span>**8.6 Expected interfaces**

<span id="page-82-3"></span>**8.6.1 Mandatory interfaces**

ality of the module.

*Service ID [hex]* 0x06

<span id="page-82-5"></span>**[SWS\_CanTSyn\_00103]**

*Syntax* void CanTSyn\_MainFunction ( void )

*Description* Main function for cyclic call / resp. Timesync message transmission

In this chapter all interfaces required from other modules are listed.

figuration parameter [CanTSynMainFunctionPeriod](#page-94-0).c

reentrant.

**tion**

d

c

service to activate egress time stamping on a

service to retrieve the current time value out of the

service to read back the egress time stamp on a dedicated message object. It needs to be called

service to reads back the ingress time stamp on a dedicated message object. It needs to be called

and stores the MAC in the memory location pointed

within the TxConfirmation() function.

within the RxIndication() function.

Polynomial 0x2F on Crc\_Length

generated with the given data.

dedicated message object. **Tags:** atp.Status=draft

HW registers.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

to by the MAC pointer.

<span id="page-83-1"></span>**[SWS\_CanTSyn\_00105] Definition of mandatory interfaces required by module**

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-83-2"></span>**[SWS\_CanTSyn\_00106] Definition of optional interfaces requested by module**

CanIf\_EnableEgressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetCurrentTime (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetEgressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetIngressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

5

84 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

Time Base.

**CanTSyn**

d

c

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

<span id="page-83-0"></span>**8.6.2 Optional interfaces**

*Upstream requirements:* [RS\\_TS\\_20035](#page-15-2)

of the module.

**CanTSyn**

d

*API Function Header File Description*

*API Function Header File Description*

location pointed by the result pointer.

generated with the given data.

**Tags:** atp.Status=obsolete

Time Master to the StbM. **Tags:** atp.Status=draft

details to the StbM. **Tags:** atp.Status=draft

function call).

current freshness value.

array, in big endian format.

the secured time sync message.

been initiated for transmission.

the Rx Time Tuple to the StbM.

IdsM.h This API is the application interface to report

calculation and stores the signature in the memory

been configured then this callout shall be called.

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Synchronized (or Pure Local) Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

security events with context data to the IdsM.

4

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

StbM\_CanSetMasterTimingData (draft) StbM\_CanTSyn.h Provides CAN Timesyn module specific data for a

StbM\_CanSetSlaveTimingData (draft) StbM\_CanTSyn.h Allows the CanTSyn Module to forward CAN specific

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

StbM\_GetRxFreshness StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness StbM.h This API returns the freshness value from the Most

StbM\_GetTxFreshnessTruncData StbM.h This interface is used by the StbM to obtain the

StbM\_SPduTxConfirmation StbM.h This interface is used by the StbM to indicate that

85 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

Det\_ReportError Det.h Service to report development errors.

LSduR\_CanTSynTransmit (draft) LSduR\_CanTSyn.h Requests transmission of a PDU.

*API Function Header File Description*

IdsM\_SetSecurityEventWithContext

Data (obsolete)

c

Can\_EnableEgressTimeStamp()

<span id="page-85-0"></span>**9 Sequence diagrams**

«module» CanTSyn

<span id="page-85-1"></span>**9.1 Enable Egress Timestamping**

opt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == TRUE]

CanIf\_EnableEgressTimeStamp()

«module» CanIf

**Figure 9.1: Enable Egress Timestamping**

86 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

AUTOSAR CP R24-11

«module» Can

«module» LSduR

<span id="page-86-0"></span>**9.2 CAN Time Synchronization (Time Master)**

«module» CanTSyn

«module» StbM

[TRUE]

[FALSE]

- 

--

-- -

alt CanTSyn\_HardwareTimestampSupport

StbM\_GetCurrentTime()

 -- -

> 

StbM\_GetCurrentVirtualLocalTime()

StbM\_GetCurrentVirtualLocalTime()

 -- 

 -

<span id="page-86-1"></span>!" "#!\$%! & #! !'\$ ()\*+++

**Figure 9.2: CAN Time Synchronization (Time Master), Part 1**

87 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

OVS = second portion of T4

SyncTimeNSec = nanosecond portion of T4

T4 = T0sync\_ns + T0diff

T0diff = T1vlt - T0vlt

T1VLT=\*localTimePtr

T1vlt=\*localTimePtr

TcurrentTime\_CAN=\*timeStampPtr

[T4 >= 1s]:

 

T0diff = (T1vlt - T0vlt) - (TcurrentTime\_CAN - T1CAN)

<sup>3</sup> -

, -./ <sup>01</sup> 

- -

-

<sup>3</sup> -

CanIf\_GetCurrentTime()

CanIf\_GetEgressTimeStamp()

LSduR\_CanIfTxConfirmation(SYNC)

T1CAN =\*timeStampPtr

LSduR\_CanTSynTransmit(SYNC)

CanTSyn\_MainFunction()

T0sync=seconds part of timeTuple->globalTime; T0sync\_ns=nanosecond part of timeTuple- >globalTime; T0vlt=timeTuplePtr->localTime

CanTSyn\_TxConfirmation(SYNC)

T1vlt = T1CAN; T0diff = T1vlt - T0vlt

> 1 4 -

5 --

 -- -

 1 -

 1 

 2

> 4-

.  

 -

 -- 

alt Time Source of StbM [CAN controller free-running counter] [CAN controller free-running counter] AUTOSAR CP R24-11

«module» CanIf

CanIf\_Transmit(SYNC)

«module» LSduR

 

«module» StbM

opt

[Time Validation enabled]

StbM\_CanSetMasterTimingData()

«module» CanTSyn

-


-

<span id="page-87-0"></span>**Figure 9.3: CAN Time Synchronization (Time Master), Part 2**

88 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CanTSyn\_MainFunction() LSduR\_CanTSynTransmit(FUP)

 

measurementData={sequenceCounter, T1vlt, T0sync + T4, segmentId}

AUTOSAR CP R24-11

CanIf\_Transmit(FUP)

«module» CanIf

«module» CanTSyn

CanTSyn\_RxIndication(SYNC)

<span id="page-88-0"></span>**9.3 CAN Time Synchronization (Time Slave)**

«module» LSduR

> <span id="page-88-1"></span>---

% / \$" % 0\$, \$" .1"23.## 45 % \$ " 0623.###7\$ 45 % \$ 0

CanIf\_GetCurrentTime()

 -

 - -

**Figure 9.4: CAN Time Synchronization (Time Slave), Part 1**

89 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CanTSyn\_RxIndication(FUP)

«module» CanIf

[FALSE]

[TRUE]

alt Time Source of StbM

[!= CAN controller free-running counter]

[CAN controller free-running counter]

LSduR\_CanIfRxIndication(FUP)

##&8

alt CanTSyn\_HardwareTimestampSupport

6 9 : ;% &' % # 7\$ < <sup>=</sup> . 0623.###7\$ 45 #

<sup>=</sup> \*#, ##&\$ "#\$ % 0'' \$" >?1\$ 0623.###7\$ 45 ##8

&\$0 % >?1\$8

LSduR\_CanIfRxIndication(SYNC)

AUTOSAR CP R24-11

+ #, -!. '

«module» StbM

 ! "#\$ % \$##&\$' ()\* '

"

T2vlt = \*localTimePtr

StbM\_GetCurrentVirtualLocalTime()

T1vlt = \*localTimePtr; T2vlt = T1vlt; Tsrd = 0

StbM\_GetCurrentVirtualLocalTime()

T0

T1vlt = \*(TimeTupleType)(pduInfo -> metaDataPtr[TIMETUPLE\_TYPE\_PTR])

T3vlt = \*timeStampPtr; Tsrd = T3vlt - T1vlt

T2vlt = T1vlt; Tsrd = 0

T4

«module» StbM

«module» CanTSyn

opt Time Validation enabled

-

CanTSyn\_MainFunction()


-

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeTupleType\*, const StbM\_UserDataType\*, const StbM\_MeasurementType\*)

timeTuplePtr->globalTime = (T0+T4+TPD); timeTuplePtr->localTime = T2vlt

 

measurementData= {sequenceCounter, T2vlt, T0+T4, 0, 0, segmentId}

StbM\_CanSetSlaveTimingData(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_CanTimeSlaveMeasurementType\*)

**Figure 9.5: CAN Time Synchronization (Time Slave), Part 2**

90 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

 

«module» StbM (Time Master): StbM

<span id="page-90-0"></span>**9.4 CAN Secure Time Synchronization (Time Master, Time Slave)**

CanTSyn\_RxIndication (SYNC)

Send SYNC message()

«module» CanTSyn (Time Slave): CanTSyn

«module» CanTSyn (Time Master): CanTSyn

<<SWS / CDD>> FVM

«module» :Csm

> -

 

!

 

«module» StbM (Time Slave): StbM

CanTSyn\_IcvVerificationIndication()

StbM\_BusSetGlobalTime()

StbM\_GetRxFreshness()

Verify ICV in Followup\_Message()

CanTSync\_RxIndication(FUP)

Send FUP message()

**Figure 9.6: Secure Time Synchronization Sequence**

91 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

 

AUTOSAR CP R24-11

«module» :Csm

" "#\$

!

 

CanTSyn\_TxConfirmation (SYNC)

> Compute T4 and SyncTimeNSec()

CanTSyn\_MainFunction()

StbM\_GetCurrentTime()

CanTSyn\_MainFunction()

%& ' !

! ( 

 

Compute T3VLT / T3CAN based on CanTSyn\_hardwareTimeStampSupportconfiguration()

StbM\_SPduTxConfirmation()

Add ICV to FUP Message()

CanTSyn\_MainFunction()

Generate ICV for FUP & SYNC data()

StbM\_GetTxFreshnessTruncData()

Construct the FUP Message()

CanTSyn\_IcvGenerationIndication()

<<SWC / CDD>> FVM

 

<span id="page-91-0"></span>**10 Configuration specification**

<span id="page-91-1"></span>**10.1 How to read this chapter**

module [CanTSyn](#page-9-1).

<span id="page-91-3"></span>**10.2.1 Variants**

<span id="page-91-4"></span>**10.2.2 CanTSyn**

<span id="page-91-5"></span>**[SWS\_CanTSyn\_00108]**

*Upstream requirements:* [RS\\_TS\\_20038](#page-15-0)

Time Slave and Time Gateway.c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-91-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [Section](#page-91-2) [10.2](#page-91-2) specifies the structure (containers) and the parameters of the

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-10-5).

The following chapters summarize all configuration parameters. The detailed meanings

dThe Time Synchronization over CAN shall support the configuration for Time Master,

The module supports different post-build variants (previously known as post-build se-

92 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

lectable configuration sets), but not post-build loadable configuration.

**[ECUC\_CanTSyn\_00001] Definition of EcucModuleDef CanTSyn** d

intend to leave Chapter [10.1](#page-91-1) in the specification to guarantee comprehension.

Chapter [Section](#page-133-1) [10.4](#page-133-1) specifies published information of the module [CanTSyn](#page-9-1).

<span id="page-91-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-74-0)

The CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the CanTSyn exists it is assumed that at least one global time

the security events that the CanTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if CanTSynEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be

extended by vendor-specific security events.

**Module Name** CanTSyn

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Support** true

**Included Containers**

<span id="page-92-0"></span>**10.2.3 CanTSynGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**Container Name** CanTSynGeneral **Parent Container** [CanTSyn](#page-92-2)

c

**General** d

**Description** Configuration of the Synchronized Time-base Manager (StbM) module with respect to global time handling on CAN.

[CanTSynGeneral](#page-92-1) 1 This container holds the general parameters of the CAN-specific

[CanTSynGlobalTimeDomain](#page-100-1) 1..\* This represents the existence of a global time domain on CAN.

**[ECUC\_CanTSyn\_00003] Definition of EcucParamConfContainerDef CanTSyn**

**Description** This container holds the general parameters of the CAN-specific Synchronized

[CanTSynDevErrorDetect](#page-93-1) 1 [\[ECUC\\_CanTSyn\\_00002\]](#page-93-2) [CanTSynEnableSecurityEventReporting](#page-93-0) 1 [\[ECUC\\_CanTSyn\\_00055\]](#page-93-3) [CanTSynHardwareTimestampSupport](#page-94-1) 1 [\[ECUC\\_CanTSyn\\_00054\]](#page-94-2) [CanTSynMainFunctionPeriod](#page-94-0) 1 [\[ECUC\\_CanTSyn\\_00019\]](#page-94-3) [CanTSynSyncTransmissionsPerCycle](#page-95-0) 0..1 [\[ECUC\\_CanTSyn\\_00088\]](#page-95-2) [CanTSynTimeValidationSupport](#page-95-1) 1 [\[ECUC\\_CanTSyn\\_00050\]](#page-95-3) [CanTSynVersionInfoApi](#page-96-0) 1 [\[ECUC\\_CanTSyn\\_00023\]](#page-96-1)

[CanTSynSecurityEventRefs](#page-98-1) 0..1 Container for the references to IdsMEvent elements representing

93 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-92-1"></span>Time-base Manager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-92-2"></span>Synchronized Time-base Manager

domains and sub-domains.

domain exists.

<span id="page-93-2"></span>**[ECUC\_CanTSyn\_00002] Definition of EcucBooleanParamDef CanTSynDevError**

<span id="page-93-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_CanTSyn\_00055] Definition of EcucBooleanParamDef CanTSynEnable**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

94 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

<span id="page-93-0"></span>false: reporting is disabled.

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

c

c

c

**Detect** d

**Parameter Name** CanTSynDevErrorDetect **Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanTSynEnableSecurityEventReporting

**Multiplicity** 1

**SecurityEventReporting** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucBooleanParamDef

<span id="page-94-2"></span>**[ECUC\_CanTSyn\_00054] Definition of EcucBooleanParamDef CanTSynHardware**

**Description** Activate/Deactivate the hardware time stamping functionality of the CAN hardware.

**Link time** –

<span id="page-94-0"></span>**Post-build time** –

**Description** Schedule period of the main function CanTSyn\_MainFunction. Unit: [s].

**Link time** –

**Post-build time** –

95 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-94-3"></span>**[ECUC\_CanTSyn\_00019] Definition of EcucFloatParamDef CanTSynMainFunc-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-94-1"></span>True: Timestamp is retrieved from the CAN hardware False: Timestamp is retrieved

**TimestampSupport**

**Parameter Name** CanTSynHardwareTimestampSupport

from the StbM

**Tags:** atp.Status=draft

**Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanTSynMainFunctionPeriod

**Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

d

c

c

**tionPeriod** d

<span id="page-95-2"></span>**[ECUC\_CanTSyn\_00088] Definition of EcucIntegerParamDef CanTSynSync**

**Description** Maximum number of SYNC message transmissions within one CanTSyn\_MainFunction

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-95-1"></span>• true: Time Validation is enabled. • false: Time Validation is disabled

**Link time** –

**Post-build time** –

96 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-95-3"></span>**[ECUC\_CanTSyn\_00050] Definition of EcucBooleanParamDef CanTSynTimeVal-**

**Pre-compile time** X All Variants

**TransmissionsPerCycle**

**Parameter Name** CanTSynSyncTransmissionsPerCycle

<span id="page-95-0"></span>**Tags:** atp.Status=draft

**Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**idationSupport** d

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTSynTimeValidationSupport

**Description** Switches support for Time Validation on or off.

**Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Status:* DRAFT

d

c

c

<span id="page-96-1"></span>**[ECUC\_CanTSyn\_00023] Definition of EcucBooleanParamDef CanTSynVersion**

**Description** Activate/Deactivate the version information API (CanTSyn\_GetVersionInfo). True:

**Link time** –

**Post-build time** –

97 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

<span id="page-96-0"></span>version information API activated False: version information API deactivated.

**InfoApi** d

c

**Parameter Name** CanTSynVersionInfoApi **Parent Container** [CanTSynGeneral](#page-92-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

CanTSynDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynMainFunctionPeriod: EcucFloatParamDef

CanTSynVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynTimeValidationSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynHardwareTimestampSupport: EcucBooleanParamDef

> lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

> > min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.1: CanTSynGeneral**

98 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

+subContainer

+parameter

CanTSynSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynSyncTransmissionsPerCycle: EcucIntegerParamDef

CanTSynEnableSecurityEventReporting: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

min = 0

+parameter

+container

+parameter

+parameter

+parameter

+parameter

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

**[ECUC\_CanTSyn\_00056] Definition of EcucParamConfContainerDef CanTSynSe-**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_TSYN\\_CAN\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-98-2) 0..1 [\[ECUC\\_CanTSyn\\_00059\]](#page-98-3) [SEV\\_TSYN\\_CAN\\_ICV\\_GENERATION\\_FAILED](#page-99-0) 0..1 [\[ECUC\\_CanTSyn\\_00057\]](#page-99-1) [SEV\\_TSYN\\_CAN\\_ICV\\_VERIFICATION\\_FAILED](#page-99-2) 0..1 [\[ECUC\\_CanTSyn\\_00058\]](#page-99-3) [SEV\\_TSYN\\_CAN\\_MSG\\_SEQUENCE\\_ERROR](#page-100-2) 0..1 [\[ECUC\\_CanTSyn\\_00083\]](#page-100-3)

<span id="page-98-3"></span>**[ECUC\_CanTSyn\_00059] Definition of EcucReferenceDef SEV\_TSYN\_CAN\_**

<span id="page-98-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** FV not available from FVM. Context data provides the respective domain ID.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

99 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

<span id="page-98-1"></span>that the CanTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if CanTSynEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

<span id="page-98-0"></span>**10.2.4 CanTSynSecurityEventRefs**

**Parent Container** [CanTSynGeneral](#page-92-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**FRESHNESS\_NOT\_AVAILABLE** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CanTSynSecurityEventRefs](#page-98-1)

**Type** Symbolic name reference to IdsMEvent

c

c

**Container Name** CanTSynSecurityEventRefs

security events.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_TSYN\_CAN\_FRESHNESS\_NOT\_AVAILABLE

**curityEventRefs** d

<span id="page-99-1"></span>**[ECUC\_CanTSyn\_00057] Definition of EcucReferenceDef SEV\_TSYN\_CAN\_ICV\_**

**Description** ICV generation for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-99-3"></span>**[ECUC\_CanTSyn\_00058] Definition of EcucReferenceDef SEV\_TSYN\_CAN\_ICV\_**

**Description** ICV verification for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

100 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_TSYN\_CAN\_ICV\_GENERATION\_FAILED

<span id="page-99-0"></span>domain ID

**Parameter Name** SEV\_TSYN\_CAN\_ICV\_VERIFICATION\_FAILED

<span id="page-99-2"></span>domain ID.

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [CanTSynSecurityEventRefs](#page-98-1)

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [CanTSynSecurityEventRefs](#page-98-1)

**GENERATION\_FAILED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**VERIFICATION\_FAILED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

<span id="page-100-3"></span>**[ECUC\_CanTSyn\_00083] Definition of EcucReferenceDef SEV\_TSYN\_CAN\_**

**Description** Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (Can

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-100-2"></span>TSynGlobalTimeFollowUpTimeout).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_CanTSyn\_00004] Definition of EcucParamConfContainerDef CanTSyn**

**Description** This represents the existence of a global time domain on CAN. The CanTSyn module

hierarchy of domains and sub-domains.

[CanTSynEnableTimeValidation](#page-101-1) 0..1 [\[ECUC\\_CanTSyn\\_00051\]](#page-101-2) [CanTSynGlobalTimeDomainId](#page-101-0) 1 [\[ECUC\\_CanTSyn\\_00005\]](#page-101-3) [CanTSynGlobalTimeNetworkSegmentId](#page-102-1) 0..1 [\[ECUC\\_CanTSyn\\_00052\]](#page-102-2) [CanTSynUseExtendedMsgFormat](#page-102-0) 1 [\[ECUC\\_CanTSyn\\_00042\]](#page-102-3) [CanTSynSynchronizedTimeBaseRef](#page-103-0) 1 [\[ECUC\\_CanTSyn\\_00022\]](#page-103-1)

101 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Parameter Name Multiplicity ECUC ID**

<span id="page-100-1"></span>can administrate several global time domains at the same time that in itself form a

If the CanTSyn exists it is assumed that at least one global time domain exists.

**Parameter Name** SEV\_TSYN\_CAN\_MSG\_SEQUENCE\_ERROR

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [CanTSynSecurityEventRefs](#page-98-1)

**MSG\_SEQUENCE\_ERROR** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-100-0"></span>**10.2.5 CanTSynGlobalTimeDomain**

**Parent Container** [CanTSyn](#page-92-2)

**Container Name** CanTSynGlobalTimeDomain

**Multiplicity Configuration Class**

**Value Configuration Class**

**GlobalTimeDomain** d

**Configuration Parameters**

**Included Parameters**

c

0..1 The DataIDList for FUP messages ensures the identification of

0..1 The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message

authentication process.

<span id="page-101-1"></span>authentication process.

[CanTSynGlobalTimeMaster](#page-110-2) 0..1 Configuration of a Time Master for a Time Domain (refer to

[CanTSynGlobalTimeSlave](#page-122-0) 0..1 Configuration of a Time Slave for a Time Domain (refer to parent

<span id="page-101-2"></span>**[ECUC\_CanTSyn\_00051] Definition of EcucBooleanParamDef CanTSynEnable**

**Pre-compile time** X All Variants

dependency: Only valid if CanTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the referenced Time Base in the

**Description** Enables/disables time recording for Time Validation for a specific Time Domain.

**Link time** –

**Post-build time** –

<span id="page-101-3"></span>**[ECUC\_CanTSyn\_00005] Definition of EcucIntegerParamDef CanTSynGlobal**

<span id="page-101-0"></span>5

102 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

data elements due to CRC calculation and message

parent container). If CanTSynGlobalTimeMaster container exists, the local ECU acts as a Time Master for the Time Domain.

container). If CanTSynGlobalTimeSlave container exists, the local ECU acts as a Time Slave for the Time Domain.

**Included Containers**

[List](#page-107-1)

[List](#page-104-1)

c

c

[CanTSynGlobalTimeFupDataID](#page-107-1)

[CanTSynGlobalTimeSyncDataID](#page-104-1)

**TimeValidation** d

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TimeDomainId** d

**Multiplicity** 1

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanTSynEnableTimeValidation **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

StbM.

**Value Configuration Class Pre-compile time** X All Variants

**Parameter Name** CanTSynGlobalTimeDomainId **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

**Type** EcucBooleanParamDef

<span id="page-102-1"></span>4

<span id="page-102-2"></span>**[ECUC\_CanTSyn\_00052] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** This represents the numerical identifier of the network on system level scope where this Global Time has been communicated on.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches support for 16 Byte Timesync messages on or off (for CAN FD only)

**Link time** –

**Post-build time** –

103 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-102-0"></span>(depending on configuration)

<span id="page-102-3"></span>**[ECUC\_CanTSyn\_00042] Definition of EcucBooleanParamDef CanTSynUseEx-**

**Pre-compile time** X All Variants

• true: CAN FD support is active: use at least 16 byte for Timesync messages

• false: Classic CAN support is active: use always 8 byte for Timesync messages

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** CanTSynGlobalTimeNetworkSegmentId

**Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

**Type** EcucIntegerParamDef

**TimeNetworkSegmentId** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**tendedMsgFormat** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTSynUseExtendedMsgFormat **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

**Type** EcucBooleanParamDef

c

c

c

<span id="page-103-1"></span>**[ECUC\_CanTSyn\_00022] Definition of EcucReferenceDef CanTSynSynchronized**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

CanTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynGlobalTimeDomainId: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

> CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynEnableTimeValidation: EcucBooleanParamDef

**Figure 10.2: CanTSynGlobalTimeDomain**

104 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

upperMultiplicity = 1 CanTSynGlobalTimeFupDataIDList:

+parameter

+subContainer

+parameter

+destination

+subContainer

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

**Parameter Name** CanTSynSynchronizedTimeBaseRef **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

+reference

+parameter

+parameter

+subContainer

+subContainer

**Description** Mandatory reference to the required synchronized time-base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**TimeBaseRef** d

**Multiplicity** 1

**Value Configuration Class**

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-103-0"></span>AUTOSAR CP R24-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucParamConfContainerDef

CanTSynGlobalTimeSlave: EcucParamConfContainerDef

CanTSynUseExtendedMsgFormat: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

defaultValue = false

<span id="page-104-0"></span>**10.2.6 CanTSynGlobalTimeSyncDataIDList**

**Container Name** CanTSynGlobalTimeSyncDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

**Container Name Multiplicity Scope / Dependency**

**GlobalTimeSyncDataIDList** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[CanTSynGlobalTimeSyncDataID](#page-105-1)

**Included Containers**

[ListElement](#page-105-1)

c

**[ECUC\_CanTSyn\_00024] Definition of EcucParamConfContainerDef CanTSyn**

**Description** The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication process.

105 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Link time** –

**Post-build time** –

<span id="page-104-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for SYNC messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

CanTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.3: CanTSynGlobalTimeSyncDataIDList**

**[ECUC\_CanTSyn\_00028] Definition of EcucParamConfContainerDef CanTSyn**

**Description** Element of the DataIDList for SYNC messages ensures the identification of data

[CanTSynGlobalTimeSyncDataIDListIndex](#page-106-0) 1 [\[ECUC\\_CanTSyn\\_00029\]](#page-106-1) [CanTSynGlobalTimeSyncDataIDListValue](#page-106-2) 1 [\[ECUC\\_CanTSyn\\_00030\]](#page-106-3)

106 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-105-1"></span>elements due to CRC calculation and message authentication process.

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

<span id="page-105-0"></span>**10.2.7 CanTSynGlobalTimeSyncDataIDListElement**

**Container Name** CanTSynGlobalTimeSyncDataIDListElement

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [CanTSynGlobalTimeSyncDataIDList](#page-104-1)

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

**GlobalTimeSyncDataIDListElement** d

**Configuration Parameters**

**Included Parameters**

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

<span id="page-106-1"></span>**[ECUC\_CanTSyn\_00029] Definition of EcucIntegerParamDef CanTSynGlobal**

<span id="page-106-0"></span>elements due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Description** Index for the DataIDList for SYNC messages ensures the identification of data

**Link time** –

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_CanTSyn\_00030] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** Value of the DataIDList for SYNC messages ensures the identification of data elements

<span id="page-106-2"></span>due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

107 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**No Included Containers**

**TimeSyncDataIDListIndex** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**TimeSyncDataIDListValue** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeSyncDataIDListIndex **Parent Container** [CanTSynGlobalTimeSyncDataIDListElement](#page-105-1)

**Parameter Name** CanTSynGlobalTimeSyncDataIDListValue **Parent Container** [CanTSynGlobalTimeSyncDataIDListElement](#page-105-1)

c

c

c

<span id="page-107-0"></span>**10.2.8 CanTSynGlobalTimeFupDataIDList**

**Container Name** CanTSynGlobalTimeFupDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

**Container Name Multiplicity Scope / Dependency**

**GlobalTimeFupDataIDList** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[CanTSynGlobalTimeFupDataID](#page-108-1)

**Included Containers**

[ListElement](#page-108-1)

c

**[ECUC\_CanTSyn\_00025] Definition of EcucParamConfContainerDef CanTSyn**

**Description** The DataIDList for FUP messages ensures the identification of data elements due to CRC calculation and message authentication process.

108 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Link time** –

**Post-build time** –

<span id="page-107-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for FUP messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

CanTSynGlobalTimeFupDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeFupDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.4: CanTSynGlobalTimeFupDataIDList**

**[ECUC\_CanTSyn\_00031] Definition of EcucParamConfContainerDef CanTSyn**

109 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-108-1"></span>elements due to CRC calculation and message authentication process.

**Description** Element of the DataIDList for FUP messages ensures the identification of data

+parameter

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDListElement: EcucParamConfContainerDef

<span id="page-108-0"></span>**10.2.9 CanTSynGlobalTimeFupDataIDListElement**

**Container Name** CanTSynGlobalTimeFupDataIDListElement

**Parent Container** [CanTSynGlobalTimeFupDataIDList](#page-107-1)

CanTSynGlobalTimeFupDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

**GlobalTimeFupDataIDListElement** d

**Configuration Parameters**

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Included Parameters**

**No Included Containers**

**TimeFupDataIDListIndex** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**TimeFupDataIDListValue** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** CanTSynGlobalTimeFupDataIDListIndex **Parent Container** [CanTSynGlobalTimeFupDataIDListElement](#page-108-1)

**Parameter Name** CanTSynGlobalTimeFupDataIDListValue **Parent Container** [CanTSynGlobalTimeFupDataIDListElement](#page-108-1)

[CanTSynGlobalTimeFupDataIDListIndex](#page-109-0) 1 [\[ECUC\\_CanTSyn\\_00032\]](#page-109-1) [CanTSynGlobalTimeFupDataIDListValue](#page-109-2) 1 [\[ECUC\\_CanTSyn\\_00033\]](#page-109-3)

<span id="page-109-1"></span>**[ECUC\_CanTSyn\_00032] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** Index of the DataIDList for FUP messages ensures the identification of data elements

**Link time** –

**Post-build time** –

<span id="page-109-3"></span>**[ECUC\_CanTSyn\_00033] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** Value of the DataIDList for FUP messages ensures the identification of data elements

**Link time** –

**Post-build time** –

110 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-109-2"></span>due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

<span id="page-109-0"></span>due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**[ECUC\_CanTSyn\_00007] Definition of EcucParamConfContainerDef CanTSyn**

**Description** Configuration of a Time Master for a Time Domain (refer to parent container). If Can

**Link time** –

**Post-build time** –

[CanTSynCyclicMsgResumeTime](#page-110-1) 1 [\[ECUC\\_CanTSyn\\_00044\]](#page-110-3) [CanTSynGlobalTimeDebounceTime](#page-111-2) 1 [\[ECUC\\_CanTSyn\\_00045\]](#page-111-3) [CanTSynGlobalTimeTxCrcSecured](#page-111-4) 1 [\[ECUC\\_CanTSyn\\_00015\]](#page-111-5) [CanTSynGlobalTimeTxIcvSecured](#page-112-0) 1 [\[ECUC\\_CanTSyn\\_00111\]](#page-112-4) [CanTSynGlobalTimeTxPeriod](#page-112-3) 1 [\[ECUC\\_CanTSyn\\_00017\]](#page-112-5) [CanTSynImmediateTimeSync](#page-113-0) 1 [\[ECUC\\_CanTSyn\\_00043\]](#page-113-1)

[CanTSynGlobalTimeMasterPdu](#page-115-2) 1 This container encloses the configuration of the PDU that is

<span id="page-110-1"></span>generation.

<span id="page-110-3"></span>**[ECUC\_CanTSyn\_00044] Definition of EcucFloatParamDef CanTSynCyclicMsg**

**Description** Defines the time where the 1st regular cycle time based message transmission takes

5

111 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Value Configuration Class Pre-compile time** X All Variants

place, after an immediate transmission before. Unit: seconds

**Pre-compile time** X All Variants

<span id="page-110-2"></span>TSynGlobalTimeMaster container exists, the local ECU acts as a Time Master for the

supposed to contain the global time information.

0..1 This container collects configuration that shall be used for ICV

<span id="page-110-0"></span>**10.2.10 CanTSynGlobalTimeMaster**

**Container Name** CanTSynGlobalTimeMaster **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

Time Domain.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanTSynCyclicMsgResumeTime **Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**GlobalTimeMaster** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[CanTSynGlobalTimeTxIcv](#page-117-1)

**ResumeTime** d

**Multiplicity** 1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Type** EcucFloatParamDef

[Generation](#page-117-1)

c

4

<span id="page-111-3"></span>**[ECUC\_CanTSyn\_00045] Definition of EcucFloatParamDef CanTSynGlobalTime**

**Description** This represents the configuration of a TX debounce time for SYNC and FUP messages

<span id="page-111-2"></span>compared to a message before with the same PDU. Unit: seconds

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

**Link time** –

**Post-build time** –

112 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-111-5"></span>**[ECUC\_CanTSyn\_00015] Definition of EcucEnumerationParamDef CanTSyn**

**Pre-compile time** X All Variants

<span id="page-111-4"></span><span id="page-111-0"></span>CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not supported.

<span id="page-111-1"></span>CRC\_SUPPORTED This represents a configuration where CRC is supported.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** CanTSynGlobalTimeDebounceTime

**Parameter Name** CanTSynGlobalTimeTxCrcSecured **Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**Type** EcucEnumerationParamDef

**Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**Type** EcucFloatParamDef

c

c

**Range**

c

**DebounceTime** d

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**GlobalTimeTxCrcSecured** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

ICV\_NOT\_SUPPORTED The Timesync module shall not generate the ICV.

<span id="page-112-2"></span>ICV\_SUPPORTED The Timesync module shall generate the ICV.

**Pre-compile time** X All Variants

<span id="page-112-1"></span><span id="page-112-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-112-4"></span>**[ECUC\_CanTSyn\_00111] Definition of EcucEnumerationParamDef CanTSyn**

**Description** This parameter controls whether or not ICV generation shall be supported.

**Link time** –

<span id="page-112-3"></span>**Post-build time** –

**Description** This represents configuration of the TX period. Unit: seconds

<span id="page-112-5"></span>**[ECUC\_CanTSyn\_00017] Definition of EcucFloatParamDef CanTSynGlobalTime**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

113 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Tags:** atp.Status=draft

**GlobalTimeTxIcvSecured**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** CanTSynGlobalTimeTxIcvSecured **Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**Type** EcucEnumerationParamDef

**Default value** [ICV\\_NOT\\_SUPPORTED](#page-112-1)

**Parameter Name** CanTSynGlobalTimeTxPeriod **Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**Type** EcucFloatParamDef

*Status:* DRAFT

d

**Range**

c

c

**TxPeriod** d

<span id="page-113-1"></span>**[ECUC\_CanTSyn\_00043] Definition of EcucBooleanParamDef CanTSynImmedi-**

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Can

**Link time** –

**Post-build time** –

114 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

<span id="page-113-0"></span>TSyn\_MainFunction().

**ateTimeSync** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parameter Name** CanTSynImmediateTimeSync **Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**Type** EcucBooleanParamDef

CanTSynGlobalTimeTxPeriod: EcucFloatParamDef

CanTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

CanTSynImmediateTimeSync: EcucBooleanParamDef

CanTSynCyclicMsgResumeTime: EcucFloatParamDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynGlobalTimeTxIcvSecured: EcucEnumerationParamDef defaultValue = ICV\_NOT\_SUPPORTED

CanTSynGlobalTimeDebounceTime: EcucFloatParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

CanTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.5: CanTSynGlobalTimeMaster**

115 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF

min = 0 max = 4

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+container

AUTOSAR CP R24-11

CRC\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

ICV\_SUPPORTED: EcucEnumerationLiteralDef

ICV\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

**[ECUC\_CanTSyn\_00009] Definition of EcucParamConfContainerDef CanTSyn**

**Description** This container encloses the configuration of the PDU that is supposed to contain the

<span id="page-115-3"></span>**[ECUC\_CanTSyn\_00008] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** This represents the handle ID of the PDU that contains the global time information.

<span id="page-115-1"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

116 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-115-2"></span>global time information.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** CanTSynGlobalTimeMasterConfirmationHandleId

withAuto = true

**Parent Container** [CanTSynGlobalTimeMasterPdu](#page-115-2)

[CanTSynGlobalTimeMasterConfirmationHandleId](#page-115-1) 1 [\[ECUC\\_CanTSyn\\_00008\]](#page-115-3) [CanTSynGlobalTimePduRef](#page-116-0) 1 [\[ECUC\\_CanTSyn\\_00027\]](#page-116-1)

<span id="page-115-0"></span>**10.2.11 CanTSynGlobalTimeMasterPdu**

**Container Name** CanTSynGlobalTimeMasterPdu **Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

**GlobalTimeMasterPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**TimeMasterConfirmationHandleId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

<span id="page-116-0"></span>The global time master of a global time domain acts as the sender of the Pdu while all

<span id="page-116-1"></span>**[ECUC\_CanTSyn\_00027] Definition of EcucReferenceDef CanTSynGlobalTime**

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

117 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Parent Container** [CanTSynGlobalTimeMasterPdu,](#page-115-2) [CanTSynGlobalTimeSlavePdu](#page-127-2)

**PduRef** d

c

**Parameter Name** CanTSynGlobalTimePduRef

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: local

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimePduRef: EcucReferenceDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: CanTSynGlobalTimePdu**

**[ECUC\_CanTSyn\_00060] Definition of EcucParamConfContainerDef CanTSyn**

<span id="page-117-1"></span>5

118 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Description** This container collects configuration that shall be used for ICV generation.

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

<span id="page-117-0"></span>**10.2.12 CanTSynGlobalTimeTxIcvGeneration**

**Container Name** CanTSynGlobalTimeTxIcvGeneration

**Parent Container** [CanTSynGlobalTimeMaster](#page-110-2)

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynGlobalTimeMasterConfirmationHandleId: EcucIntegerParamDef

**GlobalTimeTxIcvGeneration** d

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+subContainer

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true AUTOSAR CP R24-11

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

CanTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+destination +parameter

4

**Link time** –

**Post-build time** –

[CanTSynIcvGenerationBase](#page-118-0) 1 [\[ECUC\\_CanTSyn\\_00062\]](#page-118-3) [CanTSynIcvGenerationTimeout](#page-119-0) 1 [\[ECUC\\_CanTSyn\\_00065\]](#page-119-2) [CanTSynIcvTxLength](#page-119-3) 1 [\[ECUC\\_CanTSyn\\_00063\]](#page-119-4) [CanTSynTxAuthenticationBuildAttempts](#page-119-1) 1 [\[ECUC\\_CanTSyn\\_00086\]](#page-119-5) [CanTSynIcvGenerationFvIdRef](#page-120-0) 0..1 [\[ECUC\\_CanTSyn\\_00061\]](#page-120-1) [CanTSynIcvGenerationJobRef](#page-120-2) 1 [\[ECUC\\_CanTSyn\\_00064\]](#page-120-3)

<span id="page-118-3"></span>**[ECUC\_CanTSyn\_00062] Definition of EcucEnumerationParamDef CanTSynIcv**

**Pre-compile time** X All Variants

<span id="page-118-1"></span><span id="page-118-0"></span>ICV\_MAC Symmetric cryptography selection for the ICV generation.

<span id="page-118-2"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Link time** –

**Post-build time** –

119 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**GenerationBase** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** CanTSynIcvGenerationBase

**Type** EcucEnumerationParamDef

**Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-117-1)

c

**Range**

c

<span id="page-119-2"></span>**[ECUC\_CanTSyn\_00065] Definition of EcucFloatParamDef CanTSynIcvGenera-**

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous behavior).

<span id="page-119-0"></span>A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

**Link time** –

<span id="page-119-3"></span>**Post-build time** –

<span id="page-119-4"></span>**[ECUC\_CanTSyn\_00063] Definition of EcucIntegerParamDef CanTSynIcvTx**

**Description** Length of ICV to be transmitted within Follow\_Up Message on the bus (in bytes).

**Link time** –

**Post-build time** –

<span id="page-119-5"></span>**[ECUC\_CanTSyn\_00086] Definition of EcucIntegerParamDef CanTSynTxAuthen-**

**Description** This parameter specifies the number of authentication build attempts that are to be

set, then only one ICV build attempt is done.

<span id="page-119-1"></span>5

120 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

carried out when the generation of the ICV failed for a given FUP message. If zero is

**Pre-compile time** X All Variants

**tionTimeout** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Length** d

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTSynIcvTxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**ticationBuildAttempts** d

**Multiplicity** 1

**Type** EcucIntegerParamDef

**Range** 0 .. 54 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-117-1)

**Parameter Name** CanTSynTxAuthenticationBuildAttempts **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-117-1)

**Parameter Name** CanTSynIcvGenerationTimeout **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-117-1)

**Type** EcucFloatParamDef

4

<span id="page-120-1"></span>**[ECUC\_CanTSyn\_00061] Definition of EcucReferenceDef CanTSynIcvGeneration**

<span id="page-120-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

121 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-120-3"></span>**[ECUC\_CanTSyn\_00064] Definition of EcucReferenceDef CanTSynIcvGeneration**

<span id="page-120-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTSynIcvGenerationJobRef **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-117-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CanTSynIcvGenerationFvIdRef **Parent Container** [CanTSynGlobalTimeTxIcvGeneration](#page-117-1)

**Type** Symbolic name reference to StbMFreshnessValue

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**JobRef** d

**FvIdRef** d

+destination

+literal

+literal

CanTSynIcvGenerationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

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

+reference

+parameter

+parameter

<span id="page-121-0"></span>**10.2.13 CanTSynGlobalTimeSlave**

**GlobalTimeSlave** d

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynIcvGenerationTimeout: EcucFloatParamDef

**Figure 10.7: CanTSynGlobalTimeTxIcvGeneration**

<span id="page-121-1"></span>**[ECUC\_CanTSyn\_00012] Definition of EcucParamConfContainerDef CanTSyn**

122 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

min = 0 max = 54 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

ICV\_MAC: EcucEnumerationLiteralDef

(from StbM)

StbMFreshnessValue: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

ICV\_SIGNATURE: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

<span id="page-122-0"></span>TSynGlobalTimeSlave container exists, the local ECU acts as a Time Slave for the

0..1 This container collects configuration required for ICV verification.

<span id="page-122-1"></span>MetaData entry: TIMETUPLE\_TYPE\_PTR

supposed to contain the global time information. Supported

**Container Name** CanTSynGlobalTimeSlave **Parent Container** [CanTSynGlobalTimeDomain](#page-100-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Verification](#page-128-1)

c

c

[CanTSynGlobalTimeRxIcv](#page-128-1)

**FollowUpTimeout** d

**Value Configuration Class**

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

Time Domain.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanTSynGlobalTimeFollowUpTimeout

Unit:seconds

**Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Type** EcucFloatParamDef

**Description** Configuration of a Time Slave for a Time Domain (refer to parent container). If Can

**Link time** –

**Post-build time** –

[CanTSynGlobalTimeFollowUpTimeout](#page-122-1) 1 [\[ECUC\\_CanTSyn\\_00006\]](#page-122-2) [CanTSynGlobalTimeRxDebounceTime](#page-123-0) 1 [\[ECUC\\_CanTSyn\\_00068\]](#page-123-3) [CanTSynGlobalTimeSequenceCounterHysteresis](#page-123-2) 1 [\[ECUC\\_CanTSyn\\_00053\]](#page-123-4) [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-123-1) 1 [\[ECUC\\_CanTSyn\\_00011\]](#page-123-5) [CanTSynRxCrcValidated](#page-124-0) 1 [\[ECUC\\_CanTSyn\\_00021\]](#page-124-5) [CanTSynRxIcvVerificationType](#page-125-0) 1 [\[ECUC\\_CanTSyn\\_00075\]](#page-125-5)

[CanTSynGlobalTimeSlavePdu](#page-127-2) 1 This container encloses the configuration of the PDU that is

<span id="page-122-2"></span>**[ECUC\_CanTSyn\_00006] Definition of EcucFloatParamDef CanTSynGlobalTime**

**Description** Rx timeout for the follow-up message. This is only relevant for selected bus systems

**Link time** –

**Post-build time** –

123 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-123-3"></span>**[ECUC\_CanTSyn\_00068] Definition of EcucFloatParamDef CanTSynGlobalTime**

**Description** This represents the configuration of a RX debounce time for the Sync and FUP. Unit:

**Link time** –

**Post-build time** –

<span id="page-123-4"></span>**[ECUC\_CanTSyn\_00053] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** CanTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Pre-compile time** X All Variants

until a Time Tuple is forwarded to the StbM.

**Link time** –

**Post-build time** –

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap of the

<span id="page-123-5"></span>**[ECUC\_CanTSyn\_00011] Definition of EcucIntegerParamDef CanTSynGlobal**

Sequence Counter between two SYNC messages.

<span id="page-123-1"></span>5

124 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-123-2"></span>valid message pairs that are required by the Time Slave while being in Timeout state

**Pre-compile time** X All Variants

**RxDebounceTime** d

**Value Configuration Class**

c

c

**Multiplicity** 1

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**TimeSequenceCounterHysteresis** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**TimeSequenceCounterJumpWidth** d

**Multiplicity** 1

**Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Type** EcucIntegerParamDef

**Parameter Name** CanTSynGlobalTimeRxDebounceTime

<span id="page-123-0"></span>seconds

**Parameter Name** CanTSynGlobalTimeSequenceCounterHysteresis

**Parameter Name** CanTSynGlobalTimeSequenceCounterJumpWidth

**Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Type** EcucFloatParamDef

4

**Link time** –

**Post-build time** –

**Description** Definition of whether or not validation of the CRC is supported.

<span id="page-124-5"></span>**[ECUC\_CanTSyn\_00021] Definition of EcucEnumerationParamDef CanTSynRx**

<span id="page-124-3"></span>CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only Time

<span id="page-124-4"></span>CRC\_OPTIONAL The Timesync module accepts only Time

<span id="page-124-1"></span>CRC\_VALIDATED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

125 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

are ignored.

messages are ignored.

<span id="page-124-0"></span>Synchronization messages, which are CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

<span id="page-124-2"></span>Synchronization messages, which are not CRC secured. All other Time Synchronization

Synchronization messages which are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization messages

Synchronization messages, which are CRC secured and have the correct CRC. All other Time Synchronization messages are ignored.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parameter Name** CanTSynRxCrcValidated **Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**CrcValidated** d

**Range**

c

<span id="page-125-0"></span>Synchronization messages, which are ICV secured (without actually validating the ICV) and those which are not ICV secured. That means, the Timesync module ignores the ICV.

<span id="page-125-1"></span>Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

<span id="page-125-5"></span>**[ECUC\_CanTSyn\_00075] Definition of EcucEnumerationParamDef CanTSynRx**

<span id="page-125-2"></span>ICV\_IGNORED The Timesync module accepts Time

ICV\_NOT\_VERIFIED The Timesync module accepts only Time

<span id="page-125-3"></span>ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

<span id="page-125-4"></span>ICV\_VERIFIED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

126 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

messages are ignored.

**Description** This parameter controls whether or not ICV verification shall be supported.

**IcvVerificationType** d

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parameter Name** CanTSynRxIcvVerificationType **Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Type** EcucEnumerationParamDef

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

upperMultiplicity = 1 CanTSynGlobalTimeFollowUpTimeout:

+parameter

+literal

+literal

+literal

+literal

+parameter

upperMultiplicity = 1 CanTSynGlobalTimeRxDebounceTime:

+parameter

+literal

+literal

+literal

+literal

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_IGNORED: EcucEnumerationLiteralDef

CanTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

CanTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynRxIcvVerificationType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

> CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.8: CanTSynGlobalTimeSlave**

127 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

+subContainer

+parameter

+subContainer

+parameter

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1

+parameter

+parameter

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

EcucFloatParamDef

ICV\_IGNORED: EcucEnumerationLiteralDef

ICV\_VERIFIED: EcucEnumerationLiteralDef

> min = 0 max = 1 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimePropagationDelay: EcucFloatParamDef

ICV\_NOT\_VERIFIED: EcucEnumerationLiteralDef

ICV\_OPTIONAL: EcucEnumerationLiteralDef

EcucFloatParamDef

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-127-4"></span>**[ECUC\_CanTSyn\_00014] Definition of EcucParamConfContainerDef CanTSyn**

**Description** This container encloses the configuration of the PDU that is supposed to contain the

<span id="page-127-3"></span>**[ECUC\_CanTSyn\_00089] Definition of EcucFloatParamDef CanTSynGlobalTime**

**Description** Physical Layer specific propagation delay of a SYNC message to be compensated upon SYNC reception. Unit: seconds.

**Link time** –

**Post-build time** –

128 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-127-1"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

[CanTSynGlobalTimePropagationDelay](#page-127-1) 1 [\[ECUC\\_CanTSyn\\_00089\]](#page-127-3) [CanTSynGlobalTimeSlaveHandleId](#page-128-2) 1 [\[ECUC\\_CanTSyn\\_00013\]](#page-128-3) [CanTSynGlobalTimePduRef](#page-128-4) 1 [\[ECUC\\_CanTSyn\\_00027\]](#page-116-1)

<span id="page-127-2"></span>global time information. Supported MetaData entry: TIMETUPLE\_TYPE\_PTR

<span id="page-127-0"></span>**10.2.14 CanTSynGlobalTimeSlavePdu**

**Container Name** CanTSynGlobalTimeSlavePdu **Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**Parameter Name** CanTSynGlobalTimePropagationDelay

**Parent Container** [CanTSynGlobalTimeSlavePdu](#page-127-2)

**Type** EcucFloatParamDef

**GlobalTimeSlavePdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**PropagationDelay** d

**Value Configuration Class**

**Multiplicity** 1

**Range** [0 .. 1] **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

<span id="page-128-3"></span>**[ECUC\_CanTSyn\_00013] Definition of EcucIntegerParamDef CanTSynGlobal**

**Description** This represents the handle ID of the PDU that contains the global time information.

<span id="page-128-2"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-128-4"></span>For parameter table [\[ECUC\\_CanTSyn\\_00027\]](#page-116-1) [CanTSynGlobalTimePduRef,](#page-116-0) see defi-

**[ECUC\_CanTSyn\_00076] Definition of EcucParamConfContainerDef CanTSyn**

<span id="page-128-1"></span>**Pre-compile time** X All Variants

withAuto = true

nition below container [CanTSynGlobalTimeMasterPdu.](#page-115-2)

<span id="page-128-0"></span>**10.2.15 CanTSynGlobalTimeRxIcvVerification**

**Container Name** CanTSynGlobalTimeRxIcvVerification

**Description** This container collects configuration required for ICV verification.

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[CanTSynIcvRxLength](#page-129-1) 1 [\[ECUC\\_CanTSyn\\_00079\]](#page-129-2) [CanTSynIcvVerificationAttempts](#page-129-0) 1 [\[ECUC\\_CanTSyn\\_00082\]](#page-129-3) [CanTSynIcvVerificationBase](#page-130-0) 1 [\[ECUC\\_CanTSyn\\_00078\]](#page-130-5) [CanTSynIcvVerificationTimeout](#page-130-3) 1 [\[ECUC\\_CanTSyn\\_00081\]](#page-130-6) [CanTSynRxAuthenticationBuildAttempts](#page-130-4) 1 [\[ECUC\\_CanTSyn\\_00084\]](#page-130-7) [CanTSynIcvVerificationFvIdRef](#page-131-0) 0..1 [\[ECUC\\_CanTSyn\\_00077\]](#page-131-1) [CanTSynIcvVerificationJobRef](#page-131-2) 1 [\[ECUC\\_CanTSyn\\_00080\]](#page-131-3)

129 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**Parent Container** [CanTSynGlobalTimeSlave](#page-122-0)

**TimeSlaveHandleId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**GlobalTimeRxIcvVerification** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Parameter Name** CanTSynGlobalTimeSlaveHandleId **Parent Container** [CanTSynGlobalTimeSlavePdu](#page-127-2)

<span id="page-129-2"></span>**[ECUC\_CanTSyn\_00079] Definition of EcucIntegerParamDef CanTSynIcvRx**

**Description** Length of ICV to be used for verification of received ICV within FUP Message in Bytes.

**Link time** –

**Post-build time** –

<span id="page-129-3"></span>**[ECUC\_CanTSyn\_00082] Definition of EcucIntegerParamDef CanTSynIcvVerifi-**

**Description** This parameter specifies the number of ICV verification attempts that are to be carried

**Pre-compile time** X All Variants

only one ICV verification attempt is done.

**Link time** –

**Post-build time** –

130 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-129-0"></span>out when the verification of the ICV failed for a given FUP message. If zero is set, then

<span id="page-129-1"></span>**Pre-compile time** X All Variants

**No Included Containers**

**Parameter Name** CanTSynIcvRxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**cationAttempts** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Range** 0 .. 54 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTSynIcvVerificationAttempts **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

**Type** EcucIntegerParamDef

**Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

c

c

c

**Length** d

<span id="page-130-1"></span><span id="page-130-0"></span>ICV\_MAC Symmetric cryptography selection for the ICV verification.

<span id="page-130-2"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV verification.

<span id="page-130-5"></span>**[ECUC\_CanTSyn\_00078] Definition of EcucEnumerationParamDef CanTSynIcv**

**Pre-compile time** X All Variants

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Link time** –

**Post-build time** –

<span id="page-130-6"></span>**[ECUC\_CanTSyn\_00081] Definition of EcucFloatParamDef CanTSynIcvVerifica-**

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous behavior).

<span id="page-130-3"></span>A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-130-7"></span>**[ECUC\_CanTSyn\_00084] Definition of EcucIntegerParamDef CanTSynRxAuthen-**

**Description** This parameter specifies the number of authentication build attempts that are to be

set, then only one ICV verification attempt is done.

<span id="page-130-4"></span>5

131 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

carried out when the verification of the ICV failed for a given FUP message. If zero is

**VerificationBase** d

**Range**

c

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**ticationBuildAttempts** d

**Multiplicity** 1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**tionTimeout** d

**Parameter Name** CanTSynIcvVerificationBase

**Type** EcucEnumerationParamDef

**Parameter Name** CanTSynIcvVerificationTimeout **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

**Parameter Name** CanTSynRxAuthenticationBuildAttempts **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

**Type** EcucFloatParamDef

**Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

4

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

132 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

<span id="page-131-3"></span>**[ECUC\_CanTSyn\_00080] Definition of EcucReferenceDef CanTSynIcvVerifica-**

<span id="page-131-2"></span>**Pre-compile time** X All Variants

<span id="page-131-1"></span>**[ECUC\_CanTSyn\_00077] Definition of EcucReferenceDef CanTSynIcvVerifica-**

<span id="page-131-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanTSynIcvVerificationJobRef **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** CanTSynIcvVerificationFvIdRef **Parent Container** [CanTSynGlobalTimeRxIcvVerification](#page-128-1)

**Type** Symbolic name reference to StbMFreshnessValue

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**tionFvIdRef** d

c

c

c

**tionJobRef** d

CanTSynIcvVerificationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynIcvVerificationBase: EcucEnumerationParamDef

CanTSynIcvRxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynIcvVerificationTimeout: EcucFloatParamDef

CanTSynIcvVerificationAttempts: EcucIntegerParamDef

CanTSynRxAuthenticationBuildAttempts: EcucIntegerParamDef

**Figure 10.9: CanTSynGlobalTimerxIcvVerification**

133 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CanTSynIcvVerificationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

min = 0 max = 54 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+parameter

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R24-11

ICV\_MAC: EcucEnumerationLiteralDef

+literal

+literal

+destination

+destination

ICV\_SIGNATURE: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

**[SWS\_CanTSyn\_CONSTR\_00001]** dIf the CSM job used to generate ICV is configured in synchronous behaviour, the [CanTSynIcvGenerationTimeout](#page-119-0) shall be set

<span id="page-133-3"></span>**[SWS\_CanTSyn\_CONSTR\_00002]** dIf the CSM job used to verify ICV is configured in synchronous behavior, the [CanTSynIcvVerificationTimeout](#page-130-3) shall be set to 0.c

<span id="page-133-2"></span>**[SWS\_CanTSyn\_CONSTR\_00003] [CanTSynGlobalTimeMasterPdu](#page-115-2) and**

dThe configuration of [CanTSynGlobalTimeMasterPdu](#page-115-2) and [CanTSynGlobal-](#page-127-2)[TimeSlavePdu](#page-127-2) shall refer to PDUs where KeepLocalPduBuffer is set to FALSE.

134 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

**[CanTSynGlobalTimeSlavePdu](#page-127-2) constraint for keeping the local buffer**

Otherwise the configuration shall be rejected as invalid.c

For details, refer to the chapter 10.3 "Published Information" in [\[3\]](#page-10-5).

<span id="page-133-1"></span>**10.4 Published Information**

<span id="page-133-0"></span>**10.3 Constraints**

to 0.c

*Status:* DRAFT

<span id="page-134-0"></span>**A Not applicable requirements**

CAN or to the Time Base Manager module.c

*Upstream requirements:* RS\_TS\_00002, RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00007, RS\_-

dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-10-3) are not applicable to [CanTSyn](#page-9-1), because they refer either to network types other than

135 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

TS\_00008, RS\_TS\_00009, RS\_TS\_00010, RS\_TS\_00011, RS\_TS\_- 00014, RS\_TS\_00015, RS\_TS\_00016, RS\_TS\_00017, RS\_TS\_00018, RS\_TS\_00019, RS\_TS\_00021, RS\_TS\_00024, RS\_TS\_00025, RS\_- TS\_00026, RS\_TS\_00027, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_- 00031, RS\_TS\_00032, RS\_TS\_00033, RS\_TS\_00035, RS\_TS\_00037, RS\_TS\_00038, RS\_TS\_00039, RS\_TS\_00040, RS\_TS\_00041, RS\_- TS\_00042, RS\_TS\_00043, RS\_TS\_20039, RS\_TS\_20040, RS\_TS\_- 20041, RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_20045, RS\_TS\_20046, RS\_TS\_20047, RS\_TS\_20048, RS\_TS\_20051, RS\_TS\_20052, RS\_- TS\_20053, RS\_TS\_20054, RS\_TS\_20058, RS\_TS\_20059, RS\_TS\_- 20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_20066, RS\_TS\_20069,

RS\_TS\_20071, RS\_TS\_20072, RS\_TS\_20074, RS\_TS\_20075

<span id="page-134-1"></span>**[SWS\_CanTSyn\_NA\_00999]**

<span id="page-135-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

[CanTSyn\\_92001\]](#page-71-1) [\[SWS\\_CanTSyn\\_92002\]](#page-71-2) [\[SWS\\_CanTSyn\\_92003\]](#page-72-2)

**AUTOSAR Release R24-11**

<span id="page-135-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-135-3"></span>**B.1.2 Changed Specification Items in R24-11**

[CanTSyn\\_00232\]](#page-33-1) [\[SWS\\_CanTSyn\\_00233\]](#page-33-2)

<span id="page-135-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-135-1"></span>**B.1 Traceable item history of this document according to**

[\[ECUC\\_CanTSyn\\_00089\]](#page-127-3) [\[SWS\\_CanTSyn\\_00234\]](#page-61-4) [\[SWS\\_CanTSyn\\_00235\]](#page-62-1) [\[SWS\\_CanTSyn\\_00236\]](#page-42-2) [\[SWS\\_CanTSyn\\_00237\]](#page-42-3) [\[SWS\\_CanTSyn\\_92000\]](#page-71-0) [\[SWS\\_-](#page-71-1)

[\[ECUC\\_CanTSyn\\_00012\]](#page-121-1) [\[ECUC\\_CanTSyn\\_00014\]](#page-127-4) [\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00031\]](#page-29-0) [\[SWS\\_CanTSyn\\_00048\]](#page-41-3) [\[SWS\\_CanTSyn\\_00049\]](#page-41-4) [\[SWS\\_-](#page-42-0) [CanTSyn\\_00054\]](#page-42-0) [\[SWS\\_CanTSyn\\_00055\]](#page-42-1) [\[SWS\\_CanTSyn\\_00056\]](#page-47-2) [\[SWS\\_-](#page-61-3) [CanTSyn\\_00085\]](#page-61-3) [\[SWS\\_CanTSyn\\_00086\]](#page-66-1) [\[SWS\\_CanTSyn\\_00106\]](#page-83-2) [\[SWS\\_-](#page-67-3) [CanTSyn\\_00115\]](#page-67-3) [\[SWS\\_CanTSyn\\_00133\]](#page-56-3) [\[SWS\\_CanTSyn\\_00136\]](#page-27-0) [\[SWS\\_-](#page-68-4) [CanTSyn\\_00140\]](#page-68-4) [\[SWS\\_CanTSyn\\_00145\]](#page-54-0) [\[SWS\\_CanTSyn\\_00148\]](#page-55-1) [\[SWS\\_-](#page-37-1) [CanTSyn\\_00149\]](#page-37-1) [\[SWS\\_CanTSyn\\_00154\]](#page-40-2) [\[SWS\\_CanTSyn\\_00159\]](#page-30-2) [\[SWS\\_-](#page-43-1) [CanTSyn\\_00161\]](#page-43-1) [\[SWS\\_CanTSyn\\_00165\]](#page-43-4) [\[SWS\\_CanTSyn\\_00166\]](#page-43-5) [\[SWS\\_-](#page-44-0) [CanTSyn\\_00167\]](#page-44-0) [\[SWS\\_CanTSyn\\_00168\]](#page-44-1) [\[SWS\\_CanTSyn\\_00175\]](#page-45-4) [\[SWS\\_-](#page-46-0) [CanTSyn\\_00176\]](#page-46-0) [\[SWS\\_CanTSyn\\_00177\]](#page-46-1) [\[SWS\\_CanTSyn\\_00188\]](#page-62-2) [\[SWS\\_-](#page-63-0) [CanTSyn\\_00189\]](#page-63-0) [\[SWS\\_CanTSyn\\_00190\]](#page-63-1) [\[SWS\\_CanTSyn\\_00193\]](#page-63-3) [\[SWS\\_-](#page-64-5) [CanTSyn\\_00199\]](#page-64-5) [\[SWS\\_CanTSyn\\_00204\]](#page-70-1) [\[SWS\\_CanTSyn\\_00210\]](#page-46-2) [\[SWS\\_-](#page-46-3) [CanTSyn\\_00211\]](#page-46-3) [\[SWS\\_CanTSyn\\_00221\]](#page-58-0) [\[SWS\\_CanTSyn\\_00222\]](#page-58-1) [\[SWS\\_-](#page-58-2) [CanTSyn\\_00223\]](#page-58-2) [\[SWS\\_CanTSyn\\_00224\]](#page-59-0) [\[SWS\\_CanTSyn\\_00225\]](#page-59-1) [\[SWS\\_-](#page-60-0) [CanTSyn\\_00226\]](#page-60-0) [\[SWS\\_CanTSyn\\_00227\]](#page-60-1) [\[SWS\\_CanTSyn\\_00230\]](#page-34-5) [\[SWS\\_-](#page-33-1)

[ECUC\_CanTSyn\_00026] [ECUC\_CanTSyn\_00034] [ECUC\_CanTSyn\_00035] [ECUC\_CanTSyn\_00036] [ECUC\_CanTSyn\_00037] [ECUC\_CanTSyn\_00038] [ECUC\_CanTSyn\_00039] [ECUC\_CanTSyn\_00041] [SWS\_CanTSyn\_00035]

136 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[SWS\_CanTSyn\_00036] [SWS\_CanTSyn\_00037] [SWS\_CanTSyn\_00038] [SWS\_- CanTSyn\_00039] [SWS\_CanTSyn\_00040] [SWS\_CanTSyn\_00041] [SWS\_- CanTSyn\_00042] [SWS\_CanTSyn\_00046] [SWS\_CanTSyn\_00065] [SWS\_- CanTSyn\_00066] [SWS\_CanTSyn\_00067] [SWS\_CanTSyn\_00068] [SWS\_- CanTSyn\_00069] [SWS\_CanTSyn\_00070] [SWS\_CanTSyn\_00071] [SWS\_- CanTSyn\_00072] [SWS\_CanTSyn\_00074] [SWS\_CanTSyn\_00077] [SWS\_- CanTSyn\_00078] [SWS\_CanTSyn\_00079] [SWS\_CanTSyn\_00111] [SWS\_- CanTSyn\_00112] [SWS\_CanTSyn\_00113] [SWS\_CanTSyn\_00114] [SWS\_- CanTSyn\_00116] [SWS\_CanTSyn\_00119] [SWS\_CanTSyn\_00123] [SWS\_- CanTSyn\_00126] [SWS\_CanTSyn\_00127] [SWS\_CanTSyn\_00128] [SWS\_- CanTSyn\_00129] [SWS\_CanTSyn\_00130] [SWS\_CanTSyn\_00131] [SWS\_- CanTSyn\_00132] [SWS\_CanTSyn\_00143] [SWS\_CanTSyn\_00157] [SWS\_- CanTSyn\_00158] [SWS\_CanTSyn\_00160] [SWS\_CanTSyn\_00162] [SWS\_- CanTSyn\_00184] [SWS\_CanTSyn\_00185] [SWS\_CanTSyn\_00186] [SWS\_- CanTSyn\_00187] [SWS\_CanTSyn\_00205] [SWS\_CanTSyn\_00208] [SWS\_-

137 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

CanTSyn\_00209]

none

none

<span id="page-136-0"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-136-1"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-136-2"></span>**B.1.6 Deleted Constraints in R24-11**

[\[SWS\\_CanTSyn\\_CONSTR\\_00003\]](#page-133-2)

<span id="page-137-0"></span>**B.2 Traceable item history of this document according to**

[\[SWS\\_CanTSyn\\_00207\]](#page-51-3) [SWS\_CanTSyn\_00208] [SWS\_CanTSyn\_00209] [\[SWS\\_-](#page-46-2) [CanTSyn\\_00210\]](#page-46-2) [\[SWS\\_CanTSyn\\_00211\]](#page-46-3) [\[SWS\\_CanTSyn\\_00212\]](#page-46-4) [\[SWS\\_-](#page-46-5) [CanTSyn\\_00213\]](#page-46-5) [\[SWS\\_CanTSyn\\_00214\]](#page-47-3) [\[SWS\\_CanTSyn\\_00215\]](#page-65-1) [\[SWS\\_-](#page-65-2) [CanTSyn\\_00216\]](#page-65-2) [\[SWS\\_CanTSyn\\_00217\]](#page-65-3) [\[SWS\\_CanTSyn\\_00218\]](#page-66-2) [\[SWS\\_-](#page-66-3) [CanTSyn\\_00219\]](#page-66-3) [\[SWS\\_CanTSyn\\_00220\]](#page-36-4) [\[SWS\\_CanTSyn\\_00221\]](#page-58-0) [\[SWS\\_-](#page-58-1) [CanTSyn\\_00222\]](#page-58-1) [\[SWS\\_CanTSyn\\_00223\]](#page-58-2) [\[SWS\\_CanTSyn\\_00224\]](#page-59-0) [\[SWS\\_-](#page-59-1) [CanTSyn\\_00225\]](#page-59-1) [\[SWS\\_CanTSyn\\_00226\]](#page-60-0) [\[SWS\\_CanTSyn\\_00227\]](#page-60-1) [\[SWS\\_-](#page-34-3) [CanTSyn\\_00228\]](#page-34-3) [\[SWS\\_CanTSyn\\_00229\]](#page-34-4) [\[SWS\\_CanTSyn\\_00230\]](#page-34-5) [\[SWS\\_-](#page-32-2)

[\[SWS\\_CanTSyn\\_00010\]](#page-19-1) [\[SWS\\_CanTSyn\\_00015\]](#page-21-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-0) [\[SWS\\_-](#page-22-1) [CanTSyn\\_00017\]](#page-22-1) [\[SWS\\_CanTSyn\\_00018\]](#page-22-2) [\[SWS\\_CanTSyn\\_00028\]](#page-28-3) [\[SWS\\_-](#page-29-0) [CanTSyn\\_00031\]](#page-29-0) [\[SWS\\_CanTSyn\\_00033\]](#page-30-1) [SWS\_CanTSyn\_00038] [SWS\_- CanTSyn\_00041] [SWS\_CanTSyn\_00042] [\[SWS\\_CanTSyn\\_00064\]](#page-51-1) [SWS\_- CanTSyn\_00068] [SWS\_CanTSyn\_00069] [SWS\_CanTSyn\_00070] [SWS\_- CanTSyn\_00078] [SWS\_CanTSyn\_00079] [\[SWS\\_CanTSyn\\_00086\]](#page-66-1) [\[SWS\\_-](#page-74-2) [CanTSyn\\_00090\]](#page-74-2) [SWS\_CanTSyn\_00111] [SWS\_CanTSyn\_00112] [SWS\_- CanTSyn\_00114] [\[SWS\\_CanTSyn\\_00118\]](#page-34-2) [SWS\_CanTSyn\_00119] [\[SWS\\_-](#page-36-1) [CanTSyn\\_00120\]](#page-36-1) [\[SWS\\_CanTSyn\\_00121\]](#page-36-2) [\[SWS\\_CanTSyn\\_00122\]](#page-36-3) [SWS\_- CanTSyn\_00123] [\[SWS\\_CanTSyn\\_00124\]](#page-32-0) [\[SWS\\_CanTSyn\\_00125\]](#page-32-1) [SWS\_- CanTSyn\_00126] [SWS\_CanTSyn\_00127] [SWS\_CanTSyn\_00128] [SWS\_- CanTSyn\_00129] [\[SWS\\_CanTSyn\\_00139\]](#page-68-3) [\[SWS\\_CanTSyn\\_00141\]](#page-69-0) [SWS\_- CanTSyn\_00143] [\[SWS\\_CanTSyn\\_00147\]](#page-55-0) [\[SWS\\_CanTSyn\\_00148\]](#page-55-1) [\[SWS\\_-](#page-23-0) [CanTSyn\\_00155\]](#page-23-0) [\[SWS\\_CanTSyn\\_00156\]](#page-23-1) [SWS\_CanTSyn\_00157] [SWS\_- CanTSyn\_00158] [\[SWS\\_CanTSyn\\_00159\]](#page-30-2) [SWS\_CanTSyn\_00160] [\[SWS\\_-](#page-44-1) [CanTSyn\\_00168\]](#page-44-1) [\[SWS\\_CanTSyn\\_00175\]](#page-45-4) [\[SWS\\_CanTSyn\\_00177\]](#page-46-1) [\[SWS\\_-](#page-50-3) [CanTSyn\\_00182\]](#page-50-3) [\[SWS\\_CanTSyn\\_00183\]](#page-51-2) [\[SWS\\_CanTSyn\\_00193\]](#page-63-3) [\[SWS\\_-](#page-65-0) [CanTSyn\\_00200\]](#page-65-0) [\[SWS\\_CanTSyn\\_00204\]](#page-70-1) [SWS\_CanTSyn\_00205] [\[SWS\\_-](#page-134-1)

138 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[CanTSyn\\_00231\]](#page-32-2) [\[SWS\\_CanTSyn\\_00232\]](#page-33-1) [\[SWS\\_CanTSyn\\_00233\]](#page-33-2)

**AUTOSAR Release R23-11**

<span id="page-137-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-137-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-137-3"></span>**B.2.3 Deleted Specification Items in R23-11**

[CanTSyn\\_NA\\_00999\]](#page-134-1)

[SWS\_CanTSyn\_00192]

<span id="page-138-0"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-138-1"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-138-2"></span>**B.2.6 Deleted Constraints in R23-11**

139 of 139 Document ID 674: AUTOSAR\_CP\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_CONSTR\\_00002\]](#page-133-3)

none

none