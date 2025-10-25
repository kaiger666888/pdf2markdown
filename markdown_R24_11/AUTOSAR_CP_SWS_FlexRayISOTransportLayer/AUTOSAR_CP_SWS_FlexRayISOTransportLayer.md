• Migration from word to Latex

• Figures moved out of specification items

• Adapted lower layer communication to

• Added Extended Production Errors to

indicate timeouts and errors

• Removed [SWS\_FrTp\_01132],

• [\[SWS\\_FrTp\\_01106\]](#page-37-0) moved to chapter

• Header file name changes in Chapter 8

• Changed Document Status from Final to

• Resolved inconsistent behavior of BSW

modules in un-initialized state

• Structure of Chapter 7.7 changed

• No content changes

• No content changes

[SWS\_FrTp\_01111]

7.4

5

1 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

published

• Header file cleanup

<span id="page-0-0"></span>**Document Title** Specification of FlexRay ISO

**Document Change History**

LSduR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 589

Transport Layer

• Removed HIS from acronym table in section 2 and reference to HIS MISRA

**–** DET errors [FRTP\\_E\\_SEG\\_ERROR](#page-70-0) and [FRTP\\_E\\_NO\\_CHANNEL](#page-70-1) are moved to new section called 'Runtime Errors'

[SWS\_FrTP\_01068],[SWS\_FrTP\_-

FrTpMaxAr, FrTpMaxFrIf, FrTpTimeFrIf,

01185],[SWS\_FrTP\_01186]

• Removed configuration parameters FrTpMaxBufferSize, FrTpMaxAs,

FrTpTimeoutBr, FrTpTimeoutCs

• Addressing in Upper Layers using

• Introduced reliable TxConfirmation

• Updated the SWS requirements

for the Tx Pdu processing

• Updated the SWS requirements for DET

[\[SWS\\_FrTp\\_01047\]](#page-44-0) and added a note

MetaData

renaming

5

2 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

• Editorial changes

subset from Section 3.2

• For Rollout of Runtime errors:

([\[SWS\\_FrTp\\_01208\]](#page-70-2)) **–** Updated requirements [SWS\_FrTP\_01187],

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

• Added FRTP\_TIME\_CS in table 2,

• Updated the "Use cases for NULL\_PTR in CopyRxData and CopyTxData should

• Added FRTP\_E\_INIT\_FAILED in thhe

• Added description in the section 7.5.4

• Modified chapter 8.6.2.1 name to Development Error Tracer

FRTP\_TIMEOUT\_BR and FRTP\_TIMEOUT\_CS in table 3

• Updated [SWS\_FrTp\_01132],

[SWS\_FrTp\_01132] (table)

[\[SWS\\_FrTp\\_00150\]](#page-81-0), [\[SWS\\_FrTp\\_00152\]](#page-85-1), [\[SWS\\_FrTp\\_00153\]](#page-86-0), [\[SWS\\_FrTp\\_01092\]](#page-59-0), [\[SWS\\_FrTp\\_01141\]](#page-81-1), [\[SWS\\_FrTp\\_01147\]](#page-85-2), [\[SWS\\_FrTp\\_01148\]](#page-85-0), [\[SWS\\_FrTp\\_01149\]](#page-86-1)

Buffer Handling

• Editorial changes

5

3 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

• Modified [\[ECUC\\_FrTp\\_00024\]](#page-113-0),

[\[SWS\\_FrTp\\_01140\]](#page-80-0), [\[SWS\\_FrTp\\_01146\]](#page-84-0), [\[SWS\\_FrTp\\_01148\]](#page-85-0), [\[SWS\\_FrTp\\_01150\]](#page-78-0) for FRTP\_E\_PARAM\_POINTER

be allowed"

4

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2014-03-31 4.1.3

• Removed requirement [SWS\_FrTp\_01166]

• Removed chapter 7.5.4.2

layout of BC parameter

• Removed references to

NotifyResultType

parameters

• API Names modified

589)

• Removed private values in

ECU Parameters concept

• Editorial changes

documentation

• Modified [\[SWS\\_FrTp\\_01149\]](#page-86-1)

• Removed chapter(s) on change

• Added new requirement describing the

• Corrected Retry Handling Mechanism

• Clarified usage of BUFREQ\_E\_BUSY

• Changes to support Harmonization of

• Updated scope value of configuration

• Renaming (ISO) and new UID (029 ->

• Add FrTp051 and Figure 24, Table 4 and

FrTpMaxBufReq to FrTpMaxFcWait, COUNTER\_RX\_BUFREQ and COUNTER\_TX\_BUFREQ removed

• Remove Chapter 7.5.4.3 with FrTp1086 and FrTp1087, remove COUNTER\_BS, COUNTER\_CR, COUNTER\_TX\_RN

• Transport Protocol supports data transfers up to 216-1 Bytes payload

• Time\_CS removed from table 2

Table 5 modified, renamed

ChangeParameterConfirmation

• Removed chapter 8.2.1, 8.2.1.1

4

AUTOSAR Release Management

Administration

Administration

Administration

5

4 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Tables generated from UML-Models, UML-Diagrams linked to UML-Model, general improvements of requirements in preparation of CT-development. No changes in the technical contents of the

• Clarified the role and purpose of the

with respect to the PDU Router

• Small layout adaptations made

Release 2.0 SWS Template

• Document meta information extended

• Document structure adapted to common

PduR\_FrTpChangeParameterConfirmation()

PduR\_FrTpChannelTransmitConfirmation()

• FrTp according to [\[1\]](#page-15-0)

• Legal disclaimer revised

• Legal disclaimer revised

• New PduR API

specification

functions

and

Administration • Initial Release

5 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

4

Administration

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms and Abbreviations](#page-13-0) 14

[3 Related documentation](#page-15-1) 16

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-21-0) 22

[7 Functional specification](#page-22-0) 23

[7.1 FrTp usage scenarios](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 FrTp behaviour according to ISO10681-2](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.2.1 Protocol Data Unit \(PDU\)](#page-23-1) . . . . . . . . . . . . . . . . . . . . 24 [7.2.2 Frame Sequence charts](#page-23-2) . . . . . . . . . . . . . . . . . . . . . 24 [7.2.2.1 Unsegmented unacknowledged data transfer with](#page-23-3)

[7.2.2.2 Unsegmented acknowledged data transfer with](#page-24-0)

[7.2.2.3 Segmented unacknowledged data transfer with](#page-25-0)

[7.2.2.4 Segmented acknowledged data transfer with known](#page-25-1)

[7.2.2.5 Segmented unacknowledged data transfer with un-](#page-26-0)

[7.2.2.6 Segmented acknowledged data transfer with un-](#page-27-0)

[7.2.3 Limitation to ISO10681-2](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [7.3 Internal Module behaviour specification](#page-28-1) . . . . . . . . . . . . . . . . . . 29

7 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

[known message length](#page-23-3) . . . . . . . . . . . . . . . . . 24

[known message length](#page-24-0) . . . . . . . . . . . . . . . . . 25

[known message length](#page-25-0) . . . . . . . . . . . . . . . . . 26

[message length](#page-25-1) . . . . . . . . . . . . . . . . . . . . . 26

[known message length](#page-26-0) . . . . . . . . . . . . . . . . . 27

[known message length](#page-27-0) . . . . . . . . . . . . . . . . . 28

[5.1 FlexRay Transport Layer interactions](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [5.2 PDU Router](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.3 L-SDU Router](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.4 ECU State Manager](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.5 Default Error Tracing](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6 File structure](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6.1 Code file structure](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6.2 Header file structure](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . 20 [5.6.3 Design rules](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-15-2) . . . . . . . . . . . . 16 [3.2 Related specification](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Applicability to car domains](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Restriction to ISO 10681-2](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . 17

**Contents**

[7.3.1 Overview](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.2 Configuration data](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 7.3.2.1 [FrTpConnection](#page-30-1) . . . . . . . . . . . . . . . . . . . 31 7.3.2.2 [FrTpTxPduPool](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [7.3.2.3 FrTpConnectionControl](#page-32-0) . . . . . . . . . . . . . . . . 33 [7.3.3 Runtime data](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3.3.1 FrTpRuntime](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . 33 [7.3.3.2 FrTpChannel](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [7.3.3.3 FrTpConnectionControlRuntime](#page-36-0) . . . . . . . . . . . . 37

[7.4 Initialization and shutdown](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5 Data Transfer Processing](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.1 Flags](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.1.1 TX\\_SDU\\_AVAILABLE](#page-39-0) . . . . . . . . . . . . . . . . . 40 [7.5.1.2 TX\\_SDU\\_UNKNOWN\\_MSG\\_LENGTH](#page-39-1) . . . . . . . . 40 [7.5.1.3 RX\\_PDU\\_AVAILABLE](#page-39-2) . . . . . . . . . . . . . . . . . 40 [7.5.1.4 RX\\_ERROR](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [7.5.2 Transmit Data](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.5.2.1 Transmit Data via 'Immediate Buffer Access' Mode](#page-40-2) . 41 [7.5.2.2 Transmit Data via 'Decoupled Buffer Access' Mode](#page-47-0) . 48 [7.5.2.3 Data Transfer with unknown message length](#page-49-0) . . . . 50 [7.5.3 Receive Data](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.5.3.1 Receive with unknown message length](#page-55-0) . . . . . . . . 56 [7.5.4 Buffer Handling](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.5.4.1 Buffer Access Mode](#page-56-0) . . . . . . . . . . . . . . . . . . 57 [7.5.5 Dynamic Bandwidth Assignment](#page-56-1) . . . . . . . . . . . . . . . . 57 [7.5.6 Transmit Cancellation](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [7.5.6.1 Transmit Cancellation for unsegmented data transfer](#page-61-0) 62 [7.5.6.2 Transmit Cancellation for segmented data transfer](#page-62-0) . 63 [7.5.7 Change FrTp Parameter](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [7.5.8 Timing parameter and timeout behaviour](#page-63-1) . . . . . . . . . . . 64 [7.6 Counters](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.7 Error Classification](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.7.1 Development Errors](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . 70 [7.7.2 Runtime Errors](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.7.3 Production Errors](#page-70-4) . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.7.4 Extended Production Errors](#page-70-5) . . . . . . . . . . . . . . . . . . . 71 [7.8 Security Events](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76

[8 API specification](#page-76-0) 77

8 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

[8.1 Imported types](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.2 Type definitions](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.2.1 FrTp\\_ConfigType](#page-77-1) . . . . . . . . . . . . . . . . . . . . . . . . . 78 [8.3 Function definitions](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.1 Standard functions](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.3.1.1 FrTp\\_GetVersionInfo](#page-78-3) . . . . . . . . . . . . . . . . . . 79 [8.3.2 Initialization and Shutdown](#page-79-0) . . . . . . . . . . . . . . . . . . . 80

[8.3.2.1 FrTp\\_Init](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.3.2.2 FrTp\\_Shutdown](#page-79-2) . . . . . . . . . . . . . . . . . . . . . 80 [8.3.3 Normal Operation](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.3.1 FrTp\\_Transmit](#page-80-2) . . . . . . . . . . . . . . . . . . . . . 81 [8.3.3.2 FrTp\\_CancelTransmit](#page-81-2) . . . . . . . . . . . . . . . . . 82 [8.3.3.3 FrTp\\_ChangeParameter](#page-81-3) . . . . . . . . . . . . . . . . 82 [8.3.3.4 FrTp\\_CancelReceive](#page-82-0) . . . . . . . . . . . . . . . . . . 83

[8.4 Callback notifications](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.4.1 FrTp\\_TriggerTransmit](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . 85 [8.4.2 FrTp\\_RxIndication](#page-85-3) . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.4.3 FrTp\\_TxConfirmation](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . 87 [8.5 Scheduled functions](#page-86-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.5.1 FrTp\\_MainFunction](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [8.6 Expected interfaces](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.6.1 Mandatory interfaces](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . 88 [8.6.2 Optional interfaces](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.6.3 Configurable interfaces](#page-89-0) . . . . . . . . . . . . . . . . . . . . . 90 [8.7 Service Interfaces](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90

[9 Sequence diagrams](#page-90-0) 91

[10 Configuration specification](#page-92-0) 93

[9.1 Sending of N-Pdus](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.2 Receiving of N-Pdus](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[10.1 How to read this chapter](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2 Containers and configuration parameters](#page-92-2) . . . . . . . . . . . . . . . . . 93 [10.2.1 FrTp](#page-92-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2.2 FrTpGeneral](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.3 FrTpMultipleConfig](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . 99 [10.2.4 FrTpConnection](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . 100 [10.2.5 FrTpTxSdu](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.6 FrTpRxSdu](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.7 FrTpConnectionControl](#page-107-0) . . . . . . . . . . . . . . . . . . . . . 108 [10.2.8 FrTpTxPduPool](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.9 FrTpRxPduPool](#page-113-2) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.10 FrTpTxPdu](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115 [10.2.11 FrTpRxPdu](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.12 FrTpDemEventParameterRefs](#page-117-0) . . . . . . . . . . . . . . . . . 118 [10.3 Published Information](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.4 Configuration dependencies and recommendation](#page-124-1) . . . . . . . . . . . 125 [10.4.1 Retry behaviour](#page-124-2) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.4.2 TP-Acknowledgement and Retry](#page-124-3) . . . . . . . . . . . . . . . . 125 [10.4.3 Timing and Timeout Parameters](#page-125-0) . . . . . . . . . . . . . . . . 126 [10.4.4 Bandwidth Control Configuration](#page-126-0) . . . . . . . . . . . . . . . . 127 [10.4.4.1 BandwidthControl by FlowControl Parameter in com-](#page-126-1)

[bination with Hardware FIFO buffer mechanisms](#page-126-1) . . 127

[10.4.4.2 BandwidthControl by FlowControl Parameter](#page-127-0) . . . . 128

9 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

[10.4.4.3 BandwidthControl via different PDU Pools](#page-128-0) . . . . . . 129 [10.4.5 Configuration Requirements on the FlexRay Interface](#page-129-0) . . . . 130

[A Not applicable requirements](#page-130-0) 131

10 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-10-0"></span>**1 Introduction and functional overview**

FlexRay L-PDUs.

TOSAR basic software module FlexRay Transport Protocol (FrTp).

This specification describes the functionality, API, and the configuration of the AU-

According to the AUTOSAR layered software architecture [\[2\]](#page-15-4) (see Figure [1.1\)](#page-10-1), the FlexRay Transport Protocol (FrTp) is placed between the PDU Router module and the L-SDU Router module. The main purpose of the FlexRay Transport Protocol is segmentation and reassembly of messages (I-PDUs) that do not fit in one of the assigned

<span id="page-10-1"></span>**Figure 1.1: AUTOSAR FlexRay Layered Architecture**

Figure [1.2](#page-11-0) depicts the different PDU names in AUTOSAR nomenclature and the signal

The PDU Router deploys upper Layers (e.g. COM, DCM etc) I-PDUs onto different communication protocols. The routing through a network system type (e.g. FlexRay, CAN, LIN etc.) depends on the I-PDU identifier. The PDU Router also determines (by

11 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

dependencies between the different AUTOSAR modules.

configuration) if a transport protocol shall be used or not. Finally, this module carries

Through the L-SDU Router [\[3\]](#page-15-5) (LSduR) the FlexRay Interface [\[4\]](#page-15-6) (FrIf) provides standardized mechanisms to access a FlexRay bus channel via a FlexRay Communication Controller regardless of its location (µC internal/external). Depending on the PDU ID, the L-SDU Router has to forward an N-PDU to FrTp or an I-PDU to PduR. The FrTp

<span id="page-11-0"></span>**Figure 1.2: AUTOSAR Signal Nomenclature**

The main purpose of FlexRay Transport Protocol is to perform a transfer of a message (I-PDU) that e.g. might or might not fit in a single FlexRay L-PDU. I-PDUs that do not fit into a single FlexRay L-PDU are segmented into multiple parts, where each can be transmitted in a FlexRay L-PDU. According to AUTOSAR basic software architecture,

It is an AUTOSAR decision to base basic software module specifications on existing standards, thus this AUTOSAR FlexRay Transport Layer specification is based on the

12 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

the FlexRay Transport Protocol provides methods for

• Segmentation of data in transmit direction

• Reassembling of data in receive direction

• Error detection in segmentation sessions

international standard [\[1\]](#page-15-0). This standard provides

• Control of data flow

• Transmit cancellation

out gateway functionality, when there is no rate conversion.

handles only transport protocol N-PDUs (i.e. SF, CF, LF and FC PDUs).

• Transmission of a message with known message length

• Acknowledgement of transmission with retry mechanism

The FlexRay Transport Protocol supports 1:1 and 1:n connections.

ECU communication, XCP communication etc.).

• Transmission of a message with unknown but finite message length

The FlexRay Transport Protocol supports data transfers of up to 2<sup>16</sup>-1 Bytes payload.

FlexRay Transport Protocol is mainly used for vehicle diagnostic systems. Nevertheless, it was developed to deal with requirements from other FlexRay based systems requiring a Transport Protocol Layer protocol (e.g. Diagnostic communication, Inter-

13 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-13-0"></span>**2 Acronyms and Abbreviations**

**Prefix: Description:**

**Abbreviation / Acronym: Description:**

The prefix notation used in this document, is as follows:

L- Relative to the FlexRay Interface module. N- Relative to the FlexRay Transport Protocol Layer.

I- Relative to upper AUTOSAR Layer (e.g. COM, DCM etc.)

**Table 2.1: Prefix notation used in this Document**

The glossary below includes acronyms and abbreviations relevant to the FlexRay

Fr L-SDU This is the SDU of the FlexRay Interface module. It is similar to Fr N-PDU but

Fr L-SduId This is the unique identifier of a Fr-L-SDU within the FlexRay Interface. It is used for referencing L-SDU's routing properties. Fr N-PDU This is the PDU of the FlexRay Transport Layer. It contains address information,

Fr N-SDU This is the SDU of the FlexRay Transport Layer. In the AUTOSAR architecture, it is a set of data coming from the PDU Router.

Fr N-SduId Unique N-SDU identifier within the FlexRay Transport Layer. It is used to reference N-SDU's routing properties. I-PDU This is the PDU of the upper AUTOSAR Layers modules (e.g. COM, DCM etc.).

PDU In layered systems, it refers to a data unit that is specified in the protocol of a

PduInfoType This type refers to a structure used to store basic information to process the

Channel A channel is a resource of the FrTp module to handle communication links to

Connection A connection specifies a communication link between different communication

relation of communication nodes

5

14 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

RAM and the corresponding length (in bytes).

an FrTp N-SDU.

control information.

(X-1)-SDU).

PCI Protocol Control Information

i.e. lat. 'id est' - engl. that is CanTp CAN Transport Protocol LinTp LIN Transport Protocol CF Consecutive Frame Fr N-PDU COM AUTOSAR Communications module DCM Diagnostic Communication Manager module

DET Default Error Tracer FC Flow Control Fr N-PDU

e.g. lat. 'exempli gratia' - engl. for example

from the FlexRay Interface module point of view.

protocol control information and data (the whole Fr N-SDU or a part of it).

If data transfer via FlexRay Transport Protocol is configured, I-PDU is similar to

given layer. This contains user data of that layer (SDU) plus possible protocol

Furthermore, the PDU of layer X is the SDU of its lower layer X-1 (i.e. (X)-PDU =

transmission\reception of a PDU (or a SDU), namely a pointer to its payload in

other communication nodes from FrTp's point of view (transferring Fr N-PDUs).

nodes from FrTp's point of view. A connection defines the sender / receiver

Transport Layer module that are not included in the [\[5,](#page-15-7) AUTOSAR glossary].

4

SDU In layered systems, this refers to a set of data that is sent by a user of the

remaining semantically unchanged.

FrTp\_As Timer Parameter for a sender. Time for transmission of the FlexRay frame (any

FrTp\_Ar Timer Parameter for a receiver. Time for transmission of the FlexRay frame (any

FrTp\_BS Timer Parameter for a sender. Time until reception of the next FlowControl N\_PDU. (please refer to [\[1\]](#page-15-0)) FrTp\_Br Timer Parameter for a receiver. Time until transmission of the next FlowControl N\_PDU. (please refer to [\[1\]](#page-15-0)) FrTp\_Cs Timer Parameter for a sender. Time until transmission of the next

FrTp\_Cr Timer Parameter for a receiver. Time until reception of the next

N\_PDU) on the sender side. (please refer to [\[1\]](#page-15-0))

N\_PDU) on the receiver side (please refer to [\[1\]](#page-15-0))

ConsecutiveFrame N\_PDU (please refer to [\[1\]](#page-15-0))

**Table 2.2: Acronyms and abbreviations used in the scope of this Document**

15 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

ConsecutiveFrame N\_PDU/LastFrame N\_PDU. (please refer to [\[1\]](#page-15-0))

services of a given layer, and is transmitted to a peer service user, whilst

Fr FlexRay Driver module FrIf FlexRay Interface module

SF Start Frame Fr N-PDU LF Last Frame Fr N-PDU TP Transport Protocol Layer

SWS Software Specification

OS Operating System

CPU Central Processing Unit ROM Read Only Memory RAM Random Access Memory STF Start Frame (please refer to [\[1\]](#page-15-0))

ID Identifier

FrTp FlexRay Transport Protocol Layer

AUTOSAR Automotive Open System Architecture

ISO International Standard Organisation

MCAL Microcontroller Abstraction Layer

AF Acknowledge Frame (please refer to [\[1\]](#page-15-0)) SN Sequence Number (please refer to [\[1\]](#page-15-0))

MISRA Motor Industry Software Reliability Association

LSduR L-SDU Router

PduR PDU Router

<span id="page-15-1"></span>**3 Related documentation**

services

<span id="page-15-7"></span>[5] Glossary

<https://www.iso.org>

<span id="page-15-4"></span>[2] Layered Software Architecture

<span id="page-15-2"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-15-5"></span>[3] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-15-8"></span>[6] General Specification of Basic Software Modules

General], which is also valid for Flex Ray ISO Transport Layer.

quired specification for Flex Ray ISO Transport Layer.

AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-15-6"></span>[4] Specification of FlexRay Interface

AUTOSAR\_FO\_TR\_Glossary

<span id="page-15-9"></span>[7] Specification of PDU Router

<span id="page-15-10"></span>[8] Requirements on FlexRay

<span id="page-15-3"></span>**3.2 Related specification**

AUTOSAR\_CP\_RS\_FlexRay

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-15-0"></span>[1] ISO 10681-2:2010 – Communication on FlexRay – Part 2: Communication layer

AUTOSAR provides a General Specification on Basic Software modules [\[6,](#page-15-8) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

16 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-16-0"></span>**4 Constraints and assumptions**

only covers FlexRay transport protocol specifics.

Router and a single upper PDU Router.

<span id="page-16-2"></span>**4.2 Applicability to car domains**

<span id="page-16-3"></span>**4.3 Restriction to ISO 10681-2**

**Functionality: Description:**

The AUTOSAR architecture defines communication system specific transport protocol layers (FrTp, CanTp, LinTp etc.). Thus, the FlexRay Transport Protocol layer (FrTp)

The FlexRay Transport Protocol has an interface to a single underlying Linklayer SDU

All reported DTCs are set as tested (notTestedThisCycle = 0) with each start-up. This would result in a toggling DTC for permanent issues, increasing the Occurrence -

The FlexRay module can always be used for applications if the FlexRay protocol was

The AUTOSAR FrTp module does not support [\[1\]](#page-15-0) functionalities as listed below:

Status monitoring [\[1\]](#page-15-0) provides the functionality to monitor the status of an active data

Read Communication Parameter values [\[1\]](#page-15-0) provides the functionality to read out current communication

**Table 4.1: Limitation of AUTOSAR FrTp vs. ISO 10681-2**

17 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

transfer. Thus, the ISO 10681-2 API provides the service primitives

parameter values. Thus, the ISO 10681-2 API provides the service primitives C\_GetParameters.request and C\_GetParameters.confirm.

C\_GetStatus.request and C\_GetStatus.confirm.

and/or OperationCycle Counters (if configured) with each power cycle.

<span id="page-16-1"></span>**4.1 Limitations**

used.

<span id="page-17-0"></span>**5 Dependencies to other modules**

<span id="page-17-1"></span>**5.1 FlexRay Transport Layer interactions**

**FrTp**

Fr N-SDU (Part)

Fr N-PDU

**Fr L-SDU**

Fr N-PCI

from the FrTp.

and L-SDU Router modules.

<span id="page-17-2"></span>**5.2 PDU Router**

This section sets out relations between the FlexRay Transport Protocol (FrTp) and other AUTOSAR basic software modules. It contains brief descriptions of the services, which are required by the FrTp from other modules or which are required by other modules

The FrTp's upper interface offers the PduR module global access, to transmit and receive data (Fr N-SDU). FlexRay N-SDU identifiers (Fr N-SDU-ID) achieve this access. FlexRay N- SDU-ID refers to a constant data structure that consists of attributes describing FlexRay N-SDU. The figure below shows the interactions between FrTp, PduR

**PduR PduR**

**Fr N-SDU Fr N-SDU**

**LSduR LSduR**

**FrIf FrIf**

**Figure 5.1: FrTp interactions**

The FrTp module requests different services primitives provided by the PDU Router module. The requested services primitives of the PDU-Router module are listed below.

18 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

For further details please refer to chapter [8.6](#page-87-1) and specification [\[7\]](#page-15-9):

**Fr L-SDU**

Fr N-PDU

**FrTp**

Fr N-SDU

Fr N-PCI

(Part) **Fr N-PDU**

**PduR\_FrTpStartOfReception** By this API service primitive, the FrTp indicates the

**PduR\_FrTpCopyRxData** By this API service primitive, the FrTp initiates the copy pro-

**PduR\_FrTpRxIndication** By this API service primitive, the FrTp indicates the com-

**PduR\_FrTpCopyTxData** By this API service primitive, the FrTp initiates the copy pro-

**PduR\_FrTpTxConfirmation** By this API service primitive, the FrTp module confirms

The following services primitives of the FrTp module are called by the PDU-Router:

**[FrTp\\_Transmit](#page-80-3)** By this API service primitive, a upper layer initiates a I-PDU data

**[FrTp\\_CancelTransmit](#page-81-4)** By this API service primitive, sending of an Fr N-SDU is

**[FrTp\\_ChangeParameter](#page-81-5)** By this API service primitive, some communication param-

**[FrTp\\_CancelReceive](#page-82-1)** By this API service primitive, an ongoing reception could be

The following services primitives of the L-SDU Router (LSduR) module are called by

**LSduR\_FrTpTransmit** By this API service primitive, the transfer of an Fr N-PDU is

The following services primitives of the FrTp module are called by the L-SDU Router

**[FrTp\\_RxIndication](#page-85-4)** By this API service primitive, the L-SDU Router module in-

**[FrTp\\_TxConfirmation](#page-86-4)** By this API service primitive, the L-SDU Router module

19 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

FlexRay frame) to the FrTp. The FrTp then processes this frame.

dicates the reception of an FrTp frame (Fr N-PDU, not to be confused with a

confirms the sending of the frame containing the Fr N-PDU with result (E\_OK if the transmission was successful, E\_NOT\_OK if the transmission failed) over the

cess of the FrTp N-PDU payload data from the provided <Upper Layer> Tx buffer

the (un)successful sending of the complete Fr N-SDU to the corresponding

cess of the received FrTp N-PDU payload data to a provided <Upper Layer> Rx

start of reception of a FrTp-I-PDU.

sender module (e.g. COM, DCM etc).

eters of the FrTp module could be changed.

transfer via PDU-Router

cancelled on sender site.

canceled.

<span id="page-18-0"></span>**5.3 L-SDU Router**

initiated.

FlexRay network.

the FrTp:

module:

pleted (un)successful reception of an FrTp-I-PDU.

buffer

**[FrTp\\_TriggerTransmit](#page-84-2)** By this API service primitive, the L-SDU Router get access

The following services primitives of the FrTp module are called by the ECU State Man-

**[FrTp\\_Shutdown](#page-79-4)** By this API service primitive, all active communication links are

The following services primitives of the Default Error Tracing module are called by the

For details refer to the chapter 5.1.6 "Code file structure" in CP\_SWS\_BSWGeneral.

**[SWS\_FrTp\_01157] Header shall contain all exported data** dFrTp.h shall contain all data exported from the FrTp - API declarations, callbacks, extern types and global

20 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

• Det\_ReportError: By this API service primitive, the FrTp module reports de-

**[FrTp\\_Init](#page-79-3)** By this API service primitive, the FrTp module is initialized.

closed, resources are freed and the module is stopped.

to the Fr N-PDU data[1](#page-19-5)

<span id="page-19-0"></span>**5.4 ECU State Manager**

ager module ([SWS\_EcuM\_02859]):

<span id="page-19-1"></span>**5.5 Default Error Tracing**

velopment errors.

<span id="page-19-2"></span>**5.6 File structure**

<span id="page-19-3"></span>**5.6.1 Code file structure**

<span id="page-19-4"></span>**5.6.2 Header file structure**

<span id="page-19-5"></span><sup>1</sup>Depending on the configured buffer access mode.

FrTp module:

data.c

.

**[SWS\_FrTp\_00209] Compiler and Platform independance** dThe source code of the FrTp module shall be neither compiler (tool) nor platform (processor) dependent[2](#page-20-1)

dThe FlexRay Transport Layer module architecture shall support configuration modifi-

21 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-20-2"></span>**[SWS\_FrTp\_01129] Support of configuration updates**

cation by a dedicated update process (e.g. flash reprogramming).c

*Upstream requirements:* [SRS\\_Fr\\_05123](#page-21-1)

<span id="page-20-1"></span><sup>2</sup>No compiler specifc keywords shall be used

<span id="page-20-0"></span>**5.6.3 Design rules**

AUTOSAR CP R24-11

.c

The following tables reference the requirements specified in [\[6\]](#page-15-8) and [\[8\]](#page-15-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

**Table 6.1: Requirements Tracing**

22 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

[\[SWS\\_FrTp\\_00147\]](#page-79-5)

[\[SWS\\_FrTp\\_00215\]](#page-78-4)

[\[SWS\\_FrTp\\_01018\]](#page-31-1)

[\[SWS\\_FrTp\\_01129\]](#page-20-2)

[\[SWS\\_FrTp\\_01005\]](#page-22-2) [\[SWS\\_FrTp\\_01006\]](#page-23-4)

[\[SWS\\_FrTp\\_01034\]](#page-37-2) [\[SWS\\_FrTp\\_01035\]](#page-37-3)

[\[SWS\\_FrTp\\_01005\]](#page-22-2) [\[SWS\\_FrTp\\_01006\]](#page-23-4)

[\[SWS\\_FrTp\\_01005\]](#page-22-2) [\[SWS\\_FrTp\\_01006\]](#page-23-4)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

function to read out the version information of a dedicated module

configured to be compliant with the ISO 10681-2 specification

<span id="page-21-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-21-2"></span>**[SRS\_Fr\_05073]** The FlexRay Transport Layer shall be

<span id="page-21-5"></span>**[SRS\_Fr\_05077]** Each N-SDU shall have a unique identifier

<span id="page-21-6"></span>**[SRS\_Fr\_05088]** FlexRay Transport Layer's variables

<span id="page-21-3"></span>**[SRS\_Fr\_05093]** A cancellation service of transmission

<span id="page-21-4"></span>**[SRS\_Fr\_05095]** The FlexRay Transport Layer shall

<span id="page-21-1"></span>**[SRS\_Fr\_05123]** The Configuration shall be modifiable

implementation

shall be initialized

control mechanism

by a Flashing Process

shal be provided at any time

support the dynamic bandwidth

<span id="page-21-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-21-0"></span>**6 Requirements Tracing**

<span id="page-22-0"></span>**7 Functional specification**

with flow control, and reassembly of messages.

<span id="page-22-2"></span>**[SWS\_FrTp\_01005] ISO-10681-2 protocoll shall be followed** *Upstream requirements:* [SRS\\_Fr\\_05073,](#page-21-2) [SRS\\_Fr\\_05093,](#page-21-3) [SRS\\_Fr\\_05095](#page-21-4)

behaviour of the FrTp Layer module.

the specification [\[1,](#page-15-0) ISO 10681-2].c

each simultaneous access.

<span id="page-22-1"></span>**7.1 FrTp usage scenarios**

have to be taken into account.

given within the document.

[\[1,](#page-15-0) ISO 10681-2].

This section provides a description of the FlexRay Transport Protocol Layer functionality. It explains the services provided to the upper and lower layers and the internal

The main purpose of the FlexRay Transport Protocol (FrTp) Layer is transferring messages (I-PDUs) that may or may not fit in a single FlexRay frame (L-PDU). The FrTp Layer module provides services for segmentation and reassembly of upper-layer messages (Fr N-SDUs). Hence FrTp module offers services for segmentation, transmission

While reading this document, it is necessary to bear in mind, that the Transport Protocol functionality (e.g. frame assembly, frame handling, error handling etc.) is according to

dIf no explicit recommendation or requirement is defined, the FrTp module shall follow

Transport protocol facilities will be used to transport AUTOSAR I-PDUs from different source modules (e.g. COM, DCM etc.). Therefore, the FrTp module is able to deal with multiple connections simultaneously (i.e. multiple segmentation sessions in parallel).

The maximum number of simultaneous active connections is statically configured. This configuration has an important impact on complexity and resource consumption (CPU, ROM and RAM) of the code generated, because resources (e.g. Rx and Tx state machines, variables used to work on N-PCI data and so on) have to be reserved for

As depict in [Figure](#page-23-5) [7.1,](#page-23-5) the FrTp module is usable within single Electronic Control Units (ECUs) as well as in Gateways. In both cases FrTp modules are responsible to handle communication via FlexRay but for gateway purpose some additional requirements

**Note**: Each time a special usage scenario has to be taken into account, a foot node is

23 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-23-5"></span>**Figure 7.1: FrTp usage scenarios**

This chapter gives a small overview about the Transport Protocol behaviour and data transmission szenarios according to [\[1,](#page-15-0) ISO 10681-2]. This chapter is only for a better understanding of the software solution to fullfill [\[1\]](#page-15-0) and specifies no additional require-

dThe FrTp module shall support the Fr N-PDU formats as defined in [\[1,](#page-15-0) ISO 10681-2].c

This chapter describes the data transfer modes based on Transport Protocol Layer frame (N-PDU) sequences according to [\[1,](#page-15-0) ISO 10681-2]. This is only for a better understanding of the FrTp internal work and shall not be an additional specification.

<span id="page-23-3"></span>**7.2.2.1 Unsegmented unacknowledged data transfer with known message**

**[SWS\_FrTp\_01007] Support unsegmented unacknowledged data transfer with known message length** dAccording to [\[1,](#page-15-0) ISO 10681-2] the FrTp module shall support

24 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-23-0"></span>**7.2 FrTp behaviour according to ISO10681-2**

<span id="page-23-4"></span>**[SWS\_FrTp\_01006] Different N-PDU format support**

*Upstream requirements:* [SRS\\_Fr\\_05073,](#page-21-2) [SRS\\_Fr\\_05093,](#page-21-3) [SRS\\_Fr\\_05095](#page-21-4)

For a final implementation only the figures in [\[1\]](#page-15-0) are relevant.

ment.

<span id="page-23-1"></span>**7.2.1 Protocol Data Unit (PDU)**

<span id="page-23-2"></span>**7.2.2 Frame Sequence charts**

**length**

an unsegmented unacknowledged data transfer with known message length as depict

<span id="page-24-1"></span>**[SWS\_FrTp\_91001] Frame sequence of an unsegmented unacknowledged data**

FrTp\_Sender FrTp\_Receiver

StartFrame (STFU)

<span id="page-24-0"></span>**7.2.2.2 Unsegmented acknowledged data transfer with known message length**

**[SWS\_FrTp\_01008] Support unsegmented acknowledged data transfer with known message length** dAccording to [\[1,](#page-15-0) ISO 10681-2] the FrTp module supports an unsegmented acknowledged data transfer with known message length as depict in

<span id="page-24-2"></span>**[SWS\_FrTp\_91002] Frame sequence of an unsegmented acknowledged data**

FrTp\_Sender FrTp\_Receiver

FlowControl\_ACK (FC.ACK)

25 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

StartFrame\_ACK (STFA)

in [\[SWS\\_FrTp\\_91001\]](#page-24-1)c

[\[SWS\\_FrTp\\_91002\]](#page-24-2)c

**transfer with known message length** d

c

c

**transfer with known message length** d

<span id="page-25-0"></span>**7.2.2.3 Segmented unacknowledged data transfer with known message length**

**[SWS\_FrTp\_01009] Support segmented unacknowledged data transfer with known message length** dAccording to [\[1,](#page-15-0) ISO 10681-2] the FrTp module shall support a segmented unacknowledged data transfer with known message length as depict in

<span id="page-25-2"></span>**[SWS\_FrTp\_91003] Frame sequence of a segmented unacknowledged data**

FrTp\_Sender FrTp\_Receiver

LastFrame (LF)

<span id="page-25-1"></span>**7.2.2.4 Segmented acknowledged data transfer with known message length**

**[SWS\_FrTp\_01010] Support segmented acknowledged data transfer with known message length** dAccording to [\[1\]](#page-15-0) the FrTp module shall support a segmented acknowledged data transfer with known message length as depict in

<span id="page-25-3"></span>**[SWS\_FrTp\_91004] Frame sequence of a segmented acknowledged data transfer**

26 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

ConsecutiveFrame (CF)

ConsecutiveFrame\_EOB (CFEOB)

ConsecutiveFrame (CF)

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF)

FlowControl\_CTS (FC.CTS)

StartFrame (STFU)

[\[SWS\\_FrTp\\_91003\]](#page-25-2)c

c

[\[SWS\\_FrTp\\_91004\]](#page-25-3)c

**with known message length** d

**transfer with known message length** d

FrTp\_Sender FrTp\_Receiver

FlowControl\_CTS (FC.CTS) StartFrame\_ACK (STFA)

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame\_EOB (CFEOB) ConsecutiveFrame (CF)

ConsecutiveFrame (CF)

FlowControl\_ACK (FC.ACK) LastFrame (LF) ConsecutiveFrame (CF)

<span id="page-26-0"></span>**7.2.2.5 Segmented unacknowledged data transfer with unknown message**

**[SWS\_FrTp\_01011] Support segmented unacknowledged data transfer with unknown message length** dAccording to [\[1\]](#page-15-0) the FrTp module shall support a segmented unacknowledged data transfer with unknown message length as depict in

<span id="page-26-1"></span>**[SWS\_FrTp\_91005] Frame sequence of a segmented unacknowledged data**

27 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

c

**length**

[\[SWS\\_FrTp\\_91005\]](#page-26-1)c

**transfer with unknown message length** d

FrTp\_Sender FrTp\_Receiver

StartFrame\_ACK (STFU) FlowControl\_CTS (FC.CTS)

LastFrame (LF) ConsecutiveFrame (CF)

<span id="page-27-0"></span>**7.2.2.6 Segmented acknowledged data transfer with unknown message length**

**[SWS\_FrTp\_01012] Support segmented acknowledged data transfer with unknown message length** dAccording to [\[1\]](#page-15-0) the FrTp module shall support a segmented acknowledged data transfer with unknown message length as depict in

<span id="page-27-1"></span>**[SWS\_FrTp\_91006] Frame sequence of a segmented acknowledged data transfer**

28 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

c

[\[SWS\\_FrTp\\_91006\]](#page-27-1)c

**with unknown message length** d

ConsecutiveFrame (CF) ConsecutiveFrame\_EOB (CF.EOB)

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) ConsecutiveFrame (CF)

ConsecutiveFrame\_EOB (CF.EOB) ConsecutiveFrame (CF)

ConsecutiveFrame (CF)

FlowControl\_CTS (FC.CTS)

FrTp\_Sender FrTp\_Receiver

ConsecutiveFrame (CF)

ConsecutiveFrame (CF)

ConsecutiveFrame (CF)

FlowControl\_CTS (FC.CTS) ConsecutiveFrame\_EOB (CFEOB)

ConsecutiveFrame (CF)

ConsecutiveFrame (CF)

StartFrame\_ACK (STFA) FlowControl\_CTS (FC.CTS)

ConsecutiveFrame\_EOB (CFEOB)

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) LastFrame (LF)

FlowControl\_CTS (FC.ACK)

This chapter specifies the internal behaviour of the FlexRay Transport Layer module to

29 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

[Figure](#page-29-0) [7.2](#page-29-0) depicts an abstract overview of the FrTp layer module architecture.

c

<span id="page-28-0"></span>**7.2.3 Limitation to ISO10681-2**

<span id="page-28-2"></span>**7.3.1 Overview**

The limitations to [\[1\]](#page-15-0) are described in [Table](#page-0-0) [4.1.](#page-0-0)

fullfill the protocol behaviour according to [\[1\]](#page-15-0).

<span id="page-28-1"></span>**7.3 Internal Module behaviour specification**

all parameters to identify a connection link between different communication nodes uniquely. A connection has a fixed assignment between a sender node (representing by a source address), one or more receiver node(s) (representing by a target address), the upper Layer I-PDU source (representing by an I-PDU-ID). Additionally a connection has a reference to a set of N-PDUs (PDU-Pool) which are defined for sending data via FrTp. A reference to connection specific parameters (e.g. timings and timeouts etc.) is

configuration specific parameter (e.g. timings, timeouts, default parameters etc.). It is referenced by a connection.

implements all communication control mechanisms (e.g. state machine etc.) to handle a communication link via FlexRay. A channel could be allocated by the connection handler to process a required connection. Therefore a channel has a reference to the connection which is currently handled by this channel. If a data transfer has been finished the assignment between the channel and the connection is cleared and the channel could be reallocated by another

<span id="page-29-0"></span>**Figure 7.2: FlexRay Transport Module overview**

[Figure](#page-29-0) [7.2](#page-29-0) depicts a division between configuration parts and runtime parts. After the module is initialized it is able to transmit I-PDUs from an upper layer (PDUR) or receive N-PDUs from a lower layer (FrIf). Below there is a short describes of the different parts

[FrTpConnection](#page-99-1) A connection is a configuration parameter set which includes

[FrTpConnectionControl](#page-107-1) A connection configuration is a parameter set which includes

[FrTpTxPduPool](#page-113-3) A Tx-N-PduPool is a set of N-PDUs which are defined for

FrTpChannel A channel is a runtime resource of the FrTp module which

5

30 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

defined too.

connection.

FrTp sending purpose.

being involved in FrTp layer handling procedure.

**Term: Description:**

necessary to control active connections. (please refer to

module and is responsible for the (re-)allocation of channels and the (re-)assignment of channels and connections.

4

[Section](#page-32-2) [7.3.3.1\)](#page-32-2)

FrTpRuntime FrTpRuntime is a set of runtime parameters which is

Connection Handler The connection handler is an abstract part of the FrTp

If an upper layer module (e.g. COM, DCM etc) wants to transmit data (I-PDU) the PduR module executes the corresponding FrTp layer module API call. The connection handler evaluates the I-PDU-ID (equal to N-SDU-ID from FrTp's point of view) for the corresponding connection. The connection handler allocates a free channel and set channel's connection reference to the selected connection. The channel could now initialize with the connection control parameter set which is access able via the references. The channel process the communication until all data have been transmitted. After the last N-PDU was send the connection handler will free the channel and also

If an N-PDU is received via FlexRay the FrIf executes the corresponding FrTp API call. The connection handler evaluates the target address and the source address of the N-PDU which is part of the Protocol Control Information (PCI). The connection handler search for the corresponding connection, allocates a channel, set the reference to the selected connection and initialize them. Until the last N-PDU was received the connection handler reallocates the channel, skips the reference to the selected connection and delivers the I-PDU to the addressed upper layer by calling the corresponding

A connection identifies the sender and the receiver(s) of this particular communication

For the internal handling of different PDUs across the FlexRay communication stack the I-PDU-ID (N-SDU-ID) identifies the data link to upper layer's sender or receiver

Additionally a connection has a reference to a set of N-PDUs ([FrTpTxPduPool](#page-113-3)) which are defined for sending data via this particular connection. A reference to connection specific parameters, e.g. timings and timeouts etc is defined too ([FrTpConnection](#page-99-1)

31 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Term: Description:**

the reference to the connection is reset.

PDUR-module API.

<span id="page-30-0"></span>**7.3.2 Configuration data**

<span id="page-30-1"></span>**7.3.2.1 [FrTpConnection](#page-99-1)**

modules (see [Figure](#page-11-0) [1.2\)](#page-11-0).

Config).

link. An FrTp connection link is defined by

• a source address of the sender node.

• a target address of the receiver node(s) and

.c

**[SWS\_FrTp\_01013] FrTpConnection implementation** dAn [FrTpConnection](#page-99-1) con-

**[SWS\_FrTp\_01014] FrTpConnection required per connection link** dFor each connection link the FrTp module shall handle, a new instance of [FrTpConnection](#page-99-1) con-

**[SWS\_FrTp\_01015] Post-build support for connections** dThe FrTp module shall

**[SWS\_FrTp\_01017] Remote / local address pair needs to be unique** dEach [FrTp-](#page-99-1)[Connection](#page-99-1) shall have a module wide unique RemoteAddress / LocalAddress pair[2](#page-31-3)

dEach [FrTpConnection](#page-99-1) shall have a module wide unique FRTP\_SDUID (N-SDU

The [FrTpTxPduPool](#page-113-3) contains a list of N-PDUs configured for sending FrTp N-PDUs. An [FrTpTxPduPool](#page-113-3) could be referenced by different [FrTpConnection](#page-99-1)s but each [FrTpConnection](#page-99-1) has exactly one reference to one [FrTpTxPduPool](#page-113-3). (see also [Figure](#page-57-0) [7.10\)](#page-57-0). The [FrTpTxPduPool](#page-113-3)s are necessary to support dynamic bandwidth

[Section](#page-56-1) [7.5.5](#page-56-1) describes the dynamic bandwidth assignment in detail. At this position in specification only the term [FrTpTxPduPool](#page-113-3) shall be introduced and some basic

**[SWS\_FrTp\_01019] FrTpTxPduPool implementation** dAn [FrTpTxPduPool](#page-113-3) con-

**[SWS\_FrTp\_01020] Dependency FrTpTxPduPool container to FrTpConnection container** dA single [FrTpTxPduPool](#page-113-3) can be referenced by different [FrTpConnec-](#page-99-1)

<span id="page-31-2"></span><sup>1</sup>Post-build time configurablenumber of connections is required e.g. for gateways. If new connections

<span id="page-31-3"></span><sup>2</sup>The AUTOSAR local address and remote address is mapped to the [\[1\]](#page-15-0) source address and target

32 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

are defined during vehilce lifecycle only the connection's parameters set has to be updated.

support a post build time configurable number of connections[1](#page-31-2)

<span id="page-31-1"></span>**[SWS\_FrTp\_01018] N-SDU ID needs to be unique**

requirements to [FrTpTxPduPool](#page-113-3)s are specified.

tainer shall implement all parameters.c

*Upstream requirements:* [SRS\\_Fr\\_05077](#page-21-5)

<span id="page-31-0"></span>**7.3.2.2 [FrTpTxPduPool](#page-113-3)**

assignment for connections.

tainer shall implement all parameters.c

tainer shall be created.c

ID).c

[tion](#page-99-1)s.c

address.

AUTOSAR CP R24-11

.c

**Note**: Configuration of PDU Pools to limit bandwidth to an ECU is described in [Section](#page-126-0)

An [FrTpConnectionControl](#page-107-1) container contains all static (not runtime) parameters, which are necessary to control a connection e.g. initial timer values, timeout control values etc. Each [FrTpConnection](#page-99-1) has an exclusive link to an [FrTpConnection-](#page-107-1)[Control](#page-107-1) container. [FrTpConnection](#page-99-1)s with equal control parameters can reference

**[SWS\_FrTp\_01021] FrTpConnectionControl implementation** dAn [FrTpConnec-](#page-107-1)

**[SWS\_FrTp\_01022] Dependency FrTpConnectionControl container to FrTpConnection container** dAn [FrTpConnectionControl](#page-107-1) container can be referenced by

As depicted in [Figure](#page-29-0) [7.2](#page-29-0) also some runtime information are required. All runtime information are encapsulated in containers. This chapter defines all the runtime containers with the corresponding variables in that scope as it necessary to understand FrTp's

It's recommended to place all runtime data required for implementation into the global

**Module Description:** This container contains the runtime parameters / variables

33 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

which are necessary to handle FlexRay Transport Protocol

communication according to [\[1\]](#page-15-0).

.

[10.4.4.](#page-126-0)

<span id="page-32-0"></span>**7.3.2.3 FrTpConnectionControl**

the same [FrTpConnectionControl](#page-107-1)[3](#page-32-3)

different [FrTpConnection](#page-99-1)s.c

<span id="page-32-1"></span>**7.3.3 Runtime data**

FrTpRuntime container too.

<span id="page-32-2"></span>**7.3.3.1 FrTpRuntime**

work.

[tionControl](#page-107-1) Container shall implement all parameters.c

**Module Name: FrTpRuntime:**

<span id="page-32-3"></span><sup>3</sup>Use case: Reducing configuration control container instances

This container contains the runtime parameters / variables

This container contains the runtime parameters / variables

This container contains the runtime parameters / variables

for an FrTpChannel.

to handle an [FrTpConnection](#page-99-1).

to handle an FrTpPduPool.

**Included Containers**

<span id="page-33-0"></span>**7.3.3.2 FrTpChannel**

**Container parameters and variables**

**Container Name: Multiplicity: Scope / Dependency:**

FrTp\_PduPoolRuntime 1..\* FrTp Pdu Pool Runtime:

FrTp\_ConCtrlRuntime 1..\* FrTp Connection Control Runtime:

channel without implementation specific information (e.g. types etc).

FrTpTxChannelState Current state of the Tx channel (idle = 0 or busy = 1)

FrTpTxConTxPduPendingCounter FrTp Tx Connection Tx Pdu Pending Counter:

FrTpTxConTxPduPoolRuntimeRef FrTp TxConnection Tx PDU Pool Runtime Reference:

**Name: FrTpChannel:**

**Information: Description:**

FrTpChannelNumber Number of that channel

FrTpTxConState FrTp Tx Connection State:

FrTpTxConRef FrTp Tx Connection Reference:

As described above a channel is a runtime resource of the FrTp. A channel could be allocated to handle a connection. This chapter describes the relevant information of a

**Description** This container contains the parameters and variables of a

FlexRay channel

FrTp Tx N-PDU is confirmed by the FrIf.

container of the corresponding PDU-Pool.

TxConfirmation signals. 5

34 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

This parameter implements the current state of the Tx connection (Tx communication state machine according to [\[1\]](#page-15-0) protocol handling).

This is the reference (pointer to connection) to the current Tx [FrTpConnection](#page-99-1), the channel is currently processing.

This counter counts the number of currently transmitted but not confirmed Fr N-PDUs of the active TxConnection (e.g. SF, CF, LF) This counter shall be incremented each time an FrTp Tx N-PDU is send by the FrTp. This counter shall be decremented each time an transmitted

**Note**: The runtime container of the PDU Pool controls the

This is the reference (pointer to FrTp\_TxPduPoolRuntime) to the runtime

FrTp\_Channel 1..\* FrTp Channel:

This is the reference (pointer to FrTp\_ConConfigRuntime) to the runtime

**Note**: The runtime container of the Tx connection configuration controls the connection parameters, which are changeable during runtime.

This parameter implements the current state of the Rx connection (Rx communication state machine according to [\[1\]](#page-15-0) protocol handling).

This is the reference (pointer to connection) to the current Rx [FrTpConnection](#page-99-1), the channel is currently processing.

This counter counts the number of currently transmitted but not confirmed Fr N-PDUs of the active RxConnection (FlowControl). This counter shall be incremented each time an FrTp Tx N-PDU is send by the FrTp. This counter shall be decremented each time a transmitted FrTp Tx N-PDU is confirmed by the FrIf. Therefore that FrTp Rx Connection Tx Pdu Pending Counter toggles only between 0 and 1.

This is the reference (pointer to FrTpTxPduPoolRuntime) to the runtime

TxConfirmation signals. This reference is required for the transmission control of FlowControl N-PDU during an ongoing reception on that

This is the reference (pointer to FrTpConConfigRuntime) to the runtime

**Note**: The runtime container of the Rx connection configuration controls the connection parameters, which are changeable during runtime.

container of the corresponding Rx connection configuration.

**Note**: For a full duplex channel configuration (see chapter [Section](#page-35-0) [7.3.3.2.1\)](#page-35-0) the FrTpTxConTxPduPoolRuntimeRef and the

**Note**: The runtime container of the PDU Pool controls the

container of the corresponding PDU-Pool.

FrTpRxConTxPduPoolRuntimeRef are equal.

.c

container of the corresponding Tx connection configuration.

4

FrTpTxConConfigRuntimeRef FrTp Tx Connection Configuration Runtime Reference:

FrTpRxChannelState Current state of the Rx channel (idle or busy)

FrTpRxConTxPduPendingCounter FrTp Rx Connection Tx Pdu Pending Counter:

FrTpRxConTxPduPoolRuntimeRef FrTp Rx Connection Tx PDU Pool Runtime Reference:

channel.

**[SWS\_FrTp\_00228] Support of multiple TP channels** dThe FrTp module shall sup-

**[SWS\_FrTp\_00088] Number of provided channels configuration** dThe exact number of provided channels shall be configurable by the parameter [FrTpChanNum](#page-95-0).c

**[SWS\_FrTp\_01025] RX channel state to busy when channel is allocated** dThe runtime variable FrTpRxChannelState shall be switched from "idle" state to "busy" state

<span id="page-34-0"></span><sup>4</sup>The number of channels represents the number of connections, which could be handled concurrently for the same direction. Therefore it is an indication of te performance of the FrTp. On th e other hand a Gateway requires more channels than normal ECUs becasue a gateway handles more concurrent

35 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

FrTpRxConConfigRuntimeRef FrTp Rx Connection Configuration Runtime Reference:

port concurrently work of multiple FrTpChannels[4](#page-34-0)

if the channel is allocated for an Rx connection.c

connections. Hence the number of supported channels shall be configurable.

FrTpRxConState FrTp Rx Connection State:

FrTpRxConRef FrTp Rx Connection Reference:

**Information: Description:**

**No included containers**

**[SWS\_FrTp\_01026] RX channel state back to idle when RX connection is closed** dThe runtime variable FrTpRxChannelState shall be switched from "busy" state to "idle"

**[SWS\_FrTp\_01117] Tx channel state busy when channel is allocated** dThe runtime variable FrTpTxChannelState shall be switched from "idle" state to "busy" state if the

**[SWS\_FrTp\_01118] Tx channel state back to idle when TX connection is closed** dThe runtime variable FrTpTxChannelState shall be switched from "busy" state to "idle"

**Note**: The error handling for the case if no FrTpChannel resource is available (FrTpTx-

Normally a Full Duplex channel supports concurrent transmission and reception of Fr N-PDUs at the same time for the same[5](#page-35-1) connection. [Figure](#page-35-2) [7.3](#page-35-2) depicts a Full Duplex

<span id="page-35-2"></span>**Figure 7.3: Full Duplex Overview**

On the other hand a Half Duplex channel supports only a data transfer for one direction. The fact that an Rx transmission has also to send a FlowControl or a Tx transmission

<span id="page-35-1"></span><sup>5</sup>Theoretically it is possible that two ECUs transferring data to each other at the same time. That means that each ECU is sender and receiver concurrently. If both ECUs have only one Remote Address and noe Local Address the FrTp shall evaluate the PCI to distinguish whether a PDU for Rx-Direction

36 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

(CF or LF) or a PDU for Tx-Direction (FC) was received. This is a full duplex mechanism.

ChannelState != idle) for data transmission is specified in [\[SWS\\_FrTp\\_01041\]](#page-42-0).

state if the channel is free after an Rx connection is closed.c

state if the channel is free after an Tx connection is closed.c

channel is allocated for an Tx connection.c

<span id="page-35-0"></span>**7.3.3.2.1 Full Duplex and Half Duplex**

implementation.

This container contains the ConnectionControl runtime data.

Runtime value of [FrTpSCexp](#page-109-0) parameter. This parameter could be changed via API-Call "FrTp\_ChangeParameter" and differs than from the

Runtime value of [FrTpMaxNbrOfNPduPerCycle](#page-108-0) parameter. This parameter could be changed via API-Call [FrTp\\_ChangeParameter](#page-81-5)

and differs than from the configured default value.

has to receive a FlowControl is not similar to a full duplex connection. [Figure](#page-36-1) [7.4](#page-36-1) depicts

<span id="page-36-1"></span>**Figure 7.4: Half Duplex Overview**

The final functionality of FrTpChannels depends on implementation and therefore it is

This chapter describes the relevant information of Connection Control without imple-

configured default value.

37 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

not specified in this document.

**Container parameters and variables**

**No included containers**

<span id="page-36-0"></span>**7.3.3.3 FrTpConnectionControlRuntime**

mentation specific information (e.g. types etc).

**Information: Description:**

**Name: FrTpConCtrlRuntime:**

**Description:** FrTp Connection Control Runtime:

FrTpSCexpRuntime FRTP\_SEPARATION\_CYCLE\_EXPONENT

FrTpMaxNbrOfNPduPerCycleRuntime FRTP\_MAX\_NUMBER\_OF\_NPDU\_PER\_CYCLE

a half duplex FrTp\_Channel, where either a Tx or a Rx Connection is processed.

.c

<span id="page-37-1"></span>**7.4 Initialization and shutdown**

internal states, FRTP\_OFF and FRTP\_ON.c

.c

ule is initialized or not[6](#page-37-4)

FrTp module is initialized or not.c

in the FRTP\_OFF state after power up.c

*Upstream requirements:* [SRS\\_Fr\\_05088](#page-21-6)

*Upstream requirements:* [SRS\\_Fr\\_05088](#page-21-6)

current connections.c

Stack.

initialized by the service primitive [FrTp\\_Init](#page-79-3).c

bly etc.) only when the FrTp module is in the FRTP\_ON state[7](#page-37-5)

<span id="page-37-2"></span>**[SWS\_FrTp\_01034] Initialization service handling**

transmissions nor receptions are in progress.c

<span id="page-37-4"></span><sup>6</sup>This variable is used for development error detection

**[SWS\_FrTp\_01028] FrTp module state definition** dThe FrTp module shall have two

**[SWS\_FrTp\_01029] FrTp state variable for initialization detection** dThe FrTp module shall implement a static status variable FrTpState to denote whether the FrTp mod-

<span id="page-37-0"></span>**[SWS\_FrTp\_01106] FrTp state** dThe FrTpState shall be checked to detect whether

**[SWS\_FrTp\_01030] Default state is OFF after power-up** dThe FrTp module shall be

**[SWS\_FrTp\_01032] Initialize state to ON after init has been called** dThe FrTp module shall change to the internal state FRTP\_ON when the FrTp has been successfully

**[SWS\_FrTp\_01033] Processing of FrTp operations only after initialization** dThe FrTp module shall perform normal FrTp operation tasks (e.g. segmentation, reassem-

dThe service primitive FrTp\_Init shall initialize all global variables of the module and sets all transport protocol connections in a sub-state of FRTP\_ON, in which neither

dIf the FrTp module is in the global state FRTP\_ON, a call of the service primitive FrTp\_Init shall return the module to an uncritical idle state (idle state = FRTP\_ON, but neither transmission nor reception are in progress) and the module shall loose all

<span id="page-37-5"></span><sup>7</sup>This requires that [FrTp\\_Init](#page-79-3) is called before the normal FrTp functionality is used by the COM-

38 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-37-3"></span>**[SWS\_FrTp\_01035] Initialization service clears ongoing connections**

**[SWS\_FrTp\_01036] OFF state after successful execution of shutdown primitive** dThe FrTp module shall change to the internal state FRTP\_OFF when the service

**Figure 7.5: FrTp Initialization and shutdown state diagram**

This chapter covers all topics of FrTp module data transfer processing if transmission of data (Fr N-SDU) is requested by an upper layer (e.g. COM, DCM etc.) via PduR module or if data (Fr N-PDUs) have been received via FrIf module indicated by LSduR. For a better understanding the different topics are encapsulated in several sub-clauses starting with the basic definition of data transfer and reception. Buffer handling is

The FlexRay protocol stack supports two different buffer access modes for data trans-

The FrTp module uses several flags to signal internal states (see also sequence diagrams in [Chapter](#page-90-0) [9\)](#page-90-0). This chapter describes the flags required for inter-module state

39 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

Due to this fact there are two different sequences for data transfer processing.

primitive [FrTp\\_Shutdown](#page-79-4) has been executed successfully.c

<span id="page-38-0"></span>**7.5 Data Transfer Processing**

described within an additional chapter.

• Immediate Buffer Access Mode

• Decoupled Buffer Access Mode

mission:

<span id="page-38-1"></span>**7.5.1 Flags**

handling.

The TX\_SDU\_AVAILABLE flag is set by the service primitive [FrTp\\_Transmit](#page-80-3) to indi-

**[SWS\_FrTp\_00415] A TX SDU available flag per channel** dThe

**[SWS\_FrTp\_00416] TX SDU available flag use case** dThe TX\_SDU\_AVAILABLE flag shall indicate an Fr N-SDU transmit request for a configured connection on an allocated

**Note**: For detailed information about set and reset conditions and behaviour please

The TX\_SDU\_UNKNOWN\_MSG\_LENGTH flag is set by the service primitive [FrTp\\_-](#page-80-3) [Transmit](#page-80-3) to indicate the N-SDU transmit request with an unknown message length. Depending on the status of that flag the FrTp module will recall the service primitive

**[SWS\_FrTp\_01101] TX SDU unknown message length use case** dThe TX\_SDU\_UNKNOWN\_MSG\_LENGTH flag shall indicate an Fr N-SDU transmit re-

**[SWS\_FrTp\_01102] A TX SDU unknown flag per channel** dThe

**Note**: For detailed information about set and reset conditions and behaviour please

The RX\_PDU\_AVAILABLE flag is set by the service primitive [FrTp\\_RxIndication](#page-85-4)

**[SWS\_FrTp\_00418] A RX PDU available flag per RX N-PDU** dThe RX\_PDU\_AVAILABLE flag shall exist for every Fr N-PDU, which is configured to

40 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

TX\_SDU\_UNKNOWN\_MSG\_LENGTH flag shall exist for every channel.c

PduR\_FrTpCopyTxData several times until all data are transmitted.

<span id="page-39-0"></span>**7.5.1.1 TX\_SDU\_AVAILABLE**

cate the N-SDU transmit request.

channel.c

TX\_SDU\_AVAILABLE flag shall exist for every channel.c

refer to [Section](#page-40-1) [7.5.2](#page-40-1) and [\[SWS\\_FrTp\\_01057\]](#page-46-0).

<span id="page-39-1"></span>**7.5.1.2 TX\_SDU\_UNKNOWN\_MSG\_LENGTH**

quest with unknown message length.c

<span id="page-39-2"></span>**7.5.1.3 RX\_PDU\_AVAILABLE**

to indicate the reception of an N-PDU.

be received by the FrTp module.c

refer to [Section](#page-40-1) [7.5.2](#page-40-1) and [\[SWS\\_FrTp\\_01124\]](#page-46-1).

**Note**: For detailed information about set and reset conditions and behaviour please

retry is configured. During a segmented data reception an error could occur but sending FlowControl is currently not possible. In that case the information about an error

**[SWS\_FrTp\_00428] A RX error flag per every FrTp channel** dThe RX\_ERROR flag

**[SWS\_FrTp\_00429] RX error flag use case** dThe RX\_ERROR flag shall indicate that

**[SWS\_FrTp\_00430] RX error flag clearing** dThe RX\_ERROR flag shall be cleared

**[SWS\_FrTp\_01204] Usage of meta data information for address information** dDuring transmission, the FrTp shall use addressing information provided by the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16 as local address and remote address of the transmitted N-PDUs and to identify re-

**[SWS\_FrTp\_01205] Usage of configured address information in transmit request** dIf [FrTpLa](#page-101-0) and/or [FrTpRa](#page-102-0) are configured for a transmitted N-SDU, they are used even when the addressing information is the provided by the upper layer. If not, the address information in the N-PDUs shall be set according to the provided address information.c

This chapter defines a data transfer requested by an upper layer (e.g. COM, DCM etc.)

41 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

flag is required in case transmission with acknowledgement and

refer to [Section](#page-50-0) [7.5.3](#page-50-0) and [\[SWS\\_FrTp\\_01074\]](#page-52-0).

has to be stored until sending a FlowControl is allowed.

an error occurred during a segmented reception.c

after the reaction (Retry, Negative Acknowledgement, abortion).c

<span id="page-40-2"></span>**7.5.2.1 Transmit Data via 'Immediate Buffer Access' Mode**

<span id="page-40-0"></span>**7.5.1.4 RX\_ERROR**

<span id="page-40-1"></span>**7.5.2 Transmit Data**

ceived flow control N-PDUs.c

via 'Immediate Buffer Access' Mode.

<span id="page-40-3"></span><sup>8</sup>Refer [\[1,](#page-15-0) ISO-10681-2] chapter 7.5.7.2.3.

shall exist for every FrTpChannel.c

The RX\_ERROR[8](#page-40-3)

**01. FrTp\_Transmit (TxSDU-ID, …)**

**12. LSduR\_FrIfTxConfirmation**

**ELSE:** 17. Continue at Step 18

**ELSE:** 22. Continue at Step 8

**IF:** 18. All SDU data transmitted **THEN:** 19. Free Channel

**05. FrTp\_Main**

**14. FrTp\_Main**

<span id="page-41-0"></span>**Figure 7.6: in 'Immediate Buffer Access' mode**

diate Buffer Access" mode is configured[10](#page-41-2). Below there is a description of the different

**[SWS\_FrTp\_00136] FrTp transmit initiation by upper layer** dSending Fr N-SDU data

<span id="page-41-3"></span>**[SWS\_FrTp\_01043] Detection for transmission with unknown or known message**

<span id="page-41-1"></span><sup>9</sup>[Figure](#page-41-0) [7.6](#page-41-0) depicts only the overview of data transmission for a single channel without further functionality (e.g. transmit cancellation) or internal behaviour (e.g. internal control data handling, return

42 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**length** dThe FrTp module shall evaluate the value of PduInfoType.SduLength:

• SduLength = 0: Transmission with unknown message length is requested

• SduLength 6= 0: Transmission with known message length is requested.

<span id="page-41-2"></span>values, etc.). Also a schedule for data transfer in concurrent channels is not described here. <sup>10</sup>Buffer access mode is configured for each N-PDU and is referenced via the PDU-Pool.

[Figure](#page-41-0) [7.6](#page-41-0) depicts the internal processing for data transmission in principle[9](#page-41-1)

shall always be initiated by the service primitive call of [FrTp\\_Transmit](#page-80-3).c

02. Evaluate TxSDU-ID

07. Allocate fee TxPDU-ID

**IF:** 15. FlowControl reception is expected **THEN:** 16. Wait until FlowControl is received

> 20. Reset Flag TX\_SDU\_AVAILABLE 21. Call Pdu\_TxConfirmation (TxSDU-ID, ..)

03. Allocate fee channel and set connection 04. Set Flag TX\_SDU\_AVAILABLE (TxSDU-ID)

11. Call routine FrIf\_Transmit (TxPDU-ID)

06. Call routine PduR\_FrTpCopyTxData (TxSDU-ID, ..)

08. Call routine PduR\_FrTpCopyTxData (TxSDU-ID, ..) 09. Prepare Address Information and PCI 10. Call routine LSduR\_FrTpTransmit (TxPDU-ID)

13. Call routine FrTp\_TxConfirmation and set TxPduState = "Idle"

PduR FrTp LSduR FrIf

t t t t

**Step 1 - 4**

steps which are necessary to transmit data via FrTp.

AUTOSAR CP R24-11

if "Imme-

**[SWS\_FrTp\_01044] Handling of TX SDU unknown message length flag** dIf support unknown message length is configured the FrTp module shall set the flag TX\_SDU\_UNKNOWN\_MSG\_LENGTH according to the result of [\[SWS\\_FrTp\\_01043\]](#page-41-3).c

**[SWS\_FrTp\_01134] Handling of development error for unknown message length** dThe FRTP module shall raise an development error [FRTP\\_E\\_UMSG\\_LENGTH\\_ERROR](#page-69-2)

The service primitive parameter TxPduId shall be used to select the correct connection. This shall be done by searching for the correct entry within the [FrTpConnection](#page-99-1) container ([FrTpConnection](#page-99-1).FrTpTxSduId). If a valid parameter TxPduId is given, the FrTp module shall search for a free channel resource (FrTpTxChannelState = Idle)

**[SWS\_FrTp\_01038] TX SDU available flag** dAn ongoing data transfer shall be sig-

**[SWS\_FrTp\_01039] Handling of TX SDU available flag** dThe service primitive shall

**[SWS\_FrTp\_01040] Reject transmission request when TX PDU ID is not valid** dIf the current parameter TxPduId is not supported the service primitive [FrTp\\_Transmit](#page-80-3)

• the FrTp module shall raise an development error [FRTP\\_E\\_INVALID\\_PDU\\_-](#page-69-3) [SDU\\_ID](#page-69-3) when development error detection for the FrTp module is enabled.

<span id="page-42-0"></span>**[SWS\_FrTp\_01041] Reject transmission request when no free channel is available** dIf no free channel is available (FrTpTxChannelState != Idle) the service primitive

43 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

• shall be terminated and the return value shall be set to E\_NOT\_OK and

• a free channel resource is available (FrTpTxChannelState = Idle)

1. a transmission with unknown message length is detected and

2. support of unknown message legth is not configured and

and allocate them to control the requested Tx data transfer.

nalled by the flag TX\_SDU\_AVAILABLE.c

set the flag TX\_SDU\_AVAILABLE only, if

• the requested TxPduId is valid

3. development error detection is enabled for the FrTp module.

c

when

c

c

c

[FrTp\\_Transmit](#page-80-3) shall be terminated and the return value shall be set to E\_NOT\_-

**[SWS\_FrTp\_01185] Runtime error FRTP\_E\_NO\_CHANNEL** dThe FrTp module shall

**[SWS\_FrTp\_01200] Reject transmission request when another transmission for the specified address information is active** dIf the request for a message transmission has not been accepted due to another transmission for the specified address

If the TX\_SDU\_AVAILABLE flag is set, the FrTp module has to evaluate the length of the currently available FrTp N-SDU data by calling the service primitive PduR\_FrTpCopyTxData()[12](#page-43-1) a first time. With knowledge of the available data size FrTp module scans the [FrTpTxPduPool](#page-113-3) and allocates the first free FrTpPdu for that data transfer. Depending on the available FrTp-N-SDU length and the [FrTpTxPduPool](#page-113-3)'s free FrTpPdu length the FrTp module decides whether segmentation is necessary or not for that N-SDU transfer. By calling the service primitive PduR\_FrTpCopyTxData the data shall be copied to the corresponding buffer. In a next step the corresponding Address Information and PCI are prepared and the service primitive LSduR\_FrTp-

**[SWS\_FrTp\_01042] Start copy TX data when SDU available flag is set** dIf the TX\_SDU\_AVAILABLE flag is set, the FrTp module shall call the service primitive PduR\_FrTpCopyTxData to get the currently available FrTp N-SDU Length informa-

**[SWS\_FrTp\_01045] Allocate first free TX PDU in a pool** dThe FrTp module shall always allocate the first free [FrTpTxPdu](#page-114-1) while scanning the corresponding [FrTpTx-](#page-113-3)

<span id="page-43-0"></span><sup>11</sup>This scenario could occur on gateways, if communication via more connections is requested than

– In case of a normal ECU which transfers data with unknown message lengths it is necessary to

– In case an ECU transmits data with known message length the Tx data length is given by the parameter of the [FrTp\\_Transmit](#page-80-3) service primitive. An additional evaluation by calling PduR\_FrTpCopyTxData(..) is possible to have equal evaluation sequences for known and unknown message length transfers but

– In case of a Gateway which routes N-SDUs of different bus systems it is necessary to get the currently

44 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-43-1"></span><sup>12</sup>The available data length evaluation depends on different scenarios the FrTp is used in.

information is active; then [FrTp\\_Transmit](#page-80-3) shall return E\_NOT\_OK.c

raise a runtime error [FRTP\\_E\\_NO\\_CHANNEL](#page-70-1).c

Transmit is called with the corresponding TxPduId.

OK[11](#page-43-0) .c

**Step 5 - 10**

tion.c

[PduPool](#page-113-3).c

channels resources are configured.

evalueate the length of the currently stored FrTp-N-SDU.

available (received) data length in the gateway buffer.

could be skipped by runtime optimizations (implementation dependency).

<span id="page-44-1"></span>**[SWS\_FrTp\_01046] Usage of free TX PDU to continue transmission** dIf a free [FrTpTxPdu](#page-114-1) is identified, the FrTp module shall use this [FrTpTxPdu](#page-114-1) to continue cur-

<span id="page-44-0"></span>**[SWS\_FrTp\_01047] Postpone processing of transmission in case no free TX PDU is available** dIf no free [FrTpTxPdu](#page-114-1) is identified, the FrTp module shall postpone pro-

**Note**: FrTp module shall postpone the processing for the corresponding connection until either free [FrTpTxPdu](#page-114-1) is identified according to [\[SWS\\_FrTp\\_01046\]](#page-44-1) or a timeout

<span id="page-44-2"></span>**[SWS\_FrTp\_01048] Segmentation decision for N-SDU transfer** dThe FrTp module shall decide whether segmentation for the requested N-SDU transfer is required or not depending on the length information of the first allocated [FrTpTxPdu](#page-114-1) from an

**Note**: Decision of segmentation as specified in [\[SWS\\_FrTp\\_01048\]](#page-44-2) is shown in [Figure](#page-44-3)

<span id="page-44-3"></span>**Figure 7.7: Segmentation decision**

**Note**: The decision whether segmentation is possible or not depends also on the con-

**[SWS\_FrTp\_01123] Call copy TX data with according length** dThe FrTp module shall call the service primitive PduR\_FrTpCopyTxData to copy the currently available FrTp N-SDU data with a length of [FrTpTxPdu](#page-114-1) length to the corresponding transmit

45 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

cessing for the corresponding connection till the next main function call.c

[FrTpTxPduPool](#page-113-3) for the currently processed [FrTpConnection](#page-99-1).c

rent transmission process.c

occurs (see [Section](#page-63-1) [7.5.8\)](#page-63-1).

nection mode (1:1 or 1:n).

buffer.c

[7.7.](#page-44-3)

.c

**[SWS\_FrTp\_01049] Address Information and PCI preparation** dThe FrTp module shall prepare the Address Information and PCI according to the result of

**[SWS\_FrTp\_01050] Initiate transmission with according TxPduId** dThe FrTp module shall initiate an N-PDU data transfer by calling the service primitive LSduR\_FrTp-

**[SWS\_FrTp\_01051] Transmit data length handling** dThe FrTp shall set the corresponding data length referenced by the service primitive LSduR\_FrTpTransmit's

If the N-PDU was successfully transmitted by the FrIf module, the FrIf module shall call the service primitive LSduR\_FrIfTxConfirmation with result E\_OK. The LSduR forward the transmission confirmation by calling [FrTp\\_TxConfirmation](#page-86-4). Within this service primitive the FrTp module shall reset the state of the corresponding [FrTpTx-](#page-114-1)

**[SWS\_FrTp\_01052] TX confirmation call by lower layer** dThe service primitive [FrTp\\_TxConfirmation](#page-86-4) shall be called by the underlying layer module after a suc-

**[SWS\_FrTp\_01053] TX confirmation call by lower layer** dThe service primitive [FrTp\\_TxConfirmation](#page-86-4) shall be called by the underlying layer module with the cor-

**[SWS\_FrTp\_01054] N-PDU state idle after TX confirmation** dThe service primitive [FrTp\\_TxConfirmation](#page-86-4) shall reset the state of the corresponding [FrTpTxPdu](#page-114-1) (N-

Depending on ISO-10681-2 protocol handling in some cases a response N-PDU (Flow Control) from the receiver is expected by the sender. Hence the sender has to wait

<span id="page-45-0"></span><sup>13</sup>FrTp transmits always the real amount of data stared in the corresponding buffer. FrTp is not responsible for fill bytes. Fill up N-SDUs to a configured frame size is done within lower layers (e.g. FrIf or FlexRay Driver). The FrTp only decides whether segmentation is necessary or not and to segment

46 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

N-PDU Consecutive Frames to the maximum length of the corresponding PDU of the PduPool.

responding [FrTpTxConfirmationPduId](#page-115-1) of the successful transmitted PDU.c

Transmit with the TxPduId of the recently allocated [FrTpTxPdu](#page-114-1).c

parameter PduInfoType to the exact data length of the buffer[13](#page-45-0)

cessful or failed transmission of the corresponding N-PDU.c

[\[SWS\\_FrTp\\_01048\]](#page-44-2) as defined in specification [\[1\]](#page-15-0).c

**Step 11 - 12**

PDU) to "idle".c

**Step 13 - 16**

[Pdu](#page-114-1).

until the response N-PDU (Flow Control) is received and continue processing after

**[SWS\_FrTp\_01055] FrTp timing behaviour** dThe FrTp module shall implement a

If all N-SDU data are transmitted the FrTp module shall free all allocated resources and reset all flags which signals an ongoing data transfer for this connection. If the data transmission is pending, the FrTp module shall continue the data transfer at step 6.

**[SWS\_FrTp\_01056] Free allocated TX Channel state after transmission finished** dThe FrTp module shall free the allocated channel (FrTpTxChannelState = Idle) if

<span id="page-46-0"></span>**[SWS\_FrTp\_01057] Reset handling for SDU available flag** dThe FrTp module shall

<span id="page-46-1"></span>**[SWS\_FrTp\_01124] Reset handling for TX SDU with unknown message length flag** dThe FrTp module shall reset the flag TX\_SDU\_UNKNOWN\_MSG\_LENGTH, if:

47 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

timing and timeout behaviour as defined in [\[SWS\\_FrTp\\_01099\]](#page-63-2).c

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_OK and

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_NOT\_OK.

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_OK and

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_NOT\_OK.

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_OK and

• the final acknowledge is received in case acknowledge is configured.

• the final acknowledge is received in case acknowledge is configured.

• all Tx N-SDU data are transmitted and

reset the flag TX\_SDU\_AVAILABLE, if:

• all N-SDU data are transmitted and

• all N-SDU data are transmitted and

reception.

**Step 17 - 21**

Or

c

Or

c

• the final acknowledge is received in case acknowledge is configured or

E\_NOT\_OK.

The result shall be E\_OK if

E\_NOT\_OK.c

after the transmission request was accepted.

• all N-SDU data are transmitted and

Otherwise the result shall be E\_NOT\_OK.c

PduR\_FrTpTxConfirmation with the result E\_NOT\_OK.c

steps which are necessary to transmit data via FrTp.

<span id="page-47-0"></span>**7.5.2.2 Transmit Data via 'Decoupled Buffer Access' Mode**

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_OK and

• the final acknowledge is received in case acknowledge is configured.

**[SWS\_FrTp\_01198] Abort transmission in case of FC with invalid FS or FS with OVFLW or ABT** dIf an FC frame is received with an invalid FS or with FS set to OVFLW or ABT, the FrTp module shall abort the transmission of this message and notify the upper layer by calling the callback function PduR\_FrTpTxConfirmation with the result

**[SWS\_FrTp\_01199] Abort transmission in case of FC with invalid BP** dIf an FC frame is received with the FS set to ACK\_RET, where the BP points to a position outside the buffer of the sender, then the FrTp module shall abort the transmission of this message and notify the upper layer by calling the callback function

[Figure](#page-48-0) [7.8](#page-48-0) depicts the internal processing for data transmission in principle[14](#page-47-1) if "Decoupled Buffer Access" mode is configured[15](#page-47-2). Below there is a description of the different

<span id="page-47-1"></span><sup>14</sup>[Figure](#page-48-0) [7.8](#page-48-0) depicts only the overview of data transmission for a single channel without further functionality (e.g. transmit cancellation) or internal behaviour (e.g. internal control data handling, return

<span id="page-47-2"></span><sup>15</sup>Buffer access mode is configured for each N-PDU (refer to FrIf) and is referenced via the PDU-Pool.

48 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

values etc.). Also a schedule for data transfer in concurrent channels is not described here.

c

• if transmission was aborted or [FrTp\\_TxConfirmation](#page-86-4) was given with result

**[SWS\_FrTp\_01058] TX confirmation handling** dThe FrTp module shall always call the service primitive PduR\_FrTpTxConfirmation for the corresponding [FrTpTxSdu](#page-105-0) ID

**01. FrTp\_Transmit (TxSDU-ID, …)**

**14. LSduR\_FrTpTxConfirmation**

**12. LSduR\_FrTpTriggerTransmit**

**ELSE:** 19. Continue at Step 20

**ELSE:** 24. Continue at Step 8

**IF:** 20. All SDU data transmitted **THEN:** 21. Free Channel

**05. FrTp\_Main**

**16. FrTp\_Main**

<span id="page-48-0"></span>**Figure 7.8: Transmit data overview in 'Decoupled Buffer Access' mode**

Step 01 - 10 in 'decoupled access mode' are equal to step 01 - 10 in 'immediate access

For step 09 it is recommended to set the address information and PCI to a local buffer because the service primitive [FrTp\\_TriggerTransmit](#page-84-2) is called in interrupt mode and therefore the processing time to copy the complete N-PDU (Address Information,

**[SWS\_FrTp\_01059] Trigger transmit call by lower layer** dThe service primitive [FrTp\\_TriggerTransmit](#page-84-2) shall be called by LSduR, which was originated by the FrIf module via a call of LSduR\_FrIfTriggerTransmit to propagate FrTp N-PDUs to

49 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

02. Evaluate TxSDU-ID

07. Allocate fee TxPDU-ID

**IF:** 17. FlowControl reception is expected **THEN:** 18. Wait until FlowControl is received

> 22. Reset Flag TX\_SDU\_AVAILABLE 23. Call Pdu\_TxConfirmation (TxSDU-ID, ..)

03. Allocate fee channel and set connection 04. Set Flag TX\_SDU\_AVAILABLE (TxSDU-ID)

11. Call routine FrIf\_Transmit (TxPDU-ID)

06. Call routine PduR\_FrTpCopyTxData (TxSDU-ID, ..)

08. Call routine PduR\_FrTpCopyTxData (TxSDU-ID, ..) 09. Prepare Address Information and PCI 10. Call routine LSduR\_FrTpTransmit (TxPDU-ID)

15. Call routine FrTp\_TxConfirmation and set TxPduState = "Idle"

13. Call routine FrTp\_TriggerTransmit and copy N-PDU to provided buffer

PduR FrTp LSduR FrIf

t t t t

mode'. Please refer to [Section](#page-40-2) [7.5.2.1.](#page-40-2)

the lower layers e.g. FlexRay Driver).c

PCI and (part of) SDU data) shall be as short as possible.

**Step 01 - 10**

**Step 11 - 12**

**[SWS\_FrTp\_01060] Handling of trigger transmit** dThe service primitive [FrTp\\_-](#page-84-2) [TriggerTransmit](#page-84-2) shall copy the Address Information, PCI and N-SDU data to the corresponding buffer, which is referenced by the service primitive parameter PduIn-

**[SWS\_FrTp\_01061] Data length handling for trigger transmit** dThe service primitive [FrTp\\_TriggerTransmit](#page-84-2) shall set the corresponding data length referenced by the service primitive parameter PduInfoType to the exact data length of the buffer.c

Steps 13 - 23 in 'decoupled access mode' are equal to step 10 - 20 in 'immediate

ISO10681-2 supports the possibility to transmit data with an unknown message length.

**[SWS\_FrTp\_01062] Configurable transmission with unknown message length** dThe functionality to support data transmission with unknown message length shall be

<span id="page-49-2"></span>**[SWS\_FrTp\_01063] Reject transmissions with unknown length if connection is configured for multiple receivers** dIf a 1:n connection is configured (parameter FRTP\_MULTIPLE\_RECEIVER\_CON is set), a Data transfer with unknown message length shall not be processed[16](#page-49-1) and the service primitive call [FrTp\\_Transmit](#page-80-3) shall

**[SWS\_FrTp\_01187] Runtime error FRTP\_E\_SEG\_ERROR handling** dThe FrTp module shall raise a runtime error [FRTP\\_E\\_SEG\\_ERROR](#page-70-0) when a 1:n connection is re-

**[SWS\_FrTp\_01064] Start of transmission with unknown length** dAn upper layer's data transmission with unknown message length shall be initiated by an calling the service primitive [FrTp\\_Transmit](#page-80-3) with the service primitive parameter PduLength = 0

<span id="page-49-1"></span><sup>16</sup>Unknown message length data transfer requires segmentation because at least a StartFrame and

50 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

foType.c

**Step 13 - 23**

('zero').c

access mode'. Please refer to [Section](#page-40-2) [7.5.2.1.](#page-40-2)

be rejected with the return value E\_NOT\_OK.c

quested as described in [\[SWS\\_FrTp\\_01063\]](#page-49-2).c

configurable by compiler switch.c

a LastFrame have to be transmitted.

<span id="page-49-0"></span>**7.5.2.3 Data Transfer with unknown message length**

**[SWS\_FrTp\_01065] Length parameter handling for transmissions with unknown length** dDuring an ongoing data transfer with unknown message length the service primitive parameter Length of the service primitive PduR\_FrTpCopyTxData shall be

**[SWS\_FrTp\_01066] Finish condition of a transmission with unknown length** dAn ongoing upper layer's data transmission with unknown message length shall be fin-

**[SWS\_FrTp\_01067] PDU length handling** dThe FrTp module shall add all PduInfo-Type.PduLength values to calculate the total message length which is transmitted by

**[SWS\_FrTp\_01068] Segmentation condition for data transfer with multiple receivers** dIf the [FrTpConnectionControl](#page-107-1) parameter FRTP\_MULTIPLE\_RECEIVER\_CON for the corresponding [FrTpConnection](#page-99-1) is set, the communication handler shall not process a segmentation of an N-SDU and

• shall abort the transmission of this message and notify the upper layer by calling the callback function PduR\_FrTpTxConfirmation with the result E\_NOT\_OK.

This chapter defines a data reception on FrTp module via the LSduR requested by the

**[SWS\_FrTp\_01206] Forward addressing information within meta data** dDuring reception, the FrTp shall forward addressing information received as local address and remote address in the N-PDU to the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16, and shall use the same ad-

**[SWS\_FrTp\_01207] Addressing information handling** dIf [FrTpLa](#page-101-0) and/or [FrTpRa](#page-102-0) are not configured for a received N-SDU, any received addressing information can

51 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

ished, if the parameter length within the service primitive is set to 0 ('zero').c

set to the value of the currently stored Tx-Buffer's data bytes.c

**7.5.2.3.1 Segmentation condition for data transfer**

• shall raise a runtime error [FRTP\\_E\\_SEG\\_ERROR](#page-70-0) and

dress information when transmitting flow control N-PDUs.c

the LastFrame (LF).c

take the following actions:

<span id="page-50-0"></span>**7.5.3 Receive Data**

lower layer FlexRay Interface (FrIf).

c

be assigned to this N-SDU. N-SDUs with configured [FrTpLa](#page-101-0) and/or [FrTpRa](#page-102-0) shall be

**Note**: The service routine PduR\_FrTpStartOfReception shall be called in either

[Figure](#page-51-0) [7.9](#page-51-0) depicts the internal processing for data reception in principle[17](#page-51-1). Below there is a description of the different steps which are necessary to receive data via FrTp.

**01. LSduR\_FrIfRxIndication (PDU-ID)**

**IF:** 05. **SFT** is received:

**11. FrTp\_Main**

**Figure 7.9: Receive data overview ([FrTp\\_RxIndication](#page-85-4) shall call**

**[SWS\_FrTp\_00137] Reception service** dReceiving shall be initiated by the service

<span id="page-51-1"></span><sup>17</sup>[Figure](#page-51-0) [7.9](#page-51-0) depicts only an overview of data reception for a single channel without further functionality (e.g. transmit cancellation) or internal behaviour (e.g. internal control data handling, return values etc.).

52 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

Also a schedule for data transfer in concurrent channels is also not described here.

03. Evaluate PDU-ID

13. Evaluate PCI **IF:** 14. FlowControl is required **THEN:** 15. Send FC via LSduR\_FrTpTransmit

23: Free Channel

02. Call routine FrTp\_RxIndication (PDU-ID)

**THEN:** 06. Allocate free channel and set connection 07. Copy data into local buffer

12. Reset Rx\_PDU\_AVAILABLE (RxPduId)

16. Call routine FrIf\_Transmit (TxPDU-ID)

**NEXT:** 17. Call routine PduR\_FrTpCopyRxData (TxSDU-ID, ..)

**THEN:** 19: Wait for next N-PDU(s) and continue at step 01 **ELSE:** 20: **IF:** 21. FlowControl.ACK is required **THEN:** 22: Continue at step 15

24: Call PduR\_FrTpRxIndication (RxSduID, ..)

**IF:** 18. Not Rx N-Pdus have been received

**ELSE:** 09. Search for corresponding channel **NEXT:** 10. Set Flag RX\_PDU\_AVAILABLE (RxPduId)

04. Evaluate Target and Source Address and PCI connection

08. Call routine PduR\_FrTpStartOfReception (RxSduId, ..)

preferred during reception over those without these configuration parameters.c

[FrTp\\_MainFunction](#page-87-3) or [FrTp\\_RxIndication](#page-85-4).

PduR FrTp LSduR FrIf

<span id="page-51-0"></span>t t t t

**PduR\_FrTpStartOfReception routine)**

primitive call [FrTp\\_RxIndication](#page-85-4).c

**Step 1 - 9**

The FrTp module shall validate the RxPduId. If an invalid RxPduId is received, the service primitive [FrTp\\_RxIndication](#page-85-4) is terminated. For a valid RxPduId the FrTp module evaluates the target and source address and selects the corresponding [FrT](#page-99-1)[pConnection](#page-99-1). If a Startframe (STF) is received a free FrTpChannel resource (FrTpRxChannelState = Idle) has to be allocated for that connection. A call of the service primitive PduR\_FrTpStartOfReception signals a new data reception to the upper layer.

If a consecutive frame (CF) or a last frame (LF) has been received, the corresponding

**[SWS\_FrTp\_01069] Processing condition for received N-PDU** dThe FrTp module

• the FrTp N-PDU's address information matches to the configured [FrTpConnec-](#page-99-1)

**[SWS\_FrTp\_01070] Handling in case of invalid received PDU ID** dIf an invalid (un-

• shall raise an development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3) when devel-

**[SWS\_FrTp\_01071] Conditions for matching FrTpConnection for a received N-**

• the received FrTp N-PDU's "Target Address" (see [\[1\]](#page-15-0)) is equal to the configured

• the received FrTp N-PDU's "Source Address" (see [\[1\]](#page-15-0)) is equal to the configured

**[SWS\_FrTp\_01072] Ignore received N-PDU if address check fails** dIf the address check doesn't match to any configured [FrTpConnection](#page-99-1) the received FrTp N-PDU

<span id="page-52-0"></span>**[SWS\_FrTp\_01074] RX PDU available flag handling** dThe service primitive shall set

53 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

channel has to be evaluated and the Rx\_PDU\_AVAILABLE flag shall be set.

shall process a received FrTp N-PDU only if

• a valid RxPduId is received

[tion](#page-99-1) address information.

• ignore the FrTp N-PDU and

defined) RxPduId is received the FrTp module shall

**PDU** dA matching [FrTpConnection](#page-99-1) is only identified if

[FrTpConnection](#page-99-1)'s Local Address ([FrTpLa](#page-101-0)) **and**

[FrTpConnection](#page-99-1)'s Remote Address ([FrTpRa](#page-102-0)).

opment error detection for the FrTp module is enabled.

and

c

c

c

shall be ignored.c

the flag RX\_PDU\_AVAILABLE only, if

• the requested RxPduId is valid and

be terminated without any further action[18](#page-53-0)

raise a runtime error [FRTP\\_E\\_NO\\_CHANNEL](#page-70-1).c

<span id="page-53-0"></span><sup>18</sup>If DET is active a corresponding error shall be set

"PduR\_FrTpStartOfReception" provides no parameter for that case.

c

buffer[20](#page-53-2)

.c

**Step 10 - 14**

• the address check matches to a configured [FrTpConnection](#page-99-1) and

**[SWS\_FrTp\_01075] Abort reception in case of invalid parameters** dIf the current parameter RxPduId is not supported the service primitive [FrTp\\_RxIndication](#page-85-4) shall

.c

**[SWS\_FrTp\_01076] Abort reception handling when no free channel is available** dIf no free channel is available (FrTpRxChannelState **!=** Idle) the service primitive

**[SWS\_FrTp\_01186] Runtime error FRTP\_E\_NO\_CHANNEL** dThe FrTp module shall

**[SWS\_FrTp\_01077] Store StartFrame locally** dWithin the service primitive [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4) the FrTp module shall copy the received StartFrame PDU into a local

**[SWS\_FrTp\_01078] Provision of data and size during start of reception** dIf a new connection is established, the FrTp module shall call the service primitive PduR\_FrTpStartOfReception with the corresponding [FrTpRxSdu](#page-106-1) ID and the expected

**[SWS\_FrTp\_01193] Provision of data and size during start of reception** dWith the call of PduR\_FrTpStartOfReception, the FrTp shall provide the data and size of STF to

According to [\[1\]](#page-15-0) protocol (evaluate PCI) it is possible that a received N-PDU requires an N-PDU response (e.g. FlowControl). In that case the FrTp module shall allocate the first free N-PDU from the referenced PDU pool, prepare the response and initiate the transmission process by calling LSduR\_FrTpTransmit with the corresponding

<span id="page-53-1"></span><sup>19</sup>It is not possible to signal that temporary resource lack to the upper layer because

<span id="page-53-2"></span><sup>20</sup>Only the received StartFrame PDU shall be stored temporary in a local buffer. This is necessary in case of a gateway has temporary no free resources for that frame. The correct protocol and timing

54 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

behaviour is ensured if FrTp sends a FlowControl PDU after a free channel was allocated.

• a free channel resource is available (FrTpRxChannelState = Idle)

[FrTp\\_RxIndication](#page-85-4) shall be terminated without any further action[19](#page-53-1)

data length to indicate start of data reception for an upper layer.c

the upper layer via info parameter of PduR\_FrTpStartOfReception.c

AUTOSAR CP R24-11

.c

TxPduId, which is forwarded by LSduR as a service primitive call of FrIf\_Transmit. After transmission the FrTp module shall wait for reception of consecutive N-PDUs. If no N-PDU response is required by protocol the FrTp module shall continue reception

**[SWS\_FrTp\_01080] N-PDU response handling** dIf transmission of an N-PDU response is required by ISO10681-2 protocol handling, the FrTp module shall send the

**[SWS\_FrTp\_01079] Handling of received N-SDUs** dThe FrTp module shall extract

**[SWS\_FrTp\_01138] Copy process of received N-SDUs** dThe FrTp module shall initiate the copy process of the received N-SDU (fragment) by calling the service primitive

**[SWS\_FrTp\_00421] RX PDU available flag cleared after processing finished** dThe RX\_PDU\_AVAILABLE flag shall be cleared when finished processing the Fr N-PDU.c

The FrTp module could calculate whether all N-PDUs of an N-SDU are received. If the communication is still ongoing the FrTp module shall continue data reception at step

If all FrTp Rx-PDUs of a complete N-SDU transmission have been received the FrTp module shall send an Acknowledgement if required and free the allocated channel ressource. In a next step the FrTp module shall call the service primitive PduR\_FrTpRxIndication with the corresponding [FrTpRxSdu](#page-106-1) ID to signal upper layers

**[SWS\_FrTp\_01081] Free allocated channels after successful reception** dThe FrTp

55 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

module shall free the allocated channel (FrTpRxChannelState = Idle) if

<span id="page-54-0"></span><sup>21</sup>The procedure is also used for the "Routing-On-The-Fly" behaviour for gateways.

corresponding N-PDU (e.g. FlowControl) to the initial sender node.c

the N-SDU data from the received N-PDU data according to [\[1\]](#page-15-0).c

.c

handling.

**Step 15**

**Step 16 - 17**

**Step 18 - 22**

that an N-SDU has been received.

01.

PduR\_FrTpCopyRxData[21](#page-54-0)

• all required response N-PDUs (FlowControl) are transmitted and TxConfirmation

**[SWS\_FrTp\_01083] Successful reception notification handling** dThe FrTp module shall always call the service primitive PduR\_FrTpRxIndication after

• all required response N-PDUs (FlowControl) are transmitted and TxConfirmation

The FrTp according to [\[1\]](#page-15-0) provides a method to receive data with unknown message

**[SWS\_FrTp\_01184] Handling of data reception with unknown message length** dIf a data reception with unknown message length shall be established, the FrTp shall call the API PduR\_FrTpStartOfReception () with an expected data length of zero ("0").c

Note: If the API PduR\_FrTpStartOfReception () is called with a data length of zero ("0") the upper modul shall provide the maximum buffer size that is currently available.

During reception it forwards data received from the FrIf via the LSduR directly to the

56 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

Upper layer, e.g. DCM, shall provide the currently available maximum buffer size.

PduR module shall provide the currently available maximum buffer size.

The FrTp module handles received/transmitted data one frame at a time.

• [FrTp\\_TxConfirmation](#page-86-4) was given with result E\_NOT\_OK.

PduR\_FrTpStartOfReception succeeded. The result shall be E\_OK if

• all N-SDU data are received and

• all N-SDU data are received and

<span id="page-55-0"></span>**7.5.3.1 Receive with unknown message length**

was given.

was given with result E\_OK.

Or

c

c

length.

**ECU scenario**:

**Gateway szenario**:

<span id="page-55-1"></span>**7.5.4 Buffer Handling**

upper layer, no buffering is involved.

During transmission in case of immediate buffer access mode it must provide a temporary buffer to the upper layer which is then directly forwarded via the LSduR to FrIf.

In case of decoupled buffer access mode a static buffer per connection has to be

The service primitives used to request the upper layer to copy the data from/to the buffers provided by FrTp are: PduR\_FrTpCopyTxData and PduR\_FrTpCopyRxData.

**[SWS\_FrTp\_01196] Retry handling when TX buffer is busy** dIf the call for a TxBuffer (service primitive PduR\_FrTpCopyTxData) does not provide a valid buffer and if service primitive notification result type value is BUFREQ\_E\_BUSY, then FrTp module shall try

**[SWS\_FrTp\_01197] Abort transfer when no more TX buffer is available** dIf the call for a TxBuffer (service primitive PduR\_FrTpCopyTxData) does not provide a valid buffer (when [FrTpTimeCs](#page-110-0) expired) and if service primitive notification result type value is BUFREQ\_E\_NOT\_OK, then the transfer shall be aborted by calling

**[SWS\_FrTp\_01084] Support of immediate and decoupled buffer access** dFor Tx

From FrTp's point of view physical FlexRay bandwidth is represented by N-PDUs. As depicted in [Figure](#page-57-0) [7.10](#page-57-0) there is a direct mapping between N-PDUs and L-PDUs (done

57 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

provided to the upper layer and be kept until TriggerTransmit occurs.

up to [FrTpTimeCs](#page-110-0) times to get a valid buffer.c

PduR\_FrTpTxConfirmation with E\_NOT\_OK.c

• "Immediate Buffer Access" mode and

• "Decoupled Buffer Access" mode.

<span id="page-56-1"></span>**7.5.5 Dynamic Bandwidth Assignment**

within FrIf module's frame construction plan).

direction the FlexRay Transport Protocol Layer shall support

<span id="page-56-0"></span>**7.5.4.1 Buffer Access Mode**

c

<span id="page-57-0"></span>**Figure 7.10: Mapping of N-PDUs to N-PDU-Pools**

An [FrTpTxPduPool](#page-113-3) could be referenced by different [FrTpConnection](#page-99-1)s (see also [Section](#page-31-0) [7.3.2.2\)](#page-31-0). Depending on the number of currently active [FrTpConnection](#page-99-1)s the bandwidth (N-PDUs) is shared between them[22](#page-57-1). By supporting dynamic bandwidth

[Figure](#page-58-0) [7.11](#page-58-0) depicts two different scenarios which could be supported with only one FrTp configuration. From gateway's point of view different communication scenarios

**single connection communication** Complete bandwidth (slots) is assigned to one

**multiple connection communication** Bandwidth (slots) is shared between different

<span id="page-57-1"></span><sup>22</sup>Scenario: e.g. gateway communication: For diagnostic communication it is necessary to define a connection to each ECU. In some cases it is required to have a maximum communication in parrallel on the other hand it is required to have maximum bandwidth to exactly on ECU (e.g. reprogramming purpose). If dynamic bandwidth assignment is possible, both scenarios are educible with a minimum

58 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

assignment, a support of different communication scenarios is possible.

communication links to different ECUs (e.g. ECU 1-3).

communication link (e.g. to ECU 2)

amount of FlexRay resources ("slots").

are possible:

<span id="page-58-0"></span>**Figure 7.11: PDU-Pool sharing by different connections**

<span id="page-58-1"></span>**Figure 7.12: Connection Handler for different connections**

59 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

The connection handler controls the partitioning of bandwidth (see [Figure](#page-58-1) [7.12\)](#page-58-1).

The bandwidth assignment can change each communication cycle depending on the active communication links. Especially a gateway could have multiple active communication links in parallel. Hence there are some additional requirements for the FrTp module to handle concurrent connections. Especially for a segmented data transfer it is necessary to ensure that the connection handler could not swap the order of con-

**[SWS\_FrTp\_01088] Ordering of TX N-PDUs** dAll FrTp Tx N-PDUs within an [FrTp-](#page-113-3)[TxPduPool](#page-113-3) shall be listed in ascending order depending on their position within the

**[SWS\_FrTp\_01089] Individual Length of TX N-PDUs** dEach FrTp Tx N-PDU within

**Note**: As depicted in [Figure](#page-57-0) [7.10,](#page-57-0) at the end of a segemnt it could occure that only an L-PDU with less payload could be placed in the schedule. Hence the mapped FrTp

If more than one FrTp Tx N-PDU is used for data transmission within one connection the number of currently used FrTp Tx N-PDUs has to be controlled. Hence a counter is defined to track all initiated but currently not confirmed FrTp Tx N-PDU transmissions.

**[SWS\_FrTp\_01090] Tx PDU pending counter support** dEach FrTpChannel shall

**[SWS\_FrTp\_01091] Tx PDU pending counter increment handling** dThe Tx-PduPendingCounter shall be incremented each time the service primitive LSduR\_- FrIfTransmit was terminated with the return value E\_OK for the corresponding FrTp

<span id="page-59-0"></span>**[SWS\_FrTp\_01092] Tx PDU pending counter decrement handling** dThe Tx-PduPendingCounter shall be decremented each time the service primitive [FrTp\\_-](#page-86-4) [TxConfirmation](#page-86-4) was called with the corresponding parameter [FrTpTxConfirma-](#page-115-1)

<span id="page-59-1"></span><sup>23</sup>This could occure within the dynamic segment if the transfer of the last L-PDU (including consecutive frame) is skipped for the current communication cycle and within the next communication cycle other

<span id="page-59-2"></span><sup>24</sup>ECU specific N-PDU plan means that each N-PDU (uniquely identified by its N-PDU-ID) is mapped to an L-PDU. Each L-PDU is uniquely identified by its parameter set "slot-ID", "cycle counter" and "cycle

60 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

N-PDU should have the corresponding length to prevent waste of bandwidth.

.c

an [FrTpTxPduPool](#page-113-3) could have an individual length.c

implement a runtime variable TxPduPendingCounter.c

consecutive frames are sent in front of the skiped one.

offset". Hence all N-PDUs have an implicit order too.

secutive frames[23](#page-59-1)

.

global N-PDU network plan[24](#page-59-2)

**Note**: See also [Section](#page-31-0) [7.3.2.2](#page-31-0)

Tx N-PDU (TxPduId).c

[tionPduId](#page-115-1).c

**[SWS\_FrTp\_01093] TxConfirmation required from lower layer** dA TxConfirmation shall be given for each transmitted N-PDU by the underlying layer module by calling the corresponding service primitive [FrTp\\_TxConfirmation](#page-86-4) with the corresponding

The communication handler task shall process an active [FrTpConnection](#page-99-1) (referenced by an FrTpChannel) only if the corresponding TxPduPendingCounter is zero at begin of the task. If the TxPduPendingCounter is unequal to zero an FrTp Tx N-PDU confirmation is pending and the processing for the corresponding [FrTpConnection](#page-99-1)

**[SWS\_FrTp\_01094] Processing of active FrTpConnections only when no TX PDU is pending** dAn active [FrTpConnection](#page-99-1) (referenced by FrTpCannel) shall only processed if the TxPduPendingCouter of the corresponding FrTpChannel is zero ("0") at

**[SWS\_FrTp\_01095] No processing of FrTpConnection when TX PDU is pending** dIf the TxPduPendingCouter is unequal to zero ("0") the processing for the corresponding [FrTpConnection](#page-99-1) shall skipped for the current communication handler task.c

**[SWS\_FrTp\_01096] Scheduling of active FrTpConnections** dA communication handler task shall process all active [FrTpConnection](#page-99-1)s alternately[25](#page-60-1) as long as free FrTp

According to [\[1\]](#page-15-0) the FrTp module supports "Transmit Cancellation" for an ongoing FrTp

**[SWS\_FrTp\_01097] Cancel transmit support depends on configuration parameter FrTpTransmitCancellation** dThe "Transmit Cancellation" feature shall be (de)activated by static configuration of the FrTp parameter [FrTpTransmitCancel-](#page-96-0)

**[SWS\_FrTp\_00384] Cancel transmit request** dA Transmit Cancellation request shall be done by the call of the service primitive [FrTp\\_CancelTransmit](#page-81-4) (see

<span id="page-60-1"></span><sup>25</sup>Alternate means that a schedule has to be implemented which processes all active [FrTpConnec](#page-99-1)[tion](#page-99-1)s with one N-PDU per instance. It is recommended to use a simple round-robin method but other

61 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

N-SDU transfer. This functionality could disable by a global compiler switch.

Tx N-PDUs are available within the referenced [FrTpTxPduPool](#page-113-3).c

[FrTpTxConfirmationPduId](#page-115-1).c

is skipped for the current communication handler task.

begin of a communication handler task.c

<span id="page-60-0"></span>**7.5.6 Transmit Cancellation**

[lation](#page-96-0).c

[\[SWS\\_FrTp\\_00150\]](#page-81-0)).c

schedules are also possible.

**[SWS\_FrTp\_01116] Cancel Transmit handling when transmission is ongoing** dWhen a transmission is still in progress, [FrTp\\_CancelTransmit](#page-81-4) shall stop the transmission and shall return E\_OK. When a connection is not active, or when the last N-PDU of a transmission without acknowledgement has already been forwarded

**[SWS\_FrTp\_00385] Cancel Transmit handling when transmission has not been started** dIf the transmit request is pending but the transmission has not started, [FrTp\\_CancelTransmit](#page-81-4) (see [\[SWS\\_FrTp\\_00150\]](#page-81-0)) shall immediately free the con-

A Transmit Cancellation request for an unsegmented data transfer could occur on two

**Before sending the StartFrame (STF)** The Transmit Cancellation Request is effec-

**After sending the StartFrame (STF)** The Transmit Cancellation Request is not effec-

[Figure](#page-61-1) [7.13](#page-61-1) depicts the transmit cancellation behaviour of an unsegmented data trans-

<span id="page-61-1"></span>**Figure 7.13: Transmit Cancellation at unsegmented data transfer**

If a requested but currently not started data transfer shall be cancelled the service primitive [FrTp\\_CancelTransmit](#page-81-4) is called. [FrTp\\_CancelTransmit](#page-81-4) shall cancel

62 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

the requested data transfer. On receiver side no data transfer is recognized.

to the FrIf, [FrTp\\_CancelTransmit](#page-81-4) shall return E\_NOT\_OK.c

<span id="page-61-0"></span>**7.5.6.1 Transmit Cancellation for unsegmented data transfer**

different positions within FrTp module's processing:

tive because of the StartFrame was sent.

nection.c

tive.

fer.

<span id="page-62-0"></span>**7.5.6.2 Transmit Cancellation for segmented data transfer**

different positions within FrTp module's processing:

tive.

ognized.

error code.

mission is finished

A Transmit Cancellation request for a segmented data transfer could occur on three

**Before sending the StartFrame (STF)** The Transmit Cancellation Request is effec-

**After sending the LastFrame (LF)** The Transmit Cancellation Request is not effec-

[Figure](#page-62-1) [7.14](#page-62-1) depicts the transmit cancellation behaviour of a segmented data transfer. If a requested but currently not started data transfer shall be cancelled the service primitive [FrTp\\_CancelTransmit](#page-81-4) is called. On receiver side no data transfer is rec-

<span id="page-62-1"></span>**Figure 7.14: Transmit Cancellation at segmented data transfer**

If an ongoing data transfer shall be cancelled, the service primitive [FrTp\\_Cancel-](#page-81-4)[Transmit](#page-81-4) is called. [FrTp\\_CancelTransmit](#page-81-4) shall cancel the current data transfer process. On receiver side an initial data reception is recognized and processed (e.g. call of service primitive PduR\_FrTpStartOfReception, send FlowControl N-PDU etc.).

If no retry is configured, this timeout is used to cancel the current reception by calling the service primitive PduR\_FrTpRxIndication with the corresponding notification result

If retry is configured, the receiver sends an additional FlowControl[26](#page-62-2). After a configured amount of retries the final timeout is used to cancel the current reception by calling

<span id="page-62-2"></span><sup>26</sup>**Note**: On sender site the additional FlowControl is received as an unexpected N-PDU and is ignored.

63 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

If the sender cancels data transfer a timeout occurs on receiver side.

tive because of because after having transmitted the LastFrame (LF) the trans-

**Within an ongoing data transfer** The Transmit Cancellation Request is effective.

the service primitive PduR\_FrTpRxIndication with the corresponding notification result

**[SWS\_FrTp\_00242] Bandwith control parameter BC change due to change parameter request** dThe FrTp module shall change the ISO10681-2 FlowControl PDU

during runtime if the corresponding API service primitive [FrTp\\_ChangeParameter](#page-81-5) is

**[SWS\_FrTp\_01195] BC parameter layout** dThe layout of the BC parameter shall be identical to the layout in the FC(CTS) frame: The [FrTpMaxNbrOfNPduPerCycle](#page-108-0) shall be placed in bits 3..7, the [FrTpSCexp](#page-109-0) in the bits 0...2. The upper byte of the parameter

**[SWS\_FrTp\_01115] Decline change parameter requests for ongoing receptions** dA change parameter request during an ongoing reception shall be terminated with

**[SWS\_FrTp\_01156] Usage of new parameter usage after successful change request** dThe FrTp module shall use the new BandwidthControl parameters for the cor-

**Note**: Bandwidth Control is part of the runtime parameter set. For details please refer

The FrTp module requires different timing parameters for communication handling.

<span id="page-63-2"></span>**[SWS\_FrTp\_01099] FrTp timer support** dThe FrTp module shall support the different timers and their start/stop conditions for communication handling as defined in [Figure](#page-64-0)

64 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

error code.

called.c

is not used.c

return value of E\_NOT\_OK.c

to chapter [Section](#page-36-0) [7.3.3.3.](#page-36-0)

<span id="page-63-0"></span>**7.5.7 Change FrTp Parameter**

parameter(s) of BandwidthControl (BC)

• [FrTpSCexp](#page-109-0) (please refer to [\[1\]](#page-15-0))

• [FrTpMaxNbrOfNPduPerCycle](#page-108-0) (please refer to [\[1\]](#page-15-0))

responding connection if the change was successfully executed.c

<span id="page-63-1"></span>**7.5.8 Timing parameter and timeout behaviour**

This chapter defines the timing and timeout behaviour.

[7.15,](#page-64-0) [Figure](#page-65-0) [7.16](#page-65-0) and Table [Table](#page-0-0) [7.1.](#page-0-0)c

FrTp\_RxIndication(STF N-PDU)

**FrTp (Receiver)**

LSduR\_FrIfTransmit(FC N-PDU)

FrTp\_TxConfirmation(FC N-PDU)

LSduR\_FrIfTransmit(FC N-PDU)

LSduR\_FrIfTransmit(FC N-PDU)

LSduR\_FrIfTransmit(FC N-PDU)

FrTp\_TxConfirmation(FC N-PDU)

PduR\_FrTpRxIndication (SDU-ID,..)

FrTp\_TxConfirmation(FC N-PDU)

FrTp\_TxConfirmation(FC N-PDU)

FRTP\_TIME\_BR

FRTP\_TIME\_AR

FRTP\_TIME\_CR

FRTP\_TIME\_CR

FRTP\_TIME\_AR

FRTP\_TIME\_AR

FRTP\_TIME\_CR

FRTP\_TIME\_CR

FRTP\_TIME\_BR

FRTP\_TIME\_AR

FRTP\_TIME\_BR

FRTP\_TIME\_BR

LSduR\_FrIfTransmit(STF N-PDU) FrTp\_TxConfirmation(STF N-PDU)

**FrTp (Sender)**

FrTp\_Transmit (SDU-ID, ..)

PduR\_FrTpTxConfirmation (SDU-ID,..)

**call**

FrTp\_RxIndication(FC N-PDU) LSduR\_FrIfTransmit(CF N-PDU)

LSduR\_FrIfTransmit(CF N-PDU)

FrTp\_RxIndication(FC N-PDU)

FrTp\_RxIndication(FC N-PDU)

LSduR\_FrIfTransmit(CF N-PDU)

LSduR\_FrIfTransmit(CF N-PDU)

<span id="page-64-0"></span>FrTp\_RxIndication(FC N-PDU)

FRTP\_TIME\_AS

FRTP\_TIME\_BS

FRTP\_TIME\_CS FRTP\_TIME\_AS

FRTP\_TIME\_CS FRTP\_TIME\_AS

FRTP\_TIME\_BS

FRTP\_TIME\_BS

FRTP\_TIME\_CS FRTP\_TIME\_AS

FRTP\_TIME\_CS FRTP\_TIME\_AS

FRTP\_TIME\_BS

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

FrTp\_TxConfirmation(LF N-PDU) FrTp\_RxIndication(LF N-PDU)

**Figure 7.15: Timing parameter definition for one PDU transmission per Main-Function**

As described above it is possible to transmit more than one N-PDU per connection within on FlexRay Communication Cycle. Hence the communication handler shall be able to call LSduR\_FrTpTransmit API several times (depending on available N-PDUs within the Tx-PDU-Pool) independent whether [FrTp\\_TxConfirmation](#page-86-4) for the previously transmitted N-PDUs is given. Due to that, timing behaviour (e.g. Start FRTP\_Time\_AS etc.) is different too. If more than one N-PDU shall be transmitted

65 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

within one Main-Function call the timing behaviour is depict in [Figure](#page-65-0) [7.16.](#page-65-0)

AUTOSAR CP R24-11

PduR\_FrTpProvideRxBuffer (SDU-ID, ..)

FrTp\_RxIndication(STF N-PDU)

**FrTp (Receiver)**

LSduR\_FrIfTransmit(FC N-PDU)

FrTp\_TxConfirmation(FC N-PDU)

FrTp\_RxIndication(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

LSduR\_FrIfTransmit(FC N-PDU)

FrTp\_TxConfirmation(FC N-PDU)

FrTp\_RxIndication(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

FrTp\_TxConfirmation(FC N-PDU)

LSduR\_FrIfTransmit(FC N-PDU)

LSduR\_FrIfTransmit(FC N-PDU)

PduR\_FrTpRxIndication (SDU-ID,..)

PduR\_FrTpProvideRxBuffer (SDU-ID, ..)

*FRTP\_TIME\_BR*

*FRTP\_TIME\_AR*

*FRTP\_TIME\_CR*

*FRTP\_TIME\_BR*

*FRTP\_TIME\_AR*

*FRTP\_TIME\_CR*

*FRTP\_TIME\_BR*

*FRTP\_TIME\_AR*

*FRTP\_TIME\_BR*

*FRTP\_TIME\_AR*

LSduR\_FrIfTransmit(STF N-PDU)

**FrTp (Sender)**

FrTp\_TxConfirmation(STF N-PDU)

FrTp\_Transmit (SDU-ID, ..)

PduR\_FrTpTxConfirmation (SDU-ID,..)

**Function call**

FrTp\_RxIndication(FC N-PDU) LSduR\_FrIfTransmit(CF N-PDU)

LSduR\_FrIfTransmit(CF N-PDU) LSduR\_FrIfTransmit(CF N-PDU)

FrTp\_TxConfirmation(CF N-PDU) FrTp\_TxConfirmation(CF N-PDU)

FrTp\_RxIndication(FC N-PDU)

LSduR\_FrIfTransmit(CF N-PDU)

LSduR\_FrIfTransmit(LF N-PDU) LSduR\_FrIfTransmit(CF N-PDU)

FrTp\_TxConfirmation(CF N-PDU) FrTp\_TxConfirmation(CF N-PDU)

<span id="page-65-0"></span>FrTp\_RxIndication(FC N-PDU)

For details please refer to [Section](#page-36-0) [7.3.3.3.](#page-36-0)

*FRTP\_TIME\_AS*

*FRTP\_TIME\_BS*

*FRTP\_TIME\_CS*

*FRTP\_TIME\_BS*

*FRTP\_TIME\_CS*

*FRTP\_TIME\_BS*

*FRTP\_TIME\_AS*

*FRTP\_TIME\_BS*

*FRTP\_TIME\_AS*

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

*FR Communication Cycle n+3*

*FR Communication Cycle n*

*FR Communication Cycle n+1*

*FR Communication Cycle n+2*

FrTp\_RxIndication(FC N-PDU) FrTp\_TxConfirmation(FC N-PDU)

*FR Communication Cycle n+4*

*FR Communication Cycle n+5*

FrTp\_TxConfirmation(LF N-PDU) FrTp\_RxIndication(LF N-PDU)

*FR Communication Cycle n+6*

**Figure 7.16: Timing parameter definition for multiple PDU transmission per Main-**

**Note**: Bandwidth Control restricts the number of N-PDUs per Flexray-Cycle. This has an impact to FrTp\_Time\_CS and. Hence that time depends on implementation (task schedule of [FrTp\\_MainFunction](#page-87-3) and the corresponding FlowControl Parameters)

66 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Condition:**

LSduR\_- FrTpTransmit

LSduR\_- FrTpTransmit

[FrTp\\_-](#page-86-4)

(STF), [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

(FC), [FrTp\\_-](#page-86-4)

(CF), [FrTp\\_-](#page-86-4)

(LF)

(FC), [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

(CF), [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

(LF)

(FC), [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

(CF)

(FC)

**Table 7.1: Timing parameter for the FrTp module**

67 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

[FrTp\\_-](#page-86-4)

[FrTp\\_-](#page-86-4)

[FrTp\\_-](#page-85-4) [RxIndication](#page-85-4) (STF), [FrTp\\_-](#page-86-4)

[TxConfirmation](#page-86-4)

[TxConfirmation](#page-86-4)

[TxConfirmation](#page-86-4)

[TxConfirmation](#page-86-4)

[TxConfirmation](#page-86-4)

[TxConfirmation](#page-86-4) (CF), [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

**Timing Parameter: Description: Timer Start**

This is a performance requirement.

The maximum time is controlled by the

The time depends on implementation and the

The time depends on implementation and the

The maximum time is controlled by the

The maximum time is controlled by the

FRTP\_TIME\_AS Time for transmission of any FrTp N-PDU on the sender side.

global FlexRay schedule.

N-PDU on the receiver side. This is a performance requirement.

global FlexRay schedule.

FRTP\_TIMEOUT\_AR.

FRTP\_TIMEOUT\_BS.

FRTP\_TIME\_BS Time until reception of the next FlowControl N-PDU.

FRTP\_TIME\_BR Time until transmission of the next

FRTP\_TIME\_CR Time until reception of the next

FlowControl N-PDU.

ConsecutiveFrame N-PDU.

FRTP\_TIMEOUT\_CR.

FRTP\_TIME\_CS Time (in seconds) until transmission of the

N-PDU.

S/s ... sender R/r ... receiver The maximum time is controlled by the

next ConsecutiveFrame N-PDU / LastFrame

FRTP\_TIMEOUT\_AS.

FRTP\_TIME\_AR Time for transmission of FlowControl FrTp

AUTOSAR CP R24-11

**Timer Stop Condition:**

[TxConfirmation](#page-86-4)

[TxConfirmation](#page-86-4)

[FrTp\\_-](#page-86-4)

[FrTp\\_-](#page-86-4)

[FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

LSduR\_- FrTpTransmit

[FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

(CF) [FrTp\\_-](#page-85-4) [RxIndication](#page-85-4)

(LF)

(CF)

LSduR\_- FrTpTransmit

(FC)

(FC)

Abort message transmission[28](#page-67-2)

free the [FrTpTxPdu](#page-114-1).

E\_NOT\_OK.

• Call LSduR\_FrIfCancelTransmit and

• issue PduR\_FrTpTxConfirmation with the corresponding [FrTpTxSdu](#page-105-0) ID and

Abort message reception and issue PduR\_FrTpRxIndication with the corresponding [FrTpRxSdu](#page-106-1) ID.

Abort message transmission and issue PduR\_FrTpTxConfirmation with the

Abort message reception and issue PduR\_FrTpRxIndication with the

Abort message reception and issue PduR\_FrTpRxIndication with the corresponding [FrTpRxSdu](#page-106-1) ID.

Abort message transmission and issue PduR\_FrTpTxConfirmation with the

corresponding [FrTpTxSdu](#page-105-0) ID and E\_NOT\_OK.

corresponding [FrTpRxSdu](#page-106-1) ID and E\_NOT\_OK.

corresponding [FrTpTxSdu](#page-105-0) ID and E\_NOT\_OK.

**[SWS\_FrTp\_01100] Timeout behaviour for FrTp module** d

**Timeout Parameter: Cause: Action:**

.

received (lost, overwritten) on the receiver

initiated on the receiver side after receiving the next consecutive frame (STF or last CF of a block or LF) or after the transmit confirmation

Several counters are used to handle the different retry attempts. This chapter defines these different counters and their increasing and decreasing behaviour. Each counter is limited by a specified value. The figure below shows the different interactions be-

<span id="page-67-2"></span><span id="page-67-1"></span><sup>27</sup>This could occur if an N-PDU was suspended several times within the dynamic segment

<span id="page-67-3"></span><sup>29</sup>This could occur if an N-PDU is suspended serveral times within the dynamic segment.

<sup>28</sup>**Note**: In FlexRay the transmission confirmation doesn't provide an End-To-End confirmation as on other bus protocols (e.g. CAN). This means that a transmission confirmation is provided as soon/only if the L-PDU was passed over the network. Hence if no confirmation occurs, the L-PDU is still stuck within the message buffer of the FlexRay controller, which is occupied and cannot be usesd in the meantime.

<span id="page-67-4"></span><sup>30</sup>This colud occur in case preceding FlowControl N-PDU not received (lost, overwritten) on overall

68 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

overwritten) on the sender side.

for the flow control (WT) frame.

initiated on the sender side in time after receiving the flow control frame (CTS).

.

FRTP\_TIMEOUT\_AS Any FrTp N-PDU not transmitted in time on the sender side[27](#page-67-1)

FRTP\_TIMEOUT\_AR Any FrTp FC N-PDU not transmitted in time on the receiver side[29](#page-67-3)

FRTP\_TIMEOUT\_CR ConsecutiveFrame or Last Frame N-PDU not

FRTP\_TIMEOUT\_BS FlowControl N-PDU not received (lost,

side[30](#page-67-4) .

FRTP\_TIMEOUT\_BR Any FrTp FC N-PDU transmission is not

FRTP\_TIMEOUT\_CS Any FrTp CF N-PDU transmission is not

tween timer, counter and function calls.

c

<span id="page-67-0"></span>**7.6 Counters**

sender side.

AUTOSAR CP R24-11

.

LSduR

**SF** RxInd() StartOf

Transmit()

Transmit()

Transmit()

**FC.WAIT**

**Cycle n+2**

**Cycle n+1**

PduR FrTp FrIf FR FrIf FrTp PduR

**Cycle n**

**FC.WAIT**

**Cycle n+3**

**FC.CTS**

**Cycle n+4**

Slot

**t t t t t t t t**

**Figure 7.17: Counter, timer and function call interaction**

Counts the number of transmittes FlowControl.Wait frames[31](#page-68-0)

error, e.g. bad SN in a CF.

on receiver site initiated due to a frame

The FrTp module shall support the counters and corresponding limits as defined in this table.

**[SWS\_FrTp\_01114] FrTp counter limitation** dEach FrTp Counter shall be limited by

<span id="page-68-0"></span><sup>31</sup>The limit of COUNTER\_FCWT shall be in relation to the task to get an RxBuffer (service primitive call PduR\_FrTpCopyRxData). The frequency of buffer request retries must be equal/higher than the

69 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**CF** RxInd()

*Timeout\_BS*

RxInd()

RxInd() Transmit()

RxInd()

Transmit()

LSduR

Transmit()

RxInd()

RxInd()

RxInd() Transmit()

**t**

<span id="page-68-1"></span>**[SWS\_FrTp\_01105] FrTp counter support** d

a max value as defines in [\[SWS\\_FrTp\\_01105\]](#page-68-1).c

FC.WAIT transmission frequency.

COUNTER\_FCWT On receiver site:

c

**Counter Name: Counter Description: Limit:**

Counter\_RX\_RN Counts the transmission retry requests

Transmit()

AUTOSAR CP R24-11

Reception()

SOR()

SOR()

SOR()

CRxD

SOR .. StartOfReception() CRxD .. CopyRxData() RxInd .. RxIndication()

No Buffer

No Buffer

No Buffer

Buffer

*Timeout\_CR*

**t**

[FrTpMaxFCWait](#page-108-1)

[FrTpMaxRn](#page-109-1)

*Counter MaxFcWait*

RxInd()

Transmit()

Transmit()

Transmit()

RxInd()

*Counter MaxFcWait*

• Abort reception by calling service primitive PduR\_FrTpRxIndication with

FRTP\_E\_UNINIT 0x01

<span id="page-69-4"></span><span id="page-69-3"></span>FRTP\_E\_INVALID\_PDU\_SDU\_ID 0x03

<span id="page-69-5"></span><span id="page-69-2"></span>FRTP\_E\_UMSG\_LENGTH\_ERROR 0x06

FRTP\_E\_INIT\_FAILED 0x08

• Send FlowControl.ABT (if aFlowControl is possible)

**[SWS\_FrTp\_01113] Handling when FrTp counter elapsed** d

COUNTER\_RX\_RN **Case a) Segmented - Acknowledged transmission**

E\_NOT\_OK

If a counter of has been reached, the FrTp module shall react as defined in this table.

Section "Error Handling" of the document [\[6\]](#page-15-8) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

**[SWS\_FrTp\_01201] Definiton of development errors in module FrTp** d

*Type of error Related error code Error value*

NULL-Pointer on any API call FRTP\_E\_PARAM\_POINTER 0x02

API call with invalid Parameter FRTP\_E\_INVALID\_PARAMETER 0x04

70 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Counter Name: Handling if counter has been reached:**

COUNTER\_FCWT Abort transmission

<span id="page-69-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-69-1"></span>**7.7.1 Development Errors**

API service call without module initialization: Exception: a) FrTp\_Init() b) FrTp\_GetVersionInfo()

Transmission of unknown message length is

FrTp initialization has been failed; e.g. selected

detected but not configured.

configuration set doesn't exist.

API call with invalid SDU-ID (PduR) or PDU-ID (Fr

BSW modules.

If)

c

c

<span id="page-70-3"></span>**7.7.2 Runtime Errors**

<span id="page-70-4"></span>**7.7.3 Production Errors**

*Secondary Parameters:*

c

There are no production errors.

<span id="page-70-5"></span>**7.7.4 Extended Production Errors**

*Time Required:* Not applicable

*Monitor Frequency:* on event

**FRTP\_E\_FRTIMEOUTAS\_TIMEOUT\_OCCURRED** d

c

<span id="page-70-2"></span>**[SWS\_FrTp\_01208] Definiton of runtime errors in module FrTp** d

<span id="page-70-1"></span><span id="page-70-0"></span>*Type of error Related error code Error value* Segmentation is required for a 1:n connection FRTP\_E\_SEG\_ERROR 0x05 No free channel available FRTP\_E\_NO\_CHANNEL 0x07

**[SWS\_FrTp\_00361] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00362] Specification of Extended Production Error**

5

71 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Error Name:* FRTP\_E\_FRTPTIMEOUTAR\_TIMEOUT\_OCCURRED *Short Description:* If FR TP detects a C\_Ar timeout, FR TP shall report a

Production Error to DEM.

FRTP\_E\_FRTPTIMEOUTAS\_OCCURRED Extended

FRTP\_E\_FRTPTIMEOUTAR\_OCCURRED Extended

The condition under which the FAIL and/or PASS detection is

*Error Name:* FRTP\_E\_FRTIMEOUTAS\_TIMEOUT\_OCCURRED *Short Description:* If FR TP detects a C\_As timeout, FR TP shall report a

Production Error to DEM.

*Detection Criteria:* Fail FR TP C\_As timeout is expired

active: None

**FRTP\_E\_FRTPTIMEOUTAR\_TIMEOUT\_OCCURRED** d

4

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00363] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00364] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

72 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Error Name:* FRTP\_E\_FRTPTIMEBR\_TIMEOUT\_OCCURRED *Short Description:* If FR TP detects a C\_Br timeout, FR TP shall report a

Production Error to DEM.

*Detection Criteria:* Fail FR TP C\_Br timeout is expired

active: None

*Error Name:* FRTP\_E\_FRTPTIMEOUTBS\_TIMEOUT\_OCCURRED *Short Description:* If FR TP detects a C\_Bs timeout, FR TP shall report a

Production Error to DEM.

*Detection Criteria:* Fail FR TP C\_Bs timeout is expired

active: None

The condition under which the FAIL and/or PASS detection is

FRTP\_E\_FRTPTIMEOUTBS\_OCCURRED Extended

The condition under which the FAIL and/or PASS detection is

FRTP\_E\_FRTPTIMEBR\_TIMEOUT\_OCCURRED Extended

The condition under which the FAIL and/or PASS detection is

*Detection Criteria:* Fail FR TP C\_Ar timeout is expired

active: None

**FRTP\_E\_FRTPTIMEOUTBS\_TIMEOUT\_OCCURRED** d

*Time Required:* Not applicable

*Time Required:* Not applicable

*Time Required:* Not applicable

*Monitor Frequency:* on event

**FRTP\_E\_FRTPTIMEBR\_TIMEOUT\_OCCURRED** d

*Monitor Frequency:* on event

*Monitor Frequency:* on event

*Secondary Parameters:*

*Secondary Parameters:*

*Secondary Parameters:*

c

c

c

**[SWS\_FrTp\_00365] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00366] Specification of Extended Production Error**

Extended Production Error to DEM.

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00367] Specification of Extended Production Error**

*Error Name:* FRTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED *Short Description:* If FR TP receives swapped consecutive frames, FR TP shall

Extended Production Error to DEM. *Detection Criteria:* Fail FR TP receives swapped consecutive frames

> Pass [FrTp\\_Init](#page-79-3) function call 5

73 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Error Name:* FRTP\_E\_FRTPTIMEOUTCR\_TIMEOUT\_OCCURRED *Short Description:* If FR TP detects a C\_Cr timeout, FR TP shall report a

*Detection Criteria:* Fail FR TP C\_Cr timeout is expired

active: None

**FRTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED** d

report a

FRTP\_E\_FRTPTIMECS\_TIMEOUT\_OCCURRED Extended

The condition under which the FAIL and/or PASS detection is

FRTP\_E\_FRTPTIMEOUTCR\_TIMEOUT\_OCCURRED

The condition under which the FAIL and/or PASS detection is

FRTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED

*Error Name:* FRTP\_E\_FRTPTIMECS\_TIMEOUT\_OCCURRED *Short Description:* If FR TP detects a C\_Cs timeout, FR TP shall report a

Production Error to DEM.

*Detection Criteria:* Fail FR TP C\_Cs timeout is expired

active: None

**FRTP\_E\_FRTPTIMEOUTCR\_TIMEOUT\_OCCURRED** d

**FRTP\_E\_FRTPTIMECS\_TIMEOUT\_OCCURRED** d

*Time Required:* Not applicable

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Monitor Frequency:* on event

*Secondary Parameters:*

*Secondary Parameters:*

c

c

4

**[SWS\_FrTp\_00368] Specification of Extended Production Error**

*Error Name:* FRTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED *Short Description:* If FR TP detects missing consecutive frames, FR TP shall report

Extended Production Error to DEM. *Detection Criteria:* Fail FR TP detects missed consecutive frames

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00369] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

74 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Short Description:* If FR TP receives FC.Ovflw frame, FR TP shall report a

*Detection Criteria:* Fail FR TP receives FC.Ovflw frame

active: None

**FRTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED** d

active: None

*Error Name:* FR\_E\_FC\_OVERFLOW\_RECEIVED

to DEM.

active: None

a

*Time Required:* Not applicable

*Time Required:* Not applicable

**FR\_E\_FC\_OVERFLOW\_RECEIVED** d

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Monitor Frequency:* on event

*Monitor Frequency:* on event

The condition under which the FAIL and/or PASS detection is

FRTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED

The condition under which the FAIL and/or PASS detection is

FR\_E\_FC\_OVERFLOW\_RECEIVED Extended Production Error

The condition under which the FAIL and/or PASS detection is

*Secondary Parameters:*

*Secondary Parameters:*

*Secondary Parameters:*

c

c

c

FR\_E\_FC\_OVERFLOW\_TRANSMITTED Extended Production

The condition under which the FAIL and/or PASS detection is

FR\_E\_FC\_ABORT\_RECEIVED Extended Production Error to

The condition under which the FAIL and/or PASS detection is

FR\_E\_FC\_ABORT\_TRANSMITTED Extended Production Error

The condition under which the FAIL and/or PASS detection is

**[SWS\_FrTp\_00370] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00371] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

**[SWS\_FrTp\_00372] Specification of Extended Production Error**

Pass [FrTp\\_Init](#page-79-3) function call

5

75 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Short Description:* If FR TP transmits FC.Abt frame, FR TP shall report a

*Short Description:* If FR TP receives FC.Abt frame, FR TP shall report a

*Detection Criteria:* Fail FR TP receives FC.Abt frame

active: None

*Error Name:* FR\_E\_FC\_ABORT\_TRANSMITTED

to DEM.

*Detection Criteria:* Fail FR TP transmits FC.Abt frame

active: None

*Short Description:* If FR TP transmits FC.Ovflw frame, FR TP shall report a

**FR\_E\_FC\_OVERFLOW\_TRANSMITTED** d

*Time Required:* Not applicable

*Monitor Frequency:* on event

**FR\_E\_FC\_ABORT\_RECEIVED** d

*Time Required:* Not applicable

**FR\_E\_FC\_ABORT\_TRANSMITTED** d

*Monitor Frequency:* on event

*Secondary Parameters:*

*Secondary Parameters:*

*Secondary Parameters:*

c

c

*Error Name:* FR\_E\_FC\_OVERFLOW\_TRANSMITTED

Error to DEM.

active: None

*Error Name:* FR\_E\_FC\_ABORT\_RECEIVED

DEM.

*Detection Criteria:* Fail FR TP transmits FC.Ovflw frame

4

76 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Time Required:* Not applicable

The module does not report security events.

*Monitor Frequency:* on event

<span id="page-75-0"></span>**7.8 Security Events**

c

This chapter lists all included types for FlexRay Transport Layer and their correspond-

**[SWS\_FrTp\_00141] Import of standard return type** dStd\_ReturnType shall be

**[SWS\_FrTp\_01164] Import of version info type** dStd\_VersionInfoType shall be

**[SWS\_FrTp\_01165] Import of buffer request return type** dBufReq\_ReturnType

**[SWS\_FrTp\_01167] Import of PDU ID type** dPduIdType shall be imported from

**[SWS\_FrTp\_01168] Import of PDU info type** dPduInfoType shall be imported from

**[SWS\_FrTp\_01169] Import of PDU length type** dPduLengthType shall be imported

**[SWS\_FrTp\_01170] Import of retry info type** dRetryInfoType shall be imported

**[SWS\_FrTp\_01178] Import of TP parameter type** dTPParameterType shall be im-

**[SWS\_FrTp\_91000] Definition of imported datatypes of module FrTp** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TPParameterType

5

77 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-76-0"></span>**8 API specification**

<span id="page-76-1"></span>**8.1 Imported types**

imported from Std\_Types.h.c

imported from Std\_Types.h.c

ComStack\_Types.h.c

ComStack\_Types.h.c

from ComStack\_Types.h.c

from ComStack\_Types.h.c

Comtype

ported from ComStack\_Types.h.c

*Module Header File Imported Type*

shall be imported from ComStack\_Types.h.c

ing header files.

4

• Post-build selctable, where more than one configuration is located in the ECU,

• Post-build loadable, where one configuration is located in the ECU. This configu-

A pointer to an instance of this structure will be used in the initialization of the FlexRay Transport

The outline of the structure is defined in chapter 10 Configuration Specification

78 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

Basically there is no restriction to mix both selectable and loadable. Typically the postbuild loadable is located in its own flash sector where it can be reprogrammed without

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

The post-build-time configuration fulfills two functionalities:

and one is selected at init of the FrTp module

ration may be reprogrammed after compile-time

<span id="page-77-2"></span>implementation specific *Type* –

Protocol.

*Comment* –

**[SWS\_FrTp\_01194] Definition of datatype FrTp\_ConfigType** d

*Description* This is the base type for the configuration of the FlexRay Transport Protocol

c

<span id="page-77-0"></span>**8.2 Type definitions**

<span id="page-77-1"></span>**8.2.1 FrTp\_ConfigType**

affecting other modules/applications.

*Name* FrTp\_ConfigType

*Kind* Structure

*Available via* FrTp.h

*Elements*

c

<span id="page-78-1"></span>**8.3 Function definitions**

<span id="page-78-3"></span>**8.3.1.1 FrTp\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-21-7)

*Syntax* void FrTp\_GetVersionInfo (

)

*Description* Returns the version information.

*Service Name* FrTp\_GetVersionInfo

*Service ID [hex]* 0x27

*Return value* None

*Available via* FrTp.h

[POINTER](#page-69-4) and return E\_NOT\_OK.c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-78-4"></span>**[SWS\_FrTp\_00215] Definition of API function FrTp\_GetVersionInfo**

<span id="page-78-5"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_FrTp\_00498] Version info functionality depends on configuration parameter FrTpVersionInfoApi** dThe function [FrTp\\_GetVersionInfo](#page-78-5) shall be pre compile time configurable On/Off by the configuration parameter: [FrTpVersionInfoApi](#page-97-0)c

<span id="page-78-0"></span>**[SWS\_FrTp\_01150] Raise development error when get version info is called with invalid version info pointer** dIf development error detection for the [FrTp\\_GetVer](#page-78-5)[sionInfo](#page-78-5) is enabled: the function [FrTp\\_GetVersionInfo](#page-78-5) shall check the parameter versioninfo for being valid. If the check for FrTpRxPduInfoPtr fails, the function [FrTp\\_GetVersionInfo](#page-78-5) shall raise the development error [FRTP\\_E\\_PARAM\\_-](#page-69-4)

79 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-78-2"></span>**8.3.1 Standard functions**

d

c

<span id="page-79-0"></span>**8.3.2 Initialization and Shutdown**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-21-8)

*Syntax* void FrTp\_Init (

)

*Service Name* FrTp\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTp.h

<span id="page-79-2"></span>**8.3.2.2 FrTp\_Shutdown**

*Service ID [hex]* 0x01

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTp.h

*Service Name* FrTp\_Shutdown

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrTp\_Shutdown (

<span id="page-79-4"></span>void )

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-79-5"></span>**[SWS\_FrTp\_00147] Definition of API function FrTp\_Init**

<span id="page-79-3"></span>[const FrTp\\_ConfigType\\*](#page-77-2) configPtr

*Parameters (in)* configPtr Pointer to FlexRay Transport Protocol configuration.

during configuration time (e.g. by configuration tool).

**[SWS\_FrTp\_00148] Definition of API function FrTp\_Shutdown** d

*Description* This service initializes all global variables of a FlexRay Transport Layer instance and set it in the

*Description* This service closes all pending transport protocol connections by simply stopping operation,

80 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

frees all resources and stops the FrTp Module

idle state. It has no return value because software errors in initialisation data shall be detected

<span id="page-79-1"></span>**8.3.2.1 FrTp\_Init**

d

c

c

<span id="page-80-1"></span>**8.3.3 Normal Operation**

<span id="page-80-2"></span>**8.3.3.1 FrTp\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTp.h

c

*Service Name* FrTp\_Transmit

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrTp\_Transmit (

)

*Description* Requests transmission of a PDU.

new data are available for transmission.

[FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3) and return E\_NOT\_OK.c

ment error [FRTP\\_E\\_PARAM\\_POINTER](#page-69-4) and return E\_NOT\_OK.c

**[SWS\_FrTp\_00149] Definition of API function FrTp\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

**Note**: The service primitive [FrTp\\_Transmit](#page-80-3) sets the flag TX\_SDU\_AVAILABLE if

**[SWS\_FrTp\_01139] Raise development error when transmit is called with invalid PDU ID** dIf development error detection for the [FrTp\\_Transmit](#page-80-3) is enabled: the function [FrTp\\_Transmit](#page-80-3) shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function [FrTp\\_Transmit](#page-80-3) shall raise the development error

<span id="page-80-0"></span>**[SWS\_FrTp\_01140] Raise development error when transmit is called with invalid PDU info pointer** dIf development error detection for the [FrTp\\_Transmit](#page-80-3) is enabled: the function [FrTp\\_Transmit](#page-80-3) shall check the parameter PduInfoPtr for being valid. If the check for PduInfoPtr fails, the function [FrTp\\_Transmit](#page-80-3) shall raise the develop-

81 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-80-3"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-81-2"></span>**8.3.3.2 FrTp\_CancelTransmit**

*Service Name* FrTp\_CancelTransmit

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTp.h

<span id="page-81-3"></span>**8.3.3.3 FrTp\_ChangeParameter**

*Service Name* FrTp\_ChangeParameter

*Service ID [hex]* 0x4b

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType FrTp\_ChangeParameter ( PduIdType id,

uint16 value

c

*Sync/Async* Synchronous

<span id="page-81-4"></span>)

module.

*Syntax* Std\_ReturnType FrTp\_CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

<span id="page-81-0"></span>**[SWS\_FrTp\_00150] Definition of API function FrTp\_CancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

<span id="page-81-1"></span>**[SWS\_FrTp\_01141] Raise development error when cancel transmit is called with invalid PDU ID** dIf development error detection for the [FrTp\\_CancelTransmit](#page-81-4) is enabled: the function [FrTp\\_CancelTransmit](#page-81-4) shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function [FrTp\\_CancelTransmit](#page-81-4) shall raise the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3) and return E\_NOT\_OK.c

**[SWS\_FrTp\_00151] Definition of API function FrTp\_ChangeParameter** d

id Identification of the PDU which the parameter change shall affect.

parameter ID of the parameter that shall be changed.

value The new value of the parameter. 5

82 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-81-5"></span>TPParameterType parameter,

E\_NOT\_OK: The parameter change was rejected.

4

**Note**: The service [FrTp\\_ChangeParameter](#page-81-5) is used to change the transport protocol

**[SWS\_FrTp\_01143] Raise development error when change parameter is called with invalid parameter ID** dIf development error detection for the [FrTp\\_ChangePa](#page-81-5)[rameter](#page-81-5) is enabled: the function [FrTp\\_ChangeParameter](#page-81-5) shall check the parameter Id for being valid. If the check for Id fails, the function [FrTp\\_ChangeParame](#page-81-5)[ter](#page-81-5) shall raise the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3) and return

**[SWS\_FrTp\_01144] Raise development error when change parameter is called with invalid parameter** dIf development error detection for the [FrTp\\_ChangeParam](#page-81-5)[eter](#page-81-5) is enabled: the function [FrTp\\_ChangeParameter](#page-81-5) shall check the parameter for being valid. If the check for parameter fails, the function [FrTp\\_ChangeParam](#page-81-5)[eter](#page-81-5) shall raise the development error [FRTP\\_E\\_INVALID\\_PARAMETER](#page-69-5) and return

**[SWS\_FrTp\_01172] Definition of API function FrTp\_CancelReceive** d

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

5

83 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrTp.h

parameter Bandwidth Control (BC).

c

E\_NOT\_OK.c

E\_NOT\_OK.c

<span id="page-82-0"></span>**8.3.3.4 FrTp\_CancelReceive**

*Service Name* FrTp\_CancelReceive

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType FrTp\_CancelReceive (

<span id="page-82-1"></span>PduIdType RxPduId

E\_NOT\_OK: Cancellation was rejected by the destination module.

4 *Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

**[SWS\_FrTp\_01180] Raise development error when cancel receive is called with**

The function [FrTp\\_CancelReceive](#page-82-1) shall check the parameter RxPduId for being valid. If the check for RxPduId fails, the function shall raise the development error

**[SWS\_FrTp\_01181] Abort reception when cancel receive provides a valid RX PDU ID** dThe FrTp shall abort the reception of the current N-PDU if the service [FrTp\\_-](#page-82-1)

**[SWS\_FrTp\_01182] Reject cancel receive for unsgemented reception or when processing last frame** dThe FrTp shall reject the request for receive cancellation in

• in case the FrTp is in the process of receiving the LastFrame of the N-SDU

**[SWS\_FrTp\_01183] Return handling for cancel receive after success** dIf the [FrTp\\_CancelReceive](#page-82-1) service has been successfully Executed, [FrTp\\_CancelRe-](#page-82-1)

84 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

module.

[CancelReceive](#page-82-1) provides a valid RxPduId.c

• unsegmented reception or

[ceive](#page-82-1) shall return with result E\_OK.c

<span id="page-83-0"></span>**8.4 Callback notifications**

This is a list of functions provided for other modules.

and shall return E\_NOT\_OK.c

**invalid RX PDU ID** dIf development error detection is enabled:

[FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3) and return E\_NOT\_OK.c

*Available via* FrTp.h

c

case of an

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-84-1"></span>**8.4.1 FrTp\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* FrTp.h

c

NOT\_OK.c

return E\_NOT\_OK.c

*Sync/Async* Synchronous

*Service Name* FrTp\_TriggerTransmit

<span id="page-84-2"></span>)

*Syntax* Std\_ReturnType FrTp\_TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

**[SWS\_FrTp\_01145] Raise development error when trigger transmit is called with invalid PDU ID** dIf development error detection for the [FrTp\\_TriggerTransmit](#page-84-2) is enabled: the function [FrTp\\_TriggerTransmit](#page-84-2) shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function [FrTp\\_TriggerTransmit](#page-84-2) shall raise the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3) and return E\_-

<span id="page-84-0"></span>**[SWS\_FrTp\_01146] Raise development error when trigger transmit is called with invalid PDU info pointer** dIf development error detection for the [FrTp\\_Trigger-](#page-84-2)[Transmit](#page-84-2) is enabled: the function [FrTp\\_TriggerTransmit](#page-84-2) shall check the parameter PduInfoPtr for being valid. If the check for PduInfoPtr fails, the function [FrTp\\_-](#page-84-2) [TriggerTransmit](#page-84-2) shall raise the development error [FRTP\\_E\\_PARAM\\_POINTER](#page-69-4) and

85 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

**[SWS\_FrTp\_00154] Definition of callback function FrTp\_TriggerTransmit** d

<span id="page-85-3"></span>**8.4.2 FrTp\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTp.h

c

*Sync/Async* Synchronous

*Service Name* FrTp\_RxIndication

*Syntax* void FrTp\_RxIndication (

)

<span id="page-85-1"></span>**[SWS\_FrTp\_00152] Definition of callback function FrTp\_RxIndication** d

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-85-2"></span>**[SWS\_FrTp\_01147] Raise development error when RX indication is called with invalid PDU ID** dIf development error detection for the [FrTp\\_RxIndication](#page-85-4) is enabled: the function [FrTp\\_RxIndication](#page-85-4) shall check the parameter RxPduId for being valid. If the check for RxPduId fails, the function [FrTp\\_RxIndication](#page-85-4) shall raise

<span id="page-85-0"></span>**[SWS\_FrTp\_01148] Raise development error when RX indication is called with invalid PDU info pointer** dIf development error detection for the [FrTp\\_RxIndication](#page-85-4) is enabled: the function [FrTp\\_RxIndication](#page-85-4) shall check the parameter PduInfoPtr for being valid. If the check for PduInfoPtr fails, the function [FrTp\\_RxIndication](#page-85-4)

86 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-85-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3).c

shall raise the development error [FRTP\\_E\\_PARAM\\_POINTER](#page-69-4).c

<span id="page-86-2"></span>**8.4.3 FrTp\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrTp.h

[FRTP\\_E\\_INVALID\\_PARAMETER](#page-69-5).c

<span id="page-86-3"></span>**8.5 Scheduled functions**

c

*Sync/Async* Synchronous

*Service Name* FrTp\_TxConfirmation

*Syntax* void FrTp\_TxConfirmation (

)

<span id="page-86-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

raise the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-69-3).c

<span id="page-86-0"></span>**[SWS\_FrTp\_00153] Definition of callback function FrTp\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-86-1"></span>**[SWS\_FrTp\_01149] Raise development error when TX confirmation is called with invalid PDU ID** dIf development error detection for the [FrTp\\_TxConfirmation](#page-86-4) is enabled: the function [FrTp\\_TxConfirmation](#page-86-4) shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function [FrTp\\_TxConfirmation](#page-86-4) shall

**[SWS\_FrTp\_01203] Raise development error when TX confirmation is called with invalid parameter result** dIf development error detection is enabled: The function [FrTp\\_TxConfirmation](#page-86-4) shall check the parameter result for being valid. If the check for result fails, the function [FrTp\\_TxConfirmation](#page-86-4) shall raise the development error

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

87 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**[SWS\_FrTp\_00203] Main Function schedule** dThe [FrTp\\_MainFunction](#page-87-3) shall be

**[SWS\_FrTp\_00580] Main function processing** dThe [FrTp\\_MainFunction](#page-87-3) shall be

**[SWS\_FrTp\_01152] Main function call at least required once per FR cycle** dThe

The [FrTp\\_MainFunction](#page-87-3) shall follow the service primitive definition as described

**[SWS\_FrTp\_00162] Definition of scheduled function FrTp\_MainFunction** d

[FrTp\\_MainFunction](#page-87-3) shall be called at least one time per FlexRay cycle[1](#page-87-4)

<span id="page-87-0"></span>**8.5.1 FrTp\_MainFunction**

below:

c

used to schedule the FrTp module.c

<span id="page-87-3"></span>*Service Name* FrTp\_MainFunction

*Service ID [hex]* 0x10

*Available via* SchM\_FrTp.h

<span id="page-87-1"></span>**8.6 Expected interfaces**

<span id="page-87-2"></span>**8.6.1 Mandatory interfaces**

the buffers for the corresponding cycle.

ality of the module.

*Syntax* void FrTp\_MainFunction ( void )

*Description* Schedules the FlexRay TP. (Entry point for scheduling)

In this chapter all interfaces required from other modules are listed.

that segments are asymetric the different segment lengths have to be considered.

**Note**: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-87-4"></span><sup>1</sup>The number of MainFunction calls depends on the global FlexRay communication cycle length, the available receive buffers of the FlexRay driver and the implementation (which functionality of transmission and reception could be implemented in interrupt mode). At least one call is necessary to reconfigure

If more than one call is necessary it is recommended to call [FrTp\\_MainFunction](#page-87-3) at the start of the static segment and at the start of the dynamic segment within the communication cycle. If the length of

88 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

the entry point for FrTp processing tasks.c

AUTOSAR CP R24-11

.c

been configured then this callout shall be called.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

a PDU in a lower layer communication module.

availableDataPtr.

was successful or not.

Length equal to 0.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

**[SWS\_FrTp\_00577] Definition of mandatory interfaces required by module FrTp**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_FrTpCopyRxData PduR\_FrTp.h This function is called to provide the received data of

PduR\_FrTpCopyTxData PduR\_FrTp.h This function is called to acquire the transmit data of

PduR\_FrTpRxIndication PduR\_FrTp.h Called after an I-PDU has been received via the TP

PduR\_FrTpStartOfReception PduR\_FrTp.h This function is called at the start of receiving an

PduR\_FrTpTxConfirmation PduR\_FrTp.h This function is called after the I-PDU has been

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_FrTp\_00579] Definition of optional interfaces requested by module FrTp** d

LSduR\_FrTpCancelTransmit (draft) – Requests cancellation of an ongoing transmission of

89 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

LSduR\_FrTpTransmit (draft) LSduR\_<module>.h Requests transmission of a PDU.

*API Function Header File Description*

d

c

c

<span id="page-88-0"></span>**8.6.2 Optional interfaces**

of the module.

90 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-89-0"></span>**8.6.3 Configurable interfaces**

No interfaces are defined.

No interfaces are defined.

<span id="page-89-1"></span>**8.7 Service Interfaces**

Although the following sequence diagrams are quite detailed, they do not depict every

The flow chart below depicts the sending process' API calls and flag handling. The flow chart shows segmented/unsegmented transfer, Transfer with and without acknowl-

**Figure 9.1: Sending of N-Pdus**

91 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

detail. Thus they should be seen as an addendum to this specification.

<span id="page-90-0"></span>**9 Sequence diagrams**

<span id="page-90-1"></span>**9.1 Sending of N-Pdus**

edgement and immediate / decoubled buffer access.

The flow chart below depicts the receiving process' API calls and flag handling. The flow chart shows segmented/unsegmented transfer, Transfer with and without acknowl-

**Figure 9.2: Receiving of N-Pdus ([FrTp\\_MainFunction](#page-87-3) shall call**

92 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-91-0"></span>**9.2 Receiving of N-Pdus**

**PduR\_FrTpStartOfReception routine)**

edgement and immediate / decoubled buffer access.

<span id="page-92-0"></span>**10 Configuration specification**

formation to configure the FlexRay Transport Protocol.c

<span id="page-92-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_FrTp\_00001] Definition of EcucModuleDef FrTp** d

<span id="page-92-4"></span>10681-2.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

of the parameters describe Chapter [7](#page-22-0) and Chapter [8.](#page-76-0)

FlexRay Transport Layer module.

<span id="page-92-1"></span>**10.1 How to read this chapter**

**Module Name** FrTp

**Post-Build Variant Support** true

CP\_SWS\_BSWGeneral.

<span id="page-92-3"></span>**10.2.1 FrTp**

module.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-92-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-92-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-124-0) specifies published information of the module FlexRay Transport Layer

**[SWS\_FrTp\_00569] Configuration Tool** dThe configuration tool should extract all in-

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Description** Configuration of the FlexRay Transport Protocol module according to ISO

93 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

intend to leave Chapter [10.1](#page-92-1) in the specification to guarantee comprehension.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

> FrTpConnectionControl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FrTpTxPduPool: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> FrTpRxPduPool: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FrTpMaxConnectionCnt: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FrTpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

can be extended by vendor-specific error references.

the FlexRay Transport Protocol module.

containers of the AUTOSAR FrTp module.

+subContainer

+subContainer

+parameter

+subContainer

+subContainer

**Included Containers**

FrTp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-93-0"></span>**10.2.2 FrTpGeneral**

c

**Container Name Multiplicity Scope / Dependency**

+container

[FrTpDemEventParameterRefs](#page-117-1) 0..1 Container for the references to DemEventParameter elements

[FrTpGeneral](#page-94-0) 1 This container contains the general configuration parameters of

[FrTpMultipleConfig](#page-98-1) 1 This container contains the configuration parameters and sub

FrTpGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

FrTpDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.1: FrTp Module Configuration**

**[ECUC\_FrTp\_00009] Definition of EcucParamConfContainerDef FrTpGeneral** d

94 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

+container

+container

FrTpMultipleConfig: EcucParamConfContainerDef

**Description** This container contains the general configuration parameters of the FlexRay Transport

<span id="page-94-0"></span>Protocol module.

**Parameter Name Multiplicity ECUC ID**

[FrTpAckRt](#page-94-1) 1 [\[ECUC\\_FrTp\\_00002\]](#page-94-2) [FrTpChangeParamApi](#page-94-3) 1 [\[ECUC\\_FrTp\\_00052\]](#page-94-4) [FrTpChanNum](#page-95-0) 1 [\[ECUC\\_FrTp\\_00004\]](#page-95-1) [FrTpDevErrorDetect](#page-95-2) 1 [\[ECUC\\_FrTp\\_00008\]](#page-95-3) [FrTpFullDuplexEnable](#page-96-1) 1 [\[ECUC\\_FrTp\\_00051\]](#page-96-2) [FrTpMainFuncCycle](#page-96-3) 1 [\[ECUC\\_FrTp\\_00011\]](#page-96-4) [FrTpTransmitCancellation](#page-96-0) 1 [\[ECUC\\_FrTp\\_00036\]](#page-96-5) [FrTpUnknownMsgLength](#page-97-1) 1 [\[ECUC\\_FrTp\\_00044\]](#page-97-2) [FrTpVersionInfoApi](#page-97-0) 1 [\[ECUC\\_FrTp\\_00045\]](#page-97-3)

<span id="page-94-2"></span>**[ECUC\_FrTp\_00002] Definition of EcucBooleanParamDef FrTpAckRt** d

**Description** Preprocessor switch for enabling the Acknowledgement and retry mechanisms.

**Link time** –

**Post-build time** –

<span id="page-94-4"></span>**[ECUC\_FrTp\_00052] Definition of EcucBooleanParamDef FrTpChangeParamApi**

**Description** Preprocessor switch for enabling the API to change FrTp communication parameters.

<span id="page-94-3"></span>5

95 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

<span id="page-94-1"></span>True: Acknowledge and Retry is enabled False: Acknowledge and Retry is disabled

True: ChangeParameter API is enabled False: ChangeParameter API is disabled.

**Container Name** FrTpGeneral **Parent Container** [FrTp](#page-92-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FrTpAckRt **Parent Container** [FrTpGeneral](#page-94-0)

**Type** EcucBooleanParamDef

**Parameter Name** FrTpChangeParamApi

**Parent Container** [FrTpGeneral](#page-94-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

d

4

**Link time** –

**Post-build time** –

<span id="page-95-1"></span>**[ECUC\_FrTp\_00004] Definition of EcucIntegerParamDef FrTpChanNum** d

**Description** Preprocessor switch for defining the number of concurrent channels the module

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-95-3"></span>**[ECUC\_FrTp\_00008] Definition of EcucBooleanParamDef FrTpDevErrorDetect** d

<span id="page-95-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

96 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

<span id="page-95-0"></span>supports. Up to 32 channels shall be definable here.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTpChanNum **Parent Container** [FrTpGeneral](#page-94-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 32 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTpDevErrorDetect **Parent Container** [FrTpGeneral](#page-94-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**Type** EcucBooleanParamDef

<span id="page-96-2"></span>**[ECUC\_FrTp\_00051] Definition of EcucBooleanParamDef FrTpFullDuplexEnable**

**Description** Preprocessor switch for enabling full duplex mechanisms for all channels. True: Full

**Link time** –

**Post-build time** –

<span id="page-96-4"></span>**[ECUC\_FrTp\_00011] Definition of EcucFloatParamDef FrTpMainFuncCycle** d

**Description** This parameter contains the calling period of the TPs Main Function. The parameter is

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-96-5"></span>**[ECUC\_FrTp\_00036] Definition of EcucBooleanParamDef FrTpTransmitCancella-**

**Description** Preprocessor switch for enabling Transmit Cancellation and Receive Cancellation.

5

97 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-96-0"></span>True: Transmit/Receive Cancellation is enabled False: Transmit/Receive Cancellation is

<span id="page-96-3"></span>specified in seconds.

<span id="page-96-1"></span>duplex is enabled False: Fullduplex is disabled (Half duplex is enabled)

**Pre-compile time** X All Variants

d

c

c

**tion** d

**Parameter Name** FrTpFullDuplexEnable

**Type** EcucBooleanParamDef

**Parent Container** [FrTpGeneral](#page-94-0)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrTpMainFuncCycle **Parent Container** [FrTpGeneral](#page-94-0)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTpGeneral](#page-94-0)

**Multiplicity** 1

**Default value** false

**Parameter Name** FrTpTransmitCancellation

**Type** EcucBooleanParamDef

disabled

4

<span id="page-97-2"></span>**[ECUC\_FrTp\_00044] Definition of EcucBooleanParamDef FrTpUnknownMsg**

**Pre-compile time** X All Variants

<span id="page-97-1"></span>True: Transmission with unknown message length is enabled False: Transmission with

**Link time** –

**Post-build time** –

**Description** Preprocessor switch to support data transfer with unknown message length.

unknown message length is disabled

**Link time** –

**Post-build time** –

<span id="page-97-3"></span>**[ECUC\_FrTp\_00045] Definition of EcucBooleanParamDef FrTpVersionInfoApi** d

<span id="page-97-0"></span>True: Version Info API is enabled False: Version Info API is disabled

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

98 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Description** Preprocessor switch for enabling the Version info API.

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrTpGeneral](#page-94-0)

**Scope / Dependency** scope: local

**Parameter Name** FrTpVersionInfoApi **Parent Container** [FrTpGeneral](#page-94-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FrTpUnknownMsgLength

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

c

**Length** d

FrTpChanNum: EcucIntegerParamDef max = 32 min = 1

FrTpMainFuncCycle: EcucFloatParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.2: FrTpGeneral**

**[ECUC\_FrTp\_00018] Definition of EcucParamConfContainerDef FrTpMultiple**

99 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-98-1"></span>AUTOSAR FrTp module.

**Parameter Name Multiplicity ECUC ID**

[FrTpMaxConnectionCnt](#page-99-2) 0..1 [\[ECUC\\_FrTp\\_00054\]](#page-99-3)

<span id="page-98-0"></span>**10.2.3 FrTpMultipleConfig**

**Parent Container** [FrTp](#page-92-4)

**Configuration Parameters**

**Included Parameters**

**Container Name** FrTpMultipleConfig

**Config** d

+parameter

+parameter

FrTpDevErrorDetect: EcucBooleanParamDef defaultValue = false FrTpAckRt: EcucBooleanParamDef

FrTpTransmitCancellation: EcucBooleanParamDef defaultValue = false FrTpVersionInfoApi: EcucBooleanParamDef defaultValue = false FrTpUnknownMsgLength: EcucBooleanParamDef

FrTpFullDuplexEnable: EcucBooleanParamDef defaultValue = false

FrTpChangeParamApi: EcucBooleanParamDef

FrTpGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Included Containers**

c

d

c

d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrTpMaxConnectionCnt **Parent Container** [FrTpMultipleConfig](#page-98-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** FrTpConnection **Parent Container** [FrTpMultipleConfig](#page-98-1)

Ray TP.

**Multiplicity Configuration Class**

<span id="page-99-0"></span>**10.2.4 FrTpConnection**

**Value Configuration Class**

[FrTpConnection](#page-99-1) 1..\* This container contains the connection specific parameters to

[FrTpRxPduPool](#page-114-2) 0..\* This container contains all Pdus that are assigned to that Pdu Pool. [FrTpTxPduPool](#page-113-3) 0..\* This container contains all Pdus that are assigned to that Pdu Pool.

[FrTpConnectionControl](#page-107-1) 1..\* This container contains the configuration parameters to control a

<span id="page-99-3"></span>**[ECUC\_FrTp\_00054] Definition of EcucIntegerParamDef FrTpMaxConnectionCnt**

**Description** Maximum number of TP connections. This parameter is needed only in case of

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_FrTp\_00006] Definition of EcucParamConfContainerDef FrTpConnection**

**Description** This container contains the connection specific parameters to transfer N-PDUs via Flex

<span id="page-99-1"></span>5

100 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

transfer N-PDUs via FlexRay TP.

FlexRay TP connection.

<span id="page-99-2"></span>post-build loadable implementation using static memory allocation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Id) which uniquely identifies a data transfer (inter-module communication) between FrTp and PDUR. This N-SDU can produce meta data items of type SOURCE\_ADDRESS\_16 and

Id) which uniquely identifies a data transfer (inter-module communication) between FrTp and PDUR. This N-SDU can consume meta data items of type SOURCE\_ADDRESS\_16 and

4

[FrTpRxSdu](#page-106-1) 0..1 This parameter defines the Rx Service Data Unit Identifier (Sdu

[FrTpTxSdu](#page-105-0) 0..1 This parameter defines the Tx Service Data Unit Identifier (Sdu

<span id="page-100-1"></span>**[ECUC\_FrTp\_00050] Definition of EcucBooleanParamDef FrTpBandwidthLimita-**

**Description** This parameter indicates whether the connection requires a bandwidth limitation or not.

**Link time** –

101 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

PDU of a PDU-Pool.

TARGET\_ADDRESS\_16.

TARGET\_ADDRESS\_16.

<span id="page-100-0"></span>If FrTpBandwidthLimitation=True the sender shall send a StartFrame always on the first

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrTpBandwidthLimitation

**Type** EcucBooleanParamDef

**Parent Container** [FrTpConnection](#page-99-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

[FrTpBandwidthLimitation](#page-100-0) 1 [\[ECUC\\_FrTp\\_00050\]](#page-100-1) [FrTpLa](#page-101-0) 0..1 [\[ECUC\\_FrTp\\_00010\]](#page-101-1) [FrTpMultipleReceiverCon](#page-101-2) 1 [\[ECUC\\_FrTp\\_00019\]](#page-101-3) [FrTpRa](#page-102-0) 0..1 [\[ECUC\\_FrTp\\_00021\]](#page-102-1) [FrTpConCtrlRef](#page-102-2) 1 [\[ECUC\\_FrTp\\_00005\]](#page-102-3) [FrTpRxPduPoolRef](#page-102-4) 0..1 [\[ECUC\\_FrTp\\_00025\]](#page-102-5) [FrTpTxPduPoolRef](#page-103-0) 0..1 [\[ECUC\\_FrTp\\_00039\]](#page-103-1)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**tion** d

<span id="page-101-0"></span>local instance is the sender, this is the Source Address within the TP frame. When the local instance is the receiver, this is the Target Address within the TP frame. If this parameter is not configured, all related Rx N-SDUs must be configured to use the meta data item TARGET\_ADDRESS\_16, and all related Tx-N-SDUs must be configured to

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-2"></span>connection. If data segmentation is required this parameter is used to check whether segmentation is possible or not. If the connection is 1:n segmentation is not possible

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-1"></span>**[ECUC\_FrTp\_00010] Definition of EcucIntegerParamDef FrTpLa** d

**Description** This parameter defines the Local Address for the respective connection. When the

use the meta data item SOURCE\_ADDRESS\_16.

**Link time** –

<span id="page-101-3"></span>**[ECUC\_FrTp\_00019] Definition of EcucBooleanParamDef FrTpMultipleReceiver**

**Description** This parameter defines, whether this connection is an 1:1 ('false') or an 1:n ('true')

**Link time** –

102 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

and an error will occur.

**Parameter Name** FrTpLa

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Con** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrTpMultipleReceiverCon

**Type** EcucBooleanParamDef

**Parent Container** [FrTpConnection](#page-99-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [FrTpConnection](#page-99-1)

**Type** EcucIntegerParamDef

<span id="page-102-0"></span>local instance is the sender, this is the Target Address within the TP frame. When the local instance is the receiver, this is the Source Address within the TP frame. If this parameter is not configured, all related Rx N-SDUs must be configured to use the meta data item SOURCE\_ADDRESS\_16, and all related Tx-N-SDUs must be configured to

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-102-4"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-102-1"></span>**[ECUC\_FrTp\_00021] Definition of EcucIntegerParamDef FrTpRa** d

**Description** This parameter defines the Remote Address for the respective connection. When the

use the meta data item TARGET\_ADDRESS\_16.

**Link time** –

<span id="page-102-3"></span>**[ECUC\_FrTp\_00005] Definition of EcucReferenceDef FrTpConCtrlRef** d

<span id="page-102-2"></span>control container.

**Description** This parameter defines a reference to a RxPduPool.

**Type** Reference to [FrTpConnectionControl](#page-107-1)

**Description** FrTpConnectionControlReference: This parameter defines a reference to a connection

**Link time** –

<span id="page-102-5"></span>**[ECUC\_FrTp\_00025] Definition of EcucReferenceDef FrTpRxPduPoolRef** d

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

103 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Parameter Name** FrTpRa

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrTpConCtrlRef **Parent Container** [FrTpConnection](#page-99-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpRxPduPoolRef **Parent Container** [FrTpConnection](#page-99-1)

**Type** Reference to [FrTpRxPduPool](#page-114-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Value Configuration Class**

**Parent Container** [FrTpConnection](#page-99-1)

**Type** EcucIntegerParamDef

4

**Link time** –

<span id="page-103-1"></span>**[ECUC\_FrTp\_00039] Definition of EcucReferenceDef FrTpTxPduPoolRef** d

**Link time** –

**Link time** –

104 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Description** This parameter defines a reference to a TxPduPool.

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parameter Name** FrTpTxPduPoolRef **Parent Container** [FrTpConnection](#page-99-1)

**Type** Reference to [FrTpTxPduPool](#page-113-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-103-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

+destination

+destination

FrTpRa: EcucIntegerParamDef

FrTpConnectionControl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTpTxPduPool: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FrTpRxPduPool: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FrTpRxSduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTpRxSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

+reference

+parameter

FrTpTxSduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTpTxSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

FrTpMultipleReceiverCon: EcucBooleanParamDef

+parameter

**Figure 10.3: FrTpConnection**

**[ECUC\_FrTp\_00041] Definition of EcucParamConfContainerDef FrTpTxSdu** d

105 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

+destination

+parameter

+destination

+destination

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

FrTpLa: EcucIntegerParamDef

FrTpTxPduPoolRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

FrTpRxPduPoolRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

FrTpRxSdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

FrTpTxSdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+reference

+reference

+parameter

FrTpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> FrTpConCtrlRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTpBandwidthLimitation: EcucBooleanParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

<span id="page-104-0"></span>**10.2.5 FrTpTxSdu**

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-105-0"></span>identifies a data transfer (inter-module communication) between FrTp and PDUR. This N-SDU can consume meta data items of type SOURCE\_ADDRESS\_16 and TARGET\_

**Container Name** FrTpTxSdu **Parent Container** [FrTpConnection](#page-99-1)

**Parameter Name** FrTpTxSduId **Parent Container** [FrTpTxSdu](#page-105-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrTpTxSduRef **Parent Container** [FrTpTxSdu](#page-105-0)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** This parameter defines the Tx Service Data Unit Identifier (Sdu Id) which uniquely

ADDRESS\_16.

**Parameter Name Multiplicity ECUC ID**

[FrTpTxSduId](#page-105-1) 1 [\[ECUC\\_FrTp\\_00042\]](#page-105-2) [FrTpTxSduRef](#page-105-3) 1 [\[ECUC\\_FrTp\\_00043\]](#page-105-4)

<span id="page-105-2"></span>**[ECUC\_FrTp\_00042] Definition of EcucIntegerParamDef FrTpTxSduId** d

<span id="page-105-1"></span>ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-105-4"></span>**[ECUC\_FrTp\_00043] Definition of EcucReferenceDef FrTpTxSduRef** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

106 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-105-3"></span>withAuto = true

**Description** Reference to a PDU in the global PDU structure.

**Description** This is a unique identifier for a to be transmitted message from the PduR to the FrTp.

**Pre-compile time** X All Variants

4

**[ECUC\_FrTp\_00027] Definition of EcucParamConfContainerDef FrTpRxSdu** d

**Description** This parameter defines the Rx Service Data Unit Identifier (Sdu Id) which uniquely

ADDRESS\_16.

**Parameter Name Multiplicity ECUC ID**

<span id="page-106-2"></span>PduR to FrTp.

withAuto = true

[FrTpRxSduId](#page-106-2) 1 [\[ECUC\\_FrTp\\_00053\]](#page-106-3) [FrTpRxSduRef](#page-107-2) 1 [\[ECUC\\_FrTp\\_00028\]](#page-107-3)

<span id="page-106-3"></span>**[ECUC\_FrTp\_00053] Definition of EcucIntegerParamDef FrTpRxSduId** d

ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

107 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Description** This unique identifier is used for change parameter request or receive cancellation from

**Pre-compile time** X All Variants

**Scope / Dependency**

<span id="page-106-0"></span>**10.2.6 FrTpRxSdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** FrTpRxSdu **Parent Container** [FrTpConnection](#page-99-1)

**Parameter Name** FrTpRxSduId **Parent Container** [FrTpRxSdu](#page-106-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

**Post-build time** X VARIANT-POST-BUILD

<span id="page-106-1"></span>identifies a data transfer (inter-module communication) between FrTp and PDUR. This N-SDU can produce meta data items of type SOURCE\_ADDRESS\_16 and TARGET\_

<span id="page-107-3"></span>**[ECUC\_FrTp\_00028] Definition of EcucReferenceDef FrTpRxSduRef** d

**Link time** –

**[ECUC\_FrTp\_00007] Definition of EcucParamConfContainerDef FrTpConnection**

**Description** This container contains the configuration parameters to control a FlexRay TP

**Link time** –

<span id="page-107-1"></span>connection.

**Parameter Name Multiplicity ECUC ID**

[FrTpAckType](#page-108-2) 1 [\[ECUC\\_FrTp\\_00003\]](#page-108-3) [FrTpMaxFCWait](#page-108-1) 1 [\[ECUC\\_FrTp\\_00014\]](#page-108-4) [FrTpMaxNbrOfNPduPerCycle](#page-108-0) 1 [\[ECUC\\_FrTp\\_00029\]](#page-108-5) [FrTpMaxRn](#page-109-1) 1 [\[ECUC\\_FrTp\\_00017\]](#page-109-2) [FrTpSCexp](#page-109-0) 1 [\[ECUC\\_FrTp\\_00020\]](#page-109-3) [FrTpTimeBr](#page-110-1) 1 [\[ECUC\\_FrTp\\_00047\]](#page-110-2) [FrTpTimeCs](#page-110-0) 1 [\[ECUC\\_FrTp\\_00056\]](#page-110-3) [FrTpTimeoutAr](#page-110-4) 1 [\[ECUC\\_FrTp\\_00032\]](#page-110-5) [FrTpTimeoutAs](#page-111-0) 1 [\[ECUC\\_FrTp\\_00033\]](#page-111-1) [FrTpTimeoutBs](#page-111-2) 1 [\[ECUC\\_FrTp\\_00034\]](#page-111-3) [FrTpTimeoutCr](#page-112-0) 1 [\[ECUC\\_FrTp\\_00035\]](#page-112-1)

108 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-107-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference to a PDU in the global PDU structure.

**Parameter Name** FrTpRxSduRef **Parent Container** [FrTpRxSdu](#page-106-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-107-0"></span>**10.2.7 FrTpConnectionControl**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** FrTpConnectionControl **Parent Container** [FrTpMultipleConfig](#page-98-1)

**Value Configuration Class**

**Scope / Dependency**

c

**Control** d

<span id="page-108-3"></span>**[ECUC\_FrTp\_00003] Definition of EcucEnumerationParamDef FrTpAckType** d

**Description** This parameter defines the type of acknowledgement which is used for the specific

FRTP\_NO No acknowledgement

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

"Bandwidth Control (BC)". It limits the number of N-Pdus the sender is allowed to

**Range** FRTP\_ACK\_WITH\_RT Acknowledgement with retry

**Link time** –

<span id="page-108-4"></span>**[ECUC\_FrTp\_00014] Definition of EcucIntegerParamDef FrTpMaxFCWait** d

**Link time** –

**Description** This parameter is part of the ISO 10681-2 protocol's FlowControl parameter

transmit within a FlexRay cycle.

<span id="page-108-5"></span>**[ECUC\_FrTp\_00029] Definition of EcucIntegerParamDef FrTpMaxNbrOfNPduPer**

<span id="page-108-0"></span>5

109 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Description** This parameter defines the maximum number of FlowControl N-PDUs with FlowState

c

c

c

**Cycle** d

**Parameter Name** FrTpAckType

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpMaxFCWait **Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parameter Name** FrTpMaxNbrOfNPduPerCycle **Parent Container** [FrTpConnectionControl](#page-107-1)

**Value Configuration Class**

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucEnumerationParamDef

<span id="page-108-2"></span>channel.

<span id="page-108-1"></span>"WAIT"

4

**Link time** –

<span id="page-109-2"></span>**[ECUC\_FrTp\_00017] Definition of EcucIntegerParamDef FrTpMaxRn** d

**Description** This parameter defines the maximum number of retries (if retry is configured).

**Link time** –

<span id="page-109-3"></span>**[ECUC\_FrTp\_00020] Definition of EcucIntegerParamDef FrTpSCexp** d

**Description** This parameter is part of the ISO 10681-2 protocol's FlowControl parameter "Bandwidth

**Link time** –

110 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-109-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-109-0"></span>Control (BC)". It represents the exponent to calculate the minimum number of "Separation Cycles" the sender has to wait for the next transmission of an FrTp N-Pdu.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpMaxRn

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpSCexp

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucIntegerParamDef

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

c

<span id="page-110-1"></span>corresponding FlowControl Frame. According to ISO 10681-2 this parameter is a

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-110-0"></span>between the sending of a CF and LF or between the reception of a FC and sending of

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-110-4"></span>Transport Layer to the FlexRay Interface and the corresponding confirmation of the

<span id="page-110-2"></span>**[ECUC\_FrTp\_00047] Definition of EcucFloatParamDef FrTpTimeBr** d

performance requirement.

**Description** This parameter defines the time in seconds the FrTp requires to transmit a

**Link time** –

<span id="page-110-3"></span>**[ECUC\_FrTp\_00056] Definition of EcucFloatParamDef FrTpTimeCs** d

the next CF.

**Description** This parameter defines the time in seconds between the sending of two CFs or

**Link time** –

<span id="page-110-5"></span>**[ECUC\_FrTp\_00032] Definition of EcucFloatParamDef FrTpTimeoutAr** d

**Description** This parameter states the timeout in seconds between the PDU transmit request of the

5

111 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

FlexRay Interface on the receiver side (for FC or AF).

**Parameter Name** FrTpTimeBr

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucFloatParamDef

**Range** [0 .. 0.255]

**Scope / Dependency** scope: local

**Parameter Name** FrTpTimeCs

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpTimeoutAr

**Multiplicity** 1

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Value Configuration Class**

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

4

**Link time** –

<span id="page-111-1"></span>**[ECUC\_FrTp\_00033] Definition of EcucFloatParamDef FrTpTimeoutAs** d

**Link time** –

<span id="page-111-3"></span>**[ECUC\_FrTp\_00034] Definition of EcucFloatParamDef FrTpTimeoutBs** d

<span id="page-111-2"></span>sender side in a 1:1 connection.

**Description** This parameter defines the timeout in seconds for waiting for an FC or AF on the

**Link time** –

5

112 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-111-0"></span>to the FrTp via the LSduR.

**Description** This parameter specifies the timeout in seconds the FrIf shall confirm a transmitted Pdu

considered).

considered).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: It is obvious that FRTP\_TIME\_CS + FRTP\_TIMEOUT\_AS < FRTP\_ TIMEOUT\_CR must hold (because the transmission duration on the bus has also to be

dependency: It is obvious that FRTP\_TIME\_BR + FRTP\_TIMEOUT\_AR < FRTP\_ TIMEOUT\_BS must hold (because the transmission duration on the bus has also to be

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpTimeoutAs **Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrTpTimeoutBs **Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

4

<span id="page-112-1"></span>**[ECUC\_FrTp\_00035] Definition of EcucFloatParamDef FrTpTimeoutCr** d

**Description** This parameter defines the timeout value in seconds a receiver is waiting for a CF or a

**Link time** –

+parameter

+parameter

+parameter

+parameter

**Figure 10.4: FrTpConnectionControl**

113 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

dependency: It is obvious that FRTP\_TIME\_BR + FRTP\_TIMEOUT\_AR < FRTP\_ TIMEOUT\_BS must hold (because the transmission duration on the bus has also to be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: It is obvious that FRTP\_TIME\_CS + FRTP\_TIMEOUT\_AS < FRTP\_ TIMEOUT\_CR must hold (because the transmission duration on the bus has also to be

> FrTpConnectionControl: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Scope / Dependency** scope: local

**Parameter Name** FrTpTimeoutCr

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

+literal

+literal

+parameter

+parameter

**Value Configuration Class**

FRTP\_NO: EcucEnumerationLiteralDef

FrTpMaxRn: EcucIntegerParamDef max = 255 min = 0

FrTpTimeCs: EcucFloatParamDef min = 0 max = 65.535

FRTP\_ACK\_WITH\_RT: EcucEnumerationLiteralDef

**Parent Container** [FrTpConnectionControl](#page-107-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

<span id="page-112-0"></span>LF.

considered).

FrTpAckType: EcucEnumerationParamDef

> FrTpMaxFCWait: EcucIntegerParamDef max = 255 min = 0

FrTpTimeBr: EcucFloatParamDef min = 0 max = 0.255

FrTpMaxNbrOfNPduPerCycle: EcucIntegerParamDef

max = 31 min = 0

c

c

considered).

AUTOSAR CP R24-11

FrTpTimeoutAs: EcucFloatParamDef max = 65.535 min = 0

FrTpTimeoutCr: EcucFloatParamDef max = 65.535 min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

FrTpSCexp: EcucIntegerParamDef max = 7 min = 0

FrTpTimeoutAr: EcucFloatParamDef max = 65.535 min = 0

FrTpTimeoutBs: EcucFloatParamDef max = 65.535 min = 0

**[ECUC\_FrTp\_00038] Definition of EcucParamConfContainerDef FrTpTxPduPool**

<span id="page-113-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ImplementationType: PduInfoType

FrTpTxPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTpTxConfirmationPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

FrTpRxPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

+destination

+destination

FrTpRxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

**Figure 10.5: FrTpPduPool**

<span id="page-113-0"></span>**[ECUC\_FrTp\_00024] Definition of EcucParamConfContainerDef FrTpRxPduPool**

114 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

+reference

+parameter

**Description** This container contains all Pdus that are assigned to that Pdu Pool.

**Container Name Multiplicity Scope / Dependency**

[FrTpTxPdu](#page-114-1) 1..\* Container to hold the PDU parameters.

FrTpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1

upperMultiplicity = \* FrTpRxPduPool:

+subContainer

+subContainer

**Link time** –

<span id="page-113-1"></span>**10.2.8 FrTpTxPduPool**

**Container Name** FrTpTxPduPool **Parent Container** [FrTpMultipleConfig](#page-98-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

FrTpTxPduPool: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-113-2"></span>**10.2.9 FrTpRxPduPool**

d

c

d

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Container Name** FrTpRxPduPool **Parent Container** [FrTpMultipleConfig](#page-98-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

<span id="page-114-0"></span>**10.2.10 FrTpTxPdu**

**Container Name** FrTpTxPdu **Parent Container** [FrTpTxPduPool](#page-113-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Included Containers**

c

**Description** This container contains all Pdus that are assigned to that Pdu Pool.

**Container Name Multiplicity Scope / Dependency**

**Description** Container to hold the PDU parameters.

[FrTpRxPdu](#page-115-2) 1..\* Container to hold the PDU parameters.

**Link time** –

**[ECUC\_FrTp\_00037] Definition of EcucParamConfContainerDef FrTpTxPdu** d

<span id="page-114-1"></span>ImplementationType: PduInfoType

**Parameter Name Multiplicity ECUC ID**

[FrTpTxConfirmationPduId](#page-115-1) 1 [\[ECUC\\_FrTp\\_00049\]](#page-115-3) [FrTpTxPduRef](#page-115-4) 1 [\[ECUC\\_FrTp\\_00040\]](#page-115-5)

115 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Link time** –

<span id="page-114-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ImplementationType: PduInfoType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-115-3"></span>**[ECUC\_FrTp\_00049] Definition of EcucIntegerParamDef FrTpTxConfirmationPdu**

**Description** Handle Id to be used by the FrIf to confirm the transmission of the FrTpTxPdu via the

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-115-5"></span>**[ECUC\_FrTp\_00040] Definition of EcucReferenceDef FrTpTxPduRef** d

**Link time** –

**[ECUC\_FrTp\_00022] Definition of EcucParamConfContainerDef FrTpRxPdu** d

5

116 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-115-2"></span>ImplementationType: PduInfoType

<span id="page-115-4"></span>withAuto = true

**Description** Reference to a PDU in the global PDU structure.

via LSduR at the FrTp module (FrTp\_TriggerTransmit).

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-115-1"></span>LSduR to the FrTp module (FrTp\_TxConfirmation) and for requesting TriggerTransmit

**Id** d

c

c

**Parameter Name** FrTpTxConfirmationPduId

**Parent Container** [FrTpTxPdu](#page-114-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrTpTxPduRef **Parent Container** [FrTpTxPdu](#page-114-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** FrTpRxPdu **Parent Container** [FrTpRxPduPool](#page-114-2)

**Description** Container to hold the PDU parameters.

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-115-0"></span>**10.2.11 FrTpRxPdu**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[FrTpRxPduId](#page-116-0) 1 [\[ECUC\\_FrTp\\_00023\]](#page-116-1) [FrTpRxPduRef](#page-116-2) 1 [\[ECUC\\_FrTp\\_00026\]](#page-116-3)

<span id="page-116-1"></span>**[ECUC\_FrTp\_00023] Definition of EcucIntegerParamDef FrTpRxPduId** d

<span id="page-116-0"></span>the LSduR to the FrTp.

<span id="page-116-2"></span>withAuto = true

**Description** Reference to a PDU in the global PDU structure.

ImplementationType: PduIdType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-116-3"></span>**[ECUC\_FrTp\_00026] Definition of EcucReferenceDef FrTpRxPduRef** d

**Link time** –

5

117 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Description** This is a unique identifier for a received message which is forwarded from the FrIf via

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FrTpRxPduId **Parent Container** [FrTpRxPdu](#page-115-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrTpRxPduRef **Parent Container** [FrTpRxPdu](#page-115-2)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

c

c

4

**[ECUC\_FrTp\_00057] Definition of EcucParamConfContainerDef FrTpDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Parameter Name Multiplicity ECUC ID**

[FRTP\\_E\\_FC\\_ABORT\\_RECEIVED](#page-118-2) 0..1 [\[ECUC\\_FrTp\\_00069\]](#page-118-3) [FRTP\\_E\\_FC\\_ABORT\\_TRANSMITTED](#page-119-0) 0..1 [\[ECUC\\_FrTp\\_00070\]](#page-119-1) [FRTP\\_E\\_FC\\_OVERFLOW\\_RECEIVED](#page-119-2) 0..1 [\[ECUC\\_FrTp\\_00067\]](#page-119-3) [FRTP\\_E\\_FC\\_OVERFLOW\\_TRANSMITTED](#page-120-0) 0..1 [\[ECUC\\_FrTp\\_00068\]](#page-120-1) [FRTP\\_E\\_FRTPNAR\\_TIMEOUT\\_OCCURRED](#page-120-2) 0..1 [\[ECUC\\_FrTp\\_00059\]](#page-120-3) [FRTP\\_E\\_FRTPNAS\\_TIMEOUT\\_OCCURRED](#page-121-0) 0..1 [\[ECUC\\_FrTp\\_00058\]](#page-121-1) [FRTP\\_E\\_FRTPNBR\\_TIMEOUT\\_OCCURRED](#page-121-2) 0..1 [\[ECUC\\_FrTp\\_00064\]](#page-121-3) [FRTP\\_E\\_FRTPNBS\\_TIMEOUT\\_OCCURRED](#page-122-0) 0..1 [\[ECUC\\_FrTp\\_00060\]](#page-122-1) [FRTP\\_E\\_FRTPNCR\\_TIMEOUT\\_OCCURRED](#page-122-2) 0..1 [\[ECUC\\_FrTp\\_00063\]](#page-122-3) [FRTP\\_E\\_FRTPNCS\\_TIMEOUT\\_OCCURRED](#page-123-0) 0..1 [\[ECUC\\_FrTp\\_00062\]](#page-123-1)

118 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Link time** –

**Post-build time** –

<span id="page-117-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

0..1 [\[ECUC\\_FrTp\\_00066\]](#page-118-1)

0..1 [\[ECUC\\_FrTp\\_00065\]](#page-123-3)

**Scope / Dependency**

**ParameterRefs** d

**Parent Container** [FrTp](#page-92-4)

**Post-Build Variant Multiplicity** false

[FRTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DETEC](#page-118-0)

[FRTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RECEI](#page-123-2)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

[TED](#page-118-0)

[VED](#page-123-2)

c

**No Included Containers**

<span id="page-117-0"></span>**10.2.12 FrTpDemEventParameterRefs**

**Container Name** FrTpDemEventParameterRefs

c

<span id="page-118-1"></span>**[ECUC\_FrTp\_00066] Definition of EcucReferenceDef FRTP\_E\_DROPPED\_CON-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Parameter's DemEventId symbolic value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-118-3"></span>**[ECUC\_FrTp\_00069] Definition of EcucReferenceDef FRTP\_E\_FC\_ABORT\_RE-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

119 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-118-0"></span>Dem\_SetEventStatus in case FRTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_ DETECTED error occurs. The EventId is taken from the referenced DemEvent

<span id="page-118-2"></span>Dem\_SetEventStatus in case FRTP\_E\_FC\_ABORT\_RECEIVED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic

**Parameter Name** FRTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED

**Type** Symbolic name reference to DemEventParameter

**SECUTIVE\_FRAMES\_DETECTED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FRTP\_E\_FC\_ABORT\_RECEIVED **Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

value.

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**CEIVED** d

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

<span id="page-119-0"></span>Dem\_SetEventStatus in case FRTP\_E\_FC\_ABORT\_TRANSMITTED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic

<span id="page-119-2"></span>Dem\_SetEventStatus in case FRTP\_E\_FC\_OVERFLOW\_RECEIVED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic

<span id="page-119-1"></span>**[ECUC\_FrTp\_00070] Definition of EcucReferenceDef FRTP\_E\_FC\_ABORT\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-119-3"></span>**[ECUC\_FrTp\_00067] Definition of EcucReferenceDef FRTP\_E\_FC\_OVERFLOW\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

120 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** FRTP\_E\_FC\_ABORT\_TRANSMITTED

value.

**Parameter Name** FRTP\_E\_FC\_OVERFLOW\_RECEIVED

value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**TRANSMITTED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**RECEIVED** d

<span id="page-120-1"></span>**[ECUC\_FrTp\_00068] Definition of EcucReferenceDef FRTP\_E\_FC\_OVERFLOW\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-120-3"></span>**[ECUC\_FrTp\_00059] Definition of EcucReferenceDef FRTP\_E\_FRTPNAR\_TIME-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

121 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-120-0"></span>Dem\_SetEventStatus in case FRTP\_E\_FC\_OVERFLOW\_TRANSMITTED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

<span id="page-120-2"></span>Dem\_SetEventStatus in case FRTP\_E\_FRTPNAR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

**Parameter Name** FRTP\_E\_FC\_OVERFLOW\_TRANSMITTED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** FRTP\_E\_FRTPNAR\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**TRANSMITTED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**OUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-121-1"></span>**[ECUC\_FrTp\_00058] Definition of EcucReferenceDef FRTP\_E\_FRTPNAS\_TIME-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-121-3"></span>**[ECUC\_FrTp\_00064] Definition of EcucReferenceDef FRTP\_E\_FRTPNBR\_TIME-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

122 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-121-0"></span>Dem\_SetEventStatus in case FRTP\_E\_FRTPNAS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

<span id="page-121-2"></span>Dem\_SetEventStatus in case FRTP\_E\_FRTPNBR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

**Parameter Name** FRTP\_E\_FRTPNAS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** FRTP\_E\_FRTPNBR\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**OUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**OUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-122-1"></span>**[ECUC\_FrTp\_00060] Definition of EcucReferenceDef FRTP\_E\_FRTPNBS\_TIME-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-122-3"></span>**[ECUC\_FrTp\_00063] Definition of EcucReferenceDef FRTP\_E\_FRTPNCR\_TIME-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

123 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-122-0"></span>Dem\_SetEventStatus in case FRTP\_E\_FRTPNBS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

<span id="page-122-2"></span>Dem\_SetEventStatus in case FRTP\_E\_FRTPNCR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

**Parameter Name** FRTP\_E\_FRTPNBS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** FRTP\_E\_FRTPNCR\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**OUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**OUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-123-1"></span>**[ECUC\_FrTp\_00062] Definition of EcucReferenceDef FRTP\_E\_FRTPNCS\_TIME-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** FRTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED

**Type** Symbolic name reference to DemEventParameter

<span id="page-123-3"></span>**[ECUC\_FrTp\_00065] Definition of EcucReferenceDef FRTP\_E\_SWAPPED\_CON-**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Parameter's DemEventId symbolic value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

124 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-123-0"></span>Dem\_SetEventStatus in case FRTP\_E\_FRTPNCS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

<span id="page-123-2"></span>Dem\_SetEventStatus in case FRTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_ RECEIVED error occurs. The EventId is taken from the referenced DemEvent

**Parameter Name** FRTP\_E\_FRTPNCS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**OUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SECUTIVE\_FRAMES\_RECEIVED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FrTpDemEventParameterRefs](#page-117-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

For details refer to the chapter 10.3 "Published Information" in CP\_SWS\_BSWGeneral.

The FrTp module functionality is based on several configuration parameters. To guarantee a well working software module this chapter gives some recommendation to the configuration parameter set. These rules shall be part of consistency checks of config-

The term of retry is used several times within this document but always with different focus. As depict in Figure [10.6](#page-124-4) the FrTp module has basically two different retry

<span id="page-124-4"></span>**Figure 10.6: FrTp Retry Scenarios**

Only for case (2) Retry of PDU transfer a global switch for enabling and disabling is defined ([FrTpAckType](#page-108-2)). All other cases depend on the configuration of the different

Acknowledgement and retry is only possible on 1:1 connections because the communication nodes have to deal with the FlowControl N-PDU parameters. FlowControl is

125 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-124-1"></span>**10.4 Configuration dependencies and recommendation**

1. Multiple API calls in case of an error or a busy system

counters for the API calls: FRTP\_MAX\_FCWAIT, FRTP\_MAX\_AR.

<span id="page-124-3"></span>**10.4.2 TP-Acknowledgement and Retry**

not allowed for 1:n connections.

2. Retry of PDU transfer depending on transport protocol conditions

<span id="page-124-0"></span>**10.3 Published Information**

uration tools.

behaviours:

<span id="page-124-2"></span>**10.4.1 Retry behaviour**

**[SWS\_FrTp\_00598] Configuration parameter FrTpAckType not relevant when FrTpMultipleReceiverCon is defined** dIf configuration parameter [FrTpMulti](#page-101-2)[pleReceiverCon](#page-101-2) is set for a connection, no Acknowledgement and retry shall be supported irrespective whether the configuration parameter [FrTpAckType](#page-108-2) is set or

To guarantee a stable system some timing and timeout relations shall be taken into

**[SWS\_FrTp\_01154] Configuration dependency AS timeout to AS time** dFor timeout As configuration it shall be considered that FRTP\_TIMEOUT\_AS > FRTP\_TIME\_ASc

**[SWS\_FrTp\_01155] Configuration dependency AR timeout to AR time** dFor timeout Ar configuration it shall be considered that FRTP\_TIMEOUT\_AR >

**[SWS\_FrTp\_00599] Configuration dependency BS timeout to BR and AR time** dFor timeout Bs configuration it shall be considered that FRTP\_TIMEOUT\_BS >

**[SWS\_FrTp\_01153] Configuration dependency CR timeout to CS and AS time** dFor timeout Cr configuration it shall be considered that FRTP\_TIMEOUT\_CR >

**Note**: FRTP\_TIME\_AR, FRTP\_TIME\_AS, FRTP\_TIME\_BR and FRTP\_TIME\_CS are performance timing values and depend on the global FlexRay schedule. To calculate

**[SWS\_FrTp\_00180] Configuration dependency cycle time and CR timeout** dThe FrTp configuration shall ensure that (2SeparationCycleExponent − 1) ∗ tCycleT ime ≤

126 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

Timing and timeout behaviour depends on the global FlexRay schedule.

account. The timeout behaviour is defined in chapter [7.5.8.](#page-63-1)

not.c

FRTP\_TIME\_ARc

<span id="page-125-0"></span>**10.4.3 Timing and Timeout Parameters**

FRTP\_TIME\_BR + FRTP\_TIME\_ARc

FRTP\_TIME\_CS + FRTP\_TIME\_ASc

F RT P\_T IMEOUT\_CR [1](#page-125-1)

that values please refer to the formulas at [\[1\]](#page-15-0).

<span id="page-125-1"></span><sup>1</sup>This is to prevent a timeout. Please refer to [\[1\]](#page-15-0).

.c

. In that case the bandwidth has to be limited by

.

<span id="page-126-0"></span>**10.4.4 Bandwidth Control Configuration**

PDU-Pool referenced by a connection[2](#page-126-2)

Ecu.

**buffer**

It could occur that an ECU is not able to receive as much PDUs as defined within the

the receiver. There are three possibilities to limit the bandwidth for a connection link:

in combination with Hardware FIFO buffer mechanisms[3](#page-126-3)

**Hardware FIFO buffer mechanisms**

mechanisms. The figure below shows the dependencies.

<span id="page-126-3"></span>reconfiguration at the end of a cycle is not possible or desired. <sup>3</sup>This is an essential mechanism of FlexRay 3.0 protocol.

• Limit Bandwidth by Parameter FlowControl.BandwidthControl.MaxPduPerCycle

• Limit Bandwidth by Parameter FlowControl.BandwidthControl.MaxPduPerCycle to reduce the number of allowed PDUs of the currently selected PDU-Pool.

• Limit Bandwidth by using a dedicated PDU-Pool for the connection to the affected

<span id="page-126-1"></span>**10.4.4.1 BandwidthControl by FlowControl Parameter in combination with**

If BandwidthControl by FlowControl Parameter in combination with Hardware FIFO buffer mechanisms is used no additional configuration restictions occur. This szenario implements "pure" [\[1\]](#page-15-0) behaviour with focus on FlexRay 3.0 Hardware FIFO buffer

**Figure 10.7: BandwidthControl by FlowControl Parameters in combination with HW FIFO**

<span id="page-126-2"></span><sup>2</sup>This is possible if a FlexRay Communication Controller only supports less Rx buffers and buffer

127 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-127-0"></span>**10.4.4.2 BandwidthControl by FlowControl Parameter**

If BandwidthControl by FlowControl Parameter is used some configuration restictions

**Figure 10.8: BandwidthControl by FlowControl Parameters**

In a network four FlexRay nodes are connected. 4 PDUs are defined for the sender

**[SWS\_FrTp\_01173] Bandwidth limitation needs to be enabled when flow control parameter BC is used** dIf bandwidth limitation in a connection to a certain ECU is realized by FlowControl parameter BC (without HW-FIFO mechanism), the attribute "FrTp-BandwidthLimitation"within the corresponding connection shall be set to "TRUE".c

**[SWS\_FrTp\_01174] Start frame handling in case of bandwith limitation** dIf bandwidth limitation is realized by FlowControl parameter BC and if the attribute "FrTpBandwidthLimitation" is True, a Start Frame to initiate a communication link shall always be send in the first PDU of the referenced PDU-Pool. This is valid for both 1:1 and 1:n

**Note**: The reason for using the first frame of the pool in case of bandwidth limitation is

Bandwidth limitation is only required for FlexRay controllers with a limited number of buffers, which are then assigned to the first slots of the pool (the ones with the lowest

**[SWS\_FrTp\_01175] Flow control handling according to bandwith control parameter** dIf an ECU responds with a FlowControl-Parameter BandwidthControl. MPPC != 0 ("zero") the sender shall use only the number of BC.MPPC PDUs of the PDU-Pool in

128 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

ascending order to transmit data within that connection.c

node. Two of the receivers have bandwidth limitations (ECU1 and ECU2).

The configuration restrictions are:

connections.

historical.

numbers).c

have to be taken into account. The figure below shows the dependencies.

**[SWS\_FrTp\_01177] Flow control handling in case of limited bandwith** dIf the attribute "FrTpBandwidthLimitation" is set to "TRUE", a Rx-connection shall use the first Pdu of the referenced Tx-Pdu-Pool for sending the required FlowControl frame to con-

If BandwidthControl is realized by different PDU Pools two different scenarios could

In case an ECU is not capable of receiving all Tx-Pdus sent for TP-communication in the FlexRay-cluster then non-overlapping Tx-Pdu-Pools can be configured as shown in

**Figure 10.9: BandwidthControl by non-overlapping PDU Pools**

In case an Ecu is not capable of receiving all Tx-Pdus sent for TP- communication in the FlexRay-cluster then dedicated overlapping Tx-Pdu-Pools can be configured as

129 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

**10.4.4.3.2 BandwidthControl via overlapping Tx-Pdu-Pools**

tinue a communication link.c

occur.

the figure below:

shown in the figure below:

<span id="page-128-0"></span>**10.4.4.3 BandwidthControl via different PDU Pools**

**10.4.4.3.1 BandwidthControl via non-overlapping Tx-Pdu-Pools**

**Figure 10.10: BandwidthControl by multiple PDU Pools**

In the figure above ECU1 and ECU2 are not capable of receiving all Pdus GW1-GW4 shown above in their Rx-buffers ("Weak Ecu") and dedicated overlapping Pdu-Pools are configured and used. One Tx-Pdu can belong to more than one Tx-PDU-Pool at

**[SWS\_FrTp\_01176] Support overlappig PDU-Pools** dIt shall be possible to have

If more than one Fr N-PDU is used for one Fr N-SDU within a connection, the FrIf shall guarantee that the Fr N-PDUs (Fr L-SDUs) are scheduled (sent over the bus) in the same order the FlexRay Transport Protocol Layer uses them, i.e. in ascending order regarding the Fr N-PDU IDs used in the FlexRay Transport Protocol Layer. Furthermore these PDUs shall be scheduled with the same frequency and within one Job (concerning the Joblist) in the FlexRay Interface module (since the reading of the PDU-Available Information for all PDUs of a connection has to be atomic.) This is necessary

For every FrTp L-SDU the PDU-Update/Valid Information of the FrIf shall be activated.

For each transmitted N-Pdu a TransmitConfirmations shall be given by the FrIf module

For every FrTp L-SDU no FrIf Trigger Transmit counter shall be utilized, i.e. the limit of the respective counter shall be 1. This is necessary in order to avoid multiple service primitive calls of [FrTp\\_TriggerTransmit](#page-84-2) for the same Fr N-PDU in case e. g. a

<span id="page-129-1"></span><sup>4</sup>Reduced pools have to be taken into account for configuring the FlexRay-Driver of "weak Ecus".

130 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

<span id="page-129-0"></span>**10.4.5 Configuration Requirements on the FlexRay Interface**

to avoid CFs coming out of order in a segmented transfer.

retry is necessary due to an timeout of the AS / AR timer.

the same time[4](#page-129-1)

via the LSduR.

.

overlapping PDU-Poolsc

<span id="page-130-0"></span>**A Not applicable requirements**

**[SWS\_FrTp\_NA\_09999] Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00306, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_-

131 of 131 Document ID 589: AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

00323, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_- 00341, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_BSW\_00347, SRS\_BSW\_00350, SRS\_BSW\_00358, SRS\_BSW\_00373, SRS\_BSW\_- 00375, SRS\_BSW\_00377, SRS\_BSW\_00386, SRS\_BSW\_00401, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_- 00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00417, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_- 00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_- 00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_- 00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00172