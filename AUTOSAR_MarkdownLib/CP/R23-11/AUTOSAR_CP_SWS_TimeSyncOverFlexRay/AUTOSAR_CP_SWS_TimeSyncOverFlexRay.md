• Clarification of / refinement of sequence

• Clarification of / refinement of Timesync message transmission and debouncing

• Incorporation of validation findings for "Secured Time Synchronization"

• Minor content changes, clarifications

• Hysteresis added for sequence counter

• Small enhancement to improve precision

• Support for "Secured Time Synchronization" added

counter validation

behavior

validation

Gateways

5

1 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

of Global Time

• Bugfix for Time Validation

• Time Validation updated for Time

• Post build variant value corrected for FrTSynGlobalTimeMasterHandleId and FrTSynGlobalTimeSlaveHandleId

Synchronization over FlexRay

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

**Document Identification No** 675

FlexRay

• Clarification regarding messages with

• Clarification regarding cyclic operation

• Clarification regarding transmission and

• Changed Document Status from Final to

• Modifications to enhance the precision of Global Time Synchronization

clarifications / editorial changes; For details please refer to the Change

• Offset message formats changed

• Immediate Time Synchronization

FRTSYN\_E\_INVALID\_PDUID

• Various enhancements and corrections

FRTSYN\_E\_INVALID\_PDU\_SDU\_ID

• FlexRay communication state handling simplified (FrIf\_GetPOCStatus replaced

message transmission

• Time Validation (draft)

stuck sequence counter

reception of User Bytes

published

Documentation

• Error code

replaced by

by FrIf\_GetState)

• Initial Release

2 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

entry after timebase startup

• Additional minor corrections /

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

FlexRay

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

[7 Functional specification](#page-17-0) 18

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Module Handling](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Initialization](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 FlexRay Interface](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Error Handling](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 Message Format](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.1 SYNC message](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 OFS message](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 Acting as Time Master](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.4.1 SYNC message processing](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [7.4.2 OFS message processing](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [7.4.3 Transmission mode](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.4 Debounce Time](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.4.5 Immediate Time Synchronization](#page-30-0) . . . . . . . . . . . . . . . . 31

[7.4.6 Calculation and Assembling of Time Synchronization Mes-](#page-32-0)

[7.5 Acting as Time Slave](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.1 SYNC message processing](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [7.5.2 OFS message processing](#page-38-0) . . . . . . . . . . . . . . . . . . . . 39

4 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[sages](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[7.4.6.1 Global Time Calculation](#page-32-1) . . . . . . . . . . . . . . . . 33 [7.4.6.2 SGW Calculation](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.4.6.3 Sequence Counter Calculation](#page-33-1) . . . . . . . . . . . . 34 [7.4.6.4 CRC Calculation](#page-33-2) . . . . . . . . . . . . . . . . . . . . 34 [7.4.6.5 ICV Calculation](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [7.4.6.6 Message Assembling](#page-36-0) . . . . . . . . . . . . . . . . . . 37

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Code file structure](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Header file structure](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

FlexRay

[7.5.3 Validation and Disassembling of Time Synchronization Mes-](#page-39-0)

[7.6 Time Recording](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.6.1 Global Time Measurement Support](#page-49-1) . . . . . . . . . . . . . . 50 [7.6.2 Time Validation](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.7 Security Events](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8 Error Classification](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.8.1 Development Errors](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8.2 Runtime Errors](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8.3 Transient Faults](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8.4 Production Errors](#page-52-3) . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8.5 Extended Production Errors](#page-52-4) . . . . . . . . . . . . . . . . . . . 53

[8 API specification](#page-53-0) 54

[9 Sequence diagrams](#page-63-0) 64

[10 Configuration specification](#page-66-0) 67

5 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[10.1 How to read this chapter](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 67

[9.1 FlexRay Time Synchronization \(Time Master\)](#page-63-1) . . . . . . . . . . . . . . 64 [9.2 FlexRay Time Synchronization \(Time Slave\)](#page-64-0) . . . . . . . . . . . . . . . 65 [9.3 FlexRay Secure Time Synchronization Sequence](#page-65-0) . . . . . . . . . . . . 66

[8.1 API](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.1.1 Imported types](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.1.2 Type definitions](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.1.2.1 FrTSyn\\_ConfigType](#page-54-1) . . . . . . . . . . . . . . . . . . 55 [8.1.2.2 FrTSyn\\_TransmissionModeType](#page-54-2) . . . . . . . . . . . 55 [8.1.3 Function definitions](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.1.3.1 FrTSyn\\_Init](#page-54-4) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.1.3.2 FrTSyn\\_GetVersionInfo](#page-55-0) . . . . . . . . . . . . . . . . 56 [8.1.3.3 FrTSyn\\_SetTransmissionMode](#page-55-1) . . . . . . . . . . . . 56 [8.1.4 Call-back notifications](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [8.1.4.1 FrTSyn\\_RxIndication](#page-56-1) . . . . . . . . . . . . . . . . . . 57 [8.1.4.2 FrTSyn\\_TriggerTransmit](#page-57-0) . . . . . . . . . . . . . . . . 58 [8.1.4.3 FrTSyn\\_IcvGenerationIndication](#page-58-0) . . . . . . . . . . . 59 [8.1.4.4 FrTSyn\\_IcvVerificationIndication](#page-59-0) . . . . . . . . . . . 60 [8.1.5 Scheduled functions](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.1.5.1 FrTSyn\\_MainFunction](#page-60-0) . . . . . . . . . . . . . . . . . 61 [8.1.6 Expected Interfaces](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . 61 [8.1.6.1 Mandatory Interfaces](#page-60-2) . . . . . . . . . . . . . . . . . . 61 [8.1.6.2 Optional Interfaces](#page-60-3) . . . . . . . . . . . . . . . . . . . 61

[sages](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[7.5.3.1 Global Time Calculation](#page-39-1) . . . . . . . . . . . . . . . . 40 [7.5.3.2 SGW Calculation](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [7.5.3.3 Sequence Counter Validation](#page-40-1) . . . . . . . . . . . . . 41 [7.5.3.4 CRC Validation](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [7.5.3.5 ICV Verification](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 [7.5.3.6 Message Disassembling](#page-48-0) . . . . . . . . . . . . . . . . 49

FlexRay

[10.2 Containers and configuration parameters](#page-66-2) . . . . . . . . . . . . . . . . . 67 [10.2.1 Variants](#page-66-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.2.2 FrTSyn](#page-66-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.2.3 FrTSynGeneral](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.4 FrTSynSecurityEventRefs](#page-71-0) . . . . . . . . . . . . . . . . . . . . 72 [10.2.5 FrTSynGlobalTimeDomain](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [10.2.6 FrTSynGlobalTimeSyncDataIDList](#page-75-0) . . . . . . . . . . . . . . . 76 [10.2.7 FrTSynGlobalTimeSyncDataIDListElement](#page-77-0) . . . . . . . . . . 78 [10.2.8 FrTSynGlobalTimeOfsDataIDList](#page-78-0) . . . . . . . . . . . . . . . . 79 [10.2.9 FrTSynGlobalTimeOfsDataIDListElement](#page-79-0) . . . . . . . . . . . 80 [10.2.10 FrTSynGlobalTimeMaster](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [10.2.11 FrTSynGlobalTimeMasterPdu](#page-84-0) . . . . . . . . . . . . . . . . . 85 [10.2.12 FrTSynGlobalTimeTxIcvGeneration](#page-85-0) . . . . . . . . . . . . . . 86 [10.2.13 FrTSynGlobalTimeSlave](#page-90-0) . . . . . . . . . . . . . . . . . . . . 91 [10.2.14 FrTSynGlobalTimeSlavePdu](#page-94-0) . . . . . . . . . . . . . . . . . . 95 [10.2.15 FrTSynGlobalTimeRxIcvVerification](#page-94-1) . . . . . . . . . . . . . . 95 [10.3 Constraints](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [10.4 Published Information](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 100

[A Not applicable requirements](#page-100-0) 101

[B Change history of AUTOSAR traceable itemss](#page-101-0) 102

[lease R22-11](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [B.1.1 Added Specification Items in R22-11](#page-101-2) . . . . . . . . . . . . . . 102 [B.1.2 Changed Specification Items in R22-11](#page-101-3) . . . . . . . . . . . . 102 [B.1.3 Deleted Specification Items in R22-11](#page-102-0) . . . . . . . . . . . . . 103 [B.1.4 Added Constraints in R22-11](#page-102-1) . . . . . . . . . . . . . . . . . . 103 [B.1.5 Changed Constraints in R22-11](#page-102-2) . . . . . . . . . . . . . . . . 103 [B.1.6 Deleted Constraints in R22-11](#page-102-3) . . . . . . . . . . . . . . . . . 103

[lease R23-11](#page-102-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [B.2.1 Added Specification Items in R23-11](#page-102-5) . . . . . . . . . . . . . . 103 [B.2.2 Changed Specification Items in R23-11](#page-102-6) . . . . . . . . . . . . 103 [B.2.3 Deleted Specification Items in R23-11](#page-103-0) . . . . . . . . . . . . . 104 [B.2.4 Added Constraints in R23-11](#page-103-1) . . . . . . . . . . . . . . . . . . 104 [B.2.5 Changed Constraints in R23-11](#page-103-2) . . . . . . . . . . . . . . . . 104 [B.2.6 Deleted Constraints in R23-11](#page-103-3) . . . . . . . . . . . . . . . . . 104

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-101-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-102-4)

6 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

7 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-7-0"></span>**Figure 1.1: FlexRay Time Synchronization Mechanism**

The [FrTSyn](#page-8-1) also supports securing the global time messages on the FlexRay communication bus. The figure below shows the time provider modules interface with the

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

8 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

security modules in the AUTOSAR Layered Architecture.

**Architecture**

FlexRay

<span id="page-8-0"></span>**2 Acronyms, Abbreviations, and Definitions**

**Abbreviation Description**

<span id="page-8-12"></span>FR FlexRay

GTM Global Time Master

<span id="page-8-4"></span>BswM BSW Mode Manager module

<span id="page-8-13"></span><span id="page-8-6"></span>CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

<span id="page-8-18"></span><span id="page-8-5"></span>Det Default Error Tracer module FCNT FlexRay Cycle Counter

<span id="page-8-3"></span>FrIf FlexRay interface module

<span id="page-8-16"></span><span id="page-8-9"></span>FVL Freshness Value Length FVM Freshness Value Manager ICV Integrity Check Value

Timesync Time Synchronization

<span id="page-8-17"></span><span id="page-8-10"></span>ICVL Integrity Check Value Length

<span id="page-8-15"></span>MAC Message Authentication Code OFS message Offset Synchronization message

<span id="page-8-14"></span><span id="page-8-2"></span>StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

<span id="page-8-8"></span>FV Freshness Value

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-8-1"></span>FrTSyn Time Synchronization over FlexRay module

<span id="page-8-7"></span>IdsM Intrusion Detection System Manager module

<span id="page-8-19"></span><span id="page-8-11"></span>SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

9 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

sary [\[2\]](#page-9-4).

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-9-3). For general terms and abbreviations refer to the AUTOSAR Glos-

Debounce Time Minimum gap between two Tx messages with the same PDU

FlexRay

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

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-9-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-8"></span>[6] Specification of CRC Routines

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for [FrTSyn](#page-8-1).

General], which is also valid for [FrTSyn](#page-8-1).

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

Automotive systems requiring a common Time Base for ECUs regardless of which bus

11 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-10-1"></span>**4.1 Limitations**

FlexRay

<span id="page-11-0"></span>**5 Dependencies to other modules**

and the Intrusion Detection System Manager ([IdsM](#page-8-7)).

The Time Synchronization over FlexRay ([FrTSyn](#page-8-1)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-8-2)), the FlexRay Interface ([FrIf](#page-8-3)), the BSW Mode Manager ([BswM](#page-8-4)), the Default Error Tracer ([Det](#page-8-5)), the Crypto Service Manager ([CSM](#page-8-6)),

12 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

13 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrIf\_GetMacroticksPerCycle

Det\_ReportRuntimeError

Csm\_MacGenerate

Csm\_SignatureGenerate

Csm\_MacVerify

Csm\_SignatureVerify

IdsM\_SetSecurityEventWithContextData

• [StbM](#page-8-2) -

StbM\_BusSetGlobalTime

«derived\_generic\_interface» FrIf\_Transmit

FrIf\_GetCycleLength

FlexRay

**–** Get and set the current time value

• [FrIf](#page-8-3) - Receiving and transmitting messages

**–** Generation of [ICV](#page-8-10) for Time Master

**–** Verification of [ICV](#page-8-10) for Time Slave

• [Det](#page-8-5) - Reporting of development errors

• [IdsM](#page-8-7) - Reporting of Security Events

• [BswM](#page-8-4) - Coordination of network access (via [FrTSyn\\_SetTransmissionMode](#page-55-2))

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

14 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**–** Get [FV](#page-8-8) from [FVM](#page-8-9)

• [CSM](#page-8-6) -

[\[3\]](#page-9-5).

[\[3\]](#page-9-5).

<span id="page-13-0"></span>**5.1 File structure**

<span id="page-13-1"></span>**5.1.1 Code file structure**

<span id="page-13-2"></span>**5.1.2 Header file structure**

FlexRay

<span id="page-14-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

Base with a configurable startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide measurement data to the application

shall provide a Time Base after reception of a valid protocol

shall support means to protect the Time Synchronization protocol

shall trigger Time Base Synchronization transmission

<span id="page-14-1"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

startup value.

<span id="page-14-5"></span>**[RS\_TS\_20039]** The Timesync over FlexRay module

<span id="page-14-4"></span>**[RS\_TS\_20040]** The Timesync over FlexRay module

<span id="page-14-3"></span>**[RS\_TS\_20041]** The Timesync over FlexRay module

information

value

<span id="page-14-2"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-14-6"></span>**[RS\_TS\_00034]** The Implementation of Time

not fulfilled by this document.

The following tables reference the requirements specified in [\[1,](#page-9-3) RS TimeSync] and [\[4,](#page-9-6) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

[\[SWS\\_FrTSyn\\_00105\]](#page-51-4)

[\[SWS\\_FrTSyn\\_00003\]](#page-17-5)

[\[SWS\\_FrTSyn\\_00003\]](#page-17-5)

[\[SWS\\_FrTSyn\\_00101\]](#page-50-1)

[\[SWS\\_FrTSyn\\_00168\]](#page-44-1)

5

15 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[\[SWS\\_FrTSyn\\_00092\]](#page-49-3) [\[SWS\\_FrTSyn\\_00096\]](#page-49-4) [\[SWS\\_FrTSyn\\_00097\]](#page-49-5) [\[SWS\\_FrTSyn\\_00098\]](#page-49-6) [\[SWS\\_FrTSyn\\_00099\]](#page-49-7) [\[SWS\\_FrTSyn\\_00100\]](#page-50-0)

[\[SWS\\_FrTSyn\\_00019\]](#page-26-1) [\[SWS\\_FrTSyn\\_00023\]](#page-27-1) [\[SWS\\_FrTSyn\\_00026\]](#page-28-2) [\[SWS\\_FrTSyn\\_00027\]](#page-28-3) [\[SWS\\_FrTSyn\\_00084\]](#page-29-0) [\[SWS\\_FrTSyn\\_00085\]](#page-29-1) [\[SWS\\_FrTSyn\\_00086\]](#page-29-2) [\[SWS\\_FrTSyn\\_00087\]](#page-30-1) [\[SWS\\_FrTSyn\\_00088\]](#page-30-2) [\[SWS\\_FrTSyn\\_00089\]](#page-30-3) [\[SWS\\_FrTSyn\\_00090\]](#page-31-0) [\[SWS\\_FrTSyn\\_00091\]](#page-31-1) [\[SWS\\_FrTSyn\\_00093\]](#page-31-2) [\[SWS\\_FrTSyn\\_00161\]](#page-31-3) [\[SWS\\_FrTSyn\\_00169\]](#page-29-3) [\[SWS\\_FrTSyn\\_00170\]](#page-29-4)

[\[SWS\\_FrTSyn\\_00041\]](#page-38-1) [\[SWS\\_FrTSyn\\_00045\]](#page-39-2) [\[SWS\\_FrTSyn\\_00078\]](#page-17-6) [\[SWS\\_FrTSyn\\_00094\]](#page-40-2)

[\[SWS\\_FrTSyn\\_00006\]](#page-17-7) [\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00021\]](#page-26-2) [\[SWS\\_FrTSyn\\_00025\]](#page-27-2) [\[SWS\\_FrTSyn\\_00030\]](#page-33-3) [\[SWS\\_FrTSyn\\_00031\]](#page-33-4) [\[SWS\\_FrTSyn\\_00035\]](#page-33-5) [\[SWS\\_FrTSyn\\_00036\]](#page-33-6) [\[SWS\\_FrTSyn\\_00078\]](#page-17-6) [\[SWS\\_FrTSyn\\_00079\]](#page-21-1) [\[SWS\\_FrTSyn\\_00080\]](#page-22-0) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-2) [\[SWS\\_FrTSyn\\_00108\]](#page-22-1) [\[SWS\\_FrTSyn\\_00109\]](#page-23-0) [\[SWS\\_FrTSyn\\_00112\]](#page-26-3) [\[SWS\\_FrTSyn\\_00113\]](#page-28-4) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_00167\]](#page-44-0)

<span id="page-14-7"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_FrTSyn\\_00103\]](#page-51-2) [\[SWS\\_FrTSyn\\_00104\]](#page-51-3)

FlexRay

[\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00038\]](#page-37-2) [\[SWS\\_FrTSyn\\_00041\]](#page-38-1) [\[SWS\\_FrTSyn\\_00042\]](#page-38-2) [\[SWS\\_FrTSyn\\_00045\]](#page-39-2) [\[SWS\\_FrTSyn\\_00048\]](#page-41-0) [\[SWS\\_FrTSyn\\_00049\]](#page-42-3) [\[SWS\\_FrTSyn\\_00050\]](#page-45-2) [\[SWS\\_FrTSyn\\_00054\]](#page-45-3) [\[SWS\\_FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00057\]](#page-48-1) [\[SWS\\_FrTSyn\\_00058\]](#page-18-2) [\[SWS\\_FrTSyn\\_00080\]](#page-22-0) [\[SWS\\_FrTSyn\\_00081\]](#page-37-3) [\[SWS\\_FrTSyn\\_00082\]](#page-38-3) [\[SWS\\_FrTSyn\\_00094\]](#page-40-2) [\[SWS\\_FrTSyn\\_00102\]](#page-42-4) [\[SWS\\_FrTSyn\\_00107\]](#page-21-2) [\[SWS\\_FrTSyn\\_00109\]](#page-23-0) [\[SWS\\_FrTSyn\\_00150\]](#page-49-8) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_00167\]](#page-44-0)

[\[SWS\\_FrTSyn\\_00007\]](#page-18-3) [\[SWS\\_FrTSyn\\_00009\]](#page-18-4) [\[SWS\\_FrTSyn\\_00010\]](#page-19-2) [\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00018\]](#page-26-4) [\[SWS\\_FrTSyn\\_00019\]](#page-26-1) [\[SWS\\_FrTSyn\\_00020\]](#page-33-7) [\[SWS\\_FrTSyn\\_00021\]](#page-26-2) [\[SWS\\_FrTSyn\\_00026\]](#page-28-2) [\[SWS\\_FrTSyn\\_00027\]](#page-28-3) [\[SWS\\_FrTSyn\\_00028\]](#page-32-2) [\[SWS\\_FrTSyn\\_00030\]](#page-33-3) [\[SWS\\_FrTSyn\\_00031\]](#page-33-4) [\[SWS\\_FrTSyn\\_00035\]](#page-33-5) [\[SWS\\_FrTSyn\\_00036\]](#page-33-6) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00038\]](#page-37-2) [\[SWS\\_FrTSyn\\_00039\]](#page-37-4) [\[SWS\\_FrTSyn\\_00040\]](#page-37-5) [\[SWS\\_FrTSyn\\_00041\]](#page-38-1) [\[SWS\\_FrTSyn\\_00046\]](#page-39-3) [\[SWS\\_FrTSyn\\_00048\]](#page-41-0) [\[SWS\\_FrTSyn\\_00049\]](#page-42-3) [\[SWS\\_FrTSyn\\_00050\]](#page-45-2) [\[SWS\\_FrTSyn\\_00054\]](#page-45-3) [\[SWS\\_FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00056\]](#page-48-2) [\[SWS\\_FrTSyn\\_00057\]](#page-48-1) [\[SWS\\_FrTSyn\\_00060\]](#page-53-3) [\[SWS\\_FrTSyn\\_00061\]](#page-54-5) [\[SWS\\_FrTSyn\\_00062\]](#page-54-6) [\[SWS\\_FrTSyn\\_00063\]](#page-54-7) [\[SWS\\_FrTSyn\\_00064\]](#page-55-3) [\[SWS\\_FrTSyn\\_00065\]](#page-55-4) [\[SWS\\_FrTSyn\\_00066\]](#page-56-2) [\[SWS\\_FrTSyn\\_00069\]](#page-57-1) [\[SWS\\_FrTSyn\\_00071\]](#page-60-4) [\[SWS\\_FrTSyn\\_00072\]](#page-60-5) [\[SWS\\_FrTSyn\\_00074\]](#page-60-6) [\[SWS\\_FrTSyn\\_00075\]](#page-61-0) [\[SWS\\_FrTSyn\\_00081\]](#page-37-3) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-2) [\[SWS\\_FrTSyn\\_00112\]](#page-26-3) [\[SWS\\_FrTSyn\\_00136\]](#page-18-5)

[\[SWS\\_FrTSyn\\_00168\]](#page-44-1)

[\[SWS\\_FrTSyn\\_00150\]](#page-49-8)

[\[SWS\\_FrTSyn\\_00150\]](#page-49-8)

[\[SWS\\_FrTSyn\\_00007\]](#page-18-3) [\[SWS\\_FrTSyn\\_00009\]](#page-18-4) [\[SWS\\_FrTSyn\\_00010\]](#page-19-2) [\[SWS\\_FrTSyn\\_00020\]](#page-33-7) [\[SWS\\_FrTSyn\\_00022\]](#page-27-3) [\[SWS\\_FrTSyn\\_00023\]](#page-27-1) [\[SWS\\_FrTSyn\\_00025\]](#page-27-2) [\[SWS\\_FrTSyn\\_00026\]](#page-28-2) [\[SWS\\_FrTSyn\\_00027\]](#page-28-3) [\[SWS\\_FrTSyn\\_00029\]](#page-33-8) [\[SWS\\_FrTSyn\\_00030\]](#page-33-3) [\[SWS\\_FrTSyn\\_00031\]](#page-33-4) [\[SWS\\_FrTSyn\\_00035\]](#page-33-5) [\[SWS\\_FrTSyn\\_00036\]](#page-33-6) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00042\]](#page-38-2) [\[SWS\\_FrTSyn\\_00043\]](#page-38-4) [\[SWS\\_FrTSyn\\_00044\]](#page-38-5) [\[SWS\\_FrTSyn\\_00045\]](#page-39-2) [\[SWS\\_FrTSyn\\_00047\]](#page-40-3) [\[SWS\\_FrTSyn\\_00048\]](#page-41-0) [\[SWS\\_FrTSyn\\_00049\]](#page-42-3) [\[SWS\\_FrTSyn\\_00050\]](#page-45-2) [\[SWS\\_FrTSyn\\_00054\]](#page-45-3) [\[SWS\\_FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00056\]](#page-48-2) [\[SWS\\_FrTSyn\\_00057\]](#page-48-1) [\[SWS\\_FrTSyn\\_00079\]](#page-21-1) [\[SWS\\_FrTSyn\\_00080\]](#page-22-0) [\[SWS\\_FrTSyn\\_00082\]](#page-38-3) [\[SWS\\_FrTSyn\\_00108\]](#page-22-1) [\[SWS\\_FrTSyn\\_00109\]](#page-23-0) [\[SWS\\_FrTSyn\\_00113\]](#page-28-4) [\[SWS\\_FrTSyn\\_00136\]](#page-18-5)

[\[SWS\\_FrTSyn\\_00010\]](#page-19-2) [\[SWS\\_FrTSyn\\_00011\]](#page-19-3) [\[SWS\\_FrTSyn\\_00012\]](#page-19-4) [\[SWS\\_FrTSyn\\_00013\]](#page-19-5)

4

**Requirement Description Satisfied by**

shall detect and handle timeout and integrity errors in the Time Synchronization protocol

shall support a protocol for precise

shall use the time measurement and synchronization protocol to transmit and receive an offset value

shall support user specific data within

5

16 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

the time measurement and synchronization protocol

time measurement and synchronization over FlexRay

<span id="page-15-0"></span>**[RS\_TS\_20042]** The Timesync over FlexRay module

<span id="page-15-1"></span>**[RS\_TS\_20043]** The Timesync over FlexRay module

<span id="page-15-2"></span>**[RS\_TS\_20044]** The Timesync over FlexRay module

<span id="page-15-3"></span>**[RS\_TS\_20045]** The Timesync over FlexRay module

FlexRay

[\[SWS\\_FrTSyn\\_00009\]](#page-18-4) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-2) [\[SWS\\_FrTSyn\\_00108\]](#page-22-1) [\[SWS\\_FrTSyn\\_00109\]](#page-23-0) [\[SWS\\_FrTSyn\\_00110\]](#page-19-6) [\[SWS\\_FrTSyn\\_00111\]](#page-19-7) [\[SWS\\_FrTSyn\\_00112\]](#page-26-3) [\[SWS\\_FrTSyn\\_00113\]](#page-28-4) [\[SWS\\_FrTSyn\\_00114\]](#page-34-1) [\[SWS\\_FrTSyn\\_00115\]](#page-34-2) [\[SWS\\_FrTSyn\\_00116\]](#page-34-3) [\[SWS\\_FrTSyn\\_00117\]](#page-34-4) [\[SWS\\_FrTSyn\\_00118\]](#page-34-5) [\[SWS\\_FrTSyn\\_00119\]](#page-34-6) [\[SWS\\_FrTSyn\\_00120\]](#page-35-0) [\[SWS\\_FrTSyn\\_00121\]](#page-35-1) [\[SWS\\_FrTSyn\\_00122\]](#page-35-2) [\[SWS\\_FrTSyn\\_00123\]](#page-35-3) [\[SWS\\_FrTSyn\\_00124\]](#page-35-4) [\[SWS\\_FrTSyn\\_00125\]](#page-35-5) [\[SWS\\_FrTSyn\\_00126\]](#page-36-2) [\[SWS\\_FrTSyn\\_00127\]](#page-36-3) [\[SWS\\_FrTSyn\\_00128\]](#page-37-6) [\[SWS\\_FrTSyn\\_00129\]](#page-38-6) [\[SWS\\_FrTSyn\\_00130\]](#page-38-7) [\[SWS\\_FrTSyn\\_00131\]](#page-38-8) [\[SWS\\_FrTSyn\\_00132\]](#page-39-4) [\[SWS\\_FrTSyn\\_00133\]](#page-39-5) [\[SWS\\_FrTSyn\\_00134\]](#page-39-6) [\[SWS\\_FrTSyn\\_00135\]](#page-39-7) [\[SWS\\_FrTSyn\\_00136\]](#page-18-5) [\[SWS\\_FrTSyn\\_00137\]](#page-45-5) [\[SWS\\_FrTSyn\\_00138\]](#page-45-6) [\[SWS\\_FrTSyn\\_00139\]](#page-45-7) [\[SWS\\_FrTSyn\\_00140\]](#page-46-0) [\[SWS\\_FrTSyn\\_00142\]](#page-46-1) [\[SWS\\_FrTSyn\\_00143\]](#page-46-2) [\[SWS\\_FrTSyn\\_00144\]](#page-46-3) [\[SWS\\_FrTSyn\\_00145\]](#page-46-4) [\[SWS\\_FrTSyn\\_00146\]](#page-46-5) [\[SWS\\_FrTSyn\\_00147\]](#page-47-0) [\[SWS\\_FrTSyn\\_00148\]](#page-47-1) [\[SWS\\_FrTSyn\\_00149\]](#page-47-2) [\[SWS\\_FrTSyn\\_00153\]](#page-36-4) [\[SWS\\_FrTSyn\\_00154\]](#page-36-5) [\[SWS\\_FrTSyn\\_00155\]](#page-36-6) [\[SWS\\_FrTSyn\\_00156\]](#page-36-7) [\[SWS\\_FrTSyn\\_00157\]](#page-47-3) [\[SWS\\_FrTSyn\\_00158\]](#page-47-4) [\[SWS\\_FrTSyn\\_00159\]](#page-47-5) [\[SWS\\_FrTSyn\\_00160\]](#page-48-3) [\[SWS\\_FrTSyn\\_00171\]](#page-36-8) [\[SWS\\_FrTSyn\\_00172\]](#page-48-4) [\[SWS\\_FrTSyn\\_91001\]](#page-58-1)

[\[SWS\\_FrTSyn\\_00077\]](#page-66-5)

[\[SWS\\_FrTSyn\\_91002\]](#page-59-2)

[\[SWS\\_FrTSyn\\_00152\]](#page-59-3)

[\[SWS\\_FrTSyn\\_CONSTR\\_00001\]](#page-98-1) [\[SWS\\_FrTSyn\\_CONSTR\\_00002\]](#page-99-1)

[\[SWS\\_FrTSyn\\_00058\]](#page-18-2) [\[SWS\\_FrTSyn\\_00067\]](#page-57-2) [\[SWS\\_FrTSyn\\_00070\]](#page-57-3) [\[SWS\\_FrTSyn\\_00095\]](#page-56-3) [\[SWS\\_FrTSyn\\_00151\]](#page-58-2) [\[SWS\\_FrTSyn\\_00152\]](#page-59-3)

[\[SWS\\_FrTSyn\\_00095\]](#page-56-3) [\[SWS\\_FrTSyn\\_00151\]](#page-58-2)

4

**Requirement Description Satisfied by**

allow the FlexRay Time

synchronization over FlexRay shall

Synchronization module to support different roles for a Time Base

shall support means to secure the Time Synchronization protocol

<span id="page-16-4"></span>**[RS\_TS\_20046]** The configuration for Time

<span id="page-16-1"></span>**[RS\_TS\_20074]** The Timesync over FlexRay module

<span id="page-16-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

Modules shall check passed API

<span id="page-16-3"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_FrTSyn\\_00067\]](#page-57-2) [\[SWS\\_FrTSyn\\_00070\]](#page-57-3)

<span id="page-16-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FrTSyn\\_00059\]](#page-52-5) [\[SWS\\_FrTSyn\\_91000\]](#page-52-6)

**Table 6.1: RequirementsTracing**

17 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

parameters for validity

FlexRay

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Overview**

over FlexRay.

initialized.

c*[\(RS\\_TS\\_20041\)](#page-14-3)*

<span id="page-17-4"></span>**7.2.2 FlexRay Interface**

<span id="page-17-3"></span>**7.2.1 Initialization**

<span id="page-17-2"></span>**7.2 Module Handling**

c*[\(RS\\_TS\\_00003,](#page-14-1) [RS\\_TS\\_00004\)](#page-14-2)*

This chapter defines the behavior of the Time Synchronization over FlexRay. The API of the module is defined in chapter [8,](#page-53-0) while the configuration is defined in chapter [10.](#page-66-0)

The Time Synchronization over FlexRay is responsible to ensure the collection and distribution of Synchronized Time information across the FlexRay network. It interacts

This section contains description of auxiliary functionality of the Time Synchronization

The Time Synchronization over FlexRay is initialized via [FrTSyn\\_Init](#page-54-8). Except for [FrTSyn\\_GetVersionInfo](#page-55-5) and [FrTSyn\\_Init](#page-54-8), the API functions of the Time Synchronization over FlexRay may only be called when the module has been properly

<span id="page-17-5"></span>**[SWS\_FrTSyn\_00003]** dA call to [FrTSyn\\_Init](#page-54-8) initializes all internal variables and sets the Time Synchronization over FlexRay to the initialized state.

<span id="page-17-7"></span>**[SWS\_FrTSyn\_00006]** dThe Sequence Counter ([SC](#page-8-11)) shall be initialized with 0.

<span id="page-17-6"></span>**[SWS\_FrTSyn\_00078]** dThe [FrTSyn](#page-8-1) module shall call FrIf\_GetGlobalTime only if FrIf\_GetState returns FRIF\_STATE\_ONLINE. This is to ensure that FrIf\_Get-GlobalTime returns valid time information, i.e. that the FlexRay communication controller is synchronous to the FlexRay global time.c*[\(RS\\_TS\\_20040,](#page-14-4) [RS\\_TS\\_20041\)](#page-14-3)*

18 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Time Synchronization principles and common wording is described in [\[5\]](#page-9-7) and [\[1\]](#page-9-3).

with the [StbM](#page-8-2) and provides all FlexRay specific functions to the [StbM](#page-8-2).

FlexRay

<span id="page-18-2"></span>**[SWS\_FrTSyn\_00058]** dOn errors and exceptions, the [FrTSyn](#page-8-1) module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20042,](#page-15-0)*

SYNC and OFS messages may share the same [FR](#page-8-12) PDU by using a multiplexed signal

For different Time Domains the same [FR](#page-8-12) PDU may be used if Time Synchronization

For different Time Domains different [FR](#page-8-12) PDUs shall be used if Time Synchronization

The usage of [CRC](#page-8-13) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle [CRC](#page-8-13) protected time synchronization messages if the receiver does not support the [CRC](#page-8-13) calculation. Hence it might be possible, that a receiver is just using the given Time Base value, without evaluating

SYNC and OFS messages can be [ICV](#page-8-10) secured. This provides the integrity and au-

The usage of a [ICV](#page-8-10) is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle [ICV](#page-8-10) secured Time Synchronization messages if the receiver does not support the [ICV](#page-8-10) calculation. Hence it might be possible, that a receiver is just using the given Time Base value without

<span id="page-18-3"></span>**[SWS\_FrTSyn\_00007]** dThe byte order for time values inside Time Synchronization

<span id="page-18-4"></span>**[SWS\_FrTSyn\_00009]** dIf the message type is 0x10, 0x20, 0x34 or 0x44 (not [ICV](#page-8-10) secured [SYNC](#page-8-14) and [OFS](#page-8-15) messages), the PayloadLength shall be 16.c*[\(RS\\_TS\\_20043,](#page-15-1)*

The length of [ICV](#page-8-10) secured messages depends on the length of the variable [FV](#page-8-8) and

<span id="page-18-5"></span>**[SWS\_FrTSyn\_00136]**{DRAFT} dIf the message type is 0x50, 0x60, 0x74 or 0x84 [\(](#page-8-10) [ICV](#page-8-10) secured [SYNC](#page-8-14) and [OFS](#page-8-15) messages), the PayloadLength shall be 18 .. 254, depending on the configured [FV](#page-8-8) length (StbMFreshnessValueLength) and the [ICV](#page-8-10) length ([FrTSynIcvTxLength](#page-86-0)).c*[\(RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20074\)](#page-16-1)*

19 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

group. The multiplexer is located in byte 0, named Type.

messages are sent by the same Time Master or Time Gateway.

messages are sent by different Time Masters or Time Gateways.

messages is "Big Endian".c*[\(RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

<span id="page-18-0"></span>**7.2.3 Error Handling**

*[SRS\\_BSW\\_00323\)](#page-16-0)*

the [CRC](#page-8-13).

evaluating the [ICV](#page-8-10).

[ICV](#page-8-10) fields.

*[RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-18-1"></span>**7.3 Message Format**

thenticity protection of these messages.

FlexRay

<span id="page-19-6"></span>**[SWS\_FrTSyn\_00110]**{DRAFT} dFor [SYNC](#page-8-14) or [OFS](#page-8-15) messages, if the [FVL](#page-8-16) field is 0, there shall be no [FV](#page-8-8) field, i.e., the [ICV](#page-8-10) field shall follow immediately, starting with byte

<span id="page-19-7"></span>**[SWS\_FrTSyn\_00111]**{DRAFT} dFor [SYNC](#page-8-14) or [OFS](#page-8-15) messages, if the [ICVL](#page-8-17) field is 0, there shall be no [ICV](#page-8-10) field, i.e., the [SYNC](#page-8-14) message shall end with byte 17.c*[\(RS\\_TS\\_-](#page-16-1)*

<span id="page-19-2"></span>**[SWS\_FrTSyn\_00010]** dTime Synchronization messages contain User Data according

<span id="page-19-3"></span>**[SWS\_FrTSyn\_00011]** dUser Data shall be read consistently from the incoming Time

<span id="page-19-4"></span>**[SWS\_FrTSyn\_00012]** dUser Data shall be written consistently to outgoing Time Syn-

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the StbM, the remaining User Data Fields

<span id="page-19-5"></span>**[SWS\_FrTSyn\_00013]** dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0 mapped to StbM\_UserDataType.userByte0 etc.). StbM\_- UserDataType.userDataLength shall be set to the Time Synchronization message

The message layout of the SYNC messages is defined by the following requirements:

• [\[SWS\\_FrTSyn\\_00014\]](#page-19-1): ["SYNC message format - not CRC protected, not ICV](#page-19-8)

• [\[SWS\\_FrTSyn\\_00015\]](#page-20-0): ["SYNC message format - CRC protected, not ICV se-](#page-20-2)

• [\[SWS\\_FrTSyn\\_00106\]](#page-20-1): ["SYNC message format - not CRC protected, ICV se-](#page-20-3)

• [\[SWS\\_FrTSyn\\_00107\]](#page-21-2): ["SYNC message format - CRC protected, ICV secured"](#page-21-3)

20 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

depending on whether the payload is [CRC](#page-8-13) protected and/or [ICV](#page-8-10) secured or not.

<span id="page-19-8"></span>**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x10 Message Type

2 7..4 D 0..15 Time Domain Id

to the given message format.c*[\(RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20045\)](#page-15-3)*

18.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

chronization messages.

<span id="page-19-0"></span>**7.3.1 SYNC message**

[secured"](#page-19-8)

[cured"](#page-20-2)

[cured"](#page-20-3)

<span id="page-19-1"></span>**[SWS\_FrTSyn\_00014]** d

1 User Byte 2 default: 0

Synchronization messages.c*[\(RS\\_TS\\_20045\)](#page-15-3)*

shall be set to 0 (default value).c*[\(RS\\_TS\\_20045\)](#page-15-3)*

type specific number of User Bytes.c*[\(RS\\_TS\\_20045\)](#page-15-3)*

*[20074\)](#page-16-1)*

FlexRay

3..0 [SC](#page-8-11) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

3..0 [SC](#page-8-11) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

<span id="page-20-3"></span>**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x50 Message Type

1 [SGW](#page-8-19) 0 = SyncToGTM

2 7..4 D 0..15 Time Domain Id

**Table 7.2: SYNC message format - CRC protected, not ICV secured**

3..0 [SC](#page-8-11) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-8) Length in bits

21 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-10) Length in bytes

1 = SyncToSubDomain

1 = SyncToSubDomain

<span id="page-20-2"></span>**Byte Bit Position Field Name Field Value Range Description** Type 0x20 Message Type [CRC](#page-8-13) 0..255 Checksum 7..4 D 0..15 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043\)](#page-15-1)*

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

16 7 reserved 0

<span id="page-20-1"></span>**[SWS\_FrTSyn\_00106]**{DRAFT} d

**Table 7.1: SYNC message format - not CRC protected, not ICV secured**

1 = SyncToSubDomain

1 [SGW](#page-8-19) 0 = SyncToGTM

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043\)](#page-15-1)*

<span id="page-20-0"></span>**[SWS\_FrTSyn\_00015]** d

FlexRay

18 [FV](#page-8-8) [FV](#page-8-8) 18+FVL [ICV](#page-8-10) [ICV](#page-8-10)

<span id="page-21-3"></span>**Byte Bit Position Field Name Field Value Range Description** Type 0x60 Message Type [CRC](#page-8-13) 0..255 Checksum 7..4 D 0..15 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-8) [FV](#page-8-8) 18+FVL [ICV](#page-8-10) [ICV](#page-8-10)

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20074\)](#page-16-1)*

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20074\)](#page-16-1)*

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

16 7 reserved 0

<span id="page-21-2"></span>**[SWS\_FrTSyn\_00107]**{DRAFT} d

**Table 7.3: SYNC message format - not CRC protected, ICV secured**

3..0 [SC](#page-8-11) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-8) Length in bits

**Table 7.4: SYNC message format - CRC protected, ICV secured**

The message layout of the OFS messages is defined by the following requirements:

• [\[SWS\\_FrTSyn\\_00079\]](#page-21-1): ["OFS message format - not CRC protected, not ICV se-](#page-21-4)

• [\[SWS\\_FrTSyn\\_00080\]](#page-22-0): ["OFS message format - CRC protected, not ICV secured"](#page-22-2)

• [\[SWS\\_FrTSyn\\_00108\]](#page-22-1): ["OFS message format - not CRC protected, ICV secured"](#page-22-3)

• [\[SWS\\_FrTSyn\\_00109\]](#page-23-0): ["OFS message format - CRC protected, ICV secured"](#page-23-1)

<span id="page-21-4"></span>22 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

depending on whether the payload is [CRC](#page-8-13) protected and/or [ICV](#page-8-10) secured or not

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-10) Length in bytes

1 = SyncToSubDomain

in bytes

in bytes

<span id="page-21-0"></span>**7.3.2 OFS message**

[cured"](#page-21-4)

<span id="page-21-1"></span>**[SWS\_FrTSyn\_00079]** d

FlexRay

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x34 Message Type

<span id="page-22-2"></span>**Byte Bit Position Field Name Field Value Range Description** Type 0x44 Message Type [CRC](#page-8-13) 0..255 Checksum 7..4 D 0..15 Time Domain Id

<span id="page-22-3"></span>**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x74 Message Type

1 [SGW](#page-8-19) 0 = SyncToGTM

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-11) 0..15 Sequence Counter

23 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

1 [SGW](#page-8-19) 0 = SyncToGTM

3..0 [SC](#page-8-11) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

**Table 7.6: OFS message format - CRC protected, not ICV secured**

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-8-11) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

**Table 7.5: OFS message format - not CRC protected, not ICV secured**

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

1 [SGW](#page-8-19) 0 = SyncToGTM

3 7..2 reserved 0

6 reserved 0 7 reserved 0

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20044\)](#page-15-2)*

3 7..2 reserved 0

6 reserved 0 7 reserved 0

<span id="page-22-1"></span>**[SWS\_FrTSyn\_00108]**{DRAFT} d

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20044\)](#page-15-2)*

1 User Byte 2 default: 0

3 7..2 reserved 0

<span id="page-22-0"></span>**[SWS\_FrTSyn\_00080]** d

FlexRay

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

**Table 7.7: OFS message format - not CRC protected, ICV secured**

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-8) Length in bits

3..0 [SC](#page-8-11) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 bit offset time value in seconds 12..15 OfsTimeNSec 32 bit offset time value in nanoseconds

**Table 7.8: OFS message format - CRC protected, ICV secured**

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-8) Length in bits

24 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-10) Length in bytes

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-10) Length in bytes

<span id="page-23-1"></span>**Byte Bit Position Field Name Field Value Range Description** Type 0x84 Message Type [CRC](#page-8-13) 0..255 Checksum 7..4 D 0..15 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-8) [FV](#page-8-8) 18+FVL [ICV](#page-8-10) [ICV](#page-8-10)

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20074\)](#page-16-1)*

18 [FV](#page-8-8) [FV](#page-8-8) 18+FVL [ICV](#page-8-10) [ICV](#page-8-10)

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20074\)](#page-16-1)*

6 reserved 0 7 reserved 0

16 7 reserved 0

<span id="page-23-0"></span>**[SWS\_FrTSyn\_00109]**{DRAFT} d

3 7..2 reserved 0

6 reserved 0 7 reserved 0

16 7 reserved 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

in bytes

in bytes

FlexRay

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time Slave

**Figure 7.1: Terminology Example**

If the FrTSyn is configured as a Time Master for Time Domain, the FrTSyn module checks on each [FrTSyn\\_MainFunction](#page-60-7) call the necessity for a Timesync message

[Figure](#page-25-0) [7.2](#page-25-0) illustrates how FrTSyn determines if (immediate and cyclic) message trans-

25 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-24-0"></span>**7.4 Acting as Time Master**

transmission for that Time Domain.

mission of a Timesync message is required.

for another Time Base.

munication network, being a source for this Time Base.

FlexRay

<span id="page-25-0"></span>**Figure 7.2: Timesync Message Transmission**

26 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-26-4"></span>**[SWS\_FrTSyn\_00018]** dA Time Synchronization message sequence consists of a

<span id="page-26-1"></span>**[SWS\_FrTSyn\_00019]** dFor each configured Time Master (refer to [FrTSynGlobal-](#page-80-1)

• and the associated cyclicMsgResumeCounter is equal or less than 0,

then the FrTSyn module shall periodically transmit SYNC messages with the cycle [FrTSynGlobalTimeTxPeriod](#page-81-0) including the time value, which will be valid at the

The cyclic transmission shall be started in the earliest possible [FrT-](#page-60-7)[Syn\\_MainFunction](#page-60-7) call once the requirements above are fulfilled.

• In the next [FrTSyn\\_MainFunction](#page-60-7), because GLOBAL\_TIME\_BASE is set out-

• In the current [FrTSyn\\_MainFunction](#page-60-7), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-60-7)

[tion](#page-60-7)). For details on immediate transmission refer to chapter [7.4.5.](#page-30-0)

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_NOT\\_SUPPORTED](#page-81-2)

• [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_NOT\\_SUPPORTED](#page-81-3)

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_NOT\\_SUPPORTED](#page-81-2)

• [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_SUPPORTED](#page-81-4)

protected and not ICV authenticated).c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043\)](#page-15-1)*

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_SUPPORTED](#page-81-5)

• [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_NOT\\_SUPPORTED](#page-81-3)

then the message type of the [SYNC](#page-8-14) message shall be 0x10 (i.e., SYNC message not

then the message type of the [SYNC](#page-8-14) message shall be 0x20 (i.e., SYNC message CRC

27 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-26-0"></span>**7.4.1 SYNC message processing**

[TimeMaster](#page-80-1)) if

SYNC message per Time Domain.c*[\(RS\\_TS\\_20043\)](#page-15-1)*

start of the next FlexRay cycle 0 and User Data.

side the [FrTSyn\\_MainFunction](#page-60-7).

CRC protected and not ICV authenticated).

<span id="page-26-3"></span>**[SWS\_FrTSyn\_00112]**{DRAFT} dIf

c*[\(RS\\_TS\\_20039,](#page-14-5) [RS\\_TS\\_20043\)](#page-15-1)*

**Note:** "earliest possible" means:

<span id="page-26-2"></span>**[SWS\_FrTSyn\_00021]** dIf

If

**Note:** Refer to figure [9.1](#page-63-2) for the sequence diagram of a Time Master.

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

• and [FrTSynGlobalTimeTxPeriod](#page-81-0) is unequal to 0

FlexRay

then the message type of the [SYNC](#page-8-14) message shall be 0x50 (i.e., SYNC message not

then the message type of the [SYNC](#page-8-14) message shall be 0x60 (i.e., SYNC message CRC protected and ICV authenticated).c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-27-3"></span>**[SWS\_FrTSyn\_00022]** dAn offset message sequence consists of an OFS message

<span id="page-27-1"></span>**[SWS\_FrTSyn\_00023]** dFor each configured Time Master ([FrTSynGlobalTimeMas-](#page-80-1)

• and the associated cyclicMsgResumeCounter is equal or less than 0,

[SynGlobalTimeTxPeriod](#page-81-0)) including the Offset Time value and User Data,

then the FrTSyn module shall periodically transmit OFS messages with the cycle [FrT-](#page-81-0)

The cyclic transmission shall be started in the earliest possible [FrTSyn\\_MainFunc](#page-60-7)[tion](#page-60-7) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20039,](#page-14-5) [RS\\_TS\\_20044\)](#page-15-2)*

• In the next [FrTSyn\\_MainFunction](#page-60-7), because GLOBAL\_TIME\_BASE is set out-

• In the current [FrTSyn\\_MainFunction](#page-60-7), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-60-7)

[tion](#page-60-7)). For details on immediate transmission refer to chapter [7.4.5\)](#page-30-0).

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_NOT\\_SUPPORTED](#page-81-2)

• and [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_NOT\\_SUPPORTED](#page-81-3)

then the message type of the [OFS](#page-8-15) message shall be 0x34 (i.e., OFS message not

28 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_SUPPORTED](#page-81-5)

• [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_SUPPORTED](#page-81-4)

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

• and [FrTSynGlobalTimeTxPeriod](#page-81-0) is unequal to 0

CRC protected, but ICV authenticated).

<span id="page-27-0"></span>**7.4.2 OFS message processing**

per Time Domain.c*[\(RS\\_TS\\_20044\)](#page-15-2)*

**Note:** "earliest possible" means:

<span id="page-27-2"></span>**[SWS\_FrTSyn\_00025]** d

If

If

side the [FrTSyn\\_MainFunction](#page-60-7).

CRC protected and not ICV authenticated)

If

[ter](#page-80-1)) if

FlexRay

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_NOT\\_SUPPORTED](#page-81-2)

• and [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_SUPPORTED](#page-81-4)

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_SUPPORTED](#page-81-5)

• [FrTSynGlobalTimeTxIcvSecured](#page-81-1) is set to [ICV\\_SUPPORTED](#page-81-5)

• and [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_SUPPORTED](#page-81-4)

CRC and ICV authenticated)c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20074\)](#page-16-1)*

protected and ICV not authenticated)

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20044\)](#page-15-2)*

CRC and ICV authenticated)

<span id="page-28-0"></span>**7.4.3 Transmission mode**

*[20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

<span id="page-28-1"></span>**7.4.4 Debounce Time**

*[RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

If

<span id="page-28-4"></span>**[SWS\_FrTSyn\_00113]**{DRAFT} dIf

then the message type of the [OFS](#page-8-15) message shall be 0x44 (i.e., OFS message CRC

• and [FrTSynGlobalTimeTxCrcSecured](#page-80-2) is set to [CRC\\_NOT\\_SUPPORTED](#page-81-3)

then the message type of the [OFS](#page-8-15) message shall be 0x74 (i.e., OFS message without

then the message type of the [OFS](#page-8-15) message shall be 0x84 (i.e., OFS message with

<span id="page-28-2"></span>**[SWS\_FrTSyn\_00026]** dIf [FrTSyn\\_SetTransmissionMode\(Controller,](#page-55-2) [Mode\)](#page-55-2)is called and parameter [Mode](#page-55-6) equals [FRTSYN\\_TX\\_OFF](#page-54-9), all transmit requests from FrTSyn shall be omitted on this FlexRay channel.c*[\(RS\\_TS\\_20039,](#page-14-5) [RS\\_TS\\_-](#page-15-1)*

<span id="page-28-3"></span>**[SWS\_FrTSyn\_00027]** dIf [FrTSyn\\_SetTransmissionMode\(Controller,](#page-55-2) [Mode\)](#page-55-2) is called and parameter [Mode](#page-55-6) equals [FRTSYN\\_TX\\_ON](#page-54-10), all transmit requests from FrTSyn on this FlexRay channel shall be able to be transmitted.c*[\(RS\\_TS\\_20039,](#page-14-5)*

The FrTSyn debounces FlexRay Tx PDUs of a Time Master to avoid bursts of Timesync

For each Tx PDU the FrTSyn maintains a debounce counter debounceCounter. On each transmission of a Timesync message the debounceCounter is (re-)loaded by the configured debounce time [FrTSynGlobalTimeDebounceTime](#page-80-3). The debounce-Counter is decremented in each FrTSyn main cycle. Transmission of the same PDU can only be triggered, if the debounceCounter has reached the value 0. Refer also

29 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

to the overall sequence for the Timesync message transmission in [Figure](#page-25-0) [7.2.](#page-25-0)

messages on the bus (e.g. if immediate transmission is enabled).

FlexRay

The FrTSyn does not support sharing of PDUs across domains and busses, i.e. same

<span id="page-29-0"></span>**[SWS\_FrTSyn\_00084]**{OBSOLETE} dIf [FrTSynGlobalTimeDebounceTime](#page-80-3) is greater than 0 for a Time Base, FrTSyn shall always do debouncing for the corresponding Timesync PDUs as described below, otherwise FrTSyn shall not do any

then the FrTSyn shall set the PDU specific debounceCounter to [FrTSynGlobal-](#page-80-3)

• for a Tx Pdu, which is configured for immediate transmission, FrIf\_Transmit

• and for a Tx Pdu, which is configured for decoupled transmission, [FrTSyn\\_-](#page-57-4)

• and the debounceCounter for the corresponding Timesync PDU is greater than

• and the debounceCounter for the corresponding Timesync PDU is greater than

then FrTSyn shall defer the actual transmission of the Timesync message until de-

**Rationale:** While debouncing a new transmission request should not get lost.

• and a deferred SYNC or OFS message transmission request is pending

30 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

then the FrTSyn shall decrement the debounceCounter value by [FrTSynMainFunc-](#page-68-0)

[tionPeriod](#page-68-0) on each invocation of [FrTSyn\\_MainFunction](#page-60-7).c*[\(RS\\_TS\\_20039\)](#page-14-5)*

PDU ID shall not be used for different time domains.

• [FrTSynGlobalTimeDebounceTime](#page-80-3) is greater than 0

**Note:** A Timesync PDU is considered to be successfully sent, if

• [FrTSynGlobalTimeDebounceTime](#page-80-3) is greater than 0

• [FrTSynGlobalTimeDebounceTime](#page-80-3) is greater than 0

• and a transmission of a TimeSync message is requested,

• [FrTSynGlobalTimeDebounceTime](#page-80-3) is greater than 0

bounceCounter is equal or less than 0c*[\(RS\\_TS\\_20039\)](#page-14-5)*

• and the corresponding Timesync PDU has been successfully sent,

<span id="page-29-1"></span>**[SWS\_FrTSyn\_00085]** dIf for a Time Domain

[TimeDebounceTime](#page-80-3).c*[\(RS\\_TS\\_20039\)](#page-14-5)*

[TriggerTransmit](#page-57-4) returns E\_OK.

<span id="page-29-3"></span>**[SWS\_FrTSyn\_00169]** dIf for a Time Domain

<span id="page-29-2"></span>**[SWS\_FrTSyn\_00086]** dIf for a Time Domain

<span id="page-29-4"></span>**[SWS\_FrTSyn\_00170]** dIf for a Time Domain

debouncing.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

returns E\_OK,

0,

0

FlexRay

• and a new immediate or cyclic transmission of a SYNC or OFS message is re-

then the FrTSyn shall discard the pending request for that Time Domain.c*[\(RS\\_TS\\_-](#page-14-5)*

**Rationale:** While debouncing there is no queuing of multiple transmission requests.

In addition to the cyclic Timesync message transmission an immediate message transmission might be required. Refer also to the overall sequence for the Timesync mes-

<span id="page-30-1"></span>**[SWS\_FrTSyn\_00087]** dIf [FrTSynImmediateTimeSync](#page-82-0) is set to TRUE for a Time Base, FrTSyn shall check on each [FrTSyn\\_MainFunction](#page-60-7) call by calling StbM\_- GetTimeBaseUpdateCounter, if the timeBaseUpdateCounter of the corre-

then FrTSyn shall trigger an immediate transmission of Time Synchronization mes-

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus or

<span id="page-30-3"></span>**[SWS\_FrTSyn\_00089]**{OBSOLETE} dIf [FrTSynImmediateTimeSync](#page-82-0) is set to TRUE, cyclicMsgResumeCounter and [FrTSynCyclicMsgResumeTime](#page-80-4) shall be

In addition to the actual trigger condition for an immediate transmission (refer to [\[SWS\\_FrTSyn\\_00088\]](#page-30-2) above) the parameter [FrTSynCyclicMsgResumeTime](#page-80-4) needs to be considered for immediate transmission. Refer also to the trigger condition for cyclic Timesync message transmissions (refer to [\[SWS\\_FrTSyn\\_00019\]](#page-26-1) and

Two main scenarios are relevant for configuration of [FrTSynCyclicMsgResumeTime](#page-80-4)

31 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

gered by the change of the timeBaseUpdateCounter.

• With [FrTSynCyclicMsgResumeTime](#page-80-4) and [FrTSynGlobalTimeTxPeriod](#page-81-0) both being configured as zero, a single shot mode is achieved that is solely trig-

**Note:** The debounceCounter as described in [7.4.4](#page-28-1) shall always be considered.

• and the timeBaseUpdateCounter of a Time Base has changed

• and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set,

quested,

The latest request is the best one.

sage transmission in [Figure](#page-25-0) [7.2.](#page-25-0)

<span id="page-30-2"></span>**[SWS\_FrTSyn\_00088]** dIf

StbM\_GetCurrentTime.

considered.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

[\[SWS\\_FrTSyn\\_00023\]](#page-27-1), respectively) .

<span id="page-30-0"></span>**7.4.5 Immediate Time Synchronization**

sponding Time Base has changed.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

• [FrTSynImmediateTimeSync](#page-82-0) is set to TRUE

sages for the corresponding Time Base.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

*[20039\)](#page-14-5)*

FlexRay

• With [FrTSynCyclicMsgResumeTime](#page-80-4) greater than [FrTSynGlobalTimeTx-](#page-81-0)

**–** While Timesync messages are received from the Time Master side, the Timesync messages on the sub-busses are only triggered by immediate transmission (cyclic transmission is suspended while cyclicMsgResume-

**–** If no Timesync messages from the Time Master side are received anymore and a timeout is detected, cyclic transmission takes over (cyclic transmission no longer suspended because cyclicMsgResumeCounter has elapsed)

**–** If reception of Timesync messages from the Time Master side resumes, the Timesync messages on the sub-busses are again triggered by immediate transmission (cyclic transmission is again suspended by running

• and an immediate SYNC or OFS message (refer to [\[SWS\\_FrTSyn\\_00088\]](#page-30-2)) is

then the FrTSyn shall set the counter cyclicMsgResumeCounter to [FrTSyn-](#page-80-4)

<span id="page-31-2"></span>**[SWS\_FrTSyn\_00093]** dIf for a Time Domain the cyclicMsgResumeCounter is greater than 0, then the FrTSyn shall discard cyclic Timesync message transmission

<span id="page-31-3"></span>**[SWS\_FrTSyn\_00161]** dIf for a Time Domain the cyclicMsgResumeCounter is greater than 0, then the FrTSyn shall decrement the cyclicMsgResumeCounter of the corresponding Time Domain by [FrTSynMainFunctionPeriod](#page-68-0) on each invoca-

<span id="page-31-1"></span>**[SWS\_FrTSyn\_00091]** dIf the cyclicMsgResumeCounter is decremented to 0 or below, then the FrTSyn shall resume cyclic Timesync message transmission within the [FrTSyn\\_MainFunction](#page-60-7) call by requesting either a SYNC or an OFS message

**Note:** [\[SWS\\_FrTSyn\\_00091\]](#page-31-1) is to ensure, that the first cyclic transmission is requested in the same main function call in which also cyclicMsgResumeCounter reaches 0 (refer to term "earliest possible" main function in [\[SWS\\_FrTSyn\\_00019\]](#page-26-1) and [\[SWS\\_FrTSyn\\_00023\]](#page-27-1). If the message is actually transmitted also depends on the

32 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[CyclicMsgResumeTime](#page-80-4) for the corresponding Time Domain.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

[Period](#page-81-0) a hold-over scenario in a Time Gateway can be configured:

Counter is running).

cyclicMsgResumeCounter)

• [FrTSynImmediateTimeSync](#page-82-0) is set to TRUE

• and [FrTSynCyclicMsgResumeTime](#page-80-4) is greater than 0

<span id="page-31-0"></span>**[SWS\_FrTSyn\_00090]** dIf for a Time Domain

requests for that Time Domain.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

tion of [FrTSyn\\_MainFunction](#page-60-7).c*[\(RS\\_TS\\_20039\)](#page-14-5)*

transmission.c*[\(RS\\_TS\\_20039\)](#page-14-5)*

debounceCounter.

sent,

FlexRay

<span id="page-32-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

shall perform the following steps to distribute the Synchronized Time Base:

2. Protect the following two steps against interruptions:

rentVirtualLocalTime

<span id="page-32-1"></span>**7.4.6.1 Global Time Calculation**

StbM\_GetCurrentTime

Time

ond portion of T0)

multiple ways, e.g., by calculating

FlexRay parameter configuration)

Length and FrIf\_GetMacroticksPerCycle.

architectures or

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

<span id="page-32-2"></span>**[SWS\_FrTSyn\_00028]** dThe transmitter of a Synchronized Time Base (Time Master)

1. Retrieve current Synchronized Time Base's Time Tuple as [TSYNC;T0VLT] via

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

3. Calculate the (future) time value of the Time Base at the start of the next FlexRay cycle by T0 = TSYNC + (T1VLT - T0VLT) + (64 - currentCycle) \* CycleLength -

4. Calculate SyncTimeSec (second portion of T0) and SyncTimeNSec (nanosec-

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time in an atomic way, otherwise any delay

**Note:** If the calculation is done on an integer basis the rounding error of the term ( CycleLength / MacroticksPerCycle) needs to be minimized. This can be done in

• ((CycleLength \* currentMacroticks) / MacroticksPerCycle) on 64 bit

• ((((CycleLength \* 256) / MacroticksPerCycle) \* currentMacroticks) / 256) on 32 bit architectures (multiplication by 256 is acceptable for any possible

CycleLength and MacroticksPerCycle are retrieved via FrIf\_GetCycle-

33 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

(CycleLength / MacroticksPerCycle) \* currentMacroticks

**Note:** Refer to figure [9.1](#page-63-2) for the Time Master sequence of actions.

between them will worsen the precision by the amount of the delay.

FlexRay

<span id="page-33-8"></span>**[SWS\_FrTSyn\_00029]** dThe transmitter of an Offset Time Base (Time Master) shall

<span id="page-33-7"></span>**[SWS\_FrTSyn\_00020]** dThe [SGW](#page-8-19) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the [SGW](#page-8-19) value shall be SyncToGTM. Otherwise the

<span id="page-33-3"></span>**[SWS\_FrTSyn\_00030]** dA Sequence Counter ([SC](#page-8-11)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 on every transmission request of a SYNC or OFS message. It shall wrap around at 15 to 0 again.

<span id="page-33-4"></span>**[SWS\_FrTSyn\_00031]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8) shall be used to calculate the [CRC](#page-8-13), if configured.

<span id="page-33-5"></span>**[SWS\_FrTSyn\_00035]** dThe DataID shall be calculated as DataID = Data IDList[SC], where DataIDList is given by configuration for each message type (refer to [FrTSynGlobalTimeSyncDataIDList](#page-75-1) and [FrTSynGlobalTimeOfs-](#page-78-1)

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-33-6"></span>**[SWS\_FrTSyn\_00036]** dThe [CRC](#page-8-13) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

34 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[SGW](#page-8-19) value shall be set to SyncToSubDomain.c*[\(RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

perform the following steps to distribute the Offset Time Base:

2. Write second portion of the Offset Time to OfsTimeSec

3. Write nanosecond portion of the Offset Time to OfsTimeNSec

1. Retrieve current Offset Time via StbM\_GetOffset

c*[\(RS\\_TS\\_20044\)](#page-15-2)*

<span id="page-33-0"></span>**7.4.6.2 SGW Calculation**

<span id="page-33-2"></span>**7.4.6.4 CRC Calculation**

<span id="page-33-1"></span>**7.4.6.3 Sequence Counter Calculation**

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

of data elements of Time Synchronization messages.

c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

[DataIDList](#page-78-1)).c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

FlexRay

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of FV referenced in

• and the configured truncated [FV](#page-8-8) length (StbMFreshnessValueTruncLength)

• and the configured truncated [FV](#page-8-8) length (StbMFreshnessValueTruncLength)

the Time Master shall call StbM\_GetTxFreshnessTruncData to obtain the [FV](#page-8-8) and the truncated [FV](#page-8-8) by using the StbMFreshnessValueId (referenced via the [FrTSyn-](#page-87-0)

Note: Having the configured truncated [FV](#page-8-8) length (StbMFreshnessValueTruncLength) > FV length (StbMFreshnessValueLength) in StbM is not a valid con-

<span id="page-34-3"></span>**[SWS\_FrTSyn\_00116]**{DRAFT} dWhen the [FV](#page-8-8) is not referenced (refer [FrTSynIcv-](#page-87-0)[GenerationFvIdRef](#page-87-0)), the Time Master shall not include the [FV](#page-8-8) in the [ICV](#page-8-10) generation

<span id="page-34-4"></span>**[SWS\_FrTSyn\_00117]**{DRAFT} dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct the [SYNC](#page-8-14)/[OFS](#page-8-15) message with [FV](#page-8-8) and use the full [FV](#page-8-8) in the [ICV](#page-8-10)

<span id="page-34-5"></span>**[SWS\_FrTSyn\_00118]**{DRAFT} dIf StbM\_GetTxFreshnessTruncData returns E\_OK, the Time Master shall construct the [SYNC](#page-8-14)/ [OFS](#page-8-15) message with truncated [FV](#page-8-8) and

<span id="page-34-6"></span>**[SWS\_FrTSyn\_00119]**{DRAFT} dWhen StbM\_GetTxFreshness or StbM\_Get-TxFreshnessTruncData return a non-recoverable error code (i.e, E\_NOT\_OK), then

• stop the [ICV](#page-8-10) generation and set the [FVL](#page-8-16) and the [ICVL](#page-8-17) to 0 in the [SYNC](#page-8-14)/[OFS](#page-8-15)

• call Det\_ReportRuntimeError with parameter ErrorId set to [FRTSYN\\_E\\_-](#page-52-7)

35 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

the Time Master shall call StbM\_GetTxFreshness to obtain the [FV](#page-8-8) by using the StbMFreshnessValueId (referenced via the [FrTSynIcvGenerationFvIdRef](#page-87-0) pa-

• the [FV](#page-8-8) is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-87-0)),

is equal to the FV length (StbMFreshnessValueLength),

• the [FV](#page-8-8) is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-87-0)),

< FV length (StbMFreshnessValueLength),

[IcvGenerationFvIdRef](#page-87-0) parameter).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

and neither in the [SYNC](#page-8-14)/[OFS](#page-8-15) message.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

use the full [FV](#page-8-8) in the [ICV](#page-8-10) generation.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

[FRESHNESSFAILURE](#page-52-7) (refer [\[SWS\\_FrTSyn\\_91000\]](#page-52-6)),

<span id="page-34-0"></span>**7.4.6.5 ICV Calculation**

rameter).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

generation.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

the Time Master shall:

message,

figuration.

<span id="page-34-1"></span>**[SWS\_FrTSyn\_00114]**{DRAFT} dWhen:

<span id="page-34-2"></span>**[SWS\_FrTSyn\_00115]**{DRAFT} dWhen:

each Time Domain.

FlexRay

• call IdsM\_SetSecurityEventWithContextData with parameter EventId set to [SEV\\_TSYN\\_FR\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-51-5) (refer

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of [CSM](#page-8-6) job used for [ICV](#page-8-10)

<span id="page-35-0"></span>**[SWS\_FrTSyn\_00120]**{DRAFT} dIf [FrTSynIcvGenerationBase](#page-86-1) for the Time Domain is configured to [ICV\\_MAC](#page-86-2), the Time Master shall call Csm\_MacGenerate to gen-

<span id="page-35-1"></span>**[SWS\_FrTSyn\_00121]**{DRAFT} dIf [FrTSynIcvGenerationBase](#page-86-1) for the Time Domain is configured to [ICV\\_SIGNATURE](#page-86-3), the Time Master shall call Csm\_Signature-

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The [CSM](#page-8-6) job used to generate the [ICV](#page-8-10) can be configured to synchronous or asynchronous behavior. The [ICV](#page-8-10) generation timeout observation should be disabled, when

<span id="page-35-2"></span>**[SWS\_FrTSyn\_00122]**{DRAFT} dIf [FrTSynIcvGenerationTimeout](#page-86-4) is set to 0, the

the [CSM](#page-8-6) job used to generate the [ICV](#page-8-10), is configured in synchronous behavior.

Time Master shall not do [ICV](#page-8-10) generation timeout monitoring.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

• [FrTSynIcvGenerationTimeout](#page-86-4) is set to any value greater than 0,

• and Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK,

• [FrTSynIcvGenerationTimeout](#page-86-4) is set to any value greater than 0,

• the callback [FrTSyn\\_IcvGenerationIndication](#page-58-3) is called,

<span id="page-35-5"></span>**[SWS\_FrTSyn\_00125]**{DRAFT} dIf one of the following conditions is true:

the Time Master shall start the [FrTSynIcvGenerationTimeout](#page-86-4).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

the Time Master shall stop the [FrTSynIcvGenerationTimeout](#page-86-4).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

• the authentication build counter has reached the configuration value [FrTSynTx-](#page-87-1)

• the verification of the ICV has returned a non-recoverable error such as returning

• [FrTSynIcvGenerationTimeout](#page-86-4) expires before the notification of the [FrT-](#page-58-3)

36 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[\[SWS\\_FrTSyn\\_00103\]](#page-51-2))

erate the [ICV](#page-8-10) value.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

it does not require further calls to [CSM](#page-8-6)).

<span id="page-35-3"></span>**[SWS\_FrTSyn\_00123]**{DRAFT} dIf:

<span id="page-35-4"></span>**[SWS\_FrTSyn\_00124]**{DRAFT} dIf:

[AuthenticationBuildAttempts](#page-87-1),

[Syn\\_IcvGenerationIndication](#page-58-3) callback

E\_NOT\_OK or KEY\_FAILURE,

Generate to generate the [ICV](#page-8-10) value.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

generation.

FlexRay

• stop the [ICV](#page-8-10) generation and set the [FVL](#page-8-16) and the [ICVL](#page-8-17) to 0 in the [SYNC](#page-8-14)/[OFS](#page-8-15)

• and call IdsM\_SetSecurityEventWithContextData with parameter EventId set to [SEV\\_TSYN\\_FR\\_ICV\\_GENERATION\\_FAILED](#page-51-6) (refer

<span id="page-36-2"></span>**[SWS\_FrTSyn\_00126]**{DRAFT} dWith the notification of the [FrTSyn\\_IcvGenera](#page-58-3)[tionIndication](#page-58-3) callback, the Time Master shall add the generated [ICV](#page-8-10) to the

<span id="page-36-3"></span>**[SWS\_FrTSyn\_00127]**{DRAFT} dWhen the FV is referenced (refer [FrTSynIcvGen](#page-87-0)[erationFvIdRef](#page-87-0)), then the Time Master shall notify the successful transmission of the [SYNC](#page-8-14)/[OFS](#page-8-15) message to [FVM](#page-8-9) by calling StbM\_SPduTxConfirmation.c*[\(RS\\_TS\\_-](#page-16-1)*

<span id="page-36-4"></span>**[SWS\_FrTSyn\_00153]**{DRAFT} dFor every transmission of messages of type 0x50, 0x60, 0x74 and 0x84, the Time Master shall shall maintain an authentication build counter (refer to [FrTSynTxAuthenticationBuildAttempts](#page-87-1)).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-36-5"></span>**[SWS\_FrTSyn\_00154]**{DRAFT} dUpon the initial processing of messages of type 0x50, 0x60, 0x74 and 0x84 (i.e., upon the first attempt of a freshness value and ICV generation for each received message) the Time Master shall set the authentica-

<span id="page-36-6"></span>**[SWS\_FrTSyn\_00155]**{DRAFT} dIf StbM\_GetTxFreshness or StbM\_Get-TxFreshnessTruncData return a recoverable error code (e.g., STBM\_E\_BUSY), then the Time Master shall increment the authentication build counter.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-36-7"></span>**[SWS\_FrTSyn\_00156]**{DRAFT} dIf Csm\_MacGenerate or Csm\_SignatureGenerate return a recoverable error code (e.g., E\_BUSY, QUEUE\_FULL), then the Time Mas-

• and the authentication build counter has not yet reached the configuration value

then the Time Master shall retry the freshness attempt and the ICV calculation in the

<span id="page-36-1"></span>**[SWS\_FrTSyn\_00037]** dFor each transmission of a Time Synchronization message

37 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

ter shall increment the authentication build counter.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

• the generation of the authenticated message has failed

[FrTSynTxAuthenticationBuildAttempts](#page-87-1),

the FrTSyn module shall assemble the message as follows:

next call of [FrTSyn\\_MainFunction](#page-60-7).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

then the Time Master shall

[\[SWS\\_FrTSyn\\_00103\]](#page-51-2)).

tion build counter to 0.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-36-8"></span>**[SWS\_FrTSyn\_00171]**{DRAFT} dIf

<span id="page-36-0"></span>**7.4.6.6 Message Assembling**

[SYNC](#page-8-14)/[OFS](#page-8-15) message and transmit it.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

message,

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

*[20074\)](#page-16-1)*

FlexRay

• Copy currentCycle (refer to [\[SWS\\_FrTSyn\\_00028\]](#page-32-2)) to [FCNT](#page-8-18) (for SYNC mes-

• Fetch the [FV](#page-8-8) (configuration dependent) and append the [FVL](#page-8-16), [ICVL](#page-8-17) and [FV](#page-8-8) in the

• Calculate the [ICV](#page-8-10) (configuration dependent) and append it in the appropriate

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-37-2"></span>**[SWS\_FrTSyn\_00038]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x20 / 0x60 and a correct CRC value if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_VALIDATED](#page-91-0).

<span id="page-37-4"></span>**[SWS\_FrTSyn\_00039]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_NOT\\_VALI-](#page-91-1)

<span id="page-37-5"></span>**[SWS\_FrTSyn\_00040]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 or 0x20 / 0x60 if [FrTSynRxCrcValidated](#page-90-1) is configured to

<span id="page-37-3"></span>**[SWS\_FrTSyn\_00081]** dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 or a SYNC message with Type equal to 0x20 / 0x60 and a correct CRC value if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_OPTIONAL](#page-91-3).

<span id="page-37-6"></span>**[SWS\_FrTSyn\_00128]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured to [ICV\\_VERIFIED](#page-92-0), [FrTSyn](#page-8-1) shall perform ICV verification for [SYNC](#page-8-14) messages with

38 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

segment of a communication network, being a consumer for this Time Base.

• Copy all data to the appropriate position within the related message

• Calculate [CRC](#page-8-13) (configuration dependent)

position within the related message

<span id="page-37-0"></span>**7.5 Acting as Time Slave**

<span id="page-37-1"></span>**7.5.1 SYNC message processing**

c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043\)](#page-15-1)*

[CRC\\_IGNORED](#page-91-2).c*[\(RS\\_TS\\_20043\)](#page-15-1)*

c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043\)](#page-15-1)*

[ICV](#page-8-10) value (Message type: 0x50, 0x60).

[DATED](#page-91-1).c*[\(RS\\_TS\\_20043\)](#page-15-1)*

c*[\(RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044,](#page-15-2) [RS\\_TS\\_20074\)](#page-16-1)*

appropriate position within the related message

• Calculate [SC](#page-8-11)

• Calculate [SGW](#page-8-19)

sage)

FlexRay

The [FrTSyn](#page-8-1) shall consider ICV verification as failed for [SYNC](#page-8-14) messages without [ICV](#page-8-10)

<span id="page-38-6"></span>**[SWS\_FrTSyn\_00129]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured to [ICV\\_NOT\\_VERIFIED](#page-91-5), the [FrTSyn](#page-8-1) shall not perform the ICV verification and the

The [FrTSyn](#page-8-1) shall consider ICV verification as failed for [SYNC](#page-8-14) messages with [ICV](#page-8-10)

<span id="page-38-7"></span>**[SWS\_FrTSyn\_00130]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured

The [FrTSyn](#page-8-1) shall ignore the [ICV](#page-8-10) in [SYNC](#page-8-14) messages with [ICV](#page-8-10) (Message type: 0x50,

<span id="page-38-8"></span>**[SWS\_FrTSyn\_00131]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured to [ICV\\_OPTIONAL](#page-91-7), the [FrTSyn](#page-8-1) shall perform ICV verification for [SYNC](#page-8-14) messages with

The [FrTSyn](#page-8-1) shall not perform ICV verification for [SYNC](#page-8-14) messages without [ICV](#page-8-10) (Mes-

<span id="page-38-1"></span>**[SWS\_FrTSyn\_00041]** dFor valid SYNC messages a new Time Tuple, consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime.

<span id="page-38-2"></span>**[SWS\_FrTSyn\_00042]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x44/0x84 and a correct CRC value if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_VALIDATED](#page-91-0).

<span id="page-38-4"></span>**[SWS\_FrTSyn\_00043]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x34/0x74 if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_NOT\\_VALI-](#page-91-1)

<span id="page-38-5"></span>**[SWS\_FrTSyn\_00044]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x34/0x74 or 0x44/0x84 if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_IGNORED](#page-91-2).

<span id="page-38-3"></span>**[SWS\_FrTSyn\_00082]** dThe [FrTSyn](#page-8-1) shall only accept an OFS message with Type equal to 0x34/0x74 or an OFS message with Type equal to 0x44/0x84 and a correct CRC value if [FrTSynRxCrcValidated](#page-90-1) is configured to [CRC\\_OPTIONAL](#page-91-3).

39 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[SYNC](#page-8-14) messages shall not contain an [ICV](#page-8-10) value (Message type: 0x10, 0x20).

to [ICV\\_IGNORED](#page-91-6), [FrTSyn](#page-8-1) shall not perform the ICV verification.

(Message type: 0x10, 0x20).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

(Message type: 0x50, 0x60).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

0x60).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

[ICV](#page-8-10) (Message type: 0x50, 0x60).

<span id="page-38-0"></span>**7.5.2 OFS message processing**

c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20044\)](#page-15-2)*

c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20044\)](#page-15-2)*

[DATED](#page-91-1).c*[\(RS\\_TS\\_20044\)](#page-15-2)*

c*[\(RS\\_TS\\_20044\)](#page-15-2)*

sage type: 0x10, 0x20).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

c*[\(RS\\_TS\\_20040,](#page-14-4) [RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043\)](#page-15-1)*

FlexRay

<span id="page-39-4"></span>**[SWS\_FrTSyn\_00132]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured to [ICV\\_VERIFIED](#page-92-0), [FrTSyn](#page-8-1) shall perform ICV verification for [OFS](#page-8-15) messages with [ICV](#page-8-10)

The [FrTSyn](#page-8-1) shall consider ICV verification as failed for [OFS](#page-8-15) messages without [ICV](#page-8-10)

<span id="page-39-5"></span>**[SWS\_FrTSyn\_00133]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured to [ICV\\_NOT\\_VERIFIED](#page-91-5), the [FrTSyn](#page-8-1) shall not perform the ICV verification and the

The [FrTSyn](#page-8-1) shall consider ICV verification as failed for [OFS](#page-8-15) messages with [ICV](#page-8-10) (Mes-

<span id="page-39-6"></span>**[SWS\_FrTSyn\_00134]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured

The [FrTSyn](#page-8-1) shall ignore the [ICV](#page-8-10) in [OFS](#page-8-15) messages with [ICV](#page-8-10) (Message type: 0x74,

<span id="page-39-7"></span>**[SWS\_FrTSyn\_00135]**{DRAFT} dIf [FrTSynRxIcvVerificationType](#page-91-4) is configured to [ICV\\_OPTIONAL](#page-91-7), the [FrTSyn](#page-8-1) shall perform ICV verification for [OFS](#page-8-15) messages with

The [FrTSyn](#page-8-1) shall not perform ICV verification for [OFS](#page-8-15) messages without [ICV](#page-8-10) (Mes-

<span id="page-39-2"></span>**[SWS\_FrTSyn\_00045]** dFor valid OFS messages a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, shall be calculated (according [\[SWS\\_FrTSyn\\_00047\]](#page-40-3)) and forwarded to the StbM module via

This chapter describes the workflow how the items of a Time Synchronization message

<span id="page-39-3"></span>**[SWS\_FrTSyn\_00046]** dThe receiver of a Synchronized Time Base shall perform the

1. On SYNC message RX indication (or in the subsequent MainFunction call) store

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

40 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

StbM\_BusSetGlobalTime.c*[\(RS\\_TS\\_20040,](#page-14-4) [RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20044\)](#page-15-2)*

<span id="page-39-0"></span>**7.5.3 Validation and Disassembling of Time Synchronization Messages**

will be validated (1st step) and how the message will be disassembled (2nd step).

[OFS](#page-8-15) messages shall not contain an [ICV](#page-8-10) value (Message type: 0x34, 0x44).

to [ICV\\_IGNORED](#page-91-6), [FrTSyn](#page-8-1) shall not perform the ICV verification.

value (Message type: 0x74, 0x84).

(Message type: 0x34, 0x44).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

sage type: 0x74, 0x84).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

0x84).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

[ICV](#page-8-10) (Message type: 0x74, 0x84).

<span id="page-39-1"></span>**7.5.3.1 Global Time Calculation**

Time

following steps to assemble the Synchronized Time Base:

2. Protect the following two steps against interruptions:

received time value T0 (SyncTimeSec, SyncTimeNSec)

sage type: 0x34, 0x44).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

FlexRay

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

(a) T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

(b) If currentCycle is greater or equal than the retrieved [FCNT](#page-8-18) value from the transmitter (Time Master), then the calculated value T1 shall be subtracted by 64 times the FlexRay cycle duration: T1 = T1 - (CycleLength \* 64)

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time atomic, otherwise any delay between

**Note:** In order to minimize rounding errors for the term (CycleLength / Macrotick-PerCycle) in case of integer calculation refer to note below [\[SWS\\_FrTSyn\\_00028\]](#page-32-2).

<span id="page-40-3"></span>**[SWS\_FrTSyn\_00047]** dThe receiver of an Offset Time Base shall perform the follow-

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLo-

<span id="page-40-2"></span>**[SWS\_FrTSyn\_00094]** dIf the [SGW](#page-8-19) value (SYNC and OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Oth-

[Figure](#page-41-1) [7.3](#page-41-1) illustrates the Sequence Counter validation of a Time Slave for SYNC and

41 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

3. Calculate Time Tuple [T1; T1VLT] to update the Time Slave's local instance of the

MacrotickPerCycle) \* currentMacroticks)

**Note:** Refer to figure [9.2](#page-64-1) for the Time Slave sequence of actions.

1. Get second portion of the Offset Time out of OfsTimeSec

erwise, it shall be set to FALSE.c*[\(RS\\_TS\\_20040,](#page-14-4) [RS\\_TS\\_20042\)](#page-15-0)*

2. Get nanosecond portion of the Offset Time out of OfsTimeNSec

them will worsen the precision by the amount of the delay.

ing steps to assemble the Offset Time:

rentVirtualLocalTime

Time Base:

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

calTime

<span id="page-40-0"></span>**7.5.3.2 SGW Calculation**

<span id="page-40-1"></span>**7.5.3.3 Sequence Counter Validation**

c*[\(RS\\_TS\\_20044\)](#page-15-2)*

OFS messages.

FlexRay

<span id="page-41-1"></span>**Figure 7.3: Sequence Counter Validation**

<span id="page-41-0"></span>**[SWS\_FrTSyn\_00048]**{OBSOLETE} dThe Sequence Counter Jump Width between two consecutive SYNC or two consecutive OFS messages of the same Time Domain [s](#page-90-2)hall be greater than 0 and smaller than or equal to [FrTSynGlobalTimeSequence-](#page-90-2)

42 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

[CounterJumpWidth](#page-90-2). Otherwise a Time Slave shall discard the respective SYNC /

If the [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-90-2) value is set to 0, the Time Slave shall not do Sequence Counter Jump Width checks.c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_-](#page-15-1)*

<span id="page-42-3"></span>**[SWS\_FrTSyn\_00049]**{OBSOLETE} dUpon reception of a SYNC (or OFS) message a Time Slave shall check the Sequence Counter of the received message per Time Domain against the configured value of [FrTSynGlobalTimeSequenceCounterJump-](#page-90-2)

• after a Time Base update timeout has been detected (TIMEOUT bit set in Time

<span id="page-42-4"></span>**[SWS\_FrTSyn\_00102]**{OBSOLETE} dWhile a Time Base Timeout is present (TIME-OUT bit is set in Time Base synchronization status timeBaseStatus), [FrTSyn](#page-8-1) shall discard SYNC (or OFS) messages until it has successfully validated (refer to [\[SWS\\_FrTSyn\\_00048\]](#page-41-0)) 'n' consecutive SYNC (or OFS) messages ('n' is given by the parameter [FrTSynGlobalTimeSequenceCounterHysteresis](#page-90-3)).c*[\(RS\\_TS\\_20042\)](#page-15-0)*

<span id="page-42-0"></span>**[SWS\_FrTSyn\_00162]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if the message is the first SYNC (or OFS) message after startup, then a Time Slave shall consider the Sequence Counter value as valid.c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042\)](#page-15-0)*

**Rationale:** After startup it makes sense to skip the Sequence Counter check and to allow the Sequence Counter of the Time Slave to synchronize to the one of the Time

<span id="page-42-1"></span>**[SWS\_FrTSyn\_00163]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if the Sequence Counter check is disabled for SYNC (or OFS) messages (i.e., [FrTSyn-](#page-90-2)[GlobalTimeSequenceCounterJumpWidth](#page-90-2) == 0), then a Time Slave shall consider the Sequence Counter value of the SYNC (or OFS) message as valid.c*[\(RS\\_TS\\_-](#page-14-3)*

<span id="page-42-2"></span>**[SWS\_FrTSyn\_00164]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• and Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-90-2)

• and the Time Domain is not in timeout (i.e., TIMEOUT bit not set in Time Base

then a Time Slave shall check the difference value between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC (or respectively

43 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• the message is not the first SYNC (or OFS) message after startup

[Width](#page-90-2) (according to [\[SWS\\_FrTSyn\\_00048\]](#page-41-0)), unless it is the first message

Base synchronization status timeBaseStatus).

c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

OFS message.

*[20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

• at Startup or

Master.

*[20041,](#page-14-3) [RS\\_TS\\_20042\)](#page-15-0)*

OFS) message.

[CounterJumpWidth](#page-90-2) > 0)

synchronization status timeBaseStatus)

FlexRay

If the difference value is greater than 0 and less or equal than [FrTSynGlobalTime-](#page-90-2)[SequenceCounterJumpWidth](#page-90-2) , a Time Slave shall consider the Sequence Counter

This chapter specifies how to apply an optional hysteresis ([FrTSynGlobalTimeSe](#page-90-3)[quenceCounterHysteresis](#page-90-3), refer to [\[SWS\\_FrTSyn\\_00168\]](#page-44-1)) to check if the Sequence Counter **value** is valid, i.e., if the Sequence Counter check is actually suc-

This requires that a number of consecutive Sequence Counter **jump**s are valid. Requirements [\[SWS\\_FrTSyn\\_00165\]](#page-43-0), [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) and [\[SWS\\_FrTSyn\\_00167\]](#page-44-0) specify when an individual Sequence Counter jump is

The hysteresis improves robustness against a scenario with a buggy master implementation or injection of invalid master messages, i.e., when the Sequence Counter increments by more than [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-90-2). In such a scenario (without any hysteresis) a message with any (also invalid) Sequence Counter value would cause the Time Slave to leave the Timeout state although the

<span id="page-43-0"></span>**[SWS\_FrTSyn\_00165]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-90-2)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the

then a Time Slave shall consider the Sequence Counter jump as invalid.c*[\(RS\\_-](#page-14-3)*

• Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-90-2)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the message is the first SYNC (or OFS) message in Timeout for which the

44 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-43-1"></span>**[SWS\_FrTSyn\_00166]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

Sequence Counter is not incremented correctly. A hysteresis avoids this.

previous SYNC (or respectively OFS) message is 0,

value as valid, else as invalid.c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042\)](#page-15-0)*

**7.5.3.3.1 Sequence Counter Hysteresis**

cessful.

considered to be valid.

[CounterJumpWidth](#page-90-2) > 0)

[CounterJumpWidth](#page-90-2) > 0)

nization status timeBaseStatus)

Sequence Counter is not stuck,

*[TS\\_20041,](#page-14-3) [RS\\_TS\\_20042\)](#page-15-0)*

nization status timeBaseStatus)

FlexRay

then a Time Slave shall consider the Sequence Counter jump as valid.c*[\(RS\\_TS\\_-](#page-14-3)*

**Rationale:** After a Timeout (e.g., due to a reset or disconnect of the Time Master) it is very likely that the Sequence Counter of the first received Timesync message is out of sync, i.e., the Sequence Counter difference exceeds [FrTSynGlobalTimeSe](#page-90-2)[quenceCounterJumpWidth](#page-90-2) . To allow for faster re-synchronization of the Sequence Counter to the Time Master, the Sequence Counter of the first Timesync message is not checked for [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-90-2). However, a stuck Sequence Counter will always, i.e., also in this situation, be considered as invalid

<span id="page-44-0"></span>**[SWS\_FrTSyn\_00167]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-90-2)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is not stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of of

• and the message is not the first SYNC (or OFS) message in Timeout for which

then a Time Slave shall check if the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC (or respectively OFS) message exceeds the threshold [FrTSynGlobalTimeSequence-](#page-90-2)

If the difference value exceeds the threshold [FrTSynGlobalTimeSequenceCoun](#page-90-2)[terJumpWidth](#page-90-2) , a Time Slave shall consider the Sequence Counter jump as in-

<span id="page-44-1"></span>**[SWS\_FrTSyn\_00168]**{DRAFT} dUpon reception of a SYNC (or OFS) message, if

• Sequence counter check is enabled (i.e., [FrTSynGlobalTimeSequenceCoun-](#page-90-2)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

then a Time Slave shall check the number of consecutive valid Sequence Counter jumps (refer to requirements [\[SWS\\_FrTSyn\\_00165\]](#page-43-0), [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) and

If the number of consecutive valid Sequence Counter jumps exceeds the value [FrTSynGlobalTimeSequenceCounterHysteresis](#page-90-3), a Time Slave shall consider the Sequence Counter value as valid, else as invalid.c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_-](#page-15-0)*

45 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*[20041,](#page-14-3) [RS\\_TS\\_20042\)](#page-15-0)*

(refer to [\[SWS\\_FrTSyn\\_00165\]](#page-43-0)).

[CounterJumpWidth](#page-90-2) > 0)

nization status timeBaseStatus)

the Sequence Counter is not stuck,

valid, else as valid.c*[\(RS\\_TS\\_20041,](#page-14-3) [RS\\_TS\\_20042\)](#page-15-0)*

nization status timeBaseStatus),

the previous message is not 0

[CounterJumpWidth](#page-90-2) .

[terJumpWidth](#page-90-2) > 0)

[\[SWS\\_FrTSyn\\_00167\]](#page-44-0))

*[20042\)](#page-15-0)*

FlexRay

<span id="page-45-2"></span>**[SWS\_FrTSyn\_00050]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8) shall be used to validate the [CRC](#page-8-13), if configured.c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_-](#page-15-2)*

<span id="page-45-3"></span>**[SWS\_FrTSyn\_00054]** dThe DataID shall be calculated as DataID = DataIDList [SC], where DataIDList is given by configuration for each message Type.c*[\(RS\\_-](#page-15-0)*

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-45-4"></span>**[SWS\_FrTSyn\_00055]** dThe [CRC](#page-8-13) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_-](#page-15-2)*

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of [FV](#page-8-8) referenced in

<span id="page-45-5"></span>**[SWS\_FrTSyn\_00137]**{DRAFT} dWhen the [FV](#page-8-8) is referenced (refer [FrTSynIcvVer](#page-97-0)[ificationFvIdRef](#page-97-0)) and the [FVL](#page-8-16) of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is greater than 0, the Time Slave shall call the StbM\_GetRxFreshness Api to obtain the [FV](#page-8-8) by using:

• the StbMFreshnessValueId from the reference [FrTSynIcvVerification-](#page-97-0)

• the StbMTruncatedFreshnessValue as received in the [FV](#page-8-8) field of the [SYNC](#page-8-14)[/](#page-8-15)

• the StbMTruncatedFreshnessValueLength as received in the [FVL](#page-8-16) field of

• the StbMFreshnessValueLength from the reference [FrTSynIcvVerifica-](#page-97-0)

• the StbMAuthVerifyAttempts as the number of failed verification attempts for

<span id="page-45-6"></span>**[SWS\_FrTSyn\_00138]**{DRAFT} dWhen the [FVL](#page-8-16) of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is equal to 0, the Time Slave shall not include the [FV](#page-8-8) in the ICV verification.c*[\(RS\\_TS\\_-](#page-16-1)*

<span id="page-45-7"></span>**[SWS\_FrTSyn\_00139]**{DRAFT} dWhen the [FV](#page-8-8) is not referenced (refer [FrTSyn-](#page-97-0)[IcvVerificationFvIdRef](#page-97-0)) and the [FVL](#page-8-16) of the received [SYNC](#page-8-14)/[OFS](#page-8-15) message is

46 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

the current message (ICV verification attempt counter).

<span id="page-45-0"></span>**7.5.3.4 CRC Validation**

<span id="page-45-1"></span>**7.5.3.5 ICV Verification**

each Time Domain.

[FvIdRef](#page-97-0),

[OFS](#page-8-15) message,

[tionFvIdRef](#page-97-0),

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

*[20074\)](#page-16-1)*

the [SYNC](#page-8-14)/[OFS](#page-8-15) message,

*[TS\\_20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

of data elements of Time Synchronization messages.

*[20044\)](#page-15-2)*

*[20044\)](#page-15-2)*

FlexRay

greater than 0, the Time Slave shall stop the ICV verification and consider the ICV

<span id="page-46-0"></span>**[SWS\_FrTSyn\_00140]**{DRAFT} dIf StbM\_GetRxFreshness returns E\_OK, the Time

<span id="page-46-1"></span>**[SWS\_FrTSyn\_00142]**{DRAFT} dIf StbM\_GetRxFreshness returns a non-

• consider the ICV verification of the received SYNC/OFS message as failed,

• call Det\_ReportRuntimeError with parameter ErrorId set to [FRTSYN\\_E\\_-](#page-52-7)

• and call IdsM\_SetSecurityEventWithContextData with parameter EventId set to [SEV\\_TSYN\\_FR\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-51-5) (refer to

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of CSM job used for ICV

<span id="page-46-2"></span>**[SWS\_FrTSyn\_00143]**{DRAFT} dIf [FrTSynIcvVerificationBase](#page-95-0) for the Time Domain is configured to [ICV\\_MAC](#page-96-0), the Time Slave shall call Csm\_MacVerify to verify

<span id="page-46-3"></span>**[SWS\_FrTSyn\_00144]**{DRAFT} dIf [FrTSynIcvVerificationBase](#page-95-0) for the Time Domain is configured to [ICV\\_SIGNATURE](#page-96-1), the Time Slave shall call Csm\_SignatureVerify to verify the ICV value, using as many bytes as specified in the [ICVL](#page-8-17).c

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The [CSM](#page-8-6) job used to generate the [ICV](#page-8-10) can be configured to synchronous or asyn-

<span id="page-46-4"></span>**[SWS\_FrTSyn\_00145]**{DRAFT} dIf [FrTSynIcvVerificationTimeout](#page-96-2) is set to 0, then the Time Slave shall not do ICV verification timeout monitoring.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-46-5"></span>**[SWS\_FrTSyn\_00146]**{DRAFT} dIf Csm\_MacVerify or Csm\_SignatureVerify return a recoverable error code (e.g., CRYPTO\_E\_BUSY or CRYPTO\_QUEUE\_FULL),

• and increment the ICV authentication build counter for this SYNC/OFS message.

47 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• consider the verification of the received SYNC/OFS message as failed

the ICV value, using as many bytes as specified in the [ICVL](#page-8-17).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

verification as failed.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

• stop the ICV verification,

[\[SWS\\_FrTSyn\\_00103\]](#page-51-2))

it does not require further calls to [CSM](#page-8-6)).

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

*[\(RS\\_TS\\_20074\)](#page-16-1)*

chronous behavior.

then the Time Slave shall

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

verification.

Slave shall use the [FV](#page-8-8) in ICV verification.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

recoverable error code (i.e, E\_NOT\_OK), the Time Slave shall

[FRESHNESSFAILURE](#page-52-7) (refer to [\[SWS\\_FrTSyn\\_91000\]](#page-52-6))

FlexRay

<span id="page-47-0"></span>**[SWS\_FrTSyn\_00147]**{DRAFT} dIf:

<span id="page-47-1"></span>**[SWS\_FrTSyn\_00148]**{DRAFT} dIf:

[AuthenticationBuildAttempts](#page-96-3),

[SynIcvVerificationAttempts](#page-95-1),

• the [ICVL](#page-8-17) is 0 in the received [SYNC](#page-8-14)/[OFS](#page-8-15) message,

[Syn\\_IcvVerificationIndication](#page-59-4) callback

[SynRxAuthenticationBuildAttempts](#page-96-3)).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

error code (e.g., STBM\_E\_BUSY), then the Time Slave shall

• increment the authentication build counter

E\_NOT\_OK, or KEY\_FAILURE,

then the Time Slave shall

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

0.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

[\[SWS\\_FrTSyn\\_00103\]](#page-51-2) )

• [FrTSynIcvVerificationTimeout](#page-96-2) is set to any value greater than 0,

• [FrTSynIcvVerificationTimeout](#page-96-2) is set to any value greater than 0,

• and the [FrTSyn\\_IcvVerificationIndication](#page-59-4) callback is called,

<span id="page-47-2"></span>**[SWS\_FrTSyn\_00149]**{DRAFT} dIf one of the following conditions is true:

• stop the ICV verification and consider the ICV verification as failed

the Time Slave shall start the [FrTSynIcvVerificationTimeout](#page-96-2).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

the Time Slave shall stop the [FrTSynIcvVerificationTimeout](#page-96-2).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

• the authentication build counter has reached the configuration value [FrTSynRx-](#page-96-3)

• the ICV verification attempt counter has reached the configuration value [FrT-](#page-95-1)

• the verification of the [ICV](#page-8-10) has returned a non-recoverable error such as returning

• [FrTSynIcvVerificationTimeout](#page-96-2) expires before the notification of the [FrT-](#page-59-4)

• and call IdsM\_SetSecurityEventWithContextData with parameter EventId set to [SEV\\_TSYN\\_FR\\_ICV\\_VERIFICATION\\_FAILED](#page-51-7) (refer to

<span id="page-47-3"></span>**[SWS\_FrTSyn\_00157]**{DRAFT} dFor every reception of messages that require ICV verification the Time Slave shall maintain an authentication build counter (refer [FrT-](#page-96-3)

<span id="page-47-4"></span>**[SWS\_FrTSyn\_00158]**{DRAFT} dUpon the initial processing of messages that require ICV verification (i.e., upon the first attempt of a freshness value and ICV verification for each received message) the Time Slave shall set the authentication build counter to

<span id="page-47-5"></span>**[SWS\_FrTSyn\_00159]**{DRAFT} dIf StbM\_GetRxFreshness returns a recoverable

48 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• and Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK,

FlexRay

• and not do ICV verification.

<span id="page-48-3"></span>**[SWS\_FrTSyn\_00160]**{DRAFT} dIf

invalid), then the Time Slave shall

<span id="page-48-0"></span>**7.5.3.6 Message Disassembling**

[\[SWS\\_FrTSyn\\_00168\]](#page-44-1))

parameter.

[Type](#page-91-4) parameter.

c*[\(RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

• verification of the authenticated message has failed

[FrTSynRxAuthenticationBuildAttempts](#page-96-3),

call of [FrTSyn\\_MainFunction](#page-60-7).c*[\(RS\\_TS\\_20074\)](#page-16-1)*

• increment the ICV verification attempt counter

• and set the authentication build counter to 0.

• and the authentication build counter has not yet reached the configuration value

then the Time Slave shall retry the freshness attempt and ICV verification in the next

<span id="page-48-4"></span>**[SWS\_FrTSyn\_00172]**{DRAFT} dIf the verification of the ICV could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was

**Note:** Resetting the authentication build counter will prevent dropping the authentica-

<span id="page-48-2"></span>**[SWS\_FrTSyn\_00056]** dFor each received Time Synchronization message the [FrT-](#page-8-1)

2. [SC](#page-8-11) value is valid (refer to requirements [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) to

5. SyncTimeNSec (SYNC message) or OfsTimeNSec (OFS message) matches

6. [CRC](#page-8-13) (including DataID) matches depending on the [FrTSynRxCrcValidated](#page-90-1)

7. ICV verification is successful, depending on the [FrTSynRxIcvVerification-](#page-91-4)

<span id="page-48-1"></span>**[SWS\_FrTSyn\_00057]** dIf the validation of received Time Synchronization message is successful (refer to [\[SWS\\_FrTSyn\\_00056\]](#page-48-2)), the [FrTSyn](#page-8-1) shall disassemble the mes-

49 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

1. Type matches depending on the [FrTSynRxCrcValidated](#page-90-1) parameter

tion process too early even though ICV verification attempts are still possible.

[Syn](#page-8-1) shall validate the message as follows (all conditions must match):

3. D matches to the defined Time Domain range for each Type

the defined range of StbM\_TimeStampType.nanoseconds.

4. D matches to one of the configured Time Domains

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

FlexRay

sage and forward the global time via StbM\_BusSetGlobalTime to StbM.c*[\(RS\\_TS\\_-](#page-15-0)*

<span id="page-49-8"></span>**[SWS\_FrTSyn\_00150]**{DRAFT} dIf the validation of the received Time Synchronization message has failed(refer to [\[SWS\\_FrTSyn\\_00056\]](#page-48-2)), the [FrTSyn](#page-8-1) shall discard the

<span id="page-49-3"></span>**[SWS\_FrTSyn\_00092]** dOn an invocation of StbM\_BusSetGlobalTime the member pathDelay of the measureDataPtr structure shall be set to 0.c*[\(RS\\_TS\\_00034\)](#page-14-6)*

<span id="page-49-4"></span>**[SWS\_FrTSyn\_00096]** dThe [FrTSyn](#page-8-1) shall support Time Validation, if [FrTSyn-](#page-68-1)

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-8-1) shall call StbM\_FrSetSlaveTimingData upon successful reception of a

StbM\_FrSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-9-7)), which is required by StbM\_FrSetSlaveTimingData.

<span id="page-49-7"></span>**[SWS\_FrTSyn\_00099]** dUpon invocation of StbM\_FrSetSlaveTimingData [FrT-](#page-8-1)

50 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• [FrTSynEnableTimeValidation](#page-72-1) for the Time Domain is enabled

[FrTSyn](#page-8-1) shall do time recording for Time Validation for that Time Domain.

[\[SWS\\_FrTSyn\\_00096\]](#page-49-4) and [\[SWS\\_FrTSyn\\_00097\]](#page-49-5)) and

• [FrTSyn](#page-8-1) is configured as Time Slave for that Time Domain,

Refer to figure [9.2](#page-64-1) for the overall sequence of API calls for a Time Slave.

*[20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

<span id="page-49-1"></span>**7.6.1 Global Time Measurement Support**

<span id="page-49-0"></span>**7.6 Time Recording**

<span id="page-49-2"></span>**7.6.2 Time Validation**

<span id="page-49-5"></span>**[SWS\_FrTSyn\_00097]** d

<span id="page-49-6"></span>**[SWS\_FrTSyn\_00098]** d

c*[\(RS\\_TS\\_00034\)](#page-14-6)*

SYNC message.

*[\(RS\\_TS\\_00034\)](#page-14-6)*

[Syn](#page-8-1) shall pass following values

If

If

message.c*[\(RS\\_TS\\_20042,](#page-15-0) [RS\\_TS\\_20043,](#page-15-1) [RS\\_TS\\_20044\)](#page-15-2)*

[TimeValidationSupport](#page-68-1) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-14-6)*

• [FrTSynTimeValidationSupport](#page-68-1) is enabled and

FlexRay

• the Sequence Counter as received in the SYNC message,

• measureDataPtr→referenceLocalTimestamp and

• measureDataPtr→referenceGlobalTimestampSec

[\[SWS\\_FrTSyn\\_00096\]](#page-49-4) and [\[SWS\\_FrTSyn\\_00097\]](#page-49-5)) and

• the Sequence Counter as sent in the SYNC message

message (refer to step 2 in [\[SWS\\_FrTSyn\\_00028\]](#page-32-2)),

• [FrTSyn](#page-8-1) is configured as Time Master for that Time Domain,

• CycleLength and MacrotickDuration

by the parameter measureDataPtr.

shall be passed as 0.c*[\(RS\\_TS\\_00034\)](#page-14-6)*

Struct members

cle

[\[5\]](#page-9-7)).

If

<span id="page-50-0"></span>**[SWS\_FrTSyn\_00100]** d

a SYNC message.c*[\(RS\\_TS\\_00034\)](#page-14-6)*

[Syn](#page-8-1) shall pass the following data

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks and [FCNT](#page-8-18) as read upon reception

• the Sync ingress timestamp T1VLT as retrieved in step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-39-3))

• T0 as received in the SYNC message (refer to step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-39-3)),

**Note:** MacrotickDuration is calculated as CycleLength / MacroticksPerCy-

**Note:** The [FrTSyn](#page-8-1) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestampSec will be set by the StbM StbM\_FrSetSlaveTimingData internally (refer to [SWS\_StbM\_00471] in

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-8-1) shall call StbM\_FrSetMasterTimingData upon successful transmission of

<span id="page-50-1"></span>**[SWS\_FrTSyn\_00101]** dUpon invocation of StbM\_FrSetMasterTimingData [FrT-](#page-8-1)

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks read upon construction of the Sync

51 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Note:** Refer to figure [9.1](#page-63-2) for the overall sequence of API calls for a Time Master.

sent (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-73-0))

received (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-73-0))

of the SYNC message (refer to step 2 in [\[SWS\\_FrTSyn\\_00046\]](#page-39-3)),

FlexRay

• cycleLength and macrotickDuration

by the parameter measureDataPtr.c*[\(RS\\_TS\\_00034\)](#page-14-6)*

<span id="page-51-2"></span>**[SWS\_FrTSyn\_00103] Security events for FrTSyn** d

*Security Event Context Data*

<span id="page-51-0"></span>**7.7 Security Events**

BSWGeneral [\[3\]](#page-9-5).c*[\(RS\\_Ids\\_00810\)](#page-14-7)*

together with their trigger conditions.

SEV\_TSYN\_FR\_FRESHNESS\_NOT\_

<span id="page-51-5"></span>AVAILABLE

**Syn** d

c*[\(RS\\_Ids\\_00810\)](#page-14-7)*

security events:

c*[\(RS\\_Ids\\_00810\)](#page-14-7)*

BSW modules.

<span id="page-51-1"></span>**7.8 Error Classification**

• the reference timestamp T1VLT (refer to step 2 In [\[SWS\\_FrTSyn\\_00028\]](#page-32-2)),

• T0 as sent in the SYNC message (refer to step 3 In [\[SWS\\_FrTSyn\\_00028\]](#page-32-2)),

<span id="page-51-4"></span>**[SWS\_FrTSyn\_00105]**{DRAFT} dIf security event reporting has been enabled for the FrTSyn module ( [FrTSynEnableSecurityEventReporting](#page-67-1) = true) the respective security events shall be reported to the IdsM [\[8\]](#page-9-10) via the interfaces defined in

The following table lists the security events which are standardized for the FrTSyn

The following table describes the context data which shall be reported for the respective

<span id="page-51-3"></span>**[SWS\_FrTSyn\_00104]**{DRAFT} **Context data of respective Security events of FrT**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-9-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

52 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-51-7"></span><span id="page-51-6"></span>Failed to get freshness value from FvM 72

*Name Description ID* SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED ICV generation for a Sync/OFS message has failed 70

SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED ICV verification of a received Sync/OFS message has failed

SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED Context Data (1 byte) - GlobalTimeDomainId SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED Context Data (1 byte) - GlobalTimeDomainId SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE Context Data (1 byte) - GlobalTimeDomainId FlexRay

71

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-52-5"></span>**[SWS\_FrTSyn\_00059] Definiton of development errors in module FrTSyn** d

<span id="page-52-6"></span>**[SWS\_FrTSyn\_91000] Definiton of runtime errors in module FrTSyn** d

<span id="page-52-7"></span>*Type of error Related error code Error value* No FV available from the FVM FRTSYN\_E\_FRESHNESSFAILURE 0x01

53 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-52-9"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU. FRTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state FRTSYN\_E\_UNINIT 0x20 A pointer is invalid FRTSYN\_E\_NULL\_POINTER 0x21 FrTSyn initialization failed FRTSYN\_E\_INIT\_FAILED 0x22 API called with invalid parameter FRTSYN\_E\_PARAM 0x23 Invalid Controller index FRTSYN\_E\_INV\_CTRL\_IDX 0x24

the respective subsections below.

<span id="page-52-0"></span>**7.8.1 Development Errors**

c*[\(SRS\\_BSW\\_00385\)](#page-16-2)*

<span id="page-52-1"></span>**7.8.2 Runtime Errors**

c*[\(SRS\\_BSW\\_00385\)](#page-16-2)*

<span id="page-52-2"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-52-3"></span>**7.8.4 Production Errors**

There are no production errors.

<span id="page-52-4"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

<span id="page-52-11"></span><span id="page-52-10"></span><span id="page-52-8"></span>FlexRay

<span id="page-53-0"></span>**8 API specification**

In this section all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Eth Eth.h Eth\_RateDeviationStatusType (draft)

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_ResultType

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType

Std Std\_Types.h Std\_ReturnType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-53-3"></span>**[SWS\_FrTSyn\_00060] Definition of imported datatypes of module FrTSyn** d

Rte\_Csm\_Type.h Crypto\_OperationModeType

Eth.h Eth\_RateDeviationType (draft)

StbM.h StbM\_VirtualLocalTimeType

54 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_FrTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_FrTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

<span id="page-53-2"></span>**8.1.1 Imported types**

<span id="page-53-1"></span>**8.1 API**

ComStack\_Types

Csm

StbM

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

FlexRay

<span id="page-54-0"></span>**8.1.2 Type definitions**

<span id="page-54-1"></span>**8.1.2.1 FrTSyn\_ConfigType**

*Name* FrTSyn\_ConfigType

*Kind* Structure

*Available via* FrTSyn.h

*Kind* Enumeration

*Available via* FrTSyn.h

<span id="page-54-3"></span>**8.1.3 Function definitions**

*Service Name* FrTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Syntax* void FrTSyn\_Init (

)

<span id="page-54-4"></span>**8.1.3.1 FrTSyn\_Init**

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

*Elements*

<span id="page-54-5"></span>**[SWS\_FrTSyn\_00061] Definition of datatype FrTSyn\_ConfigType** d

*Description* This is the base type for the configuration of the Time Synchronization over FlexRay.

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-54-6"></span>**[SWS\_FrTSyn\_00062] Definition of datatype FrTSyn\_TransmissionModeType** d

<span id="page-54-12"></span><span id="page-54-10"></span><span id="page-54-9"></span>FRTSYN\_TX\_ON – Transmission Enabled

*Range* FRTSYN\_TX\_OFF – Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

<span id="page-54-7"></span>**[SWS\_FrTSyn\_00063] Definition of API function FrTSyn\_Init** d

<span id="page-54-8"></span>[const FrTSyn\\_ConfigType\\*](#page-54-11) configPtr

5

55 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-54-11"></span>implementation specific *Type* –

*Comment* –

Synchronization over FlexRay.

<span id="page-54-2"></span>**8.1.2.2 FrTSyn\_TransmissionModeType**

*Name* FrTSyn\_TransmissionModeType

FlexRay

4

*Parameters (in)* configPtr Pointer to selected configuration structure

<span id="page-55-3"></span>**[SWS\_FrTSyn\_00064] Definition of API function FrTSyn\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-55-4"></span>**[SWS\_FrTSyn\_00065] Definition of API function FrTSyn\_SetTransmissionMode** d

<span id="page-55-6"></span>Mode FRTSYN\_TX\_OFF FRTSYN\_TX\_ON 5

56 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-55-2"></span>[FrTSyn\\_TransmissionModeType](#page-54-12) Mode

<span id="page-55-5"></span>Std\_VersionInfoType\* versioninfo

*Description* This function initializes the Time Synchronization over FlexRay.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

See section [7.2.1](#page-17-3) for details.

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Service ID [hex]* 0x03

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

*Available via* FrTSyn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-55-0"></span>**8.1.3.2 FrTSyn\_GetVersionInfo**

*Service Name* FrTSyn\_GetVersionInfo

*Syntax* void FrTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

)

<span id="page-55-1"></span>**8.1.3.3 FrTSyn\_SetTransmissionMode**

*Service Name* FrTSyn\_SetTransmissionMode

)

*Syntax* void FrTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the FlexRay channel

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

FlexRay

4

<span id="page-56-3"></span>**[SWS\_FrTSyn\_00095]** dThe function [FrTSyn\\_SetTransmissionMode](#page-55-2) shall inform the [Det](#page-8-5), if development error detection is enabled ([FrTSynDevErrorDetect](#page-67-2) is set

<span id="page-56-2"></span>**[SWS\_FrTSyn\_00066] Definition of callback function FrTSyn\_RxIndication** d

<span id="page-56-6"></span><span id="page-56-5"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Description* This API is used to turn on and off the TX capabilities of the FrTSyn.

to TRUE) and if function call has failed because of the following reasons:

• Invalid CtrlIdx [\(FRTSYN\\_E\\_INV\\_CTRL\\_IDX\)](#page-52-8)

This is a list of functions provided for other modules.

• Invalid Mode [\(FRTSYN\\_E\\_PARAM\)](#page-52-9)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-3)*

<span id="page-56-0"></span>**8.1.4 Call-back notifications**

<span id="page-56-1"></span>**8.1.4.1 FrTSyn\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

of the [FR](#page-8-12) Driver.

*Sync/Async* Synchronous

*Service Name* FrTSyn\_RxIndication

*Syntax* void FrTSyn\_RxIndication (

)

<span id="page-56-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function [FrTSyn\\_RxIndication](#page-56-4) called by the [FrIf](#page-8-3) module and implemented by the [FrTSyn](#page-8-1) module. It is called in case of a receive indication event

57 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

FlexRay

<span id="page-57-6"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-57-2"></span>**[SWS\_FrTSyn\_00067]** dThe callback function [FrTSyn\\_RxIndication](#page-56-4) shall inform the [Det](#page-8-5), if development error detection is enabled [FrTSynDevErrorDetect](#page-67-2) is set to

• [PduInfoPtr](#page-56-6) or SduDataPtr equals NULL\_PTR [\(FRTSYN\\_E\\_NULL\\_](#page-52-11)

<span id="page-57-1"></span>**[SWS\_FrTSyn\_00069] Definition of callback function FrTSyn\_TriggerTransmit** d

TRUE) and if function call has failed because of the following reasons:

• Invalid [RxPduId](#page-56-5) [\(FRTSYN\\_E\\_INVALID\\_PDUID\)](#page-52-10)

[POINTER\)](#page-52-11)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-3)*

• The [FrTSyn](#page-8-1) module is initialized correctly.

*Syntax* Std\_ReturnType FrTSyn\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**Note:** The function [FrTSyn\\_TriggerTransmit](#page-57-4) might be called by the [FrT-](#page-8-1)

<span id="page-57-3"></span>**[SWS\_FrTSyn\_00070]** dThe callback function [FrTSyn\\_TriggerTransmit](#page-57-4) shall inform the [Det](#page-8-5), if development error detection is enabled [FrTSynDevErrorDetect](#page-67-2) is

58 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

set to TRUE) and if function call has failed because of the following reasons:

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

Caveats of [FrTSyn\\_RxIndication](#page-56-4)

<span id="page-57-0"></span>**8.1.4.2 FrTSyn\_TriggerTransmit**

*Service Name* FrTSyn\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrTSyn.h

[Syn](#page-8-1) module's environment in an interrupt context.

• Invalid [TxPduId](#page-57-5) [\(FRTSYN\\_E\\_INVALID\\_PDUID\)](#page-52-10)

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

*Sync/Async* Synchronous

<span id="page-57-5"></span><span id="page-57-4"></span>)

FlexRay

• [PduInfoPtr](#page-57-6) or SduDataPtr equals NULL\_PTR [\(FRTSYN\\_E\\_NULL\\_](#page-52-11)

<span id="page-58-1"></span>**[SWS\_FrTSyn\_91001]**{DRAFT} **Definition of API function FrTSyn\_IcvGeneration**

result Contains the result of the cryptographic operation.

[POINTER\)](#page-52-11)

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

reasons:

*Sync/Async* Synchronous *Reentrancy* Reentrant

**Indication** d

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-3)*

<span id="page-58-0"></span>**8.1.4.3 FrTSyn\_IcvGenerationIndication**

*Service Name* FrTSyn\_IcvGenerationIndication (draft)

)

*Syntax* void FrTSyn\_IcvGenerationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

• jobId is invalid [\(FRTSYN\\_E\\_PARAM\)](#page-52-9)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-3)*

<span id="page-58-3"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the FrTSyn gets an indication and the result of ICV generation.

<span id="page-58-2"></span>**[SWS\_FrTSyn\_00151]**{DRAFT} dThe function [FrTSyn\\_IcvGenerationIndica](#page-58-3)[tion](#page-58-3) shall inform the [Det](#page-8-5), if development error detection is enabled ([FrTSynDevEr](#page-67-2)[rorDetect](#page-67-2) is set to TRUE) and if the function call has failed because of the following

59 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-59-0"></span>**8.1.4.4 FrTSyn\_IcvVerificationIndication**

*Service Name* FrTSyn\_IcvVerificationIndication (draft)

)

*Syntax* void FrTSyn\_IcvVerificationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

• jobId is invalid [\(FRTSYN\\_E\\_PARAM\)](#page-52-9)

c*[\(SRS\\_BSW\\_00323,](#page-16-0) [SRS\\_BSW\\_00337\)](#page-16-3)*

<span id="page-59-4"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the FrTSyn gets an indication and the result of ICV verification.

<span id="page-59-3"></span>**[SWS\_FrTSyn\_00152]**{DRAFT} dThe function [FrTSyn\\_IcvVerificationIndi](#page-59-4)[cation](#page-59-4) shall inform the [Det](#page-8-5), if development error detection is enabled ([FrTSyn-](#page-67-2)[DevErrorDetect](#page-67-2) is set to TRUE) and if the function call has failed because of the

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

60 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Indication** d

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

<span id="page-59-1"></span>**8.1.5 Scheduled functions**

c*[\(RS\\_TS\\_20074\)](#page-16-1)*

following reasons:

reentrant.

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-59-2"></span>**[SWS\_FrTSyn\_91002]**{DRAFT} **Definition of API function FrTSyn\_IcvVerification**

result Contains the result of the cryptographic operation.

FlexRay

configuration parameter "GdCycle" in nanoseconds for the FlexRay controller with index FrIf\_CtrlIdx.

Important Note: FrIf\_GetGlobalTime may be called

GlobalTime().

Time Base.

within an exclusive area.

<span id="page-60-4"></span>**[SWS\_FrTSyn\_00071] Definition of scheduled function FrTSyn\_MainFunction** d

<span id="page-60-5"></span>**[SWS\_FrTSyn\_00072]** dThe frequency of invocations of [FrTSyn\\_MainFunction](#page-60-7) is determined by the configuration parameter [FrTSynMainFunctionPeriod](#page-68-0).

This section defines all interfaces that are required to fulfill a mandatory functionality of

<span id="page-60-6"></span>**[SWS\_FrTSyn\_00074] Definition of mandatory interfaces in module FrTSyn** d

FrIf\_GetCycleLength FrIf.h This API returns the configured time of the

FrIf\_GetGlobalTime FrIf.h Wraps the FlexRay Driver API function Fr\_Get

FrIf\_GetMacroticksPerCycle FrIf.h Retrieves the amount of Macroticks per Cycle

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

This section defines all interfaces that are required to fulfill an optional functionality of

61 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Description* Main function for cyclic call / resp. Timesync message transmission

In this section, all interfaces required by other modules are listed.

*API Function Header File Description*

FrIf\_GetState FrIf.h Get current FrIf state.

<span id="page-60-0"></span>**8.1.5.1 FrTSyn\_MainFunction**

*Service ID [hex]* 0x04

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

the module.

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

the module.

<span id="page-60-3"></span>**8.1.6.2 Optional Interfaces**

<span id="page-60-7"></span>*Service Name* FrTSyn\_MainFunction

*Available via* FrTSyn\_SchM.h

<span id="page-60-1"></span>**8.1.6 Expected Interfaces**

<span id="page-60-2"></span>**8.1.6.1 Mandatory Interfaces**

*Syntax* void FrTSyn\_MainFunction ( void )

FlexRay

Polynomial 0x2F on Crc\_Length

generated with the given data.

location pointed by the result pointer.

is generated with the given data.

the Rx Time Tuple to the StbM.

Time Master to the StbM. **Tags:** atp.Status=draft

specific details to the StbM. **Tags:** atp.Status=draft

Offset Time and User Data.

current freshness value. **Tags:** atp.Status=draft

array, in big endian format. **Tags:** atp.Status=draft

to by the MAC pointer.

IdsM.h This API is the application interface to report

function call).

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

been configured then this callout shall be called.

security events with context data to the IdsM.

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

<span id="page-61-0"></span>**[SWS\_FrTSyn\_00075] Definition of optional interfaces in module FrTSyn** d

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

StbM\_FrSetMasterTimingData (draft) StbM\_FrTSyn.h Provides Flexray Timesyn module specific data for a

StbM\_FrSetSlaveTimingData (draft) StbM\_FrTSyn.h Allows the FrTSyn Module to forward Flexray

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

StbM\_GetRxFreshness (draft) StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness (draft) StbM.h This API returns the freshness value from the Most

5

62 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Det\_ReportError Det.h Service to report development errors.

FrIf\_Transmit FrIf.h Requests transmission of a PDU.

IdsM\_SetSecurityEventWithContext

Data

*API Function Header File Description*

FlexRay

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

the secured time sync message.

been initiated for transmission.

StbM.h This interface is used by the StbM to obtain the

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

StbM\_SPduTxConfirmation (draft) StbM.h This interface is used by the StbM to indicate that

63 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*API Function Header File Description*

StbM\_GetTxFreshnessTruncData

c*[\(RS\\_TS\\_20043\)](#page-15-1)*

(draft)

FlexRay

T0 = Tsync + (T1vlt - T0vlt) + (64 - currentCycle) \* CycleLength - ((CycleLength / MacroticksPerCycle) \*

SyncTimeSec = second portion of T0; SyncTimeNSec = nanosecond portion of T0

measurementData = {sequenceCounter, T1vlt, T0, segmentId, currentCycle, currentMacroticks,

macrotickDuration, CycleLength}

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

currentMacroticks)

StbM\_FrSetMasterTimingData (timeBaseId, &measurementData)

FrTSyn\_MainFunction()

T1vlt = \*localTimePtr

FrTSyn\_MainFunction()

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

Tsync = timeTuple->globalTime, T0vlt = timeTuplePtr->localTime

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType,

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

<span id="page-63-0"></span>**9 Sequence diagrams**

Std\_ReturnType FrIf\_GetState:: FrIf\_GetState(uint8, FrIf\_StateType\*\*)

«module» FrIf

> ---

 - -

 

uint8, uint8\*\*, uint16\*\*)

&
#'-

 --

FrIf\_Transmit(SYNC)

PduInfoType\*)

 -

FrIf\_GetGlobalTime(Std\_ReturnType,

 -\$%(

FrTSyn\_TriggerTransmit(Std\_ReturnType, PduIdType,

 - 

> -\$%

!"# 

<span id="page-63-1"></span>**9.1 FlexRay Time Synchronization (Time Master)**

opt

[Time Validation enabled]

<span id="page-63-2"></span>**Figure 9.1: FlexRay Time Synchronization (Time Master)**

64 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

«module» FrTSyn

FlexRay

«module» StbM

timeTuplePtr->globalTime = T1; timeTuplePtr->localTime = T1vlt

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeTupleType\*, const StbM\_UserDataType\*,

const StbM\_MeasurementType\*)

T1 = T1 – (CycleLength \* 64) [currentCycle >= FCNT]:

T1vlt =\*localTimePtr

StbM\_FrSetSlaveTimingData (timeBaseId, &measurementData)

MacroticksPerCycle) \* currentMacroticks)

[FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_GetCurrentVirtualLocalTime (StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

measurementData={sequenceCounter, T1vlt, T0, currentCycle, CurrentMacroticks, FCNT, macrotickDuration, cycleLength, 0,0, segmentId}

FrTSyn\_MainFunction()

T0

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

<span id="page-64-0"></span>**9.2 FlexRay Time Synchronization (Time Slave)**

FrTSyn\_RxIndication(SYNC)

opt

<span id="page-64-1"></span>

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

FrIf\_GetState(Std\_ReturnType, uint8, FrIf\_StateType\*\*)

> " -#-

-

-

FrIf\_GetGlobalTime(Std\_ReturnType, uint8, uint8\*\*, uint16\*\*)

-

&'\*

&'

[Time Validation enabled]

**Figure 9.2: FlexRay Time Synchronization (Time Slave)**

65 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

«module» FrTSyn

«module» FrIf

FlexRay

AUTOSAR CP R23-11

«module» StbM

«module» :Csm

«module» StbM(TimeMaster): StbM

Generate ICV for SYNC message()

FrTSyn\_MainFunction()

StbM\_SPduTxConfirmation()

Add ICV to SYNC message() FrTSyn\_IcvGenerationIndication()

StbM\_GetTxFreshnessTruncData()

ConstructSYNC()

FrTSyn\_MainFunction()

StbM\_GetCurrentTime()

<span id="page-65-0"></span>**9.3 FlexRay Secure Time Synchronization Sequence**

«module» FrTSyn(TimeSlave): FrTSyn

«module» FrTSync(TimeMaster): FrTSyn

FrTSyn\_RxIndication()

Send SYNC message()

FrTSyn\_MainFunction()

**Figure 9.3: FlexRay Secure Time Synchronization Sequence**

66 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

«module» StbM(TimeSlave): StbM

Verify ICV from SYNC message()

FrTSyn\_IcvVerificationIndication()

StbM\_BusSetGlobalTime()

StbM\_GetRxFreshness()

<<SWS/CDD>> FVM

«module» :Csm

FlexRay

AUTOSAR CP R23-11

<<SWC/CDD>> FVM

<span id="page-66-0"></span>**10 Configuration specification**

chronization over FlexRay.

BSW General [\[3\]](#page-9-5).

<span id="page-66-3"></span>**10.2.1 Variants**

<span id="page-66-4"></span>**10.2.2 FrTSyn**

[7](#page-17-0) and [8.](#page-53-0)

<span id="page-66-1"></span>**10.1 How to read this chapter**

<span id="page-66-2"></span>**10.2 Containers and configuration parameters**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-66-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-66-2) specifies the structure (containers) and the parameters of the Time Syn-

Section [10.4](#page-99-0) specifies published information of the Time Synchronization over FlexRay.

For details, refer to the chapter 10.1 "Introduction to configuration specification" in SWS

The following sections summarize all configuration parameters of the Time Synchronization over FlexRay. The detailed meaning of the parameters is described in chapters

<span id="page-66-5"></span>**[SWS\_FrTSyn\_00077]** dThe Time Synchronization over FlexRay shall support the

The module supports different post-build variants (previously known as post-build se-

configuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20046\)](#page-16-4)*

**Description** This represents the specific configuration variant for the TSyn on Flexray.

67 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

lectable configuration sets), but not post-build loadable configuration.

**SWS Item [ECUC\_FrTSyn\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-66-6"></span>**Module Name** FrTSyn

**Post-Build Variant Support** true

intend to leave section [10.1](#page-66-1) in the specification to guarantee comprehension.

FlexRay

Flexray-specific Synchronized Time-base Manager

The FrTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the FrTSyn exists it is assumed that at least one global time

**Included Containers**

<span id="page-67-0"></span>**10.2.3 FrTSynGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-67-3)

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00003]**

**SWS Item [ECUC\_FrTSyn\_00002] Parameter Name** FrTSynDevErrorDetect **Parent Container** [FrTSynGeneral](#page-67-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_FrTSyn\_00044]**

**Type** EcucBooleanParamDef

**Parameter Name** FrTSynEnableSecurityEventReporting

**Container Name** FrTSynGeneral **Parent Container** [FrTSyn](#page-66-6)

**Container Name Multiplicity Scope / Dependency**

[FrTSynGeneral](#page-67-3) 1 This container holds the general parameters of the

[FrTSynGlobalTimeDomain](#page-72-2) 1..\* This represents the existence of a global time domain on Flexray.

**Description** This container holds the general parameters of the Flexray-specific Synchronized

<span id="page-67-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

5

68 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-67-1"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-67-3"></span>Time-base Manager

**Description** Switches the development error detection and notification on or off.

domains and sub-domains.

domain exists.

FlexRay

<span id="page-68-0"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-build time** –

**Description** Schedule period of the main function FrTSyn\_MainFunction. Unit: [s].

**Link time** –

**Post-build time** –

<span id="page-68-1"></span>• true: Time Validation is enabled. • false:Time Validation is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

69 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Description** Activate/Deactivate the version information API (FrTSyn\_GetVersionInfo). True: version

**Pre-compile time** X All Variants

information API activated False: version information API deactivated.

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-67-3)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-67-3)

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

**SWS Item [ECUC\_FrTSyn\_00019] Parameter Name** FrTSynVersionInfoApi **Parent Container** [FrTSynGeneral](#page-67-3)

**Type** EcucBooleanParamDef

**Description** Switches support for Time Validation on or off.

**SWS Item [ECUC\_FrTSyn\_00016] Parameter Name** FrTSynMainFunctionPeriod FlexRay

the security events that the FrTSyn module shall report to the Ids M in case the coresponding security related event occurs (and if FrTSynEnableSecurityEventReporting is set to true). The standardized security events in this container can be extended

by vendor-specific security events.

**Tags:** atp.Status=draft

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

[FrTSynSecurityEventRefs](#page-71-1) 0..1 Container for the references to IdsMEvent elements representing

70 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

71 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED: EcucReferenceDef

requiresSymbolicNameValue = true

SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED: EcucReferenceDef

+reference +destination

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

+parameter

+reference

+reference

+parameter

+parameter

+parameter

+container

+parameter

min = 0

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

FrTSynSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

AUTOSAR CP R23-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

<span id="page-71-0"></span>**10.2.4 FrTSynSecurityEventRefs**

**Parent Container** [FrTSynGeneral](#page-67-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00045]**

**Parent Container** [FrTSynSecurityEventRefs](#page-71-1)

**Parameter Name** SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED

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

**Parent Container** [FrTSynSecurityEventRefs](#page-71-1)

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

72 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name** SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

<span id="page-71-1"></span>that the FrTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if FrTSynEnableSecurityEventReporting is set to true). The standardized security events in this container can be extended by vendor-specific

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

73 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-72-2"></span>can administrate several global time domains at the same time that in itself form a

<span id="page-72-1"></span>If the FrTSyn exists it is assumed that at least one global time domain exists.

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-72-0"></span>**10.2.5 FrTSynGlobalTimeDomain**

**Parent Container** [FrTSyn](#page-66-6)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00004] Container Name** FrTSynGlobalTimeDomain

**SWS Item [ECUC\_FrTSyn\_00041] Parameter Name** FrTSynEnableTimeValidation **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_FrTSyn\_00046]**

**Parent Container** [FrTSynSecurityEventRefs](#page-71-1)

**Parameter Name** SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED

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

<span id="page-73-0"></span>**Post-build time** –

**Description** This represents the numerical identifier of the network on system level scope where this Global Time has been communicated on.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

5

74 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Description** Mandatory reference to the required synchronized time-base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Value Configuration Class Pre-compile time** X All Variants

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00018]**

**Parameter Name** FrTSynSynchronizedTimeBaseRef **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

**SWS Item [ECUC\_FrTSyn\_00042]**

**Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeNetworkSegmentId

**SWS Item [ECUC\_FrTSyn\_00005] Parameter Name** FrTSynGlobalTimeDomainId **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

FlexRay

is required to have exactly one global time master. This master

may or may not exist on the configured ECU.

data elements due to CRC calculation and message

data elements due to CRC calculation and message

4

[FrTSynGlobalTimeMaster](#page-80-1) 0..1 Configuration of the global time master. Each global time domain

[FrTSynGlobalTimeOfsDataIDList](#page-78-1) 0..1 The DataIDList for OFS messages ensures the identification of

75 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[FrTSynGlobalTimeSlave](#page-90-4) 0..1 This represents the time slave for the enclosing global time domain. [FrTSynGlobalTimeSyncDataIDList](#page-75-1) 0..1 The DataIDList for SYNC messages ensures the identification of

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

<span id="page-75-1"></span>5

76 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

+parameter

+parameter

<span id="page-75-0"></span>**10.2.6 FrTSynGlobalTimeSyncDataIDList**

**SWS Item [ECUC\_FrTSyn\_00023]**

**Container Name** FrTSynGlobalTimeSyncDataIDList **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

FrTSynGlobalTimeOfsDataIDList: upperMultiplicity = 1

upperMultiplicity = 1 FrTSynGlobalTimeMaster:

+subContainer

+subContainer

+destination

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

FlexRay

AUTOSAR CP R23-11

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

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.3: FrTSynGlobalTimeSyncDataIDList**

77 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

+parameter

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[FrTSynGlobalTimeSyncDataIDList](#page-77-1)

**Configuration Parameters**

**Included Containers**

[Element](#page-77-1)

FlexRay

<span id="page-77-0"></span>**10.2.7 FrTSynGlobalTimeSyncDataIDListElement**

**Container Name** FrTSynGlobalTimeSyncDataIDListElement

**Parameter Name** FrTSynGlobalTimeSyncDataIDListIndex **Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-77-1)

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

78 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

elements due to CRC calculation and message authentication process.

**Parent Container** [FrTSynGlobalTimeSyncDataIDList](#page-75-1)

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

**Parameter Name** FrTSynGlobalTimeSyncDataIDListValue **Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-77-1) <span id="page-77-1"></span>FlexRay

<span id="page-78-0"></span>**10.2.8 FrTSynGlobalTimeOfsDataIDList**

**SWS Item [ECUC\_FrTSyn\_00024]**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

[FrTSynGlobalTimeOfsDataIDList](#page-79-1)

**Included Containers**

[Element](#page-79-1)

**Container Name** FrTSynGlobalTimeOfsDataIDList **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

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

<span id="page-78-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for OFS messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

FrTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.4: FrTSynGlobalTimeOfsDataIDList**

79 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

+parameter

FlexRay

<span id="page-79-0"></span>**10.2.9 FrTSynGlobalTimeOfsDataIDListElement**

**Container Name** FrTSynGlobalTimeOfsDataIDListElement

**Parameter Name** FrTSynGlobalTimeOfsDataIDListIndex **Parent Container** [FrTSynGlobalTimeOfsDataIDListElement](#page-79-1)

**Description** Element of the DataIDList for OFS messages ensures the identification of data

**Description** Index of the DataIDList for OFS messages ensures the identification of data elements

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for OFS messages ensures the identification of data elements

**Link time** –

**Post-build time** –

80 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

<span id="page-79-1"></span>elements due to CRC calculation and message authentication process.

**Parent Container** [FrTSynGlobalTimeOfsDataIDList](#page-78-1)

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

**Parameter Name** FrTSynGlobalTimeOfsDataIDListValue **Parent Container** [FrTSynGlobalTimeOfsDataIDListElement](#page-79-1) FlexRay

<span id="page-80-0"></span>**10.2.10 FrTSynGlobalTimeMaster**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00013]**

**Parameter Name** FrTSynGlobalTimeTxCrcSecured **Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**SWS Item [ECUC\_FrTSyn\_00033]**

**Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**Type** EcucFloatParamDef

**Parameter Name** FrTSynGlobalTimeDebounceTime

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00006] Container Name** FrTSynGlobalTimeMaster **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

**SWS Item [ECUC\_FrTSyn\_00032] Parameter Name** FrTSynCyclicMsgResumeTime **Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**Type** EcucFloatParamDef

ECU.

**Description** Configuration of the global time master. Each global time domain is required to have

**Link time** –

**Post-build time** –

**Description** Defines the time where the 1st regular cycle time based message transmission takes

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a TX debounce time for SYNC and OFS messages

<span id="page-80-3"></span>compared to a message before with the same PDU. Unit: seconds

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

<span id="page-80-2"></span>5

81 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-80-4"></span>place, after an immediate transmission before. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-80-1"></span>exactly one global time master. This master may or may not exist on the configured

FlexRay

CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not supported.

ICV\_NOT\_SUPPORTED The Timesync module shall not generate the ICV.

<span id="page-81-5"></span>ICV\_SUPPORTED The Timesync module shall generate the ICV.

<span id="page-81-2"></span><span id="page-81-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CRC\_SUPPORTED This represents a configuration where CRC is supported.

<span id="page-81-4"></span><span id="page-81-3"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV generation shall be supported.

**Link time** –

<span id="page-81-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

82 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

**Parameter Name** FrTSynGlobalTimeTxIcvSecured **Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**Type** EcucEnumerationParamDef

**Default value** [ICV\\_NOT\\_SUPPORTED](#page-81-2)

**SWS Item [ECUC\_FrTSyn\_00014] Parameter Name** FrTSynGlobalTimeTxPeriod **Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**Type** EcucFloatParamDef

**Description** This represents the TX period. Unit: seconds

**Value Configuration Class**

**Range**

**Range**

**Type** EcucEnumerationParamDef

FlexRay

PDU sent by the global time master for the given global time

0..1 This container collects configuration that shall be used for ICV

**SWS Item [ECUC\_FrTSyn\_00031] Parameter Name** FrTSynImmediateTimeSync **Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[FrTSynGlobalTimeTxIcv](#page-85-1)

[Generation](#page-85-1)

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Fr

**Link time** –

**Post-build time** –

[FrTSynGlobalTimeMasterPdu](#page-84-1) 1 This container carries all properties required to configure the

domain.

83 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

generation.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-82-0"></span>TSyn\_MainFunction().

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

**Figure 10.5: FrTSynGlobalTimeMaster** 84 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

min = 0 max = INF

min = 0 max = 4

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FlexRay

AUTOSAR CP R23-11

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

ICV\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

ICV\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef

<span id="page-84-0"></span>**10.2.11 FrTSynGlobalTimeMasterPdu**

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

**SWS Item [ECUC\_FrTSyn\_00020] Parameter Name** FrTSynGlobalTimePduRef **Parent Container** [FrTSynGlobalTimeMasterPdu](#page-84-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00008] Container Name** FrTSynGlobalTimeMasterPdu **Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**SWS Item [ECUC\_FrTSyn\_00007]**

**Parameter Name** FrTSynGlobalTimeMasterHandleId **Parent Container** [FrTSynGlobalTimeMasterPdu](#page-84-1)

**Description** This container carries all properties required to configure the PDU sent by the global time master for the given global time domain.

**Description** This represents the handle ID of the PDU that contains the global time information.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

85 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The global time master of a global time domain acts as the sender of the Pdu while all

withAuto = true

<span id="page-84-1"></span>FlexRay

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

+subContainer +subContainer

FrTSynGlobalTimePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.6: FrTSynGlobalTimePdu**

+destination

**Description** This container collects configuration that shall be used for ICV generation.

**Link time** –

**Post-build time** –

86 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

<span id="page-85-1"></span>**Tags:** atp.Status=draft

+reference

<span id="page-85-0"></span>**10.2.12 FrTSynGlobalTimeTxIcvGeneration**

**Container Name** FrTSynGlobalTimeTxIcvGeneration

**SWS Item [ECUC\_FrTSyn\_00049]**

**Parent Container** [FrTSynGlobalTimeMaster](#page-80-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeMasterHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+subContainer

FlexRay

AUTOSAR CP R23-11

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

+parameter

+subContainer

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-86-2"></span>ICV\_MAC Symmetric cryptography selection for the ICV generation.

<span id="page-86-3"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous behavior).

A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

**Link time** –

<span id="page-86-0"></span>**Post-build time** –

**Description** Length of ICV to be transmitted within Sync Message on the bus. **Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

87 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

<span id="page-86-4"></span>**Tags:** atp.Status=draft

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

**Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-85-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00054] Parameter Name** FrTSynIcvGenerationTimeout **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-85-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

**Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-85-1)

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

<span id="page-86-1"></span>**Tags:** atp.Status=draft

FlexRay

<span id="page-87-1"></span>4

**Post-build time** –

**Description** This parameter specifies the number of authentication build attempts that are to be

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

5

88 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-87-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

**Tags:** atp.Status=draft

zero is set, then only one ICV generation attempt is done.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

carried out when the generation of the ICV failed for a given SYNC/OFS message. If

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_FrTSyn\_00053] Parameter Name** FrTSynIcvGenerationJobRef **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-85-1)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_FrTSyn\_00050] Parameter Name** FrTSynIcvGenerationFvIdRef **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-85-1)

**SWS Item [ECUC\_FrTSyn\_00065]**

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynTxAuthenticationBuildAttempts **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-85-1)

FlexRay

4

89 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Post-build time** –

**Scope / Dependency** scope: local

**No Included Containers**

FlexRay

+literal

+destination

+literal

+destination

FrTSynIcvGenerationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynIcvGenerationBase: EcucEnumerationParamDef

FrTSynIcvGenerationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynTxAuthenticationBuildAttempts: EcucIntegerParamDef

**Figure 10.7: FrTSynGlobalTimeTxIcvGeneration**

90 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrTSynIcvTxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynIcvGenerationTimeout: EcucFloatParamDef

min = 0 max = 236 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

+parameter

+parameter

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

AUTOSAR CP R23-11

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

ICV\_MAC: EcucEnumerationLiteralDef

ICV\_SIGNATURE: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

<span id="page-90-0"></span>**10.2.13 FrTSynGlobalTimeSlave**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00017] Parameter Name** FrTSynRxCrcValidated **Parent Container** [FrTSynGlobalTimeSlave](#page-90-4)

**SWS Item [ECUC\_FrTSyn\_00022]**

**Parent Container** [FrTSynGlobalTimeSlave](#page-90-4)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_FrTSyn\_00010] Container Name** FrTSynGlobalTimeSlave **Parent Container** [FrTSynGlobalTimeDomain](#page-72-2)

**SWS Item [ECUC\_FrTSyn\_00043]**

**Parent Container** [FrTSynGlobalTimeSlave](#page-90-4)

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeSequenceCounterHysteresis

**Parameter Name** FrTSynGlobalTimeSequenceCounterJumpWidth

**Description** This represents the time slave for the enclosing global time domain.

**Link time** –

**Post-build time** –

**Description** FrTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Link time** –

**Post-build time** –

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap of the

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not CRC validation shall be supported.

<span id="page-90-1"></span>5

91 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Timeout state until a Time Tuple is forwarded to the StbM.

**Pre-compile time** X All Variants

<span id="page-90-2"></span>Sequence Counter between two SYNC resp. two OFS messages.

**Pre-compile time** X All Variants

<span id="page-90-3"></span>valid SYNC (or OFS) messages that are required by the Time Slave while being in

<span id="page-90-4"></span>**Pre-compile time** X All Variants

FlexRay

Synchronization messages, which are CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

<span id="page-91-1"></span>Synchronization messages, which are not CRC secured. All other Time Synchronization

Synchronization messages which are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization messages

Synchronization messages, which are CRC secured and have the correct CRC. All other Time Synchronization messages are ignored.

<span id="page-91-4"></span>Synchronization messages, which are ICV secured (without actually validating the ICV) and those which are not ICV secured. That means, the Timesync module ignores the ICV.

Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

<span id="page-91-5"></span>**Tags:** atp.Status=draft

messages are ignored. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-91-2"></span>4

CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only Time

<span id="page-91-3"></span>CRC\_OPTIONAL The Timesync module accepts only Time

<span id="page-91-0"></span>CRC\_VALIDATED The Timesync module accepts only Time

<span id="page-91-6"></span>ICV\_IGNORED The Timesync module accepts Time

ICV\_NOT\_VERIFIED The Timesync module accepts only Time

<span id="page-91-7"></span>ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

5

92 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV verification shall be supported.

**Tags:** atp.Status=draft

are ignored.

messages are ignored.

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00055] Parameter Name** FrTSynRxIcvVerificationType **Parent Container** [FrTSynGlobalTimeSlave](#page-90-4)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

FlexRay

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

**Tags:** atp.Status=draft

0..1 This container collects configuration required for ICV verification.

PDU received by the time slave for the given global time domain.

<span id="page-92-0"></span>4

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

[FrTSynGlobalTimeSlavePdu](#page-94-3) 1 This container carries all properties required to configure the

93 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Default value** [ICV\\_IGNORED](#page-91-6)

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Value** false

**Value Configuration Class**

**Included Containers**

[FrTSynGlobalTimeRxIcv](#page-94-2)

[Verification](#page-94-2)

ICV\_VERIFIED The Timesync module accepts only Time

FlexRay

CRC\_IGNORED: EcucEnumerationLiteralDef

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

> ICV\_IGNORED: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

ICV\_VERIFIED: EcucEnumerationLiteralDef

ICV\_NOT\_VERIFIED: EcucEnumerationLiteralDef

ICV\_OPTIONAL: EcucEnumerationLiteralDef

FrTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

FrTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

+literal

+literal

+literal

+literal

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+subContainer

+parameter

+parameter

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynRxIcvVerificationType: EcucEnumerationParamDef defaultValue = ICV\_IGNORED lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.8: FrTSynGlobalTimeSlave**

94 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

<span id="page-94-0"></span>**10.2.14 FrTSynGlobalTimeSlavePdu**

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

**SWS Item [ECUC\_FrTSyn\_00020] Parameter Name** FrTSynGlobalTimePduRef **Parent Container** [FrTSynGlobalTimeSlavePdu](#page-94-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-94-1"></span>**10.2.15 FrTSynGlobalTimeRxIcvVerification**

**Container Name** FrTSynGlobalTimeRxIcvVerification

**SWS Item [ECUC\_FrTSyn\_00056]**

**Parent Container** [FrTSynGlobalTimeSlave](#page-90-4)

**SWS Item [ECUC\_FrTSyn\_00012] Container Name** FrTSynGlobalTimeSlavePdu **Parent Container** [FrTSynGlobalTimeSlave](#page-90-4)

**SWS Item [ECUC\_FrTSyn\_00011]**

**Parameter Name** FrTSynGlobalTimeSlaveHandleId **Parent Container** [FrTSynGlobalTimeSlavePdu](#page-94-3)

**Description** This container carries all properties required to configure the PDU received by the time

**Description** This represents the handle ID of the PDU that contains the global time information.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

<span id="page-94-2"></span>5

95 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

The global time master of a global time domain acts as the sender of the Pdu while all

withAuto = true

<span id="page-94-3"></span>slave for the given global time domain.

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

<span id="page-95-0"></span>5

96 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

<span id="page-95-1"></span>out when the verification of the ICV failed for a given secured SYNC message. If zero

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This container collects configuration required for ICV verification. **Tags:** atp.Status=draft

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_FrTSyn\_00059] Parameter Name** FrTSynIcvRxLength

**Type** EcucIntegerParamDef

**Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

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

**Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

**SWS Item [ECUC\_FrTSyn\_00062] Parameter Name** FrTSynIcvVerificationAttempts **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

**Type** EcucIntegerParamDef

**Configuration Parameters**

FlexRay

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Timeout of ICV verification (respective CSM job completion in asynchronous

**Link time** –

**Post-build time** –

**Description** This parameter specifies the number of authentication build attempts that are to be

**Link time** –

**Post-build time** –

97 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

zero is set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-96-0"></span>ICV\_MAC Symmetric cryptography selection for the ICV verification.

<span id="page-96-1"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV verification.

behaviour). A value of 0 disables the ICV timeout monitoring. Unit: Seconds

<span id="page-96-3"></span>carried out when the verification of the ICV failed for a given SYNC/OFS message. If

**Tags:** atp.Status=draft

<span id="page-96-2"></span>**Tags:** atp.Status=draft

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

**SWS Item [ECUC\_FrTSyn\_00064]**

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynRxAuthenticationBuildAttempts **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00061] Parameter Name** FrTSynIcvVerificationTimeout **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

FlexRay

**SWS Item [ECUC\_FrTSyn\_00057] Parameter Name** FrTSynIcvVerificationFvIdRef **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_FrTSyn\_00060] Parameter Name** FrTSynIcvVerificationJobRef **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-94-2)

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

98 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-97-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

FlexRay

+destination

+literal

+literal

+destination

FrTSynIcvVerificationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynIcvVerificationBase: EcucEnumerationParamDef

FrTSynIcvRxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.9: FrTSynGlobalTimeRxIcvVerification**

<span id="page-98-1"></span>**[SWS\_FrTSyn\_CONSTR\_00001]**{DRAFT} dIf the CSM job used to verify the [ICV](#page-8-10) is configured in synchronous behaviour, then the [FrTSynIcvVerificationTimeout](#page-96-2)

99 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrTSynIcvVerificationTimeout: EcucFloatParamDef

FrTSynIcvVerificationAttempts: EcucIntegerParamDef

FrTSynRxAuthenticationBuildAttempts: EcucIntegerParamDef

FrTSynIcvVerificationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

min = 0 max = 236 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

FrTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-98-0"></span>**10.3 Constraints**

shall be set to 0.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

FlexRay

AUTOSAR CP R23-11

lowerMultiplicity = 0 upperMultiplicity = \*

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

ICV\_MAC: EcucEnumerationLiteralDef

ICV\_SIGNATURE: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

<span id="page-99-1"></span>**[SWS\_FrTSyn\_CONSTR\_00002]**{DRAFT} dIf the CSM job used to generate the [ICV](#page-8-10) is configured in synchronous behavior, then the [FrTSynIcvGenerationTimeout](#page-86-4)

For details refer to the chapter 10.3 "Published Information" in the SWS BSW General

100 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

shall be set to 0.c*[\(RS\\_TS\\_20074\)](#page-16-1)*

<span id="page-99-0"></span>**10.4 Published Information**

[\[3\]](#page-9-5).

FlexRay

<span id="page-100-0"></span>**A Not applicable requirements**

<span id="page-100-1"></span>**[SWS\_FrTSyn\_NA\_00999]** dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-9-3) are not applicable to [FrTSyn](#page-8-1), because they refer either to network types other than FlexRay or to the Time Base Manager modulec*(RS\_TS\_00002, RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00007, RS\_TS\_00008, RS\_TS\_00009, RS\_TS\_00010, RS\_TS\_00011, RS\_TS\_00012, RS\_TS\_00013, RS\_- TS\_00014, RS\_TS\_00015, RS\_TS\_00016, RS\_TS\_00017, RS\_TS\_00018, RS\_- TS\_00019, RS\_TS\_00021, RS\_TS\_00024, RS\_TS\_00025, RS\_TS\_00026, RS\_- TS\_00027, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_00031, RS\_TS\_00032, RS\_- TS\_00033, RS\_TS\_00035, RS\_TS\_00036, RS\_TS\_00037, RS\_TS\_00038, RS\_- TS\_00039, RS\_TS\_20031, RS\_TS\_20032, RS\_TS\_20033, RS\_TS\_20034, RS\_- TS\_20035, RS\_TS\_20036, RS\_TS\_20037, RS\_TS\_20038, RS\_TS\_20047, RS\_- TS\_20048, RS\_TS\_20051, RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054, RS\_- TS\_20058, RS\_TS\_20059, RS\_TS\_20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_-*

101 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*20063, RS\_TS\_20066, RS\_TS\_20068, RS\_TS\_20069, RS\_TS\_20070)*

FlexRay

<span id="page-101-0"></span>**B Change history of AUTOSAR traceable itemss**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R22-11**

<span id="page-101-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-101-3"></span>**B.1.2 Changed Specification Items in R22-11**

[Syn\\_NA\\_00999\]](#page-100-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-101-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_FrTSyn\\_00103\]](#page-51-2) [\[SWS\\_FrTSyn\\_00104\]](#page-51-3) [\[SWS\\_FrTSyn\\_00105\]](#page-51-4) [\[SWS\\_FrTSyn\\_-](#page-20-1) [00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-2) [\[SWS\\_FrTSyn\\_00108\]](#page-22-1) [\[SWS\\_FrTSyn\\_00109\]](#page-23-0) [\[SWS\\_-](#page-19-6) [FrTSyn\\_00110\]](#page-19-6) [\[SWS\\_FrTSyn\\_00111\]](#page-19-7) [\[SWS\\_FrTSyn\\_00112\]](#page-26-3) [\[SWS\\_FrTSyn\\_00113\]](#page-28-4) [\[SWS\\_FrTSyn\\_00114\]](#page-34-1) [\[SWS\\_FrTSyn\\_00115\]](#page-34-2) [\[SWS\\_FrTSyn\\_00116\]](#page-34-3) [\[SWS\\_FrTSyn\\_-](#page-34-4) [00117\]](#page-34-4) [\[SWS\\_FrTSyn\\_00118\]](#page-34-5) [\[SWS\\_FrTSyn\\_00119\]](#page-34-6) [\[SWS\\_FrTSyn\\_00120\]](#page-35-0) [\[SWS\\_-](#page-35-1) [FrTSyn\\_00121\]](#page-35-1) [\[SWS\\_FrTSyn\\_00122\]](#page-35-2) [\[SWS\\_FrTSyn\\_00123\]](#page-35-3) [\[SWS\\_FrTSyn\\_00124\]](#page-35-4) [\[SWS\\_FrTSyn\\_00125\]](#page-35-5) [\[SWS\\_FrTSyn\\_00126\]](#page-36-2) [\[SWS\\_FrTSyn\\_00127\]](#page-36-3) [\[SWS\\_FrTSyn\\_-](#page-37-6) [00128\]](#page-37-6) [\[SWS\\_FrTSyn\\_00129\]](#page-38-6) [\[SWS\\_FrTSyn\\_00130\]](#page-38-7) [\[SWS\\_FrTSyn\\_00131\]](#page-38-8) [\[SWS\\_-](#page-39-4) [FrTSyn\\_00132\]](#page-39-4) [\[SWS\\_FrTSyn\\_00133\]](#page-39-5) [\[SWS\\_FrTSyn\\_00134\]](#page-39-6) [\[SWS\\_FrTSyn\\_00135\]](#page-39-7) [\[SWS\\_FrTSyn\\_00136\]](#page-18-5) [\[SWS\\_FrTSyn\\_00137\]](#page-45-5) [\[SWS\\_FrTSyn\\_00138\]](#page-45-6) [\[SWS\\_FrTSyn\\_-](#page-45-7) [00139\]](#page-45-7) [\[SWS\\_FrTSyn\\_00140\]](#page-46-0) [SWS\_FrTSyn\_00141] [\[SWS\\_FrTSyn\\_00142\]](#page-46-1) [\[SWS\\_-](#page-46-2) [FrTSyn\\_00143\]](#page-46-2) [\[SWS\\_FrTSyn\\_00144\]](#page-46-3) [\[SWS\\_FrTSyn\\_00145\]](#page-46-4) [\[SWS\\_FrTSyn\\_00146\]](#page-46-5) [\[SWS\\_FrTSyn\\_00147\]](#page-47-0) [\[SWS\\_FrTSyn\\_00148\]](#page-47-1) [\[SWS\\_FrTSyn\\_00149\]](#page-47-2) [\[SWS\\_FrTSyn\\_-](#page-49-8) [00150\]](#page-49-8) [\[SWS\\_FrTSyn\\_00151\]](#page-58-2) [\[SWS\\_FrTSyn\\_00152\]](#page-59-3) [\[SWS\\_FrTSyn\\_91000\]](#page-52-6) [\[SWS\\_-](#page-58-1) [FrTSyn\\_91001\]](#page-58-1) [\[SWS\\_FrTSyn\\_91002\]](#page-59-2) [\[SWS\\_FrTSyn\\_CONSTR\\_00001\]](#page-98-1) [\[SWS\\_FrT-](#page-100-1)

[\[SWS\\_FrTSyn\\_00009\]](#page-18-4) [\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_-](#page-26-4) [00018\]](#page-26-4) [\[SWS\\_FrTSyn\\_00019\]](#page-26-1) [\[SWS\\_FrTSyn\\_00021\]](#page-26-2) [\[SWS\\_FrTSyn\\_00022\]](#page-27-3) [\[SWS\\_-](#page-27-1) [FrTSyn\\_00023\]](#page-27-1) [\[SWS\\_FrTSyn\\_00025\]](#page-27-2) [\[SWS\\_FrTSyn\\_00028\]](#page-32-2) [\[SWS\\_FrTSyn\\_00036\]](#page-33-6) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00038\]](#page-37-2) [\[SWS\\_FrTSyn\\_00039\]](#page-37-4) [\[SWS\\_FrTSyn\\_-](#page-37-5) [00040\]](#page-37-5) [\[SWS\\_FrTSyn\\_00042\]](#page-38-2) [\[SWS\\_FrTSyn\\_00043\]](#page-38-4) [\[SWS\\_FrTSyn\\_00044\]](#page-38-5) [\[SWS\\_-](#page-45-4) [FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00056\]](#page-48-2) [\[SWS\\_FrTSyn\\_00057\]](#page-48-1) [\[SWS\\_FrTSyn\\_00059\]](#page-52-5) [\[SWS\\_FrTSyn\\_00060\]](#page-53-3) [\[SWS\\_FrTSyn\\_00061\]](#page-54-5) [\[SWS\\_FrTSyn\\_00062\]](#page-54-6) [\[SWS\\_FrTSyn\\_-](#page-54-7) [00063\]](#page-54-7) [\[SWS\\_FrTSyn\\_00064\]](#page-55-3) [\[SWS\\_FrTSyn\\_00065\]](#page-55-4) [\[SWS\\_FrTSyn\\_00066\]](#page-56-2) [\[SWS\\_-](#page-57-2) [FrTSyn\\_00067\]](#page-57-2) [\[SWS\\_FrTSyn\\_00069\]](#page-57-1) [\[SWS\\_FrTSyn\\_00070\]](#page-57-3) [\[SWS\\_FrTSyn\\_00071\]](#page-60-4) [\[SWS\\_FrTSyn\\_00074\]](#page-60-6) [\[SWS\\_FrTSyn\\_00075\]](#page-61-0) [\[SWS\\_FrTSyn\\_00079\]](#page-21-1) [\[SWS\\_FrTSyn\\_-](#page-22-0)

[00080\]](#page-22-0) [\[SWS\\_FrTSyn\\_00081\]](#page-37-3) [\[SWS\\_FrTSyn\\_00082\]](#page-38-3) [\[SWS\\_FrTSyn\\_00095\]](#page-56-3)

102 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-102-0"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-102-1"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-102-2"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-102-3"></span>**B.1.6 Deleted Constraints in R22-11**

**AUTOSAR Release R23-11**

<span id="page-102-5"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-102-6"></span>**B.2.2 Changed Specification Items in R23-11**

[\[SWS\\_FrTSyn\\_00146\]](#page-46-5) [\[SWS\\_FrTSyn\\_00149\]](#page-47-2)

[FrTSyn\\_00171\]](#page-36-8) [\[SWS\\_FrTSyn\\_00172\]](#page-48-4)

<span id="page-102-4"></span>**B.2 Traceable item history of this document according to**

[\[SWS\\_FrTSyn\\_00153\]](#page-36-4) [\[SWS\\_FrTSyn\\_00154\]](#page-36-5) [\[SWS\\_FrTSyn\\_00155\]](#page-36-6) [\[SWS\\_FrTSyn\\_-](#page-36-7) [00156\]](#page-36-7) [\[SWS\\_FrTSyn\\_00157\]](#page-47-3) [\[SWS\\_FrTSyn\\_00158\]](#page-47-4) [\[SWS\\_FrTSyn\\_00159\]](#page-47-5) [\[SWS\\_-](#page-48-3) [FrTSyn\\_00160\]](#page-48-3) [\[SWS\\_FrTSyn\\_00161\]](#page-31-3) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_-](#page-44-0) [00167\]](#page-44-0) [\[SWS\\_FrTSyn\\_00168\]](#page-44-1) [\[SWS\\_FrTSyn\\_00169\]](#page-29-3) [\[SWS\\_FrTSyn\\_00170\]](#page-29-4) [\[SWS\\_-](#page-36-8)

[\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00019\]](#page-26-1) [\[SWS\\_FrTSyn\\_-](#page-26-2) [00021\]](#page-26-2) [\[SWS\\_FrTSyn\\_00023\]](#page-27-1) [\[SWS\\_FrTSyn\\_00025\]](#page-27-2) [\[SWS\\_FrTSyn\\_00048\]](#page-41-0) [\[SWS\\_-](#page-42-3) [FrTSyn\\_00049\]](#page-42-3) [\[SWS\\_FrTSyn\\_00056\]](#page-48-2) [\[SWS\\_FrTSyn\\_00060\]](#page-53-3) [\[SWS\\_FrTSyn\\_00079\]](#page-21-1) [\[SWS\\_FrTSyn\\_00080\]](#page-22-0) [\[SWS\\_FrTSyn\\_00084\]](#page-29-0) [\[SWS\\_FrTSyn\\_00085\]](#page-29-1) [\[SWS\\_FrTSyn\\_-](#page-29-2) [00086\]](#page-29-2) [\[SWS\\_FrTSyn\\_00089\]](#page-30-3) [\[SWS\\_FrTSyn\\_00090\]](#page-31-0) [\[SWS\\_FrTSyn\\_00091\]](#page-31-1) [\[SWS\\_-](#page-31-2) [FrTSyn\\_00093\]](#page-31-2) [\[SWS\\_FrTSyn\\_00102\]](#page-42-4) [\[SWS\\_FrTSyn\\_00103\]](#page-51-2) [\[SWS\\_FrTSyn\\_00104\]](#page-51-3) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-2) [\[SWS\\_FrTSyn\\_00108\]](#page-22-1) [\[SWS\\_FrTSyn\\_-](#page-23-0) [00109\]](#page-23-0) [\[SWS\\_FrTSyn\\_00112\]](#page-26-3) [\[SWS\\_FrTSyn\\_00113\]](#page-28-4) [\[SWS\\_FrTSyn\\_00119\]](#page-34-6) [\[SWS\\_-](#page-35-5) [FrTSyn\\_00125\]](#page-35-5) [\[SWS\\_FrTSyn\\_00127\]](#page-36-3) [\[SWS\\_FrTSyn\\_00142\]](#page-46-1) [\[SWS\\_FrTSyn\\_00145\]](#page-46-4)

103 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[SWS\_FrTSyn\_00999]

none

none

none

FlexRay

<span id="page-103-0"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-103-1"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-103-2"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-103-3"></span>**B.2.6 Deleted Constraints in R23-11**

104 of 104 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[\[SWS\\_FrTSyn\\_CONSTR\\_00002\]](#page-99-1)

[SWS\_FrTSyn\_00141]

none

none

FlexRay