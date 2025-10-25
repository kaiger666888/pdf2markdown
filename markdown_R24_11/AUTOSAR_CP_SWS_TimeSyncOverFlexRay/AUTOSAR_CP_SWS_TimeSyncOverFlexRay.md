Synchronization over FlexRay

• Offset Time Domains removed

counter validation

behavior

validation

Gateways

5

1 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

of Global Time

• Bugfix for Time Validation

• Time Validation updated for Time

• Post build variant value corrected for FrTSynGlobalTimeMasterHandleId and FrTSynGlobalTimeSlaveHandleId

• Changed lower layer from FrIf to LSduR

• Clarification of / refinement of sequence

• Clarification of / refinement of Timesync message transmission and debouncing

• Incorporation of validation findings for "Secured Time Synchronization"

• Minor content changes, clarifications

• Hysteresis added for sequence counter

• Small enhancement to improve precision

• Support for "Secured Time Synchronization" added

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Managemen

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

2 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

3 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-16-0) 17

[7.1 Overview](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Module Handling](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.1 Initialization](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2.2 FlexRay Interface](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Error Handling](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Message Format](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3.1 SYNC message](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Acting as Time Master](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.1 SYNC message processing](#page-24-0) . . . . . . . . . . . . . . . . . . . 25 [7.4.2 Transmission mode](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.3 Debounce Time](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.4 Immediate Time Synchronization](#page-27-0) . . . . . . . . . . . . . . . . 28

[7.4.5 Calculation and Assembling of Time Synchronization Mes-](#page-30-0)

[7.5 Acting as Time Slave](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.1 SYNC message processing](#page-37-1) . . . . . . . . . . . . . . . . . . . 38

[7.5.2 Validation and Disassembling of Time Synchronization Mes-](#page-39-0)

4 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[sages](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[sages](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[7.5.2.1 Global Time Calculation](#page-39-1) . . . . . . . . . . . . . . . . 40

[7.4.5.1 Global Time Calculation](#page-30-1) . . . . . . . . . . . . . . . . 31 [7.4.5.2 SGW Calculation](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [7.4.5.3 Sequence Counter Calculation](#page-31-1) . . . . . . . . . . . . 32 [7.4.5.4 CRC Calculation](#page-31-2) . . . . . . . . . . . . . . . . . . . . 32 [7.4.5.5 ICV Calculation](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.4.5.6 Message Assembling](#page-36-0) . . . . . . . . . . . . . . . . . . 37

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

FlexRay

[7.5.2.2 SGW Calculation](#page-40-0) . . . . . . . . . . . . . . . . . . . . 41 [7.5.2.3 Sequence Counter Validation](#page-40-1) . . . . . . . . . . . . . 41 [7.5.2.4 CRC Validation](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [7.5.2.5 ICV Verification](#page-45-1) . . . . . . . . . . . . . . . . . . . . . 46 [7.5.2.6 Message Disassembling](#page-50-0) . . . . . . . . . . . . . . . . 51

[7.6 Time Recording](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.6.1 Global Time Measurement Support](#page-51-1) . . . . . . . . . . . . . . 52 [7.6.2 Time Validation](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.7 Security Events](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.8 Error Classification](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.8.1 Development Errors](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [7.8.2 Runtime Errors](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8.3 Production Errors](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.8.4 Extended Production Errors](#page-56-2) . . . . . . . . . . . . . . . . . . . 57

[8 API specification](#page-57-0) 58

[9 Sequence diagrams](#page-68-0) 69

[10 Configuration specification](#page-71-0) 72

5 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[10.1 How to read this chapter](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2 Containers and configuration parameters](#page-71-2) . . . . . . . . . . . . . . . . . 72 [10.2.1 Variants](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.2 FrTSyn](#page-71-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.3 FrTSynGeneral](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 73

[9.1 FlexRay Time Synchronization \(Time Master\)](#page-68-1) . . . . . . . . . . . . . . 69 [9.2 FlexRay Time Synchronization \(Time Slave\)](#page-69-0) . . . . . . . . . . . . . . . 70 [9.3 FlexRay Secure Time Synchronization Sequence](#page-70-0) . . . . . . . . . . . . 71

[8.1 API](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.1.1 Imported types](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [8.1.2 Type definitions](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.1.2.1 FrTSyn\\_ConfigType](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [8.1.2.2 FrTSyn\\_TransmissionModeType](#page-58-2) . . . . . . . . . . . 59 [8.1.3 Function definitions](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.1.3.1 FrTSyn\\_Init](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . 60 [8.1.3.2 FrTSyn\\_GetVersionInfo](#page-59-2) . . . . . . . . . . . . . . . . 60 [8.1.3.3 FrTSyn\\_SetTransmissionMode](#page-60-0) . . . . . . . . . . . . 61 [8.1.4 Call-back notifications](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 62 [8.1.4.1 FrTSyn\\_RxIndication](#page-61-1) . . . . . . . . . . . . . . . . . . 62 [8.1.4.2 FrTSyn\\_TriggerTransmit](#page-62-0) . . . . . . . . . . . . . . . . 63 [8.1.4.3 FrTSyn\\_IcvGenerationIndication](#page-63-0) . . . . . . . . . . . 64 [8.1.4.4 FrTSyn\\_IcvVerificationIndication](#page-64-0) . . . . . . . . . . . 65 [8.1.5 Scheduled functions](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . 65 [8.1.5.1 FrTSyn\\_MainFunction](#page-65-0) . . . . . . . . . . . . . . . . . 66 [8.1.6 Expected Interfaces](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . 66 [8.1.6.1 Mandatory Interfaces](#page-65-2) . . . . . . . . . . . . . . . . . . 66 [8.1.6.2 Optional Interfaces](#page-66-0) . . . . . . . . . . . . . . . . . . . 67

FlexRay

[10.2.4 FrTSynSecurityEventRefs](#page-76-0) . . . . . . . . . . . . . . . . . . . . 77 [10.2.5 FrTSynGlobalTimeDomain](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [10.2.6 FrTSynGlobalTimeSyncDataIDList](#page-81-0) . . . . . . . . . . . . . . . 82 [10.2.7 FrTSynGlobalTimeSyncDataIDListElement](#page-82-0) . . . . . . . . . . 83 [10.2.8 FrTSynGlobalTimeMaster](#page-84-0) . . . . . . . . . . . . . . . . . . . . 85 [10.2.9 FrTSynGlobalTimeMasterPdu](#page-89-0) . . . . . . . . . . . . . . . . . 90 [10.2.10 FrTSynGlobalTimeTxIcvGeneration](#page-91-0) . . . . . . . . . . . . . . 92 [10.2.11 FrTSynGlobalTimeSlave](#page-94-0) . . . . . . . . . . . . . . . . . . . . 95 [10.2.12 FrTSynGlobalTimeSlavePdu](#page-99-0) . . . . . . . . . . . . . . . . . . 100 [10.2.13 FrTSynGlobalTimeRxIcvVerification](#page-100-0) . . . . . . . . . . . . . . 101 [10.3 Constraints](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.4 Published Information](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

[A Not applicable requirements](#page-106-0) 107

[B Change history of AUTOSAR traceable items](#page-107-0) 108

[lease R24-11](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [B.1.1 Added Specification Items in R24-11](#page-107-2) . . . . . . . . . . . . . . 108 [B.1.2 Changed Specification Items in R24-11](#page-107-3) . . . . . . . . . . . . 108 [B.1.3 Deleted Specification Items in R24-11](#page-107-4) . . . . . . . . . . . . . 108 [B.1.4 Added Constraints in R24-11](#page-107-5) . . . . . . . . . . . . . . . . . . 108 [B.1.5 Changed Constraints in R24-11](#page-108-0) . . . . . . . . . . . . . . . . 109 [B.1.6 Deleted Constraints in R24-11](#page-108-1) . . . . . . . . . . . . . . . . . 109

[lease R23-11](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [B.2.1 Added Specification Items in R23-11](#page-108-3) . . . . . . . . . . . . . . 109 [B.2.2 Changed Specification Items in R23-11](#page-108-4) . . . . . . . . . . . . 109 [B.2.3 Deleted Specification Items in R23-11](#page-108-5) . . . . . . . . . . . . . 109 [B.2.4 Added Constraints in R23-11](#page-108-6) . . . . . . . . . . . . . . . . . . 109 [B.2.5 Changed Constraints in R23-11](#page-109-0) . . . . . . . . . . . . . . . . 110 [B.2.6 Deleted Constraints in R23-11](#page-109-1) . . . . . . . . . . . . . . . . . 110

[lease R22-11](#page-109-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [B.3.1 Added Specification Items in R22-11](#page-109-3) . . . . . . . . . . . . . . 110 [B.3.2 Changed Specification Items in R22-11](#page-109-4) . . . . . . . . . . . . 110 [B.3.3 Deleted Specification Items in R22-11](#page-110-0) . . . . . . . . . . . . . 111 [B.3.4 Added Constraints in R22-11](#page-110-1) . . . . . . . . . . . . . . . . . . 111 [B.3.5 Changed Constraints in R22-11](#page-110-2) . . . . . . . . . . . . . . . . 111 [B.3.6 Deleted Constraints in R22-11](#page-110-3) . . . . . . . . . . . . . . . . . 111

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-107-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-108-2)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-109-2)

6 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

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

7 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-7-0"></span>**Figure 1.1: FlexRay Time Synchronization Mechanism**

The [FrTSyn](#page-8-1) also supports securing the global time messages on the FlexRay communication bus. The figure below shows the time provider modules interface with the

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

8 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

security modules in the AUTOSAR Layered Architecture.

**Architecture**

FlexRay

<span id="page-8-0"></span>**2 Acronyms, Abbreviations, and Definitions**

**Abbreviation Description**

<span id="page-8-13"></span>FR FlexRay

GTM Global Time Master

<span id="page-8-5"></span>BswM BSW Mode Manager module

<span id="page-8-14"></span><span id="page-8-7"></span>CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

<span id="page-8-18"></span><span id="page-8-6"></span>Det Default Error Tracer module FCNT FlexRay Cycle Counter

<span id="page-8-3"></span>FrIf FlexRay interface module

<span id="page-8-16"></span><span id="page-8-10"></span>FVL Freshness Value Length FVM Freshness Value Manager ICV Integrity Check Value

<span id="page-8-4"></span>LSduR L-SDU Router module

Timesync Time Synchronization

<span id="page-8-17"></span><span id="page-8-11"></span>ICVL Integrity Check Value Length

MAC Message Authentication Code

<span id="page-8-15"></span><span id="page-8-2"></span>StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

<span id="page-8-9"></span>FV Freshness Value

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-8-1"></span>FrTSyn Time Synchronization over FlexRay module

<span id="page-8-8"></span>IdsM Intrusion Detection System Manager module

<span id="page-8-19"></span><span id="page-8-12"></span>SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

9 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

sary [\[2\]](#page-9-4).

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-9-3). For general terms and abbreviations refer to the AUTOSAR Glos-

Debounce Time Minimum gap between two Tx messages with the same PDU

FlexRay

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CRCLibrary

<span id="page-9-9"></span>[7] Specification of Crypto Service Manager

<span id="page-9-8"></span>[6] Specification of CRC Routines

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for [FrTSyn](#page-8-1).

General], which is also valid for [FrTSyn](#page-8-1).

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-9-7"></span>[5] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-9-10"></span>[8] Specification of Intrusion Detection System Manager

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-9-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-4"></span>[2] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

FlexRay

<span id="page-10-0"></span>**4 Constraints and assumptions**

clock with a worst-case accuracy of 2µs.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

system the ECUs are connected to.

Time Masters, Time Gateways and Time Slaves shall work with a Time Base reference

Automotive systems requiring a common Time Base for ECUs regardless of which bus

11 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-10-1"></span>**4.1 Limitations**

FlexRay

FrTSyn\_GetVersionInfo

«derived\_generic\_interface» FrTSyn\_TriggerTransmit

«derived\_generic\_interface» FrTSyn\_RxIndication

FrTSyn\_Init

FrTSyn\_MainFunction

FrTSyn\_SetTransmissionMode

FrTSyn\_Types

FrTSyn\_IcvGenerationIndication

StbM\_GetTimeBaseUpdateCounter

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

**Figure 5.1: Module dependencies of the [FrTSyn](#page-8-1) module**

12 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

«optional»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

StbM\_FrSetSlaveTimingData

StbM\_FrSetMasterTimingData

StbM\_GetTxFreshness

StbM\_GetTxFreshnessTruncData

StbM\_SPduTxConfirmation

StbM\_GetRxFreshness

StbM\_GetTimeBaseStatus

FrTSyn\_IcvVerificationIndication

<span id="page-11-0"></span>**5 Dependencies to other modules**

FrIf\_GetGlobalTime

FrIf\_GetState

StbM\_GetCurrentTime

Det\_ReportError

«derived\_generic\_interface» LSduR\_FrTSynTransmit

StbM\_BusSetGlobalTime

FrIf\_GetCycleLength

FrIf\_GetMacroticksPerCycle

Det\_ReportRuntimeError

Csm\_MacGenerate

Csm\_SignatureGenerate

Csm\_MacVerify

Csm\_SignatureVerify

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

«mandatory»

«mandatory»

«optional»

«mandatory»

«optional»

«mandatory»

IdsM\_SetSecurityEventWithContextData

Crc\_CalculateCRC8H2F

StbM\_GetCurrentVirtualLocalTime

The Time Synchronization over FlexRay ([FrTSyn](#page-8-1)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-8-2)), the FlexRay Interface ([FrIf](#page-8-3)), the L-SDU Router [\(](#page-8-4) [LSduR](#page-8-4)), the BSW Mode Manager ([BswM](#page-8-5)), the Default Error Tracer ([Det](#page-8-6)), the Crypto

Service Manager ([CSM](#page-8-7)), and the Intrusion Detection System Manager ([IdsM](#page-8-8)).

«module» FrTSyn

FlexRay

• [StbM](#page-8-2) -

• [CSM](#page-8-7) -

[\[3\]](#page-9-5).

[\[3\]](#page-9-5).

<span id="page-12-0"></span>**5.1 File structure**

<span id="page-12-1"></span>**5.1.1 Code file structure**

<span id="page-12-2"></span>**5.1.2 Header file structure**

**–** Get and set the current time value

• [LSduR](#page-8-4) - Receiving and transmitting messages

• [Det](#page-8-6) - Reporting of development errors

**–** Generation of [ICV](#page-8-11) for Time Master

**–** Verification of [ICV](#page-8-11) for Time Slave

• [IdsM](#page-8-8) - Reporting of Security Events

• [FrIf](#page-8-3) - Accessing the clock unit in the FlexRay controller

• [BswM](#page-8-5) - Coordination of network access (via [FrTSyn\\_SetTransmissionMode](#page-60-1))

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

13 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**–** Get [FV](#page-8-9) from [FVM](#page-8-10)

FlexRay

[\[SWS\\_FrTSyn\\_92001\]](#page-54-2) [\[SWS\\_FrTSyn\\_92002\]](#page-55-2)

[\[SWS\\_FrTSyn\\_00092\]](#page-51-3) [\[SWS\\_FrTSyn\\_00096\]](#page-51-4) [\[SWS\\_FrTSyn\\_00097\]](#page-51-5) [\[SWS\\_FrTSyn\\_00098\]](#page-51-6) [\[SWS\\_FrTSyn\\_00099\]](#page-52-0) [\[SWS\\_FrTSyn\\_00100\]](#page-52-1)

[\[SWS\\_FrTSyn\\_00019\]](#page-24-1) [\[SWS\\_FrTSyn\\_00026\]](#page-25-1) [\[SWS\\_FrTSyn\\_00027\]](#page-26-1) [\[SWS\\_FrTSyn\\_00085\]](#page-26-2) [\[SWS\\_FrTSyn\\_00086\]](#page-27-1) [\[SWS\\_FrTSyn\\_00087\]](#page-28-0) [\[SWS\\_FrTSyn\\_00088\]](#page-28-1) [\[SWS\\_FrTSyn\\_00090\]](#page-29-0) [\[SWS\\_FrTSyn\\_00091\]](#page-29-1) [\[SWS\\_FrTSyn\\_00093\]](#page-29-2) [\[SWS\\_FrTSyn\\_00161\]](#page-29-3) [\[SWS\\_FrTSyn\\_00169\]](#page-26-3) [\[SWS\\_FrTSyn\\_00170\]](#page-27-2) [\[SWS\\_FrTSyn\\_00173\]](#page-24-2)

[\[SWS\\_FrTSyn\\_00041\]](#page-38-0) [\[SWS\\_FrTSyn\\_00078\]](#page-17-3)

[\[SWS\\_FrTSyn\\_00006\]](#page-16-5) [\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00021\]](#page-25-2) [\[SWS\\_FrTSyn\\_00030\]](#page-31-3) [\[SWS\\_FrTSyn\\_00031\]](#page-31-4) [\[SWS\\_FrTSyn\\_00035\]](#page-31-5) [\[SWS\\_FrTSyn\\_00036\]](#page-32-1) [\[SWS\\_FrTSyn\\_00078\]](#page-17-3) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-1) [\[SWS\\_FrTSyn\\_00112\]](#page-25-3) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_00167\]](#page-44-0)

[\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00038\]](#page-37-2) [\[SWS\\_FrTSyn\\_00041\]](#page-38-0) [\[SWS\\_FrTSyn\\_00050\]](#page-45-2) [\[SWS\\_FrTSyn\\_00054\]](#page-45-3) [\[SWS\\_FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00057\]](#page-50-1) [\[SWS\\_FrTSyn\\_00058\]](#page-17-4) [\[SWS\\_FrTSyn\\_00081\]](#page-37-3) [\[SWS\\_FrTSyn\\_00094\]](#page-40-2) [\[SWS\\_FrTSyn\\_00107\]](#page-21-1) [\[SWS\\_FrTSyn\\_00150\]](#page-50-2) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_00167\]](#page-44-0)

[\[SWS\\_FrTSyn\\_00003\]](#page-16-4)

[\[SWS\\_FrTSyn\\_00003\]](#page-16-4)

[\[SWS\\_FrTSyn\\_00101\]](#page-53-1)

[\[SWS\\_FrTSyn\\_00094\]](#page-40-2)

[\[SWS\\_FrTSyn\\_00168\]](#page-44-1)

[\[SWS\\_FrTSyn\\_00168\]](#page-44-1)

5

14 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-13-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

Base with a configurable startup

Synchronization shall initialize the Global Time Base with a configurable

Synchronization shall provide measurement data to the application

shall provide a Time Base after reception of a valid protocol

shall support means to protect the Time Synchronization protocol

shall detect and handle timeout and integrity errors in the Time Synchronization protocol

shall trigger Time Base Synchronization transmission

<span id="page-13-1"></span>**[RS\_TS\_00003]** The TS shall initialize the Local Time

startup value.

<span id="page-13-6"></span>**[RS\_TS\_20039]** The Timesync over FlexRay module

<span id="page-13-4"></span>**[RS\_TS\_20040]** The Timesync over FlexRay module

<span id="page-13-3"></span>**[RS\_TS\_20041]** The Timesync over FlexRay module

<span id="page-13-5"></span>**[RS\_TS\_20042]** The Timesync over FlexRay module

information

value

<span id="page-13-2"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-13-7"></span>**[RS\_TS\_00034]** The Implementation of Time

not fulfilled by this document.

The following tables reference the requirements specified in [\[1,](#page-9-3) RS TimeSync] and [\[4,](#page-9-6) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-13-8"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_FrTSyn\\_00103\]](#page-54-0) [\[SWS\\_FrTSyn\\_92000\]](#page-54-1)

FlexRay

[\[SWS\\_FrTSyn\\_00007\]](#page-18-0) [\[SWS\\_FrTSyn\\_00009\]](#page-18-1) [\[SWS\\_FrTSyn\\_00010\]](#page-18-2) [\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00018\]](#page-24-3) [\[SWS\\_FrTSyn\\_00019\]](#page-24-1) [\[SWS\\_FrTSyn\\_00020\]](#page-31-6) [\[SWS\\_FrTSyn\\_00021\]](#page-25-2) [\[SWS\\_FrTSyn\\_00026\]](#page-25-1) [\[SWS\\_FrTSyn\\_00027\]](#page-26-1) [\[SWS\\_FrTSyn\\_00028\]](#page-30-2) [\[SWS\\_FrTSyn\\_00030\]](#page-31-3) [\[SWS\\_FrTSyn\\_00031\]](#page-31-4) [\[SWS\\_FrTSyn\\_00035\]](#page-31-5) [\[SWS\\_FrTSyn\\_00036\]](#page-32-1) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00038\]](#page-37-2) [\[SWS\\_FrTSyn\\_00039\]](#page-37-4) [\[SWS\\_FrTSyn\\_00040\]](#page-37-5) [\[SWS\\_FrTSyn\\_00041\]](#page-38-0) [\[SWS\\_FrTSyn\\_00046\]](#page-39-2) [\[SWS\\_FrTSyn\\_00050\]](#page-45-2) [\[SWS\\_FrTSyn\\_00054\]](#page-45-3) [\[SWS\\_FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00056\]](#page-50-3) [\[SWS\\_FrTSyn\\_00057\]](#page-50-1) [\[SWS\\_FrTSyn\\_00060\]](#page-57-3) [\[SWS\\_FrTSyn\\_00061\]](#page-58-3) [\[SWS\\_FrTSyn\\_00062\]](#page-58-4) [\[SWS\\_FrTSyn\\_00063\]](#page-59-3) [\[SWS\\_FrTSyn\\_00064\]](#page-59-4) [\[SWS\\_FrTSyn\\_00065\]](#page-60-2) [\[SWS\\_FrTSyn\\_00066\]](#page-61-2) [\[SWS\\_FrTSyn\\_00069\]](#page-62-1) [\[SWS\\_FrTSyn\\_00071\]](#page-65-3) [\[SWS\\_FrTSyn\\_00072\]](#page-65-4) [\[SWS\\_FrTSyn\\_00074\]](#page-65-5) [\[SWS\\_FrTSyn\\_00075\]](#page-66-1) [\[SWS\\_FrTSyn\\_00081\]](#page-37-3) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-1) [\[SWS\\_FrTSyn\\_00112\]](#page-25-3) [\[SWS\\_FrTSyn\\_00136\]](#page-18-3)

[\[SWS\\_FrTSyn\\_00150\]](#page-50-2)

[\[SWS\\_FrTSyn\\_00077\]](#page-71-5)

[\[SWS\\_FrTSyn\\_00010\]](#page-18-2) [\[SWS\\_FrTSyn\\_00011\]](#page-18-4) [\[SWS\\_FrTSyn\\_00012\]](#page-19-2) [\[SWS\\_FrTSyn\\_00013\]](#page-19-3)

[\[SWS\\_FrTSyn\\_00009\]](#page-18-1) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-1) [\[SWS\\_FrTSyn\\_00110\]](#page-18-5) [\[SWS\\_FrTSyn\\_00111\]](#page-18-6) [\[SWS\\_FrTSyn\\_00112\]](#page-25-3) [\[SWS\\_FrTSyn\\_00114\]](#page-32-2) [\[SWS\\_FrTSyn\\_00115\]](#page-32-3) [\[SWS\\_FrTSyn\\_00116\]](#page-33-0) [\[SWS\\_FrTSyn\\_00117\]](#page-33-1) [\[SWS\\_FrTSyn\\_00118\]](#page-33-2) [\[SWS\\_FrTSyn\\_00119\]](#page-33-3) [\[SWS\\_FrTSyn\\_00120\]](#page-33-4) [\[SWS\\_FrTSyn\\_00121\]](#page-34-0) [\[SWS\\_FrTSyn\\_00122\]](#page-34-1) [\[SWS\\_FrTSyn\\_00123\]](#page-34-2) [\[SWS\\_FrTSyn\\_00124\]](#page-34-3) [\[SWS\\_FrTSyn\\_00125\]](#page-34-4) [\[SWS\\_FrTSyn\\_00126\]](#page-35-0) [\[SWS\\_FrTSyn\\_00127\]](#page-35-1) [\[SWS\\_FrTSyn\\_00128\]](#page-38-1) [\[SWS\\_FrTSyn\\_00129\]](#page-38-2) [\[SWS\\_FrTSyn\\_00130\]](#page-38-3) [\[SWS\\_FrTSyn\\_00131\]](#page-38-4) [\[SWS\\_FrTSyn\\_00136\]](#page-18-3) [\[SWS\\_FrTSyn\\_00137\]](#page-45-5) [\[SWS\\_FrTSyn\\_00138\]](#page-46-0) [\[SWS\\_FrTSyn\\_00139\]](#page-46-1) [\[SWS\\_FrTSyn\\_00140\]](#page-46-2) [\[SWS\\_FrTSyn\\_00142\]](#page-46-3) [\[SWS\\_FrTSyn\\_00143\]](#page-47-0) [\[SWS\\_FrTSyn\\_00144\]](#page-47-1) [\[SWS\\_FrTSyn\\_00145\]](#page-47-2) [\[SWS\\_FrTSyn\\_00146\]](#page-47-3) [\[SWS\\_FrTSyn\\_00147\]](#page-47-4) [\[SWS\\_FrTSyn\\_00148\]](#page-48-0) [\[SWS\\_FrTSyn\\_00149\]](#page-48-1) [\[SWS\\_FrTSyn\\_00153\]](#page-35-2) [\[SWS\\_FrTSyn\\_00154\]](#page-35-3) [\[SWS\\_FrTSyn\\_00155\]](#page-36-2) [\[SWS\\_FrTSyn\\_00156\]](#page-36-3) [\[SWS\\_FrTSyn\\_00157\]](#page-48-2) [\[SWS\\_FrTSyn\\_00158\]](#page-49-0) [\[SWS\\_FrTSyn\\_00159\]](#page-49-1) [\[SWS\\_FrTSyn\\_00160\]](#page-49-2) [\[SWS\\_FrTSyn\\_00171\]](#page-36-4) [\[SWS\\_FrTSyn\\_00172\]](#page-49-3) [\[SWS\\_FrTSyn\\_91001\]](#page-63-1) [\[SWS\\_FrTSyn\\_91002\]](#page-64-2)

[\[SWS\\_FrTSyn\\_00058\]](#page-17-4) [\[SWS\\_FrTSyn\\_00067\]](#page-61-3) [\[SWS\\_FrTSyn\\_00070\]](#page-62-2) [\[SWS\\_FrTSyn\\_00095\]](#page-60-3) [\[SWS\\_FrTSyn\\_00151\]](#page-63-2) [\[SWS\\_FrTSyn\\_00152\]](#page-64-3)

4

**Requirement Description Satisfied by**

time measurement and synchronization over FlexRay

shall support a protocol for precise

shall support user specific data within

synchronization over FlexRay shall

Synchronization module to support different roles for a Time Base

shall support means to secure the Time Synchronization protocol

Modules shall check passed API

5

15 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

parameters for validity

the time measurement and synchronization protocol

allow the FlexRay Time

<span id="page-14-1"></span>**[RS\_TS\_20043]** The Timesync over FlexRay module

<span id="page-14-3"></span>**[RS\_TS\_20045]** The Timesync over FlexRay module

<span id="page-14-2"></span>**[RS\_TS\_20074]** The Timesync over FlexRay module

<span id="page-14-0"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-4"></span>**[RS\_TS\_20046]** The configuration for Time

FlexRay

[\[SWS\\_FrTSyn\\_00095\]](#page-60-3) [\[SWS\\_FrTSyn\\_00151\]](#page-63-2)

[\[SWS\\_FrTSyn\\_00152\]](#page-64-3)

4

**Table 6.1: Requirements Tracing**

16 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-15-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_FrTSyn\\_00067\]](#page-61-3) [\[SWS\\_FrTSyn\\_00070\]](#page-62-2)

<span id="page-15-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FrTSyn\\_00059\]](#page-55-3) [\[SWS\\_FrTSyn\\_91000\]](#page-56-3)

**Requirement Description Satisfied by**

<span id="page-15-0"></span>**[SRS\_BSW\_00489]** Reporting of security events [\[SWS\\_FrTSyn\\_00105\]](#page-53-2)

FlexRay

<span id="page-16-0"></span>**7 Functional specification**

<span id="page-16-1"></span>**7.1 Overview**

over FlexRay.

initialized.

c

c

<span id="page-16-3"></span>**7.2.1 Initialization**

<span id="page-16-4"></span>**[SWS\_FrTSyn\_00003]**

<span id="page-16-5"></span>**[SWS\_FrTSyn\_00006]**

*Upstream requirements:* [RS\\_TS\\_20041](#page-13-3)

*Upstream requirements:* [RS\\_TS\\_00003,](#page-13-1) [RS\\_TS\\_00004](#page-13-2)

<span id="page-16-2"></span>**7.2 Module Handling**

This chapter defines the behavior of the Time Synchronization over FlexRay. The API of the module is defined in chapter [8,](#page-57-0) while the configuration is defined in chapter [10.](#page-71-0)

The Time Synchronization over FlexRay is responsible to ensure the collection and distribution of Synchronized Time information across the FlexRay network. It interacts

This section contains description of auxiliary functionality of the Time Synchronization

The Time Synchronization over FlexRay is initialized via [FrTSyn\\_Init](#page-59-5). Except for [FrTSyn\\_GetVersionInfo](#page-59-6) and [FrTSyn\\_Init](#page-59-5), the API functions of the Time Synchronization over FlexRay may only be called when the module has been properly

dA call to [FrTSyn\\_Init](#page-59-5) initializes all internal variables and sets the Time Synchronization over FlexRay to the initialized state.

dThe Sequence Counter ([SC](#page-8-12)) shall be initialized with 0.

17 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Time Synchronization principles and common wording is described in [\[5\]](#page-9-7) and [\[1\]](#page-9-3).

with the [StbM](#page-8-2) and provides all FlexRay specific functions to the [StbM](#page-8-2).

FlexRay

<span id="page-17-0"></span>**7.2.2 FlexRay Interface**

<span id="page-17-3"></span>**[SWS\_FrTSyn\_00078]**

to the FlexRay global time.c

<span id="page-17-1"></span>**7.2.3 Error Handling**

<span id="page-17-4"></span>**[SWS\_FrTSyn\_00058]**

<span id="page-17-2"></span>**7.3 Message Format**

protection of these messages.

evaluating the [ICV](#page-8-11).

the [CRC](#page-8-14).

*Upstream requirements:* [RS\\_TS\\_20040,](#page-13-4) [RS\\_TS\\_20041](#page-13-3)

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [SRS\\_BSW\\_00323](#page-14-0)

state but shall simply report the error event.c

The multiplexer is located in byte 0, named Type.

messages are sent by the same Time Master or Time Gateway.

messages are sent by different Time Masters or Time Gateways.

dThe [FrTSyn](#page-8-1) module shall call FrIf\_GetGlobalTime only if FrIf\_GetState returns FRIF\_STATE\_ONLINE. This is to ensure that FrIf\_GetGlobalTime returns valid time information, i.e. that the FlexRay communication controller is synchronous

dOn errors and exceptions, the [FrTSyn](#page-8-1) module shall not modify its current module

SYNC messages may share the same [FR](#page-8-13) PDU by using a multiplexed signal group.

For different Time Domains the same [FR](#page-8-13) PDU may be used if Time Synchronization

For different Time Domains different [FR](#page-8-13) PDUs shall be used if Time Synchronization

The usage of [CRC](#page-8-14) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle [CRC](#page-8-14) protected time synchronization messages if the receiver does not support the [CRC](#page-8-14) calculation. Hence it might be possible, that a receiver is just using the given Time Base value, without evaluating

SYNC messages can be [ICV](#page-8-11) secured. This provides the integrity and authenticity

The usage of a [ICV](#page-8-11) is optional. To ensure a great variability between several time observing units, the configuration decides on how to handle [ICV](#page-8-11) secured Time Synchronization messages if the receiver does not support the [ICV](#page-8-11) calculation. Hence it might be possible, that a receiver is just using the given Time Base value without

18 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-18-0"></span>**[SWS\_FrTSyn\_00007]**

<span id="page-18-1"></span>**[SWS\_FrTSyn\_00009]**

Length shall be 16.c

<span id="page-18-3"></span>**[SWS\_FrTSyn\_00136]**

<span id="page-18-5"></span>**[SWS\_FrTSyn\_00110]**

<span id="page-18-6"></span>**[SWS\_FrTSyn\_00111]**

<span id="page-18-2"></span>**[SWS\_FrTSyn\_00010]**

<span id="page-18-4"></span>**[SWS\_FrTSyn\_00011]**

format.c

sages.c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20045](#page-14-3)

message shall end with byte 17.c

shall follow immediately, starting with byte 18.c

*Upstream requirements:* [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20045](#page-14-3)

[ICV](#page-8-11) fields.

dian".c

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20074](#page-14-2)

ValueLength) and the [ICV](#page-8-11) length ([FrTSynIcvTxLength](#page-92-0)).c

dThe byte order for time values inside Time Synchronization messages is "Big En-

dIf the message type is 0x10 or 0x20 (not [ICV](#page-8-11) secured [SYNC](#page-8-15) messages), the Payload

The length of [ICV](#page-8-11) secured messages depends on the length of the variable [FV](#page-8-9) and

dIf the message type is 0x50 or 0x60 ([ICV](#page-8-11) secured [SYNC](#page-8-15) messages), the Payload Length shall be 18 .. 254, depending on the configured [FV](#page-8-9) length (StbMFreshness-

dFor [SYNC](#page-8-15) messages, if the [FVL](#page-8-16) field is 0, there shall be no [FV](#page-8-9) field, i.e., the [ICV](#page-8-11) field

dFor [SYNC](#page-8-15) messages, if the [ICVL](#page-8-17) field is 0, there shall be no [ICV](#page-8-11) field, i.e., the [SYNC](#page-8-15)

dTime Synchronization messages contain User Data according to the given message

dUser Data shall be read consistently from the incoming Time Synchronization mes-

19 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-19-2"></span>**[SWS\_FrTSyn\_00012]**

<span id="page-19-3"></span>**[SWS\_FrTSyn\_00013]**

<span id="page-19-0"></span>**7.3.1 SYNC message**

• [\[SWS\\_FrTSyn\\_00014\]](#page-19-1)

• [\[SWS\\_FrTSyn\\_00015\]](#page-20-0)

• [\[SWS\\_FrTSyn\\_00106\]](#page-20-1)

• [\[SWS\\_FrTSyn\\_00107\]](#page-21-1)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043](#page-14-1)

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

1 [SGW](#page-8-19) 0 = SyncToGTM

of User Bytes.c

**cured**

d

*Upstream requirements:* [RS\\_TS\\_20045](#page-14-3)

shall be set to 0 (default value).c

*Upstream requirements:* [RS\\_TS\\_20045](#page-14-3)

dUser Data shall be written consistently to outgoing Time Synchronization messages.

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the StbM, the remaining User Data Fields

dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0 mapped to StbM\_UserDataType.userByte0 etc.). StbM\_UserDataType.user-DataLength shall be set to the Time Synchronization message type specific number

The message layout of the SYNC messages is defined by the following requirements:

depending on whether the payload is [CRC](#page-8-14) protected and/or [ICV](#page-8-11) secured or not.

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x10 Message Type

2 7..4 D 0..15 Time Domain Id

<span id="page-19-1"></span>**[SWS\_FrTSyn\_00014] SYNC message format - not CRC protected, not ICV se-**

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

20 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

1 = SyncToSubDomain

FlexRay

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

<span id="page-20-0"></span>**[SWS\_FrTSyn\_00015] SYNC message format - CRC protected, not ICV secured**

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

<span id="page-20-1"></span>**[SWS\_FrTSyn\_00106] SYNC message format - not CRC protected, ICV secured**

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-9) Length in bits

21 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-11) Length in bytes

1 = SyncToSubDomain

1 = SyncToSubDomain

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

1 [SGW](#page-8-19) 0 = SyncToGTM

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20074](#page-14-2)

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-9) [FV](#page-8-9) 18+FVL [ICV](#page-8-11) [ICV](#page-8-11)

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x50 Message Type

2 7..4 D 0..15 Time Domain Id

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

16 7 reserved 0

**Byte Bit Position Field Name Field Value Range Description** Type 0x20 Message Type [CRC](#page-8-14) 0..255 Checksum 7..4 D 0..15 Time Domain Id

c

d

c

d

in bytes

FlexRay

<span id="page-21-1"></span>**[SWS\_FrTSyn\_00107] SYNC message format - CRC protected, ICV secured** *Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20074](#page-14-2)

3..0 [SC](#page-8-12) 0..15 Sequence Counter 3 7..2 [FCNT](#page-8-18) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 bit time value in seconds 12..15 SyncTimeNSec 32 bit time value in nanoseconds

6..0 [FVL](#page-8-16) 0..64 [FV](#page-8-9) Length in bits

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time Slave

22 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

17 [ICVL](#page-8-17) 0..236 [ICV](#page-8-11) Length in bytes

1 = SyncToSubDomain

**Byte Bit Position Field Name Field Value Range Description** Type 0x60 Message Type [CRC](#page-8-14) 0..255 Checksum 7..4 D 0..15 Time Domain Id

1 [SGW](#page-8-19) 0 = SyncToGTM

18 [FV](#page-8-9) [FV](#page-8-9) 18+FVL [ICV](#page-8-11) [ICV](#page-8-11)

munication network, being a source for this Time Base.

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

16 7 reserved 0

<span id="page-21-0"></span>**7.4 Acting as Time Master**

for another Time Base.

c

d

in bytes

c

FlexRay

**Figure 7.1: Terminology Example**

If the FrTSyn is configured as a Time Master for Time Domain, the FrTSyn module checks on each [FrTSyn\\_MainFunction](#page-65-6) call the necessity for a Timesync message

[Figure](#page-23-0) [7.2](#page-23-0) illustrates how FrTSyn determines if (immediate and cyclic) message trans-

23 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

transmission for that Time Domain.

mission of a Timesync message is required.

FlexRay

Cyclic SYNC Message Transmission for Time Domain successful?

[yes]

[no] [no]

Set debounceCounter[TimeDomain] = FrTSynGlobalTimeDebounceTime

(cyclicCounter[TimeDomain] == 0) && (timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE)?

Immediate SYNC Message Transmission for Time Domain successful?

Set cyclicMsgResumeCounter[TimeDomain] = FrTSynCyclicMsgResumeTime

[yes]

Set cyclicCounter[TimeDomain] = 0

cyclicMsgResumeCounter[TimeDomain] == 0? (FrTSynGlobalTimeTxPeriod > 0) &&

[yes] [no]

[yes]

[no] [no]

<span id="page-23-0"></span>**Figure 7.2: Timesync Message Transmission**

24 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Transmit Cyclic SYNC Message

Set cyclicCounter[TimeDomain] = FrTSynGlobalTimeTxPeriod

If (FrTSynImmediateTimeSync == TRUE) && (cyclicMsgResumeCounter[TimeDomain] > 0): Decrement cyclicMsgResumeCounter[TimeDomain]

If (FrTSynGlobalTimeDebounceTime > 0) && (debounceCounter[TimeDomain]) > 0: Decrement debounceCounter[TimeDomain]

If (FrTSynGlobalTimeTxPeriod > 0) && (cyclicCounter[TimeDomain] > 0): Decrement cyclicCounter[TimeDomain]

> [transmission completed (i.e., tx confirmation received)]

[ongoing and not completed yet (i.e., no tx confirmation received)]

Timesync Message for Time Domain pending?

[no transmission ongoing]

debounceCounter[TimeDomain] == 0?

(timeBaseUpdateCounter[timeBaseId] changed) && (timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE)?

FrTSynImmediateTimeSync == TRUE?

> Transmit Immediate SYNC Message

[yes]

[yes]

[yes]

[no]

[no]

FlexRay

<span id="page-24-2"></span>**[SWS\_FrTSyn\_00173] SYNC message transmission by LSduR\_FrTSynTransmit**

dA Time Master shall transmit SYNC messages by calling LSduR\_FrTSynTransmit with the PduId derived via [FrTSynGlobalTimePduRef](#page-90-0) of the corresponding Time

dA Time Synchronization message sequence consists of a SYNC message per Time

**Note:** Refer to figure [9.1](#page-68-2) for the sequence diagram of a Time Master.

dFor each configured Time Master (refer to [FrTSynGlobalTimeMaster](#page-84-1)) if

• and the associated cyclicMsgResumeCounter is equal or less than 0,

then the FrTSyn module shall periodically transmit SYNC messages with the cycle [FrTSynGlobalTimeTxPeriod](#page-86-0) including the time value, which will be valid at the

The cyclic transmission shall be started in the earliest possible [FrT-](#page-65-6)[Syn\\_MainFunction](#page-65-6) call once the requirements above are fulfilled.

• In the next [FrTSyn\\_MainFunction](#page-65-6), because GLOBAL\_TIME\_BASE is set out-

• In the current [FrTSyn\\_MainFunction](#page-65-6), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-65-6)

25 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[tion](#page-65-6)). For details on immediate transmission refer to chapter [7.4.4.](#page-27-0)

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

• and [FrTSynGlobalTimeTxPeriod](#page-86-0) is unequal to 0

*Upstream requirements:* [RS\\_TS\\_20039,](#page-13-6) [RS\\_TS\\_20043](#page-14-1)

start of the next FlexRay cycle 0 and User Data.

side the [FrTSyn\\_MainFunction](#page-65-6).

**Note:** "earliest possible" means:

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

<span id="page-24-0"></span>**7.4.1 SYNC message processing**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

<span id="page-24-3"></span>**[SWS\_FrTSyn\_00018]**

<span id="page-24-1"></span>**[SWS\_FrTSyn\_00019]**

Domain.c

Domain.c

c

FlexRay

<span id="page-25-2"></span>**[SWS\_FrTSyn\_00021]**

dIf

If

dIf

If

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043](#page-14-1)

CRC protected and not ICV authenticated).

protected and not ICV authenticated).c

CRC protected, but ICV authenticated).

protected and ICV authenticated).c

*Upstream requirements:* [RS\\_TS\\_20039,](#page-13-6) [RS\\_TS\\_20043](#page-14-1)

<span id="page-25-0"></span>**7.4.2 Transmission mode**

<span id="page-25-1"></span>**[SWS\_FrTSyn\_00026]**

this FlexRay channel.c

<span id="page-25-3"></span>**[SWS\_FrTSyn\_00112]**

• [FrTSynGlobalTimeTxIcvSecured](#page-86-1) is set to [ICV\\_NOT\\_SUPPORTED](#page-86-2)

• [FrTSynGlobalTimeTxCrcSecured](#page-85-0) is set to [CRC\\_NOT\\_SUPPORTED](#page-85-1)

• [FrTSynGlobalTimeTxIcvSecured](#page-86-1) is set to [ICV\\_NOT\\_SUPPORTED](#page-86-2)

• [FrTSynGlobalTimeTxCrcSecured](#page-85-0) is set to [CRC\\_SUPPORTED](#page-85-2)

• [FrTSynGlobalTimeTxIcvSecured](#page-86-1) is set to [ICV\\_SUPPORTED](#page-86-3)

• [FrTSynGlobalTimeTxIcvSecured](#page-86-1) is set to [ICV\\_SUPPORTED](#page-86-3)

• [FrTSynGlobalTimeTxCrcSecured](#page-85-0) is set to [CRC\\_SUPPORTED](#page-85-2)

• [FrTSynGlobalTimeTxCrcSecured](#page-85-0) is set to [CRC\\_NOT\\_SUPPORTED](#page-85-1)

then the message type of the [SYNC](#page-8-15) message shall be 0x50 (i.e., SYNC message not

then the message type of the [SYNC](#page-8-15) message shall be 0x60 (i.e., SYNC message CRC

dIf [FrTSyn\\_SetTransmissionMode\(Controller, Mode\)](#page-60-1)is called and parameter [Mode](#page-60-4) equals [FRTSYN\\_TX\\_OFF](#page-58-5), all transmit requests from FrTSyn shall be omitted on

26 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20074](#page-14-2)

then the message type of the [SYNC](#page-8-15) message shall be 0x10 (i.e., SYNC message not

then the message type of the [SYNC](#page-8-15) message shall be 0x20 (i.e., SYNC message CRC

FlexRay

<span id="page-26-1"></span>**[SWS\_FrTSyn\_00027]**

<span id="page-26-0"></span>**7.4.3 Debounce Time**

<span id="page-26-2"></span>**[SWS\_FrTSyn\_00085]**

dIf for a Time Domain

[TimeDebounceTime](#page-85-3).c

<span id="page-26-3"></span>**[SWS\_FrTSyn\_00169]**

dIf for a Time Domain

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

Transmit returns E\_OK,

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

[TriggerTransmit](#page-62-3) returns E\_OK.

*Upstream requirements:* [RS\\_TS\\_20039,](#page-13-6) [RS\\_TS\\_20043](#page-14-1)

PDU ID shall not be used for different time domains.

channel shall be able to be transmitted.c

dIf [FrTSyn\\_SetTransmissionMode\(Controller, Mode\)](#page-60-1) is called and parameter [Mode](#page-60-4) equals [FRTSYN\\_TX\\_ON](#page-58-6), all transmit requests from FrTSyn on this FlexRay

The FrTSyn debounces FlexRay Tx PDUs of a Time Master to avoid bursts of Timesync

For each Tx PDU the FrTSyn maintains a debounce counter debounceCounter. On each transmission of a Timesync message the debounceCounter is (re-)loaded by the configured debounce time [FrTSynGlobalTimeDebounceTime](#page-85-3). The debounce-Counter is decremented in each FrTSyn main cycle. Transmission of the same PDU can only be triggered, if the debounceCounter has reached the value 0. Refer also

The FrTSyn does not support sharing of PDUs across domains and busses, i.e. same

then the FrTSyn shall set the PDU specific debounceCounter to [FrTSynGlobal-](#page-85-3)

• for a Tx Pdu, which is configured for immediate transmission, LSduR\_FrTSyn-

• and for a Tx Pdu, which is configured for decoupled transmission, [FrTSyn\\_-](#page-62-3)

27 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

to the overall sequence for the Timesync message transmission in [Figure](#page-23-0) [7.2.](#page-23-0)

messages on the bus (e.g. if immediate transmission is enabled).

• [FrTSynGlobalTimeDebounceTime](#page-85-3) is greater than 0

**Note:** A Timesync PDU is considered to be successfully sent, if

• [FrTSynGlobalTimeDebounceTime](#page-85-3) is greater than 0

• and the corresponding Timesync PDU has been successfully sent,

FlexRay

• and the debounceCounter for the corresponding Timesync PDU is greater than

• and the debounceCounter for the corresponding Timesync PDU is greater than

then FrTSyn shall defer the actual transmission of the Timesync message until de-

• and a new immediate or cyclic transmission of a SYNC message is requested,

**Rationale:** While debouncing there is no queuing of multiple transmission requests.

In addition to the cyclic Timesync message transmission an immediate message transmission might be required. Refer also to the overall sequence for the Timesync mes-

28 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Rationale:** While debouncing a new transmission request should not get lost.

then the FrTSyn shall decrement the debounceCounter value by [FrTSynMainFunc-](#page-73-0)

[tionPeriod](#page-73-0) on each invocation of [FrTSyn\\_MainFunction](#page-65-6).c

• [FrTSynGlobalTimeDebounceTime](#page-85-3) is greater than 0

• and a transmission of a TimeSync message is requested,

• [FrTSynGlobalTimeDebounceTime](#page-85-3) is greater than 0

• and a deferred SYNC message transmission request is pending

then the FrTSyn shall discard the pending request for that Time Domain.c

0,

0

<span id="page-27-1"></span>**[SWS\_FrTSyn\_00086]**

dIf for a Time Domain

<span id="page-27-2"></span>**[SWS\_FrTSyn\_00170]**

dIf for a Time Domain

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

bounceCounter is equal or less than 0c

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

The latest request is the best one.

sage transmission in [Figure](#page-23-0) [7.2.](#page-23-0)

<span id="page-27-0"></span>**7.4.4 Immediate Time Synchronization**

FlexRay

<span id="page-28-0"></span>**[SWS\_FrTSyn\_00087]**

<span id="page-28-1"></span>**[SWS\_FrTSyn\_00088]**

StbM\_GetCurrentTime.

changed.c

dIf

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

sages for the corresponding Time Base.c

Counter is running).

• [FrTSynImmediateTimeSync](#page-86-4) is set to TRUE

• and the timeBaseUpdateCounter of a Time Base has changed

• and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set,

then FrTSyn shall trigger an immediate transmission of Time Synchronization mes-

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus or

In addition to the actual trigger condition for an immediate transmission (refer to [\[SWS\\_FrTSyn\\_00088\]](#page-28-1) above) the parameter [FrTSynCyclicMsgResumeTime](#page-84-2) needs to be considered for immediate transmission. Refer also to the trigger condition for

Two main scenarios are relevant for configuration of [FrTSynCyclicMsgResumeTime](#page-84-2)

• With [FrTSynCyclicMsgResumeTime](#page-84-2) and [FrTSynGlobalTimeTxPeriod](#page-86-0) both being configured as zero, a single shot mode is achieved that is solely trig-

• With [FrTSynCyclicMsgResumeTime](#page-84-2) greater than [FrTSynGlobalTimeTx-](#page-86-0)

**–** While Timesync messages are received from the Time Master side, the Timesync messages on the sub-busses are only triggered by immediate transmission (cyclic transmission is suspended while cyclicMsgResume-

**–** If no Timesync messages from the Time Master side are received anymore and a timeout is detected, cyclic transmission takes over (cyclic transmission no longer suspended because cyclicMsgResumeCounter has elapsed)

**–** If reception of Timesync messages from the Time Master side resumes, the Timesync messages on the sub-busses are again triggered by im-

29 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[Period](#page-86-0) a hold-over scenario in a Time Gateway can be configured:

**Note:** The debounceCounter as described in [7.4.3](#page-26-0) shall always be considered.

cyclic Timesync message transmissions (refer to [\[SWS\\_FrTSyn\\_00019\]](#page-24-1)) .

gered by the change of the timeBaseUpdateCounter.

dIf [FrTSynImmediateTimeSync](#page-86-4) is set to TRUE for a Time Base, FrTSyn shall check on each [FrTSyn\\_MainFunction](#page-65-6) call by calling StbM\_GetTimeBaseUpdate-Counter, if the timeBaseUpdateCounter of the corresponding Time Base has

FlexRay

mediate transmission (cyclic transmission is again suspended by running

cyclicMsgResumeCounter)

• [FrTSynImmediateTimeSync](#page-86-4) is set to TRUE

• and [FrTSynCyclicMsgResumeTime](#page-84-2) is greater than 0

[CyclicMsgResumeTime](#page-84-2) for the corresponding Time Domain.c

• and an immediate SYNC message (refer to [\[SWS\\_FrTSyn\\_00088\]](#page-28-1)) is sent,

then the FrTSyn shall set the counter cyclicMsgResumeCounter to [FrTSyn-](#page-84-2)

dIf for a Time Domain the cyclicMsgResumeCounter is greater than 0, then the FrTSyn shall discard cyclic Timesync message transmission requests for that Time

dIf for a Time Domain the cyclicMsgResumeCounter is greater than 0, then the FrT-Syn shall decrement the cyclicMsgResumeCounter of the corresponding Time Domain by [FrTSynMainFunctionPeriod](#page-73-0) on each invocation of [FrTSyn\\_MainFunc-](#page-65-6)

dIf the cyclicMsgResumeCounter is decremented to 0 or below, then the FrTSyn shall resume cyclic Timesync message transmission within the [FrTSyn\\_MainFunc-](#page-65-6)

**Note:** [\[SWS\\_FrTSyn\\_00091\]](#page-29-1) is to ensure, that the first cyclic transmission is requested in the same main function call in which also cyclicMsgResumeCounter reaches 0 (refer to term "earliest possible" main function in [\[SWS\\_FrTSyn\\_00019\]](#page-24-1)). If the mes-

30 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-29-0"></span>**[SWS\_FrTSyn\_00090]**

dIf for a Time Domain

<span id="page-29-2"></span>**[SWS\_FrTSyn\_00093]**

<span id="page-29-3"></span>**[SWS\_FrTSyn\_00161]**

<span id="page-29-1"></span>**[SWS\_FrTSyn\_00091]**

Domain.c

[tion](#page-65-6).c

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

*Upstream requirements:* [RS\\_TS\\_20039](#page-13-6)

[tion](#page-65-6) call by requesting a SYNC message transmission.c

sage is actually transmitted also depends on the debounceCounter.

FlexRay

<span id="page-30-0"></span>**7.4.5 Calculation and Assembling of Time Synchronization Messages**

<span id="page-30-1"></span>**7.4.5.1 Global Time Calculation**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

StbM\_GetCurrentTime

ing steps to distribute the Synchronized Time Base:

rentVirtualLocalTime

2. Protect the following two steps against interruptions:

<span id="page-30-2"></span>**[SWS\_FrTSyn\_00028]**

Time

ond portion of T0)

multiple ways, e.g., by calculating

FlexRay parameter configuration)

architectures or

c

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

dThe transmitter of a Synchronized Time Base (Time Master) shall perform the follow-

1. Retrieve current Synchronized Time Base's Time Tuple as [TSYNC;T0VLT] via

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

3. Calculate the (future) time value of the Time Base at the start of the next FlexRay cycle by T0 = TSYNC + (T1VLT - T0VLT) + (64 - currentCycle) \* CycleLength -

4. Calculate SyncTimeSec (second portion of T0) and SyncTimeNSec (nanosec-

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time in an atomic way, otherwise any delay

**Note:** If the calculation is done on an integer basis the rounding error of the term ( CycleLength / MacroticksPerCycle) needs to be minimized. This can be done in

• ((CycleLength \* currentMacroticks) / MacroticksPerCycle) on 64 bit

• ((((CycleLength \* 256) / MacroticksPerCycle) \* currentMacroticks) / 256) on 32 bit architectures (multiplication by 256 is acceptable for any possible

31 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

(CycleLength / MacroticksPerCycle) \* currentMacroticks

**Note:** Refer to figure [9.1](#page-68-2) for the Time Master sequence of actions.

between them will worsen the precision by the amount of the delay.

FlexRay

CycleLength and MacroticksPerCycle are retrieved via FrIf\_GetCycle-

dThe [SGW](#page-8-19) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBase Status is not set the [SGW](#page-8-19) value shall be SyncToGTM. Otherwise the [SGW](#page-8-19) value shall

dA Sequence Counter ([SC](#page-8-12)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC messages and shall be incremented by 1 on every transmission request of a SYNC message. It shall

dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8) shall be used to calculate the [CRC](#page-8-14), if configured.

dThe DataID shall be calculated as DataID = DataIDList[SC], where Data IDList is given by configuration for each message type (refer to [FrTSynGlobal-](#page-81-1)

32 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Length and FrIf\_GetMacroticksPerCycle.

<span id="page-31-0"></span>**7.4.5.2 SGW Calculation**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

<span id="page-31-1"></span>**7.4.5.3 Sequence Counter Calculation**

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043](#page-14-1)

be set to SyncToSubDomain.c

<span id="page-31-6"></span>**[SWS\_FrTSyn\_00020]**

<span id="page-31-3"></span>**[SWS\_FrTSyn\_00030]**

wrap around at 15 to 0 again.c

<span id="page-31-2"></span>**7.4.5.4 CRC Calculation**

<span id="page-31-4"></span>**[SWS\_FrTSyn\_00031]**

<span id="page-31-5"></span>**[SWS\_FrTSyn\_00035]**

[TimeSyncDataIDList](#page-81-1)).c

c

FlexRay

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

dThe [CRC](#page-8-14) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID, where byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of FV referenced in

• and the configured truncated [FV](#page-8-9) length (StbMFreshnessValueTruncLength)

• and the configured truncated [FV](#page-8-9) length (StbMFreshnessValueTruncLength)

the Time Master shall call StbM\_GetTxFreshnessTruncData to obtain the [FV](#page-8-9) and the truncated [FV](#page-8-9) by using the StbMFreshnessValueId (referenced via the [FrTSyn-](#page-93-0)

Note: Having the configured truncated [FV](#page-8-9) length (StbMFreshnessValueTruncLength) > FV length (StbMFreshnessValueLength) in StbM is not a valid con-

33 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

the Time Master shall call StbM\_GetTxFreshness to obtain the [FV](#page-8-9) by using the StbMFreshnessValueId (referenced via the [FrTSynIcvGenerationFvIdRef](#page-93-0) pa-

• the [FV](#page-8-9) is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-93-0)),

is equal to the FV length (StbMFreshnessValueLength),

• the [FV](#page-8-9) is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-93-0)),

< FV length (StbMFreshnessValueLength),

of data elements of Time Synchronization messages.

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20043](#page-14-1)

<span id="page-32-1"></span>**[SWS\_FrTSyn\_00036]**

<span id="page-32-0"></span>**7.4.5.5 ICV Calculation**

each Time Domain.

dWhen:

rameter).c

dWhen:

figuration.

<span id="page-32-2"></span>**[SWS\_FrTSyn\_00114]**

<span id="page-32-3"></span>**[SWS\_FrTSyn\_00115]**

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

[IcvGenerationFvIdRef](#page-93-0) parameter).c

c

FlexRay

<span id="page-33-0"></span>**[SWS\_FrTSyn\_00116]**

<span id="page-33-1"></span>**[SWS\_FrTSyn\_00117]**

<span id="page-33-2"></span>**[SWS\_FrTSyn\_00118]**

<span id="page-33-3"></span>**[SWS\_FrTSyn\_00119]**

sage.c

c

generation.

<span id="page-33-4"></span>**[SWS\_FrTSyn\_00120]**

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

message with [FV](#page-8-9) and use the full [FV](#page-8-9) in the [ICV](#page-8-11) generation.c

dWhen the [FV](#page-8-9) is not referenced (refer [FrTSynIcvGenerationFvIdRef](#page-93-0)), the Time Master shall not include the [FV](#page-8-9) in the [ICV](#page-8-11) generation and neither in the [SYNC](#page-8-15) mes-

dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct the [SYNC](#page-8-15)

dIf StbM\_GetTxFreshnessTruncData returns E\_OK, the Time Master shall construct the [SYNC](#page-8-15) message with truncated [FV](#page-8-9) and use the full [FV](#page-8-9) in the [ICV](#page-8-11) generation.c

dWhen StbM\_GetTxFreshness or StbM\_GetTxFreshnessTruncData return a

• stop the [ICV](#page-8-11) generation and set the [FVL](#page-8-16) and the [ICVL](#page-8-17) to 0 in the [SYNC](#page-8-15) message,

• call Det\_ReportRuntimeError with parameter ErrorId set to [FRTSYN\\_E\\_-](#page-56-4)

• call IdsM\_SetSecurityEventWithContextData with parameter EventId

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of [CSM](#page-8-7) job used for [ICV](#page-8-11)

dIf [FrTSynIcvGenerationBase](#page-91-1) for the Time Domain is configured to [ICV\\_MAC](#page-91-2), the

34 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Time Master shall call Csm\_MacGenerate to generate the [ICV](#page-8-11) value.c

non-recoverable error code (i.e, E\_NOT\_OK), then the Time Master shall:

[FRESHNESSFAILURE](#page-56-4) (refer [\[SWS\\_FrTSyn\\_91000\]](#page-56-3)),

set to [SEV\\_TSYN\\_FR\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-54-3).

FlexRay

<span id="page-34-0"></span>**[SWS\_FrTSyn\_00121]**

<span id="page-34-1"></span>**[SWS\_FrTSyn\_00122]**

<span id="page-34-2"></span>**[SWS\_FrTSyn\_00123]**

<span id="page-34-3"></span>**[SWS\_FrTSyn\_00124]**

<span id="page-34-4"></span>**[SWS\_FrTSyn\_00125]**

dIf:

dIf:

value.c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

it does not require further calls to [CSM](#page-8-7)).

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

dIf one of the following conditions is true:

[AuthenticationBuildAttempts](#page-92-2),

generation timeout monitoring.c

dIf [FrTSynIcvGenerationBase](#page-91-1) for the Time Domain is configured to [ICV\\_SIG-](#page-91-3)[NATURE](#page-91-3), the Time Master shall call Csm\_SignatureGenerate to generate the [ICV](#page-8-11)

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The [CSM](#page-8-7) job used to generate the [ICV](#page-8-11) can be configured to synchronous or asynchronous behavior. The [ICV](#page-8-11) generation timeout observation should be disabled, when

dIf [FrTSynIcvGenerationTimeout](#page-92-1) is set to 0, the Time Master shall not do [ICV](#page-8-11)

the [CSM](#page-8-7) job used to generate the [ICV](#page-8-11), is configured in synchronous behavior.

• [FrTSynIcvGenerationTimeout](#page-92-1) is set to any value greater than 0,

• and Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK,

• [FrTSynIcvGenerationTimeout](#page-92-1) is set to any value greater than 0,

• the authentication build counter has reached the configuration value [FrTSynTx-](#page-92-2)

35 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• the callback [FrTSyn\\_IcvGenerationIndication](#page-63-3) is called,

the Time Master shall stop the [FrTSynIcvGenerationTimeout](#page-92-1).c

the Time Master shall start the [FrTSynIcvGenerationTimeout](#page-92-1).c

FlexRay

• the verification of the ICV has returned a non-recoverable error such as returning

• [FrTSynIcvGenerationTimeout](#page-92-1) expires before the notification of the [FrT-](#page-63-3)

• stop the [ICV](#page-8-11) generation and set the [FVL](#page-8-16) and the [ICVL](#page-8-17) to 0 in the [SYNC](#page-8-15) message,

• and call IdsM\_SetSecurityEventWithContextData with parameter Even-

dWith the notification of the [FrTSyn\\_IcvGenerationIndication](#page-63-3) callback, the

dWhen the FV is referenced (refer [FrTSynIcvGenerationFvIdRef](#page-93-0)), then the Time Master shall notify the successful transmission of the [SYNC](#page-8-15) message to [FVM](#page-8-10) by calling

dFor every transmission of messages of type 0x50 and 0x60, the Time Master shall shall maintain an authentication build counter (refer to [FrTSynTxAuthentication-](#page-92-2)

dUpon the initial processing of messages of type 0x50 and 0x60 (i.e., upon the first attempt of a freshness value and ICV generation for each received message) the Time

36 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Time Master shall add the generated [ICV](#page-8-11) to the [SYNC](#page-8-15) message and transmit it.c

E\_NOT\_OK or KEY\_FAILURE,

then the Time Master shall

<span id="page-35-0"></span>**[SWS\_FrTSyn\_00126]**

<span id="page-35-1"></span>**[SWS\_FrTSyn\_00127]**

<span id="page-35-2"></span>**[SWS\_FrTSyn\_00153]**

[BuildAttempts](#page-92-2)).c

<span id="page-35-3"></span>**[SWS\_FrTSyn\_00154]**

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

StbM\_SPduTxConfirmation.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

Master shall set the authentication build counter to 0.c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

c

[Syn\\_IcvGenerationIndication](#page-63-3) callback

tId set to [SEV\\_TSYN\\_FR\\_ICV\\_GENERATION\\_FAILED](#page-54-4).

FlexRay

<span id="page-36-2"></span>**[SWS\_FrTSyn\_00155]**

*Status:* DRAFT

thentication build counter.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

next call of [FrTSyn\\_MainFunction](#page-65-6).c

<span id="page-36-0"></span>**7.4.5.6 Message Assembling**

assemble the message as follows:

<span id="page-36-1"></span>**[SWS\_FrTSyn\_00037]**

• Calculate [SC](#page-8-12)

• Calculate [SGW](#page-8-19)

sage)

• the generation of the authenticated message has failed

[FrTSynTxAuthenticationBuildAttempts](#page-92-2),

*Upstream requirements:* [RS\\_TS\\_20043,](#page-14-1) [RS\\_TS\\_20074](#page-14-2)

• Calculate [CRC](#page-8-14) (configuration dependent)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

<span id="page-36-3"></span>**[SWS\_FrTSyn\_00156]**

<span id="page-36-4"></span>**[SWS\_FrTSyn\_00171]**

build counter.c

dIf

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

dIf StbM\_GetTxFreshness or StbM\_GetTxFreshnessTruncData return a recoverable error code (e.g., STBM\_E\_BUSY), then the Time Master shall increment the au-

dIf Csm\_MacGenerate or Csm\_SignatureGenerate return a recoverable error code (e.g., E\_BUSY, QUEUE\_FULL), then the Time Master shall increment the authentication

• and the authentication build counter has not yet reached the configuration value

then the Time Master shall retry the freshness attempt and the ICV calculation in the

dFor each transmission of a Time Synchronization message the FrTSyn module shall

• Copy currentCycle (refer to [\[SWS\\_FrTSyn\\_00028\]](#page-30-2)) to [FCNT](#page-8-18) (for SYNC mes-

37 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• Copy all data to the appropriate position within the related message

FlexRay

• Fetch the [FV](#page-8-9) (configuration dependent) and append the [FVL](#page-8-16), [ICVL](#page-8-17) and [FV](#page-8-9) in the

• Calculate the [ICV](#page-8-11) (configuration dependent) and append it in the appropriate

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x20 / 0x60 and a correct CRC value if [FrTSynRxCrcValidated](#page-96-0) is configured to [CRC\\_VALIDATED](#page-96-1).

dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 if

dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 or

dThe [FrTSyn](#page-8-1) shall only accept a SYNC message with Type equal to 0x10 / 0x50 or a SYNC message with Type equal to 0x20 / 0x60 and a correct CRC value if [FrTSynRxCrcValidated](#page-96-0) is configured to [CRC\\_OPTIONAL](#page-96-4).

38 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

0x20 / 0x60 if [FrTSynRxCrcValidated](#page-96-0) is configured to [CRC\\_IGNORED](#page-96-3).c

[FrTSynRxCrcValidated](#page-96-0) is configured to [CRC\\_NOT\\_VALIDATED](#page-96-2).c

segment of a communication network, being a consumer for this Time Base.

appropriate position within the related message

position within the related message

<span id="page-37-0"></span>**7.5 Acting as Time Slave**

<span id="page-37-1"></span>**7.5.1 SYNC message processing**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

<span id="page-37-2"></span>**[SWS\_FrTSyn\_00038]**

<span id="page-37-4"></span>**[SWS\_FrTSyn\_00039]**

<span id="page-37-5"></span>**[SWS\_FrTSyn\_00040]**

<span id="page-37-3"></span>**[SWS\_FrTSyn\_00081]**

c

c

c

FlexRay

<span id="page-38-1"></span>**[SWS\_FrTSyn\_00128]**

0x60).

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

(Message type: 0x10, 0x20).c

(Message type: 0x50, 0x60).c

not perform the ICV verification.

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

<span id="page-38-3"></span>**[SWS\_FrTSyn\_00130]**

<span id="page-38-4"></span>**[SWS\_FrTSyn\_00131]**

sage type: 0x10, 0x20).c

<span id="page-38-0"></span>**[SWS\_FrTSyn\_00041]**

0x60).c

0x60).

c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

an [ICV](#page-8-11) value (Message type: 0x10, 0x20).

<span id="page-38-2"></span>**[SWS\_FrTSyn\_00129]**

dIf [FrTSynRxIcvVerificationType](#page-97-0) is configured to [ICV\\_VERIFIED](#page-97-1), [FrTSyn](#page-8-1) shall perform ICV verification for [SYNC](#page-8-15) messages with [ICV](#page-8-11) value (Message type: 0x50,

The [FrTSyn](#page-8-1) shall consider ICV verification as failed for [SYNC](#page-8-15) messages without [ICV](#page-8-11)

dIf [FrTSynRxIcvVerificationType](#page-97-0) is configured to [ICV\\_NOT\\_VERIFIED](#page-97-2), the [FrTSyn](#page-8-1) shall not perform the ICV verification and the [SYNC](#page-8-15) messages shall not contain

The [FrTSyn](#page-8-1) shall consider ICV verification as failed for [SYNC](#page-8-15) messages with [ICV](#page-8-11)

dIf [FrTSynRxIcvVerificationType](#page-97-0) is configured to [ICV\\_IGNORED](#page-97-3), [FrTSyn](#page-8-1) shall

The [FrTSyn](#page-8-1) shall ignore the [ICV](#page-8-11) in [SYNC](#page-8-15) messages with [ICV](#page-8-11) (Message type: 0x50,

dIf [FrTSynRxIcvVerificationType](#page-97-0) is configured to [ICV\\_OPTIONAL](#page-97-4), the [FrTSyn](#page-8-1) shall perform ICV verification for [SYNC](#page-8-15) messages with [ICV](#page-8-11) (Message type: 0x50,

The [FrTSyn](#page-8-1) shall not perform ICV verification for [SYNC](#page-8-15) messages without [ICV](#page-8-11) (Mes-

dFor valid SYNC messages a new Time Tuple, consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime.

39 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Upstream requirements:* [RS\\_TS\\_20040,](#page-13-4) [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

FlexRay

<span id="page-39-0"></span>**7.5.2 Validation and Disassembling of Time Synchronization Messages**

will be validated (1st step) and how the message will be disassembled (2nd step).

<span id="page-39-1"></span>**7.5.2.1 Global Time Calculation**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

semble the Synchronized Time Base:

<span id="page-39-2"></span>**[SWS\_FrTSyn\_00046]**

Time

Time Base:

c

This chapter describes the workflow how the items of a Time Synchronization message

dThe receiver of a Synchronized Time Base shall perform the following steps to as-

1. On SYNC message RX indication (or in the subsequent MainFunction call) store

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

(a) T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

(b) If currentCycle is greater or equal than the retrieved [FCNT](#page-8-18) value from the transmitter (Time Master), then the calculated value T1 shall be subtracted by 64 times the FlexRay cycle duration: T1 = T1 - (CycleLength \* 64)

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time atomic, otherwise any delay between

**Note:** In order to minimize rounding errors for the term (CycleLength / Macrotick-PerCycle) in case of integer calculation refer to note below [\[SWS\\_FrTSyn\\_00028\]](#page-30-2).

40 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

3. Calculate Time Tuple [T1; T1VLT] to update the Time Slave's local instance of the

received time value T0 (SyncTimeSec, SyncTimeNSec)

MacrotickPerCycle) \* currentMacroticks)

**Note:** Refer to figure [9.2](#page-69-1) for the Time Slave sequence of actions.

them will worsen the precision by the amount of the delay.

2. Protect the following two steps against interruptions:

rentVirtualLocalTime

FlexRay

<span id="page-40-0"></span>**7.5.2.2 SGW Calculation**

*Upstream requirements:* [RS\\_TS\\_20040,](#page-13-4) [RS\\_TS\\_20042](#page-13-5)

<span id="page-40-1"></span>**7.5.2.3 Sequence Counter Validation**

dIf the [SGW](#page-8-19) value of a [SYNC](#page-8-15) message is set to SyncToSubDomain, the SYNC\_TO\_- GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it shall be set

[Figure](#page-41-0) [7.3](#page-41-0) illustrates the Sequence Counter validation of a Time Slave for SYNC mes-

41 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-40-2"></span>**[SWS\_FrTSyn\_00094]**

to FALSE.c

sages.

FlexRay

Sequence Counter stuck? ((SC(n) - SC(n-1) == 0))

Valid sequence counter (SC) jumps count ++

-

[yes]

<span id="page-41-0"></span>Final

**Figure 7.3: Sequence Counter Validation**

42 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Counter is valid Sequence Counter

 

Initial

Timeout Present? (TIMEOUT bit = 1)

-

-

 

[no]

[yes]

- 

 

 

Sequence counter jump within valid range? ((SC(n) - SC(n-1)) > 0 AND (SC(n) - SC(n-1)) <= FrTSynGlobalTimeSequenceCounterJumpWidth)

[no]

[no]

[yes]

[no]

[yes]

Sequence

[no]

First Message after Startup?

Sequence Counter Jump Width Check enabled? (FrTSynGlobalTimeSequenceCounterJumpWidth > 0)

> Valid sequence counter (SC) jumps count = 1

[yes]

-

 

FlexRay

AUTOSAR CP R24-11

is not valid

[yes]

Valid sequence counter (SC) jumps count = 0

[yes]

First message in Timeout with non-stuck sequence counter

> -

Valid sequence counter (SC) jumps count = 0

- 

Sequence Counter jump below threshold? ((SC(n) - SC(n-1)) <= FrTSynGlobalTimeSequenceCounterJumpWidth)

[no]

[no] [yes]

[no]

Sequence Counter validation still in hysteresis? (Valid sequence counter (SC) jumps count < FrTSynGlobalTimeSequenceCounterHysteresis + 1)

<span id="page-42-0"></span>**[SWS\_FrTSyn\_00162]**

<span id="page-42-1"></span>**[SWS\_FrTSyn\_00163]**

message as valid.c

<span id="page-42-2"></span>**[SWS\_FrTSyn\_00164]**

*Status:* DRAFT

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-96-5) > 0)

value as valid, else as invalid.c

cessful.

**7.5.2.3.1 Sequence Counter Hysteresis**

*Status:* DRAFT

Master.

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

synchronization status timeBaseStatus)

• the message is not the first SYNC message after startup

dUpon reception of a SYNC message, if the message is the first SYNC message after startup, then a Time Slave shall consider the Sequence Counter value as valid.c

**Rationale:** After startup it makes sense to skip the Sequence Counter check and to allow the Sequence Counter of the Time Slave to synchronize to the one of the Time

dUpon reception of a SYNC message, if the Sequence Counter check is disabled for SYNC messages (i.e., [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-96-5) == 0), then a Time Slave shall consider the Sequence Counter value of the SYNC

• and Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-96-5)

• and the Time Domain is not in timeout (i.e., TIMEOUT bit not set in Time Base

then a Time Slave shall check the difference value between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC message.

If the difference value is greater than 0 and less or equal than [FrTSynGlobalTime-](#page-96-5)[SequenceCounterJumpWidth](#page-96-5) , a Time Slave shall consider the Sequence Counter

This chapter specifies how to apply an optional hysteresis ([FrTSynGlobalTimeSe](#page-95-0)[quenceCounterHysteresis](#page-95-0), refer to [\[SWS\\_FrTSyn\\_00168\]](#page-44-1)) to check if the Sequence Counter **value** is valid, i.e., if the Sequence Counter check is actually suc-

43 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

This requires that a number of consecutive Sequence Counter **jump**s are valid. Requirements [\[SWS\\_FrTSyn\\_00165\]](#page-43-0), [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) and [\[SWS\\_FrTSyn\\_00167\]](#page-44-0) specify when an individual Sequence Counter jump is

The hysteresis improves robustness against a scenario with a buggy master implementation or injection of invalid master messages, i.e., when the Sequence Counter increments by more than [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-96-5). In such a scenario (without any hysteresis) a message with any (also invalid) Sequence Counter value would cause the Time Slave to leave the Timeout state although the

• Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-96-5)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the

• Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-96-5)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the message is the first SYNC message in Timeout for which the Sequence

**Rationale:** After a Timeout (e.g., due to a reset or disconnect of the Time Master) it is very likely that the Sequence Counter of the first received Timesync message is [o](#page-96-5)ut of sync, i.e., the Sequence Counter difference exceeds [FrTSynGlobalTimeSe-](#page-96-5)

44 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

then a Time Slave shall consider the Sequence Counter jump as valid.c

then a Time Slave shall consider the Sequence Counter jump as invalid.c

Sequence Counter is not incremented correctly. A hysteresis avoids this.

considered to be valid.

<span id="page-43-0"></span>**[SWS\_FrTSyn\_00165]**

<span id="page-43-1"></span>**[SWS\_FrTSyn\_00166]**

*Status:* DRAFT

*Status:* DRAFT

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-96-5) > 0)

nization status timeBaseStatus)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

previous SYNC message is 0,

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-96-5) > 0)

Counter is not stuck,

nization status timeBaseStatus)

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

FlexRay

[quenceCounterJumpWidth](#page-96-5) . To allow for faster re-synchronization of the Sequence Counter to the Time Master, the Sequence Counter of the first Timesync message is

However, a stuck Sequence Counter will always, i.e., also in this situation, be consid-

• Sequence Counter check is enabled (i.e., [FrTSynGlobalTimeSequence-](#page-96-5)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

• and the Sequence Counter is not stuck, i.e., the value of the difference between the Sequence Counter of the current message and the Sequence Counter of of

• and the message is not the first SYNC message in Timeout for which the Se-

then a Time Slave shall check if the value of the difference between the Sequence Counter of the current message and the Sequence Counter of the previous SYNC message exceeds the threshold [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-96-5) .

If the difference value exceeds the threshold [FrTSynGlobalTimeSequenceCoun](#page-96-5)[terJumpWidth](#page-96-5), a Time Slave shall consider the Sequence Counter jump as in-

• Sequence counter check is enabled (i.e., [FrTSynGlobalTimeSequenceCoun-](#page-96-5)

• and the Time Domain is in timeout (i.e., TIMEOUT bit set in Time Base synchro-

then a Time Slave shall check the number of consecutive valid Sequence Counter jumps (refer to requirements [\[SWS\\_FrTSyn\\_00165\]](#page-43-0), [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) and

45 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

not checked for [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-96-5).

ered as invalid (refer to [\[SWS\\_FrTSyn\\_00165\]](#page-43-0)).

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

<span id="page-44-0"></span>**[SWS\_FrTSyn\_00167]**

valid, else as valid.c

<span id="page-44-1"></span>**[SWS\_FrTSyn\_00168]**

[\[SWS\\_FrTSyn\\_00167\]](#page-44-0))

*Status:* DRAFT

[terJumpWidth](#page-96-5) > 0)

dUpon reception of a SYNC message, if

*Upstream requirements:* [RS\\_TS\\_20041,](#page-13-3) [RS\\_TS\\_20042](#page-13-5)

nization status timeBaseStatus),

*Status:* DRAFT

dUpon reception of a SYNC message, if

[CounterJumpWidth](#page-96-5) > 0)

nization status timeBaseStatus)

the previous message is not 0

quence Counter is not stuck,

FlexRay

If the number of consecutive valid Sequence Counter jumps exceeds the value [FrTSynGlobalTimeSequenceCounterHysteresis](#page-95-0), a Time Slave shall consider

dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-9-8) shall be used to validate the

dThe DataID shall be calculated as DataID = DataIDList[SC], where Data

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

dThe [CRC](#page-8-14) shall be calculated over Time Synchronization message byte 2 to byte 15 and DataID, where byte 2 is applied first, followed by the other bytes in ascending

Refer to the chapter 7.3.13 in StbM [\[5\]](#page-9-7) for the configuration details of [FV](#page-8-9) referenced in

dWhen the [FV](#page-8-9) is referenced (refer [FrTSynIcvVerificationFvIdRef](#page-102-0)) and the [FVL](#page-8-16) of the received [SYNC](#page-8-15) message is greater than 0, the Time Slave shall call the StbM\_-

• the StbMFreshnessValueId from the reference [FrTSynIcvVerification-](#page-102-0)

46 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

the Sequence Counter value as valid, else as invalid.c

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

of data elements of Time Synchronization messages.

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

IDList is given by configuration for each message Type.c

<span id="page-45-0"></span>**7.5.2.4 CRC Validation**

<span id="page-45-2"></span>**[SWS\_FrTSyn\_00050]**

[CRC](#page-8-14), if configured.c

<span id="page-45-3"></span>**[SWS\_FrTSyn\_00054]**

<span id="page-45-4"></span>**[SWS\_FrTSyn\_00055]**

order, and DataID last.c

<span id="page-45-1"></span>**7.5.2.5 ICV Verification**

each Time Domain.

<span id="page-45-5"></span>**[SWS\_FrTSyn\_00137]**

[FvIdRef](#page-102-0),

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

GetRxFreshness Api to obtain the [FV](#page-8-9) by using:

FlexRay

• the StbMTruncatedFreshnessValue as received in the [FV](#page-8-9) field of the [SYNC](#page-8-15)

• the StbMTruncatedFreshnessValueLength as received in the [FVL](#page-8-16) field of

• the StbMFreshnessValueLength from the reference [FrTSynIcvVerifica-](#page-102-0)

• the StbMAuthVerifyAttempts as the number of failed verification attempts for

dWhen the [FVL](#page-8-16) of the received [SYNC](#page-8-15) message is equal to 0, the Time Slave shall not

dWhen the [FV](#page-8-9) is not referenced (refer [FrTSynIcvVerificationFvIdRef](#page-102-0)) and the [FVL](#page-8-16) of the received [SYNC](#page-8-15) message is greater than 0, the Time Slave shall stop the ICV

dIf StbM\_GetRxFreshness returns E\_OK, the Time Slave shall use the [FV](#page-8-9) in ICV

dIf StbM\_GetRxFreshness returns a non-recoverable error code (i.e, E\_NOT\_OK),

• call Det\_ReportRuntimeError with parameter ErrorId set to [FRTSYN\\_E\\_-](#page-56-4)

• and call IdsM\_SetSecurityEventWithContextData with parameter Even-

47 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• consider the ICV verification of the received SYNC message as failed,

[FRESHNESSFAILURE](#page-56-4) (refer to [\[SWS\\_FrTSyn\\_91000\]](#page-56-3))

tId set to [SEV\\_TSYN\\_FR\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-54-3)

the current message (ICV verification attempt counter).

message,

c

the [SYNC](#page-8-15) message,

[tionFvIdRef](#page-102-0),

<span id="page-46-0"></span>**[SWS\_FrTSyn\_00138]**

<span id="page-46-1"></span>**[SWS\_FrTSyn\_00139]**

<span id="page-46-2"></span>**[SWS\_FrTSyn\_00140]**

<span id="page-46-3"></span>**[SWS\_FrTSyn\_00142]**

the Time Slave shall

verification.c

c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

include the [FV](#page-8-9) in the ICV verification.c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

• stop the ICV verification,

verification and consider the ICV verification as failed.c

FlexRay

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of CSM job used for ICV

dIf [FrTSynIcvVerificationBase](#page-101-0) for the Time Domain is configured to [ICV\\_MAC](#page-101-1), the Time Slave shall call Csm\_MacVerify to verify the ICV value, using as many bytes

dIf [FrTSynIcvVerificationBase](#page-101-0) for the Time Domain is configured to [ICV\\_SIG-](#page-101-2)[NATURE](#page-101-2), the Time Slave shall call Csm\_SignatureVerify to verify the ICV value,

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The [CSM](#page-8-7) job used to generate the [ICV](#page-8-11) can be configured to synchronous or asyn-

dIf [FrTSynIcvVerificationTimeout](#page-101-3) is set to 0, then the Time Slave shall not do

dIf Csm\_MacVerify or Csm\_SignatureVerify return a recoverable error code

• and increment the ICV authentication build counter for this SYNC message.

• [FrTSynIcvVerificationTimeout](#page-101-3) is set to any value greater than 0,

48 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

(e.g., CRYPTO\_E\_BUSY or CRYPTO\_QUEUE\_FULL), then the Time Slave shall

• consider the verification of the received SYNC message as failed

verification.

<span id="page-47-0"></span>**[SWS\_FrTSyn\_00143]**

as specified in the [ICVL](#page-8-17).c

<span id="page-47-1"></span>**[SWS\_FrTSyn\_00144]**

chronous behavior.

<span id="page-47-2"></span>**[SWS\_FrTSyn\_00145]**

<span id="page-47-3"></span>**[SWS\_FrTSyn\_00146]**

<span id="page-47-4"></span>**[SWS\_FrTSyn\_00147]**

c

dIf:

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

it does not require further calls to [CSM](#page-8-7)).

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

ICV verification timeout monitoring.c

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

using as many bytes as specified in the [ICVL](#page-8-17).c

FlexRay

• and Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK,

• [FrTSynIcvVerificationTimeout](#page-101-3) is set to any value greater than 0,

• the authentication build counter has reached the configuration value [FrTSynRx-](#page-102-1)

• the ICV verification attempt counter has reached the configuration value [FrT-](#page-101-4)

• the verification of the [ICV](#page-8-11) has returned a non-recoverable error such as returning

• [FrTSynIcvVerificationTimeout](#page-101-3) expires before the notification of the [FrT-](#page-64-4)

• and call IdsM\_SetSecurityEventWithContextData with parameter Even-

dFor every reception of messages that require ICV verification the Time Slave shall maintain an authentication build counter (refer [FrTSynRxAuthenticationBuil-](#page-102-1)

49 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

• stop the ICV verification and consider the ICV verification as failed

tId set to [SEV\\_TSYN\\_FR\\_ICV\\_VERIFICATION\\_FAILED](#page-54-5).

• and the [FrTSyn\\_IcvVerificationIndication](#page-64-4) callback is called,

the Time Slave shall start the [FrTSynIcvVerificationTimeout](#page-101-3).c

the Time Slave shall stop the [FrTSynIcvVerificationTimeout](#page-101-3).c

<span id="page-48-0"></span>**[SWS\_FrTSyn\_00148]**

<span id="page-48-1"></span>**[SWS\_FrTSyn\_00149]**

then the Time Slave shall

<span id="page-48-2"></span>**[SWS\_FrTSyn\_00157]**

[dAttempts](#page-102-1)).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

c

dIf:

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

dIf one of the following conditions is true:

[AuthenticationBuildAttempts](#page-102-1),

[SynIcvVerificationAttempts](#page-101-4),

• the [ICVL](#page-8-17) is 0 in the received [SYNC](#page-8-15) message,

[Syn\\_IcvVerificationIndication](#page-64-4) callback

E\_NOT\_OK, or KEY\_FAILURE,

FlexRay

<span id="page-49-0"></span>**[SWS\_FrTSyn\_00158]**

<span id="page-49-1"></span>**[SWS\_FrTSyn\_00159]**

then the Time Slave shall

<span id="page-49-2"></span>**[SWS\_FrTSyn\_00160]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

call of [FrTSyn\\_MainFunction](#page-65-6).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

<span id="page-49-3"></span>**[SWS\_FrTSyn\_00172]**

c

dIf

c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

• and not do ICV verification.

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

Time Slave shall set the authentication build counter to 0.c

• increment the authentication build counter

• verification of the authenticated message has failed

[FrTSynRxAuthenticationBuildAttempts](#page-102-1),

• increment the ICV verification attempt counter

• and set the authentication build counter to 0.

dUpon the initial processing of messages that require ICV verification (i.e., upon the first attempt of a freshness value and ICV verification for each received message) the

dIf StbM\_GetRxFreshness returns a recoverable error code (e.g., STBM\_E\_BUSY),

• and the authentication build counter has not yet reached the configuration value

then the Time Slave shall retry the freshness attempt and ICV verification in the next

dIf the verification of the ICV could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), then the Time Slave shall

**Note:** Resetting the authentication build counter will prevent dropping the authentica-

50 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

tion process too early even though ICV verification attempts are still possible.

FlexRay

<span id="page-50-0"></span>**7.5.2.6 Message Disassembling**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

[\[SWS\\_FrTSyn\\_00168\]](#page-44-1))

nanoseconds.

[Type](#page-97-0) parameter.

parameter.

<span id="page-50-1"></span>**[SWS\_FrTSyn\_00057]**

<span id="page-50-2"></span>**[SWS\_FrTSyn\_00150]**

c

sage as follows (all conditions must match):

dFor each received Time Synchronization message the [FrTSyn](#page-8-1) shall validate the mes-

2. [SC](#page-8-12) value is valid (refer to requirements [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) to

5. SyncTimeNSec matches the defined range of StbM\_TimeStampType.

6. [CRC](#page-8-14) (including DataID) matches depending on the [FrTSynRxCrcValidated](#page-96-0)

7. ICV verification is successful, depending on the [FrTSynRxIcvVerification-](#page-97-0)

dIf the validation of received Time Synchronization message is successful (refer to [\[SWS\\_FrTSyn\\_00056\]](#page-50-3)), the [FrTSyn](#page-8-1) shall disassemble the message and forward the

dIf the validation of the received Time Synchronization message has failed(refer to

51 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

1. Type matches depending on the [FrTSynRxCrcValidated](#page-96-0) parameter

3. D matches to the defined Time Domain range for each Type

4. D matches to one of the configured Time Domains

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

global time via StbM\_BusSetGlobalTime to StbM.c

*Upstream requirements:* [RS\\_TS\\_20042,](#page-13-5) [RS\\_TS\\_20043](#page-14-1)

[\[SWS\\_FrTSyn\\_00056\]](#page-50-3)), the [FrTSyn](#page-8-1) shall discard the message.c

<span id="page-50-3"></span>**[SWS\_FrTSyn\_00056]**

FlexRay

<span id="page-51-0"></span>**7.6 Time Recording**

<span id="page-51-3"></span>**[SWS\_FrTSyn\_00092]**

<span id="page-51-2"></span>**7.6.2 Time Validation**

<span id="page-51-4"></span>**[SWS\_FrTSyn\_00096]**

<span id="page-51-5"></span>**[SWS\_FrTSyn\_00097]**

<span id="page-51-6"></span>**[SWS\_FrTSyn\_00098]**

SYNC message.

to TRUE.c

d If

c

d If

<span id="page-51-1"></span>**7.6.1 Global Time Measurement Support**

measureDataPtr structure shall be set to 0.c

dOn an invocation of StbM\_BusSetGlobalTime the member pathDelay of the

dThe [FrTSyn](#page-8-1) shall support Time Validation, if [FrTSynTimeValidationSupport](#page-74-0) set

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

• [FrTSynTimeValidationSupport](#page-74-0) is enabled and

• [FrTSynEnableTimeValidation](#page-78-0) for the Time Domain is enabled

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-8-1) shall call StbM\_FrSetSlaveTimingData upon successful reception of a

StbM\_FrSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

52 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

[FrTSyn](#page-8-1) shall do time recording for Time Validation for that Time Domain.

[\[SWS\\_FrTSyn\\_00096\]](#page-51-4) and [\[SWS\\_FrTSyn\\_00097\]](#page-51-5)) and

• [FrTSyn](#page-8-1) is configured as Time Slave for that Time Domain,

FlexRay

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-9-7)), which is required by StbM\_FrSetSlaveTimingData.

dUpon invocation of StbM\_FrSetSlaveTimingData [FrTSyn](#page-8-1) shall pass following

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks and [FCNT](#page-8-18) as read upon reception

• the Sync ingress timestamp T1VLT as retrieved in step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-39-2))

• T0 as received in the SYNC message (refer to step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-39-2)),

**Note:** MacrotickDuration is calculated as CycleLength / MacroticksPerCy-

**Note:** The [FrTSyn](#page-8-1) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestampSec will be set by the StbM StbM\_FrSetSlaveTimingData internally (refer to [SWS\_StbM\_00471] in

• time recording for Time Validation is enabled for a Time Domain (refer to

53 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

received (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-79-0))

of the SYNC message (refer to step 2 in [\[SWS\\_FrTSyn\\_00046\]](#page-39-2)),

Refer to figure [9.2](#page-69-1) for the overall sequence of API calls for a Time Slave.

• the Sequence Counter as received in the SYNC message,

• measureDataPtr→referenceLocalTimestamp and

• measureDataPtr→referenceGlobalTimestampSec

[\[SWS\\_FrTSyn\\_00096\]](#page-51-4) and [\[SWS\\_FrTSyn\\_00097\]](#page-51-5)) and

• [FrTSyn](#page-8-1) is configured as Time Master for that Time Domain,

• CycleLength and MacrotickDuration

<span id="page-52-0"></span>**[SWS\_FrTSyn\_00099]**

values

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

by the parameter measureDataPtr.

Struct members

cle

[\[5\]](#page-9-7)).

d If

shall be passed as 0.c

<span id="page-52-1"></span>**[SWS\_FrTSyn\_00100]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

FlexRay

[FrTSyn](#page-8-1) shall call StbM\_FrSetMasterTimingData upon successful transmission of

dUpon invocation of StbM\_FrSetMasterTimingData [FrTSyn](#page-8-1) shall pass the follow-

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks read upon construction of the Sync

sent (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-79-0))

• the reference timestamp T1VLT (refer to step 2 In [\[SWS\\_FrTSyn\\_00028\]](#page-30-2)),

• T0 as sent in the SYNC message (refer to step 3 In [\[SWS\\_FrTSyn\\_00028\]](#page-30-2)),

dIf security event reporting has been enabled for the FrTSyn module ( [FrTSynEn](#page-73-1)[ableSecurityEventReporting](#page-73-1) = true) the respective security events shall be re-

The following table lists the security events which are standardized for the FrTSyn

54 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

ported to the IdsM [\[8\]](#page-9-10) via the interfaces defined in BSWGeneral [\[3\]](#page-9-5).c

**Note:** Refer to figure [9.1](#page-68-2) for the overall sequence of API calls for a Time Master.

• the Sequence Counter as sent in the SYNC message

message (refer to step 2 in [\[SWS\\_FrTSyn\\_00028\]](#page-30-2)),

• cycleLength and macrotickDuration

a SYNC message.c

<span id="page-53-1"></span>**[SWS\_FrTSyn\_00101]**

ing data

*Upstream requirements:* [RS\\_TS\\_00034](#page-13-7)

by the parameter measureDataPtr.c

*Upstream requirements:* [SRS\\_BSW\\_00489](#page-15-0)

together with their trigger conditions.

<span id="page-53-0"></span>**7.7 Security Events**

<span id="page-53-2"></span>**[SWS\_FrTSyn\_00105]**

FlexRay

<span id="page-54-5"></span><span id="page-54-4"></span>Failed to get freshness value from FvM. 72

<span id="page-54-0"></span>**[SWS\_FrTSyn\_00103] Security events for FrTSyn**

*Name Description ID* SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED ICV generation for a Sync message has failed. 70 SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED ICV verification of a received Sync message has failed. 71

The following tables specify the context data which shall be reported for the respective

<span id="page-54-1"></span>**[SWS\_FrTSyn\_92000] Security event context data definition: SEV\_TSYN\_FR\_**

<span id="page-54-2"></span>**[SWS\_FrTSyn\_92001] Security event context data definition: SEV\_TSYN\_FR\_**

55 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Status:* DRAFT

SEV\_TSYN\_FR\_FRESHNESS\_NOT\_

**ICV\_GENERATION\_FAILED** *Status:* DRAFT

*ID* 70

*Context Data Version* 1

GlobalTimeDomainId uint8

**ICV\_VERIFICATION\_FAILED** *Status:* DRAFT

*ID* 71

*Context Data Version* 1

GlobalTimeDomainId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-8)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-8)

*SEV Name SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a Sync message has failed.

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*Description* ICV verification of a received Sync message has failed.

d

c

d

c

d

c

<span id="page-54-3"></span>AVAILABLE

security events.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-8)

FlexRay

<span id="page-55-2"></span>**[SWS\_FrTSyn\_92002] Security event context data definition: SEV\_TSYN\_FR\_**

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-9-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-55-3"></span>**[SWS\_FrTSyn\_00059] Definiton of development errors in module FrTSyn**

<span id="page-55-7"></span><span id="page-55-6"></span><span id="page-55-5"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU. FRTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state FRTSYN\_E\_UNINIT 0x20 A pointer is invalid FRTSYN\_E\_NULL\_POINTER 0x21 FrTSyn initialization failed FRTSYN\_E\_INIT\_FAILED 0x22 API called with invalid parameter FRTSYN\_E\_PARAM 0x23 Invalid Controller index FRTSYN\_E\_INV\_CTRL\_IDX 0x24

56 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**FRESHNESS\_NOT\_AVAILABLE** *Status:* DRAFT

*ID* 72

*Context Data Version* 1

GlobalTimeDomainId uint8

<span id="page-55-0"></span>**7.8 Error Classification**

the respective subsections below.

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-15-1)

<span id="page-55-1"></span>**7.8.1 Development Errors**

BSW modules.

d

c

d

<span id="page-55-4"></span>c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-13-8)

*SEV Name SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*Description* Failed to get freshness value from FvM.

FlexRay

<span id="page-56-0"></span>**7.8.2 Runtime Errors**

<span id="page-56-1"></span>**7.8.3 Production Errors**

There are no production errors.

<span id="page-56-2"></span>**7.8.4 Extended Production Errors**

There are no extended production errors.

d

c

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-15-1)

<span id="page-56-3"></span>**[SWS\_FrTSyn\_91000] Definiton of runtime errors in module FrTSyn**

*Type of error Related error code Error value* No FV available from the FVM FRTSYN\_E\_FRESHNESSFAILURE 0x01

57 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-56-4"></span>FlexRay

<span id="page-57-0"></span>**8 API specification**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType

Std Std\_Types.h Std\_ReturnType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

In this section all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Eth Eth.h Eth\_RateDeviationStatusType (draft)

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_ResultType

Rte\_Csm\_Type.h Crypto\_OperationModeType

Eth.h Eth\_RateDeviationType (draft)

StbM.h StbM\_VirtualLocalTimeType

58 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_FrTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_FrTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

<span id="page-57-3"></span>**[SWS\_FrTSyn\_00060] Definition of imported datatypes of module FrTSyn**

<span id="page-57-2"></span>**8.1.1 Imported types**

<span id="page-57-1"></span>**8.1 API**

d

Comtype

Csm

StbM

c

FlexRay

<span id="page-58-0"></span>**8.1.2 Type definitions**

d

c

d

c

*Elements*

<span id="page-58-1"></span>**8.1.2.1 FrTSyn\_ConfigType**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Name* FrTSyn\_ConfigType

*Kind* Structure

*Available via* FrTSyn.h

<span id="page-58-3"></span>**[SWS\_FrTSyn\_00061] Definition of datatype FrTSyn\_ConfigType**

*Description* This is the base type for the configuration of the Time Synchronization over FlexRay.

<span id="page-58-4"></span>**[SWS\_FrTSyn\_00062] Definition of datatype FrTSyn\_TransmissionModeType**

<span id="page-58-8"></span><span id="page-58-6"></span><span id="page-58-5"></span>FRTSYN\_TX\_ON – Transmission Enabled

59 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Range* FRTSYN\_TX\_OFF – Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-58-7"></span>implementation specific *Type* –

*Comment* –

Synchronization over FlexRay.

<span id="page-58-2"></span>**8.1.2.2 FrTSyn\_TransmissionModeType**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Kind* Enumeration

*Available via* FrTSyn.h

*Name* FrTSyn\_TransmissionModeType

FlexRay

<span id="page-59-0"></span>**8.1.3 Function definitions**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Syntax* void FrTSyn\_Init (

)

*Service Name* FrTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

See section [7.2.1](#page-16-3) for details.

<span id="page-59-2"></span>**8.1.3.2 FrTSyn\_GetVersionInfo**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Service Name* FrTSyn\_GetVersionInfo

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrTSyn\_GetVersionInfo (

)

<span id="page-59-3"></span>**[SWS\_FrTSyn\_00063] Definition of API function FrTSyn\_Init**

<span id="page-59-5"></span>[const FrTSyn\\_ConfigType\\*](#page-58-7) configPtr

<span id="page-59-4"></span>**[SWS\_FrTSyn\_00064] Definition of API function FrTSyn\_GetVersionInfo**

<span id="page-59-6"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

5

60 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over FlexRay.

<span id="page-59-1"></span>**8.1.3.1 FrTSyn\_Init**

d

c

d

FlexRay

4

<span id="page-60-2"></span>**[SWS\_FrTSyn\_00065] Definition of API function FrTSyn\_SetTransmissionMode**

<span id="page-60-4"></span>Mode FRTSYN\_TX\_OFF FRTSYN\_TX\_ON

dThe function [FrTSyn\\_SetTransmissionMode](#page-60-1) shall inform the [Det](#page-8-6), if development error detection is enabled ([FrTSynDevErrorDetect](#page-73-2) is set to TRUE) and if function

61 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-60-1"></span>[FrTSyn\\_TransmissionModeType](#page-58-8) Mode

*Description* Returns the version information of this module.

<span id="page-60-0"></span>**8.1.3.3 FrTSyn\_SetTransmissionMode**

*Service Name* FrTSyn\_SetTransmissionMode

)

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

<span id="page-60-3"></span>**[SWS\_FrTSyn\_00095]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the FlexRay channel

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-0) [SRS\\_BSW\\_00337](#page-15-2)

call has failed because of the following reasons:

• Invalid Mode ([FRTSYN\\_E\\_PARAM](#page-55-5))

• Invalid CtrlIdx ([FRTSYN\\_E\\_INV\\_CTRL\\_IDX](#page-55-4))

*Description* This API is used to turn on and off the TX capabilities of the FrTSyn.

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Available via* FrTSyn.h

c

d

c

c

FlexRay

<span id="page-61-0"></span>**8.1.4 Call-back notifications**

<span id="page-61-1"></span>**8.1.4.1 FrTSyn\_RxIndication**

d

c

c

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Service Name* FrTSyn\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

of the [FR](#page-8-13) Driver.

<span id="page-61-3"></span>**[SWS\_FrTSyn\_00067]**

*Sync/Async* Synchronous

*Syntax* void FrTSyn\_RxIndication (

)

<span id="page-61-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-0) [SRS\\_BSW\\_00337](#page-15-2)

• Invalid [RxPduId](#page-61-5) ([FRTSYN\\_E\\_INVALID\\_PDUID](#page-55-6))

call has failed because of the following reasons:

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function [FrTSyn\\_RxIndication](#page-61-4) called by the [FrIf](#page-8-3) module and implemented by the [FrTSyn](#page-8-1) module. It is called in case of a receive indication event

dThe callback function [FrTSyn\\_RxIndication](#page-61-4) shall inform the [Det](#page-8-6), if development error detection is enabled [FrTSynDevErrorDetect](#page-73-2) is set to TRUE) and if function

• [PduInfoPtr](#page-61-6) or SduDataPtr equals NULL\_PTR ([FRTSYN\\_E\\_NULL\\_POINTER](#page-55-7))

62 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

This is a list of functions provided for other modules.

<span id="page-61-2"></span>**[SWS\_FrTSyn\_00066] Definition of callback function FrTSyn\_RxIndication**

<span id="page-61-6"></span><span id="page-61-5"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

FlexRay

<span id="page-62-5"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

Caveats of [FrTSyn\\_RxIndication](#page-61-4)

<span id="page-62-0"></span>**8.1.4.2 FrTSyn\_TriggerTransmit**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Service Name* FrTSyn\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrTSyn.h

<span id="page-62-2"></span>**[SWS\_FrTSyn\_00070]**

ule's environment in an interrupt context.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-0) [SRS\\_BSW\\_00337](#page-15-2)

function call has failed because of the following reasons:

• Invalid [TxPduId](#page-62-4) ([FRTSYN\\_E\\_INVALID\\_PDUID](#page-55-6))

*Sync/Async* Synchronous

<span id="page-62-4"></span><span id="page-62-3"></span>)

d

c

• The [FrTSyn](#page-8-1) module is initialized correctly.

*Syntax* Std\_ReturnType FrTSyn\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**Note:** The function [FrTSyn\\_TriggerTransmit](#page-62-3) might be called by the [FrTSyn](#page-8-1) mod-

dThe callback function [FrTSyn\\_TriggerTransmit](#page-62-3) shall inform the [Det](#page-8-6), if development error detection is enabled [FrTSynDevErrorDetect](#page-73-2) is set to TRUE) and if

• [PduInfoPtr](#page-62-5) or SduDataPtr equals NULL\_PTR ([FRTSYN\\_E\\_NULL\\_POINTER](#page-55-7))

63 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-62-1"></span>**[SWS\_FrTSyn\_00069] Definition of callback function FrTSyn\_TriggerTransmit**

FlexRay

c

d

c

c

<span id="page-63-0"></span>**8.1.4.3 FrTSyn\_IcvGenerationIndication**

*Service Name* FrTSyn\_IcvGenerationIndication

)

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

<span id="page-63-2"></span>**[SWS\_FrTSyn\_00151]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void FrTSyn\_IcvGenerationIndication ( uint32 jobId,

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-0) [SRS\\_BSW\\_00337](#page-15-2)

the function call has failed because of the following reasons:

• jobId is invalid ([FRTSYN\\_E\\_PARAM](#page-55-5))

<span id="page-63-3"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the FrTSyn gets an indication and the result of ICV generation.

dThe function [FrTSyn\\_IcvGenerationIndication](#page-63-3) shall inform the [Det](#page-8-6), if development error detection is enabled ([FrTSynDevErrorDetect](#page-73-2) is set to TRUE) and if

64 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

result Contains the result of the cryptographic operation.

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

<span id="page-63-1"></span>**[SWS\_FrTSyn\_91001] Definition of API function FrTSyn\_IcvGenerationIndication**

FlexRay

<span id="page-64-0"></span>**8.1.4.4 FrTSyn\_IcvVerificationIndication**

*Service Name* FrTSyn\_IcvVerificationIndication

)

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

<span id="page-64-1"></span>**8.1.5 Scheduled functions**

<span id="page-64-3"></span>**[SWS\_FrTSyn\_00152]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void FrTSyn\_IcvVerificationIndication ( uint32 jobId,

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-14-0) [SRS\\_BSW\\_00337](#page-15-2)

• jobId is invalid ([FRTSYN\\_E\\_PARAM](#page-55-5))

if the function call has failed because of the following reasons:

<span id="page-64-4"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the FrTSyn gets an indication and the result of ICV verification.

dThe function [FrTSyn\\_IcvVerificationIndication](#page-64-4) shall inform the [Det](#page-8-6), if development error detection is enabled ([FrTSynDevErrorDetect](#page-73-2) is set to TRUE) and

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

65 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

result Contains the result of the cryptographic operation.

*Upstream requirements:* [RS\\_TS\\_20074](#page-14-2)

d

c

c

reentrant.

<span id="page-64-2"></span>**[SWS\_FrTSyn\_91002] Definition of API function FrTSyn\_IcvVerificationIndication**

FlexRay

<span id="page-65-0"></span>**8.1.5.1 FrTSyn\_MainFunction**

d

c

c

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

<span id="page-65-6"></span>*Service Name* FrTSyn\_MainFunction

*Available via* FrTSyn\_SchM.h

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

*Service ID [hex]* 0x04

<span id="page-65-4"></span>**[SWS\_FrTSyn\_00072]**

<span id="page-65-1"></span>**8.1.6 Expected Interfaces**

<span id="page-65-2"></span>**8.1.6.1 Mandatory Interfaces**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

the module.

**TSyn**

d

*Syntax* void FrTSyn\_MainFunction ( void )

*Description* Main function for cyclic call / resp. Timesync message transmission

In this section, all interfaces required by other modules are listed.

*API Function Header File Description*

<span id="page-65-3"></span>**[SWS\_FrTSyn\_00071] Definition of scheduled function FrTSyn\_MainFunction**

dThe frequency of invocations of [FrTSyn\\_MainFunction](#page-65-6) is determined by the configuration parameter [FrTSynMainFunctionPeriod](#page-73-0).

This section defines all interfaces that are required to fulfill a mandatory functionality of

<span id="page-65-5"></span>**[SWS\_FrTSyn\_00074] Definition of mandatory interfaces required by module Fr**

FrIf\_GetCycleLength FrIf.h This API returns the configured time of the

5

66 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

configuration parameter "GdCycle" in nanoseconds for the FlexRay controller with index FrIf\_CtrlIdx.

FlexRay

Important Note: FrIf\_GetGlobalTime may be called

4

GlobalTime().

Time Base.

within an exclusive area.

Polynomial 0x2F on Crc\_Length

generated with the given data.

generated with the given data.

**Tags:** atp.Status=obsolete

the Rx Time Tuple to the StbM.

IdsM.h This API is the application interface to report

location pointed by the result pointer.

to by the MAC pointer.

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

been configured then this callout shall be called.

security events with context data to the IdsM.

FrIf\_GetGlobalTime FrIf.h Wraps the FlexRay Driver API function Fr\_Get

FrIf\_GetMacroticksPerCycle FrIf.h Retrieves the amount of Macroticks per Cycle

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

This section defines all interfaces that are required to fulfill an optional functionality of

<span id="page-66-1"></span>**[SWS\_FrTSyn\_00075] Definition of optional interfaces requested by module Fr**

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

5

67 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

Det\_ReportError Det.h Service to report development errors.

LSduR\_FrTSynTransmit (draft) LSduR\_FrTSyn.h Requests transmission of a PDU.

*API Function Header File Description*

*API Function Header File Description*

c

the module.

**TSyn**

d

<span id="page-66-0"></span>**8.1.6.2 Optional Interfaces**

*Upstream requirements:* [RS\\_TS\\_20043](#page-14-1)

IdsM\_SetSecurityEventWithContext

Data (obsolete)

FrIf\_GetState FrIf.h Get current FrIf state.

FlexRay

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Synchronized (or Pure Local) Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

Time Master to the StbM. **Tags:** atp.Status=draft

specific details to the StbM. **Tags:** atp.Status=draft

function call).

current freshness value.

array, in big endian format.

the secured time sync message.

been initiated for transmission.

4

StbM\_FrSetMasterTimingData (draft) StbM\_FrTSyn.h Provides Flexray Timesyn module specific data for a

StbM\_FrSetSlaveTimingData (draft) StbM\_FrTSyn.h Allows the FrTSyn Module to forward Flexray

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

StbM\_GetRxFreshness StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness StbM.h This API returns the freshness value from the Most

StbM\_GetTxFreshnessTruncData StbM.h This interface is used by the StbM to obtain the

StbM\_SPduTxConfirmation StbM.h This interface is used by the StbM to indicate that

68 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

*API Function Header File Description*

c

FlexRay

StbM\_FrSetMasterTimingData()

macrotickDuration, CycleLength}

measurementData = {sequenceCounter, T1vlt, T0, segmentId, currentCycle, currentMacroticks,

FrTSyn\_MainFunction()

SyncTimeSec = second portion of T0; SyncTimeNSec = nanosecond portion of T0

T0 = Tsync + (T1vlt - T0vlt) + (64 - currentCycle) \* CycleLength - ((CycleLength / MacroticksPerCycle) \*

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

Tsync = timeTuple->globalTime, T0vlt = timeTuplePtr->localTime

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_GetCurrentTime()

FrTSyn\_MainFunction()

StbM\_GetCurrentVirtualLocalTime()

T1vlt = \*localTimePtr

currentMacroticks)

«module» FrTSyn

<span id="page-68-0"></span>**9 Sequence diagrams**

«module» FrIf

> -- -

 - -

-

 -

> -\$%(

-

&
#' -

FrIf\_Transmit(SYNC)

LSduR\_FrIfTriggerTransmit()

 - 

FrIf\_GetGlobalTime()

 -\$%

LsduR\_FrTSynTransmit()

FrTSyn\_TriggerTransmit()

<span id="page-68-2"></span>**Figure 9.1: FlexRay Time Synchronization (Time Master)**

69 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

!"# 

opt

[Time Validation enabled]

<span id="page-68-1"></span>**9.1 FlexRay Time Synchronization (Time Master)**

«module» LSduR

FrIf\_GetState()

FlexRay

«module» StbM

«module» FrTSyn

<span id="page-69-0"></span>**9.2 FlexRay Time Synchronization (Time Slave)**

«module» LSduR

«module» FrIf

> - -

 - -

 

-

 --

-

 ! " - #-\$

%

()

LSduR\_FrIfRxIndication()

-

-

-

" -#-

-

FrIf\_GetState()

FrIf\_GetGlobalTime()

-

-

&'\*

FrTSyn\_RxIndication(SYNC)

&'

 -

<span id="page-69-1"></span>

opt

[Time Validation enabled]

**Figure 9.2: FlexRay Time Synchronization (Time Slave)**

70 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

AUTOSAR CP R24-11

«module» StbM

measurementData={sequenceCounter, T1vlt, T0, currentCycle, CurrentMacroticks, FCNT, macrotickDuration, cycleLength, 0,0, segmentId}

T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

T1 = T1 – (CycleLength \* 64) [currentCycle >= FCNT]:

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

T1vlt =\*localTimePtr

StbM\_GetCurrentVirtualLocalTime()

FrTSyn\_MainFunction()

T0

StbM\_BusSetGlobalTime()

StbM\_FrSetSlaveTimingData()

timeTuplePtr->globalTime = T1; timeTuplePtr->localTime = T1vlt

MacroticksPerCycle) \* currentMacroticks)

[FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

«module» StbM(TimeMaster): StbM

FrTSyn\_MainFunction()

StbM\_SPduTxConfirmation()

Add ICV to SYNC message()

Generate ICV for SYNC message()

FrTSyn\_IcvGenerationIndication()

StbM\_GetTxFreshnessTruncData()

ConstructSYNC()

StbM\_GetCurrentTime()

FrTSyn\_MainFunction()

<span id="page-70-0"></span>**9.3 FlexRay Secure Time Synchronization Sequence**

«module» FrTSyn(TimeSlave): FrTSyn

«module» FrTSync(TimeMaster): FrTSyn

FrTSyn\_RxIndication()

Send SYNC message()

FrTSyn\_MainFunction()

**Figure 9.3: FlexRay Secure Time Synchronization Sequence**

71 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

«module» StbM(TimeSlave): StbM

Verify ICV from SYNC message()

FrTSyn\_IcvVerificationIndication()

StbM\_BusSetGlobalTime()

StbM\_GetRxFreshness()

<<SWS/CDD>> FVM

«module» :Csm

FlexRay

<<SWC/CDD>> FVM

AUTOSAR CP R24-11

«module» :Csm

<span id="page-71-0"></span>**10 Configuration specification**

chronization over FlexRay.

BSW General [\[3\]](#page-9-5).

<span id="page-71-3"></span>**10.2.1 Variants**

<span id="page-71-4"></span>**10.2.2 FrTSyn**

<span id="page-71-5"></span>**[SWS\_FrTSyn\_00077]**

*Upstream requirements:* [RS\\_TS\\_20046](#page-14-4)

ter, Time Slave and Time Gateway.c

[7](#page-16-0) and [8.](#page-57-0)

<span id="page-71-1"></span>**10.1 How to read this chapter**

<span id="page-71-2"></span>**10.2 Containers and configuration parameters**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-71-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-71-2) specifies the structure (containers) and the parameters of the Time Syn-

Section [10.4](#page-105-0) specifies published information of the Time Synchronization over FlexRay.

For details, refer to the chapter 10.1 "Introduction to configuration specification" in SWS

The following sections summarize all configuration parameters of the Time Synchronization over FlexRay. The detailed meaning of the parameters is described in chapters

dThe Time Synchronization over FlexRay shall support the configuration for Time Mas-

The module supports different post-build variants (previously known as post-build se-

72 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

lectable configuration sets), but not post-build loadable configuration.

**[ECUC\_FrTSyn\_00001] Definition of EcucModuleDef FrTSyn** d

intend to leave section [10.1](#page-71-1) in the specification to guarantee comprehension.

FlexRay

<span id="page-72-2"></span>Flexray-specific Synchronized Time-base Manager

The FrTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the FrTSyn exists it is assumed that at least one global time

the security events that the FrTSyn module shall report to the Ids M in case the coresponding security related event occurs (and if FrTSynEnableSecurityEventReporting is set to true). The standardized security events in this container can be extended

by vendor-specific security events.

**Module Name** FrTSyn

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Support** true

**Included Containers**

<span id="page-72-0"></span>**10.2.3 FrTSynGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** FrTSynGeneral **Parent Container** [FrTSyn](#page-72-2)

c

**eral** d

**Description** This represents the specific configuration variant for the TSyn on Flexray.

[FrTSynGeneral](#page-72-1) 1 This container holds the general parameters of the

[FrTSynGlobalTimeDomain](#page-78-1) 1..\* This represents the existence of a global time domain on Flexray.

**[ECUC\_FrTSyn\_00003] Definition of EcucParamConfContainerDef FrTSynGen-**

**Description** This container holds the general parameters of the Flexray-specific Synchronized

[FrTSynSecurityEventRefs](#page-76-1) 0..1 Container for the references to IdsMEvent elements representing

73 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-72-1"></span>Time-base Manager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FrTSynDevErrorDetect](#page-73-2) 1 [\[ECUC\\_FrTSyn\\_00002\]](#page-73-3) [FrTSynEnableSecurityEventReporting](#page-73-1) 1 [\[ECUC\\_FrTSyn\\_00044\]](#page-73-4) [FrTSynMainFunctionPeriod](#page-73-0) 1 [\[ECUC\\_FrTSyn\\_00016\]](#page-73-5) [FrTSynTimeValidationSupport](#page-74-0) 1 [\[ECUC\\_FrTSyn\\_00040\]](#page-74-1) [FrTSynVersionInfoApi](#page-74-2) 1 [\[ECUC\\_FrTSyn\\_00019\]](#page-74-3)

domains and sub-domains.

domain exists.

FlexRay

<span id="page-73-3"></span>**[ECUC\_FrTSyn\_00002] Definition of EcucBooleanParamDef FrTSynDevErrorDe-**

<span id="page-73-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-73-4"></span>**[ECUC\_FrTSyn\_00044] Definition of EcucBooleanParamDef FrTSynEnableSecu-**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

**Description** Schedule period of the main function FrTSyn\_MainFunction. Unit: [s].

<span id="page-73-5"></span>**[ECUC\_FrTSyn\_00016] Definition of EcucFloatParamDef FrTSynMainFunction**

<span id="page-73-0"></span>5

74 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

<span id="page-73-1"></span>false: reporting is disabled.

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**tect** d

c

c

**Period** d

**Parameter Name** FrTSynDevErrorDetect **Parent Container** [FrTSynGeneral](#page-72-1)

**Type** EcucBooleanParamDef

**Parameter Name** FrTSynEnableSecurityEventReporting

**Multiplicity** 1

**Value Configuration Class**

**rityEventReporting** d

**Value Configuration Class**

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-72-1)

**Type** EcucBooleanParamDef

**Parameter Name** FrTSynMainFunctionPeriod

**Parent Container** [FrTSynGeneral](#page-72-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[

FlexRay

4

<span id="page-74-1"></span>**[ECUC\_FrTSyn\_00040] Definition of EcucBooleanParamDef FrTSynTimeValida-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-74-0"></span>• true: Time Validation is enabled. • false:Time Validation is disabled.

**Link time** –

**Post-build time** –

<span id="page-74-3"></span>**[ECUC\_FrTSyn\_00019] Definition of EcucBooleanParamDef FrTSynVersionInfo**

**Description** Activate/Deactivate the version information API (FrTSyn\_GetVersionInfo). True: version

**Link time** –

**Post-build time** –

75 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

<span id="page-74-2"></span>information API activated False: version information API deactivated.

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-72-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynVersionInfoApi **Parent Container** [FrTSynGeneral](#page-72-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynTimeValidationSupport

**Description** Switches support for Time Validation on or off.

**Value Configuration Class**

**tionSupport** d

c

c

c

**Api** d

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

76 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED: EcucReferenceDef

requiresSymbolicNameValue = true

SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED: EcucReferenceDef

requiresSymbolicNameValue = true

requiresSymbolicNameValue = true

SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE: EcucReferenceDef

+reference +destination

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

+reference

+reference

min = 0

+parameter

+parameter

+container

+parameter

+parameter

+parameter

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

FrTSynSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

AUTOSAR CP R24-11

IdsMEvent: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

+destination

**[ECUC\_FrTSyn\_00063] Definition of EcucParamConfContainerDef FrTSynSecu-**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_TSYN\\_FR\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-76-2) 0..1 [\[ECUC\\_FrTSyn\\_00047\]](#page-76-3) [SEV\\_TSYN\\_FR\\_ICV\\_GENERATION\\_FAILED](#page-77-1) 0..1 [\[ECUC\\_FrTSyn\\_00045\]](#page-77-2) [SEV\\_TSYN\\_FR\\_ICV\\_VERIFICATION\\_FAILED](#page-77-3) 0..1 [\[ECUC\\_FrTSyn\\_00046\]](#page-77-4)

<span id="page-76-3"></span>**[ECUC\_FrTSyn\_00047] Definition of EcucReferenceDef SEV\_TSYN\_FR\_FRESH-**

<span id="page-76-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** FV not available from FVM. Context data provides the respective domain ID.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

77 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

<span id="page-76-1"></span>that the FrTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if FrTSynEnableSecurityEventReporting is set to true). The standardized security events in this container can be extended by vendor-specific

<span id="page-76-0"></span>**10.2.4 FrTSynSecurityEventRefs**

**Container Name** FrTSynSecurityEventRefs

security events.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_TSYN\_FR\_FRESHNESS\_NOT\_AVAILABLE

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [FrTSynSecurityEventRefs](#page-76-1)

**Parent Container** [FrTSynGeneral](#page-72-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**NESS\_NOT\_AVAILABLE** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**rityEventRefs** d

FlexRay

<span id="page-77-2"></span>**[ECUC\_FrTSyn\_00045] Definition of EcucReferenceDef SEV\_TSYN\_FR\_ICV\_**

**Description** ICV generation for SYNC message failed. Context data provides the respective domain

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-77-4"></span>**[ECUC\_FrTSyn\_00046] Definition of EcucReferenceDef SEV\_TSYN\_FR\_ICV\_**

**Description** ICV verification for SYNC message failed. Context data provides the respective domain

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_FrTSyn\_00004] Definition of EcucParamConfContainerDef FrTSynGlobal**

78 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_TSYN\_FR\_ICV\_GENERATION\_FAILED

ID

**Type** Symbolic name reference to IdsMEvent

**Parameter Name** SEV\_TSYN\_FR\_ICV\_VERIFICATION\_FAILED

<span id="page-77-3"></span>ID.

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [FrTSynSecurityEventRefs](#page-76-1)

**Parent Container** [FrTSynSecurityEventRefs](#page-76-1)

**GENERATION\_FAILED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**VERIFICATION\_FAILED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-77-0"></span>**10.2.5 FrTSynGlobalTimeDomain**

**Multiplicity Configuration Class**

**Value Configuration Class**

**TimeDomain** d

**Value Configuration Class**

c

c

<span id="page-77-1"></span>FlexRay

is required to have exactly one global time master. This master

may or may not exist on the configured ECU.

data elements due to CRC calculation and message

**Container Name** FrTSynGlobalTimeDomain

**Description** This represents the existence of a global time domain on Flexray. The FrTSyn module

[FrTSynGlobalTimeMaster](#page-84-1) 0..1 Configuration of the global time master. Each global time domain

<span id="page-78-2"></span>**[ECUC\_FrTSyn\_00041] Definition of EcucBooleanParamDef FrTSynEnableTime**

**Pre-compile time** X All Variants

dependency: Only valid if FrTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the referenced Time Base in the StbM.

**Description** Enables/disables time recording for Time Validation for a specific Time Domain.

**Link time** –

**Post-build time** –

79 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-78-0"></span>authentication process.

[FrTSynGlobalTimeSlave](#page-95-1) 0..1 This represents the time slave for the enclosing global time domain. [FrTSynGlobalTimeSyncDataIDList](#page-81-1) 0..1 The DataIDList for SYNC messages ensures the identification of

hierarchy of domains and sub-domains.

[FrTSynEnableTimeValidation](#page-78-0) 0..1 [\[ECUC\\_FrTSyn\\_00041\]](#page-78-2) [FrTSynGlobalTimeDomainId](#page-79-1) 1 [\[ECUC\\_FrTSyn\\_00005\]](#page-79-2) [FrTSynGlobalTimeNetworkSegmentId](#page-79-0) 0..1 [\[ECUC\\_FrTSyn\\_00042\]](#page-79-3) [FrTSynSynchronizedTimeBaseRef](#page-79-4) 1 [\[ECUC\\_FrTSyn\\_00018\]](#page-79-5)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrTSynEnableTimeValidation **Parent Container** [FrTSynGlobalTimeDomain](#page-78-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-78-1"></span>can administrate several global time domains at the same time that in itself form a

If the FrTSyn exists it is assumed that at least one global time domain exists.

**Parent Container** [FrTSyn](#page-72-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Validation** d

FlexRay

<span id="page-79-2"></span>**[ECUC\_FrTSyn\_00005] Definition of EcucIntegerParamDef FrTSynGlobalTime**

<span id="page-79-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-79-0"></span>**Post-build time** –

<span id="page-79-3"></span>**[ECUC\_FrTSyn\_00042] Definition of EcucIntegerParamDef FrTSynGlobalTime**

**Description** This represents the numerical identifier of the network on system level scope where this Global Time has been communicated on.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-79-5"></span>**[ECUC\_FrTSyn\_00018] Definition of EcucReferenceDef FrTSynSynchronized**

<span id="page-79-4"></span>5

80 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**DomainId** d

**Parameter Name** FrTSynGlobalTimeDomainId **Parent Container** [FrTSynGlobalTimeDomain](#page-78-1) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**NetworkSegmentId** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**TimeBaseRef** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTSynSynchronizedTimeBaseRef **Parent Container** [FrTSynGlobalTimeDomain](#page-78-1)

**Description** Mandatory reference to the required synchronized time-base.

c

c

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynGlobalTimeNetworkSegmentId

**Parent Container** [FrTSynGlobalTimeDomain](#page-78-1)

**Type** EcucIntegerParamDef

FlexRay

4

**Link time** –

**Post-build time** –

FrTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynGlobalTimeDomainId: EcucIntegerParamDef

FrTSynGlobalTimeSlave: EcucParamConfContainerDef

FrTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

**Figure 10.2: FrTSynGlobalTimeDomain**

81 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

**Pre-compile time** X All Variants

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Multiplicity** 1

**Value Configuration Class**

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

FlexRay

AUTOSAR CP R24-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

FrTSynGlobalTimeMaster: EcucParamConfContainerDef

FrTSynEnableTimeValidation: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+destination

<span id="page-81-0"></span>**10.2.6 FrTSynGlobalTimeSyncDataIDList**

**Container Name** FrTSynGlobalTimeSyncDataIDList **Parent Container** [FrTSynGlobalTimeDomain](#page-78-1)

**Container Name Multiplicity Scope / Dependency**

**TimeSyncDataIDList** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[FrTSynGlobalTimeSyncDataIDList](#page-82-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

[Element](#page-82-1)

c

**[ECUC\_FrTSyn\_00023] Definition of EcucParamConfContainerDef FrTSynGlobal**

**Description** The DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication process.

82 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Link time** –

**Post-build time** –

<span id="page-81-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for SYNC messages ensures the

message authentication process.

identification of data elements due to CRC calculation and

FlexRay

FrTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.3: FrTSynGlobalTimeSyncDataIDList**

**[ECUC\_FrTSyn\_00025] Definition of EcucParamConfContainerDef FrTSynGlobal**

**Description** Element of the DataIDList for SYNC messages ensures the identification of data

<span id="page-82-1"></span>elements due to CRC calculation and message authentication process.

+parameter

FrTSyn: EcucModuleDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

<span id="page-82-0"></span>**10.2.7 FrTSynGlobalTimeSyncDataIDListElement**

**Container Name** FrTSynGlobalTimeSyncDataIDListElement

**Parameter Name Multiplicity ECUC ID**

[FrTSynGlobalTimeSyncDataIDListIndex](#page-83-0) 1 [\[ECUC\\_FrTSyn\\_00026\]](#page-83-1) [FrTSynGlobalTimeSyncDataIDListValue](#page-83-2) 1 [\[ECUC\\_FrTSyn\\_00027\]](#page-83-3)

83 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Parent Container** [FrTSynGlobalTimeSyncDataIDList](#page-81-1)

**TimeSyncDataIDListElement** d

**Configuration Parameters**

**Included Parameters**

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

FlexRay

<span id="page-83-1"></span>**[ECUC\_FrTSyn\_00026] Definition of EcucIntegerParamDef FrTSynGlobalTime**

**Description** Index of the DataIDList for SYNC messages ensures the identification of data elements

<span id="page-83-0"></span>due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-83-3"></span>**[ECUC\_FrTSyn\_00027] Definition of EcucIntegerParamDef FrTSynGlobalTime**

**Description** Value of the DataIDList for SYNC messages ensures the identification of data elements

<span id="page-83-2"></span>due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

84 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**No Included Containers**

**SyncDataIDListIndex** d

**Multiplicity** 1

**Value Configuration Class**

**SyncDataIDListValue** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeSyncDataIDListIndex **Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-82-1)

**Parameter Name** FrTSynGlobalTimeSyncDataIDListValue **Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-82-1)

c

c

c

FlexRay

**[ECUC\_FrTSyn\_00006] Definition of EcucParamConfContainerDef FrTSynGlobal**

**Description** Configuration of the global time master. Each global time domain is required to have

**Link time** –

**Post-build time** –

[FrTSynCyclicMsgResumeTime](#page-84-2) 1 [\[ECUC\\_FrTSyn\\_00032\]](#page-84-3) [FrTSynGlobalTimeDebounceTime](#page-85-3) 1 [\[ECUC\\_FrTSyn\\_00033\]](#page-85-4) [FrTSynGlobalTimeTxCrcSecured](#page-85-0) 1 [\[ECUC\\_FrTSyn\\_00013\]](#page-85-5) [FrTSynGlobalTimeTxIcvSecured](#page-86-1) 1 [\[ECUC\\_FrTSyn\\_00048\]](#page-86-5) [FrTSynGlobalTimeTxPeriod](#page-86-0) 1 [\[ECUC\\_FrTSyn\\_00014\]](#page-86-6) [FrTSynImmediateTimeSync](#page-86-4) 1 [\[ECUC\\_FrTSyn\\_00031\]](#page-86-7)

[FrTSynGlobalTimeMasterPdu](#page-89-1) 1 This container carries all properties required to configure the

domain.

<span id="page-84-3"></span>**[ECUC\_FrTSyn\_00032] Definition of EcucFloatParamDef FrTSynCyclicMsgRe-**

**Description** Defines the time where the 1st regular cycle time based message transmission takes

5

85 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

place, after an immediate transmission before. Unit: seconds

<span id="page-84-2"></span>generation.

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

<span id="page-84-1"></span>exactly one global time master. This master may or may not exist on the configured

PDU sent by the global time master for the given global time

0..1 This container collects configuration that shall be used for ICV

<span id="page-84-0"></span>**10.2.8 FrTSynGlobalTimeMaster**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[FrTSynGlobalTimeTxIcv](#page-91-4)

[Generation](#page-91-4)

**sumeTime** d

**Multiplicity** 1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

c

**Container Name** FrTSynGlobalTimeMaster **Parent Container** [FrTSynGlobalTimeDomain](#page-78-1)

ECU.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrTSynCyclicMsgResumeTime **Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Type** EcucFloatParamDef

**TimeMaster** d

FlexRay

4

<span id="page-85-4"></span>**[ECUC\_FrTSyn\_00033] Definition of EcucFloatParamDef FrTSynGlobalTimeDe-**

<span id="page-85-3"></span>compared to a message before with the same PDU. Unit: seconds

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a TX debounce time for SYNC messages

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

**Link time** –

**Post-build time** –

86 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-85-5"></span>**[ECUC\_FrTSyn\_00013] Definition of EcucEnumerationParamDef FrTSynGlobal**

**Pre-compile time** X All Variants

<span id="page-85-1"></span><span id="page-85-0"></span>CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not supported.

<span id="page-85-2"></span>CRC\_SUPPORTED This represents a configuration where CRC is supported.

**Value Configuration Class**

**bounceTime** d

c

c

**Range**

c

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**TimeTxCrcSecured** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTSynGlobalTimeDebounceTime

**Parameter Name** FrTSynGlobalTimeTxCrcSecured **Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Type** EcucEnumerationParamDef

**Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Type** EcucFloatParamDef

**Pre-compile time** X All Variants

FlexRay

<span id="page-86-5"></span>**[ECUC\_FrTSyn\_00048] Definition of EcucEnumerationParamDef FrTSynGlobal**

**Range** ICV\_NOT\_SUPPORTED The Timesync module shall not generate the ICV.

<span id="page-86-6"></span>**[ECUC\_FrTSyn\_00014] Definition of EcucFloatParamDef FrTSynGlobalTimeTx**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-86-7"></span>**[ECUC\_FrTSyn\_00031] Definition of EcucBooleanParamDef FrTSynImmediate**

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Fr

<span id="page-86-4"></span>5

87 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

TSyn\_MainFunction().

**Pre-compile time** X All Variants

<span id="page-86-3"></span><span id="page-86-2"></span><span id="page-86-1"></span>ICV\_SUPPORTED The Timesync module shall generate the ICV.

**Description** This parameter controls whether or not ICV generation shall be supported.

**Link time** –

<span id="page-86-0"></span>**Post-build time** –

**TimeTxIcvSecured** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parameter Name** FrTSynImmediateTimeSync **Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**TimeSync** d

**Period** d

**Parameter Name** FrTSynGlobalTimeTxIcvSecured **Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Type** EcucEnumerationParamDef

**Default value** [ICV\\_NOT\\_SUPPORTED](#page-86-2)

**Parameter Name** FrTSynGlobalTimeTxPeriod **Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Type** EcucFloatParamDef

**Description** This represents the TX period. Unit: seconds

FlexRay

4

88 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

FlexRay

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

> ICV\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

ICV\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FrTSynGlobalTimeTxPeriod: EcucFloatParamDef

FrTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynImmediateTimeSync: EcucBooleanParamDef

FrTSynCyclicMsgResumeTime: EcucFloatParamDef

FrTSynGlobalTimeDebounceTime: EcucFloatParamDef

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvSecured: EcucEnumerationParamDef defaultValue = ICV\_NOT\_SUPPORTED

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.4: FrTSynGlobalTimeMaster**

89 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

+parameter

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

FlexRay

<span id="page-89-0"></span>**10.2.9 FrTSynGlobalTimeMasterPdu**

**Container Name** FrTSynGlobalTimeMasterPdu **Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Parameter Name** FrTSynGlobalTimeMasterHandleId **Parent Container** [FrTSynGlobalTimeMasterPdu](#page-89-1)

**TimeMasterPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**MasterHandleId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

**[ECUC\_FrTSyn\_00008] Definition of EcucParamConfContainerDef FrTSynGlobal**

**Description** This container carries all properties required to configure the PDU sent by the global time master for the given global time domain.

<span id="page-89-3"></span>**[ECUC\_FrTSyn\_00007] Definition of EcucIntegerParamDef FrTSynGlobalTime**

**Description** This represents the handle ID of the PDU that contains the global time information.

<span id="page-89-2"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

90 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

withAuto = true

**Parameter Name Multiplicity ECUC ID**

[FrTSynGlobalTimeMasterHandleId](#page-89-2) 1 [\[ECUC\\_FrTSyn\\_00007\]](#page-89-3) [FrTSynGlobalTimePduRef](#page-90-0) 1 [\[ECUC\\_FrTSyn\\_00020\]](#page-90-1) <span id="page-89-1"></span>FlexRay

<span id="page-90-1"></span>**[ECUC\_FrTSyn\_00020] Definition of EcucReferenceDef FrTSynGlobalTimePdu**

**Description** This represents the reference to the Pdu taken to transmit the global time information.

the time slaves are supposed to receive the Pdu.

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +reference

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.5: FrTSynGlobalTimePdu**

91 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

+destination

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-90-0"></span>The global time master of a global time domain acts as the sender of the Pdu while all

**Parent Container** [FrTSynGlobalTimeMasterPdu,](#page-89-1) [FrTSynGlobalTimeSlavePdu](#page-99-1)

**Ref** d

c

**Parameter Name** FrTSynGlobalTimePduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+container

+subContainer

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeMasterHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

FlexRay

AUTOSAR CP R24-11

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-91-0"></span>**10.2.10 FrTSynGlobalTimeTxIcvGeneration**

**Container Name** FrTSynGlobalTimeTxIcvGeneration

**Parent Container** [FrTSynGlobalTimeMaster](#page-84-1)

**Parameter Name** FrTSynIcvGenerationBase

**Type** EcucEnumerationParamDef

**Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-91-4)

**TimeTxIcvGeneration** d

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**erationBase** d

**Range**

c

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Post-Build Variant Multiplicity** false

**[ECUC\_FrTSyn\_00049] Definition of EcucParamConfContainerDef FrTSynGlobal**

<span id="page-91-4"></span>**Pre-compile time** X All Variants

**Description** This container collects configuration that shall be used for ICV generation.

**Link time** –

**Post-build time** –

[FrTSynIcvGenerationBase](#page-91-1) 1 [\[ECUC\\_FrTSyn\\_00051\]](#page-91-5) [FrTSynIcvGenerationTimeout](#page-92-1) 1 [\[ECUC\\_FrTSyn\\_00054\]](#page-92-3) [FrTSynIcvTxLength](#page-92-0) 1 [\[ECUC\\_FrTSyn\\_00052\]](#page-92-4) [FrTSynTxAuthenticationBuildAttempts](#page-92-2) 1 [\[ECUC\\_FrTSyn\\_00065\]](#page-92-5) [FrTSynIcvGenerationFvIdRef](#page-93-0) 0..1 [\[ECUC\\_FrTSyn\\_00050\]](#page-93-1) [FrTSynIcvGenerationJobRef](#page-93-2) 1 [\[ECUC\\_FrTSyn\\_00053\]](#page-93-3)

<span id="page-91-5"></span>**[ECUC\_FrTSyn\_00051] Definition of EcucEnumerationParamDef FrTSynIcvGen-**

**Pre-compile time** X All Variants

<span id="page-91-2"></span><span id="page-91-1"></span>ICV\_MAC Symmetric cryptography selection for the ICV generation.

<span id="page-91-3"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Link time** –

**Post-build time** –

92 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Parameter Name Multiplicity ECUC ID**

FlexRay

<span id="page-92-3"></span>**[ECUC\_FrTSyn\_00054] Definition of EcucFloatParamDef FrTSynIcvGeneration**

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous behavior).

<span id="page-92-1"></span>A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

**Link time** –

<span id="page-92-0"></span>**Post-build time** –

**Description** Length of ICV to be transmitted within Sync Message on the bus.

<span id="page-92-4"></span>**[ECUC\_FrTSyn\_00052] Definition of EcucIntegerParamDef FrTSynIcvTxLength** d

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-92-5"></span>**[ECUC\_FrTSyn\_00065] Definition of EcucIntegerParamDef FrTSynTxAuthentica-**

**Description** This parameter specifies the number of authentication build attempts that are to be

set, then only one ICV generation attempt is done.

<span id="page-92-2"></span>5

93 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

carried out when the generation of the ICV failed for a given SYNC message. If zero is

**Timeout** d

**Parameter Name** FrTSynIcvGenerationTimeout **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-91-4)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynIcvTxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**tionBuildAttempts** d

**Multiplicity** 1

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Range** 0 .. 236 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-91-4)

**Parameter Name** FrTSynTxAuthenticationBuildAttempts **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-91-4)

FlexRay

4

<span id="page-93-1"></span>**[ECUC\_FrTSyn\_00050] Definition of EcucReferenceDef FrTSynIcvGenerationFv**

<span id="page-93-0"></span>**Pre-compile time** X All Variants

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

94 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-93-3"></span>**[ECUC\_FrTSyn\_00053] Definition of EcucReferenceDef FrTSynIcvGenerationJob**

<span id="page-93-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynIcvGenerationJobRef **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-91-4)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FrTSynIcvGenerationFvIdRef **Parent Container** [FrTSynGlobalTimeTxIcvGeneration](#page-91-4)

**Type** Symbolic name reference to StbMFreshnessValue

**Value Configuration Class**

c

c

c

**Ref** d

**IdRef** d

FlexRay

+literal

+literal

+destination

+destination

FrTSynIcvGenerationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynIcvGenerationBase: EcucEnumerationParamDef

FrTSynIcvGenerationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynTxAuthenticationBuildAttempts: EcucIntegerParamDef

**Figure 10.6: FrTSynGlobalTimeTxIcvGeneration**

<span id="page-94-1"></span>**[ECUC\_FrTSyn\_00010] Definition of EcucParamConfContainerDef FrTSynGlobal**

95 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrTSynIcvTxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

<span id="page-94-0"></span>**10.2.11 FrTSynGlobalTimeSlave**

**TimeSlave** d

+parameter

+reference

+reference

+parameter

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynIcvGenerationTimeout: EcucFloatParamDef

min = 0 max = 236 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

AUTOSAR CP R24-11

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

ICV\_MAC: EcucEnumerationLiteralDef

ICV\_SIGNATURE: EcucEnumerationLiteralDef

lowerMultiplicity = 0 upperMultiplicity = \*

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

**Container Name** FrTSynGlobalTimeSlave **Parent Container** [FrTSynGlobalTimeDomain](#page-78-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[FrTSynGlobalTimeRxIcv](#page-100-1)

**SequenceCounterHysteresis** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeSlave](#page-95-1)

**Type** EcucIntegerParamDef

[Verification](#page-100-1)

c

c

**Description** This represents the time slave for the enclosing global time domain.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrTSynGlobalTimeSequenceCounterHysteresis

**Link time** –

**Post-build time** –

[FrTSynGlobalTimeSequenceCounterHysteresis](#page-95-0) 1 [\[ECUC\\_FrTSyn\\_00043\]](#page-95-2) [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-96-5) 1 [\[ECUC\\_FrTSyn\\_00022\]](#page-96-6) [FrTSynRxCrcValidated](#page-96-0) 1 [\[ECUC\\_FrTSyn\\_00017\]](#page-96-7) [FrTSynRxIcvVerificationType](#page-97-0) 1 [\[ECUC\\_FrTSyn\\_00055\]](#page-97-5)

[FrTSynGlobalTimeSlavePdu](#page-99-1) 1 This container carries all properties required to configure the

<span id="page-95-2"></span>**[ECUC\_FrTSyn\_00043] Definition of EcucIntegerParamDef FrTSynGlobalTime**

**Description** FrTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Pre-compile time** X All Variants

until a Time Tuple is forwarded to the StbM.

**Link time** –

**Post-build time** –

96 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-95-1"></span>**Pre-compile time** X All Variants

0..1 This container collects configuration required for ICV verification.

valid SYNC messages that are required by the Time Slave while being in Timeout state

PDU received by the time slave for the given global time domain.

<span id="page-95-0"></span>Supported MetaData entry: TIMETUPLE\_TYPE\_PTR

FlexRay

<span id="page-96-6"></span>**[ECUC\_FrTSyn\_00022] Definition of EcucIntegerParamDef FrTSynGlobalTime**

Sequence Counter between two SYNC messages.

**Pre-compile time** X All Variants

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap of the

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not CRC validation shall be supported.

<span id="page-96-7"></span>**[ECUC\_FrTSyn\_00017] Definition of EcucEnumerationParamDef FrTSynRxCrc**

<span id="page-96-3"></span>CRC\_IGNORED The Timesync module accepts Time

CRC\_NOT\_VALIDATED The Timesync module accepts only Time

<span id="page-96-4"></span>CRC\_OPTIONAL The Timesync module accepts only Time

<span id="page-96-1"></span>CRC\_VALIDATED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

97 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

are ignored.

messages are ignored.

<span id="page-96-0"></span>Synchronization messages, which are CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

<span id="page-96-2"></span>Synchronization messages, which are not CRC secured. All other Time Synchronization

Synchronization messages which are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization messages

Synchronization messages, which are CRC secured and have the correct CRC. All other Time Synchronization messages are ignored.

**SequenceCounterJumpWidth** d

**Multiplicity** 1

**Value Configuration Class**

c

**Validated** d

**Range**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTSynRxCrcValidated **Parent Container** [FrTSynGlobalTimeSlave](#page-95-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parent Container** [FrTSynGlobalTimeSlave](#page-95-1)

**Type** EcucIntegerParamDef

**Parameter Name** FrTSynGlobalTimeSequenceCounterJumpWidth

<span id="page-96-5"></span>FlexRay

<span id="page-97-0"></span>Synchronization messages, which are ICV secured (without actually validating the ICV) and those which are not ICV secured. That means, the Timesync module ignores the ICV.

<span id="page-97-2"></span>Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

<span id="page-97-5"></span>**[ECUC\_FrTSyn\_00055] Definition of EcucEnumerationParamDef FrTSynRxIcv**

<span id="page-97-3"></span>ICV\_IGNORED The Timesync module accepts Time

ICV\_NOT\_VERIFIED The Timesync module accepts only Time

<span id="page-97-4"></span>ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

<span id="page-97-1"></span>ICV\_VERIFIED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

98 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

messages are ignored.

**Description** This parameter controls whether or not ICV verification shall be supported.

**VerificationType** d

**Range**

**Multiplicity** 1

**Parameter Name** FrTSynRxIcvVerificationType **Parent Container** [FrTSynGlobalTimeSlave](#page-95-1)

**Type** EcucEnumerationParamDef

**Default value** [ICV\\_IGNORED](#page-97-3)

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Value Configuration Class**

c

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

+container +literal

+parameter

+parameter

FrTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

FrTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

+literal

+literal

+literal

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+subContainer

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynRxIcvVerificationType: EcucEnumerationParamDef defaultValue = ICV\_IGNORED lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.7: FrTSynGlobalTimeSlave**

99 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FlexRay

<span id="page-99-0"></span>**10.2.12 FrTSynGlobalTimeSlavePdu**

**Container Name** FrTSynGlobalTimeSlavePdu **Parent Container** [FrTSynGlobalTimeSlave](#page-95-1)

**Parameter Name** FrTSynGlobalTimeSlaveHandleId **Parent Container** [FrTSynGlobalTimeSlavePdu](#page-99-1)

TYPE\_PTR

**Parameter Name Multiplicity ECUC ID**

[FrTSynGlobalTimeSlaveHandleId](#page-99-2) 1 [\[ECUC\\_FrTSyn\\_00011\]](#page-99-3) [FrTSynGlobalTimePduRef](#page-99-4) 1 [\[ECUC\\_FrTSyn\\_00020\]](#page-90-1)

**TimeSlavePdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**SlaveHandleId** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

below container [FrTSynGlobalTimeMasterPdu.](#page-89-1)

c

c

<span id="page-99-5"></span>**[ECUC\_FrTSyn\_00012] Definition of EcucParamConfContainerDef FrTSynGlobal**

**Description** This container carries all properties required to configure the PDU received by the time

<span id="page-99-3"></span>**[ECUC\_FrTSyn\_00011] Definition of EcucIntegerParamDef FrTSynGlobalTime**

**Description** This represents the handle ID of the PDU that contains the global time information.

<span id="page-99-2"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-99-4"></span>For parameter table [\[ECUC\\_FrTSyn\\_00020\]](#page-90-1) [FrTSynGlobalTimePduRef,](#page-90-0) see definition

100 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

withAuto = true

<span id="page-99-1"></span>slave for the given global time domain. Supported MetaData entry: TIMETUPLE\_

FlexRay

<span id="page-100-0"></span>**10.2.13 FrTSynGlobalTimeRxIcvVerification**

**Container Name** FrTSynGlobalTimeRxIcvVerification

**Parent Container** [FrTSynGlobalTimeSlave](#page-95-1)

**Parameter Name** FrTSynIcvRxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 236 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**TimeRxIcvVerification** d

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Post-Build Variant Multiplicity** false

**[ECUC\_FrTSyn\_00056] Definition of EcucParamConfContainerDef FrTSynGlobal**

<span id="page-100-1"></span>**Pre-compile time** X All Variants

**Description** This container collects configuration required for ICV verification.

**Parameter Name Multiplicity ECUC ID**

**Link time** –

**Post-build time** –

[FrTSynIcvRxLength](#page-100-2) 1 [\[ECUC\\_FrTSyn\\_00059\]](#page-100-3) [FrTSynIcvVerificationAttempts](#page-101-4) 1 [\[ECUC\\_FrTSyn\\_00062\]](#page-101-5) [FrTSynIcvVerificationBase](#page-101-0) 1 [\[ECUC\\_FrTSyn\\_00058\]](#page-101-6) [FrTSynIcvVerificationTimeout](#page-101-3) 1 [\[ECUC\\_FrTSyn\\_00061\]](#page-101-7) [FrTSynRxAuthenticationBuildAttempts](#page-102-1) 1 [\[ECUC\\_FrTSyn\\_00064\]](#page-102-2) [FrTSynIcvVerificationFvIdRef](#page-102-0) 0..1 [\[ECUC\\_FrTSyn\\_00057\]](#page-102-3) [FrTSynIcvVerificationJobRef](#page-103-0) 1 [\[ECUC\\_FrTSyn\\_00060\]](#page-103-1)

<span id="page-100-3"></span>**[ECUC\_FrTSyn\_00059] Definition of EcucIntegerParamDef FrTSynIcvRxLength** d

<span id="page-100-2"></span>**Pre-compile time** X All Variants

**Description** Length of ICV to be used for verification of received ICV within Sync Message.

**Link time** –

**Post-build time** –

101 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-101-5"></span>**[ECUC\_FrTSyn\_00062] Definition of EcucIntegerParamDef FrTSynIcvVerification**

**Description** This parameter specifies the number of ICV verification attempts that are to be carried

is set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Symmetric or asymmetric cryptography selection for the ICV verification.

**Link time** –

**Post-build time** –

**Description** Timeout of ICV verification (respective CSM job completion in asynchronous

<span id="page-101-7"></span>**[ECUC\_FrTSyn\_00061] Definition of EcucFloatParamDef FrTSynIcvVerification**

<span id="page-101-3"></span>5

102 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-101-6"></span>**[ECUC\_FrTSyn\_00058] Definition of EcucEnumerationParamDef FrTSynIcvVeri-**

**Pre-compile time** X All Variants

<span id="page-101-4"></span>out when the verification of the ICV failed for a given secured SYNC message. If zero

<span id="page-101-1"></span><span id="page-101-0"></span>ICV\_MAC Symmetric cryptography selection for the ICV verification.

<span id="page-101-2"></span>ICV\_SIGNATURE Asymmetric cryptography selection for the ICV verification.

behaviour). A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Attempts** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**ficationBase** d

**Range**

c

**Timeout** d

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrTSynIcvVerificationBase

**Type** EcucEnumerationParamDef

**Parameter Name** FrTSynIcvVerificationTimeout **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**Parameter Name** FrTSynIcvVerificationAttempts **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**Type** EcucIntegerParamDef

FlexRay

4

**Link time** –

**Post-build time** –

<span id="page-102-2"></span>**[ECUC\_FrTSyn\_00064] Definition of EcucIntegerParamDef FrTSynRxAuthentica-**

**Description** This parameter specifies the number of authentication build attempts that are to be

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to generate the ICV generation.

**Link time** –

**Post-build time** –

**Link time** –

5

103 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-102-3"></span>**[ECUC\_FrTSyn\_00057] Definition of EcucReferenceDef FrTSynIcvVerificationFv**

<span id="page-102-0"></span>**Pre-compile time** X All Variants

set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

<span id="page-102-1"></span>carried out when the verification of the ICV failed for a given SYNC message. If zero is

**Pre-compile time** X All Variants

**Type** EcucFloatParamDef

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynRxAuthenticationBuildAttempts **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**Value Configuration Class**

**tionBuildAttempts** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** FrTSynIcvVerificationFvIdRef **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**Type** Symbolic name reference to StbMFreshnessValue

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef

c

c

**IdRef** d

FlexRay

<span id="page-103-0"></span>4

<span id="page-103-1"></span>**[ECUC\_FrTSyn\_00060] Definition of EcucReferenceDef FrTSynIcvVerification**

**Pre-compile time** X All Variants

**Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

104 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTSynIcvVerificationJobRef **Parent Container** [FrTSynGlobalTimeRxIcvVerification](#page-100-1)

**Type** Symbolic name reference to CsmJob

c

c

**JobRef** d

FlexRay

+literal

+destination

+literal

FrTSynIcvVerificationFvIdRef: EcucReferenceDef

requiresSymbolicNameValue = true

+reference +destination

FrTSynIcvVerificationBase: EcucEnumerationParamDef

FrTSynIcvRxLength: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.8: FrTSynGlobalTimeRxIcvVerification**

<span id="page-104-1"></span>**[SWS\_FrTSyn\_CONSTR\_00001]** dIf the CSM job used to verify the [ICV](#page-8-11) is configured in synchronous behaviour, then the [FrTSynIcvVerificationTimeout](#page-101-3) shall be set

105 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FrTSynIcvVerificationJobRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynIcvVerificationTimeout: EcucFloatParamDef

FrTSynIcvVerificationAttempts: EcucIntegerParamDef

FrTSynRxAuthenticationBuildAttempts: EcucIntegerParamDef

min = 0 max = 236 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-104-0"></span>**10.3 Constraints**

to 0.c

FlexRay

AUTOSAR CP R24-11

lowerMultiplicity = 0 upperMultiplicity = \*

StbMFreshnessValue: EcucParamConfContainerDef

(from StbM)

ICV\_SIGNATURE: EcucEnumerationLiteralDef

ICV\_MAC: EcucEnumerationLiteralDef

CsmJob: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from Csm)

dIf the CSM job used to generate the [ICV](#page-8-11) is configured in synchronous behavior, then

<span id="page-105-1"></span>**[SWS\_FrTSyn\_CONSTR\_00003] [FrTSynGlobalTimeMasterPdu](#page-89-1) and [FrTSyn-](#page-99-1)**

dThe configuration of [FrTSynGlobalTimeMasterPdu](#page-89-1) and [FrTSynGlobal-](#page-99-1)[TimeSlavePdu](#page-99-1) shall refer to PDUs where KeepLocalPduBuffer is set to FALSE.

For details refer to the chapter 10.3 "Published Information" in the SWS BSW General

106 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

<span id="page-105-2"></span>**[SWS\_FrTSyn\_CONSTR\_00002]**

<span id="page-105-0"></span>**10.4 Published Information**

the [FrTSynIcvGenerationTimeout](#page-92-1) shall be set to 0.c

Otherwise the configuration shall be rejected as invalid.c

**[GlobalTimeSlavePdu](#page-99-1) constraint for keeping the local buffer**

*Status:* DRAFT

*Status:* DRAFT

[\[3\]](#page-9-5).

FlexRay

<span id="page-106-0"></span>**A Not applicable requirements**

FlexRay or to the Time Base Manager modulec

*Upstream requirements:* RS\_TS\_00002, RS\_TS\_00005, RS\_TS\_00006, RS\_TS\_00007, RS\_-

20066, RS\_TS\_20068, RS\_TS\_20069, RS\_TS\_20070

dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-9-3) are not applicable to [FrTSyn](#page-8-1), because they refer either to network types other than

107 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

TS\_00008, RS\_TS\_00009, RS\_TS\_00010, RS\_TS\_00011, RS\_TS\_- 00014, RS\_TS\_00015, RS\_TS\_00016, RS\_TS\_00017, RS\_TS\_00018, RS\_TS\_00019, RS\_TS\_00021, RS\_TS\_00024, RS\_TS\_00025, RS\_- TS\_00026, RS\_TS\_00027, RS\_TS\_00029, RS\_TS\_00030, RS\_TS\_- 00031, RS\_TS\_00032, RS\_TS\_00033, RS\_TS\_00035, RS\_TS\_00036, RS\_TS\_00037, RS\_TS\_00038, RS\_TS\_00039, RS\_TS\_20031, RS\_- TS\_20032, RS\_TS\_20033, RS\_TS\_20034, RS\_TS\_20035, RS\_TS\_- 20037, RS\_TS\_20038, RS\_TS\_20047, RS\_TS\_20048, RS\_TS\_20051, RS\_TS\_20052, RS\_TS\_20053, RS\_TS\_20054, RS\_TS\_20058, RS\_- TS\_20059, RS\_TS\_20060, RS\_TS\_20061, RS\_TS\_20062, RS\_TS\_-

<span id="page-106-1"></span>**[SWS\_FrTSyn\_NA\_00999]**

FlexRay

<span id="page-107-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R24-11**

<span id="page-107-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-107-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-107-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-107-5"></span>**B.1.4 Added Constraints in R24-11**

[\[SWS\\_FrTSyn\\_CONSTR\\_00003\]](#page-105-1)

[92002\]](#page-55-2)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-107-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_FrTSyn\\_00173\]](#page-24-2) [\[SWS\\_FrTSyn\\_92000\]](#page-54-1) [\[SWS\\_FrTSyn\\_92001\]](#page-54-2) [\[SWS\\_FrTSyn\\_-](#page-55-2)

[\[ECUC\\_FrTSyn\\_00010\]](#page-94-1) [\[ECUC\\_FrTSyn\\_00012\]](#page-99-5) [\[SWS\\_FrTSyn\\_00009\]](#page-18-1) [\[SWS\\_FrT-](#page-31-3)[Syn\\_00030\]](#page-31-3) [\[SWS\\_FrTSyn\\_00035\]](#page-31-5) [\[SWS\\_FrTSyn\\_00056\]](#page-50-3) [\[SWS\\_FrTSyn\\_00075\]](#page-66-1) [\[SWS\\_FrTSyn\\_00090\]](#page-29-0) [\[SWS\\_FrTSyn\\_00091\]](#page-29-1) [\[SWS\\_FrTSyn\\_00094\]](#page-40-2) [\[SWS\\_FrTSyn\\_-](#page-18-5) [00110\]](#page-18-5) [\[SWS\\_FrTSyn\\_00111\]](#page-18-6) [\[SWS\\_FrTSyn\\_00116\]](#page-33-0) [\[SWS\\_FrTSyn\\_00117\]](#page-33-1) [\[SWS\\_-](#page-33-2) [FrTSyn\\_00118\]](#page-33-2) [\[SWS\\_FrTSyn\\_00119\]](#page-33-3) [\[SWS\\_FrTSyn\\_00125\]](#page-34-4) [\[SWS\\_FrTSyn\\_00126\]](#page-35-0) [\[SWS\\_FrTSyn\\_00127\]](#page-35-1) [\[SWS\\_FrTSyn\\_00136\]](#page-18-3) [\[SWS\\_FrTSyn\\_00137\]](#page-45-5) [\[SWS\\_FrTSyn\\_-](#page-46-0) [00138\]](#page-46-0) [\[SWS\\_FrTSyn\\_00139\]](#page-46-1) [\[SWS\\_FrTSyn\\_00142\]](#page-46-3) [\[SWS\\_FrTSyn\\_00146\]](#page-47-3) [\[SWS\\_-](#page-48-1) [FrTSyn\\_00149\]](#page-48-1) [\[SWS\\_FrTSyn\\_00153\]](#page-35-2) [\[SWS\\_FrTSyn\\_00154\]](#page-35-3) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_-](#page-43-1)

[00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_00167\]](#page-44-0) [\[SWS\\_FrTSyn\\_00168\]](#page-44-1) [\[SWS\\_FrTSyn\\_00170\]](#page-27-2)

[ECUC\_FrTSyn\_00024] [ECUC\_FrTSyn\_00028] [ECUC\_FrTSyn\_00029] [ECUC\_- FrTSyn\_00030] [SWS\_FrTSyn\_00022] [SWS\_FrTSyn\_00023] [SWS\_FrTSyn\_00025] [SWS\_FrTSyn\_00029] [SWS\_FrTSyn\_00042] [SWS\_FrTSyn\_00043] [SWS\_FrTSyn\_- 00044] [SWS\_FrTSyn\_00045] [SWS\_FrTSyn\_00047] [SWS\_FrTSyn\_00048] [SWS\_- FrTSyn\_00049] [SWS\_FrTSyn\_00079] [SWS\_FrTSyn\_00080] [SWS\_FrTSyn\_00082] [SWS\_FrTSyn\_00084] [SWS\_FrTSyn\_00089] [SWS\_FrTSyn\_00102] [SWS\_FrTSyn\_- 00104] [SWS\_FrTSyn\_00108] [SWS\_FrTSyn\_00109] [SWS\_FrTSyn\_00113] [SWS\_- FrTSyn\_00132] [SWS\_FrTSyn\_00133] [SWS\_FrTSyn\_00134] [SWS\_FrTSyn\_00135]

108 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-108-0"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-108-1"></span>**B.1.6 Deleted Constraints in R24-11**

**AUTOSAR Release R23-11**

<span id="page-108-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-108-4"></span>**B.2.2 Changed Specification Items in R23-11**

[\[SWS\\_FrTSyn\\_00146\]](#page-47-3) [\[SWS\\_FrTSyn\\_00149\]](#page-48-1)

<span id="page-108-5"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-108-6"></span>**B.2.4 Added Constraints in R23-11**

[\[SWS\\_FrTSyn\\_CONSTR\\_00002\]](#page-105-2)

[SWS\_FrTSyn\_00141]

[FrTSyn\\_00171\]](#page-36-4) [\[SWS\\_FrTSyn\\_00172\]](#page-49-3)

<span id="page-108-2"></span>**B.2 Traceable item history of this document according to**

[\[SWS\\_FrTSyn\\_00153\]](#page-35-2) [\[SWS\\_FrTSyn\\_00154\]](#page-35-3) [\[SWS\\_FrTSyn\\_00155\]](#page-36-2) [\[SWS\\_FrTSyn\\_-](#page-36-3) [00156\]](#page-36-3) [\[SWS\\_FrTSyn\\_00157\]](#page-48-2) [\[SWS\\_FrTSyn\\_00158\]](#page-49-0) [\[SWS\\_FrTSyn\\_00159\]](#page-49-1) [\[SWS\\_-](#page-49-2) [FrTSyn\\_00160\]](#page-49-2) [\[SWS\\_FrTSyn\\_00161\]](#page-29-3) [\[SWS\\_FrTSyn\\_00162\]](#page-42-0) [\[SWS\\_FrTSyn\\_00163\]](#page-42-1) [\[SWS\\_FrTSyn\\_00164\]](#page-42-2) [\[SWS\\_FrTSyn\\_00165\]](#page-43-0) [\[SWS\\_FrTSyn\\_00166\]](#page-43-1) [\[SWS\\_FrTSyn\\_-](#page-44-0) [00167\]](#page-44-0) [\[SWS\\_FrTSyn\\_00168\]](#page-44-1) [\[SWS\\_FrTSyn\\_00169\]](#page-26-3) [\[SWS\\_FrTSyn\\_00170\]](#page-27-2) [\[SWS\\_-](#page-36-4)

[\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_00019\]](#page-24-1) [\[SWS\\_FrTSyn\\_-](#page-25-2) [00021\]](#page-25-2) [SWS\_FrTSyn\_00023] [SWS\_FrTSyn\_00025] [SWS\_FrTSyn\_00048] [SWS\_- FrTSyn\_00049] [\[SWS\\_FrTSyn\\_00056\]](#page-50-3) [\[SWS\\_FrTSyn\\_00060\]](#page-57-3) [SWS\_FrTSyn\_00079] [SWS\_FrTSyn\_00080] [SWS\_FrTSyn\_00084] [\[SWS\\_FrTSyn\\_00085\]](#page-26-2) [\[SWS\\_FrTSyn\\_-](#page-27-1) [00086\]](#page-27-1) [SWS\_FrTSyn\_00089] [\[SWS\\_FrTSyn\\_00090\]](#page-29-0) [\[SWS\\_FrTSyn\\_00091\]](#page-29-1) [\[SWS\\_-](#page-29-2) [FrTSyn\\_00093\]](#page-29-2) [SWS\_FrTSyn\_00102] [\[SWS\\_FrTSyn\\_00103\]](#page-54-0) [SWS\_FrTSyn\_00104] [\[SWS\\_FrTSyn\\_00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-1) [SWS\_FrTSyn\_00108] [SWS\_FrTSyn\_- 00109] [\[SWS\\_FrTSyn\\_00112\]](#page-25-3) [SWS\_FrTSyn\_00113] [\[SWS\\_FrTSyn\\_00119\]](#page-33-3) [\[SWS\\_-](#page-34-4) [FrTSyn\\_00125\]](#page-34-4) [\[SWS\\_FrTSyn\\_00127\]](#page-35-1) [\[SWS\\_FrTSyn\\_00142\]](#page-46-3) [\[SWS\\_FrTSyn\\_00145\]](#page-47-2)

109 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

none

none

FlexRay

<span id="page-109-0"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-109-1"></span>**B.2.6 Deleted Constraints in R23-11**

**AUTOSAR Release R22-11**

<span id="page-109-3"></span>**B.3.1 Added Specification Items in R22-11**

<span id="page-109-4"></span>**B.3.2 Changed Specification Items in R22-11**

<span id="page-109-2"></span>**B.3 Traceable item history of this document according to**

[\[SWS\\_FrTSyn\\_00103\]](#page-54-0) [SWS\_FrTSyn\_00104] [\[SWS\\_FrTSyn\\_00105\]](#page-53-2) [\[SWS\\_FrTSyn\\_-](#page-20-1) [00106\]](#page-20-1) [\[SWS\\_FrTSyn\\_00107\]](#page-21-1) [SWS\_FrTSyn\_00108] [SWS\_FrTSyn\_00109] [\[SWS\\_-](#page-18-5) [FrTSyn\\_00110\]](#page-18-5) [\[SWS\\_FrTSyn\\_00111\]](#page-18-6) [\[SWS\\_FrTSyn\\_00112\]](#page-25-3) [SWS\_FrTSyn\_00113] [\[SWS\\_FrTSyn\\_00114\]](#page-32-2) [\[SWS\\_FrTSyn\\_00115\]](#page-32-3) [\[SWS\\_FrTSyn\\_00116\]](#page-33-0) [\[SWS\\_FrTSyn\\_-](#page-33-1) [00117\]](#page-33-1) [\[SWS\\_FrTSyn\\_00118\]](#page-33-2) [\[SWS\\_FrTSyn\\_00119\]](#page-33-3) [\[SWS\\_FrTSyn\\_00120\]](#page-33-4) [\[SWS\\_-](#page-34-0) [FrTSyn\\_00121\]](#page-34-0) [\[SWS\\_FrTSyn\\_00122\]](#page-34-1) [\[SWS\\_FrTSyn\\_00123\]](#page-34-2) [\[SWS\\_FrTSyn\\_00124\]](#page-34-3) [\[SWS\\_FrTSyn\\_00125\]](#page-34-4) [\[SWS\\_FrTSyn\\_00126\]](#page-35-0) [\[SWS\\_FrTSyn\\_00127\]](#page-35-1) [\[SWS\\_FrTSyn\\_-](#page-38-1) [00128\]](#page-38-1) [\[SWS\\_FrTSyn\\_00129\]](#page-38-2) [\[SWS\\_FrTSyn\\_00130\]](#page-38-3) [\[SWS\\_FrTSyn\\_00131\]](#page-38-4) [SWS\_- FrTSyn\_00132] [SWS\_FrTSyn\_00133] [SWS\_FrTSyn\_00134] [SWS\_FrTSyn\_00135] [\[SWS\\_FrTSyn\\_00136\]](#page-18-3) [\[SWS\\_FrTSyn\\_00137\]](#page-45-5) [\[SWS\\_FrTSyn\\_00138\]](#page-46-0) [\[SWS\\_FrTSyn\\_-](#page-46-1) [00139\]](#page-46-1) [\[SWS\\_FrTSyn\\_00140\]](#page-46-2) [SWS\_FrTSyn\_00141] [\[SWS\\_FrTSyn\\_00142\]](#page-46-3) [\[SWS\\_-](#page-47-0) [FrTSyn\\_00143\]](#page-47-0) [\[SWS\\_FrTSyn\\_00144\]](#page-47-1) [\[SWS\\_FrTSyn\\_00145\]](#page-47-2) [\[SWS\\_FrTSyn\\_00146\]](#page-47-3) [\[SWS\\_FrTSyn\\_00147\]](#page-47-4) [\[SWS\\_FrTSyn\\_00148\]](#page-48-0) [\[SWS\\_FrTSyn\\_00149\]](#page-48-1) [\[SWS\\_FrTSyn\\_-](#page-50-2) [00150\]](#page-50-2) [\[SWS\\_FrTSyn\\_00151\]](#page-63-2) [\[SWS\\_FrTSyn\\_00152\]](#page-64-3) [\[SWS\\_FrTSyn\\_91000\]](#page-56-3) [\[SWS\\_-](#page-63-1) [FrTSyn\\_91001\]](#page-63-1) [\[SWS\\_FrTSyn\\_91002\]](#page-64-2) [\[SWS\\_FrTSyn\\_CONSTR\\_00001\]](#page-104-1) [\[SWS\\_FrT-](#page-106-1)

[\[SWS\\_FrTSyn\\_00009\]](#page-18-1) [\[SWS\\_FrTSyn\\_00014\]](#page-19-1) [\[SWS\\_FrTSyn\\_00015\]](#page-20-0) [\[SWS\\_FrTSyn\\_-](#page-24-3) [00018\]](#page-24-3) [\[SWS\\_FrTSyn\\_00019\]](#page-24-1) [\[SWS\\_FrTSyn\\_00021\]](#page-25-2) [SWS\_FrTSyn\_00022] [SWS\_- FrTSyn\_00023] [SWS\_FrTSyn\_00025] [\[SWS\\_FrTSyn\\_00028\]](#page-30-2) [\[SWS\\_FrTSyn\\_00036\]](#page-32-1) [\[SWS\\_FrTSyn\\_00037\]](#page-36-1) [\[SWS\\_FrTSyn\\_00038\]](#page-37-2) [\[SWS\\_FrTSyn\\_00039\]](#page-37-4) [\[SWS\\_FrTSyn\\_-](#page-37-5) [00040\]](#page-37-5) [SWS\_FrTSyn\_00042] [SWS\_FrTSyn\_00043] [SWS\_FrTSyn\_00044] [\[SWS\\_-](#page-45-4) [FrTSyn\\_00055\]](#page-45-4) [\[SWS\\_FrTSyn\\_00056\]](#page-50-3) [\[SWS\\_FrTSyn\\_00057\]](#page-50-1) [\[SWS\\_FrTSyn\\_00059\]](#page-55-3) [\[SWS\\_FrTSyn\\_00060\]](#page-57-3) [\[SWS\\_FrTSyn\\_00061\]](#page-58-3) [\[SWS\\_FrTSyn\\_00062\]](#page-58-4) [\[SWS\\_FrTSyn\\_-](#page-59-3) [00063\]](#page-59-3) [\[SWS\\_FrTSyn\\_00064\]](#page-59-4) [\[SWS\\_FrTSyn\\_00065\]](#page-60-2) [\[SWS\\_FrTSyn\\_00066\]](#page-61-2) [\[SWS\\_-](#page-61-3) [FrTSyn\\_00067\]](#page-61-3) [\[SWS\\_FrTSyn\\_00069\]](#page-62-1) [\[SWS\\_FrTSyn\\_00070\]](#page-62-2) [\[SWS\\_FrTSyn\\_00071\]](#page-65-3)

110 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

none

none

[Syn\\_NA\\_00999\]](#page-106-1)

FlexRay

[\[SWS\\_FrTSyn\\_00074\]](#page-65-5) [\[SWS\\_FrTSyn\\_00075\]](#page-66-1) [SWS\_FrTSyn\_00079] [SWS\_FrTSyn\_-

111 of 111 Document ID 675: AUTOSAR\_CP\_SWS\_TimeSyncOverFlexRay

00080] [\[SWS\\_FrTSyn\\_00081\]](#page-37-3) [SWS\_FrTSyn\_00082] [\[SWS\\_FrTSyn\\_00095\]](#page-60-3)

<span id="page-110-0"></span>**B.3.3 Deleted Specification Items in R22-11**

<span id="page-110-1"></span>**B.3.4 Added Constraints in R22-11**

<span id="page-110-2"></span>**B.3.5 Changed Constraints in R22-11**

<span id="page-110-3"></span>**B.3.6 Deleted Constraints in R22-11**

[SWS\_FrTSyn\_00999]

none

none

none

FlexRay