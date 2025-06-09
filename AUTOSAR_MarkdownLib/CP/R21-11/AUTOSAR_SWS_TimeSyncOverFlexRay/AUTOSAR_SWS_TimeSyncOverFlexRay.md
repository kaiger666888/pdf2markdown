Synchronization over FlexRay

• Hysteresis added for sequence

• Small enhancement to improve precision of Global Time • Bugfix for Time Validation

• Time Validation updated for Time

• Post build variant value corrected for FrTSynGlobalTimeMasterHandleId

FrTSynGlobalTimeSlaveHandleId

• Clarification regarding messages with stuck sequence counter • Clarification regarding cyclic operation entry after timebase

• Clarification regarding transmission

and reception of User Bytes • Changed Document Status from

counter validation

• Time Validation (draft)

Final to published

Gateways

and

startup

1 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Document Title** Specification of Time

**Document Change History Change History**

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

2 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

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

3 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

FlexRay

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms, Abbreviations, and Definitions](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-8-3) 9

[5 Dependencies to other modules](#page-9-1) 10

[6 Requirements Tracing](#page-11-3) 12

[7 Functional specification](#page-19-0) 20

[7.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Module Handling](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Initialization](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 FlexRay Interface](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Error Handling](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 Message Format](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.1 SYNC message](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.2 OFS message](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4 Acting as Time Master](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4.1 SYNC message processing](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [7.4.2 OFS message processing](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [7.4.3 Transmission mode](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.4 Debounce Time](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.4.5 Immediate Time Synchronization](#page-26-0) . . . . . . . . . . . . . . . . 27

[7.4.6 Calculation and Assembling of Time Synchronization Mes-](#page-26-1)

[7.5 Acting as Time Slave](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.1 SYNC message processing](#page-29-1) . . . . . . . . . . . . . . . . . . . 30 [7.5.2 OFS message processing](#page-29-2) . . . . . . . . . . . . . . . . . . . . 30

4 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[sages](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[7.4.6.1 Global Time Calculation](#page-27-0) . . . . . . . . . . . . . . . . 28 [7.4.6.2 SGW Calculation](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [7.4.6.3 Sequence Counter Calculation](#page-28-1) . . . . . . . . . . . . 29 [7.4.6.4 CRC Calculation](#page-28-2) . . . . . . . . . . . . . . . . . . . . 29 [7.4.6.5 Message Assembling](#page-28-3) . . . . . . . . . . . . . . . . . . 29

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-8-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

FlexRay

[7.5.3 Validation and Disassembling of Time Synchronization Mes-](#page-30-0)

[7.6 Time Recording](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.6.1 Global Time Measurement Support](#page-33-2) . . . . . . . . . . . . . . 34 [7.6.2 Time Validation](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.7 Error Classification](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.7.1 Development Errors](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.7.2 Runtime Errors](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.3 Transient Faults](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.4 Production Errors](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.7.5 Extended Production Errors](#page-36-3) . . . . . . . . . . . . . . . . . . . 37

[8 API specification](#page-36-4) 37

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-46-0) 47

5 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[9.1 FlexRay Time Synchronization \(Time Master\)](#page-44-1) . . . . . . . . . . . . . . 45 [9.2 FlexRay Time Synchronization \(Time Slave\)](#page-45-0) . . . . . . . . . . . . . . . 46

[10.1 How to read this chapter](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2 Containers and configuration parameters](#page-46-2) . . . . . . . . . . . . . . . . . 47 [10.2.1 Variants](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.2 FrTSyn](#page-46-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.3 FrTSynGeneral](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.4 FrTSynGlobalTimeDomain](#page-49-0) . . . . . . . . . . . . . . . . . . . 50

[8.1 API](#page-36-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.1 Imported types](#page-36-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.2 Type definitions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.2.1 FrTSyn\\_ConfigType](#page-37-1) . . . . . . . . . . . . . . . . . . 38 [8.1.2.2 FrTSyn\\_TransmissionModeType](#page-37-2) . . . . . . . . . . . 38 [8.1.3 Function definitions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.3.1 FrTSyn\\_Init](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.1.3.2 FrTSyn\\_GetVersionInfo](#page-38-2) . . . . . . . . . . . . . . . . 39 [8.1.3.3 FrTSyn\\_SetTransmissionMode](#page-39-0) . . . . . . . . . . . . 40 [8.1.4 Call-back notifications](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [8.1.4.1 FrTSyn\\_RxIndication](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [8.1.4.2 FrTSyn\\_TriggerTransmit](#page-41-0) . . . . . . . . . . . . . . . . 42 [8.1.5 Scheduled functions](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.1.5.1 FrTSyn\\_MainFunction](#page-42-0) . . . . . . . . . . . . . . . . . 43 [8.1.6 Expected Interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [8.1.6.1 Mandatory Interfaces](#page-42-2) . . . . . . . . . . . . . . . . . . 43 [8.1.6.2 Optional Interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . 44

[sages](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[7.5.3.1 Global Time Calculation](#page-30-1) . . . . . . . . . . . . . . . . 31 [7.5.3.2 SGW Calculation](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [7.5.3.3 Sequence Counter Validation](#page-31-1) . . . . . . . . . . . . . 32 [7.5.3.4 CRC Validation](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.5.3.5 Message Disassembling](#page-33-0) . . . . . . . . . . . . . . . . 34

FlexRay

[10.2.5 FrTSynGlobalTimeSyncDataIDList](#page-53-0) . . . . . . . . . . . . . . . 54 [10.2.6 FrTSynGlobalTimeSyncDataIDListElement](#page-54-0) . . . . . . . . . . 55 [10.2.7 FrTSynGlobalTimeOfsDataIDList](#page-55-0) . . . . . . . . . . . . . . . . 56 [10.2.8 FrTSynGlobalTimeOfsDataIDListElement](#page-57-0) . . . . . . . . . . . 58 [10.2.9 FrTSynGlobalTimeMaster](#page-57-1) . . . . . . . . . . . . . . . . . . . . 58 [10.2.10 FrTSynGlobalTimeMasterPdu](#page-61-0) . . . . . . . . . . . . . . . . . 62 [10.2.11 FrTSynGlobalTimeSlave](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [10.2.12 FrTSynGlobalTimeSlavePdu](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [10.3 Published Information](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[A Not applicable requirements](#page-69-1) 70

6 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-6-0"></span>**1 Introduction and functional overview**

the time information, which will be valid at that point in (FlexRay) time.

On FlexRay only one Time Synchronization message is needed.

Figure [1.1](#page-7-2) illustrates the Time Synchronization mechanism on FlexRay.

sages can be transmitted on FlexRay.

information located in the future.

received and processed.

master time and set its slave time.

The [FrTSyn](#page-7-1) module handles the distribution of time information over FlexRay buses.

The FlexRay mechanism is much simpler than the mechanism for CAN since it is based on the fact, that FlexRay nodes are synchronized to each other, otherwise no mes-

Both, Time Master and Time Slaves have the same view on the FlexRay global time. It is therefore just necessary to define the same point in (FlexRay) time and to transmit

Although this same point in (FlexRay) time could be in theory any FlexRay macrotick within a FlexRay cycle, the start of a FlexRay cycle simplifies this mechanism. In addition, the mechanism does not just use any cycle start but uses the cycle start of the subsequent cycle with cycle counter value 0, i.e. the Time Master transmits time

The Time Master uses its current FlexRay time, i.e. macrotick counter and cycle counter, and the current time, which shall be distributed and calculates the resulting time at the start of the next cycle 0. Once this resulting time has been calculated, it is neither very time critical, when exactly the FlexRay frame is transmitted, nor when it is

Every Time Slave receiving the transmitted time information will use it in combination with the current FlexRay macrotick counter and cycle counter to determine the actual

7 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-7-2"></span>**Figure 1.1: FlexRay Time Synchronization Mechanism**

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-8-5). For general terms and abbreviations refer to the AUTOSAR Glos-

Debounce Time Minimum gap between two Tx messages with the same PDU

<span id="page-7-0"></span>**2 Acronyms, Abbreviations, and Definitions**

**Abbreviation Description**

<span id="page-7-10"></span>FR FlexRay

GTM Global Time Master

<span id="page-7-7"></span>BswM BSW Mode Manager module

<span id="page-7-4"></span>CRC Cyclic Redundancy Checksum

<span id="page-7-11"></span><span id="page-7-8"></span>Det Default Error Tracer module FCNT FlexRay Cycle Counter

<span id="page-7-6"></span>FrIf FlexRay interface module

<span id="page-7-3"></span>OFNS message Offset adjustment message OFS message Offset Synchronization message

<span id="page-7-5"></span>StbM Synchronized Time-Base Manager

FUP message Follow-Up message

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-7-1"></span>FrTSyn Time Synchronization over FlexRay module

<span id="page-7-12"></span><span id="page-7-9"></span>SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

8 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

sary [\[2\]](#page-8-6).

FlexRay

**Abbreviation Description**

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-5"></span>[1] Requirements on Time Synchronization

<span id="page-8-7"></span>[3] General Specification of Basic Software Modules

<span id="page-8-8"></span>[4] General Requirements on Basic Software Modules

<span id="page-8-9"></span>[5] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-8-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

• Time Masters, Time Gateways and Time Slaves shall work with a Time Base

• The Time Base in the [OFS](#page-7-3) messages is limited to 32 bit, wherefore the maximum

9 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

AUTOSAR\_RS\_TimeSync

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-12"></span>[6] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for [FrTSyn](#page-7-1).

<span id="page-8-4"></span>**4.1 Limitations**

General], which is also valid for [FrTSyn](#page-7-1).

<span id="page-8-3"></span>**4 Constraints and assumptions**

reference clock with a worst-case accuracy of 2µs.

supported time value is 4294967295 seconds (2<sup>32</sup>-1).

<span id="page-8-6"></span>[2] Glossary

<span id="page-8-10"></span>SYNC message Time Synchronization message

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-11"></span>Timesync Time Synchronization

FlexRay

• "CRC secured" in the context of this document refers to [CRC](#page-7-4) integrity protection mechanism and does not imply that [CRC](#page-7-4) is used as a cybersecurity solution.

Automotive systems requiring a common Time Base for ECUs regardless of which bus

The Time Synchronization over FlexRay ([FrTSyn](#page-7-1)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-7-5)), the FlexRay Interface ([FrIf](#page-7-6)), the BSW Mode

10 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-9-0"></span>**4.2 Applicability to car domains**

<span id="page-9-1"></span>**5 Dependencies to other modules**

Manager ([BswM](#page-7-7)) and the Default Error Tracer ([Det](#page-7-8)).

system the ECUs are connected to.

FlexRay

FrTSyn\_GetVersionInfo

«derived\_generic\_interface» FrTSyn\_TriggerTransmit

«derived\_generic\_interface» FrTSyn\_RxIndication

FrTSyn\_Init

FrTSyn\_MainFunction

FrTSyn\_SetTransmissionMode

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«optional»

«optional»

**Figure 5.1: Module dependencies of the [FrTSyn](#page-7-1) module**

• BswM - Coordination of network access (via [FrTSyn\\_SetTransmissionMode](#page-39-1))

11 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

«optional»

«optional»

«realize»

FrTSyn\_Types

StbM\_GetTimeBaseUpdateCounter

StbM\_FrSetSlaveTimingData

StbM\_FrSetMasterTimingData

StbM\_GetTimeBaseStatus

StbM\_BusGetCurrentTime

«module» FrTSyn

«mandatory» «realize»

FrIf\_GetGlobalTime

FrIf\_GetState

FrIf\_GetMacrotickDuration

StbM\_GetCurrentTime

Det\_ReportError

«derived\_generic\_interface» FrIf\_Transmit

Crc\_CalculateCRC8H2F

StbM\_GetCurrentVirtualLocalTime

StbM\_GetOffset

FrIf\_GetMacroticksPerCycle

StbM\_BusSetGlobalTime

FrIf\_GetCycleLength

«mandatory»

«optional»

«mandatory»

• StbM - Get and set the current time value

• FrIf - Receiving and transmitting messages

• [Det](#page-7-8) - Reporting of development errors

«optional»

«optional»

«mandatory»

«optional»

«mandatory»

«optional»

«mandatory»

«optional»

FlexRay

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00003\]](#page-19-4)

[\[SWS\\_FrTSyn\\_00003\]](#page-19-4)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

The following tables reference the requirements specified in [\[1,](#page-8-5) RS TimeSync] and [\[4,](#page-8-8) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

**Requirement Description Satisfied by**

its own Time Base

Synchronization shall maintain

independently of the acting role.

Time Base with a configurable

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

Synchronization shall provide time information to TSP modules

synchronize the Time Base of a Time Slave, on reception of a

continuously maintain its Time Bases based on a Time Base

12 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Synchronization shall

Time Master value

reference clock

Synchronization shall

<span id="page-11-0"></span>**5.1 File structure**

[\[3\]](#page-8-7).

[\[3\]](#page-8-7).

<span id="page-11-1"></span>**5.1.1 Code file structure**

<span id="page-11-2"></span>**5.1.2 Header file structure**

not fulfilled by this document.

<span id="page-11-3"></span>**6 Requirements Tracing**

<span id="page-11-6"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-11-4"></span>**[RS\_TS\_00003]** The TS shall initialize the Local

<span id="page-11-5"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-11-7"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-11-8"></span>**[RS\_TS\_00006]** The Implementation of Time

<span id="page-11-9"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-11-10"></span>**[RS\_TS\_00008]** The Implementation of Time

startup value

FlexRay

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

**Requirement Description Satisfied by**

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

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

13 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-12-0"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-12-1"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-12-2"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-12-3"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-12-4"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-12-5"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-12-6"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-12-7"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-12-8"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-12-9"></span>**[RS\_TS\_00018]** The Implementation of Time

<span id="page-12-10"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-12-11"></span>**[RS\_TS\_00021]** The Implementation of Time

rate correction

modules.

modules.

Time Base

the Global Time

TSP module

Time Base

Master Time Base

FlexRay

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00092\]](#page-33-4) [\[SWS\\_FrTSyn\\_00096\]](#page-33-5) [\[SWS\\_FrTSyn\\_00097\]](#page-33-6) [\[SWS\\_FrTSyn\\_00098\]](#page-34-0) [\[SWS\\_FrTSyn\\_00099\]](#page-34-1) [\[SWS\\_FrTSyn\\_00100\]](#page-34-2) [\[SWS\\_FrTSyn\\_00101\]](#page-35-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

**Requirement Description Satisfied by**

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

Synchronization implementation shall allow the interaction with different types of customers

14 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

registered customers

behave as a Time Slave

<span id="page-13-1"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-13-2"></span>**[RS\_TS\_00025]** The Implementation of Time

<span id="page-13-3"></span>**[RS\_TS\_00026]** The Implementation of Time

<span id="page-13-4"></span>**[RS\_TS\_00027]** The TS shall provide a bus

<span id="page-13-5"></span>**[RS\_TS\_00029]** The configuration of the Time

Master

<span id="page-13-6"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-13-7"></span>**[RS\_TS\_00031]** The configuration of the Time

<span id="page-13-8"></span>**[RS\_TS\_00032]** The Implementation of Time

<span id="page-13-9"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-13-0"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-13-10"></span>**[RS\_TS\_00035]** The Implementation of Time

<span id="page-13-11"></span>**[RS\_TS\_00036]** The Implementation of Time

interface

<span id="page-13-12"></span>**[RS\_TS\_00037]** The configuration of the Time

application

applications

Time Master

FlexRay

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00019\]](#page-23-2) [\[SWS\\_FrTSyn\\_00023\]](#page-24-1) [\[SWS\\_FrTSyn\\_00026\]](#page-25-2) [\[SWS\\_FrTSyn\\_00027\]](#page-25-3) [\[SWS\\_FrTSyn\\_00084\]](#page-25-4) [\[SWS\\_FrTSyn\\_00085\]](#page-25-5) [\[SWS\\_FrTSyn\\_00086\]](#page-25-6) [\[SWS\\_FrTSyn\\_00087\]](#page-26-2) [\[SWS\\_FrTSyn\\_00088\]](#page-26-3) [\[SWS\\_FrTSyn\\_00089\]](#page-26-4) [\[SWS\\_FrTSyn\\_00090\]](#page-26-5) [\[SWS\\_FrTSyn\\_00091\]](#page-26-6) [\[SWS\\_FrTSyn\\_00093\]](#page-26-7)

**Requirement Description Satisfied by**

shall trigger Time Base Synchronization transmission

shall provide the Time Base after reception of a valid Timesync/TS messages

shall support means to protect the Time synchronization

shall detect and handle timeout and integrity errors in the Time Synchronization protocol

shall use the time measurement and synchronization protocol to transmit and receive an offset

shall support user specific data within the time measurement and synchronization protocol

configuration shall allow the Implementation of Time Synchronization for CAN to support different roles for a Time

module shall trigger Time Base Synchronization transmission

15 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

shall support a protocol for precise time measurement and synchronization over CAN

Synchronization shall copy Time Base information upon user

<span id="page-14-1"></span>**[RS\_TS\_00038]** The Implementation of Time

request

<span id="page-14-2"></span>**[RS\_TS\_20031]** The Timesync over CAN module

<span id="page-14-3"></span>**[RS\_TS\_20032]** The Timesync over CAN module

<span id="page-14-4"></span>**[RS\_TS\_20033]** The Timesync over CAN module

protocol

<span id="page-14-5"></span>**[RS\_TS\_20034]** The Timesync over CAN module

<span id="page-14-6"></span>**[RS\_TS\_20035]** The Timesync over CAN module

<span id="page-14-7"></span>**[RS\_TS\_20036]** The Timesync over CAN module

value

<span id="page-14-8"></span>**[RS\_TS\_20037]** The Timesync over CAN module

<span id="page-14-9"></span>**[RS\_TS\_20038]** The Timesync over CAN module

Base

<span id="page-14-0"></span>**[RS\_TS\_20039]** The Timesync over FlexRay

FlexRay

[\[SWS\\_FrTSyn\\_00041\]](#page-29-3) [\[SWS\\_FrTSyn\\_00045\]](#page-30-2) [\[SWS\\_FrTSyn\\_00078\]](#page-20-3) [\[SWS\\_FrTSyn\\_00094\]](#page-31-2)

[\[SWS\\_FrTSyn\\_00006\]](#page-19-5) [\[SWS\\_FrTSyn\\_00014\]](#page-21-1) [\[SWS\\_FrTSyn\\_00015\]](#page-21-2) [\[SWS\\_FrTSyn\\_00021\]](#page-24-2) [\[SWS\\_FrTSyn\\_00025\]](#page-25-7) [\[SWS\\_FrTSyn\\_00030\]](#page-28-4) [\[SWS\\_FrTSyn\\_00031\]](#page-28-5) [\[SWS\\_FrTSyn\\_00035\]](#page-28-6) [\[SWS\\_FrTSyn\\_00036\]](#page-28-7) [\[SWS\\_FrTSyn\\_00078\]](#page-20-3) [\[SWS\\_FrTSyn\\_00079\]](#page-22-1) [\[SWS\\_FrTSyn\\_00080\]](#page-22-2)

[\[SWS\\_FrTSyn\\_00015\]](#page-21-2) [\[SWS\\_FrTSyn\\_00038\]](#page-29-4) [\[SWS\\_FrTSyn\\_00041\]](#page-29-3) [\[SWS\\_FrTSyn\\_00042\]](#page-29-5) [\[SWS\\_FrTSyn\\_00045\]](#page-30-2) [\[SWS\\_FrTSyn\\_00048\]](#page-31-3) [\[SWS\\_FrTSyn\\_00049\]](#page-31-4) [\[SWS\\_FrTSyn\\_00050\]](#page-32-1) [\[SWS\\_FrTSyn\\_00054\]](#page-32-2) [\[SWS\\_FrTSyn\\_00055\]](#page-32-3) [\[SWS\\_FrTSyn\\_00057\]](#page-33-7) [\[SWS\\_FrTSyn\\_00058\]](#page-20-4) [\[SWS\\_FrTSyn\\_00080\]](#page-22-2) [\[SWS\\_FrTSyn\\_00081\]](#page-29-6) [\[SWS\\_FrTSyn\\_00082\]](#page-30-3) [\[SWS\\_FrTSyn\\_00094\]](#page-31-2) [\[SWS\\_FrTSyn\\_00102\]](#page-32-4)

**Requirement Description Satisfied by**

protocol information

protect the Time

module shall provide a Time Base after reception of a valid

module shall support means to

module shall detect and handle timeout and integrity errors in the Time Synchronization protocol

16 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Synchronization protocol

<span id="page-15-1"></span>**[RS\_TS\_20040]** The Timesync over FlexRay

<span id="page-15-0"></span>**[RS\_TS\_20041]** The Timesync over FlexRay

<span id="page-15-2"></span>**[RS\_TS\_20042]** The Timesync over FlexRay

FlexRay

[\[SWS\\_FrTSyn\\_00007\]](#page-20-5) [\[SWS\\_FrTSyn\\_00009\]](#page-20-6) [\[SWS\\_FrTSyn\\_00010\]](#page-20-7) [\[SWS\\_FrTSyn\\_00014\]](#page-21-1) [\[SWS\\_FrTSyn\\_00015\]](#page-21-2) [\[SWS\\_FrTSyn\\_00018\]](#page-23-3) [\[SWS\\_FrTSyn\\_00019\]](#page-23-2) [\[SWS\\_FrTSyn\\_00020\]](#page-28-8) [\[SWS\\_FrTSyn\\_00021\]](#page-24-2) [\[SWS\\_FrTSyn\\_00026\]](#page-25-2) [\[SWS\\_FrTSyn\\_00027\]](#page-25-3) [\[SWS\\_FrTSyn\\_00028\]](#page-27-1) [\[SWS\\_FrTSyn\\_00030\]](#page-28-4) [\[SWS\\_FrTSyn\\_00031\]](#page-28-5) [\[SWS\\_FrTSyn\\_00035\]](#page-28-6) [\[SWS\\_FrTSyn\\_00036\]](#page-28-7) [\[SWS\\_FrTSyn\\_00037\]](#page-28-9) [\[SWS\\_FrTSyn\\_00038\]](#page-29-4) [\[SWS\\_FrTSyn\\_00039\]](#page-29-7) [\[SWS\\_FrTSyn\\_00040\]](#page-29-8) [\[SWS\\_FrTSyn\\_00041\]](#page-29-3) [\[SWS\\_FrTSyn\\_00046\]](#page-30-4) [\[SWS\\_FrTSyn\\_00048\]](#page-31-3) [\[SWS\\_FrTSyn\\_00049\]](#page-31-4) [\[SWS\\_FrTSyn\\_00050\]](#page-32-1) [\[SWS\\_FrTSyn\\_00054\]](#page-32-2) [\[SWS\\_FrTSyn\\_00055\]](#page-32-3) [\[SWS\\_FrTSyn\\_00056\]](#page-33-8) [\[SWS\\_FrTSyn\\_00057\]](#page-33-7) [\[SWS\\_FrTSyn\\_00060\]](#page-36-7) [\[SWS\\_FrTSyn\\_00061\]](#page-37-3) [\[SWS\\_FrTSyn\\_00062\]](#page-37-4) [\[SWS\\_FrTSyn\\_00063\]](#page-38-3) [\[SWS\\_FrTSyn\\_00064\]](#page-38-4) [\[SWS\\_FrTSyn\\_00065\]](#page-39-2) [\[SWS\\_FrTSyn\\_00066\]](#page-40-2) [\[SWS\\_FrTSyn\\_00069\]](#page-41-2) [\[SWS\\_FrTSyn\\_00071\]](#page-42-3) [\[SWS\\_FrTSyn\\_00072\]](#page-42-4) [\[SWS\\_FrTSyn\\_00074\]](#page-42-5) [\[SWS\\_FrTSyn\\_00075\]](#page-43-1) [\[SWS\\_FrTSyn\\_00081\]](#page-29-6)

**Requirement Description Satisfied by**

module shall support a protocol for precise time measurement and synchronization over Flex

17 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-16-0"></span>**[RS\_TS\_20043]** The Timesync over FlexRay

Ray

FlexRay

[\[SWS\\_FrTSyn\\_00007\]](#page-20-5) [\[SWS\\_FrTSyn\\_00009\]](#page-20-6) [\[SWS\\_FrTSyn\\_00010\]](#page-20-7) [\[SWS\\_FrTSyn\\_00020\]](#page-28-8) [\[SWS\\_FrTSyn\\_00022\]](#page-24-3) [\[SWS\\_FrTSyn\\_00023\]](#page-24-1) [\[SWS\\_FrTSyn\\_00025\]](#page-25-7) [\[SWS\\_FrTSyn\\_00026\]](#page-25-2) [\[SWS\\_FrTSyn\\_00027\]](#page-25-3) [\[SWS\\_FrTSyn\\_00029\]](#page-27-2) [\[SWS\\_FrTSyn\\_00030\]](#page-28-4) [\[SWS\\_FrTSyn\\_00031\]](#page-28-5) [\[SWS\\_FrTSyn\\_00035\]](#page-28-6) [\[SWS\\_FrTSyn\\_00036\]](#page-28-7) [\[SWS\\_FrTSyn\\_00037\]](#page-28-9) [\[SWS\\_FrTSyn\\_00042\]](#page-29-5) [\[SWS\\_FrTSyn\\_00043\]](#page-30-5) [\[SWS\\_FrTSyn\\_00044\]](#page-30-6) [\[SWS\\_FrTSyn\\_00045\]](#page-30-2) [\[SWS\\_FrTSyn\\_00047\]](#page-31-5) [\[SWS\\_FrTSyn\\_00048\]](#page-31-3) [\[SWS\\_FrTSyn\\_00049\]](#page-31-4) [\[SWS\\_FrTSyn\\_00050\]](#page-32-1) [\[SWS\\_FrTSyn\\_00054\]](#page-32-2) [\[SWS\\_FrTSyn\\_00055\]](#page-32-3) [\[SWS\\_FrTSyn\\_00056\]](#page-33-8) [\[SWS\\_FrTSyn\\_00057\]](#page-33-7) [\[SWS\\_FrTSyn\\_00079\]](#page-22-1) [\[SWS\\_FrTSyn\\_00080\]](#page-22-2) [\[SWS\\_FrTSyn\\_00082\]](#page-30-3)

[\[SWS\\_FrTSyn\\_00010\]](#page-20-7) [\[SWS\\_FrTSyn\\_00011\]](#page-20-8) [\[SWS\\_FrTSyn\\_00012\]](#page-20-9) [\[SWS\\_FrTSyn\\_00013\]](#page-21-3)

[\[SWS\\_FrTSyn\\_00077\]](#page-46-5)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

**Requirement Description Satisfied by**

module shall use the time

synchronization protocol to transmit and receive an offset

measurement and

<span id="page-17-0"></span>**[RS\_TS\_20044]** The Timesync over FlexRay

value

<span id="page-17-1"></span>**[RS\_TS\_20045]** The Timesync over FlexRay

<span id="page-17-2"></span>**[RS\_TS\_20046]** The configuration for Time

Base

<span id="page-17-3"></span>**[RS\_TS\_20047]** The Timesync over Ethernet

<span id="page-17-4"></span>**[RS\_TS\_20048]** The Timesync over Ethernet

<span id="page-17-5"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

extensions

module shall support user specific data within the time

synchronization over FlexRay shall allow the FlexRay Time Synchronization module to support different roles for a Time

module shall trigger Time Base Synchronization transmission

module shall detect and handle errors in synchronization protocol / communication

18 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

module shall support IEEE 802.1AS as well as AUTOSAR

measurement and synchronization protocol FlexRay

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

[\[SWS\\_FrTSyn\\_00999\]](#page-69-2)

**Requirement Description Satisfied by**

work as a Time Master

work as a Time Slave

relevant information

module shall provide the precision of Synchronized Time

module shall access all

protocol information

protect the Time

measurement and synchronization protocol

802.1AS Pdelay

<span id="page-18-10"></span>**[RS\_TS\_20068]** The Timesync over CAN module

CAN FD

parameters

<span id="page-18-12"></span>**[RS\_TS\_20070]** The Timesync over CAN module

<span id="page-18-11"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet

communication ports belonging to Time Synchronization

module shall provide a Time Base after reception of a valid

module shall support means to

Synchronization protocol

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

module shall support a static (pre)configuration of IEEE

shall support classic CAN and

module shall provide read / write access to bus protocol specific

19 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

shall support hardware and software timestamping

Synchronization over Ethernet module shall allow the module to

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway

<span id="page-18-0"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-18-1"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-18-2"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-18-3"></span>**[RS\_TS\_20058]** The Timesync over Ethernet

Bases

<span id="page-18-4"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-18-5"></span>**[RS\_TS\_20060]** The Timesync over Ethernet

<span id="page-18-6"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

<span id="page-18-7"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-18-8"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-18-9"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

FlexRay

[\[SWS\\_FrTSyn\\_00058\]](#page-20-4) [\[SWS\\_FrTSyn\\_00067\]](#page-40-3) [\[SWS\\_FrTSyn\\_00070\]](#page-41-3) [\[SWS\\_FrTSyn\\_00095\]](#page-39-3)

[\[SWS\\_FrTSyn\\_00067\]](#page-40-3) [\[SWS\\_FrTSyn\\_00070\]](#page-41-3) [\[SWS\\_FrTSyn\\_00095\]](#page-39-3)

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-19-7"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FrTSyn\\_00059\]](#page-35-3)

with the [StbM](#page-7-5) and provides all FlexRay specific functions to the [StbM](#page-7-5).

This chapter defines the behavior of the Time Synchronization over FlexRay. The API of the module is defined in chapter [8,](#page-36-4) while the configuration is defined in chapter [10.](#page-46-0)

The Time Synchronization over FlexRay is responsible to ensure the collection and distribution of Synchronized Time information across the FlexRay network. It interacts

This section contains description of auxiliary functionality of the Time Synchronization

The Time Synchronization over FlexRay is initialized via [FrTSyn\\_Init](#page-38-5). Except for [FrTSyn\\_GetVersionInfo](#page-38-6) and [FrTSyn\\_Init](#page-38-5), the API functions of the Time Synchronization over FlexRay may only be called when the module has been properly

<span id="page-19-4"></span>**[SWS\_FrTSyn\_00003]** dA call to [FrTSyn\\_Init](#page-38-5) initializes all internal variables and sets the Time Synchronization over FlexRay to the initialized state.

<span id="page-19-5"></span>**[SWS\_FrTSyn\_00006]** dThe Sequence Counter ([SC](#page-7-9)) shall be initialized with 0.

20 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

Time Synchronization principles and common wording is described in [\[5\]](#page-8-9) and [\[1\]](#page-8-5).

<span id="page-19-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-19-8"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-19-0"></span>**7 Functional specification**

<span id="page-19-1"></span>**7.1 Overview**

over FlexRay.

initialized.

c*[\(RS\\_TS\\_20041\)](#page-15-0)*

<span id="page-19-3"></span>**7.2.1 Initialization**

<span id="page-19-2"></span>**7.2 Module Handling**

c*[\(RS\\_TS\\_00003,](#page-11-4) [RS\\_TS\\_00004\)](#page-11-5)*

FlexRay

<span id="page-20-3"></span>**[SWS\_FrTSyn\_00078]** dThe [FrTSyn](#page-7-1) module shall call FrIf\_GetGlobalTime only if FrIf\_GetState returns FRIF\_STATE\_ONLINE. This is to ensure that FrIf\_Get-GlobalTime returns valid time information, i.e. that the FlexRay communication controller is synchronous to the FlexRay global time.c*[\(RS\\_TS\\_20040,](#page-15-1) [RS\\_TS\\_20041\)](#page-15-0)*

<span id="page-20-4"></span>**[SWS\_FrTSyn\_00058]** dOn errors and exceptions, the [FrTSyn](#page-7-1) module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20042,](#page-15-2)*

[SYNC](#page-8-10) and [OFS](#page-7-3) messages may share the same [FR](#page-7-10) PDU by using a multiplexed signal

For different Time Domains the same [FR](#page-7-10) PDU may be used if Time Synchronization

For different Time Domains different [FR](#page-7-10) PDUs shall be used if Time Synchronization

The usage of [CRC](#page-7-4) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle [CRC](#page-7-4) secured time synchronization messages if the receiver does not support the [CRC](#page-7-4) calculation. Hence it might be possible, that a receiver is just using the given Time Base value, without evaluating

<span id="page-20-5"></span>**[SWS\_FrTSyn\_00007]** dThe byte order for time values inside Time Synchronization

<span id="page-20-6"></span>**[SWS\_FrTSyn\_00009]** dThe PayloadLength is 16.c*[\(RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

to the given message format.c*[\(RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044,](#page-17-0) [RS\\_TS\\_20045\)](#page-17-1)*

<span id="page-20-7"></span>**[SWS\_FrTSyn\_00010]** dTime Synchronization messages contain User Data according

<span id="page-20-8"></span>**[SWS\_FrTSyn\_00011]** dUser Data shall be read consistently from the incoming Time

<span id="page-20-9"></span>**[SWS\_FrTSyn\_00012]** dUser Data shall be written consistently to outgoing Time Syn-

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the StbM, the remaining User Data Fields

21 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

group. The multiplexer is located in Byte 0, named Type.

messages are sent by the same Time Master or Time Gateway.

messages are sent by different Time Masters or Time Gateways.

messages is "Big Endian".c*[\(RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

Synchronization messages.c*[\(RS\\_TS\\_20045\)](#page-17-1)*

shall be set to 0 (default value).c*[\(RS\\_TS\\_20045\)](#page-17-1)*

chronization messages.

<span id="page-20-0"></span>**7.2.2 FlexRay Interface**

<span id="page-20-1"></span>**7.2.3 Error Handling**

*[SRS\\_BSW\\_00323\)](#page-19-6)*

the [CRC](#page-7-4).

<span id="page-20-2"></span>**7.3 Message Format**

FlexRay

<span id="page-21-3"></span>**[SWS\_FrTSyn\_00013]** dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall match (User Byte 0 mapped to StbM\_UserDataType.userByte0 etc.). StbM\_- UserDataType.userDataLength shall be set to the Time Synchronization message

type specific number of User Bytes.c*[\(RS\\_TS\\_20045\)](#page-17-1)*

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20043\)](#page-16-0)*

<span id="page-21-1"></span>**[SWS\_FrTSyn\_00014]** dSYNC not CRC secured message format:

1 [SGW](#page-7-12) 0 = SyncToGTM

<span id="page-21-2"></span>**[SWS\_FrTSyn\_00015]** dSYNC CRC secured message format:

1 [SGW](#page-7-12) 0 = SyncToGTM

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043\)](#page-16-0)*

**Byte Bit Position Field Name Field Value Range Description** Type 0x20 Message Type [CRC](#page-7-4) 0..255 Checksum 7..4 D 0..15 Time Domain Id

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x10 Message Type

2 7..4 D 0..15 Time Domain Id

3..0 [SC](#page-7-9) 0..15 Sequence Counter 3 7..2 [FCNT](#page-7-11) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 Bit time value in seconds 12..15 SyncTimeNSec 32 Bit time value in nanoseconds

3..0 [SC](#page-7-9) 0..15 Sequence Counter 3 7..2 [FCNT](#page-7-11) 0..63 FlexRay Cycle Counter

6..11 SyncTimeSec 48 Bit time value in seconds 12..15 SyncTimeNSec 32 Bit time value in nanoseconds

**Table 7.2: SYNC CRC secured message format**

22 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

1 = SyncToSubDomain

**Table 7.1: SYNC not CRC secured message format**

1 = SyncToSubDomain

<span id="page-21-0"></span>**7.3.1 SYNC message**

FlexRay

Offset messages can be multiplexed with [SYNC](#page-8-10) messages (using the same PDU, etc.).

3..0 [SC](#page-7-9) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 Bit offset time value in seconds 12..15 OfsTimeNSec 32 Bit offset time value in nanoseconds

**Table 7.3: OFS not CRC secured message format**

<span id="page-22-1"></span>**[SWS\_FrTSyn\_00079]** dOFS not CRC secured message format:

1 [SGW](#page-7-12) 0 = SyncToGTM

<span id="page-22-2"></span>**[SWS\_FrTSyn\_00080]** dOFS CRC secured message format:

1 [SGW](#page-7-12) 0 = SyncToGTM

**Byte Bit Position Field Name Field Value Range Description** Type 0x44 Message Type [CRC](#page-7-4) 0..255 Checksum 7..4 D 16..31 Time Domain Id

3..0 [SC](#page-7-9) 0..15 Sequence Counter

1 = SyncToSubDomain

8..11 OfsTimeSec 32 Bit offset time value in seconds 12..15 OfsTimeNSec 32 Bit offset time value in nanoseconds

23 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Table 7.4: OFS CRC secured message format**

1 User Byte 2 default: 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

3 7..2 reserved 0

6 reserved 0 7 reserved 0

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20044\)](#page-17-0)*

3 7..2 reserved 0

6 reserved 0 7 reserved 0

0 reserved 0 4 User Byte 0 default: 0 5 User Byte 1 default: 0

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20044\)](#page-17-0)*

**Byte Bit Position Field Name Field Value Range Description** 0 Type 0x34 Message Type

2 7..4 D 16..31 Time Domain Id

<span id="page-22-0"></span>**7.3.2 OFS message**

FlexRay

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master. A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for one Time Base and Time Slave

**Figure 7.1: Terminology Example**

<span id="page-23-3"></span>**[SWS\_FrTSyn\_00018]** dA Time Synchronization message sequence consists of a

<span id="page-23-2"></span>**[SWS\_FrTSyn\_00019]** dFor each configured Time Master (refer to [FrTSynGlobal-](#page-58-0)[TimeMaster](#page-58-0)) the [FrTSyn](#page-7-1) module shall periodically transmit [SYNC](#page-8-10) messages with the

24 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Note:** Refer to figure [9.1](#page-44-2) for the sequence diagram of a Time Master.

<span id="page-23-0"></span>**7.4 Acting as Time Master**

<span id="page-23-1"></span>**7.4.1 SYNC message processing**

[SYNC](#page-8-10) message per Time Domain.c*[\(RS\\_TS\\_20043\)](#page-16-0)*

for another Time Base.

munication network, being a source for this Time Base.

FlexRay

SYNC not CRC secured message

SYNC CRC secured message

cycle [FrTSynGlobalTimeTxPeriod](#page-59-0) including the time value, which will be valid at the start of the next FlexRay cycle 0 and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and [FrTSynGlobalTimeTxPeriod](#page-59-0) is unequal to

The cyclic transmission shall be started in the earliest possible [FrT-](#page-42-6)[Syn\\_MainFunction](#page-42-6) call once the requirements above are fulfilled.

• In the next [FrTSyn\\_MainFunction](#page-42-6), because GLOBAL\_TIME\_BASE is set out-

• In the current [FrTSyn\\_MainFunction](#page-42-6), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-42-6)

<span id="page-24-2"></span>**[SWS\_FrTSyn\_00021]** dDepending on [FrTSynGlobalTimeTxCrcSecured](#page-59-1) the

**Table 7.5**

<span id="page-24-3"></span>**[SWS\_FrTSyn\_00022]** dAn offset message sequence consists of an [OFS](#page-7-3) message per

<span id="page-24-1"></span>**[SWS\_FrTSyn\_00023]** dFor each configured Time Master ([FrTSynGlobalTimeMas](#page-58-0)[ter](#page-58-0)) the [FrTSyn](#page-7-1) module shall periodically transmit [OFS](#page-7-3) messages with the cycle [FrTSynGlobalTimeTxPeriod](#page-59-0)) including the Offset Time value and User Data, if the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set and [FrTSynGlobal-](#page-59-0)[TimeTxPeriod](#page-59-0) is unequal to 0 and if the associated cyclicMsgResumeCounter is

The cyclic transmission shall be started in the earliest possible [FrTSyn\\_MainFunc](#page-42-6)[tion](#page-42-6) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20039,](#page-14-0) [RS\\_TS\\_20044\)](#page-17-0)*

• In the next [FrTSyn\\_MainFunction](#page-42-6), because GLOBAL\_TIME\_BASE is set out-

25 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[tion](#page-42-6)). For details on immediate transmission refer to chapter [7.4.5.](#page-26-0)

[FrTSynGlobalTimeTxCrcSecured](#page-59-1) **Value SYNC Message Type**

[CRC\\_NOT\\_SUPPORTED](#page-59-2) 0x10

[CRC\\_SUPPORTED](#page-59-3) 0x20

0 and if the associated cyclicMsgResumeCounter is not running.

c*[\(RS\\_TS\\_20039,](#page-14-0) [RS\\_TS\\_20043\)](#page-16-0)*

**Note:** "earliest possible" means:

SYNC message shall be of type:

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20043\)](#page-16-0)*

<span id="page-24-0"></span>**7.4.2 OFS message processing**

Time Domain.c*[\(RS\\_TS\\_20044\)](#page-17-0)*

**Note:** "earliest possible" means:

side the [FrTSyn\\_MainFunction](#page-42-6).

not running.

side the [FrTSyn\\_MainFunction](#page-42-6).

FlexRay

OFS not CRC secured message

OFS CRC secured message

• In the current [FrTSyn\\_MainFunction](#page-42-6), when switching from immediate to cyclic transmission (because this decision is made inside the [FrTSyn\\_MainFunc-](#page-42-6)

<span id="page-25-7"></span>**[SWS\_FrTSyn\_00025]** dDepending on [FrTSynGlobalTimeTxCrcSecured](#page-59-1) the [OFS](#page-7-3)

**Table 7.6**

<span id="page-25-2"></span>**[SWS\_FrTSyn\_00026]** dIf [FrTSyn\\_SetTransmissionMode\(Controller,](#page-39-1) [Mode\)](#page-39-1)is called and parameter [Mode](#page-39-4) equals [FRTSYN\\_TX\\_OFF](#page-38-7), all transmit requests from [FrTSyn](#page-7-1) shall be omitted on this FlexRay channel.

<span id="page-25-3"></span>**[SWS\_FrTSyn\_00027]** dIf [FrTSyn\\_SetTransmissionMode\(Controller,](#page-39-1) [Mode\)](#page-39-1) is called and parameter [Mode](#page-39-4) equals [FRTSYN\\_TX\\_ON](#page-38-8), all transmit requests from [FrTSyn](#page-7-1) on this FlexRay channel shall be able to be transmitted.

<span id="page-25-4"></span>**[SWS\_FrTSyn\_00084]** dIf [FrTSynGlobalTimeDebounceTime](#page-58-1)) is greater than 0 for a Time Base, [FrTSyn](#page-7-1) shall always do debouncing for the corresponding [Timesync](#page-8-11) PDUs as described below, otherwise [FrTSyn](#page-7-1) shall not do any debouncing.

<span id="page-25-5"></span>**[SWS\_FrTSyn\_00085]** d[FrTSynGlobalTimeDebounceTime](#page-58-1) represents the debounce value of a debounceCounter of a Time Base. [FrTSyn](#page-7-1) shall reload the debounceCounter after a [Timesync](#page-8-11) PDU for the corresponding Time Base (SYNC and OFS) has been sent. [FrTSyn](#page-7-1) shall decrement the debounceCounter value on each invocation of [FrTSyn\\_MainFunction](#page-42-6), if no [Timesync](#page-8-11) PDU is transmitted.

<span id="page-25-6"></span>**[SWS\_FrTSyn\_00086]** dA new [Timesync](#page-8-11) PDU shall only be sent if the corresponding debounceCounter has a value equal or less than zero.

26 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[tion](#page-42-6)). For details on immediate transmission refer to chapter [7.4.5\)](#page-26-0).

[FrTSynGlobalTimeTxCrcSecured](#page-59-1) **Value OFS Message Type**

[CRC\\_NOT\\_SUPPORTED](#page-59-2) 0x34

[CRC\\_SUPPORTED](#page-59-3) 0x44

message shall be of type:

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20039,](#page-14-0) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20039,](#page-14-0) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-25-0"></span>**7.4.3 Transmission mode**

<span id="page-25-1"></span>**7.4.4 Debounce Time**

c*[\(RS\\_TS\\_20039\)](#page-14-0)*

c*[\(RS\\_TS\\_20039\)](#page-14-0)*

c*[\(RS\\_TS\\_20039\)](#page-14-0)*

FlexRay

<span id="page-26-0"></span>**7.4.5 Immediate Time Synchronization**

transmission might be required.

c*[\(RS\\_TS\\_20039\)](#page-14-0)*

chronously.c*[\(RS\\_TS\\_20039\)](#page-14-0)*

Base, where a Master Port belongs to.

sponding Time Base has changed.c*[\(RS\\_TS\\_20039\)](#page-14-0)*

BusGetCurrentTime or StbM\_GetCurrentTime.

In addition to the cyclic [Timesync](#page-8-11) message transmission, an immediate message

Depending on configuration, the [FrTSyn](#page-7-1) module checks on each [FrTSyn\\_Main-](#page-42-6)[Function](#page-42-6) call the necessity for a [Timesync](#page-8-11) message transmission for each Time

<span id="page-26-2"></span>**[SWS\_FrTSyn\_00087]** dIf [FrTSynImmediateTimeSync](#page-59-4) is set to TRUE for a Time Base, [FrTSyn](#page-7-1) shall check on each [FrTSyn\\_MainFunction](#page-42-6) call by calling StbM\_- GetTimeBaseUpdateCounter, if the timeBaseUpdateCounter of the corre-

<span id="page-26-3"></span>**[SWS\_FrTSyn\_00088]** dIf [FrTSynImmediateTimeSync](#page-59-4) is set to TRUE and the time BaseUpdateCounter of a Time Base has changed and the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set, [FrTSyn](#page-7-1) shall trigger an immediate transmission of Time Synchronization messages for the corresponding Time Base.c*[\(RS\\_TS\\_20039\)](#page-14-0)*

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus, StbM\_-

<span id="page-26-4"></span>**[SWS\_FrTSyn\_00089]** dIf [FrTSynImmediateTimeSync](#page-59-4) is set to TRUE, cyclicMsgResumeCounter and [FrTSynCyclicMsgResumeTime](#page-58-2) shall be considered.

<span id="page-26-5"></span>**[SWS\_FrTSyn\_00090]** d[FrTSynCyclicMsgResumeTime](#page-58-2) represents the timeout value of a cyclicMsgResumeCounter that shall be started when either a SYNC or OFS message has been sent immediately, asynchronous to the cyclic [Timesync](#page-8-11) message transmission. cyclicMsgResumeCounter shall be decremented on each invocation of [FrTSyn\\_MainFunction](#page-42-6), if no [Timesync](#page-8-11) PDU is transmitted asyn-

<span id="page-26-6"></span>**[SWS\_FrTSyn\_00091]** dIf the cyclicMsgResumeCounter has reached a value equal or less than zero, [FrTSyn](#page-7-1) shall resume cyclic [Timesync](#page-8-11) message transmis-

<span id="page-26-7"></span>**[SWS\_FrTSyn\_00093]** dIf the cyclicMsgResumeCounter is started, [FrTSyn](#page-7-1) shall

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

27 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-26-1"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

sion by sending either a SYNC or OFS message.c*[\(RS\\_TS\\_20039\)](#page-14-0)*

stop cyclic [Timesync](#page-8-11) message transmission.c*[\(RS\\_TS\\_20039\)](#page-14-0)*

**Note:** The debounceCounter as described in [7.4.4](#page-25-1) shall always be considered.

FlexRay

<span id="page-27-1"></span>**[SWS\_FrTSyn\_00028]** dThe transmitter of a Synchronized Time Base (Time Master)

1. Retrieve current Synchronized Time Base's Time Tuple as [TSYNC;T0VLT] via

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

3. Calculate the (future) time value of the Time Base at the start of the next FlexRay cycle by T0 = TSYNC + (T1VLT - T0VLT) + (64 - currentCycle) \* CycleLength -

4. Calculate SyncTimeSec (second portion of T0) and SyncTimeNSec (nanosec-

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time in an atomic way, otherwise any delay

**Note:** If the calculation is done on an integer basis the rounding error of the term (CycleLength / MacroticksPerCycle) needs to be minimized. This can be done

• ((CycleLength \* currentMacroticks) / MacroticksPerCycle) on 64 bit

• ((((CycleLength \* 256) / MacroticksPerCycle) \* currentMacroticks) / 256) on 32 bit architectures (multiplication by 256 is acceptable for any possible

CycleLength and MacroticksPerCycle are retrieved via FrIf\_GetCycle-

<span id="page-27-2"></span>**[SWS\_FrTSyn\_00029]** dThe transmitter of an Offset Time Base (Time Master) shall

28 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

(CycleLength / MacroticksPerCycle) \* currentMacroticks

**Note:** Refer to figure [9.1](#page-44-2) for the Time Master sequence of actions.

between them will worsen the precision by the amount of the delay.

shall perform the following steps to distribute the Synchronized Time Base:

2. Protect the following two steps against interruptions:

<span id="page-27-0"></span>**7.4.6.1 Global Time Calculation**

StbM\_BusGetCurrentTime

rentVirtualLocalTime

Time

ond portion of T0)

in multiple ways, e.g., by calculating

FlexRay parameter configuration)

Length and FrIf\_GetMacroticksPerCycle.

perform the following steps to distribute the Offset Time Base:

2. Write second portion of the Offset Time to OfsTimeSec

3. Write nanosecond portion of the Offset Time to OfsTimeNSec

1. Retrieve current Offset Time via StbM\_GetOffset

architectures or

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

FlexRay

<span id="page-28-8"></span>**[SWS\_FrTSyn\_00020]** dThe [SGW](#page-7-12) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the [SGW](#page-7-12) value shall be SyncToGTM. Otherwise the

<span id="page-28-4"></span>**[SWS\_FrTSyn\_00030]** dA Sequence Counter ([SC](#page-7-9)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 on every transmission request of a SYNC or OFS message. It shall wrap around at 15 to 0 again.

<span id="page-28-5"></span>**[SWS\_FrTSyn\_00031]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-8-12) shall be used to calculate the [CRC](#page-7-4), if configured.

<span id="page-28-6"></span>**[SWS\_FrTSyn\_00035]** dThe DataID shall be calculated as DataID = Data IDList[SC], where DataIDList is given by configuration for each message type (refer to [FrTSynGlobalTimeSyncDataIDList](#page-53-1) and [FrTSynGlobalTimeOfs-](#page-55-1)

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-28-7"></span>**[SWS\_FrTSyn\_00036]** dThe [CRC](#page-7-4) shall be calculated over Time Synchronization message Byte 2 to Byte 15 and DataID, where Byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

<span id="page-28-9"></span>**[SWS\_FrTSyn\_00037]** dFor each transmission of a Time Synchronization message

29 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[SGW](#page-7-12) value shall be set to SyncToSubDomain.c*[\(RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-28-0"></span>**7.4.6.2 SGW Calculation**

<span id="page-28-2"></span>**7.4.6.4 CRC Calculation**

<span id="page-28-1"></span>**7.4.6.3 Sequence Counter Calculation**

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

of data elements of Time Synchronization messages.

c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

the [FrTSyn](#page-7-1) module shall assemble the message as follows:

<span id="page-28-3"></span>**7.4.6.5 Message Assembling**

• Calculate [SC](#page-7-9)

[DataIDList](#page-55-1)).c*[\(RS\\_TS\\_20041,](#page-15-0) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

FlexRay

• Copy currentCycle (refer to [\[SWS\\_FrTSyn\\_00028\]](#page-27-1)) to [FCNT](#page-7-11) (for SYNC mes-

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-29-4"></span>**[SWS\_FrTSyn\_00038]** dThe [FrTSyn](#page-7-1) shall only accept a SYNC message with Type equal to 0x20 and a correct CRC value if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_VALIDATED](#page-65-0).

<span id="page-29-7"></span>**[SWS\_FrTSyn\_00039]** dThe [FrTSyn](#page-7-1) shall only accept a SYNC message with Type equal to 0x10 if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_NOT\\_VALIDATED](#page-65-1).c

<span id="page-29-8"></span>**[SWS\_FrTSyn\_00040]** dThe [FrTSyn](#page-7-1) shall only accept a SYNC message with Type equal to 0x10 or 0x20 if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_IGNORED](#page-64-1).c

<span id="page-29-6"></span>**[SWS\_FrTSyn\_00081]** dThe [FrTSyn](#page-7-1) shall only accept a SYNC message with Type equal to 0x10 or a SYNC message with Type equal to 0x20 and a correct CRC value if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_OPTIONAL](#page-65-2).

<span id="page-29-3"></span>**[SWS\_FrTSyn\_00041]** dFor valid SYNC messages a new Time Tuple, consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated and forwarded to the StbM module via StbM\_BusSetGlobalTime.

<span id="page-29-5"></span>**[SWS\_FrTSyn\_00042]** dThe [FrTSyn](#page-7-1) shall only accept an OFS message with Type equal to 0x44 and a correct CRC value

30 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

• Copy all data to the appropriate position within the related message

segment of a communication network, being a consumer for this Time Base.

• Calculate [CRC](#page-7-4) (configuration dependent)

sage)

• Calculate [SGW](#page-7-12)

c*[\(RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-29-0"></span>**7.5 Acting as Time Slave**

<span id="page-29-1"></span>**7.5.1 SYNC message processing**

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043\)](#page-16-0)*

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043\)](#page-16-0)*

<span id="page-29-2"></span>**7.5.2 OFS message processing**

c*[\(RS\\_TS\\_20040,](#page-15-1) [RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043\)](#page-16-0)*

*[\(RS\\_TS\\_20043\)](#page-16-0)*

*[\(RS\\_TS\\_20043\)](#page-16-0)*

FlexRay

if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_VALIDATED](#page-65-0).

<span id="page-30-5"></span>**[SWS\_FrTSyn\_00043]** dThe [FrTSyn](#page-7-1) shall only accept an OFS message with Type equal to 0x34 if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_NOT\\_VALIDATED](#page-65-1).c

<span id="page-30-6"></span>**[SWS\_FrTSyn\_00044]** dThe [FrTSyn](#page-7-1) shall only accept an OFS message with Type equal to 0x34 or 0x44 if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_IGNORED](#page-64-1).

<span id="page-30-3"></span>**[SWS\_FrTSyn\_00082]** dThe [FrTSyn](#page-7-1) shall only accept an OFS message with Type equal to 0x34 or an OFS message with Type equal to 0x44 and a correct CRC value if [FrTSynRxCrcValidated](#page-64-0) is configured to [CRC\\_OPTIONAL](#page-65-2).

<span id="page-30-2"></span>**[SWS\_FrTSyn\_00045]** dFor valid OFS messages a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, shall be calculated (according [\[SWS\\_FrTSyn\\_00047\]](#page-31-5)) and forwarded to the StbM module via

This chapter describes the workflow how the items of a Time Synchronization message

<span id="page-30-4"></span>**[SWS\_FrTSyn\_00046]** dThe receiver of a Synchronized Time Base shall perform the

1. On SYNC message RX indication (or in the subsequent MainFunction call) store

(a) Get currentCycle and currentMacroticks via FrIf\_GetGlobal-

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

(a) T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

3. Calculate Time Tuple [T1; T1VLT] to update the Time Slave's local instance of the

31 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

StbM\_BusSetGlobalTime.c*[\(RS\\_TS\\_20040,](#page-15-1) [RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-30-0"></span>**7.5.3 Validation and Disassembling of Time Synchronization Messages**

will be validated (1st step) and how the message will be disassembled (2nd step).

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-30-1"></span>**7.5.3.1 Global Time Calculation**

Time

Time Base:

following steps to assemble the Synchronized Time Base:

2. Protect the following two steps against interruptions:

rentVirtualLocalTime

received time value T0 (SyncTimeSec, SyncTimeNSec)

MacrotickPerCycle) \* currentMacroticks)

*[\(RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20044\)](#page-17-0)*

FlexRay

(b) If currentCycle is greater or equal than the retrieved [FCNT](#page-7-11) value from the transmitter (Time Master), then the calculated value T1 shall be subtracted by 64 times the FlexRay cycle duration: T1 = T1 - (CycleLength \* 64)

**Note:** It is inevitable to retrieve currentCycle and currentMacroticks of the FlexRay time and T1VLT of the Virtual Local Time atomic, otherwise any delay between

**Note:** In order to minimize rounding errors for the term (CycleLength / Macrotick-PerCycle) in case of integer calculation refer to note below [\[SWS\\_FrTSyn\\_00028\]](#page-27-1).

<span id="page-31-5"></span>**[SWS\_FrTSyn\_00047]** dThe receiver of an Offset Time Base shall perform the follow-

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLo-

<span id="page-31-2"></span>**[SWS\_FrTSyn\_00094]** dIf the [SGW](#page-7-12) value (SYNC and OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Oth-

<span id="page-31-3"></span>**[SWS\_FrTSyn\_00048]** dThe Sequence Counter Jump Width between two consecutive SYNC or two consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to [FrTSynGlobalTimeSequenceCounterJump-](#page-64-2)[Width](#page-64-2). Otherwise a Time Slave shall discard the respective SYNC / OFS message.

If the [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-64-2) value is set to 0, the Time Slave shall not do Sequence Counter Jump Width checks.c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_-](#page-16-0)*

<span id="page-31-4"></span>**[SWS\_FrTSyn\_00049]** dUpon reception of a SYNC (or OFS) message a Time Slave shall check the Sequence Counter of the received message per Time Domain against the configured value of [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-64-2) (ac-

32 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Note:** Refer to figure [9.2](#page-45-1) for the Time Slave sequence of actions.

1. Get second portion of the Offset Time out of OfsTimeSec

erwise, it shall be set to FALSE.c*[\(RS\\_TS\\_20040,](#page-15-1) [RS\\_TS\\_20042\)](#page-15-2)*

cording to [\[SWS\\_FrTSyn\\_00048\]](#page-31-3)), unless it is the first message

2. Get nanosecond portion of the Offset Time out of OfsTimeNSec

them will worsen the precision by the amount of the delay.

ing steps to assemble the Offset Time:

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

calTime

<span id="page-31-0"></span>**7.5.3.2 SGW Calculation**

*[20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-31-1"></span>**7.5.3.3 Sequence Counter Validation**

c*[\(RS\\_TS\\_20044\)](#page-17-0)*

FlexRay

• after a Time Base update timeout has been detected (TIMEOUT bit set in Time

**Note:** There are scenarios where it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time Master) or after a message timeout to allow for Sequence Counter (re-)synchronization. In case of a timeout the error has been detected already by the timeout monitoring,

**Note:** According to [\[SWS\\_FrTSyn\\_00048\]](#page-31-3) the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck Se-

<span id="page-32-4"></span>**[SWS\_FrTSyn\_00102]** dWhile a Time Base Timeout is present (TIMEOUT bit is set in Time Base synchronization status timeBaseStatus), [FrTSyn](#page-7-1) shall discard SYNC (or OFS) messages until it has successfully validated (refer to [\[SWS\\_FrTSyn\\_00048\]](#page-31-3)) 'n' consecutive SYNC (or OFS) messages ('n' is given by the parameter [FrTSynGlob-](#page-63-0)

**Note:** [\[SWS\\_FrTSyn\\_00102\]](#page-32-4) improves robustness against a scenario with a buggy master implementation or injection of invalid master messages (sequence counter increments greater than [FrTSynGlobalTimeSequenceCounterJumpWidth](#page-64-2). In such a scenario any valid SYNC (or OFS) message would cause the Time Slave to leave the Timeout state (refer to [\[SWS\\_FrTSyn\\_00049\]](#page-31-4)) although the sequence counter is

<span id="page-32-1"></span>**[SWS\_FrTSyn\_00050]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-8-12) shall be used to validate the [CRC](#page-7-4), if configured.

<span id="page-32-2"></span>**[SWS\_FrTSyn\_00054]** dThe DataID shall be calculated as DataID = DataIDList [SC], where DataIDList is given by configuration for each message Type.

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-32-3"></span>**[SWS\_FrTSyn\_00055]** dThe [CRC](#page-7-4) shall be calculated over Time Synchronization message Byte 2 to Byte 15 and DataID, where Byte 2 is applied first, followed by the other bytes in ascending order, and DataID last.

33 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

there is no benefit in generating a subsequent error by the jump width check.

Base synchronization status timeBaseStatus).

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

quence Counter) during Time Base update timeout.

[alTimeSequenceCounterHysteresis](#page-63-0)).c*[\(RS\\_TS\\_20042\)](#page-15-2)*

not incremented correctly. An additional hysteresis avoids this.

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

of data elements of Time Synchronization messages.

• at Startup or

<span id="page-32-0"></span>**7.5.3.4 CRC Validation**

FlexRay

<span id="page-33-8"></span>**[SWS\_FrTSyn\_00056]** dFor each received Time Synchronization message the [FrT-](#page-7-1)

2. [SC](#page-7-9) value is within the accepted range (refer to [\[SWS\\_FrTSyn\\_00048\]](#page-31-3) and

5. SyncTimeNSec (SYNC message) or OfsTimeNSec (OFS message) matches

6. [CRC](#page-7-4) (including DataID) matches depending on the [FrTSynRxCrcValidated](#page-64-0)

<span id="page-33-7"></span>**[SWS\_FrTSyn\_00057]** dFor each received Time Synchronization message the [FrTSyn](#page-7-1) shall disassemble the message after successful validation

<span id="page-33-4"></span>**[SWS\_FrTSyn\_00092]** dOn an invocation of StbM\_BusSetGlobalTime the member pathDelay of the measureDataPtr structure shall be set to 0.c*[\(RS\\_TS\\_00034\)](#page-13-0)*

<span id="page-33-5"></span>**[SWS\_FrTSyn\_00096]** dThe [FrTSyn](#page-7-1) shall support Time Validation, if [FrTSyn-](#page-48-0)

34 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

• [FrTSynEnableTimeValidation](#page-50-0) for the Time Domain is enabled

[FrTSyn](#page-7-1) shall do time recording for Time Validation for that Time Domain.

1. Type matches depending on the [FrTSynRxCrcValidated](#page-64-0) parameter

[Syn](#page-7-1) shall validate the message as follows (all conditions must match):

3. D matches to the defined Time Domain range for each Type

the defined range of StbM\_TimeStampType.nanoseconds.

[\[SWS\\_FrTSyn\\_00056\]](#page-33-8).c*[\(RS\\_TS\\_20042,](#page-15-2) [RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

4. D matches to one of the configured Time Domains

<span id="page-33-0"></span>**7.5.3.5 Message Disassembling**

[\[SWS\\_FrTSyn\\_00049\]](#page-31-4))

c*[\(RS\\_TS\\_20043,](#page-16-0) [RS\\_TS\\_20044\)](#page-17-0)*

<span id="page-33-1"></span>**7.6 Time Recording**

<span id="page-33-3"></span>**7.6.2 Time Validation**

<span id="page-33-6"></span>**[SWS\_FrTSyn\_00097]** d

c*[\(RS\\_TS\\_00034\)](#page-13-0)*

If

<span id="page-33-2"></span>**7.6.1 Global Time Measurement Support**

[TimeValidationSupport](#page-48-0) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-13-0)*

• [FrTSynTimeValidationSupport](#page-48-0) is enabled and

parameter.

FlexRay

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-7-1) shall call StbM\_FrSetSlaveTimingData upon successful reception of a

StbM\_FrSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-8-9)), which is required by StbM\_FrSetSlaveTimingData.

<span id="page-34-1"></span>**[SWS\_FrTSyn\_00099]** dUpon invocation of StbM\_FrSetSlaveTimingData [FrT-](#page-7-1)

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks and [FCNT](#page-7-11) as read upon reception

• the Sync ingress timestamp T1VLT as retrieved in step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-30-4))

• T0 as received in the SYNC message (refer to step 1 in [\[SWS\\_FrTSyn\\_00046\]](#page-30-4)),

**Note:** MacrotickDuration is calculated as CycleLength / MacroticksPerCy-

**Note:** The [FrTSyn](#page-7-1) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the StbM StbM\_FrSetSlaveTimingData internally (refer to [SWS\_StbM\_00471] in [\[5\]](#page-8-9)).

35 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

received (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-50-1))

of the SYNC message (refer to step 2 in [\[SWS\\_FrTSyn\\_00046\]](#page-30-4)),

[\[SWS\\_FrTSyn\\_00096\]](#page-33-5) and [\[SWS\\_FrTSyn\\_00097\]](#page-33-6)) and

• [FrTSyn](#page-7-1) is configured as Time Slave for that Time Domain,

Refer to Figure [9.2](#page-45-1) for the overall sequence of API calls for a Time Slave.

• the Sequence Counter as received in the SYNC message,

• measureDataPtr→referenceLocalTimestamp and

• measureDataPtr→referenceGlobalTimestamp

• CycleLength and MacrotickDuration

by the parameter measureDataPtr.

shall be passed as 0.c*[\(RS\\_TS\\_00034\)](#page-13-0)*

<span id="page-34-2"></span>**[SWS\_FrTSyn\_00100]** d

<span id="page-34-0"></span>**[SWS\_FrTSyn\_00098]** d

SYNC message.

*[\(RS\\_TS\\_00034\)](#page-13-0)*

Struct members

cle

If

[Syn](#page-7-1) shall pass following values

If

FlexRay

• time recording for Time Validation is enabled for a Time Domain (refer to

[FrTSyn](#page-7-1) shall call StbM\_FrSetMasterTimingData upon successful transmission of

<span id="page-35-2"></span>**[SWS\_FrTSyn\_00101]** dUpon invocation of StbM\_FrSetMasterTimingData [FrT-](#page-7-1)

• the segment id of the physical channel on which the SYNC message has been

• currentCycle and currentMacroticks read upon construction of the Sync

**Note:** Refer to Figure [9.1](#page-44-2) for the overall sequence of API calls for a Time Master.

sent (refer to parameter [FrTSynGlobalTimeNetworkSegmentId](#page-50-1))

• the reference timestamp T1VLT (refer to step 2 In [\[SWS\\_FrTSyn\\_00028\]](#page-27-1)),

• T0 as sent in the SYNC message (refer to step 3 In [\[SWS\\_FrTSyn\\_00028\]](#page-27-1)),

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-8-7) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value* API service called with wrong PDU or SDU. FRTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state FRTSYN\_E\_UNINIT 0x20 A pointer is invalid FRTSYN\_E\_NULL\_POINTER 0x21

<span id="page-35-5"></span><span id="page-35-4"></span>5

36 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

[\[SWS\\_FrTSyn\\_00096\]](#page-33-5) and [\[SWS\\_FrTSyn\\_00097\]](#page-33-6)) and

• the Sequence Counter as sent in the SYNC message

message (refer to step 2 in [\[SWS\\_FrTSyn\\_00028\]](#page-27-1)),

• cycleLength and macrotickDuration

by the parameter measureDataPtr.c*[\(RS\\_TS\\_00034\)](#page-13-0)*

a SYNC message.c*[\(RS\\_TS\\_00034\)](#page-13-0)*

[Syn](#page-7-1) shall pass the following data

<span id="page-35-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-35-1"></span>**7.7.1 Development Errors**

<span id="page-35-3"></span>**[SWS\_FrTSyn\_00059]** d

BSW modules.

• [FrTSyn](#page-7-1) is configured as Time Master for that Time Domain,

FlexRay

4 *Type of error Related error code Error value* FrTSyn initialization failed FRTSYN\_E\_INIT\_FAILED 0x22 API called with invalid parameter FRTSYN\_E\_PARAM 0x23 Invalid Controller index FRTSYN\_E\_INV\_CTRL\_IDX 0x24

c*[\(SRS\\_BSW\\_00385\)](#page-19-7)*

<span id="page-36-0"></span>**7.7.2 Runtime Errors**

<span id="page-36-1"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-36-2"></span>**7.7.4 Production Errors**

There are no production errors.

<span id="page-36-4"></span>**8 API specification**

<span id="page-36-6"></span>**8.1.1 Imported types**

<span id="page-36-7"></span>**[SWS\_FrTSyn\_00060]** d

<span id="page-36-5"></span>**8.1 API**

<span id="page-36-3"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

In this section all types included from the following modules are listed:

ComStack\_Types.h PduInfoType

5

37 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h PduIdType

<span id="page-36-9"></span><span id="page-36-8"></span>FlexRay

4

Rte\_StbM\_Type.h StbM\_FrTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_FrTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

StbM.h StbM\_VirtualLocalTimeType

Std\_Types.h Std\_VersionInfoType

*Description* This is the base type for the configuration of the Time Synchronization over FlexRay.

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

38 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

ComStack\_Types.h PduLengthType

*Module Header File Imported Type*

FrIf FrIf.h FrIf\_StateType

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

*Comment* –

Synchronization over FlexRay.

<span id="page-37-2"></span>**8.1.2.2 FrTSyn\_TransmissionModeType**

StbM

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

<span id="page-37-0"></span>**8.1.2 Type definitions**

<span id="page-37-3"></span>**[SWS\_FrTSyn\_00061]** d

*Kind* Structure

*Available via* FrTSyn.h

<span id="page-37-4"></span>**[SWS\_FrTSyn\_00062]** d

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

*Elements*

<span id="page-37-1"></span>**8.1.2.1 FrTSyn\_ConfigType**

*Name* FrTSyn\_ConfigType

FlexRay

*Name* FrTSyn\_TransmissionModeType

*Range* FRTSYN\_TX\_OFF – Transmission Disabled

<span id="page-38-5"></span>const FrTSyn\_ConfigType**\*** configPtr

*Parameters (in)* configPtr Pointer to selected configuration structure

Std\_VersionInfoType**\*** versioninfo

<span id="page-38-6"></span>5

39 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*Description* This function initializes the Time Synchronization over FlexRay.

*Description* Handles the enabling and disabling of the transmission mode

<span id="page-38-8"></span><span id="page-38-7"></span>FRTSYN\_TX\_ON – Transmission Enabled

*Kind* Enumeration

*Available via* FrTSyn.h

<span id="page-38-0"></span>**8.1.3 Function definitions**

<span id="page-38-1"></span>**8.1.3.1 FrTSyn\_Init**

<span id="page-38-3"></span>**[SWS\_FrTSyn\_00063]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

See section [7.2.1](#page-19-3) for details.

<span id="page-38-4"></span>**[SWS\_FrTSyn\_00064]** d

*Service ID [hex]* 0x02

<span id="page-38-2"></span>**8.1.3.2 FrTSyn\_GetVersionInfo**

*Service Name* FrTSyn\_GetVersionInfo

*Syntax* void FrTSyn\_GetVersionInfo **(**

**)**

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

*Service Name* FrTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrTSyn\_Init **(**

**)**

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

FlexRay

4

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-39-2"></span>**[SWS\_FrTSyn\_00065]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

*Available via* FrTSyn.h

*Description* Returns the version information of this module.

<span id="page-39-0"></span>**8.1.3.3 FrTSyn\_SetTransmissionMode**

*Service Name* FrTSyn\_SetTransmissionMode

**)**

*Syntax* void FrTSyn\_SetTransmissionMode **(** uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the FlexRay channel

*Description* This API is used to turn on and off the TX capabilities of the FrTSyn.

to TRUE) and if function call has failed because of the following reasons:

• Invalid CtrlIdx [\(FRTSYN\\_E\\_INV\\_CTRL\\_IDX\)](#page-36-8)

• Invalid Mode [\(FRTSYN\\_E\\_PARAM\)](#page-36-9)

c*[\(SRS\\_BSW\\_00323,](#page-19-6) [SRS\\_BSW\\_00337\)](#page-19-8)*

<span id="page-39-1"></span>FrTSyn\_TransmissionModeType Mode

<span id="page-39-4"></span>Mode FRTSYN\_TX\_OFF FRTSYN\_TX\_ON

<span id="page-39-3"></span>**[SWS\_FrTSyn\_00095]** dThe function [FrTSyn\\_SetTransmissionMode](#page-39-1) shall inform the [Det](#page-7-8), if development error detection is enabled ([FrTSynDevErrorDetect](#page-47-1) is set

40 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FlexRay

<span id="page-40-0"></span>**8.1.4 Call-back notifications**

<span id="page-40-1"></span>**8.1.4.1 FrTSyn\_RxIndication**

*Service Name* FrTSyn\_RxIndication

*Syntax* void FrTSyn\_RxIndication **(**

**)**

<span id="page-40-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType**\*** PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

TRUE) and if function call has failed because of the following reasons:

• Invalid [RxPduId](#page-40-5) [\(FRTSYN\\_E\\_INVALID\\_PDUID\)](#page-35-4)

**Note:** The callback function [FrTSyn\\_RxIndication](#page-40-4) called by the [FrIf](#page-7-6) module and implemented by the [FrTSyn](#page-7-1) module. It is called in case of a receive indication event

<span id="page-40-3"></span>**[SWS\_FrTSyn\_00067]** dThe callback function [FrTSyn\\_RxIndication](#page-40-4) shall inform the [Det](#page-7-8), if development error detection is enabled [FrTSynDevErrorDetect](#page-47-1) is set to

• [PduInfoPtr](#page-40-6) or SduDataPtr equals NULL\_PTR [\(FRTSYN\\_E\\_NULL\\_](#page-35-5)

41 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-40-6"></span><span id="page-40-5"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-40-2"></span>**[SWS\_FrTSyn\_00066]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTSyn.h

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

of the [FR](#page-7-10) Driver.

[POINTER\)](#page-35-5)

c*[\(SRS\\_BSW\\_00323,](#page-19-6) [SRS\\_BSW\\_00337\)](#page-19-8)*

• The [FrTSyn](#page-7-1) module is initialized correctly.

Caveats of [FrTSyn\\_RxIndication](#page-40-4)

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

FlexRay

<span id="page-41-6"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-41-0"></span>**8.1.4.2 FrTSyn\_TriggerTransmit**

*Service Name* FrTSyn\_TriggerTransmit

<span id="page-41-5"></span><span id="page-41-4"></span>**)**

*Syntax* Std\_ReturnType FrTSyn\_TriggerTransmit **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**Note:** The function [FrTSyn\\_TriggerTransmit](#page-41-4) might be called by the [FrT-](#page-7-1)

<span id="page-41-3"></span>**[SWS\_FrTSyn\_00070]** dThe callback function [FrTSyn\\_TriggerTransmit](#page-41-4) shall inform the [Det](#page-7-8), if development error detection is enabled [FrTSynDevErrorDetect](#page-47-1) is

• [PduInfoPtr](#page-41-6) or SduDataPtr equals NULL\_PTR [\(FRTSYN\\_E\\_NULL\\_](#page-35-5)

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

42 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

set to TRUE) and if function call has failed because of the following reasons:

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-41-2"></span>**[SWS\_FrTSyn\_00069]** d

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrTSyn.h

[Syn](#page-7-1) module's environment in an interrupt context.

c*[\(SRS\\_BSW\\_00323,](#page-19-6) [SRS\\_BSW\\_00337\)](#page-19-8)*

• Invalid [TxPduId](#page-41-5) [\(FRTSYN\\_E\\_INVALID\\_PDUID\)](#page-35-4)

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

[POINTER\)](#page-35-5)

reentrant.

<span id="page-41-1"></span>**8.1.5 Scheduled functions**

*Sync/Async* Synchronous

FlexRay

configuration parameter "GdCycle" in nanoseconds for the FlexRay controller with index FrIf\_CtrlIdx.

Important Note: FrIf\_GetGlobalTime may be called

GlobalTime().

Time Base.

within an exclusive area.

<span id="page-42-0"></span>**8.1.5.1 FrTSyn\_MainFunction**

<span id="page-42-6"></span>*Service Name* FrTSyn\_MainFunction

*Syntax* void FrTSyn\_MainFunction **(** void **)**

*Description* Main function for cyclic call / resp. Timesync message transmission

In this section, all interfaces required by other modules are listed.

*API Function Header File Description*

FrIf\_GetState FrIf.h Get current FrIf state.

<span id="page-42-4"></span>**[SWS\_FrTSyn\_00072]** dThe frequency of invocations of [FrTSyn\\_MainFunction](#page-42-6) is determined by the configuration parameter [FrTSynMainFunctionPeriod](#page-47-2).

This section defines all interfaces that are required to fulfill a mandatory functionality of

FrIf\_GetCycleLength FrIf.h This API returns the configured time of the

FrIf\_GetGlobalTime FrIf.h Wraps the FlexRay Driver API function Fr\_Get

FrIf\_GetMacrotickDuration FrIf.h Retrieves the Duration of a Macrotick in ns FrIf\_GetMacroticksPerCycle FrIf.h Retrieves the amount of Macroticks per Cycle

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

43 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-42-3"></span>**[SWS\_FrTSyn\_00071]** d

*Service ID [hex]* 0x04

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

the module.

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

*Available via* FrTSyn\_SchM.h

<span id="page-42-1"></span>**8.1.6 Expected Interfaces**

<span id="page-42-2"></span>**8.1.6.1 Mandatory Interfaces**

<span id="page-42-5"></span>**[SWS\_FrTSyn\_00074]** d

FlexRay

Polynomial 0x2F on Crc\_Length

new Global Time tuple (i.e., Rx Time Tuple) to the

Data of the Time Base.

Time Master to the StbM. **Tags:** atp.Status=draft

specific details to the StbM. **Tags:** atp.Status=draft

return of the function call).

Offset Time and User Data.

Global Time Base) in standard format.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

StbM.

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

StbM\_BusGetCurrentTime StbM.h Returns the current Time Tuple, status and User

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward a

StbM\_FrSetMasterTimingData (draft) StbM\_FrTSyn.h Provides Flexray Timesyn module specific data for a

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

44 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

StbM\_FrSetSlaveTimingData (draft) StbM\_FrTSyn.h Allows the FrTSyn Module to forward Flexray

Det\_ReportError Det.h Service to report development errors. FrIf\_Transmit FrIf.h Requests transmission of a PDU.

*API Function Header File Description*

<span id="page-43-0"></span>**8.1.6.2 Optional Interfaces**

<span id="page-43-1"></span>**[SWS\_FrTSyn\_00075]** d

the module.

c*[\(RS\\_TS\\_20043\)](#page-16-0)*

FlexRay

<span id="page-44-0"></span>**9 Sequence diagrams**

Std\_ReturnType FrIf\_GetState:: FrIf\_GetState(uint8, FrIf\_StateType\*\*)

«module» FrIf

> -- -

 - -

-

FrIf\_Transmit(SYNC)

PduInfoType\*)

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

T1vlt = \*localTimePtr

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

Tsync = \*globalTimePtr, T0vlt = \*localTimePtr

\* currentMacroticks)

Std\_ReturnType StbM\_BusGetCurrentTime (StbM\_SynchronizedTimeBaseType ,

[\*FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

\*,StbM\_UserDataType\* )

FrTSyn\_MainFunction()

StbM\_TimeStampType\*,StbM\_VirtualLocalTimeType

T0 = Tsync + (T1vlt - T0vlt) + (64 - currentCycle) \* CycleLength - ((CycleLength / MacroticksPerCycle)

SyncTimeSec = second portion of T0; SyncTimeNSec = nanosecond portion of T0

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

measurementData= {sequenceCounter, T0vlt,

StbM\_FrSetMasterTimingData (timeBaseId, &measurementData)

FrTSyn\_MainFunction()

T0, TSync}

!"# 

<span id="page-44-1"></span>**9.1 FlexRay Time Synchronization (Time Master)**

opt

[Time Validation enabled]

<span id="page-44-2"></span>**Figure 9.1: FlexRay Time Synchronization (Time Master)**

45 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

«module» FrTSyn

FlexRay

«module» StbM

<span id="page-45-0"></span>**9.2 FlexRay Time Synchronization (Time Slave)**

FrTSyn\_RxIndication(SYNC)

opt

<span id="page-45-1"></span>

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

T1vlt =\*localTimePtr

\*localTimePtr = T1vlt; \*timeStampPtr = T1

T1 = T1 – (CycleLength \* 64) [currentCycle >= FCNT]:

StbM\_FrSetSlaveTimingData (timeBaseId, &measurementData)

FrTSyn\_MainFunction()

currentCycle = \*FrIf\_CyclePtr; currentMacroticks = \*FrIf\_MacroTickPtr

T0

StbM\_GetCurrentVirtualLocalTime (StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\* )

MacroticksPerCycle) \* currentMacroticks)

[FrIf\_StatePtr == FRIF\_STATE\_ONLINE]:

StbM\_BusSetGlobalTime(StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const StbM\_UserDataType\*, const StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\* )

T1 = T0 + (CycleLength \* currentCycle) + ((CycleLength /

measurementData={sequenceCounter, T1vlt, T0, currentCycle, CurrentMacroticks, FCNT, cycleLength, macrotickDuration,0,0}

&'

[Time Validation enabled]

**Figure 9.2: FlexRay Time Synchronization (Time Slave)**

46 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

«module» FrTSyn

«module» FrIf

FlexRay

AUTOSAR CP R21-11

«module» StbM

<span id="page-46-0"></span>**10 Configuration specification**

chronization over FlexRay.

BSW General [\[3\]](#page-8-7).

<span id="page-46-3"></span>**10.2.1 Variants**

<span id="page-46-4"></span>**10.2.2 FrTSyn**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

[7](#page-19-0) and [8.](#page-36-4)

<span id="page-46-1"></span>**10.1 How to read this chapter**

<span id="page-46-2"></span>**10.2 Containers and configuration parameters**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section [10.1](#page-46-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section [10.2](#page-46-2) specifies the structure (containers) and the parameters of the Time Syn-

Section [10.3](#page-69-0) specifies published information of the Time Synchronization over FlexRay.

For details, refer to the chapter 10.1 "Introduction to configuration specification" in SWS

The following sections summarize all configuration parameters of the Time Synchronization over FlexRay. The detailed meaning of the parameters is described in chapters

<span id="page-46-5"></span>**[SWS\_FrTSyn\_00077]** dThe Time Synchronization over FlexRay shall support the

The module supports different post-build variants (previously known as post-build se-

**Module Description** This represents the specific configuration variant for the TSyn on

47 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

VARIANT-PRE-COMPILE

configuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20046\)](#page-17-2)*

lectable configuration sets), but not post-build loadable configuration.

**Module SWS Item** ECUC\_FrTSyn\_00001

<span id="page-46-6"></span>Flexray.

true

**Container Name Multiplicity Scope / Dependency**

**Module Name** FrTSyn

intend to leave section [10.1](#page-46-1) in the specification to guarantee comprehension.

FlexRay

Flexray-specific Synchronized Time-base Manager

on Flexray. The FrTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

If the FrTSyn exists it is assumed that at least one

**Container Name Multiplicity Scope / Dependency**

<span id="page-47-0"></span>**10.2.3 FrTSynGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-47-3)

**Type** EcucFloatParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

**Range** ]0 .. INF[

**SWS Item** [ECUC\_FrTSyn\_00003]

**Container Name** FrTSynGeneral

**Parent Container** [FrTSynGeneral](#page-47-3)

**Type** EcucBooleanParamDef

false

**Parent Container** [FrTSyn](#page-46-6)

[FrTSynGeneral](#page-47-3) 1 This container holds the general parameters of the

**Description** This container holds the general parameters of the Flexray-specific Synchronized Time-base Manager

**Description** Switches the development error detection and notification on or off.

<span id="page-47-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Description** Schedule period of the main function FrTSyn\_MainFunction. Unit: [s].

48 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-47-2"></span>**Link time** – **Post-build time** –

**Name** FrTSynMainFunctionPeriod [ECUC\_FrTSyn\_00016]

**Name** FrTSynDevErrorDetect [ECUC\_FrTSyn\_00002]

[FrTSynGlobalTimeDomain](#page-49-1) 1..\* This represents the existence of a global time domain

<span id="page-47-3"></span>global time domain exists.

FlexRay

**Pre-compile time** X All Variants

<span id="page-48-0"></span>• true: Time Validation is enabled. • false:Time Validation is disabled.

**Pre-compile time** X All Variants

False: version information API deactivated.

**Pre-compile time** X All Variants

49 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

(FrTSyn\_GetVersionInfo). True: version information API activated

**Link time** – **Post-build time** –

**Name** FrTSynVersionInfoApi [ECUC\_FrTSyn\_00019]

**Description** Activate/Deactivate the version information API

**Link time** – **Post-build time** –

**Name** FrTSynTimeValidationSupport [ECUC\_FrTSyn\_00040]

**Description** Switches support for Time Validation on or off.

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-47-3)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGeneral](#page-47-3)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Class**

FlexRay

FrTSynDevErrorDetect: EcucBooleanParamDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+parameter

+parameter

FrTSynMainFunctionPeriod: EcucFloatParamDef

FrTSynVersionInfoApi: EcucBooleanParamDef

FrTSynTimeValidationSupport: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

FrTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

If the FrTSyn exists it is assumed that at least one global time domain

+parameter

<span id="page-49-1"></span>**Figure 10.1: FrTSynGeneral**

**Description** This represents the existence of a global time domain on Flexray. The

50 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

+parameter

min = 0

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-49-0"></span>**10.2.4 FrTSynGlobalTimeDomain**

**Parent Container** [FrTSyn](#page-46-6)

**Configuration Parameters**

**SWS Item** [ECUC\_FrTSyn\_00004] **Container Name** FrTSynGlobalTimeDomain

exists.

FlexRay

**Name** FrTSynEnableTimeValidation [ECUC\_FrTSyn\_00041]

**Description** Enables/disables time recording for Time Validation for a specific Time

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeNetworkSegmentId [ECUC\_FrTSyn\_00042]

**Description** This represents the numerical identifier of the network on system level

**Pre-compile time** X All Variants

51 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

<span id="page-50-1"></span>scope where this Global Time has been communicated on.

dependency: Only valid if FrTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the

**Link time** – **Post-build time** –

referenced Time Base in the StbM.

**Name** FrTSynGlobalTimeDomainId [ECUC\_FrTSyn\_00005]

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

**Type** EcucBooleanParamDef

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1) **Description** The global time domain ID.

false

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

**Type** EcucIntegerParamDef

false

true

**Type** EcucIntegerParamDef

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

<span id="page-50-0"></span>Domain.

false

FlexRay

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeSecureTmacLength [ECUC\_FrTSyn\_00034]

**Description** Represents the number of bytes for the used Truncated Message

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** FrTSynUseExtendedMsgFormat [ECUC\_FrTSyn\_00035]

configuration)

Authentication Code (TMAC). If 0, no message authentication will be

• true: use at least 32 byte for Timesync messages (depending on

• false: use always 16 byte for Timesync messages

**Pre-compile time** X All Variants

52 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Description**

**Range** 0 .. 16 **Default Value** 0

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

**Type** EcucIntegerParamDef

used.

**Tags:**

false

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

**Tags:**

false

**Type** EcucBooleanParamDef

atp.Status=draft

atp.Status=draft

**Class**

FlexRay

**Name** FrTSynSynchronizedTimeBaseRef [ECUC\_FrTSyn\_00018]

**Description** Mandatory reference to the required synchronized time-base.

**Pre-compile time** X All Variants

configured ECU.

[FrTSynGlobalTimeSlave](#page-62-1) 0..1 This represents the time slave for the enclosing global time domain.

53 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

0..1 Configuration of the global time master. Each global

0..1 The DataIDList for OFS messages ensures the

and message authentication process.

0..1 The DataIDList for SYNC messages ensures the

and message authentication process.

time domain is required to have exactly one global time master. This master may or may not exist on the

identification of data elements due to CRC calculation

identification of data elements due to CRC calculation

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Link time** – **Post-build time** –

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[FrTSynGlobalTimeOfs](#page-55-1)

[FrTSynGlobalTimeSync](#page-53-1)

[FrTSynGlobalTime](#page-58-0)

**Value**

**Class**

[Master](#page-58-0)

[DataIDList](#page-55-1)

[DataIDList](#page-53-1)

FlexRay

FrTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

FrTSynGlobalTimeDomainId: EcucIntegerParamDef

EcucParamConfContainerDef

FrTSynGlobalTimeSlave: EcucParamConfContainerDef

FrTSynUseExtendedMsgFormat: EcucBooleanParamDef

FrTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

**Figure 10.2: FrTSynGlobalTimeDomain**

**Description** The DataIDList for SYNC messages ensures the identification of data

54 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-53-1"></span>elements due to CRC calculation and message authentication process.

lowerMultiplicity = 0

lowerMultiplicity = 0

defaultValue = false

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeOfsDataIDList: upperMultiplicity = 1

upperMultiplicity = 1 FrTSynGlobalTimeMaster:

+subContainer

+destination

+subContainer

upperMultiplicity = 1 FrTSynGlobalTimeSecureTmacLength:

+parameter

+parameter

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

<span id="page-53-0"></span>**10.2.5 FrTSynGlobalTimeSyncDataIDList**

**SWS Item** [ECUC\_FrTSyn\_00023]

**Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

**Container Name** FrTSynGlobalTimeSyncDataIDList

+parameter

+reference

+parameter

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

FlexRay

AUTOSAR CP R21-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

EcucParamConfContainerDef

EcucIntegerParamDef

FrTSynEnableTimeValidation: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

16 Element of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication process.

> FrTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

> FrTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.3: FrTSynGlobalTimeSyncDataIDList**

55 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[FrTSynGlobalTimeSync](#page-55-2) [DataIDListElement](#page-55-2)

**Configuration Parameters**

true

**Container Name Multiplicity Scope / Dependency**

FrTSyn: EcucModuleDef

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

<span id="page-54-0"></span>**10.2.6 FrTSynGlobalTimeSyncDataIDListElement**

FrTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Multiplicity**

**Multiplicity**

FlexRay

<span id="page-55-2"></span>identification of data elements due to CRC calculation and message

of data elements due to CRC calculation and message authentication

of data elements due to CRC calculation and message authentication

**SWS Item** [ECUC\_FrTSyn\_00025]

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

<span id="page-55-0"></span>**10.2.7 FrTSynGlobalTimeOfsDataIDList**

**SWS Item** [ECUC\_FrTSyn\_00024]

**Container Name** FrTSynGlobalTimeSyncDataIDListElement

**Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-55-2)

**Parent Container** [FrTSynGlobalTimeSyncDataIDListElement](#page-55-2)

process.

true

**Type** EcucIntegerParamDef

process.

true

**Type** EcucIntegerParamDef

**Description** Element of the DataIDList for SYNC messages ensures the

**Name** FrTSynGlobalTimeSyncDataIDListIndex [ECUC\_FrTSyn\_00026]

**Description** Index of the DataIDList for SYNC messages ensures the identification

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeSyncDataIDListValue [ECUC\_FrTSyn\_00027]

**Description** Value of the DataIDList for SYNC messages ensures the identification

**Pre-compile time** X All Variants

56 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-55-1"></span>**Link time** – **Post-build time** –

authentication process.

**Parent Container** [FrTSynGlobalTimeSyncDataIDList](#page-53-1)

FlexRay

**Container Name** FrTSynGlobalTimeOfsDataIDList **Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

true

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

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[FrTSynGlobalTimeOfs](#page-57-2) [DataIDListElement](#page-57-2)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Description** The DataIDList for OFS messages ensures the identification of data

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

elements due to CRC calculation and message authentication process.

16 Element of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation and message authentication process.

> FrTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

FrTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.4: FrTSynGlobalTimeOfsDataIDList**

57 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

+parameter

FlexRay

<span id="page-57-0"></span>**10.2.8 FrTSynGlobalTimeOfsDataIDListElement**

**Parent Container** [FrTSynGlobalTimeOfsDataIDList](#page-55-1)

process.

**Parent Container** [FrTSynGlobalTimeOfsDataIDListElement](#page-57-2)

process.

true

**Parent Container** [FrTSynGlobalTimeOfsDataIDListElement](#page-57-2)

process.

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Container Name** FrTSynGlobalTimeOfsDataIDListElement

**Description** Element of the DataIDList for OFS messages ensures the identification

**Description** Index of the DataIDList for OFS messages ensures the identification of

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeOfsDataIDListValue [ECUC\_FrTSyn\_00030]

**Description** Value of the DataIDList for OFS messages ensures the identification of

**Pre-compile time** X All Variants

58 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeOfsDataIDListIndex [ECUC\_FrTSyn\_00029]

<span id="page-57-2"></span>of data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

**SWS Item** [ECUC\_FrTSyn\_00028]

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

<span id="page-57-1"></span>**10.2.9 FrTSynGlobalTimeMaster**

FlexRay

**SWS Item** [ECUC\_FrTSyn\_00006] **Container Name** FrTSynGlobalTimeMaster **Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

true

**Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

**Type** EcucFloatParamDef

seconds

true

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

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

**Type** EcucFloatParamDef

true

Unit: seconds

**Multiplicity**

**Multiplicity**

**Description** Configuration of the global time master. Each global time domain is

may not exist on the configured ECU.

**Link time** – **Post-build time** –

**Name** FrTSynCyclicMsgResumeTime [ECUC\_FrTSyn\_00032]

**Description** Defines the time where the 1st regular cycle time based message

**Pre-compile time** X All Variants

**Description** This represents the configuration of a TX debounce time for SYNC and

**Pre-compile time** X All Variants

59 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeDebounceTime [ECUC\_FrTSyn\_00033]

**Pre-compile time** X All Variants

<span id="page-58-0"></span>required to have exactly one global time master. This master may or

<span id="page-58-2"></span>transmission takes place, after an immediate transmission before. Unit:

<span id="page-58-1"></span>OFS messages compared to a message before with the same PDU.

FlexRay

<span id="page-59-1"></span>CRC is not supported.

<span id="page-59-0"></span>CRC is supported.

<span id="page-59-3"></span><span id="page-59-2"></span>CRC\_SUPPORTED This represents a configuration where

**Name** FrTSynGlobalTimeTxCrcSecured [ECUC\_FrTSyn\_00013]

**Description** This represents the configuration of whether or not CRC is supported.

**Range** CRC\_NOT\_SUPPORTED This represents a configuration where

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeTxPeriod [ECUC\_FrTSyn\_00014]

**Description** This represents the TX period. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

60 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

<span id="page-59-4"></span>StbM\_GetTimeBaseUpdateCounter() within FrTSyn\_MainFunction().

**Link time** – **Post-build time** –

**Name** FrTSynImmediateTimeSync [ECUC\_FrTSyn\_00031]

**Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

**Type** EcucEnumerationParamDef

true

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

**Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

**Type** EcucBooleanParamDef

**Description** Enables/Disables the cyclic polling of

true

**Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

true

**Type** EcucFloatParamDef

**Value**

**Class**

FlexRay

**Name** FrTSynTxTmacCalculated [ECUC\_FrTSyn\_00036]

supported.

atp.Status=draft

**Tags:**

**Type** EcucEnumerationParamDef

D

true

**Container Name Multiplicity Scope / Dependency**

**Description** This parameter controls whether or not TMAC calculation shall be

**Range** TMAC\_CALCULATED The Timesync module shall calculate

**Pre-compile time** X All Variants

TMAC\_NOT\_CALCULATE

**Link time** – **Post-build time** –

the TMAC.

1 This container carries all properties required to

given global time domain.

61 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

The Timesync module shall not

calculate any TMAC.

configure the PDU sent by the global time master for the

**Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[FrTSynGlobalTime](#page-62-2)

[MasterPdu](#page-62-2)

**Scope / Dependency** scope: local

**Value**

**Class**

FlexRay

FrTSynGlobalTimeTxPeriod: EcucFloatParamDef

FrTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynImmediateTimeSync: EcucBooleanParamDef

FrTSynCyclicMsgResumeTime: EcucFloatParamDef

FrTSynGlobalTimeDebounceTime: EcucFloatParamDef

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

> FrTSynTxTmacCalculated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.5: FrTSynGlobalTimeMaster**

62 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

min = 0.0

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

<span id="page-61-0"></span>**10.2.10 FrTSynGlobalTimeMasterPdu**

min = 0.0 max = INF

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FlexRay

AUTOSAR CP R21-11

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

> TMAC\_CALCULATED: EcucEnumerationLiteralDef

TMAC\_NOT\_CALCULATED: EcucEnumerationLiteralDef

+literal

+literal

CRC\_SUPPORTED: EcucEnumerationLiteralDef

+literal

+literal

**SWS Item** [ECUC\_FrTSyn\_00008] **Container Name** FrTSynGlobalTimeMasterPdu **Parent Container** [FrTSynGlobalTimeMaster](#page-58-0)

**Parent Container** [FrTSynGlobalTimeMasterPdu](#page-62-2)

false

**Parent Container** [FrTSynGlobalTimeMasterPdu](#page-62-2)

true

information.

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

<span id="page-62-0"></span>**10.2.11 FrTSynGlobalTimeSlave**

**SWS Item** [ECUC\_FrTSyn\_00010] **Container Name** FrTSynGlobalTimeSlave **Parent Container** [FrTSynGlobalTimeDomain](#page-49-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Description** This container carries all properties required to configure the PDU sent

**Description** This represents the handle ID of the PDU that contains the global time

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Name** FrTSynGlobalTimeMasterHandleId [ECUC\_FrTSyn\_00007]

**Link time** – **Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global

**Pre-compile time** X All Variants

63 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-62-1"></span>**Link time** – **Post-build time** –

time information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to

**Name** FrTSynGlobalTimePduRef [ECUC\_FrTSyn\_00020]

receive the Pdu.

<span id="page-62-2"></span>by the global time master for the given global time domain.

FlexRay

**Description** This represents the time slave for the enclosing global time domain.

**Description** This parameter represents the configuration of a minimum message

**Pre-compile time** X All Variants

**Description** FrTSynGlobalTimeSequenceCounterHysteresis specifies the number

**Pre-compile time** X All Variants

64 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

of consecutive valid SYNC (or OFS) messages that are required by the Time Slave while being in Timeout state until a Time Tuple is forwarded

<span id="page-63-0"></span>**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeSequenceCounterHysteresis [ECUC\_FrTSyn\_00043]

to the StbM.

gap time for received SYNC and OFS messages compared to a message before with the same PDU. If PDUs are received more often

in between than this parameter allows, they shall be ignored.

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeMinMsgGap [ECUC\_FrTSyn\_00038]

Unit: seconds

atp.Status=draft

**Tags:**

true

**Pre-compile time** X All Variants

true

**Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

**Type** EcucFloatParamDef

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** 0

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15 **Default Value** 0

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

**Type** EcucIntegerParamDef

true

**Multiplicity**

**Multiplicity**

FlexRay

**Name** FrTSynGlobalTimeSequenceCounterJumpWidth [ECUC\_FrTSyn\_00022]

messages.

true

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter controls whether or not CRC validation shall be

**Range** CRC\_IGNORED The Timesync module accepts Time

65 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

<span id="page-64-0"></span>Synchronization messages, which are

CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

**Name** FrTSynRxCrcValidated [ECUC\_FrTSyn\_00017]

<span id="page-64-1"></span>supported.

**Link time** – **Post-build time** –

**Name** FrTSynGlobalTimeTmacTimeout [ECUC\_FrTSyn\_00039]

of the Sequence Counter between two SYNC resp. two OFS

**Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15 **Default Value** 0

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value** 0

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

**Type** EcucEnumerationParamDef

**Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

**Type** EcucFloatParamDef

**Description** Rx timeout for the TMAC message.

**Tags:**

true

Unit:seconds

atp.Status=draft

<span id="page-64-2"></span>FlexRay

Time Synchronization messages, which are not CRC secured. All other Time Synchronization messages are

are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization

Time Synchronization messages, which are CRC secured and have the

correct CRC. All other Time Synchronization messages are

messages are ignored.

validate the TMAC.

TMAC\_VALIDATED The Timesync module shall validate the TMAC.

Time Synchronization messages which

<span id="page-65-1"></span>CRC\_NOT\_VALIDATED The Timesync module accepts only

<span id="page-65-2"></span>ignored. CRC\_OPTIONAL The Timesync module accepts only

<span id="page-65-0"></span>CRC\_VALIDATED The Timesync module accepts only

ignored.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter controls whether or not TMAC validation shall be

**Range** TMAC\_NOT\_VALIDATED The Timesync module shall not

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

66 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Name** FrTSynRxTmacValidated [ECUC\_FrTSyn\_00037]

supported.

atp.Status=draft

**Tags:**

**Type** EcucEnumerationParamDef

true

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Value**

**Class**

**Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

true

**Value**

**Class**

FlexRay

1 This container carries all properties required to

given global time domain.

67 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

configure the PDU received by the time slave for the

**Included Containers**

[Pdu](#page-68-1)

[FrTSynGlobalTimeSlave](#page-68-1)

**Container Name Multiplicity Scope / Dependency**

FlexRay

CRC\_IGNORED: EcucEnumerationLiteralDef

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

> TMAC\_VALIDATED: EcucEnumerationLiteralDef

+literal

+literal

TMAC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

FrTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

FrTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

+literal

+literal

+literal

+literal

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

FrTSynRxTmacValidated: EcucEnumerationParamDef

FrTSynGlobalTimeMinMsgGap: EcucFloatParamDef

FrTSynGlobalTimeTmacTimeout: EcucFloatParamDef

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.6: FrTSynGlobalTimeSlave** 68 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

FlexRay

<span id="page-68-0"></span>**10.2.12 FrTSynGlobalTimeSlavePdu**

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

**SWS Item** [ECUC\_FrTSyn\_00012] **Container Name** FrTSynGlobalTimeSlavePdu **Parent Container** [FrTSynGlobalTimeSlave](#page-62-1)

**Parent Container** [FrTSynGlobalTimeSlavePdu](#page-68-1)

information.

false

**Parent Container** [FrTSynGlobalTimeSlavePdu](#page-68-1)

true

**Description** This container carries all properties required to configure the PDU

**Description** This represents the handle ID of the PDU that contains the global time

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Name** FrTSynGlobalTimeSlaveHandleId [ECUC\_FrTSyn\_00011]

**Link time** – **Post-build time** –

**Description** This represents the reference to the Pdu taken to transmit the global

**Pre-compile time** X All Variants

69 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

**Link time** – **Post-build time** –

time information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to

**Name** FrTSynGlobalTimePduRef [ECUC\_FrTSyn\_00021]

receive the Pdu.

<span id="page-68-1"></span>received by the time slave for the given global time domain.

FlexRay

FrTSynGlobalTimeDomain: EcucParamConfContainerDef

FrTSynGlobalTimePduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +reference

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.7: FrTSynGlobalTimePdu**

For details refer to the chapter 10.3 "Published Information" in the SWS BSW General

<span id="page-69-2"></span>**[SWS\_FrTSyn\_00999]** dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-8-5) are not applicable to [FrTSyn](#page-7-1), because they refer either to network types other than FlexRay or to the Time Base Manager modulec*[\(RS\\_TS\\_00002,](#page-11-6) [RS\\_TS\\_00005,](#page-11-7) [RS\\_TS\\_00006,](#page-11-8) [RS\\_TS\\_00007,](#page-11-9) [RS\\_TS\\_00008,](#page-11-10)*

70 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

+destination

+parameter +parameter

+subContainer +subContainer

FrTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

FrTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+container

FrTSynGlobalTimeMasterPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeMasterHandleId: EcucIntegerParamDef

<span id="page-69-0"></span>**10.3 Published Information**

<span id="page-69-1"></span>**A Not applicable requirements**

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

[\[3\]](#page-8-7).

FlexRay

AUTOSAR CP R21-11

FrTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

FrTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

FrTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

*[RS\\_TS\\_00009,](#page-12-0) [RS\\_TS\\_00010,](#page-12-1) [RS\\_TS\\_00011,](#page-12-2) [RS\\_TS\\_00012,](#page-12-3) [RS\\_TS\\_00013,](#page-12-4) [RS\\_-](#page-12-5) [TS\\_00014,](#page-12-5) [RS\\_TS\\_00015,](#page-12-6) [RS\\_TS\\_00016,](#page-12-7) [RS\\_TS\\_00017,](#page-12-8) [RS\\_TS\\_00018,](#page-12-9) [RS\\_-](#page-12-10) [TS\\_00019,](#page-12-10) [RS\\_TS\\_00021,](#page-12-11) [RS\\_TS\\_00024,](#page-13-1) [RS\\_TS\\_00025,](#page-13-2) [RS\\_TS\\_00026,](#page-13-3) [RS\\_-](#page-13-4) [TS\\_00027,](#page-13-4) [RS\\_TS\\_00029,](#page-13-5) [RS\\_TS\\_00030,](#page-13-6) [RS\\_TS\\_00031,](#page-13-7) [RS\\_TS\\_00032,](#page-13-8) [RS\\_-](#page-13-9) [TS\\_00033,](#page-13-9) [RS\\_TS\\_00035,](#page-13-10) [RS\\_TS\\_00036,](#page-13-11) [RS\\_TS\\_00037,](#page-13-12) [RS\\_TS\\_00038,](#page-14-1) [RS\\_-](#page-14-2) [TS\\_20031,](#page-14-2) [RS\\_TS\\_20032,](#page-14-3) [RS\\_TS\\_20033,](#page-14-4) [RS\\_TS\\_20034,](#page-14-5) [RS\\_TS\\_20035,](#page-14-6) [RS\\_-](#page-14-7) [TS\\_20036,](#page-14-7) [RS\\_TS\\_20037,](#page-14-8) [RS\\_TS\\_20038,](#page-14-9) [RS\\_TS\\_20047,](#page-17-3) [RS\\_TS\\_20048,](#page-17-4) [RS\\_-](#page-17-5) [TS\\_20051,](#page-17-5) [RS\\_TS\\_20052,](#page-18-0) [RS\\_TS\\_20053,](#page-18-1) [RS\\_TS\\_20054,](#page-18-2) [RS\\_TS\\_20058,](#page-18-3) [RS\\_-](#page-18-4) [TS\\_20059,](#page-18-4) [RS\\_TS\\_20060,](#page-18-5) [RS\\_TS\\_20061,](#page-18-6) [RS\\_TS\\_20062,](#page-18-7) [RS\\_TS\\_20063,](#page-18-8) [RS\\_TS\\_-](#page-18-9)*

71 of 71 Document ID 675: AUTOSAR\_SWS\_TimeSyncOverFlexRay

*[20066,](#page-18-9) [RS\\_TS\\_20068,](#page-18-10) [RS\\_TS\\_20069,](#page-18-11) [RS\\_TS\\_20070\)](#page-18-12)*

FlexRay