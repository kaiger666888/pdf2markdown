Transport Protocol Module

• Initial release

**Document Title** Specification of IEEE1722

**Document Change History**

1 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1093

Module

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Module

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms, Abbreviations and Definitions](#page-8-0) 9

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-14-0) 15

[5 Dependencies to other modules](#page-15-0) 16

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-25-0) 26

3 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[7.1 Overview](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 L-SDU router](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 StbM](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 EthIf](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Acronyms and abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definitions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 Stream](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 IEEE1722 stream](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.3 IEEE1722 stream id](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.4 AVTP stream](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.5 AVTPDU](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.6 AVTPDU-header](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.7 AVTPDU-common-header](#page-10-0) . . . . . . . . . . . . . . . . . . . 11 [2.2.8 AVTPDU-common-stream-header](#page-10-1) . . . . . . . . . . . . . . . 11 [2.2.9 AVTPDU-common-control-header](#page-10-2) . . . . . . . . . . . . . . . 11 [2.2.10 AVTPDU-alternative-header](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [2.2.11 AVTPDU-payload](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.12 Stream data producer](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.13 Stream data consumer](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [2.2.14 AVTP presentation time](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12 [2.2.15 Max transit time](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.16 Media clock](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.17 Media clock provider](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.18 Media clock consumer](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.19 ACF-stream](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.20 ACF-message](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.21 ACF-message-header](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.22 ACF-message-payload](#page-12-4) . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

Module

[7.2 Module Handling](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1 Initialization](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 State handling](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3.1 State handling of streams](#page-27-1) . . . . . . . . . . . . . . . . . . . . 28 [7.3.2 State handling of PDUs](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [7.4 Global time related handling](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5 Communication](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5.1 Transmission requests](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.2 Internal transmission request processing](#page-33-0) . . . . . . . . . . . 34 [7.5.3 Reception indications](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [7.5.4 Internal reception indication processing](#page-37-0) . . . . . . . . . . . . 38 [7.5.5 Transmission confirmation](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [7.5.6 Release reception buffer](#page-40-1) . . . . . . . . . . . . . . . . . . . . 41 [7.5.7 Mainfunction processing](#page-40-2) . . . . . . . . . . . . . . . . . . . . 41 [7.5.8 Buffer handling](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.9 ACF-stream handling](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.9.1 ACF-message collection and transmission](#page-43-0) . . . . . . 44 [7.5.9.2 L-SDU handling and forwarding](#page-46-0) . . . . . . . . . . . . 47 [7.5.10 AVTPDU-header creation](#page-49-0) . . . . . . . . . . . . . . . . . . . . 50 [7.5.10.1 Treatment of shared AVTPDU-header fields](#page-49-1) . . . . . 50 [7.5.10.2 AVTPDU-common-header fields](#page-50-0) . . . . . . . . . . . 51 [7.5.10.3 AVTPDU-common-stream-header fields](#page-51-0) . . . . . . . 52 [7.5.10.4 AVTPDU-alternative-header fields](#page-53-0) . . . . . . . . . . 54 [7.5.10.5 61883\\_IIDC-header fields](#page-53-1) . . . . . . . . . . . . . . . 54 [7.5.10.6 AAF-header fields](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [7.5.10.7 ACF-header fields](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [7.5.10.8 ACF-message creation](#page-57-0) . . . . . . . . . . . . . . . . . 58 [7.5.10.9 CRF-header fields](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [7.5.10.10 RVF-header fields](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [7.5.11 AVTPDU-header inspection](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [7.6 Meta data handling](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.6.1 Meta data item types](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . 66 [7.6.1.1 IEEE1722 common stream header](#page-65-1) . . . . . . . . . . 66 [7.6.1.2 IEEE1722 IEC68133/IIDC specific stream header](#page-65-2) . . 66 [7.6.1.3 IEEE1722 AAF specific stream header](#page-67-0) . . . . . . . . 68 [7.6.1.4 IEEE1722 RVF stream header](#page-68-0) . . . . . . . . . . . . 69 [7.6.1.5 IEEE1722 CRF stream header](#page-69-0) . . . . . . . . . . . . 70 [7.6.1.6 IEEE1722 ACF stream \(NTSCF/TSCF\) header](#page-70-0) . . . 71 [7.6.1.7 IEEE1722 stream interaction with lower layer](#page-72-0) . . . . 73

[7.7 Error Classification](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.7.1 Development Errors](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . 74 [7.7.2 Runtime Errors](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.7.3 Transient Faults](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.7.4 Production Errors](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.7.5 Extended Production Errors](#page-74-3) . . . . . . . . . . . . . . . . . . . 75 [7.8 Security Events](#page-74-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

4 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[8 API specification](#page-75-0) 76

[8.1 API Parameter Checking](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.2 Imported types](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.3 Type definitions](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.1 IEEE1722Tp\\_ConfigType](#page-76-1) . . . . . . . . . . . . . . . . . . . . 77 [8.3.2 IEEE1722Tp\\_StreamIndexType](#page-77-0) . . . . . . . . . . . . . . . . 78 [8.3.3 IEEE1722Tp\\_StreamStateType](#page-77-1) . . . . . . . . . . . . . . . . 78 [8.3.4 IEEE1722Tp\\_CommonStreamHeaderType](#page-77-2) . . . . . . . . . . 78 [8.3.5 IEEE1722Tp\\_TxIec68133IidcType](#page-80-0) . . . . . . . . . . . . . . . 81 [8.3.6 IEEE1722Tp\\_RxIec68133IidcType](#page-80-1) . . . . . . . . . . . . . . . 81 [8.3.7 IEEE1722Tp\\_TxIec68133Type](#page-82-0) . . . . . . . . . . . . . . . . . 83 [8.3.8 IEEE1722Tp\\_RxIec68133Type](#page-83-0) . . . . . . . . . . . . . . . . . 84 [8.3.9 IEEE1722Tp\\_TxIec68133CipNoSphType](#page-87-0) . . . . . . . . . . . 88 [8.3.10 IEEE1722Tp\\_RxIec68133CipNoSphType](#page-89-0) . . . . . . . . . . . 90 [8.3.11 IEEE1722Tp\\_TxIec68133CipWithSphType](#page-93-0) . . . . . . . . . . 94 [8.3.12 IEEE1722Tp\\_RxIec68133CipWithSphType](#page-95-0) . . . . . . . . . . 96 [8.3.13 IEEE1722Tp\\_TxAafPcmType](#page-99-0) . . . . . . . . . . . . . . . . . . 100 [8.3.14 IEEE1722Tp\\_RxAafPcmType](#page-100-0) . . . . . . . . . . . . . . . . . . 101 [8.3.15 IEEE1722Tp\\_TxAafAes3Type](#page-102-0) . . . . . . . . . . . . . . . . . 103 [8.3.16 IEEE1722Tp\\_RxAafAes3Type](#page-103-0) . . . . . . . . . . . . . . . . . 104 [8.3.17 IEEE1722Tp\\_TxRvfType](#page-105-0) . . . . . . . . . . . . . . . . . . . . 106 [8.3.18 IEEE1722Tp\\_RxRvfType](#page-108-0) . . . . . . . . . . . . . . . . . . . . 109 [8.3.19 IEEE1722Tp\\_TxCrfType](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [8.3.20 IEEE1722Tp\\_RxCrfType](#page-114-0) . . . . . . . . . . . . . . . . . . . . 115 [8.4 Function definitions](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [8.4.1 Generic Functions](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . 118 [8.4.1.1 IEEE1722Tp\\_Init](#page-117-2) . . . . . . . . . . . . . . . . . . . . 118 [8.4.1.2 IEEE1722Tp\\_DeInit](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [8.4.1.3 IEEE1722Tp\\_GetVersionInfo](#page-118-1) . . . . . . . . . . . . . 119 [8.4.2 Control Functions](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.4.2.1 IEEE1722Tp\\_ActivateStream](#page-119-1) . . . . . . . . . . . . . 120 [8.4.2.2 IEEE1722Tp\\_DeactivateStream](#page-119-2) . . . . . . . . . . . . 120 [8.4.3 Communication Functions](#page-120-0) . . . . . . . . . . . . . . . . . . . 121 [8.4.3.1 IEEE1722Tp\\_Transmit](#page-120-1) . . . . . . . . . . . . . . . . . 121 [8.4.3.2 IEEE1722Tp\\_ReleaseRxBuffer](#page-120-2) . . . . . . . . . . . . 121

[8.5 Callback notifications](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [8.5.1 IEEE1722Tp\\_TxConfirmation](#page-121-1) . . . . . . . . . . . . . . . . . . 122 [8.5.2 IEEE1722Tp\\_RxIndication](#page-121-2) . . . . . . . . . . . . . . . . . . . 122 [8.6 Scheduled functions](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.6.1 IEEE1722Tp\\_MainFunctionTx](#page-122-1) . . . . . . . . . . . . . . . . . 123 [8.6.2 IEEE1722Tp\\_MainFunctionRx](#page-122-2) . . . . . . . . . . . . . . . . . 123 [8.7 Expected interfaces](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.7.1 Mandatory interfaces](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . 124 [8.7.2 Optional interfaces](#page-123-2) . . . . . . . . . . . . . . . . . . . . . . . . 124 [8.8 Service Interfaces](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 125

5 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[9 Sequence diagrams](#page-125-0) 126

[10 Configuration specification](#page-128-0) 129

[9.1 IEEE1722 stream transmission](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . 127 [9.2 IEEE1722 stream reception](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . 128

[10.1 How to read this chapter](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [10.2 Containers and configuration parameters](#page-128-2) . . . . . . . . . . . . . . . . . 129 [10.2.1 IEEE1722Tp](#page-128-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [10.2.2 IEEE1722TpGeneral](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . 130 [10.2.3 IEEE1722TpConfig](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . 134 [10.2.3.1 IEEE1722Tp Lower Layer Pdu configuration](#page-134-0) . . . . . 135 [10.2.4 IEEE1722Tp stream configuration](#page-137-0) . . . . . . . . . . . . . . . 138 [10.2.4.1 IEEE1722Tp Upper Layer Pdu configuration](#page-141-0) . . . . . 142 [10.2.4.2 IEEE1722TpStreamTxQueue](#page-146-0) . . . . . . . . . . . . . 147 [10.2.4.3 IEEE1722TpStreamRxQueue](#page-147-0) . . . . . . . . . . . . . 148 [10.2.4.4 IEEE1722TpStreamSubtype](#page-148-0) . . . . . . . . . . . . . . 149 [10.2.4.5 IEEE1722TpStreamCRF](#page-150-0) . . . . . . . . . . . . . . . . 151 [10.2.4.6 IEEE1722TpStreamAAF](#page-153-0) . . . . . . . . . . . . . . . . 154 [10.2.4.7 IEEE1722TpStreamIIDC](#page-162-0) . . . . . . . . . . . . . . . . 163 [10.2.4.8 IEEE1722TpStreamRVF](#page-166-0) . . . . . . . . . . . . . . . . 167 [10.2.4.9 IEEE1722TpStreamACF](#page-172-0) . . . . . . . . . . . . . . . . 173 [10.2.4.10 IEEE1722TpStreamAcfCan](#page-176-0) . . . . . . . . . . . . . . 177 [10.2.4.11 IEEE1722TpStreamAcfLin](#page-186-0) . . . . . . . . . . . . . . . 187

[10.3 Published Information](#page-189-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 190

[lease R23-11](#page-191-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [B.1.1 Added Specification Items in R23-11](#page-191-2) . . . . . . . . . . . . . . 192 [B.1.2 Changed Specification Items in R23-11](#page-193-0) . . . . . . . . . . . . 194 [B.1.3 Deleted Specification Items in R23-11](#page-193-1) . . . . . . . . . . . . . 194 [B.1.4 Added Constraints in R23-11](#page-193-2) . . . . . . . . . . . . . . . . . . 194 [B.1.5 Changed Constraints in R23-11](#page-194-0) . . . . . . . . . . . . . . . . 195 [B.1.6 Deleted Constraints in R23-11](#page-194-1) . . . . . . . . . . . . . . . . . 195

[A Not applicable requirements](#page-190-0) 191

[B Change history of AUTOSAR traceable items](#page-191-0) 192

6 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-191-1)

Module

• R23-11: IEEE1722Tp module supports transportation of encapsulated bus frames (CAN and LIN) and handling of ACF-streams. This includes inspection of ACF-payload, unpacking ACF-messages, queueing and forwarding of L-SDUs according the given AVTP presentation time, packing of bus-frame with bus type CAN and LIN, adding to an ACF-stream and trigger a transmission request. The remaining lower layer modules (e.g. CanIf and LinIf) are not prepared to com-

• After R23-11: Lower layers of the AUTOSAR stack are extended to fully support

• IEEE1722Tp streams used for audio, video streaming and interaction with a media clock (clock reference format) interact only with CDDs which act as stream data producer or stream data consumer. Exchange of data with AUTOSAR standardized BSW software modules (e.g. COM, LdCom) and Rte is not supported.

7 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

handling of encapsulate bus frames according to IEEE1722

**Known Limitations**

pletely support this feature.

This may be introduced after R23-11.

Module

<span id="page-7-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module CP\_SWS\_1722Tp.

following use cases:

streams.

• audio and video streaming

AVTP stream across the network

This specification describes the functionality, API and the configuration for the AU-

The purpose of the 1722Tp module is to provide the possibility to use the [\[1,](#page-13-3) IEEE1722] standardized transport protocol for time-sensitive applications in a bridged local area network on classic platform in AUTOSAR. The transport protocol defines so-called "AVTP streams" to exchange data between time-sensitive applications. Basically, the source of a stream is called "stream data producer" (or "talker") and the destination is called "stream data consumer" (or "listener"). Most likely one end node in an Ethernet network hosts a stream data producer and one or multiple other end node(s) host a stream data consumer. AVTP streams carry an AVTPDU-header where a socalled "AVTP presentation time" is available. The AVTP presentation time enables the possibility to handle data synchronously across a local area network at multiple stream data consumers. The IEEE1722 transport protocol defines several AVTP subtypes. The IEEE1722Tp module supports a subset of the AVTP subtypes to cover the

• distribution of a generated clock rate of a so-called media clock

• encapsulation of bus frames (e.g. CAN frames, LIN frames) and transport via an

The 1722Tp module provide the possibility to configure, to transmit and receive AVTP

8 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-8-0"></span>**2 Acronyms, Abbreviations and Definitions**

module that are not included in the [\[2,](#page-13-4) AUTOSAR glossary].

TSpec Traffic Specification as defined by [\[3,](#page-13-5) IEEE802.1Q]

<span id="page-8-9"></span><span id="page-8-8"></span><span id="page-8-7"></span><span id="page-8-6"></span>61883\_IIDC IEC 61883/IIDC format as defined by [\[1,](#page-13-3) IEEE1722] AAF AVTP Audio Format as defined by [\[1,](#page-13-3) IEEE1722] RVF Raw Video Format as defined by [\[1,](#page-13-3) IEEE1722] CRF Control Reference Format as defined by [\[1,](#page-13-3) IEEE1722] TSCF Time Sensitive Control Format as defined by [\[1,](#page-13-3) IEEE1722] NTSCF None Time Sensitive Control Format as defined by [\[1,](#page-13-3) IEEE1722]

<span id="page-8-13"></span><span id="page-8-12"></span><span id="page-8-11"></span>ACF AVTP Control Format as defined by [\[1,](#page-13-3) IEEE1722]

<span id="page-8-10"></span><span id="page-8-5"></span>ACF\_LIN LIN R message as defined by [\[1,](#page-13-3) IEEE1722]

MTU Maximum transmission unit

similar frame attributes (e.g. MAC source address).

<span id="page-8-2"></span>**2.2 Definitions**

<span id="page-8-3"></span>**2.2.1 Stream**

gPTP generalized Precision Time Protocol [\[4,](#page-13-6) IEEE Std 802.1AS]

LL-PDU Lower Layer PDU, which is used to interact with a lower layer module UL-PDU Upper Layer PDU, which is used to interact with an uper layer module

AVTP Audio/Video Transport Protocol as defined by [\[1,](#page-13-3) IEEE1722]

AVTPDU Audio/Video Transport Protocol Data Unit as defined by [\[1,](#page-13-3) IEEE1722] IIDC Instrumentation and Industrial Digital Camera as defined by [\[1,](#page-13-3) IEEE1722]

<span id="page-8-4"></span>ACF\_CAN Controller Area Network (CAN)/CAN with Flexible Data-Rate (CAN FD) message as defined by [\[1,](#page-13-3) IEEE1722] ACF\_CAN\_BRIEF Abbreviated CAN/CAN FD message as defined by [\[1,](#page-13-3) IEEE1722]

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

**Definition:** A "stream" represent multiple Ethernet frames which are grouped by

9 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-8-1"></span>**2.1 Acronyms and abbreviations**

**Abbreviation / Acronym: Description:**

TSN Time-Sensitve Networking

The glossary below includes acronyms and abbreviations relevant to the IEEE1722Tp

Module

**Definition:** An "IEEE1722 stream" represents multiple Ethernet frames which have EtherType set to AVTP Ethertype (0x22F0) (see [\[1,](#page-13-3) IEEE1722]) and carry an AVTPDU.

**Definition:** An "IEEE1722 stream id" represents a system-wide unique IEEE1722 stream id (see [\[1,](#page-13-3) IEEE1722]) to identify a single stream. The stream id comprises a 48 bit MAC address and a 16 bit unsigned integer unique id. The unique id could be

**Definition:** An "AVTP stream" has the same definition as IEEE1722 stream. It is just

**Definition:** An "AVTPDU" is defined by [\[1,](#page-13-3) IEEE1722] and represents the data which is transported within an IEEE1722 tream. The AVTPDU consists of an AVTPDU-

**Definition:** An "AVTPDU-header" is defined by [\[1,](#page-13-3) IEEE1722] and represents the first part of an AVTPDU. The first byte of the AVTPDU-header encode the format of the AVTPDU. Serveral formats are specified by [\[1,](#page-13-3) IEEE1722] and called "AVTP stream data subtype" (e.g. AAF (AVTP Audio Format)). All AVTP stream data subtypes share the same layout according the first 12 bits. The first 12 bits are defined as AVTPDU-common-header. The remaing AVTPDU-header information could differ per subtype. A subset of the stream data subtypes share the same format for the remaing AVTP-header information. Therefore [\[1,](#page-13-3) IEEE1722] define 3 different header formats which represent the remaing AVTP-header information: AVTPDU-common-streamheader, AVTPDU-common-control-header and AVTPDU-alternative-header. For example, an AAF-header denotes an AVTPDU of subtype "AVTP Audio format". The AAF-header uses the header fields of the AVTPDU-common-header and AVTPDU-

10 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

A single IEEE1722 stream carries a system-wide unique IEEE1722 stream id.

used to address specific TSN applications at a destination node.

<span id="page-9-0"></span>**2.2.2 IEEE1722 stream**

<span id="page-9-1"></span>**2.2.3 IEEE1722 stream id**

<span id="page-9-2"></span>**2.2.4 AVTP stream**

<span id="page-9-3"></span>**2.2.5 AVTPDU**

another term with the same meaning.

header and the AVTPDU-payload.

<span id="page-9-4"></span>**2.2.6 AVTPDU-header**

common-stream-header.

Module

**Definition:** An "AVTPDU-common-header" is defined by [\[1,](#page-13-3) IEEE1722] and represents the first 12 bits (subtype (8 bits), header specific (1 bit), version (3 bits) of a AVTPDU-header. The AVTPDU-common-header contains the basic fields that all for-

**Definition:** An "AVTPDU-common-stream-header" is defined by [\[1,](#page-13-3) IEEE1722] and expands the AVTPDU-common-header used by a subset of AVTP stream data sub-

**Definition:** An "AVTPDU-common-stream-header" is defined by [\[1,](#page-13-3) IEEE1722] and expands the AVTPDU-common-header used by a subset of AVTP stream data sub-

**Definition:** An "AVTPDU-alternative-header" is defined by [\[1,](#page-13-3) IEEE1722] and used for AVTP stream data subtypes that do not exhibit the commonalities shared between formats that use the AVTPDU-common-stream-header or AVTPDU-common-controlheaders. For example, CRF and NTSCF subtypes uses the AVTPDU-alternative-

**Definition:** An "AVTPDU-payload" is defined by [\[1,](#page-13-3) IEEE1722] and represents the second part of an AVTPDU. The AVTPDU-payload carry data of subtype encoded in the AVTPDU-header. For example, an AAF-payload carry audio data (i.e. audio sam-

**Definition:** A "stream data producer" represent an end node in an Ethernet network which produces (continously) data. The data is transmitted via a stream and received

11 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-10-0"></span>**2.2.7 AVTPDU-common-header**

mats of AVTP stream data subtypes share.

<span id="page-10-1"></span>**2.2.8 AVTPDU-common-stream-header**

types (e.g. 61883\_IIDC, AAF, TSCF, RVF)

<span id="page-10-2"></span>**2.2.9 AVTPDU-common-control-header**

<span id="page-10-3"></span>**2.2.10 AVTPDU-alternative-header**

<span id="page-10-4"></span>**2.2.11 AVTPDU-payload**

<span id="page-10-5"></span>**2.2.12 Stream data producer**

by 1 or multiple end nodes (stream data consumer).

**Note:** The term "talker" is synonymous with "stream data producer".

types (e.g. ADP)

header.

ples).

Module

**Definition:** A "stream data consumer" represent an end node in an Ethernet network

**Definition:** The "AVTP presentation time" is defined by [\[1,](#page-13-3) IEEE1722] and represents the gPTP time at which designated data within an AVTPDU payload is transferred to a time-sensitive application of an stream data consumer. An AVTPDU-header of header format AVTPDU-common-stream-header carries the presentation time as "avtp\_timestamp" according to [\[1,](#page-13-3) IEEE1722]. AVTP presentation time is calculated as "TavtpPresentationTime" = "TcurrentGlobalTime" + "TmaxTransitTime". Please note: presentation time does not cover format conversion time and processing time of the receiving time-sensitive application (see [\[1,](#page-13-3) IEEE1722] figure 6 "Figure 6 - AVTP Timing

**Definition:** "Max transit time" is defined by [\[1,](#page-13-3) IEEE1722]. The basic method to calculate an appropriate "Max Transit Time" is to take the worst-case transit time from the stream data producer (talker) to a stream data consumer (listener) and choose a max transit time that is greater than or equal to the largest worst-case transit time.

**Definition:** "Media clock" is defined by [\[1,](#page-13-3) IEEE1722] and represents an entity which generate a rate (e.g. precise hardware clock with an constant rate (e.g. 48kHz). The

**Definition:** A "media clock provider" is an end node in the network which hosts an media clock. The media clock provider transmit an IEEE1722 stream to 1 or multiple media clock consumer. The IEEE1722 stream is of subtype CRF (clock reference format) and contain several presentation timestamps which correlates to the media

12 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

which consumes (continously) data. The data is received via a stream. **Note:** The term "listener" is synonymous with "stream data consumer".

<span id="page-11-0"></span>**2.2.13 Stream data consumer**

<span id="page-11-1"></span>**2.2.14 AVTP presentation time**

Reference Planes").

<span id="page-11-2"></span>**2.2.15 Max transit time**

<span id="page-11-3"></span>**2.2.16 Media clock**

clock rate.

<span id="page-11-4"></span>**2.2.17 Media clock provider**

media clock is hosted by the media clock provider.

Module

**Definition:** A "media clock consumer" is an end node in the network which receive a IEEE1722 stream of subtype CRF (clock reference format) from a media clock provider. The media clock consumer perform a recovery of its media clock (e.g. PLL) based on

**Definition:** An "ACF-stream" represents an IEEE1722 stream of subtype TSCF (time-synchronous control format) or NTSCF(non-time-synchronous control format) which transport encapsulated bus frames as ACF-messages (e.g. [ACF\\_CAN](#page-8-4)) within

**Definition:** An "ACF-message" is defined by [\[1,](#page-13-3) IEEE1722]) and represents an encapsulated bus frame of a certain kind of bus type (e.g. CAN). The bus frame is encapsulate with an corresponding ACF-message type (e.g. [ACF\\_CAN](#page-8-4)). The ACFmessage consist of an ACF-message-header and an ACF-message-payload. Multipe ACF-messages of different ACF-message types could form an ACF-payload which is

**Definition:** An "ACF-message-header" represents the first part of an ACF-message. The first 7 bits represents the ACF-message type. Several ACF-message types are specified by [\[1,](#page-13-3) IEEE1722] (e.g. [ACF\\_CAN](#page-8-4), [ACF\\_LIN](#page-8-5)). The following 9 bits represents

**Definition:** An "ACF-message-payload" is defined by [\[1,](#page-13-3) IEEE1722] and represents the second part of an ACF-message. The ACF-message-payload carry data of ACFmessage type encoded in the ACF-message-header. For example, an ACF\_CAN-

13 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

the received encapsulated data from the media clock provider.

<span id="page-12-0"></span>**2.2.18 Media clock consumer**

its AVTPDU-payload (ACF-payload).

transported within the same ACF-stream.

the lenght of the subsequential ACF-message-payload.

<span id="page-12-3"></span>**2.2.21 ACF-message-header**

<span id="page-12-4"></span>**2.2.22 ACF-message-payload**

payload carry an CAN2.0 frame.

<span id="page-12-1"></span>**2.2.19 ACF-stream**

<span id="page-12-2"></span>**2.2.20 ACF-message**

Module

<span id="page-13-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

Bridges and Bridged Networks <https://ieeexplore.ieee.org/>

[5] General Specification of Basic Software Modules

<span id="page-13-8"></span>[7] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-13-7"></span><span id="page-13-6"></span>[4] IEEE Standard 802.1AS-2011

<span id="page-13-9"></span>[6] Requirements on IEEE1722

<span id="page-13-2"></span>**3.2 Related specification**

AUTOSAR\_FO\_RS\_IEEE1722

AUTOSAR\_CP\_SWS\_LSduRouter

General], which is also valid for IEEE1722Tp.

quired specification for the IEEE1722Tp module.

<span id="page-13-4"></span>[2] Glossary

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

Sensitive Applications in Bridged Local Area Networks

<span id="page-13-3"></span>[1] IEEE Standard 1722-2016 - IEEE Standard for a Transport Protocol for Time-

<span id="page-13-5"></span>[3] IEEE 802.1Q-2022 - IEEE Standard for Local and Metropolitan Area Network -

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-13-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

14 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-14-0"></span>**4 Constraints and assumptions**

• audio and video streaming: [AAF](#page-8-6), [RVF](#page-8-7), [61883\\_IIDC](#page-8-8)

the AVTP presentation time in units of nanoseconds.

the synchronized global time, busload.

network and use IEEE1722 streams.

<span id="page-14-2"></span>**4.2 Applicability to car domains**

The IEEE1722Tp module support a subset of the AVTP stream data subtypes specified

• transport of encapsulated bus frames ([ACF\\_CAN](#page-8-4), [ACF\\_CAN\\_BRIEF](#page-8-10) and [ACF\\_-](#page-8-5) [LIN](#page-8-5)) via an ACF-stream, where the time-synchronous [TSCF](#page-8-11) or the non-timesynchronous [NTSCF](#page-8-12) AVTP stream data subtype is used in the ACF-header.

The IEEE1722Tp module is responsible to forward 1722Tp streams from the lower layers to stream data consumers, and from stream data producer to the lower layers. The time synchronous handling of the transported data with respect to the given AVTP presentation time is in responsibility of the according stream data consumer. Thus, the IEEE1722Tp module cannot ensure time synchronous handling with the accuracy of

An ACF-stream with ACF-header set to [TSCF](#page-8-11) (time-synchronous control format) carries an AVTP presentation time. The AVTP presentation time is given in units of nanoseconds. The IEEE1722Tp module can only perform a forwarding of bus frames with a resolution accuracy of the main function period (e.g. 5 ms). Please note, synchronicity of forwarded bus frames across multiple bus cluster highly depends on the surrounding infrastructur and software implementation, e.g. internal data processing, accuracy of

The IEEE1722Tp module can be used in all kinds of vehicles that feature Ethernet

15 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• distribution of a generated clock rate provided by a media clock: [CRF](#page-8-9)

<span id="page-14-1"></span>**4.1 Limitations**

by [\[1,](#page-13-3) IEEE1722]:

Module

<span id="page-15-0"></span>**5 Dependencies to other modules**

time directly from the according hardware clock.

<span id="page-15-1"></span>**5.1 L-SDU router**

SDUs).

<span id="page-15-2"></span>**5.2 StbM**

nized global time

<span id="page-15-3"></span>**5.3 EthIf**

which are required by the IEEE1722Tp module from other modules.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information,

The IEEE1722Tp module uses APIs of the L-SDU router [\[7\]](#page-13-8) to interchange data (L-

[\[1,](#page-13-3) IEEE1722] specifies an AVTP presentation time which is available in each of the defined AVTP stream data subtypes, except for [NTSCF](#page-8-12). Upon a transmission request for a IEEE1722 stream the AVTP presentation time is calculate by the IEEE1722Tp based on the current synchronized global time and the configured max transit time. The StbM\_GetCurrentTime() API could be used to access the current synchro-

[\[1,](#page-13-3) IEEE1722] specifies an AVTP presentation time which is available in each of the defined AVTP stream data subtypes, except for [NTSCF](#page-8-12). The IEEE1722Tp module need access to the current synchronized time as described in [section](#page-15-2) [5.2.](#page-15-2) An alternative to call StbM\_GetCurrentTime API is to call EthIf\_GetCurrentTimeTuple, which may support more accurate time, since it directly gets the current synchronized global

16 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[\[CP\\_SWS\\_IEEE1722Tp\\_91025\]](#page-120-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91026\]](#page-120-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91029\]](#page-121-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91030\]](#page-121-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00015\]](#page-30-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00016\]](#page-30-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00017\]](#page-31-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00018\]](#page-32-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00019\]](#page-32-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00020\]](#page-32-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00021\]](#page-33-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00022\]](#page-33-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00023\]](#page-33-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00024\]](#page-33-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00025\]](#page-34-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00026\]](#page-34-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-35-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00028\]](#page-36-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00029\]](#page-36-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00030\]](#page-36-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00031\]](#page-37-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00032\]](#page-37-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00033\]](#page-37-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00034\]](#page-38-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00035\]](#page-38-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00036\]](#page-39-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00037\]](#page-40-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00038\]](#page-40-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00039\]](#page-40-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-40-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00041\]](#page-40-7) [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-40-8) [\[CP\\_SWS\\_IEEE1722Tp\\_00043\]](#page-41-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00044\]](#page-41-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00045\]](#page-41-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00046\]](#page-41-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00047\]](#page-41-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-49-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-49-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-50-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00077\]](#page-50-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00078\]](#page-51-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00079\]](#page-51-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00080\]](#page-51-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-52-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00082\]](#page-52-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00083\]](#page-52-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00084\]](#page-52-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00085\]](#page-52-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00086\]](#page-52-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00087\]](#page-53-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-53-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-54-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00090\]](#page-54-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00091\]](#page-55-1)

5

The following tables reference the requirements specified in [\[6,](#page-13-9) RS-IEEE1722] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

5

17 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-16-0"></span>**6 Requirements Tracing**

<span id="page-16-2"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-16-1"></span>**[FO\_RS\_IEEE1722\_-**

**00001]**

**00002]**

**Requirement Description Satisfied by**

IEEE1722 streams

IEEE1722 streams

IEEE1722Tp module APIs for

IEEE1722Tp module handling of

Module

4

5

5

18 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-55-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00093\]](#page-55-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00094\]](#page-56-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00095\]](#page-57-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00096\]](#page-57-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00097\]](#page-58-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-58-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-58-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-58-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00101\]](#page-59-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00102\]](#page-60-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00103\]](#page-61-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00104\]](#page-62-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00105\]](#page-63-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00106\]](#page-64-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00107\]](#page-64-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00108\]](#page-78-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00109\]](#page-78-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00110\]](#page-79-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00111\]](#page-79-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00112\]](#page-79-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00113\]](#page-79-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00114\]](#page-79-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00115\]](#page-80-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00116\]](#page-81-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00117\]](#page-81-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00118\]](#page-81-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00119\]](#page-82-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00120\]](#page-82-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00121\]](#page-82-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00122\]](#page-83-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00123\]](#page-84-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00124\]](#page-84-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00125\]](#page-85-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00126\]](#page-85-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00127\]](#page-85-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00128\]](#page-85-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00129\]](#page-85-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00130\]](#page-86-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00131\]](#page-86-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00132\]](#page-86-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00133\]](#page-86-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00134\]](#page-87-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00135\]](#page-87-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00136\]](#page-88-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00137\]](#page-88-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00138\]](#page-88-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00139\]](#page-88-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00140\]](#page-90-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00141\]](#page-90-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00142\]](#page-90-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00143\]](#page-91-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00144\]](#page-91-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00145\]](#page-91-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00146\]](#page-91-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00147\]](#page-92-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00148\]](#page-92-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00149\]](#page-92-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00150\]](#page-92-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00151\]](#page-92-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00152\]](#page-93-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00153\]](#page-93-2)

4

**Requirement Description Satisfied by**

Module

4

5

5

19 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00154\]](#page-93-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00155\]](#page-94-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00156\]](#page-94-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00157\]](#page-94-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00158\]](#page-95-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00159\]](#page-96-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00160\]](#page-96-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00161\]](#page-97-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00162\]](#page-97-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00163\]](#page-97-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00164\]](#page-97-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00165\]](#page-97-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00166\]](#page-98-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00167\]](#page-98-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00168\]](#page-98-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00169\]](#page-98-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00170\]](#page-99-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00171\]](#page-99-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00172\]](#page-99-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00173\]](#page-100-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00174\]](#page-100-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00175\]](#page-101-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00176\]](#page-101-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00177\]](#page-101-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00178\]](#page-101-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00179\]](#page-102-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00180\]](#page-102-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00181\]](#page-103-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00182\]](#page-104-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00183\]](#page-104-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00184\]](#page-104-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00185\]](#page-104-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00186\]](#page-104-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00187\]](#page-105-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00188\]](#page-105-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00189\]](#page-106-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00190\]](#page-106-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00191\]](#page-106-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00192\]](#page-107-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00193\]](#page-107-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00194\]](#page-107-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00195\]](#page-107-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00196\]](#page-107-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00197\]](#page-109-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00198\]](#page-109-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00199\]](#page-109-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00200\]](#page-110-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00201\]](#page-110-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00202\]](#page-110-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00203\]](#page-110-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00204\]](#page-111-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00205\]](#page-111-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00206\]](#page-111-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00207\]](#page-111-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00208\]](#page-111-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00209\]](#page-112-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00210\]](#page-112-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00211\]](#page-112-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00212\]](#page-113-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00213\]](#page-113-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00214\]](#page-113-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00215\]](#page-114-1)

4

**Requirement Description Satisfied by**

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_00216\]](#page-114-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00217\]](#page-115-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00218\]](#page-115-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00219\]](#page-115-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00220\]](#page-116-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00221\]](#page-116-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00222\]](#page-116-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00223\]](#page-116-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00224\]](#page-116-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00225\]](#page-117-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91004\]](#page-77-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91005\]](#page-80-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91006\]](#page-80-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91007\]](#page-82-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91008\]](#page-83-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91009\]](#page-87-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91010\]](#page-89-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91011\]](#page-93-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91012\]](#page-95-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91013\]](#page-99-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91014\]](#page-100-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91015\]](#page-102-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91016\]](#page-103-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91017\]](#page-105-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91018\]](#page-108-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91031\]](#page-122-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91032\]](#page-122-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00001\]](#page-35-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00002\]](#page-36-4) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00003\]](#page-36-5) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00004\]](#page-36-6) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00005\]](#page-39-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_91019\]](#page-112-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91033\]](#page-114-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00005\]](#page-27-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00006\]](#page-27-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00007\]](#page-27-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00008\]](#page-27-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00009\]](#page-28-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00010\]](#page-28-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00011\]](#page-28-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91003\]](#page-77-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91027\]](#page-119-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91028\]](#page-119-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00019\]](#page-32-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00039\]](#page-40-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-40-6) [\[CP\\_SWS\\_IEEE1722Tp\\_91031\]](#page-122-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91032\]](#page-122-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00030\]](#page-36-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00041\]](#page-40-7) [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-40-8)

4

**Requirement Description Satisfied by**

IEEE1722Tp module media clock

IEEE1722Tp module immediate and deferred transmission request

IEEE1722Tp module immediate and deferred reception processing

5

20 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp module stream activation and deactivation

handling

<span id="page-19-3"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-19-0"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-19-1"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-19-2"></span>**[FO\_RS\_IEEE1722\_-**

**00004]**

**00005]**

**00006]**

**00007]**

Module

[\[CP\\_SWS\\_IEEE1722Tp\\_00065\]](#page-46-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00066\]](#page-46-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00067\]](#page-47-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00068\]](#page-47-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00069\]](#page-47-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00070\]](#page-47-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00071\]](#page-47-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00072\]](#page-47-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-47-6)

[\[CP\\_SWS\\_IEEE1722Tp\\_00048\]](#page-43-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00049\]](#page-43-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00050\]](#page-43-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00051\]](#page-43-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00052\]](#page-43-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00053\]](#page-43-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-44-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00055\]](#page-44-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00056\]](#page-44-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00057\]](#page-45-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00058\]](#page-45-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00059\]](#page-45-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00060\]](#page-45-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00061\]](#page-45-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00062\]](#page-45-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00063\]](#page-45-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00064\]](#page-46-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00056\]](#page-44-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00057\]](#page-45-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00058\]](#page-45-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00059\]](#page-45-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00060\]](#page-45-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00061\]](#page-45-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00062\]](#page-45-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00063\]](#page-45-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00064\]](#page-46-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00065\]](#page-46-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00066\]](#page-46-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00067\]](#page-47-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00068\]](#page-47-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00069\]](#page-47-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00070\]](#page-47-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00071\]](#page-47-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00072\]](#page-47-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-47-6)

[\[CP\\_SWS\\_IEEE1722Tp\\_91002\]](#page-77-5)

4

**Requirement Description Satisfied by**

bus frames

IEEE1722Tp module encaspulates

IEEE1722Tp module collecting bus

IEEE1722Tp module transmit trigger conditions for collected bus frames

IEEE1722Tp module bus frame

IEEE1722Tp module definition of

5

21 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 streaming

forwarding

frames for transport

<span id="page-20-2"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-20-0"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-20-1"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-20-3"></span>**[FO\_RS\_IEEE1722\_-**

<span id="page-20-4"></span>**[FO\_RS\_IEEE1722\_-**

**00010]**

**00011]**

**00013]**

**00008]**

**00009]**

Module

5

5

22 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00108\]](#page-78-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00109\]](#page-78-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00110\]](#page-79-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00111\]](#page-79-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00112\]](#page-79-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00113\]](#page-79-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00114\]](#page-79-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00115\]](#page-80-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00116\]](#page-81-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00117\]](#page-81-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00118\]](#page-81-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00119\]](#page-82-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00120\]](#page-82-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00121\]](#page-82-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00122\]](#page-83-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00123\]](#page-84-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00124\]](#page-84-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00125\]](#page-85-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00126\]](#page-85-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00127\]](#page-85-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00128\]](#page-85-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00129\]](#page-85-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00130\]](#page-86-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00131\]](#page-86-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00132\]](#page-86-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00133\]](#page-86-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00134\]](#page-87-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00135\]](#page-87-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00136\]](#page-88-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00137\]](#page-88-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00138\]](#page-88-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00139\]](#page-88-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00140\]](#page-90-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00141\]](#page-90-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00142\]](#page-90-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00143\]](#page-91-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00144\]](#page-91-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00145\]](#page-91-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00146\]](#page-91-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00147\]](#page-92-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00148\]](#page-92-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00149\]](#page-92-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00150\]](#page-92-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00151\]](#page-92-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00152\]](#page-93-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00153\]](#page-93-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00154\]](#page-93-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00155\]](#page-94-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00156\]](#page-94-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00157\]](#page-94-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00158\]](#page-95-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00159\]](#page-96-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00160\]](#page-96-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00161\]](#page-97-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00162\]](#page-97-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00163\]](#page-97-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00164\]](#page-97-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00165\]](#page-97-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00166\]](#page-98-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00167\]](#page-98-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00168\]](#page-98-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00169\]](#page-98-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00170\]](#page-99-1)

4

**Requirement Description Satisfied by**

subtypes

IEEE1722Tp module support of IEEE1722 AVTP stream data

<span id="page-21-0"></span>**[FO\_RS\_IEEE1722\_-**

**00015]**

Module

4

5

5

23 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00171\]](#page-99-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00172\]](#page-99-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00173\]](#page-100-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00174\]](#page-100-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00175\]](#page-101-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00176\]](#page-101-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00177\]](#page-101-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00178\]](#page-101-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00179\]](#page-102-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00180\]](#page-102-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00181\]](#page-103-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00182\]](#page-104-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00183\]](#page-104-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00184\]](#page-104-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00185\]](#page-104-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00186\]](#page-104-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00187\]](#page-105-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00188\]](#page-105-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00189\]](#page-106-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00190\]](#page-106-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00191\]](#page-106-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00192\]](#page-107-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00193\]](#page-107-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00194\]](#page-107-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00195\]](#page-107-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00196\]](#page-107-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00197\]](#page-109-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00198\]](#page-109-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00199\]](#page-109-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00200\]](#page-110-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00201\]](#page-110-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00202\]](#page-110-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00203\]](#page-110-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00204\]](#page-111-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00205\]](#page-111-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00206\]](#page-111-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00207\]](#page-111-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00208\]](#page-111-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00209\]](#page-112-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00210\]](#page-112-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00211\]](#page-112-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00212\]](#page-113-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00213\]](#page-113-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00214\]](#page-113-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00215\]](#page-114-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00216\]](#page-114-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00217\]](#page-115-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00218\]](#page-115-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00219\]](#page-115-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00220\]](#page-116-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00221\]](#page-116-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00222\]](#page-116-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00223\]](#page-116-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00224\]](#page-116-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00225\]](#page-117-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91004\]](#page-77-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91005\]](#page-80-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91006\]](#page-80-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91007\]](#page-82-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91008\]](#page-83-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91009\]](#page-87-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91010\]](#page-89-1)

4

**Requirement Description Satisfied by**

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_91011\]](#page-93-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91012\]](#page-95-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91013\]](#page-99-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91014\]](#page-100-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91015\]](#page-102-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91016\]](#page-103-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91017\]](#page-105-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91018\]](#page-108-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91019\]](#page-112-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91033\]](#page-114-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-117-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91023\]](#page-118-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_91023\]](#page-118-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-118-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00002\]](#page-27-6)

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00006\]](#page-64-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00007\]](#page-65-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00008\]](#page-66-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00009\]](#page-67-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00010\]](#page-67-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00011\]](#page-68-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00012\]](#page-68-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00013\]](#page-69-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00014\]](#page-69-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00015\]](#page-70-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00016\]](#page-70-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00017\]](#page-70-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00018\]](#page-71-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00019\]](#page-71-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00020\]](#page-71-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00021\]](#page-71-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00022\]](#page-72-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00023\]](#page-72-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00024\]](#page-73-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00006\]](#page-64-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00007\]](#page-65-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00008\]](#page-66-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00009\]](#page-67-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00010\]](#page-67-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00011\]](#page-68-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00012\]](#page-68-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00013\]](#page-69-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00014\]](#page-69-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00015\]](#page-70-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00016\]](#page-70-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00017\]](#page-70-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00018\]](#page-71-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00019\]](#page-71-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00020\]](#page-71-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00021\]](#page-71-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00022\]](#page-72-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00023\]](#page-72-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00024\]](#page-73-2)

4

**Requirement Description Satisfied by**

<span id="page-23-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-23-1"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-23-0"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

meta data

able to initialize variables and hardware in a separate initialization

<span id="page-23-3"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-117-4)

5

24 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

provide an XML file that contains the

Module

[\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-7) [\[CP\\_SWS\\_IEEE1722Tp\\_00004\]](#page-27-8) [\[CP\\_SWS\\_IEEE1722Tp\\_00012\]](#page-28-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00013\]](#page-29-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00014\]](#page-29-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-117-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91021\]](#page-74-5)

[\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-7) [\[CP\\_SWS\\_IEEE1722Tp\\_00004\]](#page-27-8) [\[CP\\_SWS\\_IEEE1722Tp\\_00012\]](#page-28-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00013\]](#page-29-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00014\]](#page-29-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00226\]](#page-75-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00227\]](#page-75-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91001\]](#page-76-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00001\]](#page-26-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-118-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-118-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-117-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91001\]](#page-76-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91002\]](#page-77-5) [\[CP\\_SWS\\_IEEE1722Tp\\_91003\]](#page-77-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-7)

4

**Requirement Description Satisfied by**

development errors.

detecting an error

post-build configuration

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

module shall return immediately

**Table 6.1: RequirementsTracing**

25 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-24-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_IEEE1722Tp\\_91020\]](#page-73-3)

<span id="page-24-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-24-7"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-24-2"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-24-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-24-0"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-24-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-24-10"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-24-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-24-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-24-3"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

implementation

Module

<span id="page-25-0"></span>**7 Functional specification**

<span id="page-25-1"></span>**7.1 Overview**

according destination module(s).

an stream data producer.

BSW communication stack:

This chapter defines the behavior of the IEEE1722Tp module. The API of the module

The task of the IEEE1722Tp module is to process transmit requests and receive indications of IEEE1722Tp-related streams and forward particular AVTPDU-header information and payload via the LSduR to the according destination module(s). Additionally, the IEEE1722Tp module is able to tunnel different protocols via an ACF-message (e.g. CAN, LIN). Therefore a concatenation of multiple ACF-messages into one ACFpayload is possible. The ACF-payload shall be transmitted as an AVTP stream. A received ACF-stream is inspected by the IEEE1722Tp module and the concatinated ACF-messages of the ACF-payload are unpacked and forwarded via the LSduR to the

The following figure shows how the IEEE1722Tp module is integrated in the AUTOSAR

**Figure 7.1: AUTOSAR BSW architecture showing the IEEE1722Tp module**

• Processing of transmission requests via the LSduR for configured IEEE1722 streams of AVTP stream data subtypes [AAF](#page-8-6), [61883\\_IIDC](#page-8-8) and [RVF](#page-8-7) initiated by

26 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

The following scenarios are supported by the IEEE1722Tp module:

is defined in [chapter](#page-75-0) [8,](#page-75-0) while the configuration is defined in [chapter](#page-128-0) [10.](#page-128-0)

Module

• Processing of reception indication for configured IEEE1722 streams of AVTP stream data subtypes [AAF](#page-8-6), [61883\\_IIDC](#page-8-8) and [RVF](#page-8-7). Including forwarding via the

• Processing of transmission request for configured IEEE1722 streams of AVTP

• Processing of reception indication for configured IEEE1722 streams of AVTP stream data subtype [CRF](#page-8-9). Including forwarding via the LSduR to the correspond-

• Processing of transmission requests via LSduR for L-SDUs of type CAN and LIN. Including encapsulation to ACF-messages with corresponding ACF-messagetype ([ACF\\_CAN](#page-8-4), [ACF\\_CAN\\_BRIEF](#page-8-10) or [ACF\\_LIN](#page-8-5)), adding ACF-message to configured ACF-stream and perform a transmission request based on the transmission

• Processing of reception indication for configured IEEE1722 streams of AVTP stream data subtype [ACF](#page-8-13). Including inspection of the ACF-message-payload, unpacking of ACF-messages, may queueing L-SDUs and forwarding the L-SDUs

This section contains description of auxiliary functionality of the IEEE1722Tp module.

The IEEE1722Tp module is initialized via [IEEE1722Tp\\_Init](#page-117-5), and de-initialized via [IEEE1722Tp\\_DeInit](#page-118-4). Except for [IEEE1722Tp\\_GetVersionInfo](#page-118-5) and [IEEE1722Tp\\_Init](#page-117-5), the API functions of the IEEE1722Tp module may only be called

<span id="page-26-2"></span>**[CP\_SWS\_IEEE1722Tp\_00001]**{DRAFT} dA call to [IEEE1722Tp\\_Init](#page-117-5) shall perform

• Set all PDUs of all configured [IEEE1722TpLowerLayerPduPool](#page-134-1)s,

[IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0)s to state [PDU\\_AVAILABLE](#page-76-3).

27 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set all configured [IEEE1722TpStream](#page-138-0)s to state [IEEE1722TP\\_STREAM\\_DEAC-](#page-77-6)

[IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0)s, and

LSduR to the corresponding local stream data consumer.

ing local media clock consumer.

trigger conditions.

<span id="page-26-0"></span>**7.2 Module Handling**

after the module has been properly initialized.

• Initializes all internal variables.

• Flush all internal queues.

<span id="page-26-1"></span>**7.2.1 Initialization**

the following actions:

[TIVATED](#page-77-6)

stream data subtypes [CRF](#page-8-9) initiated by a media clock provider

via the LSduR to the corresponding destination module(s)

Module

.

• Set the sequence number of each configured [IEEE1722TpStream](#page-138-0) that carries

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00001\]](#page-26-2): Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details

<span id="page-27-6"></span>**[CP\_SWS\_IEEE1722Tp\_00002]**{DRAFT} dA call to [IEEE1722Tp\\_DeInit](#page-118-4) sets the

<span id="page-27-7"></span>**[CP\_SWS\_IEEE1722Tp\_00003]**{DRAFT} dIf development error reporting is enabled via [IEEE1722TpDevErrorDetect](#page-130-0), the IEEE1722Tp module shall call Det\_ReportError with the error code [IEEE1722TP\\_E\\_UNINIT](#page-73-4) when any API other than [IEEE1722Tp\\_Init](#page-117-5) or [IEEE1722Tp\\_GetVersionInfo](#page-118-5) is called in uninitialized

<span id="page-27-8"></span>**[CP\_SWS\_IEEE1722Tp\_00004]**{DRAFT} dWhen [IEEE1722Tp\\_Init](#page-117-5) is called in initialized state, the IEEE1722Tp module shall not re-initialize its internal variables, flush its internal queues or change the state of PDUs or streams. It shall instead call Det\_ReportError with the error code [IEEE1722TP\\_E\\_REINIT](#page-73-5) if development error reporting is enabled (see [IEEE1722TpDevErrorDetect](#page-130-0)).c*[\(SRS\\_BSW\\_00350,](#page-24-1)*

<span id="page-27-2"></span>**[CP\_SWS\_IEEE1722Tp\_00005]**{DRAFT} dIEEE1722Tp module shall maintain for each stream of all configured [IEEE1722TpStream](#page-138-0)s two states: state [IEEE1722TP\\_-](#page-77-7) [STREAM\\_ACTIVATED](#page-77-7) and state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-77-6)c*[\(FO\\_RS\\_-](#page-19-0)*

<span id="page-27-3"></span>**[CP\_SWS\_IEEE1722Tp\_00006]**{DRAFT} dIf [IEEE1722Tp\\_ActivateStream](#page-119-5) is called and the given [StreamIndex](#page-119-6) refer to a [IEEE1722TpStream](#page-138-0) which already is in state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7), then the IEEE1722Tp module shall ignore

<span id="page-27-4"></span>**[CP\_SWS\_IEEE1722Tp\_00007]**{DRAFT} dIf [IEEE1722Tp\\_ActivateStream](#page-119-5) is called and the given [StreamIndex](#page-119-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-77-6), then the IEEE1722Tp module shall set the state of this [IEEE1722TpStream](#page-138-0) to [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7) and return

<span id="page-27-5"></span>**[CP\_SWS\_IEEE1722Tp\_00008]**{DRAFT} dIf [IEEE1722Tp\\_DeactivateStream](#page-119-7) is called and the given [StreamIndex](#page-119-8) refer to a [IEEE1722TpStream](#page-138-0) which already

28 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

the call and return with E\_OK.c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

a sequence number in its AVTPDU-header format to 00<sup>16</sup>

IEEE1722Tp module back to the uninitialized state.c*[\(SRS\\_BSW\\_00336\)](#page-23-0)*

state.c*[\(SRS\\_BSW\\_00350,](#page-24-1) [SRS\\_BSW\\_00386,](#page-24-2) [SRS\\_BSW\\_00450\)](#page-24-3)*

• Set the IEEE1722Tp module to initialized state.

c*[\(SRS\\_BSW\\_00406\)](#page-24-0)*

*[SRS\\_BSW\\_00386\)](#page-24-2)*

*[IEEE1722\\_00005\)](#page-19-0)*

<span id="page-27-0"></span>**7.3 State handling**

<span id="page-27-1"></span>**7.3.1 State handling of streams**

with E\_OK.c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

on AVTPDU-common-header fields.

Module

in state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-77-6), then the IEEE1722Tp module shall

<span id="page-28-1"></span>**[CP\_SWS\_IEEE1722Tp\_00009]**{DRAFT} dIf [IEEE1722Tp\\_DeactivateStream](#page-119-7) is called and the given [StreamIndex](#page-119-8) refer to a [IEEE1722TpStream](#page-138-0) which is in state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7), then the IEEE1722Tp module shall set the state of this [IEEE1722TpStream](#page-138-0) to [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-77-6) and return with

<span id="page-28-2"></span>**[CP\_SWS\_IEEE1722Tp\_00010]**{DRAFT} dIf the state of a [IEEE1722TpStream](#page-138-0) transit from [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7) to [IEEE1722TP\\_STREAM\\_DEACTI-](#page-77-6)[VATED](#page-77-6) and this [IEEE1722TpStream](#page-138-0) has a [IEEE1722TpStreamRxQueue](#page-147-1) configured, then the IEEE1722Tp module call for each entry in the queue LSduR\_- IEEE1722TpReleaseRxBuffer with the TxPduId set to stored PduId and flush

<span id="page-28-3"></span>**[CP\_SWS\_IEEE1722Tp\_00011]**{DRAFT} dIf the state of a [IEEE1722TpStream](#page-138-0) transit from [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7) to [IEEE1722TP\\_STREAM\\_DEACTI-](#page-77-6)[VATED](#page-77-6) and this [IEEE1722TpStream](#page-138-0) has a [IEEE1722TpStreamTxQueue](#page-146-1) configured, then the IEEE1722Tp module shall call for each entry in the queue LSduR\_- IEEE1722TpTxConfirmation with TxPduId set to stored PduId and result set

PDUs are used to transfer data across the layers in the AUTOSAR communication stack. The IEEEE1722Tp module provide the possibility to configure so-called "PDU-pools". Each [IEEE1722TpStream](#page-138-0) references an [IEEE1722TpLowerLayerPduPool](#page-134-1) to interchange data with the lower layers, and optionally it could aggregate either a set of [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) or a set of [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0) to interchange data with the upper layers. The IEEE1722Tp module act as a pass-through module and is requested to transmit data via PDUs and indicated to receive data via PDUs. Independent of the interaction direction (either interaction with the upper layer or with the lower layer), the IEEE1722Tp module has to maintain the usage-state of PDUs from the according

PDU-pool. Therefore PDUs have two states [PDU\\_IN\\_USE](#page-76-4) or [PDU\\_AVAILABLE](#page-76-3).

Note: The definition of [PDU\\_IN\\_USE](#page-76-4) or [PDU\\_AVAILABLE](#page-76-3) represent only the functional behavior, but not the implementation, since the state of a PDU is kept locally and is not propagated to other modules. Therefore, no type definition for the PDU state is

<span id="page-28-4"></span>**[CP\_SWS\_IEEE1722Tp\_00012]**{DRAFT} dIEEE1722Tp module shall maintain for each PDU of all configured [IEEE1722TpLowerLayerPduPool](#page-134-1)s,

two states: state [PDU\\_AVAILABLE](#page-76-3) and state [PDU\\_IN\\_USE](#page-76-4)c*[\(SRS\\_BSW\\_00350,](#page-24-1)*

29 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0)s and [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0)s

ignore the call and return with E\_OK.c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

to E\_NOT\_OK, and flush the queue.c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

E\_OK.c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

the queue.c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

<span id="page-28-0"></span>**7.3.2 State handling of PDUs**

specified.

*[SRS\\_BSW\\_00386\)](#page-24-2)*

Module

<span id="page-29-1"></span>**[CP\_SWS\_IEEE1722Tp\_00013]**{DRAFT} dIf the IEEE1722Tp module is requested to transmit data or is indicated to receive data, or if transmission confirmation or release reception buffer is indicated, then the IEEE1722Tp module shall check the state of the

• If the PDU of the given PDU-ID is in state [PDU\\_AVAILABLE](#page-76-3) and requested to be transmitted or indicated to be received, then the IEEE1722Tp module shall set the state of this PDU to [PDU\\_IN\\_USE](#page-76-4). Otherwise the IEEE1722Tp module shall abort further handling, report a runtime error [IEEE1722TP\\_E\\_PDU\\_STATE\\_-](#page-74-6)

• If the PDU of the given PDU-ID is in state [PDU\\_IN\\_USE](#page-76-4) and transmission confirmation or release reception buffer is indicated, then the IEEE1722Tp module shall set the state of this PDU to [PDU\\_AVAILABLE](#page-76-3). Otherwise the IEEE1722Tp module shall abort further handling, report an runtime error [IEEE1722TP\\_E\\_-](#page-74-6)

<span id="page-29-2"></span>**[CP\_SWS\_IEEE1722Tp\_00014]**{DRAFT} dIf the IEEE1722Tp module is requested to transmit data and the function call return with E\_NOT\_OK, then the IEEE1722Tp module shall set the state of the affected PDU to [PDU\\_AVAILABLE](#page-76-3).c*[\(SRS\\_BSW\\_00350,](#page-24-1)*

The IEEE1722Tp module need to know the current synchronized global time and its

• evaluate presentation time for ACF-messages received via an ACF-stream with

• determine the state of the current synchronized time to set the tu (time uncertain)

Note: The IEEE1722Tp module could retrieve the current synchronized global time either via a call of EthIf\_GetCurrentTimeTuple or StbM\_GetCurrentTime. See

Each [IEEE1722TpStream](#page-138-0) need to know from which global time source the current global synchronized time is retrieved. An [IEEE1722TpStream](#page-138-0) could reference an StbMSynchronizedTimeBase via [IEEE1722TpStbMSynchronizedTimeBaseRef](#page-140-0). With this reference the IEEE1722Tp module derive the StbMSynchronizedTimeBaseIdentifier for

30 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0)

[TRANSITION\\_FAILED](#page-74-6) and, if possible return with E\_NOT\_OK.

[PDU\\_STATE\\_TRANSITION\\_FAILED](#page-74-6) and return.

c*[\(SRS\\_BSW\\_00350,](#page-24-1) [SRS\\_BSW\\_00386\)](#page-24-2)*

<span id="page-29-0"></span>**7.4 Global time related handling**

state. This is needed for several scenario, e.g.:

• determine the avtp timestamp for transmission

• determine the message timestamp for ACF-messages

call of StbM\_GetCurrentTime or StbM\_GetTimeBaseStatus.

*[SRS\\_BSW\\_00386\)](#page-24-2)*

headerfield value

also [section](#page-15-2) [5.2](#page-15-2) and [section](#page-15-3) [5.3](#page-15-3)

PDU according the given PDU-ID:

Module

<span id="page-30-1"></span>**[CP\_SWS\_IEEE1722Tp\_00015]**{DRAFT} dIf an [IEEE1722TpStream](#page-138-0) reference a StbMSynchronizedTimeBase via [IEEE1722TpStbMSynchronizedTimeBaseRef](#page-140-0) and StbM\_GetCurrentTime or StbM\_GetTimeBaseStatus need to be called, then the IEEE1722Tp module shall derive the StbMSynchronizedTimeBaseIdentifier from the referenced StbMSynchronizedTimeBase and use it a

Additionally an [IEEE1722TpStream](#page-138-0) could reference an EthIfClkUnit via [IEEE1722TpEthIfClkUnitRef](#page-140-1). This could be used, if a function call towards the StbM, to retrieve the current global synchronized time, impact the accuray such that the system timing requirement are violated. Therefore a call of EthIf\_GetCurrent-

<span id="page-30-2"></span>**[CP\_SWS\_IEEE1722Tp\_00016]**{DRAFT} dIf the IEEE1722Tp module reference EthIfClkUnit via [IEEE1722TpEthIfClkUnitRef](#page-140-1) and EthIf\_GetCurrent-TimeTuple need to be called, then the IEEE1722Tp module shall derive the EthIf-ClkUnitIdx from the referenced EthIfClkUnit and use it as ClkUnitIdx, and derive the EthIfPhysControllerIdx from the EthIfPhysController where the EthIfClkUnit belongs to and use it as CtrlIdx for the function call.c*[\(FO\\_RS\\_-](#page-16-1)*

The IEEE1722Tp module communicate via transmit and reception APIs with other BSW modules. The communication processing is devided in transmission requests and reception indication. A simplified communication processing works as follow:

• If transmission request evaluation is successful, perform internal communication

• If transmission request evaluation fails, abort internal communication processing

31 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

timeBaseId for the function call.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

TimeTuple may support a better accuracy.

*[IEEE1722\\_00002\)](#page-16-1)*

**Transmission**

**Reception**

<span id="page-30-0"></span>**7.5 Communication**

• Arrival of transmission request

and return with E\_NOT\_OK

• Arrival of reception indication

processing and forward to LSduR

• Evaluate transmission request and internal states

• Evaluate reception indication and internal states

Module

• If reception evaluation is successful, perform internal communication processing

• If reception evaluation evaluation fail, abort internal communication processing

• UpperLayer-To-Stream-TxData: upper layer (e.g. audio CDD) forward data transmission via LSduR to IEEE1722Tp module. The IEEE1722Tp module create an

• LowerLayer-To-Stream-TxData: lower layer <Bus>-frames (e.g. CAN) forward reception indication via LSduR to IEEE1722Tp module. IEEE1722Tp module create an ACF-message and add tjos ACF-message to an IEEE1722 stream.

• Stream-To-UpperLayer-RxData: EthIf forward reception indication of an IEEE1722 stream via LSduR to IEEE1722Tp module. IEEE1722Tp inspect the received IEEE1722 stream, extract data and forward data via LSduR to upper

• Stream-To-UpperLowerLayer-RxTxData: EthIf forward reception indication of an IEEE1722 stream via LSduR to IEEE1722Tp module. IEEE1722Tp inspect the received IEEE1722 stream, extract <Bus>-frames (e.g. CAN) and forward data

In each communication scenarios the IEEE1722Tp module could consume and/or produce meta data. IEEE1722Tp consume meta data in the role of an callee. IEEE1722Tp produce meta data in the role of an caller. Independent if acting in the role of an callee or caller, the IEEE1722Tp need to know the meta data type. For each communication scenario meta data types are specified to be consumed and to be produced (see

The following sub chapters describe in detail the expected behaviour of the communication processing. Please note, API parameter checks are described in chapter

<span id="page-31-1"></span>**[CP\_SWS\_IEEE1722Tp\_00017]**{DRAFT} dIf a transmission request is indicated with a call of [IEEE1722Tp\\_Transmit](#page-120-5) and the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-77-6), then the IEEE1722Tp module shall reject the transmission request by returning with E\_-

32 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 stream and forward transmssion request via LSduR to EthIf

IEEE1722Tp module forward transmission request via LSduR to EthIf

The IEEE1722Tp module uses meta data as specified in [\[5,](#page-13-7) CP-SWS-BSWGeneral]. Basically, the IEEE1722Tp module act as intermediate layer to transfer provided data to IEEE1722 streams, and to extract data from received IEEE1722 streams and to forward the extracted data to the upper layer (e.g. IEEE1722 related applications). The

following communication scenarios have to be considered:

via LSduR to upper / lower layer (e.g. PduR / CanIf)

and forward to LSduR

layer (e.g. audio CDD)

<span id="page-31-0"></span>**7.5.1 Transmission requests**

NOT\_OKc*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

[subsection](#page-65-0) [7.6.1\)](#page-65-0).

[section](#page-75-1) [8.1](#page-75-1)

and return

Module

<span id="page-32-0"></span>**[CP\_SWS\_IEEE1722Tp\_00018]**{DRAFT} dIf a transmission request is indicated with

• the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state

• the given [TxPduId](#page-120-6) refer to a PDU with KeepLocalPduBuffer set to TRUE

then the IEEE1722Tp module shall store the transmission request (including [TxPduId](#page-120-6), [PduInfoPtr](#page-120-7)) and return with E\_OK. Otherwise report runtime error [IEEE1722TP\\_-](#page-74-7) [E\\_TX\\_QUEUE\\_OVERRUN](#page-74-7) and return with E\_NOT\_OK.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-32-1"></span>**[CP\_SWS\_IEEE1722Tp\_00019]**{DRAFT} dIf a transmission request is indicated with

• the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state

• the given [TxPduId](#page-120-6) refer to a PDU with KeepLocalPduBuffer set to FALSE

then the IEEE1722Tp module shall store the transmission request (including [TxPduId](#page-120-6), PDU payload given with PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength, and, if available, meta data given with PduInfoPtr.MetaDataPtr) and return with E\_OK. Otherwise the IEEE1722Tp module shall report a runtime error [IEEE1722TP\\_-](#page-74-7) [E\\_TX\\_QUEUE\\_OVERRUN](#page-74-7) and return with E\_NOT\_OKc*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_-](#page-19-1)*

• this [IEEE1722TpStream](#page-138-0) has a [IEEE1722TpStreamTxQueue](#page-146-1) configured and

• Transmission requests which are available in a [IEEE1722TpStreamTxQueue](#page-146-1)

[IEEE1722TpStream](#page-138-0) of sub type [IEEE1722TpStreamACF](#page-172-1) may impact performance and waste resources, since the transmission request is stored in the transmission request queue and within the internal processing, in an

• Usage of [IEEE1722TpStreamTxQueue](#page-146-1) in combination with a

<span id="page-32-2"></span>**[CP\_SWS\_IEEE1722Tp\_00020]**{DRAFT} dIf a transmission request is indicated with a call of [IEEE1722Tp\\_Transmit](#page-120-5), the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7) and no [IEEE1722TpStreamTxQueue](#page-146-1) is configured, then this transmission request shall immediately be forwarded to the internal transmission request processing and pro-

33 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

are processed in context of [IEEE1722Tp\\_MainFunctionTx](#page-122-5).

• this [IEEE1722TpStream](#page-138-0) has a [IEEE1722TpStreamTxQueue](#page-146-1) configured and

a call of [IEEE1722Tp\\_Transmit](#page-120-5) and the following conditions are true:

a call of [IEEE1722Tp\\_Transmit](#page-120-5) and the following conditions are true:

the queue has space to store a transmission request

the queue has space to store a transmission request

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7)

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7)

ACF-stream for transmission, again.

cessed.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00020\]](#page-32-2):

*[RS\\_IEEE1722\\_00006\)](#page-19-1)*

Note:

Module

• Transmission requests for [IEEE1722TpStream](#page-138-0) where no [IEEE1722TpStreamTxQueue](#page-146-1) is available are processed immediately.

<span id="page-33-0"></span>**7.5.2 Internal transmission request processing**

found in [subsection](#page-49-0) [7.5.10](#page-49-0)

*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

the [IEEE1722Tp\\_MainFunctionTx](#page-122-5).

[FAILED](#page-74-8) and return.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722TpStreamTxQueue.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

parameters of this [IEEE1722TpStream](#page-138-0).

Note: No transmission retry is perfomed by the IEEE1722Tp module.

[IEEE1722TpStreamACF](#page-172-1), then following actions shall be performed:

• Refer to [subsection](#page-33-0) [7.5.2](#page-33-0) for details on internal transmission request processing.

A transmission request is handled in the internal transmission request processing. The internal transmission request processing include the creation of an AVTPDU-header of the corresponding [IEEE1722TpStreamSubtype](#page-148-1). AVTPDU-header creation can be

The handling depends slightly if the internal transmission request processing is triggered immediately in the contex of [IEEE1722Tp\\_Transmit](#page-120-5) or deferred in context of

<span id="page-33-1"></span>**[CP\_SWS\_IEEE1722Tp\_00021]**{DRAFT} dIf a transmission request is forwarded to the internal transmission request processing in context of [IEEE1722Tp\\_Transmit](#page-120-5) and the processing is aborted, then the IEEE1722Tp module shall report runtime error [IEEE1722TP\\_E\\_TX\\_INTERNAL\\_PROCESSING\\_FAILED](#page-74-8) and return with E\_NOT\_OK.c

<span id="page-33-2"></span>**[CP\_SWS\_IEEE1722Tp\_00022]**{DRAFT} dIf a transmission request is forwarded to the internal transmission request processing in context of [IEEE1722Tp\\_MainFunc](#page-122-5)[tionTx](#page-122-5) and the internal processing is aborted, then the IEEE1722Tp module shall call LSduR\_IEEE1722TpTxConfirmation with processed [TxPduId](#page-120-6) and result set to E\_NOT\_OK, report runtime error [IEEE1722TP\\_E\\_TX\\_INTERNAL\\_PROCESSING\\_-](#page-74-8)

<span id="page-33-3"></span>**[CP\_SWS\_IEEE1722Tp\_00023]**{DRAFT} dIf a transmission request is forwarded to the internal transmission request processing in context of [IEEE1722Tp\\_MainFunc](#page-122-5)[tionTx](#page-122-5) and the internal processing is aborted or successfully finished, then the IEEE1722Tp module shall remove the transmission request from the corresponding

<span id="page-33-4"></span>**[CP\_SWS\_IEEE1722Tp\_00024]**{DRAFT} dIf a transmission request is forwarded to the internal transmission request processing and the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) other than

• Consume meta data items which relate to the [IEEE1722TpStreamSubtype](#page-148-1) and evaluate if consumed values are valid. Valid values shall be used, the remaining meta data items shall be taken from the corresponding configuration

• Create an AVTPDU-header with respect to the configured

34 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamSubtype](#page-148-1). If creation of an AVTPDU-header

Module

was successful, check for an available LL-PDU from the referenced [IEEE1722TpLowerLayerPduPool](#page-134-1). Otherwise abort internal transmission

• If LL-PDU is available, produce the following meta data. Otherwise abort internal

**–** create a list-element-struct of type ListElemStructType according to [\[CP\\_SWS\\_IEEE1722Tp\\_00025\]](#page-34-0) and set LISTELEM\_PTR to the address of

**–** transfer MAC address determined with first processing step (see above) to

• Update PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength of LL-PDU with PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength given with [Tx-](#page-120-6)

• Call LSduR\_IEEE1722TpImmediateTransmit with TxPduId set to PduId of

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00024\]](#page-33-4): Refer to [subsection](#page-65-0) [7.6.1](#page-65-0) for details on meta data item types and to [subsection](#page-49-0) [7.5.10](#page-49-0) for details on AVTPDU-header creation.

<span id="page-34-0"></span>**[CP\_SWS\_IEEE1722Tp\_00025]**{DRAFT} dIf IEEE1722Tp has to create a list-elementstruct of type ListElemStructType due to internal transmission request processing and the creation of the AVTPDU-header was successful, then IEEE1722Tp module

• create an instance of type ListElemStructType and set NextListElemPtr

• set DataPtr to address of the available AVTPDU-header and DataLength to

<span id="page-34-1"></span>**[CP\_SWS\_IEEE1722Tp\_00026]**{DRAFT} dIf a transmission request is forwarded to the internal transmission request processing, the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamACF](#page-172-1) and the given [TxPduId](#page-120-6) refer to a PDU where meta data

• if given [TxPduId](#page-120-6) refer to a configured [IEEE1722TpStreamAcfPayload](#page-174-1) which is set to [IEEE1722TpStreamAcfCan](#page-177-0), then the internal transmission request

**–** If given [TxPduId](#page-120-6) corresponds to an [IEEE1722TpStreamAcfCan](#page-177-0) which is configured to [IEEE1722TpStreamAcfCanPduFilter](#page-184-0) configured and the

**–** Consume meta data type item CAN\_ID\_32 and extract CAN-ID

35 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

ETHERNET\_MAC\_64 and set the remaing bits to zero.

LL-PDU and [PduInfoPtr](#page-120-7) set to PduInfoPtr of LL-PDU.

request processing.

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

shall consider the following points:

the length of the availalbe AVTP-header

are configured, then the following actions shall be performed:

processing shall proceed with the following steps:

to NUL\_PTR

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

transmission request processing:

the created list-element-struct

[PduId](#page-120-6) of the transmission request.

Module

extracted CAN-ID pass the [IEEE1722TpStreamAcfCanPduFilter](#page-184-0), then the internal transmission request processing shall proceed. Otherwise report an runtime error with [IEEE1722TP\\_E\\_CAN\\_FILTER\\_DROPPED\\_TX\\_-](#page-74-9)

[CAN\\_FRAME](#page-74-9) and abort the internal transmission request processing.

• if given [TxPduId](#page-120-6) corresponds to a [IEEE1722TpStreamAcfPayload](#page-174-1) which is configured to [IEEE1722TpStreamAcfLin](#page-186-1), then the internal transmission re-

**–** Create an ACF-message and proceed with ACF-stream handling

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-35-0): Refer to [subsubsection](#page-57-0) [7.5.10.8](#page-57-0) for details on ACF-message creation and to [subsection](#page-42-0) [7.5.9](#page-42-0) for details on ACF-stream handling.

<span id="page-35-0"></span>**[CP\_SWS\_IEEE1722Tp\_00027]**{DRAFT} dIf a transmission request is forwarded to the internal transmission request processing, the given [TxPduId](#page-120-6) refer to a [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamACF](#page-172-1) and the given [TxPduId](#page-120-6) refer to a PDU where meta data

• If given [TxPduId](#page-120-6) is associated with a configured

• If configured [IEEE1722TpStreamAcfPayload](#page-174-1) is set to

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-35-0): Refer to [subsubsection](#page-57-0) [7.5.10.8](#page-57-0) for details on ACF-message creation and to [subsection](#page-42-0) [7.5.9](#page-42-0) for details on ACF-stream handling.

[IEEE1722TpStreamAcfCanIdMask](#page-184-1) or [IEEE1722TpStreamAcfCanIdRange](#page-185-0) configured. Otherwise, the configuration shall be rejected as invalid.c*[\(FO\\_RS\\_-](#page-16-1)*

36 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-35-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00001]**{DRAFT} dAn

[IEEE1722TpStreamAcfCanPduFilter](#page-184-0) shall either have

ACF-message type ACF\_CAN and proceed with ACF-stream handling

[IEEE1722TpStreamAcfPayload](#page-174-1) set to [IEEE1722TpStreamAcfCan](#page-177-0), then the internal transmission request processing shall create an ACF-message of

[IEEE1722TpStreamAcfLin](#page-186-1), then the internal transmission request processing shall create an ACF-message of ACF-message type ACF\_LIN and

with ACF-stream handling

**–** Consume LIN\_NAD\_8

proceed with ACF-stream handling

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*[IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

quest processing shall proceed with the following steps:

is not configured, then the following actions shall be performed:

**–** If the given [TxPduId](#page-120-6) corresponds to a [IEEE1722TpStreamAcfCan](#page-177-0) which has an [IEEE1722TpStreamAcfCanPduFilter](#page-184-0) configured and pass the filter, or [IEEE1722TpStreamAcfCanPduFilter](#page-184-0) is not avialable, then the internal transmission request shall create an ACF-message and proceed

Module

<span id="page-36-4"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00002]**{DRAFT} dAn

<span id="page-36-5"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00003]**{DRAFT} dAn

rejected as invalid.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-36-0"></span>**7.5.3 Reception indications**

*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*[IEEE1722\\_00002\)](#page-16-1)*

shall be rejected as invalid.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

[IEEE1722TpStreamAcfCanPdu](#page-178-0) which aggregate an [IEEE1722TpStreamAcfCanId](#page-179-0), shall not have an

*[00002\)](#page-16-1)*

[IEEE1722TpStreamAcfCanPdu](#page-178-0) which aggregate an IEEE1722TpStreamAcfPdu where meta data is configured, shall not have an [IEEE1722TpStreamAcfCanId](#page-179-0) configured. Such an configuration shall be rejected as invalid.c*[\(FO\\_RS\\_IEEE1722\\_-](#page-16-1)*

[IEEE1722TpStreamAcfCanPduFilter](#page-184-0) configured. Such an configuration shall be

<span id="page-36-6"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00004]**{DRAFT} dAn [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamACF](#page-172-1) and where [IEEE1722TpStreamDirection](#page-142-0) is set to [IEEE1722TpStreamTx](#page-142-1), shall not have [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0)s configured. Such an configuration

<span id="page-36-1"></span>**[CP\_SWS\_IEEE1722Tp\_00028]**{DRAFT} dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-121-5) and the given [RxPduId](#page-121-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-77-6), then the IEEE1722Tp module shall discard the reception indication silently.c*[\(FO\\_RS\\_-](#page-16-1)*

<span id="page-36-2"></span>**[CP\_SWS\_IEEE1722Tp\_00029]**{DRAFT} dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-121-5) and the given [RxPduId](#page-121-6) is not available in the configuration, then the IEEE1722Tp module shall shall discard the reception indication.c

<span id="page-36-3"></span>**[CP\_SWS\_IEEE1722Tp\_00030]**{DRAFT} dIf a reception is indicated with a call of

• the given [RxPduId](#page-121-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state

• the given [RxPduId](#page-121-6) refer to a PDU with KeepLocalPduBuffer set to TRUE

then the IEEE1722Tp module shall store the reception indication (including [RxPduId](#page-121-6) and [PduInfoPtr](#page-121-7)) and return. Otherwise the IEEE1722Tp module shall report a runtime error [IEEE1722TP\\_E\\_RX\\_QUEUE\\_OVERRUN](#page-74-10), call LSduR\_IEEE1722TpReleaseRxBuffer with given [RxPduId](#page-121-6) and return.c*[\(FO\\_RS\\_-](#page-16-1)*

37 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• this [IEEE1722TpStream](#page-138-0) has an [IEEE1722TpStreamRxQueue](#page-147-1) configured and

[IEEE1722Tp\\_RxIndication](#page-121-5) and the following conditions are true:

the queue has space to store a reception indication

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7)

*[IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00007\)](#page-19-2)*

Module

<span id="page-37-1"></span>**[CP\_SWS\_IEEE1722Tp\_00031]**{DRAFT} dIf a reception is indicated with a call of

• the given [RxPduId](#page-121-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state

• the given [RxPduId](#page-121-6) refer to a PDU with KeepLocalPduBuffer set to FALSE

then the IEEE1722Tp module shall store the reception indication (including [RxPduId](#page-121-6), PDU payload given with PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength, and, if available, meta data given with PduInfoPtr.MetaDataPtr and return. Otherwise the IEEE1722Tp module shall report a runtime error [IEEE1722TP\\_E\\_RX\\_-](#page-74-10)

• this [IEEE1722TpStream](#page-138-0) has an [IEEE1722TpStreamRxQueue](#page-147-1) configured and

• Reception indications which are available in a [IEEE1722TpStreamRxQueue](#page-147-1) are

[IEEE1722TpStream](#page-138-0) of sub type [IEEE1722TpStreamACF](#page-172-1) may impact performance and waste resources, since the reception indication is stored in the

• Usage of [IEEE1722TpStreamRxQueue](#page-147-1) in combination with a

<span id="page-37-2"></span>**[CP\_SWS\_IEEE1722Tp\_00032]**{DRAFT} dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-121-5), the given [RxPduId](#page-121-6) refer to a [IEEE1722TpStream](#page-138-0) which is in state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7) and no [IEEE1722TpStreamRxQueue](#page-147-1) is configured, then this reception indication shall immediately be forwarded to the internal reception indication processing and proceed.c

• Reception indication for [IEEE1722TpStream](#page-138-0) where no [IEEE1722TpStreamRxQueue](#page-147-1) is available are processed immediately.

• Refer to [subsection](#page-37-0) [7.5.4](#page-37-0) for details on internal reception indication processing

A reception indication is handled in the internal reception indication processing. The internal reception indication processing include the inspection of an AVTPDU-header of the corresponding [IEEE1722TpStreamSubtype](#page-148-1) and the handling of the AVTPDU-

<span id="page-37-3"></span>**[CP\_SWS\_IEEE1722Tp\_00033]**{DRAFT} dIf a reception indication is forwarded to the internal reception indication processing and the processing is aborted, then the

38 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

reception indication queue and within the internal processing again.

[IEEE1722Tp\\_RxIndication](#page-121-5) and the following conditions are true:

the queue has space to store a reception indication

[QUEUE\\_OVERRUN](#page-74-10) and return.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

processed in context of [IEEE1722Tp\\_MainFunctionRx](#page-122-6)

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-77-7)

Note:

*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00032\]](#page-37-2):

<span id="page-37-0"></span>**7.5.4 Internal reception indication processing**

payload. The inspection can be found in [subsection](#page-63-0) [7.5.11](#page-63-0)

Module

IEEE1722Tp module shall report runtime error [IEEE1722TP\\_E\\_RX\\_INTERNAL\\_PRO-](#page-74-11)[CESSING\\_FAILED](#page-74-11), call LSduR\_IEEE1722TpRelaseRxBuffer with RxPduId set to

<span id="page-38-0"></span>**[CP\_SWS\_IEEE1722Tp\_00034]**{DRAFT} dIf a reception indication is forwarded to the internal reception indication processing in context of [IEEE1722Tp\\_MainFunc](#page-122-6)[tionRx](#page-122-6) and the internal processing is aborted or has successfully finished, then the IEEE1722Tp module shall remove the reception indication from the corresponding

<span id="page-38-1"></span>**[CP\_SWS\_IEEE1722Tp\_00035]**{DRAFT} dIf a reception indication is forwarded to the internal reception indication processing and the given [RxPduId](#page-121-6) refer to a [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) other than

• Inspect the AVTPDU-header with respect to the configured

[IEEE1722TpStreamSubtype](#page-148-1). If inspection of an AVTPDU-header was successful, check for an available UL-PDU from the according [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0). Otherwise abort internal re-

• If UL-PDU is available then consider the following points. Otherwise abort internal

**–** If configured at UL-PDU, produce an MetaDataItem TIMETUPLE\_TYPE\_- PTR and transfer the value of the consumed TIMETUPLE\_TYPE\_PTR to the

**–** Produce an instance of the MetaDataItem according to the [IEEE1722TpStreamACF](#page-172-1) and the corresponding defined type. Transfer AVTP-header field values of the received [IEEE1722TpStream](#page-138-0) to corre-

**–** Identify the start address of the AVTPDU-payload according the IEEE1722

**–** Set the PduInfoPtr.SduDataPtr of the UL-PDU to the identified start address of AVTP-payload and set the PduInfoPtr.SduLength of the UL-PDU to the value of the identified length of the identified AVTP-payload. Set the PduInfoPtr.MetaDataPtr of UL-PDU to the memory start address

stream format of the processed [IEEE1722TpStreamSubtype](#page-148-1)

of the produced and serialized meta data items (see above).

PDU and PduInfoPtr set to PduInfoPtr of UL-PDU.

types and to [section](#page-76-0) [8.3](#page-76-0) for the corresponding defined types.

• Call LSduR\_IEEE1722TpRxIndication with [RxPduId](#page-121-6) set to PduId of UL-

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00035\]](#page-38-1): Refer to [subsection](#page-63-0) [7.5.11](#page-63-0) for details on AVTPDU-header inspection. Refer to [subsection](#page-65-0) [7.6.1](#page-65-0) for details on meta data item

39 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**–** If available, consume MetaDataItem TIMETUPLE\_TYPE\_PTR.

the given [RxPduId](#page-121-6) and return.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722TpStreamRxQueue.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

ception indication processing.

reception indication processing:

sponding type elements.

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

produced TIMETUPLE\_TYPE\_PTR

[IEEE1722TpStreamACF](#page-172-1), then the following actions shall be performed:

Module

<span id="page-39-0"></span>**[CP\_SWS\_IEEE1722Tp\_00036]**{DRAFT} dIf a reception indication is forwarded to the internal reception indication processing and the given RxPduId refer to a [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) set to

• Inspect the AVTPDU-header with respect to the configured

[IEEE1722TpStreamSubtype](#page-148-1). If inspection of an AVTPDU-header was successful, proceed with the next step. Otherwise abort internal reception

• Identify the start address of the AVTPDU-payload according the IEEE1722 stream format of the processed [IEEE1722TpStreamSubtype](#page-148-1) and iterate over the received AVTPDU-payload with respect to the identified length of the

**–** if an ACF-message of type ACF\_CAN is identified, a CAN-ID is identified that corresponds to a [IEEE1722TpStreamAcfCan](#page-177-0) where the bus id and message type match the configured values of [IEEE1722TpStreamAcfBusId](#page-177-1) and [IEEE1722TpStreamAcfCanMessageType](#page-177-2)

and this [IEEE1722TpStreamAcfCan](#page-177-0) has an

or this [IEEE1722TpStreamAcfCan](#page-177-0) has no

[CAN\\_FRAME](#page-74-12), skip this ACF-message and proceed with the iteration.

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00036\]](#page-39-0): Refer to [subsection](#page-63-0) [7.5.11](#page-63-0) for details on AVTPDU-header inspection and to [subsection](#page-42-0) [7.5.9](#page-42-0) for details on ACF-stream han-

<span id="page-39-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00005]**{DRAFT} dAn [IEEE1722TpStream](#page-138-0) configured to a [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamACF](#page-172-1) and where [IEEE1722TpStreamDirection](#page-142-0) is set to [IEEE1722TpStreamRx](#page-144-0), shall not have [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0)s configured. Such an configuration

40 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

shall be rejected as invalid.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

**–** if an ACF-message of type ACF\_LIN is identified, a LIN-ID is identified that corresponds to a [IEEE1722TpStreamAcfCan](#page-177-0) where the bus id and message type match the configured values of [IEEE1722TpStreamAcfBusId](#page-187-0), then the internal transmission request processing shall proceed with ACFstream handling. Otherwise report an runtime error with [IEEE1722TP\\_E\\_-](#page-74-13) [DROPPED\\_RX\\_LIN\\_FRAME](#page-74-13), skip this ACF-message and proceed with the

[IEEE1722TpStreamAcfCanPduFilter](#page-184-0) configured where the received CAN-ID pass the [IEEE1722TpStreamAcfCanPduFilter](#page-184-0)

[IEEE1722TpStreamAcfCanPduFilter](#page-184-0) configured, then the internal transmission request processing shall proceed with ACF-stream handling. Otherwise report an runtime error with [IEEE1722TP\\_E\\_DROPPED\\_RX\\_-](#page-74-12)

[IEEE1722TpStreamACF](#page-172-1), then the following actions shall be performed:

• If available, consume MetaDataItem TIMETUPLE\_TYPE\_PTR.

indication processing.

AVTPDU-payload:

iteration.

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

dling.

Module

<span id="page-40-3"></span>**[CP\_SWS\_IEEE1722Tp\_00037]**{DRAFT} dIf [IEEE1722Tp\\_TxConfirmation](#page-121-8) is called with a [TxPduId](#page-121-9) which is configured, then the IEEE1722Tp module shall forward the transmission confirmation to the upper layer by calling LSduR\_- IEEE1722TpTxConfirmation with the corresponding [TxPduId](#page-121-9) and result set to the value received by [IEEE1722Tp\\_TxConfirmation](#page-121-8). Otherwise the IEEE1722Tp module shall silently discard the transmission confirmation and return.c*[\(FO\\_RS\\_-](#page-16-1)*

<span id="page-40-4"></span>**[CP\_SWS\_IEEE1722Tp\_00038]**{DRAFT} dIf [IEEE1722Tp\\_ReleaseRxBuffer](#page-120-8) is called with a [RxPduId](#page-120-9) which is configured, then the IEEE1722Tp module shall forward the release reception buffer function call to the lower layer by calling LSduR\_- IEEE1722TpReleaseRxBuffer with the corresponding [RxPduId](#page-120-9). Otherwise the IEEE1722Tp module shall silently discard the release reception buffer function call

<span id="page-40-5"></span>**[CP\_SWS\_IEEE1722Tp\_00039]**{DRAFT} dThe IEEE1722Tp module shall handle all configured [IEEE1722TpStreamTxQueue](#page-146-1)s per [IEEE1722TpStream](#page-138-0) in the [IEEE1722Tp\\_MainFunctionTx](#page-122-5).c*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_-](#page-19-1)*

<span id="page-40-6"></span>**[CP\_SWS\_IEEE1722Tp\_00040]**{DRAFT} dIf a [IEEE1722TpStreamTxQueue](#page-146-1) is processed in context of [IEEE1722Tp\\_MainFunctionTx](#page-122-5) and transmission requests available, then the IEEE1722Tp module shall forward the available transmission requests to the internal transmission request processing by starting with the oldest transmission request and proceed in ascending order.c*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_-](#page-19-1)*

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-40-6): Refer to [subsection](#page-33-0) [7.5.2](#page-33-0) for details on in-

<span id="page-40-7"></span>**[CP\_SWS\_IEEE1722Tp\_00041]**{DRAFT} dThe IEEE1722Tp module shall handle all configured [IEEE1722TpStreamRxQueue](#page-147-1)s per [IEEE1722TpStream](#page-138-0) in the [IEEE1722Tp\\_MainFunctionRx](#page-122-6).c*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_-](#page-19-2)*

<span id="page-40-8"></span>**[CP\_SWS\_IEEE1722Tp\_00042]**{DRAFT} dIf a [IEEE1722TpStreamRxQueue](#page-147-1) is processed in context of [IEEE1722Tp\\_MainFunctionRx](#page-122-6) and reception indications available, then the IEEE1722Tp module shall forward the available reception indications to the internal reception indication processing by starting with the oldest recep-

41 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-40-0"></span>**7.5.5 Transmission confirmation**

<span id="page-40-1"></span>**7.5.6 Release reception buffer**

and return.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-40-2"></span>**7.5.7 Mainfunction processing**

*[IEEE1722\\_00002\)](#page-16-1)*

*[00006\)](#page-19-1)*

*[00007\)](#page-19-2)*

*[RS\\_IEEE1722\\_00006\)](#page-19-1)*

ternal transmission request processing.

Module

tion indication and proceed in ascending order.c*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_-](#page-19-2)*

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-40-8): Refer to [subsection](#page-37-0) [7.5.4](#page-37-0) for details on in-

Modules which handle PDUs with attribute KeepLocalPduBuffer set to TRUE, keep the local produced data until a call of TxConfirmation or ReleaseRxBuffer function call is received, or if the initiating function call (e.g. Transmit) returns with E\_NOT\_OK. If KeepLocalPduBuffer set to FALSE, then the local produced data is released after

<span id="page-41-1"></span>**[CP\_SWS\_IEEE1722Tp\_00043]**{DRAFT} dIf the IEEE1722Tp module calls LSduR\_- IEEE1722TpImmediateTransmit with an TxPduId that refer to a global PDU with KeepLocalPduBuffer set to TRUE and the function return with E\_OK, then the IEEE1722Tp module shall keep the buffer with local produced data (e.g. meta data) for this TxPduId. In all other cases, where IEEE1722Tp calls LSduR\_- IEEE1722TpImmediateTransmit, the buffer for local produced data shall be re-

<span id="page-41-2"></span>**[CP\_SWS\_IEEE1722Tp\_00044]**{DRAFT} dIf the IEEE1722Tp module calls LSduR\_- IEEE1722TpRxIndication with an RxPduId that refer to a global PDU with KeepLocalPduBuffer set to TRUE and the function return , then the IEEE1722Tp module shall keep the buffer with local produced data (e.g. meta data) for this RxPduId. Otherwise the buffer for local produced data shall be released after the function

<span id="page-41-3"></span>**[CP\_SWS\_IEEE1722Tp\_00045]**{DRAFT} dIf an internal transmission request processing or an internal reception indication processing is aborted for a PDU, then the buffer of produced local data (e.g. meta data) for this PDU shall be released.c*[\(FO\\_-](#page-16-1)*

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00045\]](#page-41-3): Refer to [subsection](#page-33-0) [7.5.2](#page-33-0) for details on internal transmission request processing and to [subsection](#page-37-0) [7.5.4](#page-37-0) for details on internal

<span id="page-41-4"></span>**[CP\_SWS\_IEEE1722Tp\_00046]**{DRAFT} dIf [IEEE1722Tp\\_TxConfirmation](#page-121-8) is called with a [TxPduId](#page-121-9) which is configured, the PDU of the given [TxPduId](#page-121-9) is in state [PDU\\_IN\\_USE](#page-76-4) and this [TxPduId](#page-121-9) refer to a global PDU with KeepLocalPduBuffer set to TRUE, then the IEEE1722Tp module shall release the buffer for local produced

<span id="page-41-5"></span>**[CP\_SWS\_IEEE1722Tp\_00047]**{DRAFT} dIf [IEEE1722Tp\\_ReleaseRxBuffer](#page-120-8) is called with a [RxPduId](#page-120-9) which is configured, the PDU of the given [RxPduId](#page-120-9) is in state [PDU\\_IN\\_USE](#page-76-4) and this [RxPduId](#page-120-9) refer to a global PDU with KeepLocalPduBuffer

42 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

the initiating function call (e.g. Transmit or RxIndication) returns.

*[IEEE1722\\_00007\)](#page-19-2)*

<span id="page-41-0"></span>**7.5.8 Buffer handling**

ternal reception indication processing.

leased.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

return.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*[RS\\_IEEE1722\\_00002\)](#page-16-1)*

reception indication processing.

data (e.g. meta data).c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Module

set to TRUE, then the IEEE1722Tp module shall release the buffer for local produced

ACF-stream handling specifies collection of created ACF-messages and triggering for transmission requests of the according ACF-stream based on the transmission trigger

• [IEEE1722TpAcfCollectionTimeout](#page-173-1) per [IEEE1722TpStreamACF](#page-172-1)

• [TRIGGER\\_ALWAYS](#page-180-0) or [TRIGGER\\_NEVER](#page-180-1) per ACF-message

[section](#page-37-0) [7.5.4\)](#page-37-0). Each processing has its own responsibility.

• [IEEE1722TpAcfCollectionThreshold](#page-172-2) per [IEEE1722TpStreamACF](#page-172-1)

Addtionally, the ACF-stream handling specifies to take over unpacked ACF-messages (L-SDUs) with extracted <bus>-specific information (meta data) and forward the L-

ACF-stream handling is performed in context of the internal transmission request processing (see [subsection](#page-33-0) [7.5.2\)](#page-33-0) and internal reception indication processing (see [sub-](#page-37-0)

ACF-handling in context of internal transmission request processing is responsible for

• evaluation of transmission trigger condition for [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamTx](#page-142-1). Evaluation is performed within each transmission request and periodically in the

ACF-handling in context of internal reception indication processing is responsible for

• take over unpacked ACF-messages (L-SDUs) with extracted <bus>-specific in-

• evaluation of forwarding condition for the unpacked L-SDUs in dependency to the

**–** direct forwarding of L-SDUs to the LSduR which where transported by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set

**–** time dependend forwarding of L-SDUs to the LSduR which where transported by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0) by considering the AVTP presentation time of this stream. Evaluation is

43 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

data (e.g. meta data).c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-42-0"></span>**7.5.9 ACF-stream handling**

SDUs with meta data to the LSduR.

• collection of ACF-messages

formation (meta data)

[IEEE1722Tp\\_MainFunctionTx](#page-122-5)

properties of the transporting ACF-stream:

to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2)

the following points:

the following points:

condition:

Module

performed within each reception indidication and periodically in the

<span id="page-43-1"></span>**[CP\_SWS\_IEEE1722Tp\_00048]**{DRAFT} dThe IEEE1722Tp module shall provide for each configured [IEEE1722TpStreamACF](#page-172-1) with IEEE1722TpStreamAcfMixedBusTypeCollection is set to TRUE and [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamTx](#page-142-1) one internal

<span id="page-43-2"></span>**[CP\_SWS\_IEEE1722Tp\_00049]**{DRAFT} dThe IEEE1722Tp module shall provide for each configured [IEEE1722TpStreamACF](#page-172-1) with IEEE1722TpStreamAcfMixedBusTypeCollection is set to FALSE and [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamTx](#page-142-1) one internal ACFtransmission-queue per configured ACF-message type to collect ACF-messages.c

Note: A ACF-message type (e.g. [ACF\\_CAN](#page-8-4)) is represented as parameter of an

<span id="page-43-3"></span>**[CP\_SWS\_IEEE1722Tp\_00050]**{DRAFT} dThe IEEE1722Tp module shall consider timeout timer for each configured [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamTx](#page-142-1) and where an [IEEE1722TpAcfCollectionTimeout](#page-173-1) is configured.c*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

<span id="page-43-4"></span>**[CP\_SWS\_IEEE1722Tp\_00051]**{DRAFT} dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing, then the IEEE1722Tp module shall identify the internal ACF-transmission-queue by consid-

• an ACF-message of type [ACF\\_CAN](#page-8-4), shall select the internal ACF-transmissionqueue which is associated with the [IEEE1722TpStreamACF](#page-172-1) where the configured [IEEE1722TpStreamAcfCanId](#page-179-0) match to CAN-ID of the ACF-message

• an ACF-message of type [ACF\\_LIN](#page-8-5), shall select the internal ACF-transmissionqueue which is associated with the [IEEE1722TpStreamACF](#page-172-1) where the configured [IEEE1722TpStreamAcfLinId](#page-187-1) match to LIN-ID of the ACF-message

<span id="page-43-5"></span>**[CP\_SWS\_IEEE1722Tp\_00052]**{DRAFT} dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing and the evaluation of the transmission trigger conditions qualifies to collect the ACF-message, then the IEEE1722Tp shall enqueue this ACF-message in the corresponding ACF-

<span id="page-43-6"></span>**[CP\_SWS\_IEEE1722Tp\_00053]**{DRAFT} dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing

44 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfPayload](#page-174-1), e.g. [IEEE1722TpStreamAcfCan](#page-177-0).

ACF-transmission-queue to collect ACF-messages.c*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

[IEEE1722Tp\\_MainFunctionRx](#page-122-6)

<span id="page-43-0"></span>**7.5.9.1 ACF-message collection and transmission**

ering the [IEEE1722TpStreamACF](#page-172-1) configuration:

transmission-queue.c*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

c*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

Module

and the evaluation of the transmission trigger conditions qualifies to transmit the ACF-message, then the IEEE1722Tp shall trigger a transmission according to

<span id="page-44-0"></span>**[CP\_SWS\_IEEE1722Tp\_00054]**{DRAFT} dIf the evaluation of the transmission trigger conditions qualifies to transmit an ACF-transmission-queue, then the IEEE1722Tp shall

• create an AVTP-header with respect to the configured

[IEEE1722TpStreamACF](#page-172-1). Otherwise abort ACF-stream handling.

• concatinate ACF-header and ACF-payload to form an AVTPDU

LL-PDU and [PduInfoPtr](#page-120-7) set to PduInfoPtr of LL-PDU.

[IEEE1722TpStreamAcfHeaderType](#page-173-0) (either [NON\\_TIME\\_SYNCHRONOUS](#page-174-2) or TIME\_SYNCHRONOUS) of the corresponding [IEEE1722TpStreamACF](#page-172-1). If creation of an AVTPDU-header was successfull, check for an available LL-PDU from the referenced [IEEE1722TpLowerLayerPduPool](#page-134-1) of the affected

• If LL-PDU is available, produce the following meta data. Otherwise abort ACF-

• create an ACF-payload by considering all ACF-messages which are enqueued in corresponding ACF-transmission-queue and, if available, the ACF-message

• Update PduInfoPtr.SduDataPtr of LL-PDU with memory start address of the created AVTPDU and PduInfoPtr.SduLength of LL-PDU with length of

• Call LSduR\_IEEE1722TpImmediateTransmit with TxPduId set to PduId of

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-44-0): Refer to [subsection](#page-49-0) [7.5.10](#page-49-0) for details of

<span id="page-44-1"></span>**[CP\_SWS\_IEEE1722Tp\_00055]**{DRAFT} dIf the evaluation of the transmission trigger conditions qualifies to transmit an ACF-transmission-queue and the transmission process is aborted, or transmission is successful or unsuccessful finalized, then the IEEE1722Tp module shall flush the affected ACF-transmission-queue.c*[\(FO\\_RS\\_-](#page-20-0)*

<span id="page-44-2"></span>**[CP\_SWS\_IEEE1722Tp\_00056]**{DRAFT} dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing, then the IEEE1722Tp module shall evaluate the transmission trigger conditions, by considering the corresponding ACF-transmission-queue and the configuration of its associated [IEEE1722TpStreamACF](#page-172-1), and the transmission trigger configuration of the corre-

45 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**–** produce ETHERNET\_MAC\_64 and transfer the configured MAC address [IEEE1722TpStreamIdMacAddress](#page-138-1) of the corresponding [IEEE1722TpStream](#page-138-0) to ETHERNET\_MAC\_64 and set the remaing bits

[\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-44-0).c*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

perform the following actions:

stream handling:

to zero.

the created AVTPDU

c*[\(FO\\_RS\\_IEEE1722\\_00009\)](#page-20-0)*

AVTP-header creation

*[IEEE1722\\_00009\)](#page-20-0)*

which triggered the transmission

Module

sponding [IEEE1722TpStreamAcfTxPdu](#page-181-0) [TRIGGER\\_ALWAYS](#page-180-0) or [TRIGGER\\_NEVER](#page-180-1).c

<span id="page-45-0"></span>**[CP\_SWS\_IEEE1722Tp\_00057]**{DRAFT} dIf an ACF-message is handled in the evaluation of transmission trigger conditions and the corresponding [IEEE1722TpStreamAcfTxPdu](#page-181-0) has [IEEE1722TpStreamAcfTriggerMode](#page-180-2) configured with [TRIGGER\\_ALWAYS](#page-180-0), then the evaluation shall qualify to trigger a transmis-

<span id="page-45-1"></span>**[CP\_SWS\_IEEE1722Tp\_00058]**{DRAFT} dIf an ACF-message is handled in the evaluation of transmission trigger conditions, the corresponding IEEE1722TpStreamAcfPdu has [IEEE1722TpStreamAcfTriggerMode](#page-180-2) configured with [TRIGGER\\_NEVER](#page-180-1), the associated [IEEE1722TpStreamACF](#page-172-1) has an [IEEE1722TpAcfCollectionThreshold](#page-172-2) configured and enqeueing of this ACFmessage in the corresponding ACF-transmission-queue would exceed the fill-size configured with [IEEE1722TpAcfCollectionThreshold](#page-172-2) of this queue, then the evaluation shall qualify to trigger a transmission.c*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0)*

<span id="page-45-2"></span>**[CP\_SWS\_IEEE1722Tp\_00059]**{DRAFT} dIf an ACF-message is enqueued in the corresponding ACF-transmission-queue and this ACF-transmission queue is empty, and the associated [IEEE1722TpStreamACF](#page-172-1) has an [IEEE1722TpAcfCollectionTimeout](#page-173-1) configured, then the timeout timer of this ACF-transmission-queue shall be started.c*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_-](#page-20-1)*

<span id="page-45-3"></span>**[CP\_SWS\_IEEE1722Tp\_00060]**{DRAFT} dIf an ACF-transmission-queue is flushed and the associated [IEEE1722TpStreamACF](#page-172-1) has an [IEEE1722TpAcfCollectionTimeout](#page-173-1) configured, then the timeout timer of this ACF-transmission-queue shall be stopped.c*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_-](#page-20-1)*

<span id="page-45-4"></span>**[CP\_SWS\_IEEE1722Tp\_00061]**{DRAFT} dThe IEEE1722Tp module shall perform timeout timer handling in context of [IEEE1722Tp\\_MainFunctionTx](#page-122-5) for all ACFtransmission-queues which are associated with an [IEEE1722TpStreamACF](#page-172-1) where an [IEEE1722TpAcfCollectionTimeout](#page-173-1) is configured.c*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0)*

<span id="page-45-5"></span>**[CP\_SWS\_IEEE1722Tp\_00062]**{DRAFT} dIf the IEEE1722Tp detect that an timeout timer expired of an ACF-transmission-queue, than the IEEE1722Tp module shall trigger to transmit this ACF-transmission-queue according to [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-44-0)c*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_-](#page-20-1)*

<span id="page-45-6"></span>**[CP\_SWS\_IEEE1722Tp\_00063]**{DRAFT} dIf an ACF-message is handled in the evaluation of transmission trigger conditions and no trigger for transmission could be identified, then the evaluation shall qualify to collect the ACF-message.c*[\(FO\\_RS\\_-](#page-20-0)*

46 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010\)](#page-20-1)*

sion.c*[\(FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010\)](#page-20-1)*

*[FO\\_RS\\_IEEE1722\\_00010\)](#page-20-1)*

*[IEEE1722\\_00010\)](#page-20-1)*

*[IEEE1722\\_00010\)](#page-20-1)*

*[00010\)](#page-20-1)*

*[FO\\_RS\\_IEEE1722\\_00010\)](#page-20-1)*

*[IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010\)](#page-20-1)*

Module

<span id="page-46-3"></span>**[CP\_SWS\_IEEE1722Tp\_00064]**{DRAFT} **Mixing of ACF-message types** dIn case IEEE1722TpStreamAcfMixedBusTypeCollection is set to FALSE for an [IEEE1722TpStreamACF](#page-172-1), then the IEEE1722Tp module shall collect ACF-messages separately for each ACF-message type for that [IEEE1722TpStreamACF](#page-172-1).c*[\(FO\\_RS\\_-](#page-20-0)*

Note: Setting IEEE1722TpStreamAcfMixedBusTypeCollection to FALSE still allows mixing ACF-messages with different ACF-message type in one ACF-stream, but each frame transmitted on the network for that ACF-stream carries only ACF-messages

As described in the superordinate chapter, arrived L-SDUs, which where transported by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0), need a time-dependent forwarding. Such L-SDUs are forwarded in dependency to the given AVTP presentation time, which is encoded in AVT-PDU header of an IEEE1722 stream. Therefore the IEEE1722Tp need to provide an internal space where arrived L-SDUs are temporally stored, togehter with additional individual information (e.g. ACF-message timestamp). This space is called "L-SDUwaiting-area". If the AVTP presentation time expires of an L-SDU, then this L-SDU is forwarded to the LSduR together with individual information as meta data. The L-SDU will stay in the L-SDU-waiting-area until LSduR\_IEEE1722TpRxIndication returns or [IEEE1722Tp\\_ReleaseRxBuffer](#page-120-8) (see [subsection](#page-41-0) [7.5.8](#page-41-0) for detailed information) is called. A L-SDU which was forwarded to LSduR is considered as transmitted and

therefore excluded from the timeout supervision of ATVP presentation time.

<span id="page-46-1"></span>**[CP\_SWS\_IEEE1722Tp\_00065]**{DRAFT} dThe IEEE1722Tp module shall provide an internal memory space (L-SDU-waiting-area) for a temporally stay of arrived L-SDUs, if [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0) are configured.c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_-](#page-20-3)*

<span id="page-46-2"></span>**[CP\_SWS\_IEEE1722Tp\_00066]**{DRAFT} dIf an L-SDU is forwarded to the ACF-stream handling in context of the internal reception indication processing which where transported by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0) and the L-SDU-waiting-area has space left over to store this L-SDU together with individual information (e.g. ACF-message timestamp), then the IEEE1722Tp shall add this L-SDU together with its individual information to the L-SDU-waiting-area. Otherwise abort the ACF-stream handling for this L-SDU and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-130-0) set to TRUE), report development error [IEEE1722TP\\_E\\_LSDU\\_WAITING\\_AREA\\_OVERRUN](#page-73-6).c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2)*

47 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*[IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010\)](#page-20-1)*

<span id="page-46-0"></span>**7.5.9.2 L-SDU handling and forwarding**

with the same ACF-message type.

*[IEEE1722\\_00011\)](#page-20-3)*

*[FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

Module

<span id="page-47-0"></span>**[CP\_SWS\_IEEE1722Tp\_00067]**{DRAFT} dIf an ACF-stream handling is aborted for a L-SDU, then the IEEE1722Tp module shall release local produced data and remove the L-SDU from further handling.c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

<span id="page-47-1"></span>**[CP\_SWS\_IEEE1722Tp\_00068]**{DRAFT} dIf an L-SDU is added to the L-SDU-waitingarea, then the IEEE1722Tp shall start the timeout supervision for the according AVTP presentation time of this L-SDU.c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_-](#page-20-3)*

<span id="page-47-2"></span>**[CP\_SWS\_IEEE1722Tp\_00069]**{DRAFT} dThe IEEE1722Tp module shall perform timeout supervision of the AVTPDU presentation time for L-SDUs which resides in the L-SDU-waiting-area in context of [IEEE1722Tp\\_MainFunctionRx](#page-122-6).c*[\(FO\\_RS\\_-](#page-20-2)*

<span id="page-47-3"></span>**[CP\_SWS\_IEEE1722Tp\_00070]**{DRAFT} dIf the IEEE1722Tp module detects that an AVTP presentation time exceeds of an L-SDU before the next call of [IEEE1722Tp\\_-](#page-122-6) [MainFunctionRx](#page-122-6), then the L-SDU handling shall qualify to forward the L-SDU to

Note: The AVTP presentation time timeout supervision is handled with the resolution

<span id="page-47-4"></span>**[CP\_SWS\_IEEE1722Tp\_00071]**{DRAFT} dIf an L-SDU was forwarded to the LSduR (see [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-47-6)), then the IEEE1722Tp shall stop the timeout supervision for the according AVTP presentation time of this L-SDU and consider this

Note: A L-SDU will be removed from the L-SDU-waiting-area in dependency of the corresponding global PDU configuration: KeepLocalPduBuffer. Please refer to

<span id="page-47-5"></span>**[CP\_SWS\_IEEE1722Tp\_00072]**{DRAFT} dIf an L-SDU is forwarded to the ACF-stream handling in context of the internal reception indication processing which where transported by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2), then the L-SDU handling shall qualify to forward the L-SDU to the LSduR.c*[\(FO\\_RS\\_-](#page-20-2)*

<span id="page-47-6"></span>**[CP\_SWS\_IEEE1722Tp\_00073]**{DRAFT} dIf the L-SDU handling qualifies to forward an L-SDU to the LSduR, then the IEEE1722Tp shall perform the following actions:

the same frame-type id configured (e.g. [IEEE1722TpStreamAcfCanId](#page-179-0))

48 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Produce meta data according the configuration of the global PDU:

• Identiy the frame-type id (e.g. CAN-ID) associated with the L-SDU and select the PDU-ID of the global PDU which is referenced via IEEE1722TpStreamAcfRxPdu and associated with the frame-type id, i.e. has

**–** If IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR is configured, then produce an instance of [IEEE1722Tp\\_CommonStreamHeaderType](#page-77-8) and transfer the AVTPDU presentation time associated with this L-SDU to

L-SDU as forwarded.c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

*[IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

[subsection](#page-41-0) [7.5.8](#page-41-0) for detailed information.

*[IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

LSduR.c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

of the configured [IEEE1722TpMainFunctionRxPeriod](#page-131-0)

*[00011\)](#page-20-3)*

Module

IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp. Set the remaining fields to "value not provided". Use the pointer to the produced in-

**–** If MESSAGE\_TIMESTAMP\_64 is configured, then produce an instance of 64 bit type and transfer the message\_timestamp (64bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4 ACF messages") associated with this L-SDU to the produced

**–** If MESSAGE\_TIMESTAMP\_VALID\_8 is configured, then produce an instance of an 8 bit type and transfer the mtv (message\_timestamp valid: 1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4 ACF messages") associated with this L-SDU to the least signification bit of the produced instance, and set the remaing bits

**–** If CAN\_ID\_32 is configured, then produce an instance of an 32 bit type and transfer the following header field values associated with the L-SDU to the

CAN FD message") to bit position 0 to 28

CAN/CAN FD message") to bit position 1

"9.4.3 CAN/CAN FD message") to bit position 2

sage") associated with the L-SDU to the produced instance.

memory start address of produced and serialized meta data items

"9.4.3 CAN/CAN FD message") to bit position 30

chapter "9.4.3 CAN/CAN FD message") to bit position 0

∗ transfer can\_identifier (29 bits) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/-

∗ transfer fdf (CAN Flexible Data-rate (FD) format) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/CAN FD message") to bit position 29

∗ transfer eff (extended frame format) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter

∗ transfer rtr (remote transmission request) (1 bit) (see [\[1,](#page-13-3) IEEE1722]

∗ transfer brs (bit rate switch) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.3

∗ transfer esi (error state indicator) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter

**–** If LIN\_NAD\_8 is configured, then produce an instance of an 8 bit type and transfer the lin\_identifier (8 bits) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.5 LIN mes-

• Update PduInfoPtr.SduDataPtr of identified global PDU with memory start address of L-SDU and PduInfoPtr.SduLength of identified global PDU with length of L-SDU, and, if available, update PduInfoPtr.MetaDataPtr with

• Call LSduR\_IEEE1722TpRxIndication with RxPduId set to PduId of identified global PDU and [PduInfoPtr](#page-120-7) set to PduInfoPtr of identified global PDU.

49 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**–** If CAN\_ID\_PROPS\_8 is configured, then produce an instance of an 8 bit type and transfer the following header field values associated with the L-SDU to

stance of [IEEE1722Tp\\_CommonStreamHeaderType](#page-77-8) as meta data

instance.

to 0

produced instance:

the produced instance:

Module

c*[\(FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011\)](#page-20-3)*

[IEEE1722Tp\\_CommonStreamHeaderType](#page-77-8)

<span id="page-49-0"></span>**7.5.10 AVTPDU-header creation**

AVTPDU-common-control-header format.

erties:

value 00<sup>16</sup>

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

the following AVTPDU-stream properties:

<span id="page-49-1"></span>**7.5.10.1 Treatment of shared AVTPDU-header fields**

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-47-6): Refer to [section](#page-76-0) [8.3](#page-76-0) for details on

The creation of AVTPDU-header is based on the AVTPDU-header format specified by [\[1,](#page-13-3) IEEE1722]. [\[1,](#page-13-3) IEEE1722] specify 4 different formats of the AVTPDU-header format: AVTPDU-common-header, AVTPDU-common-stream-header, AVTPDUcommon-control-header and AVTPDU-alternative-header. Some of the header fields, which need a specific treatment and shared between the different formats (e.g. stream id), are embraced in sub-chapter [subsubsection](#page-49-1) [7.5.10.1.](#page-49-1) The subsequential subchapters describe how to set the header field values of AVTPDU-common-header, AVTPDU-common-stream-header, AVTPDU-alternative-header and the AVTP subtype specific format. Please note, AVTPDU-common-control-header fields are not considered, since the supported [IEEE1722TpStream](#page-138-0)s in AUTOSAR do not use the

<span id="page-49-2"></span>**[CP\_SWS\_IEEE1722Tp\_00074]**{DRAFT} dThe IEEE1722Tp module shall maintain for each configured [IEEE1722TpStream](#page-138-0) with either the following AVTPDU-stream prop-

• [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-150-1)

• [IEEE1722TpStream](#page-138-0) AVTP stream data subtype [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2)

• The sequence number of an particular [IEEE1722TpStream](#page-138-0) shall be increased

• If the sequence number reaches the maximum value, then it should re-start with

<span id="page-49-3"></span>**[CP\_SWS\_IEEE1722Tp\_00075]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with either

• [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-150-1)

50 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• [IEEE1722TpStream](#page-138-0) with AVTP common-stream-header format

• [IEEE1722TpStream](#page-138-0) with AVTP common-stream-header format

a separate sequence number and consider the following points:

with 01<sup>16</sup> on each request for header creation

Module

• [IEEE1722TpStream](#page-138-0) AVTP stream data subtype [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2)

• If the MAC address is provided via meta data and qualified as valid, then the provided MAC address shall be used. Otherwise the IEEE1722Tp module shall use the configured MAC address ([IEEE1722TpStreamIdMacAddress](#page-138-1)) of the

• If the unique id is provided via meta data and qualified as valid, then the provided unique id shall be used. Otherwise the IEEE1722Tp module shall use the configured unique id ([IEEE1722TpStreamIdUniquePart](#page-138-2)) of the processed

<span id="page-50-1"></span>**[CP\_SWS\_IEEE1722Tp\_00076]**{DRAFT} dThe IEEE1722Tp module shall call StbM\_GetTimeBaseStatus as specified with [\[CP\\_SWS\\_IEEE1722Tp\\_00015\]](#page-30-1) and

• if StbM\_GetTimeBaseStatus return with E\_NOT\_OK, then tu (time uncertain)

• if StbM\_GetTimeBaseStatus return with E\_OK, then IEEE1722Tp module shall evaluate the retrieven status bits and set tu (time uncertain) header field to 1 if (GLOBAL\_TIME\_BASE is set) AND ((RATE\_CORRECTED not set) and at least one the remaining bits is set)), or GLOBAL\_TIME\_BASE is not set. Otherwise the IEEE1722Tp module shall set the tu (time uncertain) header field value to 0.

<span id="page-50-2"></span>**[CP\_SWS\_IEEE1722Tp\_00077]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) and the accumulated length of AVTPDU-header and AVTP-payload exceed the MTU (Maximum Transmission Unit) of the underlying physical transport layer, then the IEEE1722Tp module shall abort the AVTPDU-header creation, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-130-0) set to TRUE), report development error [IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_EXCEED\\_MTU](#page-73-7).c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Note: MTU is configured in Ethernet Interface module at each EthIfController

The AVTPDU-common-header format is shared between all AVTP stream data subtypes. This chapter describe how to create and set values of the AVTPDU-common-

51 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

determine the tu header field value with respect to the following rules:

then the IEEE1722Tp module shall consider the following points for creation of the

IEEE1722 stream id:

processed [IEEE1722TpStream](#page-138-0).

[IEEE1722TpStream](#page-138-0).

header field shall be set to 1

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

with EthIfCtrlMtu.

<span id="page-50-0"></span>**7.5.10.2 AVTPDU-common-header fields**

Module

header fields according to [\[1,](#page-13-3) IEEE1722] chapter "4.4.3 AVTPDU common header for-

<span id="page-51-1"></span>**[CP\_SWS\_IEEE1722Tp\_00078]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0), then the subtype field shall be set with the AVTP stream data subtype according to [\[1,](#page-13-3)

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamCRF](#page-150-1) configured, then the subtype field shall be set to AVTP stream data subtype value 04<sup>16</sup>

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamAAF](#page-156-0) configured,

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamIIDC](#page-163-0) configured, then the subtype field shall be set to AVTP stream subtype value 00<sup>16</sup>

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamRVF](#page-166-1) configured,

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamACF](#page-172-1) configured with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2),

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamACF](#page-172-1) configured with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0), then

<span id="page-51-2"></span>**[CP\_SWS\_IEEE1722Tp\_00079]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0), then the IEEE1722Tp module shall set the version field to the configured value of [IEEE1722TpStreamVersion](#page-139-0) (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.3 AVTPDU common

Note: The value for the h (header specific) field is specified in chapter [subsubsection](#page-51-0)

<span id="page-51-3"></span>**[CP\_SWS\_IEEE1722Tp\_00080]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format and media clock restart value is available via meta data and qualified as valid, then the IEEE1722Tp module shall set the mr (media clock restart) field to the given value (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header"). Otherwise set this header field to zero.c*[\(FO\\_RS\\_IEEE1722\\_-](#page-16-1)*

52 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

then the subtype field shall be set to AVTP stream subtype value 02<sup>16</sup>

then the subtype field shall be set to AVTP stream subtype value 07<sup>16</sup>

then the subtype field shall be set to AVTP stream subtype value 82<sup>16</sup>

the subtype field shall be set to AVTP stream subtype value 05<sup>16</sup>

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*[00002\)](#page-16-1)*

header format")c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

[7.5.10.3](#page-51-0) and chapter [subsubsection](#page-53-0) [7.5.10.4](#page-53-0)

<span id="page-51-0"></span>**7.5.10.3 AVTPDU-common-stream-header fields**

IEEE1722] chapter "4.4.3 AVTPDU common header format":

mat".

Module

<span id="page-52-0"></span>**[CP\_SWS\_IEEE1722Tp\_00081]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set sv (stream\_id valid) field to 1 (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4.2 sv (stream\_id valid)

<span id="page-52-1"></span>**[CP\_SWS\_IEEE1722Tp\_00082]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format and the avtp\_timestamp valid value is available via meta data and qualified as valid, then the IEEE1722Tp module shall set the tv (avtp\_timestamp valid) field to the given value (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header"). Otherwise set this header field to zero.c*[\(FO\\_RS\\_-](#page-16-1)*

<span id="page-52-2"></span>**[CP\_SWS\_IEEE1722Tp\_00083]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set the sequence\_num (sequence number) field to the current value with respect to (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") and

<span id="page-52-3"></span>**[CP\_SWS\_IEEE1722Tp\_00084]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set the tu (timestamp uncertain) field (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVT-PDU common stream header") to the determined value as specified with

<span id="page-52-4"></span>**[CP\_SWS\_IEEE1722Tp\_00085]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall construct a stream id with respect to [\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-49-3) and set the stream\_id (stream id) field of the AVTPDU-header (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to the constructed stream id.c*[\(FO\\_RS\\_-](#page-16-1)*

<span id="page-52-5"></span>**[CP\_SWS\_IEEE1722Tp\_00086]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format and the avtp timestamp value is available via meta data and qualified as valid, then the IEEE1722Tp module shall set the avtp\_timestamp (avtp timestamp) field of the AVTPDU-header (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to available avtp timestamp value. Otherwise the IEEE1722Tp module shall calculate avtp timestamp according the following equation and set the avtp\_timestamp (avtp timestamp) field of the AVTPDU-

Tpresentation\_time = Tcurrent\_synchronized\_globaltime + T [IEEE1722TpStreamMaxTransitTime](#page-139-1) (7.1)

53 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-49-2)c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

[\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-50-1).c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

headerfield to the calcuated presentation time:

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

field")c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*[IEEE1722\\_00002\)](#page-16-1)*

*[IEEE1722\\_00002\)](#page-16-1)*

Module

<span id="page-53-2"></span>**[CP\_SWS\_IEEE1722Tp\_00087]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set stream\_data\_length (stream data length) field of the AVTP-payload (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to length in bytes given with [PduIn-](#page-120-7)

The AVTPDU-alternative-header fields are AVTP stream data subtype specific and described in the according subchapters for [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-150-1) and [IEEE1722TpStreamACF](#page-172-1) with

This chapter describe how to create values which are specific for AVTP stream data subtype "61883\_IIDC" (IEC 61883/IIDC format) according to [\[1,](#page-13-3) IEEE1722] chapter "5.

<span id="page-53-3"></span>**[CP\_SWS\_IEEE1722Tp\_00088]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-163-0) and [IEEE1722TpStreamIidcTag](#page-165-0) is set to 0, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.2 IEC 61883/I-IDC stream data encapsulation" in addition to the AVTPDU-common-header fields and

• Set tag field to configured value of [IEEE1722TpStreamIidcTag](#page-165-0).

• Set sy field to configured value of [IEEE1722TpStreamIidcSy](#page-164-0).

• Set channel field to configured value of [IEEE1722TpStreamIidcChannel](#page-163-1).

• Set tcode (type code) field to configured value of

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-53-3): Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details on AVTPDU-common-header fields and to [subsubsection](#page-51-0) [7.5.10.3](#page-51-0) for details on

54 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[foPtr](#page-120-7) of the processed transmission request.c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

[IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2).

<span id="page-53-0"></span>**7.5.10.4 AVTPDU-alternative-header fields**

<span id="page-53-1"></span>**7.5.10.5 61883\_IIDC-header fields**

AVTPDU-common-stream-header fields:

• Set gateway\_info field to zero.

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• Set gv (gateway\_info valid) field to zero.

[IEEE1722TpStreamIidcTCode](#page-165-1).

AVTPDU-common-stream-header fields.

IEC 61883/IIDC Format".

Module

<span id="page-54-0"></span>**[CP\_SWS\_IEEE1722Tp\_00089]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-163-0) and [IEEE1722TpStreamIidcTag](#page-165-0) is set to 1, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.4.3 IEC 61883 CIP

• Set DBS (data block size) field to configured value of

• Set FN (fraction number) field to configured value of

• Set QPC (quadlet padding count) field to value provided via meta data. If value

• Set SPH (source packet header) field to configured value of

• Set DBC (data block count) field to value provided via meta data. If value is not

• Set FMT (stream format) field to configured value of

<span id="page-54-1"></span>**[CP\_SWS\_IEEE1722Tp\_00090]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-163-0), [IEEE1722TpStreamIidcTag](#page-165-0) is set to 1 and [IEEE1722TpStreamIidcSourcePacketHeader](#page-164-1) is set to 0, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.4.4 IEC 61883 (SPH = 0) encapsulation"

• Set tv (avtp\_timestamp valid) field to value provided via meta data. If value is not

• Set FDF (format dependent field) field to value provided via meta data. If value is

• Set cip\_no\_sph\_payload field to data given with [PduInfoPtr](#page-120-7) (SduDataPtr).

55 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set avtp\_timestamp field according to [\[CP\\_SWS\\_IEEE1722Tp\\_00086\]](#page-52-5).

header encapsulation" in addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-53-3):

• Set qi\_1 (quadlet indicator) field to 002.

• Set SID (source identifier) field to 6310.

[IEEE1722TpStreamIidcDataBlockSize](#page-163-2).

[IEEE1722TpStreamIidcFractionNumber](#page-163-3).

[IEEE1722TpStreamIidcSourcePacketHeader](#page-164-1).

is not available or invalid, set the value to 0.

[IEEE1722TpStreamIidcStreamFormat](#page-164-2).

Note: AUTOSAR do not support AVTP gateway function

available or invalid, set the value to 0.

• Set qi\_2 (quadlet indicator) field to 10<sup>2</sup>

in addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-54-0):

available or invalid, set the value to 0.

not available or invalid, set the value to 0.

• Set SYT (synchronization timing) field to FFFF<sup>16</sup>

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Module

<span id="page-55-1"></span>**[CP\_SWS\_IEEE1722Tp\_00091]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-163-0), [IEEE1722TpStreamIidcTag](#page-165-0) is set to 1 and [IEEE1722TpStreamIidcSourcePacketHeader](#page-164-1) is set to 1, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.4.4 IEC 61883 (SPH = 1) encapsulation"

• Set FDF (format dependent field) field to value provided via meta data. If value is

• Set cip\_with\_sph\_payload field to data given with [PduInfoPtr](#page-120-7) (SduDataPtr).

Note: The avtp\_source\_packet\_header\_timestamp field is included in the cip\_with\_sph\_payload. The cip\_with\_sph\_payload could include multiple source pack-

This chapter describe how to create values which are specific for AVTP stream data subtype "AAF" (AVTP Audio Format) according to [\[1,](#page-13-3) IEEE1722] chapter "7. AVTP

<span id="page-55-2"></span>**[CP\_SWS\_IEEE1722Tp\_00092]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamAAF](#page-156-0), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "7.2 AAF common stream data encapsulation" in addition to the

AVTPDU-common-header fields and AVTPDU-common-stream-header fields:

• Set sp (sparse timestamp) field to value of

• Set evt field to configured value of [IEEE1722TpStreamAafEventDefault](#page-159-1).

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-55-2): Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details on AVTPDU-common-header fields and to [subsubsection](#page-51-0) [7.5.10.3](#page-51-0) for details on

<span id="page-55-3"></span>**[CP\_SWS\_IEEE1722Tp\_00093]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP

56 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set format field to value of [IEEE1722TpStreamAafFormat](#page-159-0).

[IEEE1722TpStreamAafSparseTimestamp](#page-161-0).

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-55-0"></span>**7.5.10.6 AAF-header fields**

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

AVTPDU-common-stream-header fields.

ets.

Audio Format".

in addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-54-0):

• Set tv (avtp\_timestamp valid) field to value 0.

not available or invalid, set the value to 0.

Module

stream data subtype [IEEE1722TpStreamAAF](#page-156-0) and [IEEE1722TpStreamAafFormat](#page-159-0) is set to value that indicates AAF AVTP format PCM, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "7.3 AAF PCM stream data encapsulation" additional to

• Set nsr (nominal sample rate) field to value of

• Set channels\_per\_frame field to value of

• Set bit\_depth field to configured value of

• Set pcm\_data\_payload field to data given with [PduInfoPtr](#page-120-7) (SduDataPtr).

<span id="page-56-1"></span>**[CP\_SWS\_IEEE1722Tp\_00094]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamAAF](#page-156-0) and [IEEE1722TpStreamAafFormat](#page-159-0) is set to value that indicates AAF AVTP format AES3, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "7.3 AAF PCM stream data encapsulation" additional to

• Set nfr (nominal frame rate) field to value of

• Set aes3\_data\_type\_h field to configured value of

• Set aes3\_dt\_ref field to configured value of

• Set aes3\_data\_type\_l field to configured value of

This chapter describe how to create values which are specific for AVTP stream data subtype "ACF" (AVTP Control Format) according to [\[1,](#page-13-3) IEEE1722] chapter "9. AVTP

57 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set streams\_per\_frame field to value of [IEEE1722TpStreamAafAes3StreamsPerFrame](#page-158-0).

[IEEE1722TpStreamAafPcmNominalSampleRate](#page-160-0).

[IEEE1722TpStreamAafPcmChannelsPerFrame](#page-160-1).

[IEEE1722TpStreamAafAes3NominalFrameRate](#page-157-0).

[IEEE1722TpStreamAafAes3DataTypeH](#page-156-1).

[IEEE1722TpStreamAafAes3DataTypeRef](#page-157-1).

[IEEE1722TpStreamAafAes3DataTypeL](#page-156-2).

[IEEE1722TpStreamAafPcmBitDepth](#page-159-2).

[\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-55-2):

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

[\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-55-2):

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-56-0"></span>**7.5.10.7 ACF-header fields**

Control Format".

Module

Note: AUTOSAR do not support stream reservation protocol (SRP), but due to [\[1,](#page-13-3) IEEE1722] chapter "4.4.4.2 sv (stream\_id valid) field" the sv field is always set to 1

<span id="page-57-1"></span>**[CP\_SWS\_IEEE1722Tp\_00095]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to NON\_TIME\_SYNCHRONOUS, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.2 Non-Time-Synchronous

• Set sv (stream\_id valid) field to 01<sup>16</sup> (see [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-52-0)).

• Set ntscf\_data\_length field to the accumlated length of all ACF-messages trans-

• Set acf\_payload\_data field to the data of the concatenated ACF-messages which

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00095\]](#page-57-1): Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details

<span id="page-57-2"></span>**[CP\_SWS\_IEEE1722Tp\_00096]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.3 Time-Synchronous Control Format header" in addition to the AVTPDU-common-header fields and AVTPDU-common-

• Set stream\_data\_length to the accumlated length of all ACF-messages transmit-

• Set acf\_payload\_data field to the data of the concatenated ACF-messages which

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00096\]](#page-57-2): Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details on AVTPDU-common-header fields and to [subsubsection](#page-51-0) [7.5.10.3](#page-51-0) for details on

An ACF-message is transported as ACF-message-payload of a NTSCF (non time synchronous control format) or TSCF (time synchronous control format). The ACF-

58 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Control Format header" in addition to the AVTPDU-common-header fields:

belong to the transmission request for this [IEEE1722TpStream](#page-138-0).

mitted as AVTPDU-payload of this [IEEE1722TpStream](#page-138-0).

ted as AVTPDU-payload of this [IEEE1722TpStream](#page-138-0).

belong to the transmission request for this [IEEE1722TpStream](#page-138-0).

(see [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-52-0))

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

stream-header fields:

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

AVTPDU-common-stream-header fields.

<span id="page-57-0"></span>**7.5.10.8 ACF-message creation**

on AVTPDU-common-header fields.

Module

messsage-payload can carry one or more arbitrary ACF-messages. This chapter describe how to create values which are common for ACF-messages according to [\[1,](#page-13-3)

<span id="page-58-0"></span>**[CP\_SWS\_IEEE1722Tp\_00097]**{DRAFT} dIf the internal transmission request processing performs an ACF-message creation for an [IEEE1722TpStream](#page-138-0), then the acf message field shall be set according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.1.2 acf\_msg\_type

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamACF](#page-172-1) configured with [IEEE1722TpStreamAcfPayload](#page-174-1) set to [IEEE1722TpStreamAcfCan](#page-177-0) and [IEEE1722TpStreamAcfCanMessageType](#page-177-2) is set to [CAN](#page-177-3), then the

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamACF](#page-172-1) configured with [IEEE1722TpStreamAcfPayload](#page-174-1) set to [IEEE1722TpStreamAcfCan](#page-177-0) and [IEEE1722TpStreamAcfCanMessageType](#page-177-2) is set to [CAN\\_BRIEF](#page-177-4), then the

• If the processed [IEEE1722TpStream](#page-138-0) has [IEEE1722TpStreamACF](#page-172-1) configured with [IEEE1722TpStreamAcfPayload](#page-174-1) set to [IEEE1722TpStreamAcfLin](#page-186-1),

then the acf\_msg\_type field shall be set to ACF-message type value 03<sup>16</sup>

<span id="page-58-1"></span>**[CP\_SWS\_IEEE1722Tp\_00098]**{DRAFT} dIf the internal transmission request processing performs an ACF-message creation for an [IEEE1722TpStreamACF](#page-172-1) configured with [IEEE1722TpStreamAcfPayload](#page-174-1), then the acf\_msg\_length field shall be set to the accumlated length of specific ACF-message-header (e.g. ACF\_CAN (including acf\_msg\_subtype and acf\_msg\_length) and length of the corresponding ACFmessage-payload given with PduInfoPtr.SduLength of the processed transmission request (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.1.3 acf\_msg\_length field")c*[\(FO\\_RS\\_-](#page-16-1)*

<span id="page-58-2"></span>**[CP\_SWS\_IEEE1722Tp\_00099]**{DRAFT} dIf the internal transmission request processing performs an ACF-message creation for an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamAcfCan](#page-177-0) set to [CAN](#page-177-3) or [CAN\\_BRIEF](#page-177-4), then the acf\_msg\_payload field shall contain the payload data given with [PduInfoPtr](#page-120-7) (SduDataPtr) of the processed transmission request (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.1.4 acf\_msg\_payload")c

This chapter describe how to create values which are specific for ACF\_CAN (encapsulation of CAN/CAN-FD frames) according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/CAN

<span id="page-58-3"></span>**[CP\_SWS\_IEEE1722Tp\_00100]**{DRAFT} dIf the internal transmission request processing performs an ACF\_CAN message creation for an [IEEE1722TpStream](#page-138-0) with

59 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

acf\_msg\_type field shall be set to ACF-message type value 01<sup>16</sup>

acf\_msg\_type field field shall be set to ACF-message type value 02<sup>16</sup>

IEEE1722] chapter "9.4 ACF messages"

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*[IEEE1722\\_00002\)](#page-16-1)*

FD message".

*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

**7.5.10.8.1 ACF\_CAN message fields**

field":

Module

[IEEE1722TpStreamAcfCanMessageType](#page-177-2) set to [CAN](#page-177-3), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/CAN FD message" in addition to

• Set pad (padding length) field to value of accumlated length of padding bytes at

• Set mtv (message\_timestamp\_valid) field to 1 if message time stamp (see below

• Set rtr (remote\_transmission\_request) field to the value provided via meta data.

• Set eff (extended\_frame\_format) field to 0 if CAN frame has an 11-bit CAN iden-

• Set fdf (CAN Flexible Data-rate [FD] Format) to value provided via meta data. (Note: 0 == frame is an CAN frame with at most 8 byte payload, 1 == CAN-FD

• Set can\_bus\_id field to configured value of [IEEE1722TpStreamAcfBusId](#page-177-1) of the [IEEE1722TpStreamAcfCan](#page-177-0) associated with the processed

• Set message\_timestamp field with the value of the current synchronized global

• Set can\_identifier field to the CAN identifier (either re-constructed via meta data or configured as [IEEE1722TpStreamAcfCanId](#page-179-0) of the [IEEE1722TpStreamAcfCan](#page-177-0) associated with the processed

• Set can\_msg\_payload field to data given with [PduInfoPtr](#page-120-7) (SduDataPtr).

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-58-3): Refer to [section](#page-29-0) [7.4](#page-29-0) for details on global

This chapter describe how to create values which are specific for ACF\_CAN\_BRIEF (encapsulation of CAN/CAN-FD frames) according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.4 Ab-

<span id="page-59-0"></span>**[CP\_SWS\_IEEE1722Tp\_00101]**{DRAFT} dIf the internal transmission request processing performs an ACF\_CAN\_BRIEF message creation for an [IEEE1722TpStream](#page-138-0)

60 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-58-1) and [\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-58-2):

the and of the payload to align the payload to 32 bit boundary.

• Set brs (bit\_rate\_switch) field to value provided via meta data.

• Set esi (error\_state\_indicator) field to value provided via meta data.

[IEEE1722TpStream](#page-138-0), if available. Otherwise set the value to 0.

"message\_timestamp") is valid, otherwise to 0.

tifier, otherwise to 1 for 29-bit CAN identifier.

frame with at most 64 byte payload).

time.

[IEEE1722TpStream](#page-138-0)).

breviated CAN/CAN FD message".

**7.5.10.8.2 ACF\_CAN\_BRIEF message fields**

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

time related handling.

Module

with IEEE1722TpStreamAcfCanMessageType set to [CAN\\_BRIEF](#page-177-4), then the IEEE1722Tp module shall set the values for the specific header fields as described in [\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-58-3), but skip the message\_timestamp fieldc*[\(FO\\_RS\\_-](#page-16-1)*

This chapter describe how to create values which are specific for ACF\_LIN (encapsu-

<span id="page-60-0"></span>**[CP\_SWS\_IEEE1722Tp\_00102]**{DRAFT} dIf the internal transmission request processing performs an ACF\_LIN message creation for an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamAcfPayload](#page-174-1) set to [IEEE1722TpStreamAcfLin](#page-186-1), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.5 LIN <sup>R</sup> message" in addition to

• Set pad (padding length) field to value of accumlated length of padding bytes at

• Set mtv (message\_timestamp\_valid) field to 1 if message time stamp (see below

• Set lin\_bus\_id field to configured value of [IEEE1722TpStreamAcfBusId](#page-187-0) of the [IEEE1722TpStreamAcfCan](#page-177-0) associated with the processed

• Set lin\_identifier field to the LIN identifier (either re-constructed via meta data or configured as [IEEE1722TpStreamAcfLinId](#page-187-1) of the [IEEE1722TpStreamAcfCan](#page-177-0) associated with the processed

• Set message\_timestamp field with the value of the current synchronized global

• Set lin\_msg\_payload field to data given with [PduInfoPtr](#page-120-7) (SduDataPtr).

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00102\]](#page-60-0): Refer to [section](#page-29-0) [7.4](#page-29-0) for details on global

61 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

lation of LIN frames) according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.5 LIN <sup>R</sup> message".

[\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-58-1) and [\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-58-2):

the and of the payload to align the payload to 32 bit boundary.

[IEEE1722TpStream](#page-138-0), if available. Otherwise set the value to 0.

"message\_timestamp") is valid, otherwise to 0.

Note: ACF\_CAN\_BRIEF has no timestamp field defined

**7.5.10.8.3 ACF\_LIN message fields**

[IEEE1722TpStream](#page-138-0)).

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

time related handling.

time.

*[IEEE1722\\_00002\)](#page-16-1)*

Module

This chapter describe how to create values which are specific for AVTP stream data subtype "CRF" (Clock Reference Format) according to [\[1,](#page-13-3) IEEE1722] chapter "10.

<span id="page-61-1"></span>**[CP\_SWS\_IEEE1722Tp\_00103]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-150-1), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "10.4 Clock Reference Format Data encapsulation" in addition to

• Set sv (stream\_id valid) field to value provided via meta data and qualified as

• Set mr (media clock reset) field to value provided via meta data and qualified as

• Set fs (frame sync) field to value provided via meta data and qualified as valid.

• Set tu (timestamp uncertain) field to value determined as specified with

• Set sequence\_num field to value determined as specified with

• Set stream\_id field to value determined as specified with

[\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-50-1). Otherwise set this field to 1.

• Set pull field to configured value of [IEEE1722TpStreamCrfPull](#page-151-0).

[PduInfoPtr](#page-120-7) (SduLength) of the processed transmission request.

• Set crf\_data field to data given with [PduInfoPtr](#page-120-7) (SduDataPtr).

• Set base\_frequency field to configured value of

• Set timestamp\_interval field to configured value of

• Set crf\_data\_length field to length in bytes of the AVTP-payload given with

• The remaining fields specified in [\[1,](#page-13-3) IEEE1722] chapter "10.4.13 crf\_data field" reside in the crf\_data field, which is provided within the CRF-payload by a upper layer module (e.g. CDD). The following fields are out of scope for the

62 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set type field to value of [IEEE1722TpStreamCrfType](#page-152-0).

<span id="page-61-0"></span>**7.5.10.9 CRF-header fields**

Clock Reference Format".

the AVTPDU-common-header fields:

valid. Otherwise set this field to 0.

valid. Otherwise set this field to 0.

[\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-49-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-49-3)

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00103\]](#page-61-1):

[IEEE1722TpStreamCrfBaseFrequency](#page-151-1).

[IEEE1722TpStreamCrfTimestampInterval](#page-152-1).

Otherwise set this field to 0.

Module

IEEE1722Tp module: User-specified type, Audio sample type, Video frame sync

• Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details on AVTPDU-common-header fields.

This chapter describe how to create values which are specific for AVTP stream data subtype "RVF" (Raw Video Format) according to [\[1,](#page-13-3) IEEE1722] chapter "10. Clock

<span id="page-62-1"></span>**[CP\_SWS\_IEEE1722Tp\_00104]**{DRAFT} dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamRVF](#page-166-1), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "12.2 Raw Video Stream data encapsulation" in addition to the

• Set active\_pixels field configured value of provided via meta data. If value is not

• Set total\_lines field to configured value of

• Set ap (active pixels) field to configured value of

• Set f (field) field to configured value provided via meta data. If value is not avail-

• Set ef (end frame) field to configured value provided via meta data. If value is not

• Set pd (pull-down) field to configured value provided via meta data. If value is not

• Set evt field to configured value of [IEEE1722TpStreamRvfEventDefault](#page-168-0)

• Set i (interlaced) field to configured value of

• Set pixel\_depth field to configured value of

• Set pixel\_format field to configured value of

• Set colorspace field to configured value of

63 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set frame\_rate field to configured value of [IEEE1722TpStreamRvfFrameRate](#page-168-1).

AVTPDU-common-header fields and AVTPDU-common-stream-header fields:

type, Video line sync type, Machine cycle type

available or invalid, set this field to 0.

able or invalid, set this field to 0.

available or invalid, set this field to 0.

available or invalid, set this field to 0.

[IEEE1722TpStreamRvfInterlaced](#page-169-0).

[IEEE1722TpStreamRvfPixelDepth](#page-169-1).

[IEEE1722TpStreamRvfPixelFormat](#page-170-0).

[IEEE1722TpStreamRvfColorSpace](#page-167-0).

[IEEE1722TpStreamRvfTotalLines](#page-171-0).

[IEEE1722TpStreamRvfActivePixels](#page-166-2).

<span id="page-62-0"></span>**7.5.10.10 RVF-header fields**

Reference Format".

Module

• Set num\_lines field to configured value of provided via meta data. If value is not

• Set i\_seq\_num field to configured value of provided via meta data. If value is not

• Set line\_number field to configured value of provided via meta data. If value is

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00104\]](#page-62-1): Refer to [subsubsection](#page-50-0) [7.5.10.2](#page-50-0) for details on AVTPDU-common-header fields and to [subsubsection](#page-51-0) [7.5.10.3](#page-51-0) for details on

Inspection of the AVTPDU-header include consistency of the received AVTPDU-header fields compared to the corresponding configuration. This used if an IEEE1722Tp module receives an IEEE1722 stream. The inspection of AVTPDU-header consider the AVTPDU-header format specified by [\[1,](#page-13-3) IEEE1722]. [\[1,](#page-13-3) IEEE1722] specify 4 different formats of the AVTPDU-header format: AVTPDU-common-header, AVTPDUcommon-stream-header, AVTPDU-common-control-header and AVTPDU-alternativeheader. Please note, AVTPDU-common-control-header fields are not considered, since the supported [IEEE1722TpStream](#page-138-0)s in AUTOSAR do not use the AVTPDU-

<span id="page-63-1"></span>**[CP\_SWS\_IEEE1722Tp\_00105]**{DRAFT} dIf the internal reception indication processing performs an AVTPDU-header inspection, then the IEEE1722Tp module shall inspect the AVTPDU-common-header fields according the format specified by [\[1,](#page-13-3)

• if value of subtype field of the inspected AVTPDU-header match to one of the supported IEEE1722 stream sub types (61883\_IIDC, AAF, CRF, TSCF, RVF, NTSCF), then the IEEE1722Tp module shall proceed with the AVTPDU-header inspection. Otherwise the IEEE1722Tp module shall abort the AVTPDU-header inspection, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-130-0) set to TRUE), report development error

• if version field of the inspected AVTPDU-header match to the corresponding [IEEE1722TpStreamVersion](#page-139-0), then the IEEE1722Tp module shall proceed with the AVTPDU-header inspection. Otherwise the IEEE1722Tp module shall abort the AVTPDU-header inspection, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-130-0) set to TRUE), report development error

64 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_NOT\\_SUPPORTED\\_SUBTYPE](#page-73-8)

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_VERSION\\_MISMATCH](#page-73-9)

IEEE1722] and consider the following consistency checks:

available or invalid, set this field to 0.

available or invalid, set this field to 0.

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

AVTPDU-common-stream-header fields.

<span id="page-63-0"></span>**7.5.11 AVTPDU-header inspection**

common-control-header format.

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

not available or invalid, set this field to 0.

Module

<span id="page-64-1"></span>**[CP\_SWS\_IEEE1722Tp\_00106]**{DRAFT} dIf the internal reception indication processing performs an AVTPDU-header inspection, then the IEEE1722Tp module shall inspect the AVTPDU-common-stream-header fields according the format specified by

• if avtp\_timestamp field of the inspected AVTPDU-header represents a time value that is greater than the time value of the current synchronized global time, then AVTPDU-header inspection shall proceed. Otherwise the IEEE1722Tp module shall abort the AVTPDU-header inspection, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-130-0) set to TRUE), report development error

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_PRESENTATIONTIME\\_OUTDATED](#page-73-10)

<span id="page-64-2"></span>**[CP\_SWS\_IEEE1722Tp\_00107]**{DRAFT} dIf the internal reception indication processing performs an AVTPDU-header inspection, then the IEEE1722Tp module shall inspect for each configured [IEEE1722TpStream](#page-138-0) with either the following AVTPDU-

• [IEEE1722TpStream](#page-138-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-150-1)

the header fields according the format specified by [\[1,](#page-13-3) IEEE1722] and consider the

• [IEEE1722TpStream](#page-138-0) AVTP stream data subtype [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2)

• if sequence\_num (sequence number) increase continuously and warp around at reaching maximum value, then the AVTPDU-header inspection shall proceed. Otherwise the IEEE1722Tp module shall report an runtime error with [IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_DISCONTINUOUS\\_SEQUENCE\\_NUMBER](#page-74-14)

• if stream id field of the inspected AVTPDU-header match to the corresponding composite of [IEEE1722TpStreamIdMacAddress](#page-138-1) and [IEEE1722TpStreamIdUniquePart](#page-138-2), then AVTPDU-header inspection shall proceed. Otherwise the IEEE1722Tp module shall abort the AVTPDUheader inspection, and, if development error detection is enabled [\(](#page-130-0) [IEEE1722TpDevErrorDetect](#page-130-0) set to TRUE), report development error

The IEEE1722Tp module uses meta data as specified in [\[5,](#page-13-7) CP-SWS-BSWGeneral].

<span id="page-64-3"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00006]**{DRAFT} dAll PDUs which belong to the same [IEEE1722TpStream](#page-138-0) (either ref-

65 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• [IEEE1722TpStream](#page-138-0) with AVTP common-stream-header format

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_ID\\_MISMATCH](#page-73-11)

[\[1,](#page-13-3) IEEE1722] and consider the following consistency checks:

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

following consistency checks:

c*[\(FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-64-0"></span>**7.6 Meta data handling**

stream properties:

Module

erenced via [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) or

DataTypes configured.c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

<span id="page-65-0"></span>**7.6.1 Meta data item types**

<span id="page-65-1"></span>**7.6.1.1 IEEE1722 common stream header**

as pointer to an [IEEE1722Tp\\_CommonStreamHeaderType](#page-77-8):

[IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to

figured.c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

<span id="page-65-2"></span>**7.6.1.2 IEEE1722 IEC68133/IIDC specific stream header**

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

by the receiving IEEE1722 data stream consumer.

• [IEEE1722TpStreamAAF](#page-156-0) or

• [IEEE1722TpStreamIIDC](#page-163-0) or

• [IEEE1722TpStreamRVF](#page-166-1) or

[TIME\\_SYNCHRONOUS](#page-174-0)

sumed by IEEE1722Tp.

[IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0)) shall have the same set of Meta-

This sub chapters describe the expected meta data types, which are produces or con-

The following MetaDataItemType is used for transmission and reception of IEEE1722 streams which use the IEEE1722 common stream header. This Meta-DataItemType represents runtime values for common stream header fields, provided

The MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal transmission request processing. The MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed

<span id="page-65-3"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00007]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) or [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0) that belongs to an

• [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to

shall have MetaDataItemType IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR con-

The following list reflect the used MetaDataItemTypes for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamIIDC](#page-163-0).

66 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR represents a pointer to an

• IEEE1722TP\_TX\_IEC68133\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-82-5)

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR represents a pointer to an

• IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR represents a pointer to an

A specific MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal trans-

<span id="page-66-0"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00008]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamIIDC](#page-163-0) shall have one of the following MetaDataItemTypes

The following list reflect the used MetaDataItemTypes for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamIIDC](#page-163-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR represents a pointer to an

• IEEE1722TP\_RX\_IEC68133\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-83-3)

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR represents a pointer to an

• IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR represents a pointer to an

67 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

cording IEEE1722Tp specified type:

[TxIec68133Type](#page-82-5)

mission request processing.

configured:

IEEE1722Tp\_TxIec68133IccType

[IEEE1722Tp\\_TxIec68133CipNoSphType](#page-87-4)

[IEEE1722Tp\\_TxIec68133CipWithSphType](#page-93-5)

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

IEEE1722Tp\_RxIec68133IccType

[IEEE1722Tp\\_RxIec68133CipNoSphType](#page-89-2)

[IEEE1722Tp\\_RxIec68133CipWithSphType](#page-95-3)

cording IEEE1722Tp specified type:

[RxIec68133Type](#page-83-3)

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR

• IEEE1722TP\_TX\_IEC68133\_PTR

Module

A specific MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving

<span id="page-67-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00009]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamIIDC](#page-163-0) shall have one of the following MetaDataItemTypes

The following list reflect the used MetaDataItemTypes for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamAAF](#page-156-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_TX\_AAF\_PCM\_PTR represents a pointer to an [IEEE1722Tp\\_Tx-](#page-99-5)

• IEEE1722TP\_TX\_AAF\_AES3\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-102-4)

A specific MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal trans-

<span id="page-67-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00010]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamAAF](#page-156-0) shall have one of the following MetaDataItemTypes

• IEEE1722TP\_TX\_AAF\_PCM\_PTR represents a pointer to an [IEEE1722Tp\\_Tx-](#page-99-5)

• IEEE1722TP\_TX\_AAF\_AES3\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-102-4)

68 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 data stream consumer.

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

<span id="page-67-0"></span>**7.6.1.3 IEEE1722 AAF specific stream header**

cording IEEE1722Tp specified type:

[AafPcmType](#page-99-5)

[TxAafAes3Type](#page-102-4)

mission request processing.

[AafPcmType](#page-99-5)

[TxAafAes3Type](#page-102-4)

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

configured:

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR

• IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR

• IEEE1722TP\_RX\_IEC68133\_PTR

configured:

Module

The following list reflect the used MetaDataItemTypes for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamAAF](#page-156-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_RX\_AAF\_PCM\_PTR represents a pointer to an [IEEE1722Tp\\_Rx-](#page-100-4)

• IEEE1722TP\_RX\_AAF\_AES3\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-103-3)

A specific MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving

<span id="page-68-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00011]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamAAF](#page-156-0) shall have one of the following MetaDataItemTypes

The following MetaDataItemType is used for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamRVF](#page-166-1). This MetaDataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_TX\_RVF\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-105-4)

This MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal transmission

<span id="page-68-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00012]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamRVF](#page-166-1) shall have the MetaDataItemType IEEE1722TP\_-

The following MetaDataItemType is used for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamRVF](#page-166-1). This Meta-

69 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

TX\_RVF\_PTR configured.c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

cording IEEE1722Tp speficied type:

[AafPcmType](#page-100-4)

configured:

[RxAafAes3Type](#page-103-3)

IEEE1722 data stream consumer.

• IEEE1722TP\_RX\_AAF\_PCM\_PTR

• IEEE1722TP\_RX\_AAF\_AES3\_PTR

<span id="page-68-0"></span>**7.6.1.4 IEEE1722 RVF stream header**

IEEE1722Tp speficied type:

[TxRvfType](#page-105-4)

request processing.

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

Module

DataItemType represents runtime values provided as pointer to the according

This MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving IEEE1722

<span id="page-69-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00013]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamRVF](#page-166-1) shall have the MetaDataItemType IEEE1722TP\_-

The following MetaDataItemType is used for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamCRF](#page-150-1). This MetaDataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_TX\_CRF\_PTR represents a pointer to an [IEEE1722Tp\\_Tx-](#page-112-5)

This MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal transmission

<span id="page-69-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00014]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamCRF](#page-150-1) shall have the MetaDataItemType IEEE1722TP\_-

The following MetaDataItemType is used for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamCRF](#page-150-1). This Meta-DataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_RX\_CRF\_PTR represents a pointer to an [IEEE1722Tp\\_Rx-](#page-114-4)

This MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving IEEE1722

70 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

TX\_CRF\_PTR configured.c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

RX\_RVF\_PTR configured.c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

• IEEE1722TP\_RX\_RVF\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-108-2)

IEEE1722Tp speficied type:

[RxRvfType](#page-108-2)

data stream consumer.

<span id="page-69-0"></span>**7.6.1.5 IEEE1722 CRF stream header**

IEEE1722Tp speficied type:

IEEE1722Tp speficied type:

[CrfType](#page-114-4)

data stream consumer.

[CrfType](#page-112-5)

request processing.

Module

<span id="page-70-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00015]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamCRF](#page-150-1) shall have the MetaDataItemType IEEE1722TP\_-

For IEEE1722 streams with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamACF](#page-172-1) no additional MetaDataItemType specified. For handling of encapsulated <Bus>Frames as ACF-messages the following MetaDataItemType

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR: used to forward the presentation time of an received ACF-messsage transported via an ACF-stream of type

• MESSAGE\_TIMESTAMP\_64: used to forward the message timestamp from an

• MESSAGE\_TIMESTAMP\_VALID\_8: used to forward the validity of a message timestamp from an IEEE1722 application to the IEEE1722Tp module or vice

• CAN\_ID\_32: used to forward the CAN-ID from CanIf to the IEEE1722Tp module

• CAN\_ID\_PROPS\_8: used to forward CAN frame specific information from the

• LIN\_NAD\_8: used to forward the LIN id of a LIN frame from LinIf to the

<span id="page-70-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00016]**{DRAFT} dA PDU which refer to an [IEEE1722TpStreamAcfCan](#page-177-0) that is aggregated by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamTx](#page-142-1) shall have no other

<span id="page-70-3"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00017]**{DRAFT} dA PDU which refer to an [IEEE1722TpStreamAcfLin](#page-186-1) that is aggregated by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamTx](#page-142-1) shall have no other

71 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 application to the IEEE1722Tp module or vice versa.

RX\_CRF\_PTR configured.c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

<span id="page-70-0"></span>**7.6.1.6 IEEE1722 ACF stream (NTSCF/TSCF) header**

TSCF to an receiving IEEE1722 application

CanIf to the IEEE1722Tp module or vice versa

IEEE1722Tp module or vice versa

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

MetaDataItemType configured than:

MetaDataItemType configured than:

are used:

versa.

or vice versa

• CAN\_ID\_32

• LIN\_NAD\_8

• CAN\_ID\_PROPS\_8

Module

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

MetaDataItemType configured than:

• MESSAGE\_TIMESTAMP\_64

• CAN\_ID\_32

• CAN\_ID\_32

• LIN\_NAD\_8

• CAN\_ID\_PROPS\_8

• CAN\_ID\_PROPS\_8

• MESSAGE\_TIMESTAMP\_VALID\_8

MetaDataItemType configured than:

MetaDataItemType configured than:

• MESSAGE\_TIMESTAMP\_64

• MESSAGE\_TIMESTAMP\_VALID\_8

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

• MESSAGE\_TIMESTAMP\_VALID\_8

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• MESSAGE\_TIMESTAMP\_64

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

<span id="page-71-0"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00018]**{DRAFT} dA PDU which refer to an [IEEE1722TpStreamAcfCan](#page-177-0) that is aggregated by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0) and [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamRx](#page-144-0) shall have no other

<span id="page-71-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00019]**{DRAFT} dA PDU which refer to an [IEEE1722TpStreamAcfCan](#page-177-0) that is aggregated by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2) and [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamRx](#page-144-0) shall have no other

<span id="page-71-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00020]**{DRAFT} dA PDU which refer to an [IEEE1722TpStreamAcfLin](#page-186-1) that is aggregated by an [IEEE1722TpStreamACF](#page-172-1) with [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [TIME\\_SYNCHRONOUS](#page-174-0) and [IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamRx](#page-144-0) shall have no other

<span id="page-71-3"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00021]**{DRAFT} dA PDU which refer to an [IEEE1722TpStreamAcfLin](#page-186-1) that is aggregated by an [IEEE1722TpStreamACF](#page-172-1) [w](#page-142-0)ith [IEEE1722TpStreamAcfHeaderType](#page-173-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-174-2) and

72 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[IEEE1722TpStreamDirection](#page-142-0) set to [IEEE1722TpStreamRx](#page-144-0) shall have no other

The following MetaDataItemTypes are used for transmission of IEEE1722 streams

The MetaDataItemType are produced for transmission by the IEEE1722Tp module

<span id="page-72-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00022]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpLowerLayerTxPduPoolEntry](#page-134-2) that belongs to an

<span id="page-72-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00023]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpLowerLayerTxPduPoolEntry](#page-134-2) that belongs to an [IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to [IEEE1722TpStreamACF](#page-172-1) shall have ETHERNET\_MAC\_64 configuredc*[\(FO\\_RS\\_-](#page-21-0)*

The following MetaDataItemType is used for reception of IEEE1722 streams from

73 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• TIMETUPLE\_TYPE\_PTR represents a pointer to an TimeTupleType

• LISTELEM\_PTR represents a pointer to an ListElemStructType

and consumed by the EthIf within the internal transmission request processing.

[IEEE1722TpStream](#page-138-0) with [IEEE1722TpStreamSubtype](#page-148-1) set to

shall have the following MetaDataItemTypes configured:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

MetaDataItemType configured than:

• MESSAGE\_TIMESTAMP\_VALID\_8

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

<span id="page-72-0"></span>**7.6.1.7 IEEE1722 stream interaction with lower layer**

• MESSAGE\_TIMESTAMP\_64

• LIN\_NAD\_8

towards the lower layers.

• ETHERNET\_MAC\_64

• [IEEE1722TpStreamCRF](#page-150-1) or

• [IEEE1722TpStreamAAF](#page-156-0) or

• [IEEE1722TpStreamIIDC](#page-163-0) or

*[IEEE1722\\_00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

• [IEEE1722TpStreamRVF](#page-166-1)

• ETHERNET\_MAC\_64

• LISTELEM\_PTR

the lower layers.

Module

The MetaDataItemType is produced for reception by the EthIf and consumed by the

<span id="page-73-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00024]**{DRAFT} dA PDU which is referenced by an [IEEE1722TpLowerLayerRxPduPoolEntry](#page-135-0) that belongs to an [IEEE1722TpStream](#page-138-0) independent of [IEEE1722TpStreamSubtype](#page-148-1) shall have MetaDataItemType TIMETUPLE\_TYPE\_PTR configured.c*[\(FO\\_RS\\_IEEE1722\\_-](#page-21-0)*

Section "Error Handling" of the document [\[5\]](#page-13-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-73-3"></span>**[CP\_SWS\_IEEE1722Tp\_91020]**{DRAFT} **Definiton of development errors in mod-**

<span id="page-73-4"></span>IEEE1722TP\_E\_UNINIT 0x01

<span id="page-73-5"></span>IEEE1722TP\_E\_INIT\_FAILED 0x03

<span id="page-73-7"></span>IEEE1722TP\_E\_IEEE1722\_STREAM\_NOT\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_ID\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_ PRESENTATIONTIME\_OUTDATED

IEEE1722TP\_E\_LSDU\_WAITING\_AREA\_

<span id="page-73-8"></span>SUPPORTED\_SUBTYPE

<span id="page-73-9"></span>VERSION\_MISMATCH

<span id="page-73-11"></span>MISMATCH

<span id="page-73-6"></span>OVERRUN

74 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Type of error Related error code Error value*

The init API was called twice IEEE1722TP\_E\_REINIT 0x02

An API service was called with a NULL pointer IEEE1722TP\_E\_PARAM\_POINTER 0x04 An API service was called with a wrong ID IEEE1722TP\_E\_INVALID\_PDU\_SDU\_ID 0x05 An API service was called with a wrong stream ID IEEE1722TP\_E\_INVALID\_STREAM\_ID 0x06

Size of IEEE1722-based stream exceed MTU IEEE1722TP\_E\_IEEE1722\_STREAM\_EXCEED\_ MTU

IEEE1722Tp module

*[00015,](#page-21-0) [SRS\\_BSW\\_00334\)](#page-23-1)*

BSW modules.

**ule IEEE1722Tp** d

uninitialized

was received

stream version

stream id

configuration pointer

<span id="page-73-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-73-1"></span>**7.7.1 Development Errors**

An API was called while the module was

IEEE1722Tp\_Init was called with an invalid

An IEEE1722 stream with a not supported subtye

An IEEE1722 stream with a stream version was received, which do not match to the configured

An IEEE1722 stream with a stream id was received, which do not match to the configured

IEEE1722Tp module detect an outdated presentation received via an IEE1722 stream

c*[\(SRS\\_BSW\\_00385\)](#page-24-4)*

IEEE1722Tp could not add an L-SDU to the L-SDU waiting area due missing space

Module

AUTOSAR CP R23-11

<span id="page-73-13"></span><span id="page-73-12"></span>0x08

0x09

0x0A

0x0B

<span id="page-73-10"></span>0x0C

0x0D

<span id="page-74-5"></span>**[CP\_SWS\_IEEE1722Tp\_91021]**{DRAFT} **Definiton of runtime errors in module**

IEEE1722TP\_E\_PDU\_STATE\_TRANSITION\_

IEEE1722TP\_E\_CAN\_FILTER\_DROPPED\_TX\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_ DISCONTINUOUS\_SEQUENCE\_NUMBER

IEEE1722TP\_E\_TX\_QUEUE\_OVERRUN 0x43

*Type of error Related error code Error value* A message could not be stored in the queue IEEE1722TP\_E\_RX\_QUEUE\_OVERRUN 0x40 A message could not be transmitted IEEE1722TP\_E\_TRANSMIT\_FAILED 0x41

<span id="page-74-6"></span>FAILED

<span id="page-74-8"></span>FAILED

<span id="page-74-11"></span>FAILED

ACF-message with ACF\_CAN subtype dropped IEEE1722TP\_E\_DROPPED\_RX\_CAN\_FRAME 0x49 ACF-message with ACF\_LIN subtype dropped IEEE1722TP\_E\_DROPPED\_RX\_LIN\_FRAME 0x4A

<span id="page-74-9"></span>CAN\_FRAME

An internal transmission request processing failed IEEE1722TP\_E\_TX\_INTERNAL\_PROCESSING\_

An internal reception indication processing failed IEEE1722TP\_E\_RX\_INTERNAL\_PROCESSING\_

The IEEE1722Tp module does not define production errors.

The IEEE1722Tp module does not define extended production errors.

75 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-74-0"></span>**7.7.2 Runtime Errors**

A PDU is requested to be used while it is already in use or requested to be available while it is

CAN message dropped by CAN message filter at

IEEE1722Tp module detect a discontinuous procedure of the sequence number

A transmission request was rejected, due to

**IEEE1722Tp** d

already availalbe

transmission side

missing space in the queue

c*[\(SRS\\_BSW\\_00385\)](#page-24-4)*

<span id="page-74-1"></span>**7.7.3 Transient Faults**

There are no transient faults.

<span id="page-74-2"></span>**7.7.4 Production Errors**

<span id="page-74-4"></span>**7.8 Security Events**

There are no security events.

<span id="page-74-3"></span>**7.7.5 Extended Production Errors**

Module

AUTOSAR CP R23-11

<span id="page-74-10"></span>0x42

<span id="page-74-7"></span>0x46

0x47

<span id="page-74-12"></span>0x48

<span id="page-74-14"></span><span id="page-74-13"></span>0x4B

<span id="page-75-0"></span>**8 API specification**

00212].

<span id="page-75-1"></span>**8.1 API Parameter Checking**

unknown ID is provided by the call:

provided by the call.c*[\(SRS\\_BSW\\_00386\)](#page-24-2)*

c*[\(SRS\\_BSW\\_00386\)](#page-24-2)*

<span id="page-75-2"></span>**8.2 Imported types**

**IEEE1722Tp** d

ComStack\_Types

The IEEE1722Tp module reports the development error [IEEE1722TP\\_E\\_PARAM\\_-](#page-73-12) [POINTER](#page-73-12) when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_-

<span id="page-75-3"></span>**[CP\_SWS\_IEEE1722Tp\_00226]**{DRAFT} dIf development error detection is enabled by [IEEE1722TpDevErrorDetect](#page-130-0), the IEEE1722Tp module shall check the PduIdType parameters of its service functions against the configured parameter of [IEEE1722TpStreamTxPduId](#page-143-1), [IEEE1722TpStreamRxPduId](#page-145-1), [IEEE1722TpLowerLayerTxPduId](#page-135-1) and [IEEE1722TpLowerLayerRxPduId](#page-136-0), and report the development error IEEE1722Tp\_E\_INVALID\_PDU\_SDU\_ID when an

<span id="page-75-4"></span>**[CP\_SWS\_IEEE1722Tp\_00227]**{DRAFT} dIf development error detection is enabled by [IEEE1722TpDevErrorDetect](#page-130-0), the IEEE1722Tp module shall check the IEEE1722Tp\_StreamIndexType parameters of its service functions against the configured parameters [IEEE1722TpStreamIndex](#page-139-2), and shall report the development error [IEEE1722TP\\_E\\_INVALID\\_STREAM\\_ID](#page-73-13) when an unknown stream index value is

<span id="page-75-5"></span>**[CP\_SWS\_IEEE1722Tp\_91036] Definition of imported datatypes of module**

ComStackTypes.h TimeStampQualType (draft) 5

76 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• [TxPduId](#page-121-9) of callback function [IEEE1722Tp\\_TxConfirmation](#page-121-8)

• [RxPduId](#page-121-6) of callback function [IEEE1722Tp\\_RxIndication](#page-121-5)

• [RxPduId](#page-120-9) of function [IEEE1722Tp\\_ReleaseRxBuffer](#page-120-8)

In this chapter all types included from the following files are listed.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType

*Module Header File Imported Type*

• [TxPduId](#page-120-6) of function [IEEE1722Tp\\_Transmit](#page-120-5)

Module

4

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

StbM.h StbM\_VirtualLocalTimeType

<span id="page-76-2"></span>**[CP\_SWS\_IEEE1722Tp\_91001]**{DRAFT} **Definition of datatype IEEE1722Tp\_Con-**

*Description* This is the base type for the configuration of the IEEE1722Tp module. A pointer to an instance of

77 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

structure is defined in chapter 10 Configuration specification.

this structure will be used in the initialization of the IEEE1722Tp module. The content of this

Std\_Types.h Std\_VersionInfoType

ComStackTypes.h TimeStampType (draft) ComStackTypes.h TimeTupleType (draft)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

StbM

<span id="page-76-4"></span><span id="page-76-3"></span>c*()*

**figType** d

*Elements*

<span id="page-76-0"></span>**8.3 Type definitions**

*Kind* Structure

*Available via* IEEE1722Tp.h

<span id="page-76-1"></span>**8.3.1 IEEE1722Tp\_ConfigType**

*Name* IEEE1722Tp\_ConfigType (draft)

c*[\(SRS\\_BSW\\_00404,](#page-24-5) [SRS\\_BSW\\_00441\)](#page-24-6)*

<span id="page-76-5"></span>Implementation specific *Type* –

**Tags:** atp.Status=draft

*Comment* –

Module

module.

0x00 Indicates that a configured stream is

stream is enabled

stream is disabled

0x01 Indicates that a configured stream is

activated. Thus, communication via this

de-activated. Thus, communication via this

<span id="page-77-0"></span>**8.3.2 IEEE1722Tp\_StreamIndexType**

*Name* IEEE1722Tp\_StreamIndexType (draft)

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00013,](#page-20-4) [SRS\\_BSW\\_00441\)](#page-24-6)*

<span id="page-77-1"></span>**8.3.3 IEEE1722Tp\_StreamStateType**

*Name* IEEE1722Tp\_StreamStateType (draft)

<span id="page-77-7"></span>ACTIVATED

IEEE1722TP\_STREAM\_

<span id="page-77-6"></span>IEEE1722TP\_STREAM\_ DEACTIVATED

*Description* Indicates the state of IEEE1722-based stream **Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00005,](#page-19-0) [SRS\\_BSW\\_00441\)](#page-24-6)*

<span id="page-77-2"></span>**8.3.4 IEEE1722Tp\_CommonStreamHeaderType**

*Name* IEEE1722Tp\_CommonStreamHeaderType (draft)

*Type* uint8

**StreamIndexType** d

*Kind* Type *Derived from* uint16

*Available via* IEEE1722Tp.h

**StreamStateType** d

*Range*

*Kind* Enumeration

*Available via* IEEE1722Tp.h

**monStreamHeaderType** d

*Kind* Structure *Elements* mr

<span id="page-77-5"></span>**[CP\_SWS\_IEEE1722Tp\_91002]**{DRAFT} **Definition of datatype IEEE1722Tp\_**

*Range* 0...65535 – Zero-based integer number, which

<span id="page-77-4"></span>**[CP\_SWS\_IEEE1722Tp\_91003]**{DRAFT} **Definition of datatype IEEE1722Tp\_**

<span id="page-77-3"></span>**[CP\_SWS\_IEEE1722Tp\_91004]**{DRAFT} **Definition of datatype IEEE1722Tp\_Com-**

<span id="page-77-8"></span>5

78 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Description* This type is used to address configured streams in context of the IEEE1722Tp module

Module

AUTOSAR CP R23-11

<span id="page-77-9"></span>represents a unique stream index to address a configured stream in context of the IEEE1722Tp

4

header field.

header field.

header field.

stream id.

stream id.

provided). *Description* Represents the runtime values for IEEE1722 defined common stream header fields. Used for specific IEEE1722 streams (e.g. 61883\_iidc, AAF, RVF, TSCF)

<span id="page-78-0"></span>**[CP\_SWS\_IEEE1722Tp\_00108]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.mr** dThe value range for

<span id="page-78-1"></span>**[CP\_SWS\_IEEE1722Tp\_00109]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.tv** dThe value range for

79 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 stream.

tv

tu

mac\_address

unique\_id

avtp\_timestamp

*Type* uint8

*Type* uint8

*Type* uint64

*Type* uint32

*Type* uint64

avtp\_timestamp\_provided *Type* uint8

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_CommonStreamHeaderType.mr shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_CommonStreamHeaderType.tv shall be:

*Available via* IEEE1722Tp.h

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Comment* Represents the IEEE1722 defined mr (media clock restart) 1 bit

*Comment* Represents the IEEE1722 defined tv (avtp\_timestamp valid) 1 bit

*Comment* Represents the IEEE1722 defined tu (timestamp uncertain) 1 bit

*Comment* Represents the MAC address part (48 bit) of the IEEE1722 specified

*Comment* Represents the unique id part (16 bit) of the IEEE1722 specified

*Comment* Represents the IEEE1722 specified presentation time (32 bit) for an

*Comment* Indicate if the avtp\_timestamp was produced (0x00 not provided; 0x01

Module

• 0xFF : value not provided

• 0x00 ... 0x01 : valid

not used

not used

be:

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_CommonStreamHeaderType.tu shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_CommonStreamHeaderType.mac\_address shall be:

• 0xFF FF FF FF FF FF FF FF : value not provided

IEEE1722Tp\_CommonStreamHeaderType.unique\_id shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-79-0"></span>**[CP\_SWS\_IEEE1722Tp\_00110]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.tu** dThe value range for

<span id="page-79-1"></span>**[CP\_SWS\_IEEE1722Tp\_00111]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.mac\_address** dThe value range for

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF : valid

<span id="page-79-2"></span>**[CP\_SWS\_IEEE1722Tp\_00112]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.unique\_id** dThe value range for

<span id="page-79-3"></span>**[CP\_SWS\_IEEE1722Tp\_00113]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp** dThe value range

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 00 00 FF FF FF FF : valid

<span id="page-79-4"></span>**[CP\_SWS\_IEEE1722Tp\_00114]**{DRAFT} **Value range definition for IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp\_provided** dThe value range for IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp\_provided shall

80 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0x00 00 00 01 00 00 00 00 ... 0xFF FF FF FF FF FF FF FF :

for IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp shall be:

• 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FE :

Module

• 0x00 ... 0x01 : valid

**Iec68133IidcType** d

*Elements*

*Kind* Structure

*Available via* IEEE1722Tp.h

• 0x00 ... 0x0F : valid

**Iec68133IidcType** d

*Kind* Structure *Elements* tag

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-80-0"></span>**8.3.5 IEEE1722Tp\_TxIec68133IidcType**

*Name* IEEE1722Tp\_TxIec68133IidcType (draft)

sy

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

**Tags:** atp.Status=draft

IEEE1722Tp\_TxIec68133IidcType.sy shall be:

<span id="page-80-1"></span>**8.3.6 IEEE1722Tp\_RxIec68133IidcType**

*Name* IEEE1722Tp\_RxIec68133IidcType (draft)

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

<span id="page-80-3"></span>**[CP\_SWS\_IEEE1722Tp\_91005]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

*Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883\_iidc stream header fields.

<span id="page-80-2"></span>**[CP\_SWS\_IEEE1722Tp\_00115]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133IidcType.sy** dThe value range for

<span id="page-80-4"></span>**[CP\_SWS\_IEEE1722Tp\_91006]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

5

81 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined sy 4 bit header field.

Module

4

header field.

bit header field.

*Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883\_iidc stream header fields.

<span id="page-81-0"></span>**[CP\_SWS\_IEEE1722Tp\_00116]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133IidcType.tag** dThe value range for

<span id="page-81-1"></span>**[CP\_SWS\_IEEE1722Tp\_00117]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133IidcType.channel** dThe value range for

<span id="page-81-2"></span>**[CP\_SWS\_IEEE1722Tp\_00118]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133IidcType.tcode** dThe value range for

82 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

field.

channel

tcode

sy

*Available via* IEEE1722Tp.h

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Type* uint8

*Type* uint8

*Type* uint8

**Tags:** atp.Status=draft

IEEE1722Tp\_RxIec68133IidcType.tag shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133IidcType.tcode shall be:

IEEE1722Tp\_RxIec68133IidcType.channel shall be:

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined tag 2 bit header

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined channel 6 bit

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined tcode (type code) 4

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined sy 4 bit header field.

Module

<span id="page-82-1"></span>**[CP\_SWS\_IEEE1722Tp\_00119]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133IidcType.sy** dThe value range for

<span id="page-82-4"></span>**[CP\_SWS\_IEEE1722Tp\_91007]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

<span id="page-82-5"></span>header field.

bit header field.

<span id="page-82-2"></span>**[CP\_SWS\_IEEE1722Tp\_00120]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133Type.dbc** dThe value range for

<span id="page-82-3"></span>**[CP\_SWS\_IEEE1722Tp\_00121]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133Type.qpc** dThe value range for

83 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883 stream header fields.

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 QPC (quadlet padding count) 3

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

IEEE1722Tp\_RxIec68133IidcType.sy shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint16

*Type* uint8

*Type* uint8

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 ... 0x0F : valid

**Iec68133Type** d

*Elements*

*Kind* Structure

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-82-0"></span>**8.3.7 IEEE1722Tp\_TxIec68133Type**

*Name* IEEE1722Tp\_TxIec68133Type (draft)

dbc

qpc

sy

IEEE1722Tp\_TxIec68133Type.dbc shall be:

• 0x01 00 ... 0xFF FE : not used

IEEE1722Tp\_TxIec68133Type.qpc shall be:

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Available via* IEEE1722Tp.h

Module

• 0x00 ... 0x07 : valid

• 0x00 ... 0x0F : valid

**Iec68133Type** d

*Elements*

*Kind* Structure

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-83-0"></span>**8.3.8 IEEE1722Tp\_RxIec68133Type**

*Name* IEEE1722Tp\_RxIec68133Type (draft)

tag

channel

tcode

sy

qi\_1

sid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

IEEE1722Tp\_TxIec68133Type.sy shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

<span id="page-83-1"></span>**[CP\_SWS\_IEEE1722Tp\_00122]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133Type.sy** dThe value range for

<span id="page-83-2"></span>**[CP\_SWS\_IEEE1722Tp\_91008]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

<span id="page-83-3"></span>field.

header field.

header field.

bit header field. 5

84 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 defined tag 2 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 defined channel 6 bit header

*Comment* Represents the IEEE1722 IEC 61883 defined tcode (type code) 4 bit

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 qi\_1 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined SID (source identifier) 6

Module

4

header field.

header field.

header field.

header field.

bit header field. *Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883 stream header fields.

<span id="page-84-0"></span>**[CP\_SWS\_IEEE1722Tp\_00123]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.tag** dThe value range for

<span id="page-84-1"></span>**[CP\_SWS\_IEEE1722Tp\_00124]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.channel** dThe value range for

85 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

count) 3 bit header field.

header) 1 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 DBS (data block size) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 FN (fraction number) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined QPC (quadlet padding

*Comment* Represents the IEEE1722 IEC 61883 defined SPH (source packet

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 qi\_2 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined FMT (stream format) 6

dbs

fn

qpc

sph

dpc

qi\_2

fmt

IEEE1722Tp\_RxIec68133Type.tag shall be:

*Available via* IEEE1722Tp.h

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133Type.channel shall be:

Module

• 0xFF : value not provided

• 0x00 ... 0x0F : valid

• 0x00 ... 0x0F : valid

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

IEEE1722Tp\_RxIec68133Type.sy shall be:

IEEE1722Tp\_RxIec68133Type.qi\_1 shall be:

IEEE1722Tp\_RxIec68133Type.sid shall be:

IEEE1722Tp\_RxIec68133Type.dbs shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133Type.tcode shall be:

<span id="page-85-0"></span>**[CP\_SWS\_IEEE1722Tp\_00125]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.tcode** dThe value range for

<span id="page-85-1"></span>**[CP\_SWS\_IEEE1722Tp\_00126]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.sy** dThe value range for

<span id="page-85-2"></span>**[CP\_SWS\_IEEE1722Tp\_00127]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.qi\_1** dThe value range for

<span id="page-85-3"></span>**[CP\_SWS\_IEEE1722Tp\_00128]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.sid** dThe value range for

<span id="page-85-4"></span>**[CP\_SWS\_IEEE1722Tp\_00129]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.dbs** dThe value range for

86 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

IEEE1722Tp\_RxIec68133Type.fn shall be:

IEEE1722Tp\_RxIec68133Type.qpc shall be:

IEEE1722Tp\_RxIec68133Type.sph shall be:

IEEE1722Tp\_RxIec68133Type.dbc shall be:

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

• 0x00 ... 0x03 : valid

• 0x00 ... 0x07 : valid

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-86-0"></span>**[CP\_SWS\_IEEE1722Tp\_00130]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.fn** dThe value range for

<span id="page-86-1"></span>**[CP\_SWS\_IEEE1722Tp\_00131]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.qpc** dThe value range for

<span id="page-86-2"></span>**[CP\_SWS\_IEEE1722Tp\_00132]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.sph** dThe value range for

<span id="page-86-3"></span>**[CP\_SWS\_IEEE1722Tp\_00133]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.dbc** dThe value range for

87 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-87-1"></span>**[CP\_SWS\_IEEE1722Tp\_00134]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.qi\_2** dThe value range for

<span id="page-87-2"></span>**[CP\_SWS\_IEEE1722Tp\_00135]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133Type.fmt** dThe value range for

<span id="page-87-3"></span>**[CP\_SWS\_IEEE1722Tp\_91009]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

<span id="page-87-4"></span>header field.

bit header field.

bit header field. *Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883 stream header fields where

88 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 QPC (quadlet padding count) 3

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 FDF (format dependent field) 8

IEEE1722Tp\_RxIec68133Type.qi\_2 shall be:

IEEE1722Tp\_RxIec68133Type.fmt shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-87-0"></span>**8.3.9 IEEE1722Tp\_TxIec68133CipNoSphType**

*Name* IEEE1722Tp\_TxIec68133CipNoSphType (draft)

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint16

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

dbc

qpc

sy

fdf

*Available via* IEEE1722Tp.h

SPH is set to 0. **Tags:** atp.Status=draft

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

**Iec68133CipNoSphType** d

*Kind* Structure

*Elements*

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

Module

<span id="page-88-0"></span>**[CP\_SWS\_IEEE1722Tp\_00136]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipNoSphType.dbc** dThe value range for

<span id="page-88-1"></span>**[CP\_SWS\_IEEE1722Tp\_00137]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipNoSphType.qpc** dThe value range for

<span id="page-88-2"></span>**[CP\_SWS\_IEEE1722Tp\_00138]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipNoSphType.sy** dThe value range for

<span id="page-88-3"></span>**[CP\_SWS\_IEEE1722Tp\_00139]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipNoSphType.fdf** dThe value range for

89 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_TxIec68133CipNoSphType.dbc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_TxIec68133CipNoSphType.qpc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_TxIec68133CipNoSphType.fdf shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_TxIec68133CipNoSphType.sy shall be:

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x00 ... 0x07 : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

Module

<span id="page-89-0"></span>**8.3.10 IEEE1722Tp\_RxIec68133CipNoSphType**

*Name* IEEE1722Tp\_RxIec68133CipNoSphType (draft)

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

tag

channel

tcode

sy

qi\_1

sid

dbs

fn

qpc

sph

dbc

**Iec68133CipNoSphType** d

*Kind* Structure

*Elements*

<span id="page-89-1"></span>**[CP\_SWS\_IEEE1722Tp\_91010]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

<span id="page-89-2"></span>field.

header field.

header field.

bit header field.

header field.

header field.

count) 3 bit header field.

header) 1 bit header field.

5

90 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 defined tag 2 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 defined channel 6 bit header

*Comment* Represents the IEEE1722 IEC 61883 defined tcode (type code) 4 bit

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 qi\_1 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined SID (source identifier) 6

*Comment* Represents the IEEE1722 IEC 61883 DBS (data block size) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 FN (fraction number) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined QPC (quadlet padding

*Comment* Represents the IEEE1722 IEC 61883 defined SPH (source packet

Module

4

header field.

header field.

bit header field.

field) 8 bit header field.

timing) 16 bit header field.

*Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-90-0"></span>**[CP\_SWS\_IEEE1722Tp\_00140]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.tag** dThe value range for

<span id="page-90-1"></span>**[CP\_SWS\_IEEE1722Tp\_00141]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.channel** dThe value range for

<span id="page-90-2"></span>**[CP\_SWS\_IEEE1722Tp\_00142]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.tcode** dThe value range for

91 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

qi\_2

fmt

fdf

syt

*Available via* IEEE1722Tp.h

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x00 ... 0x0F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

SPH is set to 0. **Tags:** atp.Status=draft

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint32

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.tag shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.channel shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.tcode shall be:

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 qi\_2 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined FMT (stream format) 6

*Comment* Represents the IEEE1722 IEC 61883 defined FDF (format dependent

*Comment* Represents the IEEE1722 IEC 61883 defined SYT (synchronization

Module

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 ... 0x0F : valid

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.sy shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.qi\_1 shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.sid shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.dbs shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-91-0"></span>**[CP\_SWS\_IEEE1722Tp\_00143]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.sy** dThe value range for

<span id="page-91-1"></span>**[CP\_SWS\_IEEE1722Tp\_00144]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.qi\_1** dThe value range for

<span id="page-91-2"></span>**[CP\_SWS\_IEEE1722Tp\_00145]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.sid** dThe value range for

<span id="page-91-3"></span>**[CP\_SWS\_IEEE1722Tp\_00146]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.dbs** dThe value range for

92 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-92-0"></span>**[CP\_SWS\_IEEE1722Tp\_00147]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.fn** dThe value range for

<span id="page-92-1"></span>**[CP\_SWS\_IEEE1722Tp\_00148]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.qpc** dThe value range for

<span id="page-92-2"></span>**[CP\_SWS\_IEEE1722Tp\_00149]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.sph** dThe value range for

<span id="page-92-3"></span>**[CP\_SWS\_IEEE1722Tp\_00150]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.dbc** dThe value range for

<span id="page-92-4"></span>**[CP\_SWS\_IEEE1722Tp\_00151]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.qi\_2** dThe value range for

93 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_RxIec68133CipNoSphType.fn shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.qpc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.sph shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.dbc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.qi\_2 shall be:

• 0x00 ... 0x03 : valid

• 0x00 ... 0x07 : valid

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0x01 00 ... 0xFF FE : not used

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

Module

• 0xFF : value not provided

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.fmt shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.fdf shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipNoSphType.syt shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

**Iec68133CipWithSphType** d

*Kind* Structure

*Elements*

• 0x00 00 01 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-93-0"></span>**8.3.11 IEEE1722Tp\_TxIec68133CipWithSphType**

*Name* IEEE1722Tp\_TxIec68133CipWithSphType (draft)

*Type* uint16

dbc

<span id="page-93-1"></span>**[CP\_SWS\_IEEE1722Tp\_00152]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.fmt** dThe value range for

<span id="page-93-2"></span>**[CP\_SWS\_IEEE1722Tp\_00153]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.fdf** dThe value range for

<span id="page-93-3"></span>**[CP\_SWS\_IEEE1722Tp\_00154]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipNoSphType.syt** dThe value range for

<span id="page-93-4"></span>**[CP\_SWS\_IEEE1722Tp\_91011]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

<span id="page-93-5"></span>header field. 5

94 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

Module

4

bit header field.

bit header field. *Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-94-0"></span>**[CP\_SWS\_IEEE1722Tp\_00155]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipWithSphType.dbc** dThe value range for

<span id="page-94-1"></span>**[CP\_SWS\_IEEE1722Tp\_00156]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipWithSphType.qpc** dThe value range for

<span id="page-94-2"></span>**[CP\_SWS\_IEEE1722Tp\_00157]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipWithSphType.sy** dThe value range for

95 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 QPC (quadlet padding count) 3

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 FDF (format dependent field) 24

qpc

sy

fdf

*Available via* IEEE1722Tp.h

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x00 ... 0x07 : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

SPH is set to 1. **Tags:** atp.Status=draft

*Type* uint8

*Type* uint8

*Type* uint32

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_TxIec68133CipWithSphType.dbc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_TxIec68133CipWithSphType.qpc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_TxIec68133CipWithSphType.sy shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

Module

<span id="page-95-1"></span>**[CP\_SWS\_IEEE1722Tp\_00158]**{DRAFT} **Value range definition for IEEE1722Tp\_TxIec68133CipWithSphType.fdf** dThe value range for

<span id="page-95-2"></span>**[CP\_SWS\_IEEE1722Tp\_91012]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

<span id="page-95-3"></span>field.

header field.

header field.

bit header field.

header field.

header field. 5

96 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 defined tag 2 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 defined channel 6 bit header

*Comment* Represents the IEEE1722 IEC 61883 defined tcode (type code) 4 bit

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 qi\_1 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined SID (source identifier) 6

*Comment* Represents the IEEE1722 IEC 61883 DBS (data block size) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 FN (fraction number) 2 bit

IEEE1722Tp\_TxIec68133CipWithSphType.fdf shall be:

• 0x00 00 00 00 ... 0x00 FF FF FF : valid

• 0xFF FF FF FF : value not provided

**Iec68133CipWithSphType** d

*Kind* Structure

*Elements*

• 0x01 00 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-95-0"></span>**8.3.12 IEEE1722Tp\_RxIec68133CipWithSphType**

*Name* IEEE1722Tp\_RxIec68133CipWithSphType (draft)

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

tag

channel

tcode

sy

qi\_1

sid

dbs

fn

Module

4

count) 3 bit header field.

header) 1 bit header field.

header field.

header field.

bit header field.

bit header field. *Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-96-0"></span>**[CP\_SWS\_IEEE1722Tp\_00159]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.tag** dThe value range for

<span id="page-96-1"></span>**[CP\_SWS\_IEEE1722Tp\_00160]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.channel** dThe value range for

97 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 defined QPC (quadlet padding

*Comment* Represents the IEEE1722 IEC 61883 defined SPH (source packet

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 qi\_2 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined FMT (stream format) 6

*Comment* Represents the IEEE1722 IEC 61883 FDF (format dependent field) 24

qpc

sph

dbc

qi\_2

fmt

fdf

*Available via* IEEE1722Tp.h

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

SPH is set to 1. **Tags:** atp.Status=draft

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint32

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.tag shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.channel shall be:

Module

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.tcode shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.sy shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.qi\_1 shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.sid shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.dbs shall be:

• 0x00 ... 0x0F : valid

• 0x00 ... 0x0F : valid

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-97-0"></span>**[CP\_SWS\_IEEE1722Tp\_00161]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.tcode** dThe value range for

<span id="page-97-1"></span>**[CP\_SWS\_IEEE1722Tp\_00162]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.sy** dThe value range for

<span id="page-97-2"></span>**[CP\_SWS\_IEEE1722Tp\_00163]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.qi\_1** dThe value range for

<span id="page-97-3"></span>**[CP\_SWS\_IEEE1722Tp\_00164]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.sid** dThe value range for

<span id="page-97-4"></span>**[CP\_SWS\_IEEE1722Tp\_00165]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.dbs** dThe value range for

98 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

• 0x01 00 ... 0xFF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.fn shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.qpc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.sph shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.dbc shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-98-0"></span>**[CP\_SWS\_IEEE1722Tp\_00166]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.fn** dThe value range for

<span id="page-98-1"></span>**[CP\_SWS\_IEEE1722Tp\_00167]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.qpc** dThe value range for

<span id="page-98-2"></span>**[CP\_SWS\_IEEE1722Tp\_00168]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.sph** dThe value range for

<span id="page-98-3"></span>**[CP\_SWS\_IEEE1722Tp\_00169]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.dbc** dThe value range for

99 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0xFF FF : value not provided

• 0x00 ... 0x03 : valid

• 0x00 ... 0x07 : valid

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

Module

<span id="page-99-1"></span>**[CP\_SWS\_IEEE1722Tp\_00170]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.qi\_2** dThe value range for

<span id="page-99-2"></span>**[CP\_SWS\_IEEE1722Tp\_00171]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.fmt** dThe value range for

<span id="page-99-3"></span>**[CP\_SWS\_IEEE1722Tp\_00172]**{DRAFT} **Value range definition for IEEE1722Tp\_RxIec68133CipWithSphType.fdf** dThe value range for

<span id="page-99-4"></span>**[CP\_SWS\_IEEE1722Tp\_91013]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

*Comment* Represents the IEEE1722 AAF evt 4 bit header field.

*Description* Represents the Tx runtime values for IEEE1722 defined AAF stream header fields with PCM

100 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_RxIec68133CipWithSphType.qi\_2 shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.fmt shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxIec68133CipWithSphType.fdf shall be:

• 0x00 00 00 00 ... 0x00 FF FF FF : valid

• 0xFF FF FF FF : value not provided

<span id="page-99-0"></span>**8.3.13 IEEE1722Tp\_TxAafPcmType**

*Name* IEEE1722Tp\_TxAafPcmType (draft)

encapsulation. **Tags:** atp.Status=draft

<span id="page-99-5"></span>evt

**AafPcmType** d

*Elements*

*Kind* Structure

*Available via* IEEE1722Tp.h

• 0x01 00 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 ... 0x03 : valid

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

Module

<span id="page-100-1"></span>**[CP\_SWS\_IEEE1722Tp\_00173]**{DRAFT} **Value range definition for IEEE1722Tp\_TxAafPcmType.evt** dThe value range for

<span id="page-100-3"></span>**[CP\_SWS\_IEEE1722Tp\_91014]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

<span id="page-100-4"></span>header field.

header field.

header field.

*Description* Represents the Rx runtime values for IEEE1722 defined AAF stream header fields with PCM

<span id="page-100-2"></span>**[CP\_SWS\_IEEE1722Tp\_00174]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafPcmType.format** dThe value range for

101 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 AAF defined format 8 bit header field.

*Comment* Represents the IEEE1722 AAF defined sp (sparse timestamp) 1 bit

*Comment* Represents the IEEE1722 AAF defined nfr (nominal sample rate) 4 bit

*Comment* Represents the IEEE1722 AAF defined channels\_per\_frame 10 bit

*Comment* Represents the IEEE1722 AAF defined bit\_depth 8 bit header field.

*Comment* Represents the IEEE1722 AAF defined evt 4 bit header field.

IEEE1722Tp\_TxAafPcmType.evt shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

channels\_per\_frame

bit\_depth

encapsulation. **Tags:** atp.Status=draft

IEEE1722Tp\_RxAafPcmType.format shall be:

*Available via* IEEE1722Tp.h

• 0x00 ... 0x0F : valid

**AafPcmType** d

*Elements*

*Kind* Structure

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-100-0"></span>**8.3.14 IEEE1722Tp\_RxAafPcmType**

*Name* IEEE1722Tp\_RxAafPcmType (draft)

format

sp

evt

nsr

Module

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

IEEE1722Tp\_RxAafPcmType.sp shall be:

IEEE1722Tp\_RxAafPcmType.evt shall be:

IEEE1722Tp\_RxAafPcmType.nsr shall be:

• 0x00 ... 0x01 : valid

• 0x00 ... 0x0F : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x03 FF : valid

• 0xFF FF : value not provided

• 0x04 00 ... 0xFF FE : not used

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxAafPcmType.channels\_per\_frame shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-101-0"></span>**[CP\_SWS\_IEEE1722Tp\_00175]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafPcmType.sp** dThe value range for

<span id="page-101-1"></span>**[CP\_SWS\_IEEE1722Tp\_00176]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafPcmType.evt** dThe value range for

<span id="page-101-2"></span>**[CP\_SWS\_IEEE1722Tp\_00177]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafPcmType.nsr** dThe value range for

<span id="page-101-3"></span>**[CP\_SWS\_IEEE1722Tp\_00178]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafPcmType.channels\_per\_frame** dThe value range for

102 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-102-1"></span>**[CP\_SWS\_IEEE1722Tp\_00179]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafPcmType.bit\_depth** dThe value range for

<span id="page-102-3"></span>**[CP\_SWS\_IEEE1722Tp\_91015]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

*Comment* Represents the IEEE1722 AAF evt 4 bit header field.

*Description* Represents the Tx runtime values for IEEE1722 defined AAF stream header fields with AES3

<span id="page-102-2"></span>**[CP\_SWS\_IEEE1722Tp\_00180]**{DRAFT} **Value range definition for IEEE1722Tp\_TxAafAes3Type.evt** dThe value range for

103 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_RxAafPcmType.bit\_depth shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

<span id="page-102-0"></span>**8.3.15 IEEE1722Tp\_TxAafAes3Type**

*Name* IEEE1722Tp\_TxAafAes3Type (draft)

encapsulation. **Tags:** atp.Status=draft

IEEE1722Tp\_TxAafAes3Type.evt shall be:

<span id="page-102-4"></span>evt

**AafAes3Type** d

*Elements*

*Kind* Structure

*Available via* IEEE1722Tp.h

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

Module

<span id="page-103-2"></span>**[CP\_SWS\_IEEE1722Tp\_91016]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

<span id="page-103-3"></span>header field.

header field.

header field.

header field.

header field.

<span id="page-103-1"></span>**[CP\_SWS\_IEEE1722Tp\_00181]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.format** dThe value range for

104 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

field. *Description* Represents the Rx runtime values for IEEE1722 defined AAF stream header fields with AES3

*Comment* Represents the IEEE1722 AAF defined format 8 bit header field.

*Comment* Represents the IEEE1722 AAF defined sp (sparse timestamp) 1 bit

*Comment* Represents the IEEE1722 AAF defined nfr (nominal frame rate) 4 bit

*Comment* Represents the IEEE1722 AAF defined streams\_per\_frame 10 bit

*Comment* Represents the IEEE1722 AAF defined aes3\_data\_type\_h 8 bit

*Comment* Represents the IEEE1722 AAF defined DBS (data block size) 3 bit

*Comment* Represents the IEEE1722 AAF defined aes3\_data\_type\_l 8 bit header

*Comment* Represents the IEEE1722 AAF defined evt 4 bit header field.

<span id="page-103-0"></span>**8.3.16 IEEE1722Tp\_RxAafAes3Type**

*Name* IEEE1722Tp\_RxAafAes3Type (draft)

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

*Type* uint8

*Type* uint16

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

streams\_per\_frame

aes3\_data\_type\_h

aes3\_dt\_ref

aes3\_data\_type\_l

encapsulation. **Tags:** atp.Status=draft

IEEE1722Tp\_RxAafAes3Type.format shall be:

• 0x00 00 ... 0x00 FF : valid

• 0x01 00 ... 0xFF FE : not used

*Available via* IEEE1722Tp.h

format

sp

evt

nfr

**AafAes3Type** d

*Elements*

*Kind* Structure

Module

• 0xFF FF : value not provided

IEEE1722Tp\_RxAafAes3Type.sp shall be:

IEEE1722Tp\_RxAafAes3Type.evt shall be:

IEEE1722Tp\_RxAafAes3Type.nfr shall be:

• 0x00 ... 0x01 : valid

• 0x00 ... 0x0F : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x03 FF : valid

• 0xFF FF : value not provided

• 0x04 00 ... 0xFF FE : not used

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxAafAes3Type.streams\_per\_frame shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_h shall be:

<span id="page-104-0"></span>**[CP\_SWS\_IEEE1722Tp\_00182]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.sp** dThe value range for

<span id="page-104-1"></span>**[CP\_SWS\_IEEE1722Tp\_00183]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.evt** dThe value range for

<span id="page-104-2"></span>**[CP\_SWS\_IEEE1722Tp\_00184]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.nfr** dThe value range for

<span id="page-104-3"></span>**[CP\_SWS\_IEEE1722Tp\_00185]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.streams\_per\_frame** dThe value range for

<span id="page-104-4"></span>**[CP\_SWS\_IEEE1722Tp\_00186]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_h** dThe value range for

105 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

<span id="page-105-0"></span>**8.3.17 IEEE1722Tp\_TxRvfType**

*Kind* Structure

**RvfType** d

*Elements*

• 0x01 00 ... 0xFF FE : not used

*Name* IEEE1722Tp\_TxRvfType (draft)

ap

f

ef

evt

• 0x01 00 ... 0xFF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_l shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

*Type* uint8

*Type* uint8

IEEE1722Tp\_RxAafAes3Type.aes3\_dt\_ref shall be:

<span id="page-105-1"></span>**[CP\_SWS\_IEEE1722Tp\_00187]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.aes3\_dt\_ref** dThe value range for

<span id="page-105-2"></span>**[CP\_SWS\_IEEE1722Tp\_00188]**{DRAFT} **Value range definition for IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_l** dThe value range for

<span id="page-105-3"></span>**[CP\_SWS\_IEEE1722Tp\_91017]**{DRAFT} **Definition of datatype IEEE1722Tp\_Tx**

<span id="page-105-4"></span>field.

field.

5

106 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 RVF defined ap (active pixels) 1 bit header

*Comment* Represents the IEEE1722 RVF defined f (field) 1 bit header field.

*Comment* Represents the IEEE1722 RVF defined ef (end frame) 1 bit header

Module

4

field.

field. *Description* Represents the Tx runtime values for IEEE1722 defined RVF stream header fields.

<span id="page-106-0"></span>**[CP\_SWS\_IEEE1722Tp\_00189]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.ap** dThe value range for IEEE1722Tp\_TxRvfType.ap

<span id="page-106-1"></span>**[CP\_SWS\_IEEE1722Tp\_00190]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.f** dThe value range for IEEE1722Tp\_TxRvfType.f shall

<span id="page-106-2"></span>**[CP\_SWS\_IEEE1722Tp\_00191]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.ef** dThe value range for IEEE1722Tp\_TxRvfType.ef shall

107 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 RVF defined evt 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined pd (pull-down) 1 bit header

*Comment* Represents the IEEE1722 RVF defined num\_lines 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined i\_seq\_num 8 bit header field.

*Comment* Represents the IEEE1722 RVF defined line\_number 16 bit header

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint32

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

pd

num\_lines

i\_seq\_num

line\_number

*Available via* IEEE1722Tp.h

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

shall be:

be:

be:

Module

• 0xFF : value not provided

• 0x00 ... 0x0F : valid

• 0x00 ... 0x01 : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

IEEE1722Tp\_TxRvfType.num\_lines shall be:

IEEE1722Tp\_TxRvfType.i\_seq\_num shall be:

IEEE1722Tp\_TxRvfType.line\_number shall be:

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

shall be:

shall be:

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-107-0"></span>**[CP\_SWS\_IEEE1722Tp\_00192]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.evt** dThe value range for IEEE1722Tp\_TxRvfType.evt

<span id="page-107-1"></span>**[CP\_SWS\_IEEE1722Tp\_00193]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.pd** dThe value range for IEEE1722Tp\_TxRvfType.pd

<span id="page-107-2"></span>**[CP\_SWS\_IEEE1722Tp\_00194]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.num\_lines** dThe value range for

<span id="page-107-3"></span>**[CP\_SWS\_IEEE1722Tp\_00195]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.i\_seq\_num** dThe value range for

<span id="page-107-4"></span>**[CP\_SWS\_IEEE1722Tp\_00196]**{DRAFT} **Value range definition for IEEE1722Tp\_TxRvfType.line\_number** dThe value range for

108 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

<span id="page-108-0"></span>**8.3.18 IEEE1722Tp\_RxRvfType**

*Kind* Structure

*Name* IEEE1722Tp\_RxRvfType (draft)

active\_pixels

total\_lines

ap

f

ef

evt

pd

i

pixel\_depth

pixel\_format

*Type* uint32

*Type* uint32

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

**RvfType** d

*Elements*

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-108-1"></span>**[CP\_SWS\_IEEE1722Tp\_91018]**{DRAFT} **Definition of datatype IEEE1722Tp\_Rx**

<span id="page-108-2"></span>field.

field.

field.

field.

5

109 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 RVF defined active\_pixels 16 bit header

*Comment* Represents the IEEE1722 RVF defined total\_lines 16 bit header field.

*Comment* Represents the IEEE1722 RVF defined ap (active pixels) 1 bit header

*Comment* Represents the IEEE1722 RVF defined f (field) 1 bit header field.

*Comment* Represents the IEEE1722 RVF defined ef (end frame) 1 bit header

*Comment* Represents the IEEE1722 RVF defined pd (pull-down) 1 bit header

*Comment* Represents the IEEE1722 RVF defined i (interlaced) 1 bit header field.

*Comment* Represents the IEEE1722 RVF defined pixel\_depth 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined evt 4 bit header field.

0xFF FF FF FF Value not set

Module

4

*Comment* Represents the IEEE1722 RVF defined pixel\_format 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined frame\_rate 8 bit header field.

*Comment* Represents the IEEE1722 RVF defined colorspace 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined num\_lines 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined i\_seq\_num 8 bit header field.

*Comment* Represents the IEEE1722 RVF defined line\_number 16 bit header

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint32

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

field. *Description* Represents the Rx runtime values for IEEE1722 defined RVF stream header fields.

<span id="page-109-0"></span>**[CP\_SWS\_IEEE1722Tp\_00197]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.active\_pixels** dThe value range for

<span id="page-109-1"></span>**[CP\_SWS\_IEEE1722Tp\_00198]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.total\_lines** dThe value range for

<span id="page-109-2"></span>**[CP\_SWS\_IEEE1722Tp\_00199]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.ap** dThe value range for IEEE1722Tp\_RxRvfType.ap

110 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

frame\_rate

colorspace

num\_lines

i\_seq\_num

line\_number

IEEE1722Tp\_RxRvfType.active\_pixels shall be:

• 0xFF FF FF FF : value not provided

IEEE1722Tp\_RxRvfType.total\_lines shall be:

• 0xFF FF FF FF : value not provided

shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Available via* IEEE1722Tp.h

Module

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

• 0x00 ... 0x0F : valid

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

be:

shall be:

shall be:

shall be:

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-110-0"></span>**[CP\_SWS\_IEEE1722Tp\_00200]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.f** dThe value range for IEEE1722Tp\_RxRvfType.f shall

<span id="page-110-1"></span>**[CP\_SWS\_IEEE1722Tp\_00201]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.ef** dThe value range for IEEE1722Tp\_RxRvfType.ef

<span id="page-110-2"></span>**[CP\_SWS\_IEEE1722Tp\_00202]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.evt** dThe value range for IEEE1722Tp\_RxRvfType.evt

<span id="page-110-3"></span>**[CP\_SWS\_IEEE1722Tp\_00203]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.pd** dThe value range for IEEE1722Tp\_RxRvfType.pd

111 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-111-0"></span>**[CP\_SWS\_IEEE1722Tp\_00204]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.i** dThe value range for IEEE1722Tp\_RxRvfType.i shall

<span id="page-111-1"></span>**[CP\_SWS\_IEEE1722Tp\_00205]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.pixel\_depth** dThe value range for

<span id="page-111-2"></span>**[CP\_SWS\_IEEE1722Tp\_00206]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.pixel\_format** dThe value range for

<span id="page-111-3"></span>**[CP\_SWS\_IEEE1722Tp\_00207]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.frame\_rate** dThe value range for

<span id="page-111-4"></span>**[CP\_SWS\_IEEE1722Tp\_00208]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.colorspace** dThe value range for

112 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

be:

• 0x00 ... 0x01 : valid

• 0x00 ... 0x0F : valid

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxRvfType.pixel\_depth shall be:

IEEE1722Tp\_RxRvfType.pixel\_format shall be:

IEEE1722Tp\_RxRvfType.frame\_rate shall be:

IEEE1722Tp\_RxRvfType.colorspace shall be:

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0x10 00 ... 0xFF FE : not used

Module

• 0xFF : value not provided

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxRvfType.num\_lines shall be:

IEEE1722Tp\_RxRvfType.i\_seq\_num shall be:

IEEE1722Tp\_RxRvfType.line\_number shall be:

• 0xFF FF FF FF : value not provided

<span id="page-112-0"></span>**8.3.19 IEEE1722Tp\_TxCrfType**

*Kind* Structure

*Name* IEEE1722Tp\_TxCrfType (draft)

mr

**Type** d

*Elements*

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x10 00 ... 0xFF FE : not used

<span id="page-112-1"></span>**[CP\_SWS\_IEEE1722Tp\_00209]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.num\_lines** dThe value range for

<span id="page-112-2"></span>**[CP\_SWS\_IEEE1722Tp\_00210]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.i\_seq\_num** dThe value range for

<span id="page-112-3"></span>**[CP\_SWS\_IEEE1722Tp\_00211]**{DRAFT} **Value range definition for IEEE1722Tp\_RxRvfType.line\_number** dThe value range for

<span id="page-112-4"></span>**[CP\_SWS\_IEEE1722Tp\_91019]**{DRAFT} **Definition of datatype IEEE1722Tp\_TxCrf**

<span id="page-112-5"></span>field.

5

113 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 CRF mr (media clock restart) 1 bit header

Module

4

field.

stream id.

stream id.

<span id="page-113-0"></span>**[CP\_SWS\_IEEE1722Tp\_00212]**{DRAFT} **Value range definition for IEEE1722Tp\_TxCrfType.mr** dThe value range for IEEE1722Tp\_TxCrfType.mr

<span id="page-113-1"></span>**[CP\_SWS\_IEEE1722Tp\_00213]**{DRAFT} **Value range definition for IEEE1722Tp\_TxCrfType.tu** dThe value range for IEEE1722Tp\_TxCrfType.tu shall be:

<span id="page-113-2"></span>**[CP\_SWS\_IEEE1722Tp\_00214]**{DRAFT} **Value range definition for IEEE1722Tp\_TxCrfType.mac\_address** dThe value range for

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF : valid

114 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FE :

*Description* Represents the Tx runtime values for IEEE1722 defined CRF stream header fields.

*Comment* Represents the IEEE1722 CRF tu (timestamp uncertain) 1 bit header

*Comment* Represents the MAC address part (48 bit) of the IEEE1722 specified

*Comment* Represents the unique id part (16 bit) of the IEEE1722 specified

*Comment* Represents the IEEE1722 CRF fs (frame sync) 1 bit header field.

tu

mac\_address

unique\_id

fs

*Available via* IEEE1722Tp.h

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

not used

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

shall be:

*Type* uint8

*Type* uint64

*Type* uint32

*Type* uint8

**Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00004\)](#page-19-3)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0xFF FF FF FF FF FF FF FF : value not provided

IEEE1722Tp\_TxCrfType.mac\_address shall be:

Module

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

*Type* uint8

*Type* uint8

*Type* uint64

*Type* uint32

*Type* uint8

IEEE1722Tp\_TxCrfType.unique\_id shall be:

• 0xFF FF FF FF : value not provided

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-114-0"></span>**8.3.20 IEEE1722Tp\_RxCrfType**

*Name* IEEE1722Tp\_RxCrfType

mr

tu

mac\_address

unique\_id

fs

*Kind* Structure

*Elements*

<span id="page-114-1"></span>**[CP\_SWS\_IEEE1722Tp\_00215]**{DRAFT} **Value range definition for IEEE1722Tp\_TxCrfType.unique\_id** dThe value range for

<span id="page-114-2"></span>**[CP\_SWS\_IEEE1722Tp\_00216]**{DRAFT} **Value range definition for IEEE1722Tp\_TxCrfType.fs** dThe value range for IEEE1722Tp\_TxCrfType.fs shall be:

<span id="page-114-3"></span>**[CP\_SWS\_IEEE1722Tp\_91033] Definition of datatype IEEE1722Tp\_RxCrfType** d

<span id="page-114-4"></span>field.

field.

stream id.

stream id.

5

115 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 CRF mr (media clock restart) 1 bit header

*Comment* Represents the IEEE1722 CRF tu (timestamp uncertain) 1 bit header

*Comment* Represents the MAC address part (48 bit) of the IEEE1722 specified

*Comment* Represents the unique id part (16 bit) of the IEEE1722 specified

*Comment* Represents the IEEE1722 CRF fs (frame sync) 1 bit header field.

Module

4

*Comment* Represents the IEEE1722 CRF type 8 bit header field.

*Comment* Represents the IEEE1722 CRF pull 3 bit header field.

field.

*Description* Represents the Rx runtime values for IEEE1722 defined CRF stream header fields.

header field.

<span id="page-115-0"></span>**[CP\_SWS\_IEEE1722Tp\_00217]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.mr** dThe value range for IEEE1722Tp\_RxCrfType.mr

<span id="page-115-1"></span>**[CP\_SWS\_IEEE1722Tp\_00218]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.tu** dThe value range for IEEE1722Tp\_RxCrfType.tu shall be:

<span id="page-115-2"></span>**[CP\_SWS\_IEEE1722Tp\_00219]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.mac\_address** dThe value range for

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF : valid

116 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FE :

*Comment* Represents the IEEE1722 CRF defined base\_frequency 29 bit header

*Comment* Represents the IEEE1722 CRF defined timestamp\_interval 16 bit

type

pull

*Available via* IEEE1722Tp.h

• 0x00 ... 0x01 : valid

• 0x00 ... 0x01 : valid

not used

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

shall be:

base\_frequency

timestamp\_interval

*Type* uint16

*Type* uint8

*Type* uint32

*Type* uint32

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00004\)](#page-19-3)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0xFF FF FF FF FF FF FF FF : value not provided

IEEE1722Tp\_RxCrfType.mac\_address shall be:

Module

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxCrfType.base\_frequency shall be:

• 0x00 00 00 00 ... 0x1F FF FF FF : valid

• 0x20 00 00 00 ... 0xFF FF FF FE : not used

IEEE1722Tp\_RxCrfType.unique\_id shall be:

• 0xFF FF FF FF : value not provided

• 0x00 ... 0x01 : valid

shall be:

shall be:

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

<span id="page-116-0"></span>**[CP\_SWS\_IEEE1722Tp\_00220]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.unique\_id** dThe value range for

<span id="page-116-1"></span>**[CP\_SWS\_IEEE1722Tp\_00221]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.fs** dThe value range for IEEE1722Tp\_RxCrfType.fs shall be:

<span id="page-116-2"></span>**[CP\_SWS\_IEEE1722Tp\_00222]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.type** dThe value range for IEEE1722Tp\_RxCrfType.type

<span id="page-116-3"></span>**[CP\_SWS\_IEEE1722Tp\_00223]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.pull** dThe value range for IEEE1722Tp\_RxCrfType.pull

<span id="page-116-4"></span>**[CP\_SWS\_IEEE1722Tp\_00224]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.base\_frequency** dThe value range for

117 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

• 0xFF FF FF FF : value not provided

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

IEEE1722Tp\_RxCrfType.timestamp\_interval shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

<span id="page-117-0"></span>**8.4 Function definitions**

*Service Name* IEEE1722Tp\_Init (draft) *Syntax* void IEEE1722Tp\_Init (

)

<span id="page-117-1"></span>**8.4.1 Generic Functions**

<span id="page-117-2"></span>**8.4.1.1 IEEE1722Tp\_Init**

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IEEE1722Tp.h

**Init** d

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

c*[\(FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002\)](#page-16-1)*

<span id="page-117-3"></span>**[CP\_SWS\_IEEE1722Tp\_00225]**{DRAFT} **Value range definition for IEEE1722Tp\_RxCrfType.timestamp\_interval** dThe value range for

<span id="page-117-4"></span>**[CP\_SWS\_IEEE1722Tp\_91022]**{DRAFT} **Definition of API function IEEE1722Tp\_**

<span id="page-117-5"></span>[const IEEE1722Tp\\_ConfigType\\*](#page-76-5) ConfigPtr

*Description* This function initializes the IEEE1722Tp module. In configurations, in which IEEE1722Tp is

c*[\(SRS\\_BSW\\_00101,](#page-23-2) [SRS\\_BSW\\_00358,](#page-24-7) [SRS\\_BSW\\_00414,](#page-24-8) [SRS\\_BSW\\_00310\)](#page-23-3)*

partitions), IEEE1722Tp may provide one init function per partition.

118 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

assigned to more than one partition (i.e. IEEE1722Tp\_Main Functions are mapped to

*Parameters (in)* ConfigPtr Pointer to post build configuration

**Tags:** atp.Status=draft

Module

<span id="page-118-2"></span>**[CP\_SWS\_IEEE1722Tp\_91023]**{DRAFT} **Definition of API function IEEE1722Tp\_**

<span id="page-118-3"></span>**[CP\_SWS\_IEEE1722Tp\_91024]**{DRAFT} **Definition of API function IEEE1722Tp\_**

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

119 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-118-5"></span>Std\_VersionInfoType\* versionInfo

*Description* This function resets the IEEE1722Tp module to the uninitialized state.

<span id="page-118-4"></span>**Tags:** atp.Status=draft

<span id="page-118-0"></span>**8.4.1.2 IEEE1722Tp\_DeInit**

*Service ID [hex]* 0x2

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IEEE1722Tp.h

**GetVersionInfo** d

*Service ID [hex]* 0x3

*Return value* None

*Available via* IEEE1722Tp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

c*[\(SRS\\_BSW\\_00101,](#page-23-2) [SRS\\_BSW\\_00310\)](#page-23-3)*

<span id="page-118-1"></span>**8.4.1.3 IEEE1722Tp\_GetVersionInfo**

*Service Name* IEEE1722Tp\_GetVersionInfo (draft) *Syntax* void IEEE1722Tp\_GetVersionInfo (

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

c*[\(SRS\\_BSW\\_00407,](#page-24-9) [SRS\\_BSW\\_00411,](#page-24-10) [SRS\\_BSW\\_00310\)](#page-23-3)*

)

*Service Name* IEEE1722Tp\_DeInit (draft) *Syntax* void IEEE1722Tp\_DeInit ( void )

**DeInit** d

Module

E\_NOT\_OK:Request to activate a stream has been rejected.

E\_NOT\_OK: Request to de-activate a stream has been rejected.

<span id="page-119-0"></span>**8.4.2 Control Functions**

**ActivateStream** d

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

<span id="page-119-2"></span>**8.4.2.2 IEEE1722Tp\_DeactivateStream**

*Service Name* IEEE1722Tp\_DeactivateStream (draft)

<span id="page-119-8"></span>)

*Syntax* Std\_ReturnType IEEE1722Tp\_DeactivateStream (

*Parameters (in)* StreamIndex Identifier of the stream to be activated

*Description* Request to de-activate a stream of the given stream index. **Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

**DeactivateStream** d

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

c*[\(FO\\_RS\\_IEEE1722\\_00005\)](#page-19-0)*

<span id="page-119-1"></span>**8.4.2.1 IEEE1722Tp\_ActivateStream**

*Service Name* IEEE1722Tp\_ActivateStream (draft)

<span id="page-119-6"></span>)

*Syntax* Std\_ReturnType IEEE1722Tp\_ActivateStream (

*Description* Request to activate a stream of the given stream index. **Tags:** atp.Status=draft

*Parameters (in)* StreamIndex Identifier of the stream to be activated

<span id="page-119-3"></span>**[CP\_SWS\_IEEE1722Tp\_91027]**{DRAFT} **Definition of API function IEEE1722Tp\_**

<span id="page-119-5"></span>[IEEE1722Tp\\_StreamIndexType](#page-77-9) StreamIndex

*Reentrancy* Reentrant for different stream index values. Non reentrant for the same stream index value.

*Return value* Std\_ReturnType E\_OK: Request to activate a stream has been accepted.

<span id="page-119-4"></span>**[CP\_SWS\_IEEE1722Tp\_91028]**{DRAFT} **Definition of API function IEEE1722Tp\_**

<span id="page-119-7"></span>[IEEE1722Tp\\_StreamIndexType](#page-77-9) StreamIndex

*Reentrancy* Reentrant for different stream index values. Non reentrant for the same stream index value.

*Return value* Std\_ReturnType E\_OK: Request to de-activate a stream has been accepted.

120 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-120-3"></span>**[CP\_SWS\_IEEE1722Tp\_91025]**{DRAFT} **Definition of API function IEEE1722Tp\_**

<span id="page-120-4"></span>**[CP\_SWS\_IEEE1722Tp\_91026]**{DRAFT} **Definition of API function IEEE1722Tp\_**

121 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-120-7"></span><span id="page-120-6"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK:Transmit request has been rejected.

<span id="page-120-0"></span>**8.4.3 Communication Functions**

*Service Name* IEEE1722Tp\_Transmit (draft)

)

*Description* Requests transmission of a PDU.

<span id="page-120-2"></span>**8.4.3.2 IEEE1722Tp\_ReleaseRxBuffer**

*Service Name* IEEE1722Tp\_ReleaseRxBuffer (draft) *Syntax* void IEEE1722Tp\_ReleaseRxBuffer (

<span id="page-120-9"></span>)

<span id="page-120-8"></span>PduIdType RxPduId

**Tags:** atp.Status=draft

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

*Description* Indication from the upper layer to release the lower layer reception buffer.

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType IEEE1722Tp\_Transmit (

<span id="page-120-5"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-120-1"></span>**8.4.3.1 IEEE1722Tp\_Transmit**

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

c*[\(FO\\_RS\\_IEEE1722\\_00001\)](#page-16-2)*

**ReleaseRxBuffer** d

*Service ID [hex]* 0x5

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

c*[\(FO\\_RS\\_IEEE1722\\_00001\)](#page-16-2)*

**Transmit** d

Module

<span id="page-121-0"></span>**8.5 Callback notifications**

<span id="page-121-1"></span>**8.5.1 IEEE1722Tp\_TxConfirmation**

*Service Name* IEEE1722Tp\_TxConfirmation (draft) *Syntax* void IEEE1722Tp\_TxConfirmation (

)

<span id="page-121-8"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

> > <span id="page-121-5"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* RxPduId ID of the PDU which is used for reception.

const PduInfoType\* PduInfoPtr

**IEEE1722Tp\_TxConfirmation** d

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

<span id="page-121-2"></span>**8.5.2 IEEE1722Tp\_RxIndication**

*Service Name* IEEE1722Tp\_RxIndication (draft) *Syntax* void IEEE1722Tp\_RxIndication (

)

c*[\(FO\\_RS\\_IEEE1722\\_00001\)](#page-16-2)*

**IEEE1722Tp\_RxIndication** d

*Service ID [hex]* 0x9

*Parameters (inout)* None

*Sync/Async* Synchronous

This is a list of functions provided for other modules.

<span id="page-121-3"></span>**[CP\_SWS\_IEEE1722Tp\_91029]**{DRAFT} **Definition of callback function**

<span id="page-121-9"></span>result E\_OK: The PDU was transmitted.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-121-4"></span>**[CP\_SWS\_IEEE1722Tp\_91030]**{DRAFT} **Definition of callback function**

5

122 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-121-7"></span><span id="page-121-6"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK:Transmission of the PDU failed.

Module

4

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-122-3"></span>**[CP\_SWS\_IEEE1722Tp\_91031]**{DRAFT} **Definition of scheduled function**

<span id="page-122-4"></span>**[CP\_SWS\_IEEE1722Tp\_91032]**{DRAFT} **Definition of scheduled function**

123 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Description* The lower layer communication interface module indicates the reception of a PDU.

**Tags:** atp.Status=draft

*Parameters (out)* None *Return value* None

*Available via* IEEE1722Tp.h

<span id="page-122-0"></span>**8.6 Scheduled functions**

<span id="page-122-1"></span>**8.6.1 IEEE1722Tp\_MainFunctionTx**

<span id="page-122-5"></span>*Service Name* IEEE1722Tp\_MainFunctionTx (draft) *Syntax* void IEEE1722Tp\_MainFunctionTx ( void )

*Description* The function issues transmission requests in polling mode **Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006\)](#page-19-1)*

*Description* The function issues reception indications in polling mode **Tags:** atp.Status=draft

c*[\(FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006\)](#page-19-1)*

**IEEE1722Tp\_MainFunctionTx** d

*Available via* SchM\_IEEE1722Tp.h

<span id="page-122-2"></span>**8.6.2 IEEE1722Tp\_MainFunctionRx**

<span id="page-122-6"></span>*Service Name* IEEE1722Tp\_MainFunctionRx (draft) *Syntax* void IEEE1722Tp\_MainFunctionRx ( void )

**IEEE1722Tp\_MainFunctionRx** d

*Available via* SchM\_IEEE1722Tp.h

*Service ID [hex]* 0xb

*Service ID [hex]* 0xa

c*[\(FO\\_RS\\_IEEE1722\\_00001\)](#page-16-2)*

Module

been configured then this callout shall be called.

API, the result indicates whether the transmission

confirms the transmission of a PDU, or the failure to

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

the current time of the PHC in an atomic operation.

**Tags:** atp.Status=draft

LSduR\_<module>.h Called after an I-PDU has been received via the TP

was successful or not.

LSduR\_<module>.h The lower layer communication interface module

LSduR\_<module>.h Requests transmission of a PDU for an immediate

LSduR\_<module>.h Indication from the upper layer to release the lower layer reception buffer.

transmit a PDU.

transmit.

function call).

<span id="page-123-0"></span>**8.7 Expected interfaces**

<span id="page-123-1"></span>**8.7.1 Mandatory interfaces**

ality of the module.

LSduR\_IEEE1722TpRxIndication

LSduR\_IEEE1722TpTxConfirmation

LSduR\_IEEE1722TpReleaseRxBuffer

<span id="page-123-2"></span>**8.7.2 Optional interfaces**

of the module.

**IEEE1722Tp** d

LSduR\_IEEE1722TpImmediate

**IEEE1722Tp** d

(draft)

(draft)

(draft)

c*()*

Transmit (draft)

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-123-4"></span>**[CP\_SWS\_IEEE1722Tp\_91035] Definition of mandatory interfaces in module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

LSduR\_IEEE1722TpTransmit (draft) LSduR\_<module>.h Requests transmission of a PDU.

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-123-3"></span>**[CP\_SWS\_IEEE1722Tp\_91034] Definition of optional interfaces in module**

EthIf\_GetCurrentTimeTuple (draft) EthIf.h Reads the current time of the timestamp clock and

124 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*API Function Header File Description*

Module

c*()*

<span id="page-124-0"></span>**8.8 Service Interfaces**

The IEEE1722Tp module does not define service interfaces.

125 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

This chapter shows explanational sequence diagrams for IEEE1722 stream handling

126 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-125-0"></span>**9 Sequence diagrams**

Module

«module» EthIf

EthIf\_ImmediateTransmit (Std\_ReturnType, PduIdType, const PduInfoType\*)

LSduR\_EthIfTxConfirmation (PduId, PduInfoType)

**Figure 9.1: IEEE1722 stream transmission**

127 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-126-0"></span>**9.1 IEEE1722 stream transmission**

«module» IEEE1722Tp

LSduR\_<CDD>Transmit(PduId, PduInfoType)

<CDD>\_TxConfirmation(PduId, PduInfoType)

IEEE1722Tp\_TxConfirmation (PduId, PduInfoType) LSduR\_IEEE1722TpTxConfirmation (PduId, PduInfoType)

<CDD>

«module» LSduR

LSduR\_IEEE1722TpImmediateTransmit (PduId, PduInfoType)

IEEE1722Tp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Module

«module» Eth

AUTOSAR CP R23-11

Eth\_ImmediateTransmit(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8, ListElemStructType\*, uint8\*, uint16)

EthIf\_TxConfirmation(CtrlIdx, TxHandleld)

Eth\_ReleaseRxBuffer (CtrlIdx, RxHandleId)

«module» EthIf

EthIf\_RxIndication(CtlrIdx, FrameType, PhysAddressPtr, DataLen, IngressTimeTuplePtr, RxHandleId)

<span id="page-127-0"></span>**9.2 IEEE1722 stream reception**

«module» IEEE1722Tp

<CDD>\_RxIndication(PduIdType, const PduInfoType)

LSduR\_<CDD>ReleaseRxBuffer(PduIdType)

opt

[Pdu.KeepLocalPduBuffer==TRUE]

<CDD> «module»

«module» LSduR

> LSduR\_<User:Lo>RxIndication (PduIdType, const PduInfoType)

> > EthIf\_ReleaseRxBuffer (PduIdType)

**Figure 9.2: IEEE1722 stream reception**

128 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_ReleaseRxBuffer (PduIdType)

LSduR\_IEEE1722TpReleaseBuffer (PduIdType)

IEEE1722Tp\_RxIndication (PduIdType, const PduInfoType\*)

LSduR\_<User:Lo>RxIndication (PduIdType, const PduInfoType) Module

Ingress queue handler

AUTOSAR CP R23-11

Check for available Ethernet frames()

Eth

<span id="page-128-0"></span>**10 Configuration specification**

<MODULE\_ABBREVIATION>.

<span id="page-128-1"></span>**10.1 How to read this chapter**

<span id="page-128-2"></span>**10.2 Containers and configuration parameters**

IEEE1722Tp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

of the parameters describe Chapter [7](#page-25-0) and Chapter [8.](#page-75-0)

**SWS Item [ECUC\_IEEE1722Tp\_00001]**

**Description** Configuration of the IEEE1722Tp module.

**Module Name** IEEE1722Tp

**Post-Build Variant Support** true

ULE\_ABBREVIATION>.

SWS\_BSWGeneral.

<span id="page-128-3"></span>**10.2.1 IEEE1722Tp**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-128-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-128-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-189-0) specifies published information of the module <MOD-

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

+container

+container

<span id="page-128-4"></span>**Figure 10.1: IEEE1722Tp**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

129 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpGeneral: EcucParamConfContainerDef

IEEE1722TpConfig: EcucParamConfContainerDef

intend to leave Chapter [10.1](#page-128-1) in the specification to guarantee comprehension.

Module

containers of the AUTOSAR IEEE1722Tp module.

IEEE1722TpMainFunctionTxPeriod: EcucFloatParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> > +reference

IEEE1722TpMainFunctionTxPartitionRef: EcucReferenceDef

> IEEE1722TpMainFunctionRxPartitionRef: EcucReferenceDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

IEEE1722TpMainFunctionRxPeriod: EcucFloatParamDef

min = 0 max = INF

min = 0 max = INF

+parameter

<span id="page-129-1"></span>**Figure 10.2: IEEE1722TpGeneral**

130 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+parameter

+reference

**Included Containers**

<span id="page-129-0"></span>**10.2.2 IEEE1722TpGeneral**

IEEE1722Tp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpGeneral: EcucParamConfContainerDef

+container

**Container Name Multiplicity Scope / Dependency**

[IEEE1722TpConfig](#page-133-1) 1 This container contains the configuration parameters and sub

[IEEE1722TpGeneral](#page-129-1) 1 Specifies the general configuration parameters of the

IEEE1722TpDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+subContainer

+subContainer

**SWS Item [ECUC\_IEEE1722Tp\_00002]**

**Container Name** IEEE1722TpGeneral **Parent Container** [IEEE1722Tp](#page-128-4)

**Configuration Parameters**

IEEE1722TpVersionInfoApi: EcucBooleanParamDef defaultValue = false

IEEE1722TpMainFunctionTx: EcucParamConfContainerDef

IEEE1722TpMainFunctionRx: EcucParamConfContainerDef

**Description** Specifies the general configuration parameters of the IEEE1722Tp. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

IEEE1722Tp.

Module

**SWS Item [ECUC\_IEEE1722Tp\_00003] Parameter Name** IEEE1722TpDevErrorDetect **Parent Container** [IEEE1722TpGeneral](#page-129-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IEEE1722Tp\_00004] Parameter Name** IEEE1722TpVersionInfoApi **Parent Container** [IEEE1722TpGeneral](#page-129-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

**Description** If true the IEEE1722Tp\_GetVersionInfo API is available. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00104] Container Name** IEEE1722TpMainFunctionRx

**Description** Defines the IEEE1722TpMainFunctionRx.

**Parent Container** [IEEE1722TpGeneral](#page-129-1)

<span id="page-130-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[IEEE1722TpMainFunctionRx](#page-130-1) 1 Defines the IEEE1722TpMainFunctionRx.

[IEEE1722TpMainFunctionTx](#page-131-1) 1 Defines the IEEE1722TpMainFunctionTx.

**Tags:** atp.Status=draft

131 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

<span id="page-130-1"></span>**Tags:** atp.Status=draft

Module

**SWS Item [ECUC\_IEEE1722Tp\_00102] Parameter Name** IEEE1722TpMainFunctionRxPeriod **Parent Container** [IEEE1722TpMainFunctionRx](#page-130-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_IEEE1722Tp\_00106]**

**Parent Container** [IEEE1722TpMainFunctionRx](#page-130-1)

**Type** Reference to EcucPartition

**SWS Item [ECUC\_IEEE1722Tp\_00103] Container Name** IEEE1722TpMainFunctionTx **Parent Container** [IEEE1722TpGeneral](#page-129-1)

**SWS Item [ECUC\_IEEE1722Tp\_00097] Parameter Name** IEEE1722TpMainFunctionTxPeriod **Parent Container** [IEEE1722TpMainFunctionTx](#page-131-1)

**Description** Defines the IEEE1722TpMainFunctionTx.

<span id="page-131-1"></span>**Tags:** atp.Status=draft

**Parameter Name** IEEE1722TpMainFunctionRxPartitionRef

**Description** Specifies the period of the Rx main function IEEE1722Tp\_MainFunctionRx in seconds.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Reference to EcucPartition, where the IEEE1722Tp\_MainFunctionRx is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

132 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-131-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Module

4 **Description** Specifies the period of the Tx main function IEEE1722Tp\_MainFunctionTx in seconds.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Reference to EcucPartition, where the IEEE1722Tp\_MainFunctionTx is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

133 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_IEEE1722Tp\_00105]**

**Parent Container** [IEEE1722TpMainFunctionTx](#page-131-1)

**Type** Reference to EcucPartition

**Parameter Name** IEEE1722TpMainFunctionTxPartitionRef

**Type** EcucFloatParamDef

Module

<span id="page-133-0"></span>**10.2.3 IEEE1722TpConfig**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

**SWS Item [ECUC\_IEEE1722Tp\_00005]**

**Container Name** IEEE1722TpConfig **Parent Container** [IEEE1722Tp](#page-128-4)

**Configuration Parameters**

**Included Containers**

+subContainer

IEEE1722TpLowerLayerTxPduPoolEntry: EcucParamConfContainerDef

IEEE1722TpLowerLayerRxPduPoolEntry: EcucParamConfContainerDef

<span id="page-133-1"></span>**Figure 10.3: IEEE1722TpConfig**

**Description** This container contains the configuration parameters and sub containers of the AUTOSAR IEEE1722Tp module.

[IEEE1722TpLowerLayerPduPool](#page-134-1) 1..\* Each container defines one lower layer Pdu pool (either for Tx or

134 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

transport shall be done. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

[IEEE1722TpStream](#page-138-0) 1..\* Definition of an IEEE1722Tp stream.

**Container Name Multiplicity Scope / Dependency**

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

IEEE1722Tp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpConfig: EcucParamConfContainerDef

+container

+subContainer

IEEE1722TpLowerLayerPduPool: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Module

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IEEE1722TpLowerLayerTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

IEEE1722TpLowerLayerTxPduId: EcucIntegerParamDef

IEEE1722TpLowerLayerRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpLowerLayerRxPduId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+parameter

+reference

+parameter

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

Rx). Each Stream then may select over which Pdu pool their

<span id="page-134-0"></span>**10.2.3.1 IEEE1722Tp Lower Layer Pdu configuration**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00025]**

**Post-Build Variant Multiplicity** false

**Container Name** IEEE1722TpLowerLayerTxPduPoolEntry **Parent Container** [IEEE1722TpLowerLayerPduPool](#page-134-1)

module.

**Description** Each container defines one lower layer Pdu pool (either for Tx or Rx). Each Stream

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

<span id="page-134-1"></span>then may select over which Pdu pool their transport shall be done.

from the lower layer.

to the lower layer.

<span id="page-134-2"></span>• LISTELEM\_PTR • ETHERNET\_MAC\_64 **Tags:** atp.Status=draft

direction to be used for the transport of Tx Pdus to the lower layer.

This container is only required if at least one stream is produced by the IEEE1722Tp

**Description** This container defines one entry in the IEEE1722TpLowerLayerPduPool for Tx

**Link time** –

5

135 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Supported MetaData entries:

• LISTELEM\_PTR • ETHERNET\_MAC\_64 **Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

Supported MetaData entry: • TIMETUPLE\_TYPE\_PTR **Tags:** atp.Status=draft

by the IEEE1722Tp module. Supported MetaData entries:

0..\* This container defines one entry in the IEEE1722TpLowerLayer

consumed by the IEEE1722Tp module.

0..\* This container defines one entry in the IEEE1722TpLowerLayer

PduPool for Rx direction to be used for the transport of Rx Pdus

PduPool for Tx direction to be used for the transport of Tx Pdus

This container is only required if at least one stream is produced

This container is only required if at least one stream is

**Pre-compile time** X All Variants

**SWS Item [ECUC\_IEEE1722Tp\_00031] Container Name** IEEE1722TpLowerLayerPduPool

**Parent Container** [IEEE1722TpConfig](#page-133-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

[IEEE1722TpLowerLayerRxPdu](#page-135-0)

[IEEE1722TpLowerLayerTxPdu](#page-134-2)

**Included Containers**

[PoolEntry](#page-135-0)

[PoolEntry](#page-134-2)

Module

<span id="page-135-1"></span>4

**Post-build time** –

**Description** Definition of the Handle Pdu Id used by the lower layer for Tx Pdu confirmation.

**Link time** –

**Post-build time** –

**Description** Reference to the EcuC Pdu used for the transport of Tx Pdu to the lower layer.

<span id="page-135-0"></span>5

136 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

withAuto = true

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00026] Parameter Name** IEEE1722TpLowerLayerTxPduRef **Parent Container** [IEEE1722TpLowerLayerTxPduPoolEntry](#page-134-2)

**SWS Item [ECUC\_IEEE1722Tp\_00028]**

**Container Name** IEEE1722TpLowerLayerRxPduPoolEntry **Parent Container** [IEEE1722TpLowerLayerPduPool](#page-134-1)

**SWS Item [ECUC\_IEEE1722Tp\_00027] Parameter Name** IEEE1722TpLowerLayerTxPduId **Parent Container** [IEEE1722TpLowerLayerTxPduPoolEntry](#page-134-2) Module

4

direction to be used for the transport of Rx Pdus from the lower layer.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This container is only required if at least one stream is consumed by the IEEE1722Tp

**Description** This container defines one entry in the IEEE1722TpLowerLayerPduPool for Rx

**Link time** –

**Post-build time** –

**Description** Definition of the Handle Pdu Id used by the lower layer for Rx Pdu indication.

**Description** Reference to the EcuC Pdu used for the transport of Rx Pdu from the lower layer.

137 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-136-0"></span>**Tags:** atp.Status=draft

withAuto = true

**Tags:** atp.Status=draft

Supported MetaData entry: • TIMETUPLE\_TYPE\_PTR **Tags:** atp.Status=draft

module.

**SWS Item [ECUC\_IEEE1722Tp\_00030] Parameter Name** IEEE1722TpLowerLayerRxPduId **Parent Container** [IEEE1722TpLowerLayerRxPduPoolEntry](#page-135-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00029] Parameter Name** IEEE1722TpLowerLayerRxPduRef **Parent Container** [IEEE1722TpLowerLayerRxPduPoolEntry](#page-135-0)

**Configuration Parameters**

Module

IEEE1722TpLowerLayerPduPool: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

IEEE1722TpStreamTxQueueSize: EcucIntegerParamDef

IEEE1722TpUpperLayerRxPduPoolEntry: EcucParamConfContainerDef

IEEE1722TpStreamRxQueueSize: EcucIntegerParamDef

IEEE1722TpUpperLayerTxPduPoolEntry: EcucParamConfContainerDef

IEEE1722TpStreamLowerLayerPduPoolRef: EcucReferenceDef

> StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* EthIfClkUnit: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 255

min = 0 max = 255

+parameter

**Figure 10.4: IEEE1722TpStream**

138 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+parameter

+subContainer

+subContainer

<span id="page-137-0"></span>**10.2.4 IEEE1722Tp stream configuration**

upperMultiplicity = \* IEEE1722TpStreamIdUniquePart:

+parameter

+parameter

+subContainer

+parameter

+parameter

EcucIntegerParamDef

IEEE1722TpStreamIndex: EcucIntegerParamDef

IEEE1722TpStreamMaxTransitTime: EcucFloatParamDef

IEEE1722TpEthIfClkUnitRef: EcucReferenceDef requiresSymbolicNameValue = true

IEEE1722TpStbMSynchronizedTimeBaseRef: EcucReferenceDef requiresSymbolicNameValue = true

IEEE1722TpStreamIdMacAddress: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

+reference

+subContainer

min = 0 max = 65535

min = 0 max = 65535 withAuto = true symbolicNameValue = true

maxLength = 17 minLength = 17 lowerMultiplicity = 0 upperMultiplicity = 1 IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamTxQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamRxQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+choice

+choice

+reference

+reference

IEEE1722TpConfig: EcucParamConfContainerDef

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1

+subContainer

IEEE1722TpStreamDirection: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

Module

**SWS Item [ECUC\_IEEE1722Tp\_00006]**

**SWS Item [ECUC\_IEEE1722Tp\_00008] Parameter Name** IEEE1722TpStreamIdMacAddress

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Type** EcucStringParamDef

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Description** Definition of an IEEE1722Tp stream.

<span id="page-138-0"></span>**Tags:** atp.Status=draft

**Description** Definition of the MAC address part of the Stream Id.

<span id="page-138-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

139 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Container Name** IEEE1722TpStream **Parent Container** [IEEE1722TpConfig](#page-133-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00007] Parameter Name** IEEE1722TpStreamIdUniquePart

**Description** Definition of the unique ID part of the Stream Id.

<span id="page-138-2"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

Module

This value is NOT related to the stream id combined out of IEEE1722TpStreamId

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**SWS Item [ECUC\_IEEE1722Tp\_00091] Parameter Name** IEEE1722TpStreamIndex **Parent Container** [IEEE1722TpStream](#page-138-0)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00039] Parameter Name** IEEE1722TpStreamVersion **Parent Container** [IEEE1722TpStream](#page-138-0)

**Description** Definition of the stream version.

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00033] Parameter Name** IEEE1722TpStreamMaxTransitTime

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Description** Definition of the Handle Index to identify this stream for API access in the

UniquePart and IEEE1722TpStreamIdMacAddress.

<span id="page-139-2"></span>communication stack.

**Tags:** atp.Status=draft

<span id="page-139-1"></span>withAuto = true

**Description** Definition of the max transit time for the stream.

Value in seconds. **Tags:** atp.Status=draft

<span id="page-139-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

140 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

Module

<span id="page-140-1"></span>4

**Description** Reference to the EthIfClkUnit from which the current synchronized time could be

**Link time** –

**Post-build time** –

**Description** Reference to the StbMSynchronizedTimeBase from which the current synchronized

**Link time** –

**Post-build time** –

**Description** Reference to one Pdu collection for the transport towards/from the lower layer.

141 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

retrieved (e.g. determine avtp timestamp for transmission).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-140-0"></span>time could be retrieved (e.g. determine avtp timestamp for transmission).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00032]**

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Parameter Name** IEEE1722TpStreamLowerLayerPduPoolRef

**Type** Reference to [IEEE1722TpLowerLayerPduPool](#page-134-1)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00100]**

**Parent Container** [IEEE1722TpStream](#page-138-0)

**SWS Item [ECUC\_IEEE1722Tp\_00101] Parameter Name** IEEE1722TpEthIfClkUnitRef

**Type** Symbolic name reference to EthIfClkUnit

**Parameter Name** IEEE1722TpStbMSynchronizedTimeBaseRef

**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Post-build time** X VARIANT-POST-BUILD

Module

IEEE1722TpStreamTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamTxPduId: EcucIntegerParamDef

IEEE1722TpStreamRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamRxPduId: EcucIntegerParamDef

IEEE1722TpLowerLayerPduPool: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> IEEE1722TpLowerLayerRxPduPoolEntry: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+parameter

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

**Included Containers**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Container Name Multiplicity Scope / Dependency**

<span id="page-141-0"></span>**10.2.4.1 IEEE1722Tp Upper Layer Pdu configuration**

[IEEE1722TpStreamDirection](#page-142-0) 1 Choice of the IEEE1722 stream direction, either Tx or Rx is

[IEEE1722TpStreamSubtype](#page-148-1) 1 Choice of the IEEE1722 stream subtype.

IEEE1722TpUpperLayerTxPduPoolEntry: EcucParamConfContainerDef

> IEEE1722TpStreamTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamDirection: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+choice

IEEE1722TpUpperLayerRxPduPoolEntry: EcucParamConfContainerDef

IEEE1722TpStreamRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

IEEE1722TpStreamLowerLayerPduPoolRef: EcucReferenceDef

> IEEE1722TpLowerLayerTxPduPoolEntry: EcucParamConfContainerDef

+subContainer

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.5: IEEE1722TpStreamPdus**

142 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

configurable.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

+reference

+parameter

Module

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

**SWS Item [ECUC\_IEEE1722Tp\_00107] Choice Container Name** IEEE1722TpStreamDirection

**SWS Item [ECUC\_IEEE1722Tp\_00108] Container Name** IEEE1722TpStreamTx **Parent Container** [IEEE1722TpStreamDirection](#page-142-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

[IEEE1722TpUpperLayerTxPdu](#page-143-0)

**Included Containers**

[PoolEntry](#page-143-0)

**Description** Choice of the IEEE1722 stream direction, either Tx or Rx is configurable.

[IEEE1722TpStreamRx](#page-144-0) 0..1 This container defines exclusive parameters for Tx direction.

[IEEE1722TpStreamTx](#page-142-1) 0..1 This container defines exclusive parameters for Tx direction.

**Tags:** atp.Status=draft

<span id="page-142-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

from the upper layer.

Supported MetaData entries:

0..\* This container defines one entry in the IEEE1722TpUpperLayer

IEEE1722Tp module and is not an ACF stream.

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_TX\_IEC68133\_PTR

• IEEE1722TP\_TX\_AAF\_PCM\_PTR • IEEE1722TP\_TX\_AAF\_AES3\_PTR • IEEE1722TP\_TX\_RVF\_PTR • IEEE1722TP\_TX\_CRF\_PTR

**Tags:** atp.Status=draft

143 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR

PduPool for Tx direction to be used for the transport of Tx Pdus

This container is only required if the stream is produced by the

**Link time** –

**Post-build time** –

[IEEE1722TpStreamTxQueue](#page-146-1) 0..1 Definition of an IEEE1722Tp stream Tx queue.

<span id="page-142-0"></span>**Tags:** atp.Status=draft

**Description** This container defines exclusive parameters for Tx direction. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Container Choices**

Module

**SWS Item [ECUC\_IEEE1722Tp\_00023]**

**Parent Container** [IEEE1722TpStreamTx](#page-142-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00020] Parameter Name** IEEE1722TpStreamTxPduId

**Parent Container** [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** IEEE1722TpUpperLayerTxPduPoolEntry

**Description** This container defines one entry in the IEEE1722TpUpperLayerPduPool for Tx

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_TX\_IEC68133\_PTR

• IEEE1722TP\_TX\_AAF\_PCM\_PTR • IEEE1722TP\_TX\_AAF\_AES3\_PTR • IEEE1722TP\_TX\_RVF\_PTR • IEEE1722TP\_TX\_CRF\_PTR

**Link time** –

**Post-build time** –

**Description** Definition of the Handle Pdu Id used by the upper layer for Tx Pdu confirmation.

**Link time** –

**Post-build time** –

144 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

and is not an ACF stream. Supported MetaData entries:

**Tags:** atp.Status=draft

<span id="page-143-1"></span>**Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-143-0"></span>direction to be used for the transport of Tx Pdus from the upper layer.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This container is only required if the stream is produced by the IEEE1722Tp module

Module

**SWS Item [ECUC\_IEEE1722Tp\_00019] Parameter Name** IEEE1722TpStreamTxPduRef

**Multiplicity** 1

**Post-Build Variant Value** true

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

[IEEE1722TpUpperLayerRxPdu](#page-145-0)

**Included Containers**

[PoolEntry](#page-145-0)

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00109] Container Name** IEEE1722TpStreamRx **Parent Container** [IEEE1722TpStreamDirection](#page-142-0)

**Parent Container** [IEEE1722TpUpperLayerTxPduPoolEntry](#page-143-0)

layer.

**Tags:** atp.Status=draft

**Description** This container defines exclusive parameters for Tx direction. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the EcuC Pdu used for the transport of Tx stream Pdu from the upper

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-0"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

Pdus to the upper layer.

5

145 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Supported MetaData entries:

0..\* This container defines one entry in the IEEE1722TpUpperLayer

IEEE1722Tp module and is not an ACF stream.

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_RX\_IEC68133\_PTR

• IEEE1722TP\_RX\_AAF\_PCM\_PTR • IEEE1722TP\_RX\_AAF\_AES3\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR

RxPduPool for Rx direction to be used for the transport of Rx

This container is only required if the stream is consumed by the

5

**Link time** –

**Post-build time** –

[IEEE1722TpStreamRxQueue](#page-147-1) 0..1 Definition of an IEEE1722Tp stream Rx queue.

Module

4

4

**Description** This container defines one entry in the IEEE1722TpUpperLayerRxPduPool for Rx

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_RX\_IEC68133\_PTR

• IEEE1722TP\_RX\_AAF\_PCM\_PTR • IEEE1722TP\_RX\_AAF\_AES3\_PTR • IEEE1722TP\_RX\_RVF\_PTR • IEEE1722TP\_RX\_CRF\_PTR

**Link time** –

**Post-build time** –

**Description** Definition of the Handle Pdu Id used by the upper layer for Rx Pdu indication.

and is not an ACF stream. Supported MetaData entries:

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

• IEEE1722TP\_RX\_RVF\_PTR • IEEE1722TP\_RX\_CRF\_PTR

<span id="page-145-0"></span>**Tags:** atp.Status=draft

direction to be used for the transport of Rx Pdus to the upper layer.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR

**Pre-compile time** X All Variants

This container is only required if the stream is consumed by the IEEE1722Tp module

<span id="page-145-1"></span>This handle Id is only required if the stream is consumed by the IEEE1722Tp module.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

146 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00024]**

**Parent Container** [IEEE1722TpStreamRx](#page-144-0)

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_IEEE1722Tp\_00022] Parameter Name** IEEE1722TpStreamRxPduId

**Parent Container** [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0)

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Configuration Parameters**

**Container Name** IEEE1722TpUpperLayerRxPduPoolEntry

**Included Containers**

Module

4

**Description** Reference to the EcuC Pdu used for the transport of Rx stream Pdu to the upper layer.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Definition of the queue size for the stream Tx queue. The queue is configured in number of to be queued elements.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

147 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Link time** X VARIANT-LINK-TIME

withAuto = true

**Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-146-0"></span>**10.2.4.2 IEEE1722TpStreamTxQueue**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Configuration Parameters**

**SWS Item [ECUC\_IEEE1722Tp\_00017] Container Name** IEEE1722TpStreamTxQueue **Parent Container** [IEEE1722TpStreamTx](#page-142-1)

**SWS Item [ECUC\_IEEE1722Tp\_00018] Parameter Name** IEEE1722TpStreamTxQueueSize **Parent Container** [IEEE1722TpStreamTxQueue](#page-146-1)

**Type** EcucIntegerParamDef

**Description** Definition of an IEEE1722Tp stream Tx queue.

<span id="page-146-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_IEEE1722Tp\_00021] Parameter Name** IEEE1722TpStreamRxPduRef

**Parent Container** [IEEE1722TpUpperLayerRxPduPoolEntry](#page-145-0)

Module

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

148 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Link time** –

**Post-build time** –

**Description** Definition of the queue size for the stream Rx queue. The queue is configured in number of to be queued elements.

**Scope / Dependency** scope: local

<span id="page-147-0"></span>**10.2.4.3 IEEE1722TpStreamRxQueue**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Configuration Parameters**

**SWS Item [ECUC\_IEEE1722Tp\_00035] Container Name** IEEE1722TpStreamRxQueue **Parent Container** [IEEE1722TpStreamRx](#page-144-0)

**SWS Item [ECUC\_IEEE1722Tp\_00037] Parameter Name** IEEE1722TpStreamRxQueueSize **Parent Container** [IEEE1722TpStreamRxQueue](#page-147-1)

**Type** EcucIntegerParamDef

**Description** Definition of an IEEE1722Tp stream Rx queue.

<span id="page-147-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**No Included Containers**

**Post-build time** X VARIANT-POST-BUILD

Module

IEEE1722TpStreamAAF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamRVF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-148-0"></span>**10.2.4.4 IEEE1722TpStreamSubtype**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item [ECUC\_IEEE1722Tp\_00009] Choice Container Name** IEEE1722TpStreamSubtype

**Description** Choice of the IEEE1722 stream subtype.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [IEEE1722TpStream](#page-138-0)

**Container Choices**

+subContainer

IEEE1722TpStreamCRF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7

min = 0 max = 65535

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

maxLength = 17 minLength = 17 lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamVersion: EcucIntegerParamDef

IEEE1722TpStreamIdUniquePart: EcucIntegerParamDef

IEEE1722TpStreamIndex: EcucIntegerParamDef

IEEE1722TpStreamIdMacAddress: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

+choice

+choice

IEEE1722TpStreamIIDC: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

+choice

**Tags:** atp.Status=draft

<span id="page-148-1"></span>IEEE1722TpStreamACF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: IEEE1722TpStreamSubtype**

[IEEE1722TpStreamAAF](#page-156-0) 0..1 Definition of an IEEE1722 AVTP Audio Format (AAF) stream.

[IEEE1722TpStreamACF](#page-172-1) 0..1 Definition of an IEEE1722 AVTP Control Format (ACF) stream.

5

149 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Module

4

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

AVTP) stream. **Tags:** atp.Status=draft

[IEEE1722TpStreamCRF](#page-150-1) 0..1 Definition of an IEEE1722 Clock Reference Format (CRF) stream.

[IEEE1722TpStreamIIDC](#page-163-0) 0..1 Definition of an IEEE1722 61883\_IIDC (IEC 61883/IIDC over

[IEEE1722TpStreamRVF](#page-166-1) 0..1 Definition of an IEEE1722 Raw Video Format (RVF) stream.

150 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

Module

USER: EcucEnumerationLiteralDef

AUDIO\_SAMPLE: EcucEnumerationLiteralDef

VIDEO\_FRAME: EcucEnumerationLiteralDef

VIDEO\_LINE: EcucEnumerationLiteralDef

MACHINE\_CYCLE: EcucEnumerationLiteralDef

PULL\_1\_0: EcucEnumerationLiteralDef

PULL\_1\_1\_001: EcucEnumerationLiteralDef

PULL\_1\_001: EcucEnumerationLiteralDef

PULL\_24\_25: EcucEnumerationLiteralDef

PULL\_25\_24: EcucEnumerationLiteralDef

PULL\_1\_8: EcucEnumerationLiteralDef

<span id="page-150-0"></span>**10.2.4.5 IEEE1722TpStreamCRF**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IEEE1722TpStreamCRF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

IEEE1722TpStreamCrfFrameSync: EcucBooleanParamDef

IEEE1722TpStreamCrfType: EcucEnumerationParamDef

+parameter

+parameter

+parameter

IEEE1722TpStreamCrfPull: EcucEnumerationParamDef +literal

+literal

+literal

+literal

+literal

+literal

+literal +literal

+literal

+literal

+literal

IEEE1722TpStreamCrfBaseFrequency: EcucIntegerParamDef

IEEE1722TpStreamCrfTimestampInterval: EcucIntegerParamDef

**Figure 10.7: IEEE1722TpStreamCRF**

151 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

min = 0 max = 536870911

<span id="page-150-1"></span>min = 0 max = 65535

**Description** Definition of an IEEE1722 Clock Reference Format (CRF) stream. **Tags:** atp.Status=draft

+parameter

**SWS Item [ECUC\_IEEE1722Tp\_00010] Container Name** IEEE1722TpStreamCRF **Parent Container** [IEEE1722TpStreamSubtype](#page-148-1)

**Configuration Parameters**

+parameter

Module

**SWS Item [ECUC\_IEEE1722Tp\_00042]**

**Parent Container** [IEEE1722TpStreamCRF](#page-150-1)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00038] Parameter Name** IEEE1722TpStreamCrfFrameSync

**Description** Defines the CRF stream frame sync (fs). true = 1 false = 0

**Tags:** atp.Status=draft

<span id="page-151-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamCRF](#page-150-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IEEE1722Tp\_00041] Parameter Name** IEEE1722TpStreamCrfPull **Parent Container** [IEEE1722TpStreamCRF](#page-150-1)

**Type** EcucEnumerationParamDef

**Description** Definition of the CRF stream pull value.

**Value Configuration Class**

**Parameter Name** IEEE1722TpStreamCrfBaseFrequency

**Description** Definition of the CRF stream base frequency. This is defined in Hz. **Tags:** atp.Status=draft

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PULL\_1\_0 value=0x00, Multiply base\_frequency field by 1.0

PULL\_1\_001 value=0x02, Multiply base\_frequency field by 1.001

PULL\_1\_1\_001 value=0x01, Multiply base\_frequency field by 1/ 1.001

5

152 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-151-1"></span>Module

PULL\_1\_8 value=0x05, Multiply base\_frequency field by 1/8

PULL\_24\_25 value=0x03, Multiply base\_frequency field by 24/ 25

PULL\_25\_24 value=0x04, Multiply base\_frequency field by 25/ 24

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AUDIO\_SAMPLE value=0x01, CRF\_AUDIO\_SAMPLE, Audio

USER value=0x00, CRF\_USER, User specified

5

153 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

MACHINE\_CYCLE value=0x04, CRF\_MACHINE\_CYCLE, Machine cycle timestamp **Tags:** atp.Status=draft

<span id="page-152-0"></span>sample timestamp **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-152-1"></span>**Tags:** atp.Status=draft

4

**Description** Definition of the CRF stream timestamp interval. This is defined as multiple of base

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Range**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00040] Parameter Name** IEEE1722TpStreamCrfType **Parent Container** [IEEE1722TpStreamCRF](#page-150-1)

**Description** Definition of the CRF stream type.

**Type** EcucEnumerationParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00058]**

**Parent Container** [IEEE1722TpStreamCRF](#page-150-1)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamCrfTimestampInterval

frequency.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Value Configuration Class**

Module

VIDEO\_FRAME value=0x02, CRF\_VIDEO\_FRAME, Video frame sync timestamp **Tags:** atp.Status=draft

VIDEO\_LINE value=0x03, CRF\_VIDEO\_LINE, Video line sync timestamp

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

4

The configuration of AAF depends whether the [IEEE1722TpStreamAafFormat](#page-159-0) de-

154 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-153-0"></span>**10.2.4.6 IEEE1722TpStreamAAF**

fines a PCM or an AES3 format.

**Value Configuration Class**

**No Included Containers**

Module

USER: EcucEnumerationLiteralDef

FLOAT\_32BIT: EcucEnumerationLiteralDef

INT\_32BIT: EcucEnumerationLiteralDef

INT\_24BIT: EcucEnumerationLiteralDef

INT\_16BIT: EcucEnumerationLiteralDef

AES3\_32BIT: EcucEnumerationLiteralDef

R\_8kHz: EcucEnumerationLiteralDef

R\_USER: EcucEnumerationLiteralDef

R\_16kHz: EcucEnumerationLiteralDef

R\_32kHz: EcucEnumerationLiteralDef

R\_44\_1kHz: EcucEnumerationLiteralDef

R\_48kHz: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

R\_88\_2kHz: EcucEnumerationLiteralDef

R\_96kHz: EcucEnumerationLiteralDef

R\_176\_4kHz: EcucEnumerationLiteralDef

R\_192kHz: EcucEnumerationLiteralDef

R\_24kHz: EcucEnumerationLiteralDef

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IEEE1722TpStreamAafFormat: EcucEnumerationParamDef

+literal

+literal

+literal

+literal

+literal

+literal

IEEE1722TpStreamAafPcmNominalSampleRate: EcucEnumerationParamDef

IEEE1722TpStreamAafSparseTimestamp: EcucBooleanParamDef

IEEE1722TpStreamAafEventDefault: EcucIntegerParamDef

IEEE1722TpStreamAafPcmChannelsPerFrame: EcucIntegerParamDef

> IEEE1722TpStreamAafPcmBitDepth: EcucIntegerParamDef

**Figure 10.8: IEEE1722TpStreamAAF with PCM**

155 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

min = 0 max = 1023 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 15 defaultValue = 0

+parameter

+parameter

+parameter

+parameter

IEEE1722TpStreamAAF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

Module

USER: EcucEnumerationLiteralDef FLOAT\_32BIT: EcucEnumerationLiteralDef INT\_32BIT: EcucEnumerationLiteralDef INT\_24BIT: EcucEnumerationLiteralDef INT\_16BIT: EcucEnumerationLiteralDef AES3\_32BIT: EcucEnumerationLiteralDef

> min = 0 max = 15 defaultValue = 0

IEEE1722TpStreamAafAes3DataTypeL: EcucIntegerParamDef

UNSPECIFIED: EcucEnumerationLiteralDef PCM: EcucEnumerationLiteralDef SMPTE338: EcucEnumerationLiteralDef IEC61937: EcucEnumerationLiteralDef

VENDOR: EcucEnumerationLiteralDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+parameter

EcucBooleanParamDef IEEE1722TpStreamAafEventDefault:

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamAafFormat: EcucEnumerationParamDef

IEEE1722TpStreamAafSparseTimestamp:

IEEE1722TpStreamAafAes3StreamsPerFrame: EcucIntegerParamDef

IEEE1722TpStreamAafAes3NominalFrameRate: EcucEnumerationParamDef

+parameter +literal

IEEE1722TpStreamAafAes3DataTypeH: EcucIntegerParamDef

**Figure 10.9: IEEE1722TpStreamAAF with AES3**

156 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStreamAafAes3DataTypeRef: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 1023 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamAAF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+subContainer

Module

AUTOSAR CP R23-11

EcucIntegerParamDef

R\_8kHz: EcucEnumerationLiteralDef R\_16kHz: EcucEnumerationLiteralDef R\_32kHz: EcucEnumerationLiteralDef R\_44\_1kHz: EcucEnumerationLiteralDef R\_48kHz: EcucEnumerationLiteralDef R\_88\_2kHz: EcucEnumerationLiteralDef R\_96kHz: EcucEnumerationLiteralDef R\_176\_4kHz: EcucEnumerationLiteralDef R\_192kHz: EcucEnumerationLiteralDef R\_24kHz: EcucEnumerationLiteralDef

R\_USER: EcucEnumerationLiteralDef

**SWS Item [ECUC\_IEEE1722Tp\_00011] Container Name** IEEE1722TpStreamAAF **Parent Container** [IEEE1722TpStreamSubtype](#page-148-1)

**SWS Item [ECUC\_IEEE1722Tp\_00049]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamAafAes3DataTypeH

**Configuration Parameters**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00063]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamAafAes3DataTypeL

**Description** Definition of the AAF AES3 aes3\_data\_type\_l default value. **Tags:** atp.Status=draft

**Description** Definition of an IEEE1722 AVTP Audio Format (AAF) stream. **Tags:** atp.Status=draft

**Description** Definition of the AAF AES3 aes3\_data\_type\_h default value. **Tags:** atp.Status=draft

<span id="page-156-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

157 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-156-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-156-0"></span>Module

IEC61937 value=0x3, Data type reference is IEC 61937-2

SMPTE338 value=0x2, Data type reference is SMPTE ST 338

VENDOR value=0x4, Data type reference is defined by vendor

PCM value=0x1, Data type is PCM

UNSPECIFIED value=0x0, Data type not specified

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

R\_16kHz value=0x2, 16 kHz

R\_176\_4kHz value=0x8, 176.4 kHz

R\_192kHz value=0x9, 192 kHz

R\_24kHz value=0xA, 24 kHz

5

158 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Link time** –

**Post-build time** –

<span id="page-157-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-157-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_IEEE1722Tp\_00062]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range**

**SWS Item [ECUC\_IEEE1722Tp\_00060]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucEnumerationParamDef

**Parameter Name** IEEE1722TpStreamAafAes3NominalFrameRate

**Description** Definition of the AAF AES3 stream nominal frame rate (nfr). **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parameter Name** IEEE1722TpStreamAafAes3DataTypeRef

**Description** Definition of the AAF AES3 stream aes3\_data\_type reference (aes3\_dt\_ref).

**Tags:** atp.Status=draft

Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-158-0"></span>**Tags:** atp.Status=draft

4

R\_32kHz value=0x3, 32 kHz

R\_44\_1kHz value=0x4, 44.1 kHz

R\_48kHz value=0x5, 48 kHz

R\_88\_2kHz value=0x6, 88.2 kHz

R\_8kHz value=0x1, 8 kHz

R\_96kHz value=0x7, 96 kHz

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

159 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00061]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamAafAes3StreamsPerFrame

**Description** Definition of the AAF AES3 stream streams\_per\_frame. **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

R\_USER value=0x0, User specified

Module

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AES3\_32BIT value=0x05, AES3\_32BIT, 32-bit AES3 format, AES3

FLOAT\_32BIT value=0x01, FLOAT\_32BIT, 32bit floating, PCM

INT\_16BIT value=0x04, INT\_16BIT, 16 bit integer, PCM

INT\_24BIT value=0x03, INT\_24BIT, 24 bit integer, PCM

INT\_32BIT value=0x02, INT\_32BIT, 32bit integer, PCM

USER value=0x00, USER, user specific, PCM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-159-2"></span>5

160 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-159-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_IEEE1722Tp\_00048] Parameter Name** IEEE1722TpStreamAafEventDefault

**Description** Definition of the AAF stream event (evt) default value. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00047] Parameter Name** IEEE1722TpStreamAafPcmBitDepth

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_IEEE1722Tp\_00043] Parameter Name** IEEE1722TpStreamAafFormat **Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucEnumerationParamDef

**Description** Definition of the AAF stream format.

**Tags:** atp.Status=draft

<span id="page-159-1"></span>Module

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-160-1"></span>e.g. 1: mono, 2: stereo, 8: 7.1 multicannel

**Link time** –

**Post-build time** –

<span id="page-160-0"></span>5

161 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Definition of the AAF PCM stream bit\_depth. e.g. 16, 24, 32 **Tags:** atp.Status=draft

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_IEEE1722Tp\_00044]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucEnumerationParamDef

**Parameter Name** IEEE1722TpStreamAafPcmNominalSampleRate

**Description** Definition of the AAF PCM stream nominal sample rate (nsr). **Tags:** atp.Status=draft

**SWS Item [ECUC\_IEEE1722Tp\_00045]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamAafPcmChannelsPerFrame

**Description** Definition of the AAF PCM stream channels\_per\_frame.

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef

Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Range**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_IEEE1722Tp\_00046]**

**Parent Container** [IEEE1722TpStreamAAF](#page-156-0)

**Type** EcucBooleanParamDef

**Parameter Name** IEEE1722TpStreamAafSparseTimestamp

**Description** Defines the CRF stream sparce timestamp (sp). true = 1 false = 0

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

162 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Multiplicity Configuration Class**

**Value Configuration Class**

R\_16kHz value=0x2, 16 kHz

R\_176\_4kHz value=0x8, 176.4 kHz

R\_192kHz value=0x9, 192 kHz

R\_24kHz value=0xA, 24 kHz

R\_32kHz value=0x3, 32 kHz

R\_44\_1kHz value=0x4, 44.1 kHz

R\_48kHz value=0x5, 48 kHz

R\_88\_2kHz value=0x6, 88.2 kHz

R\_8kHz value=0x1, 8 kHz

R\_96kHz value=0x7, 96 kHz

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-161-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Link time** –

**Post-build time** –

R\_USER value=0x0, User specified

Module

4

**Scope / Dependency** scope: local

<span id="page-162-0"></span>**10.2.4.7 IEEE1722TpStreamIIDC**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IEEE1722TpStreamIIDC: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

**No Included Containers**

**Post-build time** X VARIANT-POST-BUILD

IEEE1722TpStreamIidcTag: EcucIntegerParamDef

IEEE1722TpStreamIidcChannel: EcucIntegerParamDef

IEEE1722TpStreamIidcTCode: EcucIntegerParamDef

IEEE1722TpStreamIidcDataBlockSize: EcucIntegerParamDef

IEEE1722TpStreamIidcSy: EcucIntegerParamDef

IEEE1722TpStreamIidcFractionNumber: EcucIntegerParamDef

IEEE1722TpStreamIidcSourcePacketHeader: EcucBooleanParamDef

IEEE1722TpStreamIidcStreamFormat: EcucIntegerParamDef

min = 0 max = 3

+parameter

+parameter

min = 0 max = 31

min = 0 max = 31

min = 0 max = 255

min = 0 max = 15

min = 0 max = 255

+parameter

+parameter

**Figure 10.10: IEEE1722TpStreamIIDC**

163 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+parameter

+parameter

+parameter

+parameter

min = 0 max = 63 Module

**SWS Item [ECUC\_IEEE1722Tp\_00012] Container Name** IEEE1722TpStreamIIDC **Parent Container** [IEEE1722TpStreamSubtype](#page-148-1)

**SWS Item [ECUC\_IEEE1722Tp\_00051] Parameter Name** IEEE1722TpStreamIidcChannel **Parent Container** [IEEE1722TpStreamIIDC](#page-163-0) **Description** Definition of the IIDC channel.

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**SWS Item [ECUC\_IEEE1722Tp\_00054]**

**Parent Container** [IEEE1722TpStreamIIDC](#page-163-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamIidcFractionNumber

**Description** Definition of the IIDC fractionNumber (FN).

**Tags:** atp.Status=draft

<span id="page-163-3"></span>5

164 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**SWS Item [ECUC\_IEEE1722Tp\_00053]**

**Parent Container** [IEEE1722TpStreamIIDC](#page-163-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamIidcDataBlockSize

**Description** Definition of the IIDC data block size (DBS).

<span id="page-163-2"></span>**Tags:** atp.Status=draft

**Description** Definition of an IEEE1722 61883\_IIDC (IEC 61883/IIDC over AVTP) stream.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-163-0"></span>**Tags:** atp.Status=draft

<span id="page-163-1"></span>**Tags:** atp.Status=draft

Module

<span id="page-164-1"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 15 **Default value** –

**SWS Item [ECUC\_IEEE1722Tp\_00059] Parameter Name** IEEE1722TpStreamIidcSy **Parent Container** [IEEE1722TpStreamIIDC](#page-163-0) **Description** Definition of the IIDC sy.

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00055]**

**Parent Container** [IEEE1722TpStreamIIDC](#page-163-0)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IEEE1722Tp\_00056]**

**Parent Container** [IEEE1722TpStreamIIDC](#page-163-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamIidcStreamFormat

**Description** Definition of the IIDC stream format (FMT).

<span id="page-164-2"></span>**Tags:** atp.Status=draft

<span id="page-164-0"></span>**Tags:** atp.Status=draft

5

165 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Parameter Name** IEEE1722TpStreamIidcSourcePacketHeader

**Description** Defines the IIDC source packet header (SPH). true = 1 false = 0

**Tags:** atp.Status=draft

**Value Configuration Class**

Module

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

166 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00052] Parameter Name** IEEE1722TpStreamIidcTCode **Parent Container** [IEEE1722TpStreamIIDC](#page-163-0) **Description** Definition of the IIDC tcode.

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00050] Parameter Name** IEEE1722TpStreamIidcTag **Parent Container** [IEEE1722TpStreamIIDC](#page-163-0) **Description** Definition of the IIDC tag.

**Type** EcucIntegerParamDef

<span id="page-165-0"></span>**Tags:** atp.Status=draft

<span id="page-165-1"></span>**Tags:** atp.Status=draft

**Value Configuration Class**

Module

IEEE1722TpStreamRvfActivePixels: EcucIntegerParamDef

IEEE1722TpStreamRvfTotalLines: EcucIntegerParamDef

IEEE1722TpStreamRvfEventDefault: EcucIntegerParamDef

IEEE1722TpStreamRvfInterlaced: EcucBooleanParamDef

IEEE1722TpStreamRvfPixelDepth: EcucEnumerationParamDef

IEEE1722TpStreamRvfPixelFormat: EcucEnumerationParamDef

IEEE1722TpStreamRvfFrameRate: EcucEnumerationParamDef

<span id="page-166-1"></span>IEEE1722TpStreamRvfColorSpace: EcucEnumerationParamDef

min = 0 max = 65535

min = 0 max = 65535

min = 0 max = 15 defaultValue = 0

+parameter

+parameter

+parameter

**Description** Definition of an IEEE1722 Raw Video Format (RVF) stream. **Tags:** atp.Status=draft

**Figure 10.11: IEEE1722TpStreamRVF**

<span id="page-166-2"></span>5

167 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-166-0"></span>**10.2.4.8 IEEE1722TpStreamRVF**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IEEE1722TpStreamRVF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

**SWS Item [ECUC\_IEEE1722Tp\_00013] Container Name** IEEE1722TpStreamRVF **Parent Container** [IEEE1722TpStreamSubtype](#page-148-1)

**SWS Item [ECUC\_IEEE1722Tp\_00064] Parameter Name** IEEE1722TpStreamRvfActivePixels

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Configuration Parameters**

Module

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

BT\_Rec\_601 value=0x7, BT Rec.601

BT\_Rec\_709 value=0x8, BT Rec.709

Grayscale value=0x4, Grayscale

ITU\_BT\_2020 value=0x9, ITU BT 2020

User value=0xF, User defined

XYZ value=0x5, XYZ

YCM value=0x6, YCM

YCbCr value=0x1, YCbCr

YCgCo value=0x3, YCgCo

sRGB value=0x2, sRGB

168 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-167-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Definition of the RVF stream active\_pixels.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00071] Parameter Name** IEEE1722TpStreamRvfColorSpace

**Description** Definition of the RVF stream colorspace.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Type** EcucEnumerationParamDef

**Type** EcucIntegerParamDef

**Tags:** atp.Status=draft

Module

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-168-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

FR\_1 value=0x01, 1

FR\_10 value=0x10, 10

FR\_100 value=0x30, 100

FR\_120 value=0x31, 120

FR\_15 value=0x11, 15

FR\_150 value=0x32, 150

FR\_2 value=0x02, 2

FR\_20 value=0x12, 20

FR\_200 value=0x33, 200

FR\_24 value=0x13, 24

FR\_240 value=0x34, 240

5

169 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**SWS Item [ECUC\_IEEE1722Tp\_00066] Parameter Name** IEEE1722TpStreamRvfEventDefault

**Description** Definition of the RVF stream event (evt) default value. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_IEEE1722Tp\_00070] Parameter Name** IEEE1722TpStreamRvfFrameRate

**Description** Definition of the RVF stream frame\_rate.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Type** EcucEnumerationParamDef

<span id="page-168-0"></span>Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-169-0"></span>**Tags:** atp.Status=draft

4 FR\_25 value=0x14, 25

FR\_30 value=0x15, 30

FR\_300 value=0x35, 300

FR\_48 value=0x16, 48

FR\_5 value=0x03, 5

FR\_50 value=0x17, 50

FR\_60 value=0x18, 60

FR\_72 value=0x19, 72

FR\_85 value=0x1A, 85

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00067] Parameter Name** IEEE1722TpStreamRvfInterlaced

**Description** Defines the RVF stream interlaced (i). true = 1 false = 0

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_IEEE1722Tp\_00068] Parameter Name** IEEE1722TpStreamRvfPixelDepth

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Value Configuration Class**

FR\_User value=0xFF, User defined

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-169-1"></span>5

170 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-170-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

PD\_10 value=0x02, 10

PD\_12 value=0x03, 12

PD\_16 value=0x04, 16

PD\_8 value=0x01, 8

PF\_4\_1\_1 value=0x1, 4:1:1

PF\_4\_2\_0 value=0x2, 4:2:0

PF\_4\_2\_2 value=0x3, 4:2:2

PF\_4\_2\_2\_4 value=0x6, 4:2:2:4

PF\_4\_4\_4 value=0x4, 4:4:4

PF\_4\_4\_4\_4 value=0x7, 4:4:4:4

PF\_Bayer\_bggr value=0xA, Bayer bggr

PF\_Bayer\_gbrg value=0xB, Bayer gbrg

5

171 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

User value=0x0F, User defined

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Definition of the RVF stream pixel\_depth.

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Range**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00069] Parameter Name** IEEE1722TpStreamRvfPixelFormat

**Description** Definition of the RVF stream pixel\_format.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Tags:** atp.Status=draft

Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-171-0"></span>**Tags:** atp.Status=draft

4

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00065] Parameter Name** IEEE1722TpStreamRvfTotalLines

**Description** Definition of the RVF stream total\_lines.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-166-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

PF\_Bayer\_grbg value=0x8, Bayer grbg

PF\_Bayer\_rggb value=0x9, Bayer rggb

PF\_Monochrome value=0x0, Monochrome

PF\_User value=0xF, User defined

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

172 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

TIME\_SYNCHRONOUS: EcucEnumerationLiteralDef

IEEE1722TpLowerLayerPduPool: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

NON\_TIME\_SYNCHRONOUS: EcucEnumerationLiteralDef

EcucBooleanParamDef

upperMultiplicity = 1 IEEE1722TpStreamAcfMixedBusTypeCollection:

+parameter

+literal

+literal

+destination

<span id="page-172-0"></span>**10.2.4.9 IEEE1722TpStreamACF**

IEEE1722TpStreamAcfHeaderType: EcucEnumerationParamDef

IEEE1722TpAcfCollectionTimeout: EcucFloatParamDef

IEEE1722TpAcfCollectionThreshold: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+choice

**SWS Item [ECUC\_IEEE1722Tp\_00014] Container Name** IEEE1722TpStreamACF **Parent Container** [IEEE1722TpStreamSubtype](#page-148-1)

**SWS Item [ECUC\_IEEE1722Tp\_00094] Parameter Name** IEEE1722TpAcfCollectionThreshold

**Parent Container** [IEEE1722TpStreamACF](#page-172-1)

+choice

min = 0 max = 65.535 lowerMultiplicity = 0

IEEE1722TpStreamLowerLayerPduPoolRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamAcfCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfLin: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Definition of an IEEE1722 AVTP Control Format (ACF) stream. **Tags:** atp.Status=draft

> ACF message. **Tags:** atp.Status=draft

<span id="page-172-1"></span>**Figure 10.12: IEEE1722TpStreamACF**

**Description** Defines the size threshold in bytes which, when exceeded, triggers the sending of the

<span id="page-172-2"></span>5

173 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamACF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+subContainer

IEEE1722TpStreamAcfPayload: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Configuration Parameters**

+subContainer

Module

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Description** Defines a timeout which, when exceeded, triggers the sending of the ACF message.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Depending on this selection the AVTP stream data subtype will be defined.

**Link time** –

**Post-build time** –

<span id="page-173-1"></span>Defined in seconds. **Tags:** atp.Status=draft

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_IEEE1722Tp\_00072] Parameter Name** IEEE1722TpStreamAcfHeaderType

**Description** Definition of the ACF stream header format.

**Tags:** atp.Status=draft

<span id="page-173-0"></span>5

174 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Parent Container** [IEEE1722TpStreamACF](#page-172-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IEEE1722Tp\_00093] Parameter Name** IEEE1722TpAcfCollectionTimeout

**Parent Container** [IEEE1722TpStreamACF](#page-172-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Type** EcucIntegerParamDef

Module

<span id="page-174-2"></span>Non-Time-Synchronous Control Format header

This defines the AVTP stream data subtype to be

This defines the AVTP stream data subtype to be

Time-Synchronous Control Format header

4

**Range**

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00110]**

**Parent Container** [IEEE1722TpStreamACF](#page-172-1)

**Type** EcucBooleanParamDef

**Parameter Name** IEEE1722TpStreamAcfMixedBusTypeCollection

message).

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00073] Choice Container Name** IEEE1722TpStreamAcfPayload **Parent Container** [IEEE1722TpStreamACF](#page-172-1)

this assumption.

**Tags:** atp.Status=draft

**Value Configuration Class**

NON\_TIME\_SYNCHRONOUS Defines the ACF stream to use the

TIME\_SYNCHRONOUS Defines the ACF stream to use the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

For the ACF-stream producer this configures the collection behavior.

**Pre-compile time** X All Variants

**Description** Defines if this ACF-stream is allowed to collect ACF-messages of different bus kinds

true = 1: mixed collection is allowed false = 0 : mixed collection is not allowed

**Link time** –

**Post-build time** –

[IEEE1722TpStreamAcfPayload](#page-174-1) 1..\* Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload.

<span id="page-174-1"></span>5

175 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

(NTSCF).

<span id="page-174-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

0x82.

(TSCF).

0x05.

(i.e. whether it is allowed to collect CAN and LIN ACF-messages in one ACF-stream

For an ACF-stream consumer this configures that this ACF-stream was produced with

Module

4

[IEEE1722TpStreamAcfCan](#page-177-0) 0..1 Definition of an IEEE1722Tp AVTP Control Format (ACF) stream

[IEEE1722TpStreamAcfLin](#page-186-1) 0..1 Definition of an IEEE1722Tp AVTP Control Format (ACF) stream

176 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

payload for CAN and CAN\_BRIEF.

**Tags:** atp.Status=draft

ACF message type = 0x03. **Tags:** atp.Status=draft

payload for LIN.

**Description** Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload.

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Container Choices**

Module

CAN: EcucEnumerationLiteralDef CAN\_BRIEF: EcucEnumerationLiteralDef

> IEEE1722TpStreamAcfPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 IEEE1722TpStreamAcfPduId: EcucIntegerParamDef

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IEEE1722TpStreamAcfCanExtendedFrameFormat: EcucBooleanParamDef

IEEE1722TpStreamAcfCanFDBitRateSwitch: EcucBooleanParamDef

IEEE1722TpStreamAcfCanFDBitDataRateFormat: EcucBooleanParamDef

IEEE1722TpStreamAcfTriggerMode: EcucEnumerationParamDef

TRIGGER\_NEVER: EcucEnumerationLiteralDef

+literal

IEEE1722TpStreamAcfCanIdRangeUpperCanId: EcucIntegerParamDef

IEEE1722TpStreamAcfCanIdRangeLowerCanId: EcucIntegerParamDef

min = 0 max = 536870911

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 536870911

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TRIGGER\_ALWAYS: EcucEnumerationLiteralDef

+literal

IEEE1722TpStreamAcfCanIdMask: EcucIntegerParamDef

> min = 0 max = 536870911

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 536870911 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+reference

+reference

+literal

+literal

IEEE1722TpStreamAcfCanId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-176-0"></span>**10.2.4.10 IEEE1722TpStreamAcfCan**

+parameter

+parameter

+subContainer

+subContainer

IEEE1722TpStreamAcfBusId: EcucIntegerParamDef

IEEE1722TpStreamAcfRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IEEE1722TpStreamAcfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfCanPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

IEEE1722TpStreamAcfCanIdRange: EcucParamConfContainerDef

**Figure 10.13: IEEE1722TpStreamAcfCan**

177 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStreamAcfCanPduFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfCanMessageType: EcucEnumerationParamDef

min = 0 max = 31

IEEE1722TpStreamAcfCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Module

**SWS Item [ECUC\_IEEE1722Tp\_00074] Container Name** IEEE1722TpStreamAcfCan **Parent Container** [IEEE1722TpStreamAcfPayload](#page-174-1)

**SWS Item [ECUC\_IEEE1722Tp\_00078] Parameter Name** IEEE1722TpStreamAcfBusId **Parent Container** [IEEE1722TpStreamAcfCan](#page-177-0)

**Type** EcucIntegerParamDef

**Description** Definition of the ACF stream bus\_id.

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_IEEE1722Tp\_00081]**

**Parent Container** [IEEE1722TpStreamAcfCan](#page-177-0)

**Type** EcucEnumerationParamDef

**Parameter Name** IEEE1722TpStreamAcfCanMessageType

**Description** Definition of the ACF CAN stream message type.

**Tags:** atp.Status=draft

<span id="page-177-0"></span>CAN\_BRIEF.

**Tags:** atp.Status=draft

<span id="page-177-1"></span>**Tags:** atp.Status=draft

**Description** Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload for CAN and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Depending on this selection the ACF stream acf\_msg\_type will be defined.

<span id="page-177-3"></span>CAN Defines the ACF CAN stream to use the ACF\_

to be 0x01.

<span id="page-177-4"></span>CAN\_BRIEF Defines the ACF CAN stream to use the ACF\_

to be 0x02.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

178 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-177-2"></span>CAN message type.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CAN\_BRIEF message type.

Abbreviated CAN/CAN FD message.

Controller Area Network (CAN)/CAN with Flexible Data-Rate (CAN FD) message.

This defines the ACF CAN stream acf\_msg\_type

This defines the ACF CAN stream acf\_msg\_type

Module

Identification can be done by either explicit CAN Id or via

4

meta-data.

**Description** Definition of a CAN Pdu transported on this ACF stream. Identification can be done by either explicit CAN Id or via meta-data.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

5

179 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Parameter Name** IEEE1722TpStreamAcfCanExtendedFrameFormat

true = 1 false = 0

**Description** Defines the ACF CAN stream extended\_frame\_format (eff).

**Tags:** atp.Status=draft

<span id="page-178-0"></span>**Tags:** atp.Status=draft

[IEEE1722TpStreamAcfCanPdu](#page-178-0) 1..\* Definition of a CAN Pdu transported on this ACF stream.

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00099]**

**Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-178-0)

**Parameter Name** IEEE1722TpStreamAcfCanFDBitDataRateFormat

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00082] Container Name** IEEE1722TpStreamAcfCanPdu **Parent Container** [IEEE1722TpStreamAcfCan](#page-177-0)

**SWS Item [ECUC\_IEEE1722Tp\_00077]**

**Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-178-0)

**Type** EcucBooleanParamDef

**Included Containers**

Module

4 **Description** Represents the CAN-FD Data-rate (FD) format (fdf) switch. This is used, when a PDU

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If this parameter is configured, than also IEEE1722TpStreamAcfCan

upper layer and transferred as encapsulated ACF\_CAN via an Ethernet network.

**Link time** –

**Post-build time** –

FDBitRateSwitch shall be configured.

**Description** Represents the CAN-FD bit rate switch (brs). This is used, if a PDU is produced by an

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If this parameter is configured, than also IEEE1722TpStreamAcfCan

**Link time** –

**Post-build time** –

FDBitDataRateFormat shall be configured.

**Description** Definition of the ACF stream CAN Id in case CAN Id is not taken from meta-data.

<span id="page-179-0"></span>5

180 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

Ethernet network. **Tags:** atp.Status=draft

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_IEEE1722Tp\_00079] Parameter Name** IEEE1722TpStreamAcfCanId **Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-178-0)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_IEEE1722Tp\_00098]**

**Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-178-0)

**Type** EcucBooleanParamDef

**Parameter Name** IEEE1722TpStreamAcfCanFDBitRateSwitch

**Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

is produced by an upper layer and transferred as encapsulated ACF\_CAN via an

Module

4

**Link time** –

**Post-build time** –

triggers immediate sending of the ACF message.

**Description** Defines whether putting this Can/Lin Pdu to the ACF message

**Tags:** atp.Status=draft

<span id="page-180-2"></span>• always or • never

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TRIGGER\_ALWAYS PDU triggers the transmission of the ACF-stream message.

TRIGGER\_NEVER PDU does not trigger the transmission of the

0..1 Optional definition of a Can Id filter. This specifically applies to

selects which PDUs shall be put to the stream.

certain PDUs shall actually pass.

**Tags:** atp.Status=draft

5

181 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-180-1"></span><span id="page-180-0"></span>**Tags:** atp.Status=draft

might trigger the transmission. **Tags:** atp.Status=draft

the case where the Can Id is taken from the meta-data and only

If the definition is from Can network to stream, then this filter

If the definition is from stream to Can network, then this filter selects which PDUs shall be put on the Can network.

ACF-stream message, other collection criteria

**Range** 0 .. 536870911

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

[Filter](#page-184-0)

[IEEE1722TpStreamAcfCanPdu](#page-184-0)

**Range**

**SWS Item [ECUC\_IEEE1722Tp\_00095] Parameter Name** IEEE1722TpStreamAcfTriggerMode **Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-178-0)

**Type** EcucEnumerationParamDef

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

Module

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Supported MetaData entries for LIN:

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

Supported MetaData entries for LIN:

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

<span id="page-181-0"></span>• LIN\_NAD\_8 **Tags:** atp.Status=draft

**Description** This container defines the EcuC Tx Pdu used for the transport of the network specific

**Pre-compile time** X All Variants

Supported MetaData entries for CAN:

Supported MetaData entries for LIN:

**Link time** –

**Post-build time** –

5

182 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfTxPdu](#page-181-0) 0..1 This container defines the EcuC Tx Pdu used for the transport of

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

4

[IEEE1722TpStreamAcfRxPdu](#page-182-0) 0..1 This container defines the EcuC Rx Pdu used for the transport of

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00085] Container Name** IEEE1722TpStreamAcfTxPdu

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Parent Container** [IEEE1722TpStreamAcfCanPdu,](#page-178-0) [IEEE1722TpStreamAcfLinPdu](#page-187-2)

payload (Can or Lin).

shall be provided.

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

**Included Containers**

Module

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00086] Parameter Name** IEEE1722TpStreamAcfPduRef **Parent Container** [IEEE1722TpStreamAcfTxPdu](#page-181-0) **Description** Reference to the EcuC Pdu.

**SWS Item [ECUC\_IEEE1722Tp\_00111] Container Name** IEEE1722TpStreamAcfRxPdu

**SWS Item [ECUC\_IEEE1722Tp\_00087] Parameter Name** IEEE1722TpStreamAcfPduId **Parent Container** [IEEE1722TpStreamAcfTxPdu](#page-181-0) **Description** Definition of the Handle Pdu Id.

**Tags:** atp.Status=draft

withAuto = true

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAcfCanPdu,](#page-178-0) [IEEE1722TpStreamAcfLinPdu](#page-187-2)

<span id="page-182-0"></span>5

183 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

Module

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu

4 **Description** This container defines the EcuC Rx Pdu used for the transport of the network specific

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Supported MetaData entries for CAN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Supported MetaData entries for LIN:

**Link time** –

**Post-build time** –

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

payload (Can or Lin).

shall be provided.

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

184 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_IEEE1722Tp\_00086] Parameter Name** IEEE1722TpStreamAcfPduRef **Parent Container** [IEEE1722TpStreamAcfRxPdu](#page-182-0)

**SWS Item [ECUC\_IEEE1722Tp\_00087] Parameter Name** IEEE1722TpStreamAcfPduId **Parent Container** [IEEE1722TpStreamAcfRxPdu](#page-182-0) **Description** Definition of the Handle Pdu Id.

**Multiplicity Configuration Class**

**Configuration Parameters**

Module

4

**Description** Optional definition of a Can Id filter. This specifically applies to the case where the Can

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This parameter

received CAN Identifier.

**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

185 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-184-0"></span>Id is taken from the meta-data and only certain PDUs shall actually pass.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

If the definition is from Can network to stream, then this filter selects which PDUs shall

If the definition is from stream to Can network, then this filter selects which PDUs shall

<span id="page-184-1"></span>defines a CAN Identifier range in an alternative way to IEEE1722TpStreamAcfCanId Range. It identifies the bits of the configured CAN Identifier that must match the

Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

be put to the stream.

be put on the Can network. **Tags:** atp.Status=draft

**Description** Reference to the EcuC Pdu.

**SWS Item [ECUC\_IEEE1722Tp\_00084] Container Name** IEEE1722TpStreamAcfCanPduFilter **Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-178-0)

**SWS Item [ECUC\_IEEE1722Tp\_00083] Parameter Name** IEEE1722TpStreamAcfCanIdMask **Parent Container** [IEEE1722TpStreamAcfCanPduFilter](#page-184-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 536870911 **Default value** 536870911 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

Module

Identifier range in an alternative way to IEEE1722TpStreamAcf

4

<span id="page-185-0"></span>CanIdMask.

alternative way to IEEE1722TpStreamAcfCanIdMask.

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

5

186 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

CAN Ids are mapped to one PduId.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

CAN Ids are mapped to one PduId.

**Description** Identifier range definition. This parameter defines a CAN Identifier range in an

**Scope / Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00088] Container Name** IEEE1722TpStreamAcfCanIdRange **Parent Container** [IEEE1722TpStreamAcfCanPduFilter](#page-184-0)

**SWS Item [ECUC\_IEEE1722Tp\_00090]**

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parent Container** [IEEE1722TpStreamAcfCanIdRange](#page-185-0)

**Parameter Name** IEEE1722TpStreamAcfCanIdRangeLowerCanId

**Included Containers**

[Range](#page-185-0)

[IEEE1722TpStreamAcfCanId](#page-185-0)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_IEEE1722Tp\_00089]**

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Parent Container** [IEEE1722TpStreamAcfCanIdRange](#page-185-0)

**Parameter Name** IEEE1722TpStreamAcfCanIdRangeUpperCanId

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

0..1 Identifier range definition. This parameter defines a CAN

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

Module

IEEE1722TpStreamAcfLinId: EcucIntegerParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IEEE1722TpStreamAcfPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 IEEE1722TpStreamAcfPduId: EcucIntegerParamDef

min = 0 max = 63

+literal

+literal

+parameter

TRIGGER\_ALWAYS: EcucEnumerationLiteralDef TRIGGER\_NEVER: EcucEnumerationLiteralDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

+reference

4

IEEE1722TpStreamAcfBusId: EcucIntegerParamDef

IEEE1722TpStreamAcfRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IEEE1722TpStreamAcfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +subContainer

IEEE1722TpStreamAcfLinPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**SWS Item [ECUC\_IEEE1722Tp\_00076] Container Name** IEEE1722TpStreamAcfLin **Parent Container** [IEEE1722TpStreamAcfPayload](#page-174-1)

IEEE1722TpStreamAcfTriggerMode: EcucEnumerationParamDef

**Figure 10.14: IEEE1722TpStreamAcfLin**

<span id="page-186-1"></span>5

187 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+parameter

min = 0 max = 31

+parameter

+subContainer

**Scope / Dependency** scope: local

<span id="page-186-0"></span>**10.2.4.11 IEEE1722TpStreamAcfLin**

IEEE1722TpStreamACF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfPayload: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamAcfLin: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+subContainer

**No Included Containers**

**Post-build time** X VARIANT-POST-BUILD

Module

4 **Description** Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload for LIN.

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Identification can be done by either explicit LIN Id or via

ACF message type = 0x03. **Tags:** atp.Status=draft

<span id="page-187-0"></span>**Tags:** atp.Status=draft

**SWS Item [ECUC\_IEEE1722Tp\_00078] Parameter Name** IEEE1722TpStreamAcfBusId **Parent Container** [IEEE1722TpStreamAcfLin](#page-186-1)

**Type** EcucIntegerParamDef

**Description** Definition of the ACF stream bus\_id.

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_IEEE1722Tp\_00096] Container Name** IEEE1722TpStreamAcfLinPdu **Parent Container** [IEEE1722TpStreamAcfLin](#page-186-1)

**SWS Item [ECUC\_IEEE1722Tp\_00080] Parameter Name** IEEE1722TpStreamAcfLinId **Parent Container** [IEEE1722TpStreamAcfLinPdu](#page-187-2) **Description** Definition of the ACF stream Lin Id.

**Type** EcucIntegerParamDef

[IEEE1722TpStreamAcfLinPdu](#page-187-2) 1..\* Definition of a LIN Pdu transported on this ACF stream.

meta-data.

**Description** Definition of a LIN Pdu transported on this ACF stream. Identification can be done by either explicit LIN Id or via meta-data.

**Link time** –

**Post-build time** –

<span id="page-187-1"></span>5

188 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-187-2"></span>**Tags:** atp.Status=draft

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Configuration Parameters**

Module

4

triggers immediate sending of the ACF message.

[IEEE1722TpStreamAcfRxPdu](#page-182-0) 0..1 This container defines the EcuC Rx Pdu used for the transport of

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

TRIGGER\_ALWAYS PDU triggers the transmission of the ACF-stream message.

TRIGGER\_NEVER PDU does not trigger the transmission of the

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Supported MetaData entries for LIN:

• MESSAGE\_TIMESTAMP\_64

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

5

189 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

5

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

might trigger the transmission. **Tags:** atp.Status=draft

ACF-stream message, other collection criteria

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Included Containers**

**Range**

**SWS Item [ECUC\_IEEE1722Tp\_00095] Parameter Name** IEEE1722TpStreamAcfTriggerMode **Parent Container** [IEEE1722TpStreamAcfLinPdu](#page-187-2)

**Type** EcucEnumerationParamDef

**Description** Defines whether putting this Can/Lin Pdu to the ACF message

**Tags:** atp.Status=draft

• always or • never

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

Module

4

• MESSAGE\_TIMESTAMP\_VALID\_8

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

Supported MetaData entries for LIN:

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

4

[IEEE1722TpStreamAcfTxPdu](#page-181-0) 0..1 This container defines the EcuC Tx Pdu used for the transport of

• LIN\_NAD\_8 **Tags:** atp.Status=draft

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

190 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Container Name Multiplicity Scope / Dependency**

<span id="page-189-0"></span>**10.3 Published Information**

**Included Containers**

Module

<span id="page-190-0"></span>**A Not applicable requirements**

<span id="page-190-1"></span>**[CP\_SWS\_IEEE1722Tp\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00394, SRS\_BSW\_00493, SRS\_BSW\_00492, SRS\_BSW\_00491, FO\_RS\_IEEE1722\_00003, FO\_RS\_IEEE1722\_00012, FO\_- RS\_IEEE1722\_00014, SRS\_BSW\_00003, SRS\_BSW\_00004, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00323, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00494, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00405, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00480, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_BSW\_00484, SRS\_BSW\_00485, SRS\_BSW\_00486,*

*SRS\_BSW\_00487, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490)*

191 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-191-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R23-11**

<span id="page-191-2"></span>**B.1.1 Added Specification Items in R23-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-191-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[CP\\_SWS\\_IEEE1722Tp\\_00001\]](#page-26-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00002\]](#page-27-6) [\[CP\\_SWS\\_-](#page-27-7) [IEEE1722Tp\\_00003\]](#page-27-7) [\[CP\\_SWS\\_IEEE1722Tp\\_00004\]](#page-27-8) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-27-2) [00005\]](#page-27-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00006\]](#page-27-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00007\]](#page-27-4) [\[CP\\_SWS\\_-](#page-27-5) [IEEE1722Tp\\_00008\]](#page-27-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00009\]](#page-28-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-28-2) [00010\]](#page-28-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00011\]](#page-28-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00012\]](#page-28-4) [\[CP\\_SWS\\_-](#page-29-1) [IEEE1722Tp\\_00013\]](#page-29-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00014\]](#page-29-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-30-1) [00015\]](#page-30-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00016\]](#page-30-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00017\]](#page-31-1) [\[CP\\_SWS\\_-](#page-32-0) [IEEE1722Tp\\_00018\]](#page-32-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00019\]](#page-32-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-32-2) [00020\]](#page-32-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00021\]](#page-33-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00022\]](#page-33-2) [\[CP\\_SWS\\_-](#page-33-3) [IEEE1722Tp\\_00023\]](#page-33-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00024\]](#page-33-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-34-0) [00025\]](#page-34-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00026\]](#page-34-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-35-0) [\[CP\\_SWS\\_-](#page-36-1) [IEEE1722Tp\\_00028\]](#page-36-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00029\]](#page-36-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-36-3) [00030\]](#page-36-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00031\]](#page-37-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00032\]](#page-37-2) [\[CP\\_SWS\\_-](#page-37-3) [IEEE1722Tp\\_00033\]](#page-37-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00034\]](#page-38-0) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-38-1) [00035\]](#page-38-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00036\]](#page-39-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00037\]](#page-40-3) [\[CP\\_SWS\\_-](#page-40-4) [IEEE1722Tp\\_00038\]](#page-40-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00039\]](#page-40-5) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-40-6) [00040\]](#page-40-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00041\]](#page-40-7) [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-40-8) [\[CP\\_SWS\\_-](#page-41-1) [IEEE1722Tp\\_00043\]](#page-41-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00044\]](#page-41-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-41-3) [00045\]](#page-41-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00046\]](#page-41-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00047\]](#page-41-5) [\[CP\\_SWS\\_-](#page-43-1) [IEEE1722Tp\\_00048\]](#page-43-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00049\]](#page-43-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-43-3) [00050\]](#page-43-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00051\]](#page-43-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00052\]](#page-43-5) [\[CP\\_SWS\\_-](#page-43-6) [IEEE1722Tp\\_00053\]](#page-43-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-44-0) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-44-1) [00055\]](#page-44-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00056\]](#page-44-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00057\]](#page-45-0) [\[CP\\_SWS\\_-](#page-45-1) [IEEE1722Tp\\_00058\]](#page-45-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00059\]](#page-45-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-45-3) [00060\]](#page-45-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00061\]](#page-45-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00062\]](#page-45-5) [\[CP\\_SWS\\_-](#page-45-6) [IEEE1722Tp\\_00063\]](#page-45-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00064\]](#page-46-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-46-1) [00065\]](#page-46-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00066\]](#page-46-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00067\]](#page-47-0) [\[CP\\_SWS\\_-](#page-47-1) [IEEE1722Tp\\_00068\]](#page-47-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00069\]](#page-47-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-47-3) [00070\]](#page-47-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00071\]](#page-47-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00072\]](#page-47-5) [\[CP\\_SWS\\_-](#page-47-6) [IEEE1722Tp\\_00073\]](#page-47-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-49-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-49-3) [00075\]](#page-49-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-50-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00077\]](#page-50-2) [\[CP\\_SWS\\_-](#page-51-1) [IEEE1722Tp\\_00078\]](#page-51-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00079\]](#page-51-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-51-3) [00080\]](#page-51-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-52-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00082\]](#page-52-1) [\[CP\\_SWS\\_-](#page-52-2)

192 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[IEEE1722Tp\\_00083\]](#page-52-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00084\]](#page-52-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-52-4) [00085\]](#page-52-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00086\]](#page-52-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00087\]](#page-53-2) [\[CP\\_SWS\\_-](#page-53-3) [IEEE1722Tp\\_00088\]](#page-53-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-54-0) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-54-1) [00090\]](#page-54-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00091\]](#page-55-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-55-2) [\[CP\\_SWS\\_-](#page-55-3) [IEEE1722Tp\\_00093\]](#page-55-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00094\]](#page-56-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-57-1) [00095\]](#page-57-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00096\]](#page-57-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00097\]](#page-58-0) [\[CP\\_SWS\\_-](#page-58-1) [IEEE1722Tp\\_00098\]](#page-58-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-58-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-58-3) [00100\]](#page-58-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00101\]](#page-59-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00102\]](#page-60-0) [\[CP\\_SWS\\_-](#page-61-1) [IEEE1722Tp\\_00103\]](#page-61-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00104\]](#page-62-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-63-1) [00105\]](#page-63-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00106\]](#page-64-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00107\]](#page-64-2) [\[CP\\_SWS\\_-](#page-78-0) [IEEE1722Tp\\_00108\]](#page-78-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00109\]](#page-78-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-79-0) [00110\]](#page-79-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00111\]](#page-79-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00112\]](#page-79-2) [\[CP\\_SWS\\_-](#page-79-3) [IEEE1722Tp\\_00113\]](#page-79-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00114\]](#page-79-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-80-2) [00115\]](#page-80-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00116\]](#page-81-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00117\]](#page-81-1) [\[CP\\_SWS\\_-](#page-81-2) [IEEE1722Tp\\_00118\]](#page-81-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00119\]](#page-82-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-82-2) [00120\]](#page-82-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00121\]](#page-82-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00122\]](#page-83-1) [\[CP\\_SWS\\_-](#page-84-0) [IEEE1722Tp\\_00123\]](#page-84-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00124\]](#page-84-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-85-0) [00125\]](#page-85-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00126\]](#page-85-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00127\]](#page-85-2) [\[CP\\_SWS\\_-](#page-85-3) [IEEE1722Tp\\_00128\]](#page-85-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00129\]](#page-85-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-86-0) [00130\]](#page-86-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00131\]](#page-86-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00132\]](#page-86-2) [\[CP\\_SWS\\_-](#page-86-3) [IEEE1722Tp\\_00133\]](#page-86-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00134\]](#page-87-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-87-2) [00135\]](#page-87-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00136\]](#page-88-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00137\]](#page-88-1) [\[CP\\_SWS\\_-](#page-88-2) [IEEE1722Tp\\_00138\]](#page-88-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00139\]](#page-88-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-90-0) [00140\]](#page-90-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00141\]](#page-90-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00142\]](#page-90-2) [\[CP\\_SWS\\_-](#page-91-0) [IEEE1722Tp\\_00143\]](#page-91-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00144\]](#page-91-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-91-2) [00145\]](#page-91-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00146\]](#page-91-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00147\]](#page-92-0) [\[CP\\_SWS\\_-](#page-92-1) [IEEE1722Tp\\_00148\]](#page-92-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00149\]](#page-92-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-92-3) [00150\]](#page-92-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00151\]](#page-92-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00152\]](#page-93-1) [\[CP\\_SWS\\_-](#page-93-2) [IEEE1722Tp\\_00153\]](#page-93-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00154\]](#page-93-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-94-0) [00155\]](#page-94-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00156\]](#page-94-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00157\]](#page-94-2) [\[CP\\_SWS\\_-](#page-95-1) [IEEE1722Tp\\_00158\]](#page-95-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00159\]](#page-96-0) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-96-1) [00160\]](#page-96-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00161\]](#page-97-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00162\]](#page-97-1) [\[CP\\_SWS\\_-](#page-97-2) [IEEE1722Tp\\_00163\]](#page-97-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00164\]](#page-97-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-97-4) [00165\]](#page-97-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00166\]](#page-98-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00167\]](#page-98-1) [\[CP\\_SWS\\_-](#page-98-2) [IEEE1722Tp\\_00168\]](#page-98-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00169\]](#page-98-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-99-1) [00170\]](#page-99-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00171\]](#page-99-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00172\]](#page-99-3) [\[CP\\_SWS\\_-](#page-100-1) [IEEE1722Tp\\_00173\]](#page-100-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00174\]](#page-100-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-101-0) [00175\]](#page-101-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00176\]](#page-101-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00177\]](#page-101-2) [\[CP\\_SWS\\_-](#page-101-3) [IEEE1722Tp\\_00178\]](#page-101-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00179\]](#page-102-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-102-2) [00180\]](#page-102-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00181\]](#page-103-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00182\]](#page-104-0) [\[CP\\_SWS\\_-](#page-104-1) [IEEE1722Tp\\_00183\]](#page-104-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00184\]](#page-104-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-104-3) [00185\]](#page-104-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00186\]](#page-104-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00187\]](#page-105-1) [\[CP\\_SWS\\_-](#page-105-2) [IEEE1722Tp\\_00188\]](#page-105-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00189\]](#page-106-0) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-106-1) [00190\]](#page-106-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00191\]](#page-106-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00192\]](#page-107-0) [\[CP\\_SWS\\_-](#page-107-1) [IEEE1722Tp\\_00193\]](#page-107-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00194\]](#page-107-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-107-3)

193 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[00195\]](#page-107-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00196\]](#page-107-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00197\]](#page-109-0) [\[CP\\_SWS\\_-](#page-109-1) [IEEE1722Tp\\_00198\]](#page-109-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00199\]](#page-109-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-110-0) [00200\]](#page-110-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00201\]](#page-110-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00202\]](#page-110-2) [\[CP\\_SWS\\_-](#page-110-3) [IEEE1722Tp\\_00203\]](#page-110-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00204\]](#page-111-0) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-111-1) [00205\]](#page-111-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00206\]](#page-111-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00207\]](#page-111-3) [\[CP\\_SWS\\_-](#page-111-4) [IEEE1722Tp\\_00208\]](#page-111-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00209\]](#page-112-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-112-2) [00210\]](#page-112-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00211\]](#page-112-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00212\]](#page-113-0) [\[CP\\_SWS\\_-](#page-113-1) [IEEE1722Tp\\_00213\]](#page-113-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00214\]](#page-113-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-114-1) [00215\]](#page-114-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00216\]](#page-114-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00217\]](#page-115-0) [\[CP\\_SWS\\_-](#page-115-1) [IEEE1722Tp\\_00218\]](#page-115-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00219\]](#page-115-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-116-0) [00220\]](#page-116-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00221\]](#page-116-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00222\]](#page-116-2) [\[CP\\_SWS\\_-](#page-116-3) [IEEE1722Tp\\_00223\]](#page-116-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00224\]](#page-116-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-117-3) [00225\]](#page-117-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00226\]](#page-75-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00227\]](#page-75-4) [\[CP\\_SWS\\_-](#page-76-2) [IEEE1722Tp\\_91001\]](#page-76-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91002\]](#page-77-5) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-77-4) [91003\]](#page-77-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91004\]](#page-77-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91005\]](#page-80-3) [\[CP\\_SWS\\_-](#page-80-4) [IEEE1722Tp\\_91006\]](#page-80-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91007\]](#page-82-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-83-2) [91008\]](#page-83-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91009\]](#page-87-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91010\]](#page-89-1) [\[CP\\_SWS\\_-](#page-93-4) [IEEE1722Tp\\_91011\]](#page-93-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91012\]](#page-95-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-99-4) [91013\]](#page-99-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91014\]](#page-100-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91015\]](#page-102-3) [\[CP\\_SWS\\_-](#page-103-2) [IEEE1722Tp\\_91016\]](#page-103-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91017\]](#page-105-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-108-1) [91018\]](#page-108-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91019\]](#page-112-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91020\]](#page-73-3) [\[CP\\_SWS\\_-](#page-74-5) [IEEE1722Tp\\_91021\]](#page-74-5) [\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-117-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-118-2) [91023\]](#page-118-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-118-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91025\]](#page-120-3) [\[CP\\_SWS\\_-](#page-120-4) [IEEE1722Tp\\_91026\]](#page-120-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91027\]](#page-119-3) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-119-4) [91028\]](#page-119-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91029\]](#page-121-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91030\]](#page-121-4) [\[CP\\_SWS\\_-](#page-122-3) [IEEE1722Tp\\_91031\]](#page-122-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91032\]](#page-122-4) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-114-3) [91033\]](#page-114-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91034\]](#page-123-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91035\]](#page-123-4) [\[CP\\_SWS\\_-](#page-75-5)

[IEEE1722Tp\\_91036\]](#page-75-5) [\[CP\\_SWS\\_IEEE1722Tp\\_NA\\_00999\]](#page-190-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00001\]](#page-35-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_-](#page-36-4) [00002\]](#page-36-4) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00003\]](#page-36-5) [\[CP\\_SWS\\_IEEE1722Tp\\_CON-](#page-36-6)[STR\\_00004\]](#page-36-6) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00005\]](#page-39-1) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-64-3)

194 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-193-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-193-1"></span>**B.1.3 Deleted Specification Items in R23-11**

<span id="page-193-2"></span>**B.1.4 Added Constraints in R23-11**

none

none

Module

[CONSTR\\_00006\]](#page-64-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00007\]](#page-65-3) [\[CP\\_SWS\\_-](#page-66-0) [IEEE1722Tp\\_CONSTR\\_00008\]](#page-66-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00009\]](#page-67-1) [\[CP\\_-](#page-67-2) [SWS\\_IEEE1722Tp\\_CONSTR\\_00010\]](#page-67-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00011\]](#page-68-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00012\]](#page-68-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_-](#page-69-1) [00013\]](#page-69-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00014\]](#page-69-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CON-](#page-70-1)[STR\\_00015\]](#page-70-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00016\]](#page-70-2) [\[CP\\_SWS\\_IEEE1722Tp\\_-](#page-70-3) [CONSTR\\_00017\]](#page-70-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00018\]](#page-71-0) [\[CP\\_SWS\\_-](#page-71-1) [IEEE1722Tp\\_CONSTR\\_00019\]](#page-71-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00020\]](#page-71-2) [\[CP\\_-](#page-71-3) [SWS\\_IEEE1722Tp\\_CONSTR\\_00021\]](#page-71-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00022\]](#page-72-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00023\]](#page-72-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_-](#page-73-2)

195 of 195 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[00024\]](#page-73-2)

none

none

<span id="page-194-0"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-194-1"></span>**B.1.6 Deleted Constraints in R23-11**

Module