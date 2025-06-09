Synchronization over Ethernet

• Support for "Secured Time Synchronization" added

corrections

corrected

requirments

• AUTOSAR TLV processing enhanced

• Several minor clarifications and

• Origin Time Stamp calculation

• Sync reception delay corrected • Sequence Counter specified • Removed De-Init and re-Init

• New parameter for handling of

• Clarification of Follow\_Up information TLV message • Clarification of Safety validation

• Sequence Counter specified • Improvement the structure of the

• Clarification of EthTSynPortConfig

service interface

Error classification

Sequence Counter jumps introduced • Migration to Latex Based document

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Document Identification No** 676

Ethernet

• Time Validation (draft)

missing Sub-TLVs

Final to published

startup

SWS

parameter

messages

switches added

configuration)

corrected

• Initial release

2 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

passed by pointer

• Clarification regarding cyclic operation entry after timebase

• Clarification regarding transmission

and reception of User Bytes • Clarified SGW value handling for

• Changed Document Status from

Global Time Synchronization • Split into FO Protocol Spec and CP

• Clarification of handling of unexpected Sub-TLVs • Clarification for configuration

• Clarification of handling FUP

• Resident time compensation for

• AUTOSAR specific TLV added

(incl. support for immediate

• Various enhancements and corrections (e.g. postbuild

changed to return "void"

added - sequence diagrams

• 'const' added to input arguments

• Interface to StbM and EthIf reworked

Timesync message transmission)

• <Bus>TSyn\_SetTransmissionMode

• Call of StbM\_UpEthSetGlobalTime()

• Modifications to enhance precision of

2019-11-28 R19-11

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

AUTOSAR Release Management Ethernet

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Ethernet

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms, Abbreviations and Definitions](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-20-0) 21

[7.1 Overview](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.1 General](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.1.2 VLAN Support](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Initialization](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3 Handling of different Virtual Local Time sources](#page-21-0) . . . . . . . . . . . . . 22 [7.4 Debounce Time](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5 Pdelay Protocol for Latency Calculation](#page-22-0) . . . . . . . . . . . . . . . . . 23 [7.5.1 Pdelay Message Transmission](#page-22-1) . . . . . . . . . . . . . . . . . 23 [7.5.2 Pdelay Message Reception](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.6 Message Format](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.1 Sync and Follow\\_Up acc. to IEEE 802.1AS](#page-24-1) . . . . . . . . . . 25 [7.6.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-25-0) . . . . . . . . . . . . 26 [7.6.2.1 Follow\\_Up Message Header \[AUTOSAR\]](#page-25-1) . . . . . . 26 [7.6.2.2 AUTOSAR TLV Sub-TLV's](#page-25-2) . . . . . . . . . . . . . . . 26

[7.7 Acting as Time Master](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.7.1 Message processing](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.7.1.1 Runtime Error detection](#page-28-0) . . . . . . . . . . . . . . . . 29 [7.7.1.2 Frame Debouncing](#page-28-1) . . . . . . . . . . . . . . . . . . . 29 [7.7.1.3 Immediate Time Synchronization](#page-29-0) . . . . . . . . . . . 30 [7.7.1.4 Secure Time Synchronization](#page-29-1) . . . . . . . . . . . . . 30 [7.7.2 Link State and Transmission Mode](#page-31-0) . . . . . . . . . . . . . . . 32 [7.7.3 Message Field Calculation and Assembling](#page-32-0) . . . . . . . . . . 33 [7.7.3.1 SGW Calculation](#page-32-1) . . . . . . . . . . . . . . . . . . . . 33 [7.7.3.2 OFS Calculation](#page-32-2) . . . . . . . . . . . . . . . . . . . . 33 [7.7.3.3 CRC Calculation](#page-32-3) . . . . . . . . . . . . . . . . . . . . 33

4 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[5.1 File structure](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code file structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Accuracy](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.3 Applicability to car domains](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

Ethernet

[7.7.3.4 Sequence Counter \(sequenceId\) Calculation](#page-33-0) . . . . 34 [7.7.3.5 ICV Generation](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [7.7.3.6 Message Assembling](#page-33-2) . . . . . . . . . . . . . . . . . . 34

[7.8 Acting as Time Slave](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.8.1 Message processing](#page-33-4) . . . . . . . . . . . . . . . . . . . . . . . 34 [7.8.1.1 Runtime Error detection](#page-36-0) . . . . . . . . . . . . . . . . 37 [7.8.1.2 Frame Debouncing](#page-36-1) . . . . . . . . . . . . . . . . . . . 37 [7.8.1.3 Secure Time Synchronization](#page-37-0) . . . . . . . . . . . . . 38 [7.8.2 Message Field Validation and Disassembling](#page-39-0) . . . . . . . . . 40 [7.8.2.1 SGW Calculation](#page-39-1) . . . . . . . . . . . . . . . . . . . . 40 [7.8.2.2 OFS Calculation](#page-39-2) . . . . . . . . . . . . . . . . . . . . 40 [7.8.2.3 CRC Validation](#page-39-3) . . . . . . . . . . . . . . . . . . . . . 40 [7.8.2.4 Sequence Counter \(sequenceId\) Validation](#page-40-0) . . . . . 41 [7.8.2.5 ICV Verification](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [7.8.2.6 Message Disassembling](#page-40-2) . . . . . . . . . . . . . . . . 41

[7.9 Time Recording](#page-40-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.9.1 Time Validation](#page-40-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.9.1.1 Recording of Pdelay Measurement](#page-42-0) . . . . . . . . . . 43

[7.10 Security Events](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11 Error Classification](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.11.1 Development Errors](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [7.11.2 Runtime Errors](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.11.3 Transient Faults](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.11.4 Production Errors](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.11.5 Extended Production Errors](#page-46-0) . . . . . . . . . . . . . . . . . . . 47

[8 API specification](#page-47-0) 48

5 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[8.1 API](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.1.1 Imported types](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.1.2 Type definitions](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.1.2.1 EthTSyn\\_ConfigType](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [8.1.2.2 EthTSyn\\_TransmissionModeType](#page-48-2) . . . . . . . . . . . 49 [8.1.3 Function definitions](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . 49 [8.1.3.1 EthTSyn\\_Init](#page-48-4) . . . . . . . . . . . . . . . . . . . . . . 49 [8.1.3.2 EthTSyn\\_GetVersionInfo](#page-49-0) . . . . . . . . . . . . . . . . 50 [8.1.3.3 EthTSyn\\_SetTransmissionMode](#page-49-1) . . . . . . . . . . . 50 [8.1.3.4 EthTSyn\\_SetProtocolParam](#page-50-0) . . . . . . . . . . . . . . 51 [8.1.3.5 EthTSyn\\_GetProtocolParam](#page-51-0) . . . . . . . . . . . . . . 52 [8.1.4 Call-back notifications](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . 52 [8.1.4.1 EthTSyn\\_RxIndication](#page-52-0) . . . . . . . . . . . . . . . . . 53 [8.1.4.2 EthTSyn\\_TxConfirmation](#page-53-0) . . . . . . . . . . . . . . . 54 [8.1.4.3 EthTSyn\\_TrcvLinkStateChg](#page-53-1) . . . . . . . . . . . . . . 54 [8.1.4.4 EthTSyn\\_IcvGenerationIndication](#page-54-0) . . . . . . . . . . . 55 [8.1.4.5 EthTSyn\\_IcvVerificationIndication](#page-55-0) . . . . . . . . . . . 56 [8.1.5 Scheduled functions](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . 56 [8.1.5.1 EthTSyn\\_MainFunction](#page-56-0) . . . . . . . . . . . . . . . . 57

Ethernet

[8.1.6 Expected Interfaces](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57 [8.1.6.1 Mandatory Interfaces](#page-56-2) . . . . . . . . . . . . . . . . . . 57 [8.1.6.2 Optional Interfaces](#page-56-3) . . . . . . . . . . . . . . . . . . . 57

[9 Sequence diagrams](#page-59-0) 60

[10 Configuration specification](#page-71-0) 72

6 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[10.1 How to read this chapter](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2 Containers and configuration parameters](#page-71-2) . . . . . . . . . . . . . . . . . 72 [10.2.1 EthTSyn](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.2 EthTSynGeneral](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.2.3 EthTSynSecurityEventRefs](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [10.2.4 EthTSynGlobalTimeDomain](#page-78-0) . . . . . . . . . . . . . . . . . . 79 [10.2.5 EthTSynGlobalTimeFollowUpDataIDList](#page-81-0) . . . . . . . . . . . . 82 [10.2.6 EthTSynGlobalTimeFollowUpDataIDListElement](#page-83-0) . . . . . . . 84 [10.2.7 EthTSynPortConfig](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.8 EthTSynPortRole](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.9 EthTSynPdelayConfig](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.10 EthTSynGlobalTimeMaster](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 [10.2.11 EthTSynCrcTimeFlagsTxSecured](#page-95-0) . . . . . . . . . . . . . . . 96 [10.2.12 EthTSynGlobalTimeTxIcvGeneration](#page-97-0) . . . . . . . . . . . . . 98 [10.2.13 EthTSynGlobalTimeSlave](#page-99-0) . . . . . . . . . . . . . . . . . . . . 100 [10.2.14 EthTSynCrcFlagsRxValidated](#page-105-0) . . . . . . . . . . . . . . . . . 106 [10.2.15 EthTSynGlobalTimeRxIcvVerification](#page-107-0) . . . . . . . . . . . . . 108 [10.3 Constraints](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.4 Published Information](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 110

[9.1 EthIf\\_EnableEgressTimeStamp](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . 60 [9.2 Time Synchronization Sequence](#page-60-0) . . . . . . . . . . . . . . . . . . . . . 61 [9.3 Pdelay Measurement Sequence](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . 63 [9.4 EthTSyn Egress Timestamping](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . 64 [9.5 EthTSyn Ingress Timestamping](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65 [9.6 Time measurement with Switches](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [9.6.1 Time Aware Bridge with GTM as Management CPU - Tx](#page-66-1) . . 67 [9.6.2 Time Aware Bridge without GTM as Management CPU - Tx](#page-67-0) . 69 [9.6.3 Time Aware Bridge without GTM as Management CPU - Rx](#page-69-0) 70 [9.7 Secure Time Synchronization Sequence](#page-70-0) . . . . . . . . . . . . . . . . . 71

Ethernet

<span id="page-6-0"></span>**1 Introduction and functional overview**

chronization of a Time Master and a Time Slave

related modules in the AUTOSAR Layered Architecture.

ified in [\[1,](#page-9-3) PRS-TimeSyncProtocol].

those with lower priority

module supports the following features:

The EthTSyn module handles the Time Synchronization Protocol on Ethernet as spec-

In addition to what is specified in [\[1,](#page-9-3) PRS Time Synchronization Protocol] the EthTSyn

• Debouncing of Timesync PDUs to avoid that a PDU with higher priority blocks

• "Immediate" transmission of Time Synchronization messages for fast (re-) syn-

The EthTSyn is tightly coupled to the Synchronized Time-Base Manager (StbM; refer to [\[2,](#page-9-4) SWS-SynchronizedTimeBaseManager]), which is responsible for interpolating (a local instance of) a Synchronized Time Base between the reception of 2 consecutive Sync messages for that Time Base. The StbM also provides the service interface for Time Synchronization to the application. Figure 1 shows the Time Synchronization

**Figure 1.1: Timesync modules in the AUTOSAR Layered Architecture**

The EthTSyn supports securing the global time messages on the Ethernet communication bus. The figure below shows the time provider mod-

7 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

ules interface with the security modules in the AUTOSAR Layered Architecture.

**Figure 1.2: Timesync modules interface with security modules in the AUTOSAR Layered**

8 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Architecture**

Ethernet

<span id="page-8-0"></span>**2 Acronyms, Abbreviations and Definitions**

<Bus>TSyn A bus specific Time Synchronization module

Debounce Time Minimum gap between sending (Event) messages.

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

StbM Synchronized Time-Base Manager

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

9 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Media Access Control

Message Authentication Code

Abbreviation / Acronym: Description

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging BMCA Best Master Clock Algorithm

CID Company ID (IEEE)

ETH Ethernet

FV Freshness Value

CRC Cyclic Redundancy Checksum CSM Crypto Service Manager

DEM Diagnostic Event Manager DET Default Error Tracer

FVM Freshness Value Manager GM(C) Grand Master (Clock) ICV Integrity Check Value

OFS Offset synchronization

PDU Protocol Data Unit PTP Precision Time Protocol

Timesync Time Synchronization

VLAN Virtual Local Area Network

TG Time Gateway

TS Time Slave TSD Time Sub-domain

Follow\_Up Time transport message (Follow-Up)

BSWGeneral].

MAC

MAC

[context - Ethernet protocol]

[context - security]

This section lists module local Abbreviations and Definitions. For a complete set of Synchronized Time Base related terms refer to the corresponding chapter in [\[3,](#page-9-5) SWS-

Ethernet

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

[5] Requirements on Time Synchronization

<span id="page-9-9"></span>[7] Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager

<span id="page-9-7"></span><span id="page-9-6"></span>[4] IEEE Standard 802.1AS-2011

AUTOSAR\_RS\_TimeSync

<span id="page-9-10"></span>[8] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-9-2"></span>**3.2 Related specification**

valid for EthTSyn and

AUTOSAR provides

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-3"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-9-4"></span>[2] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-9-5"></span>[3] General Specification of Basic Software Modules

<span id="page-9-8"></span>[6] General Requirements on Basic Software Modules

<span id="page-9-11"></span>[9] Specification of Intrusion Detection System Manager AUTOSAR\_SWS\_IntrusionDetectionSystemManager

Protocol] which is also valid for EthTSyn.

• a General Specification on Basic Software [\[3,](#page-9-5) SWS BSW General] which is also

• a Time Synchronization Protocol Specification [\[1,](#page-9-3) PRS Time Synchronization

Thus, the specification [\[3,](#page-9-5) SWS BSW General] and [\[1,](#page-9-3) PRS Time Synchronization Protocol] shall be considered as additional and required specification for EthTSyn.

10 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-9-1"></span>**3.1 Input documents**

Ethernet

<span id="page-10-0"></span>**4 Constraints and assumptions**

transmission of Sync messages.

the Virtual Local Time.

shall be set to static value.

optional and not considered by this specification.

• No support of BMCA protocol, like specified in [\[4,](#page-9-6) IEEE 802.1 AS].

• No support of Announce and Signaling messages, like specified in [\[4,](#page-9-6) IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• The Rate Correction will be performed by the StbM, (refer to [\[2\]](#page-9-4)) based on Sync messages, which does not require the Pdelay mechanism, though the IEEE Standard mandates to calculate the rate correction based on Pdelay messages. This is considered to be a deviation from the IEEE-Standard, but it is considered to be interoperable. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself, which is

• The Time Validation use case (Time Validation enabled) requires that the Pdelay measurement appears for a higher layer Validation application as if it was performed with timestamps from that Global Time Base that needs to be validated. The relevant timestamps are therefore mapped to the local instance of that Global Time. This is not considered to be a deviation from the IEEE-Standard, as no restrictions on the on-wire timestamps arise, i.e. one can still put Virtual Local Time into the PTP messages for each and every Pdelay measurement; only the

• EthTSyn will not maintain the Ethernet HW clock, but may use it as a source for

• While [\[4,](#page-9-6) IEEE 802.1 AS] states, that IEEE 802.1AS messages shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

• While multidrop topology is used, pDelay measurement are not supported and

11 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

corresponding instances of Global Time must be made available.

multicast address using the range of 01:80:C2:00:00:00 .. 0F.

• No support of securing the messages of PDelay protocol.

<span id="page-10-1"></span>**4.1 Limitations**

AS].

Ethernet

Time Master and Time Slave shall work with a Time Base reference clock accuracy as

Automotive systems requiring a common Time Base for ECUs regardless of which bus

12 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

defined in [\[4,](#page-9-6) IEEE 802.1 AS], "ANNEX B.1.2 Time measurement granularity".

<span id="page-11-0"></span>**4.2 Accuracy**

<span id="page-11-1"></span>**4.3 Applicability to car domains**

system the ECUs are connected to.

Ethernet

<span id="page-12-0"></span>**5 Dependencies to other modules**

**–** Get and set the current time value

• EthIf - Receiving and transmitting messages

**–** Generation of ICV for Time Master

**–** Verification of ICV for Time Slave

• IdsM - Reporting of security events

• BswM - Coordination of network access

• DET - Reporting of development errors

**–** Get FV from FVM

• StbM -

• CSM -

The Global Time Synchronization over Ethernet (EthTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the Ethernet Interface (EthIf), the Basic Software Mode Manager (BswM), the Crypto Service Manager (CSM), the Intrusion

13 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Detection System Manager (IdsM) and the Default Error Tracer (DET).

Ethernet

«module» EthTSyn

EthIf\_ProvideTxBuffer

EthIf\_GetCurrentTime

EthIf\_EnableEgressTimeStamp

EthIf\_GetEgressTimeStamp

EthIf\_GetIngressTimeStamp

StbM\_BusSetGlobalTime

StbM\_GetCurrentVirtualLocalTime

StbM\_EthSetPdelayResponderData

StbM\_EthSetPdelayInitiatorData

StbM\_GetTxFreshness

StbM\_GetTxFreshnessTruncData

StbM\_SPduTxConfirmation

StbM\_GetRxFreshness

IdsM\_SetSecurityEventWithContextData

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

«optional»

«optional»

<span id="page-13-0"></span>«optional»

**Figure 5.1: Module dependencies of the EthTSyn module**

14 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Crc\_CalculateCRC8H2F

EthIf\_SetSwitchMgmtInfo

EthIf\_Transmit

Ethernet

AUTOSAR CP R22-11

EthTSyn\_GetVersionInfo

EthTSyn\_Init

EthTSyn\_MainFunction

EthTSyn\_RxIndication

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«realize»

«realize»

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

EthTSyn\_SetTransmissionMode

EthTSyn\_TrcvLinkStateChg

EthTSyn\_TxConfirmation

EthTSyn\_Types

StbM\_GetCurrentTime

StbM\_GetOffset

Det\_ReportRuntimeError

StbM\_EthSetSlaveTimingData

Csm\_SignatureVerify

Csm\_MacGenerate

Csm\_MacVerify

Csm\_SignatureGenerate

StbM\_EthSetMasterTimingData

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeBaseStatus

EthIf\_SwitchEnableTimeStamping

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

15 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-14-0"></span>**5.1 File structure**

[\[3\]](#page-9-5).

<span id="page-14-1"></span>**5.1.1 Code file structure**

Ethernet

[\[SWS\\_EthTSyn\\_00261\]](#page-44-3) [\[SWS\\_EthTSyn\\_00262\]](#page-44-4)

[\[SWS\\_EthTSyn\\_00210\]](#page-21-2)

[\[SWS\\_EthTSyn\\_00212\]](#page-40-5) [\[SWS\\_EthTSyn\\_00213\]](#page-40-6) [\[SWS\\_EthTSyn\\_00216\]](#page-41-0) [\[SWS\\_EthTSyn\\_00217\]](#page-41-1) [\[SWS\\_EthTSyn\\_00218\]](#page-42-1) [\[SWS\\_EthTSyn\\_00219\]](#page-42-2) [\[SWS\\_EthTSyn\\_00220\]](#page-42-3) [\[SWS\\_EthTSyn\\_00221\]](#page-43-0) [\[SWS\\_EthTSyn\\_00222\]](#page-43-1) [\[SWS\\_EthTSyn\\_00223\]](#page-43-2) [\[SWS\\_EthTSyn\\_00224\]](#page-24-2) [\[SWS\\_EthTSyn\\_00225\]](#page-23-1)

[\[SWS\\_EthTSyn\\_00130\]](#page-21-3) [\[SWS\\_EthTSyn\\_00131\]](#page-21-4) [\[SWS\\_EthTSyn\\_00132\]](#page-21-5) [\[SWS\\_EthTSyn\\_00133\]](#page-22-2) [\[SWS\\_EthTSyn\\_00134\]](#page-29-2) [\[SWS\\_EthTSyn\\_00135\]](#page-29-3) [\[SWS\\_EthTSyn\\_00136\]](#page-29-4) [\[SWS\\_EthTSyn\\_00137\]](#page-29-5) [\[SWS\\_EthTSyn\\_00139\]](#page-29-6) [\[SWS\\_EthTSyn\\_00187\]](#page-22-3) [\[SWS\\_EthTSyn\\_00202\]](#page-26-2) [\[SWS\\_EthTSyn\\_00211\]](#page-27-0)

<span id="page-15-0"></span>**6 Requirements Tracing**

<span id="page-15-1"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-15-3"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-15-2"></span>**[RS\_TS\_20047]** The Timesync over Ethernet

application

not fulfilled by this document.

The following tables reference the requirements specified in [\[5,](#page-9-7) RS TimeSync] and [\[6,](#page-9-8) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

**Requirement Description Satisfied by**

its own Time Base

<span id="page-15-4"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_EthTSyn\\_00231\]](#page-44-2)

Synchronization shall maintain

independently of the acting role.

Synchronization shall provide measurement data to the

module shall trigger Time Base Synchronization transmission

16 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

[\[SWS\\_EthTSyn\\_00013\]](#page-23-2) [\[SWS\\_EthTSyn\\_00014\]](#page-23-3) [\[SWS\\_EthTSyn\\_00017\]](#page-27-1) [\[SWS\\_EthTSyn\\_00019\]](#page-31-1) [\[SWS\\_EthTSyn\\_00020\]](#page-31-2) [\[SWS\\_EthTSyn\\_00021\]](#page-32-4) [\[SWS\\_EthTSyn\\_00022\]](#page-32-5) [\[SWS\\_EthTSyn\\_00031\]](#page-47-3) [\[SWS\\_EthTSyn\\_00032\]](#page-48-5) [\[SWS\\_EthTSyn\\_00033\]](#page-48-6) [\[SWS\\_EthTSyn\\_00035\]](#page-48-7) [\[SWS\\_EthTSyn\\_00036\]](#page-49-2) [\[SWS\\_EthTSyn\\_00039\]](#page-49-3) [\[SWS\\_EthTSyn\\_00040\]](#page-52-1) [\[SWS\\_EthTSyn\\_00042\]](#page-53-2) [\[SWS\\_EthTSyn\\_00043\]](#page-53-3) [\[SWS\\_EthTSyn\\_00044\]](#page-56-4) [\[SWS\\_EthTSyn\\_00045\]](#page-56-5) [\[SWS\\_EthTSyn\\_00047\]](#page-56-6) [\[SWS\\_EthTSyn\\_00049\]](#page-24-3) [\[SWS\\_EthTSyn\\_00052\]](#page-35-0) [\[SWS\\_EthTSyn\\_00104\]](#page-33-5) [\[SWS\\_EthTSyn\\_00122\]](#page-23-4) [\[SWS\\_EthTSyn\\_00123\]](#page-23-5) [\[SWS\\_EthTSyn\\_00124\]](#page-24-4) [\[SWS\\_EthTSyn\\_00127\]](#page-27-2) [\[SWS\\_EthTSyn\\_00128\]](#page-33-6) [\[SWS\\_EthTSyn\\_00138\]](#page-34-0) [\[SWS\\_EthTSyn\\_00148\]](#page-20-5) [\[SWS\\_EthTSyn\\_00159\]](#page-23-6) [\[SWS\\_EthTSyn\\_00160\]](#page-24-5) [\[SWS\\_EthTSyn\\_00161\]](#page-24-6) [\[SWS\\_EthTSyn\\_00162\]](#page-20-6) [\[SWS\\_EthTSyn\\_00180\]](#page-34-1) [\[SWS\\_EthTSyn\\_00188\]](#page-28-2) [\[SWS\\_EthTSyn\\_00189\]](#page-28-3) [\[SWS\\_EthTSyn\\_00190\]](#page-34-2) [\[SWS\\_EthTSyn\\_00200\]](#page-22-4) [\[SWS\\_EthTSyn\\_00201\]](#page-22-5) [\[SWS\\_EthTSyn\\_00202\]](#page-26-2) [\[SWS\\_EthTSyn\\_00203\]](#page-28-4) [\[SWS\\_EthTSyn\\_00204\]](#page-28-5) [\[SWS\\_EthTSyn\\_00214\]](#page-40-7) [\[SWS\\_EthTSyn\\_00215\]](#page-41-2)

[\[SWS\\_EthTSyn\\_00019\]](#page-31-1) [\[SWS\\_EthTSyn\\_00020\]](#page-31-2) [\[SWS\\_EthTSyn\\_00021\]](#page-32-4) [\[SWS\\_EthTSyn\\_00022\]](#page-32-5) [\[SWS\\_EthTSyn\\_00029\]](#page-45-4) [\[SWS\\_EthTSyn\\_00129\]](#page-36-2) [\[SWS\\_EthTSyn\\_00145\]](#page-28-6) [\[SWS\\_EthTSyn\\_00146\]](#page-36-3)

**Requirement Description Satisfied by**

module shall support IEEE 802.1AS as well as AUTOSAR

<span id="page-16-0"></span>**[RS\_TS\_20048]** The Timesync over Ethernet

<span id="page-16-1"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

module shall detect and handle errors in synchronization protocol / communication

17 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

extensions

Ethernet

[\[SWS\\_EthTSyn\\_00051\]](#page-71-4)

[\[SWS\\_EthTSyn\\_00051\]](#page-71-4)

[\[SWS\\_EthTSyn\\_00051\]](#page-71-4)

[\[SWS\\_EthTSyn\\_00150\]](#page-35-1)

[\[SWS\\_EthTSyn\\_00031\]](#page-47-3) [\[SWS\\_EthTSyn\\_00047\]](#page-56-6)

[\[SWS\\_EthTSyn\\_00080\]](#page-25-3) [\[SWS\\_EthTSyn\\_00086\]](#page-26-3) [\[SWS\\_EthTSyn\\_00087\]](#page-26-4) [\[SWS\\_EthTSyn\\_00096\]](#page-32-6) [\[SWS\\_EthTSyn\\_00111\]](#page-39-4)

[\[SWS\\_EthTSyn\\_00080\]](#page-25-3) [\[SWS\\_EthTSyn\\_00086\]](#page-26-3) [\[SWS\\_EthTSyn\\_00087\]](#page-26-4) [\[SWS\\_EthTSyn\\_00230\]](#page-36-4)

[\[SWS\\_EthTSyn\\_00198\]](#page-39-5) [\[SWS\\_EthTSyn\\_00199\]](#page-32-7)

[\[SWS\\_EthTSyn\\_00200\]](#page-22-4) [\[SWS\\_EthTSyn\\_00201\]](#page-22-5)

[\[SWS\\_EthTSyn\\_00226\]](#page-28-7) [\[SWS\\_EthTSyn\\_00227\]](#page-36-5)

**Requirement Description Satisfied by**

work as a Time Master

work as a Time Slave

relevant information

module shall provide the precision of Synchronized Time

module shall access all

Synchronization protocol

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

module shall support a static (pre)configuration of IEEE

module shall provide read / write access to bus protocol specific

18 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

protect the Time

measurement and synchronization protocol

802.1AS Pdelay

parameters

communication ports belonging to Time Synchronization

module shall support means to

Synchronization over Ethernet module shall allow the module to

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway

<span id="page-17-7"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-17-8"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-17-9"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-17-5"></span>**[RS\_TS\_20058]** The Timesync over Ethernet

Bases

<span id="page-17-6"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-17-1"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

<span id="page-17-2"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-17-4"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-17-0"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

<span id="page-17-3"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet

Ethernet

[\[SWS\\_EthTSyn\\_00104\]](#page-33-5) [\[SWS\\_EthTSyn\\_00232\]](#page-36-6) [\[SWS\\_EthTSyn\\_00233\]](#page-37-1) [\[SWS\\_EthTSyn\\_00234\]](#page-37-2) [\[SWS\\_EthTSyn\\_00235\]](#page-37-3) [\[SWS\\_EthTSyn\\_00236\]](#page-37-4) [\[SWS\\_EthTSyn\\_00237\]](#page-38-0) [\[SWS\\_EthTSyn\\_00238\]](#page-38-1) [\[SWS\\_EthTSyn\\_00239\]](#page-38-2) [\[SWS\\_EthTSyn\\_00240\]](#page-38-3) [\[SWS\\_EthTSyn\\_00241\]](#page-38-4) [\[SWS\\_EthTSyn\\_00242\]](#page-38-5) [\[SWS\\_EthTSyn\\_00243\]](#page-38-6) [\[SWS\\_EthTSyn\\_00244\]](#page-39-6) [\[SWS\\_EthTSyn\\_00245\]](#page-39-7) [\[SWS\\_EthTSyn\\_00246\]](#page-30-0) [\[SWS\\_EthTSyn\\_00247\]](#page-30-1) [\[SWS\\_EthTSyn\\_00248\]](#page-30-2) [\[SWS\\_EthTSyn\\_00249\]](#page-30-3) [\[SWS\\_EthTSyn\\_00250\]](#page-30-4) [\[SWS\\_EthTSyn\\_00251\]](#page-30-5) [\[SWS\\_EthTSyn\\_00252\]](#page-30-6) [\[SWS\\_EthTSyn\\_00253\]](#page-31-3) [\[SWS\\_EthTSyn\\_00254\]](#page-31-4) [\[SWS\\_EthTSyn\\_00255\]](#page-31-5) [\[SWS\\_EthTSyn\\_00256\]](#page-31-6) [\[SWS\\_EthTSyn\\_00257\]](#page-31-7) [\[SWS\\_EthTSyn\\_00258\]](#page-31-8) [\[SWS\\_EthTSyn\\_91001\]](#page-54-1) [\[SWS\\_EthTSyn\\_91002\]](#page-55-2)

[\[SWS\\_EthTSyn\\_00006\]](#page-20-7)

[\[SWS\\_EthTSyn\\_00029\]](#page-45-4) [\[SWS\\_EthTSyn\\_00030\]](#page-45-5) [\[SWS\\_EthTSyn\\_00041\]](#page-52-2) [\[SWS\\_EthTSyn\\_00172\]](#page-50-1) [\[SWS\\_EthTSyn\\_00174\]](#page-54-2) [\[SWS\\_EthTSyn\\_00175\]](#page-53-4) [\[SWS\\_EthTSyn\\_00176\]](#page-53-5) [\[SWS\\_EthTSyn\\_00228\]](#page-50-2) [\[SWS\\_EthTSyn\\_00229\]](#page-51-2) [\[SWS\\_EthTSyn\\_00259\]](#page-55-3) [\[SWS\\_EthTSyn\\_00260\]](#page-55-4)

**Requirement Description Satisfied by**

Synchronization protocol

secure the Time

module shall support means to

<span id="page-18-1"></span>**[RS\_TS\_20072]** The Timesync over Ethernet

<span id="page-18-0"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-18-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

be able to initialize variables and

Modules shall check passed API

19 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

hardware in a separate initialization function

parameters for validity

Ethernet

[\[SWS\\_EthTSyn\\_00030\]](#page-45-5) [\[SWS\\_EthTSyn\\_00041\]](#page-52-2) [\[SWS\\_EthTSyn\\_00172\]](#page-50-1) [\[SWS\\_EthTSyn\\_00174\]](#page-54-2) [\[SWS\\_EthTSyn\\_00175\]](#page-53-4) [\[SWS\\_EthTSyn\\_00176\]](#page-53-5) [\[SWS\\_EthTSyn\\_00228\]](#page-50-2) [\[SWS\\_EthTSyn\\_00229\]](#page-51-2) [\[SWS\\_EthTSyn\\_00259\]](#page-55-3) [\[SWS\\_EthTSyn\\_00260\]](#page-55-4)

[\[SWS\\_EthTSyn\\_00144\]](#page-45-6)

**Requirement Description Satisfied by**

<span id="page-19-1"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthTSyn\\_00030\]](#page-45-5)

20 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-19-0"></span>**[SRS\_BSW\_00337]** Classification of development errors

Ethernet

<span id="page-20-0"></span>**7 Functional specification**

the configuration is defined in [chapter](#page-71-0) [10.](#page-71-0)

provides all Ethernet specific functions to the StbM.

<span id="page-20-1"></span>**7.1 Overview**

<span id="page-20-2"></span>**7.1.1 General**

<span id="page-20-3"></span>**7.1.2 VLAN Support**

a VLAN.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

*[\(RS\\_TS\\_20048\)](#page-16-0)*

ditional requirements.

<span id="page-20-4"></span>**7.2 Initialization**

802.1 AS].

This chapter defines the behavior of the module EthTSyn, responsible for the Time Synchronization over Ethernet. The API of the module is defined in [chapter](#page-47-0) [8,](#page-47-0) while

The module EthTSyn is responsible to ensure the collection and distribution of synchronized time information across the Ethernet network. It interacts with the StbM and

<span id="page-20-5"></span>**[SWS\_EthTSyn\_00148]** dIf the parameter [EthTSynFramePrio](#page-78-1) exists, the [EthT-](#page-80-0)[SynGlobalTimeEthIfRef](#page-80-0) shall refer to a Virtual Ethernet Controller representing

<span id="page-20-6"></span>**[SWS\_EthTSyn\_00162]** dTime Slave and Time Master shall use the[EthTSyn-](#page-78-1)[FramePrio](#page-78-1) value as priority parameter when calling EthIf\_ProvideTxBuffer.c

Refer to chapter 5.2 VLAN Support in [\[1,](#page-9-3) PRS Time Synchronization Protocol] for ad-

The Global Time Synchronization over Ethernet is initialized via [EthTSyn\\_Init](#page-48-8). Except for [EthTSyn\\_GetVersionInfo](#page-49-4) and [EthTSyn\\_Init](#page-48-8), the API functions of the EthTSyn module may only be called when the module has been properly initialized.

<span id="page-20-7"></span>**[SWS\_EthTSyn\_00006]** dA call to [EthTSyn\\_Init](#page-48-8) initializes all internal variables and

Note: Unless specified otherwise EthTSyn uses default values as given in [\[4,](#page-9-6) IEEE

21 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

sets the EthTSyn module to the initialized state.c*[\(SRS\\_BSW\\_00101\)](#page-18-0)*

Refer to chapter 5.1 General in [\[1,](#page-9-3) PRS Time Synchronization Protocol].

Ethernet

<span id="page-21-0"></span>**7.3 Handling of different Virtual Local Time sources**

when the StbM is configured to use the GPT instead, e.g.

synchronized with each other.

of its Virtual Local Time source.

[Figure](#page-64-1) [9.5,](#page-64-1) and [Figure](#page-65-0) [9.6\)](#page-65-0).

determined and applied.

Local Time sources:

*[\(RS\\_TS\\_00002\)](#page-15-1)*

c*[\(RS\\_TS\\_20047\)](#page-15-2)*

c*[\(RS\\_TS\\_20047\)](#page-15-2)*

<span id="page-21-1"></span>**7.4 Debounce Time**

TSyn shall ignore any debouncing.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

If HW Timestamping is enabled, the StbM could also use the ETH free running counter for interpolation of the local instance of the Global Time. There are however use cases

• A Global Time Master or a Time Gateway is connected to different CAN/ETH busses and HW timestamping of each CAN/ETH communication controller is un-

In such a case conversions are required between the timestamps of different Virtual

• The StbM uses (i.e., captures, stores and returns) only timestamps in the scope

• <Bus>TSyn modules thus need to convert timestamps from their Virtual Local Time source to the scope of the StbM's Virtual Local Time source in case different scopes are used when either passing a global time to the StbM or when obtaining it from the StbM (refer to alternative label "Time Source of StbM" in [Figure](#page-63-1) [9.4,](#page-63-1)

• The conversion can happen linearly, i.e., no rate correction terms need to be

<span id="page-21-2"></span>**[SWS\_EthTSyn\_00210]** dEthTSyn shall discard a timestamp derived from the Ethernet Controller HW (e.g., via EthIf\_GetCurrentTime, EthIf\_GetIngressTimeStamp or EthIf\_GetEgressTimeStamp), if the quality of the timestamp (refer to Eth\_TimeStampQualType) is indicated as ETH\_INVALID or ETH\_UNCERTAIN.c

<span id="page-21-3"></span>**[SWS\_EthTSyn\_00130]** dIf [EthTSynGlobalTimeDebounceTime](#page-79-0) is set to 0, Eth

<span id="page-21-4"></span>**[SWS\_EthTSyn\_00131]** dIf [EthTSynGlobalTimeDebounceTime](#page-79-0) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync, Follow\_Up,

Note: The Debouncing avoids misassignment of time stamps to false event message.

<span id="page-21-5"></span>**[SWS\_EthTSyn\_00132]** d[EthTSynGlobalTimeDebounceTime](#page-79-0) represents the reload value of a debounceCounter that shall be reloaded at that point in time, where a Timesync PDU has been sent and that shall be decremented on each

22 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up) as described below.

[EthTSyn\\_MainFunction](#page-56-7) call if no Timesync PDU is transmitted.

Ethernet

<span id="page-22-2"></span>**[SWS\_EthTSyn\_00133]** dA new Timesync PDU shall only be sent, if the correspond-

<span id="page-22-3"></span>**[SWS\_EthTSyn\_00187]** dEach port of a [EthTSynGlobalTimeDomain](#page-78-2) shall have its

This chapter defines EthTSyn specific requirements in addition to the generic requirements in chapter 5.6.1 "Pdelay Protocol for Latency Calculation" in [\[1,](#page-9-3) PRS Time Syn-

The overall sequence of actions for the Pdelay measurement are given in [Figure](#page-62-0) [9.3.](#page-62-0)

<span id="page-22-4"></span>**[SWS\_EthTSyn\_00200]** dIf Master and Time Slave transmit Pdelay\_Req for latency calculation with the cycle (refer to PRS\_TS\_00011 in [\[1,](#page-9-3) PRS Time Synchronization

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-74-0)

<span id="page-22-5"></span>**[SWS\_EthTSyn\_00201]** dIf Time Master and Time Slave transmit Pdelay\_Resp for latency calculation (refer to PRS\_TS\_00012 in [\[1,](#page-9-3) PRS Time Synchronization Protocol])

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-74-0)

23 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer

ing debounceCounter has reached 0.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

<span id="page-22-0"></span>**7.5 Pdelay Protocol for Latency Calculation**

The detailed sequences of actions for the transmission of

own debounceCounter.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

<span id="page-22-1"></span>**7.5.1 Pdelay Message Transmission**

• the Pdelay\_Resp message and

• the Pdelay\_Resp\_Follow\_Up message

Protocol]), the following sequence shall be applied:

[HardwareTimestampSupport](#page-74-0) is set to TRUE

[HardwareTimestampSupport](#page-74-0) is set to TRUE

3. Trigger transmit request via EthIf\_Transmit

3. Trigger transmit request via EthIf\_Transmit.

• the Pdelay\_Req message

c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20066\)](#page-17-0)*

c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20066\)](#page-17-0)*

the following sequence shall be applied:

chronization Protocol].

are given in [Figure](#page-63-1) [9.4.](#page-63-1)

Ethernet

<span id="page-23-2"></span>**[SWS\_EthTSyn\_00013]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-53-6) with parameter [Result](#page-53-7) equal to E\_OK the egress time stamp shall be retrieved for t1 from the EthIf via EthIf\_GetEgressTimeStamp on egress of the Pdelay\_Req message, if

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware , in [\[2\]](#page-9-4)), the EthTSyn shall convert the egress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

<span id="page-23-5"></span>**[SWS\_EthTSyn\_00123]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-53-6) with parameter [Result](#page-53-7) equal to E\_OK the egress time stamp shall be retrieved for t1 from the StbM via StbM\_GetCurrentVirtualLocalTime on egress of the Pdelay\_Req message,

<span id="page-23-6"></span>**[SWS\_EthTSyn\_00159]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-53-6) with parameter [Result](#page-53-7) equal to E\_OK the egress timestamp shall be retrieved for t3 from the Eth If via EthIf\_EnableEgressTimeStamp on egress of the Pdelay\_Resp message, if

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware , in [\[2\]](#page-9-4)), the EthTSyn shall convert the egress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

<span id="page-23-4"></span>**[SWS\_EthTSyn\_00122]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-53-6) with parameter [Result](#page-53-7) equal to E\_OK the egress timestamp shall be retrieved for t3 from the StbM via StbM\_GetCurrentVirtualLocalTime on egress of Pdelay\_Resp message, if

<span id="page-23-1"></span>**[SWS\_EthTSyn\_00225]** dThe Time Master shall set responseOriginTimestamp

<span id="page-23-3"></span>**[SWS\_EthTSyn\_00014]** dIf [EthTSynGlobalTimePdelayRespEnable](#page-88-0) is set to TRUE, Time Master and Time Slave shall transmit Pdelay\_Resp\_Follow\_Up with the transmission timestamp of that messages as defined in [\[SWS\\_EthTSyn\\_00159\]](#page-23-6) as well as defined in [\[1,](#page-9-3) PRS Time Synchronization Protocol] chapter 11.1.2 "Propagation delay measurement" considering debounceCounter which represents a time offset

2. Trigger transmit request with the transmission timestamp of

24 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[EthTSynHardwareTimestampSupport](#page-74-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

(for the Pdelay\_Resp\_Follow\_Up message) to t3.c*[\(RS\\_TS\\_00034\)](#page-15-3)*

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer

between Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up.

[\[SWS\\_EthTSyn\\_00159\]](#page-23-6) via EthIf\_Transmit.

The detailed sequences of actions for the reception of

For that, the following sequence shall be applied:

<span id="page-23-0"></span>**7.5.2 Pdelay Message Reception**

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

if [EthTSynHardwareTimestampSupport](#page-74-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

[EthTSynHardwareTimestampSupport](#page-74-0) is set to TRUE.

[EthTSynHardwareTimestampSupport](#page-74-0) is set to TRUE.

Ethernet

• the Pdelay\_Req message

are given in [Figure](#page-64-1) [9.5,](#page-64-1) [Figure](#page-65-0) [9.6.](#page-65-0)

is set to TRUE.

• the Pdelay\_Resp message and

• the Pdelay\_Resp\_Follow\_Up message

[Support](#page-74-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

[tampSupport](#page-74-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

<span id="page-24-1"></span>**7.6.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

[Support](#page-74-0) is set to TRUE.

<span id="page-24-0"></span>**7.6 Message Format**

additional requirements.

Synchronization Protocol] .

<span id="page-24-5"></span>**[SWS\_EthTSyn\_00160]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) the ingress timestamp t2 shall be retrieved from the EthIf via EthIf\_GetIngressTimeStamp on ingress of the Pdelay\_Req message, if [EthTSynHardwareTimestampSupport](#page-74-0)

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware in [\[2\]](#page-9-4)), the EthTSyn shall convert the ingress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

<span id="page-24-4"></span>**[SWS\_EthTSyn\_00124]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) the ingress timestamp shall be retrieved for t2 from the StbM via StbM\_GetCurrentVirtual-LocalTime on ingress of Pdelay\_Req message, if [EthTSynHardwareTimestamp-](#page-74-0)

<span id="page-24-2"></span>**[SWS\_EthTSyn\_00224]** dThe Time Master shall set requestReceiptTimestamp

<span id="page-24-3"></span>**[SWS\_EthTSyn\_00049]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) the ingress time stamp shall be retrieved for t4 from the EthIf via EEthIf\_GetIngressTimeStamp on ingress of the Pdelay\_Resp message, if [EthTSynHardwareTimestamp-](#page-74-0)

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware in [\[2\]](#page-9-4)), the EthTSyn shall convert the ingress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

<span id="page-24-6"></span>**[SWS\_EthTSyn\_00161]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) the ingress time stamp shall be retrieved for t4 on ingress of the Pdelay\_Resp message from the StbM via StbM\_GetCurrentVirtualLocalTime, if [EthTSynHardwareTimes-](#page-74-0)

Refer to chapter 5.3 Message format in [\[1,](#page-9-3) PRS Time Synchronization Protocol] for

Refer to chapter 5.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS in [\[1,](#page-9-3) PRS Time

25 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

(to be used in the Pdelay\_Resp message) to t2.c*[\(RS\\_TS\\_00034\)](#page-15-3)*

Ethernet

<span id="page-25-0"></span>**7.6.2 Sync and Follow\_Up acc. to AUTOSAR**

<span id="page-25-1"></span>**7.6.2.1 Follow\_Up Message Header [AUTOSAR]**

**7.6.2.2.1 AUTOSAR TLV Sub-TLV: Time Secured**

Synchronization Protocol] .

Synchronization Protocol] .

chronization Protocol] .

Synchronization Protocol] .

DataType.userByte0 etc.).

Protocol] .

<span id="page-25-2"></span>**7.6.2.2 AUTOSAR TLV Sub-TLV's**

Refer to chapter 5.3.1.2 Sync and Follow\_Up acc. to AUTOSAR in [\[1,](#page-9-3) PRS Time

Refer to chapter 5.3.1.3 Follow\_Up Message Header [AUTOSAR] in [\[1,](#page-9-3) PRS Time

Refer to chapter 5.3.1.5 AUTOSAR TLV Sub-TLVs in [\[1,](#page-9-3) PRS Time Synchronization

Refer to chapter 5.3.1.6 AUTOSAR TLV Sub-TLV: Time Secured in [\[1,](#page-9-3) PRS Time Syn-

Refer to chapter 5.3.1.7 AUTOSAR TLV Sub-TLV: Status Secured in [\[1,](#page-9-3) PRS Time

<span id="page-25-3"></span>**[SWS\_EthTSyn\_00080]** dThe AUTOSAR Sub-TLV: UserData shall be mapped to the StbM\_UserDataType, whereas the User Byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to StbM\_User-

The UserDataLength shall be mapped to StbM\_UserDataType.StbM\_User-

Refer to chapter 5.3.1.8 AUTOSAR TLV Sub-TLV: UserData Secured / Not Secured in

26 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**7.6.2.2.2 AUTOSAR TLV Sub-TLV: Status Secured / Not Secured**

**7.6.2.2.3 AUTOSAR TLV Sub-TLV: UserData Secured / Not Secured**

DataLength and vice versa.c*[\(RS\\_TS\\_20061,](#page-17-1) [RS\\_TS\\_20062\)](#page-17-2)*

[\[1,](#page-9-3) PRS Time Synchronization Protocol] for additional requirements.

Ethernet

**7.6.2.2.4 AUTOSAR TLV Sub-TLV: OFS Secured / Not Secured**

DataLength and vice versa.c*[\(RS\\_TS\\_20061,](#page-17-1) [RS\\_TS\\_20062\)](#page-17-2)*

PRS Time Synchronization Protocol] for additional requirements.

**7.6.2.2.5 AUTOSAR TLV Sub-TLV: Time Authenticated**

TS\_00016] in [\[1\]](#page-9-3)), the following sequence shall be applied:

[HardwareTimestampSupport](#page-74-0) is set to TRUE

• Trigger transmit request via EthIf\_Transmit

Message of that Synchronized Time Domain.

DataType.userByte0 etc.).

Synchronization Protocol] .

<span id="page-26-0"></span>**7.7 Acting as Time Master**

<span id="page-26-1"></span>**7.7.1 Message processing**

the corresponding AUTOSAR TLV Sub-TLV: OFS shall be mapped to the Follow\_Up

<span id="page-26-3"></span>**[SWS\_EthTSyn\_00086]** dIf a Offset Time Domain on Ethernet references a Synchronized Time Domain on Ethernet (refer to parameter StbMOffsetTimeBase in the StbM), the corresponding AUTOSAR TLV Sub-TLV: OFS shall be mapped to the Follow\_Up Message of that Synchronized Time Domain.c*[\(RS\\_TS\\_20061,](#page-17-1) [RS\\_TS\\_20062\)](#page-17-2)*

<span id="page-26-4"></span>**[SWS\_EthTSyn\_00087]** dThe User Data of the AUTOSAR Sub-TLV: OFS shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to StbM\_User-

The UserDataLength shall be mapped to StbM\_UserDataType.StbM\_User-

Refer to chapter 5.3.1.9 AUTOSAR TLV Sub-TLV: OFS Secured / Not Secured in [\[1,](#page-9-3)

Refer to chapter 5.3.1.10 AUTOSAR TLV Sub-TLV: Time Authenticated in [\[1,](#page-9-3) PRS Time

Refer to chapter 5.6.2 Acting as Time Master in [\[1\]](#page-9-3) for additional requirements.

Refer to chapter 5.6.3.1 Message Processing in [\[1\]](#page-9-3) for additional requirements.

<span id="page-26-2"></span>**[SWS\_EthTSyn\_00202]** dIf the Time Master transmits a Sync message (refer to [PRS\_

GetCurrentTime according to EthTSyn Egress Time Stamping.

• Get a free transmission buffer via EthIf\_Provide\_TxBuffer

• The Global Time Tuple [T0;T0V LT ] shall be retrieved from the StbM via StbM\_-

• Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-74-0)

27 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

Note: The timeBaseStatus can be read from StbM by StbM\_GetTimeBaseStatus or

<span id="page-27-0"></span>**[SWS\_EthTSyn\_00211]** dThe Time Master shall start cyclic transmission of Sync messages in the earliest possible [EthTSyn\\_MainFunction](#page-56-7) call once the protocol require-

• In the next [EthTSyn\\_MainFunction](#page-56-7), because GLOBAL\_TIME\_BASE is set out-

• In the current [EthTSyn\\_MainFunction](#page-56-7), when switching from immediate to cyclic transmission (because this decision is made inside the [EthTSyn\\_Main-](#page-56-7)

<span id="page-27-2"></span>**[SWS\_EthTSyn\_00127]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-53-6) with parameter 'Result' equal to E\_OK the egress time stamp of the Sync message shall be retrieved via EthIf\_GetEgressTimeStamp from the EthIf and converted to the Virtual Local Time T2V LT according to EthTSyn\_Egress\_Time\_Stamping, if [EthTSyn-](#page-74-0)

<span id="page-27-1"></span>**[SWS\_EthTSyn\_00017]** dIf [EthTSynHardwareTimestampSupport](#page-74-0) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the following sequence shall be applied on invocation of [EthTSyn\\_TxConfirmation](#page-53-6) with parameter 'Result' equal to E\_OK or in the following

2. the current time of the Ethernet hardware counter shall be retrieved via EthIf\_- GetCurrentTime from the EthIf and converted to the Virtual Local Time

3. the current value of the Virtual Local Time of the Time Base shall be retrieved as

4. the preciseOriginTimestamp shall be calculated as T0 - (T3V LT - T2V LT ) +

Note: When using interrupt mode with interrupt nesting disabled, the EthTSyn does not need to explicitly establish a protection against interruptions in [EthTSyn\\_TxCon-](#page-53-6)

28 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Note: EthTSyn Egress Time Stamping is shown in [Figure](#page-63-1) [9.4.](#page-63-1)

ment [PRS\_TS\_00016] is fulfilled.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

side the [EthTSyn\\_MainFunction](#page-56-7).

[HardwareTimestampSupport](#page-74-0) is set to TRUE.

Note: EthTSyn\_Egress\_Time\_Stamping is shown in [Figure](#page-63-1) [9.4](#page-63-1)

1. Protect the following two steps against interruptions:

T4V LT via StbM\_GetCurrentVirtualLocalTime

[firmation](#page-53-6), because this is implicitly done by the controller.

c*[\(RS\\_TS\\_20047,](#page-15-2) [RS\\_TS\\_20048\)](#page-16-0)*

Note: "earliest possible" means:

[Function](#page-56-7)).

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

T3V LT .

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

[EthTSyn\\_MainFunction](#page-56-7) call:

(T4V LT - T0V LT )

StbM\_GetCurrentTime.

Ethernet

<span id="page-28-2"></span>**[SWS\_EthTSyn\_00188]** dIf [EthTSynHardwareTimestampSupport](#page-74-0) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the preciseOriginTimestamp shall be calculated as T0 + (T2V LT

<span id="page-28-3"></span>**[SWS\_EthTSyn\_00189]** dIf [EthTSynHardwareTimestampSupport](#page-74-0) is set to FALSE the preciseOriginTimestamp shall be calculated as T0 + (T4V LT - T0V LT ).c*[\(RS\\_-](#page-16-0)*

<span id="page-28-5"></span>**[SWS\_EthTSyn\_00204]** dThe Time Master shall consider the debounceCounter, which represents a time offset between Sync and Follow\_Up message, before trans-

<span id="page-28-7"></span>**[SWS\_EthTSyn\_00226]** dThe following parameters provided by the invocation of [EthTSyn\\_SetProtocolParam](#page-50-3) in argument protocolParam, shall be used by EthT-

<span id="page-28-4"></span>**[SWS\_EthTSyn\_00203]** dIf the Time Master transmits a Follow\_Up message (refer

• Trigger transmit request with the transmission timestamp of [SWS\_EthT-

<span id="page-28-6"></span>**[SWS\_EthTSyn\_00145]** dIf [EthTSynMasterSlaveConflictDetection](#page-75-0) is set to TRUE and if the Time Master receives a Sync message from another Time Master, it shall report a runtime error by calling Det\_ReportRuntimeError with error code ETHTSYN\_E\_TMCONFLICT and discard the received Sync message.c*[\(RS\\_-](#page-16-1)*

29 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

to [PRS\_TS\_00018] in [\[1\]](#page-9-3)), the following sequence shall be applied:

• Get a free transmission buffer via EthIf\_Provide\_TxBuffer

- T0V LT ).c*[\(RS\\_TS\\_20048\)](#page-16-0)*

mitting the Follow\_Up message.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

• cumulativeScaledRateOffset

• scaledLastGmFreqChange

<span id="page-28-0"></span>**7.7.1.1 Runtime Error detection**

<span id="page-28-1"></span>**7.7.1.2 Frame Debouncing**

Syn\_00017] via EthIf\_Transmit

Refer to chapter 5.6.2.1.1 Frame Debouncing in [\[1\]](#page-9-3).

• gmTimeBaseIndicator

• lastGmPhaseChange

c*[\(RS\\_TS\\_20069\)](#page-17-3)*

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

*[TS\\_20051\)](#page-16-1)*

Syn for the next Follow\_Up information TLV message:

*[TS\\_20048\)](#page-16-0)*

Ethernet

<span id="page-29-0"></span>**7.7.1.3 Immediate Time Synchronization**

changed.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

<span id="page-29-3"></span>**[SWS\_EthTSyn\_00135]** dIf

StbM, is set,

StbM\_GetCurrentTime.

by sending a Sync.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

each Time Domain.

<span id="page-29-1"></span>**7.7.1.4 Secure Time Synchronization**

mission for each Time Base, where a Master Port belongs to.

• [EthTSynImmediateTimeSync](#page-91-0) is set to TRUE

resp. timeBaseId has been changed

belonging to this Time Base.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

In addition to the standard cyclic message transmission, an immediate message transmission might be required. Depending on configuration, the EthTSyn module checks on each [EthTSyn\\_MainFunction](#page-56-7) call the necessity for a Timesync message trans-

<span id="page-29-2"></span>**[SWS\_EthTSyn\_00134]** dIf [EthTSynImmediateTimeSync](#page-91-0) is set to TRUE, EthT-Syn shall check within each [EthTSyn\\_MainFunction](#page-56-7) call by calling StbM\_Get-TimeBaseUpdateCounter if the returned timeBaseUpdateCounter has been

• and the timeBaseUpdateCounter[timeBaseId] for the updated Time Base

• and the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read from

EthTSyn shall trigger an immediate transmission of Time Synchronization messages

Note: The timeBaseStatus can be read from StbM by StbM\_GetTimeBaseStatus or

<span id="page-29-4"></span>**[SWS\_EthTSyn\_00136]** dIf [EthTSynImmediateTimeSync](#page-91-0) is set to TRUE, [EthT-](#page-90-1)

<span id="page-29-5"></span>**[SWS\_EthTSyn\_00137]** d[EthTSynCyclicMsgResumeTime](#page-90-1) represents the timeout value of a cyclicMsgResumeCounter that shall be started when a Sync has been sent immediately, asynchronous to the cyclic transmission. The cyclicMsgResume-Counter shall be decremented on each invocation of [EthTSyn\\_MainFunction](#page-56-7) if no

<span id="page-29-6"></span>**[SWS\_EthTSyn\_00139]** dIf the cyclicMsgResumeCounter has reached a value equal or less than 0, EthTSyn shall resume cyclic Timesync message transmission

Refer to the chapter 7.3.13 in StbM [\[2\]](#page-9-4) for the configuration details of FV referenced in

30 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

The debounceCounter as described in [section](#page-21-1) [7.4](#page-21-1) has always to be considered.

[SynCyclicMsgResumeTime](#page-90-1) shall be considered.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

Timesync PDU is transmitted asynchronously.c*[\(RS\\_TS\\_20047\)](#page-15-2)*

Ethernet

<span id="page-30-0"></span>**[SWS\_EthTSyn\_00246]**{DRAFT} dWhen the FV is referenced (refer [EthTSynIcv-](#page-98-0)[GenerationFvIdRef](#page-98-0)) and the configured truncated FV length (StbMFreshness-ValueTruncLength) is equal to FV length (StbMFreshnessValueLength) in StbM, the Time Master shall call the StbM\_GetTxFreshness Api in order to obtain

<span id="page-30-1"></span>**[SWS\_EthTSyn\_00247]**{DRAFT} dWhen the FV is referenced (refer [EthTSynIcv-](#page-98-0)[GenerationFvIdRef](#page-98-0)) and the configured truncated FV length (StbMFreshness-ValueTruncLength) is less than FV length (StbMFreshnessValueLength) in StbM, the Time Master shall call the StbM\_GetTxFreshnessTruncData Api in order to obtain the full FV and the truncated FV by using the StbMFreshnessValueId.c

<span id="page-30-2"></span>**[SWS\_EthTSyn\_00248]**{DRAFT} dIf StbM\_GetTxFreshness returns E\_OK, the Time Master shall construct of the AUTOSAR TLV Sub-TLV: Time Authenti-

<span id="page-30-3"></span>**[SWS\_EthTSyn\_00249]**{DRAFT} dIf StbM\_GetTxFreshnessTruncData returns E\_OK, the Time Master shall construct of the AUTOSAR TLV Sub-TLV: Time Authenticated with truncated FV and use the full FV in ICV generation.c*[\(RS\\_TS\\_-](#page-18-1)*

<span id="page-30-4"></span>**[SWS\_EthTSyn\_00250]**{DRAFT} dIf StbM\_GetTxFreshness or StbM\_Get-

• stop the ICV generation (refer Chapter 7.7.3.5 ICV Generation) and accordingly set the ICV\_Flags in AUTOSAR TLV Sub-TLV: Time Authenticated of

• call Det\_ReportRuntimeError with the parameter ErrorId := ETHTSYN\_E\_-

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := ETHTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE (refer

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of CSM job used for ICV

<span id="page-30-5"></span>**[SWS\_EthTSyn\_00251]**{DRAFT} dIf [EthTSynIcvGenerationBase](#page-97-1) for the Time Domain is configured to ICV\_MAC, the Time Master shall call Csm\_MacGenerate to

<span id="page-30-6"></span>**[SWS\_EthTSyn\_00252]**{DRAFT} dIf [EthTSynIcvGenerationBase](#page-97-1) for the Time Domain is configured to ICV\_SIGNATURE, the Time Master shall call Csm\_Signa-

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

31 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

the full FV by using the StbMFreshnessValueId.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

cated with FV and use the full FV in ICV generation.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

TxFreshnessTruncData returns E\_NOT\_OK, the Time Master shall:

FRESHNESSFAILURE (refer [\[SWS\\_EthTSyn\\_00144\]](#page-45-6)),

tureGenerate to generate the ICV value.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

*[\(RS\\_TS\\_20072\)](#page-18-1)*

Follow\_Up message,

[\[SWS\\_EthTSyn\\_00261\]](#page-44-3))

generate the ICV value.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

it does not require further calls to Csm).

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

generation.

*[20072\)](#page-18-1)*

Ethernet

The CSM job used to generate the ICV can be configured to synchronous or asyn-

<span id="page-31-3"></span>**[SWS\_EthTSyn\_00253]**{DRAFT} dIf the CSM job used to generate ICV is configured in synchronous behaviour, the Time Master shall disable ICV generation timeout mon-

<span id="page-31-4"></span>**[SWS\_EthTSyn\_00254]**{DRAFT} dIf Csm\_MacGenerate or Csm\_SignatureGenerate returns E\_OK, the Time Master shall start the [EthTSynIcvGenerationTime-](#page-97-2)

<span id="page-31-5"></span>**[SWS\_EthTSyn\_00255]**{DRAFT} dWhen the EthTSyn\_IcvGenerationIndication callback is called, the Time Master shall stop the running ICV generation timeout

<span id="page-31-6"></span>**[SWS\_EthTSyn\_00256]**{DRAFT} dIf Csm\_MacGenerate / Csm\_SignatureGenerate returns E\_NOT\_OK or [EthTSynIcvGenerationTimeout](#page-97-2) expires before the notification of the EthTSyn\_IcvGenerationIndication callback, the Time Master

• stop the ICV generation and accordingly set the ICV\_Flags in AUTOSAR TLV

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := ETHTSYN\_SEV\_ICV\_GENERATION\_FAILED (refer to

<span id="page-31-7"></span>**[SWS\_EthTSyn\_00257]**{DRAFT} dWith the notification of the EthTSyn\_IcvGenerationIndication callback, the Time Master shall add the generated ICV to AUTOSAR TLV Sub-TLV: Time Authenticated and transmit the Follow\_Up message.c

<span id="page-31-8"></span>**[SWS\_EthTSyn\_00258]**{DRAFT} dThe Time Master shall notify the successful transmission of the Follow\_Up message to FVM by calling StbM\_SPduTxConfirma-

<span id="page-31-1"></span>**[SWS\_EthTSyn\_00019]** dA transceiver link state change (notification call of [EthT-](#page-53-8)[Syn\\_TrcvLinkStateChg](#page-53-8)) from ETHTRCV\_LINK\_STATE\_ACTIVE to ETHTRCV\_ LINK\_STATE\_DOWN resets the state machines for transmission and reception of Time

<span id="page-31-2"></span>**[SWS\_EthTSyn\_00020]** dA transceiver link state change (notification call of [EthT-](#page-53-8)[Syn\\_TrcvLinkStateChg](#page-53-8)) from ETHTRCV\_LINK\_STATE\_DOWN to ETHTRCV\_ LINK\_STATE\_ACTIVE (re-)starts the transmission and reception of Time Synchroniza-

32 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Sub-TLV: Time Authenticated of Follow\_Up message,

timer ([EthTSynIcvGenerationTimeout](#page-97-2)).c*[\(RS\\_TS\\_20072\)](#page-18-1)*

chronous behaviour.

itoring.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

[out](#page-97-2).c*[\(RS\\_TS\\_20072\)](#page-18-1)*

[\[SWS\\_EthTSyn\\_00261\]](#page-44-3) )

<span id="page-31-0"></span>**7.7.2 Link State and Transmission Mode**

tion messages.c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20051\)](#page-16-1)*

Synchronization messages.c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20051\)](#page-16-1)*

shall:

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

*[\(RS\\_TS\\_20072\)](#page-18-1)*

tion.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

Ethernet

<span id="page-32-4"></span>**[SWS\_EthTSyn\_00021]** dIf [EthTSyn\\_SetTransmissionMode](#page-49-5) is called and the parameter Mode equals ETHTSYN\_TX\_OFF, all transmit request from EthTSyn shall be

<span id="page-32-5"></span>**[SWS\_EthTSyn\_00022]** dIf [EthTSyn\\_SetTransmissionMode](#page-49-5) is called and the parameter Mode equals ETHTSYN\_TX\_ON, all transmit request from EthTSyn on this Ethernet controller shall be able to be transmitted.c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20051\)](#page-16-1)*

Refer to chapter 5.6.2.2 Message Field Calculation and Assembling in [\[1\]](#page-9-3) for additional

<span id="page-32-7"></span>**[SWS\_EthTSyn\_00199]** dThe Time Master shall get the Offset Time Base value from

<span id="page-32-6"></span>**[SWS\_EthTSyn\_00096]** dThe function Crc\_CalculateCRC8H2F as defined in [\[8\]](#page-9-10)

Refer to chapter 5.6.2.2.2 OFS Calculation in [\[1\]](#page-9-3) for additional requirements.

Refer to chapter 5.6.2.2.3 CRC Calculation in [\[1\]](#page-9-3) for additional requirements.

Refer to chapter 5.6.2.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[1\]](#page-9-3).

Refer to chapter 5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[1\]](#page-9-3).

33 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

shall be used to calculate the CRC if configured.c*[\(RS\\_TS\\_20061\)](#page-17-1)*

omitted on this Ethernet controller.c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20051\)](#page-16-1)*

<span id="page-32-0"></span>**7.7.3 Message Field Calculation and Assembling**

Refer to chapter 5.6.2.2.1 SGW Calculation in [\[1\]](#page-9-3).

the StbM via StbM\_GetOffset.c*[\(RS\\_TS\\_20063\)](#page-17-4)*

**7.7.3.3.1 AUTOSAR TLV Sub-TLV: Time Secured**

**7.7.3.3.2 AUTOSAR TLV Sub-TLV: Status secured**

requirements.

<span id="page-32-1"></span>**7.7.3.1 SGW Calculation**

<span id="page-32-2"></span>**7.7.3.2 OFS Calculation**

<span id="page-32-3"></span>**7.7.3.3 CRC Calculation**

Ethernet

**7.7.3.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

**7.7.3.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

<span id="page-33-0"></span>**7.7.3.4 Sequence Counter (sequenceId) Calculation**

Refer to chapter 5.6.2.2.5 ICV Generation in [\[1\]](#page-9-3).

tional requirements.

<span id="page-33-1"></span>**7.7.3.5 ICV Generation**

<span id="page-33-2"></span>**7.7.3.6 Message Assembling**

[\[1\]](#page-9-3).c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20072\)](#page-18-1)*

<span id="page-33-3"></span>**7.8 Acting as Time Slave**

<span id="page-33-4"></span>**7.8.1 Message processing**

is set to TRUE.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

cessing.

Refer to chapter 5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[1\]](#page-9-3).

Refer to chapter 5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[1\]](#page-9-3).

Refer to chapter 5.6.2.2.4 Sequence Counter (sequenceId) Calculation in [\[1\]](#page-9-3) for addi-

<span id="page-33-5"></span>**[SWS\_EthTSyn\_00104]**{DRAFT} dRefer to chapter 5.6.2.2.5 Message Assembling in

Additional content to this chapter can be found in [\[1\]](#page-9-3) in chapter 5.6.3.1 Message Pro-

<span id="page-33-6"></span>**[SWS\_EthTSyn\_00128]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) the ingress time stamp shall be retrieved for the Sync message via EthIf\_GetIngressTimeStamp from the EthIf and converted to the Virtual Local Time T1V LT according to EthTSyn Ingress Time Stamping, if [EthTSynHardwareTimestampSupport](#page-74-0)

Note: EthTSyn Ingress Time Stamping is shown in [Figure](#page-64-1) [9.5](#page-64-1) and [Figure](#page-65-0) [9.6](#page-65-0)

34 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Refer to chapter 5.6.3 Acting as Time Slave in [\[1\]](#page-9-3) for additional requirements.

Ethernet

<span id="page-34-0"></span>**[SWS\_EthTSyn\_00138]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) for the Sync message and if [EthTSynHardwareTimestampSupport](#page-74-0) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the

• The T2V LT part of the Rx Time Tuple shall be set to the value of T1V LT (i.e.,

<span id="page-34-1"></span>**[SWS\_EthTSyn\_00180]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3) and if [EthT-](#page-74-0)[SynHardwareTimestampSupport](#page-74-0) is set to FALSE the following sequence shall be

• Immediately establish a protection against interruptions and run the next step

• Retrieve the reference time T1V LT for the Sync message via StbM\_GetCur-

The T2V LT part of the Rx Time Tuple shall be set to the value of T1V LT (i.e., T2V LT =

Note: Immediately protecting against interruptions means that there shall be no frame checks before. If called in context of the Rx interrupt with interrupt nesting disabled, protection against interruptions is implicitly done by the controller. Once the interrupts are locked, it is ok to check whether the received message is a Sync message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., SC validation) shall be done before taking the snapshot. Once the snapshot has been taken it is ok to remove the protection against interruptions and to make the necessary validations. This means that a snapshot of the Virtual Local Time shall be taken even

<span id="page-34-2"></span>**[SWS\_EthTSyn\_00190]** dOn invocation of [EthTSyn\\_RxIndication](#page-52-3), a reference time shall be retrieved on reception of the Sync message if [EthTSynHardware-](#page-74-0)[TimestampSupport](#page-74-0) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base by applying the following

• the current time of the Ethernet hardware counter shall be retrieved via EthIf\_- GetCurrentTime from the EthIf and converted to the Virtual Local Time

35 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

if the succeeding validations fail and thus making the snapshot superfluous.

• Protect the following two steps against interruptions:

Time Base:

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

sequence:

T3V LT

applied:

T2V LT = T1V LT )

directly afterwards:

• The Sync reception delay TSRD shall be set to 0

rentVirtualLocalTime from the StbM

T1V LT ). The Sync reception delay TSRD shall be set to 0.

• The protection against interruptions may be removed now.

Ethernet

• the current value of the Virtual Local Time of the Time Base shall be retrieved as

<span id="page-35-0"></span>**[SWS\_EthTSyn\_00052]** dFor a valid Follow\_Up message a new Rx Time Tuple [T2;T2V LT ] shall be calculated and forwarded to the StbM module via StbM\_Bus-SetGlobalTime, according to EthTSyn Ingress Time Stamping, where T2 is

Note: The Pdelay value is not influenced significantly by a RateRatio acc to [\[4\]](#page-9-6) Note-2

Note: EthTSyn Ingress Time Stamping is shown in [Figure](#page-64-1) [9.5](#page-64-1) and [Figure](#page-65-0) [9.6.](#page-65-0)

**Figure 7.1: Rx message processing**

<span id="page-35-1"></span>**[SWS\_EthTSyn\_00150]** dOn an invocation of StbM\_BusSetGlobalTime the current Pdelay value shall be passed by the parameter measureDataPtr->PathDelay.c*[\(RS\\_-](#page-17-5)*

36 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• the Sync reception delay TSRD shall be calculated as T3V LT - T1V LT

T2V LT via StbM\_GetCurrentVirtualLocalTime

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

• preciseOriginTimestamp,

• the Sync reception delay TSRD.

of chapter 11.2.15.2.4 "computePropTime():".

• correctionField,

• Pdelay and

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

*[TS\\_20058\)](#page-17-5)*

the sum of:

Ethernet

<span id="page-36-2"></span>**[SWS\_EthTSyn\_00129]** dWhen providing a new Global Time tuple to the StbM via StbM\_BusSetGlobalTime, EthTSyn shall set the SYNC\_TO\_GATEWAY bit in time BaseStatus (structure member, which is referenced by the parameter timeTuplePtr), according to the SGW value (refer to [PRS\_TS\_00156]). The remaining status bits

<span id="page-36-4"></span>**[SWS\_EthTSyn\_00230]** dIf [EthTSynMessageCompliance](#page-75-1) is either set to TRUE or if [EthTSynRxSubTLVUserData](#page-102-0) is set to FALSE, EthTSyn shall pass a NULL pointer

<span id="page-36-5"></span>**[SWS\_EthTSyn\_00227]** dOn invocation of [EthTSyn\\_GetProtocolParam](#page-51-3) EthTSyn shall return the following values received in the latest Follow\_Up information TLV via

Member protocolType of argument protocolParam shall be set to STBM\_TIMESYNC\_

<span id="page-36-3"></span>**[SWS\_EthTSyn\_00146]** dIf [EthTSynMasterSlaveConflictDetection](#page-75-0) is set to TRUE and if the Time Slave receives a Sync frame with different sourcePortIdentity (i.e., different MAC addresses), it shall report a runtime error by calling Det\_ReportRuntimeError with error code ETHTSYN\_E\_TSCONFLICT and discard the re-

Refer to chapter 5.6.3.1.1 Frame Debouncing in PRS-TimeSyncProtocol [\[1\]](#page-9-3) for addi-

<span id="page-36-6"></span>**[SWS\_EthTSyn\_00232]**{DRAFT} d. During the [EthTSynGlobalTimeRxDebounce-](#page-79-1)[Time](#page-79-1), if the sequence is reset, then the Time Slave shall call IdsM\_SetSecurityEventWithContextData with the parameters EventId := ETHTSYN\_SEV\_SYNC\_- FOLLOWUP\_SEQUENCE\_ERROR ( refer to [\[SWS\\_EthTSyn\\_00261\]](#page-44-3) )c*[\(RS\\_TS\\_20072\)](#page-18-1)*

37 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

as parameter UserData of StbM\_BusSetGlobalTime.c*[\(RS\\_TS\\_20062\)](#page-17-2)*

shall be set to 0.c*[\(RS\\_TS\\_20051\)](#page-16-1)*

• cumulativeScaledRateOffset

• scaledLastGmFreqChange

<span id="page-36-0"></span>**7.8.1.1 Runtime Error detection**

ceived Sync frame.c*[\(RS\\_TS\\_20051\)](#page-16-1)*

<span id="page-36-1"></span>**7.8.1.2 Frame Debouncing**

tional requirements.

• gmTimeBaseIndicator

• lastGmPhaseChange

ETHERNETc*[\(RS\\_TS\\_20069\)](#page-17-3)*

argument protocolParam:

Ethernet

<span id="page-37-0"></span>**7.8.1.3 Secure Time Synchronization**

each Time Domain.

[tionFvIdRef](#page-108-0)

low\_Up message

[cationFvIdRef](#page-108-0)

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

the Time Slave shall

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

the Follow\_Up message

received Follow\_Up message,

[\[SWS\\_EthTSyn\\_00261\]](#page-44-3) )

Refer to the chapter 7.3.13 in StbM [\[2\]](#page-9-4) for the configuration details of FV referenced in

<span id="page-37-1"></span>**[SWS\_EthTSyn\_00233]**{DRAFT} dWhen the FV is referenced (refer [EthTSyn-](#page-108-0)[IcvVerificationFvIdRef](#page-108-0)), FVL is greater than 0 and 'ICV with FV' bit is set in ICV\_Flags of received Follow\_Up message, the Time Slave shall call the StbM\_-

• the StbMFreshnessValueId from the reference [EthTSynIcvVerifica-](#page-108-0)

• the StbMTruncatedFreshnessValue as received in the FV field of the Fol-

• the StbMTruncatedFreshnessValueLength as received in the FVL field of

• the StbMAuthVerifyAttempts as the number of failed verification attempt

• the StbMFreshnessValueLength from the reference [EthTSynIcvVerifi-](#page-108-0)

<span id="page-37-2"></span>**[SWS\_EthTSyn\_00234]**{DRAFT} dIf StbM\_GetRxFreshness returns E\_OK, the

<span id="page-37-3"></span>**[SWS\_EthTSyn\_00235]**{DRAFT} dIf StbM\_GetRxFreshness returns E\_NOT\_OK, the current verification of received Follow\_Up message is considered to be failed and

• increment the ICV verification attempt counter for this Follow\_Up message.

<span id="page-37-4"></span>**[SWS\_EthTSyn\_00236]**{DRAFT} dIf the ICV verification attempt counter has reached [EthTSynIcvVerificationAttempts](#page-107-1) due to FV failure or FVL == 0 and 'ICV with FV' bit is set in ICV\_Flags of received Follow\_Up message, the Time Slave shall :

• stop the ICV verification (refer Chapter 7.8.2.5 ICV Verification) and discard the

• call Det\_ReportRuntimeError with the parameter ErrorId := ETHTSYN\_E\_-

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := ETHTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE ( refer to

38 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

counts for the current message (ICV verification attempt counter)

Time Slave shall use the FV in ICV verification.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

• retry calling StbM\_GetRxFreshness in the next Main Function

FRESHNESSFAILURE (refer [\[SWS\\_EthTSyn\\_00144\]](#page-45-6)),

GetRxFreshness Api in order to obtain the Freshness Value by using

Ethernet

Refer to the chapter 10.2.5 in [\[7\]](#page-9-9) for the configuration details of CSM job used for ICV

<span id="page-38-0"></span>**[SWS\_EthTSyn\_00237]**{DRAFT} dIf [EthTSynIcvVerificationBase](#page-107-2) for the Time Domain is configured to ICV\_MAC, the Time Slave shall call Csm\_MacVerify to verify

<span id="page-38-1"></span>**[SWS\_EthTSyn\_00238]**{DRAFT} dIf [EthTSynIcvVerificationBase](#page-107-2) for the Time Domain is configured to ICV\_SIGNATURE, the Time Slave shall call Csm\_Signa-

Note: The mode parameter is intentionally left open for the implementer to choose ( i.e. CRYPTO\_OPERATIONMODE\_SINGLECALL would possibly be the best option since

The CSM job used to generate the ICV can be configured to synchronous or asyn-

<span id="page-38-2"></span>**[SWS\_EthTSyn\_00239]**{DRAFT} dThe ICV verification timeout observation is disabled, when the CSM job to verify ICV is configured in synchronous behaviour. In this case, the [EthTSynIcvVerificationTimeout](#page-108-1) shall be set to 0.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

<span id="page-38-3"></span>**[SWS\_EthTSyn\_00240]**{DRAFT} dIf Csm\_MacVerify or Csm\_SignatureVerify returns E\_OK, the Time Slave shall start the [EthTSynIcvVerificationTimeout](#page-108-1).c

<span id="page-38-4"></span>**[SWS\_EthTSyn\_00241]**{DRAFT} dIf Csm\_MacVerify or Csm\_SignatureVerify returns recoverable error code (e.g., CRYPTO\_E\_BUSY), the current verification of received Follow\_Up message is considered to be failed and the verification attempt

<span id="page-38-5"></span>**[SWS\_EthTSyn\_00242]**{DRAFT} dThe [EthTSynIcvVerificationTimeout](#page-108-1) shall be stopped with the notification of the EthTSyn\_IcvVerificationIndication

<span id="page-38-6"></span>**[SWS\_EthTSyn\_00243]**{DRAFT} dIf the ICV verification attempt counter has reached the configuration value [EthTSynIcvVerificationAttempts](#page-107-1) or the verification of the ICV has returned a non-recoverable error such as returning E\_NOT\_OK or KEY\_- FAILURE or [EthTSynIcvVerificationTimeout](#page-108-1) expires before the notification of

• stop the ICV verification (refer Chapter 7.8.2.5 ICV Verification) and discard the

• call IdsM\_SetSecurityEventWithContextData with the parameters EventId := ETHTSYN\_SEV\_ICV\_VERIFICATION\_FAILED ( refer to

39 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

the EthTSyn\_IcvVerificationIndication callback, the Time Slave shall :

counter for this Follow\_Up shall be incremented.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

chronous behaviour.

*[\(RS\\_TS\\_20072\)](#page-18-1)*

callback.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

received Follow\_Up message,

[\[SWS\\_EthTSyn\\_00261\]](#page-44-3) )

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

the ICV value.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

it does not require further calls to Csm).

tureVerify to verify the ICV value.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

verification.

Ethernet

<span id="page-39-6"></span>**[SWS\_EthTSyn\_00244]**{DRAFT} dWhen the EthTSyn\_IcvVerificationIndication callback is called and ICV verification result is successful, the Time Slave shall accept the Follow\_Up message and call StbM\_BusSetGlobalTime to forward the

<span id="page-39-7"></span>**[SWS\_EthTSyn\_00245]**{DRAFT} dWhen the EthTSyn\_IcvVerificationIndication callback is called and ICV verification result is unsuccessful, the Time Slave

Additional content to this chapter can be found in [\[1\]](#page-9-3) in chapter 5.6.3.2 Message Field

<span id="page-39-5"></span>**[SWS\_EthTSyn\_00198]** dThe Time Slave shall forward the new Offset Time to the StbM via StbM\_BusSetGlobalTime (as calculated according to [PRS\_TS\_00110]),

<span id="page-39-4"></span>**[SWS\_EthTSyn\_00111]** dThe function Crc\_CalculateCRC8H2F as defined in [\[8\]](#page-9-10)

Refer to chapter 5.6.3.2.2 OFS Calculation in [\[1\]](#page-9-3) for additional requirements.

Refer to chapter 5.6.3.2.3 CRC Calculation in [\[1\]](#page-9-3) for additional requirements.

Refer to chapter 5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[1\]](#page-9-3).

Refer to chapter 5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[1\]](#page-9-3).

40 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

shall be used to calculate the CRC if configured.c*[\(RS\\_TS\\_20061\)](#page-17-1)*

**7.8.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured**

**7.8.2.3.2 AUTOSAR TLV Sub-TLV: Status secured**

global time to StbM.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

Validation and Disassembling.

<span id="page-39-1"></span>**7.8.2.1 SGW Calculation**

<span id="page-39-2"></span>**7.8.2.2 OFS Calculation**

<span id="page-39-3"></span>**7.8.2.3 CRC Validation**

shall discard the Follow\_Up message.c*[\(RS\\_TS\\_20072\)](#page-18-1)*

<span id="page-39-0"></span>**7.8.2 Message Field Validation and Disassembling**

Refer to chapter 5.6.3.2.1 SGW Calculation in [\[1\]](#page-9-3).

if successfully validated.c*[\(RS\\_TS\\_20063\)](#page-17-4)*

Ethernet

**7.8.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

**7.8.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

<span id="page-40-0"></span>**7.8.2.4 Sequence Counter (sequenceId) Validation**

Refer to chapter 5.6.3.2.5 Message Disassembling in [\[1\]](#page-9-3).

[TimeValidationSupport](#page-76-0) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-15-3)*

• [EthTSynTimeValidationSupport](#page-76-0) is enabled and

<span id="page-40-1"></span>**7.8.2.5 ICV Verification**

<span id="page-40-3"></span>**7.9 Time Recording**

<span id="page-40-6"></span>**[SWS\_EthTSyn\_00213]** dIf

*[00034\)](#page-15-3)*

TSyn\_00213])

<span id="page-40-4"></span>**7.9.1 Time Validation**

<span id="page-40-2"></span>**7.8.2.6 Message Disassembling**

Refer to chapter 5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[1\]](#page-9-3).

Refer to chapter 5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[1\]](#page-9-3).

Time Synchronization Protocol Specification[\[1\]](#page-9-3) for additional requirements.

Refer to chapter 5.6.3.2.5 ICV Verification in PRS-TimeSyncProtocol [\[1\]](#page-9-3).

Refer to chapter 5.6.3.2.4: Sequence Counter (sequenceId) Validation in AUTOSAR

<span id="page-40-5"></span>**[SWS\_EthTSyn\_00212]** dThe EthTSyn shall support Time Validation, if [EthTSyn-](#page-76-0)

EthTSyn shall do time recording for Time Validation for that Time Domainc*[\(RS\\_TS\\_-](#page-15-3)*

<span id="page-40-7"></span>**[SWS\_EthTSyn\_00214]** dIf time recording for Time Validation is enabled for a Master Port Domain of a Time Domain (refer to [SWS\_EthTSyn\_00212] and [SWS\_Eth

41 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• [EthTSynEnableTimeValidation](#page-84-1) for the Time Domain is enabled,

Ethernet

the EthTSyn shall call StbM\_EthSetMasterTimingData upon successful transmis-

<span id="page-41-2"></span>**[SWS\_EthTSyn\_00215]** dUpon invocation of StbM\_EthSetMasterTimingData (re-

• the Virtual Local Time T2V LT sampled on egress of the Sync message (refer to

• the preciseOriginTimestamp as copied to the Follow\_Up message and

• time recording for Time Validation is enabled for a Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetSlaveTimingData upon successful reception of a

StbM\_EthSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

Note: StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[2\]](#page-9-4)), which is required by StbM\_EthSetSlaveTimingData).

<span id="page-41-1"></span>**[SWS\_EthTSyn\_00217]** dUpon invocation of StbM\_EthSetSlaveTimingData

• the Virtual Local Time T1V LT sampled on ingress of the Sync message (refer to

• the sourcePortIdentity received in the Follow\_Up message and

• the preciseOriginTimestamp received in the Follow\_Up message

42 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• the correctionField received in the Follow\_Up message and

fer to [SWS\_EthTSyn\_00214]) the EthTSyn shall pass the following parameters

• the sourcePortIdentity as sent in the Sync message and

• the correctionField as copied to the Follow\_Up message

sion of a Sync message (refer to EthTSyn TimesyncSequence)

Note: EthTSyn TimesyncSequence is shown in [Figure](#page-60-1) [9.2](#page-60-1)

• the sequenceId of the sent Sync message,

by the parameter measureDataPtr.c*[\(RS\\_TS\\_20048\)](#page-16-0)*

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

FollowUp message (refer to EthTSyn TimesyncSequence)

Note: EthTSyn TimesyncSequence is shown in [Figure](#page-60-1) [9.2](#page-60-1)

• the sequenceId received in the Follow\_Up message,

• EthTSyn is configured as Time Slave for that Time Domain

[SWS\_EthTSyn\_00127]),

EthTSyn shall pass following values

[SWS\_EthTSyn\_00128]),

<span id="page-41-0"></span>**[SWS\_EthTSyn\_00216]** dIf

*[\(RS\\_TS\\_00034\)](#page-15-3)*

(refer to [SWS\_EthTSyn\_00188])

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

Ethernet

• the current value of the Pdelay

shall be passed as 0.c*[\(RS\\_TS\\_00034\)](#page-15-3)*

<span id="page-42-1"></span>**[SWS\_EthTSyn\_00218]** dIf

instances in Global Time.

<span id="page-42-2"></span>**[SWS\_EthTSyn\_00219]** dIf

PdelaySequence).c*[\(RS\\_TS\\_00034\)](#page-15-3)*

<span id="page-42-0"></span>**7.9.1.1 Recording of Pdelay Measurement**

The struct members

to the function by the parameter measureDataPtr.

• measureDataPtr->referenceLocalTimestamp and

Note: The EthTSyn passes 0 to avoid undefined values. The StbM will calculate the structure members referenceLocalTimestamp and referenceGlobalTimestamp based

• time recording for Time Validation is enabled for a Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_GetCurrentTime to retrieve a Time Tuple [TrefP DResponder; TV LT\_refP DResponder] before sending the Pdelay\_Resp message (refer to EthTSyn

Note: The Time Tuple [TrefP DResponder; TV LT\_refP DResponder] will be used for coherent conversion of t2 or requestReceiptTimestamp and t3 or responseOrigin-Timestamp into Global Time values, i.e., of instances in Virtual Local Time values into

• time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetPdelayResponderData after the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up

<span id="page-42-3"></span>**[SWS\_EthTSyn\_00220]** dThe Time Master shall pass the following parameters

• the sourcePortIdentity of the received Pdelay\_Req message,

43 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• measureDataPtr->referenceGlobalTimestamp

on the Synclocal Time Tuple (refer to SWS\_StbM\_00471 in [\[2\]](#page-9-4)).

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

Note: EthTSyn PdelaySequence is shown in [Figure](#page-62-0) [9.3](#page-62-0)

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

• EthTSyn is configured as Time Master for that Time Domain

message (refer to EthTSyn PdelaySequence).c*[\(RS\\_TS\\_00034\)](#page-15-3)*

• the sequenceId of the received Pdelay\_Req message and

Note: EthTSyn PdelaySequence is shown in [Figure](#page-62-0) [9.3](#page-62-0)

• EthTSyn is configured as Time Master for that Time Domain

Ethernet

• the sourcePortIdentity of the sent Pdelay\_Resp message

• t3 (refer to [SWS\_EthTSyn\_00159], [SWS\_EthTSyn\_00122]) and

• the sampled reference Time Tuple [TrefP DResponder; TV LT\_refP DResponder] (refer to

to StbM\_EthSetPdelayResponderData upon invocation by the parameter measure

<span id="page-43-2"></span>**[SWS\_EthTSyn\_00223]** dIf time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_EthTSyn\_00212] and [SWS\_EthTSyn\_00213]), the Time Slave shall call StbM\_GetCurrentTime to retrieve a Time Tuple [TrefP DInitiator; TV LT\_refP DInitiator] before sending the pDelay\_Req message (refer to EthTSyn

Note: The Time Tuple Tuple [TrefP DInitiator; TV LT\_refP DInitiator] will be used for coherent

• time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetPdelayInitiatorData after the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up mes-

<span id="page-43-1"></span>**[SWS\_EthTSyn\_00222]** dThe Time Slave shall pass the following parameters

• the sourcePortIdentity of the received Pdelay\_Resp message

• the requestReceiptTimestamp from the Pdelay\_Resp message,

• the responseOriginTimestamp from the Pdelay\_Resp\_Follow\_Up mes-

• the sampled reference Time Tuple [TrefP DInitiator; TV LT\_refP DInitiator] (refer

44 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• the sourcePortIdentity of the sent Pdelay\_Req message,

conversion of t1 and t4 from Virtual Local Time values into Global Time values.

Note: EthTSyn PdelaySequence is shown in [Figure](#page-62-0) [9.3](#page-62-0)

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

sage (refer to EthTSyn PdelaySequence ).c*[\(RS\\_TS\\_00034\)](#page-15-3)*

• the sequenceId of the sent Pdelay\_Req message,

• t1 (refer to [SWS\_EthTSyn\_00013]),

t4 (refer to [SWS\_EthTSyn\_00049] ),

[SWS\_EthTSyn\_00223])

sage,

Note: EthTSyn PdelaySequence is shown in [Figure](#page-62-0) [9.3](#page-62-0)

• EthTSyn is configured as Time Slave for that Time Domain

• t2 (refer to [SWS\_EthTSyn\_00160], [SWS\_EthTSyn\_00124])

[SWS\_EthTSyn\_00218])

PdelaySequence).c*[\(RS\\_TS\\_00034\)](#page-15-3)*

DataPtr.c*[\(RS\\_TS\\_00034\)](#page-15-3)*

<span id="page-43-0"></span>**[SWS\_EthTSyn\_00221]** dIf

Ethernet

Failed to get freshness value from FvM. 75

Failed to receive correct sequence of SYNC and Follow\_ Up from the TimeMaster within (EthTSynGlobalTimeFollow

Context Data (1 Byte) - GlobalTimeDomainId

to StbM\_EthSetPdelayInitiatorData upon invocation by the parameter mea-

<span id="page-44-2"></span>**[SWS\_EthTSyn\_00231]**{DRAFT} dIf security event reporting has been enabled for the EthTSyn module ( [EthTSynEnableSecurityEventReporting](#page-73-0) is set to true) the respective security events shall be reported to the IdsM [\[9\]](#page-9-11) via the interfaces defined

The following table lists the security events which are standardized for the EthTSyn

*Name Description ID* ETHTSYN\_SEV\_ICV\_GENERATION\_FAILED ICV generation for a Follow\_Up message failed. 73 ETHTSYN\_SEV\_ICV\_VERIFICATION\_FAILED ICV verification of a received Follow\_Up message failed. 74

UpTimeout).

The following table describes the context data which shall be reported for the respective

<span id="page-44-4"></span>**[SWS\_EthTSyn\_00262]**{DRAFT} **Context data of respective Security events of Eth**

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

45 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

ETHTSYN\_SEV\_ICV\_GENERATION\_FAILED Context Data (1 Byte) - GlobalTimeDomainId ETHTSYN\_SEV\_ICV\_VERIFICATION\_FAILED Context Data (1 Byte) - GlobalTimeDomainId ETHTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE Context Data (1 Byte) - GlobalTimeDomainId

sureDataPtr.c*[\(RS\\_TS\\_00034\)](#page-15-3)*

in BSWGeneral [\[3\]](#page-9-5).c*[\(RS\\_Ids\\_00810\)](#page-15-4)*

together with their trigger conditions.

ETHTSYN\_SEV\_FRESHNESS\_NOT\_

ETHTSYN\_SEV\_SYNC\_FOLLOWUP\_

AVAILABLE

SEQUENCE\_ERROR

c*[\(RS\\_Ids\\_00810\)](#page-15-4)*

security events:

**TSyn** d

ERROR

c*[\(RS\\_Ids\\_00810\)](#page-15-4)*

BSW modules.

<span id="page-44-3"></span>**[SWS\_EthTSyn\_00261] Security events for EthTSyn** d

*Security Event Context Data*

ETHTSYN\_SEV\_SYNC\_FOLLOWUP\_SEQUENCE\_

<span id="page-44-1"></span>**7.11 Error Classification**

<span id="page-44-0"></span>**7.10 Security Events**

Ethernet

76

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-45-4"></span>**[SWS\_EthTSyn\_00029]** dOn errors and exceptions, the EthTSyn module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20051,](#page-16-1)*

The detection of development errors is configurable (refer [EthTSynDevErrorDe-](#page-72-1)

*Type of error Related error code Error value* API service used in un-initialized state ETHTSYN\_E\_UNINIT 0x20 EthTSyn initialization failed ETHTSYN\_E\_INIT\_FAILED 0x21 API called with invalid controller index ETHTSYN\_E\_CTRL\_IDX 0x22 API called with invalid pointer ETHTSYN\_E\_PARAM\_POINTER 0x23 API called with invalid parameter ETHTSYN\_E\_PARAM 0x24

*Type of error Related error code Error value* Time Master conflict ETHTSYN\_E\_TMCONFLICT 0x01 Time Slave conflict ETHTSYN\_E\_TSCONFLICT 0x02 No FV available from the FVM ETHTSYN\_E\_FRESHNESSFAILURE 0x03

46 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

c*[\(SRS\\_BSW\\_00337,](#page-19-0) [SRS\\_BSW\\_00385,](#page-19-1) [SRS\\_BSW\\_00323\)](#page-18-2)*

the respective subsections below.

<span id="page-45-0"></span>**7.11.1 Development Errors**

<span id="page-45-5"></span>**[SWS\_EthTSyn\_00030]** d

<span id="page-45-1"></span>**7.11.2 Runtime Errors**

<span id="page-45-6"></span>**[SWS\_EthTSyn\_00144]** d

c*[\(SRS\\_BSW\\_00385\)](#page-19-1)*

<span id="page-45-2"></span>**7.11.3 Transient Faults**

No Transient Faults defined.

<span id="page-45-3"></span>**7.11.4 Production Errors**

No Production Errors defined.

*[SRS\\_BSW\\_00323\)](#page-18-2)*

[tect](#page-72-1)).

Ethernet

<span id="page-46-0"></span>**7.11.5 Extended Production Errors**

No Extended Production Errors defined.

47 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-47-0"></span>**8 API specification**

In this section all types included from the following modules are listed:

Rte\_Csm\_Type.h Crypto\_OperationModeType

Rte\_Csm\_Type.h Crypto\_VerifyResultType

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Rte\_StbM\_Type.h StbM\_EthTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_EthTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_PdelayInitiatorMeasurementType Rte\_StbM\_Type.h StbM\_PdelayResponderMeasurementType

Eth\_GeneralTypes.h Eth\_TimeStampType

Rte\_StbM\_Type.h StbM\_PortIdType

Rte\_StbM\_Type.h StbM\_ProtocolParamType

StbM.h StbM\_VirtualLocalTimeType

48 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeSyncType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

Rte\_Csm\_Type.h Crypto\_ResultType

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FrameType

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

EthSwt Eth\_GeneralTypes.h EthSwt\_MgmtInfoType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

Std Std\_Types.h Std\_ReturnType

c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20059\)](#page-17-6)*

<span id="page-47-2"></span>**8.1.1 Imported types**

<span id="page-47-3"></span>**[SWS\_EthTSyn\_00031]** d

<span id="page-47-1"></span>**8.1 API**

Csm

Eth

StbM

Ethernet

<span id="page-48-0"></span>**8.1.2 Type definitions**

<span id="page-48-5"></span>**[SWS\_EthTSyn\_00032]** d

*Kind* Structure

*Available via* EthTSyn.h

<span id="page-48-6"></span>**[SWS\_EthTSyn\_00033]** d

*Kind* Enumeration

*Available via* EthTSyn.h

<span id="page-48-3"></span>**8.1.3 Function definitions**

<span id="page-48-4"></span>**8.1.3.1 EthTSyn\_Init**

<span id="page-48-7"></span>**[SWS\_EthTSyn\_00035]** d

*Service ID [hex]* 0x01

*Service Name* EthTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthTSyn\_Init (

)

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

*Elements*

<span id="page-48-1"></span>**8.1.2.1 EthTSyn\_ConfigType**

*Name* EthTSyn\_ConfigType

<span id="page-48-9"></span>implementation specific *Type* –

specification.

<span id="page-48-2"></span>**8.1.2.2 EthTSyn\_TransmissionModeType**

*Name* EthTSyn\_TransmissionModeType

*Comment* –

*Description* This is the base type for the configuration of the Global Time Synchronization over Ethernet. A

*Range* ETHTSYN\_TX\_OFF 0x00 Transmission Disabled

<span id="page-48-8"></span>[const EthTSyn\\_ConfigType\\*](#page-48-9) configPtr

5

49 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* Handles the enabling and disabling of the transmission mode

<span id="page-48-10"></span>ETHTSYN\_TX\_ON 0x01 Transmission Enabled

pointer to an instance of this structure will be used in the initialization of the Global Time Synchronization over Ethernet. The content of this structure is defined in chapter 10 Configuration

Ethernet

4

*Description* This function initializes the Time Synchronization over Ethernet.

<span id="page-49-4"></span>Std\_VersionInfoType\* versioninfo

<span id="page-49-5"></span>[EthTSyn\\_TransmissionModeType](#page-48-10) Mode

Mode ETHTSYN\_TX\_OFF ETHTSYN\_TX\_ON

5

50 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-49-2"></span>**[SWS\_EthTSyn\_00036]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-49-3"></span>**[SWS\_EthTSyn\_00039]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

*Available via* EthTSyn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-49-0"></span>**8.1.3.2 EthTSyn\_GetVersionInfo**

*Service Name* EthTSyn\_GetVersionInfo

)

<span id="page-49-1"></span>**8.1.3.3 EthTSyn\_SetTransmissionMode**

*Service Name* EthTSyn\_SetTransmissionMode

)

*Syntax* void EthTSyn\_SetTransmissionMode ( uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the Ethernet controller

c*[\(RS\\_TS\\_20048\)](#page-16-0)* See section [7.1.1](#page-20-2) for details.

*Syntax* void EthTSyn\_GetVersionInfo (

*Description* Returns the version information of this module.

Ethernet

4

<span id="page-50-1"></span>**[SWS\_EthTSyn\_00172]** dThe function EthTSyn\_SetTransmissionMode() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_ EthTSyn\_00002 : ) is set to TRUE) and if function call has failed because of the

> <span id="page-50-3"></span>StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_ProtocolParamType\* protocolParam

protocolParam structure with Follow\_Up information TLV parameters

E\_NOT\_OK: failed

transmission. The API is called within StbM\_SetBusProtocolParam which provides the content

*Description* This API is used to set FollowUp information TLV parameters of a Follow\_Up message prior

<span id="page-50-2"></span>**[SWS\_EthTSyn\_00228]** dThe function EthTSyn\_SetProtocolParam() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

• timeBaseId does not belong to a Time Base, which is mapped to a Time Domain

• protocolParam is NULL (Development Error: ETHTSYN\_E\_PARAM\_POINTER)

51 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

with ID 0 ..15 in EthTSyn (Development Error: ETHTSYN\_E\_PARAM)

*Description* This API is used to turn on and off the TX capabilities of the EthTSyn.

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

*Syntax* Std\_ReturnType EthTSyn\_SetProtocolParam (

*Parameters (in)* timeBaseId ID of the synchronized time base

of the structure protocolParam.

*Return value* Std\_ReturnType E\_OK: successful

• Mode is invalid (ETHTSYN\_E\_PARAM)

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

<span id="page-50-0"></span>**8.1.3.4 EthTSyn\_SetProtocolParam**

*Service Name* EthTSyn\_SetProtocolParam

)

**[SWS\_EthTSyn\_00330]** d

*Service ID [hex]* 0xa

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTSyn.h

c*()*

reasons:

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

following reasons:

Ethernet

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

<span id="page-51-0"></span>**8.1.3.5 EthTSyn\_GetProtocolParam**

*Service Name* EthTSyn\_GetProtocolParam

)

*Syntax* Std\_ReturnType EthTSyn\_GetProtocolParam (

*Parameters (in)* timeBaseId ID of the synchronized time base

*Return value* Std\_ReturnType E\_OK: successful

message.

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

This is a list of functions provided for other modules.

<span id="page-51-1"></span>**8.1.4 Call-back notifications**

<span id="page-51-3"></span>StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_ProtocolParamType\* protocolParam

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

<span id="page-51-2"></span>**[SWS\_EthTSyn\_00229]** dThe function EthTSyn\_GetProtocolParam() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

• timeBaseId does not belong to a Time Base, which is mapped to a Time Domain

• protocolParam is NULL (Development Error: ETHTSYN\_E\_PARAM\_POINTER)

52 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

with ID 0 ..15 in EthTSyn (Development Error: ETHTSYN\_E\_PARAM)

*Description* This API is used to read FollowUp information TLV parameters from received Follow\_Up

E\_NOT\_OK: failed

**[SWS\_EthTSyn\_00331]** d

*Service ID [hex]* 0xb

*Parameters (inout)* None

*Available via* EthTSyn.h

c*()*

reasons:

*Sync/Async* Synchronous *Reentrancy* Reentrant

Ethernet

<span id="page-52-0"></span>**8.1.4.1 EthTSyn\_RxIndication**

*Service Name* EthTSyn\_RxIndication

*Syntax* void EthTSyn\_RxIndication (

)

<span id="page-52-3"></span>uint8 CtrlIdx,

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8\* PhysAddrPtr, const uint8\* DataPtr, uint16 LenByte

CtrlIdx Index of the Ethernet controller FrameType frame type of received Ethernet frame

LenByte Length of received data.

*Description* By this API service the EthTSyn gets an indication and the data of a received frame.

• DataPtr or PhysAddrPtr is invalid (ETHTSYN\_E\_PARAM\_POINTER)

<span id="page-52-2"></span>**[SWS\_EthTSyn\_00041]** dThe callback function EthTSyn\_RxIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_ EthTSyn\_00002 : ) is set to TRUE) and if the function call has failed because of the

53 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

IsBroadcast Parameter to indicate a broadcast frame which can be ignored as gPTP works over Multicast domain PhysAddrPtr pointer to Physical source address (MAC address in network byte order) of received Ethernet frame DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet header is not provided).

<span id="page-52-1"></span>**[SWS\_EthTSyn\_00040]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

c*[\(SRS\\_BSW\\_00337,](#page-19-0) [SRS\\_BSW\\_00323\)](#page-18-2)*

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

following reasons:

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Ethernet

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-53-7"></span>Result E\_OK: The transmission was successful, E\_NOT\_OK: The transmission failed.

Interface

<span id="page-53-4"></span>**[SWS\_EthTSyn\_00175]** dThe function EthTSyn\_TxConfirmation() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

<span id="page-53-5"></span>**[SWS\_EthTSyn\_00176]** dOn invocation of EthTSyn\_TxConfirmation() with parameter 'Result' equal to E\_NOT\_OK the process of collection of synchronized time distribution shall be aborted and all intermediate result variables shall be reset to default value.c

BufIdx Index of the buffer resource

<span id="page-53-0"></span>**8.1.4.2 EthTSyn\_TxConfirmation**

*Service Name* EthTSyn\_TxConfirmation

)

*Reentrancy* Non Reentrant Dont care

*Syntax* void EthTSyn\_TxConfirmation (

<span id="page-53-6"></span>uint8 CtrlIdx,

*Description* Confirms the transmission of an Ethernet frame

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

<span id="page-53-1"></span>**8.1.4.3 EthTSyn\_TrcvLinkStateChg**

*Service Name* EthTSyn\_TrcvLinkStateChg

)

*Syntax* Std\_ReturnType EthTSyn\_TrcvLinkStateChg ( uint8 CtrlIdx,

EthTrcv\_LinkStateType TrcvLinkState

<span id="page-53-8"></span>5

54 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-53-3"></span>**[SWS\_EthTSyn\_00043]** d

*Service ID [hex]* 0x08

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

<span id="page-53-2"></span>**[SWS\_EthTSyn\_00042]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

reasons:

*Parameters (in)*

*Sync/Async* Synchronous

Ethernet

4

ACTIVE

*Description* Allows resetting state machine in case of unexpected Link loss to avoid inconsistent Sync and

<span id="page-54-2"></span>**[SWS\_EthTSyn\_00174]** dThe function EthTSyn\_TrcvLinkStateChg() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

E\_NOT\_OK: failed

TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN ETHTRCV\_LINK\_STATE\_

*Parameters (in)* CtrlIdx Index of the Ethernet controller

*Return value* Std\_ReturnType E\_OK: successful

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

<span id="page-54-1"></span>**[SWS\_EthTSyn\_91001]**{DRAFT} d

*Service ID [hex]* 0xc

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-54-0"></span>**8.1.4.4 EthTSyn\_IcvGenerationIndication**

*Service Name* EthTSyn\_IcvGenerationIndication (draft)

)

*Syntax* void EthTSyn\_IcvGenerationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the EthTSyn gets an indication and the result of ICV generation.

55 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

result Contains the result of the cryptographic operation.

Follow\_Up sequences

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

reasons:

Ethernet

<span id="page-55-3"></span>**[SWS\_EthTSyn\_00259]**{DRAFT} dThe function EthTSyn\_IcvGenerationIndication() shall inform the DET, if development error detection is enabled ([EthTSynDevEr](#page-72-1)[rorDetect](#page-72-1) is set to TRUE) and if function call has failed because of the following

reasons:

• jobId is invalid (ETHTSYN\_E\_PARAM)

<span id="page-55-0"></span>**8.1.4.5 EthTSyn\_IcvVerificationIndication**

*Service Name* EthTSyn\_IcvVerificationIndication (draft)

)

*Syntax* void EthTSyn\_IcvVerificationIndication ( uint32 jobId,

**Tags:** atp.Status=draft

• jobId is invalid (ETHTSYN\_E\_PARAM)

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

Crypto\_ResultType result

*Parameters (in)* jobId JobID of the operation that caused the callback.

*Description* By this API service the EthTSyn gets an indication and the result of ICV verification.

<span id="page-55-4"></span>**[SWS\_EthTSyn\_00260]**{DRAFT} dThe function EthTSyn\_IcvVerificationIndication() shall inform the DET, if development error detection is enabled ([EthTSynDevEr](#page-72-1)[rorDetect](#page-72-1) is set to TRUE) and if function call has failed because of the following

The Basic Software Scheduler directly calls these functions. The following functions shall have no return value and no parameters. All functions shall be non-reentrant.

56 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

result Contains the result of the cryptographic operation.

c*[\(SRS\\_BSW\\_00323,](#page-18-2) [SRS\\_BSW\\_00337\)](#page-19-0)*

<span id="page-55-2"></span>**[SWS\_EthTSyn\_91002]**{DRAFT} d

*Service ID [hex]* 0xd

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-55-1"></span>**8.1.5 Scheduled functions**

c*[\(RS\\_TS\\_20072\)](#page-18-1)*

reasons:

*Sync/Async* Synchronous *Reentrancy* Reentrant

Ethernet

<span id="page-56-0"></span>**8.1.5.1 EthTSyn\_MainFunction**

<span id="page-56-7"></span>*Service Name* EthTSyn\_MainFunction

*Available via* EthTSyn\_SchM.h

TSyn\_00012 : ).c*[\(RS\\_TS\\_20048\)](#page-16-0)*

<span id="page-56-1"></span>**8.1.6 Expected Interfaces**

<span id="page-56-2"></span>**8.1.6.1 Mandatory Interfaces**

<span id="page-56-3"></span>**8.1.6.2 Optional Interfaces**

<span id="page-56-6"></span>**[SWS\_EthTSyn\_00047]** d

the module.

There are no mandatory interfaces defined.

*Syntax* void EthTSyn\_MainFunction ( void )

*Description* Main function for cyclic call / resp. Sync, Follow\_Up and Pdelay\_Req transmissions

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-56-5"></span>**[SWS\_EthTSyn\_00045]** dThe frequency of invocations of EthTSyn\_MainFunction() is determined by the configuration parameter EthTSynMainFunctionPeriod (ECUC\_Eth

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Csm\_MacGenerate Csm.h Uses the given data to perform a MAC generation

Csm\_MacVerify Csm.h Verifies the given MAC by comparing if the MAC is

5

57 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Csm\_SignatureGenerate Csm.h Uses the given data to perform the signature

Polynomial 0x2F on Crc\_Length

generated with the given data.

location pointed by the result pointer.

to by the MAC pointer.

and stores the MAC in the memory location pointed

calculation and stores the signature in the memory

<span id="page-56-4"></span>**[SWS\_EthTSyn\_00044]** d

*Service ID [hex]* 0x09

c*[\(RS\\_TS\\_20048\)](#page-16-0)*

Ethernet

been configured then this callout shall be called.

message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by network

according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will be

Important Note: EthIf\_GetCurrentTime may be

message object. It must be called within the Tx

message object. It must be called within the Rx

to an Ethernet frame that requires special treatment within the Switch. It has to be called between EthIf\_ ProvideTxBuffer() and EthIf\_Transmit() of the related

message object, addressed by CtrlIdx and BufIdx.

security events with context data to the IdsM.

the Rx Time Tuple to the StbM.

a Time Master to the StbM. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

specific details to the StbM. **Tags:** atp.Status=draft

called within an exclusive area.

Confirmation() function.

Indication() function.

Ethernet controller.

frame.

buffer

IdsM.h This API is the application interface to report

is generated with the given data.

design.

filled with 0.

4

Csm\_SignatureVerify Csm.h Verifies the given MAC by comparing if the signature

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

EthIf\_EnableEgressTimeStamp EthIf.h Activates egress time stamping on a dedicated

EthIf\_GetCurrentTime EthIf.h Returns a time value out of the HW registers

EthIf\_GetEgressTimeStamp EthIf.h Reads back the egress time stamp on a dedicated

EthIf\_GetIngressTimeStamp EthIf.h Reads back the ingress time stamp on a dedicated

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_SetSwitchMgmtInfo EthIf.h Provides additional management information along

EthIf\_SwitchEnableTimeStamping EthIf.h Activates egress time stamping on a dedicated

IdsM\_SetSecurityEventWithContext

StbM\_EthSetPdelayResponderData

StbM\_EthSetPdelayInitiatorData (draft) StbM\_EthTSyn.h –

Data

(draft)

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward

StbM\_EthSetMasterTimingData (draft) StbM\_EthTSyn.h Provides Ethernet Timesyn module specific data for

StbM\_EthTSyn.h –

StbM\_EthSetSlaveTimingData (draft) StbM\_EthTSyn.h Allows the EthTSyn Module to forward Ethernet

5

58 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

Ethernet

Global Time Base) in standard format.

return of the function call).

Offset Time and User Data.

current freshness value. **Tags:** atp.Status=draft

array, in big endian format. **Tags:** atp.Status=draft

been initiated for transmission.

**Tags:** atp.Status=draft

StbM.h This interface is used by the StbM to obtain the

the secured PDU. **Tags:** atp.Status=draft

Time Base.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

Significant Bits in the first byte, of the Freshness

current freshness value. The interface function provides also the truncated freshness transmitted in

the Secured Time Synchronization Message has

4

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

StbM\_GetRxFreshness (draft) StbM.h This interface is used by the StbM to query the

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

StbM\_GetTxFreshness (draft) StbM.h This API returns the freshness value from the Most

StbM\_SPduTxConfirmation (draft) StbM.h This interface is used by the StbM to indicate that

59 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

*API Function Header File Description*

StbM\_GetTxFreshnessTruncData

c*[\(RS\\_TS\\_20048,](#page-16-0) [RS\\_TS\\_20059\)](#page-17-6)*

(draft)

Ethernet

Note: Please consider, that all sequence diagrams are use case specific (Ethernet

EthTSyn EthIf Eth

EthIf\_EnableEgressTimeStamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

**Figure 9.1: EnableEgressTimeStamp**

60 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Eth\_EnableEgressTimestamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

[EthTSynHardwareTimestampSupport == TRUE]:

<span id="page-59-0"></span>**9 Sequence diagrams**

<span id="page-59-1"></span>**9.1 EthIf\_EnableEgressTimeStamp**

controller w/o Switch).

Ethernet

ref

Tx Confirmation ISR()

Sync Message ()

EthTSyn\_MainFunction()

StbM\_EthSetMasterTimingData (timeBaseId, &measurementData)

measurementData = {sequenceId, sourcePortId, syncEgressTimestamp, preciseOriginTimestamp}

EthTSyn\_MainFunction::EthTSyn\_MainFunction()

«module» EthTSyn (Time Master): EthTSyn

<span id="page-60-0"></span>**9.2 Time Synchronization Sequence**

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

sourcePortId, syncIngressTimestamp, preciseOriginTimestamp, correctionField, pDelay, 0, 0}

<span id="page-60-1"></span>**Figure 9.2: : Time Synchronization Sequence**

61 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

measurementData= {sequenceId,

Followup Message (preciseOriginTimeStamp)

Rx ISR()

[Time Validation enabled]

EthTSyn\_TxConfirmation()

Ethernet

AUTOSAR CP R22-11

«module» StbM (Time Master): StbM

StbM\_GetCurrentTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

(INTERNAL) EthTSyn Egress Time Stamping

62 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-61-0"></span>Ethernet

ref

Tx Confirmation ISR()

EthTSyn\_MainFunction()

pDelayResponseFollowup Message (responseOriginTimestamp)

EthTSyn\_MainFunction()

StbM\_EthSetPdelayResponderData (timeBaseId, measurementData)

t2, t3, Tvlt\_refPDResponder, T\_refPDResponder}

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId,

ref

EthTSyn\_MainFunction()

&T\_refPDResponder, &Tvlt\_refPDResponder, userData)

Rx ISR()

(INTERNAL) EthTSyn Egress Time Stamping

pDelayResponse Message (requestReceiptTimestamp)

StbM\_BusGetCurrentTime(timeBaseId,

(INTERNAL) EthTSyn Ingress Time Stamping

«module» EthTSyn (Time Master): EthTSyn

**9.3 Pdelay Measurement Sequence**

StbM\_GetCurrentTime (Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_TimeTupleType\*\*, StbM\_UserDataType\*\*)

pDelayRequest Message ()

«module» StbM (Time Slave): StbM

opt

ref

ref

[Time Validation enabled]

(INTERNAL) EthTSyn Egress Time Stamping

(INTERNAL) EthTSyn Ingress Time Stamping

opt

(INTERNAL) EthTSyn Ingress Time Stamping

ref

[Time Validation enabled]

StbM\_EthSetPdelayInitiatorData (timeBaseId, measurementData)

«module» EthTSyn (Time Slave): EthTSyn

opt

Rx ISR()

Tx Confirmation ISR()

EthTSyn\_MainFunction()

opt

Rx ISR()

EthTSyn\_MainFunction()

**Figure 9.3: : Pdelay Sequence** 63 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[Time Validation enabled]

responseOriginTimestamp = t3

EthTSyn\_TxConfirmation()

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId, t1, t4, requestReceiptTimestamp, responseOriginTimestamp,

<span id="page-62-0"></span>Tvlt\_refPDInitiator, T\_refPDInitiator}

[Time Validation enabled]

requestReceiptTimestamp = t2

Ethernet

AUTOSAR CP R22-11

«module» StbM (Time Master): StbM

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType,

Std\_ReturnType)

«module» EthIf

> -

 -

#

 " -

 -

t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = T2vlt

 -- 

\$ % \$& -

<span id="page-63-1"></span>t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = \*localTimePtr

% -

!

Follow\_Up.preciseOriginTimestamp = T0 + (T4vlt - T0vlt)

-

)\*  -

Follow\_Up. preciseOriginTimestamp = T0 + (T4vlt - T0vlt) - (T3vlt - T2vlt)

!  

)\*  -

-

+

 " -

 

% !
-

-

 ( - 

' ( 

-

t1 = T2vlt

-- -

T4vlt = \*localTimePtr

t1 = \*localTimePtr

**Figure 9.4: EthTSynEgressTimestamping**

64 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

-- -

- -

\$ % \$& -

Follow\_Up.preciseOriginTimestamp=T0+(T2vlt-T0vlt)

EthIf\_GetCurrentTime(Std\_ReturnType, uint8, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

+

% -

!

 
-- 

-- -

-- -

% ! -

 -- -

> -

 ( - 

<span id="page-63-0"></span>**9.4 EthTSyn Egress Timestamping**

«module» EthTSyn

> EthTSyn\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

EthIf\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

T2vlt=\*timeStampEgress

T3vlt = \*timeStampPtr

T4vlt=\*localTimePtr

«module» StbM

opt Message Type

alt Message Type [Type == Sync]

alt Time Source of StbM

[Time Source of StbM == ETH freerunning] [Time Source of StbM != ETH freerunning ]

StbM\_GetCurrentVirtualLocalTime (Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

[Type == Pdelay\_Req]

[Type == Pdelay\_Resp]

alt Message Type [Type == Sync]

[Type == Pdelay\_Req]

[Type == Pdelay\_Resp]

[Type == (Sync || Pdelay\_Req || Pdelay\_Resp)] alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

[EthTSynHardwareTimestampSupport == FALSE]

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

Ethernet

AUTOSAR CP R22-11

«module» Eth

Eth\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

> -

 -- 

' ( 

«module» Eth

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const

uint8\*, const Eth\_DataType\*, uint16)

<span id="page-64-0"></span>**9.5 EthTSyn Ingress Timestamping**

alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

[Sync || Pdelay\_Req || Pdelay\_Resp]

[EthTSynHardwareTimestampSupport == FALSE]

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

[Time Source of StbM != ETH free running counter]

StbM\_GetCurrentVirtualLocalTime

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

alt Time Source of StbM

(Std\_ReturnType,

alt Message Type [Type == Sync]

[Type == Pdelay\_Req] [Type == Pdelay\_Resp]

[EthTSynHardwareTimestampSupport == FALSE]

-

 

-

**Figure 9.5: EthTSyn Ingress Timestamping. Continued on the next page**

65 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

T2vlt = \*localTimePtr

Tsrd = T3vlt-T1vlt

EthIf\_GetCurrentTime(Std\_ReturnType, uint8, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

> convert \*timeStampPtr to T3vlt; convert ingressTimestamp to T1vlt;

T1vlt = T2vlt = ingressTimestamp; Tsrd = 0

 

\* "+-,

+-

convert ingressTimestamp to T1vlt; T2vlt = T1vlt; Tsrd = 0

 +- &' -

) ! "# ! "# %

[Time Source of StbM == ETH free running counter]

[Pdelay\_Resp\_Follow\_Up]

<span id="page-64-1"></span>[Follow\_Up]

«module» EthTSyn

«module» EthIf

EthIf\_GetIngressTimeStamp(Std\_ReturnType, uint8, const Eth\_DataType\*,

  -

ingressTimestamp=\*timeStampPtr

Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

EthTSyn\_RxIndication(uint8, Eth\_FrameType, boolean,

const uint8\*, const uint8\*, uint16)

ingressTimestamp = \*localTimePtr

 - \$% &' -

Eth\_TimeStampType\*\*)

 -

Eth\_GetIngressTimeStamp(Std\_ReturnType, uint8, const Eth\_DataType\*, Eth\_TimeStampQualType\*\*,

! "# %

 !  "#   

(\$)

 -- (.+#

 

  -

 

 

«module» StbM

alt Message Type

Ethernet

«module» Eth

«module» EthIf

«module» StbM

alt Message Type [Type == Sync]

[Sync || Pdelay\_Req || Pdelay\_Resp]

-

 

 -

  -

 --

 


 -

 

StbM\_UserDataType\*, const StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\*)

-

Pdelay = ((t4 - t1) - (t3 - t2))/2

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const

<span id="page-65-0"></span>**Figure 9.6: EthTSyn Ingress Timestamping**

66 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

! 

T2vlt, \*measureDataPtr = Pdelay

\*timeTuplePtr->globalTime = preciseOriginTimestamp + correctionField + Tsrd + Pdelay; \*timeTuplePtr->localTime =

-

 

t4 = ingressTimestamp

  -

 -

 - t2 = Pdelay\_Resp.RequestReceiptTimestamp = ingressTimestamp


 -


   -

 

-

alt Message Type

[Type == Pdelay\_Req]

[Type == Pdelay\_Resp]

[Pdelay\_Resp\_Follow\_Up]

 -

[Follow\_Up]

«module» EthTSyn

Ethernet

<span id="page-66-0"></span>**9.6 Time measurement with Switches**

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

alt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

«module» StbM

> -

opt isGlobalTimeMaster

[EthIfSwitchManagementSupport == ON]

<span id="page-66-1"></span>**9.6.1 Time Aware Bridge with GTM as Management CPU - Tx**

ref StbM\_GetCurrentTime <Master ETH Sync/Follow\_Up/Pdelay>

EthTSyn\_MainFunction()

[Type == Sync]:

[Type == Follow\_Up]:

[Type == Sync]:

**Figure 9.7: Time Aware Bridge with GTM as Management CPU Sync\_Up Follow\_Up Tx**

67 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Get Port ingress timestamp T2; Get Port egress timestamp T3

usedTxMgmtObject timestamps ready to use

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]:

&& (usedRxMgmtObjectPtr->Ownership ==

usedTxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

[(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

EthTSyn\_TxConfirmation(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, Result: Std\_ReturnType)

[== E\_OK]:usedTxMgmtObjectPtr = \*MgmtObjectPtr;

EthIf\_GetTxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

EthIf\_Transmit(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, FrameType: Eth\_FrameType, TxConfirmation: boolean, LenByte: uint16, PhysAddrPtr: const uint8\*)

preciseOriginTimestamp; correctionField = T3-T2;

EthIf\_SetSwitchMgmtInfo(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfoPtr: EthSwt\_MgmtInfoType\*): Std\_ReturnType

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

[Type == Sync || Follow\_Up]:

EthIf\_SwitchEnableTimeStamping(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfo: EthSwt\_MgmtInfoType\*\*): Std\_ReturnType

«module» EthTSyn

Ethernet

AUTOSAR CP R22-11

«module» EthIf

68 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-67-0"></span>Ethernet

«module» EthIf

**9.6.2 Time Aware Bridge without GTM as Management CPU - Tx**

EthIf\_ProvideTxBuffer(BufReq\_ReturnType, uint8, Eth\_FrameType, uint8, Eth\_BufIdxType\*\*, uint8\*\*\*, uint16\*\*)

[EthIfSwitchManagementSupport == ON] -

EthIf\_SetSwitchMgmtInfo(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfoPtr: EthSwt\_MgmtInfoType\*): Std\_ReturnType

«module» EthTSyn

opt EthIf Tx Switch management info activation

Type == Sync || Follow\_Up

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

correctionField += (T7-T4); [Type == Follow\_Up]:

[Type == Sync]:

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

(usedRxMgmtObjectPtr->Ownership ==

usedTxMgmtObject timestamps ready to use

[== E\_OK]: sedTxMgmtObjectPtr = \*MgmtObjectPtr;

EthTSyn\_MainFunction()

Get Port egress timestamp T7 [Type == Sync]:

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]:

usedTxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

**Figure 9.8: EthTSyn\_SwitchWithoutGTM\_Sync\_Follow\_Up\_Tx** 69 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx) &&

EthIf\_GetTxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

EthIf\_Transmit(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, FrameType: Eth\_FrameType, TxConfirmation: boolean, LenByte: uint16, PhysAddrPtr: const uint8\*)

EthTSyn\_TxConfirmation(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, Result: Std\_ReturnType)

EthIf\_SwitchEnableTimeStamping(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfo: EthSwt\_MgmtInfoType\*\*): Std\_ReturnType

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON] Ethernet

AUTOSAR CP R22-11

 

<span id="page-69-0"></span>**9.6.3 Time Aware Bridge without GTM as Management CPU - Rx**

«module» EthTSyn

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

[Type == Sync]:

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

> Get Port ingress timestamp T4; Get Port egress timestamp T5;

StbM\_UserDataType\*, const StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\*)

usedRxMgmtObject timestamps ready to use

ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]

&& (usedRxMgmtObjectPtr->Ownership ==

[== E\_OK]: usedRxMgmtObjectPtr = \*MgmtObjectPtr

EthIf\_GetRxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, DataPtr: Eth\_DataType\*, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

EthTSyn\_RxIndication(CtrlIdx: uint8, FrameType: Eth\_FrameType, IsBroadcast: boolean, PhysAddrPtr: const uint8\*, DataPtr: const uint8\*, LenByte: uint16)

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const

usedRxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

[(\*MgmtInfoPtr->SwitchIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

[Type == Sync]:

**Figure 9.9: EthTSyn\_SwitchWithoutGTM\_Sync\_Follow\_Up\_Rx**

70 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

EthTSyn\_MainFunction()

«module» StbM

> -

Ethernet

AUTOSAR CP R22-11

«module» EthIf

«module» StbM (Time Master): StbM

ref

Add AR SubTLV : TimeAuthenticated to Followup\_Message()

EthTSyn\_MainFunction()

StbM\_SPduTxConfirmation()

Generate ICV for Followup\_Message()

EthTSyn\_Icv\_GenerationIndication()

StbM\_GetTxFreshneddTruncData()

Construct the Followup\_Message()

EthTSyn\_MainFunction()

Tx Confirmation()

StbM\_GetCurrentTime()

EthTSyn\_MainFunction()

<span id="page-70-0"></span>**9.7 Secure Time Synchronization Sequence**

«module» StbM (Time Slave): StbM

«module» EthTSyn (Time Slave): EthTSyn

Rx ISR()

«module» EthTSyn (Time Master): EthTSyn

SyncMessage()

<<SWC / CDD>> FVM

ref

ref

«module» :Csm

(INTERNAL) EthTSyn Ingress Time Stamping

(INTERNAL) EthTSyn Ingress Time Stamping

EthTSyn\_IcvVerificationIndication()

Verify ICV in Followup\_Message()

StbM\_BusSetGlobalTime()

StbM\_GetRxFreshness()

Followup\_Message (preciseOriginTimeStamp,SubTLV: Time Authenticated)

Rx ISR()

**Figure 9.10: Secure Time Synchronization Sequence**

71 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

<<SWC / CDD>> FVM

AUTOSAR CP R22-11

(INTERNAL) EthTSyn Ingress Time Stamping

«module» :Csm

<span id="page-71-0"></span>**10 Configuration specification**

<span id="page-71-1"></span>**10.1 How to read this chapter**

chapters [chapter](#page-20-0) [7](#page-20-0) and [chapter](#page-47-0) [8.](#page-47-0)

**SWS Item [ECUC\_EthTSyn\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Module Name** EthTSyn

**Post-Build Variant Support** true

EthTSyn.

*[TS\\_20054\)](#page-17-9)*

<span id="page-71-3"></span>**10.2.1 EthTSyn**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-71-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-71-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-9-5).

<span id="page-71-4"></span>**[SWS\_EthTSyn\_00051]** dThe EthTSyn module shall support the configuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20052,](#page-17-7) [RS\\_TS\\_20053,](#page-17-8) [RS\\_-](#page-17-9)*

The following sections summarize all configuration parameters of the Global Time Synchronization over Ethernet. The detailed meaning of the parameters is described in

The module supports different post-build variants (previously known as post-build se-

**Description** Configuration of the Synchronized Time-base Manager (StbM) module with

<span id="page-71-5"></span>respect to global time handling on Ethernet.

72 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

intend to leave chapter [10.1](#page-71-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-109-1) specifies published information of the module EthTSyn.

<span id="page-71-2"></span>**10.2 Containers and configuration parameters**

lectable configuration sets), but not post-build loadable configuration.

Ethernet

Ethernet-specific Synchronized Time-base Manager

domains and sub-domains.

Destination Physical Hardware Address (MAC-Address) of EthTSyn-gPTP Frames. Input format has to match xx:xx:xx:xx:xx:xx, where x stands for a hex value between 0

**Pre-compile time** X All Variants

<span id="page-72-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

5

73 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

domain exists.

Ethernet. The EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of

If the EthTSyn exists it is assumed that at least one global time

**Included Containers**

**Container Name Multiplicity Scope / Dependency**

EthSyn is shown in the Figure [Figure](#page-13-0) [5.1](#page-13-0)

**SWS Item [ECUC\_EthTSyn\_00003]**

**SWS Item [ECUC\_EthTSyn\_00058] Parameter Name** EthTSynDestPhyAddr **Parent Container** [EthTSynGeneral](#page-72-2)

**Type** EcucStringParamDef **Default value** 01:80:C2:00:00:0E

**Container Name** EthTSynGeneral **Parent Container** [EthTSyn](#page-71-5)

<span id="page-72-0"></span>**10.2.2 EthTSynGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00002] Parameter Name** EthTSynDevErrorDetect **Parent Container** [EthTSynGeneral](#page-72-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

[EthTSynGeneral](#page-72-2) 1 This container holds the general parameters of the

[EthTSynGlobalTimeDomain](#page-78-2) 1..\* This represents the existence of a global time domain on

**Description** This container holds the general parameters of the Ethernet-specific Synchronized

<span id="page-72-2"></span>Time-base Manager

**Description** Destination Physical Address (MAC-Address).

and F.

Ethernet

<span id="page-73-0"></span>4

**Link time** –

**Post-build time** –

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

**Description** This parameter is specifying the default value used for the residence time of the Ethernet Switch [Ingress to Uplink].

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

74 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Parameter Name** EthTSynGlobalTimeRxToUplinkSwitchResidenceTime

Unit: seconds

**Parameter Name** EthTSynGlobalTimeUplinkToTxSwitchResidenceTime

false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This value is used by the EthTSyn if the calculation of the residence time failed.

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. 4[ **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**SWS Item [ECUC\_EthTSyn\_00061]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00089]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00060]**

**Parameter Name** EthTSynEnableSecurityEventReporting

**Value Configuration Class**

Ethernet

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This value is used by the EthTSyn if the calculation of the residence time failed.

<span id="page-74-0"></span>True: Timestamp is retrieved from the Ethernet hardware False: Timestamp is retrieved

**Description** This parameter is specifying the default value used for the residence time of the Ethernet Switch [Uplink to Egress].

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Schedule period of the main function EthTSyn\_MainFunction.

Unit: seconds.

**Description** Activate/Deactivate the hardware time stamping functionality of the Ethernet hardware.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

75 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Unit: seconds

**Multiplicity** 0..1

**Range** [0 .. 4[ **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00018]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00012] Parameter Name** EthTSynMainFunctionPeriod

**Parameter Name** EthTSynHardwareTimestampSupport

from the StbM

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucFloatParamDef

Ethernet

**SWS Item [ECUC\_EthTSyn\_00075]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00029] Parameter Name** EthTSynMessageCompliance

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00059]**

**Parameter Name** EthTSynSwitchMgmtRxMessageBufferCount

**Parent Container** [EthTSynGeneral](#page-72-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-72-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 254 **Default value** 10 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** EthTSynMasterSlaveConflictDetection

**Description** Enables master / slave conflict detection and notification.

<span id="page-75-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-75-1"></span>• false: IEEE 802.1AS message format with AUTOSAR extension will be used.

**Link time** –

**Post-build time** –

**Description** • true: IEEE 802.1AS compliant message format will be used.

**Link time** –

**Post-build time** –

**Description** This parameter is used to determine the amount of Rx message buffers available in the EthTSyn when EthTSyn is used in a Bridge configuration.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

76 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

**SWS Item [ECUC\_EthTSyn\_00081] Parameter Name** EthTSynTimeValidationSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00015] Parameter Name** EthTSynVersionInfoApi **Parent Container** [EthTSynGeneral](#page-72-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00062] Parameter Name** EthTSynEthIfFrameType **Parent Container** [EthTSynGeneral](#page-72-2)

received.

**Container Name Multiplicity Scope / Dependency**

**Type** Reference to EthIfFrameOwnerConfig

**Description** Switches support for time validation on or off.

<span id="page-76-0"></span>• true: time validation is enabled. • false: time validation is disabled.

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (EthTSyn\_GetVersionInfo). True:

**Link time** –

**Post-build time** –

**Description** The chosen frame owner determines which frames (in respect to ethertype) are

**Link time** –

**Post-build time** –

[EthTSynSecurityEventRefs](#page-77-1) 0..1 Container for the references to IdsMEvent elements representing

77 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

the security events that the EthTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if EthTSynEnableSecurityEventReportings set to "true"). The standardized security events in this container can be

extended by vendor-specific security events.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

version information API activated False: version information API deactivated.

**Parent Container** [EthTSynGeneral](#page-72-2)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

Ethernet

<span id="page-77-0"></span>**10.2.3 EthTSynSecurityEventRefs**

**Parent Container** [EthTSynGeneral](#page-72-2)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00091]**

**Parent Container** [EthTSynSecurityEventRefs](#page-77-1)

**Parameter Name** ETHTSYN\_SEV\_ICV\_GENERATION\_FAILED

domain ID

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthTSyn\_00090] Container Name** EthTSynSecurityEventRefs

**SWS Item [ECUC\_EthTSyn\_00093]**

**Parent Container** [EthTSynSecurityEventRefs](#page-77-1)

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

78 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

security events. **Tags:** atp.Status=draft

**Parameter Name** ETHTSYN\_SEV\_FRESHNESS\_NOT\_AVAILABLE

**Tags:** atp.Status=draft

<span id="page-77-1"></span>that the EthTSyn module shall report to the IdsM in case the coresponding security related event occurs (and if EthTSynEnableSecurityEventReportings set to "true"). The standardized security events in this container can be extended by vendor-specific

Ethernet

4

**Description** ICV verification for Follow\_Up message failed. Context data provides the respective

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the existence of a global time domain on Ethernet. The EthTSyn

**Description** This optional parameter, if present, indicates the priority of outgoing EthTSyn

5

79 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

form a hierarchy of domains and sub-domains.

<span id="page-78-2"></span>module can administrate several global time domains at the same time that in itself

If the EthTSyn exists it is assumed that at least one global time domain exists.

<span id="page-78-1"></span>messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are sent without a priority and VLAN field.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-78-0"></span>**10.2.4 EthTSynGlobalTimeDomain**

**Parent Container** [EthTSyn](#page-71-5)

**Multiplicity** 0..1

**Range** 0 .. 7 **Default value** –

**SWS Item [ECUC\_EthTSyn\_00004] Container Name** EthTSynGlobalTimeDomain

**SWS Item [ECUC\_EthTSyn\_00034] Parameter Name** EthTSynFramePrio

**Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_EthTSyn\_00092]**

**Parent Container** [EthTSynSecurityEventRefs](#page-77-1)

**Parameter Name** ETHTSYN\_SEV\_ICV\_VERIFICATION\_FAILED

domain ID.

**Type** Symbolic name reference to IdsMEvent

**Tags:** atp.Status=draft

Ethernet

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a TX debounce time for Sync, Follow\_Up, and p

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the configuration of a RX debounce time for Sync and Follow\_Up. Unit:

<span id="page-79-1"></span>5

80 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-79-0"></span>Delay messages compared to a message before with the same PDU. Unit: seconds

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_EthTSyn\_00094]**

**Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

**Type** EcucFloatParamDef

**Parameter Name** EthTSynGlobalTimeRxDebounceTime

seconds

**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthTSyn\_00005] Parameter Name** EthTSynGlobalTimeDomainId **Parent Container** [EthTSynGlobalTimeDomain](#page-78-2) **Description** The global time domain ID.

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00048]**

**Type** EcucFloatParamDef

**Parameter Name** EthTSynGlobalTimeDebounceTime **Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

Ethernet

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This represents the reference to the Ethernet interface taken to fetch the global time

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[EthTSynPortConfig](#page-84-2) 0..\* Configuration of the EthTSyn-Ports within the TimeDomain. [EthTSynPortRole](#page-86-1) 0..1 Specifying the Role of the EthTSyn-Port (Master or Slave).

81 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Description** Mandatory reference to the required synchronized time-base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0..1 The DataIDList for Follow\_Up message ensures the

message authentication process.

identification of data elements due to CRC calculation and

**Range** [0 .. 4] **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

[DList](#page-81-1)

[EthTSynGlobalTimeFollowUpDataI](#page-81-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00013]**

**Parameter Name** EthTSynSynchronizedTimeBaseRef **Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00065] Parameter Name** EthTSynGlobalTimeEthIfRef **Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

<span id="page-80-0"></span>information.

**Type** Symbolic name reference to EthIfController

**Multiplicity Configuration Class**

**Value Configuration Class**

Ethernet

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthTSynSynchronizedTimeBaseRef: EcucReferenceDef

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeRxDebounceTime: EcucFloatParamDef

> EthTSynGlobalTimeEthIfRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

EthTSynFramePrio: EcucIntegerParamDef

**Figure 10.1: EthTSynGlobalTimeDomain**

<span id="page-81-1"></span>5

82 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-81-0"></span>**10.2.5 EthTSynGlobalTimeFollowUpDataIDList**

**Container Name** EthTSynGlobalTimeFollowUpDataIDList

**SWS Item [ECUC\_EthTSyn\_00030]**

**Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

+reference

+subContainer

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = 4 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 Ethernet

AUTOSAR CP R22-11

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

+parameter

+destination

+choice

+choice

+parameter

+destination

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 31

4 **Description** The DataIDList for Follow\_Up message ensures the identification of data elements due to CRC calculation and message authentication process.

**Link time** –

**Post-build time** –

**Container Name Multiplicity Scope / Dependency**

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

EthTSyn: EcucModuleDef

EthTSynGlobalTimeFollowUpDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

**Pre-compile time** X All Variants

16 Element of the DataIDList for Follow\_Up message ensures the

message authentication process.

identification of data elements due to CRC calculation and

EthTSynGlobalTimeFollowUpDataIDListIndex: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.2: EthTSyn\_GlobalTimeFollowUpDataIDList**

83 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

[EthTSynGlobalTimeFollowUpDataI](#page-83-1)

**Configuration Parameters**

**Included Containers**

[DListElement](#page-83-1)

Ethernet

<span id="page-83-0"></span>**10.2.6 EthTSynGlobalTimeFollowUpDataIDListElement**

**Container Name** EthTSynGlobalTimeFollowUpDataIDListElement

**Parameter Name** EthTSynGlobalTimeFollowUpDataIDListIndex **Parent Container** [EthTSynGlobalTimeFollowUpDataIDListElement](#page-83-1)

**Description** Element of the DataIDList for Follow\_Up message ensures the identification of data

**Description** Index of the DataIDList for Follow\_Up message ensures the identification of data

**Link time** –

**Post-build time** –

**Description** Value of the DataIDList for Follow\_Up message ensures the identification of data

**Link time** –

**Post-build time** –

84 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

elements due to CRC calculation and message authentication process.

elements due to CRC calculation and message authentication process.

elements due to CRC calculation and message authentication process.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [EthTSynGlobalTimeFollowUpDataIDList](#page-81-1)

**SWS Item [ECUC\_EthTSyn\_00031]**

**SWS Item [ECUC\_EthTSyn\_00032]**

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

**SWS Item [ECUC\_EthTSyn\_00033]**

**Type** EcucIntegerParamDef

**Parameter Name** EthTSynGlobalTimeFollowUpDataIDListValue **Parent Container** [EthTSynGlobalTimeFollowUpDataIDListElement](#page-83-1) <span id="page-83-1"></span>Ethernet

<span id="page-84-0"></span>**10.2.7 EthTSynPortConfig**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00066]**

**Parent Container** [EthTSynPortConfig](#page-84-2)

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00063] Container Name** EthTSynPortConfig

**Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

**SWS Item [ECUC\_EthTSyn\_00082] Parameter Name** EthTSynEnableTimeValidation

**Parent Container** [EthTSynPortConfig](#page-84-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00078] Parameter Name** EthTSynGlobalTimeMinMsgGap

> ignored. Unit: seconds

**Parameter Name** EthTSynSwitchManagementEthSwitchPortRef

**Tags:** atp.Status=draft

**Parent Container** [EthTSynPortConfig](#page-84-2)

**Type** EcucFloatParamDef

**Description** Configuration of the EthTSyn-Ports within the TimeDomain.

<span id="page-84-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

received Timesync messages compared to a message before with the same PDU. If PDUs are received more often in between than this parameter allows, they shall be

**Link time** –

<span id="page-84-1"></span>**Post-build time** –

**Description** Enables/disables time recording for time validation for a specific Time Domain.

**Link time** –

**Post-build time** –

**Description** This parameter represents the configuration of a minimum message gap time for

**Link time** –

**Post-build time** –

5

85 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** In an AVB-Bridge config, this reference is used to assign the EthTSyn-Port to an

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[EthTSynPdelayConfig](#page-87-1) 1 Configuration of cyclic propagation delay measurement.

86 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet Switch-Port.

**Type** Symbolic name reference to EthSwtPort

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

Ethernet

EthTSynGlobalTimePdelayRespEnable: EcucBooleanParamDef

EthSwtPort: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimePropagationDelay: EcucFloatParamDef

EthTSynGlobalTimeTxPdelayReqPeriod: EcucFloatParamDef

EthTSynPdelayRespAndRespFollowUpTimeout: EcucFloatParamDef

> EthTSynPdelayLatencyThreshold: EcucFloatParamDef

defaultValue = true

min = 0 max = 4 defaultValue = 0

min = 0 max = 4 defaultValue = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

min = 0 max = 4

min = 0 max = INF defaultValue = 0.00001 lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EthTSynSwitchManagementEthSwitchPortRef: EcucReferenceDef

> EthTSynGlobalTimeMinMsgGap: EcucFloatParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+reference

+subContainer

+parameter

**SWS Item [ECUC\_EthTSyn\_00067]**

**Parent Container** [EthTSynGlobalTimeDomain](#page-78-2)

**Description** Specifying the Role of the EthTSyn-Port (Master or Slave).

**Choice Container Name** EthTSynPortRole

<span id="page-86-0"></span>**10.2.8 EthTSynPortRole**

**Post-Build Variant Multiplicity** true

EthTSynPdelayConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynEnableTimeValidation: EcucBooleanParamDef defaultValue = false

**Figure 10.3: EthTSyn\_PortConfig**

<span id="page-86-1"></span>5

87 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

required to have exactly one global time master, but may have multiple ports acting as time (sub-) master (see Time Gateway) to relay global time from the global time master to the time slaves. The global time master may or may not exist on the configured ECU. The exact role of the port is derived implicitly.

required to have at least one time slave. The configured ECU

lowerMultiplicity = 0 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthTSynGlobalTimeEthIfRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

requiresSymbolicNameValue = true

EthIfCtrlIdx: EcucIntegerParamDef

+parameter

symbolicNameValue = true

min = 0 max = 255

may or may not represent a time slave.

+subContainer

+reference

4

**Link time** –

**Post-build time** –

[EthTSynGlobalTimeMaster](#page-90-2) 0..1 Configuration of a (global) time master. Each time domain is

[EthTSynGlobalTimeSlave](#page-99-1) 0..1 Configuration of a time slave. Each global time domain is

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4: EthTSyn\_GlobalTimePdu**

+choice

**Description** Configuration of cyclic propagation delay measurement.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Link time** –

<span id="page-87-1"></span>5

88 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Container Name Multiplicity Scope / Dependency**

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+subContainer

**Multiplicity Configuration Class**

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-87-0"></span>**10.2.9 EthTSynPdelayConfig**

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_EthTSyn\_00068] Container Name** EthTSynPdelayConfig **Parent Container** [EthTSynPortConfig](#page-84-2)

+choice

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Choices**

**Pre-compile time** X All Variants

Ethernet

<span id="page-88-0"></span>4

**Description** This parameter allows disabling Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages are expected.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** If cyclic propagation delay measurement is enabled, this parameter represents the

measured propagation delay by a fixed value.

**Link time** –

**Post-build time** –

**Description** This represents configuration of the TX period for Pdelay\_Req messages.

**Pre-compile time** X All Variants

A value of 0 disables the cyclic Pdelay measurement.

5

89 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

default value of the propagation delay until the first actually measured propagation

If cyclic propagation delay measurement is disabled, this parameter replaces a

TRUE: Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up

**Post-build time** –

transmission is disabled.

transmission is enabled.

**Configuration Parameters**

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_EthTSyn\_00071]**

**Parent Container** [EthTSynPdelayConfig](#page-87-1)

**Type** EcucFloatParamDef

**Parameter Name** EthTSynGlobalTimeTxPdelayReqPeriod

Unit: seconds

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00069]**

**Parent Container** [EthTSynPdelayConfig](#page-87-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00070]**

**Parent Container** [EthTSynPdelayConfig](#page-87-1)

**Type** EcucFloatParamDef

**Parameter Name** EthTSynGlobalTimePropagationDelay

delay is available.

Unit: seconds

**Parameter Name** EthTSynGlobalTimePdelayRespEnable

Ethernet

4

**Description** Threshold for calculated Pdelay. If a measured Pdelay exceeds EthTSynPdelayLatency

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

Threshold, this value is discarded.

**Link time** –

**Post-build time** –

**Description** Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a Pdelay\_Req has

A value of 0 deactivates this timeout observation.

been transmitted resp. a Pdelay\_Resp has been received.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

90 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Unit: seconds

**Parameter Name** EthTSynPdelayRespAndRespFollowUpTimeout

Unit: seconds

**Pre-compile time** X All Variants

**Range** [0 .. 4] **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 1E-5 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00074]**

**Parent Container** [EthTSynPdelayConfig](#page-87-1)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_EthTSyn\_00076] Parameter Name** EthTSynPdelayLatencyThreshold

**Parent Container** [EthTSynPdelayConfig](#page-87-1)

**Type** EcucFloatParamDef

**Value Configuration Class**

Ethernet

<span id="page-90-0"></span>**10.2.10 EthTSynGlobalTimeMaster**

**Parent Container** [EthTSynPortRole](#page-86-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_EthTSyn\_00039]**

**Type** EcucEnumerationParamDef

**Parameter Name** EthTSynGlobalTimeTxCrcSecured **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00008] Container Name** EthTSynGlobalTimeMaster

**SWS Item [ECUC\_EthTSyn\_00047] Parameter Name** EthTSynCyclicMsgResumeTime **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucFloatParamDef

**Description** Configuration of a (global) time master. Each time domain is required to have exactly

**Link time** –

**Post-build time** –

**Description** Defines the time where the 1st regular cycle time based message transmission takes

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether or not CRC is supported.

**Link time** –

**Post-build time** –

91 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-90-1"></span>place, after an immediate transmission before. Unit: seconds

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

CRC\_NOT\_SUPPORTED This represents a configuration where CRC is not supported.

CRC\_SUPPORTED This represents a configuration where CRC is supported.

**Pre-compile time** X All Variants

port is derived implicitly.

<span id="page-90-2"></span>one global time master, but may have multiple ports acting as time (sub-) master (see Time Gateway) to relay global time from the global time master to the time slaves. The global time master may or may not exist on the configured ECU. The exact role of the

Ethernet

**SWS Item [ECUC\_EthTSyn\_00010] Parameter Name** EthTSynGlobalTimeTxPeriod **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF[ **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00046] Parameter Name** EthTSynImmediateTimeSync **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00095] Parameter Name** EthTSynTLVFollowUpICVSubTLV **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucBooleanParamDef

**Description** This represents configuration of the TX period. Unit: seconds

<span id="page-91-0"></span>TSyn\_MainFunction().

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enables/Disables the cyclic polling of StbM\_GetTimeBaseUpdateCounter() within Eth

**Link time** –

**Post-build time** –

**Description** This represents the configuration of whether an AUTOSAR Follow\_Up TLV ICV

**Link time** –

**Post-build time** –

92 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Tags:** atp.Status=draft

AUTOSAR Follow\_Up TLV ICV Sub-TLV is not used.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Sub-TLV is used or not. - true: This represents a configuration where an AUTOSAR Follow\_Up TLV ICV Sub-TLV is used. - false: This represents a configuration where an

Ethernet

**SWS Item [ECUC\_EthTSyn\_00038] Parameter Name** EthTSynTxSubTLVOFS **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00036] Parameter Name** EthTSynTxSubTLVStatus **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00035] Parameter Name** EthTSynTxSubTLVTime **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00037] Parameter Name** EthTSynTxSubTLVUserData **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Definition of whether (true) or not (false) a Sub-TLV:OFS Secured or Sub-TLV:OFS Not

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of whether (true) or not (false) a Sub-TLV:Time Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

**Link time** –

**Post-build time** –

**Description** Definition of whether (true) or not (false) a Sub-TLV:UserData Secured or Sub-TLV:User

5

93 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Data Not Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

**Pre-compile time** X All Variants

**Description** Definition of whether (true) or not (false) a Sub-TLV:Status Secured or Sub-TLV:Status

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

Not Secured shall be sent in the AUTOSAR TLV of a Follow\_Up message.

Ethernet

message elements shall be used for CRC calculation.

0..1 This container collects configuration that shall be used for ICV

4

**Link time** –

**Post-build time** –

[EthTSynCrcTimeFlagsTxSecured](#page-95-1) 0..1 This container collects definitions which parts of the Follow\_Up

94 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

generation.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[EthTSynGlobalTimeTxIcv](#page-97-3)

[Generation](#page-97-3)

Ethernet

EthTSynTxSubTLVStatus: EcucBooleanParamDef

EcucBooleanParamDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

EcucFloatParamDef

EthTSynGlobalTimeTxIcvGeneration: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcMessageLength: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

defaultValue = false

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

defaultValue = true

min = 0 max = INF

EcucBooleanParamDef EthTSynCyclicMsgResumeTime:

+parameter

+subContainer

defaultValue = false

defaultValue = false

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeTxPeriod: EcucFloatParamDef

EthTSynTxSubTLVUserData:

EthTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

EthTSynCrcTimeFlagsTxSecured: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynImmediateTimeSync:

EthTSynTLVFollowUpICVSubTLV: EcucBooleanParamDef

**Figure 10.5: EthTSyn\_GlobalTimeMaster**

95 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynTxSubTLVTime: EcucBooleanParamDef

EcucBooleanParamDef EthTSynTxSubTLVOFS:

+parameter

+parameter

min = 0 max = INF

+parameter

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

Ethernet

<span id="page-95-0"></span>**10.2.11 EthTSynCrcTimeFlagsTxSecured**

**SWS Item [ECUC\_EthTSyn\_00057] Container Name** EthTSynCrcTimeFlagsTxSecured **Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**SWS Item [ECUC\_EthTSyn\_00042] Parameter Name** EthTSynCrcCorrectionField **Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-95-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00041] Parameter Name** EthTSynCrcDomainNumber **Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-95-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00040] Parameter Name** EthTSynCrcMessageLength **Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-95-1)

**Type** EcucBooleanParamDef

calculation.

calculation.

calculation.

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Description** This container collects definitions which parts of the Follow\_Up message elements

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-95-1"></span>shall be used for CRC calculation.

**Link time** –

**Post-build time** –

**Description** correctionField from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Description** domainNumber from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Description** messageLength from the Follow\_Up Message Header shall be included in CRC

5

96 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

4

**Link time** –

**Post-build time** –

**Description** preciseOriginTimestamp from the Follow\_Up Message Field shall be included in CRC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** sourcePortIdentity from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

97 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Description** sequenceId from the Follow\_Up Message Header shall be included in CRC calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00045]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00044] Parameter Name** EthTSynCrcSequenceId

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00043] Parameter Name** EthTSynCrcSourcePortIdentity **Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-95-1)

**Type** EcucBooleanParamDef

calculation.

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-95-1)

**Parameter Name** EthTSynCrcPreciseOriginTimestamp **Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-95-1)

calculation.

**Value Configuration Class**

Ethernet

<span id="page-97-0"></span>**10.2.12 EthTSynGlobalTimeTxIcvGeneration**

**Container Name** EthTSynGlobalTimeTxIcvGeneration

**Description** This container collects configuration that shall be used for ICV generation.

**Link time** –

**Post-build time** –

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Link time** –

**Post-build time** –

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous

**Link time** –

**Post-build time** –

98 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-97-2"></span>behaviour). Unit: Seconds **Tags:** atp.Status=draft

<span id="page-97-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ICV\_MAC Symmetric cryptography selection for the ICV generation.

ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

<span id="page-97-3"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_EthTSyn\_00096]**

**Parent Container** [EthTSynGlobalTimeMaster](#page-90-2)

**SWS Item [ECUC\_EthTSyn\_00098] Parameter Name** EthTSynIcvGenerationBase

**Type** EcucEnumerationParamDef

**Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-97-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00101] Parameter Name** EthTSynIcvGenerationTimeout **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-97-3)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Configuration Parameters**

**Range**

Ethernet

**SWS Item [ECUC\_EthTSyn\_00099] Parameter Name** EthTSynIcvTxLength

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1061 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00100] Parameter Name** EthTSynIcvGenerationJobRef **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-97-3)

**Type** Symbolic name reference to CsmJob

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00097] Parameter Name** EthTSynIcvGenerationFvIdRef **Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-97-3)

**Parent Container** [EthTSynGlobalTimeTxIcvGeneration](#page-97-3)

**Description** Length of ICV to be transmitted within Follow\_Up Message on the bus (in bytes).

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

99 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Tags:** atp.Status=draft

<span id="page-98-0"></span>**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

Ethernet

<span id="page-99-0"></span>**10.2.13 EthTSynGlobalTimeSlave**

**Parent Container** [EthTSynPortRole](#page-86-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 4] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00084]**

**Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_EthTSyn\_00009] Container Name** EthTSynGlobalTimeSlave

**SWS Item [ECUC\_EthTSyn\_00007]**

**Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucFloatParamDef

**Parameter Name** EthTSynGlobalTimeFollowUpTimeout

Unit: seconds

**Parameter Name** EthTSynGlobalTimeSequenceCounterHysteresis

**Description** Configuration of a time slave. Each global time domain is required to have at least one

**Link time** –

**Post-build time** –

**Description** Timeout value of the Follow\_Up message (of the subsequent Sync message).

**Link time** –

**Post-build time** –

**Description** EthTSynGlobalTimeSequenceCounterHysteresis specifies the number of consecutive

**Pre-compile time** X All Variants

until a Time Tuple is forwarded to the StbM.

**Link time** –

**Post-build time** –

100 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

valid message pairs that are required by the Time Slave while being in Timeout state

A value of 0 deactivates this timeout observation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-99-1"></span>time slave. The configured ECU may or may not represent a time slave.

Ethernet

**SWS Item [ECUC\_EthTSyn\_00083]**

**Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00103] Parameter Name** EthTSynRxIcvVerificationType **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00049] Parameter Name** EthTSynRxCrcValidated **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucEnumerationParamDef

**Parameter Name** EthTSynGlobalTimeSequenceCounterJumpWidth

**Description** The SequenceCounterJumpWidth specifies the maximum allowed jump of the

**Link time** –

**Post-build time** –

**Description** Definition of whether or not validation of the CRC takes place.

Sequence Counter between two consecutive Sync messages.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter controls whether or not ICV verification shall be supported.

5

101 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Tags:** atp.Status=draft

CRC\_IGNORED EthTSyn ignores any CRC inside the Sub-TLVs. CRC\_NOT\_VALIDATED If EthTSynMessageCompliance is set to FALSE:

CRC\_OPTIONAL If EthTSynMessageCompliance is set to FALSE:

CRC\_VALIDATED If EthTSynMessageCompliance is set to FALSE:

0x34, 0x51 or 0x61.

EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60.

EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that

EthTSyn discards Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an incorrect CRC value. EthTSyn rejects Follow\_Up messages with Sub-TLVs of Type

contain an incorrect CRC value.

Ethernet

Synchronization messages, which are not ICV secured. All other Time Synchronization

Synchronization messages which are not ICV secured and Time Synchronization messages which are ICV secured and have the correct ICV. All other Time Synchronization messages are

Synchronization messages, which are ICV secured and have the correct ICV. All other Time Synchronization messages are ignored.

4

**Range**

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_EthTSyn\_00086] Parameter Name** EthTSynRxSubTLVStatus **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00088] Parameter Name** EthTSynRxSubTLVOFS **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucBooleanParamDef

message.

message.

**Value Configuration Class**

ICV\_IGNORED The Timesync module shall not verify the ICV.

ICV\_NOT\_VERIFIED The Timesync module accepts only Time

ICV\_OPTIONAL The Timesync module accepts only Time

ignored.

ICV\_VERIFIED The Timesync module accepts only Time

shall be present and shall be evaluated when processing a received Follow\_Up

shall be present and shall be evaluated when processing a received Follow\_Up

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Definition of whether or not a Sub-TLV:OFS Secured or Sub-TLV:OFS Not Secured

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of whether or not a Sub-TLV:Status Secured or Sub-TLV:Status Not Secured

5

102 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Tags:** atp.Status=draft

messages are ignored. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Ethernet

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of whether or not a Sub-TLV:Time Secured shall be present and shall be

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Definition of whether or not a Sub-TLV:UserData Secured or Sub-TLV:UserData Not

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

103 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

evaluated when processing a received Follow\_Up message

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-102-0"></span>Secured shall be present and shall be evaluated when processing a received Follow\_

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00087] Parameter Name** EthTSynRxSubTLVUserData **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucBooleanParamDef

Up message

**SWS Item [ECUC\_EthTSyn\_00085] Parameter Name** EthTSynRxSubTLVTime **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

Ethernet

message elements shall be included in CRC validation.

0..1 This container collects configuration that shall be used for ICV

**Included Containers**

[EthTSynGlobalTimeRxIcv](#page-107-3)

[Verification](#page-107-3)

**Container Name Multiplicity Scope / Dependency**

[EthTSynCrcFlagsRxValidated](#page-105-1) 0..1 This container collects definitions which parts of the Follow\_Up

104 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

verification.

Ethernet

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

ICV\_VERIFIED: EcucEnumerationLiteralDef ICV\_IGNORED: EcucEnumerationLiteralDef

ICV\_NOT\_VERIFIED: EcucEnumerationLiteralDef ICV\_OPTIONAL: EcucEnumerationLiteralDef

> EthTSynRxSubTLVTime: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynRxSubTLVStatus: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1 EthTSynRxSubTLVOFS: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynGlobalTimeRxIcvVerification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynCrcMessageLength: EcucBooleanParamDef

CRC\_IGNORED: EcucEnumerationLiteralDef CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_VALIDATED: EcucEnumerationLiteralDef CRC\_OPTIONAL: EcucEnumerationLiteralDef

defaultValue = false

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+literal

+literal

+parameter

+literal

+literal

+literal

+literal

+subContainer

+parameter

+parameter

+parameter

defaultValue = false

defaultValue = true

defaultValue = false

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeFollowUpTimeout: EcucFloatParamDef

> EthTSynRxCrcValidated: EcucEnumerationParamDef

EthTSynCrcFlagsRxValidated: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

EthTSynRxIcvVerificationType: EcucEnumerationParamDef

EthTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

**Figure 10.6: EthTSyn\_GlobalTimeSlave**

105 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

min = 0 max = 65535 defaultValue = 0

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

EthTSynRxSubTLVUserData: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 4

+parameter

+parameter

+subContainer

Ethernet

<span id="page-105-0"></span>**10.2.14 EthTSynCrcFlagsRxValidated**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00050] Container Name** EthTSynCrcFlagsRxValidated **Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**SWS Item [ECUC\_EthTSyn\_00053] Parameter Name** EthTSynCrcCorrectionField **Parent Container** [EthTSynCrcFlagsRxValidated](#page-105-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00052] Parameter Name** EthTSynCrcDomainNumber **Parent Container** [EthTSynCrcFlagsRxValidated](#page-105-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00051] Parameter Name** EthTSynCrcMessageLength **Parent Container** [EthTSynCrcFlagsRxValidated](#page-105-1)

**Type** EcucBooleanParamDef

calculation.

calculation.

calculation.

**Description** This container collects definitions which parts of the Follow\_Up message elements shall be included in CRC validation.

**Link time** –

**Post-build time** –

**Description** correctionField from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Description** domainNumber from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

**Description** messageLength from the Follow\_Up Message Header shall be included in CRC

5

106 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-105-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Ethernet

4

**Link time** –

**Post-build time** –

**Description** preciseOriginTimestamp from the Follow\_Up Message Field shall be included in CRC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** sourcePortIdentity from the Follow\_Up Message Header shall be included in CRC

**Link time** –

**Post-build time** –

107 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Description** sequenceId from the Follow\_Up Message Header shall be included in CRC calculation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00056]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00055] Parameter Name** EthTSynCrcSequenceId **Parent Container** [EthTSynCrcFlagsRxValidated](#page-105-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_EthTSyn\_00054] Parameter Name** EthTSynCrcSourcePortIdentity **Parent Container** [EthTSynCrcFlagsRxValidated](#page-105-1)

**Type** EcucBooleanParamDef

calculation.

**Parameter Name** EthTSynCrcPreciseOriginTimestamp **Parent Container** [EthTSynCrcFlagsRxValidated](#page-105-1)

calculation.

**Value Configuration Class**

Ethernet

<span id="page-107-0"></span>**10.2.15 EthTSynGlobalTimeRxIcvVerification**

**Container Name** EthTSynGlobalTimeRxIcvVerification

**Description** This container collects configuration that shall be used for ICV verification.

**Link time** –

**Post-build time** –

**Description** Length of ICV to be transmitted within Follow\_Up Message on the bus (in bytes).

**Link time** –

**Post-build time** –

**Description** This parameter specifies the number of ICV verification attempts that are to be carried

zero is set, then only one ICV verification attempt is done.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-107-2"></span>5

108 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-107-1"></span>out when the verification of the ICV failed for a given secured Follow\_Up message. If

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-107-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_EthTSyn\_00104]**

**Parent Container** [EthTSynGlobalTimeSlave](#page-99-1)

**SWS Item [ECUC\_EthTSyn\_00107] Parameter Name** EthTSynIcvRxLength

**Type** EcucIntegerParamDef

**Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-107-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1061 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00106] Parameter Name** EthTSynIcvVerificationBase

**Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-107-3)

**SWS Item [ECUC\_EthTSyn\_00110] Parameter Name** EthTSynIcvVerificationAttempts **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-107-3)

**Type** EcucIntegerParamDef

**Configuration Parameters**

Ethernet

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Timeout of ICV generation (respective CSM job completion in asynchronous

**Link time** –

<span id="page-108-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

109 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Description** This represents the reference to the FV taken to verify the ICV. **Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMFreshnessValue

behaviour). Unit: Seconds **Tags:** atp.Status=draft

ICV\_MAC Symmetric cryptography selection for the ICV generation.

ICV\_SIGNATURE Asymmetric cryptography selection for the ICV generation.

**Tags:** atp.Status=draft

<span id="page-108-1"></span>**Tags:** atp.Status=draft

**Description** Symmetric or asymmetric cryptography selection for the ICV generation

**Tags:** atp.Status=draft

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_EthTSyn\_00105] Parameter Name** EthTSynIcvVerificationFvIdRef **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-107-3)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_EthTSyn\_00109] Parameter Name** EthTSynIcvVerificationTimeout **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-107-3)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

Ethernet

4

**Pre-compile time** X All Variants

**Description** This represents the reference to the CSM job to fetch the CSM job ID.

**Link time** –

**Post-build time** –

**[SWS\_EthTSyn\_CONSTR\_00001]** dThe [EthTSynPortConfig](#page-84-2) container exists for

**[SWS\_EthTSyn\_CONSTR\_00002]**{DRAFT} dIf the CSM job used to generate ICV is configured in synchronous behaviour, the [EthTSynIcvGenerationTimeout](#page-97-2) shall

110 of 110 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Synchronized Time Domains ([EthTSynGlobalTimeDomain](#page-78-2) 0 .. 15) only.c*()*

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-9-5).

**Tags:** atp.Status=draft

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-109-0"></span>**10.3 Constraints**

be set to 0.c*()*

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-109-1"></span>**10.4 Published Information**

**SWS Item [ECUC\_EthTSyn\_00108] Parameter Name** EthTSynIcvVerificationJobRef **Parent Container** [EthTSynGlobalTimeRxIcvVerification](#page-107-3)

**Type** Symbolic name reference to CsmJob

Ethernet