Synchronization over Ethernet

• Changed lower layer to LSduR

• Retry strategy for transmission added

• Clarification for configuration of VLAN

• Integrated Support of PTP physical clock

• Rx Time Tuple calculation improvements

EthTSynCyclicMsgResumeTime

• AUTOSAR TLV processing enhanced

• Several minor clarifications and

• Offset Time Bases removed

• Single shot behaviour for

• Support for "Secured Time Synchronization" added

adjustment

corrections

5

1 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 676

Ethernet

• Origin Time Stamp calculation corrected

• Removed De-Init and re-Init requirments

Sequence Counter jumps introduced

• Migration to Latex Based document

• Clarification of Follow\_Up information

• Clarification of Safety validation service

• Improvement the structure of the Error

• Clarification regarding cyclic operation

• Clarification regarding transmission and

• Changed Document Status from Final to

• Split into FO Protocol Spec and CP SWS

• Clarification of handling of unexpected

• Clarification for configuration parameter

• Clarification of handling FUP messages

• Modifications to enhance precision of

Global Time Synchronization

• Clarification of EthTSynPortConfig

entry after timebase startup

• Clarified SGW value handling for

reception of User Bytes

missing Sub-TLVs

published

Sub-TLVs

5

2 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• Sync reception delay corrected

• Sequence Counter specified

• New parameter for handling of

• Sequence Counter specified

TLV message

classification

• Time Validation (draft)

interface

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

Ethernet

• Resident time compensation for

• AUTOSAR specific TLV added

(e.g. postbuild configuration)

• <Bus>TSyn\_SetTransmissionMode

• Call of StbM\_UpEthSetGlobalTime() added - sequence diagrams corrected

• 'const' added to input arguments passed

message transmission)

changed to return "void"

by pointer

• Initial release

3 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• Interface to StbM and EthIf reworked (incl. support for immediate Timesync

• Various enhancements and corrections

switches added

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

Ethernet

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Ethernet

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms, Abbreviations and Definitions](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-20-0) 21

[7.1 Overview](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 General](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 VLAN Support](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.3 Message Transmission](#page-20-4) . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Initialization](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 Handling of different Virtual Local Time sources](#page-21-1) . . . . . . . . . . . . . 22 [7.4 Debounce Time](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Pdelay Protocol for Latency Calculation](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.5.1 Pdelay Message Transmission](#page-23-1) . . . . . . . . . . . . . . . . . 24 [7.5.2 Pdelay Message Reception](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [7.6 Message Format](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6.1 Sync and Follow\\_Up acc. to IEEE 802.1AS](#page-28-1) . . . . . . . . . . 29 [7.6.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-28-2) . . . . . . . . . . . . 29 [7.6.2.1 Follow\\_Up Message Header \[AUTOSAR\]](#page-28-3) . . . . . . 29 [7.6.2.2 AUTOSAR and OEM Sub-TLV's](#page-28-4) . . . . . . . . . . . . 29

[7.7 Acting as Time Master](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.7.1 Message processing](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.7.1.1 Runtime Error detection](#page-34-0) . . . . . . . . . . . . . . . . 35 [7.7.1.2 Frame Debouncing](#page-34-1) . . . . . . . . . . . . . . . . . . . 35 [7.7.1.3 Immediate Time Synchronization](#page-34-2) . . . . . . . . . . . 35 [7.7.1.4 Secure Time Synchronization](#page-37-0) . . . . . . . . . . . . . 38 [7.7.2 Link State and Transmission Mode](#page-41-0) . . . . . . . . . . . . . . . 42 [7.7.3 Message Field Calculation and Assembling](#page-41-1) . . . . . . . . . . 42 [7.7.3.1 SGW Calculation](#page-41-2) . . . . . . . . . . . . . . . . . . . . 42 [7.7.3.2 CRC Calculation](#page-41-3) . . . . . . . . . . . . . . . . . . . . 42

5 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[5.1 File structure](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.1 Code file structure](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Accuracy](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.3 Applicability to car domains](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

Ethernet

[7.7.3.3 Sequence Counter \(sequenceId\) Calculation](#page-42-0) . . . . 43 [7.7.3.4 ICV Generation](#page-42-1) . . . . . . . . . . . . . . . . . . . . . 43 [7.7.3.5 Message Assembling](#page-42-2) . . . . . . . . . . . . . . . . . . 43

[Time Slave](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44

[7.7.3.6 Dynamic port configuration for Time Master and](#page-43-0)

[7.8 Acting as Time Slave](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.8.1 Message processing](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.8.1.1 Runtime Error detection](#page-49-0) . . . . . . . . . . . . . . . . 50 [7.8.1.2 Frame Debouncing](#page-49-1) . . . . . . . . . . . . . . . . . . . 50 [7.8.1.3 Secure Time Synchronization](#page-49-2) . . . . . . . . . . . . . 50 [7.8.2 Message Field Validation and Disassembling](#page-54-0) . . . . . . . . . 55 [7.8.2.1 SGW Calculation](#page-54-1) . . . . . . . . . . . . . . . . . . . . 55 [7.8.2.2 CRC Validation](#page-54-2) . . . . . . . . . . . . . . . . . . . . . 55 [7.8.2.3 Sequence Counter \(sequenceId\) Validation](#page-55-0) . . . . . 56 [7.8.2.4 ICV Verification](#page-55-1) . . . . . . . . . . . . . . . . . . . . . 56 [7.8.2.5 Message Disassembling](#page-55-2) . . . . . . . . . . . . . . . . 56

[7.9 Time Recording](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.9.1 Time Validation](#page-55-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.9.1.1 Recording of Pdelay Measurement](#page-57-0) . . . . . . . . . . 58

[7.10 Security Events](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.11 Error Classification](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.11.1 Development Errors](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . 63 [7.11.2 Runtime Errors](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.11.3 Production Errors](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.11.4 Extended Production Errors](#page-63-2) . . . . . . . . . . . . . . . . . . . 64

[8 API specification](#page-64-0) 65

6 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[8.1 API](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.1.1 Imported types](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.1.2 Type definitions](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.1.2.1 EthTSyn\\_ConfigType](#page-65-1) . . . . . . . . . . . . . . . . . . 66 [8.1.2.2 EthTSyn\\_TransmissionModeType](#page-65-2) . . . . . . . . . . . 66 [8.1.3 Function definitions](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.1.3.1 EthTSyn\\_Init](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . 67 [8.1.3.2 EthTSyn\\_GetVersionInfo](#page-66-2) . . . . . . . . . . . . . . . . 67 [8.1.3.3 EthTSyn\\_SetTransmissionMode](#page-67-0) . . . . . . . . . . . 68 [8.1.3.4 EthTSyn\\_SetProtocolParam](#page-68-0) . . . . . . . . . . . . . . 69 [8.1.3.5 EthTSyn\\_GetProtocolParam](#page-69-0) . . . . . . . . . . . . . . 70 [8.1.4 Call-back notifications](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . 70 [8.1.4.1 EthTSyn\\_RxIndication](#page-70-0) . . . . . . . . . . . . . . . . . 71 [8.1.4.2 EthTSyn\\_TxConfirmation](#page-71-0) . . . . . . . . . . . . . . . 72 [8.1.4.3 EthTSyn\\_TrcvLinkStateChg](#page-72-0) . . . . . . . . . . . . . . 73 [8.1.4.4 EthTSyn\\_IcvGenerationIndication](#page-73-0) . . . . . . . . . . . 74 [8.1.4.5 EthTSyn\\_IcvVerificationIndication](#page-74-0) . . . . . . . . . . . 75 [8.1.5 Scheduled functions](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . 75 [8.1.5.1 EthTSyn\\_MainFunction](#page-75-0) . . . . . . . . . . . . . . . . 76

Ethernet

[8.1.6 Expected Interfaces](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . 76 [8.1.6.1 Mandatory Interfaces](#page-75-2) . . . . . . . . . . . . . . . . . . 76 [8.1.6.2 Optional Interfaces](#page-75-3) . . . . . . . . . . . . . . . . . . . 76

[9 Sequence diagrams](#page-78-0) 79

[10 Configuration specification](#page-88-0) 89

[A Not applicable requirements](#page-143-0) 144

[B Change history of AUTOSAR traceable items](#page-144-0) 145

7 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[lease R24-11](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [B.1.1 Added Specification Items in R24-11](#page-144-2) . . . . . . . . . . . . . . 145 [B.1.2 Changed Specification Items in R24-11](#page-144-3) . . . . . . . . . . . . 145 [B.1.3 Deleted Specification Items in R24-11](#page-144-4) . . . . . . . . . . . . . 145

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-144-1)

[10.1 How to read this chapter](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2 Containers and configuration parameters](#page-88-2) . . . . . . . . . . . . . . . . . 89 [10.2.1 EthTSyn](#page-88-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.2.2 EthTSynGeneral](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2.3 EthTSynSecurityEventRefs](#page-96-0) . . . . . . . . . . . . . . . . . . . 97 [10.2.4 EthTSynGlobalTimeDomain](#page-99-0) . . . . . . . . . . . . . . . . . . 100 [10.2.5 EthTSynGlobalTimeFollowUpDataIDList](#page-104-0) . . . . . . . . . . . . 105 [10.2.6 EthTSynGlobalTimeFollowUpDataIDListElement](#page-105-0) . . . . . . . 106 [10.2.7 EthTSynPortConfig](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.8 EthTSynGlobalTimeTxIcvGeneration](#page-111-0) . . . . . . . . . . . . . 112 [10.2.9 EthTSynGlobalTimeRxIcvVerification](#page-114-0) . . . . . . . . . . . . . 115 [10.2.10 EthTSynPortRole](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.2.11 EthTSynTxPdu](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [10.2.12 EthTSynRxPdu](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2.13 EthTSynPdelayConfig](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . 123 [10.2.14 EthTSynGlobalTimeMaster](#page-126-0) . . . . . . . . . . . . . . . . . . . 127 [10.2.15 EthTSynCrcTimeFlagsTxSecured](#page-131-0) . . . . . . . . . . . . . . . 132 [10.2.16 EthTSynGlobalTimeSlave](#page-132-0) . . . . . . . . . . . . . . . . . . . . 133 [10.2.17 EthTSynCrcFlagsRxValidated](#page-139-0) . . . . . . . . . . . . . . . . . 140 [10.3 Constraints](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.4 Published Information](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 143

[9.1 EthIf\\_EnableEgressTimeStamp](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . 79 [9.2 Time Synchronization Sequence](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [9.3 Pdelay Measurement Sequence](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . 81 [9.4 EthTSyn Egress Timestamping](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [9.5 EthTSyn Ingress Timestamping](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . 84 [9.6 Time measurement with Switches](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [9.6.1 Time Aware Bridge with GTM as Management CPU - Tx](#page-84-1) . . 85 [9.6.2 Time Aware Bridge without GTM as Management CPU - Tx](#page-85-0) . 86 [9.6.3 Time Aware Bridge without GTM as Management CPU - Rx](#page-86-0) 87 [9.7 Secure Time Synchronization Sequence](#page-87-0) . . . . . . . . . . . . . . . . . 88

Ethernet

[B.1.4 Added Constraints in R24-11](#page-144-5) . . . . . . . . . . . . . . . . . . 145 [B.1.5 Changed Constraints in R24-11](#page-145-0) . . . . . . . . . . . . . . . . 146 [B.1.6 Deleted Constraints in R24-11](#page-145-1) . . . . . . . . . . . . . . . . . 146

[R23-11](#page-145-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [B.2.1 Added Specification Items in R23-11](#page-145-3) . . . . . . . . . . . . . . 146 [B.2.2 Changed Specification Items in R23-11](#page-145-4) . . . . . . . . . . . . 146 [B.2.3 Deleted Specification Items in R23-11](#page-145-5) . . . . . . . . . . . . . 146 [B.2.4 Added Constraints in R23-11](#page-146-0) . . . . . . . . . . . . . . . . . . 147 [B.2.5 Changed Constraints in R23-11](#page-146-1) . . . . . . . . . . . . . . . . 147 [B.2.6 Deleted Constraints in R23-11](#page-146-2) . . . . . . . . . . . . . . . . . 147

[B.2 Change History of this document according to AUTOSAR Release](#page-145-2)

8 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-8-0"></span>**1 Introduction and functional overview**

chronization of a Time Master and a Time Slave

related modules in the AUTOSAR Layered Architecture.

ified in [\[1,](#page-11-3) PRS-TimeSyncProtocol].

those with lower priority

module supports the following features:

The EthTSyn module handles the Time Synchronization Protocol on Ethernet as spec-

In addition to what is specified in [\[1,](#page-11-3) PRS Time Synchronization Protocol] the EthTSyn

• Debouncing of Timesync PDUs to avoid that a PDU with higher priority blocks

• "Immediate" transmission of Time Synchronization messages for fast (re-) syn-

The EthTSyn is tightly coupled to the Synchronized Time-Base Manager (StbM; refer to [\[2,](#page-11-4) SWS-SynchronizedTimeBaseManager]), which is responsible for interpolating (a local instance of) a Synchronized Time Base between the reception of 2 consecutive Sync messages for that Time Base. The StbM also provides the service interface for Time Synchronization to the application. Figure 1 shows the Time Synchronization

**Figure 1.1: Timesync modules in the AUTOSAR Layered Architecture**

The EthTSyn supports securing the global time messages on the Ethernet communication bus. The figure below shows the time provider mod-

9 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

ules interface with the security modules in the AUTOSAR Layered Architecture.

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

10 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Architecture**

Ethernet

<span id="page-10-0"></span>**2 Acronyms, Abbreviations and Definitions**

<Bus>TSyn A bus specific Time Synchronization module

Debounce Time Minimum gap between sending (Event) messages.

EthTSyn Time Synchronization Provider module for Ethernet

meanPropagationDelay meanPropagationDelay as defined by IEEE 802.1 AS neighborRateRatio neighborRateRatio as defined by IEEE 802.1 AS Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

rateRatio rateRatio as defined by IEEE 802.1 AS StbM Synchronized Time-Base Manager

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

**Table 2.1: Acronyms and Abbreviations**

11 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Media Access Control

Message Authentication Code

**Abbreviation / Acronym: Description**

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging BMCA Best Master Clock Algorithm

CID Company ID (IEEE)

ETH Ethernet

FV Freshness Value

PDU Protocol Data Unit PTP Precision Time Protocol

Timesync Time Synchronization

VLAN Virtual Local Area Network

TG Time Gateway

TS Time Slave TSD Time Sub-domain

CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

DEM Diagnostic Event Manager DET Default Error Tracer

FVM Freshness Value Manager GM(C) Grand Master (Clock) ICV Integrity Check Value LSduR L-SDU Router module

Follow\_Up Time transport message (Follow-Up)

SWS-BSWGeneral].

MAC

MAC

[context - Ethernet protocol]

[context - security]

This section lists module local Abbreviations and Definitions. For a complete set of Synchronized Time Base related terms refer to the corresponding chapter in [\[3,](#page-11-5) CP-

Ethernet

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-3"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_FO\_PRS\_TimeSyncProtocol

<span id="page-11-4"></span>[2] Specification of Synchronized Time-Base Manager

<span id="page-11-5"></span>[3] General Specification of Basic Software Modules

[5] Explanation of Time Sensitive Network features

<span id="page-11-9"></span>[7] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-11-12"></span>[10] Specification of Intrusion Detection System Manager

Protocol] which is also valid for EthTSyn.

AUTOSAR\_CP\_SWS\_IntrusionDetectionSystemManager

• a General Specification on Basic Software [\[3,](#page-11-5) SWS BSW General] which is also

• a Time Synchronization Protocol Specification [\[1,](#page-11-3) PRS Time Synchronization

Thus, the specification [\[3,](#page-11-5) SWS BSW General] and [\[1,](#page-11-3) PRS Time Synchronization Protocol] shall be considered as additional and required specification for EthTSyn.

12 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-11-8"></span>[6] Requirements on Time Synchronization AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-11"></span>[9] Specification of CRC Routines

<span id="page-11-2"></span>**3.2 Related specification**

valid for EthTSyn and

AUTOSAR provides

<span id="page-11-10"></span>[8] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_CRCLibrary

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_FO\_EXP\_TimeSensitiveNetworkFeatures

<span id="page-11-1"></span>**3.1 Input documents**

<span id="page-11-7"></span><span id="page-11-6"></span>[4] IEEE Std 802.1AS-2011

Ethernet

<span id="page-12-0"></span>**4 Constraints and assumptions**

transmission of Sync messages.

the Virtual Local Time.

<span id="page-12-2"></span>**4.2 Accuracy**

optional and not considered by this specification.

• No support of BMCA protocol, like specified in [\[4,](#page-11-6) IEEE 802.1 AS].

• No support of Announce and Signaling messages, like specified in [\[4,](#page-11-6) IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• The Rate Correction will be performed by the StbM, (refer to [\[2\]](#page-11-4)) based on Sync messages, which does not require the Pdelay mechanism, though the IEEE Standard mandates to calculate the rate correction based on Pdelay messages. This is considered to be a deviation from the IEEE-Standard, but it is considered to be interoperable. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself, which is

• The Time Validation use case (Time Validation enabled) requires that the Pdelay measurement appears for a higher layer Validation application as if it was performed with timestamps from that Global Time Base that needs to be validated. The relevant timestamps are therefore mapped to the local instance of that Global Time. This is not considered to be a deviation from the IEEE-Standard, as no restrictions on the on-wire timestamps arise, i.e. one can still put Virtual Local Time into the PTP messages for each and every Pdelay measurement; only the

• EthTSyn will not maintain the Ethernet HW clock, but may use it as a source for

• While [\[4,](#page-11-6) IEEE 802.1 AS] states, that IEEE 802.1AS messages shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

The accuracy of Time Synchronization depends on various factors (e.g., oscillator accuracy, number of bridges in the network path, configuration, ...). Refer to [\[5,](#page-11-7) EXP Time Sensitive Network Features], chapter "Accuracy of Time Synchronization", for

13 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

corresponding instances of Global Time must be made available.

multicast address using the range of 01:80:C2:00:00:00 .. 0F.

• No support of securing the messages of PDelay protocol.

<span id="page-12-1"></span>**4.1 Limitations**

AS].

Ethernet

recommendations on how to properly configure the overall system for highest possible

Automotive systems requiring a common Time Base for ECUs regardless of which bus

14 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

accuracy.

<span id="page-13-0"></span>**4.3 Applicability to car domains**

system the ECUs are connected to.

Ethernet

<span id="page-14-0"></span>**5 Dependencies to other modules**

**–** Get and set the current time value

• EthIf - Receiving and transmitting messages

• BswM - Coordination of network access

• DET - Reporting of development errors

**–** Generation of ICV for Time Master

**–** Verification of ICV for Time Slave

• IdsM - Reporting of security events

**–** Get FV from FVM

Tracer (DET).

• StbM -

TSyn),

• CSM -

The Global Time Synchronization over Ethernet (EthTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the Ethernet Interface (EthIf), the L-SDU Router (LSduR), the Basic Software Mode Manager (BswM), the Crypto Service Manager (CSM), the Intrusion Detection System Manager (IdsM) and the Default Error

• LSduR - Routing of L-SDUs between EthIf and upper layer modules (e.g. Eth

15 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

«module» EthTSyn

Det\_ReportError

«derived\_generic\_interface» LSduR\_EthTSynTransmit

Crc\_CalculateCRC8H2F

EthIf\_SetSwitchMgmtInfo

EthIf\_GetCurrentTime

EthIf\_EnableEgressTimeStamp

EthIf\_GetEgressTimeStamp

StbM\_BusSetGlobalTime

StbM\_GetCurrentVirtualLocalTime

«optional»

«optional»

«optional»

«optional»

<span id="page-15-0"></span>«optional»

**Figure 5.1: Module dependencies of the EthTSyn module**

16 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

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

StbM\_EthSetPdelayResponderData

StbM\_EthSetPdelayInitiatorData

StbM\_GetTxFreshness

StbM\_GetTxFreshnessTruncData

StbM\_SPduTxConfirmation

StbM\_GetRxFreshness

IdsM\_SetSecurityEventWithContextData

Ethernet

AUTOSAR CP R24-11

EthTSyn\_GetVersionInfo

EthTSyn\_Init

EthTSyn\_MainFunction

«derived\_generic\_interface» EthTSyn\_RxIndication

EthTSyn\_SetTransmissionMode

EthTSyn\_TrcvLinkStateChg

«derived\_generic\_interface» EthTSyn\_TxConfirmation

EthTSyn\_Types

StbM\_GetCurrentTime

StbM\_GetTimeBaseUpdateCounter

Det\_ReportRuntimeError

StbM\_EthSetSlaveTimingData

Csm\_SignatureVerify

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

Csm\_MacGenerate

Csm\_MacVerify

Csm\_SignatureGenerate

StbM\_EthSetMasterTimingData

StbM\_GetTimeBaseStatus

EthIf\_SwitchEnableTimeStamping

«optional»

«optional»

«optional»

«optional»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«realize»

«realize»

«realize»

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

17 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-16-0"></span>**5.1 File structure**

[\[3\]](#page-11-5).

<span id="page-16-1"></span>**5.1.1 Code file structure**

Ethernet

[\[SWS\\_EthTSyn\\_92001\]](#page-61-0) [\[SWS\\_EthTSyn\\_92002\]](#page-61-1)

[\[SWS\\_EthTSyn\\_00212\]](#page-55-5) [\[SWS\\_EthTSyn\\_00213\]](#page-55-6) [\[SWS\\_EthTSyn\\_00216\]](#page-56-0) [\[SWS\\_EthTSyn\\_00217\]](#page-57-1) [\[SWS\\_EthTSyn\\_00218\]](#page-57-2) [\[SWS\\_EthTSyn\\_00219\]](#page-58-0) [\[SWS\\_EthTSyn\\_00220\]](#page-58-1) [\[SWS\\_EthTSyn\\_00221\]](#page-59-0) [\[SWS\\_EthTSyn\\_00222\]](#page-59-1) [\[SWS\\_EthTSyn\\_00223\]](#page-58-2)

[\[SWS\\_EthTSyn\\_00130\]](#page-22-2) [\[SWS\\_EthTSyn\\_00131\]](#page-22-3) [\[SWS\\_EthTSyn\\_00132\]](#page-23-2) [\[SWS\\_EthTSyn\\_00133\]](#page-23-3) [\[SWS\\_EthTSyn\\_00134\]](#page-34-3) [\[SWS\\_EthTSyn\\_00135\]](#page-35-0) [\[SWS\\_EthTSyn\\_00137\]](#page-36-0) [\[SWS\\_EthTSyn\\_00139\]](#page-36-1) [\[SWS\\_EthTSyn\\_00187\]](#page-23-4) [\[SWS\\_EthTSyn\\_00202\]](#page-31-1) [\[SWS\\_EthTSyn\\_00211\]](#page-31-2) [\[SWS\\_EthTSyn\\_00265\]](#page-31-3) [\[SWS\\_EthTSyn\\_00400\]](#page-36-2) [\[SWS\\_EthTSyn\\_00401\]](#page-36-3)

[\[SWS\\_EthTSyn\\_00013\]](#page-24-0) [\[SWS\\_EthTSyn\\_00014\]](#page-25-0) [\[SWS\\_EthTSyn\\_00017\]](#page-32-0) [\[SWS\\_EthTSyn\\_00019\]](#page-41-4) [\[SWS\\_EthTSyn\\_00020\]](#page-41-5) [\[SWS\\_EthTSyn\\_00021\]](#page-41-6) [\[SWS\\_EthTSyn\\_00022\]](#page-41-7) [\[SWS\\_EthTSyn\\_00031\]](#page-64-3) [\[SWS\\_EthTSyn\\_00032\]](#page-65-3) [\[SWS\\_EthTSyn\\_00033\]](#page-65-4) [\[SWS\\_EthTSyn\\_00035\]](#page-66-3) [\[SWS\\_EthTSyn\\_00036\]](#page-66-4) [\[SWS\\_EthTSyn\\_00039\]](#page-67-1) [\[SWS\\_EthTSyn\\_00040\]](#page-70-1) [\[SWS\\_EthTSyn\\_00042\]](#page-71-1) [\[SWS\\_EthTSyn\\_00043\]](#page-72-1) [\[SWS\\_EthTSyn\\_00044\]](#page-75-4) [\[SWS\\_EthTSyn\\_00045\]](#page-75-5) [\[SWS\\_EthTSyn\\_00047\]](#page-76-0) [\[SWS\\_EthTSyn\\_00049\]](#page-27-0) [\[SWS\\_EthTSyn\\_00052\]](#page-46-0) [\[SWS\\_EthTSyn\\_00104\]](#page-42-3) [\[SWS\\_EthTSyn\\_00122\]](#page-25-1) [\[SWS\\_EthTSyn\\_00123\]](#page-25-2) [\[SWS\\_EthTSyn\\_00124\]](#page-26-1) [\[SWS\\_EthTSyn\\_00127\]](#page-32-1) [\[SWS\\_EthTSyn\\_00128\]](#page-45-0) [\[SWS\\_EthTSyn\\_00138\]](#page-45-1) [\[SWS\\_EthTSyn\\_00159\]](#page-25-3) [\[SWS\\_EthTSyn\\_00160\]](#page-26-2) [\[SWS\\_EthTSyn\\_00161\]](#page-27-1) [\[SWS\\_EthTSyn\\_00162\]](#page-20-5) [\[SWS\\_EthTSyn\\_00180\]](#page-45-2) [\[SWS\\_EthTSyn\\_00188\]](#page-33-0) [\[SWS\\_EthTSyn\\_00189\]](#page-33-1) [\[SWS\\_EthTSyn\\_00190\]](#page-46-1) [\[SWS\\_EthTSyn\\_00200\]](#page-24-1) [\[SWS\\_EthTSyn\\_00201\]](#page-24-2) [\[SWS\\_EthTSyn\\_00202\]](#page-31-1) [\[SWS\\_EthTSyn\\_00203\]](#page-33-2) [\[SWS\\_EthTSyn\\_00204\]](#page-33-3) [\[SWS\\_EthTSyn\\_00214\]](#page-56-1) [\[SWS\\_EthTSyn\\_00215\]](#page-56-2) [\[SWS\\_EthTSyn\\_00263\]](#page-27-2) [\[SWS\\_EthTSyn\\_00264\]](#page-27-3) [\[SWS\\_EthTSyn\\_00266\]](#page-47-0) [\[SWS\\_EthTSyn\\_00267\]](#page-47-1) [\[SWS\\_EthTSyn\\_00268\]](#page-48-0) [\[SWS\\_EthTSyn\\_00412\]](#page-45-3) [\[SWS\\_EthTSyn\\_00413\]](#page-45-4)

[\[SWS\\_EthTSyn\\_00019\]](#page-41-4) [\[SWS\\_EthTSyn\\_00020\]](#page-41-5) [\[SWS\\_EthTSyn\\_00021\]](#page-41-6) [\[SWS\\_EthTSyn\\_00022\]](#page-41-7) [\[SWS\\_EthTSyn\\_00029\]](#page-62-2) [\[SWS\\_EthTSyn\\_00129\]](#page-48-1) [\[SWS\\_EthTSyn\\_00145\]](#page-34-4) [\[SWS\\_EthTSyn\\_00146\]](#page-49-3) [\[SWS\\_EthTSyn\\_00417\]](#page-20-6) [\[SWS\\_EthTSyn\\_00418\]](#page-21-2) [\[SWS\\_EthTSyn\\_00419\]](#page-21-3) [\[SWS\\_EthTSyn\\_00420\]](#page-21-4)

[\[SWS\\_EthTSyn\\_92003\]](#page-61-2)

[\[SWS\\_EthTSyn\\_00210\]](#page-22-1)

<span id="page-17-0"></span>**6 Requirements Tracing**

<span id="page-17-3"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-17-5"></span>**[RS\_TS\_00034]** The Implementation of Time

acting role.

<span id="page-17-4"></span>**[RS\_TS\_20047]** The Timesync over Ethernet module

<span id="page-17-1"></span>**[RS\_TS\_20048]** The Timesync over Ethernet module

<span id="page-17-2"></span>**[RS\_TS\_20051]** The Timesync over Ethernet module

communication

shall detect and handle errors in synchronization protocol /

5

18 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Requirement Description Satisfied by**

Synchronization shall maintain its own Time Base independently of the

Synchronization shall provide measurement data to the application

shall support IEEE 802.1AS as well

shall trigger Time Base Synchronization transmission

as AUTOSAR extensions

not fulfilled by this document.

The following tables reference the requirements specified in [\[6,](#page-11-8) RS TimeSync] and [\[7,](#page-11-9) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-17-6"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_EthTSyn\\_00261\]](#page-60-1) [\[SWS\\_EthTSyn\\_92000\]](#page-60-2)

Ethernet

[\[SWS\\_EthTSyn\\_00051\]](#page-88-4) [\[SWS\\_EthTSyn\\_00414\]](#page-43-3) [\[SWS\\_EthTSyn\\_00415\]](#page-43-4) [\[SWS\\_EthTSyn\\_00416\]](#page-43-5)

[\[SWS\\_EthTSyn\\_00051\]](#page-88-4) [\[SWS\\_EthTSyn\\_00414\]](#page-43-3) [\[SWS\\_EthTSyn\\_00415\]](#page-43-4) [\[SWS\\_EthTSyn\\_00416\]](#page-43-5)

[\[SWS\\_EthTSyn\\_00031\]](#page-64-3) [\[SWS\\_EthTSyn\\_00047\]](#page-76-0)

[\[SWS\\_EthTSyn\\_00080\]](#page-29-1) [\[SWS\\_EthTSyn\\_00096\]](#page-42-4)

[\[SWS\\_EthTSyn\\_00080\]](#page-29-1) [\[SWS\\_EthTSyn\\_00230\]](#page-48-3)

[\[SWS\\_EthTSyn\\_00200\]](#page-24-1) [\[SWS\\_EthTSyn\\_00201\]](#page-24-2) [\[SWS\\_EthTSyn\\_00224\]](#page-27-4) [\[SWS\\_EthTSyn\\_00225\]](#page-25-4)

[\[SWS\\_EthTSyn\\_00226\]](#page-33-4) [\[SWS\\_EthTSyn\\_00227\]](#page-48-4)

[\[SWS\\_EthTSyn\\_00104\]](#page-42-3) [\[SWS\\_EthTSyn\\_00232\]](#page-49-4) [\[SWS\\_EthTSyn\\_00233\]](#page-50-0) [\[SWS\\_EthTSyn\\_00234\]](#page-50-1) [\[SWS\\_EthTSyn\\_00236\]](#page-50-2) [\[SWS\\_EthTSyn\\_00237\]](#page-51-0) [\[SWS\\_EthTSyn\\_00238\]](#page-51-1) [\[SWS\\_EthTSyn\\_00239\]](#page-51-2) [\[SWS\\_EthTSyn\\_00240\]](#page-51-3) [\[SWS\\_EthTSyn\\_00241\]](#page-52-0) [\[SWS\\_EthTSyn\\_00242\]](#page-52-1) [\[SWS\\_EthTSyn\\_00243\]](#page-52-2) [\[SWS\\_EthTSyn\\_00244\]](#page-54-4) [\[SWS\\_EthTSyn\\_00245\]](#page-54-5) [\[SWS\\_EthTSyn\\_00246\]](#page-37-1) [\[SWS\\_EthTSyn\\_00247\]](#page-37-2) [\[SWS\\_EthTSyn\\_00248\]](#page-37-3) [\[SWS\\_EthTSyn\\_00249\]](#page-37-4) [\[SWS\\_EthTSyn\\_00250\]](#page-37-5) [\[SWS\\_EthTSyn\\_00251\]](#page-38-0) [\[SWS\\_EthTSyn\\_00252\]](#page-38-1) [\[SWS\\_EthTSyn\\_00253\]](#page-38-2) [\[SWS\\_EthTSyn\\_00254\]](#page-38-3) [\[SWS\\_EthTSyn\\_00255\]](#page-39-0) [\[SWS\\_EthTSyn\\_00256\]](#page-39-1) [\[SWS\\_EthTSyn\\_00257\]](#page-39-2) [\[SWS\\_EthTSyn\\_00258\]](#page-39-3) [\[SWS\\_EthTSyn\\_00402\]](#page-40-0) [\[SWS\\_EthTSyn\\_00403\]](#page-40-1) [\[SWS\\_EthTSyn\\_00404\]](#page-40-2) [\[SWS\\_EthTSyn\\_00405\]](#page-40-3) [\[SWS\\_EthTSyn\\_00406\]](#page-40-4) [\[SWS\\_EthTSyn\\_00407\]](#page-53-0) [\[SWS\\_EthTSyn\\_00408\]](#page-53-1) [\[SWS\\_EthTSyn\\_00409\]](#page-53-2) [\[SWS\\_EthTSyn\\_00410\]](#page-53-3) [\[SWS\\_EthTSyn\\_00411\]](#page-53-4) [\[SWS\\_EthTSyn\\_91001\]](#page-73-1)

[\[SWS\\_EthTSyn\\_00051\]](#page-88-4)

[\[SWS\\_EthTSyn\\_00150\]](#page-48-2)

[\[SWS\\_EthTSyn\\_00111\]](#page-54-3)

[\[SWS\\_EthTSyn\\_91002\]](#page-74-2)

[\[SWS\\_EthTSyn\\_00006\]](#page-21-5)

4

**Requirement Description Satisfied by**

Synchronization over Ethernet module shall allow the module to work as a Time Master

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway relevant

shall access all communication ports belonging to Time Synchronization

shall support means to protect the Time Synchronization protocol

shall support user specific data within

the time measurement and synchronization protocol

shall support measuring the peer-to-peer delay using the IEEE 802.1AS peer-to-peer delay

shall provide read / write access to bus protocol specific parameters

shall support means to secure the Time Synchronization protocol

shall provide the precision of Synchronized Time Bases

work as a Time Slave

<span id="page-18-6"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-18-7"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-18-10"></span>**[RS\_TS\_20054]** The Implementation of the Time

information

<span id="page-18-8"></span>**[RS\_TS\_20058]** The Timesync over Ethernet module

<span id="page-18-9"></span>**[RS\_TS\_20059]** The Timesync over Ethernet module

<span id="page-18-2"></span>**[RS\_TS\_20061]** The Timesync over Ethernet module

<span id="page-18-3"></span>**[RS\_TS\_20062]** The Timesync over Ethernet module

<span id="page-18-1"></span>**[RS\_TS\_20066]** The Timesync over Ethernet module

mechanism.

<span id="page-18-4"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet module

<span id="page-18-5"></span>**[RS\_TS\_20072]** The Timesync over Ethernet module

<span id="page-18-0"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

able to initialize variables and hardware in a separate initialization

5

19 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

[\[SWS\\_EthTSyn\\_00029\]](#page-62-2) [\[SWS\\_EthTSyn\\_00030\]](#page-62-3) [\[SWS\\_EthTSyn\\_00041\]](#page-70-2) [\[SWS\\_EthTSyn\\_00172\]](#page-67-2) [\[SWS\\_EthTSyn\\_00174\]](#page-72-2) [\[SWS\\_EthTSyn\\_00175\]](#page-71-2) [\[SWS\\_EthTSyn\\_00176\]](#page-71-3) [\[SWS\\_EthTSyn\\_00228\]](#page-68-1) [\[SWS\\_EthTSyn\\_00229\]](#page-69-2) [\[SWS\\_EthTSyn\\_00259\]](#page-73-2)

[\[SWS\\_EthTSyn\\_00172\]](#page-67-2) [\[SWS\\_EthTSyn\\_00174\]](#page-72-2) [\[SWS\\_EthTSyn\\_00175\]](#page-71-2) [\[SWS\\_EthTSyn\\_00176\]](#page-71-3) [\[SWS\\_EthTSyn\\_00228\]](#page-68-1) [\[SWS\\_EthTSyn\\_00229\]](#page-69-2) [\[SWS\\_EthTSyn\\_00259\]](#page-73-2) [\[SWS\\_EthTSyn\\_00260\]](#page-74-3)

[\[SWS\\_EthTSyn\\_00172\]](#page-67-2) [\[SWS\\_EthTSyn\\_00228\]](#page-68-1)

[\[SWS\\_EthTSyn\\_00260\]](#page-74-3)

[\[SWS\\_EthTSyn\\_00229\]](#page-69-2)

4

<span id="page-19-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_EthTSyn\\_00030\]](#page-62-3) [\[SWS\\_EthTSyn\\_00041\]](#page-70-2)

<span id="page-19-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthTSyn\\_00030\]](#page-62-3) [\[SWS\\_EthTSyn\\_00144\]](#page-63-3)

**Table 6.1: Requirements Tracing**

20 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

configuration and conditions for

<span id="page-19-4"></span><span id="page-19-0"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_EthTSyn\\_00030\]](#page-62-3) **[SRS\_BSW\_00489]** Reporting of security events [\[SWS\\_EthTSyn\\_00231\]](#page-60-3)

detecting an error

<span id="page-19-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-19-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

Ethernet

<span id="page-20-0"></span>**7 Functional specification**

the configuration is defined in [Chapter](#page-88-0) [10.](#page-88-0)

provides all Ethernet specific functions to the StbM.

Refer to chapter General in [\[1,](#page-11-3) PRS Time Synchronization Protocol].

<span id="page-20-1"></span>**7.1 Overview**

<span id="page-20-2"></span>**7.1.1 General**

[FramePrio](#page-100-0).c

tional requirements.

<span id="page-20-4"></span>**7.1.3 Message Transmission**

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

EthTSynMaxNumberOfTransmitRetries).c

<span id="page-20-6"></span>**[SWS\_EthTSyn\_00417] Retry Counter for Transmission**

<span id="page-20-3"></span>**7.1.2 VLAN Support**

<span id="page-20-5"></span>**[SWS\_EthTSyn\_00162]**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

This chapter defines the behavior of the module EthTSyn, responsible for the Time Synchronization over Ethernet. The API of the module is defined in [Chapter](#page-64-0) [8,](#page-64-0) while

The module EthTSyn is responsible to ensure the collection and distribution of synchronized time information across the Ethernet network. It interacts with the StbM and

dWhen calling LSduR\_EthTSynTransmit, a Time Slave and a Time Master shall use a meta data item of type PRIORITY\_8 (referenced by the parameter PduInfoPtr) to set the frame priority to the value of the configuration parameter [EthTSyn-](#page-100-0)

Refer to chapter VLAN Support in [\[1,](#page-11-3) PRS Time Synchronization Protocol] for addi-

dFor every transmission of messages, EthTSyn shall maintain a retry counter (refer

21 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-21-2"></span>**[SWS\_EthTSyn\_00418] Initialization of Transmission Retry Counter**

dUpon the initial processing of messages, the retry counter shall be set to 0.c

dIf LSduR\_EthTSynTransmit returns a value different than E\_OK, the retry counter shall be incremented, and the message transmission shall be retried in the next call of

dIf the retry counter has reached the configuration value EthTSynMaxNumberOf-TransmitRetries, the EthTSyn shall stop retrying and resume cyclic transmission.c

The Global Time Synchronization over Ethernet is initialized via [EthTSyn\\_Init](#page-66-5). Except for [EthTSyn\\_GetVersionInfo](#page-66-6) and [EthTSyn\\_Init](#page-66-5), the API functions of the EthTSyn module may only be called when the module has been properly initialized.

dA call to [EthTSyn\\_Init](#page-66-5) initializes all internal variables and sets the EthTSyn module

Note: Unless specified otherwise EthTSyn uses default values as given in [\[4,](#page-11-6) IEEE

If HW Timestamping is enabled, the StbM could also use the ETH free running counter for interpolation of the local instance of the Global Time. There are however use cases

• A Global Time Master or a Time Gateway is connected to different CAN/ETH busses and HW timestamping of each CAN/ETH communication controller is un-

22 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-21-1"></span>**7.3 Handling of different Virtual Local Time sources**

when the StbM is configured to use the GPT instead, e.g.

<span id="page-21-3"></span>**[SWS\_EthTSyn\_00419] Incrementing the Transmission Retry Counter**

<span id="page-21-4"></span>**[SWS\_EthTSyn\_00420] Stop of retrying transmissions**

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

[EthTSyn\\_MainFunction](#page-75-6).c

<span id="page-21-0"></span>**7.2 Initialization**

<span id="page-21-5"></span>**[SWS\_EthTSyn\_00006]**

to the initialized state.c

802.1 AS].

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-18-0)

synchronized with each other.

Ethernet

In such a case conversions are required between the timestamps of different Virtual

• The StbM uses (i.e., captures, stores and returns) only timestamps in the scope

• <Bus>TSyn modules thus need to convert timestamps from their Virtual Local Time source to the scope of the StbM's Virtual Local Time source in case different scopes are used when either passing a global time to the StbM or when obtaining it from the StbM (refer to alternative label "Time Source of StbM" in sequence

• The conversion can happen linearly, i.e., no rate correction terms need to be

dEthTSyn shall discard a timestamp derived from the Ethernet Controller HW (e.g., via EthIf\_GetCurrentTimeTuple or EthIf\_GetEgressTimeStamp), if the quality of the timestamp (refer to Eth\_TimeStampQualType) is indicated as ETH\_INVALID or

dIf [EthTSynGlobalTimeDebounceTime](#page-100-1) is set to 0, EthTSyn shall ignore any de-

dIf [EthTSynGlobalTimeDebounceTime](#page-100-1) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync, Follow\_Up, Pdelay\_Req, Pdelay\_Resp

Note: The Debouncing avoids misassignment of time stamps to false event message.

23 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Local Time sources:

of its Virtual Local Time source.

diagrams [Figure](#page-81-1) [9.4](#page-81-1) and [Figure](#page-83-0) [9.5\)](#page-83-0).

determined and applied.

*Upstream requirements:* [RS\\_TS\\_00002](#page-17-3)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

and Pdelay\_Resp\_Follow\_Up) as described below.

<span id="page-22-1"></span>**[SWS\_EthTSyn\_00210]**

ETH\_UNCERTAIN.c

<span id="page-22-0"></span>**7.4 Debounce Time**

<span id="page-22-2"></span>**[SWS\_EthTSyn\_00130]**

<span id="page-22-3"></span>**[SWS\_EthTSyn\_00131]**

bouncing.c

c

Ethernet

<span id="page-23-2"></span>**[SWS\_EthTSyn\_00132]**

Timesync PDU is transmitted.

<span id="page-23-3"></span>**[SWS\_EthTSyn\_00133]**

<span id="page-23-4"></span>**[SWS\_EthTSyn\_00187]**

has reached 0.c

Counter.c

nization Protocol].

c

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

<span id="page-23-1"></span>**7.5.1 Pdelay Message Transmission**

• the Pdelay\_Resp message and

• the Pdelay\_Resp\_Follow\_Up message

• the Pdelay\_Req message

are given in [Figure](#page-81-1) [9.4.](#page-81-1)

<span id="page-23-0"></span>**7.5 Pdelay Protocol for Latency Calculation**

The detailed sequences of actions for the transmission of

d[EthTSynGlobalTimeDebounceTime](#page-100-1) represents the reload value of a debounce-Counter that shall be reloaded at that point in time, where a Timesync PDU has been sent and that shall be decremented on each [EthTSyn\\_MainFunction](#page-75-6) call if no

dA new Timesync PDU shall only be sent, if the corresponding debounceCounter

dEach port of a [EthTSynGlobalTimeDomain](#page-99-1) shall have its own debounce

This chapter defines EthTSyn specific requirements in addition to the generic requirements in chapter "Pdelay Protocol for Latency Calculation" in [\[1,](#page-11-3) PRS Time Synchro-

The overall sequence of actions for the Pdelay measurement are given in [Figure](#page-80-1) [9.3.](#page-80-1)

24 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-24-1"></span>**[SWS\_EthTSyn\_00200]**

sequence shall be applied:

<span id="page-24-2"></span>**[SWS\_EthTSyn\_00201]**

<span id="page-24-0"></span>**[SWS\_EthTSyn\_00013]**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

[TimestampSupport](#page-92-0) is set to TRUE.

shall be applied:

c

c

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20066](#page-18-1)

[HardwareTimestampSupport](#page-92-0) is set to TRUE

[PduRef](#page-120-1) of the corresponding port

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20066](#page-18-1)

[HardwareTimestampSupport](#page-92-0) is set to TRUE

[PduRef](#page-120-1) of the corresponding port

dIf the pDelay Initiator transmits a Pdelay\_Req for latency calculation with the cycle (refer to PRS\_TS\_00011 in [\[1,](#page-11-3) PRS Time Synchronization Protocol]), the following

1. Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-92-0)

2. Transmit the Pdelay\_Req message by calling LSduR\_EthTSynTransmit with

dIf the pDelay Responder transmits a Pdelay\_Resp for latency calculation (refer to PRS\_TS\_00012) in [\[1,](#page-11-3) PRS Time Synchronization Protocol]) the following sequence

1. Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-92-0)

2. Transmit the Pdelay\_Resp message by calling LSduR\_EthTSynTransmit with

• parameter TxPduId derived from the configuration parameter [EthTSynTx-](#page-120-1)

• and parameter SduDataPtr set to the actual Pdelay\_Resp message data

• and parameter SduLength set to length of the Pdelay\_Resp message data

dOn invocation of [EthTSyn\\_TxConfirmation](#page-71-4) with parameter Result equal to E\_ OK the egress time stamp shall be retrieved for t1 from the EthIf via EthIf\_GetEgressTimeStamp on egress of the Pdelay\_Req message, if [EthTSynHardware-](#page-92-0)

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware, in [\[2\]](#page-11-4)), the EthTSyn shall convert the

25 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

egress time stamp to the Virtual Local Time as used in the StbM.c

• parameter TxPduId derived from the configuration parameter [EthTSynTx-](#page-120-1)

• and parameter SduDataPtr set to the actual Pdelay\_Req message data

• and parameter SduLength set to length of the Pdelay\_Req message data

Ethernet

<span id="page-25-2"></span>**[SWS\_EthTSyn\_00123]**

<span id="page-25-3"></span>**[SWS\_EthTSyn\_00159]**

<span id="page-25-1"></span>**[SWS\_EthTSyn\_00122]**

<span id="page-25-4"></span>**[SWS\_EthTSyn\_00225]**

low\_Up message) to t3.c

<span id="page-25-0"></span>**[SWS\_EthTSyn\_00014]**

Resp\_Follow\_Up.

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

[TimestampSupport](#page-92-0) is set to TRUE.

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20066](#page-18-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

For that, the following sequence shall be applied:

duR\_EthTSynTransmit with

[wareTimestampSupport](#page-92-0) is set to FALSE.c

[wareTimestampSupport](#page-92-0) is set to FALSE.c

dOn invocation of [EthTSyn\\_TxConfirmation](#page-71-4) with parameter Result equal to E\_ OK the egress time stamp shall be retrieved for t1 from the StbM via StbM\_GetCurrentVirtualLocalTime on egress of the Pdelay\_Req message, if [EthTSynHard-](#page-92-0)

dOn invocation of [EthTSyn\\_TxConfirmation](#page-71-4) with parameter Result equal to E\_ OK the egress timestamp shall be retrieved for t3 from the EthIf via EthIf\_EnableEgressTimeStamp on egress of the Pdelay\_Resp message, if [EthTSynHardware-](#page-92-0)

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware, in [\[2\]](#page-11-4)), the EthTSyn shall convert the

dOn invocation of [EthTSyn\\_TxConfirmation](#page-71-4) with parameter Result equal to E\_ OK the egress timestamp shall be retrieved for t3 from the StbM via StbM\_GetCurrentVirtualLocalTime on egress of Pdelay\_Resp message, if [EthTSynHard-](#page-92-0)

dThe Time Master shall set responseOriginTimestamp (for the Pdelay\_Resp\_Fol-

dIf [EthTSynGlobalTimePdelayRespEnable](#page-123-0) is set to TRUE, a pDelay Responder shall transmit a Pdelay\_Resp\_Follow\_Up with the transmission timestamp of that messages as defined in [\[SWS\\_EthTSyn\\_00159\]](#page-25-3) as well as defined in [\[1,](#page-11-3) PRS Time Synchronization Protocol] chapter "Propagation delay measurement" considering debounceCounter which represents a time offset between Pdelay\_Resp and Pdelay\_

1. Transmit the Pdelay\_Resp\_Follow\_Up message by calling LS-

26 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

egress time stamp to the Virtual Local Time as used in the StbM.c

Ethernet

• parameter TxPduId derived from the configuration parameter EthTSynRx-

• and parameter SduDataPtr set to the actual Pdelay\_Resp\_Follow\_Up message data including the transmission timestamp of

• and parameter SduLength set to length of the Pdelay\_Resp\_Follow\_Up

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to TRUE, when [EthTSyn\\_-](#page-70-3) [RxIndication](#page-70-3) is called on ingress of the Pdelay\_Req message, then the EthTSyn shall retrieve the ingress timestamp t2 from the meta data item of type TIMETUPLE\_

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware in [\[2\]](#page-11-4)), the EthTSyn shall convert the

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to FALSE, when [EthTSyn\\_-](#page-70-3) [RxIndication](#page-70-3) is called on ingress of Pdelay\_Req message, then the EthTSyn shall retrieve the ingress timestamp t2 from the StbM via StbM\_GetCurrentVirtualLo-

27 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

PduRef of the corresponding port

The detailed sequences of actions for the reception of

TYPE\_PTR of the PDU identified by parameter [RxPduId](#page-70-4).

ingress time stamp to the Virtual Local Time as used in the StbM.c

[\[SWS\\_EthTSyn\\_00159\]](#page-25-3)

message data

<span id="page-26-0"></span>**7.5.2 Pdelay Message Reception**

• the Pdelay\_Req message

<span id="page-26-2"></span>**[SWS\_EthTSyn\_00160]**

<span id="page-26-1"></span>**[SWS\_EthTSyn\_00124]**

calTime.c

• the Pdelay\_Resp message and

are given in sequence diagram [Figure](#page-83-0) [9.5.](#page-83-0)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

• the Pdelay\_Resp\_Follow\_Up message

c

Ethernet

<span id="page-27-4"></span>**[SWS\_EthTSyn\_00224]**

Resp message) to t2.c

<span id="page-27-0"></span>**[SWS\_EthTSyn\_00049]**

<span id="page-27-1"></span>**[SWS\_EthTSyn\_00161]**

<span id="page-27-2"></span>**[SWS\_EthTSyn\_00263]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

as given in PRS\_TS\_00259 in [\[1\]](#page-11-3).c

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Status:* DRAFT

<span id="page-27-3"></span>**[SWS\_EthTSyn\_00264]**

ments have been completed successfully,

alLocalTime.c

dIf

dIf

*Upstream requirements:* [RS\\_TS\\_20066](#page-18-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

TYPE\_PTR of the PDU identified by parameter [RxPduId](#page-70-4).

ingress time stamp to the Virtual Local Time as used in the StbM.c

dThe Time Master shall set requestReceiptTimestamp (to be used in the Pdelay\_

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to TRUE, when [EthTSyn\\_-](#page-70-3) [RxIndication](#page-70-3) is called on ingress of the Pdelay\_Resp message, then the EthTSyn shall retrieve the ingress time stamp t4 from the meta data item of type TIMETUPLE\_

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware in [\[2\]](#page-11-4)), the EthTSyn shall convert the

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to FALSE, when [EthTSyn\\_-](#page-70-3) [RxIndication](#page-70-3) is called on ingress of the Pdelay\_Resp message, then the EthTSyn shall retrieve the ingress time stamp t4 from the StbM via StbM\_GetCurrentVirtu-

• configuration parameter [EthTSynRateRatioEnable](#page-125-0) is set to TRUE

• and [EthTSynRateRatioMeasurementCount](#page-126-1) consecutive pDelay measure-

then EthTSyn shall calculate in the next main function call the neighborRateRatio

• configuration parameter [EthTSynGlobalTimeTxPdelayReqPeriod](#page-124-0) is not 0

28 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• and a valid Pdelay\_Resp\_Follow\_Up message has been received,

Ethernet

then EthTSyn shall calculate the value linkDelay in the next main function call as

Refer to chapter Message format in [\[1,](#page-11-3) PRS Time Synchronization Protocol] for addi-

Refer to chapter Sync and Follow\_Up acc. to IEEE 802.1AS in [\[1,](#page-11-3) PRS Time Synchro-

Refer to chapter Sync and Follow\_Up acc. to AUTOSAR in [\[1,](#page-11-3) PRS Time Synchroniza-

Refer to chapter Follow\_Up Message Header [AUTOSAR] in [\[1,](#page-11-3) PRS Time Synchro-

Refer to chapter AUTOSAR and OEM Sub-TLVs in [\[1,](#page-11-3) PRS Time Synchronization Pro-

Refer to chapter AUTOSAR Sub-TLV: Time Secured in [\[1,](#page-11-3) PRS Time Synchronization

29 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

given in PRS\_TS\_00003 in [\[1\]](#page-11-3).

<span id="page-28-0"></span>**7.6 Message Format**

<span id="page-28-1"></span>**7.6.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

<span id="page-28-2"></span>**7.6.2 Sync and Follow\_Up acc. to AUTOSAR**

<span id="page-28-3"></span>**7.6.2.1 Follow\_Up Message Header [AUTOSAR]**

<span id="page-28-4"></span>**7.6.2.2 AUTOSAR and OEM Sub-TLV's**

**7.6.2.2.1 AUTOSAR Sub-TLV: Time Secured**

tional requirements.

nization Protocol] .

tion Protocol] .

nization Protocol] .

tocol] .

Protocol] .

c

Ethernet

**7.6.2.2.2 AUTOSAR Sub-TLV: Status Secured / Not Secured**

**7.6.2.2.3 AUTOSAR Sub-TLV: UserData Secured / Not Secured**

*Upstream requirements:* [RS\\_TS\\_20061,](#page-18-2) [RS\\_TS\\_20062](#page-18-3)

Time Synchronization Protocol] for additional requirements.

**7.6.2.2.4 AUTOSAR Sub-TLV: Time Authenticated**

Protocol] .

etc.).

and vice versa.c

nization Protocol] .

<span id="page-29-0"></span>**7.7 Acting as Time Master**

transmission for that Time Domain.

message transmission of a Timesync message.

<span id="page-29-1"></span>**[SWS\_EthTSyn\_00080]**

Refer to chapter AUTOSAR Sub-TLV: Status Secured in [\[1,](#page-11-3) PRS Time Synchronization

dThe AUTOSAR Sub-TLV: UserData shall be mapped to the StbM\_UserDataType, whereas the User Byte number given in the message and by the StbM\_User-DataType shall match (UserByte\_0 mapped to StbM\_UserDataType.userByte0

The UserDataLength shall be mapped to StbM\_UserDataType.userDataLength

Refer to chapter AUTOSAR Sub-TLV: UserData Secured / Not Secured in [\[1,](#page-11-3) PRS

Refer to chapter AUTOSAR Sub-TLV: Time Authenticated in [\[1,](#page-11-3) PRS Time Synchro-

If the EthTSyn is configured as a Time Master for Time Domain, the EthTSyn module checks on each [EthTSyn\\_MainFunction](#page-75-6) call the necessity for a Timesync message

[Figure](#page-30-0) [7.1](#page-30-0) illustrates the flow for the Time Master to trigger a (immediate and cyclic)

30 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Refer to chapter Acting as Time Master in [\[1\]](#page-11-3) for additional requirements.

Ethernet

SYNC Message Transmission for Time Domain successful (i.e., tx confirmation returned E\_OK within EthTSynGlobalTimeFollowUpTimeout interval)?

> Set cyclicMsgResumeCounter [TimeDomain] = EthTSynCyclicMsgResumeTime

Set cyclicCounter[TimeDomain] = 0

Set debounceCounter[TimeDomain] = EthTSynGlobalTimeDebounceTime

> Transmit FUP Message

Set protocol state to "FUP"

[yes]

[ongoing and not completed yet (i.e., no tx confirmation received)]

[no]

[cyclic]

[immediate]

EthTSynGlobalTimeTxPeriod > 0) && (cyclicCounter[TimeDomain] == 0) && (timeBaseStatus[timeBaseId] &

cyclicMsgResumeCounter GLOBAL\_TIME\_BASE)?

[no]

**Figure 7.1: Timesync Message Transmission**

31 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Transmit Cyclic Sync Message

[yes]

<span id="page-30-0"></span>Set cyclicCounter[TimeDomain] = EthTSynGlobalTimeTxPeriod

Timesync Message Type

If (EthTSynImmediateTimeSync == TRUE) && (cyclicMsgResumeCounter[TimeDomain] > 0): Decrement cyclicMsgResumeCounter[TimeDomain]

If (EthTSynGlobalTimeDebounceTime > 0) && (debounceCounter[TimeDomain] > 0): Decrement debounceCounter[TimeDomain]

If (EthTSynGlobalTimeTxPeriod > 0) && (cyclicCounter[TimeDomain] > 0): Decrement cyclicCounter[TimeDomain]

> [no transmission ongoing]

Set protocol state to "SYNC"

[SYNC transmission completed (i.e., tx confirmation received)]

> [FUP transmission completed (i.e., tx confirmation received)]

> > [yes]

[no]

FUP Message Transmission for Time Domain successful?

[TimeDomain] == 0?

[yes]

[no]

Timesync Message for Time Domain ongoing?

> debounceCounter [TimeDomain] == 0?

Is protocol state == "SYNC"?

EthTSynImmediateTimeSync == TRUE?

timeBaseUpdateCounter [timeBaseId] changed && (timeBaseStatus[timeBaseId] & GLOBAL\_TIME\_BASE)?

> Transmit Immediate Sync Message

[yes]

[yes]

[yes]

[yes]

[no]

[no]

[no]

[no]

Ethernet

<span id="page-31-0"></span>**7.7.1 Message processing**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

by the port-specific [EthTSynGlobalTimeTxPeriod](#page-108-1).

*Upstream requirements:* [RS\\_TS\\_20047,](#page-17-4) [RS\\_TS\\_20048](#page-17-1)

rentTime according to Figure 9.2.

duR\_EthTSynTransmit with

[HardwareTimestampSupport](#page-92-0) is set to TRUE

[PduRef](#page-120-1) of the corresponding port

Note: For further details refer to sequence diagram [Figure](#page-81-1) [9.4.](#page-81-1)

dWhen [EthTSynGlobalTimePortRole](#page-108-0) is set to DYNAMIC or TIME\_MASTER, ports (for eth controller only 1 port and for switch individual port) shall transmit Sync and Follow\_Up message according to the configuration parameter [EthTSynGlobal-](#page-108-1)

Note: For [\[SWS\\_EthTSyn\\_00265\]](#page-31-3) Immediate Synchronization is not further affected

dIf the Time Master transmits a Sync message (refer to [PRS\_TS\_00016] in [\[1\]](#page-11-3)), the

• Retrieve the Global Time Tuple [T0;T0VLT] from the StbM via StbM\_GetCur-

• Activate the time stamping via EthIf\_EnableEgressTimeStamp, if [EthTSyn-](#page-92-0)

• Transmit the Pdelay\_Resp\_Follow\_Up message by calling LS-

**–** and parameter SduDataPtr set to the actual Sync message data

Note: The timeBaseStatus can be read from StbM by StbM\_GetTimeBaseStatus or

32 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**–** and parameter SduLength set to the length of the Sync message data

**–** parameter TxPduId derived from the configuration parameter [EthTSynTx-](#page-120-1)

Refer to chapter Message Processing in [\[1\]](#page-11-3) for additional requirements.

<span id="page-31-3"></span>**[SWS\_EthTSyn\_00265]**

[TimeTxPeriod](#page-108-1).c

<span id="page-31-1"></span>**[SWS\_EthTSyn\_00202]**

StbM\_GetCurrentTime.

<span id="page-31-2"></span>**[SWS\_EthTSyn\_00211]**

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

c

dIf

following sequence shall be applied:

Ethernet

• the protocol requirement [PRS\_TS\_00016] is fulfilled,

Note: EthTSyn\_Egress\_Time\_Stamping is shown in [Figure](#page-81-1) [9.4](#page-81-1)

1. Protect the following two steps against interruptions:

T4V LT via StbM\_GetCurrentVirtualLocalTime

ble [EthTSyn\\_MainFunction](#page-75-6) call.c

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

side the [EthTSyn\\_MainFunction](#page-75-6).

Note: "earliest possible" means:

[Function](#page-75-6)).

<span id="page-32-1"></span>**[SWS\_EthTSyn\_00127]**

[port](#page-92-0) is set to TRUE.

<span id="page-32-0"></span>**[SWS\_EthTSyn\_00017]**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

(T4V LT - T0V LT )

c

call:

• and the associated cyclicMsgResumeCounter is equal to or less than 0

the Time Master shall start cyclic transmission of Sync messages in the earliest possi-

• In the next [EthTSyn\\_MainFunction](#page-75-6), because GLOBAL\_TIME\_BASE is set out-

• In the current [EthTSyn\\_MainFunction](#page-75-6), when switching from immediate to cyclic transmission (because this decision is made inside the [EthTSyn\\_Main-](#page-75-6)

dOn invocation of [EthTSyn\\_TxConfirmation](#page-71-4) with parameter 'Result' equal to E\_ OK the egress time stamp of the Sync message shall be retrieved via EthIf\_GetEgressTimeStamp from the EthIf and converted to the Virtual Local Time T2V LT according to EthTSyn\_Egress\_Time\_Stamping, if [EthTSynHardwareTimestampSup-](#page-92-0)

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the following sequence shall be applied on invocation of [EthTSyn\\_TxConfirmation](#page-71-4) with parameter 'Result' equal to E\_OK or in the following [EthTSyn\\_MainFunction](#page-75-6)

2. the current time of the Ethernet hardware counter shall be retrieved via parameter currentTimeTuplePtr ->timestampClockValue of EthIf\_GetCurrent-TimeTuple from theEthIf and converted to the Virtual Local Time T3V LT .

3. the current value of the Virtual Local Time of the Time Base shall be retrieved as

4. the preciseOriginTimestamp shall be calculated as T0 - (T3V LT - T2V LT ) +

33 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

Note: When using interrupt mode with interrupt nesting disabled, the EthTSyn does not need to explicitly establish a protection against interruptions in [EthTSyn\\_TxCon-](#page-71-4)

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to FALSE the preciseOriginTimes-

dThe Time Master shall consider the debounceCounter, which represents a time offset between Sync and Follow\_Up message, before transmitting the Follow\_Up

dThe following parameters provided by the invocation of [EthTSyn\\_SetProtocol-](#page-68-2)[Param](#page-68-2) in argument protocolParam, shall be used by EthTSyn for the next Follow\_Up

dThe Time Master shall transmit a Follow\_Up message (refer to [PRS\_TS\_00018] in

34 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

preciseOriginTimestamp shall be calculated as T0 + (T2V LT - T0V LT ).c

[firmation](#page-71-4), because this is implicitly done by the controller.

tamp shall be calculated as T0 + (T4V LT - T0V LT ).c

c

<span id="page-33-0"></span>**[SWS\_EthTSyn\_00188]**

<span id="page-33-1"></span>**[SWS\_EthTSyn\_00189]**

<span id="page-33-3"></span>**[SWS\_EthTSyn\_00204]**

<span id="page-33-4"></span>**[SWS\_EthTSyn\_00226]**

information TLV message:

• gmTimeBaseIndicator

• lastGmPhaseChange

<span id="page-33-2"></span>**[SWS\_EthTSyn\_00203]**

message.c

c

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20069](#page-18-4)

• cumulativeScaledRateOffset

• scaledLastGmFreqChange

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

[\[1\]](#page-11-3)), by calling LSduR\_EthTSynTransmit with

Ethernet

• parameter TxPduId derived from the configuration parameter [EthTSynTxPdu](#page-119-1)

• and parameter SduDataPtr set to the Follow\_Up message data including the

• and parameter SduLength set to length of the Follow\_Up message data

dIf [EthTSynMasterSlaveConflictDetection](#page-93-0) is set to TRUE and if the Time Master receives a Sync message from another Time Master, it shall report a runtime error by calling Det\_ReportRuntimeError with error code ETHTSYN\_E\_TMCONFLICT

In addition to the standard cyclic message transmission an immediate message transmission might be required. Depending on configuration, the EthTSyn module checks on each [EthTSyn\\_MainFunction](#page-75-6) call the necessity for a Timesync message trans-

dIf [EthTSynImmediateTimeSync](#page-128-0) is set to TRUE, EthTSyn shall check within each [EthTSyn\\_MainFunction](#page-75-6) call by calling StbM\_GetTimeBaseUpdateCounter if the

35 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[Figure](#page-30-0) [7.1](#page-30-0) illustrates how immediate and cyclic message transmission align.

of the corresponding port

<span id="page-34-0"></span>**7.7.1.1 Runtime Error detection**

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

and discard the received Sync message.c

Refer to chapter Frame Debouncing in [\[1\]](#page-11-3).

<span id="page-34-2"></span>**7.7.1.3 Immediate Time Synchronization**

mission for each Time Base, where a Master Port belongs to.

returned timeBaseUpdateCounter has been changed.c

<span id="page-34-4"></span>**[SWS\_EthTSyn\_00145]**

<span id="page-34-1"></span>**7.7.1.2 Frame Debouncing**

<span id="page-34-3"></span>**[SWS\_EthTSyn\_00134]**

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

c

calculated preciseOriginTimestamp

Ethernet

<span id="page-35-0"></span>**[SWS\_EthTSyn\_00135]**

StbM, is set,

belonging to this Time Base.c

or StbM\_GetCurrentTime.

dIf

[Time](#page-127-0):

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

• [EthTSynImmediateTimeSync](#page-128-0) is set to TRUE

resp. timeBaseId has been changed

• and the timeBaseUpdateCounter[timeBaseId] for the updated Time Base

• and the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read from

EthTSyn shall trigger an immediate transmission of Time Synchronization messages

**Note:** The timeBaseStatus can be read from StbM by StbM\_GetTimeBaseStatus

In addition to the actual trigger condition for an immediate transmission (refer to [\[SWS\\_EthTSyn\\_00135\]](#page-35-0) above) the parameter [EthTSynCyclicMsgResumeTime](#page-127-0) needs to be considered for immediate transmission. Refer also to the trigger condition

Two main scenarios are relevant for configuration of [EthTSynCyclicMsgResume-](#page-127-0)

• With [EthTSynCyclicMsgResumeTime](#page-127-0) and [EthTSynGlobalTimeTxPeriod](#page-108-1) both being configured as zero, a single shot mode is achieved that is solely trig-

• With [EthTSynCyclicMsgResumeTime](#page-127-0) greater than [EthTSynGlobal-](#page-108-1)[TimeTxPeriod](#page-108-1) a hold-over scenario in a Time Gateway can be configured:

**–** While Timesync messages are received from the Time Master side, the Timesync messages on the sub-busses are only triggered by immediate transmission (cyclic transmission is suspended while cyclicMsgResume-

**–** If no Timesync messages from the Time Master side are received anymore and a timeout is detected, cyclic transmission takes over (cyclic transmission no longer suspended because cyclicMsgResumeCounter has elapsed)

**–** reception of Timesync messages from the Time Master side resumes, the Timesync messages on the sub-busses are again triggered by immediate transmission (cyclic transmission is again suspended by running

36 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

The debounceCounter as described in [Section](#page-22-0) [7.4](#page-22-0) has always to be considered.

for cyclic Timesync message transmissions (refer to [\[SWS\\_EthTSyn\\_00211\]](#page-31-2)).

gered by the change of the timeBaseUpdateCounter.

Counter is running)

cyclicMsgResumeCounter)

Ethernet

<span id="page-36-0"></span>**[SWS\_EthTSyn\_00137]**

dIf for a Time Domain:

<span id="page-36-2"></span>**[SWS\_EthTSyn\_00400]**

dWhile for a Time Domain:

<span id="page-36-3"></span>**[SWS\_EthTSyn\_00401]**

<span id="page-36-1"></span>**[SWS\_EthTSyn\_00139]**

on the debounceCounter.

Domain.c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

*Upstream requirements:* [RS\\_TS\\_20047](#page-17-4)

• [EthTSynImmediateTimeSync](#page-128-0) is set to TRUE,

[gResumeTime](#page-127-0) for the corresponding Time Domain.c

• cyclicMsgResumeCounter is greater than 0

mission by requesting either a SYNC message transmission.c

• and [EthTSynCyclicMsgResumeTime](#page-127-0) is greater than 0,

EthSyn shall set the counter cyclicMsgResumeCounter to [EthTSynCyclicMs-](#page-127-0)

EthTSyn shall discard cyclic Timesync message transmission requests for that Time

dWhile for a Time Domain the cyclicMsgResumeCounter is greater than 0, EthTSyn shall decrement the cyclicMsgResumeCounter of the corresponding Time Domain

dIf the cyclicMsgResumeCounter is decremented to 0 or below, EthTSyn shall resume within the same [EthTSyn\\_MainFunction](#page-75-6) call cyclic Timesync message trans-

Note: [\[SWS\\_EthTSyn\\_00139\]](#page-36-1) is to ensure, that the first cyclic transmission is requested in the same main function call in which also cyclicMsgResume-Counter reaches 0 (refer to term "earliest possible" main function call in [\[SWS\\_EthTSyn\\_00211\]](#page-31-2). Whether the message is actually transmitted depends also

37 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

by EthTSynMainFunctionPeriod on each invocation of EthTSyn\_MainFunction.c

• and an immediate SYNC message is successfully sent

Ethernet

<span id="page-37-0"></span>**7.7.1.4 Secure Time Synchronization**

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

using the StbMFreshnessValueId.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

ticated of Follow\_Up message,

cated FV by using the StbMFreshnessValueId.c

Time Domain.

<span id="page-37-1"></span>**[SWS\_EthTSyn\_00246]**

<span id="page-37-2"></span>**[SWS\_EthTSyn\_00247]**

<span id="page-37-3"></span>**[SWS\_EthTSyn\_00248]**

<span id="page-37-4"></span>**[SWS\_EthTSyn\_00249]**

<span id="page-37-5"></span>**[SWS\_EthTSyn\_00250]**

the full FV in ICV generation.c

eration.c

Refer to the chapter in StbM [\[2\]](#page-11-4) for the configuration details of FV referenced in each

dWhen the FV is referenced (refer [EthTSynIcvGenerationFvIdRef](#page-113-0), see link in note below) and the configured truncated FV length (StbMFreshnessValueTruncLength) is equal to FV length (StbMFreshnessValueLength) in StbM, the Time Master shall call the StbM\_GetTxFreshness Api in order to obtain the full FV by

dWhen the FV is referenced (refer [EthTSynIcvGenerationFvIdRef](#page-113-0)) and the configured truncated FV length (StbMFreshnessValueTruncLength) is less than FV length (StbMFreshnessValueLength) in StbM, the Time Master shall call the StbM\_GetTxFreshnessTruncData Api in order to obtain the full FV and the trun-

dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct of the AUTOSAR Sub-TLV: Time Authenticated with FV and use the full FV in ICV gen-

dIf StbM\_GetTxFreshnessTruncData returns E\_OK, the Time Master shall construct of the AUTOSAR Sub-TLV: Time Authenticated with truncated FV and use

dIf StbM\_GetTxFreshness or StbM\_GetTxFreshnessTruncData returns non-

38 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• stop the ICV generation (refer to chapter "ICV Generation", see link in note below) and accordingly set the ICV\_Flags in AUTOSAR Sub-TLV: Time Authen-

recoverable error code i.e, E\_NOT\_OK, the Time Master shall:

Ethernet

• call Det\_ReportRuntimeError with the parameter ErrorId := ETHT-

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE (refer

**Note:** Refer to the chapter in [\[8\]](#page-11-10) for the configuration details of CSM job used for ICV

dIf [EthTSynIcvGenerationBase](#page-111-1) for the Time Domain is configured to ICV\_MAC,

dIf [EthTSynIcvGenerationBase](#page-111-1) for the Time Domain is configured to ICV\_SIGNATURE, the Time Master shall call Csm\_SignatureGenerate to generate

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The CSM job used to generate the ICV can be configured to synchronous or asyn-

dIf the CSM job used to generate ICV is configured in synchronous behaviour, the Time

dIf Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK, the Time Master

39 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

the Time Master shall call Csm\_MacGenerate to generate the ICV value.c

SYN\_E\_FRESHNESSFAILURE (refer [\[SWS\\_EthTSyn\\_00144\]](#page-63-3)),

[\[SWS\\_EthTSyn\\_00261\]](#page-60-1))

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

it does not require further calls to Csm).

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

Master shall disable ICV generation timeout monitoring.c

shall start the [EthTSynIcvGenerationTimeout](#page-112-0).c

**Note:** Refer to chapter ICV Generation [7.7.3.4](#page-42-1)

c

generation.

<span id="page-38-0"></span>**[SWS\_EthTSyn\_00251]**

<span id="page-38-1"></span>**[SWS\_EthTSyn\_00252]**

the ICV value.c

chronous behaviour.

<span id="page-38-2"></span>**[SWS\_EthTSyn\_00253]**

<span id="page-38-3"></span>**[SWS\_EthTSyn\_00254]**

Ethernet

<span id="page-39-0"></span>**[SWS\_EthTSyn\_00255]**

<span id="page-39-1"></span>**[SWS\_EthTSyn\_00256]**

the time master shall:

c

[tionTimeout](#page-112-0)).c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

dIf one of the following conditions is true:

[thenticationBuildAttempts](#page-112-1),

Syn\_IcvGenerationIndication callback,

TLV: Time Authenticated of Follow\_Up message,

E\_NOT\_OK or KEY\_FAILURE,

[\[SWS\\_EthTSyn\\_00261\]](#page-60-1) )

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

ticated and transmit the Follow\_Up message.c

Sub-TLV: Time Authenticated.

<span id="page-39-2"></span>**[SWS\_EthTSyn\_00257]**

<span id="page-39-3"></span>**[SWS\_EthTSyn\_00258]**

StbM\_SPduTxConfirmation.c

dWhen the EthTSyn\_IcvGenerationIndication callback is called, the Time Master shall stop the running ICV generation timeout timer ([EthTSynIcvGenera-](#page-112-0)

• authentication build counter has reached the configuration value [EthTSynTxAu-](#page-112-1)

• the verification of the ICV has returned a non-recoverable error such as returning

• [EthTSynIcvGenerationTimeout](#page-112-0) expires before the notification of the EthT-

• stop the ICV generation and accordingly set the ICV\_Flags in AUTOSAR Sub-

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED (refer to

Note: If ICV generation failed, there is no need to include the FV in the AUTOSAR

dWith the notification of the EthTSyn\_IcvGenerationIndication callback, the Time Master shall add the generated ICV to AUTOSAR Sub-TLV: Time Authen-

dWhen a FV is referenced (refer [EthTSynIcvGenerationFvIdRef](#page-113-0)), the Time Master shall notify the successful transmission of the Follow\_Up message to FVM by calling

40 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-40-0"></span>**[SWS\_EthTSyn\_00402]**

<span id="page-40-1"></span>**[SWS\_EthTSyn\_00403]**

<span id="page-40-2"></span>**[SWS\_EthTSyn\_00404]**

<span id="page-40-3"></span>**[SWS\_EthTSyn\_00405]**

<span id="page-40-4"></span>**[SWS\_EthTSyn\_00406]**

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

the next call of the [EthTSyn\\_MainFunction](#page-75-6).c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

mented.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

[TxAuthenticationBuildAttempts](#page-112-1)).c

dFor every transmission of messages that contain the AUTOSAR Sub-TLV: Time Authenticated, EthTSyn shall maintain an authentication build counter (refer [EthTSyn-](#page-112-1)

dUpon the initial processing of messages that contain the AUTOSAR Sub-TLV: Time

dIf StbM\_GetTxFreshness or StbM\_GetTxFreshnessTruncData return recoverable error code (e.g., STBM\_E\_BUSY), the authentication build counter shall be incre-

dIf Csm\_MacGenerate or Csm\_SignatureGenerate return recoverable error code (e.g., E\_BUSY, QUEUE\_FULL), the authentication build counter shall be incremented.c

dIf building the authenticated message generation has failed and the authentication build counter has not yet reached the configuration value [EthTSynTxAuthentica](#page-112-1)[tionBuildAttempts](#page-112-1), the freshness attempt and ICV calculation shall be retried in

41 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Authenticated, the authentication build counter shall be set to 0.c

Ethernet

<span id="page-41-0"></span>**7.7.2 Link State and Transmission Mode**

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20051](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20051](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20051](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20051](#page-17-2)

<span id="page-41-1"></span>**7.7.3 Message Field Calculation and Assembling**

Refer to chapter CRC Calculation in [\[1\]](#page-11-3) for additional requirements.

dA transceiver link state change (notification call of [EthTSyn\\_TrcvLinkStateChg](#page-72-3)) from ETHTRCV\_LINK\_STATE\_ACTIVE to ETHTRCV\_LINK\_STATE\_DOWN resets the state machines for transmission and reception of Time Synchronization messages.c

dA transceiver link state change (notification call of [EthTSyn\\_TrcvLinkState-](#page-72-3)[Chg](#page-72-3)) from ETHTRCV\_LINK\_STATE\_DOWN to ETHTRCV\_LINK\_STATE\_ACTIVE (re-

dIf [EthTSyn\\_SetTransmissionMode](#page-67-3) is called and the parameter Mode equals ETHTSYN\_TX\_OFF, all transmit request from EthTSyn shall be omitted on this Ether-

dIf [EthTSyn\\_SetTransmissionMode](#page-67-3) is called and the parameter Mode equals ETHTSYN\_TX\_ON, all transmit request from EthTSyn on this Ethernet controller shall

Refer to chapter Message Field Calculation and Assembling in [\[1\]](#page-11-3) for additional re-

42 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

)starts the transmission and reception of Time Synchronization messages.c

<span id="page-41-4"></span>**[SWS\_EthTSyn\_00019]**

<span id="page-41-5"></span>**[SWS\_EthTSyn\_00020]**

<span id="page-41-6"></span>**[SWS\_EthTSyn\_00021]**

<span id="page-41-7"></span>**[SWS\_EthTSyn\_00022]**

be able to be transmitted.c

<span id="page-41-2"></span>**7.7.3.1 SGW Calculation**

<span id="page-41-3"></span>**7.7.3.2 CRC Calculation**

Refer to chapter SGW Calculation in [\[1\]](#page-11-3).

net controller.c

quirements.

Ethernet

<span id="page-42-4"></span>**[SWS\_EthTSyn\_00096]**

the CRC if configured.c

quirements.

<span id="page-42-1"></span>**7.7.3.4 ICV Generation**

<span id="page-42-3"></span>**[SWS\_EthTSyn\_00104]**

Refer to chapter ICV Generation in [\[1\]](#page-11-3).

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20072](#page-18-5)

dRefer to chapter Message Assembling in [\[1\]](#page-11-3).c

<span id="page-42-2"></span>**7.7.3.5 Message Assembling**

*Upstream requirements:* [RS\\_TS\\_20061](#page-18-2)

**7.7.3.2.1 AUTOSAR Sub-TLV: Time Secured**

**7.7.3.2.2 AUTOSAR Sub-TLV: Status secured**

**7.7.3.2.3 AUTOSAR Sub-TLV: UserData secured**

Refer to chapter AUTOSAR Sub-TLV: Time Secured in [\[1\]](#page-11-3).

Refer to chapter AUTOSAR Sub-TLV: Status secured in [\[1\]](#page-11-3).

Refer to chapter AUTOSAR Sub-TLV: UserData secured in [\[1\]](#page-11-3).

<span id="page-42-0"></span>**7.7.3.3 Sequence Counter (sequenceId) Calculation**

dThe function Crc\_CalculateCRC8H2F as defined in [\[9\]](#page-11-11) shall be used to calculate

Refer to chapter Sequence Counter (sequenceId) Calculation in [\[1\]](#page-11-3) for additional re-

43 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-43-0"></span>**7.7.3.6 Dynamic port configuration for Time Master and Time Slave**

dIf the parameter [EthTSynGlobalTimePortRole](#page-108-0) is set to DYNAMIC on any port, receiving a Sync message shall turn the respective reception port automatically into a Slave port. All remaining ports which are set as DYNAMIC shall turn as Master port.c

dIf Sync and Follow\_Up messages are not received on dynamically set to Slave port for HoldOverTime, then all the ports which are dynamically set to either Master or Slave

Note: This will stop transmission of Sync and Follow\_Up on dynamically set to Master

dIf Sync and Follow\_Up are not received on a Slave port for HoldOverTime, then all the ports which are set to TIME\_MASTER (dynamically or statically) shall stop trans-

Note: It does not matter whether the Slave port was dynamically or statically configured as TIME\_SLAVE; in any case transmission of Sync and Follow\_Up messages shall

44 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Note: Receiving Sync messages on different ports can cause inconsistencies.

<span id="page-43-3"></span>**[SWS\_EthTSyn\_00414]**

<span id="page-43-4"></span>**[SWS\_EthTSyn\_00415]**

*Status:* DRAFT

shall turn back to DYNAMIC.c

<span id="page-43-5"></span>**[SWS\_EthTSyn\_00416]**

*Status:* DRAFT

<span id="page-43-1"></span>**7.8 Acting as Time Slave**

<span id="page-43-2"></span>**7.8.1 Message processing**

In addition to the Follow\_Up message fields:

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20052,](#page-18-6) [RS\\_TS\\_20053](#page-18-7)

*Upstream requirements:* [RS\\_TS\\_20052,](#page-18-6) [RS\\_TS\\_20053](#page-18-7)

*Upstream requirements:* [RS\\_TS\\_20052,](#page-18-6) [RS\\_TS\\_20053](#page-18-7)

be stopped after HoldOverTime to prevent discontinuities.

Refer to chapter Acting as Time Slave in [\[1\]](#page-11-3) for additional requirements.

mission of Sync and Follow\_Up messages.c

port and allow for a seamless change-over of the Slave port.

Ethernet

• preciseOriginTimeStamp

(refer to [\[1\]](#page-11-3) in chapter Message Processing which are received by the Time Slave on the bus from the Time Master, this chapter defines and uses the following internal

• T1VLT: Ingress timestamp of SYNC message as captured by HW in the Ethernet

• T2: Global Time component of the Rx Time Tuple (equivalent to TG\_Rx in the

• T2VLT: Virtual Local Time component of the Rx Time Tuple (equivalent to TV\_Rx

• T3VLT: Current time read out from Ethernet controller hardware - used for corre-

• T4VLT: Current virtual local time in StbM - used for correlation of StbM local time

[Figure](#page-44-0) [7.2](#page-44-0) illustrates the flow of actions to calculate the Rx Time Tuple from the data that is received in the Sync and in the Follow\_Up messages. The diagram helps to understand the requirements in this chapter. Further details are given in sequence

<span id="page-44-0"></span>**Figure 7.2: Evaluate Timesync message**

45 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• TSRD: SYNC reception delay as difference between T3VLT and T1VLT.

variables for calculation of the Rx Time Tuple of a Synchronized Time Base:

controller or by SW in [EthTSyn\\_RxIndication](#page-70-3).

lation of StbM time and Ethernet HW clock.

• correctionField

StbM).

in the StbM).

diagram [Figure](#page-83-0) [9.5.](#page-83-0)

and Ethernet HW clock.

Ethernet

<span id="page-45-3"></span>**[SWS\_EthTSyn\_00412]**

<span id="page-45-4"></span>**[SWS\_EthTSyn\_00413]**

<span id="page-45-0"></span>**[SWS\_EthTSyn\_00128]**

<span id="page-45-1"></span>**[SWS\_EthTSyn\_00138]**

T2V LT = T1V LT )

<span id="page-45-2"></span>**[SWS\_EthTSyn\_00180]**

directly afterwards:

c

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

processed by the configured Slave port.c

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

PTR of the PDU identified by parameter [RxPduId](#page-70-4).c

[\[SWS\\_EthTSyn\\_00180\]](#page-45-2), [\[SWS\\_EthTSyn\\_00190\]](#page-46-1).c

dIf [EthTSynGlobalTimePortRole](#page-108-0) is set to TIME\_SLAVE or DYNAMIC, the Sync and Follow\_Up message shall be processed in [EthTSyn\\_RxIndica](#page-70-3)[tion](#page-70-3) according to requirements [\[SWS\\_EthTSyn\\_00128\]](#page-45-0), [\[SWS\\_EthTSyn\\_00138\]](#page-45-1),

dIf [EthTSynGlobalTimePortRole](#page-108-0) is set to TIME\_SLAVE, no other port shall accept the Sync and Follow\_Up messages, i.e., time synchronization messages are only

**Note:** For [\[SWS\\_EthTSyn\\_00412\]](#page-45-3) and [\[SWS\\_EthTSyn\\_00413\]](#page-45-4): When configuring

dIf [EthTSynHardwareTimestampSupport](#page-92-0) is set to TRUE, when [EthTSyn\\_-](#page-70-3) [RxIndication](#page-70-3) is called on ingress of a Sync message, then the EthTSyn shall retrieve the ingress time stamp T1VLT from the meta data item of type TIMETUPLE\_TYPE\_

dOn invocation of [EthTSyn\\_RxIndication](#page-70-3) for the Sync message and if [EthTSyn-](#page-92-0)[HardwareTimestampSupport](#page-92-0) is set to TRUE and if the StbM does use the Ethernet

• The T2V LT part of the Rx Time Tuple shall be set to the value of T1V LT (i.e.,

dOn invocation of [EthTSyn\\_RxIndication](#page-70-3) and if [EthTSynHardwareTimestamp-](#page-92-0)

46 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• Immediately establish a protection against interruptions and run the next step

hardware counter as Virtual Local Time Source for the Time Base:

[Support](#page-92-0) is set to FALSE the following sequence shall be applied:

• The Sync reception delay TSRD shall be set to 0

more than one Slave port for the same Time Domain, inconsistencies may arise.

Ethernet

• Retrieve the reference time T1V LT for the Sync message via StbM\_GetCur-

The T2V LT part of the Rx Time Tuple shall be set to the value of T1V LT (i.e., T2V LT =

Note: Immediately protecting against interruptions means that there shall be no frame checks before. If called in context of the Rx interrupt with interrupt nesting disabled, protection against interruptions is implicitly done by the controller. Once the interrupts are locked, it is ok to check whether the received message is a Sync message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., SC validation) shall be done before taking the snapshot. Once the snapshot has been taken it is ok to remove the protection against interruptions and to make the necessary validations. This means that a snapshot of the Virtual Local Time shall be taken even

dOn invocation of [EthTSyn\\_RxIndication](#page-70-3), a reference time shall be retrieved on reception of the Sync message if [EthTSynHardwareTimestampSupport](#page-92-0) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local

• the current time of the Ethernet hardware counter shall be retrieved via via parameter currentTimeTuplePtr ->timestampClockValue of EthIf\_GetCurrentTimeTuple from the EthIf and converted to the Virtual Local Time T3V LT

• the current value of the Virtual Local Time of the Time Base shall be retrieved as

• the Sync reception delay TSRD shall be calculated as T3V LT - T1V LT .

47 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

if the succeeding validations fail and thus making the snapshot superfluous.

Time Source for the Time Base by applying the following sequence:

• Protect the following two steps against interuptions:

T4V LT via StbM\_GetCurrentVirtualLocalTime.

• T2VLT shall be calculated as T4VLT - TSRD.

dWhen a valid Follow-Up message is received,

• calculate T2 by adding the values

rentVirtualLocalTime from the StbM

T1V LT ). The Sync reception delay TSRD shall be set to 0.

c

c

<span id="page-46-1"></span>**[SWS\_EthTSyn\_00190]**

<span id="page-46-0"></span>**[SWS\_EthTSyn\_00052]**

the EthTSyn shall

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

• The protection against interruptions may be removed now.

Ethernet

**–** preciseOriginTimestamp (from the Follow-Up message),

**–** Pdelay (calculated according to [\[SWS\\_EthTSyn\\_00264\]](#page-27-3))

• and forward the resulting Rx Time Tuple [T2;T2V LT ] to the StbM module via

Note: The Pdelay value is not influenced significantly by a RateRatio acc to [\[4\]](#page-11-6) Note-2

• configuration parameter [EthTSynRateRatioEnable](#page-125-0) is set to TRUE

• and a new valid Follow-Up message has been received,

**–** rateDeviationValue = (rateRatio - 1) \* 2<sup>41</sup>

• and set rateDeviationStatus to ETH\_RATE\_OK.

• set rateDeviationStatus to ETH\_RATE\_EXCEEDED.

• and a valid neighborRateRatio has been calculated (refer to

then EthTSyn shall calculate in the next main function the rateRatio as given in

dIf a rateRatio has been successfully calculated (refer to [\[SWS\\_EthTSyn\\_00266\]](#page-47-0)), then when calling StbM\_BusSetGlobalTime, EthTSyn shall set parameter mea-

If the calculated rate deviation value exceeds the value range of rateDeviationVa-

• set rateDeviationValue to SINT32\_MIN or SINT32\_MAX, respectively.

48 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**–** and then truncate rateDeviationValue to the next smaller signed integer

**–** correctionField (from the Follow-Up message),

StbM\_BusSetGlobalTime

of chapter "computePropTime():".

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

[\[SWS\\_EthTSyn\\_00263\]](#page-27-2))

<span id="page-47-0"></span>**[SWS\_EthTSyn\_00266]**

PRS\_TS\_00261 in [\[1\]](#page-11-3).c

<span id="page-47-1"></span>**[SWS\_EthTSyn\_00267]**

lue, then EthTSyn shall

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

sureDataPtr->rateDeviation as follows:

• calculate rateDeviationValue as

c

dIf

Ethernet

**Note:** According to [\[4,](#page-11-6) IEEE 802.1 AS] assumption is that the fractional value of the rate deviation is within the range [-(2-10 - 2-41), 2-10 - 2-41], i.e., approximately [-9.766 \*

dIf a rateRatio has not yet been successfully calculated (refer to [\[SWS\\_EthTSyn\\_00266\]](#page-47-0)), then when calling StbM\_BusSetGlobalTime, EthTSyn

dWhen calling StbM\_BusSetGlobalTime, EthTSyn shall pass the current linkDelay value (refer [\[SWS\\_EthTSyn\\_00264\]](#page-27-3)) by the parameter measureDataPtr->

dWhen providing a new Global Time tuple to the StbM via StbM\_BusSetGlobalTime, EthTSyn shall set the SYNC\_TO\_GATEWAY bit in timeBaseStatus (structure member, which is referenced by the parameter timeTuplePtr), according to the SGW value (refer

dIf [EthTSynMessageCompliance](#page-94-0) is either set to TRUE or if [EthTSynRxSub-](#page-137-0)[TLVUserData](#page-137-0) is set to FALSE, EthTSyn shall pass a NULL pointer as parameter

dOn invocation of [EthTSyn\\_GetProtocolParam](#page-69-3) EthTSyn shall return the following values received in the latest Follow\_Up information TLV via argument protocolParam:

49 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

to [PRS\_TS\_00156]). The remaining status bits shall be set to 0.c

shall set parameter measureDataPtr->rateDeviation as follows:

• and rateDeviationStatus to ETH\_RATE\_NOT\_AVAILABLE.

c

c

10-4, 9.766 \* 10-4].

<span id="page-48-0"></span>**[SWS\_EthTSyn\_00268]**

<span id="page-48-2"></span>**[SWS\_EthTSyn\_00150]**

pathDelay to the StbM.c

<span id="page-48-1"></span>**[SWS\_EthTSyn\_00129]**

<span id="page-48-3"></span>**[SWS\_EthTSyn\_00230]**

<span id="page-48-4"></span>**[SWS\_EthTSyn\_00227]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

• rateDeviationValue to 0

*Upstream requirements:* [RS\\_TS\\_20058](#page-18-8)

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

*Upstream requirements:* [RS\\_TS\\_20062](#page-18-3)

*Upstream requirements:* [RS\\_TS\\_20069](#page-18-4)

UserData of StbM\_BusSetGlobalTime.c

Ethernet

• cumulativeScaledRateOffset

• scaledLastGmFreqChange

<span id="page-49-0"></span>**7.8.1.1 Runtime Error detection**

*Upstream requirements:* [RS\\_TS\\_20051](#page-17-2)

<span id="page-49-3"></span>**[SWS\_EthTSyn\_00146]**

<span id="page-49-1"></span>**7.8.1.2 Frame Debouncing**

<span id="page-49-4"></span>**[SWS\_EthTSyn\_00232]**

[\[SWS\\_EthTSyn\\_00261\]](#page-60-1) )c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

<span id="page-49-2"></span>**7.8.1.3 Secure Time Synchronization**

quirements.

Time Domain.

Member protocolType of argument protocolParam shall be set to STBM\_TIMESYNC\_

dIf [EthTSynMasterSlaveConflictDetection](#page-93-0) is set to TRUE and if the Time Slave receives a Sync frame with different sourcePortIdentity (i.e., different MAC addresses), it shall report a runtime error by calling Det\_ReportRuntimeError with error code

Refer to chapter Frame Debouncing in PRS-TimeSyncProtocol [\[1\]](#page-11-3) for additional re-

d. During the [EthTSynGlobalTimeRxDebounceTime](#page-101-0), if the sequence is reset, then the Time Slave shall call IdsM\_SetSecurityEventWithContextData with the parameters EventId := SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR ( refer to

Refer to the chapter in StbM [\[2\]](#page-11-4) for the configuration details of FV referenced in each

50 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

ETHTSYN\_E\_TSCONFLICT and discard the received Sync frame.c

• gmTimeBaseIndicator

• lastGmPhaseChange

ETHERNETc

Ethernet

<span id="page-50-0"></span>**[SWS\_EthTSyn\_00233]**

Freshness Value by using

[tionFvIdRef](#page-116-0)

low\_Up message

[cationFvIdRef](#page-116-0)

<span id="page-50-1"></span>**[SWS\_EthTSyn\_00234]**

<span id="page-50-2"></span>**[SWS\_EthTSyn\_00236]**

verification.c

sage,

Time Slave shall :

c

dIf

the Follow\_Up message

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

dWhen the FV is referenced (refer [EthTSynIcvVerificationFvIdRef](#page-116-0)), FVL is greater than 0 and 'ICV with FV' bit is set in ICV\_Flags of received Follow\_Up message, the Time Slave shall call the StbM\_GetRxFreshness Api in order to obtain the

• the StbMFreshnessValueId from the reference [EthTSynIcvVerifica-](#page-116-0)

• the StbMTruncatedFreshnessValue as received in the FV field of the Fol-

• the StbMTruncatedFreshnessValueLength as received in the FVL field of

• the StbMAuthVerifyAttempts as the number of failed verification attempt

• the StbMFreshnessValueLength from the reference [EthTSynIcvVerifi-](#page-116-0)

dIf StbM\_GetRxFreshness returns E\_OK, the Time Slave shall use the FV in ICV

• StbM\_GetRxFreshness returns non-recoverable error code (e.g., E\_NOT\_OK)

the ICV verification of received Follow\_Up message is considered to be failed, and the

and discard the received Follow\_Up message,

SYN\_E\_FRESHNESSFAILURE (refer [\[SWS\\_EthTSyn\\_00144\]](#page-63-3)),

• or FVL == 0 and ICV with FV bit is set in ICV\_Flags of received Follow\_Up mes-

• stop the ICV verification (refer to chapter "ICV Verification". see link in note below)

• call Det\_ReportRuntimeError with the parameter ErrorId := ETHT-

51 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

counts for the current message (ICV verification attempt counter)

Ethernet

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE ( refer to

Refer to the chapter in [\[8\]](#page-11-10) for the configuration details of CSM job used for ICV verifi-

dIf [EthTSynIcvVerificationBase](#page-115-0) for the Time Domain is configured to ICV\_MAC,

dIf [EthTSynIcvVerificationBase](#page-115-0) for the Time Domain is configured to ICV\_SIGNATURE, the Time Slave shall call Csm\_SignatureVerify to verify the ICV

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The CSM job used to generate the ICV can be configured to synchronous or asyn-

dThe ICV verification timeout observation is disabled, when the CSM job to verify ICV is configured in synchronous behaviour. In this case, the [EthTSynIcvVerifica-](#page-115-1)

dIf Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK, the Time Slave shall

52 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

the Time Slave shall call Csm\_MacVerify to verify the ICV value.c

[\[SWS\\_EthTSyn\\_00261\]](#page-60-1) )

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

it does not require further calls to Csm).

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

start the [EthTSynIcvVerificationTimeout](#page-115-1).c

[tionTimeout](#page-115-1) shall be set to 0.c

<span id="page-51-0"></span>**[SWS\_EthTSyn\_00237]**

<span id="page-51-1"></span>**[SWS\_EthTSyn\_00238]**

c

cation.

value.c

Note: [7.8.2.4](#page-55-1)

chronous behaviour.

<span id="page-51-2"></span>**[SWS\_EthTSyn\_00239]**

<span id="page-51-3"></span>**[SWS\_EthTSyn\_00240]**

Ethernet

<span id="page-52-0"></span>**[SWS\_EthTSyn\_00241]**

<span id="page-52-1"></span>**[SWS\_EthTSyn\_00242]**

<span id="page-52-2"></span>**[SWS\_EthTSyn\_00243]**

the time slave shall:

c

Note: [7.8.2.4](#page-55-1)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

dIf one of the following conditions is true:

SynIcvVerificationAttempts,

[\[SWS\\_EthTSyn\\_00261\]](#page-60-1) )

E\_NOT\_OK or KEY\_FAILURE,

Syn\_IcvVerificationIndication callback,

and discard the received Follow\_Up message,

[RxAuthenticationBuildAttempts](#page-116-1),

authentication build counter for this Follow\_Up message.c

the [EthTSyn\\_IcvVerificationIndication](#page-74-4) callback.c

dIf Csm\_MacVerify or Csm\_SignatureVerify returns recoverable error code (e.g., CRYPTO\_E\_BUSY, CRYPTO\_QUEUE\_FULL), the current verification of received Follow\_Up message is considered to be failed , and the Time Slave shall increment the

dThe [EthTSynIcvVerificationTimeout](#page-115-1) shall be stopped with the notification of

• the authentication build counter has reached the configuration value [EthTSyn-](#page-116-1)

• the ICV verification attempt counter has reached the configuration value EthT-

• the verification of the ICV has returned a non-recoverable error such as returning

• EthTSynIcvVerificationTimeout expires before the notification of the EthT-

• stop the ICV verification (refer to chapter ICV Verification, see link in note below)

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED ( refer to

53 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-53-0"></span>**[SWS\_EthTSyn\_00407]**

<span id="page-53-1"></span>**[SWS\_EthTSyn\_00408]**

<span id="page-53-2"></span>**[SWS\_EthTSyn\_00409]**

ICV shall be executed.c

<span id="page-53-3"></span>**[SWS\_EthTSyn\_00410]**

<span id="page-53-4"></span>**[SWS\_EthTSyn\_00411]**

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

the next call of the [EthTSyn\\_MainFunction](#page-75-6).c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

tion build counter shall be set to 0.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

[tempts](#page-116-1)).c

*Status:* DRAFT

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

dFor every reception of messages that require ICV verification, EthTSyn shall maintain an authentication build counter (refer [EthTSynRxAuthenticationBuildAt-](#page-116-1)

dUpon the initial processing of messages that require ICV verification, the authentica-

dIf StbM\_GetRxFreshness returns recoverable error code (e.g., STBM\_E\_BUSY), the authentication build counter shall be incremented and no attempt for verification of the

dIf building the authenticated message verification has failed and the authentication build counter has not yet reached the configuration value [EthTSynRxAuthentica](#page-116-1)[tionBuildAttempts](#page-116-1), the freshness attempt and ICV verification shall be retried in

dIf the verification of the ICV could be successfully executed but the verification failed (e.g. the MAC verification has failed or the key was invalid), the ICV verification attempt counter shall be incremented and the authentication build counter shall be set to 0.c

Note: Resetting the authentication build counter shall prevent to drop the authentication

54 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

process too early even though ICV verification attempts are still possible.

Ethernet

<span id="page-54-4"></span>**[SWS\_EthTSyn\_00244]**

<span id="page-54-5"></span>**[SWS\_EthTSyn\_00245]**

tion and Disassembling.

<span id="page-54-1"></span>**7.8.2.1 SGW Calculation**

<span id="page-54-2"></span>**7.8.2.2 CRC Validation**

<span id="page-54-3"></span>**[SWS\_EthTSyn\_00111]**

the CRC if configured.c

Refer to chapter SGW Calculation in [\[1\]](#page-11-3).

*Upstream requirements:* [RS\\_TS\\_20061](#page-18-2)

**7.8.2.2.1 AUTOSAR Sub-TLV: Time Secured**

Refer to chapter AUTOSAR Sub-TLV: Time Secured in [\[1\]](#page-11-3).

sage.c

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

<span id="page-54-0"></span>**7.8.2 Message Field Validation and Disassembling**

dWhen the [EthTSyn\\_IcvVerificationIndication](#page-74-4) callback is called and ICV verification result is successful, the Time Slave shall accept the Follow\_Up message

dWhen the [EthTSyn\\_IcvVerificationIndication](#page-74-4) callback is called and ICV verification result is unsuccessful, the Time Slave shall discard the Follow\_Up mes-

Additional content to this chapter can be found in [\[1\]](#page-11-3) in chapter Message Field Valida-

dThe function Crc\_CalculateCRC8H2F as defined in [\[9\]](#page-11-11) shall be used to calculate

55 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Refer to chapter CRC Calculation in [\[1\]](#page-11-3) for additional requirements.

and call StbM\_BusSetGlobalTime to forward the global time to StbM.c

Ethernet

**7.8.2.2.2 AUTOSAR Sub-TLV: Status secured**

**7.8.2.2.3 AUTOSAR Sub-TLV: UserData secured**

<span id="page-55-0"></span>**7.8.2.3 Sequence Counter (sequenceId) Validation**

<span id="page-55-1"></span>**7.8.2.4 ICV Verification**

<span id="page-55-3"></span>**7.9 Time Recording**

<span id="page-55-4"></span>**7.9.1 Time Validation**

<span id="page-55-5"></span>**[SWS\_EthTSyn\_00212]**

<span id="page-55-6"></span>**[SWS\_EthTSyn\_00213]**

set to TRUE.c

dIf

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

<span id="page-55-2"></span>**7.8.2.5 Message Disassembling**

Refer to chapter Message Disassembling in [\[1\]](#page-11-3).

Refer to chapter AUTOSAR Sub-TLV: Status secured in [\[1\]](#page-11-3).

Refer to chapter AUTOSAR Sub-TLV: UserData secured in [\[1\]](#page-11-3).

chronization Protocol Specification[\[1\]](#page-11-3) for additional requirements.

Refer to chapter ICV Verification in PRS-TimeSyncProtocol [\[1\]](#page-11-3).

• [EthTSynTimeValidationSupport](#page-95-0) is enabled and

Refer to chapter Sequence Counter (sequenceId) Validation in AUTOSAR Time Syn-

dThe EthTSyn shall support Time Validation, if [EthTSynTimeValidationSupport](#page-95-0)

• [EthTSynEnableTimeValidation](#page-107-0) for the Time Domain is enabled,

56 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

EthTSyn shall do time recording for Time Validation for that Time Domainc

Ethernet

<span id="page-56-1"></span>**[SWS\_EthTSyn\_00214]**

<span id="page-56-2"></span>**[SWS\_EthTSyn\_00215]**

c

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

[SWS\_EthTSyn\_00127]),

by the parameter measureDataPtr.c

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

<span id="page-56-0"></span>**[SWS\_EthTSyn\_00216]**

dIf

(refer to [SWS\_EthTSyn\_00188])

dIf time recording for Time Validation is enabled for a Master Port Domain of a Time

the EthTSyn shall call StbM\_EthSetMasterTimingData upon successful transmis-

dUpon invocation of StbM\_EthSetMasterTimingData (refer to [SWS\_Eth

• the Virtual Local Time T2V LT sampled on egress of the Sync message (refer to

• the preciseOriginTimestamp as copied to the Follow\_Up message and

• time recording for Time Validation is enabled for a Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetSlaveTimingData upon successful reception of a

StbM\_EthSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

Note: StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[2\]](#page-11-4)), which is required by StbM\_EthSetSlaveTimingData).

57 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Domain (refer to [SWS\_EthTSyn\_00212] and [SWS\_EthTSyn\_00213])

sion of a Sync message (refer to EthTSyn TimesyncSequence)

Note: EthTSyn TimesyncSequence is shown in [Figure](#page-79-1) [9.2](#page-79-1)

TSyn\_00214]) the EthTSyn shall pass the following parameters

• the sourcePortIdentity as sent in the Sync message and

• the correctionField as copied to the Follow\_Up message

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

FollowUp message (refer to EthTSyn TimesyncSequence)

Note: EthTSyn TimesyncSequence is shown in [Figure](#page-79-1) [9.2](#page-79-1)

• EthTSyn is configured as Time Slave for that Time Domain

• the sequenceId of the sent Sync message,

Ethernet

<span id="page-57-1"></span>**[SWS\_EthTSyn\_00217]**

The struct members

shall be passed as 0.c

<span id="page-57-2"></span>**[SWS\_EthTSyn\_00218]**

PdelaySequence).c

dIf

values

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

[SWS\_EthTSyn\_00128]),

• the current value of the Pdelay

to the function by the parameter measureDataPtr.

dUpon invocation of StbM\_EthSetSlaveTimingData EthTSyn shall pass following

• the Virtual Local Time T1V LT sampled on ingress of the Sync message (refer to

• the sourcePortIdentity received in the Follow\_Up message and

• the preciseOriginTimestamp received in the Follow\_Up message

Note: The EthTSyn passes 0 to avoid undefined values. The StbM will calculate the structure members referenceLocalTimestamp and referenceGlobalTimestamp based

• time recording for Time Validation is enabled for a Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_GetCurrentTime to retrieve a Time Tuple [TrefP DResponder; TV LT\_refP DResponder] before sending the Pdelay\_Resp message (refer to EthTSyn

Note: The Time Tuple [TrefP DResponder; TV LT\_refP DResponder] will be used for coherent conversion of t2 or requestReceiptTimestamp and t3 or responseOrigin-

58 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

• and EthTSyn is configured as Time Master for that Time Domain

• the correctionField received in the Follow\_Up message and

• the sequenceId received in the Follow\_Up message,

• measureDataPtr->referenceLocalTimestamp and

• measureDataPtr->referenceGlobalTimestamp

on the Synclocal Time Tuple (refer to SWS\_StbM\_00471 in [\[2\]](#page-11-4)).

EthTSyn\_00212] and [SWS\_EthTSyn\_00213])

<span id="page-57-0"></span>**7.9.1.1 Recording of Pdelay Measurement**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

Ethernet

Timestamp into Global Time values, i.e., of instances in Virtual Local Time values into

• time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetPdelayResponderData after the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up

• and EthTSyn is configured as Time Master for that Time Domain

Note: EthTSyn PdelaySequence is shown in [Figure](#page-80-1) [9.3](#page-80-1)

EthTSyn\_00212] and [SWS\_EthTSyn\_00213])

Note: EthTSyn PdelaySequence is shown in [Figure](#page-80-1) [9.3](#page-80-1)

dThe Time Master shall pass the following parameters

• the sequenceId of the received Pdelay\_Req message and

• t2 (refer to [\[SWS\\_EthTSyn\\_00160\]](#page-26-2), [\[SWS\\_EthTSyn\\_00124\]](#page-26-1))

• the sourcePortIdentity of the received Pdelay\_Req message,

• the sourcePortIdentity of the sent Pdelay\_Resp message

• t3 (refer to [\[SWS\\_EthTSyn\\_00159\]](#page-25-3) , [\[SWS\\_EthTSyn\\_00122\]](#page-25-1)) and

• the sampled reference Time Tuple [TrefP DResponder; TV LT\_refP DResponder] (refer to

to StbM\_EthSetPdelayResponderData upon invocation by the parameter measure

dIf time recording for Time Validation is enabled for the Time Domain (refer to [\[SWS\\_EthTSyn\\_00212\]](#page-55-5) and [\[SWS\\_EthTSyn\\_00213\]](#page-55-6)), the Time Slave shall call StbM\_GetCurrentTime to retrieve a Time Tuple [TrefP DInitiator; TV LT\_refP DInitiator] before sending the pDelay\_Req message (refer to EthTSyn PdelaySequence).c

59 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

message (refer to EthTSyn PdelaySequence).c

instances in Global Time.

<span id="page-58-0"></span>**[SWS\_EthTSyn\_00219]**

<span id="page-58-1"></span>**[SWS\_EthTSyn\_00220]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

[\[SWS\\_EthTSyn\\_00218\]](#page-57-2))

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

<span id="page-58-2"></span>**[SWS\_EthTSyn\_00223]**

DataPtr.c

dIf

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

Ethernet

Note: The Time Tuple Tuple [TrefP DInitiator; TV LT\_refP DInitiator] will be used for coherent

• time recording for Time Validation is enabled for the Time Domain (refer to

EthTSyn shall call StbM\_EthSetPdelayInitiatorData after the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up mes-

conversion of t1 and t4 from Virtual Local Time values into Global Time values.

Note: EthTSyn PdelaySequence is shown in [Figure](#page-80-1) [9.3](#page-80-1)

[\[SWS\\_EthTSyn\\_00212\]](#page-55-5) and [\[SWS\\_EthTSyn\\_00213\]](#page-55-6)) and

• EthTSyn is configured as Time Slave for that Time Domain

<span id="page-59-0"></span>**[SWS\_EthTSyn\_00221]**

<span id="page-59-1"></span>**[SWS\_EthTSyn\_00222]**

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

dIf

*Upstream requirements:* [RS\\_TS\\_00034](#page-17-5)

sage (refer to EthTSyn PdelaySequence ).c

Note: EthTSyn PdelaySequence is shown in [Figure](#page-80-1) [9.3](#page-80-1)

• the sequenceId of the sent Pdelay\_Req message,

• the sourcePortIdentity of the sent Pdelay\_Req message,

• the sourcePortIdentity of the received Pdelay\_Resp message

• the requestReceiptTimestamp from the Pdelay\_Resp message,

• the responseOriginTimestamp from the Pdelay\_Resp\_Follow\_Up mes-

• the sampled reference Time Tuple [TrefP DInitiator; TV LT\_refP DInitiator] (refer

to StbM\_EthSetPdelayInitiatorData upon invocation by the parameter mea-

60 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

dThe Time Slave shall pass the following parameters

• t1 (refer to [\[SWS\\_EthTSyn\\_00013\]](#page-24-0)),

t4 (refer to[\[SWS\\_EthTSyn\\_00049\]](#page-27-0)),

[\[SWS\\_EthTSyn\\_00223\]](#page-58-2))

sage,

sureDataPtr.c

Ethernet

<span id="page-60-0"></span>**7.10 Security Events**

*Upstream requirements:* [SRS\\_BSW\\_00489](#page-19-0)

together with their trigger conditions.

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-6)

*Status:* DRAFT

SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_

**ICV\_GENERATION\_FAILED** *Status:* DRAFT

*ID* 73

*Context Data Version* 1

GlobalTimeDomainId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-6)

*SEV Name SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED*

*Description* ICV generation for a Follow\_Up message failed.

*Context Data Data Type Allowed Values*

d

c

d

c

AVAILABLE

<span id="page-60-1"></span>**[SWS\_EthTSyn\_00261] Security events for EthTSyn**

dIf security event reporting has been enabled for the EthTSyn module ( [EthTSynEn](#page-91-0)[ableSecurityEventReporting](#page-91-0) is set to true) the respective security events shall

The following table lists the security events which are standardized for the EthTSyn

*Name Description ID* SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED ICV generation for a Follow\_Up message failed. 73 SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED ICV verification of a received Follow\_Up message failed. 74

SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR Failed to receive correct sequence of SYNC and FUP from

The following tables lists the security events together with their context data.

<span id="page-60-2"></span>**[SWS\_EthTSyn\_92000] Security event context data definition: SEV\_TSYN\_ETH\_**

61 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Timeout).

Failed to get freshness value from FvM. 75

the TimeMaster within (EthTSynGlobalTimeFollowUp

be reported to the IdsM [\[10\]](#page-11-12) via the interfaces defined in BSWGeneral [\[3\]](#page-11-5).c

<span id="page-60-3"></span>**[SWS\_EthTSyn\_00231]**

Ethernet

76

<span id="page-61-0"></span>**[SWS\_EthTSyn\_92001] Security event context data definition: SEV\_TSYN\_ETH\_**

<span id="page-61-1"></span>**[SWS\_EthTSyn\_92002] Security event context data definition: SEV\_TSYN\_ETH\_**

<span id="page-61-2"></span>**[SWS\_EthTSyn\_92003] Security event context data definition: SEV\_TSYN\_ETH\_**

*Description* Failed to receive correct sequence of SYNC and FUP from the TimeMaster within (EthTSyn

62 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**ICV\_VERIFICATION\_FAILED** *Status:* DRAFT

*ID* 74

*Context Data Version* 1

GlobalTimeDomainId uint8

*ID* 75

*Context Data Version* 1

GlobalTimeDomainId uint8

**MSG\_SEQUENCE\_ERROR** *Status:* DRAFT

*ID* 76

*Context Data Version* 1

GlobalTimeDomainId uint8

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-6)

**FRESHNESS\_NOT\_AVAILABLE** *Status:* DRAFT

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-6)

d

c

d

c

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-17-6)

*SEV Name SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE*

*Context Data Data Type Allowed Values*

*SEV Name SEV\_TSYN\_ETH\_MSG\_SEQUENCE\_ERROR*

*Context Data Data Type Allowed Values*

GlobalTimeFollowUpTimeout).

*Description* Failed to get freshness value from FvM.

*Description* ICV verification of a received Follow\_Up message failed.

Ethernet

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-11-5) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

dOn errors and exceptions, the EthTSyn module shall not modify its current module

The detection of development errors is configurable (refer [EthTSynDevErrorDe-](#page-90-0)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00385,](#page-19-3) [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_-](#page-19-4)

<span id="page-62-3"></span>**[SWS\_EthTSyn\_00030] Definiton of development errors in module EthTSyn**

*Type of error Related error code Error value* API service used in un-initialized state ETHTSYN\_E\_UNINIT 0x20 EthTSyn initialization failed ETHTSYN\_E\_INIT\_FAILED 0x21 API called with invalid controller index ETHTSYN\_E\_CTRL\_IDX 0x22 API called with invalid pointer ETHTSYN\_E\_PARAM\_POINTER 0x23 API called with invalid parameter ETHTSYN\_E\_PARAM 0x24

63 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-62-0"></span>**7.11 Error Classification**

the respective subsections below.

*Upstream requirements:* [RS\\_TS\\_20051,](#page-17-2) [SRS\\_BSW\\_00323](#page-19-1)

<span id="page-62-5"></span><span id="page-62-4"></span>[00406](#page-19-4)

state but shall simply report the error event.c

<span id="page-62-2"></span>**[SWS\_EthTSyn\_00029]**

<span id="page-62-1"></span>**7.11.1 Development Errors**

BSW modules.

[tect](#page-90-0)).

d

c

Ethernet

<span id="page-63-0"></span>**7.11.2 Runtime Errors**

<span id="page-63-1"></span>**7.11.3 Production Errors**

No Production Errors defined.

<span id="page-63-2"></span>**7.11.4 Extended Production Errors**

No Extended Production Errors defined.

d

c

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-19-3)

<span id="page-63-3"></span>**[SWS\_EthTSyn\_00144] Definiton of runtime errors in module EthTSyn**

*Type of error Related error code Error value* Time Master conflict ETHTSYN\_E\_TMCONFLICT 0x01 Time Slave conflict ETHTSYN\_E\_TSCONFLICT 0x02 No FV available from the FVM ETHTSYN\_E\_FRESHNESSFAILURE 0x03

64 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-64-0"></span>**8 API specification**

In this section all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Csm\_Type.h Crypto\_ResultType

Rte\_StbM\_Type.h StbM\_PortIdType

Rte\_StbM\_Type.h StbM\_ProtocolParamType

StbM.h StbM\_VirtualLocalTimeType

65 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeSyncType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20059](#page-18-9)

*Module Header File Imported Type*

EthSwt Eth\_GeneralTypes.h EthSwt\_MgmtInfoType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

<span id="page-64-3"></span>**[SWS\_EthTSyn\_00031] Definition of imported datatypes of module EthTSyn**

Rte\_Csm\_Type.h Crypto\_OperationModeType

Eth.h Eth\_RateDeviationStatusType (draft) Eth.h Eth\_RateDeviationType (draft) Eth\_GeneralTypes.h Eth\_TimeStampQualType (obsolete)

Eth\_GeneralTypes.h Eth\_TimeStampType (obsolete)

Rte\_StbM\_Type.h StbM\_EthTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_EthTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_PdelayInitiatorMeasurementType Rte\_StbM\_Type.h StbM\_PdelayResponderMeasurementType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

<span id="page-64-2"></span>**8.1.1 Imported types**

<span id="page-64-1"></span>**8.1 API**

d

Comtype

Csm

Eth

StbM

c

Ethernet

<span id="page-65-0"></span>**8.1.2 Type definitions**

d

c

d

c

*Elements*

<span id="page-65-1"></span>**8.1.2.1 EthTSyn\_ConfigType**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Name* EthTSyn\_ConfigType

<span id="page-65-5"></span>implementation specific *Type* –

specification.

<span id="page-65-2"></span>**8.1.2.2 EthTSyn\_TransmissionModeType**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Kind* Enumeration

*Available via* EthTSyn.h

*Name* EthTSyn\_TransmissionModeType

*Comment* –

*Kind* Structure

*Available via* EthTSyn.h

<span id="page-65-3"></span>**[SWS\_EthTSyn\_00032] Definition of datatype EthTSyn\_ConfigType**

*Description* This is the base type for the configuration of the Global Time Synchronization over Ethernet. A

<span id="page-65-4"></span>**[SWS\_EthTSyn\_00033] Definition of datatype EthTSyn\_TransmissionModeType**

<span id="page-65-6"></span>ETHTSYN\_TX\_ON 0x01 Transmission Enabled

66 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

*Range* ETHTSYN\_TX\_OFF 0x00 Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

pointer to an instance of this structure will be used in the initialization of the Global Time Synchronization over Ethernet. The content of this structure is defined in chapter 10 Configuration

Ethernet

<span id="page-66-0"></span>**8.1.3 Function definitions**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Syntax* void EthTSyn\_Init (

)

*Service Name* EthTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

See section [7.1.1](#page-20-2) for details.

<span id="page-66-2"></span>**8.1.3.2 EthTSyn\_GetVersionInfo**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Service Name* EthTSyn\_GetVersionInfo

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* void EthTSyn\_GetVersionInfo (

<span id="page-66-3"></span>**[SWS\_EthTSyn\_00035] Definition of API function EthTSyn\_Init**

<span id="page-66-5"></span>[const EthTSyn\\_ConfigType\\*](#page-65-5) configPtr

<span id="page-66-4"></span>**[SWS\_EthTSyn\_00036] Definition of API function EthTSyn\_GetVersionInfo**

<span id="page-66-6"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

5

67 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over Ethernet.

<span id="page-66-1"></span>**8.1.3.1 EthTSyn\_Init**

d

c

d

Ethernet

4

<span id="page-67-1"></span>**[SWS\_EthTSyn\_00039] Definition of API function EthTSyn\_SetTransmission**

Mode ETHTSYN\_TX\_OFF ETHTSYN\_TX\_ON

<span id="page-67-3"></span>[EthTSyn\\_TransmissionModeType](#page-65-6) Mode

*Description* Returns the version information of this module.

<span id="page-67-0"></span>**8.1.3.3 EthTSyn\_SetTransmissionMode**

*Service Name* EthTSyn\_SetTransmissionMode

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-67-2"></span>**[SWS\_EthTSyn\_00172]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

• Mode is invalid (ETHTSYN\_E\_PARAM)

*Parameters (in)* CtrlIdx Index of the Ethernet controller

*Description* This API is used to turn on and off the TX capabilities of the EthTSyn.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00386](#page-19-5)

is set to TRUE) and if function call has failed because of the following reasons:

dThe function [EthTSyn\\_SetTransmissionMode](#page-67-3) shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_EthTSyn\_00002 : )

68 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Available via* EthTSyn.h

c

**Mode**

d

c

c

Ethernet

<span id="page-68-0"></span>**8.1.3.4 EthTSyn\_SetProtocolParam**

*Service Name* EthTSyn\_SetProtocolParam

)

*Service ID [hex]* 0xa

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTSyn.h

<span id="page-68-1"></span>**[SWS\_EthTSyn\_00228]**

c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthTSyn\_SetProtocolParam (

*Parameters (in)* timeBaseId ID of the synchronized time base

of the structure protocolParam.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00386](#page-19-5)

TRUE) and if function call has failed because of the following reasons:

*Return value* Std\_ReturnType E\_OK: successful

**[SWS\_EthTSyn\_00330] Definition of API function EthTSyn\_SetProtocolParam** d

<span id="page-68-2"></span>StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_ProtocolParamType\* protocolParam

protocolParam structure with Follow\_Up information TLV parameters

transmission. The API is called within StbM\_SetBusProtocolParam which provides the content

E\_NOT\_OK: failed

*Description* This API is used to set FollowUp information TLV parameters of a Follow\_Up message prior

dThe function EthTSyn\_SetProtocolParam() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_EthTSyn\_00002 : ) is set to

• timeBaseId does not belong to a Time Base, which is mapped to a Time Domain

• protocolParam is NULL (Development Error: ETHTSYN\_E\_PARAM\_POINTER)

69 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

with ID 0 ..127 in EthTSyn (Development Error: ETHTSYN\_E\_PARAM)

Ethernet

<span id="page-69-0"></span>**8.1.3.5 EthTSyn\_GetProtocolParam**

*Service Name* EthTSyn\_GetProtocolParam

)

*Service ID [hex]* 0xb

*Parameters (inout)* None

*Available via* EthTSyn.h

<span id="page-69-1"></span>**8.1.4 Call-back notifications**

This is a list of functions provided for other modules.

<span id="page-69-2"></span>**[SWS\_EthTSyn\_00229]**

c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType EthTSyn\_GetProtocolParam (

*Parameters (in)* timeBaseId ID of the synchronized time base

*Return value* Std\_ReturnType E\_OK: successful

message.

**[SWS\_EthTSyn\_00331] Definition of API function EthTSyn\_GetProtocolParam** d

<span id="page-69-3"></span>StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_ProtocolParamType\* protocolParam

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

dThe function EthTSyn\_GetProtocolParam() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_EthTSyn\_00002 : ) is set to

• timeBaseId does not belong to a Time Base, which is mapped to a Time Domain

• protocolParam is NULL (Development Error: ETHTSYN\_E\_PARAM\_POINTER)

70 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

with ID 0 ..127 in EthTSyn (Development Error: ETHTSYN\_E\_PARAM)

*Description* This API is used to read FollowUp information TLV parameters from received Follow\_Up

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00386](#page-19-5)

TRUE) and if function call has failed because of the following reasons:

E\_NOT\_OK: failed

Ethernet

<span id="page-70-0"></span>**8.1.4.1 EthTSyn\_RxIndication**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Service Name* EthTSyn\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-70-2"></span>**[SWS\_EthTSyn\_00041]**

*Sync/Async* Synchronous

*Syntax* void EthTSyn\_RxIndication (

)

<span id="page-70-3"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00323](#page-19-1)

• [RxPduId](#page-70-4) is invalid ([ETHTSYN\\_E\\_PARAM](#page-62-4))

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

to TRUE) and if the function call has failed because of the following reasons:

• [PduInfoPtr](#page-70-5) is invalid ([ETHTSYN\\_E\\_PARAM\\_POINTER](#page-62-5))

dThe callback function EthTSyn\_RxIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_EthTSyn\_00002 : ) is set

71 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

d

c

c

<span id="page-70-1"></span>**[SWS\_EthTSyn\_00040] Definition of callback function EthTSyn\_RxIndication**

<span id="page-70-5"></span><span id="page-70-4"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

Ethernet

<span id="page-71-1"></span>**[SWS\_EthTSyn\_00042] Definition of callback function EthTSyn\_TxConfirmation**

<span id="page-71-5"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

dThe function EthTSyn\_TxConfirmation() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_EthTSyn\_00002 : ) is set to

dOn invocation of EthTSyn\_TxConfirmation() with parameter 'Result' equal to E\_NOT\_ OK the process of collection of synchronized time distribution shall be aborted and all

72 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-71-0"></span>**8.1.4.2 EthTSyn\_TxConfirmation**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Service Name* EthTSyn\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-71-2"></span>**[SWS\_EthTSyn\_00175]**

<span id="page-71-3"></span>**[SWS\_EthTSyn\_00176]**

*Sync/Async* Synchronous

)

*Syntax* void EthTSyn\_TxConfirmation (

<span id="page-71-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337](#page-19-2)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337](#page-19-2)

intermediate result variables shall be reset to default value.c

• [TxPduId](#page-71-5) is invalid ([ETHTSYN\\_E\\_PARAM](#page-62-4))

TRUE) and if function call has failed because of the following reasons:

d

c

c

Ethernet

<span id="page-72-0"></span>**8.1.4.3 EthTSyn\_TrcvLinkStateChg**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Service Name* EthTSyn\_TrcvLinkStateChg

)

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-72-2"></span>**[SWS\_EthTSyn\_00174]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthTSyn\_TrcvLinkStateChg (

<span id="page-72-3"></span>uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the Ethernet controller

Follow\_Up sequences

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337](#page-19-2)

by the EthTSyn, then the EthTSyn shall ignore the call.

**Chg**

d

c

c

<span id="page-72-1"></span>**[SWS\_EthTSyn\_00043] Definition of callback function EthTSyn\_TrcvLinkState**

<span id="page-72-4"></span>TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN ETHTRCV\_LINK\_STATE\_

ACTIVE

*Description* Allows resetting state machine in case of unexpected Link loss to avoid inconsistent Sync and

dIf function [EthTSyn\\_TrcvLinkStateChg](#page-72-3) is called with a [CtrlIdx](#page-72-4) not referenced

73 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

EthTrcv\_LinkStateType TrcvLinkState

Ethernet

<span id="page-73-0"></span>**8.1.4.4 EthTSyn\_IcvGenerationIndication**

*Service Name* EthTSyn\_IcvGenerationIndication

)

*Service ID [hex]* 0xc

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-73-2"></span>**[SWS\_EthTSyn\_00259]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void EthTSyn\_IcvGenerationIndication ( uint32 jobId,

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337](#page-19-2)

call has failed because of the following reasons:

• jobId is invalid (ETHTSYN\_E\_PARAM)

Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the EthTSyn gets an indication and the result of ICV generation.

dThe function EthTSyn\_IcvGenerationIndication() shall inform the DET, if development error detection is enabled ([EthTSynDevErrorDetect](#page-90-0) is set to TRUE) and if function

74 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

result Contains the result of the cryptographic operation.

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

**tion**

d

c

c

<span id="page-73-1"></span>**[SWS\_EthTSyn\_91001] Definition of API function EthTSyn\_IcvGenerationIndica-**

Ethernet

<span id="page-74-0"></span>**8.1.4.5 EthTSyn\_IcvVerificationIndication**

*Service Name* EthTSyn\_IcvVerificationIndication

)

*Service ID [hex]* 0xd

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-74-1"></span>**8.1.5 Scheduled functions**

<span id="page-74-3"></span>**[SWS\_EthTSyn\_00260]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void EthTSyn\_IcvVerificationIndication ( uint32 jobId,

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-19-1) [SRS\\_BSW\\_00337](#page-19-2)

call has failed because of the following reasons:

• jobId is invalid (ETHTSYN\_E\_PARAM)

<span id="page-74-4"></span>Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the EthTSyn gets an indication and the result of ICV verification.

dThe function EthTSyn\_IcvVerificationIndication() shall inform the DET, if development error detection is enabled ([EthTSynDevErrorDetect](#page-90-0) is set to TRUE) and if function

The Basic Software Scheduler directly calls these functions. The following functions shall have no return value and no parameters. All functions shall be non-reentrant.

75 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

result Contains the result of the cryptographic operation.

*Upstream requirements:* [RS\\_TS\\_20072](#page-18-5)

**tion**

d

c

c

<span id="page-74-2"></span>**[SWS\_EthTSyn\_91002] Definition of API function EthTSyn\_IcvVerificationIndica-**

Ethernet

<span id="page-75-4"></span>**[SWS\_EthTSyn\_00044] Definition of scheduled function EthTSyn\_MainFunction**

*Description* Main function for cyclic call / resp. Sync, Follow\_Up and Pdelay\_Req transmissions

dThe frequency of invocations of [EthTSyn\\_MainFunction](#page-75-6) is determined by the con-

This section defines all interfaces that are required to fulfill an optional functionality of

76 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

figuration parameter EthTSynMainFunctionPeriod (ECUC\_EthTSyn\_00012 : ).c

In this section, all interfaces required from other modules are listed.

<span id="page-75-0"></span>**8.1.5.1 EthTSyn\_MainFunction**

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

<span id="page-75-6"></span>*Service Name* EthTSyn\_MainFunction

*Available via* EthTSyn\_SchM.h

*Upstream requirements:* [RS\\_TS\\_20048](#page-17-1)

*Service ID [hex]* 0x09

<span id="page-75-5"></span>**[SWS\_EthTSyn\_00045]**

<span id="page-75-1"></span>**8.1.6 Expected Interfaces**

<span id="page-75-2"></span>**8.1.6.1 Mandatory Interfaces**

<span id="page-75-3"></span>**8.1.6.2 Optional Interfaces**

the module.

There are no mandatory interfaces defined.

*Syntax* void EthTSyn\_MainFunction ( void )

d

c

Ethernet

Polynomial 0x2F on Crc\_Length

generated with the given data.

generated with the given data.

design.

filled with 0.

location pointed by the result pointer.

to by the MAC pointer.

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

been configured then this callout shall be called.

message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by network

according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will be

Important Note: EthIf\_GetCurrentTime may be

message object. It must be called within the Tx

to an Ethernet frame that requires special treatment within the Switch. For direct data provision, it has to be called before the transmit request is called. For indirect data provision, it can also be called in the

message object, addressed addressed by the PduId which is associated with an Ethernet controller index

security events with context data to the IdsM.

called within an exclusive area. **Tags:** atp.Status=obsolete

context of the TriggerTransmit API.

Confirmation() function.

and an egress queue.

**Tags:** atp.Status=obsolete

IdsM.h This API is the application interface to report

<span id="page-76-0"></span>**[SWS\_EthTSyn\_00047] Definition of optional interfaces requested by module Eth**

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Csm\_SignatureVerify Csm.h Verifies the given signature by checking if it was

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

EthIf\_EnableEgressTimeStamp EthIf.h Activates egress time stamping on a dedicated

EthIf\_GetCurrentTime (obsolete) EthIf.h Returns a time value out of the HW registers

EthIf\_GetEgressTimeStamp EthIf.h Reads back the egress time stamp on a dedicated

EthIf\_SetSwitchMgmtInfo EthIf.h Provides additional management information along

EthIf\_SwitchEnableTimeStamping EthIf.h Activates egress time stamping on a dedicated

5

77 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

LSduR\_EthTSynTransmit (draft) LSduR\_EthTSyn.h Requests transmission of a PDU.

IdsM\_SetSecurityEventWithContext

Data (obsolete)

Det\_ReportError Det.h Service to report development errors.

*Upstream requirements:* [RS\\_TS\\_20048,](#page-17-1) [RS\\_TS\\_20059](#page-18-9)

*API Function Header File Description*

**TSyn**

d

Ethernet

the Rx Time Tuple to the StbM.

a Time Master to the StbM. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

function call).

Time Base.

current freshness value.

array, in big endian format.

the secured time sync message.

been initiated for transmission.

Synchronized (or Pure Local) Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

specific details to the StbM. **Tags:** atp.Status=draft

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

4

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

StbM\_EthSetMasterTimingData (draft) StbM\_EthTSyn.h Provides Ethernet Timesyn module specific data for

StbM\_EthTSyn.h –

StbM\_EthSetSlaveTimingData (draft) StbM\_EthTSyn.h Allows the EthTSyn Module to forward Ethernet

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

StbM\_GetRxFreshness StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness StbM.h This API returns the freshness value from the Most

StbM\_GetTxFreshnessTruncData StbM.h This interface is used by the StbM to obtain the

StbM\_SPduTxConfirmation StbM.h This interface is used by the StbM to indicate that

78 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

*API Function Header File Description*

StbM\_EthSetPdelayInitiatorData (draft) StbM\_EthTSyn.h –

StbM\_EthSetPdelayResponderData

(draft)

c

Ethernet

<span id="page-78-0"></span>**9 Sequence diagrams**

<span id="page-78-1"></span>**9.1 EthIf\_EnableEgressTimeStamp**

EthTSyn EthIf Eth

**Figure 9.1: EnableEgressTimeStamp**

79 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Eth\_ConvertTimeStamp()

[EthTSynHardwareTimestampSupport == TRUE]:

EthIf\_EnableEgressTimeStamp()

Ethernet

«module» EthTSyn (Time Master): EthTSyn

ref

Tx Confirmation ISR()

Sync Message ()

EthTSyn\_MainFunction()

measurementData = {sequenceId, sourcePortId, syncEgressTimestamp, preciseOriginTimestamp, correctionField}

StbM\_EthSetMasterTimingData (timeBaseId, &measurementData)

EthTSyn\_MainFunction::EthTSyn\_MainFunction()

<span id="page-79-0"></span>**9.2 Time Synchronization Sequence**

«module» StbM (Time Slave): StbM

opt

(INTERNAL) EthTSyn Ingress Time Stamping

(INTERNAL) EthTSyn Ingress Time Stamping

ref

ref

[Time Validation enabled]

(timeBaseId, &measurementData)

StbM\_EthSetSlaveTimingData

«module» EthTSyn (Time Slave): EthTSyn

Rx ISR()

opt

EthTSyn\_MainFunction()

Followup Message (preciseOriginTimeStamp)

> sourcePortId, syncIngressTimestamp, preciseOriginTimestamp, correctionField, pDelay, 0, 0}

<span id="page-79-1"></span>**Figure 9.2: : Time Synchronization Sequence**

80 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

measurementData= {sequenceId,

Rx ISR()

[Time Validation enabled]

EthTSyn\_TxConfirmation()

Ethernet

AUTOSAR CP R24-11

«module» StbM (Time Master): StbM

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

(INTERNAL) EthTSyn Egress Time Stamping

<span id="page-80-0"></span>**9.3 Pdelay Measurement Sequence**

StbM\_GetCurrentTime (Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

pDelayRequest Message ()

opt

ref

ref

[Time Validation enabled]

«module» StbM (Time Slave): StbM

(INTERNAL) EthTSyn Egress Time Stamping

(INTERNAL) EthTSyn Ingress Time Stamping

opt

Rx ISR()

Tx Confirmation ISR()

EthTSyn\_MainFunction()

«module» EthTSyn (Time Slave): EthTSyn

opt

opt

ref

[Time Validation enabled]

(INTERNAL) EthTSyn Ingress Time Stamping

[Time Validation enabled]

[Time Validation enabled]

requestReceiptTimestamp = t2

responseOriginTimestamp = t3

StbM\_EthSetPdelayResponderData (timeBaseId, measurementData)

Rx ISR()

EthTSyn\_TxConfirmation()

ref

&T\_refPDResponder, &Tvlt\_refPDResponder, userData)

pDelayResponse Message (requestReceiptTimestamp)

StbM\_BusGetCurrentTime(timeBaseId,

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId,

t2, t3, Tvlt\_refPDResponder, T\_refPDResponder}

EthTSyn\_MainFunction()

pDelayResponseFollowup Message (responseOriginTimestamp) EthTSyn\_MainFunction()

Tx Confirmation ISR()

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId, t1, t4, requestReceiptTimestamp, responseOriginTimestamp,

Tvlt\_refPDInitiator, T\_refPDInitiator}

<span id="page-80-1"></span>StbM\_EthSetPdelayInitiatorData (timeBaseId, measurementData)

**Figure 9.3: : Pdelay Sequence**

81 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

EthTSyn\_MainFunction()

ref

EthTSyn\_MainFunction()

Rx ISR()

(INTERNAL) EthTSyn Egress Time Stamping

(INTERNAL) EthTSyn Ingress Time Stamping

«module» EthTSyn (Time Master): EthTSyn Ethernet

AUTOSAR CP R24-11

«module» StbM (Time Master): StbM

«module» EthIf

LSduR\_EthIfTxConfirmation() EthIf\_TxConfirmation()

«module» LSduR

-

<span id="page-81-1"></span>**Figure 9.4: EthTSynEgressTimestamping**

82 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Follow\_Up.preciseOriginTimestamp = T0 + (T4vlt - T0vlt)

 

 

-

 (

T4vlt = \*localTimePtr

t1 = \*localTimePtr

T3vlt = \*timeStampPtr

T2vlt=\*timeStampEgress

EthTSyn\_TxConfirmation()

T4vlt=\*localTimePtr

 )+ 

> (

t1 = T2vlt

 - 

# % &

Follow\_Up. preciseOriginTimestamp = T0 + (T4vlt - T0vlt) - (T3vlt - T2vlt)

 

Follow\_Up.preciseOriginTimestamp=T0+(T2vlt-T0vlt)

EthIf\_GetEgressTimeStamp()

EthIf\_GetCurrentTime()

 ! " " 

 

 \*

 

 - 

" \*

 

t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = T2vlt

! " " 

t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = \*localTimePtr

 

 # \$

 &

'

 &

 # \$

# \$ 

 (

 (

  " 

Eth\_GetEgressTimeStamp()

 

 

 

 )

 )

 

 # % &

 

 

<span id="page-81-0"></span>**9.4 EthTSyn Egress Timestamping**

«module» EthTSyn

«module» StbM

opt Message Type

[TRUE]

[FALSE]

[Pdelay\_Req]

[Pdelay\_Resp]

alt Message Type [Sync]

[Pdelay\_Req]

[Pdelay\_Resp]

[Sync | Pdelay\_Req | Pdelay\_Resp] alt EthTSynHardwareTimestampSupport

alt Message Type [Sync]

[other]

alt Time Source of StbM [ETH freerunning]

StbM\_GetCurrentVirtualLocalTime()

StbM\_GetCurrentVirtualLocalTime()

Ethernet

AUTOSAR CP R24-11

«module» Eth

83 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-82-0"></span>Ethernet

«module» EthIf

---

ingressTimestamp=\*(TimeTupleType)(pduInfo->metaDataPtr[TIMETUPLE\_TYPE\_PTR])

LSduR\_EthIfRxIndication()

-

%& --

\* ,-

%& --

,(#-

---

-

 -

 -

> ! -

 -

# -

 

 ,

-

 

"#-

-

 -

 -

> -\$

 -

 - ! -

Eth\_GetIngressTimeStamp() EthIf\_RxIndication()

# -

 - -

> - # '"(- -

.. '+,!

 - -

 -#

! \$

! \$

«module» LSduR

**9.5 EthTSyn Ingress Timestamping**

«module» EthTSyn

EthTSyn\_RxIndication()

alt EthTSynHardwareTimestampSupport

StbM\_GetCurrentVirtualLocalTime()

alt EthTSynHardwareTimestampSupport

alt Time Source of StbM [!= ETH free running counter]

[ETH free running counter]

StbM\_GetCurrentVirtualLocalTime()

[Sync | Pdelay\_Req | Pdelay\_Resp]

«module» StbM

[TRUE]

alt Message Type

[FALSE]

[Sync]

[TRUE]

alt Message Type

[Pdelay\_Req]

[FALSE]

[Pdelay\_Resp]

[Follow\_Up]

[Pdelay\_Resp\_Follow\_Up]

StbM\_BusSetGlobalTime()

) -

&  \* 
+

Pdelay = ((t4 - t1) - (t3 - t2))/2

t4 = ingressTimestamp

convert \*timeStampPtr to T3vlt; convert ingressTimestamp to T1vlt;

EthIf\_GetCurrentTime()

ingressTimestamp = \*localTimePtr

convert ingressTimestamp to T1vlt;

Tsrd = T3vlt-T1vlt

T2vlt = T1vlt; Tsrd = 0

T1vlt = T2vlt =

T2vlt = \*localTimePtr - Tsrd

ingressTimestamp; Tsrd = 0

 

**Figure 9.5: EthTSyn Ingress Timestamping** 84 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

t2 = Pdelay\_Resp.RequestReceiptTimestamp = ingressTimestamp

 - " - #-\$

<span id="page-83-0"></span>\*timeTuplePtr->globalTime = preciseOriginTimestamp + correctionField + Pdelay; \*timeTuplePtr->localTime = T2vlt, \*measureDataPtr = Pdelay

Ethernet

 

 - 

AUTOSAR CP R24-11

«module» Eth

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

«module» LSduR

EthIf\_SwitchEnableTimeStamping()

EthIf\_GetTxMgmtObject()

[== E\_OK]: usedTxMgmtObjectPtr = \*MgmtObjectPtr;

[(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

EthIf\_SetSwitchMgmtInfo()

preciseOriginTimestamp; correctionField = T3-T2;

[Type == Follow\_Up]: LSduR\_EthTSynTransmit()

EthTSyn\_TxConfirmation()

[Type == Sync]:

[Type == Sync || Follow\_Up]:

StbM\_GetCurrentTime <Master ETH Sync/Follow\_Up/Pdelay>

EthTSyn\_MainFunction()

Get Port ingress timestamp T2; Get Port egress timestamp T3

**Figure 9.6: Time Aware Bridge with GTM as Management CPU Sync\_Up Follow\_Up Tx**

85 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

usedTxMgmtObject timestamps ready to use

&& (usedRxMgmtObjectPtr->Ownership ==

usedTxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUS

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]:

[Type == Sync]:

<span id="page-84-0"></span>**9.6 Time measurement with Switches**

«module» StbM

> -

> > ref

opt isGlobalTimeMaster

[EthIfSwitchManagementSupport == ON]

<span id="page-84-1"></span>**9.6.1 Time Aware Bridge with GTM as Management CPU - Tx**

«module» EthTSyn

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

alt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

Ethernet

AUTOSAR CP R24-11

«module» EthIf

«module» EthIf

EthIf\_Transmit()

LSduR\_EthIfTxConfirmation()

<span id="page-85-0"></span>**9.6.2 Time Aware Bridge without GTM as Management CPU - Tx**

«module» LSduR

EthIf\_SwitchEnableTimeStamping()

EthIf\_SetSwitchMgmtInfo()

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

Type == Sync || Follow\_Up

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

EthTSyn\_MainFunction()

Get Port egress timestamp T7 [Type == Sync]:

usedTxMgmtObject timestamps ready to use

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]:

[== E\_OK]: sedTxMgmtObjectPtr = \*MgmtObjectPtr;

(usedRxMgmtObjectPtr->Ownership ==

usedTxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

**Figure 9.7: EthTSyn\_SwitchWithoutGTM\_Sync\_Follow\_Up\_Tx**

86 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx) &&

EthIf\_GetTxMgmtObject()

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

[Type == Sync]:

EthTSyn\_TxConfirmation()

correctionField += (T7-T4); [Type == Follow\_Up]:

LSduR\_EthTSynTransmit()

«module» EthTSyn

Ethernet

AUTOSAR CP R24-11

- 

LSduR\_EthIfRxIndication()

«module» LSduR

[== E\_OK]: usedRxMgmtObjectPtr = \*MgmtObjectPtr

EthIf\_GetRxMgmtObject()

&& (usedRxMgmtObjectPtr->Ownership ==

usedRxMgmtObject timestamps ready to use

Get Port ingress timestamp T4; Get Port egress timestamp T5;

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]

usedRxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

[(\*MgmtInfoPtr->SwitchIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

<span id="page-86-0"></span>**9.6.3 Time Aware Bridge without GTM as Management CPU - Rx**

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

[Type == Sync]:

EthTSyn\_RxIndication()

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

[Type == Sync]:

**Figure 9.8: EthTSyn\_SwitchWithoutGTM\_Sync\_Follow\_Up\_Rx**

87 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

EthTSyn\_MainFunction()

«module» EthTSyn

«module» StbM

> -

> > StbM\_BusSetGlobalTime()

Ethernet

AUTOSAR CP R24-11

«module» EthIf

«module» StbM (Time Master): StbM

ref

Tx Confirmation()

EthTSyn\_MainFunction()

Construct the Followup\_Message()

StbM\_GetTxFreshneddTruncData()

Generate ICV for Followup\_Message()

EthTSyn\_Icv\_GenerationIndication()

StbM\_SPduTxConfirmation()

Rx ISR()

**Figure 9.9: Secure Time Synchronization Sequence**

88 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Followup\_Message (preciseOriginTimeStamp,SubTLV: Time Authenticated)

EthTSyn\_MainFunction()

Add AR SubTLV : TimeAuthenticated to Followup\_Message()

<span id="page-87-0"></span>**9.7 Secure Time Synchronization Sequence**

«module» StbM (Time Slave): StbM

«module» EthTSyn (Time Slave): EthTSyn

Rx ISR()

«module» EthTSyn (Time Master): EthTSyn

EthTSyn\_MainFunction()

StbM\_GetCurrentTime()

SyncMessage()

<<SWC / CDD>> FVM

ref

ref

«module» :Csm

(INTERNAL) EthTSyn Ingress Time Stamping

(INTERNAL) EthTSyn Ingress Time Stamping

StbM\_BusSetGlobalTime()

StbM\_GetRxFreshness()

EthTSyn\_IcvVerificationIndication()

Verify ICV in Followup\_Message()

Ethernet

<<SWC / CDD>> FVM

AUTOSAR CP R24-11

(INTERNAL) EthTSyn Ingress Time Stamping

«module» :Csm

<span id="page-88-0"></span>**10 Configuration specification**

<span id="page-88-1"></span>**10.1 How to read this chapter**

chapters [Chapter](#page-20-0) [7](#page-20-0) and [Chapter](#page-64-0) [8.](#page-64-0)

**Module Name** EthTSyn

**Supported Config Variants** VARIANT-PRE-COMPILE

**Post-Build Variant Support** true

<span id="page-88-4"></span>**[SWS\_EthTSyn\_00051]**

Time Gateway.c

<span id="page-88-3"></span>**10.2.1 EthTSyn**

EthTSyn.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-88-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-88-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-11-5).

dThe EthTSyn module shall support the configuration for Time Master, Time Slave and

The following sections summarize all configuration parameters of the Global Time Synchronization over Ethernet. The detailed meaning of the parameters is described in

The module supports different post-build variants (previously known as post-build se-

**Description** Configuration of the Synchronized Time-base Manager (StbM) module with

<span id="page-88-5"></span>respect to global time handling on Ethernet.

89 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

intend to leave chapter [10.1](#page-88-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-142-0) specifies published information of the module EthTSyn.

*Upstream requirements:* [RS\\_TS\\_20052,](#page-18-6) [RS\\_TS\\_20053,](#page-18-7) [RS\\_TS\\_20054](#page-18-10)

<span id="page-88-2"></span>**10.2 Containers and configuration parameters**

lectable configuration sets), but not post-build loadable configuration.

**[ECUC\_EthTSyn\_00001] Definition of EcucModuleDef EthTSyn** d

Ethernet

Ethernet-specific Synchronized Time-base Manager

domains and sub-domains.

domain exists.

<span id="page-89-2"></span>**[ECUC\_EthTSyn\_00003] Definition of EcucParamConfContainerDef EthTSyn**

**Description** This container holds the general parameters of the Ethernet-specific Synchronized

90 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-89-1"></span>Time-base Manager

**Parameter Name Multiplicity ECUC ID**

[EthTSynDestPhyAddr](#page-90-1) 1 [\[ECUC\\_EthTSyn\\_00058\]](#page-90-2) [EthTSynDevErrorDetect](#page-90-0) 1 [\[ECUC\\_EthTSyn\\_00002\]](#page-90-3) [EthTSynEnableSecurityEventReporting](#page-91-0) 1 [\[ECUC\\_EthTSyn\\_00089\]](#page-91-1) [EthTSynGlobalTimeRxToUplinkSwitchResidenceTime](#page-91-2) 0..1 [\[ECUC\\_EthTSyn\\_00060\]](#page-91-3) [EthTSynGlobalTimeUplinkToTxSwitchResidenceTime](#page-92-1) 0..1 [\[ECUC\\_EthTSyn\\_00061\]](#page-92-2) [EthTSynHardwareTimestampSupport](#page-92-0) 1 [\[ECUC\\_EthTSyn\\_00018\]](#page-92-3) [EthTSynMainFunctionPeriod](#page-93-1) 1 [\[ECUC\\_EthTSyn\\_00012\]](#page-93-2) [EthTSynMasterSlaveConflictDetection](#page-93-0) 1 [\[ECUC\\_EthTSyn\\_00075\]](#page-93-3) [EthTSynMaxNumberOfTransmitRetries](#page-94-1) 1 [\[ECUC\\_EthTSyn\\_00120\]](#page-94-2) [EthTSynMessageCompliance](#page-94-0) 1 [\[ECUC\\_EthTSyn\\_00029\]](#page-94-3) [EthTSynSwitchMgmtRxMessageBufferCount](#page-95-1) 0..1 [\[ECUC\\_EthTSyn\\_00059\]](#page-95-2) [EthTSynTimeValidationSupport](#page-95-0) 1 [\[ECUC\\_EthTSyn\\_00081\]](#page-95-3) [EthTSynVersionInfoApi](#page-96-1) 1 [\[ECUC\\_EthTSyn\\_00015\]](#page-96-2) [EthTSynEthIfFrameType](#page-96-3) 1 [\[ECUC\\_EthTSyn\\_00127\]](#page-96-4)

Ethernet. The EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the EthTSyn exists it is assumed that at least one global time

**Included Containers**

c

**General** d

**Container Name Multiplicity Scope / Dependency**

EthSyn is shown in the Figure [Figure](#page-15-0) [5.1](#page-15-0)

**Container Name** EthTSynGeneral **Parent Container** [EthTSyn](#page-88-5)

<span id="page-89-0"></span>**10.2.2 EthTSynGeneral**

**Configuration Parameters**

**Included Parameters**

[EthTSynGeneral](#page-89-1) 1 This container holds the general parameters of the

[EthTSynGlobalTimeDomain](#page-99-1) 1..\* This represents the existence of a global time domain on

Ethernet

the security events that the EthTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if EthTSynEnableSecurityEventReportings set to "true"). The standardized security events in this container can be

extended by vendor-specific security events.

<span id="page-90-1"></span>Destination Physical Hardware Address (MAC-Address) of EthTSyn-gPTP Frames. Input format has to match xx:xx:xx:xx:xx:xx, where x stands for a hex value between 0

**Included Containers**

c

c

c

**Detect** d

**Addr** d

**Container Name Multiplicity Scope / Dependency**

**Description** Destination Physical Address (MAC-Address).

and F.

**Parameter Name** EthTSynDestPhyAddr **Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucStringParamDef **Default value** 01:80:C2:00:00:0E

**Multiplicity** 1

**Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** EthTSynDevErrorDetect **Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

[EthTSynSecurityEventRefs](#page-97-0) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-90-2"></span>**[ECUC\_EthTSyn\_00058] Definition of EcucStringParamDef EthTSynDestPhy**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-90-3"></span>**[ECUC\_EthTSyn\_00002] Definition of EcucBooleanParamDef EthTSynDevError**

<span id="page-90-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

91 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

Ethernet

<span id="page-91-1"></span>**[ECUC\_EthTSyn\_00089] Definition of EcucBooleanParamDef EthTSynEnableSe-**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

<span id="page-91-3"></span>**[ECUC\_EthTSyn\_00060] Definition of EcucFloatParamDef EthTSynGlobalTime**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-91-2"></span>This value is used by the EthTSyn if the calculation of the residence time failed.

**Description** This parameter is specifying the default value used for the residence time of the Ethernet Switch [Ingress to Uplink].

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

92 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-91-0"></span>false: reporting is disabled.

**Parameter Name** EthTSynGlobalTimeRxToUplinkSwitchResidenceTime

Unit: seconds

**curityEventReporting** d

**Multiplicity** 1

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**RxToUplinkSwitchResidenceTime** d

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. 4[ **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parameter Name** EthTSynEnableSecurityEventReporting

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

Ethernet

<span id="page-92-2"></span>**[ECUC\_EthTSyn\_00061] Definition of EcucFloatParamDef EthTSynGlobalTime**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This value is used by the EthTSyn if the calculation of the residence time failed.

**Description** This parameter is specifying the default value used for the residence time of the Ethernet Switch [Uplink to Egress].

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_EthTSyn\_00018] Definition of EcucBooleanParamDef EthTSynHardware**

**Description** Activate/Deactivate the hardware time stamping functionality of the Ethernet hardware.

**Link time** –

**Post-build time** –

93 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-92-0"></span>True: Timestamp is retrieved from the Ethernet hardware False: Timestamp is retrieved

**Parameter Name** EthTSynGlobalTimeUplinkToTxSwitchResidenceTime

Unit: seconds

**UplinkToTxSwitchResidenceTime** d

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. 4[ **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynHardwareTimestampSupport

from the StbM

**Multiplicity Configuration Class**

**Value Configuration Class**

**TimestampSupport** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-92-1"></span>Ethernet

<span id="page-93-2"></span>**[ECUC\_EthTSyn\_00012] Definition of EcucFloatParamDef EthTSynMainFunction**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_EthTSyn\_00075] Definition of EcucBooleanParamDef EthTSynMaster**

<span id="page-93-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

94 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Description** Schedule period of the main function EthTSyn\_MainFunction.

<span id="page-93-1"></span>Unit: seconds.

**Period** d

c

c

**Parameter Name** EthTSynMainFunctionPeriod

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**SlaveConflictDetection** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynMasterSlaveConflictDetection

**Description** Enables master / slave conflict detection and notification.

Ethernet

<span id="page-94-2"></span>**[ECUC\_EthTSyn\_00120] Definition of EcucIntegerParamDef EthTSynMaxNumber**

**Description** Provide the max number of re-transmission of frames in case of transmission

**Link time** –

**Post-build time** –

**Description** • true: IEEE 802.1AS compliant message format will be used.

<span id="page-94-3"></span>**[ECUC\_EthTSyn\_00029] Definition of EcucBooleanParamDef EthTSynMessage**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

95 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-94-1"></span>failure(i.e., no buffer available or driver busy). A value of 0 will disable the retry

<span id="page-94-0"></span>• false: IEEE 802.1AS message format with AUTOSAR extension will be used.

**Pre-compile time** X All Variants

**Parameter Name** EthTSynMaxNumberOfTransmitRetries

mechanism.

**Tags:** atp.Status=draft

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Compliance** d

**Range** 0 .. 20 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynMessageCompliance

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**OfTransmitRetries**

*Status:* DRAFT

d

c

c

Ethernet

<span id="page-95-2"></span>**[ECUC\_EthTSyn\_00059] Definition of EcucIntegerParamDef EthTSynSwitch**

**Description** This parameter is used to determine the amount of Rx message buffers available in the EthTSyn when EthTSyn is used in a Bridge configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-95-0"></span>• true: time validation is enabled. • false: time validation is disabled.

**Link time** –

**Post-build time** –

96 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-95-3"></span>**[ECUC\_EthTSyn\_00081] Definition of EcucBooleanParamDef EthTSynTimeVali-**

**Pre-compile time** X All Variants

**MgmtRxMessageBufferCount** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**dationSupport** d

c

c

**Range** 1 .. 254 **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynTimeValidationSupport

**Description** Switches support for time validation on or off.

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucIntegerParamDef

**Parameter Name** EthTSynSwitchMgmtRxMessageBufferCount

<span id="page-95-1"></span>Ethernet

<span id="page-96-2"></span>**[ECUC\_EthTSyn\_00015] Definition of EcucBooleanParamDef EthTSynVersion**

**Description** Activate/Deactivate the version information API (EthTSyn\_GetVersionInfo). True:

**Link time** –

**Post-build time** –

<span id="page-96-4"></span>**[ECUC\_EthTSyn\_00127] Definition of EcucReferenceDef EthTSynEthIfFrame**

**Description** The chosen frame owner determines which frames (in respect to ethertype) are

**Link time** –

**Post-build time** –

**[ECUC\_EthTSyn\_00090] Definition of EcucParamConfContainerDef EthTSynSe-**

97 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-96-1"></span>version information API activated False: version information API deactivated.

**InfoApi** d

c

d

c

**Type**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**curityEventRefs** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-96-0"></span>**10.2.3 EthTSynSecurityEventRefs**

**Parameter Name** EthTSynVersionInfoApi **Parent Container** [EthTSynGeneral](#page-89-1)

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynEthIfFrameType **Parent Container** [EthTSynGeneral](#page-89-1)

**Type** Reference to EthIfFrameConfig

<span id="page-96-3"></span>received.

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Ethernet

**Container Name** EthTSynSecurityEventRefs

security events.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_TSYN\_ETH\_FRESHNESS\_NOT\_AVAILABLE

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

[SEV\\_TSYN\\_ETH\\_FRESHNESS\\_NOT\\_AVAILABLE](#page-97-1) 0..1 [\[ECUC\\_EthTSyn\\_00093\]](#page-97-2) [SEV\\_TSYN\\_ETH\\_ICV\\_GENERATION\\_FAILED](#page-98-0) 0..1 [\[ECUC\\_EthTSyn\\_00091\]](#page-98-1) [SEV\\_TSYN\\_ETH\\_ICV\\_VERIFICATION\\_FAILED](#page-98-2) 0..1 [\[ECUC\\_EthTSyn\\_00092\]](#page-98-3) [SEV\\_TSYN\\_ETH\\_SYNC\\_FUP\\_SEQUENCE\\_ERROR](#page-99-2) 0..1 [\[ECUC\\_EthTSyn\\_00114\]](#page-99-3)

<span id="page-97-2"></span>**[ECUC\_EthTSyn\_00093] Definition of EcucReferenceDef SEV\_TSYN\_ETH\_**

<span id="page-97-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** FV not available from FVM. Context data provides the respective domain ID.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

98 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-97-0"></span>that the EthTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if EthTSynEnableSecurityEventReportings set to "true"). The standardized security events in this container can be extended by vendor-specific

**Parent Container** [EthTSynGeneral](#page-89-1)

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

**Parent Container** [EthTSynSecurityEventRefs](#page-97-0)

**Type** Symbolic name reference to IdsMEvent

c

c

Ethernet

<span id="page-98-1"></span>**[ECUC\_EthTSyn\_00091] Definition of EcucReferenceDef SEV\_TSYN\_ETH\_ICV\_**

**Description** ICV generation for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_EthTSyn\_00092] Definition of EcucReferenceDef SEV\_TSYN\_ETH\_ICV\_**

**Description** ICV verification for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

99 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_TSYN\_ETH\_ICV\_GENERATION\_FAILED

domain ID

**Parameter Name** SEV\_TSYN\_ETH\_ICV\_VERIFICATION\_FAILED

<span id="page-98-2"></span>domain ID.

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [EthTSynSecurityEventRefs](#page-97-0)

**Type** Symbolic name reference to IdsMEvent

**Parent Container** [EthTSynSecurityEventRefs](#page-97-0)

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

<span id="page-98-0"></span>Ethernet

<span id="page-99-3"></span>**[ECUC\_EthTSyn\_00114] Definition of EcucReferenceDef SEV\_TSYN\_ETH\_**

**Description** Failed to receive correct sequence of SYNC and Follow\_Up from the TimeMaster within (EthTSynGlobalTimeFollowUpTimeout).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_EthTSyn\_00004] Definition of EcucParamConfContainerDef EthTSyn**

**Description** This represents the existence of a global time domain on Ethernet. The EthTSyn

**Parameter Name Multiplicity ECUC ID**

[EthTSynFramePrio](#page-100-0) 0..1 [\[ECUC\\_EthTSyn\\_00034\]](#page-100-2) [EthTSynGlobalTimeDebounceTime](#page-100-1) 0..1 [\[ECUC\\_EthTSyn\\_00048\]](#page-100-3) [EthTSynGlobalTimeDomainId](#page-101-1) 1 [\[ECUC\\_EthTSyn\\_00005\]](#page-101-2) [EthTSynGlobalTimeRxDebounceTime](#page-101-0) 0..1 [\[ECUC\\_EthTSyn\\_00094\]](#page-101-3) [EthTSynClkUnitRef](#page-102-0) 0..1 [\[ECUC\\_EthTSyn\\_00119\]](#page-102-1) [EthTSynGlobalTimeEthIfRef](#page-102-2) 0..\* [\[ECUC\\_EthTSyn\\_00065\]](#page-102-3) [EthTSynSynchronizedTimeBaseRef](#page-102-4) 1 [\[ECUC\\_EthTSyn\\_00013\]](#page-102-5)

form a hierarchy of domains and sub-domains.

100 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-99-1"></span>module can administrate several global time domains at the same time that in itself

If the EthTSyn exists it is assumed that at least one global time domain exists.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** SEV\_TSYN\_ETH\_SYNC\_FUP\_SEQUENCE\_ERROR

**SYNC\_FUP\_SEQUENCE\_ERROR** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.2.4 EthTSynGlobalTimeDomain**

**Parent Container** [EthTSyn](#page-88-5)

**Container Name** EthTSynGlobalTimeDomain

**Multiplicity Configuration Class**

**Value Configuration Class**

**GlobalTimeDomain** d

**Configuration Parameters**

**Included Parameters**

c

**Parent Container** [EthTSynSecurityEventRefs](#page-97-0)

**Type** Symbolic name reference to IdsMEvent

<span id="page-99-2"></span>Ethernet

identification of data elements due to CRC calculation and

0..1 The DataIDList for Follow\_Up message ensures the

[EthTSynPortConfig](#page-107-1) 0..\* Configuration of the EthTSyn-Ports within the TimeDomain. [EthTSynPortRole](#page-117-1) 0..1 Specifying the Role of the EthTSyn-Port (Master or Slave).

<span id="page-100-2"></span>**[ECUC\_EthTSyn\_00034] Definition of EcucIntegerParamDef EthTSynFramePrio**

**Description** This optional parameter, if present, indicates the priority of outgoing EthTSyn message

configured, this parameter is also not configured

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-100-3"></span>**[ECUC\_EthTSyn\_00048] Definition of EcucFloatParamDef EthTSynGlobalTime**

**Description** This represents the configuration of a TX debounce time for Sync, Follow\_Up, and p

**Link time** –

5

101 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-100-1"></span>Delay messages compared to a message before with the same PDU. Unit: seconds

message authentication process.

<span id="page-100-0"></span>(i.e., it equals the 3-bit PCP field of a tagged VLAN message). If a VLAN is not

**Included Containers**

[DList](#page-104-1)

c

d

c

[EthTSynGlobalTimeFollowUpDataI](#page-104-1)

**Parameter Name** EthTSynFramePrio

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Type** EcucFloatParamDef

**Parameter Name** EthTSynGlobalTimeDebounceTime **Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**DebounceTime** d

**Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Container Name Multiplicity Scope / Dependency**

Ethernet

<span id="page-101-1"></span>4

<span id="page-101-2"></span>**[ECUC\_EthTSyn\_00005] Definition of EcucIntegerParamDef EthTSynGlobalTime**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-101-3"></span>**[ECUC\_EthTSyn\_00094] Definition of EcucFloatParamDef EthTSynGlobalTime**

**Description** This represents the configuration of a RX debounce time for Sync and Follow\_Up. Unit:

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

102 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**RxDebounceTime** d

**Multiplicity** 0..1

**Range** [0 .. 4] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynGlobalTimeDomainId **Parent Container** [EthTSynGlobalTimeDomain](#page-99-1) **Description** The global time domain ID.

**Parameter Name** EthTSynGlobalTimeRxDebounceTime

<span id="page-101-0"></span>seconds

**Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Type** EcucFloatParamDef

**Type** EcucIntegerParamDef

c

c

c

**DomainId** d

Ethernet

<span id="page-102-1"></span>**[ECUC\_EthTSyn\_00119] Definition of EcucReferenceDef EthTSynClkUnitRef**

<span id="page-102-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-102-3"></span>**[ECUC\_EthTSyn\_00065] Definition of EcucReferenceDef EthTSynGlobalTimeEth**

**Description** This represents the reference to the Ethernet interface taken to fetch the global time

**Link time** –

**Post-build time** –

<span id="page-102-5"></span>**[ECUC\_EthTSyn\_00013] Definition of EcucReferenceDef EthTSynSynchronized**

<span id="page-102-4"></span>5

103 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** EthTSynClkUnitRef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**TimeBaseRef** d

**Parameter Name** EthTSynGlobalTimeEthIfRef **Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

<span id="page-102-2"></span>information.

**Type** Symbolic name reference to EthIfController

**Parameter Name** EthTSynSynchronizedTimeBaseRef **Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Description** Mandatory reference to the required synchronized time-base.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Type** Symbolic name reference to EthIfClkUnit

**Description** Reference to a HW clock unit in the Ethernet controller. **Tags:** atp.Status=draft

d

c

c

**IfRef** d

Ethernet

4

**Link time** –

**Post-build time** –

EthTSynSynchronizedTimeBaseRef: EcucReferenceDef

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeRxDebounceTime: EcucFloatParamDef

EthTSynGlobalTimeEthIfRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

+reference +destination

**Figure 10.1: EthTSynGlobalTimeDomain**

104 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

EthTSynFramePrio: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 4 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

+subContainer

+parameter

**Pre-compile time** X All Variants

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Post-Build Variant Value** false

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Scope / Dependency** scope: local

**Value Configuration Class**

c

Ethernet

AUTOSAR CP R24-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef

EthTSynEnableTimeValidation: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

+parameter

EthTSynGlobalTimeDomainId: EcucIntegerParamDef

EthTSynGlobalTimeMaster: EcucParamConfContainerDef

EthTSynGlobalTimeSlave: EcucParamConfContainerDef

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeDebounceTime: EcucFloatParamDef

min = 0 max = 4 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 127

+destination

+subContainer

+parameter

+choice

+parameter

+choice

<span id="page-104-0"></span>**10.2.5 EthTSynGlobalTimeFollowUpDataIDList**

**Container Name** EthTSynGlobalTimeFollowUpDataIDList

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**GlobalTimeFollowUpDataIDList** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[EthTSynGlobalTimeFollowUpDataI](#page-105-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

[DListElement](#page-105-1)

c

**[ECUC\_EthTSyn\_00030] Definition of EcucParamConfContainerDef EthTSyn**

**Description** The DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation and message authentication process.

105 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Link time** –

**Post-build time** –

<span id="page-104-1"></span>**Pre-compile time** X All Variants

16 Element of the DataIDList for Follow\_Up message ensures the

message authentication process.

identification of data elements due to CRC calculation and

Ethernet

EthTSynGlobalTimeFollowUpDataIDListIndex: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.2: EthTSyn\_GlobalTimeFollowUpDataIDList**

**[ECUC\_EthTSyn\_00031] Definition of EcucParamConfContainerDef EthTSyn**

**Description** Element of the DataIDList for Follow\_Up message ensures the identification of data

106 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-105-1"></span>elements due to CRC calculation and message authentication process.

+parameter

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

EthTSyn: EcucModuleDef

EthTSynGlobalTimeFollowUpDataIDListElement: EcucParamConfContainerDef

<span id="page-105-0"></span>**10.2.6 EthTSynGlobalTimeFollowUpDataIDListElement**

**Container Name** EthTSynGlobalTimeFollowUpDataIDListElement

**Parameter Name Multiplicity ECUC ID**

[EthTSynGlobalTimeFollowUpDataIDListIndex](#page-106-1) 1 [\[ECUC\\_EthTSyn\\_00032\]](#page-106-2) [EthTSynGlobalTimeFollowUpDataIDListValue](#page-106-3) 1 [\[ECUC\\_EthTSyn\\_00033\]](#page-106-4)

**Parent Container** [EthTSynGlobalTimeFollowUpDataIDList](#page-104-1)

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+container

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 16 upperMultiplicity = 16

**GlobalTimeFollowUpDataIDListElement** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

+subContainer

Ethernet

<span id="page-106-2"></span>**[ECUC\_EthTSyn\_00032] Definition of EcucIntegerParamDef EthTSynGlobalTime**

**Description** Index of the DataIDList for Follow\_Up message ensures the identification of data

**Link time** –

**Post-build time** –

<span id="page-106-4"></span>**[ECUC\_EthTSyn\_00033] Definition of EcucIntegerParamDef EthTSynGlobalTime**

**Description** Value of the DataIDList for Follow\_Up message ensures the identification of data

**Link time** –

**Post-build time** –

<span id="page-106-5"></span>**[ECUC\_EthTSyn\_00063] Definition of EcucParamConfContainerDef EthTSynPort**

107 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

elements due to CRC calculation and message authentication process.

<span id="page-106-3"></span>elements due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** EthTSynGlobalTimeFollowUpDataIDListIndex **Parent Container** [EthTSynGlobalTimeFollowUpDataIDListElement](#page-105-1)

**Parameter Name** EthTSynGlobalTimeFollowUpDataIDListValue **Parent Container** [EthTSynGlobalTimeFollowUpDataIDListElement](#page-105-1)

**FollowUpDataIDListIndex** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Config** d

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**FollowUpDataIDListValue** d

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-106-0"></span>**10.2.7 EthTSynPortConfig**

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

<span id="page-106-1"></span>Ethernet

**Container Name** EthTSynPortConfig

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Verification](#page-114-1)

[Generation](#page-111-2)

c

c

[EthTSynGlobalTimeRxIcv](#page-114-1)

[EthTSynGlobalTimeTxIcv](#page-111-2)

**TimeValidation** d

**Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Description** Configuration of the EthTSyn-Ports within the TimeDomain.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[EthTSynTxPdu](#page-119-1) 0..1 PDU used for transmission.

**Parameter Name** EthTSynEnableTimeValidation

**Parent Container** [EthTSynPortConfig](#page-107-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-107-1"></span>**Pre-compile time** X All Variants

verification.

generation.

<span id="page-107-2"></span>**[ECUC\_EthTSyn\_00082] Definition of EcucBooleanParamDef EthTSynEnable**

**Pre-compile time** X All Variants

**Description** Enables/disables time recording for time validation for a specific Time Domain.

**Link time** –

**Post-build time** –

108 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

TIMETUPLE\_TYPE\_PTR **Tags:** atp.Status=draft

<span id="page-107-0"></span>**Tags:** atp.Status=draft

[EthTSynPdelayConfig](#page-122-1) 1 Configuration of cyclic propagation delay measurement. [EthTSynRxPdu](#page-120-2) 0..1 PDU used for reception. Supported MetaData entry:

0..1 This container collects configuration that shall be used for ICV

0..1 This container collects configuration that shall be used for ICV

**Link time** –

**Post-build time** –

[EthTSynEnableTimeValidation](#page-107-0) 1 [\[ECUC\\_EthTSyn\\_00082\]](#page-107-2) [EthTSynGlobalTimePortRole](#page-108-0) 0..1 [\[ECUC\\_EthTSyn\\_00116\]](#page-108-2) [EthTSynGlobalTimeTxPeriod](#page-108-1) 0..1 [\[ECUC\\_EthTSyn\\_00010\]](#page-108-3) [EthTSynSwitchManagementEthSwitchPortRef](#page-109-0) 0..1 [\[ECUC\\_EthTSyn\\_00066\]](#page-109-1) Ethernet

<span id="page-108-2"></span>**[ECUC\_EthTSyn\_00116] Definition of EcucEnumerationParamDef EthTSyn**

**Description** Parameter to set the port behavior to Time Slave, Time Master or Dynamic (Time Slave

**Pre-compile time** X All Variants

<span id="page-108-4"></span>DYNAMIC – TIME\_MASTER –

TIME\_SLAVE –

**Link time** –

<span id="page-108-1"></span>**Post-build time** –

**Description** This represents configuration of the TX period. Unit: seconds

<span id="page-108-3"></span>**[ECUC\_EthTSyn\_00010] Definition of EcucFloatParamDef EthTSynGlobalTimeTx**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

109 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-108-0"></span>or Time Master at runtime).

**GlobalTimePortRole** d

**Value Configuration Class**

**Range**

c

c

**Period** d

**Multiplicity** 0..1

**Default value** [DYNAMIC](#page-108-4) **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTSynGlobalTimePortRole

**Type** EcucEnumerationParamDef

**Parameter Name** EthTSynGlobalTimeTxPeriod

**Parent Container** [EthTSynPortConfig](#page-107-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTSynPortConfig](#page-107-1)

Ethernet

<span id="page-109-1"></span>**[ECUC\_EthTSyn\_00066] Definition of EcucReferenceDef EthTSynSwitchManage-**

**Description** In an AVB-Bridge config, this reference is used to assign the EthTSyn-Port to an

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

110 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** EthTSynSwitchManagementEthSwitchPortRef

**Type** Symbolic name reference to EthSwtPort

Ethernet Switch-Port.

**mentEthSwitchPortRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parent Container** [EthTSynPortConfig](#page-107-1)

<span id="page-109-0"></span>Ethernet

EthTSynGlobalTimePdelayRespEnable: EcucBooleanParamDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimePropagationDelay: EcucFloatParamDef

EthTSynGlobalTimeTxPdelayReqPeriod: EcucFloatParamDef

EthTSynPdelayRespAndRespFollowUpTimeout: EcucFloatParamDef

> EthTSynPdelayLatencyThreshold: EcucFloatParamDef

EthTSynRateRatioEnable: EcucBooleanParamDef EthTSynRateRatioMeasurementCount: EcucIntegerParamDef

> EthTSynGlobalTimeTxPeriod: EcucFloatParamDef

EthTSynTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

TIME\_MASTER: EcucEnumerationLiteralDef TIME\_SLAVE: EcucEnumerationLiteralDef

DYNAMIC: EcucEnumerationLiteralDef

defaultValue = true

min = 0 max = 4 defaultValue = 0

min = 0 max = 4 defaultValue = 0

min = 0 max = 4

+parameter

+parameter

+parameter

+destination

+parameter

+parameter

min = 0 max = INF defaultValue = 0.00001 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+literal

+literal +literal

+subContainer

+parameter

+parameter

EthTSynSwitchManagementEthSwitchPortRef: EcucReferenceDef

EthTSynEnableTimeValidation: EcucBooleanParamDef defaultValue = false

+parameter

+subContainer

+reference

+subContainer

+subContainer

+parameter

EthTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimePortRole: EcucEnumerationParamDef defaultValue = DYNAMIC lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.3: EthTSyn\_PortConfig**

111 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true EthTSynPdelayConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

Ethernet

<span id="page-111-0"></span>**10.2.8 EthTSynGlobalTimeTxIcvGeneration**

**Container Name** EthTSynGlobalTimeTxIcvGeneration

**GlobalTimeTxIcvGeneration** d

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

**Parameter Name** EthTSynIcvGenerationBase

**Type** EcucEnumerationParamDef

**Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-111-2)

c

**Range**

c

**Parent Container** [EthTSynPortConfig](#page-107-1)

**[ECUC\_EthTSyn\_00096] Definition of EcucParamConfContainerDef EthTSyn**

<span id="page-111-2"></span>**Pre-compile time** X All Variants

**Description** This container collects configuration that shall be used for ICV generation.

**Link time** –

**Post-build time** –

[EthTSynIcvGenerationBase](#page-111-1) 1 [\[ECUC\\_EthTSyn\\_00098\]](#page-111-3) [EthTSynIcvGenerationTimeout](#page-112-0) 1 [\[ECUC\\_EthTSyn\\_00101\]](#page-112-2) [EthTSynIcvTxLength](#page-112-3) 1 [\[ECUC\\_EthTSyn\\_00099\]](#page-112-4) [EthTSynTxAuthenticationBuildAttempts](#page-112-1) 1 [\[ECUC\\_EthTSyn\\_00113\]](#page-112-5) [EthTSynIcvGenerationFvIdRef](#page-113-0) 0..1 [\[ECUC\\_EthTSyn\\_00097\]](#page-113-1) [EthTSynIcvGenerationJobRef](#page-113-2) 1 [\[ECUC\\_EthTSyn\\_00100\]](#page-113-3)

<span id="page-111-3"></span>**[ECUC\_EthTSyn\_00098] Definition of EcucEnumerationParamDef EthTSynIcv**

**Pre-compile time** X All Variants

<span id="page-111-1"></span>ICV\_MAC Symmetric cryptography selection for the ICV generation.

ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Link time** –

**Post-build time** –

112 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Parameter Name Multiplicity ECUC ID**

Ethernet

<span id="page-112-2"></span>**[ECUC\_EthTSyn\_00101] Definition of EcucFloatParamDef EthTSynIcvGeneration**

<span id="page-112-0"></span>behaviour). A value of 0 disables the ICV timeout monitoring. Unit: Seconds

**Pre-compile time** X All Variants

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous

**Link time** –

<span id="page-112-3"></span>**Post-build time** –

<span id="page-112-4"></span>**[ECUC\_EthTSyn\_00099] Definition of EcucIntegerParamDef EthTSynIcvTx**

**Description** Length of ICV to be transmitted within Follow\_Up Message on the bus (in bytes).

**Link time** –

**Post-build time** –

<span id="page-112-5"></span>**[ECUC\_EthTSyn\_00113] Definition of EcucIntegerParamDef EthTSynTxAuthenti-**

**Description** This parameter specifies the number of authentication build attempts that are to be

<span id="page-112-1"></span>5

113 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

zero is set, then only one ICV generation attempt is done.

carried out when the generation of the ICV failed for a given Follow\_Up message. If

**Pre-compile time** X All Variants

**Timeout** d

**Parameter Name** EthTSynIcvGenerationTimeout **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-111-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Length** d

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynIcvTxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**cationBuildAttempts** d

**Multiplicity** 1

**Type** EcucIntegerParamDef

**Range** 0 .. 1061 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-111-2)

**Parameter Name** EthTSynTxAuthenticationBuildAttempts **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-111-2)

Ethernet

4

<span id="page-113-1"></span>**[ECUC\_EthTSyn\_00097] Definition of EcucReferenceDef EthTSynIcvGeneration**

<span id="page-113-0"></span>**Pre-compile time** X All Variants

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

114 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-113-3"></span>**[ECUC\_EthTSyn\_00100] Definition of EcucReferenceDef EthTSynIcvGeneration**

<span id="page-113-2"></span>**Pre-compile time** X All Variants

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

**Parameter Name** EthTSynIcvGenerationJobRef **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-111-2)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EthTSynIcvGenerationFvIdRef **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-111-2)

**Type** Symbolic name reference to StbMFreshnessValue

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

**JobRef** d

**FvIdRef** d

Ethernet

<span id="page-114-0"></span>**10.2.9 EthTSynGlobalTimeRxIcvVerification**

**Container Name** EthTSynGlobalTimeRxIcvVerification

**GlobalTimeRxIcvVerification** d

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Length** d

**Parent Container** [EthTSynPortConfig](#page-107-1)

**Parameter Name** EthTSynIcvRxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1061 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**[ECUC\_EthTSyn\_00104] Definition of EcucParamConfContainerDef EthTSyn**

<span id="page-114-1"></span>**Pre-compile time** X All Variants

**Description** This container collects configuration that shall be used for ICV verification.

**Link time** –

**Post-build time** –

[EthTSynIcvRxLength](#page-114-2) 1 [\[ECUC\\_EthTSyn\\_00107\]](#page-114-3) [EthTSynIcvVerificationAttempts](#page-115-2) 1 [\[ECUC\\_EthTSyn\\_00110\]](#page-115-3) [EthTSynIcvVerificationBase](#page-115-0) 1 [\[ECUC\\_EthTSyn\\_00106\]](#page-115-4) [EthTSynIcvVerificationTimeout](#page-115-1) 1 [\[ECUC\\_EthTSyn\\_00109\]](#page-115-5) [EthTSynRxAuthenticationBuildAttempts](#page-116-1) 1 [\[ECUC\\_EthTSyn\\_00112\]](#page-116-2) [EthTSynIcvVerificationFvIdRef](#page-116-0) 0..1 [\[ECUC\\_EthTSyn\\_00105\]](#page-116-3) [EthTSynIcvVerificationJobRef](#page-117-2) 1 [\[ECUC\\_EthTSyn\\_00108\]](#page-117-3)

<span id="page-114-3"></span>**[ECUC\_EthTSyn\_00107] Definition of EcucIntegerParamDef EthTSynIcvRx**

**Description** Length of ICV to be transmitted within Follow\_Up Message on the bus (in bytes).

**Link time** –

**Post-build time** –

115 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-114-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

Ethernet

<span id="page-115-3"></span>**[ECUC\_EthTSyn\_00110] Definition of EcucIntegerParamDef EthTSynIcvVerifica-**

**Description** This parameter specifies the number of ICV verification attempts that are to be carried

zero is set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Link time** –

**Post-build time** –

<span id="page-115-5"></span>**[ECUC\_EthTSyn\_00109] Definition of EcucFloatParamDef EthTSynIcvVerifica-**

**Description** Timeout of ICV verification (respective CSM job completion in asynchronous behavior).

<span id="page-115-1"></span>5

116 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

A value of 0 disables the ICV timeout monitoring. Unit: Seconds

<span id="page-115-4"></span>**[ECUC\_EthTSyn\_00106] Definition of EcucEnumerationParamDef EthTSynIcv**

**Pre-compile time** X All Variants

<span id="page-115-2"></span>out when the verification of the ICV failed for a given secured Follow\_Up message. If

<span id="page-115-0"></span>ICV\_MAC Symmetric cryptography selection for the ICV generation.

ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**tionAttempts** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**VerificationBase** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**tionTimeout** d

c

**Range**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** EthTSynIcvVerificationBase

**Type** EcucEnumerationParamDef

**Parameter Name** EthTSynIcvVerificationTimeout **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**Parameter Name** EthTSynIcvVerificationAttempts **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**Type** EcucIntegerParamDef

Ethernet

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-116-2"></span>**[ECUC\_EthTSyn\_00112] Definition of EcucIntegerParamDef EthTSynRxAuthen-**

**Description** This parameter specifies the number of authentication build attempts that are to be

**Link time** –

**Post-build time** –

**Description** This represents the reference to the FV taken to verify the ICV.

**Value Configuration Class Pre-compile time** X All Variants

**Type** Symbolic name reference to StbMFreshnessValue

<span id="page-116-3"></span>**[ECUC\_EthTSyn\_00105] Definition of EcucReferenceDef EthTSynIcvVerification**

<span id="page-116-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

117 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

zero is set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

<span id="page-116-1"></span>carried out when the verification of the ICV failed for a given Follow\_Up message. If

**Multiplicity** 1

**Value Configuration Class**

**ticationBuildAttempts** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Parameter Name** EthTSynIcvVerificationFvIdRef **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**Type** EcucIntegerParamDef

c

c

**FvIdRef** d

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynRxAuthenticationBuildAttempts **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**Type** EcucFloatParamDef

Ethernet

4

<span id="page-117-3"></span>**[ECUC\_EthTSyn\_00108] Definition of EcucReferenceDef EthTSynIcvVerification**

<span id="page-117-2"></span>**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

**[ECUC\_EthTSyn\_00067] Definition of EcucChoiceContainerDef EthTSynPort**

<span id="page-117-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

118 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Scope / Dependency** scope: local

**Multiplicity** 1

<span id="page-117-0"></span>**10.2.10 EthTSynPortRole**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**No Included Parameters**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Choice Container Name** EthTSynPortRole

**Parent Container** [EthTSynGlobalTimeDomain](#page-99-1)

**Description** Specifying the Role of the EthTSyn-Port (Master or Slave).

**Parameter Name** EthTSynIcvVerificationJobRef **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-114-1)

**Type** Symbolic name reference to CsmJob

c

c

**Role** d

**JobRef** d

Ethernet

required to have exactly one global time master, but may have multiple ports acting as time (sub-) master (see Time Gateway) to relay global time from the global time master to the time slaves. The global time master may or may not exist on the configured ECU. The exact role of the port is derived implicitly.

required to have at least one time slave. The configured ECU

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthIfCtrlIdx: EcucIntegerParamDef

+parameter

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

min = 0 max = 255 withAuto = true symbolicNameValue = true

EthTSynTxPduRef: EcucReferenceDef EthTSynTxPduId: EcucIntegerParamDef

EthTSynRxPduRef: EcucReferenceDef EthTSynRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

may or may not represent a time slave.

+choice

+choice

+destination

**Container Choices**

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

EthTSynPortConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

c

**Container Name Multiplicity Scope / Dependency**

+reference

+subContainer

+subContainer

+subContainer

[EthTSynGlobalTimeMaster](#page-126-2) 0..1 Configuration of a (global) time master. Each time domain is

[EthTSynGlobalTimeSlave](#page-133-0) 0..1 Configuration of a time slave. Each global time domain is

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeEthIfRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

EthTSynTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4: EthTSyn\_GlobalTimePdu**

119 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-119-4"></span>**[ECUC\_EthTSyn\_00122] Definition of EcucParamConfContainerDef EthTSynTx**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[EthTSynTxPduId](#page-119-2) 1 [\[ECUC\\_EthTSyn\\_00121\]](#page-119-3) [EthTSynTxPduRef](#page-120-1) 1 [\[ECUC\\_EthTSyn\\_00123\]](#page-120-3)

<span id="page-119-3"></span>**[ECUC\_EthTSyn\_00121] Definition of EcucIntegerParamDef EthTSynTxPduId**

<span id="page-119-0"></span>**10.2.11 EthTSynTxPdu**

**Container Name** EthTSynTxPdu **Parent Container** [EthTSynPortConfig](#page-107-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthTSynTxPduId **Parent Container** [EthTSynTxPdu](#page-119-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Description** PDU used for transmission.

<span id="page-119-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** PDU identifier used for TxConfirmation from LSduR.

<span id="page-119-2"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

120 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pdu**

d

c

d

*Status:* DRAFT

Ethernet

4

<span id="page-120-3"></span>**[ECUC\_EthTSyn\_00123] Definition of EcucReferenceDef EthTSynTxPduRef**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-120-4"></span>**[ECUC\_EthTSyn\_00124] Definition of EcucParamConfContainerDef EthTSynRx**

**Description** PDU used for reception. Supported MetaData entry: TIMETUPLE\_TYPE\_PTR

**Link time** –

**Post-build time** –

121 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-120-2"></span>**Tags:** atp.Status=draft

withAuto = true

**Description** Reference to the Pdu object representing the PDU.

<span id="page-120-1"></span>**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Parameter Name** EthTSynTxPduRef **Parent Container** [EthTSynTxPdu](#page-119-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** EthTSynRxPdu **Parent Container** [EthTSynPortConfig](#page-107-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

<span id="page-120-0"></span>**10.2.12 EthTSynRxPdu**

**Post-Build Variant Value** false

c

d

c

**Pdu**

d

*Status:* DRAFT

*Status:* DRAFT

Ethernet

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**Parameter Name** EthTSynRxPduId **Parent Container** [EthTSynRxPdu](#page-120-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** EthTSynRxPduRef **Parent Container** [EthTSynRxPdu](#page-120-2)

**Type** Reference to Pdu

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

c

d

c

d

**Parameter Name Multiplicity ECUC ID**

**Description** PDU identifier used for RxIndication from LSduR.

withAuto = true

**Description** Reference to the Pdu object representing the PDU.

<span id="page-121-2"></span>**Tags:** atp.Status=draft

<span id="page-121-0"></span>**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-121-3"></span>**[ECUC\_EthTSyn\_00126] Definition of EcucReferenceDef EthTSynRxPduRef**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

122 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[EthTSynRxPduId](#page-121-0) 1 [\[ECUC\\_EthTSyn\\_00125\]](#page-121-1) [EthTSynRxPduRef](#page-121-2) 1 [\[ECUC\\_EthTSyn\\_00126\]](#page-121-3)

<span id="page-121-1"></span>**[ECUC\_EthTSyn\_00125] Definition of EcucIntegerParamDef EthTSynRxPduId**

Ethernet

4

**[ECUC\_EthTSyn\_00068] Definition of EcucParamConfContainerDef EthTSyn**

<span id="page-122-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[EthTSynGlobalTimePdelayRespEnable](#page-123-0) 1 [\[ECUC\\_EthTSyn\\_00069\]](#page-123-1) [EthTSynGlobalTimePropagationDelay](#page-123-2) 1 [\[ECUC\\_EthTSyn\\_00070\]](#page-123-3) [EthTSynGlobalTimeTxPdelayReqPeriod](#page-124-0) 1 [\[ECUC\\_EthTSyn\\_00071\]](#page-124-1) [EthTSynPdelayLatencyThreshold](#page-124-2) 0..1 [\[ECUC\\_EthTSyn\\_00076\]](#page-124-3) [EthTSynPdelayRespAndRespFollowUpTimeout](#page-125-1) 1 [\[ECUC\\_EthTSyn\\_00074\]](#page-125-2) [EthTSynRateRatioEnable](#page-125-0) 1 [\[ECUC\\_EthTSyn\\_00118\]](#page-125-3) [EthTSynRateRatioMeasurementCount](#page-126-1) 1 [\[ECUC\\_EthTSyn\\_00117\]](#page-126-3)

123 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Scope / Dependency** scope: ECU

<span id="page-122-0"></span>**10.2.13 EthTSynPdelayConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** EthTSynPdelayConfig **Parent Container** [EthTSynPortConfig](#page-107-1)

**Description** Configuration of cyclic propagation delay measurement.

**Parameter Name Multiplicity ECUC ID**

**PdelayConfig** d

c

Ethernet

<span id="page-123-1"></span>**[ECUC\_EthTSyn\_00069] Definition of EcucBooleanParamDef EthTSynGlobal**

**Description** This parameter allows disabling Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages are expected.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-123-3"></span>**[ECUC\_EthTSyn\_00070] Definition of EcucFloatParamDef EthTSynGlobalTime**

**Description** If cyclic propagation delay measurement is enabled, this parameter represents the

measured propagation delay by a fixed value.

**Link time** –

**Post-build time** –

124 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

transmission is disabled.

transmission is enabled.

<span id="page-123-0"></span>FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

<span id="page-123-2"></span>default value of the propagation delay until the first actually measured propagation

If cyclic propagation delay measurement is disabled, this parameter replaces a

TRUE: Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

**TimePdelayRespEnable** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**PropagationDelay** d

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

**Parameter Name** EthTSynGlobalTimePdelayRespEnable

**Parameter Name** EthTSynGlobalTimePropagationDelay

delay is available.

Unit: seconds

**Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucFloatParamDef

**Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucBooleanParamDef

Ethernet

<span id="page-124-1"></span>**[ECUC\_EthTSyn\_00071] Definition of EcucFloatParamDef EthTSynGlobalTimeTx**

<span id="page-124-0"></span>A value of 0 disables the cyclic Pdelay measurement.

**Pre-compile time** X All Variants

**Description** This represents configuration of the TX period for Pdelay\_Req messages.

**Link time** –

**Post-build time** –

<span id="page-124-3"></span>**[ECUC\_EthTSyn\_00076] Definition of EcucFloatParamDef EthTSynPdelayLa-**

**Description** Threshold for calculated Pdelay. If a measured Pdelay exceeds EthTSynPdelayLatency

**Pre-compile time** X All Variants

<span id="page-124-2"></span>Threshold, this value is discarded.

**Link time** –

**Post-build time** –

125 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Unit: seconds

**Parameter Name** EthTSynGlobalTimeTxPdelayReqPeriod

Unit: seconds

**Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucFloatParamDef

**PdelayReqPeriod** d

**Multiplicity** 1

**Value Configuration Class**

**tencyThreshold** d

c

c

**Range** [0 .. 4] **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTSynPdelayLatencyThreshold

**Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 1E-5 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

Ethernet

<span id="page-125-2"></span>**[ECUC\_EthTSyn\_00074] Definition of EcucFloatParamDef EthTSynPdelayResp**

**Description** Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a Pdelay\_Req has

A value of 0 deactivates this timeout observation.

been transmitted resp. a Pdelay\_Resp has been received.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables/disables neighbor rate ratio calculation according to IEEE 802.1AS.

**Link time** –

**Post-build time** –

126 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-125-0"></span>**Tags:** atp.Status=draft

<span id="page-125-3"></span>**[ECUC\_EthTSyn\_00118] Definition of EcucBooleanParamDef EthTSynRateRatio**

**Parameter Name** EthTSynPdelayRespAndRespFollowUpTimeout

Unit: seconds

**AndRespFollowUpTimeout** d

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Enable**

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTSynRateRatioEnable **Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucBooleanParamDef

**Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucFloatParamDef

<span id="page-125-1"></span>Ethernet

<span id="page-126-3"></span>**[ECUC\_EthTSyn\_00117] Definition of EcucIntegerParamDef EthTSynRateRatio**

**Description** This parameter defines the number of successful pDelay measurements used to

**Link time** –

**Post-build time** –

<span id="page-126-4"></span>**[ECUC\_EthTSyn\_00008] Definition of EcucParamConfContainerDef EthTSyn**

**Description** Configuration of a (global) time master. Each time domain is required to have exactly

**Link time** –

**Post-build time** –

127 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

port is derived implicitly.

<span id="page-126-2"></span>one global time master, but may have multiple ports acting as time (sub-) master (see Time Gateway) to relay global time from the global time master to the time slaves. The global time master may or may not exist on the configured ECU. The exact role of the

**Tags:** atp.Status=draft

<span id="page-126-1"></span>calculate the neighbor rate ratio according to IEEE 802.1AS.

**Pre-compile time** X All Variants

**MeasurementCount**

**Multiplicity** 1

**Value Configuration Class**

**GlobalTimeMaster** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-126-0"></span>**10.2.14 EthTSynGlobalTimeMaster**

**Container Name** EthTSynGlobalTimeMaster

**Parent Container** [EthTSynPortRole](#page-117-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Parameter Name** EthTSynRateRatioMeasurementCount

**Parent Container** [EthTSynPdelayConfig](#page-122-1)

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

Ethernet

<span id="page-127-0"></span>message elements shall be used for CRC calculation.

**Included Parameters**

**Included Containers**

**sumeTime** d

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**GlobalTimeTxCrcSecured** d

**Multiplicity** 1

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthTSynCyclicMsgResumeTime **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Parameter Name** EthTSynGlobalTimeTxCrcSecured **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucEnumerationParamDef

**Type** EcucFloatParamDef

[EthTSynCyclicMsgResumeTime](#page-127-0) 1 [\[ECUC\\_EthTSyn\\_00047\]](#page-127-1) [EthTSynGlobalTimeTxCrcSecured](#page-127-2) 1 [\[ECUC\\_EthTSyn\\_00039\]](#page-127-3) [EthTSynHoldOverTime](#page-128-1) 0..1 [\[ECUC\\_EthTSyn\\_00115\]](#page-128-2) [EthTSynImmediateTimeSync](#page-128-0) 1 [\[ECUC\\_EthTSyn\\_00046\]](#page-128-3) [EthTSynTLVFollowUpICVSubTLV](#page-129-0) 1 [\[ECUC\\_EthTSyn\\_00095\]](#page-129-1) [EthTSynTxSubTLVStatus](#page-129-2) 1 [\[ECUC\\_EthTSyn\\_00036\]](#page-129-3) [EthTSynTxSubTLVTime](#page-130-0) 1 [\[ECUC\\_EthTSyn\\_00035\]](#page-130-1) [EthTSynTxSubTLVUserData](#page-130-2) 1 [\[ECUC\\_EthTSyn\\_00037\]](#page-130-3)

[EthTSynCrcTimeFlagsTxSecured](#page-132-1) 0..1 This container collects definitions which parts of the Follow\_Up

<span id="page-127-1"></span>**[ECUC\_EthTSyn\_00047] Definition of EcucFloatParamDef EthTSynCyclicMsgRe-**

**Description** Defines the time where the 1st regular cycle time based message transmission takes

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

<span id="page-127-3"></span>**[ECUC\_EthTSyn\_00039] Definition of EcucEnumerationParamDef EthTSyn**

**Range** CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not

5

128 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-127-2"></span>supported.

place, after an immediate transmission before. Unit: seconds

**Pre-compile time** X All Variants

Ethernet

4

<span id="page-128-2"></span>**[ECUC\_EthTSyn\_00115] Definition of EcucFloatParamDef EthTSynHoldOver**

**Description** Parameter to define timeout for transmission of Sync and Follow\_Up messages on

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-128-3"></span>**[ECUC\_EthTSyn\_00046] Definition of EcucBooleanParamDef EthTSynImmediate**

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Eth

**Link time** –

5

129 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-128-0"></span>TSyn\_MainFunction().

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

port.Unit: seconds

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** 3 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parameter Name** EthTSynImmediateTimeSync **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parameter Name** EthTSynHoldOverTime **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

c

c

**TimeSync** d

**Time** d

CRC\_SUPPORTED This represents a configuration where CRC is supported.

<span id="page-128-1"></span>Master ports in absence of reception of Sync and Follow\_Up messages on Slave

Ethernet

4

<span id="page-129-1"></span>**[ECUC\_EthTSyn\_00095] Definition of EcucBooleanParamDef EthTSynTLVFollow**

**Description** This represents the configuration of whether an AUTOSAR Follow\_Up ICV Sub-TLV is

**Pre-compile time** X All Variants

Up ICV Sub-TLV is not used.

**Link time** –

**Post-build time** –

<span id="page-129-3"></span>**[ECUC\_EthTSyn\_00036] Definition of EcucBooleanParamDef EthTSynTxSub**

**Description** Definition of whether (true) or not (false) a Sub-TLV:Status Secured or Sub-TLV:Status

**Link time** –

**Post-build time** –

130 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-129-2"></span>Not Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

<span id="page-129-0"></span>used or not. - true: This represents a configuration where an AUTOSAR Follow\_Up ICV Sub-TLV is used. - false: This represents a configuration where an AUTOSAR Follow\_

**Post-build time** –

**Scope / Dependency** scope: local

**Parameter Name** EthTSynTLVFollowUpICVSubTLV **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynTxSubTLVStatus **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucBooleanParamDef

c

c

c

**TLVStatus** d

**UpICVSubTLV** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

Ethernet

<span id="page-130-1"></span>**[ECUC\_EthTSyn\_00035] Definition of EcucBooleanParamDef EthTSynTxSubTLV-**

**Description** Definition of whether (true) or not (false) a Sub-TLV:Time Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

**Link time** –

**Post-build time** –

<span id="page-130-3"></span>**[ECUC\_EthTSyn\_00037] Definition of EcucBooleanParamDef EthTSynTxSub**

**Description** Definition of whether (true) or not (false) a Sub-TLV:UserData Secured or Sub-TLV:User

**Link time** –

**Post-build time** –

131 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

<span id="page-130-2"></span>Data Not Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

<span id="page-130-0"></span>**Pre-compile time** X All Variants

**Time** d

c

c

**Parameter Name** EthTSynTxSubTLVTime **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynTxSubTLVUserData **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**TLVUserData** d

Ethernet

EthTSynTxSubTLVStatus: EcucBooleanParamDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

EcucFloatParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcMessageLength: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+parameter

defaultValue = false

defaultValue = false

defaultValue = true

min = 0 max = INF

EcucBooleanParamDef EthTSynCyclicMsgResumeTime:

+parameter

defaultValue = false

+parameter

defaultValue = false

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EthTSynTxSubTLVUserData: EcucBooleanParamDef

EthTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

EthTSynCrcTimeFlagsTxSecured: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

EthTSynImmediateTimeSync:

EthTSynTLVFollowUpICVSubTLV: EcucBooleanParamDef

> EthTSynHoldOverTime: EcucFloatParamDef

**Figure 10.5: EthTSyn\_GlobalTimeMaster**

**[ECUC\_EthTSyn\_00057] Definition of EcucParamConfContainerDef EthTSynCrc**

132 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = INF defaultValue = 3 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-131-0"></span>**10.2.15 EthTSynCrcTimeFlagsTxSecured**

**TimeFlagsTxSecured** d

+parameter

+parameter

EthTSynTxSubTLVTime: EcucBooleanParamDef

Ethernet

**Container Name** EthTSynCrcTimeFlagsTxSecured **Parent Container** [EthTSynGlobalTimeMaster](#page-126-2)

tion below container [EthTSynCrcFlagsRxValidated.](#page-139-3)

tion below container [EthTSynCrcFlagsRxValidated.](#page-139-3)

tion below container [EthTSynCrcFlagsRxValidated.](#page-139-3)

below container [EthTSynCrcFlagsRxValidated.](#page-139-3)

<span id="page-132-0"></span>**10.2.16 EthTSynGlobalTimeSlave**

**GlobalTimeSlave** d

inition below container [EthTSynCrcFlagsRxValidated.](#page-139-3)

see definition below container [EthTSynCrcFlagsRxValidated.](#page-139-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Description** This container collects definitions which parts of the Follow\_Up message elements

**Pre-compile time** X All Variants

<span id="page-132-1"></span>shall be used for CRC calculation.

**Link time** –

**Post-build time** –

[EthTSynCrcCorrectionField](#page-132-2) 1 [\[ECUC\\_EthTSyn\\_00042\]](#page-139-1) [EthTSynCrcDomainNumber](#page-132-3) 1 [\[ECUC\\_EthTSyn\\_00041\]](#page-140-0) [EthTSynCrcMessageLength](#page-132-4) 1 [\[ECUC\\_EthTSyn\\_00040\]](#page-140-1) [EthTSynCrcPreciseOriginTimestamp](#page-132-5) 1 [\[ECUC\\_EthTSyn\\_00045\]](#page-140-2) [EthTSynCrcSequenceId](#page-132-6) 1 [\[ECUC\\_EthTSyn\\_00044\]](#page-141-1) [EthTSynCrcSourcePortIdentity](#page-132-7) 1 [\[ECUC\\_EthTSyn\\_00043\]](#page-141-2)

<span id="page-132-2"></span>For parameter table [\[ECUC\\_EthTSyn\\_00042\]](#page-139-1) [EthTSynCrcCorrectionField,](#page-139-2) see defini-

<span id="page-132-3"></span>For parameter table [\[ECUC\\_EthTSyn\\_00041\]](#page-140-0) [EthTSynCrcDomainNumber,](#page-140-3) see defini-

<span id="page-132-4"></span>For parameter table [\[ECUC\\_EthTSyn\\_00040\]](#page-140-1) [EthTSynCrcMessageLength,](#page-140-4) see defini-

<span id="page-132-5"></span>For parameter table [\[ECUC\\_EthTSyn\\_00045\]](#page-140-2) [EthTSynCrcPreciseOriginTimestamp,](#page-140-5)

<span id="page-132-6"></span>For parameter table [\[ECUC\\_EthTSyn\\_00044\]](#page-141-1) [EthTSynCrcSequenceId,](#page-141-3) see definition

<span id="page-132-7"></span>For parameter table [\[ECUC\\_EthTSyn\\_00043\]](#page-141-2) [EthTSynCrcSourcePortIdentity,](#page-141-4) see def-

<span id="page-132-8"></span>**[ECUC\_EthTSyn\_00009] Definition of EcucParamConfContainerDef EthTSyn**

133 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Parameter Name Multiplicity ECUC ID**

Ethernet

**Container Name** EthTSynGlobalTimeSlave

**Description** Configuration of a time slave. Each global time domain is required to have at least one

**Link time** –

**Post-build time** –

[EthTSynGlobalTimeFollowUpTimeout](#page-133-1) 1 [\[ECUC\\_EthTSyn\\_00007\]](#page-133-2) [EthTSynGlobalTimeSequenceCounterHysteresis](#page-134-0) 1 [\[ECUC\\_EthTSyn\\_00084\]](#page-134-1) [EthTSynGlobalTimeSequenceCounterJumpWidth](#page-134-2) 1 [\[ECUC\\_EthTSyn\\_00083\]](#page-134-3) [EthTSynRxCrcValidated](#page-134-4) 1 [\[ECUC\\_EthTSyn\\_00049\]](#page-134-5) [EthTSynRxIcvVerificationType](#page-135-0) 1 [\[ECUC\\_EthTSyn\\_00103\]](#page-135-1) [EthTSynRxSubTLVStatus](#page-136-0) 1 [\[ECUC\\_EthTSyn\\_00086\]](#page-136-1) [EthTSynRxSubTLVTime](#page-136-2) 1 [\[ECUC\\_EthTSyn\\_00085\]](#page-136-3) [EthTSynRxSubTLVUserData](#page-137-0) 1 [\[ECUC\\_EthTSyn\\_00087\]](#page-137-1)

[EthTSynCrcFlagsRxValidated](#page-139-3) 0..1 This container collects definitions which parts of the Follow\_Up

<span id="page-133-2"></span>**[ECUC\_EthTSyn\_00007] Definition of EcucFloatParamDef EthTSynGlobalTime**

A value of 0 deactivates this timeout observation.

**Pre-compile time** X All Variants

**Description** Timeout value of the Follow\_Up message (of the subsequent Sync message).

**Link time** –

**Post-build time** –

134 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-133-1"></span>message elements shall be included in CRC validation.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** EthTSynGlobalTimeFollowUpTimeout

Unit: seconds

**Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucFloatParamDef

**Pre-compile time** X All Variants

<span id="page-133-0"></span>time slave. The configured ECU may or may not represent a time slave.

**Parent Container** [EthTSynPortRole](#page-117-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**FollowUpTimeout** d

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

Ethernet

<span id="page-134-1"></span>**[ECUC\_EthTSyn\_00084] Definition of EcucIntegerParamDef EthTSynGlobalTime**

**Description** EthTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Pre-compile time** X All Variants

until a Time Tuple is forwarded to the StbM.

**Link time** –

**Post-build time** –

**Description** The SequenceCounterJumpWidth specifies the maximum allowed jump of the

**Link time** –

**Post-build time** –

**Description** Definition of whether or not validation of the CRC takes place.

<span id="page-134-5"></span>**[ECUC\_EthTSyn\_00049] Definition of EcucEnumerationParamDef EthTSynRxCrc**

<span id="page-134-4"></span>5

135 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-134-3"></span>**[ECUC\_EthTSyn\_00083] Definition of EcucIntegerParamDef EthTSynGlobalTime**

<span id="page-134-2"></span>Sequence Counter between two consecutive Sync messages.

**Pre-compile time** X All Variants

valid message pairs that are required by the Time Slave while being in Timeout state

**Parameter Name** EthTSynGlobalTimeSequenceCounterHysteresis

**Parameter Name** EthTSynGlobalTimeSequenceCounterJumpWidth

**SequenceCounterHysteresis** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Validated** d

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SequenceCounterJumpWidth** d

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** EthTSynRxCrcValidated **Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucEnumerationParamDef

**Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucIntegerParamDef

**Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucIntegerParamDef

<span id="page-134-0"></span>Ethernet

EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x50 or 0x60.

EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x50 or 0x60, that

EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x50 or 0x60, that contain an incorrect CRC value. EthTSyn rejects Follow\_Up messages with Sub-TLVs of Type

<span id="page-135-0"></span>Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

contain an incorrect CRC value.

CRC\_IGNORED EthTSyn ignores any CRC inside the Sub-TLVs. CRC\_NOT\_VALIDATED If EthTSynMessageCompliance is set to FALSE:

CRC\_OPTIONAL If EthTSynMessageCompliance is set to FALSE:

CRC\_VALIDATED If EthTSynMessageCompliance is set to FALSE:

0x51 or 0x61.

ICV\_IGNORED The Timesync module shall not verify the ICV. ICV\_NOT\_VERIFIED The Timesync module accepts only Time

ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

ICV\_VERIFIED The Timesync module accepts only Time

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

136 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

messages are ignored.

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV verification shall be supported.

<span id="page-135-1"></span>**[ECUC\_EthTSyn\_00103] Definition of EcucEnumerationParamDef EthTSynRxIcv**

**Range**

c

**Range**

c

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTSynRxIcvVerificationType **Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**VerificationType** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

Ethernet

<span id="page-136-1"></span>**[ECUC\_EthTSyn\_00086] Definition of EcucBooleanParamDef EthTSynRxSub**

**Description** Definition of whether or not a Sub-TLV:Status Secured or Sub-TLV:Status Not Secured

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-136-3"></span>**[ECUC\_EthTSyn\_00085] Definition of EcucBooleanParamDef EthTSynRxSub**

**Description** Definition of whether or not a Sub-TLV:Time Secured shall be present and shall be

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

137 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

<span id="page-136-2"></span>evaluated when processing a received Follow\_Up message

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-136-0"></span>shall be present and shall be evaluated when processing a received Follow\_Up

**TLVStatus** d

**Parameter Name** EthTSynRxSubTLVStatus **Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**TLVTime** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynRxSubTLVTime **Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucBooleanParamDef

message.

Ethernet

<span id="page-137-1"></span>**[ECUC\_EthTSyn\_00087] Definition of EcucBooleanParamDef EthTSynRxSub**

**Description** Definition of whether or not a Sub-TLV:UserData Secured or Sub-TLV:UserData Not

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

138 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-137-0"></span>Secured shall be present and shall be evaluated when processing a received Follow\_

**TLVUserData** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EthTSynRxSubTLVUserData **Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Type** EcucBooleanParamDef

Up message

Ethernet

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

ICV\_VERIFIED: EcucEnumerationLiteralDef ICV\_IGNORED: EcucEnumerationLiteralDef

ICV\_NOT\_VERIFIED: EcucEnumerationLiteralDef ICV\_OPTIONAL: EcucEnumerationLiteralDef

> EthTSynRxSubTLVTime: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynRxSubTLVStatus: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1

EthTSynCrcMessageLength: EcucBooleanParamDef

CRC\_IGNORED: EcucEnumerationLiteralDef CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef CRC\_OPTIONAL: EcucEnumerationLiteralDef

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+literal

+literal

defaultValue = false

defaultValue = false

defaultValue = true

+literal

+literal

+literal

+literal

defaultValue = false

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeFollowUpTimeout: EcucFloatParamDef

> EthTSynRxCrcValidated: EcucEnumerationParamDef

EthTSynCrcFlagsRxValidated: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

EthTSynRxIcvVerificationType: EcucEnumerationParamDef

EthTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

**Figure 10.6: EthTSyn\_GlobalTimeSlave**

139 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

EthTSynRxSubTLVUserData: upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 65535 defaultValue = 0

+parameter

+parameter

+parameter

+parameter

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4

+parameter

+subContainer

+parameter

Ethernet

<span id="page-139-0"></span>**10.2.17 EthTSynCrcFlagsRxValidated**

**Container Name** EthTSynCrcFlagsRxValidated **Parent Container** [EthTSynGlobalTimeSlave](#page-133-0)

**Parameter Name** EthTSynCrcCorrectionField

**Type** EcucBooleanParamDef

**FlagsRxValidated** d

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**rectionField** d

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

**[ECUC\_EthTSyn\_00050] Definition of EcucParamConfContainerDef EthTSynCrc**

**Description** This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC validation.

**Link time** –

**Post-build time** –

[EthTSynCrcCorrectionField](#page-139-2) 1 [\[ECUC\\_EthTSyn\\_00042\]](#page-139-1) [EthTSynCrcDomainNumber](#page-140-3) 1 [\[ECUC\\_EthTSyn\\_00041\]](#page-140-0) [EthTSynCrcMessageLength](#page-140-4) 1 [\[ECUC\\_EthTSyn\\_00040\]](#page-140-1) [EthTSynCrcPreciseOriginTimestamp](#page-140-5) 1 [\[ECUC\\_EthTSyn\\_00045\]](#page-140-2) [EthTSynCrcSequenceId](#page-141-3) 1 [\[ECUC\\_EthTSyn\\_00044\]](#page-141-1) [EthTSynCrcSourcePortIdentity](#page-141-4) 1 [\[ECUC\\_EthTSyn\\_00043\]](#page-141-2)

<span id="page-139-1"></span>**[ECUC\_EthTSyn\_00042] Definition of EcucBooleanParamDef EthTSynCrcCor-**

**Pre-compile time** X All Variants

**Parent Container** [EthTSynCrcFlagsRxValidated,](#page-139-3) [EthTSynCrcTimeFlagsTxSecured](#page-132-1)

<span id="page-139-2"></span>calculation.

**Description** correctionField from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

140 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**Parameter Name Multiplicity ECUC ID**

<span id="page-139-3"></span>**Pre-compile time** X All Variants

Ethernet

<span id="page-140-0"></span>**[ECUC\_EthTSyn\_00041] Definition of EcucBooleanParamDef EthTSynCrcDo-**

**Pre-compile time** X All Variants

**Parent Container** [EthTSynCrcFlagsRxValidated,](#page-139-3) [EthTSynCrcTimeFlagsTxSecured](#page-132-1)

<span id="page-140-3"></span>calculation.

**Description** domainNumber from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Parent Container** [EthTSynCrcFlagsRxValidated,](#page-139-3) [EthTSynCrcTimeFlagsTxSecured](#page-132-1)

<span id="page-140-4"></span>calculation.

<span id="page-140-1"></span>**[ECUC\_EthTSyn\_00040] Definition of EcucBooleanParamDef EthTSynCrcMes-**

**Pre-compile time** X All Variants

**Description** messageLength from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Parent Container** [EthTSynCrcFlagsRxValidated,](#page-139-3) [EthTSynCrcTimeFlagsTxSecured](#page-132-1)

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-140-2"></span>**[ECUC\_EthTSyn\_00045] Definition of EcucBooleanParamDef EthTSynCrcPre-**

**Description** preciseOriginTimestamp from the Follow\_Up Message Field shall be included in CRC

<span id="page-140-5"></span>5

141 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

**mainNumber** d

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**ciseOriginTimestamp** d

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**sageLength** d

c

c

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTSynCrcDomainNumber

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynCrcMessageLength

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynCrcPreciseOriginTimestamp

**Type** EcucBooleanParamDef

calculation.

Ethernet

4

<span id="page-141-1"></span>**[ECUC\_EthTSyn\_00044] Definition of EcucBooleanParamDef EthTSynCrcSe-**

**Description** sequenceId from the Follow\_Up Message Header shall be included in CRC calculation.

**Link time** –

**Post-build time** –

**Parent Container** [EthTSynCrcFlagsRxValidated,](#page-139-3) [EthTSynCrcTimeFlagsTxSecured](#page-132-1)

<span id="page-141-4"></span>calculation.

<span id="page-141-2"></span>**[ECUC\_EthTSyn\_00043] Definition of EcucBooleanParamDef EthTSynCrcSource**

**Description** sourcePortIdentity from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Note**: If a Time Master transmits Timesync messages for a Time Domain via multiple

142 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet controllers, the EthTSyn allows for different configuration options:

**Pre-compile time** X All Variants

<span id="page-141-3"></span>**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Parent Container** [EthTSynCrcFlagsRxValidated,](#page-139-3) [EthTSynCrcTimeFlagsTxSecured](#page-132-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

<span id="page-141-0"></span>**10.3 Constraints**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**PortIdentity** d

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** EthTSynCrcSequenceId

**Type** EcucBooleanParamDef

**Parameter Name** EthTSynCrcSourcePortIdentity

**Type** EcucBooleanParamDef

c

c

c

**quenceId** d

Ethernet

1. a Time Domain container ([EthTSynGlobalTimeDomain](#page-99-1)) references multiple

2. a Time Domain container references only one Ethernet controller. In this case one Time Domain container needs to be configured per Ethernet controller and each Time Domain is configured using the same Time Domain Id ([EthTSyn-](#page-101-1)

<span id="page-142-3"></span>**[constr\_0001]** dThe [EthTSynPortConfig](#page-107-1) container exists for Synchronized Time

<span id="page-142-4"></span>**[constr\_0002]** dIf the CSM job used to generate ICV is configured in synchronous

<span id="page-142-5"></span>**[constr\_0003]** dIf the CSM job used to verify ICV is configured in synchronous behav-

<span id="page-142-6"></span>**[constr\_0004]** dThe parameter [EthTSynGlobalTimeTxPeriod](#page-108-1) shall determine the transmission interval of Sync messages. It shall be available if and only if the parameter

Note: Configuring different [EthTSynGlobalTimeTxPeriod](#page-108-1) for different port requires

<span id="page-142-7"></span>**[constr\_0005]** dThe parameter [EthTSynGlobalTimePortRole](#page-108-0) shall not be configured as TIME\_SLAVE for two ports under same [EthTSynGlobalTimeDomain](#page-99-1).c

<span id="page-142-1"></span>**[constr\_0006] Configuration for VLAN Support** dIf parameter [EthTSynFramePrio](#page-100-0) exists for a Time Domain, at least one Virtual Ethernet Controller ([EthTSynGlobal-](#page-102-2)

dThe configuration of [EthTSynTxPdu](#page-119-1) and [EthTSynRxPdu](#page-120-2) shall refer to PDUs where KeepLocalPduBuffer is set to FALSE. Otherwise the configuration shall be rejected

143 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

[TimeEthIfRef](#page-102-2)) referenced by the Time Domain shall refer to a tagged VLAN.c

<span id="page-142-2"></span>**[constr\_0007] Support of PDUs with KeepLocalPduBuffer set to FALSE**

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-11-5).

Ethernet controllers (([EthTSynGlobalTimeEthIfRef](#page-102-2)).

behaviour, the [EthTSynIcvGenerationTimeout](#page-112-0) shall be set to 0.c

[EthTSynGlobalTimePortRole](#page-108-0) is set to TIME\_MASTER or DYNAMIC.c

ior, the [EthTSynIcvVerificationTimeout](#page-115-1) shall be set to 0.c

Domains ([EthTSynGlobalTimeDomain](#page-99-1) 0 .. 127) only.c

[GlobalTimeDomainId](#page-101-1)).

the involvement of StbM.

*Status:* DRAFT

<span id="page-142-0"></span>**10.4 Published Information**

as invalid.c

Ethernet

<span id="page-143-0"></span>**A Not applicable requirements**

*Upstream requirements:* RS\_TS\_00003, RS\_TS\_00004, RS\_TS\_00005, RS\_TS\_00006, RS\_-

RS\_TS\_20071, RS\_TS\_20073, RS\_TS\_20074 dThis specification item references requirements from RS Time Synchronization [1] that are not applicable to EthTSyn, because they are allocated either to other network specific Time Sync modules (CAN, FlexRay) or to the Synchronized Time-Base Man-

*Upstream requirements:* SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_-

dThis specification item references requirements, that cannot be traced because they

*Upstream requirements:* SRS\_BSW\_00345, SRS\_BSW\_00369, SRS\_BSW\_00383, SRS\_BSW\_- 00384, SRS\_BSW\_00399, SRS\_BSW\_00419 dThis specification item references requirements, that cannot be traced to a specific

Note: These requirements are generic in nature and would affect all or very many requirements or cannot be traced to any requirement at all (but just explanatory chapters

*Upstream requirements:* SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00336, SRS\_BSW\_-

144 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

SRS\_BSW\_00472

dThese requirements are not applicable to EthTSyn.c

00375, SRS\_BSW\_00416, SRS\_BSW\_00422, SRS\_BSW\_00425, SRS\_BSW\_00432, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_- 00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471,

SRS\_BSW\_00396, SRS\_BSW\_00403, SRS\_BSW\_00478

TS\_00007, RS\_TS\_00008, RS\_TS\_00009, RS\_TS\_00010, RS\_TS\_- 00011, RS\_TS\_00014, RS\_TS\_00015, RS\_TS\_00016, RS\_TS\_00017, RS\_TS\_00018, RS\_TS\_00019, RS\_TS\_00021, RS\_TS\_00024, RS\_- TS\_00025, RS\_TS\_00026, RS\_TS\_00027, RS\_TS\_00029, RS\_TS\_- 00030, RS\_TS\_00031, RS\_TS\_00032, RS\_TS\_00033, RS\_TS\_00035, RS\_TS\_00036, RS\_TS\_00037, RS\_TS\_00038, RS\_TS\_00039, RS\_- TS\_20040, RS\_TS\_20041, RS\_TS\_20042, RS\_TS\_20043, RS\_TS\_- 20045, RS\_TS\_20046, RS\_TS\_20060, RS\_TS\_20068, RS\_TS\_20070,

00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395,

<span id="page-143-1"></span>**[SWS\_EthTSyn\_NA\_00996]**

ager (StbM) module.c

<span id="page-143-2"></span>**[SWS\_EthTSyn\_NA\_00997]**

apply only to EcuC elements.c

<span id="page-143-3"></span>**[SWS\_EthTSyn\_NA\_00998]**

spec item in the EthTSyn.c

<span id="page-143-4"></span>**[SWS\_EthTSyn\_NA\_00999]**

of the SWS).

Note: EcuC elements do not support trace links

Ethernet

<span id="page-144-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**AUTOSAR Release R24-11**

<span id="page-144-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-144-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-144-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-144-5"></span>**B.1.4 Added Constraints in R24-11**

[\[constr\\_0006\]](#page-142-1) [\[constr\\_0007\]](#page-142-2)

[Syn\\_00203\]](#page-33-2) [\[SWS\\_EthTSyn\\_00210\]](#page-22-1) [\[SWS\\_EthTSyn\\_00261\]](#page-60-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-144-1"></span>**B.1 Traceable item history of this document according to**

[\[ECUC\\_EthTSyn\\_00120\]](#page-94-2) [\[ECUC\\_EthTSyn\\_00121\]](#page-119-3) [\[ECUC\\_EthTSyn\\_00122\]](#page-119-4) [\[ECUC\\_EthTSyn\\_00123\]](#page-120-3) [\[ECUC\\_EthTSyn\\_00124\]](#page-120-4) [\[ECUC\\_EthTSyn\\_00125\]](#page-121-1) [\[ECUC\\_EthTSyn\\_00126\]](#page-121-3) [\[ECUC\\_EthTSyn\\_00127\]](#page-96-4) [\[SWS\\_EthTSyn\\_00417\]](#page-20-6) [\[SWS\\_-](#page-21-2) [EthTSyn\\_00418\]](#page-21-2) [\[SWS\\_EthTSyn\\_00419\]](#page-21-3) [\[SWS\\_EthTSyn\\_00420\]](#page-21-4) [\[SWS\\_EthTSyn\\_-](#page-60-2)

[\[ECUC\\_EthTSyn\\_00003\]](#page-89-2) [\[ECUC\\_EthTSyn\\_00008\]](#page-126-4) [\[ECUC\\_EthTSyn\\_00009\]](#page-132-8) [\[ECUC\\_EthTSyn\\_00034\]](#page-100-2) [\[ECUC\\_EthTSyn\\_00049\]](#page-134-5) [\[ECUC\\_EthTSyn\\_00063\]](#page-106-5) [\[SWS\\_-](#page-25-0) [EthTSyn\\_00014\]](#page-25-0) [\[SWS\\_EthTSyn\\_00031\]](#page-64-3) [\[SWS\\_EthTSyn\\_00040\]](#page-70-1) [\[SWS\\_EthTSyn\\_-](#page-70-2) [00041\]](#page-70-2) [\[SWS\\_EthTSyn\\_00042\]](#page-71-1) [\[SWS\\_EthTSyn\\_00047\]](#page-76-0) [\[SWS\\_EthTSyn\\_00049\]](#page-27-0) [\[SWS\\_EthTSyn\\_00124\]](#page-26-1) [\[SWS\\_EthTSyn\\_00128\]](#page-45-0) [\[SWS\\_EthTSyn\\_00160\]](#page-26-2) [\[SWS\\_EthT-](#page-27-1)[Syn\\_00161\]](#page-27-1) [\[SWS\\_EthTSyn\\_00162\]](#page-20-5) [\[SWS\\_EthTSyn\\_00174\]](#page-72-2) [\[SWS\\_EthTSyn\\_00175\]](#page-71-2) [\[SWS\\_EthTSyn\\_00200\]](#page-24-1) [\[SWS\\_EthTSyn\\_00201\]](#page-24-2) [\[SWS\\_EthTSyn\\_00202\]](#page-31-1) [\[SWS\\_EthT-](#page-33-2)

[ECUC\_EthTSyn\_00038] [ECUC\_EthTSyn\_00062] [ECUC\_EthTSyn\_00088] [SWS\_- EthTSyn\_00086] [SWS\_EthTSyn\_00087] [SWS\_EthTSyn\_00136] [SWS\_EthTSyn\_-

145 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

00148] [SWS\_EthTSyn\_00198] [SWS\_EthTSyn\_00199] [SWS\_EthTSyn\_00262]

[92000\]](#page-60-2) [\[SWS\\_EthTSyn\\_92001\]](#page-61-0) [\[SWS\\_EthTSyn\\_92002\]](#page-61-1) [\[SWS\\_EthTSyn\\_92003\]](#page-61-2)

Ethernet

<span id="page-145-0"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-145-1"></span>**B.1.6 Deleted Constraints in R24-11**

<span id="page-145-3"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-145-4"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-145-5"></span>**B.2.3 Deleted Specification Items in R23-11**

**lease R23-11**

<span id="page-145-2"></span>**B.2 Change History of this document according to AUTOSAR Re-**

[\[SWS\\_EthTSyn\\_00263\]](#page-27-2) [\[SWS\\_EthTSyn\\_00264\]](#page-27-3) [\[SWS\\_EthTSyn\\_00265\]](#page-31-3) [\[SWS\\_EthT-](#page-47-0)[Syn\\_00266\]](#page-47-0) [\[SWS\\_EthTSyn\\_00267\]](#page-47-1) [\[SWS\\_EthTSyn\\_00268\]](#page-48-0) [\[SWS\\_EthTSyn\\_00400\]](#page-36-2) [\[SWS\\_EthTSyn\\_00401\]](#page-36-3) [\[SWS\\_EthTSyn\\_00402\]](#page-40-0) [\[SWS\\_EthTSyn\\_00403\]](#page-40-1) [\[SWS\\_EthT-](#page-40-2)[Syn\\_00404\]](#page-40-2) [\[SWS\\_EthTSyn\\_00405\]](#page-40-3) [\[SWS\\_EthTSyn\\_00406\]](#page-40-4) [\[SWS\\_EthTSyn\\_00407\]](#page-53-0) [\[SWS\\_EthTSyn\\_00408\]](#page-53-1) [\[SWS\\_EthTSyn\\_00409\]](#page-53-2) [\[SWS\\_EthTSyn\\_00410\]](#page-53-3) [\[SWS\\_EthT-](#page-53-4)[Syn\\_00411\]](#page-53-4) [\[SWS\\_EthTSyn\\_00412\]](#page-45-3) [\[SWS\\_EthTSyn\\_00413\]](#page-45-4) [\[SWS\\_EthTSyn\\_00414\]](#page-43-3) [\[SWS\\_EthTSyn\\_00415\]](#page-43-4) [\[SWS\\_EthTSyn\\_00416\]](#page-43-5) [\[SWS\\_EthTSyn\\_NA\\_00996\]](#page-143-1) [\[SWS\\_-](#page-143-2)

[EthTSyn\\_NA\\_00997\]](#page-143-2) [\[SWS\\_EthTSyn\\_NA\\_00998\]](#page-143-3) [\[SWS\\_EthTSyn\\_NA\\_00999\]](#page-143-4)

[\[SWS\\_EthTSyn\\_00017\]](#page-32-0) [\[SWS\\_EthTSyn\\_00030\]](#page-62-3) [\[SWS\\_EthTSyn\\_00031\]](#page-64-3) [\[SWS\\_EthT-](#page-72-1)[Syn\\_00043\]](#page-72-1) [\[SWS\\_EthTSyn\\_00047\]](#page-76-0) [\[SWS\\_EthTSyn\\_00052\]](#page-46-0) [SWS\_EthTSyn\_00086] [\[SWS\\_EthTSyn\\_00127\]](#page-32-1) [\[SWS\\_EthTSyn\\_00128\]](#page-45-0) [SWS\_EthTSyn\_00136] [\[SWS\\_EthT-](#page-36-0)[Syn\\_00137\]](#page-36-0) [\[SWS\\_EthTSyn\\_00139\]](#page-36-1) [\[SWS\\_EthTSyn\\_00150\]](#page-48-2) [\[SWS\\_EthTSyn\\_00172\]](#page-67-2) [\[SWS\\_EthTSyn\\_00190\]](#page-46-1) [\[SWS\\_EthTSyn\\_00210\]](#page-22-1) [\[SWS\\_EthTSyn\\_00211\]](#page-31-2) [\[SWS\\_EthT-](#page-27-4)[Syn\\_00224\]](#page-27-4) [\[SWS\\_EthTSyn\\_00225\]](#page-25-4) [\[SWS\\_EthTSyn\\_00228\]](#page-68-1) [\[SWS\\_EthTSyn\\_00229\]](#page-69-2) [\[SWS\\_EthTSyn\\_00236\]](#page-50-2) [\[SWS\\_EthTSyn\\_00241\]](#page-52-0) [\[SWS\\_EthTSyn\\_00243\]](#page-52-2) [\[SWS\\_EthT-](#page-37-3)[Syn\\_00248\]](#page-37-3) [\[SWS\\_EthTSyn\\_00249\]](#page-37-4) [\[SWS\\_EthTSyn\\_00250\]](#page-37-5) [\[SWS\\_EthTSyn\\_00256\]](#page-39-1) [\[SWS\\_EthTSyn\\_00257\]](#page-39-2) [\[SWS\\_EthTSyn\\_00258\]](#page-39-3) [\[SWS\\_EthTSyn\\_00261\]](#page-60-1) [SWS\_EthT-

146 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

none

none

Syn\_00262]

[SWS\_EthTSyn\_00235]

Ethernet

<span id="page-146-0"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-146-1"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-146-2"></span>**B.2.6 Deleted Constraints in R23-11**

none

[\[constr\\_0001\]](#page-142-3) [\[constr\\_0002\]](#page-142-4) [\[constr\\_0003\]](#page-142-5) [\[constr\\_0004\]](#page-142-6) [\[constr\\_0005\]](#page-142-7)

[SWS\_EthTSyn\_CONSTR\_00001] [SWS\_EthTSyn\_CONSTR\_00002]

147 of 147 Document ID 676: AUTOSAR\_CP\_SWS\_TimeSyncOverEthernet

Ethernet