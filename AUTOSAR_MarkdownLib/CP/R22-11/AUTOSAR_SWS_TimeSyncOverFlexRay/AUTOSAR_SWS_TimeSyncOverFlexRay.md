Synchronization over FlexRay

• Support for "Secured Time Synchronization" added

counter validation

• Time Validation (draft)

Final to published

Gateways

and

startup

1 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

• Minor content changes, clarifications

• Hysteresis added for sequence

• Small enhancement to improve precision of Global Time • Bugfix for Time Validation

• Time Validation updated for Time

• Post build variant value corrected for FrTSynGlobalTimeMasterHandleId

FrTSynGlobalTimeSlaveHandleId

• Clarification regarding messages with stuck sequence counter • Clarification regarding cyclic operation entry after timebase

• Clarification regarding transmission

and reception of User Bytes • Changed Document Status from

**Document Title** Specification of Time

**Document Change History Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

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

**Document Identification No** 675

FlexRay

• Modifications to enhance the precision of Global Time

• Additional minor corrections /

clarifications / editorial changes; For details please refer to the Change

FRTSYN\_E\_INVALID\_PDU\_SDU\_ID

FRTSYN\_E\_INVALID\_PDUID • FlexRay communication state

(FrIf\_GetPOCStatus replaced by

• Offset message formats changed • Immediate Time Synchronization

message transmission • Various enhancements and

Synchronization

Documentation

corrections

replaced by

handling simplified

FrIf\_GetState)

• Initial Release

2 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

• Error code

2018-10-31 4.4.0

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management FlexRay

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

FlexRay

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms, Abbreviations, and Definitions](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-24-0) 25

[7.1 Overview](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2 Module Handling](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Initialization](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2 FlexRay Interface](#page-24-4) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.3 Error Handling](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 Message Format](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.1 SYNC message](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.2 OFS message](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4 Acting as Time Master](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.1 SYNC message processing](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [7.4.2 OFS message processing](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33 [7.4.3 Transmission mode](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.4.4 Debounce Time](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.4.5 Immediate Time Synchronization](#page-34-1) . . . . . . . . . . . . . . . . 35

[7.4.6 Calculation and Assembling of Time Synchronization Mes-](#page-35-0)

[7.5 Acting as Time Slave](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.5.1 SYNC message processing](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [7.5.2 OFS message processing](#page-41-0) . . . . . . . . . . . . . . . . . . . . 42

4 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[sages](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[7.4.6.1 Global Time Calculation](#page-35-1) . . . . . . . . . . . . . . . . 36 [7.4.6.2 SGW Calculation](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [7.4.6.3 Sequence Counter Calculation](#page-36-1) . . . . . . . . . . . . 37 [7.4.6.4 CRC Calculation](#page-36-2) . . . . . . . . . . . . . . . . . . . . 37 [7.4.6.5 ICV Calculation](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38 [7.4.6.6 Message Assembling](#page-39-0) . . . . . . . . . . . . . . . . . . 40

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

FlexRay

[7.5.3 Validation and Disassembling of Time Synchronization Mes-](#page-42-0)

[7.6 Time Recording](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.6.1 Global Time Measurement Support](#page-47-2) . . . . . . . . . . . . . . 48 [7.6.2 Time Validation](#page-47-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7 Security Events](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.8 Error Classification](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.8.1 Development Errors](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.8.2 Runtime Errors](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8.3 Transient Faults](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8.4 Production Errors](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8.5 Extended Production Errors](#page-51-3) . . . . . . . . . . . . . . . . . . . 52

[8 API specification](#page-52-0) 53

[9 Sequence diagrams](#page-61-0) 62

[10 Configuration specification](#page-64-0) 65

5 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[10.1 How to read this chapter](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 65

[9.1 FlexRay Time Synchronization \(Time Master\)](#page-61-1) . . . . . . . . . . . . . . 62 [9.2 FlexRay Time Synchronization \(Time Slave\)](#page-62-0) . . . . . . . . . . . . . . . 63 [9.3 FlexRay Secure Time Synchronization Sequence](#page-63-0) . . . . . . . . . . . . 64

[8.1 API](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.1.1 Imported types](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.1.2 Type definitions](#page-52-3) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.1.2.1 FrTSyn\\_ConfigType](#page-52-4) . . . . . . . . . . . . . . . . . . 53 [8.1.2.2 FrTSyn\\_TransmissionModeType](#page-53-0) . . . . . . . . . . . 54 [8.1.3 Function definitions](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.1.3.1 FrTSyn\\_Init](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.1.3.2 FrTSyn\\_GetVersionInfo](#page-54-0) . . . . . . . . . . . . . . . . 55 [8.1.3.3 FrTSyn\\_SetTransmissionMode](#page-54-1) . . . . . . . . . . . . 55 [8.1.4 Call-back notifications](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . 56 [8.1.4.1 FrTSyn\\_RxIndication](#page-55-1) . . . . . . . . . . . . . . . . . . 56 [8.1.4.2 FrTSyn\\_TriggerTransmit](#page-56-0) . . . . . . . . . . . . . . . . 57 [8.1.4.3 FrTSyn\\_IcvGenerationIndication](#page-57-0) . . . . . . . . . . . 58 [8.1.4.4 FrTSyn\\_IcvVerificationIndication](#page-57-1) . . . . . . . . . . . 58 [8.1.5 Scheduled functions](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.5.1 FrTSyn\\_MainFunction](#page-58-1) . . . . . . . . . . . . . . . . . 59 [8.1.6 Expected Interfaces](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.6.1 Mandatory Interfaces](#page-59-0) . . . . . . . . . . . . . . . . . . 60 [8.1.6.2 Optional Interfaces](#page-59-1) . . . . . . . . . . . . . . . . . . . 60

[sages](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[7.5.3.1 Global Time Calculation](#page-42-1) . . . . . . . . . . . . . . . . 43 [7.5.3.2 SGW Calculation](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [7.5.3.3 Sequence Counter Validation](#page-43-1) . . . . . . . . . . . . . 44 [7.5.3.4 CRC Validation](#page-44-0) . . . . . . . . . . . . . . . . . . . . . 45 [7.5.3.5 ICV Verification](#page-44-1) . . . . . . . . . . . . . . . . . . . . . 45 [7.5.3.6 Message Disassembling](#page-47-0) . . . . . . . . . . . . . . . . 48

FlexRay

[10.2 Containers and configuration parameters](#page-64-2) . . . . . . . . . . . . . . . . . 65 [10.2.1 Variants](#page-64-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2.2 FrTSyn](#page-64-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [10.2.3 FrTSynGeneral](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2.4 FrTSynSecurityEventRefs](#page-69-0) . . . . . . . . . . . . . . . . . . . . 70 [10.2.5 FrTSynGlobalTimeDomain](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [10.2.6 FrTSynGlobalTimeSyncDataIDList](#page-73-0) . . . . . . . . . . . . . . . 74 [10.2.7 FrTSynGlobalTimeSyncDataIDListElement](#page-75-0) . . . . . . . . . . 76 [10.2.8 FrTSynGlobalTimeOfsDataIDList](#page-76-0) . . . . . . . . . . . . . . . . 77 [10.2.9 FrTSynGlobalTimeOfsDataIDListElement](#page-77-0) . . . . . . . . . . . 78 [10.2.10 FrTSynGlobalTimeMaster](#page-78-0) . . . . . . . . . . . . . . . . . . . . 79 [10.2.11 FrTSynGlobalTimeMasterPdu](#page-82-0) . . . . . . . . . . . . . . . . . 83 [10.2.12 FrTSynGlobalTimeTxIcvGeneration](#page-83-0) . . . . . . . . . . . . . . 84 [10.2.13 FrTSynGlobalTimeSlave](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [10.2.14 FrTSynGlobalTimeSlavePdu](#page-91-0) . . . . . . . . . . . . . . . . . . 92 [10.2.15 FrTSynGlobalTimeRxIcvVerification](#page-91-1) . . . . . . . . . . . . . . 92 [10.3 Constraints](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.4 Published Information](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

[A Not applicable requirements](#page-96-0) 97

[B History of Constraints and Specification Items](#page-97-0) 98

6 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[to AUTOSAR Release 22-11](#page-97-1) . . . . . . . . . . . . . . . . . . . . . . . . 98 [B.1.1 Added Traceables in R22-11](#page-97-2) . . . . . . . . . . . . . . . . . . 98 [B.1.2 Changed Traceables in R22-11](#page-97-3) . . . . . . . . . . . . . . . . . 98 [B.1.3 Deleted Traceables in R22-11](#page-98-0) . . . . . . . . . . . . . . . . . 99

[B.1 Constraint and Specification Item History of this document according](#page-97-1)

FlexRay

<span id="page-6-0"></span>**1 Introduction and functional overview**

the time information, which will be valid at that point in (FlexRay) time.

On FlexRay only one Time Synchronization message is needed.

Figure [1.1](#page-7-0) illustrates the Time Synchronization mechanism on FlexRay.

sages can be transmitted on FlexRay.

information located in the future.

received and processed.

master time and set its slave time.

The [FrTSyn](#page-8-1) module handles the distribution of time information over FlexRay buses.

The FlexRay mechanism is much simpler than the mechanism for CAN since it is based on the fact, that FlexRay nodes are synchronized to each other, otherwise no mes-

Both, Time Master and Time Slaves have the same view on the FlexRay global time. It is therefore just necessary to define the same point in (FlexRay) time and to transmit

Although this same point in (FlexRay) time could be in theory any FlexRay macrotick within a FlexRay cycle, the start of a FlexRay cycle simplifies this mechanism. In addition, the mechanism does not just use any cycle start but uses the cycle start of the subsequent cycle with cycle counter value 0, i.e. the Time Master transmits time

The Time Master uses its current FlexRay time, i.e. macrotick counter and cycle counter, and the current time, which shall be distributed and calculates the resulting time at the start of the next cycle 0. Once this resulting time has been calculated, it is neither very time critical, when exactly the FlexRay frame is transmitted, nor when it is

Every Time Slave receiving the transmitted time information will use it in combination with the current FlexRay macrotick counter and cycle counter to determine the actual

7 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-7-0"></span>**Figure 1.1: FlexRay Time Synchronization Mechanism**

The [FrTSyn](#page-8-1) also supports securing the global time messages on the FlexRay communication bus. The figure below shows the time provider modules interface with the

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

8 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

security modules in the AUTOSAR Layered Architecture.

**Architecture**

FlexRay

<span id="page-8-0"></span>**2 Acronyms, Abbreviations, and Definitions**

**Abbreviation Description**

<span id="page-8-13"></span>FR FlexRay

GTM Global Time Master

<span id="page-8-5"></span>BswM BSW Mode Manager module

<span id="page-8-7"></span><span id="page-8-2"></span>CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

<span id="page-8-18"></span><span id="page-8-6"></span>Det Default Error Tracer module FCNT FlexRay Cycle Counter

<span id="page-8-4"></span>FrIf FlexRay interface module

<span id="page-8-16"></span><span id="page-8-10"></span>FVL Freshness Value Length FVM Freshness Value Manager ICV Integrity Check Value

<span id="page-8-20"></span>Timesync Time Synchronization

<span id="page-8-17"></span><span id="page-8-11"></span>ICVL Integrity Check Value Length

<span id="page-8-15"></span>MAC Message Authentication Code OFS message Offset Synchronization message

<span id="page-8-14"></span><span id="page-8-3"></span>StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

<span id="page-8-9"></span>FV Freshness Value

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-8-1"></span>FrTSyn Time Synchronization over FlexRay module

<span id="page-8-8"></span>IdsM Intrusion Detection System Manager module

<span id="page-8-19"></span><span id="page-8-12"></span>SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

9 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

sary [\[2\]](#page-9-4).

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-9-3). For general terms and abbreviations refer to the AUTOSAR Glos-

Debounce Time Minimum gap between two Tx messages with the same PDU

FlexRay

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Requirements on Time Synchronization

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-9-7"></span>[5] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-9-10"></span>[8] Specification of Intrusion Detection System Manager AUTOSAR\_SWS\_IntrusionDetectionSystemManager

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-9-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

AUTOSAR\_RS\_TimeSync

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-8"></span>[6] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for [FrTSyn](#page-8-1).

General], which is also valid for [FrTSyn](#page-8-1).

<span id="page-9-9"></span>[7] Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-9-4"></span>[2] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

FlexRay

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

system the ECUs are connected to.

reference clock with a worst-case accuracy of 2µs.

supported time value is 4294967295 seconds (2<sup>32</sup>-1).

1. Time Masters, Time Gateways and Time Slaves shall work with a Time Base

2. The Time Base in the OFS messages is limited to 32 bit, wherefore the maximum

3. "CRC secured" in the context of this document refers to [CRC](#page-8-2) integrity protection mechanism and does not imply that [CRC](#page-8-2) is used as a cybersecurity solution.

Automotive systems requiring a common Time Base for ECUs regardless of which bus

11 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-10-1"></span>**4.1 Limitations**

FlexRay

<span id="page-11-0"></span>**5 Dependencies to other modules**

and the Intrusion Detection System Manager ([IdsM](#page-8-8)).

The Time Synchronization over FlexRay ([FrTSyn](#page-8-1)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-8-3)), the FlexRay Interface ([FrIf](#page-8-4)), the BSW Mode Manager ([BswM](#page-8-5)), the Default Error Tracer ([Det](#page-8-6)), the Crypto Service Manager ([CSM](#page-8-7)),

12 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

FrTSyn\_GetVersionInfo

«derived\_generic\_interface» FrTSyn\_TriggerTransmit

«derived\_generic\_interface» FrTSyn\_RxIndication

FrTSyn\_Init

FrTSyn\_MainFunction

FrTSyn\_SetTransmissionMode

FrTSyn\_Types

StbM\_GetTimeBaseStatus

StbM\_GetTimeBaseUpdateCounter

StbM\_FrSetSlaveTimingData

StbM\_FrSetMasterTimingData

StbM\_GetTxFreshness

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«realize»

«optional»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

StbM\_GetTxFreshnessTruncData

StbM\_SPduTxConfirmation

StbM\_GetRxFreshness

«module» FrTSyn

FrIf\_GetGlobalTime

FrIf\_GetState

«mandatory»

«mandatory»

«optional»

«optional»

«mandatory»

«optional»

«optional»

StbM\_GetCurrentTime

Det\_ReportError

Crc\_CalculateCRC8H2F

StbM\_GetCurrentVirtualLocalTime

StbM\_GetOffset

«optional»

«mandatory»

«optional»

«optional»

«optional»

«mandatory»

«optional»

«optional»

«optional»

«optional»

**Figure 5.1: Module dependencies of the [FrTSyn](#page-8-1) module**

13 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FrIf\_GetMacroticksPerCycle

Det\_ReportRuntimeError

Csm\_MacGenerate

Csm\_SignatureGenerate

Csm\_MacVerify

Csm\_SignatureVerify

IdsM\_SetSecurityEventWithContextData

• [StbM](#page-8-3) -

StbM\_BusSetGlobalTime

«derived\_generic\_interface» FrIf\_Transmit

FrIf\_GetCycleLength

FlexRay

**–** Get and set the current time value

• [FrIf](#page-8-4) - Receiving and transmitting messages

**–** Generation of [ICV](#page-8-11) for Time Master

**–** Verification of [ICV](#page-8-11) for Time Slave

• [Det](#page-8-6) - Reporting of development errors

• [IdsM](#page-8-8) - Reporting of Security Events

• [BswM](#page-8-5) - Coordination of network access (via [FrTSyn\\_SetTransmissionMode](#page-54-2))

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

14 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**–** Get [FV](#page-8-9) from [FVM](#page-8-10)

• [CSM](#page-8-7) -

[\[3\]](#page-9-5).

[\[3\]](#page-9-5).

<span id="page-13-0"></span>**5.1 File structure**

<span id="page-13-1"></span>**5.1.1 Code file structure**

<span id="page-13-2"></span>**5.1.2 Header file structure**

FlexRay

[\[SWS\\_FrTSyn\\_00104\]](#page-50-3) [\[SWS\\_FrTSyn\\_00105\]](#page-49-1)

[\[SWS\\_FrTSyn\\_00003\]](#page-24-5)

[\[SWS\\_FrTSyn\\_00003\]](#page-24-5)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-4"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-14-1"></span>**[RS\_TS\_00003]** The TS shall initialize the Local

<span id="page-14-2"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-14-5"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-14-6"></span>**[RS\_TS\_00006]** The Implementation of Time

<span id="page-14-7"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-14-8"></span>**[RS\_TS\_00008]** The Implementation of Time

<span id="page-14-9"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-14-10"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-14-11"></span>**[RS\_TS\_00011]** The Implementation of Time

startup value

not fulfilled by this document.

The following tables reference the requirements specified in [\[1,](#page-9-3) RS TimeSync] and [\[4,](#page-9-6) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

**Requirement Description Satisfied by**

its own Time Base

<span id="page-14-3"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_FrTSyn\\_00103\]](#page-50-2)

Synchronization shall maintain

independently of the acting role.

Time Base with a configurable

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

Synchronization shall provide time information to TSP modules

synchronize the Time Base of a Time Slave, on reception of a

continuously maintain its Time Bases based on a Time Base

Synchronization shall maintain the synchronization status of a

Synchronization shall allow customer on master side to set

Synchronization shall allow customers on master side to trigger time transmission by the

15 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Synchronization shall

Time Master value

reference clock

the Global Time

TSP module

Time Base

Synchronization shall

FlexRay

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

**Requirement Description Satisfied by**

Synchronization shall allow customers and TSP modules to read the offset value of an Offset

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined time span.

Synchronization shall support

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall support storage of the Time Base value at shutdown if configured as

Synchronization shall provide fault detection mechanisms

Synchronization shall provide to the customers a specific API per type of Time Base Resource

independent customer interface

16 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-15-0"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-15-1"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-15-2"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-15-3"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-15-4"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-15-5"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-15-6"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-15-7"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-15-8"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-15-9"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-15-10"></span>**[RS\_TS\_00025]** The Implementation of Time

<span id="page-15-11"></span>**[RS\_TS\_00026]** The Implementation of Time

<span id="page-15-12"></span>**[RS\_TS\_00027]** The TS shall provide a bus

Time Master

rate correction

modules.

modules.

Time Base

Master Time Base

FlexRay

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_00092\]](#page-47-4) [\[SWS\\_FrTSyn\\_00096\]](#page-47-5) [\[SWS\\_FrTSyn\\_00097\]](#page-47-6) [\[SWS\\_FrTSyn\\_00098\]](#page-48-0) [\[SWS\\_FrTSyn\\_00099\]](#page-48-1) [\[SWS\\_FrTSyn\\_00100\]](#page-49-2) [\[SWS\\_FrTSyn\\_00101\]](#page-49-3)

**Requirement Description Satisfied by**

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time

Synchronization implementation shall allow the implementation to

Synchronization implementation shall allow the implementation to behave as a Time Gateway

Synchronization shall trigger

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the

Synchronization shall provide a system service interface to

Synchronization shall provide a bus independent customer

Synchronization implementation shall allow the interaction with different types of customers

Synchronization shall copy Time Base information upon user

Synchronization shall provide Freshness Value (FV) to TSP modules required to secure the

registered customers

behave as a Time Slave

<span id="page-16-1"></span>**[RS\_TS\_00029]** The configuration of the Time

Master

<span id="page-16-2"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-16-3"></span>**[RS\_TS\_00031]** The configuration of the Time

<span id="page-16-4"></span>**[RS\_TS\_00032]** The Implementation of Time

<span id="page-16-5"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-16-0"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-16-6"></span>**[RS\_TS\_00035]** The Implementation of Time

<span id="page-16-7"></span>**[RS\_TS\_00036]** The Implementation of Time

interface

<span id="page-16-8"></span>**[RS\_TS\_00037]** The configuration of the Time

<span id="page-16-9"></span>**[RS\_TS\_00038]** The Implementation of Time

request

time information

shall trigger Time Base Synchronization transmission

shall provide the Time Base after reception of a valid Timesync/TS messages

17 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-16-11"></span>**[RS\_TS\_20031]** The Timesync over CAN module

<span id="page-16-12"></span>**[RS\_TS\_20032]** The Timesync over CAN module

<span id="page-16-10"></span>**[RS\_TS\_00039]** The implementation of Time

application

applications

FlexRay

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_00019\]](#page-31-1) [\[SWS\\_FrTSyn\\_00023\]](#page-32-1) [\[SWS\\_FrTSyn\\_00026\]](#page-33-1) [\[SWS\\_FrTSyn\\_00027\]](#page-33-2) [\[SWS\\_FrTSyn\\_00084\]](#page-34-2) [\[SWS\\_FrTSyn\\_00085\]](#page-34-3) [\[SWS\\_FrTSyn\\_00086\]](#page-34-4) [\[SWS\\_FrTSyn\\_00087\]](#page-34-5) [\[SWS\\_FrTSyn\\_00088\]](#page-34-6) [\[SWS\\_FrTSyn\\_00089\]](#page-34-7) [\[SWS\\_FrTSyn\\_00090\]](#page-34-8) [\[SWS\\_FrTSyn\\_00091\]](#page-35-2) [\[SWS\\_FrTSyn\\_00093\]](#page-35-3)

[\[SWS\\_FrTSyn\\_00041\]](#page-40-1) [\[SWS\\_FrTSyn\\_00045\]](#page-41-1) [\[SWS\\_FrTSyn\\_00078\]](#page-24-6) [\[SWS\\_FrTSyn\\_00094\]](#page-43-2)

**Requirement Description Satisfied by**

shall support means to protect the Time synchronization

shall detect and handle timeout and integrity errors in the Time Synchronization protocol

shall use the time measurement and synchronization protocol to transmit and receive an offset

shall support user specific data within the time measurement and synchronization protocol

configuration shall allow the Implementation of Time Synchronization for CAN to support different roles for a Time

module shall trigger Time Base Synchronization transmission

module shall provide a Time Base after reception of a valid

18 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

protocol information

shall support a protocol for precise time measurement and synchronization over CAN

<span id="page-17-2"></span>**[RS\_TS\_20033]** The Timesync over CAN module

protocol

<span id="page-17-3"></span>**[RS\_TS\_20034]** The Timesync over CAN module

<span id="page-17-4"></span>**[RS\_TS\_20035]** The Timesync over CAN module

<span id="page-17-5"></span>**[RS\_TS\_20036]** The Timesync over CAN module

value

<span id="page-17-6"></span>**[RS\_TS\_20037]** The Timesync over CAN module

<span id="page-17-7"></span>**[RS\_TS\_20038]** The Timesync over CAN module

Base

<span id="page-17-1"></span>**[RS\_TS\_20039]** The Timesync over FlexRay

<span id="page-17-0"></span>**[RS\_TS\_20040]** The Timesync over FlexRay

FlexRay

[\[SWS\\_FrTSyn\\_00006\]](#page-24-7) [\[SWS\\_FrTSyn\\_00014\]](#page-26-1) [\[SWS\\_FrTSyn\\_00015\]](#page-27-0) [\[SWS\\_FrTSyn\\_00021\]](#page-32-2) [\[SWS\\_FrTSyn\\_00025\]](#page-33-3) [\[SWS\\_FrTSyn\\_00030\]](#page-36-3) [\[SWS\\_FrTSyn\\_00031\]](#page-36-4) [\[SWS\\_FrTSyn\\_00035\]](#page-37-1) [\[SWS\\_FrTSyn\\_00036\]](#page-37-2) [\[SWS\\_FrTSyn\\_00078\]](#page-24-6) [\[SWS\\_FrTSyn\\_00079\]](#page-28-1) [\[SWS\\_FrTSyn\\_00080\]](#page-29-0) [\[SWS\\_FrTSyn\\_00106\]](#page-27-1) [\[SWS\\_FrTSyn\\_00107\]](#page-28-2) [\[SWS\\_FrTSyn\\_00108\]](#page-29-1) [\[SWS\\_FrTSyn\\_00109\]](#page-30-1) [\[SWS\\_FrTSyn\\_00112\]](#page-32-3) [\[SWS\\_FrTSyn\\_00113\]](#page-33-4)

[\[SWS\\_FrTSyn\\_00015\]](#page-27-0) [\[SWS\\_FrTSyn\\_00038\]](#page-40-2) [\[SWS\\_FrTSyn\\_00041\]](#page-40-1) [\[SWS\\_FrTSyn\\_00042\]](#page-41-2) [\[SWS\\_FrTSyn\\_00045\]](#page-41-1) [\[SWS\\_FrTSyn\\_00048\]](#page-43-3) [\[SWS\\_FrTSyn\\_00049\]](#page-43-4) [\[SWS\\_FrTSyn\\_00050\]](#page-44-2) [\[SWS\\_FrTSyn\\_00054\]](#page-44-3) [\[SWS\\_FrTSyn\\_00055\]](#page-44-4) [\[SWS\\_FrTSyn\\_00057\]](#page-47-7) [\[SWS\\_FrTSyn\\_00058\]](#page-25-2) [\[SWS\\_FrTSyn\\_00080\]](#page-29-0) [\[SWS\\_FrTSyn\\_00081\]](#page-40-3) [\[SWS\\_FrTSyn\\_00082\]](#page-41-3) [\[SWS\\_FrTSyn\\_00094\]](#page-43-2) [\[SWS\\_FrTSyn\\_00102\]](#page-43-5) [\[SWS\\_FrTSyn\\_00107\]](#page-28-2) [\[SWS\\_FrTSyn\\_00109\]](#page-30-1) [\[SWS\\_FrTSyn\\_00150\]](#page-47-8)

**Requirement Description Satisfied by**

Synchronization protocol

protect the Time

module shall support means to

module shall detect and handle timeout and integrity errors in the Time Synchronization protocol

19 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-18-0"></span>**[RS\_TS\_20041]** The Timesync over FlexRay

<span id="page-18-1"></span>**[RS\_TS\_20042]** The Timesync over FlexRay

FlexRay

[\[SWS\\_FrTSyn\\_00007\]](#page-25-3) [\[SWS\\_FrTSyn\\_00009\]](#page-25-4) [\[SWS\\_FrTSyn\\_00010\]](#page-26-2) [\[SWS\\_FrTSyn\\_00014\]](#page-26-1) [\[SWS\\_FrTSyn\\_00015\]](#page-27-0) [\[SWS\\_FrTSyn\\_00018\]](#page-31-2) [\[SWS\\_FrTSyn\\_00019\]](#page-31-1) [\[SWS\\_FrTSyn\\_00020\]](#page-36-5) [\[SWS\\_FrTSyn\\_00021\]](#page-32-2) [\[SWS\\_FrTSyn\\_00026\]](#page-33-1) [\[SWS\\_FrTSyn\\_00027\]](#page-33-2) [\[SWS\\_FrTSyn\\_00028\]](#page-35-4) [\[SWS\\_FrTSyn\\_00030\]](#page-36-3) [\[SWS\\_FrTSyn\\_00031\]](#page-36-4) [\[SWS\\_FrTSyn\\_00035\]](#page-37-1) [\[SWS\\_FrTSyn\\_00036\]](#page-37-2) [\[SWS\\_FrTSyn\\_00037\]](#page-39-2) [\[SWS\\_FrTSyn\\_00038\]](#page-40-2) [\[SWS\\_FrTSyn\\_00039\]](#page-40-4) [\[SWS\\_FrTSyn\\_00040\]](#page-40-5) [\[SWS\\_FrTSyn\\_00041\]](#page-40-1) [\[SWS\\_FrTSyn\\_00046\]](#page-42-2) [\[SWS\\_FrTSyn\\_00048\]](#page-43-3) [\[SWS\\_FrTSyn\\_00049\]](#page-43-4) [\[SWS\\_FrTSyn\\_00050\]](#page-44-2) [\[SWS\\_FrTSyn\\_00054\]](#page-44-3) [\[SWS\\_FrTSyn\\_00055\]](#page-44-4) [\[SWS\\_FrTSyn\\_00056\]](#page-47-9) [\[SWS\\_FrTSyn\\_00057\]](#page-47-7) [\[SWS\\_FrTSyn\\_00060\]](#page-52-5) [\[SWS\\_FrTSyn\\_00061\]](#page-52-6) [\[SWS\\_FrTSyn\\_00062\]](#page-53-3) [\[SWS\\_FrTSyn\\_00063\]](#page-53-4) [\[SWS\\_FrTSyn\\_00064\]](#page-54-3) [\[SWS\\_FrTSyn\\_00065\]](#page-54-4) [\[SWS\\_FrTSyn\\_00066\]](#page-55-2) [\[SWS\\_FrTSyn\\_00069\]](#page-56-1) [\[SWS\\_FrTSyn\\_00071\]](#page-58-3) [\[SWS\\_FrTSyn\\_00072\]](#page-58-4) [\[SWS\\_FrTSyn\\_00074\]](#page-59-2) [\[SWS\\_FrTSyn\\_00075\]](#page-59-3) [\[SWS\\_FrTSyn\\_00081\]](#page-40-3) [\[SWS\\_FrTSyn\\_00106\]](#page-27-1) [\[SWS\\_FrTSyn\\_00107\]](#page-28-2) [\[SWS\\_FrTSyn\\_00112\]](#page-32-3) [\[SWS\\_FrTSyn\\_00136\]](#page-25-5) [\[SWS\\_FrTSyn\\_00150\]](#page-47-8)

**Requirement Description Satisfied by**

module shall support a protocol for precise time measurement and synchronization over Flex

20 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-19-0"></span>**[RS\_TS\_20043]** The Timesync over FlexRay

Ray

FlexRay

[\[SWS\\_FrTSyn\\_00007\]](#page-25-3) [\[SWS\\_FrTSyn\\_00009\]](#page-25-4) [\[SWS\\_FrTSyn\\_00010\]](#page-26-2) [\[SWS\\_FrTSyn\\_00020\]](#page-36-5) [\[SWS\\_FrTSyn\\_00022\]](#page-32-4) [\[SWS\\_FrTSyn\\_00023\]](#page-32-1) [\[SWS\\_FrTSyn\\_00025\]](#page-33-3) [\[SWS\\_FrTSyn\\_00026\]](#page-33-1) [\[SWS\\_FrTSyn\\_00027\]](#page-33-2) [\[SWS\\_FrTSyn\\_00029\]](#page-36-6) [\[SWS\\_FrTSyn\\_00030\]](#page-36-3) [\[SWS\\_FrTSyn\\_00031\]](#page-36-4) [\[SWS\\_FrTSyn\\_00035\]](#page-37-1) [\[SWS\\_FrTSyn\\_00036\]](#page-37-2) [\[SWS\\_FrTSyn\\_00037\]](#page-39-2) [\[SWS\\_FrTSyn\\_00042\]](#page-41-2) [\[SWS\\_FrTSyn\\_00043\]](#page-41-4) [\[SWS\\_FrTSyn\\_00044\]](#page-41-5) [\[SWS\\_FrTSyn\\_00045\]](#page-41-1) [\[SWS\\_FrTSyn\\_00047\]](#page-42-3) [\[SWS\\_FrTSyn\\_00048\]](#page-43-3) [\[SWS\\_FrTSyn\\_00049\]](#page-43-4) [\[SWS\\_FrTSyn\\_00050\]](#page-44-2) [\[SWS\\_FrTSyn\\_00054\]](#page-44-3) [\[SWS\\_FrTSyn\\_00055\]](#page-44-4) [\[SWS\\_FrTSyn\\_00056\]](#page-47-9) [\[SWS\\_FrTSyn\\_00057\]](#page-47-7) [\[SWS\\_FrTSyn\\_00079\]](#page-28-1) [\[SWS\\_FrTSyn\\_00080\]](#page-29-0) [\[SWS\\_FrTSyn\\_00082\]](#page-41-3) [\[SWS\\_FrTSyn\\_00108\]](#page-29-1) [\[SWS\\_FrTSyn\\_00109\]](#page-30-1) [\[SWS\\_FrTSyn\\_00113\]](#page-33-4) [\[SWS\\_FrTSyn\\_00136\]](#page-25-5) [\[SWS\\_FrTSyn\\_00150\]](#page-47-8)

[\[SWS\\_FrTSyn\\_00010\]](#page-26-2) [\[SWS\\_FrTSyn\\_00011\]](#page-26-3) [\[SWS\\_FrTSyn\\_00012\]](#page-26-4) [\[SWS\\_FrTSyn\\_00013\]](#page-26-5)

[\[SWS\\_FrTSyn\\_00077\]](#page-64-5)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

**Requirement Description Satisfied by**

module shall use the time

synchronization protocol to transmit and receive an offset

measurement and

<span id="page-20-0"></span>**[RS\_TS\_20044]** The Timesync over FlexRay

value

<span id="page-20-1"></span>**[RS\_TS\_20045]** The Timesync over FlexRay

<span id="page-20-2"></span>**[RS\_TS\_20046]** The configuration for Time

Base

<span id="page-20-3"></span>**[RS\_TS\_20047]** The Timesync over Ethernet

<span id="page-20-4"></span>**[RS\_TS\_20048]** The Timesync over Ethernet

extensions

module shall support user specific data within the time

synchronization over FlexRay shall allow the FlexRay Time Synchronization module to support different roles for a Time

module shall trigger Time Base Synchronization transmission

21 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

module shall support IEEE 802.1AS as well as AUTOSAR

measurement and synchronization protocol FlexRay

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

**Requirement Description Satisfied by**

module shall detect and handle errors in synchronization protocol / communication

Synchronization over Ethernet module shall allow the module to

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway

work as a Time Master

work as a Time Slave

relevant information

module shall provide the precision of Synchronized Time

module shall access all

protocol information

protect the Time

measurement and synchronization protocol

802.1AS Pdelay

<span id="page-21-11"></span>**[RS\_TS\_20068]** The Timesync over CAN module

CAN FD

parameters

<span id="page-21-12"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet

communication ports belonging to Time Synchronization

module shall provide a Time Base after reception of a valid

module shall support means to

Synchronization protocol

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

module shall support a static (pre)configuration of IEEE

shall support classic CAN and

module shall provide read / write access to bus protocol specific

22 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-21-0"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

<span id="page-21-1"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-21-2"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-21-3"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-21-4"></span>**[RS\_TS\_20058]** The Timesync over Ethernet

Bases

<span id="page-21-5"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-21-6"></span>**[RS\_TS\_20060]** The Timesync over Ethernet

<span id="page-21-7"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

<span id="page-21-8"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-21-9"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-21-10"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

FlexRay

[\[SWS\\_FrTSyn\\_NA\\_00999\]](#page-96-1)

[\[SWS\\_FrTSyn\\_CONSTR\\_00001\]](#page-95-2)

23 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[\[SWS\\_FrTSyn\\_00009\]](#page-25-4) [\[SWS\\_FrTSyn\\_00037\]](#page-39-2) [\[SWS\\_FrTSyn\\_00106\]](#page-27-1) [\[SWS\\_FrTSyn\\_00107\]](#page-28-2) [\[SWS\\_FrTSyn\\_00108\]](#page-29-1) [\[SWS\\_FrTSyn\\_00109\]](#page-30-1) [\[SWS\\_FrTSyn\\_00110\]](#page-26-6) [\[SWS\\_FrTSyn\\_00111\]](#page-26-7) [\[SWS\\_FrTSyn\\_00112\]](#page-32-3) [\[SWS\\_FrTSyn\\_00113\]](#page-33-4) [\[SWS\\_FrTSyn\\_00114\]](#page-37-3) [\[SWS\\_FrTSyn\\_00115\]](#page-37-4) [\[SWS\\_FrTSyn\\_00116\]](#page-37-5) [\[SWS\\_FrTSyn\\_00117\]](#page-37-6) [\[SWS\\_FrTSyn\\_00118\]](#page-38-0) [\[SWS\\_FrTSyn\\_00119\]](#page-38-1) [\[SWS\\_FrTSyn\\_00120\]](#page-38-2) [\[SWS\\_FrTSyn\\_00121\]](#page-38-3) [\[SWS\\_FrTSyn\\_00122\]](#page-38-4) [\[SWS\\_FrTSyn\\_00123\]](#page-38-5) [\[SWS\\_FrTSyn\\_00124\]](#page-38-6) [\[SWS\\_FrTSyn\\_00125\]](#page-39-3) [\[SWS\\_FrTSyn\\_00126\]](#page-39-4) [\[SWS\\_FrTSyn\\_00127\]](#page-39-5) [\[SWS\\_FrTSyn\\_00128\]](#page-40-6) [\[SWS\\_FrTSyn\\_00129\]](#page-40-7) [\[SWS\\_FrTSyn\\_00130\]](#page-40-8) [\[SWS\\_FrTSyn\\_00131\]](#page-40-9) [\[SWS\\_FrTSyn\\_00132\]](#page-41-6) [\[SWS\\_FrTSyn\\_00133\]](#page-41-7) [\[SWS\\_FrTSyn\\_00134\]](#page-41-8) [\[SWS\\_FrTSyn\\_00135\]](#page-41-9) [\[SWS\\_FrTSyn\\_00136\]](#page-25-5) [\[SWS\\_FrTSyn\\_00137\]](#page-44-5) [\[SWS\\_FrTSyn\\_00138\]](#page-45-0) [\[SWS\\_FrTSyn\\_00139\]](#page-45-1) [\[SWS\\_FrTSyn\\_00140\]](#page-45-2) [\[SWS\\_FrTSyn\\_00141\]](#page-45-3) [\[SWS\\_FrTSyn\\_00142\]](#page-45-4) [\[SWS\\_FrTSyn\\_00143\]](#page-45-5) [\[SWS\\_FrTSyn\\_00144\]](#page-45-6) [\[SWS\\_FrTSyn\\_00145\]](#page-46-0) [\[SWS\\_FrTSyn\\_00146\]](#page-46-1) [\[SWS\\_FrTSyn\\_00147\]](#page-46-2) [\[SWS\\_FrTSyn\\_00148\]](#page-46-3) [\[SWS\\_FrTSyn\\_00149\]](#page-46-4) [\[SWS\\_FrTSyn\\_91001\]](#page-57-2) [\[SWS\\_FrTSyn\\_91002\]](#page-57-3)

**Requirement Description Satisfied by**

Synchronization protocol

shall support hardware and software timestamping

module shall support means to

<span id="page-22-1"></span>**[RS\_TS\_20070]** The Timesync over CAN module

secure the Time

<span id="page-22-0"></span>**[RS\_TS\_20074]** The Timesync over FlexRay

FlexRay

[\[SWS\\_FrTSyn\\_00058\]](#page-25-2) [\[SWS\\_FrTSyn\\_00067\]](#page-55-3) [\[SWS\\_FrTSyn\\_00070\]](#page-56-2) [\[SWS\\_FrTSyn\\_00095\]](#page-54-5) [\[SWS\\_FrTSyn\\_00151\]](#page-57-4) [\[SWS\\_FrTSyn\\_00152\]](#page-58-5)

[\[SWS\\_FrTSyn\\_00067\]](#page-55-3) [\[SWS\\_FrTSyn\\_00070\]](#page-56-2) [\[SWS\\_FrTSyn\\_00095\]](#page-54-5) [\[SWS\\_FrTSyn\\_00151\]](#page-57-4) [\[SWS\\_FrTSyn\\_00152\]](#page-58-5)

[\[SWS\\_FrTSyn\\_91000\]](#page-51-4)

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-23-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FrTSyn\\_00059\]](#page-50-4)

24 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-23-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-23-2"></span>**[SRS\_BSW\_00337]** Classification of development errors

FlexRay

<span id="page-24-0"></span>**7 Functional specification**

<span id="page-24-1"></span>**7.1 Overview**

over FlexRay.

initialized.

c*[\(RS\\_TS\\_20041\)](#page-18-0)*

<span id="page-24-4"></span>**7.2.2 FlexRay Interface**

<span id="page-24-3"></span>**7.2.1 Initialization**

<span id="page-24-2"></span>**7.2 Module Handling**

c*[\(RS\\_TS\\_00003,](#page-14-1) [RS\\_TS\\_00004\)](#page-14-2)*

This chapter defines the behavior of the Time Synchronization over FlexRay. The API of the module is defined in chapter [8,](#page-52-0) while the configuration is defined in chapter [10.](#page-64-0)

The Time Synchronization over FlexRay is responsible to ensure the collection and distribution of Synchronized Time information across the FlexRay network. It interacts

This section contains description of auxiliary functionality of the Time Synchronization

The Time Synchronization over FlexRay is initialized via [FrTSyn\\_Init](#page-53-5). Except for [FrTSyn\\_GetVersionInfo](#page-54-6) and [FrTSyn\\_Init](#page-53-5), the API functions of the Time Synchronization over FlexRay may only be called when the module has been properly

<span id="page-24-5"></span>**[SWS\_FrTSyn\_00003]** dA call to [FrTSyn\\_Init](#page-53-5) initializes all internal variables and sets the Time Synchronization over FlexRay to the initialized state.

<span id="page-24-7"></span>**[SWS\_FrTSyn\_00006]** dThe Sequence Counter ([SC](#page-8-12)) shall be initialized with 0.

<span id="page-24-6"></span>**[SWS\_FrTSyn\_00078]** dThe [FrTSyn](#page-8-1) module shall call FrIf\_GetGlobalTime only if FrIf\_GetState returns FRIF\_STATE\_ONLINE. This is to ensure that FrIf\_Get-GlobalTime returns valid time information, i.e. that the FlexRay communication controller is synchronous to the FlexRay global time.c*[\(RS\\_TS\\_20040,](#page-17-0) [RS\\_TS\\_20041\)](#page-18-0)*

25 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Time Synchronization principles and common wording is described in [\[5\]](#page-9-7) and [\[1\]](#page-9-3).

with the [StbM](#page-8-3) and provides all FlexRay specific functions to the [StbM](#page-8-3).

FlexRay

<span id="page-25-2"></span>**[SWS\_FrTSyn\_00058]** dOn errors and exceptions, the [FrTSyn](#page-8-1) module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20042,](#page-18-1)*

SYNC and OFS messages may share the same [FR](#page-8-13) PDU by using a multiplexed signal

For different Time Domains the same [FR](#page-8-13) PDU may be used if Time Synchronization

For different Time Domains different [FR](#page-8-13) PDUs shall be used if Time Synchronization

The usage of [CRC](#page-8-2) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle [CRC](#page-8-2) secured time synchronization messages if the receiver does not support the [CRC](#page-8-2) calculation. Hence it might be possible, that a receiver is just using the given Time Base value, without evaluating

SYNC and OFS messages can be [ICV](#page-8-11) secured. This provides the integrity and au-

The usage of a [ICV](#page-8-11) is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle [ICV](#page-8-11) secured Time Synchronization messages if the receiver does not support the [ICV](#page-8-11) calculation. Hence it might be possible, that a receiver is just using the given Time Base value without

<span id="page-25-3"></span>**[SWS\_FrTSyn\_00007]** dThe byte order for time values inside Time Synchronization

<span id="page-25-4"></span>**[SWS\_FrTSyn\_00009]** dIf the message type is 0x10, 0x20, 0x34 or 0x44 (not [ICV](#page-8-11) secured [SYNC](#page-8-14) and [OFS](#page-8-15) messages), the PayloadLength shall be 16.c*[\(RS\\_TS\\_20043,](#page-19-0)*

The length of [ICV](#page-8-11) secured messages depends on the length of the variable [FV](#page-8-9) and

<span id="page-25-5"></span>**[SWS\_FrTSyn\_00136]**{DRAFT} dIf the message type is 0x50, 0x60, 0x74 or 0x84 [\(](#page-8-11) [ICV](#page-8-11) secured [SYNC](#page-8-14) and [OFS](#page-8-15) messages), the PayloadLength shall be 18 .. 254, depending on the configured [FV](#page-8-9) length (StbMFreshnessValueLength) and the [ICV](#page-8-11) length ([FrTSynIcvTxLength](#page-84-0)).c*[\(RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20074\)](#page-22-0)*

26 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

group. The multiplexer is located in byte 0, named Type.

messages are sent by the same Time Master or Time Gateway.

messages are sent by different Time Masters or Time Gateways.

messages is "Big Endian".c*[\(RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

<span id="page-25-0"></span>**7.2.3 Error Handling**

*[SRS\\_BSW\\_00323\)](#page-23-0)*

the [CRC](#page-8-2).

evaluating the [ICV](#page-8-11).

[ICV](#page-8-11) fields.

*[RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20074\)](#page-22-0)*

<span id="page-25-1"></span>**7.3 Message Format**

thenticity protection of these messages.

FlexRay

<span id="page-26-6"></span>**[SWS\_FrTSyn\_00110]**{DRAFT} dFor [SYNC](#page-8-14) or [OFS](#page-8-15) messages, if the [FVL](#page-8-16) field is 0, there shall be no [FV](#page-8-9) field, i.e., the [ICV](#page-8-11) field shall follow immediately, starting with byte

<span id="page-26-7"></span>**[SWS\_FrTSyn\_00111]**{DRAFT} dFor [SYNC](#page-8-14) or [OFS](#page-8-15) messages, if the [ICVL](#page-8-17) field is 0, there shall be no [ICV](#page-8-11) field, i.e., the [SYNC](#page-8-14) message shall end with byte 17.c*[\(RS\\_TS\\_-](#page-22-0)*

<span id="page-26-2"></span>**[SWS\_FrTSyn\_00010]** dTime Synchronization messages contain User Data according

<span id="page-26-3"></span>**[SWS\_FrTSyn\_00011]** dUser Data shall be read consistently from the incoming Time

<span id="page-26-4"></span>**[SWS\_FrTSyn\_00012]** dUser Data shall be written consistently to outgoing Time Syn-

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the StbM, the remaining User Data Fields

<span id="page-26-5"></span>**[SWS\_FrTSyn\_00013]** dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0 mapped to StbM\_UserDataType.userByte0 etc.). StbM\_- UserDataType.userDataLength shall be set to the Time Synchronization message

The message layout of the SYNC messages is defined by the following requirements:

• [\[SWS\\_FrTSyn\\_00014\]](#page-26-1): SYNC message - not CRC secured, not ICV secured

<span id="page-26-1"></span>**[SWS\_FrTSyn\_00014] SYNC message format - not CRC secured, not ICV secured**

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

27 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

• [\[SWS\\_FrTSyn\\_00015\]](#page-27-0): SYNC message - CRC secured, not ICV secured

• [\[SWS\\_FrTSyn\\_00106\]](#page-27-1): SYNC message - not CRC secured, ICV secured

• [\[SWS\\_FrTSyn\\_00107\]](#page-28-2): SYNC message - CRC secured, ICV secured

depending on whether the payload is [CRC](#page-8-2) secured and/or [ICV](#page-8-11) secured or not.

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x10 Message Type

2 7..4 D 0..15 Time Domain Id

1 User Byte 2 default: 0

1 [SGW](#page-8-19) 0 = SyncToGTM

to the given message format.c*[\(RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20045\)](#page-20-1)*

18.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

chronization messages.

<span id="page-26-0"></span>**7.3.1 SYNC message**

d

Synchronization messages.c*[\(RS\\_TS\\_20045\)](#page-20-1)*

shall be set to 0 (default value).c*[\(RS\\_TS\\_20045\)](#page-20-1)*

type specific number of User Bytes.c*[\(RS\\_TS\\_20045\)](#page-20-1)*

*[20074\)](#page-22-0)*

FlexRay

1 = SyncToSubDomain

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

<span id="page-27-0"></span>**[SWS\_FrTSyn\_00015] SYNC message format - CRC secured, not ICV secured** d

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

<span id="page-27-1"></span>**[SWS\_FrTSyn\_00106]**{DRAFT} **SYNC message format - not CRC secured, ICV**

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-9) Length in bits

28 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-11) Length in bytes

1 = SyncToSubDomain

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x50 Message Type

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-9) [FV](#page-8-9) 18+FVL [ICV](#page-8-11) [ICV](#page-8-11)

2 7..4 D 0..15 Time Domain Id

1 = SyncToSubDomain

**Byte Bit Position Field Name Field Value Range Description** Type 0x20 Message Type [CRC](#page-8-2) 0..255 Checksum 7..4 D 0..15 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043\)](#page-19-0)*

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

16 7 reserved 0

**secured** d

in bytes

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043\)](#page-19-0)*

FlexRay

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20074\)](#page-22-0)*

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

16 7 reserved 0

**cured** d

in bytes

d

<span id="page-28-0"></span>**7.3.2 OFS message**

<span id="page-28-2"></span>**[SWS\_FrTSyn\_00107]**{DRAFT} **SYNC message format - CRC secured, ICV se-**

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-9) Length in bits

The message layout of the OFS messages is defined by the following requirements:

• [\[SWS\\_FrTSyn\\_00079\]](#page-28-1): OFS message - not CRC secured, not ICV secured

<span id="page-28-1"></span>**[SWS\_FrTSyn\_00079] OFS message format - not CRC secured, not ICV secured**

3..0 [SC](#page-8-12) 0..15 Sequence Counter

29 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

1 = SyncToSubDomain

• [\[SWS\\_FrTSyn\\_00080\]](#page-29-0): OFS message - CRC secured, not ICV secured

• [\[SWS\\_FrTSyn\\_00108\]](#page-29-1): OFS message - not CRC secured, ICV secured

• [\[SWS\\_FrTSyn\\_00109\]](#page-30-1): OFS message - CRC secured, ICV secured

depending on whether the payload is [CRC](#page-8-2) secured and/or [ICV](#page-8-11) secured or not

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x34 Message Type

2 7..4 D 16..31 Time Domain Id

1 User Byte 2 default: 0

1 [SGW](#page-8-19) 0 = SyncToGTM

3 7..2 reserved 0

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-11) Length in bytes

1 = SyncToSubDomain

**Byte Bit Position Field Name Field Value Range Description** Type 0x60 Message Type [CRC](#page-8-2) 0..255 Checksum 7..4 D 0..15 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-9) [FV](#page-8-9) 18+FVL [ICV](#page-8-11) [ICV](#page-8-11)

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20074\)](#page-22-0)*

FlexRay

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

<span id="page-29-0"></span>**[SWS\_FrTSyn\_00080] OFS message format - CRC secured, not ICV secured** d

3..0 [SC](#page-8-12) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

<span id="page-29-1"></span>**[SWS\_FrTSyn\_00108]**{DRAFT} **OFS message format - not CRC secured, ICV se-**

3..0 [SC](#page-8-12) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-9) Length in bits

30 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-11) Length in bytes

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x74 Message Type

1 [SGW](#page-8-19) 0 = SyncToGTM

2 7..4 D 16..31 Time Domain Id

**Byte Bit Position Field Name Field Value Range Description** Type 0x44 Message Type [CRC](#page-8-2) 0..255 Checksum 7..4 D 16..31 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

6 reserved 0 7 reserved 0

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20044\)](#page-20-0)*

3 7..2 reserved 0

6 reserved 0 7 reserved 0

**cured** d

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20044\)](#page-20-0)*

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

3 7..2 reserved 0

6 reserved 0 7 reserved 0

16 7 reserved 0

FlexRay

18 [FV](#page-8-9) [FV](#page-8-9) 18+FVL [ICV](#page-8-11) [ICV](#page-8-11)

<span id="page-30-1"></span>**[SWS\_FrTSyn\_00109]**{DRAFT} **OFS message format - CRC secured, ICV secured**

3..0 [SC](#page-8-12) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-9) Length in bits

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time Slave

31 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-11) Length in bytes

**Byte Bit Position Field Name Field Value Range Description** Type 0x84 Message Type [CRC](#page-8-2) 0..255 Checksum 7..4 D 16..31 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-9) [FV](#page-8-9) 18+FVL [ICV](#page-8-11) [ICV](#page-8-11)

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20074\)](#page-22-0)*

munication network, being a source for this Time Base.

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20074\)](#page-22-0)*

3 7..2 reserved 0

6 reserved 0 7 reserved 0

16 7 reserved 0

<span id="page-30-0"></span>**7.4 Acting as Time Master**

for another Time Base.

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

in bytes

in bytes

d

FlexRay

**Figure 7.1: Terminology Example**

<span id="page-31-2"></span>**[SWS\_FrTSyn\_00018]** dA Time Synchronization message sequence consists of a

<span id="page-31-1"></span>**[SWS\_FrTSyn\_00019]** dFor each configured Time Master (refer to [FrTSynGlobal-](#page-78-1)[TimeMaster](#page-78-1)) the [FrTSyn](#page-8-1) module shall periodically transmit SYNC messages with the cycle [FrTSynGlobalTimeTxPeriod](#page-79-0) including the time value, which will be valid at the start of the next FlexRay cycle 0 and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and [FrTSynGlobalTimeTxPeriod](#page-79-0) is unequal to

The cyclic transmission shall be started in the earliest possible [FrT-](#page-58-6)[Syn\\_MainFunction](#page-58-6) call once the requirements above are fulfilled.

• In the next [FrTSyn\\_MainFunction](#page-58-6), because GLOBAL\_TIME\_BASE is set out-

32 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-31-0"></span>**7.4.1 SYNC message processing**

c*[\(RS\\_TS\\_20039,](#page-17-1) [RS\\_TS\\_20043\)](#page-19-0)*

**Note:** "earliest possible" means:

side the [FrTSyn\\_MainFunction](#page-58-6).

SYNC message per Time Domain.c*[\(RS\\_TS\\_20043\)](#page-19-0)*

**Note:** Refer to figure [9.1](#page-61-2) for the sequence diagram of a Time Master.

0 and if the associated cyclicMsgResumeCounter is not running.

FlexRay

SYNC not CRC secured message

SYNC not CRC, ICV authenticated message

SYNC CRC, ICV authenticated message

SYNC CRC secured message

• In the current [FrTSyn\\_MainFunction](#page-58-6), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-58-6)

[tion](#page-58-6)). For details on immediate transmission refer to chapter [7.4.5.](#page-34-1)

[FrTSynGlobalTimeTxCrcSecured](#page-78-2) **Value SYNC Message Type**

[CRC\\_NOT\\_SUPPORTED](#page-79-3) 0x10

[CRC\\_SUPPORTED](#page-79-4) 0x20

[FrTSynGlobalTimeTxCrcSecured](#page-78-2) **Value SYNC Message Type**

[SynGlobalTimeTxCrcSecured](#page-78-2) as follows:

[FrTSynGlobalTimeTxCrcSecured](#page-78-2) as follows:

[CRC\\_NOT\\_SUPPORTED](#page-79-3) 0x50

[CRC\\_SUPPORTED](#page-79-4) 0x60

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20074\)](#page-22-0)*

<span id="page-32-0"></span>**7.4.2 OFS message processing**

per Time Domain.c*[\(RS\\_TS\\_20044\)](#page-20-0)*

**Note:** "earliest possible" means:

not running.

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043\)](#page-19-0)*

<span id="page-32-2"></span>**[SWS\_FrTSyn\_00021]** dIf the [FrTSynGlobalTimeTxIcvSecured](#page-79-1) is configured to [ICV\\_NOT\\_SUPPORTED](#page-79-2) the message type of the [SYNC](#page-8-14) message shall depend on [FrT-](#page-78-2)

**Table 7.1: Settings of FrTSynGlobalTimeTxCrcSecured for SYNC messages without ICV**

<span id="page-32-3"></span>**[SWS\_FrTSyn\_00112]**{DRAFT} dIf the [FrTSynGlobalTimeTxIcvSecured](#page-79-1) is configured to [ICV\\_SUPPORTED](#page-79-5) the message type of the [SYNC](#page-8-14) message shall depend on

**Table 7.2: Settings of FrTSynGlobalTimeTxCrcSecured for SYNC messages with ICV**

<span id="page-32-4"></span>**[SWS\_FrTSyn\_00022]** dAn offset message sequence consists of an OFS message

<span id="page-32-1"></span>**[SWS\_FrTSyn\_00023]** dFor each configured Time Master ([FrTSynGlobalTimeMas](#page-78-1)[ter](#page-78-1)) the [FrTSyn](#page-8-1) module shall periodically transmit OFS messages with the cycle [FrTSynGlobalTimeTxPeriod](#page-79-0)) including the Offset Time value and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and [FrTSynGlobal-](#page-79-0)[TimeTxPeriod](#page-79-0) is unequal to 0 and if the associated cyclicMsgResumeCounter is

The cyclic transmission shall be started in the earliest possible [FrTSyn\\_MainFunc](#page-58-6)[tion](#page-58-6) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20039,](#page-17-1) [RS\\_TS\\_20044\)](#page-20-0)*

33 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

OFS not CRC secured message

OFS not CRC, ICV authenticated message,

OFS CRC, ICV authenticated message

OFS CRC secured message

• In the next [FrTSyn\\_MainFunction](#page-58-6), because GLOBAL\_TIME\_BASE is set out-

• In the current [FrTSyn\\_MainFunction](#page-58-6), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-58-6)

[tion](#page-58-6)). For details on immediate transmission refer to chapter [7.4.5\)](#page-34-1).

[FrTSynGlobalTimeTxCrcSecured](#page-78-2) **Value OFS Message Type**

[CRC\\_NOT\\_SUPPORTED](#page-79-3) 0x34

[CRC\\_SUPPORTED](#page-79-4) 0x44

[FrTSynGlobalTimeTxCrcSecured](#page-78-2) **Value OFS Message Type**

<span id="page-33-3"></span>**[SWS\_FrTSyn\_00025]** dIf the [FrTSynGlobalTimeTxIcvSecured](#page-79-1) is configured to [ICV\\_NOT\\_SUPPORTED](#page-79-2) the message type of the [OFS](#page-8-15) message depend on [FrTSyn-](#page-78-2)

**Table 7.3: Settings of FrTSynGlobalTimeTxCrcSecured for OFS messages without ICV**

<span id="page-33-4"></span>**[SWS\_FrTSyn\_00113]**{DRAFT} dIf the [FrTSynGlobalTimeTxIcvSecured](#page-79-1) is configured to [ICV\\_SUPPORTED](#page-79-5) the message type of the [OFS](#page-8-15) message depend on [FrT-](#page-78-2)

**Table 7.4: Settings of FrTSynGlobalTimeTxCrcSecured for OFS messages with ICV**

<span id="page-33-1"></span>**[SWS\_FrTSyn\_00026]** dIf [FrTSyn\\_SetTransmissionMode\(Controller,](#page-54-2) [Mode\)](#page-54-2)is called and parameter [Mode](#page-54-7) equals [FRTSYN\\_TX\\_OFF](#page-53-6), all transmit requests from [FrTSyn](#page-8-1) shall be omitted on this FlexRay channel.

<span id="page-33-2"></span>**[SWS\_FrTSyn\_00027]** dIf [FrTSyn\\_SetTransmissionMode\(Controller,](#page-54-2) [Mode\)](#page-54-2) is called and parameter [Mode](#page-54-7) equals [FRTSYN\\_TX\\_ON](#page-53-7), all transmit requests from [FrTSyn](#page-8-1) on this FlexRay channel shall be able to be transmitted.

34 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

side the [FrTSyn\\_MainFunction](#page-58-6).

[GlobalTimeTxCrcSecured](#page-78-2) as follows:

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20044\)](#page-20-0)*

<span id="page-33-0"></span>**7.4.3 Transmission mode**

[SynGlobalTimeTxCrcSecured](#page-78-2) as follows:

[CRC\\_NOT\\_SUPPORTED](#page-79-3) 0x74

[CRC\\_SUPPORTED](#page-79-4) 0x84

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20074\)](#page-22-0)*

c*[\(RS\\_TS\\_20039,](#page-17-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

c*[\(RS\\_TS\\_20039,](#page-17-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

FlexRay

<span id="page-34-2"></span>**[SWS\_FrTSyn\_00084]** dIf [FrTSynGlobalTimeDebounceTime](#page-78-3)) is greater than 0 for a Time Base, [FrTSyn](#page-8-1) shall always do debouncing for the corresponding [Timesync](#page-8-20) PDUs as described below, otherwise [FrTSyn](#page-8-1) shall not do any debouncing.

<span id="page-34-3"></span>**[SWS\_FrTSyn\_00085]** d[FrTSynGlobalTimeDebounceTime](#page-78-3) represents the debounce value of a debounceCounter of a Time Base. [FrTSyn](#page-8-1) shall reload the debounceCounter after a [Timesync](#page-8-20) PDU for the corresponding Time Base (SYNC and OFS) has been sent. [FrTSyn](#page-8-1) shall decrement the debounceCounter value on each invocation of [FrTSyn\\_MainFunction](#page-58-6), if no [Timesync](#page-8-20) PDU is transmitted.

<span id="page-34-4"></span>**[SWS\_FrTSyn\_00086]** dA new [Timesync](#page-8-20) PDU shall only be sent if the corresponding debounceCounter has a value equal or less than zero.

In addition to the cyclic [Timesync](#page-8-20) message transmission, an immediate message

Depending on configuration, the [FrTSyn](#page-8-1) module checks on each [FrTSyn\\_Main-](#page-58-6)[Function](#page-58-6) call the necessity for a [Timesync](#page-8-20) message transmission for each Time

<span id="page-34-5"></span>**[SWS\_FrTSyn\_00087]** dIf [FrTSynImmediateTimeSync](#page-80-0) is set to TRUE for a Time Base, [FrTSyn](#page-8-1) shall check on each [FrTSyn\\_MainFunction](#page-58-6) call by calling StbM\_- GetTimeBaseUpdateCounter, if the timeBaseUpdateCounter of the corre-

<span id="page-34-6"></span>**[SWS\_FrTSyn\_00088]** dIf [FrTSynImmediateTimeSync](#page-80-0) is set to TRUE and the time BaseUpdateCounter of a Time Base has changed and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set, [FrTSyn](#page-8-1) shall trigger an immediate transmission of Time Synchronization messages for the corresponding Time Base.c*[\(RS\\_TS\\_20039\)](#page-17-1)*

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus or

<span id="page-34-7"></span>**[SWS\_FrTSyn\_00089]** dIf [FrTSynImmediateTimeSync](#page-80-0) is set to TRUE, cyclicMsgResumeCounter and [FrTSynCyclicMsgResumeTime](#page-78-4) shall be considered.

<span id="page-34-8"></span>**[SWS\_FrTSyn\_00090]** d[FrTSynCyclicMsgResumeTime](#page-78-4) represents the timeout value of a cyclicMsgResumeCounter that shall be started when either a SYNC or OFS message has been sent immediately, asynchronous to the cyclic [Timesync](#page-8-20)

35 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Note:** The debounceCounter as described in [7.4.4](#page-34-0) shall always be considered.

<span id="page-34-0"></span>**7.4.4 Debounce Time**

c*[\(RS\\_TS\\_20039\)](#page-17-1)*

c*[\(RS\\_TS\\_20039\)](#page-17-1)*

c*[\(RS\\_TS\\_20039\)](#page-17-1)*

<span id="page-34-1"></span>**7.4.5 Immediate Time Synchronization**

transmission might be required.

StbM\_GetCurrentTime.

c*[\(RS\\_TS\\_20039\)](#page-17-1)*

Base, where a Master Port belongs to.

sponding Time Base has changed.c*[\(RS\\_TS\\_20039\)](#page-17-1)*

FlexRay

message transmission. cyclicMsgResumeCounter shall be decremented on each invocation of [FrTSyn\\_MainFunction](#page-58-6), if no [Timesync](#page-8-20) PDU is transmitted asyn-

<span id="page-35-2"></span>**[SWS\_FrTSyn\_00091]** dIf the cyclicMsgResumeCounter has reached a value equal or less than zero, [FrTSyn](#page-8-1) shall resume cyclic [Timesync](#page-8-20) message transmis-

<span id="page-35-3"></span>**[SWS\_FrTSyn\_00093]** dIf the cyclicMsgResumeCounter is started, [FrTSyn](#page-8-1) shall

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

<span id="page-35-4"></span>**[SWS\_FrTSyn\_00028]** dThe transmitter of a Synchronized Time Base (Time Master)

1. Retrieve current Synchronized Time Base's Time Tuple as [TSYNC;T0VLT] via

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

3. Calculate the (future) time value of the Time Base at the start of the next FlexRay cycle by T0 = TSYNC + (T1VLT - T0VLT) + (64 - currentCycle) \* CycleLength -

4. Calculate SyncTimeSec (second portion of T0) and SyncTimeNSec (nanosec-

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time in an atomic way, otherwise any delay

36 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

(CycleLength / MacroticksPerCycle) \* currentMacroticks

**Note:** Refer to figure [9.1](#page-61-2) for the Time Master sequence of actions.

between them will worsen the precision by the amount of the delay.

<span id="page-35-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

shall perform the following steps to distribute the Synchronized Time Base:

2. Protect the following two steps against interruptions:

rentVirtualLocalTime

sion by sending either a SYNC or OFS message.c*[\(RS\\_TS\\_20039\)](#page-17-1)*

stop cyclic [Timesync](#page-8-20) message transmission.c*[\(RS\\_TS\\_20039\)](#page-17-1)*

chronously.c*[\(RS\\_TS\\_20039\)](#page-17-1)*

<span id="page-35-1"></span>**7.4.6.1 Global Time Calculation**

StbM\_GetCurrentTime

Time

ond portion of T0)

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

FlexRay

**Note:** If the calculation is done on an integer basis the rounding error of the term (CycleLength / MacroticksPerCycle) needs to be minimized. This can be done

• ((CycleLength \* currentMacroticks) / MacroticksPerCycle) on 64 bit

• ((((CycleLength \* 256) / MacroticksPerCycle) \* currentMacroticks) / 256) on 32 bit architectures (multiplication by 256 is acceptable for any possible

CycleLength and MacroticksPerCycle are retrieved via FrIf\_GetCycle-

<span id="page-36-6"></span>**[SWS\_FrTSyn\_00029]** dThe transmitter of an Offset Time Base (Time Master) shall

<span id="page-36-5"></span>**[SWS\_FrTSyn\_00020]** dThe [SGW](#page-8-19) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the [SGW](#page-8-19) value shall be SyncToGTM. Otherwise the

<span id="page-36-3"></span>**[SWS\_FrTSyn\_00030]** dA Sequence Counter ([SC](#page-8-12)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 on every transmission request of a SYNC or OFS message. It shall wrap around at 15 to 0 again.

<span id="page-36-4"></span>**[SWS\_FrTSyn\_00031]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8) shall be used to calculate the [CRC](#page-8-2), if configured.

37 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[SGW](#page-8-19) value shall be set to SyncToSubDomain.c*[\(RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

in multiple ways, e.g., by calculating

FlexRay parameter configuration)

Length and FrIf\_GetMacroticksPerCycle.

perform the following steps to distribute the Offset Time Base:

2. Write second portion of the Offset Time to OfsTimeSec

3. Write nanosecond portion of the Offset Time to OfsTimeNSec

1. Retrieve current Offset Time via StbM\_GetOffset

architectures or

c*[\(RS\\_TS\\_20044\)](#page-20-0)*

<span id="page-36-0"></span>**7.4.6.2 SGW Calculation**

<span id="page-36-2"></span>**7.4.6.4 CRC Calculation**

<span id="page-36-1"></span>**7.4.6.3 Sequence Counter Calculation**

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

FlexRay

<span id="page-37-1"></span>**[SWS\_FrTSyn\_00035]** dThe DataID shall be calculated as DataID = Data IDList[SC], where DataIDList is given by configuration for each message type (refer to [FrTSynGlobalTimeSyncDataIDList](#page-73-1) and [FrTSynGlobalTimeOfs-](#page-76-1)

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-37-2"></span>**[SWS\_FrTSyn\_00036]** dThe [CRC](#page-8-2) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of FV referenced in

• and the configured truncated [FV](#page-8-9) length (StbMFreshnessValueTruncLength)

• and the configured truncated [FV](#page-8-9) length (StbMFreshnessValueTruncLength)

the Time Master shall call StbM\_GetTxFreshnessTruncData to obtain the [FV](#page-8-9) and the truncated [FV](#page-8-9) by using the StbMFreshnessValueId (referenced via the [FrTSyn-](#page-85-0)

Note: Having the configured truncated [FV](#page-8-9) length (StbMFreshnessValueTruncLength) > FV length (StbMFreshnessValueLength) in StbM is not a valid con-

<span id="page-37-5"></span>**[SWS\_FrTSyn\_00116]**{DRAFT} dWhen the [FV](#page-8-9) is not referenced (refer [FrTSynIcv-](#page-85-0)[GenerationFvIdRef](#page-85-0)), the Time Master shall not include the [FV](#page-8-9) in the [ICV](#page-8-11) generation

<span id="page-37-6"></span>**[SWS\_FrTSyn\_00117]**{DRAFT} dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct the [SYNC](#page-8-14)/[OFS](#page-8-15) message with [FV](#page-8-9) and use the full [FV](#page-8-9) in the [ICV](#page-8-11)

38 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

the Time Master shall call StbM\_GetTxFreshness to obtain the [FV](#page-8-9) by using the StbMFreshnessValueId (referenced via the [FrTSynIcvGenerationFvIdRef](#page-85-0) pa-

• the [FV](#page-8-9) is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-85-0)),

is equal to the FV length (StbMFreshnessValueLength),

• the [FV](#page-8-9) is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-85-0)),

< FV length (StbMFreshnessValueLength),

[IcvGenerationFvIdRef](#page-85-0) parameter).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

and neither in the [SYNC](#page-8-14)/[OFS](#page-8-15) message.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[DataIDList](#page-76-1)).c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

of data elements of Time Synchronization messages.

c*[\(RS\\_TS\\_20041,](#page-18-0) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

<span id="page-37-3"></span>**[SWS\_FrTSyn\_00114]**{DRAFT} dWhen:

<span id="page-37-4"></span>**[SWS\_FrTSyn\_00115]**{DRAFT} dWhen:

<span id="page-37-0"></span>**7.4.6.5 ICV Calculation**

rameter).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

generation.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

figuration.

each Time Domain.

FlexRay

<span id="page-38-0"></span>**[SWS\_FrTSyn\_00118]**{DRAFT} dIf StbM\_GetTxFreshnessTruncData returns E\_- OK, the Time Master shall construct the [SYNC](#page-8-14)/ [OFS](#page-8-15) message with truncated [FV](#page-8-9) and use

<span id="page-38-1"></span>**[SWS\_FrTSyn\_00119]**{DRAFT} dIf StbM\_GetTxFreshness or StbM\_Get-

• stop the [ICV](#page-8-11) generation and set the [FVL](#page-8-16) and the [ICVL](#page-8-17) to 0 in the [SYNC](#page-8-14)/[OFS](#page-8-15)

• call Det\_ReportRuntimeError with parameter ErrorId set to [FRTSYN\\_E\\_-](#page-51-5)

• call IdsM\_SetSecurityEventWithContextData with parameter EventId set to FRTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE (refer

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of [CSM](#page-8-7) job used for [ICV](#page-8-11)

<span id="page-38-2"></span>**[SWS\_FrTSyn\_00120]**{DRAFT} dIf [FrTSynIcvGenerationBase](#page-84-1) for the Time Domain is configured to ICV\_MAC, the Time Master shall call Csm\_MacGenerate to gen-

<span id="page-38-3"></span>**[SWS\_FrTSyn\_00121]**{DRAFT} dIf [FrTSynIcvGenerationBase](#page-84-1) for the Time Domain is configured to ICV\_SIGNATURE, the Time Master shall call Csm\_Signature-

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The [CSM](#page-8-7) job used to generate the [ICV](#page-8-11) can be configured to synchronous or asynchronous behavior. The [ICV](#page-8-11) generation timeout observation should be disabled, when

<span id="page-38-4"></span>**[SWS\_FrTSyn\_00122]**{DRAFT} dIf [FrTSynIcvGenerationTimeout](#page-84-2) is set to 0, the

the [CSM](#page-8-7) job used to generate the [ICV](#page-8-11), is configured in synchronous behavior.

Time Master shall not do [ICV](#page-8-11) generation timeout monitoring.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

• [FrTSynIcvGenerationTimeout](#page-84-2) is set to any value greater than 0,

• and Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK,

• [FrTSynIcvGenerationTimeout](#page-84-2) is set to any value greater than 0,

• the callback [FrTSyn\\_IcvGenerationIndication](#page-57-5) is called,

the Time Master shall start the [FrTSynIcvGenerationTimeout](#page-84-2).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

39 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

TxFreshnessTruncData returns E\_NOT\_OK, the Time Master shall:

[FRESHNESSFAILURE](#page-51-5) (refer [\[SWS\\_FrTSyn\\_91000\]](#page-51-4)),

the full [FV](#page-8-9) in the [ICV](#page-8-11) generation.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

message,

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

generation.

[\[SWS\\_FrTSyn\\_00103\]](#page-50-2))

erate the [ICV](#page-8-11) value.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

it does not require further calls to [CSM](#page-8-7)).

<span id="page-38-5"></span>**[SWS\_FrTSyn\_00123]**{DRAFT} dIf:

<span id="page-38-6"></span>**[SWS\_FrTSyn\_00124]**{DRAFT} dIf:

Generate to generate the [ICV](#page-8-11) value.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

FlexRay

the Time Master shall stop the [FrTSynIcvGenerationTimeout](#page-84-2).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

<span id="page-39-3"></span>**[SWS\_FrTSyn\_00125]**{DRAFT} dIf Csm\_MacGenerate/Csm\_SignatureGenerate returns E\_NOT\_OK or [FrTSynIcvGenerationTimeout](#page-84-2) expires before the notification of the [FrTSyn\\_IcvGenerationIndication](#page-57-5) callback, the Time Master shall:

• stop the [ICV](#page-8-11) generation and set the [FVL](#page-8-16) and the [ICVL](#page-8-17) to 0 in the [SYNC](#page-8-14)/[OFS](#page-8-15)

• call IdsM\_SetSecurityEventWithContextData with parameter EventId set to FRTSYN\_SEV\_ICV\_GENERATION\_FAILED (refer [\[SWS\\_FrTSyn\\_00103\]](#page-50-2)).

<span id="page-39-4"></span>**[SWS\_FrTSyn\_00126]**{DRAFT} dWith the notification of the [FrTSyn\\_IcvGenera](#page-57-5)[tionIndication](#page-57-5) callback, the Time Master shall add the generated [ICV](#page-8-11) to the

<span id="page-39-5"></span>**[SWS\_FrTSyn\_00127]**{DRAFT} dThe Time Master shall notify the successful transmission of the [SYNC](#page-8-14)/[OFS](#page-8-15) message to [FVM](#page-8-10) by calling StbM\_SPduTxConfirmation.c

<span id="page-39-2"></span>**[SWS\_FrTSyn\_00037]** dFor each transmission of a Time Synchronization message

• Copy currentCycle (refer to [\[SWS\\_FrTSyn\\_00028\]](#page-35-4)) to [FCNT](#page-8-18) (for SYNC mes-

• Fetch the [FV](#page-8-9) (configuration dependent) and append the [FVL](#page-8-16), [ICVL](#page-8-17) and [FV](#page-8-9) in the

• Calculate the [ICV](#page-8-11) (configuration dependent) and append it in the appropriate

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

40 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

segment of a communication network, being a consumer for this Time Base.

• Copy all data to the appropriate position within the related message

[SYNC](#page-8-14)/[OFS](#page-8-15) message and transmit it.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

the [FrTSyn](#page-8-1) module shall assemble the message as follows:

• Calculate [CRC](#page-8-2) (configuration dependent)

position within the related message

<span id="page-39-1"></span>**7.5 Acting as Time Slave**

c*[\(RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044,](#page-20-0) [RS\\_TS\\_20074\)](#page-22-0)*

appropriate position within the related message

message,

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

*[\(RS\\_TS\\_20074\)](#page-22-0)*

• Calculate [SC](#page-8-12)

• Calculate [SGW](#page-8-19)

sage)

<span id="page-39-0"></span>**7.4.6.6 Message Assembling**

FlexRay

<span id="page-40-2"></span>**[SWS\_FrTSyn\_00038]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x20 / 0x60 and a correct CRC value if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_VALIDATED](#page-88-1).

<span id="page-40-4"></span>**[SWS\_FrTSyn\_00039]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_NOT\\_VALI-](#page-88-2)

<span id="page-40-5"></span>**[SWS\_FrTSyn\_00040]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 or 0x20 / 0x60 if [FrTSynRxCrcValidated](#page-88-0) is configured to

<span id="page-40-3"></span>**[SWS\_FrTSyn\_00081]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 or a SYNC message with Type equal to 0x20 / 0x60 and a correct CRC value if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_OPTIONAL](#page-88-4).

<span id="page-40-6"></span>**[SWS\_FrTSyn\_00128]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured to [ICV\\_VERIFIED](#page-89-0), [FrTSyn](#page-8-1) shall perform [ICV](#page-8-11) verification for [SYNC](#page-8-14) messages with

The [FrTSyn](#page-8-1) shall consider [ICV](#page-8-11) verification as failed for [SYNC](#page-8-14) messages without [ICV](#page-8-11)

<span id="page-40-7"></span>**[SWS\_FrTSyn\_00129]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured to [ICV\\_NOT\\_VERIFIED](#page-89-1), the [FrTSyn](#page-8-1) shall not perform the [ICV](#page-8-11) verification and the

The [FrTSyn](#page-8-1) shall consider [ICV](#page-8-11) verification as failed for [SYNC](#page-8-14) messages with [ICV](#page-8-11)

<span id="page-40-8"></span>**[SWS\_FrTSyn\_00130]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured

The [FrTSyn](#page-8-1) shall ignore the [ICV](#page-8-11) in [SYNC](#page-8-14) messages with [ICV](#page-8-11) (Message type: 0x50,

<span id="page-40-9"></span>**[SWS\_FrTSyn\_00131]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured to [ICV\\_OPTIONAL](#page-89-2), the [FrTSyn](#page-8-1) shall perform [ICV](#page-8-11) verification for [SYNC](#page-8-14) messages with

The [FrTSyn](#page-8-1) shall not perform [ICV](#page-8-11) verification for [SYNC](#page-8-14) messages without [ICV](#page-8-11) (Mes-

<span id="page-40-1"></span>**[SWS\_FrTSyn\_00041]** dFor valid SYNC messages a new Time Tuple, consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime.

41 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[SYNC](#page-8-14) messages shall not contain an [ICV](#page-8-11) value (Message type: 0x10, 0x20).

to [ICV\\_IGNORED](#page-88-6), [FrTSyn](#page-8-1) shall not perform the ICV verification.

<span id="page-40-0"></span>**7.5.1 SYNC message processing**

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043\)](#page-19-0)*

[CRC\\_IGNORED](#page-88-3).c*[\(RS\\_TS\\_20043\)](#page-19-0)*

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043\)](#page-19-0)*

0x60).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[ICV](#page-8-11) (Message type: 0x50, 0x60).

sage type: 0x10, 0x20).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

c*[\(RS\\_TS\\_20040,](#page-17-0) [RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043\)](#page-19-0)*

[ICV](#page-8-11) value (Message type: 0x50, 0x60).

(Message type: 0x10, 0x20).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

(Message type: 0x50, 0x60).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[DATED](#page-88-2).c*[\(RS\\_TS\\_20043\)](#page-19-0)*

FlexRay

<span id="page-41-2"></span>**[SWS\_FrTSyn\_00042]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x44/0x84 and a correct CRC value if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_VALIDATED](#page-88-1).

<span id="page-41-4"></span>**[SWS\_FrTSyn\_00043]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x34/0x74 if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_NOT\\_VALI-](#page-88-2)

<span id="page-41-5"></span>**[SWS\_FrTSyn\_00044]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x34/0x74 or 0x44/0x84 if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_IGNORED](#page-88-3).

<span id="page-41-3"></span>**[SWS\_FrTSyn\_00082]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x34/0x74 or an OFS message with Type equal to 0x44/0x84 and a correct CRC value if [FrTSynRxCrcValidated](#page-88-0) is configured to [CRC\\_OPTIONAL](#page-88-4).

<span id="page-41-6"></span>**[SWS\_FrTSyn\_00132]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured to [ICV\\_VERIFIED](#page-89-0), [FrTSyn](#page-8-1) shall perform [ICV](#page-8-11) verification for [OFS](#page-8-15) messages with [ICV](#page-8-11)

The [FrTSyn](#page-8-1) shall consider [ICV](#page-8-11) verification as failed for [OFS](#page-8-15) messages without [ICV](#page-8-11)

<span id="page-41-7"></span>**[SWS\_FrTSyn\_00133]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured to [ICV\\_NOT\\_VERIFIED](#page-89-1), the [FrTSyn](#page-8-1) shall not perform the [ICV](#page-8-11) verification and the

The [FrTSyn](#page-8-1) shall consider [ICV](#page-8-11) verification as failed for [OFS](#page-8-15) messages with [ICV](#page-8-11) (Mes-

<span id="page-41-8"></span>**[SWS\_FrTSyn\_00134]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured

The [FrTSyn](#page-8-1) shall ignore the [ICV](#page-8-11) in [OFS](#page-8-15) messages with [ICV](#page-8-11) (Message type: 0x74,

<span id="page-41-9"></span>**[SWS\_FrTSyn\_00135]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-88-5) is configured to [ICV\\_OPTIONAL](#page-89-2), the [FrTSyn](#page-8-1) shall perform [ICV](#page-8-11) verification for [OFS](#page-8-15) messages with

The [FrTSyn](#page-8-1) shall not perform [ICV](#page-8-11) verification for [OFS](#page-8-15) messages without [ICV](#page-8-11) (Mes-

<span id="page-41-1"></span>**[SWS\_FrTSyn\_00045]** dFor valid OFS messages a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, shall be calculated (according [\[SWS\\_FrTSyn\\_00047\]](#page-42-3)) and forwarded to the StbM module via

42 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

StbM\_BusSetGlobalTime.c*[\(RS\\_TS\\_20040,](#page-17-0) [RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20044\)](#page-20-0)*

[OFS](#page-8-15) messages shall not contain an [ICV](#page-8-11) value (Message type: 0x34, 0x44).

to [ICV\\_IGNORED](#page-88-6), [FrTSyn](#page-8-1) shall not perform the [ICV](#page-8-11) verification.

<span id="page-41-0"></span>**7.5.2 OFS message processing**

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20044\)](#page-20-0)*

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20044\)](#page-20-0)*

value (Message type: 0x74, 0x84).

(Message type: 0x34, 0x44).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

sage type: 0x74, 0x84).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

0x84).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[ICV](#page-8-11) (Message type: 0x74, 0x84).

sage type: 0x34, 0x44).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[DATED](#page-88-2).c*[\(RS\\_TS\\_20044\)](#page-20-0)*

c*[\(RS\\_TS\\_20044\)](#page-20-0)*

FlexRay

<span id="page-42-0"></span>**7.5.3 Validation and Disassembling of Time Synchronization Messages**

will be validated (1st step) and how the message will be disassembled (2nd step).

<span id="page-42-1"></span>**7.5.3.1 Global Time Calculation**

Time

Time Base:

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

calTime

following steps to assemble the Synchronized Time Base:

2. Protect the following two steps against interruptions:

rentVirtualLocalTime

received time value T0 (SyncTimeSec, SyncTimeNSec)

MacrotickPerCycle) \* currentMacroticks)

**Note:** Refer to figure [9.2](#page-62-1) for the Time Slave sequence of actions.

1. Get second portion of the Offset Time out of OfsTimeSec

2. Get nanosecond portion of the Offset Time out of OfsTimeNSec

them will worsen the precision by the amount of the delay.

ing steps to assemble the Offset Time:

This chapter describes the workflow how the items of a Time Synchronization message

<span id="page-42-2"></span>**[SWS\_FrTSyn\_00046]** dThe receiver of a Synchronized Time Base shall perform the

1. On SYNC message RX indication (or in the subsequent MainFunction call) store

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

(a) T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

(b) If currentCycle is greater or equal than the retrieved [FCNT](#page-8-18) value from the transmitter (Time Master), then the calculated value T1 shall be subtracted by 64 times the FlexRay cycle duration: T1 = T1 - (CycleLength \* 64)

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time atomic, otherwise any delay between

**Note:** In order to minimize rounding errors for the term (CycleLength / Macrotick-PerCycle) in case of integer calculation refer to note below [\[SWS\\_FrTSyn\\_00028\]](#page-35-4).

<span id="page-42-3"></span>**[SWS\_FrTSyn\_00047]** dThe receiver of an Offset Time Base shall perform the follow-

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLo-

43 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

3. Calculate Time Tuple [T1; T1VLT] to update the Time Slave's local instance of the

FlexRay

<span id="page-43-2"></span>**[SWS\_FrTSyn\_00094]** dIf the [SGW](#page-8-19) value (SYNC and OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Oth-

<span id="page-43-3"></span>**[SWS\_FrTSyn\_00048]** dThe Sequence Counter Jump Width between two consecutive SYNC or two consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to [FrTSynGlobalTimeSequenceCounterJump-](#page-87-0)[Width](#page-87-0). Otherwise a Time Slave shall discard the respective SYNC / OFS message.

If the [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-87-0) value is set to 0, the Time Slave shall not do Sequence Counter Jump Width checks.c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_-](#page-19-0)*

<span id="page-43-4"></span>**[SWS\_FrTSyn\_00049]** dUpon reception of a SYNC (or OFS) message a Time Slave shall check the Sequence Counter of the received message per Time Domain against the configured value of [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-87-0) (ac-

• after a Time Base update timeout has been detected (TIMEOUT bit set in Time

**Note:** There are scenarios where it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time Master) or after a message timeout to allow for Sequence Counter (re-)synchronization. In case of a timeout the error has been detected already by the timeout monitoring,

**Note:** According to [\[SWS\\_FrTSyn\\_00048\]](#page-43-3) the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck Se-

<span id="page-43-5"></span>**[SWS\_FrTSyn\_00102]** dWhile a Time Base Timeout is present (TIMEOUT bit is set in Time Base synchronization status timeBaseStatus), [FrTSyn](#page-8-1) shall discard SYNC (or OFS) messages until it has successfully validated (refer to [\[SWS\\_FrTSyn\\_00048\]](#page-43-3)) 'n' consecutive SYNC (or OFS) messages ('n' is given by the parameter [FrTSynGlob-](#page-87-1)

44 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

there is no benefit in generating a subsequent error by the jump width check.

erwise, it shall be set to FALSE.c*[\(RS\\_TS\\_20040,](#page-17-0) [RS\\_TS\\_20042\)](#page-18-1)*

cording to [\[SWS\\_FrTSyn\\_00048\]](#page-43-3)), unless it is the first message

Base synchronization status timeBaseStatus).

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

quence Counter) during Time Base update timeout.

[alTimeSequenceCounterHysteresis](#page-87-1)).c*[\(RS\\_TS\\_20042\)](#page-18-1)*

c*[\(RS\\_TS\\_20044\)](#page-20-0)*

<span id="page-43-0"></span>**7.5.3.2 SGW Calculation**

*[20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

• at Startup or

<span id="page-43-1"></span>**7.5.3.3 Sequence Counter Validation**

FlexRay

**Note:** [\[SWS\\_FrTSyn\\_00102\]](#page-43-5) improves robustness against a scenario with a buggy master implementation or injection of invalid master messages (sequence counter increments greater than [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-87-0). In such a scenario any valid SYNC (or OFS) message would cause the Time Slave to leave the Timeout state (refer to [\[SWS\\_FrTSyn\\_00049\]](#page-43-4)) although the sequence counter is

<span id="page-44-2"></span>**[SWS\_FrTSyn\_00050]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8) shall be used to validate the [CRC](#page-8-2), if configured.

<span id="page-44-3"></span>**[SWS\_FrTSyn\_00054]** dThe DataID shall be calculated as DataID = DataIDList [SC], where DataIDList is given by configuration for each message Type.

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-44-4"></span>**[SWS\_FrTSyn\_00055]** dThe [CRC](#page-8-2) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of [FV](#page-8-9) referenced in

<span id="page-44-5"></span>**[SWS\_FrTSyn\_00137]**{DRAFT} dWhen the [FV](#page-8-9) is referenced (refer [FrTSynIcvVer](#page-93-0)[ificationFvIdRef](#page-93-0)) and the [FVL](#page-8-16) of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is greater than 0, the Time Slave shall call the StbM\_GetRxFreshness Api to obtain the [FV](#page-8-9) by using:

• the StbMFreshnessValueId from the reference [FrTSynIcvVerification-](#page-93-0)

• the StbMTruncatedFreshnessValue as received in the [FV](#page-8-9) field of the [SYNC](#page-8-14)[/](#page-8-15)

• the StbMTruncatedFreshnessValueLength as received in the [FVL](#page-8-16) field of

• the StbMFreshnessValueLength from the reference [FrTSynIcvVerifica-](#page-93-0)

• the StbMAuthVerifyAttempts as the number of failed verification attempts for

45 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

the current message ([ICV](#page-8-11) verification attempt counter).

not incremented correctly. An additional hysteresis avoids this.

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

of data elements of Time Synchronization messages.

<span id="page-44-0"></span>**7.5.3.4 CRC Validation**

<span id="page-44-1"></span>**7.5.3.5 ICV Verification**

each Time Domain.

[FvIdRef](#page-93-0),

[OFS](#page-8-15) message,

[tionFvIdRef](#page-93-0),

the [SYNC](#page-8-14)/[OFS](#page-8-15) message,

FlexRay

<span id="page-45-0"></span>**[SWS\_FrTSyn\_00138]**{DRAFT} dWhen the [FVL](#page-8-16) of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is equal to 0, the Time Slave shall not include the [FV](#page-8-9) in the [ICV](#page-8-11) verification.c*[\(RS\\_TS\\_-](#page-22-0)*

<span id="page-45-1"></span>**[SWS\_FrTSyn\_00139]**{DRAFT} dWhen the [FV](#page-8-9) is not referenced (refer [FrTSyn-](#page-93-0)[IcvVerificationFvIdRef](#page-93-0)) and the [FVL](#page-8-16) of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is greater than 0, the Time Slave shall stop the [ICV](#page-8-11) verification and consider the [ICV](#page-8-11)

<span id="page-45-2"></span>**[SWS\_FrTSyn\_00140]**{DRAFT} dIf StbM\_GetRxFreshness returns E\_OK, the Time

<span id="page-45-3"></span>**[SWS\_FrTSyn\_00141]**{DRAFT} dIf StbM\_GetRxFreshness returns E\_NOT\_OK, the current verification of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is considered to be failed, and

• increment the [ICV](#page-8-11) verification attempt counter for this [SYNC](#page-8-14)/[OFS](#page-8-15) message.

<span id="page-45-4"></span>**[SWS\_FrTSyn\_00142]**{DRAFT} dIf the [ICV](#page-8-11) verification attempt counter has reached

• call Det\_ReportRuntimeError with parameter ErrorId set to [FRTSYN\\_E\\_-](#page-51-5)

• call IdsM\_SetSecurityEventWithContextData with parameter EventId set to FRTSYN\_SEV\_ICV\_VERIFICATION\_FAILED (refer to

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of CSM job used for ICV

<span id="page-45-5"></span>**[SWS\_FrTSyn\_00143]**{DRAFT} dIf [FrTSynIcvVerificationBase](#page-92-1) for the Time Domain is configured to ICV\_MAC, the Time Slave shall call Csm\_MacVerify to verify

<span id="page-45-6"></span>**[SWS\_FrTSyn\_00144]**{DRAFT} dIf [FrTSynIcvVerificationBase](#page-92-1) for the Time Domain is configured to ICV\_SIGNATURE, the Time Slave shall call Csm\_SignatureVerify to verify the [ICV](#page-8-11) value, using as many bytes as specified in the [ICVL](#page-8-17).c

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

46 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

the [ICV](#page-8-11) value, using as many bytes as specified in the [ICVL](#page-8-17).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

• stop the [ICV](#page-8-11) verification and consider the [ICV](#page-8-11) verification as failed,

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

verification as failed.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[\[SWS\\_FrTSyn\\_00103\]](#page-50-2))

it does not require further calls to [CSM](#page-8-7)).

Slave shall use the [FV](#page-8-9) in [ICV](#page-8-11) verification.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

• retry calling StbM\_GetRxFreshness next Main Function,

[FrTSynIcvVerificationAttempts](#page-92-0), the Time Slave shall :

[FRESHNESSFAILURE](#page-51-5) (refer to [\[SWS\\_FrTSyn\\_91000\]](#page-51-4)),

*[20074\)](#page-22-0)*

FrTSyn shall:

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

*[\(RS\\_TS\\_20074\)](#page-22-0)*

verification.

FlexRay

The [CSM](#page-8-7) job used to generate the [ICV](#page-8-11) can be configured to synchronous or asyn-

<span id="page-46-0"></span>**[SWS\_FrTSyn\_00145]**{DRAFT} dIn [FrTSynIcvVerificationTimeout](#page-93-1) is set to 0,

<span id="page-46-1"></span>**[SWS\_FrTSyn\_00146]**{DRAFT} dIf Csm\_MacVerify or Csm\_SignatureVerify returns recoverable error code (e.g., CRYPTO\_E\_BUSY), the verification of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is considered to be failed and the [ICV](#page-8-11) verification attempt counter

the Time Slave shall not do [ICV](#page-8-11) verification timeout monitoring.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

• [FrTSynIcvVerificationTimeout](#page-93-1) is set to any value greater than 0,

• [FrTSynIcvVerificationTimeout](#page-93-1) is set to any value greater than 0,

• and the [FrTSyn\\_IcvVerificationIndication](#page-57-6) callback is called,

<span id="page-46-4"></span>**[SWS\_FrTSyn\_00149]**{DRAFT} dIf one of the following conditions is true:

• stop the [ICV](#page-8-11) verification and consider the [ICV](#page-8-11) verification as failed,

the Time Slave shall start the [FrTSynIcvVerificationTimeout](#page-93-1).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

the Time Slave shall stop the [FrTSynIcvVerificationTimeout](#page-93-1).c*[\(RS\\_TS\\_20074\)](#page-22-0)*

• the [ICV](#page-8-11) verification attempt counter has reached the configuration value [FrT-](#page-92-0)

• the verification of the [ICV](#page-8-11) ([FrTSyn\\_IcvVerificationIndication](#page-57-6) or Csm\_- MacVerify /Csm\_SignatureVerify when synchronous behavior is used) has returned a non-recoverable error such as returning E\_NOT\_OK, or KEY\_FAILURE,

• [FrTSynIcvVerificationTimeout](#page-93-1) expires before the notification of the [FrT-](#page-57-6)

• call IdsM\_SetSecurityEventWithContextData with parameter EventId set to FRTSYN\_SEV\_ICV\_VERIFICATION\_FAILED (refer to

47 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

• and Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK,

for this PDU shall be incremented.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

<span id="page-46-2"></span>**[SWS\_FrTSyn\_00147]**{DRAFT} dIf:

<span id="page-46-3"></span>**[SWS\_FrTSyn\_00148]**{DRAFT} dIf:

the Time Slave shall :

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

[\[SWS\\_FrTSyn\\_00103\]](#page-50-2) )

[SynIcvVerificationAttempts](#page-92-0),

• the [ICVL](#page-8-17) is 0 in the received [SYNC](#page-8-14)/[OFS](#page-8-15) message,

[Syn\\_IcvVerificationIndication](#page-57-6) callback

chronous behavior.

FlexRay

<span id="page-47-9"></span>**[SWS\_FrTSyn\_00056]** dFor each received Time Synchronization message the [FrT-](#page-8-1)

2. [SC](#page-8-12) value is within the accepted range (refer to [\[SWS\\_FrTSyn\\_00048\]](#page-43-3) and

5. SyncTimeNSec (SYNC message) or OfsTimeNSec (OFS message) matches

6. [CRC](#page-8-2) (including DataID) matches depending on the [FrTSynRxCrcValidated](#page-88-0)

7. [ICV](#page-8-11) verification is successful, depending on the [FrTSynRxIcvVerification-](#page-88-5)

<span id="page-47-7"></span>**[SWS\_FrTSyn\_00057]** dIf the validation of received Time Synchronization message is successful (refer to [\[SWS\\_FrTSyn\\_00056\]](#page-47-9)), the [FrTSyn](#page-8-1) shall disassemble the message and forward the global time via StbM\_BusSetGlobalTime to StbM.c*[\(RS\\_TS\\_-](#page-18-1)*

<span id="page-47-8"></span>**[SWS\_FrTSyn\_00150]**{DRAFT} dIf the validation of the received Time Synchronization message has failed(refer to [\[SWS\\_FrTSyn\\_00056\]](#page-47-9)), the [FrTSyn](#page-8-1) shall discard the

<span id="page-47-4"></span>**[SWS\_FrTSyn\_00092]** dOn an invocation of StbM\_BusSetGlobalTime the member pathDelay of the measureDataPtr structure shall be set to 0.c*[\(RS\\_TS\\_00034\)](#page-16-0)*

<span id="page-47-5"></span>**[SWS\_FrTSyn\_00096]** dThe [FrTSyn](#page-8-1) shall support Time Validation, if [FrTSyn-](#page-66-0)

48 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

1. Type matches depending on the [FrTSynRxCrcValidated](#page-88-0) parameter

[Syn](#page-8-1) shall validate the message as follows (all conditions must match):

3. D matches to the defined Time Domain range for each Type

the defined range of StbM\_TimeStampType.nanoseconds.

4. D matches to one of the configured Time Domains

message.c*[\(RS\\_TS\\_20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

[TimeValidationSupport](#page-66-0) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-16-0)*

<span id="page-47-0"></span>**7.5.3.6 Message Disassembling**

[\[SWS\\_FrTSyn\\_00049\]](#page-43-4))

parameter.

[Type](#page-88-5) parameter.

<span id="page-47-1"></span>**7.6 Time Recording**

<span id="page-47-3"></span>**7.6.2 Time Validation**

<span id="page-47-6"></span>**[SWS\_FrTSyn\_00097]** d

If

c*[\(RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

*[20042,](#page-18-1) [RS\\_TS\\_20043,](#page-19-0) [RS\\_TS\\_20044\)](#page-20-0)*

<span id="page-47-2"></span>**7.6.1 Global Time Measurement Support**

FlexRay

• [FrTSynTimeValidationSupport](#page-66-0) is enabled and

c*[\(RS\\_TS\\_00034\)](#page-16-0)*

SYNC message.

*[\(RS\\_TS\\_00034\)](#page-16-0)*

Struct members

cle

[Syn](#page-8-1) shall pass following values

If

<span id="page-48-0"></span>**[SWS\_FrTSyn\_00098]** d

• [FrTSynEnableTimeValidation](#page-70-1) for the Time Domain is enabled

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-8-1) shall call StbM\_FrSetSlaveTimingData upon successful reception of a

StbM\_FrSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-9-7)), which is required by StbM\_FrSetSlaveTimingData.

<span id="page-48-1"></span>**[SWS\_FrTSyn\_00099]** dUpon invocation of StbM\_FrSetSlaveTimingData [FrT-](#page-8-1)

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks and [FCNT](#page-8-18) as read upon reception

• the Sync ingress timestamp T1VLT as retrieved in step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-42-2))

• T0 as received in the SYNC message (refer to step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-42-2)),

**Note:** MacrotickDuration is calculated as CycleLength / MacroticksPerCy-

49 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

received (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-71-0))

of the SYNC message (refer to step 2 in [\[SWS\\_FrTSyn\\_00046\]](#page-42-2)),

[FrTSyn](#page-8-1) shall do time recording for Time Validation for that Time Domain.

[\[SWS\\_FrTSyn\\_00096\]](#page-47-5) and [\[SWS\\_FrTSyn\\_00097\]](#page-47-6)) and

• [FrTSyn](#page-8-1) is configured as Time Slave for that Time Domain,

Refer to figure [9.2](#page-62-1) for the overall sequence of API calls for a Time Slave.

• the Sequence Counter as received in the SYNC message,

• measureDataPtr→referenceLocalTimestamp and

• measureDataPtr→referenceGlobalTimestamp

• CycleLength and MacrotickDuration

by the parameter measureDataPtr.

shall be passed as 0.c*[\(RS\\_TS\\_00034\)](#page-16-0)*

FlexRay

**Note:** The [FrTSyn](#page-8-1) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the StbM StbM\_FrSetSlaveTimingData internally (refer to [SWS\_StbM\_00471] in [\[5\]](#page-9-7)).

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-8-1) shall call StbM\_FrSetMasterTimingData upon successful transmission of

<span id="page-49-3"></span>**[SWS\_FrTSyn\_00101]** dUpon invocation of StbM\_FrSetMasterTimingData [FrT-](#page-8-1)

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks read upon construction of the Sync

**Note:** Refer to figure [9.1](#page-61-2) for the overall sequence of API calls for a Time Master.

sent (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-71-0))

• the reference timestamp T1VLT (refer to step 2 In [\[SWS\\_FrTSyn\\_00028\]](#page-35-4)),

• T0 as sent in the SYNC message (refer to step 3 In [\[SWS\\_FrTSyn\\_00028\]](#page-35-4)),

<span id="page-49-1"></span>**[SWS\_FrTSyn\_00105]**{DRAFT} dIf security event reporting has been enabled for the FrTSyn module ( [FrTSynEnableSecurityEventReporting](#page-65-1) = true) the respective security events shall be reported to the IdsM [\[8\]](#page-9-10) via the interfaces defined in

The following table lists the security events which are standardized for the FrTSyn

50 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[\[SWS\\_FrTSyn\\_00096\]](#page-47-5) and [\[SWS\\_FrTSyn\\_00097\]](#page-47-6)) and

• the Sequence Counter as sent in the SYNC message

message (refer to step 2 in [\[SWS\\_FrTSyn\\_00028\]](#page-35-4)),

• cycleLength and macrotickDuration

by the parameter measureDataPtr.c*[\(RS\\_TS\\_00034\)](#page-16-0)*

• [FrTSyn](#page-8-1) is configured as Time Master for that Time Domain,

<span id="page-49-2"></span>**[SWS\_FrTSyn\_00100]** d

a SYNC message.c*[\(RS\\_TS\\_00034\)](#page-16-0)*

[Syn](#page-8-1) shall pass the following data

<span id="page-49-0"></span>**7.7 Security Events**

BSWGeneral [\[3\]](#page-9-5).c*[\(RS\\_Ids\\_00810\)](#page-14-3)*

together with their trigger conditions.

If

FlexRay

<span id="page-50-2"></span>**[SWS\_FrTSyn\_00103] Security events for FrTSyn** d

*Security Event Context Data*

c*[\(RS\\_Ids\\_00810\)](#page-14-3)*

security events:

c*[\(RS\\_Ids\\_00810\)](#page-14-3)*

BSW modules.

<span id="page-50-0"></span>**7.8 Error Classification**

the respective subsections below.

<span id="page-50-1"></span>**7.8.1 Development Errors**

<span id="page-50-4"></span>**[SWS\_FrTSyn\_00059]** d

<span id="page-50-5"></span>c*[\(SRS\\_BSW\\_00385\)](#page-23-1)*

**Syn** d

*Name Description ID* FRTSYN\_SEV\_ICV\_GENERATION\_FAILED ICV generation for a Sync message failed 70 FRTSYN\_SEV\_ICV\_VERIFICATION\_FAILED ICV verification of a received Sync message failed 71 FRTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE Failed to get freshness value from FvM 72

The following table describes the context data which shall be reported for the respective

<span id="page-50-3"></span>**[SWS\_FrTSyn\_00104]**{DRAFT} **Context data of respective Security events of FrT**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-9-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-50-8"></span><span id="page-50-7"></span><span id="page-50-6"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU. FRTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state FRTSYN\_E\_UNINIT 0x20 A pointer is invalid FRTSYN\_E\_NULL\_POINTER 0x21 FrTSyn initialization failed FRTSYN\_E\_INIT\_FAILED 0x22 API called with invalid parameter FRTSYN\_E\_PARAM 0x23 Invalid Controller index FRTSYN\_E\_INV\_CTRL\_IDX 0x24

51 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FRTSYN\_SEV\_ICV\_GENERATION\_FAILED Context Data (1 byte) - GlobalTimeDomainId FRTSYN\_SEV\_ICV\_VERIFICATION\_FAILED Context Data (1 byte) - GlobalTimeDomainId FRTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE Context Data (1 byte) - GlobalTimeDomainId FlexRay

*Type of error Related error code Error value* No FV available from the FVM FRTSYN\_E\_FRESHNESSFAILURE 0x01

52 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-51-0"></span>**7.8.2 Runtime Errors**

<span id="page-51-4"></span>**[SWS\_FrTSyn\_91000]** d

c*[\(SRS\\_BSW\\_00385\)](#page-23-1)*

<span id="page-51-1"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-51-2"></span>**7.8.4 Production Errors**

There are no production errors.

<span id="page-51-3"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

<span id="page-51-5"></span>FlexRay

<span id="page-52-0"></span>**8 API specification**

In this section all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_ResultType

Rte\_Csm\_Type.h Crypto\_OperationModeType

StbM.h StbM\_VirtualLocalTimeType

<span id="page-52-7"></span>5

53 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_FrTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_FrTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType

Std Std\_Types.h Std\_ReturnType

*Type* –

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-52-2"></span>**8.1.1 Imported types**

<span id="page-52-5"></span>**[SWS\_FrTSyn\_00060]** d

<span id="page-52-1"></span>**8.1 API**

ComStack\_Types

Csm

StbM

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

<span id="page-52-3"></span>**8.1.2 Type definitions**

<span id="page-52-6"></span>**[SWS\_FrTSyn\_00061]** d

*Kind* Structure

<span id="page-52-4"></span>**8.1.2.1 FrTSyn\_ConfigType**

*Name* FrTSyn\_ConfigType

*Elements* implementation specific

FlexRay

4

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-53-8"></span><span id="page-53-7"></span><span id="page-53-6"></span>FRTSYN\_TX\_ON – Transmission Enabled

*Description* This is the base type for the configuration of the Time Synchronization over FlexRay.

*Range* FRTSYN\_TX\_OFF – Transmission Disabled

<span id="page-53-5"></span>[const FrTSyn\\_ConfigType\\*](#page-52-7) configPtr

54 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over FlexRay.

*Description* Handles the enabling and disabling of the transmission mode

*Comment* –

Synchronization over FlexRay.

<span id="page-53-0"></span>**8.1.2.2 FrTSyn\_TransmissionModeType**

*Name* FrTSyn\_TransmissionModeType

*Available via* FrTSyn.h

<span id="page-53-3"></span>**[SWS\_FrTSyn\_00062]** d

*Kind* Enumeration

*Available via* FrTSyn.h

<span id="page-53-1"></span>**8.1.3 Function definitions**

<span id="page-53-2"></span>**8.1.3.1 FrTSyn\_Init**

<span id="page-53-4"></span>**[SWS\_FrTSyn\_00063]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

See section [7.2.1](#page-24-3) for details.

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

*Service Name* FrTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrTSyn\_Init (

)

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

FlexRay

<span id="page-54-0"></span>**8.1.3.2 FrTSyn\_GetVersionInfo**

*Service Name* FrTSyn\_GetVersionInfo

*Syntax* void FrTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

)

<span id="page-54-1"></span>**8.1.3.3 FrTSyn\_SetTransmissionMode**

*Service Name* FrTSyn\_SetTransmissionMode

)

*Syntax* void FrTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the FlexRay channel

*Description* This API is used to turn on and off the TX capabilities of the FrTSyn.

to TRUE) and if function call has failed because of the following reasons:

• Invalid CtrlIdx [\(FRTSYN\\_E\\_INV\\_CTRL\\_IDX\)](#page-50-5)

• Invalid Mode [\(FRTSYN\\_E\\_PARAM\)](#page-50-6)

c*[\(SRS\\_BSW\\_00323,](#page-23-0) [SRS\\_BSW\\_00337\)](#page-23-2)*

<span id="page-54-6"></span>Std\_VersionInfoType\* versioninfo

<span id="page-54-2"></span>[FrTSyn\\_TransmissionModeType](#page-53-8) Mode

<span id="page-54-7"></span>Mode FRTSYN\_TX\_OFF FRTSYN\_TX\_ON

<span id="page-54-5"></span>**[SWS\_FrTSyn\_00095]** dThe function [FrTSyn\\_SetTransmissionMode](#page-54-2) shall inform the [Det](#page-8-6), if development error detection is enabled ([FrTSynDevErrorDetect](#page-65-2) is set

55 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-54-3"></span>**[SWS\_FrTSyn\_00064]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-54-4"></span>**[SWS\_FrTSyn\_00065]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

*Available via* FrTSyn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant FlexRay

<span id="page-55-0"></span>**8.1.4 Call-back notifications**

<span id="page-55-1"></span>**8.1.4.1 FrTSyn\_RxIndication**

*Service Name* FrTSyn\_RxIndication

*Syntax* void FrTSyn\_RxIndication (

)

<span id="page-55-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

TRUE) and if function call has failed because of the following reasons:

• Invalid [RxPduId](#page-55-5) [\(FRTSYN\\_E\\_INVALID\\_PDUID\)](#page-50-7)

**Note:** The callback function [FrTSyn\\_RxIndication](#page-55-4) called by the [FrIf](#page-8-4) module and implemented by the [FrTSyn](#page-8-1) module. It is called in case of a receive indication event

<span id="page-55-3"></span>**[SWS\_FrTSyn\_00067]** dThe callback function [FrTSyn\\_RxIndication](#page-55-4) shall inform the [Det](#page-8-6), if development error detection is enabled [FrTSynDevErrorDetect](#page-65-2) is set to

• [PduInfoPtr](#page-55-6) or SduDataPtr equals NULL\_PTR [\(FRTSYN\\_E\\_NULL\\_](#page-50-8)

56 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-55-6"></span><span id="page-55-5"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-55-2"></span>**[SWS\_FrTSyn\_00066]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

of the [FR](#page-8-13) Driver.

[POINTER\)](#page-50-8)

c*[\(SRS\\_BSW\\_00323,](#page-23-0) [SRS\\_BSW\\_00337\)](#page-23-2)*

• The [FrTSyn](#page-8-1) module is initialized correctly.

Caveats of [FrTSyn\\_RxIndication](#page-55-4)

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

FlexRay

<span id="page-56-5"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-56-0"></span>**8.1.4.2 FrTSyn\_TriggerTransmit**

*Service Name* FrTSyn\_TriggerTransmit

<span id="page-56-4"></span><span id="page-56-3"></span>)

*Syntax* Std\_ReturnType FrTSyn\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**Note:** The function [FrTSyn\\_TriggerTransmit](#page-56-3) might be called by the [FrT-](#page-8-1)

<span id="page-56-2"></span>**[SWS\_FrTSyn\_00070]** dThe callback function [FrTSyn\\_TriggerTransmit](#page-56-3) shall inform the [Det](#page-8-6), if development error detection is enabled [FrTSynDevErrorDetect](#page-65-2) is

• [PduInfoPtr](#page-56-5) or SduDataPtr equals NULL\_PTR [\(FRTSYN\\_E\\_NULL\\_](#page-50-8)

57 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

set to TRUE) and if function call has failed because of the following reasons:

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-56-1"></span>**[SWS\_FrTSyn\_00069]** d

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrTSyn.h

[Syn](#page-8-1) module's environment in an interrupt context.

c*[\(SRS\\_BSW\\_00323,](#page-23-0) [SRS\\_BSW\\_00337\)](#page-23-2)*

• Invalid [TxPduId](#page-56-4) [\(FRTSYN\\_E\\_INVALID\\_PDUID\)](#page-50-7)

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

[POINTER\)](#page-50-8)

*Sync/Async* Synchronous

FlexRay

<span id="page-57-0"></span>**8.1.4.3 FrTSyn\_IcvGenerationIndication**

)

*Service Name* FrTSyn\_IcvGenerationIndication (draft)

*Syntax* void FrTSyn\_IcvGenerationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

• jobId is invalid [\(FRTSYN\\_E\\_PARAM\)](#page-50-6)

c*[\(SRS\\_BSW\\_00323,](#page-23-0) [SRS\\_BSW\\_00337\)](#page-23-2)*

<span id="page-57-1"></span>**8.1.4.4 FrTSyn\_IcvVerificationIndication**

*Service Name* FrTSyn\_IcvVerificationIndication (draft)

)

*Syntax* void FrTSyn\_IcvVerificationIndication ( uint32 jobId,

<span id="page-57-6"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

result Contains the result of the cryptographic operation.

5

58 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-57-3"></span>**[SWS\_FrTSyn\_91002]**{DRAFT} d

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-57-5"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the FrTSyn gets an indication and the result of ICV generation.

<span id="page-57-4"></span>**[SWS\_FrTSyn\_00151]**{DRAFT} dThe function [FrTSyn\\_IcvGenerationIndica](#page-57-5)[tion](#page-57-5) shall inform the [Det](#page-8-6), if development error detection is enabled ([FrTSynDevEr](#page-65-2)[rorDetect](#page-65-2) is set to TRUE) and if the function call has failed because of the following

result Contains the result of the cryptographic operation.

<span id="page-57-2"></span>**[SWS\_FrTSyn\_91001]**{DRAFT} d

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

reasons:

*Sync/Async* Synchronous *Reentrancy* Reentrant

FlexRay

4

<span id="page-58-5"></span>**[SWS\_FrTSyn\_00152]**{DRAFT} dThe function [FrTSyn\\_IcvVerificationIndi](#page-57-6)[cation](#page-57-6) shall inform the [Det](#page-8-6), if development error detection is enabled ([FrTSyn-](#page-65-2)[DevErrorDetect](#page-65-2) is set to TRUE) and if the function call has failed because of the

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

<span id="page-58-4"></span>**[SWS\_FrTSyn\_00072]** dThe frequency of invocations of [FrTSyn\\_MainFunction](#page-58-6) is determined by the configuration parameter [FrTSynMainFunctionPeriod](#page-66-1).

59 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*Description* By this API service the FrTSyn gets an indication and the result of ICV verification.

**Tags:** atp.Status=draft

• jobId is invalid [\(FRTSYN\\_E\\_PARAM\)](#page-50-6)

c*[\(SRS\\_BSW\\_00323,](#page-23-0) [SRS\\_BSW\\_00337\)](#page-23-2)*

*Return value* None

*Available via* FrTSyn.h

<span id="page-58-0"></span>**8.1.5 Scheduled functions**

<span id="page-58-1"></span>**8.1.5.1 FrTSyn\_MainFunction**

<span id="page-58-6"></span>*Service Name* FrTSyn\_MainFunction

*Available via* FrTSyn\_SchM.h

<span id="page-58-2"></span>**8.1.6 Expected Interfaces**

*Syntax* void FrTSyn\_MainFunction ( void )

*Description* Main function for cyclic call / resp. Timesync message transmission

In this section, all interfaces required by other modules are listed.

<span id="page-58-3"></span>**[SWS\_FrTSyn\_00071]** d

*Service ID [hex]* 0x04

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

c*[\(RS\\_TS\\_20074\)](#page-22-0)*

following reasons:

reentrant.

FlexRay

configuration parameter "GdCycle" in nanoseconds for the FlexRay controller with index FrIf\_CtrlIdx.

Important Note: FrIf\_GetGlobalTime may be called

GlobalTime().

Time Base.

within an exclusive area.

Polynomial 0x2F on Crc\_Length

generated with the given data.

location pointed by the result pointer.

is generated with the given data.

the Rx Time Tuple to the StbM.

to by the MAC pointer.

IdsM.h This API is the application interface to report

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

been configured then this callout shall be called.

security events with context data to the IdsM.

This section defines all interfaces that are required to fulfill a mandatory functionality of

FrIf\_GetCycleLength FrIf.h This API returns the configured time of the

FrIf\_GetGlobalTime FrIf.h Wraps the FlexRay Driver API function Fr\_Get

FrIf\_GetMacroticksPerCycle FrIf.h Retrieves the amount of Macroticks per Cycle

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

5

60 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Det\_ReportError Det.h Service to report development errors.

FrIf\_Transmit FrIf.h Requests transmission of a PDU.

*API Function Header File Description*

FrIf\_GetState FrIf.h Get current FrIf state.

*API Function Header File Description*

<span id="page-59-0"></span>**8.1.6.1 Mandatory Interfaces**

<span id="page-59-2"></span>**[SWS\_FrTSyn\_00074]** d

the module.

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

the module.

<span id="page-59-1"></span>**8.1.6.2 Optional Interfaces**

<span id="page-59-3"></span>**[SWS\_FrTSyn\_00075]** d

IdsM\_SetSecurityEventWithContext

Data

FlexRay

Time Master to the StbM. **Tags:** atp.Status=draft

specific details to the StbM. **Tags:** atp.Status=draft

return of the function call).

Offset Time and User Data.

current freshness value. **Tags:** atp.Status=draft

array, in big endian format. **Tags:** atp.Status=draft

been initiated for transmission.

**Tags:** atp.Status=draft

StbM.h This interface is used by the StbM to obtain the

the secured PDU. **Tags:** atp.Status=draft

Global Time Base) in standard format.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

4

StbM\_FrSetMasterTimingData (draft) StbM\_FrTSyn.h Provides Flexray Timesyn module specific data for a

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

StbM\_GetRxFreshness (draft) StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness (draft) StbM.h This API returns the freshness value from the Most

StbM\_SPduTxConfirmation (draft) StbM.h This interface is used by the StbM to indicate that

61 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

StbM\_FrSetSlaveTimingData (draft) StbM\_FrTSyn.h Allows the FrTSyn Module to forward Flexray

*API Function Header File Description*

StbM\_GetTxFreshnessTruncData

c*[\(RS\\_TS\\_20043\)](#page-19-0)*

(draft)

FlexRay

<span id="page-61-0"></span>**9 Sequence diagrams**

Std\_ReturnType FrIf\_GetState:: FrIf\_GetState(uint8, FrIf\_StateType\*\*)

«module» FrIf

> -- -

 - -

PduInfoType\*)

FrIf\_Transmit(SYNC)

-

 -

FrIf\_GetGlobalTime(Std\_ReturnType,

uint8, uint8\*\*, uint16\*\*)

 -\$%(

FrTSyn\_TriggerTransmit(Std\_ReturnType, PduIdType,

-

&
#' -

 - 

> -\$%

!"# 

<span id="page-61-1"></span>**9.1 FlexRay Time Synchronization (Time Master)**

opt

[Time Validation enabled]

<span id="page-61-2"></span>**Figure 9.1: FlexRay Time Synchronization (Time Master)**

62 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

StbM\_FrSetMasterTimingData (timeBaseId, &measurementData)

measurementData= {sequenceCounter, T0vlt,

FrTSyn\_MainFunction()

T0, TSync}

T1vlt = \*localTimePtr

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

currentMacroticks)

T0 = Tsync + (T1vlt - T0vlt) + (64 - currentCycle) \* CycleLength - ((CycleLength / MacroticksPerCycle) \*

SyncTimeSec = second portion of T0; SyncTimeNSec = nanosecond portion of T0

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

Tsync = timeTuple->globalTime, T0vlt = timeTuplePtr->localTime

FrTSyn\_MainFunction()

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

«module» FrTSyn

FlexRay

«module» StbM

T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

MacroticksPerCycle) \* currentMacroticks)

T1 = T1 – (CycleLength \* 64) [currentCycle >= FCNT]:

const StbM\_MeasurementType\*)

StbM\_FrSetSlaveTimingData (timeBaseId, &measurementData)

timeTuplePtr->globalTime = T1; timeTuplePtr->localTime = T1vlt StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeTupleType\*, const StbM\_UserDataType\*,

> measurementData={sequenceCounter, T1vlt, T0, currentCycle, CurrentMacroticks, FCNT, cycleLength, macrotickDuration,0,0}

[FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_GetCurrentVirtualLocalTime (StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

T1vlt =\*localTimePtr

<span id="page-62-0"></span>**9.2 FlexRay Time Synchronization (Time Slave)**

opt

<span id="page-62-1"></span>

- -

 - -

> -

-

 --

-

 ! " - #-\$

%

()

-

-

-

uint8, FrIf\_StateType\*\*)

" -#-

-

-

FrIf\_GetGlobalTime(Std\_ReturnType, uint8, uint8\*\*, uint16\*\*)

FrTSyn\_RxIndication(SYNC)

-

&'\*

FrTSyn\_MainFunction() FrIf\_GetState(Std\_ReturnType,

&'

[Time Validation enabled]

**Figure 9.2: FlexRay Time Synchronization (Time Slave)**

63 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

«module» FrTSyn

T0

«module» FrIf

FlexRay

AUTOSAR CP R22-11

«module» StbM

«module» :Csm

«module» StbM(TimeMaster): StbM

Generate ICV for SYNC message()

FrTSyn\_IcvGenerationIndication()

Add ICV to SYNC message()

FrTSyn\_MainFunction()

StbM\_SPduTxConfirmation()

StbM\_GetCurrentTime()

StbM\_GetTxFreshnessTruncData()

ConstructSYNC()

FrTSyn\_MainFunction()

<span id="page-63-0"></span>**9.3 FlexRay Secure Time Synchronization Sequence**

«module» FrTSyn(TimeSlave): FrTSyn

«module» FrTSync(TimeMaster): FrTSyn

FrTSyn\_RxIndication()

FrTSyn\_MainFunction()

**Figure 9.3: FlexRay Secure Time Synchronization Sequence**

64 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Send SYNC message()

«module» StbM(TimeSlave): StbM

FrTSyn\_IcvVerificationIndication()

StbM\_BusSetGlobalTime()

Verify ICV from SYNC message()

StbM\_GetRxFreshness()

<<SWS/CDD>> FVM

«module» :Csm

FlexRay

AUTOSAR CP R22-11

<<SWC/CDD>> FVM

<span id="page-64-0"></span>**10 Configuration specification**

chronization over FlexRay.

BSW General [\[3\]](#page-9-5).

<span id="page-64-3"></span>**10.2.1 Variants**

<span id="page-64-4"></span>**10.2.2 FrTSyn**

[7](#page-24-0) and [8.](#page-52-0)

<span id="page-64-1"></span>**10.1 How to read this chapter**

<span id="page-64-2"></span>**10.2 Containers and configuration parameters**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-64-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-64-2) specifies the structure (containers) and the parameters of the Time Syn-

Section [10.4](#page-95-1) specifies published information of the Time Synchronization over FlexRay.

For details, refer to the chapter 10.1 "Introduction to configuration specification" in SWS

The following sections summarize all configuration parameters of the Time Synchronization over FlexRay. The detailed meaning of the parameters is described in chapters

<span id="page-64-5"></span>**[SWS\_FrTSyn\_00077]** dThe Time Synchronization over FlexRay shall support the

The module supports different post-build variants (previously known as post-build se-

configuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20046\)](#page-20-2)*

**Description** This represents the specific configuration variant for the TSyn on Flexray.

65 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

lectable configuration sets), but not post-build loadable configuration.

**SWS Item [ECUC\_FrTSyn\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-64-6"></span>**Module Name** FrTSyn

**Post-Build Variant Support** true

intend to leave section [10.1](#page-64-1) in the specification to guarantee comprehension.

FlexRay

Flexray-specific Synchronized Time-base Manager

The FrTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the FrTSyn exists it is assumed that at least one global time

**Included Containers**

<span id="page-65-0"></span>**10.2.3 FrTSynGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-65-3)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00003]**

**SWS Item [ECUC\_FrTSyn\_00002] Parameter Name** FrTSynDevErrorDetect **Parent Container** [FrTSynGeneral](#page-65-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTSyn\_00044]**

**Type** EcucBooleanParamDef

**Parameter Name** FrTSynEnableSecurityEventReporting

**Container Name** FrTSynGeneral **Parent Container** [FrTSyn](#page-64-6)

**Container Name Multiplicity Scope / Dependency**

[FrTSynGeneral](#page-65-3) 1 This container holds the general parameters of the

[FrTSynGlobalTimeDomain](#page-70-2) 1..\* This represents the existence of a global time domain on Flexray.

**Description** This container holds the general parameters of the Flexray-specific Synchronized

<span id="page-65-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

5

66 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-65-1"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-65-3"></span>Time-base Manager

**Description** Switches the development error detection and notification on or off.

domains and sub-domains.

domain exists.

FlexRay

<span id="page-66-1"></span>4

**Pre-compile time** X All Variants

**Post-build time** –

**Description** Schedule period of the main function FrTSyn\_MainFunction. Unit: [s].

**Link time** –

**Post-build time** –

<span id="page-66-0"></span>• true: Time Validation is enabled. • false:Time Validation is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

67 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Description** Activate/Deactivate the version information API (FrTSyn\_GetVersionInfo). True: version

**Pre-compile time** X All Variants

information API activated False: version information API deactivated.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-65-3)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-65-3)

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00040] Parameter Name** FrTSynTimeValidationSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTSyn\_00019] Parameter Name** FrTSynVersionInfoApi **Parent Container** [FrTSynGeneral](#page-65-3)

**Type** EcucBooleanParamDef

**Description** Switches support for Time Validation on or off.

**SWS Item [ECUC\_FrTSyn\_00016] Parameter Name** FrTSynMainFunctionPeriod FlexRay

the security events that the FrTSyn module shall report to the Ids M in case the coresponding security related event occurs (and if FrTSynEnableSecurityEventReporting is set to true). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[FrTSynSecurityEventRefs](#page-69-1) 0..1 Container for the references to IdsMEvent elements representing

68 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

FrTSynDevErrorDetect: EcucBooleanParamDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FrTSynMainFunctionPeriod: EcucFloatParamDef

FrTSynVersionInfoApi: EcucBooleanParamDef

FrTSynTimeValidationSupport: EcucBooleanParamDef

FrTSynEnableSecurityEventReporting: EcucBooleanParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.1: FrTSynGeneral**

69 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FRTSYN\_SEV\_ICV\_GENERATION\_FAILED: EcucReferenceDef

requiresSymbolicNameValue = true

FRTSYN\_SEV\_ICV\_VERIFICATION\_FAILED: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

FRTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

+reference

+reference

+reference

min = 0

+parameter

+container

+parameter

+parameter

+parameter

+parameter

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

FrTSynSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

AUTOSAR CP R22-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

+destination

<span id="page-69-0"></span>**10.2.4 FrTSynSecurityEventRefs**

**Parent Container** [FrTSynGeneral](#page-65-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00045]**

**Parent Container** [FrTSynSecurityEventRefs](#page-69-1)

**Parameter Name** FRTSYN\_SEV\_ICV\_GENERATION\_FAILED

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

ID

**Type** Symbolic name reference to IdsMEvent

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_FrTSyn\_00063] Container Name** FrTSynSecurityEventRefs

**SWS Item [ECUC\_FrTSyn\_00047]**

**Parent Container** [FrTSynSecurityEventRefs](#page-69-1)

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

**Description** FV not available from FVM. Context data provides the respective domain ID.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** ICV generation for SYNC message failed. Context data provides the respective domain

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

70 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name** FRTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

<span id="page-69-1"></span>that the FrTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if FrTSynEnableSecurityEventReporting is set to true). The standardized security events in this container can be extended by vendor-specific

FlexRay

4

**Description** ICV verification for SYNC message failed. Context data provides the respective domain

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the existence of a global time domain on Flexray. The FrTSyn module

hierarchy of domains and sub-domains.

**Description** Enables/disables time recording for Time Validation for a specific Time Domain.

**Link time** –

5

71 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-70-2"></span>can administrate several global time domains at the same time that in itself form a

<span id="page-70-1"></span>If the FrTSyn exists it is assumed that at least one global time domain exists.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-70-0"></span>**10.2.5 FrTSynGlobalTimeDomain**

**Parent Container** [FrTSyn](#page-64-6)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00004] Container Name** FrTSynGlobalTimeDomain

**SWS Item [ECUC\_FrTSyn\_00041] Parameter Name** FrTSynEnableTimeValidation **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_FrTSyn\_00046]**

**Parent Container** [FrTSynSecurityEventRefs](#page-69-1)

**Parameter Name** FRTSYN\_SEV\_ICV\_VERIFICATION\_FAILED

**Tags:** atp.Status=draft

ID.

**Type** Symbolic name reference to IdsMEvent

FlexRay

dependency: Only valid if FrTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the referenced Time Base in the StbM.

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-71-0"></span>**Post-build time** –

**Description** This represents the numerical identifier of the network on system level scope where this Global Time has been communicated on.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

5

72 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Description** Mandatory reference to the required synchronized time-base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Value Configuration Class Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00018]**

**Parameter Name** FrTSynSynchronizedTimeBaseRef **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2)

**SWS Item [ECUC\_FrTSyn\_00042]**

**Parent Container** [FrTSynGlobalTimeDomain](#page-70-2)

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeNetworkSegmentId

**SWS Item [ECUC\_FrTSyn\_00005] Parameter Name** FrTSynGlobalTimeDomainId **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

FlexRay

is required to have exactly one global time master. This master

may or may not exist on the configured ECU.

data elements due to CRC calculation and message

data elements due to CRC calculation and message

4

[FrTSynGlobalTimeMaster](#page-78-1) 0..1 Configuration of the global time master. Each global time domain

[FrTSynGlobalTimeOfsDataIDList](#page-76-1) 0..1 The DataIDList for OFS messages ensures the identification of

73 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[FrTSynGlobalTimeSlave](#page-86-1) 0..1 This represents the time slave for the enclosing global time domain. [FrTSynGlobalTimeSyncDataIDList](#page-73-1) 0..1 The DataIDList for SYNC messages ensures the identification of

authentication process.

authentication process.

**Post-build time** –

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

FlexRay

FrTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynGlobalTimeDomainId: EcucIntegerParamDef

EcucParamConfContainerDef

FrTSynGlobalTimeSlave: EcucParamConfContainerDef

FrTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

**Figure 10.2: FrTSynGlobalTimeDomain**

<span id="page-73-1"></span>5

74 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeOfsDataIDList: upperMultiplicity = 1

upperMultiplicity = 1 FrTSynGlobalTimeMaster:

+subContainer

+destination

+subContainer

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

+subContainer

+subContainer

+parameter

<span id="page-73-0"></span>**10.2.6 FrTSynGlobalTimeSyncDataIDList**

**SWS Item [ECUC\_FrTSyn\_00023]**

**Container Name** FrTSynGlobalTimeSyncDataIDList **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2)

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

FlexRay

AUTOSAR CP R22-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

EcucParamConfContainerDef

FrTSynEnableTimeValidation: EcucBooleanParamDef

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

4 **Description** The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication process.

**Link time** –

**Post-build time** –

**Container Name Multiplicity Scope / Dependency**

FrTSyn: EcucModuleDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 0 upperMultiplicity = 1 **Pre-compile time** X All Variants

16 Element of the DataIDList for SYNC messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

FrTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.3: FrTSynGlobalTimeSyncDataIDList**

75 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[FrTSynGlobalTimeSyncDataIDList](#page-75-1)

**Configuration Parameters**

**Included Containers**

[Element](#page-75-1)

FlexRay

<span id="page-75-0"></span>**10.2.7 FrTSynGlobalTimeSyncDataIDListElement**

**Container Name** FrTSynGlobalTimeSyncDataIDListElement

**Parameter Name** FrTSynGlobalTimeSyncDataIDListIndex **Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-75-1)

**Description** Element of the DataIDList for SYNC messages ensures the identification of data

**Description** Index of the DataIDList for SYNC messages ensures the identification of data elements

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for SYNC messages ensures the identification of data elements

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

76 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

elements due to CRC calculation and message authentication process.

**Parent Container** [FrTSynGlobalTimeSyncDataIDList](#page-73-1)

**SWS Item [ECUC\_FrTSyn\_00025]**

**SWS Item [ECUC\_FrTSyn\_00026]**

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

**SWS Item [ECUC\_FrTSyn\_00027]**

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeSyncDataIDListValue **Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-75-1) <span id="page-75-1"></span>FlexRay

<span id="page-76-0"></span>**10.2.8 FrTSynGlobalTimeOfsDataIDList**

**SWS Item [ECUC\_FrTSyn\_00024]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

[FrTSynGlobalTimeOfsDataIDList](#page-77-1)

**Included Containers**

[Element](#page-77-1)

**Container Name** FrTSynGlobalTimeOfsDataIDList **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2)

**Container Name Multiplicity Scope / Dependency**

FrTSyn: EcucModuleDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

FrTSynGlobalTimeOfsDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Description** The DataIDList for OFS messages ensures the identification of data elements due to CRC calculation and message authentication process.

**Link time** –

**Post-build time** –

<span id="page-76-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for OFS messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

FrTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.4: FrTSynGlobalTimeOfsDataIDList**

77 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

+parameter

FlexRay

<span id="page-77-0"></span>**10.2.9 FrTSynGlobalTimeOfsDataIDListElement**

**Container Name** FrTSynGlobalTimeOfsDataIDListElement

**Parameter Name** FrTSynGlobalTimeOfsDataIDListIndex **Parent Container** [FrTSynGlobalTimeOfsDataIDListElement](#page-77-1)

**Description** Element of the DataIDList for OFS messages ensures the identification of data

**Description** Index of the DataIDList for OFS messages ensures the identification of data elements

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for OFS messages ensures the identification of data elements

**Link time** –

**Post-build time** –

78 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

<span id="page-77-1"></span>elements due to CRC calculation and message authentication process.

**Parent Container** [FrTSynGlobalTimeOfsDataIDList](#page-76-1)

**SWS Item [ECUC\_FrTSyn\_00028]**

**SWS Item [ECUC\_FrTSyn\_00029]**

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

**SWS Item [ECUC\_FrTSyn\_00030]**

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeOfsDataIDListValue **Parent Container** [FrTSynGlobalTimeOfsDataIDListElement](#page-77-1) FlexRay

<span id="page-78-0"></span>**10.2.10 FrTSynGlobalTimeMaster**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00013]**

**Parameter Name** FrTSynGlobalTimeTxCrcSecured **Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**SWS Item [ECUC\_FrTSyn\_00033]**

**Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**Type** EcucFloatParamDef

**Parameter Name** FrTSynGlobalTimeDebounceTime

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00006] Container Name** FrTSynGlobalTimeMaster **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2)

**SWS Item [ECUC\_FrTSyn\_00032] Parameter Name** FrTSynCyclicMsgResumeTime **Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**Type** EcucFloatParamDef

ECU.

**Description** Configuration of the global time master. Each global time domain is required to have

**Link time** –

**Post-build time** –

**Description** Defines the time where the 1st regular cycle time based message transmission takes

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a TX debounce time for SYNC and OFS messages

<span id="page-78-3"></span>compared to a message before with the same PDU. Unit: seconds

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

<span id="page-78-2"></span>5

79 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-78-4"></span>place, after an immediate transmission before. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-78-1"></span>exactly one global time master. This master may or may not exist on the configured

FlexRay

CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not supported.

ICV\_NOT\_SUPPORTED The Timesync module shall not generate the ICV.

<span id="page-79-5"></span>ICV\_SUPPORTED The Timesync module shall generate the ICV.

<span id="page-79-2"></span><span id="page-79-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CRC\_SUPPORTED This represents a configuration where CRC is supported.

<span id="page-79-4"></span><span id="page-79-3"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV generation shall be supported.

**Link time** –

<span id="page-79-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

80 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00048]**

**Parameter Name** FrTSynGlobalTimeTxIcvSecured **Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**Type** EcucEnumerationParamDef

**Default value** [ICV\\_NOT\\_SUPPORTED](#page-79-2)

**SWS Item [ECUC\_FrTSyn\_00014] Parameter Name** FrTSynGlobalTimeTxPeriod **Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**Type** EcucFloatParamDef

**Description** This represents the TX period. Unit: seconds

**Value Configuration Class**

**Range**

**Range**

**Type** EcucEnumerationParamDef

FlexRay

PDU sent by the global time master for the given global time

0..1 This container collects configuration that shall be used for ICV

**SWS Item [ECUC\_FrTSyn\_00031] Parameter Name** FrTSynImmediateTimeSync **Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[FrTSynGlobalTimeTxIcv](#page-83-1)

[Generation](#page-83-1)

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Fr

**Link time** –

**Post-build time** –

[FrTSynGlobalTimeMasterPdu](#page-82-1) 1 This container carries all properties required to configure the

domain.

81 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

generation.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-80-0"></span>TSyn\_MainFunction().

**Container Name Multiplicity Scope / Dependency**

FlexRay

FrTSynGlobalTimeTxPeriod: EcucFloatParamDef

FrTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynImmediateTimeSync: EcucBooleanParamDef

FrTSynCyclicMsgResumeTime: EcucFloatParamDef

FrTSynGlobalTimeDebounceTime: EcucFloatParamDef

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvSecured: EcucEnumerationParamDef defaultValue = ICV\_NOT\_SUPPORTED

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.5: FrTSynGlobalTimeMaster** 82 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

min = 0.0

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

min = 0.0 max = INF

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

AUTOSAR CP R22-11

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

ICV\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

ICV\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef

<span id="page-82-0"></span>**10.2.11 FrTSynGlobalTimeMasterPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00020] Parameter Name** FrTSynGlobalTimePduRef **Parent Container** [FrTSynGlobalTimeMasterPdu](#page-82-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00008] Container Name** FrTSynGlobalTimeMasterPdu **Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**SWS Item [ECUC\_FrTSyn\_00007]**

**Parameter Name** FrTSynGlobalTimeMasterHandleId **Parent Container** [FrTSynGlobalTimeMasterPdu](#page-82-1)

**Description** This container carries all properties required to configure the PDU sent by the global time master for the given global time domain.

**Description** This represents the handle ID of the PDU that contains the global time information.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

83 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The global time master of a global time domain acts as the sender of the Pdu while all

<span id="page-82-1"></span>FlexRay

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +reference

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: FrTSynGlobalTimePdu**

+destination

**Description** This container collects configuration that shall be used for ICV generation.

**Link time** –

**Post-build time** –

84 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

<span id="page-83-1"></span>**Tags:** atp.Status=draft

+parameter +parameter

+subContainer +subContainer

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+container

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeMasterHandleId: EcucIntegerParamDef

<span id="page-83-0"></span>**10.2.12 FrTSynGlobalTimeTxIcvGeneration**

**Container Name** FrTSynGlobalTimeTxIcvGeneration

**SWS Item [ECUC\_FrTSyn\_00049]**

**Parent Container** [FrTSynGlobalTimeMaster](#page-78-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true FlexRay

AUTOSAR CP R22-11

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

ICV\_MAC Symmetric cryptography selection for the ICV generation.

ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous

**Link time** –

<span id="page-84-0"></span>**Post-build time** –

**Description** Length of ICV to be transmitted within Sync Message on the bus. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

85 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

behaviour). Unit: Seconds **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-84-2"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_FrTSyn\_00051] Parameter Name** FrTSynIcvGenerationBase

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 236 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00052] Parameter Name** FrTSynIcvTxLength

**Type** EcucIntegerParamDef

**Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-83-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00054] Parameter Name** FrTSynIcvGenerationTimeout **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-83-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

**Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-83-1)

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

<span id="page-84-1"></span>**Tags:** atp.Status=draft

FlexRay

<span id="page-85-0"></span>4

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

86 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00053] Parameter Name** FrTSynIcvGenerationJobRef **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-83-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00050] Parameter Name** FrTSynIcvGenerationFvIdRef **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-83-1) FlexRay

+literal

+literal

+destination

FrTSynIcvGenerationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynIcvGenerationBase: EcucEnumerationParamDef

FrTSynIcvGenerationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

+reference +destination

FrTSynIcvTxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

**Description** This represents the time slave for the enclosing global time domain.

**Multiplicity Configuration Class Pre-compile time** X All Variants

+parameter

FrTSynIcvGenerationTimeout: EcucFloatParamDef

**Figure 10.7: FrTSynGlobalTimeTxIcvGeneration**

<span id="page-86-1"></span>5

87 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

min = 0 max = 236 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

upperMultiplicity = 1 +reference

<span id="page-86-0"></span>**10.2.13 FrTSynGlobalTimeSlave**

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_FrTSyn\_00010] Container Name** FrTSynGlobalTimeSlave **Parent Container** [FrTSynGlobalTimeDomain](#page-70-2) FlexRay

AUTOSAR CP R22-11

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

ICV\_MAC: EcucEnumerationLiteralDef

ICV\_SIGNATURE: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

4

**Link time** – **Post-build time** –

**Description** This parameter represents the configuration of a minimum message gap time for

**Link time** –

**Post-build time** –

**Description** FrTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Link time** –

**Post-build time** –

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap of the

<span id="page-87-0"></span>5

88 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Timeout state until a Time Tuple is forwarded to the StbM.

**Pre-compile time** X All Variants

Sequence Counter between two SYNC resp. two OFS messages.

**Pre-compile time** X All Variants

received SYNC and OFS messages compared to a message before with the same PDU. If PDUs are received more often in between than this parameter allows, they shall

<span id="page-87-1"></span>valid SYNC (or OFS) messages that are required by the Time Slave while being in

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 15 **Default value** 0

**SWS Item [ECUC\_FrTSyn\_00022]**

**Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_FrTSyn\_00043]**

**Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_FrTSyn\_00038] Parameter Name** FrTSynGlobalTimeMinMsgGap **Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**Type** EcucFloatParamDef

be ignored. Unit: seconds

**Parameter Name** FrTSynGlobalTimeSequenceCounterHysteresis

**Parameter Name** FrTSynGlobalTimeSequenceCounterJumpWidth

**Tags:** atp.Status=draft

FlexRay

Synchronization messages, which are CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

<span id="page-88-2"></span>Synchronization messages, which are not CRC secured. All other Time Synchronization

Synchronization messages which are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization messages

Synchronization messages, which are CRC secured and have the correct CRC. All other Time Synchronization messages are ignored.

<span id="page-88-5"></span>Synchronization messages, which are ICV secured (without actually validating the ICV) and those which are not ICV secured. That means, the Timesync module ignores the ICV.

**Tags:** atp.Status=draft

4

**Link time** –

<span id="page-88-0"></span>**Post-build time** –

**Description** This parameter controls whether or not CRC validation shall be supported.

**Pre-compile time** X All Variants

<span id="page-88-3"></span>CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only Time

<span id="page-88-4"></span>CRC\_OPTIONAL The Timesync module accepts only Time

<span id="page-88-1"></span>CRC\_VALIDATED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV verification shall be supported.

**Range** ICV\_IGNORED The Timesync module accepts Time

5

89 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-88-6"></span>**Tags:** atp.Status=draft

are ignored.

messages are ignored.

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00055] Parameter Name** FrTSynRxIcvVerificationType **Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00017] Parameter Name** FrTSynRxCrcValidated **Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

FlexRay

Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

<span id="page-89-1"></span>4

**Default value** [ICV\\_IGNORED](#page-88-6)

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

[FrTSynGlobalTimeRxIcv](#page-91-2)

[Verification](#page-91-2)

ICV\_NOT\_VERIFIED The Timesync module accepts only Time

<span id="page-89-2"></span>ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

<span id="page-89-0"></span>ICV\_VERIFIED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[FrTSynGlobalTimeSlavePdu](#page-91-3) 1 This container carries all properties required to configure the

90 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

messages are ignored. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0..1 This container collects configuration required for ICV verification.

PDU received by the time slave for the given global time domain.

FlexRay

CRC\_IGNORED: EcucEnumerationLiteralDef

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

FrTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

FrTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

+literal

+literal

+literal

+literal

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

FrTSynGlobalTimeMinMsgGap: EcucFloatParamDef

FrTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.8: FrTSynGlobalTimeSlave** 91 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FrTSynRxIcvVerificationType: EcucEnumerationParamDef defaultValue = ICV\_IGNORED lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+subContainer

+parameter

+parameter

+subContainer

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FlexRay

AUTOSAR CP R22-11

ICV\_IGNORED: EcucEnumerationLiteralDef

ICV\_VERIFIED: EcucEnumerationLiteralDef

ICV\_NOT\_VERIFIED: EcucEnumerationLiteralDef

ICV\_OPTIONAL: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

<span id="page-91-0"></span>**10.2.14 FrTSynGlobalTimeSlavePdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00021] Parameter Name** FrTSynGlobalTimePduRef **Parent Container** [FrTSynGlobalTimeSlavePdu](#page-91-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-91-1"></span>**10.2.15 FrTSynGlobalTimeRxIcvVerification**

**Container Name** FrTSynGlobalTimeRxIcvVerification

**SWS Item [ECUC\_FrTSyn\_00056]**

**Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**SWS Item [ECUC\_FrTSyn\_00012] Container Name** FrTSynGlobalTimeSlavePdu **Parent Container** [FrTSynGlobalTimeSlave](#page-86-1)

**SWS Item [ECUC\_FrTSyn\_00011]**

**Parameter Name** FrTSynGlobalTimeSlaveHandleId **Parent Container** [FrTSynGlobalTimeSlavePdu](#page-91-3)

**Description** This container carries all properties required to configure the PDU received by the time

**Description** This represents the handle ID of the PDU that contains the global time information.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

<span id="page-91-2"></span>5

92 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The global time master of a global time domain acts as the sender of the Pdu while all

<span id="page-91-3"></span>slave for the given global time domain.

FlexRay

4

**Link time** –

**Post-build time** –

**Description** Length of ICV to be used for verification of received ICV within Sync Message.

**Link time** –

**Post-build time** –

**Description** This parameter specifies the number of ICV verification attempts that are to be carried

is set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Symmetric or asymmetric cryptography selection for the ICV verification.

<span id="page-92-1"></span>5

93 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

<span id="page-92-0"></span>out when the verification of the ICV failed for a given secured SYNC message. If zero

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This container collects configuration required for ICV verification. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_FrTSyn\_00059] Parameter Name** FrTSynIcvRxLength

**Type** EcucIntegerParamDef

**Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-91-2)

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 236 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00058] Parameter Name** FrTSynIcvVerificationBase

**Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-91-2)

**SWS Item [ECUC\_FrTSyn\_00062] Parameter Name** FrTSynIcvVerificationAttempts **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-91-2)

**Type** EcucIntegerParamDef

**Configuration Parameters**

FlexRay

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Timeout of ICV verification (respective CSM job completion in asynchronous

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

94 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-93-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

behaviour). Unit: Seconds **Tags:** atp.Status=draft

ICV\_MAC Symmetric cryptography selection for the ICV verification.

ICV\_SIGNATURE Asymmetric cryptography selection for the ICV verification.

**Tags:** atp.Status=draft

<span id="page-93-1"></span>**Tags:** atp.Status=draft

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00057] Parameter Name** FrTSynIcvVerificationFvIdRef **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-91-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00061] Parameter Name** FrTSynIcvVerificationTimeout **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-91-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

FlexRay

**SWS Item [ECUC\_FrTSyn\_00060] Parameter Name** FrTSynIcvVerificationJobRef **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-91-2)

**Type** Symbolic name reference to CsmJob

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

FrTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

FrTSynIcvVerificationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynIcvVerificationBase: EcucEnumerationParamDef

FrTSynIcvRxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+reference

+parameter

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynIcvVerificationTimeout: EcucFloatParamDef

FrTSynIcvVerificationAttempts: EcucIntegerParamDef

**Figure 10.9: FrTSynGlobalTimeRxIcvVerification**

95 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FrTSynIcvVerificationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

min = 0 max = 236 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Tags:** atp.Status=draft

FlexRay

AUTOSAR CP R22-11

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

ICV\_MAC: EcucEnumerationLiteralDef

ICV\_SIGNATURE: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

+destination

+literal

+literal

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-95-2"></span>**[SWS\_FrTSyn\_CONSTR\_00001]**{DRAFT} dIf the [CSM](#page-8-7) job used to generate the [ICV](#page-8-11) is configured in synchronous behaviour, the [FrTSynIcvVerificationTimeout](#page-93-1) shall

For details refer to the chapter 10.3 "Published Information" in the SWS BSW General

96 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-95-0"></span>**10.3 Constraints**

[\[3\]](#page-9-5).

be set to 0.c*[\(RS\\_TS\\_20074\)](#page-22-0)*

<span id="page-95-1"></span>**10.4 Published Information**

FlexRay

<span id="page-96-0"></span>**A Not applicable requirements**

<span id="page-96-1"></span>**[SWS\_FrTSyn\_NA\_00999]** dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-9-3) are not applicable to [FrTSyn](#page-8-1), because they refer either to network types other than FlexRay or to the Time Base Manager modulec*[\(RS\\_TS\\_00002,](#page-14-4) [RS\\_TS\\_00005,](#page-14-5) [RS\\_TS\\_00006,](#page-14-6) [RS\\_TS\\_00007,](#page-14-7) [RS\\_TS\\_00008,](#page-14-8) [RS\\_TS\\_00009,](#page-14-9) [RS\\_TS\\_00010,](#page-14-10) [RS\\_TS\\_00011,](#page-14-11) [RS\\_TS\\_00012,](#page-15-0) [RS\\_TS\\_00013,](#page-15-1) [RS\\_-](#page-15-2) [TS\\_00014,](#page-15-2) [RS\\_TS\\_00015,](#page-15-3) [RS\\_TS\\_00016,](#page-15-4) [RS\\_TS\\_00017,](#page-15-5) [RS\\_TS\\_00018,](#page-15-6) [RS\\_-](#page-15-7) [TS\\_00019,](#page-15-7) [RS\\_TS\\_00021,](#page-15-8) [RS\\_TS\\_00024,](#page-15-9) [RS\\_TS\\_00025,](#page-15-10) [RS\\_TS\\_00026,](#page-15-11) [RS\\_-](#page-15-12) [TS\\_00027,](#page-15-12) [RS\\_TS\\_00029,](#page-16-1) [RS\\_TS\\_00030,](#page-16-2) [RS\\_TS\\_00031,](#page-16-3) [RS\\_TS\\_00032,](#page-16-4) [RS\\_-](#page-16-5) [TS\\_00033,](#page-16-5) [RS\\_TS\\_00035,](#page-16-6) [RS\\_TS\\_00036,](#page-16-7) [RS\\_TS\\_00037,](#page-16-8) [RS\\_TS\\_00038,](#page-16-9) [RS\\_-](#page-16-10) [TS\\_00039,](#page-16-10) [RS\\_TS\\_20031,](#page-16-11) [RS\\_TS\\_20032,](#page-16-12) [RS\\_TS\\_20033,](#page-17-2) [RS\\_TS\\_20034,](#page-17-3) [RS\\_-](#page-17-4) [TS\\_20035,](#page-17-4) [RS\\_TS\\_20036,](#page-17-5) [RS\\_TS\\_20037,](#page-17-6) [RS\\_TS\\_20038,](#page-17-7) [RS\\_TS\\_20047,](#page-20-3) [RS\\_-](#page-20-4) [TS\\_20048,](#page-20-4) [RS\\_TS\\_20051,](#page-21-0) [RS\\_TS\\_20052,](#page-21-1) [RS\\_TS\\_20053,](#page-21-2) [RS\\_TS\\_20054,](#page-21-3) [RS\\_-](#page-21-4) [TS\\_20058,](#page-21-4) [RS\\_TS\\_20059,](#page-21-5) [RS\\_TS\\_20060,](#page-21-6) [RS\\_TS\\_20061,](#page-21-7) [RS\\_TS\\_20062,](#page-21-8) [RS\\_TS\\_-](#page-21-9)*

97 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*[20063,](#page-21-9) [RS\\_TS\\_20066,](#page-21-10) [RS\\_TS\\_20068,](#page-21-11) [RS\\_TS\\_20069,](#page-21-12) [RS\\_TS\\_20070\)](#page-22-1)*

FlexRay

<span id="page-97-0"></span>**B History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**according to AUTOSAR Release 22-11**

<span id="page-97-2"></span>**B.1.1 Added Traceables in R22-11**

<span id="page-97-3"></span>**B.1.2 Changed Traceables in R22-11**

[Syn\\_NA\\_00999\]](#page-96-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-97-1"></span>**B.1 Constraint and Specification Item History of this document**

[\[SWS\\_FrTSyn\\_00103\]](#page-50-2) [\[SWS\\_FrTSyn\\_00104\]](#page-50-3) [\[SWS\\_FrTSyn\\_00105\]](#page-49-1) [\[SWS\\_FrTSyn\\_-](#page-27-1) [00106\]](#page-27-1) [\[SWS\\_FrTSyn\\_00107\]](#page-28-2) [\[SWS\\_FrTSyn\\_00108\]](#page-29-1) [\[SWS\\_FrTSyn\\_00109\]](#page-30-1) [\[SWS\\_-](#page-26-6) [FrTSyn\\_00110\]](#page-26-6) [\[SWS\\_FrTSyn\\_00111\]](#page-26-7) [\[SWS\\_FrTSyn\\_00112\]](#page-32-3) [\[SWS\\_FrTSyn\\_00113\]](#page-33-4) [\[SWS\\_FrTSyn\\_00114\]](#page-37-3) [\[SWS\\_FrTSyn\\_00115\]](#page-37-4) [\[SWS\\_FrTSyn\\_00116\]](#page-37-5) [\[SWS\\_FrTSyn\\_-](#page-37-6) [00117\]](#page-37-6) [\[SWS\\_FrTSyn\\_00118\]](#page-38-0) [\[SWS\\_FrTSyn\\_00119\]](#page-38-1) [\[SWS\\_FrTSyn\\_00120\]](#page-38-2) [\[SWS\\_-](#page-38-3) [FrTSyn\\_00121\]](#page-38-3) [\[SWS\\_FrTSyn\\_00122\]](#page-38-4) [\[SWS\\_FrTSyn\\_00123\]](#page-38-5) [\[SWS\\_FrTSyn\\_00124\]](#page-38-6) [\[SWS\\_FrTSyn\\_00125\]](#page-39-3) [\[SWS\\_FrTSyn\\_00126\]](#page-39-4) [\[SWS\\_FrTSyn\\_00127\]](#page-39-5) [\[SWS\\_FrTSyn\\_-](#page-40-6) [00128\]](#page-40-6) [\[SWS\\_FrTSyn\\_00129\]](#page-40-7) [\[SWS\\_FrTSyn\\_00130\]](#page-40-8) [\[SWS\\_FrTSyn\\_00131\]](#page-40-9) [\[SWS\\_-](#page-41-6) [FrTSyn\\_00132\]](#page-41-6) [\[SWS\\_FrTSyn\\_00133\]](#page-41-7) [\[SWS\\_FrTSyn\\_00134\]](#page-41-8) [\[SWS\\_FrTSyn\\_00135\]](#page-41-9) [\[SWS\\_FrTSyn\\_00136\]](#page-25-5) [\[SWS\\_FrTSyn\\_00137\]](#page-44-5) [\[SWS\\_FrTSyn\\_00138\]](#page-45-0) [\[SWS\\_FrTSyn\\_-](#page-45-1) [00139\]](#page-45-1) [\[SWS\\_FrTSyn\\_00140\]](#page-45-2) [\[SWS\\_FrTSyn\\_00141\]](#page-45-3) [\[SWS\\_FrTSyn\\_00142\]](#page-45-4) [\[SWS\\_-](#page-45-5) [FrTSyn\\_00143\]](#page-45-5) [\[SWS\\_FrTSyn\\_00144\]](#page-45-6) [\[SWS\\_FrTSyn\\_00145\]](#page-46-0) [\[SWS\\_FrTSyn\\_00146\]](#page-46-1) [\[SWS\\_FrTSyn\\_00147\]](#page-46-2) [\[SWS\\_FrTSyn\\_00148\]](#page-46-3) [\[SWS\\_FrTSyn\\_00149\]](#page-46-4) [\[SWS\\_FrTSyn\\_-](#page-47-8) [00150\]](#page-47-8) [\[SWS\\_FrTSyn\\_00151\]](#page-57-4) [\[SWS\\_FrTSyn\\_00152\]](#page-58-5) [\[SWS\\_FrTSyn\\_91000\]](#page-51-4) [\[SWS\\_-](#page-57-2) [FrTSyn\\_91001\]](#page-57-2) [\[SWS\\_FrTSyn\\_91002\]](#page-57-3) [\[SWS\\_FrTSyn\\_CONSTR\\_00001\]](#page-95-2) [\[SWS\\_FrT-](#page-96-1)

[\[SWS\\_FrTSyn\\_00009\]](#page-25-4) [\[SWS\\_FrTSyn\\_00014\]](#page-26-1) [\[SWS\\_FrTSyn\\_00015\]](#page-27-0) [\[SWS\\_FrTSyn\\_-](#page-31-2) [00018\]](#page-31-2) [\[SWS\\_FrTSyn\\_00019\]](#page-31-1) [\[SWS\\_FrTSyn\\_00021\]](#page-32-2) [\[SWS\\_FrTSyn\\_00022\]](#page-32-4) [\[SWS\\_-](#page-32-1) [FrTSyn\\_00023\]](#page-32-1) [\[SWS\\_FrTSyn\\_00025\]](#page-33-3) [\[SWS\\_FrTSyn\\_00028\]](#page-35-4) [\[SWS\\_FrTSyn\\_00036\]](#page-37-2) [\[SWS\\_FrTSyn\\_00037\]](#page-39-2) [\[SWS\\_FrTSyn\\_00038\]](#page-40-2) [\[SWS\\_FrTSyn\\_00039\]](#page-40-4) [\[SWS\\_FrTSyn\\_-](#page-40-5) [00040\]](#page-40-5) [\[SWS\\_FrTSyn\\_00042\]](#page-41-2) [\[SWS\\_FrTSyn\\_00043\]](#page-41-4) [\[SWS\\_FrTSyn\\_00044\]](#page-41-5) [\[SWS\\_-](#page-44-4) [FrTSyn\\_00055\]](#page-44-4) [\[SWS\\_FrTSyn\\_00056\]](#page-47-9) [\[SWS\\_FrTSyn\\_00057\]](#page-47-7) [\[SWS\\_FrTSyn\\_00059\]](#page-50-4) [\[SWS\\_FrTSyn\\_00060\]](#page-52-5) [\[SWS\\_FrTSyn\\_00061\]](#page-52-6) [\[SWS\\_FrTSyn\\_00062\]](#page-53-3) [\[SWS\\_FrTSyn\\_-](#page-53-4) [00063\]](#page-53-4) [\[SWS\\_FrTSyn\\_00064\]](#page-54-3) [\[SWS\\_FrTSyn\\_00065\]](#page-54-4) [\[SWS\\_FrTSyn\\_00066\]](#page-55-2) [\[SWS\\_-](#page-55-3) [FrTSyn\\_00067\]](#page-55-3) [\[SWS\\_FrTSyn\\_00069\]](#page-56-1) [\[SWS\\_FrTSyn\\_00070\]](#page-56-2) [\[SWS\\_FrTSyn\\_00071\]](#page-58-3) [\[SWS\\_FrTSyn\\_00074\]](#page-59-2) [\[SWS\\_FrTSyn\\_00075\]](#page-59-3) [\[SWS\\_FrTSyn\\_00079\]](#page-28-1) [\[SWS\\_FrTSyn\\_-](#page-29-0)

[00080\]](#page-29-0) [\[SWS\\_FrTSyn\\_00081\]](#page-40-3) [\[SWS\\_FrTSyn\\_00082\]](#page-41-3) [\[SWS\\_FrTSyn\\_00095\]](#page-54-5)

98 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-98-0"></span>**B.1.3 Deleted Traceables in R22-11**

99 of 99 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[SWS\_FrTSyn\_00999]

FlexRay