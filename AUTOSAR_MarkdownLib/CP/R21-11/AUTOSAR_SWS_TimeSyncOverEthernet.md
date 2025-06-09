Synchronization over Ethernet

• Origin Time Stamp calculation

• Sync reception delay corrected • Sequence Counter specified • Removed De-Init and re-Init

• New parameter for handling of

• Clarification of Follow\_Up information TLV message • Clarification of Safety validation

• Sequence Counter specified • Improvement the structure of the

• Clarification of EthTSynPortConfig

service interface

Error classification

Sequence Counter jumps introduced • Migration to Latex Based document

corrected

requirments

**Document Title** Specification of Time

**Document Change History**

1 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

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

2 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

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

3 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Ethernet

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms, Abbreviations and Definitions](#page-6-1) 7

[3 Related documentation](#page-7-0) 8

[4 Constraints and assumptions](#page-8-1) 9

[5 Dependencies to other modules](#page-9-2) 10

[6 Requirements Tracing](#page-11-2) 12

[7 Functional specification](#page-14-0) 15

[7.1 Overview](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 General](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.2 VLAN Support](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Initialization](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 Handling of different Virtual Local Time sources](#page-15-1) . . . . . . . . . . . . . 16 [7.4 Debounce Time](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Pdelay Protocol for Latency Calculation](#page-16-1) . . . . . . . . . . . . . . . . . 17 [7.5.1 Pdelay Message Transmission](#page-16-2) . . . . . . . . . . . . . . . . . 17 [7.5.2 Pdelay Message Reception](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [7.6 Message Format](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.6.1 Sync and Follow\\_Up acc. to IEEE 802.1AS](#page-19-1) . . . . . . . . . . 20 [7.6.2 Sync and Follow\\_Up acc. to AUTOSAR](#page-19-2) . . . . . . . . . . . . 20 [7.6.2.1 Follow\\_Up Message Header \[AUTOSAR\]](#page-19-3) . . . . . . 20 [7.6.2.2 AUTOSAR TLV Sub-TLV's](#page-19-4) . . . . . . . . . . . . . . . 20

[7.7 Acting as Time Master](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.1 Message processing](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7.1.1 Runtime Error detection](#page-23-0) . . . . . . . . . . . . . . . . 24 [7.7.1.2 Frame Debouncing](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [7.7.1.3 Immediate Time Synchronization](#page-23-2) . . . . . . . . . . . 24 [7.7.2 Link State and Transmission Mode](#page-24-0) . . . . . . . . . . . . . . . 25 [7.7.3 Message Field Calculation and Assembling](#page-24-1) . . . . . . . . . . 25 [7.7.3.1 SGW Calculation](#page-24-2) . . . . . . . . . . . . . . . . . . . . 25 [7.7.3.2 OFS Calculation](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.7.3.3 CRC Calculation](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [7.7.3.4 Sequence Counter \(sequenceId\) Calculation](#page-25-2) . . . . 26

4 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[5.1 File structure](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [3.2 Related specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Accuracy](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Applicability to car domains](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

Ethernet

[7.7.3.5 Message Assembling](#page-25-3) . . . . . . . . . . . . . . . . . . 26

[7.8 Acting as Time Slave](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.1 Message processing](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.1.1 Runtime Error detection](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.8.2 Message Field Validation and Disassembling](#page-29-1) . . . . . . . . . 30 [7.8.2.1 SGW Calculation](#page-29-2) . . . . . . . . . . . . . . . . . . . . 30 [7.8.2.2 OFS Calculation](#page-29-3) . . . . . . . . . . . . . . . . . . . . 30 [7.8.2.3 CRC Validation](#page-29-4) . . . . . . . . . . . . . . . . . . . . . 30 [7.8.2.4 Sequence Counter \(sequenceId\) Validation](#page-30-0) . . . . . 31 [7.8.2.5 Message Disassembling](#page-30-1) . . . . . . . . . . . . . . . . 31

[7.9 Time Recording](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.9.1 Time Validation](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.9.1.1 Recording of Pdelay Measurement](#page-32-0) . . . . . . . . . . 33

[7.10 Error Classification](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.10.1 Development Errors](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [7.10.2 Runtime Errors](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.10.3 Transient Faults](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.10.4 Production Errors](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.10.5 Extended Production Errors](#page-35-2) . . . . . . . . . . . . . . . . . . . 36

[8 API specification](#page-35-3) 36

[9 Sequence diagrams](#page-45-0) 46

5 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[9.1 EthIf\\_EnableEgressTimeStamp](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . 46 [9.2 Time Synchronization Sequence](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [9.3 Pdelay Measurement Sequence](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [9.4 EthTSyn Egress Timestamping](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . 49

[8.1 API](#page-35-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.1.1 Imported types](#page-35-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.1.2 Type definitions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.1.2.1 EthTSyn\\_ConfigType](#page-36-1) . . . . . . . . . . . . . . . . . . 37 [8.1.2.2 EthTSyn\\_TransmissionModeType](#page-36-2) . . . . . . . . . . . 37 [8.1.3 Function definitions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.3.1 EthTSyn\\_Init](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . 38 [8.1.3.2 EthTSyn\\_GetVersionInfo](#page-37-2) . . . . . . . . . . . . . . . . 38 [8.1.3.3 EthTSyn\\_SetTransmissionMode](#page-37-3) . . . . . . . . . . . 38 [8.1.3.4 EthTSyn\\_SetProtocolParam](#page-38-0) . . . . . . . . . . . . . . 39 [8.1.3.5 EthTSyn\\_GetProtocolParam](#page-39-0) . . . . . . . . . . . . . . 40 [8.1.4 Call-back notifications](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . 41 [8.1.4.1 EthTSyn\\_RxIndication](#page-40-1) . . . . . . . . . . . . . . . . . 41 [8.1.4.2 EthTSyn\\_TxConfirmation](#page-41-0) . . . . . . . . . . . . . . . 42 [8.1.4.3 EthTSyn\\_TrcvLinkStateChg](#page-41-1) . . . . . . . . . . . . . . 42 [8.1.5 Scheduled functions](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [8.1.5.1 EthTSyn\\_MainFunction](#page-42-1) . . . . . . . . . . . . . . . . 43 [8.1.6 Expected Interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.1.6.1 Mandatory Interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . 44 [8.1.6.2 Optional Interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . 44

Ethernet

[9.5 EthTSyn Ingress Timestamping](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . 50 [9.6 Time measurement with Switches](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [9.6.1 Time Aware Bridge with GTM as Management CPU - Tx](#page-51-1) . . 52 [9.6.2 Time Aware Bridge without GTM as Management CPU - Tx](#page-52-0) . 53 [9.6.3 Time Aware Bridge without GTM as Management CPU - Rx](#page-53-0) 54

[10 Configuration specification](#page-53-1) 54

6 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[10.1 How to read this chapter](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2 Containers and configuration parameters](#page-54-1) . . . . . . . . . . . . . . . . . 55 [10.2.1 EthTSyn](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.2 EthTSynGeneral](#page-54-3) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.3 EthTSynGlobalTimeDomain](#page-60-0) . . . . . . . . . . . . . . . . . . 61 [10.2.4 EthTSynGlobalTimeFollowUpDataIDList](#page-63-0) . . . . . . . . . . . . 64 [10.2.5 EthTSynGlobalTimeFollowUpDataIDListElement](#page-64-0) . . . . . . . 65 [10.2.6 EthTSynPortConfig](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . 66 [10.2.7 EthTSynPortRole](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.8 EthTSynPdelayConfig](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.9 EthTSynGlobalTimeMaster](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [10.2.10 EthTSynCrcTimeFlagsTxSecured](#page-77-0) . . . . . . . . . . . . . . . 78 [10.2.11 EthTSynGlobalTimeSlave](#page-80-0) . . . . . . . . . . . . . . . . . . . . 81 [10.2.12 EthTSynCrcFlagsRxValidated](#page-83-0) . . . . . . . . . . . . . . . . . 84 [10.3 Constraints](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.4 Published Information](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

Ethernet

<span id="page-6-0"></span>**1 Introduction and functional overview**

chronization of a Time Master and a Time Slave

related modules in the AUTOSAR Layered Architecture.

ified in [\[1,](#page-7-2) PRS-TimeSyncProtocol].

those with lower priority

BSWGeneral].

module supports the following features:

The EthTSyn module handles the Time Synchronization Protocol on Ethernet as spec-

In addition to what is specified in [\[1,](#page-7-2) PRS Time Synchronization Protocol] the EthTSyn

• Debouncing of Timesync PDUs to avoid that a PDU with higher priority blocks

• "Immediate" transmission of Time Synchronization messages for fast (re-) syn-

The EthTSyn is tightly coupled to the Synchronized Time-Base Manager (StbM; refer to [\[2,](#page-7-3) SWS-SynchronizedTimeBaseManager]), which is responsible for interpolating (a local instance of) a Synchronized Time Base between the reception of 2 consecutive Sync messages for that Time Base. The StbM also provides the service interface for Time Synchronization to the application. Figure 1 shows the Time Synchronization

**Figure 1.1: Timesync modules in the AUTOSAR Layered Architecture**

This section lists module local Abbreviations and Definitions. For a complete set of Synchronized Time Base related terms refer to the corresponding chapter in [\[3,](#page-7-4) SWS-

7 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-6-1"></span>**2 Acronyms, Abbreviations and Definitions**

Ethernet

Abbreviation / Acronym: Description

(G)TD (Global) Time Domain (G)TM (Global)Time Master

AVB Audio Video Bridging BMCA Best Master Clock Algorithm

CID Company ID (IEEE)

ETH Ethernet

CRC Cyclic Redundancy Checksum

Follow\_Up Time transport message (Follow-Up)

DEM Diagnostic Event Manager DET Default Error Tracer

GM(C) Grand Master (Clock) OFS Offset synchronization

PDU Protocol Data Unit PTP Precision Time Protocol

Timesync Time Synchronization

VLAN Virtual Local Area Network

TG Time Gateway

TS Time Slave TSD Time Sub-domain

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_SWS\_BSWGeneral

<span id="page-7-2"></span>[1] Time Synchronization Protocol Specification AUTOSAR\_PRS\_TimeSyncProtocol

<span id="page-7-3"></span>[2] Specification of Synchronized Time-Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager

<span id="page-7-4"></span>[3] General Specification of Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents**

<Bus>TSyn A bus specific Time Synchronization module

Debounce Time Minimum gap between sending (Event) messages.

EthTSyn Time Synchronization Provider module for Ethernet

Pdelay Propagation / path delay as given in IEEE 802.1AS

Pdelay\_Req Propagation / path delay request message Pdelay\_Resp Propagation / path delay response message Pdelay\_Resp\_Follow\_Up Propagation / path delay Follow-Up message

StbM Synchronized Time-Base Manager

Sync Time synchronization message (Sync)

TLV Type, Length, Value field (acc. to IEEE 802.1AS)

8 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-8-3"></span>[4] IEEE Standard 802.1AS-30

AUTOSAR\_RS\_TimeSync

<span id="page-8-6"></span>[7] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-8-0"></span>**3.2 Related specification**

valid for EthTSyn and

AUTOSAR provides

<span id="page-8-2"></span>**4.1 Limitations**

AS].

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-4"></span>[5] Requirements on Time Synchronization

<span id="page-8-5"></span>[6] General Requirements on Basic Software Modules

Protocol] which is also valid for EthTSyn.

<span id="page-8-1"></span>**4 Constraints and assumptions**

transmission of Sync messages.

optional and not considered by this specification.

<http://standards.ieee.org/getieee802/download/802.1AS-2011.pdf>

• a General Specification on Basic Software [\[3,](#page-7-4) SWS BSW General] which is also

• a Time Synchronization Protocol Specification [\[1,](#page-7-2) PRS Time Synchronization

• No support of Announce and Signaling messages, like specified in [\[4,](#page-8-3) IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• The Rate Correction will be performed by the StbM, (refer to [\[2\]](#page-7-3)) based on Sync messages, which does not require the Pdelay mechanism, though the IEEE Standard mandates to calculate the rate correction based on Pdelay messages. This is considered to be a deviation from the IEEE-Standard, but it is considered to be interoperable. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself, which is

• The Time Validation use case (Time Validation enabled) requires that the Pdelay measurement appears for a higher layer Validation application as if it was per-

9 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Thus, the specification [\[3,](#page-7-4) SWS BSW General] and [\[1,](#page-7-2) PRS Time Synchronization Protocol] shall be considered as additional and required specification for EthTSyn.

• No support of BMCA protocol, like specified in [\[4,](#page-8-3) IEEE 802.1 AS].

Ethernet

formed with timestamps from that Global Time Base that needs to be validated. The relevant timestamps are therefore mapped to the local instance of that Global Time. This is not considered to be a deviation from the IEEE-Standard, as no restrictions on the on-wire timestamps arise, i.e. one can still put Virtual Local Time into the PTP messages for each and every Pdelay measurement; only the

• EthTSyn will not maintain the Ethernet HW clock, but may use it as a source for

• While [\[4,](#page-8-3) IEEE 802.1 AS] states, that IEEE 802.1AS messages shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

• While multidrop topology is used, pDelay measurement are not supported and

Time Master and Time Slave shall work with a Time Base reference clock accuracy as

Automotive systems requiring a common Time Base for ECUs regardless of which bus

The Global Time Synchronization over Ethernet (EthTSyn) has interfaces towards the Synchronized Time-Base Manager (StbM), the Ethernet Interface (EthIf), the Basic

10 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

defined in [\[4,](#page-8-3) IEEE 802.1 AS], "ANNEX B.1.2 Time measurement granularity".

corresponding instances of Global Time must be made available.

multicast address using the range of 01:80:C2:00:00:00 .. 0F.

the Virtual Local Time.

shall be set to static value.

<span id="page-9-1"></span>**4.3 Applicability to car domains**

<span id="page-9-2"></span>**5 Dependencies to other modules**

• StbM - Get and set the current time value

• BswM - Coordination of network access

• DET - Reporting of development errors

• EthIf - Receiving and transmitting messages

Software Mode Manager (BswM) and the Default Error Tracer (DET).

system the ECUs are connected to.

<span id="page-9-0"></span>**4.2 Accuracy**

Ethernet

EthTSyn\_GetVersionInfo

EthTSyn\_Init

EthTSyn\_MainFunction

EthTSyn\_RxIndication

EthTSyn\_SetTransmissionMode

EthTSyn\_TrcvLinkStateChg

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«realize»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

EthTSyn\_TxConfirmation

EthTSyn\_Types

StbM\_GetOffset

Det\_ReportRuntimeError

StbM\_EthSetSlaveTimingData

StbM\_EthSetMasterTimingData

StbM\_GetTimeBaseUpdateCounter

StbM\_GetTimeBaseStatus

EthIf\_SwitchEnableTimeStamping

StbM\_GetCurrentTime

«module» EthTSyn

EthIf\_ProvideTxBuffer

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

<span id="page-10-0"></span>«optional»

«optional»

**Figure 5.1: Module dependencies of the EthTSyn module**

11 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

EthIf\_GetCurrentTime

EthIf\_EnableEgressTimeStamp

EthIf\_GetEgressTimeStamp

EthIf\_GetIngressTimeStamp

StbM\_BusSetGlobalTime

StbM\_BusGetCurrentTime

StbM\_GetCurrentVirtualLocalTime

StbM\_EthSetPdelayResponderData

StbM\_EthSetPdelayInitiatorData

Det\_ReportError

Crc\_CalculateCRC8H2F

EthIf\_SetSwitchMgmtInfo

EthIf\_Transmit

Ethernet

[\[SWS\\_EthTSyn\\_00210\]](#page-15-2)

[\[SWS\\_EthTSyn\\_00212\]](#page-30-4) [\[SWS\\_EthTSyn\\_00213\]](#page-30-5) [\[SWS\\_EthTSyn\\_00216\]](#page-31-0) [\[SWS\\_EthTSyn\\_00217\]](#page-31-1) [\[SWS\\_EthTSyn\\_00218\]](#page-32-1) [\[SWS\\_EthTSyn\\_00219\]](#page-32-2) [\[SWS\\_EthTSyn\\_00220\]](#page-32-3) [\[SWS\\_EthTSyn\\_00221\]](#page-33-0) [\[SWS\\_EthTSyn\\_00222\]](#page-33-1) [\[SWS\\_EthTSyn\\_00223\]](#page-33-2) [\[SWS\\_EthTSyn\\_00224\]](#page-18-1) [\[SWS\\_EthTSyn\\_00225\]](#page-18-2)

[\[SWS\\_EthTSyn\\_00130\]](#page-16-3) [\[SWS\\_EthTSyn\\_00131\]](#page-16-4) [\[SWS\\_EthTSyn\\_00132\]](#page-16-5) [\[SWS\\_EthTSyn\\_00133\]](#page-16-6) [\[SWS\\_EthTSyn\\_00134\]](#page-23-3) [\[SWS\\_EthTSyn\\_00135\]](#page-23-4) [\[SWS\\_EthTSyn\\_00136\]](#page-24-3) [\[SWS\\_EthTSyn\\_00137\]](#page-24-4) [\[SWS\\_EthTSyn\\_00139\]](#page-24-5) [\[SWS\\_EthTSyn\\_00187\]](#page-16-7) [\[SWS\\_EthTSyn\\_00202\]](#page-21-2) [\[SWS\\_EthTSyn\\_00211\]](#page-21-3)

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

The following tables reference the requirements specified in [\[5,](#page-8-4) RS TimeSync] and [\[6,](#page-8-5) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

**Requirement Description Satisfied by**

its own Time Base

Synchronization shall maintain

independently of the acting role.

Synchronization shall provide measurement data to the

module shall trigger Time Base Synchronization transmission

12 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-11-0"></span>**5.1 File structure**

[\[3\]](#page-7-4).

<span id="page-11-1"></span>**5.1.1 Code file structure**

not fulfilled by this document.

<span id="page-11-2"></span>**6 Requirements Tracing**

<span id="page-11-3"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-11-5"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-11-4"></span>**[RS\_TS\_20047]** The Timesync over Ethernet

application

Ethernet

[\[SWS\\_EthTSyn\\_00013\]](#page-17-0) [\[SWS\\_EthTSyn\\_00014\]](#page-18-3) [\[SWS\\_EthTSyn\\_00017\]](#page-22-0) [\[SWS\\_EthTSyn\\_00019\]](#page-24-6) [\[SWS\\_EthTSyn\\_00020\]](#page-24-7) [\[SWS\\_EthTSyn\\_00021\]](#page-24-8) [\[SWS\\_EthTSyn\\_00022\]](#page-24-9) [\[SWS\\_EthTSyn\\_00031\]](#page-35-6) [\[SWS\\_EthTSyn\\_00032\]](#page-36-3) [\[SWS\\_EthTSyn\\_00033\]](#page-36-4) [\[SWS\\_EthTSyn\\_00035\]](#page-37-4) [\[SWS\\_EthTSyn\\_00036\]](#page-37-5) [\[SWS\\_EthTSyn\\_00039\]](#page-37-6) [\[SWS\\_EthTSyn\\_00040\]](#page-40-2) [\[SWS\\_EthTSyn\\_00042\]](#page-41-2) [\[SWS\\_EthTSyn\\_00043\]](#page-41-3) [\[SWS\\_EthTSyn\\_00044\]](#page-42-2) [\[SWS\\_EthTSyn\\_00045\]](#page-43-3) [\[SWS\\_EthTSyn\\_00047\]](#page-43-4) [\[SWS\\_EthTSyn\\_00049\]](#page-18-4) [\[SWS\\_EthTSyn\\_00052\]](#page-27-0) [\[SWS\\_EthTSyn\\_00104\]](#page-25-4) [\[SWS\\_EthTSyn\\_00122\]](#page-17-1) [\[SWS\\_EthTSyn\\_00123\]](#page-17-2) [\[SWS\\_EthTSyn\\_00124\]](#page-18-5) [\[SWS\\_EthTSyn\\_00127\]](#page-21-4) [\[SWS\\_EthTSyn\\_00128\]](#page-26-2) [\[SWS\\_EthTSyn\\_00138\]](#page-26-3) [\[SWS\\_EthTSyn\\_00148\]](#page-14-4) [\[SWS\\_EthTSyn\\_00159\]](#page-17-3) [\[SWS\\_EthTSyn\\_00160\]](#page-18-6) [\[SWS\\_EthTSyn\\_00161\]](#page-19-5) [\[SWS\\_EthTSyn\\_00162\]](#page-15-3) [\[SWS\\_EthTSyn\\_00180\]](#page-26-4) [\[SWS\\_EthTSyn\\_00188\]](#page-22-1) [\[SWS\\_EthTSyn\\_00189\]](#page-22-2) [\[SWS\\_EthTSyn\\_00190\]](#page-27-1) [\[SWS\\_EthTSyn\\_00200\]](#page-17-4) [\[SWS\\_EthTSyn\\_00201\]](#page-17-5) [\[SWS\\_EthTSyn\\_00202\]](#page-21-2) [\[SWS\\_EthTSyn\\_00203\]](#page-22-3) [\[SWS\\_EthTSyn\\_00204\]](#page-22-4) [\[SWS\\_EthTSyn\\_00214\]](#page-30-6) [\[SWS\\_EthTSyn\\_00215\]](#page-31-2)

[\[SWS\\_EthTSyn\\_00019\]](#page-24-6) [\[SWS\\_EthTSyn\\_00020\]](#page-24-7) [\[SWS\\_EthTSyn\\_00021\]](#page-24-8) [\[SWS\\_EthTSyn\\_00022\]](#page-24-9) [\[SWS\\_EthTSyn\\_00029\]](#page-34-3) [\[SWS\\_EthTSyn\\_00129\]](#page-28-0) [\[SWS\\_EthTSyn\\_00145\]](#page-23-5) [\[SWS\\_EthTSyn\\_00146\]](#page-29-5)

**Requirement Description Satisfied by**

module shall support IEEE 802.1AS as well as AUTOSAR

<span id="page-12-0"></span>**[RS\_TS\_20048]** The Timesync over Ethernet

<span id="page-12-1"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

module shall detect and handle errors in synchronization protocol / communication

13 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

extensions

Ethernet

[\[SWS\\_EthTSyn\\_00051\]](#page-54-4)

[\[SWS\\_EthTSyn\\_00051\]](#page-54-4)

[\[SWS\\_EthTSyn\\_00051\]](#page-54-4)

[\[SWS\\_EthTSyn\\_00150\]](#page-28-1)

[\[SWS\\_EthTSyn\\_00031\]](#page-35-6) [\[SWS\\_EthTSyn\\_00047\]](#page-43-4)

[\[SWS\\_EthTSyn\\_00080\]](#page-20-0) [\[SWS\\_EthTSyn\\_00086\]](#page-20-1) [\[SWS\\_EthTSyn\\_00087\]](#page-20-2) [\[SWS\\_EthTSyn\\_00096\]](#page-25-5) [\[SWS\\_EthTSyn\\_00111\]](#page-29-6) [\[SWS\\_EthTSyn\\_00153\]](#page-20-3)

[\[SWS\\_EthTSyn\\_00080\]](#page-20-0) [\[SWS\\_EthTSyn\\_00086\]](#page-20-1) [\[SWS\\_EthTSyn\\_00087\]](#page-20-2) [\[SWS\\_EthTSyn\\_00153\]](#page-20-3)

[\[SWS\\_EthTSyn\\_00198\]](#page-29-7) [\[SWS\\_EthTSyn\\_00199\]](#page-25-6)

[\[SWS\\_EthTSyn\\_00200\]](#page-17-4) [\[SWS\\_EthTSyn\\_00201\]](#page-17-5)

[\[SWS\\_EthTSyn\\_00226\]](#page-22-5) [\[SWS\\_EthTSyn\\_00227\]](#page-28-2)

[\[SWS\\_EthTSyn\\_00006\]](#page-15-4)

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

be able to initialize variables and

14 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

hardware in a separate initialization function

protect the Time

measurement and synchronization protocol

802.1AS Pdelay

parameters

<span id="page-13-0"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

communication ports belonging to Time Synchronization

module shall support means to

Synchronization over Ethernet module shall allow the module to

Synchronization over Ethernet module shall allow the module to

Synchronization shall evaluate and propagate Time Gateway

<span id="page-13-8"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-13-9"></span>**[RS\_TS\_20053]** The configuration of the Time

<span id="page-13-10"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-13-6"></span>**[RS\_TS\_20058]** The Timesync over Ethernet

Bases

<span id="page-13-7"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-13-2"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

<span id="page-13-3"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-13-5"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-13-1"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

<span id="page-13-4"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet

Ethernet

[\[SWS\\_EthTSyn\\_00029\]](#page-34-3) [\[SWS\\_EthTSyn\\_00030\]](#page-34-4) [\[SWS\\_EthTSyn\\_00041\]](#page-40-3) [\[SWS\\_EthTSyn\\_00172\]](#page-38-1) [\[SWS\\_EthTSyn\\_00174\]](#page-42-3) [\[SWS\\_EthTSyn\\_00175\]](#page-41-4) [\[SWS\\_EthTSyn\\_00176\]](#page-41-5) [\[SWS\\_EthTSyn\\_00228\]](#page-39-1) [\[SWS\\_EthTSyn\\_00229\]](#page-39-2)

[\[SWS\\_EthTSyn\\_00030\]](#page-34-4) [\[SWS\\_EthTSyn\\_00041\]](#page-40-3) [\[SWS\\_EthTSyn\\_00172\]](#page-38-1) [\[SWS\\_EthTSyn\\_00174\]](#page-42-3) [\[SWS\\_EthTSyn\\_00175\]](#page-41-4) [\[SWS\\_EthTSyn\\_00176\]](#page-41-5) [\[SWS\\_EthTSyn\\_00228\]](#page-39-1) [\[SWS\\_EthTSyn\\_00229\]](#page-39-2)

[\[SWS\\_EthTSyn\\_00144\]](#page-34-5)

**Requirement Description Satisfied by**

parameters for validity

Modules shall check passed API

<span id="page-14-7"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_EthTSyn\\_00030\]](#page-34-4)

This chapter defines the behavior of the module EthTSyn, responsible for the Time Synchronization over Ethernet. The API of the module is defined in [chapter](#page-35-3) [8,](#page-35-3) while

The module EthTSyn is responsible to ensure the collection and distribution of synchronized time information across the Ethernet network. It interacts with the StbM and

<span id="page-14-4"></span>**[SWS\_EthTSyn\_00148]** dIf the parameter [EthTSynFramePrio](#page-60-1) exists, the [EthT-](#page-62-0)[SynGlobalTimeEthIfRef](#page-62-0) shall refer to a Virtual Ethernet Controller representing

15 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Refer to chapter 5.1 General in [\[1,](#page-7-2) PRS Time Synchronization Protocol].

<span id="page-14-5"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-14-6"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-14-0"></span>**7 Functional specification**

the configuration is defined in [chapter](#page-53-1) [10.](#page-53-1)

provides all Ethernet specific functions to the StbM.

<span id="page-14-1"></span>**7.1 Overview**

<span id="page-14-2"></span>**7.1.1 General**

<span id="page-14-3"></span>**7.1.2 VLAN Support**

a VLAN.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

Ethernet

<span id="page-15-3"></span>**[SWS\_EthTSyn\_00162]** dTime Slave and Time Master shall use the[EthTSyn-](#page-60-1)[FramePrio](#page-60-1) value as priority parameter when calling EthIf\_ProvideTxBuffer.c

Refer to chapter 5.2 VLAN Support in [\[1,](#page-7-2) PRS Time Synchronization Protocol] for ad-

The Global Time Synchronization over Ethernet is initialized via [EthTSyn\\_Init](#page-37-7). Except for [EthTSyn\\_GetVersionInfo](#page-37-8) and [EthTSyn\\_Init](#page-37-7), the API functions of the EthTSyn module may only be called when the module has been properly initialized.

<span id="page-15-4"></span>**[SWS\_EthTSyn\_00006]** dA call to [EthTSyn\\_Init](#page-37-7) initializes all internal variables and

Note: Unless specified otherwise EthTSyn uses default values as given in [\[4,](#page-8-3) IEEE

If HW Timestamping is enabled, the StbM could also use the ETH free running counter for interpolation of the local instance of the Global Time. There are however use cases

• A Global Time Master or a Time Gateway is connected to different CAN/ETH busses and HW timestamping of each CAN/ETH communication controller is un-

In such a case conversions are required between the timestamps of different Virtual

• The StbM uses (i.e., captures, stores and returns) only timestamps in the scope

• <Bus>TSyn modules thus need to convert timestamps from their Virtual Local Time source to the scope of the StbM's Virtual Local Time source in case different scopes are used when either passing a global time to the StbM or when obtaining it from the StbM (refer to alternative label "Time Source of StbM" in [Figure](#page-48-1) [9.4,](#page-48-1)

• The conversion can happen linearly, i.e., no rate correction terms need to be

<span id="page-15-2"></span>**[SWS\_EthTSyn\_00210]** dEthTSyn shall discard a timestamp derived from the Ethernet Controller HW (e.g., via EthIf\_GetCurrentTime, EthIf\_GetIngressTimeStamp or EthIf\_GetEgressTimeStamp), if the quality of the timestamp (refer to

16 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

sets the EthTSyn module to the initialized state.c*[\(SRS\\_BSW\\_00101\)](#page-13-0)*

<span id="page-15-1"></span>**7.3 Handling of different Virtual Local Time sources**

when the StbM is configured to use the GPT instead, e.g.

synchronized with each other.

of its Virtual Local Time source.

[Figure](#page-49-1) [9.5,](#page-49-1) and [Figure](#page-50-0) [9.6\)](#page-50-0).

determined and applied.

Local Time sources:

*[\(RS\\_TS\\_20048\)](#page-12-0)*

ditional requirements.

<span id="page-15-0"></span>**7.2 Initialization**

802.1 AS].

Ethernet

Eth\_TimeStampQualType) is indicated as ETH\_INVALID or ETH\_UNCERTAIN.c

<span id="page-16-3"></span>**[SWS\_EthTSyn\_00130]** dIf [EthTSynGlobalTimeDebounceTime](#page-60-2) is set to 0, Eth

<span id="page-16-4"></span>**[SWS\_EthTSyn\_00131]** dIf [EthTSynGlobalTimeDebounceTime](#page-60-2) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync, Follow\_Up,

Note: The Debouncing avoids misassignment of time stamps to false event message.

<span id="page-16-5"></span>**[SWS\_EthTSyn\_00132]** dIf [EthTSynGlobalTimeDebounceTime](#page-60-2) is greater than 0, EthTSyn shall always consider debouncing for all Timesync PDUs (Sync, Follow\_Up,

<span id="page-16-6"></span>**[SWS\_EthTSyn\_00133]** dA new Timesync PDU shall only be sent, if the correspond-

<span id="page-16-7"></span>**[SWS\_EthTSyn\_00187]** dEach port of a [EthTSynGlobalTimeDomain](#page-60-3) shall have its

This chapter defines EthTSyn specific requirements in addition to the generic requirements in chapter 5.6.1 "Pdelay Protocol for Latency Calculation" in [\[1,](#page-7-2) PRS Time Syn-

The overall sequence of actions for the Pdelay measurement are given in [Figure](#page-47-1) [9.3.](#page-47-1)

17 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up) as described below.

Pdelay\_Req, Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up) as described below.

*[\(RS\\_TS\\_00002\)](#page-11-3)*

c*[\(RS\\_TS\\_20047\)](#page-11-4)*

c*[\(RS\\_TS\\_20047\)](#page-11-4)*

chronization Protocol].

are given in [Figure](#page-48-1) [9.4.](#page-48-1)

<span id="page-16-0"></span>**7.4 Debounce Time**

TSyn shall ignore any debouncing.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

ing debounceCounter has reached 0.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

<span id="page-16-1"></span>**7.5 Pdelay Protocol for Latency Calculation**

The detailed sequences of actions for the transmission of

own debounceCounter.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

<span id="page-16-2"></span>**7.5.1 Pdelay Message Transmission**

• the Pdelay\_Resp message and

• the Pdelay\_Resp\_Follow\_Up message

• the Pdelay\_Req message

Ethernet

<span id="page-17-4"></span>**[SWS\_EthTSyn\_00200]** dIf Master and Time Slave transmit Pdelay\_Req for latency calculation with the cycle (refer to PRS\_TS\_00011 in [\[1,](#page-7-2) PRS Time Synchronization

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-57-0)

<span id="page-17-5"></span>**[SWS\_EthTSyn\_00201]** dIf Time Master and Time Slave transmit Pdelay\_Resp for latency calculation (refer to PRS\_TS\_00012 in [\[1,](#page-7-2) PRS Time Synchronization Protocol])

2. Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-57-0)

<span id="page-17-0"></span>**[SWS\_EthTSyn\_00013]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-41-6) with parameter [Result](#page-41-7) equal to E\_OK the egress time stamp shall be retrieved for t1 from the EthIf via EthIf\_GetEgressTimeStamp on egress of the Pdelay\_Req message, if

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware , in [\[2\]](#page-7-3)), the EthTSyn shall convert the egress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

<span id="page-17-2"></span>**[SWS\_EthTSyn\_00123]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-41-6) with parameter [Result](#page-41-7) equal to E\_OK the egress time stamp shall be retrieved for t1 from the StbM via StbM\_GetCurrentVirtualLocalTime on egress of the Pdelay\_Req message,

<span id="page-17-3"></span>**[SWS\_EthTSyn\_00159]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-41-6) with parameter [Result](#page-41-7) equal to E\_OK the egress timestamp shall be retrieved for t3 from the Eth If via EthIf\_EnableEgressTimeStamp on egress of the Pdelay\_Resp message, if

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware , in [\[2\]](#page-7-3)), the EthTSyn shall convert the egress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

<span id="page-17-1"></span>**[SWS\_EthTSyn\_00122]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-41-6) with parameter [Result](#page-41-7) equal to E\_OK the egress timestamp shall be retrieved for t3 from the StbM via StbM\_GetCurrentVirtualLocalTime on egress of Pdelay\_Resp message, if

18 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[EthTSynHardwareTimestampSupport](#page-57-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

if [EthTSynHardwareTimestampSupport](#page-57-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer

Protocol]), the following sequence shall be applied:

[HardwareTimestampSupport](#page-57-0) is set to TRUE

[HardwareTimestampSupport](#page-57-0) is set to TRUE

[EthTSynHardwareTimestampSupport](#page-57-0) is set to TRUE.

[EthTSynHardwareTimestampSupport](#page-57-0) is set to TRUE.

3. Trigger transmit request via EthIf\_Transmit

3. Trigger transmit request via EthIf\_Transmit.

c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20066\)](#page-13-1)*

c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20066\)](#page-13-1)*

the following sequence shall be applied:

Ethernet

<span id="page-18-2"></span>**[SWS\_EthTSyn\_00225]** dThe Time Master shall set responseOriginTimestamp

<span id="page-18-3"></span>**[SWS\_EthTSyn\_00014]** dIf [EthTSynGlobalTimePdelayRespEnable](#page-70-0) is set to TRUE, Time Master and Time Slave shall transmit Pdelay\_Resp\_Follow\_Up with the transmission timestamp of that messages as defined in [\[SWS\\_EthTSyn\\_00159\]](#page-17-3) as well as defined in [\[1,](#page-7-2) PRS Time Synchronization Protocol] chapter 11.1.2 "Propagation delay measurement" considering debounceCounter which represents a time offset

2. Trigger transmit request with the transmission timestamp of

<span id="page-18-6"></span>**[SWS\_EthTSyn\_00160]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) the ingress timestamp t2 shall be retrieved from the EthIf via EthIf\_GetIngressTimeStamp on ingress of the Pdelay\_Req message, if [EthTSynHardwareTimestampSupport](#page-57-0)

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware in [\[2\]](#page-7-3)), the EthTSyn shall convert the ingress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

<span id="page-18-5"></span>**[SWS\_EthTSyn\_00124]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) the ingress timestamp shall be retrieved for t2 from the StbM via StbM\_GetCurrentVirtual-LocalTime on ingress of Pdelay\_Req message, if [EthTSynHardwareTimestamp-](#page-57-0)

<span id="page-18-1"></span>**[SWS\_EthTSyn\_00224]** dThe Time Master shall set requestReceiptTimestamp

<span id="page-18-4"></span>**[SWS\_EthTSyn\_00049]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) the ingress time stamp shall be retrieved for t4 from the EthIf via EEthIf\_GetIngressTimeS-

19 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

(to be used in the Pdelay\_Resp message) to t2.c*[\(RS\\_TS\\_00034\)](#page-11-5)*

(for the Pdelay\_Resp\_Follow\_Up message) to t3.c*[\(RS\\_TS\\_00034\)](#page-11-5)*

1. Get a free transmission buffer via EthIf\_ProvideTxBuffer

between Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up.

[\[SWS\\_EthTSyn\\_00159\]](#page-17-3) via EthIf\_Transmit.

The detailed sequences of actions for the reception of

For that, the following sequence shall be applied:

<span id="page-18-0"></span>**7.5.2 Pdelay Message Reception**

• the Pdelay\_Req message

are given in [Figure](#page-49-1) [9.5,](#page-49-1) [Figure](#page-50-0) [9.6.](#page-50-0)

• the Pdelay\_Resp message and

• the Pdelay\_Resp\_Follow\_Up message

[Support](#page-57-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

is set to TRUE.

Ethernet

tamp on ingress of the Pdelay\_Resp message, if [EthTSynHardwareTimestamp-](#page-57-0)

If the StbM does not use the Ethernet controller as source for the Virtual Local Time (refer to parameter StbMLocalTimeHardware in [\[2\]](#page-7-3)), the EthTSyn shall convert the ingress time stamp to the Virtual Local Time as used in the StbM.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

<span id="page-19-5"></span>**[SWS\_EthTSyn\_00161]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) the ingress time stamp shall be retrieved for t4 on ingress of the Pdelay\_Resp message from the StbM via StbM\_GetCurrentVirtualLocalTime, if [EthTSynHardwareTimes-](#page-57-0)

Refer to chapter 5.3 Message format in [\[1,](#page-7-2) PRS Time Synchronization Protocol] for

Refer to chapter 5.3.1.1 Sync and Follow\_Up acc. to IEEE 802.1AS in [\[1,](#page-7-2) PRS Time

Refer to chapter 5.3.1.2 Sync and Follow\_Up acc. to AUTOSAR in [\[1,](#page-7-2) PRS Time

Refer to chapter 5.3.1.3 Follow\_Up Message Header [AUTOSAR] in [\[1,](#page-7-2) PRS Time

Refer to chapter 5.3.1.5 AUTOSAR TLV Sub-TLVs in [\[1,](#page-7-2) PRS Time Synchronization

20 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[Support](#page-57-0) is set to TRUE.

<span id="page-19-0"></span>**7.6 Message Format**

additional requirements.

Synchronization Protocol] .

Synchronization Protocol] .

Synchronization Protocol] .

Protocol] .

<span id="page-19-4"></span>**7.6.2.2 AUTOSAR TLV Sub-TLV's**

[tampSupport](#page-57-0) is set to FALSE.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

<span id="page-19-1"></span>**7.6.1 Sync and Follow\_Up acc. to IEEE 802.1AS**

<span id="page-19-2"></span>**7.6.2 Sync and Follow\_Up acc. to AUTOSAR**

<span id="page-19-3"></span>**7.6.2.1 Follow\_Up Message Header [AUTOSAR]**

Ethernet

**7.6.2.2.1 AUTOSAR TLV Sub-TLV: Time Secured**

chronization Protocol] .

Synchronization Protocol] .

DataType.userByte0 etc.).

DataType.userByte0 etc.).

Refer to chapter 5.3.1.6 AUTOSAR TLV Sub-TLV: Time Secured in [\[1,](#page-7-2) PRS Time Syn-

Refer to chapter 5.3.1.7 AUTOSAR TLV Sub-TLV: Status Secured in [\[1,](#page-7-2) PRS Time

<span id="page-20-0"></span>**[SWS\_EthTSyn\_00080]** dThe AUTOSAR Sub-TLV: UserData shall be mapped to the StbM\_UserDataType, whereas the User Byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to StbM\_User-

The UserDataLength shall be mapped to StbM\_UserDataType.StbM\_User-

<span id="page-20-3"></span>**[SWS\_EthTSyn\_00153]** dIf userByte0 is set to 0 the complete AUTOSAR Sub-TLV:

Refer to chapter 5.3.1.8 AUTOSAR TLV Sub-TLV: UserData Secured / Not Secured in

the corresponding AUTOSAR TLV Sub-TLV: OFS shall be mapped to the Follow\_Up

<span id="page-20-1"></span>**[SWS\_EthTSyn\_00086]** dIf a Offset Time Domain on Ethernet references a Synchronized Time Domain on Ethernet (refer to parameter StbMOffsetTimeBase in the StbM), the corresponding AUTOSAR TLV Sub-TLV: OFS shall be mapped to the Follow\_Up Message of that Synchronized Time Domain.c*[\(RS\\_TS\\_20061,](#page-13-2) [RS\\_TS\\_20062\)](#page-13-3)*

<span id="page-20-2"></span>**[SWS\_EthTSyn\_00087]** dThe User Data of the AUTOSAR Sub-TLV: OFS shall be mapped to the StbM\_UserDataType, whereas the byte number given in the message and by the StbM\_UserDataType shall match (UserByte\_0 mapped to StbM\_User-

The UserDataLength shall be mapped to StbM\_UserDataType.StbM\_User-

Refer to chapter 5.3.1.9 AUTOSAR TLV Sub-TLV: OFS Secured / Not Secured in [\[1,](#page-7-2)

21 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

UserData shall be excluded from the message.c*[\(RS\\_TS\\_20061,](#page-13-2) [RS\\_TS\\_20062\)](#page-13-3)*

**7.6.2.2.2 AUTOSAR TLV Sub-TLV: Status Secured / Not Secured**

**7.6.2.2.3 AUTOSAR TLV Sub-TLV: UserData Secured / Not Secured**

DataLength and vice versa.c*[\(RS\\_TS\\_20061,](#page-13-2) [RS\\_TS\\_20062\)](#page-13-3)*

[\[1,](#page-7-2) PRS Time Synchronization Protocol] for additional requirements.

**7.6.2.2.4 AUTOSAR TLV Sub-TLV: OFS Secured / Not Secured**

DataLength and vice versa.c*[\(RS\\_TS\\_20061,](#page-13-2) [RS\\_TS\\_20062\)](#page-13-3)*

PRS Time Synchronization Protocol] for additional requirements.

Message of that Synchronized Time Domain.

Ethernet

<span id="page-21-0"></span>**7.7 Acting as Time Master**

<span id="page-21-1"></span>**7.7.1 Message processing**

c*[\(RS\\_TS\\_20047,](#page-11-4) [RS\\_TS\\_20048\)](#page-12-0)*

Note: "earliest possible" means:

[Function](#page-42-4)).

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

Refer to chapter 5.6.2 Acting as Time Master in [\[1\]](#page-7-2) for additional requirements.

Refer to chapter 5.6.3.1 Message Processing in [\[1\]](#page-7-2) for additional requirements.

• Get a free transmission buffer via EthIf\_Provide\_TxBuffer

TS\_00016] in [\[1\]](#page-7-2)), the following sequence shall be applied:

[HardwareTimestampSupport](#page-57-0) is set to TRUE

StbM\_BusGetCurrentTime or StbM\_GetCurrentTime.

ment [PRS\_TS\_00016] is fulfilled.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

side the [EthTSyn\\_MainFunction](#page-42-4).

[HardwareTimestampSupport](#page-57-0) is set to TRUE.

Note: EthTSyn\_Egress\_Time\_Stamping is shown in [Figure](#page-48-1) [9.4](#page-48-1)

Note: EthTSyn Egress Time Stamping is shown in [Figure](#page-48-1) [9.4.](#page-48-1)

• Trigger transmit request via EthIf\_Transmit

<span id="page-21-2"></span>**[SWS\_EthTSyn\_00202]** dIf the Time Master transmits a Sync message (refer to [PRS\_

• The Global Time Tuple [T0;T0V LT ] shall be retrieved from the StbM via StbM\_- BusGetCurrentTime according to EthTSyn Egress Time Stamping.

• Activate the time stamping via EthIf\_EnableEgressTimeStamp if [EthTSyn-](#page-57-0)

Note: The timeBaseStatus can be read from StbM by StbM\_GetTimeBaseStatus,

<span id="page-21-3"></span>**[SWS\_EthTSyn\_00211]** dThe Time Master shall start cyclic transmission of Sync messages in the earliest possible [EthTSyn\\_MainFunction](#page-42-4) call once the protocol require-

• In the next [EthTSyn\\_MainFunction](#page-42-4), because GLOBAL\_TIME\_BASE is set out-

• In the current [EthTSyn\\_MainFunction](#page-42-4), when switching from immediate to cyclic transmission (because this decision is made inside the [EthTSyn\\_Main-](#page-42-4)

<span id="page-21-4"></span>**[SWS\_EthTSyn\_00127]** dOn invocation of [EthTSyn\\_TxConfirmation](#page-41-6) with parameter 'Result' equal to E\_OK the egress time stamp of the Sync message shall be retrieved via EthIf\_GetEgressTimeStamp from the EthIf and converted to the Virtual Local Time T2V LT according to EthTSyn\_Egress\_Time\_Stamping, if [EthTSyn-](#page-57-0)

22 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-22-0"></span>**[SWS\_EthTSyn\_00017]** dIf [EthTSynHardwareTimestampSupport](#page-57-0) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the following sequence shall be applied on invocation of [EthTSyn\\_TxConfirmation](#page-41-6) with parameter 'Result' equal to E\_OK or in the following

2. the current time of the Ethernet hardware counter shall be retrieved via EthIf\_- GetCurrentTime from the EthIf and converted to the Virtual Local Time

3. the current value of the Virtual Local Time of the Time Base shall be retrieved as

4. the preciseOriginTimestamp shall be calculated as T0 - (T3V LT - T2V LT ) +

Note: When using interrupt mode with interrupt nesting disabled, the EthTSyn does not need to explicitly establish a protection against interruptions in [EthTSyn\\_TxCon-](#page-41-6)

<span id="page-22-1"></span>**[SWS\_EthTSyn\_00188]** dIf [EthTSynHardwareTimestampSupport](#page-57-0) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the Time Base, the preciseOriginTimestamp shall be calculated as T0 + (T2V LT

<span id="page-22-2"></span>**[SWS\_EthTSyn\_00189]** dIf [EthTSynHardwareTimestampSupport](#page-57-0) is set to FALSE the preciseOriginTimestamp shall be calculated as T0 + (T4V LT - T0V LT ).c*[\(RS\\_-](#page-12-0)*

<span id="page-22-4"></span>**[SWS\_EthTSyn\_00204]** dThe Time Master shall consider the debounceCounter, which represents a time offset between Sync and Follow\_Up message, before trans-

<span id="page-22-5"></span>**[SWS\_EthTSyn\_00226]** dThe following parameters provided by the invocation of [EthTSyn\\_SetProtocolParam](#page-38-2) in argument protocolParam, shall be used by EthT-

<span id="page-22-3"></span>**[SWS\_EthTSyn\_00203]** dIf the Time Master transmits a Follow\_Up message (refer to

23 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[PRS\_TS\_00018] in [\[1\]](#page-7-2)), the following sequence shall be applied:

[EthTSyn\\_MainFunction](#page-42-4) call:

(T4V LT - T0V LT )

- T0V LT ).c*[\(RS\\_TS\\_20048\)](#page-12-0)*

T3V LT .

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

*[TS\\_20048\)](#page-12-0)*

1. Protect the following two steps against interruptions:

T4V LT via StbM\_GetCurrentVirtualLocalTime

[firmation](#page-41-6), because this is implicitly done by the controller.

mitting the Follow\_Up message.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

• cumulativeScaledRateOffset

• scaledLastGmFreqChange

• gmTimeBaseIndicator

• lastGmPhaseChange

c*[\(RS\\_TS\\_20069\)](#page-13-4)*

Syn for the next Follow\_Up information TLV message:

Ethernet

• Get a free transmission buffer via EthIf\_Provide\_TxBuffer

Syn\_00017] via EthIf\_Transmit

Refer to chapter 5.6.2.1.1 Frame Debouncing in [\[1\]](#page-7-2).

mission for each Time Base, where a Master Port belongs to.

• [EthTSynImmediateTimeSync](#page-73-0) is set to TRUE

StbM\_BusGetCurrentTime or StbM\_GetCurrentTime.

resp. timeBaseId has been changed

belonging to this Time Base.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

<span id="page-23-2"></span>**7.7.1.3 Immediate Time Synchronization**

<span id="page-23-0"></span>**7.7.1.1 Runtime Error detection**

<span id="page-23-1"></span>**7.7.1.2 Frame Debouncing**

changed.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

<span id="page-23-4"></span>**[SWS\_EthTSyn\_00135]** dIf

StbM, is set,

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

*[TS\\_20051\)](#page-12-1)*

• Trigger transmit request with the transmission timestamp of [SWS\_EthT-

<span id="page-23-5"></span>**[SWS\_EthTSyn\_00145]** dIf [EthTSynMasterSlaveConflictDetection](#page-57-1) is set to TRUE and if the Time Master receives a Sync message from another Time Master, it shall report a runtime error by calling Det\_ReportRuntimeError with error code ETHTSYN\_E\_TMCONFLICT and discard the received Sync message.c*[\(RS\\_-](#page-12-1)*

In addition to the standard cyclic message transmission, an immediate message transmission might be required. Depending on configuration, the EthTSyn module checks on each [EthTSyn\\_MainFunction](#page-42-4) call the necessity for a Timesync message trans-

<span id="page-23-3"></span>**[SWS\_EthTSyn\_00134]** dIf [EthTSynImmediateTimeSync](#page-73-0) is set to TRUE, EthT-Syn shall check within each [EthTSyn\\_MainFunction](#page-42-4) call by calling StbM\_Get-TimeBaseUpdateCounter if the returned timeBaseUpdateCounter has been

• and the timeBaseUpdateCounter[timeBaseId] for the updated Time Base

• and the GLOBAL\_TIME\_BASE bit within the timeBaseStatus, which is read from

EthTSyn shall trigger an immediate transmission of Time Synchronization messages

Note: The timeBaseStatus can be read from StbM by StbM\_GetTimeBaseStatus,

24 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

The debounceCounter as described in [section](#page-16-0) [7.4](#page-16-0) has always to be considered.

[SynCyclicMsgResumeTime](#page-72-1) shall be considered.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

Timesync PDU is transmitted asynchronously.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

Synchronization messages.c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20051\)](#page-12-1)*

omitted on this Ethernet controller.c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20051\)](#page-12-1)*

by sending a Sync.c*[\(RS\\_TS\\_20047\)](#page-11-4)*

<span id="page-24-0"></span>**7.7.2 Link State and Transmission Mode**

tion messages.c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20051\)](#page-12-1)*

<span id="page-24-1"></span>**7.7.3 Message Field Calculation and Assembling**

Refer to chapter 5.6.2.2.1 SGW Calculation in [\[1\]](#page-7-2).

requirements.

<span id="page-24-2"></span>**7.7.3.1 SGW Calculation**

<span id="page-24-3"></span>**[SWS\_EthTSyn\_00136]** dIf [EthTSynImmediateTimeSync](#page-73-0) is set to TRUE, [EthT-](#page-72-1)

<span id="page-24-4"></span>**[SWS\_EthTSyn\_00137]** d[EthTSynCyclicMsgResumeTime](#page-72-1) represents the timeout value of a cyclicMsgResumeCounter that shall be started when a Sync has been sent immediately, asynchronous to the cyclic transmission. The cyclicMsgResume-Counter shall be decremented on each invocation of [EthTSyn\\_MainFunction](#page-42-4) if no

<span id="page-24-5"></span>**[SWS\_EthTSyn\_00139]** dIf the cyclicMsgResumeCounter has reached a value equal or less than 0, EthTSyn shall resume cyclic Timesync message transmission

<span id="page-24-6"></span>**[SWS\_EthTSyn\_00019]** dA transceiver link state change (notification call of [EthT-](#page-42-5)[Syn\\_TrcvLinkStateChg](#page-42-5)) from ETHTRCV\_LINK\_STATE\_ACTIVE to ETHTRCV\_ LINK\_STATE\_DOWN resets the state machines for transmission and reception of Time

<span id="page-24-7"></span>**[SWS\_EthTSyn\_00020]** dA transceiver link state change (notification call of [EthT-](#page-42-5)[Syn\\_TrcvLinkStateChg](#page-42-5)) from ETHTRCV\_LINK\_STATE\_DOWN to ETHTRCV\_ LINK\_STATE\_ACTIVE (re-)starts the transmission and reception of Time Synchroniza-

<span id="page-24-8"></span>**[SWS\_EthTSyn\_00021]** dIf [EthTSyn\\_SetTransmissionMode](#page-38-3) is called and the parameter Mode equals ETHTSYN\_TX\_OFF, all transmit request from EthTSyn shall be

<span id="page-24-9"></span>**[SWS\_EthTSyn\_00022]** dIf [EthTSyn\\_SetTransmissionMode](#page-38-3) is called and the parameter Mode equals ETHTSYN\_TX\_ON, all transmit request from EthTSyn on this Ethernet controller shall be able to be transmitted.c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20051\)](#page-12-1)*

Refer to chapter 5.6.2.2 Message Field Calculation and Assembling in [\[1\]](#page-7-2) for additional

25 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

<span id="page-25-6"></span>**[SWS\_EthTSyn\_00199]** dThe Time Master shall get the Offset Time Base value from

<span id="page-25-5"></span>**[SWS\_EthTSyn\_00096]** dThe function Crc\_CalculateCRC8H2F as defined in [\[7\]](#page-8-6)

Refer to chapter 5.6.2.2.2 OFS Calculation in [\[1\]](#page-7-2) for additional requirements.

Refer to chapter 5.6.2.2.3 CRC Calculation in [\[1\]](#page-7-2) for additional requirements.

Refer to chapter 5.6.2.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[1\]](#page-7-2).

Refer to chapter 5.6.2.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[1\]](#page-7-2).

Refer to chapter 5.6.2.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[1\]](#page-7-2).

Refer to chapter 5.6.2.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[1\]](#page-7-2).

Refer to chapter 5.6.2.2.4: Sequence Counter (sequenceId) Calculation in [\[1,](#page-7-2) AUTOSAR Time Synchronization Protocol Specification] for additional requirements.

<span id="page-25-4"></span>**[SWS\_EthTSyn\_00104]** dFor each transmission of a Time Synchronization message,

26 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

shall be used to calculate the CRC if configured.c*[\(RS\\_TS\\_20061\)](#page-13-2)*

<span id="page-25-0"></span>**7.7.3.2 OFS Calculation**

<span id="page-25-1"></span>**7.7.3.3 CRC Calculation**

the StbM via StbM\_GetOffset.c*[\(RS\\_TS\\_20063\)](#page-13-5)*

**7.7.3.3.1 AUTOSAR TLV Sub-TLV: Time Secured**

**7.7.3.3.2 AUTOSAR TLV Sub-TLV: Status secured**

**7.7.3.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

**7.7.3.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

<span id="page-25-2"></span>**7.7.3.4 Sequence Counter (sequenceId) Calculation**

the EthTSyn module shall assemble the message as follows:

<span id="page-25-3"></span>**7.7.3.5 Message Assembling**

Ethernet

• If Sync: Calculate Message Header

Header inclusive correctionField

• If Follow\_Up: Calculate IEEE TLV

<span id="page-26-0"></span>**7.8 Acting as Time Slave**

<span id="page-26-1"></span>**7.8.1 Message processing**

is set to TRUE.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

T2V LT = T1V LT )

directly afterwards:

• The Sync reception delay TSRD shall be set to 0

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

cessing.

Time Base:

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

applied:

• If Follow\_Up: Calculate Follow\_Up.preciseOriginTimestamp and Message

• If Follow\_Up: Calculate AUTOSAR TLV (configuration dependent)

• Copy all data to the appropriate position within the related message

Refer to chapter 5.6.3 Acting as Time Slave in [\[1\]](#page-7-2) for additional requirements.

Additional content to this chapter can be found in [\[1\]](#page-7-2) in chapter 5.6.3.1 Message Pro-

<span id="page-26-2"></span>**[SWS\_EthTSyn\_00128]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) the ingress time stamp shall be retrieved for the Sync message via EthIf\_GetIngressTimeStamp from the EthIf and converted to the Virtual Local Time T1V LT according to EthTSyn Ingress Time Stamping, if [EthTSynHardwareTimestampSupport](#page-57-0)

Note: EthTSyn Ingress Time Stamping is shown in [Figure](#page-49-1) [9.5](#page-49-1) and [Figure](#page-50-0) [9.6](#page-50-0)

<span id="page-26-3"></span>**[SWS\_EthTSyn\_00138]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) for the Sync message and if [EthTSynHardwareTimestampSupport](#page-57-0) is set to TRUE and if the StbM does use the Ethernet hardware counter as Virtual Local Time Source for the

• The T2V LT part of the Rx Time Tuple shall be set to the value of T1V LT (i.e.,

<span id="page-26-4"></span>**[SWS\_EthTSyn\_00180]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4) and if [EthT-](#page-57-0)[SynHardwareTimestampSupport](#page-57-0) is set to FALSE the following sequence shall be

• Immediately establish a protection against interruptions and run the next step

27 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**–** Calculate CRC (configuration dependent)

Ethernet

• Retrieve the reference time T1V LT for the Sync message via StbM\_GetCur-

The T2V LT part of the Rx Time Tuple shall be set to the value of T1V LT (i.e., T2V LT =

Note: Immediately protecting against interruptions means that there shall be no frame checks before. If called in context of the Rx interrupt with interrupt nesting disabled, protection against interruptions is implicitly done by the controller. Once the interrupts are locked, it is ok to check whether the received message is a Sync message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., SC validation) shall be done before taking the snapshot. Once the snapshot has been taken it is ok to remove the protection against interruptions and to make the necessary validations. This means that a snapshot of the Virtual Local Time shall be taken even

<span id="page-27-1"></span>**[SWS\_EthTSyn\_00190]** dOn invocation of [EthTSyn\\_RxIndication](#page-40-4), a reference time shall be retrieved on reception of the Sync message if [EthTSynHardware-](#page-57-0)[TimestampSupport](#page-57-0) is set to TRUE and if the StbM does not use the Ethernet hardware counter as Virtual Local Time Source for the Time Base by applying the following

• the current time of the Ethernet hardware counter shall be retrieved via EthIf\_- GetCurrentTime from the EthIf and converted to the Virtual Local Time

• the current value of the Virtual Local Time of the Time Base shall be retrieved as

<span id="page-27-0"></span>**[SWS\_EthTSyn\_00052]** dFor a valid Follow\_Up message a new Rx Time Tuple [T2;T2V LT ] shall be calculated and forwarded to the StbM module via StbM\_Bus-SetGlobalTime, according to EthTSyn Ingress Time Stamping, where T2 is

28 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• the Sync reception delay TSRD shall be calculated as T3V LT - T1V LT

if the succeeding validations fail and thus making the snapshot superfluous.

• Protect the following two steps against interruptions:

T2V LT via StbM\_GetCurrentVirtualLocalTime

rentVirtualLocalTime from the StbM

T1V LT ). The Sync reception delay TSRD shall be set to 0.

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

sequence:

T3V LT

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

• preciseOriginTimestamp,

• the Sync reception delay TSRD.

• correctionField,

• Pdelay and

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

the sum of:

• The protection against interruptions may be removed now.

Ethernet

Note: The Pdelay value is not influenced significantly by a RateRatio acc to [\[4\]](#page-8-3) Note-2

Note: EthTSyn Ingress Time Stamping is shown in [Figure](#page-49-1) [9.5](#page-49-1) and [Figure](#page-50-0) [9.6.](#page-50-0)

**Figure 7.1: Rx message processing**

<span id="page-28-1"></span>**[SWS\_EthTSyn\_00150]** dOn an invocation of StbM\_BusSetGlobalTime the current Pdelay value shall be passed by the parameter measureDataPtr->PathDelay.c*[\(RS\\_-](#page-13-6)*

<span id="page-28-0"></span>**[SWS\_EthTSyn\_00129]** dWhen providing a new Global Time tuple to the StbM via StbM\_BusSetGlobalTime, EthTSyn shall set the SYNC\_TO\_GATEWAY bit in time BaseStatus (structure member, which is referenced by the parameter timeStampPtr), according to the SGW value (refer to [PRS\_TS\_00156]). The remaining status bits

<span id="page-28-2"></span>**[SWS\_EthTSyn\_00227]** dOn invocation of [EthTSyn\\_GetProtocolParam](#page-39-3) EthTSyn shall return the following values received in the latest Follow\_Up information TLV via

Member protocolType of argument protocolParam shall be set to STBM\_TIMESYNC\_

29 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

of chapter 11.2.15.2.4 "computePropTime():".

*[TS\\_20058\)](#page-13-6)*

shall be set to 0.c*[\(RS\\_TS\\_20051\)](#page-12-1)*

• cumulativeScaledRateOffset

• scaledLastGmFreqChange

• gmTimeBaseIndicator

• lastGmPhaseChange

ETHERNETc*[\(RS\\_TS\\_20069\)](#page-13-4)*

argument protocolParam:

Ethernet

<span id="page-29-5"></span>**[SWS\_EthTSyn\_00146]** dIf [EthTSynMasterSlaveConflictDetection](#page-57-1) is set to TRUE and if the Time Slave receives a Sync frame with different sourcePortIdentity (i.e., different MAC addresses), it shall report a runtime error by calling Det\_ReportRuntimeError with error code ETHTSYN\_E\_TSCONFLICT and discard the re-

Additional content to this chapter can be found in [\[1\]](#page-7-2) in chapter 5.6.3.2 Message Field

<span id="page-29-7"></span>**[SWS\_EthTSyn\_00198]** dThe Time Slave shall forward the new Offset Time to the StbM via StbM\_BusSetGlobalTime (as calculated according to [PRS\_TS\_00110]),

<span id="page-29-6"></span>**[SWS\_EthTSyn\_00111]** dThe function Crc\_CalculateCRC8H2F as defined in [\[7\]](#page-8-6)

Refer to chapter 5.6.3.2.2 OFS Calculation in [\[1\]](#page-7-2) for additional requirements.

Refer to chapter 5.6.3.2.3 CRC Calculation in [\[1\]](#page-7-2) for additional requirements.

Refer to chapter 5.6.3.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured in [\[1\]](#page-7-2).

Refer to chapter 5.6.3.2.3.2 AUTOSAR TLV Sub-TLV: Status secured in [\[1\]](#page-7-2).

30 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

shall be used to calculate the CRC if configured.c*[\(RS\\_TS\\_20061\)](#page-13-2)*

**7.8.2.3.1 AUTOSAR TLV Sub-TLV: Time Secured**

**7.8.2.3.2 AUTOSAR TLV Sub-TLV: Status secured**

<span id="page-29-0"></span>**7.8.1.1 Runtime Error detection**

ceived Sync frame.c*[\(RS\\_TS\\_20051\)](#page-12-1)*

Validation and Disassembling.

<span id="page-29-2"></span>**7.8.2.1 SGW Calculation**

<span id="page-29-3"></span>**7.8.2.2 OFS Calculation**

<span id="page-29-4"></span>**7.8.2.3 CRC Validation**

<span id="page-29-1"></span>**7.8.2 Message Field Validation and Disassembling**

Refer to chapter 5.6.3.2.1 SGW Calculation in [\[1\]](#page-7-2).

if successfully validated.c*[\(RS\\_TS\\_20063\)](#page-13-5)*

Ethernet

**7.8.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured**

**7.8.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured**

<span id="page-30-0"></span>**7.8.2.4 Sequence Counter (sequenceId) Validation**

**7.8.2.4.1 Sequence Counter (sequenceId) Validation**

Refer to chapter 5.6.3.2.5 Message Disassembling in [\[1\]](#page-7-2).

[TimeValidationSupport](#page-59-0) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-11-5)*

• [EthTSynTimeValidationSupport](#page-59-0) is enabled and

<span id="page-30-1"></span>**7.8.2.5 Message Disassembling**

<span id="page-30-2"></span>**7.9 Time Recording**

<span id="page-30-5"></span>**[SWS\_EthTSyn\_00213]** dIf

*[00034\)](#page-11-5)*

TSyn\_00213])

<span id="page-30-3"></span>**7.9.1 Time Validation**

Refer to chapter 5.6.3.2.3.3 AUTOSAR TLV Sub-TLV: UserData secured in [\[1\]](#page-7-2).

Refer to chapter 5.6.3.2.3.4 AUTOSAR TLV Sub-TLV: OFS secured in [\[1\]](#page-7-2).

Time Synchronization Protocol Specification[\[1\]](#page-7-2) for additional requirements.

Time Synchronization Protocol Specification[\[1\]](#page-7-2) for additional requirements.

Refer to chapter 5.6.3.2.4: Sequence Counter (sequenceId) Validation in AUTOSAR

Refer to chapter 5.6.3.2.4: Sequence Counter (sequenceId) Validation in AUTOSAR

<span id="page-30-4"></span>**[SWS\_EthTSyn\_00212]** dThe EthTSyn shall support Time Validation, if [EthTSyn-](#page-59-0)

EthTSyn shall do time recording for Time Validation for that Time Domainc*[\(RS\\_TS\\_-](#page-11-5)*

<span id="page-30-6"></span>**[SWS\_EthTSyn\_00214]** dIf time recording for Time Validation is enabled for a Master Port Domain of a Time Domain (refer to [SWS\_EthTSyn\_00212] and [SWS\_Eth

31 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• [EthTSynEnableTimeValidation](#page-66-0) for the Time Domain is enabled,

Ethernet

the EthTSyn shall call StbM\_EthSetMasterTimingData upon successful transmis-

<span id="page-31-2"></span>**[SWS\_EthTSyn\_00215]** dUpon invocation of StbM\_EthSetMasterTimingData (re-

• the Virtual Local Time T2V LT sampled on egress of the Sync message (refer to

• the preciseOriginTimestamp as copied to the Follow\_Up message and

• time recording for Time Validation is enabled for a Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetSlaveTimingData upon successful reception of a

StbM\_EthSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.c

Note: StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[2\]](#page-7-3)), which is required by StbM\_EthSetSlaveTimingData).

<span id="page-31-1"></span>**[SWS\_EthTSyn\_00217]** dUpon invocation of StbM\_EthSetSlaveTimingData

• the Virtual Local Time T1V LT sampled on ingress of the Sync message (refer to

• the sourcePortIdentity received in the Follow\_Up message and

• the preciseOriginTimestamp received in the Follow\_Up message

32 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• the correctionField received in the Follow\_Up message and

fer to [SWS\_EthTSyn\_00214]) the EthTSyn shall pass the following parameters

• the sourcePortIdentity as sent in the Sync message and

• the correctionField as copied to the Follow\_Up message

sion of a Sync message (refer to EthTSyn TimesyncSequence)

Note: EthTSyn TimesyncSequence is shown in [Figure](#page-46-1) [9.2](#page-46-1)

• the sequenceId of the sent Sync message,

by the parameter measureDataPtr.c*[\(RS\\_TS\\_20048\)](#page-12-0)*

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

FollowUp message (refer to EthTSyn TimesyncSequence)

Note: EthTSyn TimesyncSequence is shown in [Figure](#page-46-1) [9.2](#page-46-1)

• the sequenceId received in the Follow\_Up message,

• EthTSyn is configured as Time Slave for that Time Domain

[SWS\_EthTSyn\_00127]),

EthTSyn shall pass following values

[SWS\_EthTSyn\_00128]),

<span id="page-31-0"></span>**[SWS\_EthTSyn\_00216]** dIf

*[\(RS\\_TS\\_00034\)](#page-11-5)*

(refer to [SWS\_EthTSyn\_00188])

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

Ethernet

• the current value of the Pdelay

shall be passed as 0.c*[\(RS\\_TS\\_00034\)](#page-11-5)*

<span id="page-32-1"></span>**[SWS\_EthTSyn\_00218]** dIf

instances in Global Time.

<span id="page-32-2"></span>**[SWS\_EthTSyn\_00219]** dIf

<span id="page-32-0"></span>**7.9.1.1 Recording of Pdelay Measurement**

to EthTSyn PdelaySequence).c*[\(RS\\_TS\\_00034\)](#page-11-5)*

Note: EthTSyn PdelaySequence is shown in [Figure](#page-47-1) [9.3](#page-47-1)

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

• EthTSyn is configured as Time Master for that Time Domain

message (refer to EthTSyn PdelaySequence).c*[\(RS\\_TS\\_00034\)](#page-11-5)*

• the sequenceId of the received Pdelay\_Req message and

Note: EthTSyn PdelaySequence is shown in [Figure](#page-47-1) [9.3](#page-47-1)

The struct members

to the function by the parameter measureDataPtr.

• measureDataPtr->referenceLocalTimestamp and

Note: The EthTSyn passes 0 to avoid undefined values. The StbM will calculate the structure members referenceLocalTimestamp and referenceGlobalTimestamp based

• time recording for Time Validation is enabled for a Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_BusGetCurrentTime to retrieve a Time Tuple [TrefP DResponder; TV LT\_refP DResponder] before sending the Pdelay\_Resp message (refer

Note: The Time Tuple [TrefP DResponder; TV LT\_refP DResponder] will be used for coherent conversion of t2 or requestReceiptTimestamp and t3 or responseOrigin-Timestamp into Global Time values, i.e., of instances in Virtual Local Time values into

• time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetPdelayResponderData after the current Pdelay measurement is finished, i.e., upon transmission of the Pdelay\_Resp\_Follow\_Up

<span id="page-32-3"></span>**[SWS\_EthTSyn\_00220]** dThe Time Master shall pass the following parameters

• the sourcePortIdentity of the received Pdelay\_Req message,

33 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• measureDataPtr->referenceGlobalTimestamp

on the Synclocal Time Tuple (refer to SWS\_StbM\_00471 in [\[2\]](#page-7-3)).

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

• EthTSyn is configured as Time Master for that Time Domain

Ethernet

• the sourcePortIdentity of the sent Pdelay\_Resp message

• t3 (refer to [SWS\_EthTSyn\_00159], [SWS\_EthTSyn\_00122]) and

• the sampled reference Time Tuple [TrefP DResponder; TV LT\_refP DResponder] (refer to

to StbM\_EthSetPdelayResponderData upon invocation by the parameter measure

<span id="page-33-2"></span>**[SWS\_EthTSyn\_00223]** dIf time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_EthTSyn\_00212] and [SWS\_EthTSyn\_00213]), the Time Slave shall call StbM\_BusGetCurrentTime to retrieve a Time Tuple [TrefP DInitiator; TV LT\_refP DInitiator] before sending the pDelay\_Req message (refer to EthTSyn

Note: The Time Tuple Tuple [TrefP DInitiator; TV LT\_refP DInitiator] will be used for coherent

• time recording for Time Validation is enabled for the Time Domain (refer to [SWS\_

EthTSyn shall call StbM\_EthSetPdelayInitiatorData after the current Pdelay measurement is finished, i.e., upon reception of the Pdelay\_Resp\_Follow\_Up mes-

<span id="page-33-1"></span>**[SWS\_EthTSyn\_00222]** dThe Time Slave shall pass the following parameters

• the sourcePortIdentity of the received Pdelay\_Resp message

• the requestReceiptTimestamp from the Pdelay\_Resp message,

• the responseOriginTimestamp from the Pdelay\_Resp\_Follow\_Up mes-

• the sampled reference Time Tuple [TrefP DInitiator; TV LT\_refP DInitiator] (refer

34 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

• the sourcePortIdentity of the sent Pdelay\_Req message,

conversion of t1 and t4 from Virtual Local Time values into Global Time values.

Note: EthTSyn PdelaySequence is shown in [Figure](#page-47-1) [9.3](#page-47-1)

EthTSyn\_00212] and [SWS\_EthTSyn\_00213]) and

sage (refer to EthTSyn PdelaySequence ).c*[\(RS\\_TS\\_00034\)](#page-11-5)*

• the sequenceId of the sent Pdelay\_Req message,

• t1 (refer to [SWS\_EthTSyn\_00013]),

t4 (refer to [SWS\_EthTSyn\_00049] ),

[SWS\_EthTSyn\_00223])

sage,

Note: EthTSyn PdelaySequence is shown in [Figure](#page-47-1) [9.3](#page-47-1)

• EthTSyn is configured as Time Slave for that Time Domain

• t2 (refer to [SWS\_EthTSyn\_00160], [SWS\_EthTSyn\_00124])

[SWS\_EthTSyn\_00218])

PdelaySequence).c*[\(RS\\_TS\\_00034\)](#page-11-5)*

DataPtr.c*[\(RS\\_TS\\_00034\)](#page-11-5)*

<span id="page-33-0"></span>**[SWS\_EthTSyn\_00221]** dIf

Ethernet

to StbM\_EthSetPdelayInitiatorData upon invocation by the parameter mea-

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-34-3"></span>**[SWS\_EthTSyn\_00029]** dOn errors and exceptions, the EthTSyn module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20051,](#page-12-1)*

The detection of development errors is configurable (refer [EthTSynDevErrorDe-](#page-55-0)

*Type of error Related error code Error value* API service used in un-initialized state ETHTSYN\_E\_UNINIT 0x20 EthTSyn initialization failed ETHTSYN\_E\_INIT\_FAILED 0x21 API called with invalid controller index ETHTSYN\_E\_CTRL\_IDX 0x22 API called with invalid pointer ETHTSYN\_E\_PARAM\_POINTER 0x23 API called with invalid parameter ETHTSYN\_E\_PARAM 0x24

*Type of error Related error code Error value* Time Master conflict ETHTSYN\_E\_TMCONFLICT 0x01 Time Slave conflict ETHTSYN\_E\_TSCONFLICT 0x02

35 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

c*[\(SRS\\_BSW\\_00337,](#page-14-6) [SRS\\_BSW\\_00385,](#page-14-7) [SRS\\_BSW\\_00323\)](#page-14-5)*

sureDataPtr.c*[\(RS\\_TS\\_00034\)](#page-11-5)*

<span id="page-34-0"></span>**7.10 Error Classification**

the respective subsections below.

<span id="page-34-1"></span>**7.10.1 Development Errors**

<span id="page-34-4"></span>**[SWS\_EthTSyn\_00030]** d

<span id="page-34-2"></span>**7.10.2 Runtime Errors**

<span id="page-34-5"></span>**[SWS\_EthTSyn\_00144]** d

c*[\(SRS\\_BSW\\_00385\)](#page-14-7)*

BSW modules.

*[SRS\\_BSW\\_00323\)](#page-14-5)*

[tect](#page-55-0)).

Ethernet

<span id="page-35-0"></span>**7.10.3 Transient Faults**

No Transient Faults defined.

<span id="page-35-1"></span>**7.10.4 Production Errors**

No Production Errors defined.

<span id="page-35-3"></span>**8 API specification**

<span id="page-35-5"></span>**8.1.1 Imported types**

<span id="page-35-6"></span>**[SWS\_EthTSyn\_00031]** d

<span id="page-35-4"></span>**8.1 API**

Eth

StbM

<span id="page-35-2"></span>**7.10.5 Extended Production Errors**

No Extended Production Errors defined.

In this section all types included from the following modules are listed:

Eth\_GeneralTypes.h Eth\_BufIdxType Eth\_GeneralTypes.h Eth\_DataType Eth\_GeneralTypes.h Eth\_FrameType

Eth\_GeneralTypes.h Eth\_TimeStampQualType

Rte\_StbM\_Type.h StbM\_EthTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_EthTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_PdelayInitiatorMeasurementType Rte\_StbM\_Type.h StbM\_PdelayResponderMeasurementType

Eth\_GeneralTypes.h Eth\_TimeStampType

Rte\_StbM\_Type.h StbM\_PortIdType

Rte\_StbM\_Type.h StbM\_ProtocolParamType

Rte\_StbM\_Type.h StbM\_TimeStampShortType 5

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType

36 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

*Module Header File Imported Type* ComStack\_Types ComStack\_Types.h BufReq\_ReturnType

EthSwt Eth\_GeneralTypes.h EthSwt\_MgmtInfoType EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType Ethernet

4

Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeSyncType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType StbM.h StbM\_VirtualLocalTimeType

Std\_Types.h Std\_VersionInfoType

*Description* This is the base type for the configuration of the Global Time Synchronization over Ethernet. A

*Range* ETHTSYN\_TX\_OFF 0x00 Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

ETHTSYN\_TX\_ON 0x01 Transmission Enabled

37 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

pointer to an instance of this structure will be used in the initialization of the Global Time Synchronization over Ethernet. The content of this structure is defined in chapter 10 Configuration

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

implementation specific *Type* –

specification.

<span id="page-36-2"></span>**8.1.2.2 EthTSyn\_TransmissionModeType**

*Name* EthTSyn\_TransmissionModeType

*Comment* –

c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20059\)](#page-13-7)*

<span id="page-36-1"></span>**8.1.2.1 EthTSyn\_ConfigType**

*Name* EthTSyn\_ConfigType

<span id="page-36-0"></span>**8.1.2 Type definitions**

<span id="page-36-3"></span>**[SWS\_EthTSyn\_00032]** d

*Kind* Structure

*Available via* EthTSyn.h

<span id="page-36-4"></span>**[SWS\_EthTSyn\_00033]** d

*Kind* Enumeration

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

*Elements*

Ethernet

<span id="page-37-0"></span>**8.1.3 Function definitions**

<span id="page-37-1"></span>**8.1.3.1 EthTSyn\_Init**

<span id="page-37-4"></span>**[SWS\_EthTSyn\_00035]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

<span id="page-37-2"></span>**8.1.3.2 EthTSyn\_GetVersionInfo**

*Service Name* EthTSyn\_GetVersionInfo

**)**

<span id="page-37-3"></span>**8.1.3.3 EthTSyn\_SetTransmissionMode**

<span id="page-37-5"></span>**[SWS\_EthTSyn\_00036]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

<span id="page-37-6"></span>**[SWS\_EthTSyn\_00039]** d

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

*Available via* EthTSyn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* EthTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthTSyn\_Init **(**

**)**

c*[\(RS\\_TS\\_20048\)](#page-12-0)* See section [7.1.1](#page-14-2) for details.

*Syntax* void EthTSyn\_GetVersionInfo **(**

*Description* Returns the version information of this module.

<span id="page-37-7"></span>const EthTSyn\_ConfigType**\*** configPtr

*Parameters (in)* configPtr Pointer to selected configuration structure

<span id="page-37-8"></span>Std\_VersionInfoType**\*** versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

38 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

*Description* This function initializes the Time Synchronization over Ethernet.

Ethernet

*Service Name* EthTSyn\_SetTransmissionMode

**)**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

following reasons:

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void EthTSyn\_SetTransmissionMode **(** uint8 CtrlIdx,

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

*Syntax* Std\_ReturnType EthTSyn\_SetProtocolParam **(**

*Parameters (in)* timeBaseId ID of the synchronized time base

• Mode is invalid (ETHTSYN\_E\_PARAM)

c*[\(SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00337\)](#page-14-6)*

<span id="page-38-0"></span>**8.1.3.4 EthTSyn\_SetProtocolParam**

*Service Name* EthTSyn\_SetProtocolParam

**)**

**[SWS\_EthTSyn\_00330]** d

*Service ID [hex]* 0xa

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* CtrlIdx Index of the Ethernet controller

*Description* This API is used to turn on and off the TX capabilities of the EthTSyn.

<span id="page-38-3"></span>EthTSyn\_TransmissionModeType Mode

Mode ETHTSYN\_TX\_OFF ETHTSYN\_TX\_ON

<span id="page-38-1"></span>**[SWS\_EthTSyn\_00172]** dThe function EthTSyn\_SetTransmissionMode() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_ EthTSyn\_00002 : ) is set to TRUE) and if function call has failed because of the

> <span id="page-38-2"></span>StbM\_SynchronizedTimeBaseType timeBaseId, const StbM\_ProtocolParamType**\*** protocolParam

> > 5

39 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

protocolParam structure with Follow\_Up information TLV parameters

Ethernet

4

*Description* This API is used to set FollowUp information TLV parameters of a Follow\_Up message prior

<span id="page-39-1"></span>**[SWS\_EthTSyn\_00228]** dThe function EthTSyn\_SetProtocolParam() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

• timeBaseId does not belong to a Time Base, which is mapped to a Time Domain

• protocolParam is NULL (Development Error: ETHTSYN\_E\_PARAM\_POINTER)

with ID 0 ..15 in EthTSyn (Development Error: ETHTSYN\_E\_PARAM)

<span id="page-39-3"></span>StbM\_SynchronizedTimeBaseType timeBaseId, StbM\_ProtocolParamType**\*** protocolParam

*Parameters (out)* protocolParam structure to store received Follow\_Up information TLV parameters

<span id="page-39-2"></span>**[SWS\_EthTSyn\_00229]** dThe function EthTSyn\_GetProtocolParam() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

40 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

*Description* This API is used to read FollowUp information TLV parameters from received Follow\_Up

E\_NOT\_OK: failed

E\_NOT\_OK: failed

transmission. The API is called within StbM\_SetBusProtocolParam which provides the content

*Return value* Std\_ReturnType E\_OK: successful

*Available via* EthTSyn.h

c*[\(SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00337\)](#page-14-6)*

<span id="page-39-0"></span>**8.1.3.5 EthTSyn\_GetProtocolParam**

*Service Name* EthTSyn\_GetProtocolParam

**)**

*Syntax* Std\_ReturnType EthTSyn\_GetProtocolParam **(**

*Parameters (in)* timeBaseId ID of the synchronized time base

*Return value* Std\_ReturnType E\_OK: successful

message.

**[SWS\_EthTSyn\_00331]** d

*Service ID [hex]* 0xb

*Parameters (inout)* None

*Available via* EthTSyn.h

c*()*

reasons:

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

reasons:

of the structure protocolParam.

Ethernet

• timeBaseId does not belong to a Time Base, which is mapped to a Time Domain

• protocolParam is NULL (Development Error: ETHTSYN\_E\_PARAM\_POINTER)

with ID 0 ..15 in EthTSyn (Development Error: ETHTSYN\_E\_PARAM)

c*[\(SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00337\)](#page-14-6)*

This is a list of functions provided for other modules.

<span id="page-40-0"></span>**8.1.4 Call-back notifications**

<span id="page-40-1"></span>**8.1.4.1 EthTSyn\_RxIndication**

*Service Name* EthTSyn\_RxIndication

*Syntax* void EthTSyn\_RxIndication **(**

**)**

<span id="page-40-4"></span>uint8 CtrlIdx,

Eth\_FrameType FrameType, boolean IsBroadcast, const uint8**\*** PhysAddrPtr, const uint8**\*** DataPtr, uint16 LenByte

CtrlIdx Index of the Ethernet controller FrameType frame type of received Ethernet frame

LenByte Length of received data.

*Description* By this API service the EthTSyn gets an indication and the data of a received frame.

<span id="page-40-3"></span>**[SWS\_EthTSyn\_00041]** dThe callback function EthTSyn\_RxIndication() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_ EthTSyn\_00002 : ) is set to TRUE) and if the function call has failed because of the

41 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

IsBroadcast Parameter to indicate a broadcast frame which can be ignored as gPTP works over Multicast domain PhysAddrPtr pointer to Physical source address (MAC address in network byte order) of received Ethernet frame DataPtr Pointer to payload of the received Ethernet frame (i.e. Ethernet header is not provided).

<span id="page-40-2"></span>**[SWS\_EthTSyn\_00040]** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

following reasons:

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant Ethernet

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

c*[\(SRS\\_BSW\\_00337,](#page-14-6) [SRS\\_BSW\\_00323\)](#page-14-5)*

<span id="page-41-0"></span>**8.1.4.2 EthTSyn\_TxConfirmation**

*Service Name* EthTSyn\_TxConfirmation

**)**

*Reentrancy* Non Reentrant Dont care

*Syntax* void EthTSyn\_TxConfirmation **(**

<span id="page-41-6"></span>uint8 CtrlIdx,

*Description* Confirms the transmission of an Ethernet frame

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

c*[\(SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00337\)](#page-14-6)*

*[\(SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00337\)](#page-14-6)*

<span id="page-41-1"></span>**8.1.4.3 EthTSyn\_TrcvLinkStateChg**

<span id="page-41-3"></span>**[SWS\_EthTSyn\_00043]** d

Eth\_BufIdxType BufIdx, Std\_ReturnType Result

CtrlIdx Index of the Ethernet controller within the context of the Ethernet

<span id="page-41-7"></span>Result E\_OK: The transmission was successful, E\_NOT\_OK: The transmission failed.

Interface

<span id="page-41-4"></span>**[SWS\_EthTSyn\_00175]** dThe function EthTSyn\_TxConfirmation() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

<span id="page-41-5"></span>**[SWS\_EthTSyn\_00176]** dOn invocation of EthTSyn\_TxConfirmation() with parameter 'Result' equal to E\_NOT\_OK the process of collection of synchronized time distribution shall be aborted and all intermediate result variables shall be reset to default value.c

42 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

BufIdx Index of the buffer resource

<span id="page-41-2"></span>**[SWS\_EthTSyn\_00042]** d

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* EthTSyn.h

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

reasons:

*Parameters (in)*

*Sync/Async* Synchronous

• DataPtr or PhysAddrPtr is invalid (ETHTSYN\_E\_PARAM\_POINTER)

Ethernet

*Service Name* EthTSyn\_TrcvLinkStateChg

**)**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* EthTSyn.h

<span id="page-42-0"></span>**8.1.5 Scheduled functions**

<span id="page-42-1"></span>**8.1.5.1 EthTSyn\_MainFunction**

*Service Name* EthTSyn\_MainFunction

*Syntax* void EthTSyn\_MainFunction **(** void **)**

<span id="page-42-2"></span>**[SWS\_EthTSyn\_00044]** d

*Service ID [hex]* 0x09

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

reasons:

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType EthTSyn\_TrcvLinkStateChg **(** uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the Ethernet controller

*Return value* Std\_ReturnType E\_OK: successful

• CtrlIdx is invalid (ETHTSYN\_E\_CTRL\_IDX)

c*[\(SRS\\_BSW\\_00323,](#page-14-5) [SRS\\_BSW\\_00337\)](#page-14-6)*

Follow\_Up sequences

<span id="page-42-5"></span>EthTrcv\_LinkStateType TrcvLinkState

TrcvLinkState ETHTRCV\_LINK\_STATE\_DOWN ETHTRCV\_LINK\_STATE\_

ACTIVE

*Description* Allows resetting state machine in case of unexpected Link loss to avoid inconsistent Sync and

<span id="page-42-3"></span>**[SWS\_EthTSyn\_00174]** dThe function EthTSyn\_TrcvLinkStateChg() shall inform the DET, if development error detection is enabled (EthTSynDevErrorDetect (ECUC\_Eth TSyn\_00002 : ) is set to TRUE) and if function call has failed because of the following

The Basic Software Scheduler directly calls these functions. The following functions shall have no return value and no parameters. All functions shall be non-reentrant.

<span id="page-42-4"></span>5

43 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

E\_NOT\_OK: failed

Ethernet

4

<span id="page-43-3"></span>**[SWS\_EthTSyn\_00045]** dThe frequency of invocations of EthTSyn\_MainFunction() is determined by the configuration parameter EthTSynMainFunctionPeriod (ECUC\_Eth

This section defines all interfaces that are required to fulfill an optional functionality of

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

EthIf\_EnableEgressTimeStamp EthIf.h Activates egress time stamping on a dedicated

EthIf\_GetCurrentTime EthIf.h Returns a time value out of the HW registers

5

44 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Det\_ReportError Det.h Service to report development errors.

Polynomial 0x2F on Crc\_Length

design.

filled with 0.

been configured then this callout shall be called.

message object. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is always "time stamped" by network

according to the capability of the HW. Is the HW resolution is lower than the Eth\_TimeStampType resolution resp. range, the remaining bits will be

Important Note: EthIf\_GetCurrentTime may be

called within an exclusive area.

*Description* Main function for cyclic call / resp. Sync, Follow\_Up and Pdelay\_Req transmissions

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

*Available via* EthTSyn\_SchM.h

TSyn\_00012 : ).c*[\(RS\\_TS\\_20048\)](#page-12-0)*

<span id="page-43-0"></span>**8.1.6 Expected Interfaces**

<span id="page-43-1"></span>**8.1.6.1 Mandatory Interfaces**

<span id="page-43-2"></span>**8.1.6.2 Optional Interfaces**

<span id="page-43-4"></span>**[SWS\_EthTSyn\_00047]** d

the module.

There are no mandatory interfaces defined.

c*[\(RS\\_TS\\_20048\)](#page-12-0)*

Ethernet

message object. It must be called within the Tx

message object. It must be called within the Rx

to an Ethernet frame that requires special treatment within the Switch. It has to be called between EthIf\_ ProvideTxBuffer() and EthIf\_Transmit() of the related

message object, addressed by CtrlIdx and BufIdx.

new Global Time tuple (i.e., Rx Time Tuple) to the

Confirmation() function.

Indication() function.

Ethernet controller.

Data of the Time Base.

a Time Master to the StbM. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

specific details to the StbM. **Tags:** atp.Status=draft

return of the function call).

Offset Time and User Data.

Time Base.

Global Time Base) in standard format.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

frame.

buffer

StbM.

4

EthIf\_GetEgressTimeStamp EthIf.h Reads back the egress time stamp on a dedicated

EthIf\_GetIngressTimeStamp EthIf.h Reads back the ingress time stamp on a dedicated

EthIf\_ProvideTxBuffer EthIf.h Provides access to a transmit buffer of the specified

EthIf\_SetSwitchMgmtInfo EthIf.h Provides additional management information along

EthIf\_SwitchEnableTimeStamping EthIf.h Activates egress time stamping on a dedicated

EthIf\_Transmit EthIf.h Triggers transmission of a previously filled transmit

StbM\_BusGetCurrentTime StbM.h Returns the current Time Tuple, status and User

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward a

StbM\_EthSetMasterTimingData (draft) StbM\_EthTSyn.h Provides Ethernet Timesyn module specific data for

StbM\_EthTSyn.h –

StbM\_EthSetSlaveTimingData (draft) StbM\_EthTSyn.h Allows the EthTSyn Module to forward Ethernet

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

45 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

*API Function Header File Description*

StbM\_EthSetPdelayInitiatorData (draft) StbM\_EthTSyn.h –

StbM\_EthSetPdelayResponderData

c*[\(RS\\_TS\\_20048,](#page-12-0) [RS\\_TS\\_20059\)](#page-13-7)*

(draft)

Ethernet

Note: Please consider, that all sequence diagrams are use case specific (Ethernet

EthTSyn EthIf Eth

EthIf\_EnableEgressTimeStamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

**Figure 9.1: EnableEgressTimeStamp**

46 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Eth\_EnableEgressTimestamp(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType): Std\_ReturnType

[EthTSynHardwareTimestampSupport == TRUE]:

<span id="page-45-0"></span>**9 Sequence diagrams**

<span id="page-45-1"></span>**9.1 EthIf\_EnableEgressTimeStamp**

controller w/o Switch).

Ethernet

«module» EthTSyn (Time Master): EthTSyn

ref

Tx Confirmation ISR()

Sync Message ()

EthTSyn\_MainFunction()

StbM\_BusGetCurrentTime (timeBaseId, &T0, &T0vlt, &userData)

StbM\_EthSetMasterTimingData (timeBaseId, &measurementData)

measurementData = {sequenceId, sourcePortId, syncEgressTimestamp, preciseOriginTimestamp}

EthTSyn\_MainFunction::EthTSyn\_MainFunction()

<span id="page-46-0"></span>**9.2 Time Synchronization Sequence**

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

Followup Message (preciseOriginTimeStamp)

EthTSyn\_MainFunction()

Rx ISR()

sourcePortId, syncIngressTimestamp, preciseOriginTimestamp, correctionField, pDelay, 0, 0}

<span id="page-46-1"></span>**Figure 9.2: : Time Synchronization Sequence**

47 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

measurementData= {sequenceId,

[Time Validation enabled]

EthTSyn\_TxConfirmation()

Ethernet

AUTOSAR CP R21-11

«module» StbM (Time Master): StbM

(INTERNAL) EthTSyn Egress Time Stamping

«module» EthTSyn (Time Master): EthTSyn

ref

Tx Confirmation ISR()

EthTSyn\_MainFunction()

pDelayResponseFollowup Message (responseOriginTimestamp)

EthTSyn\_MainFunction()

StbM\_EthSetPdelayResponderData (timeBaseId, measurementData)

ref

Rx ISR()

EthTSyn\_MainFunction()

&T\_refPDResponder, &Tvlt\_refPDResponder, userData)

StbM\_BusGetCurrentTime(timeBaseId,

pDelayResponse Message (requestReceiptTimestamp)

(INTERNAL) EthTSyn Egress Time Stamping

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId, t2, t3, Tvlt\_refPDResponder, T\_refPDResponder}

(INTERNAL) EthTSyn Ingress Time Stamping

<span id="page-47-0"></span>**9.3 Pdelay Measurement Sequence**

StbM\_BusGetCurrentTime (timeBaseId, &T\_refPDInitiator, &Tvlt\_refPDInitiator, &userData)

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

EthTSyn\_MainFunction()

opt

Rx ISR()

Tx Confirmation ISR()

opt

Rx ISR()

EthTSyn\_MainFunction()

<span id="page-47-1"></span>**Figure 9.3: : Pdelay Sequence**

48 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[Time Validation enabled]

responseOriginTimestamp = t3

EthTSyn\_TxConfirmation()

measurementData= {requestSequenceId, requestSourcePortId, responseSourcePortId, t1, t4, requestReceiptTimestamp, responseOriginTimestamp,

Tvlt\_refPDInitiator, T\_refPDInitiator}

[Time Validation enabled]

requestReceiptTimestamp = t2

Ethernet

AUTOSAR CP R21-11

«module» StbM (Time Master): StbM

«module» EthIf

> - -- -

 -

#

\$ % \$& -

<span id="page-48-1"></span>t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = \*localTimePtr

!

-

Follow\_Up. preciseOriginTimestamp = T0 + (T4vlt - T0vlt) - (T3vlt - T2vlt)

\*+  -

 " -

 -

t3 = Pdelay\_Resp\_Follow\_Up.responseOriginTimestamp = T2vlt

!  

-

, 

 " -

-

 ) - 

 

% !'

-

\*+  -

-

 ) - 

( )

-

t1 = T2vlt

-- - -- 

T4vlt = \*localTimePtr

t1 = \*localTimePtr

**Figure 9.4: EthTSynEgressTimestamping**

49 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

-- -

- -

> % -

Follow\_Up.preciseOriginTimestamp = T0 + (T4vlt - T0vlt)

\$ % \$& -

, 

% -

!

EthIf\_GetCurrentTime(Std\_ReturnType, uint8, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

T3vlt = \*timeStampPtr

T4vlt=\*localTimePtr

T2vlt=\*timeStampEgress

EthTSyn\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

Follow\_Up.preciseOriginTimestamp=T0+(T2vlt-T0vlt)

EthIf\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

> --

-- -

-- -

% ! '

-

<span id="page-48-0"></span>**9.4 EthTSyn Egress Timestamping**

«module» EthTSyn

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

AUTOSAR CP R21-11

«module» Eth

Eth\_GetEgressTimeStamp(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_TimeStampQualType\*\*, Eth\_TimeStampType\*\*)

EthIf\_TxConfirmation(uint8, Eth\_BufIdxType,

Std\_ReturnType)

 -

( ) 

 -- 

«module» Eth

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const

uint8\*, const Eth\_DataType\*, uint16)

<span id="page-49-0"></span>**9.5 EthTSyn Ingress Timestamping**

alt EthTSynHardwareTimestampSupport [EthTSynHardwareTimestampSupport == TRUE]

[Sync || Pdelay\_Req || Pdelay\_Resp]

[EthTSynHardwareTimestampSupport == FALSE]

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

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

50 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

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

<span id="page-49-1"></span>[Follow\_Up]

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

-

«module» StbM

alt Message Type [Type == Sync]

[Sync || Pdelay\_Req || Pdelay\_Resp]

-

 -

 

 -

  -

 --


 -

 

StbM\_UserDataType\*, const StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\*)

-

StbM\_BusSetGlobalTime(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_TimeStampType\*, const

<span id="page-50-0"></span>**Figure 9.6: EthTSyn Ingress Timestamping**

51 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Pdelay = ((t4 - t1) - (t3 - t2))/2

! 

 

-

 

t4 = ingressTimestamp

  -

 -

 - t2 = Pdelay\_Resp.RequestReceiptTimestamp = ingressTimestamp

\*globalTimePtr = preciseOriginTimestamp + correctionField + Tsrd + Pdelay; \*localTimePtr = T2vlt, \*measureDataPtr = Pdelay


 - 


   -

alt Message Type

[Type == Pdelay\_Req]

[Type == Pdelay\_Resp]

[Pdelay\_Resp\_Follow\_Up]

[Follow\_Up]

«module» EthTSyn

«module» EthIf

Ethernet

<span id="page-51-0"></span>**9.6 Time measurement with Switches**

opt EthIf Tx Switch management info activation [EthIfSwitchManagementSupport == ON]

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON]

alt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

opt EthIf Tx Switch management info processing [EthIfSwitchManagementSupport == ON]

«module» StbM

> -

opt isGlobalTimeMaster

[EthIfSwitchManagementSupport == ON]

<span id="page-51-1"></span>**9.6.1 Time Aware Bridge with GTM as Management CPU - Tx**

ref StbM\_GetCurrentTime <Master ETH Sync/Follow\_Up/Pdelay>

EthTSyn\_MainFunction()

[Type == Sync]:

[Type == Follow\_Up]:

[Type == Sync]:

**Figure 9.7: Time Aware Bridge with GTM as Management CPU Sync\_Up Follow\_Up Tx**

52 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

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

AUTOSAR CP R21-11

«module» EthIf

«module» EthIf

<span id="page-52-0"></span>**9.6.2 Time Aware Bridge without GTM as Management CPU - Tx**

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

**Figure 9.8: EthTSyn\_SwitchWithoutGTM\_Sync\_Follow\_Up\_Tx**

53 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

[(\*MgmtInfoPtr->SwitchIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedTxMgmtObjectPtr->MgmtInfo.SwitchPortIdx) &&

EthIf\_GetTxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*)

EthIf\_Transmit(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, FrameType: Eth\_FrameType, TxConfirmation: boolean, LenByte: uint16, PhysAddrPtr: const uint8\*)

EthTSyn\_TxConfirmation(CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, Result: Std\_ReturnType)

EthIf\_SwitchEnableTimeStamping(return: Std\_ReturnType, CtrlIdx: uint8, BufIdx: Eth\_BufIdxType, MgmtInfo: EthSwt\_MgmtInfoType\*\*): Std\_ReturnType

opt EthIf Global Time Support [EthIfGlobalTimeSupport == ON] Ethernet

AUTOSAR CP R21-11

 

<span id="page-53-0"></span>**9.6.3 Time Aware Bridge without GTM as Management CPU - Rx**

«module» EthTSyn

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

[Type == Sync]:

opt EthIf Rx Switch management info processing [EthIfSwitchManagementSupport == ON]

StbM\_BusSetGlobalTime(return: Std\_ReturnType, timeBaseId: StbM\_SynchronizedTimeBaseType, globalTimePtr: const StbM\_TimeStampType\*, userDataPtr: const StbM\_UserDataType\*, measureDataPtr: const StbM\_MeasurementType\*,

**Figure 9.9: EthTSyn\_SwitchWithoutGTM\_Sync\_Follow\_Up\_Rx**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification chapter [10.1](#page-54-0) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-54-1) specifies the structure (containers) and the parameters of the module

54 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

intend to leave chapter [10.1](#page-54-0) in the specification to guarantee comprehension.

Chapter [10.4](#page-86-1) specifies published information of the module EthTSyn.

localTimePtr: const StbM\_VirtualLocalTimeType\*)

<span id="page-53-1"></span>**10 Configuration specification**

EthTSyn.

EthTSyn\_MainFunction()

EthIf\_GetRxMgmtObject(return: Std\_ReturnType, CtrlIdx: uint8, DataPtr: Eth\_DataType\*, \*\*MgmtObjectPtr: EthSwt\_MgmtObjectType\*) [== E\_OK]: usedRxMgmtObjectPtr = \*MgmtObjectPtr

EthTSyn\_RxIndication(CtrlIdx: uint8, FrameType: Eth\_FrameType, IsBroadcast: boolean, PhysAddrPtr: const uint8\*, DataPtr: const uint8\*, LenByte: uint16)

> && (usedRxMgmtObjectPtr->Ownership == ETHSWT\_MGMT\_OBJ\_OWNED\_BY\_<UPPER\_LAYER>)]

usedRxMgmtObject timestamps ready to use

Get Port ingress timestamp T4; Get Port egress timestamp T5;

[Type == Sync]:

usedRxMgmtObject->Ownership = ETHSWT\_MGMT\_OBJ\_UNUSED

[(\*MgmtInfoPtr->SwitchIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchIdx) && (\*MgmtInfoPtr->SwitchPortIdx == usedRxMgmtObjectPtr->MgmtInfo.SwitchPortIdx)

«module» StbM

> -

Ethernet

AUTOSAR CP R21-11

«module» EthIf

<span id="page-54-0"></span>**10.1 How to read this chapter**

chapters [chapter](#page-14-0) [7](#page-14-0) and [chapter](#page-35-3) [8.](#page-35-3)

**Module Name** EthTSyn

EthSyn is shown in the Figure [Figure](#page-10-0) [5.1](#page-10-0)

**Container Name** EthTSynGeneral

**Parent Container** [EthTSyn](#page-54-6)

**SWS Item** [ECUC\_EthTSyn\_00003]

<span id="page-54-3"></span>**10.2.2 EthTSynGeneral**

**Module SWS Item** ECUC\_EthTSyn\_00001

true

**Container Name Multiplicity Scope / Dependency**

*[TS\\_20054\)](#page-13-10)*

<span id="page-54-2"></span>**10.2.1 EthTSyn**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-7-4).

<span id="page-54-4"></span>**[SWS\_EthTSyn\_00051]** dThe EthTSyn module shall support the configuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20052,](#page-13-8) [RS\\_TS\\_20053,](#page-13-9) [RS\\_-](#page-13-10)*

The following sections summarize all configuration parameters of the Global Time Synchronization over Ethernet. The detailed meaning of the parameters is described in

The module supports different post-build variants (previously known as post-build se-

**Module Description** Configuration of the Synchronized Time-base Manager (StbM)

[EthTSynGeneral](#page-54-5) 1 This container holds the general parameters of the

[EthTSynGlobalTimeDomain](#page-60-3) 1..\* This represents the existence of a global time domain

55 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

VARIANT-PRE-COMPILE

<span id="page-54-6"></span>module with respect to global time handling on Ethernet.

<span id="page-54-5"></span>global time domain exists.

Ethernet-specific Synchronized Time-base Manager

on Ethernet. The EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

If the EthTSyn exists it is assumed that at least one

<span id="page-54-1"></span>**10.2 Containers and configuration parameters**

lectable configuration sets), but not post-build loadable configuration.

Ethernet

**Description** This container holds the general parameters of the Ethernet-specific Synchronized Time-base Manager

Destination Physical Hardware Address (MAC-Address) of

where x stands for a hex value between 0 and F.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-55-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

56 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

**Name** EthTSynDevErrorDetect [ECUC\_EthTSyn\_00002]

EthTSyn-gPTP Frames. Input format has to match xx:xx:xx:xx:xx:xx,

**Name** EthTSynDestPhyAddr [ECUC\_EthTSyn\_00058]

**Description** Destination Physical Address (MAC-Address).

**Configuration Parameters**

**Multiplicity** 1

**Regular Expression Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucStringParamDef **Default Value** 01:80:C2:00:00:0E

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucBooleanParamDef

false

false

Ethernet

**Name** EthTSynGlobalTimeRxToUplinkSwitchResidenceTime [ECUC\_EthTSyn\_00060]

time failed.

false

false

Unit: seconds

**Description** This parameter is specifying the default value used for the residence time of the Ethernet Switch [Ingress to Uplink].

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This parameter is specifying the default value used for the residence time of the Ethernet Switch [Uplink to Egress].

**Pre-compile time** X All Variants

57 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

This value is used by the EthTSyn if the calculation of the residence

**Name** EthTSynGlobalTimeUplinkToTxSwitchResidenceTime [ECUC\_EthTSyn\_00061]

time failed.

false

false

Unit: seconds

This value is used by the EthTSyn if the calculation of the residence

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. 4[ **Default Value** 0

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Range** [0 .. 4[ **Default Value** 0

Ethernet

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynHardwareTimestampSupport [ECUC\_EthTSyn\_00018]

**Description** Activate/Deactivate the hardware time stamping functionality of the

<span id="page-57-0"></span>Ethernet hardware. True: Timestamp is retrieved from the Ethernet

hardware False: Timestamp is retrieved from the StbM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-57-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

58 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

**Name** EthTSynMainFunctionPeriod [ECUC\_EthTSyn\_00012]

Unit: seconds.

false

**Description** Schedule period of the main function EthTSyn\_MainFunction.

**Link time** – **Post-build time** –

**Name** EthTSynMasterSlaveConflictDetection [ECUC\_EthTSyn\_00075]

**Description** Enables master / slave conflict detection and notification.

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value** false

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucBooleanParamDef

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucBooleanParamDef

false

**Class**

Ethernet

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 1 .. 254 **Default Value** 10

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucIntegerParamDef

false

false

false

configuration.

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Name** EthTSynSwitchMgmtRxMessageBufferCount [ECUC\_EthTSyn\_00059]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

59 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This parameter is used to determine the amount of Rx message

• true: IEEE 802.1AS compliant message format will be used. • false: IEEE 802.1AS message format with AUTOSAR extension

buffers available in the EthTSyn when EthTSyn is used in a Bridge

**Link time** – **Post-build time** –

**Name** EthTSynMessageCompliance [ECUC\_EthTSyn\_00029]

will be used.

**Link time** – **Post-build time** –

**Value**

**Class**

**Description**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

Ethernet

**Name** EthTSynTimeValidationSupport [ECUC\_EthTSyn\_00081]

<span id="page-59-0"></span>• true: time validation is enabled. • false: time validation is disabled.

**Pre-compile time** X All Variants

False: version information API deactivated.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The chosen frame owner determines which frames (in respect to

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

60 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Name** EthTSynEthIfFrameType [ECUC\_EthTSyn\_00062]

ethertype) are received.

**Type** Reference to EthIfFrameOwnerConfig

false

(EthTSyn\_GetVersionInfo). True: version information API activated

**Link time** – **Post-build time** –

**Name** EthTSynVersionInfoApi [ECUC\_EthTSyn\_00015]

**Description** Activate/Deactivate the version information API

**Description** Switches support for time validation on or off.

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-54-5)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGeneral](#page-54-5)

**Type** EcucBooleanParamDef

false

Ethernet

<span id="page-60-0"></span>**10.2.3 EthTSynGlobalTimeDomain**

**Parent Container** [EthTSyn](#page-54-6)

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 7

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Value**

**Range** [0 .. 4]

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

true

**Type** EcucFloatParamDef

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**SWS Item** [ECUC\_EthTSyn\_00004] **Container Name** EthTSynGlobalTimeDomain

<span id="page-60-1"></span>exists.

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

**Type** EcucIntegerParamDef

true

true

**Name** EthTSynFramePrio [ECUC\_EthTSyn\_00034]

**Description** This represents the existence of a global time domain on Ethernet. The

**Description** This optional parameter, if present, indicates the priority of outgoing

sent without a priority and VLAN field.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeDebounceTime [ECUC\_EthTSyn\_00048]

the same PDU. Unit: seconds

**Description** This represents the configuration of a TX debounce time for Sync,

61 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

<span id="page-60-3"></span>EthTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

If the EthTSyn exists it is assumed that at least one global time domain

EthTSyn messages, if sent via VLAN (used for the 3-bit PCP field of the VLAN tag). If this optional parameter is not present, frames are

<span id="page-60-2"></span>Follow\_Up, and pDelay messages compared to a message before with

Ethernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeSecureTmacLength [ECUC\_EthTSyn\_00077]

**Description** Represents the number of bytes for the used Truncated Message

**Pre-compile time** X All Variants

62 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

Authentication Code (TMAC). If 0, no message authentication will be

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeDomainId [ECUC\_EthTSyn\_00005]

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 31

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 16 **Default Value** 0

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3) **Description** The global time domain ID.

false

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

**Type** EcucIntegerParamDef

used.

**Tags:**

false

atp.Status=draft

**Type** EcucIntegerParamDef

**Class**

Ethernet

**Name** EthTSynGlobalTimeEthIfRef [ECUC\_EthTSyn\_00065]

<span id="page-62-0"></span>the global time information.

**Link time** – **Post-build time** –

**Name** EthTSynSynchronizedTimeBaseRef [ECUC\_EthTSyn\_00013]

**Description** Mandatory reference to the required synchronized time-base.

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Link time** – **Post-build time** –

[EthTSynPortConfig](#page-65-1) 0..\* Configuration of the EthTSyn-Ports within the

TimeDomain. [EthTSynPortRole](#page-68-1) 0..1 Specifying the Role of the EthTSyn-Port (Master or Slave).

63 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Type** Symbolic name reference to EthIfController

false

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

false

**Container Name Multiplicity Scope / Dependency**

**Description** This represents the reference to the Ethernet interface taken to fetch

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

0..1 The DataIDList for Follow\_Up message ensures the

and message authentication process.

identification of data elements due to CRC calculation

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

**Multiplicity** 0..\*

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[EthTSynGlobalTime](#page-63-1) [FollowUpDataIDList](#page-63-1)

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

Ethernet

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthTSynSynchronizedTimeBaseRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeEthIfRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true

+reference +destination

**Figure 10.1: EthTSynGlobalTimeDomain**

**Description** The DataIDList for Follow\_Up message ensures the identification of

64 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

EthTSynFramePrio: EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-63-0"></span>**10.2.4 EthTSynGlobalTimeFollowUpDataIDList**

**Container Name** EthTSynGlobalTimeFollowUpDataIDList

process.

true

**SWS Item** [ECUC\_EthTSyn\_00030]

**Post-Build Variant**

**Multiplicity**

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+subContainer

+reference

+subContainer

EthTSynGlobalTimeSecureTmacLength: EcucIntegerParamDef

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

EthTSynEnableTimeValidation: EcucBooleanParamDef defaultValue = false

EthTSynGlobalTimeDomainId: EcucIntegerParamDef

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTSynGlobalTimeDebounceTime: EcucFloatParamDef

min = 0 max = 4 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-63-1"></span>+parameter

data elements due to CRC calculation and message authentication

+choice

+choice

+destination

+parameter

+subContainer

min = 0 max = 31 Ethernet

**Pre-compile time** X All Variants

16 Element of the DataIDList for Follow\_Up message

ensures the identification of data elements due to CRC calculation and message authentication process.

> EthTSynGlobalTimeFollowUpDataIDListIndex: EcucIntegerParamDef

> EthTSynGlobalTimeFollowUpDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.2: EthTSyn\_GlobalTimeFollowUpDataIDList**

<span id="page-64-1"></span>min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

identification of data elements due to CRC calculation and message

**Link time** – **Post-build time** –

**Container Name Multiplicity Scope / Dependency**

EthTSynGlobalTimeFollowUpDataIDList: EcucParamConfContainerDef

EthTSynGlobalTimeDomain: EcucParamConfContainerDef

EthTSyn: EcucModuleDef

EthTSynGlobalTimeFollowUpDataIDListElement: EcucParamConfContainerDef

<span id="page-64-0"></span>**10.2.5 EthTSynGlobalTimeFollowUpDataIDListElement**

**Parent Container** [EthTSynGlobalTimeFollowUpDataIDList](#page-63-1)

**Container Name** EthTSynGlobalTimeFollowUpDataIDListElement

authentication process.

**Description** Element of the DataIDList for Follow\_Up message ensures the

65 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 16 upperMultiplicity = 16

**SWS Item** [ECUC\_EthTSyn\_00031]

**Configuration Parameters**

+subContainer

**Multiplicity**

**Configuration Class**

**Included Containers**

[EthTSynGlobalTime](#page-64-1) [FollowUpDataIDList](#page-64-1)

[Element](#page-64-1)

**Configuration Parameters**

Ethernet

identification of data elements due to CRC calculation and message

identification of data elements due to CRC calculation and message

**Name** EthTSynGlobalTimeFollowUpDataIDListIndex

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Multiplicity**

<span id="page-65-0"></span>**10.2.6 EthTSynPortConfig**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_EthTSyn\_00063] **Container Name** EthTSynPortConfig

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

<span id="page-65-1"></span>true

**Type** EcucIntegerParamDef

true

[ECUC\_EthTSyn\_00032] **Parent Container** [EthTSynGlobalTimeFollowUpDataIDListElement](#page-64-1)

authentication process.

**Description** Index of the DataIDList for Follow\_Up message ensures the

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeFollowUpDataIDListValue

[ECUC\_EthTSyn\_00033] **Parent Container** [EthTSynGlobalTimeFollowUpDataIDListElement](#page-64-1)

authentication process.

**Description** Value of the DataIDList for Follow\_Up message ensures the

**Link time** – **Post-build time** –

**Description** Configuration of the EthTSyn-Ports within the TimeDomain.

66 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Ethernet

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynEnableTimeValidation [ECUC\_EthTSyn\_00082]

**Description** Enables/disables time recording for time validation for a specific Time

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeMinMsgGap [ECUC\_EthTSyn\_00078]

Unit: seconds

atp.Status=draft

**Tags:**

true

**Description** This parameter represents the configuration of a minimum message

**Pre-compile time** X All Variants

67 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

gap time for received Timesync messages compared to a message before with the same PDU. If PDUs are received more often in between than this parameter allows, they shall be ignored.

**Multiplicity**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Default Value** 0

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [EthTSynPortConfig](#page-65-1)

**Type** EcucFloatParamDef

**Parent Container** [EthTSynPortConfig](#page-65-1)

**Type** EcucBooleanParamDef

<span id="page-66-0"></span>Domain.

false

Ethernet

**Name** EthTSynSwitchManagementEthSwitchPortRef

**Type** Symbolic name reference to EthSwtPort

false

false

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [EthTSynPortConfig](#page-65-1)

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[ECUC\_EthTSyn\_00066]

**Description** In an AVB-Bridge config, this reference is used to assign the

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

EthTSyn-Port to an Ethernet Switch-Port.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[EthTSynPdelayConfig](#page-69-1) 1 Configuration of cyclic propagation delay measurement.

68 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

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

**SWS Item** [ECUC\_EthTSyn\_00067]

**Parent Container** [EthTSynGlobalTimeDomain](#page-60-3)

<span id="page-68-1"></span>true

**Container Name** EthTSynPortRole

<span id="page-68-0"></span>**10.2.7 EthTSynPortRole**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

EthTSynPdelayConfig: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynEnableTimeValidation: EcucBooleanParamDef defaultValue = false

**Description** Specifying the Role of the EthTSyn-Port (Master or Slave).

**Link time** – **Post-build time** –

**Figure 10.3: EthTSyn\_PortConfig**

**Pre-compile time** X All Variants

69 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Ethernet

0..1 Configuration of a (global) time master. Each time

0..1 Configuration of a time slave. Each global time domain is required to have at least one time slave. The

configured ECU may or may not represent a time slave.

lowerMultiplicity = 0 upperMultiplicity = \*

EthTSynPortConfig: EcucParamConfContainerDef

EthIfController: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+reference

+subContainer

EthTSynGlobalTimeEthIfRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* requiresSymbolicNameValue = true

EthIfCtrlIdx: EcucIntegerParamDef

+parameter

<span id="page-69-1"></span>symbolicNameValue = true

min = 0 max = 255

domain is required to have exactly one global time master, but may have multiple ports acting as time (sub-) master (see Time Gateway) to relay global time from the global time master to the time slaves. The global time master may or may not exist on the configured ECU. The exact role of the port is derived implicitly.

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

EthTSynPortRole: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

+subContainer

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Configuration of cyclic propagation delay measurement.

**Link time** – **Post-build time** –

**Figure 10.4: EthTSyn\_GlobalTimePdu**

**Pre-compile time** X All Variants

70 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

+choice

EthTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Container Choices**

[EthTSynGlobalTime](#page-72-2)

[EthTSynGlobalTime](#page-80-1)

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-69-0"></span>**10.2.8 EthTSynPdelayConfig**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_EthTSyn\_00068] **Container Name** EthTSynPdelayConfig **Parent Container** [EthTSynPortConfig](#page-65-1)

true

+choice

EthTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

[Master](#page-72-2)

[Slave](#page-80-1)

Ethernet

**Name** EthTSynGlobalTimePdelayRespEnable [ECUC\_EthTSyn\_00069]

Pdelay\_Resp\_Follow\_Up transmission, if no Pdelay\_Req messages

FALSE: No Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is disabled.

TRUE: Pdelay requests expected. Pdelay\_Resp / Pdelay\_Resp\_Follow\_Up transmission is enabled.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimePropagationDelay [ECUC\_EthTSyn\_00070]

**Description** If cyclic propagation delay measurement is enabled, this parameter

actually measured propagation delay is available.

**Pre-compile time** X All Variants

71 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

replaces a measured propagation delay by a fixed value.

represents the default value of the propagation delay until the first

If cyclic propagation delay measurement is disabled, this parameter

**Description** This parameter allows disabling Pdelay\_Resp /

are expected.

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. 4] **Default Value** 0

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTSynPdelayConfig](#page-69-1)

**Type** EcucFloatParamDef

true

Unit: seconds

**Parent Container** [EthTSynPdelayConfig](#page-69-1)

**Type** EcucBooleanParamDef

true

<span id="page-70-0"></span>Ethernet

**Name** EthTSynGlobalTimeTxPdelayReqPeriod [ECUC\_EthTSyn\_00071]

A value of 0 disables the cyclic Pdelay measurement.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Timeout value for Pdelay\_Resp and Pdelay\_Resp\_Follow\_Up after a

A value of 0 deactivates this timeout observation.

72 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Pdelay\_Req has been transmitted resp. a Pdelay\_Resp has been

**Link time** – **Post-build time** –

**Name** EthTSynPdelayRespAndRespFollowUpTimeout [ECUC\_EthTSyn\_00074]

received.

Unit: seconds

EthTSynPdelayLatencyThreshold, this value is discarded.

**Link time** – **Post-build time** –

**Name** EthTSynPdelayLatencyThreshold [ECUC\_EthTSyn\_00076]

**Description** Threshold for calculated Pdelay. If a measured Pdelay exceeds

**Description** This represents configuration of the TX period for Pdelay\_Req

**Parent Container** [EthTSynPdelayConfig](#page-69-1)

**Type** EcucFloatParamDef

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. 4] **Default Value** 0

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[ **Default Value** 1E-5

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** [0 .. 4]

**Parent Container** [EthTSynPdelayConfig](#page-69-1)

**Type** EcucFloatParamDef

**Parent Container** [EthTSynPdelayConfig](#page-69-1)

**Type** EcucFloatParamDef

true

messages.

Unit: seconds

Unit: seconds

Ethernet

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: local

<span id="page-72-0"></span>**10.2.9 EthTSynGlobalTimeMaster**

**Parent Container** [EthTSynPortRole](#page-68-1)

**SWS Item** [ECUC\_EthTSyn\_00008] **Container Name** EthTSynGlobalTimeMaster

true

**Pre-compile time** X All Variants

**Description** Configuration of a (global) time master. Each time domain is required

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynCyclicMsgResumeTime [ECUC\_EthTSyn\_00047]

**Description** Defines the time where the 1st regular cycle time based message

**Pre-compile time** X All Variants

73 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

is derived implicitly.

true

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucFloatParamDef

seconds

true

<span id="page-72-2"></span>to have exactly one global time master, but may have multiple ports acting as time (sub-) master (see Time Gateway) to relay global time from the global time master to the time slaves. The global time master may or may not exist on the configured ECU. The exact role of the port

<span id="page-72-1"></span>transmission takes place, after an immediate transmission before. Unit:

**Link time** – **Post-build time** –

**Value**

**Class**

Ethernet

CRC is not supported.

CRC is supported.

CRC\_SUPPORTED This represents a configuration where

**Name** EthTSynGlobalTimeTxCrcSecured [ECUC\_EthTSyn\_00039]

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeTxPeriod [ECUC\_EthTSyn\_00010]

**Description** This represents configuration of the TX period. Unit: seconds

**Link time** – **Post-build time** –

**Name** EthTSynImmediateTimeSync [ECUC\_EthTSyn\_00046]

**Description** This represents the configuration of whether or not CRC is supported.

**Range** CRC\_NOT\_SUPPORTED This represents a configuration where

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

74 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

<span id="page-73-0"></span>StbM\_GetTimeBaseUpdateCounter() within EthTSyn\_MainFunction().

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucEnumerationParamDef

true

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

true

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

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

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

Ethernet

**Name** EthTSynTLVFollowUpOFSSubTLV [ECUC\_EthTSyn\_00038]

TLV OFS Sub-TLV is used or not.

**Description** This represents the configuration of whether an AUTOSAR Follow\_Up

Follow\_Up TLV OFS Sub-TLV is used.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynTLVFollowUpStatusSubTLV [ECUC\_EthTSyn\_00036]

**Description** This represents the configuration of whether an AUTOSAR Follow\_Up TLV Status Sub-TLV is used or not.

Follow\_Up TLV Status Sub-TLV is used.

**Pre-compile time** X All Variants

75 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

Follow\_Up TLV Status Sub-TLV is not used.

Follow\_Up TLV OFS Sub-TLV is not used.

• true: This represents a configuration where an AUTOSAR

• false: This represents a configuration where an AUTOSAR

• true: This represents a configuration where an AUTOSAR

• false: This represents a configuration where an AUTOSAR

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

Ethernet

**Name** EthTSynTLVFollowUpTimeSubTLV [ECUC\_EthTSyn\_00035]

TLV Time Sub-TLV is used or not.

**Description** This represents the configuration of whether an AUTOSAR Follow\_Up

Follow\_Up TLV Time Sub-TLV is used.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynTLVFollowUpUserDataSubTLV [ECUC\_EthTSyn\_00037]

**Description** This represents the configuration of whether an AUTOSAR Follow\_Up TLV UserData Sub-TLV is used or not.

**Pre-compile time** X All Variants

76 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

Follow\_Up TLV Time Sub-TLV is not used.

• true: This represents a configuration where an AUTOSAR

• false: This represents a configuration where an AUTOSAR

• true: This represents a configuration where an AUTOSAR

• false: This represents a configuration where an AUTOSAR

Follow\_Up TLV UserData Sub-TLV is used.

Follow\_Up TLV UserData Sub-TLV is not used.

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

Ethernet

**Name** EthTSynTxTmacCalculated [ECUC\_EthTSyn\_00079]

**Description** This parameter controls whether or not TMAC calculation shall be

**Range** TMAC\_CALCULATED The Timesync module shall calculate

**Pre-compile time** X All Variants

calculation.

77 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

TMAC\_NOT\_CALCULATE

**Link time** – **Post-build time** –

the TMAC.

0..1 This container collects definitions which parts of the

Follow\_Up message elements shall be used for CRC

The Timesync module shall not

calculate any TMAC.

**Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

**Type** EcucEnumerationParamDef

D

true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[EthTSynCrcTimeFlagsTx](#page-77-1)

**Scope / Dependency** scope: local

**Value**

**Class**

[Secured](#page-77-1)

supported.

atp.Status=draft

**Tags:**

Ethernet

EthTSynTLVFollowUpStatusSubTLV: EcucBooleanParamDef

EcucBooleanParamDef

CRC\_SUPPORTED: EcucEnumerationLiteralDef CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

EcucFloatParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcMessageLength: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = true

min = 0 max = INF

TMAC\_CALCULATED: EcucEnumerationLiteralDef

TMAC\_NOT\_CALCULATED: EcucEnumerationLiteralDef

EcucBooleanParamDef EthTSynCyclicMsgResumeTime:

<span id="page-77-1"></span>+literal

+literal

+parameter

defaultValue = false

defaultValue = false

EcucBooleanParamDef EthTSynTLVFollowUpOFSSubTLV:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+parameter

EthTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeTxPeriod: EcucFloatParamDef

EthTSynTLVFollowUpUserDataSubTLV:

EthTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

EthTSynCrcTimeFlagsTxSecured: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynImmediateTimeSync:

+parameter

+subContainer

+parameter

<span id="page-77-0"></span>**10.2.10 EthTSynCrcTimeFlagsTxSecured**

**SWS Item** [ECUC\_EthTSyn\_00057]

**Container Name** EthTSynCrcTimeFlagsTxSecured **Parent Container** [EthTSynGlobalTimeMaster](#page-72-2)

EthTSynTxTmacCalculated: EcucEnumerationParamDef

**Description** This container collects definitions which parts of the Follow\_Up

78 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

message elements shall be used for CRC calculation.

**Figure 10.5: EthTSyn\_GlobalTimeMaster**

lowerMultiplicity = 1 upperMultiplicity = 1

EthTSynTLVFollowUpTimeSubTLV: EcucBooleanParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

Ethernet

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

**Post-Build Variant**

**Value Configuration**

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

true

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-77-1)

true

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-77-1)

true

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-77-1)

true

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Description** correctionField from the Follow\_Up Message Header shall be included

**Pre-compile time** X All Variants

**Description** domainNumber from the Follow\_Up Message Header shall be included

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** messageLength from the Follow\_Up Message Header shall be included in CRC calculation.

79 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Name** EthTSynCrcMessageLength [ECUC\_EthTSyn\_00040]

**Link time** – **Post-build time** –

**Name** EthTSynCrcDomainNumber [ECUC\_EthTSyn\_00041]

in CRC calculation.

**Link time** – **Post-build time** –

**Name** EthTSynCrcCorrectionField [ECUC\_EthTSyn\_00042]

in CRC calculation.

**Multiplicity**

**Multiplicity**

Ethernet

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynCrcPreciseOriginTimestamp [ECUC\_EthTSyn\_00045]

included in CRC calculation.

**Link time** – **Post-build time** –

**Name** EthTSynCrcSequenceId [ECUC\_EthTSyn\_00044]

CRC calculation.

**Description** preciseOriginTimestamp from the Follow\_Up Message Field shall be

**Pre-compile time** X All Variants

**Description** sequenceId from the Follow\_Up Message Header shall be included in

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynCrcSourcePortIdentity [ECUC\_EthTSyn\_00043]

included in CRC calculation.

**Description** sourcePortIdentity from the Follow\_Up Message Header shall be

80 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: local

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-77-1)

true

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-77-1)

true

**Parent Container** [EthTSynCrcTimeFlagsTxSecured](#page-77-1)

true

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Class**

Ethernet

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Configuration of a time slave. Each global time domain is required to

**Pre-compile time** X All Variants

represent a time slave.

**Link time** – **Post-build time** –

**Name** EthTSynGlobalTimeFollowUpTimeout [ECUC\_EthTSyn\_00007]

**Description** Timeout value of the Follow\_Up message (of the subsequent Sync

A value of 0 deactivates this timeout observation.

**Pre-compile time** X All Variants

81 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Link time** – **Post-build time** –

<span id="page-80-1"></span>have at least one time slave. The configured ECU may or may not

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. 4]

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Scope / Dependency** scope: local

<span id="page-80-0"></span>**10.2.11 EthTSynGlobalTimeSlave**

**Parent Container** [EthTSynPortRole](#page-68-1)

**SWS Item** [ECUC\_EthTSyn\_00009] **Container Name** EthTSynGlobalTimeSlave

true

**Parent Container** [EthTSynGlobalTimeSlave](#page-80-1)

**Type** EcucFloatParamDef

true

message).

Unit: seconds

**Class**

Ethernet

**Name** EthTSynGlobalTimeSequenceCounterHysteresis [ECUC\_EthTSyn\_00084]

**Description** EthTSynGlobalTimeSequenceCounterHysteresis specifies the number

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The SequenceCounterJumpWidth specifies the maximum allowed

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Definition of whether or not validation of the CRC takes place.

**Range** CRC\_IGNORED EthTSyn ignores any CRC inside the

82 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Name** EthTSynRxCrcValidated [ECUC\_EthTSyn\_00049]

jump of the Sequence Counter between two consecutive Sync

Sub-TLVs. CRC\_NOT\_VALIDATED If EthTSynMessageCompliance is set

to FALSE: EthTSyn discards

Type 0x28, 0x44, 0x50 or 0x60.

Follow\_Up messages with Sub-TLVs of

**Name** EthTSynGlobalTimeSequenceCounterJumpWidth [ECUC\_EthTSyn\_00083]

messages.

true

of consecutive valid message pairs that are required by the Time Slave while being in Timeout state until a Time Tuple is forwarded to the

**Parent Container** [EthTSynGlobalTimeSlave](#page-80-1)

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

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EthTSynGlobalTimeSlave](#page-80-1)

**Type** EcucEnumerationParamDef

**Parent Container** [EthTSynGlobalTimeSlave](#page-80-1)

**Type** EcucIntegerParamDef

StbM.

true

Ethernet

to FALSE: EthTSyn discards

to FALSE: EthTSyn discards

Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an incorrect CRC value.

Follow\_Up messages with Sub-TLVs of Type 0x28, 0x44, 0x50 or 0x60, that contain an incorrect CRC value. EthTSyn rejects Follow\_Up messages with Sub-TLVs of Type 0x34, 0x51 or

CRC\_OPTIONAL If EthTSynMessageCompliance is set

CRC\_VALIDATED If EthTSynMessageCompliance is set

0x61.

validate the TMAC.

TMAC\_VALIDATED The Timesync module shall validate the TMAC.

0..1 This container collects definitions which parts of the

Follow\_Up message elements shall be included in CRC

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter controls whether or not TMAC validation shall be

**Range** TMAC\_NOT\_VALIDATED The Timesync module shall not

**Link time** – **Post-build time** –

validation.

83 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Pre-compile time** X All Variants

**Name** EthTSynRxTmacValidated [ECUC\_EthTSyn\_00080]

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[EthTSynCrcFlagsRx](#page-83-1)

[Validated](#page-83-1)

**Scope / Dependency** scope: local

**Value**

**Class**

**Parent Container** [EthTSynGlobalTimeSlave](#page-80-1)

supported.

atp.Status=draft

**Tags:**

**Type** EcucEnumerationParamDef

true

**Container Name Multiplicity Scope / Dependency**

true

**Value**

**Class**

Ethernet

EthTSynCrcCorrectionField: EcucBooleanParamDef

EthTSynCrcDomainNumber: EcucBooleanParamDef

EthTSynCrcSourcePortIdentity: EcucBooleanParamDef

EthTSynCrcSequenceId: EcucBooleanParamDef

EthTSynCrcPreciseOriginTimestamp: EcucBooleanParamDef

EthTSynCrcMessageLength: EcucBooleanParamDef

CRC\_IGNORED: EcucEnumerationLiteralDef CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef CRC\_VALIDATED: EcucEnumerationLiteralDef CRC\_OPTIONAL: EcucEnumerationLiteralDef

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = true

TMAC\_VALIDATED: EcucEnumerationLiteralDef

TMAC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

+literal

+literal

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false

+literal

+literal

+literal

+literal

EthTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTSynGlobalTimeFollowUpTimeout: EcucFloatParamDef

> EthTSynRxCrcValidated: EcucEnumerationParamDef

EthTSynCrcFlagsRxValidated: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> EthTSynRxTmacValidated: EcucEnumerationParamDef

EthTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

EthTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

<span id="page-83-1"></span>**Figure 10.6: EthTSyn\_GlobalTimeSlave**

84 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 defaultValue = 0

> min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

<span id="page-83-0"></span>**10.2.12 EthTSynCrcFlagsRxValidated**

**SWS Item** [ECUC\_EthTSyn\_00050] **Container Name** EthTSynCrcFlagsRxValidated **Parent Container** [EthTSynGlobalTimeSlave](#page-80-1)

+parameter

+parameter

min = 0 max = 4

+parameter

+subContainer

+parameter

Ethernet

**Description** This container collects definitions which parts of the Follow\_Up

**Link time** – **Post-build time** –

**Name** EthTSynCrcCorrectionField [ECUC\_EthTSyn\_00053]

in CRC calculation.

true

**Parent Container** [EthTSynCrcFlagsRxValidated](#page-83-1)

true

**Parent Container** [EthTSynCrcFlagsRxValidated](#page-83-1)

true

**Parent Container** [EthTSynCrcFlagsRxValidated](#page-83-1)

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value** false

**Post-Build Variant**

**Value Configuration**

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

**Multiplicity**

**Multiplicity**

message elements shall be included in CRC validation.

**Pre-compile time** X All Variants

**Description** correctionField from the Follow\_Up Message Header shall be included

**Pre-compile time** X All Variants

**Description** domainNumber from the Follow\_Up Message Header shall be included

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** messageLength from the Follow\_Up Message Header shall be included in CRC calculation.

85 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Name** EthTSynCrcMessageLength [ECUC\_EthTSyn\_00051]

**Link time** – **Post-build time** –

**Name** EthTSynCrcDomainNumber [ECUC\_EthTSyn\_00052]

in CRC calculation.

Ethernet

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value**

**Default Value** false

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** true

**Scope / Dependency** scope: local

true

**Parent Container** [EthTSynCrcFlagsRxValidated](#page-83-1)

true

**Parent Container** [EthTSynCrcFlagsRxValidated](#page-83-1)

true

**Parent Container** [EthTSynCrcFlagsRxValidated](#page-83-1)

true

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynCrcPreciseOriginTimestamp [ECUC\_EthTSyn\_00056]

included in CRC calculation.

**Link time** – **Post-build time** –

**Name** EthTSynCrcSequenceId [ECUC\_EthTSyn\_00055]

CRC calculation.

**Description** preciseOriginTimestamp from the Follow\_Up Message Field shall be

**Pre-compile time** X All Variants

**Description** sequenceId from the Follow\_Up Message Header shall be included in

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** EthTSynCrcSourcePortIdentity [ECUC\_EthTSyn\_00054]

included in CRC calculation.

**Description** sourcePortIdentity from the Follow\_Up Message Header shall be

86 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

**Value**

**Class**

Ethernet

**Pre-compile time** X All Variants

**[SWS\_EthTSyn\_CONSTR\_00001]** dThe [EthTSynPortConfig](#page-65-1) container exists for

87 of 87 Document ID 676: AUTOSAR\_SWS\_TimeSyncOverEthernet

Synchronized Time Domains ([EthTSynGlobalTimeDomain](#page-60-3) 0 .. 15) only.c*()*

For details refer to the chapter 10.3 "Published Information" in [\[3\]](#page-7-4).

**Link time** – **Post-build time** –

**Value Configuration**

**No Included Containers**

<span id="page-86-0"></span>**10.3 Constraints**

**Scope / Dependency** scope: local

<span id="page-86-1"></span>**10.4 Published Information**

**Class**

Ethernet