• Update module for a fully integration with the communication layers by LSduR

Transport Protocol Module

• Initial release

**Document Title** Specification of IEEE1722

**Document Change History**

1 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1093

Module

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

3 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[7.1 Overview](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Limitations](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [4.2 Applicability to car domains](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15

[5.1 L-SDU router](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.2 StbM](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3 EthIf](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[2.1 Acronyms and abbreviations](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2 Definitions](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.1 Stream](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.2 IEEE1722 stream](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.3 IEEE1722 stream id](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.4 AVTP stream](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.5 AVTPDU](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.6 AVTPDU-header](#page-9-4) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.7 AVTPDU-common-header](#page-10-0) . . . . . . . . . . . . . . . . . . . 11 [2.2.8 AVTPDU-common-stream-header](#page-10-1) . . . . . . . . . . . . . . . 11 [2.2.9 AVTPDU-common-control-header](#page-10-2) . . . . . . . . . . . . . . . 11 [2.2.10 AVTPDU-alternative-header](#page-10-3) . . . . . . . . . . . . . . . . . . 11 [2.2.11 AVTPDU-payload](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.12 Stream data producer](#page-10-5) . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.13 Stream data consumer](#page-11-0) . . . . . . . . . . . . . . . . . . . . . 12 [2.2.14 AVTP presentation time](#page-11-1) . . . . . . . . . . . . . . . . . . . . . 12 [2.2.15 Max transit time](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.16 Media clock](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.17 Media clock provider](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.18 Media clock consumer](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.19 ACF-stream](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.20 ACF-message](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.21 ACF-message-header](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.22 ACF-message-payload](#page-12-4) . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

Module

[7.2 Module Handling](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1 Initialization](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3 State handling](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.1 State handling of streams](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [7.3.2 State handling of PDUs](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [7.4 Global time related handling](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5 Communication](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.1 Transmission requests](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [7.5.2 Internal transmission request processing](#page-34-0) . . . . . . . . . . . 35 [7.5.3 Reception indications](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . 40 [7.5.4 Internal reception indication processing](#page-40-0) . . . . . . . . . . . . 41 [7.5.5 Transmission confirmation](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [7.5.6 Release reception buffer](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [7.5.7 Mainfunction processing](#page-44-1) . . . . . . . . . . . . . . . . . . . . 45 [7.5.8 Buffer handling](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.5.9 ACF-stream handling](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [7.5.9.1 ACF-message collection and transmission](#page-47-0) . . . . . . 48 [7.5.9.2 L-SDU handling and forwarding](#page-52-0) . . . . . . . . . . . . 53 [7.5.10 AVTPDU-header creation](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56 [7.5.10.1 Treatment of shared AVTPDU-header fields](#page-56-0) . . . . . 57 [7.5.10.2 AVTPDU-common-header fields](#page-57-0) . . . . . . . . . . . 58 [7.5.10.3 AVTPDU-common-stream-header fields](#page-59-0) . . . . . . . 60 [7.5.10.4 AVTPDU-alternative-header fields](#page-61-0) . . . . . . . . . . 62 [7.5.10.5 61883\\_IIDC-header fields](#page-61-1) . . . . . . . . . . . . . . . 62 [7.5.10.6 AAF-header fields](#page-63-0) . . . . . . . . . . . . . . . . . . . 64 [7.5.10.7 ACF-header fields](#page-65-0) . . . . . . . . . . . . . . . . . . . 66 [7.5.10.8 ACF-message creation](#page-66-0) . . . . . . . . . . . . . . . . . 67 [7.5.10.9 CRF-header fields](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [7.5.10.10 RVF-header fields](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [7.5.11 AVTPDU-header inspection](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [7.6 Meta data handling](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.6.1 Meta data item types](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . 76 [7.6.1.1 IEEE1722 common stream header](#page-75-1) . . . . . . . . . . 76 [7.6.1.2 IEEE1722 IEC68133/IIDC specific stream header](#page-75-2) . . 76 [7.6.1.3 IEEE1722 AAF specific stream header](#page-77-0) . . . . . . . . 78 [7.6.1.4 IEEE1722 RVF stream header](#page-78-0) . . . . . . . . . . . . 79 [7.6.1.5 IEEE1722 CRF stream header](#page-79-0) . . . . . . . . . . . . 80 [7.6.1.6 IEEE1722 ACF stream \(NTSCF/TSCF\) header](#page-80-0) . . . 81 [7.6.1.7 IEEE1722 stream interaction with lower layer](#page-83-0) . . . . 84

[7.7 Error Classification](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [7.7.1 Development Errors](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [7.7.2 Runtime Errors](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [7.7.3 Production Errors](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . 87 [7.7.4 Extended Production Errors](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [7.8 Security Events](#page-86-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[8 API specification](#page-87-0) 88

4 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[8.1 API Parameter Checking](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.2 Imported types](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [8.3 Type definitions](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.3.1 IEEE1722Tp\\_ConfigType](#page-88-1) . . . . . . . . . . . . . . . . . . . . 89 [8.3.2 IEEE1722Tp\\_StreamIndexType](#page-89-0) . . . . . . . . . . . . . . . . 90 [8.3.3 IEEE1722Tp\\_StreamStateType](#page-89-1) . . . . . . . . . . . . . . . . 90 [8.3.4 IEEE1722Tp\\_CommonStreamHeaderType](#page-90-0) . . . . . . . . . . 91 [8.3.5 IEEE1722Tp\\_TxIec68133IidcType](#page-93-0) . . . . . . . . . . . . . . . 94 [8.3.6 IEEE1722Tp\\_RxIec68133IidcType](#page-94-0) . . . . . . . . . . . . . . . 95 [8.3.7 IEEE1722Tp\\_TxIec68133Type](#page-96-0) . . . . . . . . . . . . . . . . . 97 [8.3.8 IEEE1722Tp\\_RxIec68133Type](#page-97-0) . . . . . . . . . . . . . . . . . 98 [8.3.9 IEEE1722Tp\\_TxIec68133CipNoSphType](#page-102-0) . . . . . . . . . . . 103 [8.3.10 IEEE1722Tp\\_RxIec68133CipNoSphType](#page-104-0) . . . . . . . . . . . 105 [8.3.11 IEEE1722Tp\\_TxIec68133CipWithSphType](#page-110-0) . . . . . . . . . . 111 [8.3.12 IEEE1722Tp\\_RxIec68133CipWithSphType](#page-112-0) . . . . . . . . . . 113 [8.3.13 IEEE1722Tp\\_TxAafPcmType](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [8.3.14 IEEE1722Tp\\_RxAafPcmType](#page-119-0) . . . . . . . . . . . . . . . . . . 120 [8.3.15 IEEE1722Tp\\_TxAafAes3Type](#page-121-0) . . . . . . . . . . . . . . . . . 122 [8.3.16 IEEE1722Tp\\_RxAafAes3Type](#page-122-0) . . . . . . . . . . . . . . . . . 123 [8.3.17 IEEE1722Tp\\_TxRvfType](#page-125-0) . . . . . . . . . . . . . . . . . . . . 126 [8.3.18 IEEE1722Tp\\_RxRvfType](#page-129-0) . . . . . . . . . . . . . . . . . . . . 130 [8.3.19 IEEE1722Tp\\_TxCrfType](#page-134-0) . . . . . . . . . . . . . . . . . . . . 135 [8.3.20 IEEE1722Tp\\_RxCrfType](#page-137-0) . . . . . . . . . . . . . . . . . . . . 138 [8.4 Function definitions](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 141 [8.4.1 Generic Functions](#page-140-1) . . . . . . . . . . . . . . . . . . . . . . . . 141 [8.4.1.1 IEEE1722Tp\\_Init](#page-140-2) . . . . . . . . . . . . . . . . . . . . 141 [8.4.1.2 IEEE1722Tp\\_DeInit](#page-141-0) . . . . . . . . . . . . . . . . . . 142 [8.4.1.3 IEEE1722Tp\\_GetVersionInfo](#page-142-0) . . . . . . . . . . . . . 143 [8.4.2 Control Functions](#page-142-1) . . . . . . . . . . . . . . . . . . . . . . . . 143 [8.4.2.1 IEEE1722Tp\\_ActivateStream](#page-142-2) . . . . . . . . . . . . . 143 [8.4.2.2 IEEE1722Tp\\_DeactivateStream](#page-143-0) . . . . . . . . . . . . 144 [8.4.3 Communication Functions](#page-144-0) . . . . . . . . . . . . . . . . . . . 145 [8.4.3.1 IEEE1722Tp\\_Transmit](#page-144-1) . . . . . . . . . . . . . . . . . 145 [8.4.3.2 IEEE1722Tp\\_ReleaseRxBuffer](#page-144-2) . . . . . . . . . . . . 145

[8.5 Callback notifications](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [8.5.1 IEEE1722Tp\\_TxConfirmation](#page-145-1) . . . . . . . . . . . . . . . . . . 146 [8.5.2 IEEE1722Tp\\_RxIndication](#page-146-0) . . . . . . . . . . . . . . . . . . . 147 [8.6 Scheduled functions](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [8.6.1 IEEE1722Tp\\_MainFunctionTx](#page-147-0) . . . . . . . . . . . . . . . . . 148 [8.6.2 IEEE1722Tp\\_MainFunctionRx](#page-147-1) . . . . . . . . . . . . . . . . . 148 [8.7 Expected interfaces](#page-147-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 [8.7.1 Mandatory interfaces](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . 149 [8.7.2 Optional interfaces](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . 149 [8.8 Service Interfaces](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150

[9 Sequence diagrams](#page-150-0) 151

5 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[9.1 IEEE1722 stream transmission](#page-150-1) . . . . . . . . . . . . . . . . . . . . . . 151 [9.2 IEEE1722 stream reception](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . 152

[10.1 How to read this chapter](#page-152-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [10.2 Containers and configuration parameters](#page-152-2) . . . . . . . . . . . . . . . . . 153 [10.2.1 IEEE1722Tp](#page-152-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 153 [10.2.2 IEEE1722TpGeneral](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . 154 [10.2.3 IEEE1722TpConfig](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.3.1 IEEE1722Tp Lower Layer Pdu configuration](#page-160-0) . . . . . 161 [10.2.4 IEEE1722Tp stream configuration](#page-165-0) . . . . . . . . . . . . . . . 166 [10.2.4.1 IEEE1722Tp Upper Layer Pdu configuration](#page-171-0) . . . . . 172 [10.2.4.2 IEEE1722TpStreamTxQueue](#page-177-0) . . . . . . . . . . . . . 178 [10.2.4.3 IEEE1722TpStreamRxQueue](#page-178-0) . . . . . . . . . . . . . 179 [10.2.4.4 IEEE1722TpStreamSubtype](#page-180-0) . . . . . . . . . . . . . . 181 [10.2.4.5 IEEE1722TpStreamCRF](#page-182-0) . . . . . . . . . . . . . . . . 183 [10.2.4.6 IEEE1722TpStreamAAF](#page-186-0) . . . . . . . . . . . . . . . . 187 [10.2.4.7 IEEE1722TpStreamIIDC](#page-197-0) . . . . . . . . . . . . . . . . 198 [10.2.4.8 IEEE1722TpStreamRVF](#page-203-0) . . . . . . . . . . . . . . . . 204 [10.2.4.9 IEEE1722TpStreamACF](#page-211-0) . . . . . . . . . . . . . . . . 212 [10.2.4.10 IEEE1722TpStreamAcfCan](#page-216-0) . . . . . . . . . . . . . . 217 [10.2.4.11 IEEE1722TpStreamAcfLin](#page-229-0) . . . . . . . . . . . . . . . 230

[10.3 Published Information](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 233

[lease R23-11](#page-234-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 235 [B.1.1 Added Specification Items in R23-11](#page-234-2) . . . . . . . . . . . . . . 235 [B.1.2 Changed Specification Items in R23-11](#page-243-0) . . . . . . . . . . . . 244 [B.1.3 Deleted Specification Items in R23-11](#page-243-1) . . . . . . . . . . . . . 244 [B.1.4 Added Constraints in R23-11](#page-243-2) . . . . . . . . . . . . . . . . . . 244 [B.1.5 Changed Constraints in R23-11](#page-244-0) . . . . . . . . . . . . . . . . 245 [B.1.6 Deleted Constraints in R23-11](#page-244-1) . . . . . . . . . . . . . . . . . 245

[lease R24-11](#page-244-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 245 [B.2.1 Added Constraints in R24-11](#page-244-3) . . . . . . . . . . . . . . . . . . 245 [B.2.2 Changed Constraints in R24-11](#page-245-0) . . . . . . . . . . . . . . . . 246 [B.2.3 Deleted Constraints in R24-11](#page-245-1) . . . . . . . . . . . . . . . . . 246 [B.2.4 Added Specification Items in R24-11](#page-245-2) . . . . . . . . . . . . . . 246 [B.2.5 Changed Specification Items in R24-11](#page-246-0) . . . . . . . . . . . . 247 [B.2.6 Deleted Specification Items in R24-11](#page-246-1) . . . . . . . . . . . . . 247

[A Not applicable requirements](#page-233-0) 234

[B Change history of AUTOSAR traceable items](#page-234-0) 235

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-234-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-244-2)

6 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[10 Configuration specification](#page-152-0) 153

Module

• IEEE1722Tp streams used for audio, video streaming, interaction with a media clock (clock reference format) and ACF-messages for CAN and LIN interact only with CDDs which act as stream data producer or stream data consumer. Exchange of data with AUTOSAR standardized BSW software modules (e.g. COM, LdCom) is supported - RTE is not supported. This may be introduced after R24-

7 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Known Limitations**

11.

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

8 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

9 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

10 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

11 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

12 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

13 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

<span id="page-13-7"></span><span id="page-13-6"></span>[4] IEEE Std 802.1AS-2011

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

14 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

15 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

[\[1,](#page-13-3) IEEE1722] specifies an AVTP presentation time which is available in each of the defined AVTP stream data subtypes, except for [NTSCF](#page-8-12). The IEEE1722Tp module need access to the current synchronized time as described in [Section](#page-15-2) [5.2.](#page-15-2) An alternative to call StbM\_GetCurrentTime API is to call EthIf\_GetCurrentTimeTuple, which may support more accurate time, since it directly gets the current synchronized global

16 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

[\[CP\\_SWS\\_IEEE1722Tp\\_91025\]](#page-144-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91026\]](#page-144-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91029\]](#page-145-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91030\]](#page-146-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00015\]](#page-31-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00016\]](#page-31-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00017\]](#page-33-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00018\]](#page-33-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00019\]](#page-33-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00020\]](#page-34-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00021\]](#page-35-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00022\]](#page-35-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00023\]](#page-35-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00024\]](#page-35-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00025\]](#page-36-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00026\]](#page-36-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-37-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00028\]](#page-39-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00029\]](#page-39-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00030\]](#page-39-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00031\]](#page-39-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00032\]](#page-40-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00033\]](#page-41-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00034\]](#page-41-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00035\]](#page-41-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00036\]](#page-42-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00037\]](#page-43-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00038\]](#page-44-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00039\]](#page-44-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-44-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00041\]](#page-44-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-45-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00043\]](#page-45-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00044\]](#page-45-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00045\]](#page-46-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00046\]](#page-46-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00047\]](#page-46-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-56-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-56-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-57-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00077\]](#page-57-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00078\]](#page-58-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00079\]](#page-58-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00080\]](#page-59-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-59-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00082\]](#page-59-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00083\]](#page-59-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00084\]](#page-60-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00085\]](#page-60-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00086\]](#page-60-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00087\]](#page-60-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-61-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-62-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00090\]](#page-62-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00091\]](#page-63-1)

5

The following tables reference the requirements specified in [\[6,](#page-13-9) RS-IEEE1722] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

5

17 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

18 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-64-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00093\]](#page-64-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00094\]](#page-65-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00095\]](#page-65-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00096\]](#page-66-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00097\]](#page-67-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-67-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-67-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-68-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00101\]](#page-69-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00102\]](#page-69-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00103\]](#page-70-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00104\]](#page-71-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00105\]](#page-73-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00106\]](#page-73-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00107\]](#page-74-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00108\]](#page-91-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00109\]](#page-91-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00110\]](#page-91-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00111\]](#page-91-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00112\]](#page-92-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00113\]](#page-92-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00114\]](#page-92-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00115\]](#page-93-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00116\]](#page-94-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00117\]](#page-95-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00118\]](#page-95-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00119\]](#page-95-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00120\]](#page-96-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00121\]](#page-96-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00122\]](#page-97-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00123\]](#page-98-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00124\]](#page-99-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00125\]](#page-99-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00126\]](#page-99-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00127\]](#page-100-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00128\]](#page-100-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00129\]](#page-100-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00130\]](#page-100-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00131\]](#page-101-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00132\]](#page-101-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00133\]](#page-101-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00134\]](#page-102-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00135\]](#page-102-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00136\]](#page-103-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00137\]](#page-103-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00138\]](#page-104-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00139\]](#page-104-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00140\]](#page-106-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00141\]](#page-106-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00142\]](#page-106-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00143\]](#page-107-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00144\]](#page-107-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00145\]](#page-107-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00146\]](#page-108-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00147\]](#page-108-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00148\]](#page-108-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00149\]](#page-108-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00150\]](#page-109-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00151\]](#page-109-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00152\]](#page-109-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00153\]](#page-110-1)

4

**Requirement Description Satisfied by**

Module

4

5

5

19 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00154\]](#page-110-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00155\]](#page-111-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00156\]](#page-111-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00157\]](#page-112-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00158\]](#page-112-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00159\]](#page-114-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00160\]](#page-114-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00161\]](#page-114-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00162\]](#page-115-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00163\]](#page-115-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00164\]](#page-115-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00165\]](#page-115-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00166\]](#page-116-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00167\]](#page-116-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00168\]](#page-116-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00169\]](#page-117-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00170\]](#page-117-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00171\]](#page-117-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00172\]](#page-117-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00173\]](#page-118-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00174\]](#page-119-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00175\]](#page-120-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00176\]](#page-120-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00177\]](#page-120-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00178\]](#page-121-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00179\]](#page-121-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00180\]](#page-122-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00181\]](#page-123-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00182\]](#page-123-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00183\]](#page-124-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00184\]](#page-124-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00185\]](#page-124-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00186\]](#page-124-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00187\]](#page-125-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00188\]](#page-125-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00189\]](#page-126-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00190\]](#page-127-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00191\]](#page-127-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00192\]](#page-127-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00193\]](#page-127-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00194\]](#page-128-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00195\]](#page-128-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00196\]](#page-128-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00197\]](#page-130-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00198\]](#page-130-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00199\]](#page-131-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00200\]](#page-131-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00201\]](#page-131-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00202\]](#page-131-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00203\]](#page-132-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00204\]](#page-132-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00205\]](#page-132-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00206\]](#page-133-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00207\]](#page-133-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00208\]](#page-133-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00209\]](#page-133-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00210\]](#page-134-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00211\]](#page-134-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00212\]](#page-135-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00213\]](#page-135-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00214\]](#page-136-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00215\]](#page-136-1)

4

**Requirement Description Satisfied by**

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_00216\]](#page-136-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00217\]](#page-138-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00218\]](#page-138-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00219\]](#page-138-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00220\]](#page-138-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00221\]](#page-139-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00222\]](#page-139-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00223\]](#page-139-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00224\]](#page-140-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00225\]](#page-140-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91004\]](#page-90-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91005\]](#page-93-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91006\]](#page-94-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91007\]](#page-96-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91008\]](#page-97-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91009\]](#page-102-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91010\]](#page-104-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91011\]](#page-110-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91012\]](#page-112-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91013\]](#page-118-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91014\]](#page-119-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91015\]](#page-121-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91016\]](#page-122-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91017\]](#page-125-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91018\]](#page-129-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91031\]](#page-147-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91032\]](#page-147-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00001\]](#page-38-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00002\]](#page-38-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00003\]](#page-38-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00004\]](#page-38-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00005\]](#page-43-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_91019\]](#page-134-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91033\]](#page-137-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00005\]](#page-28-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00006\]](#page-28-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00007\]](#page-28-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00008\]](#page-28-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00009\]](#page-28-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00010\]](#page-29-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00011\]](#page-29-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91003\]](#page-89-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91027\]](#page-142-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91028\]](#page-143-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00019\]](#page-33-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00039\]](#page-44-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-44-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91031\]](#page-147-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91032\]](#page-147-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00030\]](#page-39-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00041\]](#page-44-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-45-1)

4

**Requirement Description Satisfied by**

IEEE1722Tp module media clock

IEEE1722Tp module immediate and deferred transmission request

IEEE1722Tp module immediate and deferred reception processing

5

20 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

[\[CP\\_SWS\\_IEEE1722Tp\\_00065\]](#page-52-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00066\]](#page-52-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00067\]](#page-53-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00068\]](#page-53-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00069\]](#page-53-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00070\]](#page-53-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00071\]](#page-53-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00072\]](#page-54-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-54-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00048\]](#page-47-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00049\]](#page-48-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00050\]](#page-48-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00051\]](#page-48-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00052\]](#page-48-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00053\]](#page-49-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-49-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00055\]](#page-50-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00056\]](#page-50-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00057\]](#page-50-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00058\]](#page-50-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00059\]](#page-50-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00060\]](#page-51-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00061\]](#page-51-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00062\]](#page-51-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00063\]](#page-51-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00064\]](#page-51-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00056\]](#page-50-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00057\]](#page-50-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00058\]](#page-50-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00059\]](#page-50-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00060\]](#page-51-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00061\]](#page-51-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00062\]](#page-51-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00063\]](#page-51-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00064\]](#page-51-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00065\]](#page-52-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00066\]](#page-52-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00067\]](#page-53-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00068\]](#page-53-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00069\]](#page-53-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00070\]](#page-53-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00071\]](#page-53-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00072\]](#page-54-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-54-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_91002\]](#page-89-3)

4

**Requirement Description Satisfied by**

bus frames

IEEE1722Tp module encaspulates

IEEE1722Tp module collecting bus

IEEE1722Tp module transmit trigger conditions for collected bus frames

IEEE1722Tp module bus frame

IEEE1722Tp module definition of

5

21 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

22 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00108\]](#page-91-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00109\]](#page-91-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00110\]](#page-91-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00111\]](#page-91-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00112\]](#page-92-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00113\]](#page-92-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00114\]](#page-92-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00115\]](#page-93-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00116\]](#page-94-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00117\]](#page-95-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00118\]](#page-95-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00119\]](#page-95-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00120\]](#page-96-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00121\]](#page-96-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00122\]](#page-97-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00123\]](#page-98-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00124\]](#page-99-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00125\]](#page-99-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00126\]](#page-99-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00127\]](#page-100-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00128\]](#page-100-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00129\]](#page-100-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00130\]](#page-100-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00131\]](#page-101-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00132\]](#page-101-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00133\]](#page-101-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00134\]](#page-102-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00135\]](#page-102-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00136\]](#page-103-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00137\]](#page-103-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00138\]](#page-104-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00139\]](#page-104-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00140\]](#page-106-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00141\]](#page-106-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00142\]](#page-106-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00143\]](#page-107-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00144\]](#page-107-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00145\]](#page-107-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00146\]](#page-108-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00147\]](#page-108-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00148\]](#page-108-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00149\]](#page-108-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00150\]](#page-109-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00151\]](#page-109-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00152\]](#page-109-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00153\]](#page-110-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00154\]](#page-110-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00155\]](#page-111-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00156\]](#page-111-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00157\]](#page-112-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00158\]](#page-112-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00159\]](#page-114-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00160\]](#page-114-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00161\]](#page-114-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00162\]](#page-115-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00163\]](#page-115-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00164\]](#page-115-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00165\]](#page-115-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00166\]](#page-116-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00167\]](#page-116-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00168\]](#page-116-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00169\]](#page-117-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00170\]](#page-117-1)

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

23 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00171\]](#page-117-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00172\]](#page-117-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00173\]](#page-118-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00174\]](#page-119-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00175\]](#page-120-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00176\]](#page-120-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00177\]](#page-120-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00178\]](#page-121-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00179\]](#page-121-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00180\]](#page-122-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00181\]](#page-123-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00182\]](#page-123-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00183\]](#page-124-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00184\]](#page-124-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00185\]](#page-124-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00186\]](#page-124-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00187\]](#page-125-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00188\]](#page-125-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00189\]](#page-126-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00190\]](#page-127-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00191\]](#page-127-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00192\]](#page-127-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00193\]](#page-127-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00194\]](#page-128-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00195\]](#page-128-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00196\]](#page-128-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00197\]](#page-130-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00198\]](#page-130-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00199\]](#page-131-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00200\]](#page-131-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00201\]](#page-131-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00202\]](#page-131-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00203\]](#page-132-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00204\]](#page-132-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00205\]](#page-132-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00206\]](#page-133-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00207\]](#page-133-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00208\]](#page-133-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00209\]](#page-133-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00210\]](#page-134-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00211\]](#page-134-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00212\]](#page-135-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00213\]](#page-135-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00214\]](#page-136-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00215\]](#page-136-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00216\]](#page-136-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00217\]](#page-138-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00218\]](#page-138-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00219\]](#page-138-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00220\]](#page-138-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00221\]](#page-139-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00222\]](#page-139-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00223\]](#page-139-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00224\]](#page-140-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00225\]](#page-140-4) [\[CP\\_SWS\\_IEEE1722Tp\\_91004\]](#page-90-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91005\]](#page-93-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91006\]](#page-94-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91007\]](#page-96-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91008\]](#page-97-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91009\]](#page-102-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91010\]](#page-104-3)

4

**Requirement Description Satisfied by**

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_91011\]](#page-110-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91012\]](#page-112-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91013\]](#page-118-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91014\]](#page-119-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91015\]](#page-121-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91016\]](#page-122-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91017\]](#page-125-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91018\]](#page-129-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91019\]](#page-134-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91033\]](#page-137-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-140-5) [\[CP\\_SWS\\_IEEE1722Tp\\_91023\]](#page-141-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_91023\]](#page-141-1) [\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-142-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00002\]](#page-27-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00004\]](#page-27-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00012\]](#page-29-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00013\]](#page-30-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00014\]](#page-30-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-140-5)

[\[CP\\_SWS\\_IEEE1722Tp\\_91021\]](#page-86-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00004\]](#page-27-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00012\]](#page-29-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00013\]](#page-30-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00014\]](#page-30-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00226\]](#page-87-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00227\]](#page-87-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91001\]](#page-88-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00006\]](#page-74-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00007\]](#page-75-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00008\]](#page-76-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00009\]](#page-77-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00010\]](#page-77-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00011\]](#page-78-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00012\]](#page-79-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00013\]](#page-79-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00014\]](#page-80-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00015\]](#page-80-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00016\]](#page-81-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00017\]](#page-81-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00018\]](#page-81-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00019\]](#page-82-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00020\]](#page-82-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00021\]](#page-83-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00022\]](#page-83-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00023\]](#page-84-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00024\]](#page-84-2)

4

**Requirement Description Satisfied by**

<span id="page-23-6"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-23-1"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-23-2"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-23-7"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-23-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-23-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

able to initialize variables and hardware in a separate initialization

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

configuration and conditions for

<span id="page-23-4"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[CP\\_SWS\\_IEEE1722Tp\\_91020\]](#page-85-1)

<span id="page-23-0"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[CP\\_SWS\\_IEEE1722Tp\\_00001\]](#page-26-2)

5

24 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

development errors.

detecting an error

post-build configuration

<span id="page-23-8"></span>**[SRS\_BSW\_00310]** API naming convention [\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-140-5)

Module

[\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-142-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-142-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-140-5)

[\[CP\\_SWS\\_IEEE1722Tp\\_91001\]](#page-88-2) [\[CP\\_SWS\\_IEEE1722Tp\\_91002\]](#page-89-3) [\[CP\\_SWS\\_IEEE1722Tp\\_91003\]](#page-89-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-1)

4

**Table 6.1: Requirements Tracing**

25 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

module shall return immediately

<span id="page-24-3"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-24-4"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-24-2"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-24-1"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-24-0"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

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

26 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

The following scenarios are supported by the IEEE1722Tp module:

is defined in [Chapter](#page-87-0) [8,](#page-87-0) while the configuration is defined in [Chapter](#page-152-0) [10.](#page-152-0)

Module

• Processing of reception indication for configured IEEE1722 streams of AVTP stream data subtypes [AAF](#page-8-6), [61883\\_IIDC](#page-8-8) and [RVF](#page-8-7). Including forwarding via the

• Processing of transmission request for configured IEEE1722 streams of AVTP

• Processing of reception indication for configured IEEE1722 streams of AVTP stream data subtype [CRF](#page-8-9). Including forwarding via the LSduR to the correspond-

• Processing of transmission requests via LSduR for L-SDUs of type CAN and LIN. Including encapsulation to ACF-messages with corresponding ACF-messagetype ([ACF\\_CAN](#page-8-4), [ACF\\_CAN\\_BRIEF](#page-8-10) or [ACF\\_LIN](#page-8-5)), adding ACF-message to configured ACF-stream and perform a transmission request based on the transmission

• Processing of reception indication for configured IEEE1722 streams of AVTP stream data subtype [ACF](#page-8-13). Including inspection of the ACF-message-payload, unpacking of ACF-messages, may queueing L-SDUs and forwarding the L-SDUs

This section contains description of auxiliary functionality of the IEEE1722Tp module.

The IEEE1722Tp module is initialized via [IEEE1722Tp\\_Init](#page-140-6), and de-initialized via [IEEE1722Tp\\_DeInit](#page-141-2). Except for [IEEE1722Tp\\_GetVersionInfo](#page-142-5) and [IEEE1722Tp\\_Init](#page-140-6), the API functions of the IEEE1722Tp module may only be called

• Set all PDUs of all configured [IEEE1722TpLowerLayerPduPool](#page-160-1)s,

[IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0)s to state [PDU\\_AVAILABLE](#page-88-3).

27 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0)s, and

LSduR to the corresponding local stream data consumer.

ing local media clock consumer.

trigger conditions.

<span id="page-26-0"></span>**7.2 Module Handling**

after the module has been properly initialized.

<span id="page-26-2"></span>**[CP\_SWS\_IEEE1722Tp\_00001]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-0)

• Initializes all internal variables.

• Flush all internal queues.

<span id="page-26-1"></span>**7.2.1 Initialization**

stream data subtypes [CRF](#page-8-9) initiated by a media clock provider

via the LSduR to the corresponding destination module(s)

dA call to [IEEE1722Tp\\_Init](#page-140-6) shall perform the following actions:

Module

.

• Set all configured [IEEE1722TpStream](#page-166-0)s to state [IEEE1722TP\\_STREAM\\_DEAC-](#page-89-4)

• Set the sequence number of each configured [IEEE1722TpStream](#page-166-0) that carries

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00001\]](#page-26-2): Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on

dA call to [IEEE1722Tp\\_DeInit](#page-141-2) sets the IEEE1722Tp module back to the uninitialized

dIf development error reporting is enabled via [IEEE1722TpDevErrorDetect](#page-154-0), the IEEE1722Tp module shall call Det\_ReportError with the error code [IEEE1722TP\\_E\\_UNINIT](#page-85-2) when any API other than [IEEE1722Tp\\_Init](#page-140-6) or

dWhen [IEEE1722Tp\\_Init](#page-140-6) is called in initialized state, the IEEE1722Tp module shall not re-initialize its internal variables, flush its internal queues or change the state of PDUs or streams. It shall instead call Det\_ReportError with the error code [IEEE1722TP\\_E\\_REINIT](#page-85-3) if development error reporting is enabled (see

28 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-23-2) [SRS\\_BSW\\_00386,](#page-23-3) [SRS\\_BSW\\_00450](#page-24-0)

[IEEE1722Tp\\_GetVersionInfo](#page-142-5) is called in uninitialized state.c

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-23-2) [SRS\\_BSW\\_00386](#page-23-3)

a sequence number in its AVTPDU-header format to 00<sup>16</sup>

• Set the IEEE1722Tp module to initialized state.

[TIVATED](#page-89-4)

AVTPDU-common-header fields.

<span id="page-27-0"></span>**[CP\_SWS\_IEEE1722Tp\_00002]** *Status:* DRAFT

<span id="page-27-1"></span>**[CP\_SWS\_IEEE1722Tp\_00003]** *Status:* DRAFT

<span id="page-27-2"></span>**[CP\_SWS\_IEEE1722Tp\_00004]** *Status:* DRAFT

[IEEE1722TpDevErrorDetect](#page-154-0)).c

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-23-1)

c

state.c

Module

<span id="page-28-0"></span>**7.3 State handling**

<span id="page-28-1"></span>**7.3.1 State handling of streams**

<span id="page-28-2"></span>**[CP\_SWS\_IEEE1722Tp\_00005]** *Status:* DRAFT

<span id="page-28-3"></span>**[CP\_SWS\_IEEE1722Tp\_00006]** *Status:* DRAFT

<span id="page-28-4"></span>**[CP\_SWS\_IEEE1722Tp\_00007]** *Status:* DRAFT

<span id="page-28-5"></span>**[CP\_SWS\_IEEE1722Tp\_00008]** *Status:* DRAFT

<span id="page-28-6"></span>**[CP\_SWS\_IEEE1722Tp\_00009]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-89-4)c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5) and return with E\_OK.c

dIEEE1722Tp module shall maintain for each stream of all configured [IEEE1722TpStream](#page-166-0)s two states: state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5) and

dIf [IEEE1722Tp\\_ActivateStream](#page-142-6) is called and the given [StreamIndex](#page-142-7) refer to a [IEEE1722TpStream](#page-166-0) which already is in state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5),

dIf [IEEE1722Tp\\_ActivateStream](#page-142-6) is called and the given [StreamIndex](#page-142-7) refer to a [IEEE1722TpStream](#page-166-0) which is in state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-89-4), then the IEEE1722Tp module shall set the state of this [IEEE1722TpStream](#page-166-0) to

dIf [IEEE1722Tp\\_DeactivateStream](#page-143-2) is called and the given [StreamIndex](#page-143-3) refer to a [IEEE1722TpStream](#page-166-0) which already in state [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-89-4),

dIf [IEEE1722Tp\\_DeactivateStream](#page-143-2) is called and the given [StreamIndex](#page-143-3) refer to a [IEEE1722TpStream](#page-166-0) which is in state [IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5), then the IEEE1722Tp module shall set the state of this [IEEE1722TpStream](#page-166-0) to

29 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

then the IEEE1722Tp module shall ignore the call and return with E\_OK.c

[IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-89-4) and return with E\_OK.c

then the IEEE1722Tp module shall ignore the call and return with E\_OK.c

Module

<span id="page-29-1"></span>**[CP\_SWS\_IEEE1722Tp\_00010]** *Status:* DRAFT

stored PduId and flush the queue.c

<span id="page-29-2"></span>**[CP\_SWS\_IEEE1722Tp\_00011]** *Status:* DRAFT

<span id="page-29-0"></span>**7.3.2 State handling of PDUs**

<span id="page-29-3"></span>**[CP\_SWS\_IEEE1722Tp\_00012]** *Status:* DRAFT

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-23-2) [SRS\\_BSW\\_00386](#page-23-3)

specified.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

dIf the state of a [IEEE1722TpStream](#page-166-0) transit from [IEEE1722TP\\_STREAM\\_ACTI-](#page-89-5)[VATED](#page-89-5) to [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-89-4) and this [IEEE1722TpStream](#page-166-0) has a [IEEE1722TpStreamRxQueue](#page-179-0) configured, then the IEEE1722Tp module call for each entry in the queue LSduR\_IEEE1722TpReleaseRxBuffer with the TxPduId set to

dIf the state of a [IEEE1722TpStream](#page-166-0) transit from [IEEE1722TP\\_STREAM\\_ACTI-](#page-89-5)[VATED](#page-89-5) to [IEEE1722TP\\_STREAM\\_DEACTIVATED](#page-89-4) and this [IEEE1722TpStream](#page-166-0) has a [IEEE1722TpStreamTxQueue](#page-177-1) configured, then the IEEE1722Tp module shall call for each entry in the queue LSduR\_IEEE1722TpTxConfirmation with TxPduId set

PDUs are used to transfer data across the layers in the AUTOSAR communication stack. The IEEEE1722Tp module provide the possibility to configure so-called "PDU-pools". Each [IEEE1722TpStream](#page-166-0) references an [IEEE1722TpLowerLayerPduPool](#page-160-1) to interchange data with the lower layers, and optionally it could aggregate either a set of [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) or a set of [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0) to interchange data with the upper layers. The IEEE1722Tp module act as a pass-through module and is requested to transmit data via PDUs and indicated to receive data via PDUs. Independent of the interaction direction (either interaction with the upper layer or with the lower layer), the IEEE1722Tp module has to maintain the usage-state of PDUs from the according

PDU-pool. Therefore PDUs have two states [PDU\\_IN\\_USE](#page-88-4) or [PDU\\_AVAILABLE](#page-88-3).

Note: The definition of [PDU\\_IN\\_USE](#page-88-4) or [PDU\\_AVAILABLE](#page-88-3) represent only the functional behavior, but not the implementation, since the state of a PDU is kept locally and is not propagated to other modules. Therefore, no type definition for the PDU state is

dIEEE1722Tp module shall maintain for each PDU

30 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[o](#page-173-0)f all configured [IEEE1722TpLowerLayerPduPool](#page-160-1)s,

to stored PduId and result set to E\_NOT\_OK, and flush the queue.c

Module

[IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0)s and [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0)s

dIf the IEEE1722Tp module is requested to transmit data or is indicated to receive data, or if transmission confirmation or release reception buffer is indicated, then the IEEE1722Tp module shall check the state of the PDU according the given PDU-ID:

• If the PDU of the given PDU-ID is in state [PDU\\_AVAILABLE](#page-88-3) and requested to be transmitted or indicated to be received, then the IEEE1722Tp module shall set the state of this PDU to [PDU\\_IN\\_USE](#page-88-4). Otherwise the IEEE1722Tp module shall abort further handling, report a runtime error [IEEE1722TP\\_E\\_PDU\\_STATE\\_-](#page-86-5)

• If the PDU of the given PDU-ID is in state [PDU\\_IN\\_USE](#page-88-4) and transmission confirmation or release reception buffer is indicated, then the IEEE1722Tp module shall set the state of this PDU to [PDU\\_AVAILABLE](#page-88-3). Otherwise the IEEE1722Tp module shall abort further handling, report an runtime error [IEEE1722TP\\_E\\_-](#page-86-5)

dIf the IEEE1722Tp module is requested to transmit data and the function call return with E\_NOT\_OK, then the IEEE1722Tp module shall set the state of the affected PDU

The IEEE1722Tp module need to know the current synchronized global time and its

• evaluate presentation time for ACF-messages received via an ACF-stream with

• determine the state of the current synchronized time to set the tu (time uncertain)

31 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0)

[TRANSITION\\_FAILED](#page-86-5) and, if possible return with E\_NOT\_OK.

two states: state [PDU\\_AVAILABLE](#page-88-3) and state [PDU\\_IN\\_USE](#page-88-4)c

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-23-2) [SRS\\_BSW\\_00386](#page-23-3)

[PDU\\_STATE\\_TRANSITION\\_FAILED](#page-86-5) and return.

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-23-2) [SRS\\_BSW\\_00386](#page-23-3)

<span id="page-30-1"></span>**[CP\_SWS\_IEEE1722Tp\_00013]** *Status:* DRAFT

<span id="page-30-2"></span>**[CP\_SWS\_IEEE1722Tp\_00014]** *Status:* DRAFT

<span id="page-30-0"></span>**7.4 Global time related handling**

state. This is needed for several scenario, e.g.:

• determine the avtp timestamp for transmission

• determine the message timestamp for ACF-messages

to [PDU\\_AVAILABLE](#page-88-3).c

headerfield value

c

Module

Note: The IEEE1722Tp module could retrieve the current synchronized global time either via a call of EthIf\_GetCurrentTimeTuple or StbM\_GetCurrentTime. See

Each [IEEE1722TpStream](#page-166-0) need to know from which global time source the current global synchronized time is retrieved. An [IEEE1722TpStream](#page-166-0) could reference an StbMSynchronizedTimeBase via [IEEE1722TpStbMSynchronizedTimeBaseRef](#page-170-0). With this reference the IEEE1722Tp module derive the StbMSynchronizedTimeBaseIdentifier for

dIf an [IEEE1722TpStream](#page-166-0) reference a StbMSynchronizedTimeBase via [IEEE1722TpStbMSynchronizedTimeBaseRef](#page-170-0) and StbM\_GetCurrentTime or StbM\_GetTimeBaseStatus need to be called, then the IEEE1722Tp module shall derive the StbMSynchronizedTimeBaseIdentifier from the referenced StbM-

Additionally an [IEEE1722TpStream](#page-166-0) could reference an EthIfClkUnit via [IEEE1722TpEthIfClkUnitRef](#page-169-0). This could be used, if a function call towards the StbM, to retrieve the current global synchronized time, impact the accuray such that the system timing requirement are violated. Therefore a call of EthIf\_GetCurrent-

dIf the IEEE1722Tp module reference EthIfClkUnit via [IEEE1722TpEthIfClkUnitRef](#page-169-0) and EthIf\_GetCurrentTimeTuple need to be called, then the IEEE1722Tp module shall derive the EthIfClkUnitIdx from the referenced EthIfClkUnit and use it as ClkUnitIdx, and derive the EthIf-PhysControllerIdx from the EthIfPhysController where the EthIfClkUnit

The IEEE1722Tp module communicate via transmit and reception APIs with other BSW modules. The communication processing is devided in transmission requests and reception indication. A simplified communication processing works as follow:

32 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

SynchronizedTimeBase and use it a timeBaseId for the function call.c

call of StbM\_GetCurrentTime or StbM\_GetTimeBaseStatus.

also [Section](#page-15-2) [5.2](#page-15-2) and [Section](#page-15-3) [5.3](#page-15-3)

<span id="page-31-1"></span>**[CP\_SWS\_IEEE1722Tp\_00015]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

TimeTuple may support a better accuracy.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

belongs to and use it as CtrlIdx for the function call.c

<span id="page-31-2"></span>**[CP\_SWS\_IEEE1722Tp\_00016]** *Status:* DRAFT

<span id="page-31-0"></span>**7.5 Communication**

Module

**Transmission**

**Reception**

• Arrival of transmission request

and return with E\_NOT\_OK

• Arrival of reception indication

and forward to LSduR

layer (e.g. audio CDD)

and return

processing and forward to LSduR

• Evaluate transmission request and internal states

• Evaluate reception indication and internal states

following communication scenarios have to be considered:

via LSduR to upper / lower layer (e.g. PduR / CanIf)

• If transmission request evaluation is successful, perform internal communication

• If transmission request evaluation fails, abort internal communication processing

• If reception evaluation is successful, perform internal communication processing

• If reception evaluation evaluation fail, abort internal communication processing

• UpperLayer-To-Stream-TxData: upper layer (e.g. audio CDD) forward data transmission via LSduR to IEEE1722Tp module. The IEEE1722Tp module create an

• LowerLayer-To-Stream-TxData: lower layer <Bus>-frames (e.g. CAN) forward reception indication via LSduR to IEEE1722Tp module. IEEE1722Tp module create an ACF-message and add tjos ACF-message to an IEEE1722 stream.

• Stream-To-UpperLayer-RxData: EthIf forward reception indication of an IEEE1722 stream via LSduR to IEEE1722Tp module. IEEE1722Tp inspect the received IEEE1722 stream, extract data and forward data via LSduR to upper

• Stream-To-UpperLowerLayer-RxTxData: EthIf forward reception indication of an IEEE1722 stream via LSduR to IEEE1722Tp module. IEEE1722Tp inspect the received IEEE1722 stream, extract <Bus>-frames (e.g. CAN) and forward data

33 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 stream and forward transmssion request via LSduR to EthIf

IEEE1722Tp module forward transmission request via LSduR to EthIf

The IEEE1722Tp module uses meta data as specified in [\[5,](#page-13-7) CP-SWS-BSWGeneral]. Basically, the IEEE1722Tp module act as intermediate layer to transfer provided data to IEEE1722 streams, and to extract data from received IEEE1722 streams and to forward the extracted data to the upper layer (e.g. IEEE1722 related applications). The

Module

In each communication scenarios the IEEE1722Tp module could consume and/or produce meta data. IEEE1722Tp consume meta data in the role of an callee. IEEE1722Tp produce meta data in the role of an caller. Independent if acting in the role of an callee or caller, the IEEE1722Tp need to know the meta data type. For each communication scenario meta data types are specified to be consumed and to be produced (see

The following sub chapters describe in detail the expected behaviour of the communication processing. Please note, API parameter checks are described in chapter

dIf a transmission request is indicated with a call of [IEEE1722Tp\\_Transmit](#page-144-5) and the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) which is in state [IEEE1722TP\\_-](#page-89-4) [STREAM\\_DEACTIVATED](#page-89-4), then the IEEE1722Tp module shall reject the transmission

dIf a transmission request is indicated with a call of [IEEE1722Tp\\_Transmit](#page-144-5) and the

• the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) which is in state

• the given [TxPduId](#page-144-6) refer to a PDU with KeepLocalPduBuffer set to TRUE

then the IEEE1722Tp module shall store the transmission request (including [TxPduId](#page-144-6), [PduInfoPtr](#page-144-7)) and return with E\_OK. Otherwise report runtime error [IEEE1722TP\\_-](#page-86-6)

dIf a transmission request is indicated with a call of [IEEE1722Tp\\_Transmit](#page-144-5) and the

34 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• this [IEEE1722TpStream](#page-166-0) has a [IEEE1722TpStreamTxQueue](#page-177-1) configured and

[Section](#page-75-0) [7.6.1\)](#page-75-0).

[Section](#page-87-1) [8.1](#page-87-1)

<span id="page-33-0"></span>**7.5.1 Transmission requests**

<span id="page-33-1"></span>**[CP\_SWS\_IEEE1722Tp\_00017]** *Status:* DRAFT

request by returning with E\_NOT\_OKc

<span id="page-33-2"></span>**[CP\_SWS\_IEEE1722Tp\_00018]** *Status:* DRAFT

following conditions are true:

<span id="page-33-3"></span>**[CP\_SWS\_IEEE1722Tp\_00019]** *Status:* DRAFT

following conditions are true:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5)

[E\\_TX\\_QUEUE\\_OVERRUN](#page-86-6) and return with E\_NOT\_OK.c

the queue has space to store a transmission request

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006](#page-19-1)

Module

• the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) which is in state

• the given [TxPduId](#page-144-6) refer to a PDU with KeepLocalPduBuffer set to FALSE

then the IEEE1722Tp module shall store the transmission request (including [TxPduId](#page-144-6), PDU payload given with PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength, and, if available, meta data given with PduInfoPtr.MetaDataPtr) and return with E\_OK. Otherwise the IEEE1722Tp module shall report a runtime error [IEEE1722TP\\_-](#page-86-6)

• this [IEEE1722TpStream](#page-166-0) has a [IEEE1722TpStreamTxQueue](#page-177-1) configured and

• Transmission requests which are available in a [IEEE1722TpStreamTxQueue](#page-177-1)

[IEEE1722TpStream](#page-166-0) of sub type [IEEE1722TpStreamACF](#page-211-1) may impact performance and waste resources, since the transmission request is stored in the transmission request queue and within the internal processing, in an

• Usage of [IEEE1722TpStreamTxQueue](#page-177-1) in combination with a

dIf a transmission request is indicated with a call of [IEEE1722Tp\\_Transmit](#page-144-5), the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) which is in state [IEEE1722TP\\_-](#page-89-5) [STREAM\\_ACTIVATED](#page-89-5) and no [IEEE1722TpStreamTxQueue](#page-177-1) is configured, then this transmission request shall immediately be forwarded to the internal transmission re-

• Transmission requests for [IEEE1722TpStream](#page-166-0) where no [IEEE1722TpStreamTxQueue](#page-177-1) is available are processed immediately.

• Refer to [Section](#page-34-0) [7.5.2](#page-34-0) for details on internal transmission request processing.

A transmission request is handled in the internal transmission request processing. The internal transmission request processing include the creation of an AVTPDU-header of the corresponding [IEEE1722TpStreamSubtype](#page-180-1). AVTPDU-header creation can be

35 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

are processed in context of [IEEE1722Tp\\_MainFunctionTx](#page-147-5).

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5)

[E\\_TX\\_QUEUE\\_OVERRUN](#page-86-6) and return with E\_NOT\_OKc

ACF-stream for transmission, again.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-34-1"></span>**[CP\_SWS\_IEEE1722Tp\_00020]** *Status:* DRAFT

quest processing and processed.c

found in [Section](#page-55-0) [7.5.10](#page-55-0)

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00020\]](#page-34-1):

<span id="page-34-0"></span>**7.5.2 Internal transmission request processing**

Note:

the queue has space to store a transmission request

Module

The handling depends slightly if the internal transmission request processing is triggered immediately in the contex of [IEEE1722Tp\\_Transmit](#page-144-5) or deferred in context of

dIf a transmission request is forwarded to the internal transmission request processing in context of [IEEE1722Tp\\_Transmit](#page-144-5) and the processing is aborted, then the IEEE1722Tp module shall report runtime error [IEEE1722TP\\_E\\_TX\\_INTERNAL\\_PRO-](#page-86-7)

dIf a transmission request is forwarded to the internal transmission request processing in context of [IEEE1722Tp\\_MainFunctionTx](#page-147-5) and the internal processing is aborted, then the IEEE1722Tp module shall call LSduR\_IEEE1722TpTxConfirmation with processed [TxPduId](#page-144-6) and result set to E\_NOT\_OK, report runtime error

dIf a transmission request is forwarded to the internal transmission request processing in context of [IEEE1722Tp\\_MainFunctionTx](#page-147-5) and the internal processing is aborted or successfully finished, then the IEEE1722Tp module shall remove the transmission

dIf a transmission request is forwarded to the internal transmission request processing and the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) configured to a [IEEE1722TpStreamSubtype](#page-180-1) other than [IEEE1722TpStreamACF](#page-211-1), then following

• Consume meta data items which relate to the [IEEE1722TpStreamSubtype](#page-180-1) and evaluate if consumed values are valid. Valid values shall be used, the remaining meta data items shall be taken from the corresponding configuration

36 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TP\\_E\\_TX\\_INTERNAL\\_PROCESSING\\_FAILED](#page-86-7) and return.c

request from the corresponding IEEE1722TpStreamTxQueue.c

Note: No transmission retry is perfomed by the IEEE1722Tp module.

the [IEEE1722Tp\\_MainFunctionTx](#page-147-5).

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

[CESSING\\_FAILED](#page-86-7) and return with E\_NOT\_OK.c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

parameters of this [IEEE1722TpStream](#page-166-0).

<span id="page-35-0"></span>**[CP\_SWS\_IEEE1722Tp\_00021]** *Status:* DRAFT

<span id="page-35-1"></span>**[CP\_SWS\_IEEE1722Tp\_00022]** *Status:* DRAFT

<span id="page-35-2"></span>**[CP\_SWS\_IEEE1722Tp\_00023]** *Status:* DRAFT

<span id="page-35-3"></span>**[CP\_SWS\_IEEE1722Tp\_00024]** *Status:* DRAFT

actions shall be performed:

Module

• Create an AVTPDU-header with respect to the configured

request processing.

c

c

transmission request processing:

the created list-element-struct

[PduId](#page-144-6) of the transmission request.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

the length of the availalbe AVTP-header

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-36-0"></span>**[CP\_SWS\_IEEE1722Tp\_00025]** *Status:* DRAFT

<span id="page-36-1"></span>**[CP\_SWS\_IEEE1722Tp\_00026]** *Status:* DRAFT

to NUL\_PTR

[IEEE1722TpStreamSubtype](#page-180-1). If creation of an AVTPDU-header was successful, check for an available LL-PDU from the referenced [IEEE1722TpLowerLayerPduPool](#page-160-1). Otherwise abort internal transmission

• If LL-PDU is available, produce the following meta data. Otherwise abort internal

**–** create a list-element-struct of type ListElemStructType according to [\[CP\\_SWS\\_IEEE1722Tp\\_00025\]](#page-36-0) and set LISTELEM\_PTR to the address of

**–** transfer MAC address determined with first processing step (see above) to

• Update PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength of LL-PDU with PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength given with [Tx-](#page-144-6)

• Call LSduR\_IEEE1722TpImmediateTransmit with TxPduId set to PduId of

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00024\]](#page-35-3): Refer to [Section](#page-75-0) [7.6.1](#page-75-0) for details on meta

dIf IEEE1722Tp has to create a list-element-struct of type ListElemStructType due to internal transmission request processing and the creation of the AVTPDU-header

• create an instance of type ListElemStructType and set NextListElemPtr

• set DataPtr to address of the available AVTPDU-header and DataLength to

dIf a transmission request is forwarded to the internal transmission request pro[c](#page-180-1)essing, the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) configured to a

37 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

data item types and to [Section](#page-55-0) [7.5.10](#page-55-0) for details on AVTPDU-header creation.

was successful, then IEEE1722Tp module shall consider the following points:

ETHERNET\_MAC\_64 and set the remaing bits to zero.

LL-PDU and [PduInfoPtr](#page-144-7) set to PduInfoPtr of LL-PDU.

Module

[IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamACF](#page-211-1) and the given [TxP](#page-144-6)[duId](#page-144-6) refer to a PDU where meta data are configured, then the following actions shall

• if given [TxPduId](#page-144-6) refer to a configured [IEEE1722TpStreamAcfPayload](#page-215-0) which is set to [IEEE1722TpStreamAcfCan](#page-217-0), then the internal transmission request

**–** If given [TxPduId](#page-144-6) corresponds to an [IEEE1722TpStreamAcfCan](#page-217-0) which is configured to [IEEE1722TpStreamAcfCanPduFilter](#page-226-0) configured and the extracted CAN-ID pass the [IEEE1722TpStreamAcfCanPduFilter](#page-226-0), then the internal transmission request processing shall proceed. Otherwise report an runtime error with [IEEE1722TP\\_E\\_CAN\\_FILTER\\_DROPPED\\_TX\\_-](#page-86-8)

[CAN\\_FRAME](#page-86-8) and abort the internal transmission request processing.

• if given [TxPduId](#page-144-6) corresponds to a [IEEE1722TpStreamAcfPayload](#page-215-0) which is configured to [IEEE1722TpStreamAcfLin](#page-229-1), then the internal transmission re-

**–** Create an ACF-message and proceed with ACF-stream handling

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-37-0): Refer to [Section](#page-66-0) [7.5.10.8](#page-66-0) for details on ACF-

dIf a transmission request is forwarded to the internal transmission request processing, the given [TxPduId](#page-144-6) refer to a [IEEE1722TpStream](#page-166-0) configured to a [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamACF](#page-211-1) and the given [TxP](#page-144-6)[duId](#page-144-6) refer to a PDU where meta data is not configured, then the following actions

• If given [TxPduId](#page-144-6) is associated with a configured

38 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfPayload](#page-215-0) set to [IEEE1722TpStreamAcfCan](#page-217-0), then

message creation and to [Section](#page-46-0) [7.5.9](#page-46-0) for details on ACF-stream handling.

**–** If the given [TxPduId](#page-144-6) corresponds to a [IEEE1722TpStreamAcfCan](#page-217-0) which has an [IEEE1722TpStreamAcfCanPduFilter](#page-226-0) configured and pass the filter, or [IEEE1722TpStreamAcfCanPduFilter](#page-226-0) is not avialable, then the internal transmission request shall create an ACF-message and proceed

**–** Consume meta data type item CAN\_ID\_32 and extract CAN-ID

processing shall proceed with the following steps:

with ACF-stream handling

**–** Consume LIN\_NAD\_8

<span id="page-37-0"></span>**[CP\_SWS\_IEEE1722Tp\_00027]** *Status:* DRAFT

shall be performed:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

quest processing shall proceed with the following steps:

be performed:

c

Module

the internal transmission request processing shall create an ACF-message of

[IEEE1722TpStreamAcfLin](#page-229-1), then the internal transmission request processing shall create an ACF-message of ACF-message type ACF\_LIN and

ACF-message type ACF\_CAN and proceed with ACF-stream handling

proceed with ACF-stream handling

<span id="page-38-0"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00001]**

<span id="page-38-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00002]**

<span id="page-38-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00003]**

<span id="page-38-3"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00004]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

shall be rejected as invalid.c

rejected as invalid.c

as invalid.c

c

• If configured [IEEE1722TpStreamAcfPayload](#page-215-0) is set to

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-37-0): Refer to [Section](#page-66-0) [7.5.10.8](#page-66-0) for details on ACF-

dAn [IEEE1722TpStreamAcfCanPduFilter](#page-226-0) shall either have [IEEE1722TpStreamAcfCanIdMask](#page-226-1) or [IEEE1722TpStreamAcfCanIdRange](#page-227-0)

dAn [IEEE1722TpStreamAcfCanPdu](#page-218-0) which aggregate an IEEE1722TpStreamAcfPdu where meta data is configured, shall not have an [IEEE1722TpStreamAcfCanId](#page-221-0) configured. Such an configuration shall be rejected

dAn [IEEE1722TpStreamAcfCanPdu](#page-218-0) which aggregate an [IEEE1722TpStreamAcfCanId](#page-221-0), shall not have an

[IEEE1722TpStreamAcfCanPduFilter](#page-226-0) configured. Such an configuration shall be

dAn [IEEE1722TpStream](#page-166-0) configured to a [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamACF](#page-211-1) and where [IEEE1722TpStreamDirection](#page-171-1)

[IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0)s configured. Such an configuration

39 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

is set to [IEEE1722TpStreamTx](#page-172-0), shall not have

configured. Otherwise, the configuration shall be rejected as invalid.c

message creation and to [Section](#page-46-0) [7.5.9](#page-46-0) for details on ACF-stream handling.

Module

<span id="page-39-0"></span>**7.5.3 Reception indications**

<span id="page-39-1"></span>**[CP\_SWS\_IEEE1722Tp\_00028]** *Status:* DRAFT

<span id="page-39-2"></span>**[CP\_SWS\_IEEE1722Tp\_00029]** *Status:* DRAFT

discard the reception indication.c

<span id="page-39-3"></span>**[CP\_SWS\_IEEE1722Tp\_00030]** *Status:* DRAFT

<span id="page-39-4"></span>**[CP\_SWS\_IEEE1722Tp\_00031]** *Status:* DRAFT

ing conditions are true:

ing conditions are true:

silently.c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

[IEEE1722TP\\_STREAM\\_ACTIVATED](#page-89-5)

dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-146-3) and the given [RxPduId](#page-146-4) refer to a [IEEE1722TpStream](#page-166-0) which is in state [IEEE1722TP\\_STREAM\\_-](#page-89-4) [DEACTIVATED](#page-89-4), then the IEEE1722Tp module shall discard the reception indication

dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-146-3) and the given [RxPduId](#page-146-4) is not available in the configuration, then the IEEE1722Tp module shall shall

dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-146-3) and the follow-

• the given [RxPduId](#page-146-4) refer to a [IEEE1722TpStream](#page-166-0) which is in state

• the given [RxPduId](#page-146-4) refer to a PDU with KeepLocalPduBuffer set to TRUE

then the IEEE1722Tp module shall store the reception indication (including [RxPduId](#page-146-4) and [PduInfoPtr](#page-146-5)) and return. Otherwise the IEEE1722Tp module shall report a runtime error [IEEE1722TP\\_E\\_RX\\_QUEUE\\_OVERRUN](#page-86-9), call LSduR\_-

dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-146-3) and the follow-

• the given [RxPduId](#page-146-4) refer to a [IEEE1722TpStream](#page-166-0) which is in state

40 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• this [IEEE1722TpStream](#page-166-0) has an [IEEE1722TpStreamRxQueue](#page-179-0) configured and

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00007](#page-19-2)

the queue has space to store a reception indication

IEEE1722TpReleaseRxBuffer with given [RxPduId](#page-146-4) and return.c

Module

• the given [RxPduId](#page-146-4) refer to a PDU with KeepLocalPduBuffer set to FALSE

then the IEEE1722Tp module shall store the reception indication (including [RxPduId](#page-146-4), PDU payload given with PduInfoPtr.SduDataPtr and PduInfoPtr.SduLength, and, if available, meta data given with PduInfoPtr.MetaDataPtr and return. Otherwise the IEEE1722Tp module shall report a runtime error [IEEE1722TP\\_E\\_RX\\_-](#page-86-9)

the queue has space to store a reception indication

processed in context of [IEEE1722Tp\\_MainFunctionRx](#page-147-6)

[QUEUE\\_OVERRUN](#page-86-9) and return.c

<span id="page-40-1"></span>**[CP\_SWS\_IEEE1722Tp\_00032]** *Status:* DRAFT

ing and proceed.c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00032\]](#page-40-1):

<span id="page-40-0"></span>**7.5.4 Internal reception indication processing**

payload. The inspection can be found in [Section](#page-72-0) [7.5.11](#page-72-0)

Note:

• this [IEEE1722TpStream](#page-166-0) has an [IEEE1722TpStreamRxQueue](#page-179-0) configured and

• Reception indications which are available in a [IEEE1722TpStreamRxQueue](#page-179-0) are

[IEEE1722TpStream](#page-166-0) of sub type [IEEE1722TpStreamACF](#page-211-1) may impact performance and waste resources, since the reception indication is stored in the

• Usage of [IEEE1722TpStreamRxQueue](#page-179-0) in combination with a

dIf a reception is indicated with a call of [IEEE1722Tp\\_RxIndication](#page-146-3), the given [RxPduId](#page-146-4) refer to a [IEEE1722TpStream](#page-166-0) which is in state [IEEE1722TP\\_STREAM\\_-](#page-89-5) [ACTIVATED](#page-89-5) and no [IEEE1722TpStreamRxQueue](#page-179-0) is configured, then this reception indication shall immediately be forwarded to the internal reception indication process-

• Reception indication for [IEEE1722TpStream](#page-166-0) where no [IEEE1722TpStreamRxQueue](#page-179-0) is available are processed immediately.

• Refer to [Section](#page-40-0) [7.5.4](#page-40-0) for details on internal reception indication processing

A reception indication is handled in the internal reception indication processing. The internal reception indication processing include the inspection of an AVTPDU-header of the corresponding [IEEE1722TpStreamSubtype](#page-180-1) and the handling of the AVTPDU-

41 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

reception indication queue and within the internal processing again.

Module

<span id="page-41-0"></span>**[CP\_SWS\_IEEE1722Tp\_00033]** *Status:* DRAFT

[IEEE1722Tp\\_RxIndication](#page-146-3)

<span id="page-41-1"></span>**[CP\_SWS\_IEEE1722Tp\_00034]** *Status:* DRAFT

<span id="page-41-2"></span>**[CP\_SWS\_IEEE1722Tp\_00035]** *Status:* DRAFT

ing actions shall be performed:

ception indication processing.

reception indication processing:

produced TIMETUPLE\_TYPE\_PTR

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dIf a reception indication is forwarded to the internal reception indication processing and the processing is aborted, then the IEEE1722Tp module shall report runtime error [IEEE1722TP\\_E\\_RX\\_INTERNAL\\_PROCESSING\\_FAILED](#page-86-10) and if given [RxPduId](#page-146-4) is associated with a PDU where KeepLocalPduBuffer is set to TRUE, call LSduR\_- IEEE1722TpRelaseRxBuffer with RxPduId set to the given [RxPduId](#page-146-4) and return.c

Note: LSduR\_IEEE1722TpRelaseRxBuffer could be called in context of the

dIf a reception indication is forwarded to the internal reception indication processing in context of [IEEE1722Tp\\_MainFunctionRx](#page-147-6) and the internal processing is aborted or has successfully finished, then the IEEE1722Tp module shall remove the reception

dIf a reception indication is forwarded to the internal reception indication processing and the given [RxPduId](#page-146-4) refer to a [IEEE1722TpStream](#page-166-0) configured to a [IEEE1722TpStreamSubtype](#page-180-1) other than [IEEE1722TpStreamACF](#page-211-1), then the follow-

• Inspect the AVTPDU-header with respect to the configured

[IEEE1722TpStreamSubtype](#page-180-1). If inspection of an AVTPDU-header was successful, check for an available UL-PDU from the according [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0). Otherwise abort internal re-

• If UL-PDU is available then consider the following points. Otherwise abort internal

**–** If configured at UL-PDU, produce an MetaDataItem TIMETUPLE\_TYPE\_- PTR and transfer the value of the consumed TIMETUPLE\_TYPE\_PTR to the

**–** Produce an instance of the MetaDataItem according to the [IEEE1722TpStreamACF](#page-211-1) and the corresponding defined type. Transfer

42 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**–** If available, consume MetaDataItem TIMETUPLE\_TYPE\_PTR.

indication from the corresponding IEEE1722TpStreamRxQueue.c

Module

AVTP-header field values of the received [IEEE1722TpStream](#page-166-0) to corre-

**–** Identify the start address of the AVTPDU-payload according the IEEE1722

**–** Set the PduInfoPtr.SduDataPtr of the UL-PDU to the identified start address of AVTP-payload and set the PduInfoPtr.SduLength of the UL-PDU to the value of the identified length of the identified AVTP-payload. Set the PduInfoPtr.MetaDataPtr of UL-PDU to the memory start address

stream format of the processed [IEEE1722TpStreamSubtype](#page-180-1)

of the produced and serialized meta data items (see above).

PDU and PduInfoPtr set to PduInfoPtr of UL-PDU.

and to [Section](#page-88-0) [8.3](#page-88-0) for the corresponding defined types.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-42-0"></span>**[CP\_SWS\_IEEE1722Tp\_00036]** *Status:* DRAFT

indication processing.

AVTPDU-payload:

tions shall be performed:

• Call LSduR\_IEEE1722TpRxIndication with [RxPduId](#page-146-4) set to PduId of UL-

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00035\]](#page-41-2): Refer to [Section](#page-72-0) [7.5.11](#page-72-0) for details on AVTPDU-header inspection. Refer to [Section](#page-75-0) [7.6.1](#page-75-0) for details on meta data item types

dIf a reception indication is forwarded to the internal reception indication processing and the given RxPduId refer to a [IEEE1722TpStream](#page-166-0) configured to a [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamACF](#page-211-1), then the following ac-

• Inspect the AVTPDU-header with respect to the configured

[IEEE1722TpStreamSubtype](#page-180-1). If inspection of an AVTPDU-header was successful, proceed with the next step. Otherwise abort internal reception

• Identify the start address of the AVTPDU-payload according the IEEE1722 stream format of the processed [IEEE1722TpStreamSubtype](#page-180-1) and iterate over the received AVTPDU-payload with respect to the identified length of the

**–** if an ACF-message of type ACF\_CAN is identified, a CAN-ID is identified that corresponds to a [IEEE1722TpStreamAcfCan](#page-217-0) where the bus id and message type match the configured values of [IEEE1722TpStreamAcfBusId](#page-217-1) and [IEEE1722TpStreamAcfCanMessageType](#page-218-1)

and this [IEEE1722TpStreamAcfCan](#page-217-0) has an

or this [IEEE1722TpStreamAcfCan](#page-217-0) has no

43 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfCanPduFilter](#page-226-0) configured where the received CAN-ID pass the [IEEE1722TpStreamAcfCanPduFilter](#page-226-0)

• If available, consume MetaDataItem TIMETUPLE\_TYPE\_PTR.

sponding type elements.

c

Module

[IEEE1722TpStreamAcfCanPduFilter](#page-226-0) configured, then the internal transmission request processing shall proceed with ACF-stream handling. Otherwise report an runtime error with [IEEE1722TP\\_E\\_DROPPED\\_RX\\_-](#page-86-11)

[CAN\\_FRAME](#page-86-11), skip this ACF-message and proceed with the iteration.

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00036\]](#page-42-0): Refer to [Section](#page-72-0) [7.5.11](#page-72-0) for details on AVTPDU-header inspection and to [Section](#page-46-0) [7.5.9](#page-46-0) for details on ACF-stream handling.

dAn [IEEE1722TpStream](#page-166-0) configured to a [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamACF](#page-211-1) and where [IEEE1722TpStreamDirection](#page-171-1)

[IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0)s configured. Such an configuration

dIf [IEEE1722Tp\\_TxConfirmation](#page-145-3) is called with a [TxPduId](#page-145-4) which is configured, then the IEEE1722Tp module shall forward the transmission confirmation to the upper layer by calling LSduR\_IEEE1722TpTxConfirmation with the corresponding [TxPduId](#page-145-4) and result set to the value received by [IEEE1722Tp\\_TxConfirmation](#page-145-3). Otherwise the IEEE1722Tp module shall silently discard the transmission confirmation

44 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

is set to [IEEE1722TpStreamRx](#page-175-0), shall not have

iteration.

*Status:* DRAFT

shall be rejected as invalid.c

<span id="page-43-0"></span>**7.5.5 Transmission confirmation**

<span id="page-43-1"></span>**[CP\_SWS\_IEEE1722Tp\_00037]** *Status:* DRAFT

and return.c

<span id="page-43-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00005]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

c

**–** if an ACF-message of type ACF\_LIN is identified, a LIN-ID is identified that corresponds to a [IEEE1722TpStreamAcfCan](#page-217-0) where the bus id and message type match the configured values of [IEEE1722TpStreamAcfBusId](#page-230-0), then the internal transmission request processing shall proceed with ACFstream handling. Otherwise report an runtime error with [IEEE1722TP\\_E\\_-](#page-86-12) [DROPPED\\_RX\\_LIN\\_FRAME](#page-86-12), skip this ACF-message and proceed with the

Module

<span id="page-44-0"></span>**7.5.6 Release reception buffer**

<span id="page-44-2"></span>**[CP\_SWS\_IEEE1722Tp\_00038]** *Status:* DRAFT

<span id="page-44-1"></span>**7.5.7 Mainfunction processing**

<span id="page-44-3"></span>**[CP\_SWS\_IEEE1722Tp\_00039]** *Status:* DRAFT

<span id="page-44-4"></span>**[CP\_SWS\_IEEE1722Tp\_00040]** *Status:* DRAFT

transmission request processing.

<span id="page-44-5"></span>**[CP\_SWS\_IEEE1722Tp\_00041]** *Status:* DRAFT

order.c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

release reception buffer function call and return.c

dIf [IEEE1722Tp\\_ReleaseRxBuffer](#page-144-8) is called with a [RxPduId](#page-145-5) which is configured, then the IEEE1722Tp module shall forward the release reception buffer function call to the lower layer by calling LSduR\_IEEE1722TpReleaseRxBuffer with the corresponding [RxPduId](#page-145-5). Otherwise the IEEE1722Tp module shall silently discard the

dThe IEEE1722Tp module shall handle all configured [IEEE1722TpStreamTxQueue](#page-177-1)s

dIf a [IEEE1722TpStreamTxQueue](#page-177-1) is processed in context of [IEEE1722Tp\\_Main-](#page-147-5)[FunctionTx](#page-147-5) and transmission requests available, then the IEEE1722Tp module shall forward the available transmission requests to the internal transmission request processing by starting with the oldest transmission request and proceed in ascending

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-44-4): Refer to [Section](#page-34-0) [7.5.2](#page-34-0) for details on internal

dThe IEEE1722Tp module shall handle all configured [IEEE1722TpStreamRxQueue](#page-179-0)s

45 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006](#page-19-1)

per [IEEE1722TpStream](#page-166-0) in the [IEEE1722Tp\\_MainFunctionTx](#page-147-5).c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006](#page-19-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00007](#page-19-2)

per [IEEE1722TpStream](#page-166-0) in the [IEEE1722Tp\\_MainFunctionRx](#page-147-6).c

Module

<span id="page-45-1"></span>**[CP\_SWS\_IEEE1722Tp\_00042]** *Status:* DRAFT

reception indication processing.

<span id="page-45-2"></span>**[CP\_SWS\_IEEE1722Tp\_00043]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

data shall be released after the function return.c

local produced data shall be released.c

<span id="page-45-3"></span>**[CP\_SWS\_IEEE1722Tp\_00044]** *Status:* DRAFT

<span id="page-45-0"></span>**7.5.8 Buffer handling**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00007](#page-19-2)

the initiating function call (e.g. Transmit or RxIndication) returns.

dIf a [IEEE1722TpStreamRxQueue](#page-179-0) is processed in context of [IEEE1722Tp\\_Main-](#page-147-6)[FunctionRx](#page-147-6) and reception indications available, then the IEEE1722Tp module shall forward the available reception indications to the internal reception indication processing by starting with the oldest reception indication and proceed in ascending order.c

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-45-1): Refer to [Section](#page-40-0) [7.5.4](#page-40-0) for details on internal

Modules which handle PDUs with attribute KeepLocalPduBuffer set to TRUE, keep the local produced data until a call of TxConfirmation or ReleaseRxBuffer function call is received, or if the initiating function call (e.g. Transmit) returns with E\_NOT\_OK. If KeepLocalPduBuffer set to FALSE, then the local produced data is released after

dIf the IEEE1722Tp module calls LSduR\_IEEE1722TpImmediateTransmit with an TxPduId that refer to a global PDU with KeepLocalPduBuffer set to TRUE and the function return with E\_OK, then the IEEE1722Tp module shall keep the buffer with local produced data (e.g. meta data) for this TxPduId. In all other cases, where IEEE1722Tp calls LSduR\_IEEE1722TpImmediateTransmit, the buffer for

dIf the IEEE1722Tp module calls LSduR\_IEEE1722TpRxIndication with an Rx-PduId that refer to a global PDU with KeepLocalPduBuffer set to TRUE and the function return , then the IEEE1722Tp module shall keep the buffer with local produced data (e.g. meta data) for this RxPduId. Otherwise the buffer for local produced

46 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-46-1"></span>**[CP\_SWS\_IEEE1722Tp\_00045]** *Status:* DRAFT

for this PDU shall be released.c

<span id="page-46-2"></span>**[CP\_SWS\_IEEE1722Tp\_00046]** *Status:* DRAFT

<span id="page-46-3"></span>**[CP\_SWS\_IEEE1722Tp\_00047]** *Status:* DRAFT

<span id="page-46-0"></span>**7.5.9 ACF-stream handling**

SDUs with meta data to the LSduR.

condition:

indication processing.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

release the buffer for local produced data (e.g. meta data).c

shall release the buffer for local produced data (e.g. meta data).c

dIf an internal transmission request processing or an internal reception indication processing is aborted for a PDU, then the buffer of produced local data (e.g. meta data)

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00045\]](#page-46-1): Refer to [Section](#page-34-0) [7.5.2](#page-34-0) for details on internal transmission request processing and to [Section](#page-40-0) [7.5.4](#page-40-0) for details on internal reception

dIf [IEEE1722Tp\\_TxConfirmation](#page-145-3) is called with a [TxPduId](#page-145-4) which is configured, the PDU of the given [TxPduId](#page-145-4) is in state [PDU\\_IN\\_USE](#page-88-4) and this [TxPduId](#page-145-4) refer to a global PDU with KeepLocalPduBuffer set to TRUE, then the IEEE1722Tp module shall

dIf [IEEE1722Tp\\_ReleaseRxBuffer](#page-144-8) is called with a [RxPduId](#page-145-5) which is configured, the PDU of the given [RxPduId](#page-145-5) is in state [PDU\\_IN\\_USE](#page-88-4) and this [RxPduId](#page-145-5) refer to a global PDU with KeepLocalPduBuffer set to TRUE, then the IEEE1722Tp module

ACF-stream handling specifies collection of created ACF-messages and triggering for transmission requests of the according ACF-stream based on the transmission trigger

• [IEEE1722TpAcfCollectionTimeout](#page-213-1) per [IEEE1722TpStreamACF](#page-211-1)

• [TRIGGER\\_ALWAYS](#page-222-0) or [TRIGGER\\_NEVER](#page-222-1) per ACF-message

• [IEEE1722TpAcfCollectionThreshold](#page-212-0) per [IEEE1722TpStreamACF](#page-211-1)

Addtionally, the ACF-stream handling specifies to take over unpacked ACF-messages (L-SDUs) with extracted <bus>-specific information (meta data) and forward the L-

47 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

ACF-stream handling is performed in context of the internal transmission request processing (see [Section](#page-34-0) [7.5.2\)](#page-34-0) and internal reception indication processing (see [Section](#page-40-0)

ACF-handling in context of internal transmission request processing is responsible for

• evaluation of transmission trigger condition for [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamTx](#page-172-0). Evaluation is performed within each transmission request and periodically in the

ACF-handling in context of internal reception indication processing is responsible for

• take over unpacked ACF-messages (L-SDUs) with extracted <bus>-specific in-

• evaluation of forwarding condition for the unpacked L-SDUs in dependency to the

**–** direct forwarding of L-SDUs to the LSduR which where transported by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set

**–** time dependend forwarding of L-SDUs to the LSduR which where transported by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0) by considering the AVTP presentation time of this stream. Evaluation is performed within each reception indidication and periodically in the

dThe IEEE1722Tp module shall provide for each configured [IEEE1722TpStreamACF](#page-211-1) with IEEE1722TpStreamAcfMixedBusTypeCollection is set to TRUE and [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamTx](#page-172-0) one internal ACF-

48 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[7.5.4\)](#page-40-0). Each processing has its own responsibility.

• collection of ACF-messages

formation (meta data)

<span id="page-47-1"></span>**[CP\_SWS\_IEEE1722Tp\_00048]** *Status:* DRAFT

[IEEE1722Tp\\_MainFunctionTx](#page-147-5)

properties of the transporting ACF-stream:

to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2)

[IEEE1722Tp\\_MainFunctionRx](#page-147-6)

<span id="page-47-0"></span>**7.5.9.1 ACF-message collection and transmission**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

transmission-queue to collect ACF-messages.c

the following points:

the following points:

Module

<span id="page-48-0"></span>**[CP\_SWS\_IEEE1722Tp\_00049]** *Status:* DRAFT

<span id="page-48-1"></span>**[CP\_SWS\_IEEE1722Tp\_00050]** *Status:* DRAFT

<span id="page-48-2"></span>**[CP\_SWS\_IEEE1722Tp\_00051]** *Status:* DRAFT

<span id="page-48-3"></span>**[CP\_SWS\_IEEE1722Tp\_00052]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

ACF-message in the corresponding ACF-transmission-queue.c

configured.c

uration:

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

dThe IEEE1722Tp module shall provide for each configured [IEEE1722TpStreamACF](#page-211-1) with IEEE1722TpStreamAcfMixedBusTypeCollection is set to FALSE and [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamTx](#page-172-0) one internal ACFtransmission-queue per configured ACF-message type to collect ACF-messages.c

Note: A ACF-message type (e.g. [ACF\\_CAN](#page-8-4)) is represented as parameter of an

dThe IEEE1722Tp module shall consider timeout timer for each configured [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamTx](#page-172-0) and where an [IEEE1722TpAcfCollectionTimeout](#page-213-1) is

dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing, then the IEEE1722Tp module shall identify the internal ACF-transmission-queue by considering the [IEEE1722TpStreamACF](#page-211-1) config-

• an ACF-message of type [ACF\\_CAN](#page-8-4), shall select the internal ACF-transmissionqueue which is associated with the [IEEE1722TpStreamACF](#page-211-1) where the configured [IEEE1722TpStreamAcfCanId](#page-221-0) match to CAN-ID of the ACF-message

• an ACF-message of type [ACF\\_LIN](#page-8-5), shall select the internal ACF-transmissionqueue which is associated with the [IEEE1722TpStreamACF](#page-211-1) where the configured [IEEE1722TpStreamAcfLinId](#page-231-0) match to LIN-ID of the ACF-message

dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing and the evaluation of the transmission trigger conditions qualifies to collect the ACF-message, then the IEEE1722Tp shall enqueue this

49 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfPayload](#page-215-0), e.g. [IEEE1722TpStreamAcfCan](#page-217-0).

Module

<span id="page-49-0"></span>**[CP\_SWS\_IEEE1722Tp\_00053]** *Status:* DRAFT

<span id="page-49-1"></span>**[CP\_SWS\_IEEE1722Tp\_00054]** *Status:* DRAFT

stream handling:

to zero.

the created AVTPDU

c

header creation

which triggered the transmission

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

transmission according to [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-49-1).c

dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing and the evaluation of the transmission trigger conditions qualifies to transmit the ACF-message, then the IEEE1722Tp shall trigger a

dIf the evaluation of the transmission trigger conditions qualifies to transmit an ACF-

• create an AVTP-header with respect to the configured

[IEEE1722TpStreamAcfHeaderType](#page-213-0) (either [NON\\_TIME\\_SYNCHRONOUS](#page-213-2) or TIME\_SYNCHRONOUS) of the corresponding [IEEE1722TpStreamACF](#page-211-1). If creation of an AVTPDU-header was successfull, check for an available LL-PDU from the referenced [IEEE1722TpLowerLayerPduPool](#page-160-1) of the affected

• If LL-PDU is available, produce the following meta data. Otherwise abort ACF-

• create an ACF-payload by considering all ACF-messages which are enqueued in corresponding ACF-transmission-queue and, if available, the ACF-message

• Update PduInfoPtr.SduDataPtr of LL-PDU with memory start address of the created AVTPDU and PduInfoPtr.SduLength of LL-PDU with length of

• Call LSduR\_IEEE1722TpImmediateTransmit with TxPduId set to PduId of

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-49-1): Refer to [Section](#page-55-0) [7.5.10](#page-55-0) for details of AVTP-

50 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**–** produce ETHERNET\_MAC\_64 and transfer the configured MAC address [IEEE1722TpStreamIdMacAddress](#page-167-0) of the corresponding [IEEE1722TpStream](#page-166-0) to ETHERNET\_MAC\_64 and set the remaing bits

transmission-queue, then the IEEE1722Tp shall perform the following actions:

[IEEE1722TpStreamACF](#page-211-1). Otherwise abort ACF-stream handling.

• concatinate ACF-header and ACF-payload to form an AVTPDU

LL-PDU and [PduInfoPtr](#page-144-7) set to PduInfoPtr of LL-PDU.

Module

<span id="page-50-0"></span>**[CP\_SWS\_IEEE1722Tp\_00055]** *Status:* DRAFT

ACF-transmission-queue.c

<span id="page-50-1"></span>**[CP\_SWS\_IEEE1722Tp\_00056]** *Status:* DRAFT

[TRIGGER\\_ALWAYS](#page-222-0) or [TRIGGER\\_NEVER](#page-222-1).c

evaluation shall qualify to trigger a transmission.c

<span id="page-50-2"></span>**[CP\_SWS\_IEEE1722Tp\_00057]** *Status:* DRAFT

<span id="page-50-3"></span>**[CP\_SWS\_IEEE1722Tp\_00058]** *Status:* DRAFT

shall qualify to trigger a transmission.c

<span id="page-50-4"></span>**[CP\_SWS\_IEEE1722Tp\_00059]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009](#page-20-0)

dIf the evaluation of the transmission trigger conditions qualifies to transmit an ACFtransmission-queue and the transmission process is aborted, or transmission is successful or unsuccessful finalized, then the IEEE1722Tp module shall flush the affected

dIf an ACF-message is forwarded to the ACF-stream handling in context of the internal transmission request processing, then the IEEE1722Tp module shall evaluate the transmission trigger conditions, by considering the corresponding ACF-transmissionqueue and the configuration of its associated [IEEE1722TpStreamACF](#page-211-1), and the transmission trigger configuration of the corresponding [IEEE1722TpStreamAcfTxPdu](#page-223-0)

dIf an ACF-message is handled in the evaluation of transmission trigger conditions and the corresponding [IEEE1722TpStreamAcfTxPdu](#page-223-0) has [IEEE1722TpStreamAcfTriggerMode](#page-222-2) configured with [TRIGGER\\_ALWAYS](#page-222-0), then the

dIf an ACF-message is handled in the evaluation of transmission trigger conditions, the corresponding IEEE1722TpStreamAcfPdu has [IEEE1722TpStreamAcfTriggerMode](#page-222-2) configured with [TRIGGER\\_NEVER](#page-222-1), the associated [IEEE1722TpStreamACF](#page-211-1) has an [IEEE1722TpAcfCollectionThreshold](#page-212-0) configured and enqeueing of this ACF-message in the corresponding ACF-transmission-queue would exceed the fill-size configured with [IEEE1722TpAcfCollectionThreshold](#page-212-0) of this queue, then the evaluation

dIf an ACF-message is enqueued in the corresponding ACF-transmission-queue and this ACF-transmission queue is empty, and the associated [IEEE1722TpStreamACF](#page-211-1)

51 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

Module

has an [IEEE1722TpAcfCollectionTimeout](#page-213-1) configured, then the timeout timer of

dIf an ACF-transmission-queue is flushed and the associated [IEEE1722TpStreamACF](#page-211-1) has an [IEEE1722TpAcfCollectionTimeout](#page-213-1) configured, then the timeout timer of this ACF-transmission-queue shall be stopped.c

dThe IEEE1722Tp module shall perform timeout timer handling in context of [IEEE1722Tp\\_MainFunctionTx](#page-147-5) for all ACF-transmission-queues which are associated with an [IEEE1722TpStreamACF](#page-211-1) where an

dIf the IEEE1722Tp detect that an timeout timer expired of an ACF-transmissionqueue, than the IEEE1722Tp module shall trigger to transmit this ACF-transmission-

dIf an ACF-message is handled in the evaluation of transmission trigger conditions and no trigger for transmission could be identified, then the evaluation shall qualify to collect

dIn case IEEE1722TpStreamAcfMixedBusTypeCollection is set to FALSE for an [IEEE1722TpStreamACF](#page-211-1), then the IEEE1722Tp module shall collect ACF-messages

Note: Setting IEEE1722TpStreamAcfMixedBusTypeCollection to FALSE still allows mixing ACF-messages with different ACF-message type in one ACF-stream, but

52 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

<span id="page-51-4"></span>**[CP\_SWS\_IEEE1722Tp\_00064] Mixing of ACF-message types**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00009,](#page-20-0) [FO\\_RS\\_IEEE1722\\_00010](#page-20-1)

separately for each ACF-message type for that [IEEE1722TpStreamACF](#page-211-1).c

[IEEE1722TpAcfCollectionTimeout](#page-213-1) is configured.c

queue according to [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-49-1)c

this ACF-transmission-queue shall be started.c

<span id="page-51-0"></span>**[CP\_SWS\_IEEE1722Tp\_00060]** *Status:* DRAFT

<span id="page-51-1"></span>**[CP\_SWS\_IEEE1722Tp\_00061]** *Status:* DRAFT

<span id="page-51-2"></span>**[CP\_SWS\_IEEE1722Tp\_00062]** *Status:* DRAFT

<span id="page-51-3"></span>**[CP\_SWS\_IEEE1722Tp\_00063]** *Status:* DRAFT

*Status:* DRAFT

the ACF-message.c

Module

each frame transmitted on the network for that ACF-stream carries only ACF-messages

As described in the superordinate chapter, arrived L-SDUs, which where transported by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0), need a time-dependent forwarding. Such L-SDUs are forwarded in dependency to the given AVTP presentation time, which is encoded in AVT-PDU header of an IEEE1722 stream. Therefore the IEEE1722Tp need to provide an internal space where arrived L-SDUs are temporally stored, togehter with additional individual information (e.g. ACF-message timestamp). This space is called "L-SDUwaiting-area". If the AVTP presentation time expires of an L-SDU, then this L-SDU is forwarded to the LSduR together with individual information as meta data. The L-SDU will stay in the L-SDU-waiting-area until LSduR\_IEEE1722TpRxIndication returns or [IEEE1722Tp\\_ReleaseRxBuffer](#page-144-8) (see [Section](#page-45-0) [7.5.8](#page-45-0) for detailed information) is called. A L-SDU which was forwarded to LSduR is considered as transmitted and

therefore excluded from the timeout supervision of ATVP presentation time.

dThe IEEE1722Tp module shall provide an internal memory space (L-SDU-waitingarea) for a temporally stay of arrived L-SDUs, if [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0) are configured.c

dIf an L-SDU is forwarded to the ACF-stream handling in context of the internal reception indication processing which where transported by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0) and the L-SDU-waiting-area has space left over to store this L-SDU together with individual information (e.g. ACF-message timestamp), then the IEEE1722Tp shall add this L-SDU together with its individual information to the L-SDU-waiting-area. Otherwise abort the ACF-stream handling for this L-SDU and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-154-0) set to TRUE), report development error

53 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

[IEEE1722TP\\_E\\_LSDU\\_WAITING\\_AREA\\_OVERRUN](#page-85-4).c

with the same ACF-message type.

<span id="page-52-1"></span>**[CP\_SWS\_IEEE1722Tp\_00065]** *Status:* DRAFT

<span id="page-52-2"></span>**[CP\_SWS\_IEEE1722Tp\_00066]** *Status:* DRAFT

<span id="page-52-0"></span>**7.5.9.2 L-SDU handling and forwarding**

Module

<span id="page-53-0"></span>**[CP\_SWS\_IEEE1722Tp\_00067]** *Status:* DRAFT

<span id="page-53-1"></span>**[CP\_SWS\_IEEE1722Tp\_00068]** *Status:* DRAFT

<span id="page-53-2"></span>**[CP\_SWS\_IEEE1722Tp\_00069]** *Status:* DRAFT

[IEEE1722Tp\\_MainFunctionRx](#page-147-6).c

<span id="page-53-3"></span>**[CP\_SWS\_IEEE1722Tp\_00070]** *Status:* DRAFT

<span id="page-53-4"></span>**[CP\_SWS\_IEEE1722Tp\_00071]** *Status:* DRAFT

[Section](#page-45-0) [7.5.8](#page-45-0) for detailed information.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

tion time of this L-SDU and consider this L-SDU as forwarded.c

dling shall qualify to forward the L-SDU to LSduR.c

of the configured [IEEE1722TpMainFunctionRxPeriod](#page-156-0)

timeout supervision for the according AVTP presentation time of this L-SDU.c

release local produced data and remove the L-SDU from further handling.c

dIf an ACF-stream handling is aborted for a L-SDU, then the IEEE1722Tp module shall

dIf an L-SDU is added to the L-SDU-waiting-area, then the IEEE1722Tp shall start the

dThe IEEE1722Tp module shall perform timeout supervision of the AVTPDU presentation time for L-SDUs which resides in the L-SDU-waiting-area in context of

dIf the IEEE1722Tp module detects that an AVTP presentation time exceeds of an L-SDU before the next call of [IEEE1722Tp\\_MainFunctionRx](#page-147-6), then the L-SDU han-

Note: The AVTP presentation time timeout supervision is handled with the resolution

dIf an L-SDU was forwarded to the LSduR (see [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-54-1)), then the IEEE1722Tp shall stop the timeout supervision for the according AVTP presenta-

Note: A L-SDU will be removed from the L-SDU-waiting-area in dependency of the corresponding global PDU configuration: KeepLocalPduBuffer. Please refer to

54 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-54-0"></span>**[CP\_SWS\_IEEE1722Tp\_00072]** *Status:* DRAFT

<span id="page-54-1"></span>**[CP\_SWS\_IEEE1722Tp\_00073]** *Status:* DRAFT

instance.

to 0

produced instance:

IEEE1722Tp shall perform the following actions:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

the L-SDU handling shall qualify to forward the L-SDU to the LSduR.c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00008,](#page-20-2) [FO\\_RS\\_IEEE1722\\_00011](#page-20-3)

dIf an L-SDU is forwarded to the ACF-stream handling in context of the internal reception indication processing which where transported by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2), then

dIf the L-SDU handling qualifies to forward an L-SDU to the LSduR, then the

the same frame-type id configured (e.g. [IEEE1722TpStreamAcfCanId](#page-221-0))

• Produce meta data according the configuration of the global PDU:

• Identiy the frame-type id (e.g. CAN-ID) associated with the L-SDU and select the PDU-ID of the global PDU which is referenced via IEEE1722TpStreamAcfRxPdu and associated with the frame-type id, i.e. has

**–** If IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR is configured, then produce an instance of [IEEE1722Tp\\_CommonStreamHeaderType](#page-90-2) and transfer the AVTPDU presentation time associated with this L-SDU to IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp. Set the remaining fields to "value not provided". Use the pointer to the produced in-

stance of [IEEE1722Tp\\_CommonStreamHeaderType](#page-90-2) as meta data

**–** If MESSAGE\_TIMESTAMP\_64 is configured, then produce an instance of 64 bit type and transfer the message\_timestamp (64bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4 ACF messages") associated with this L-SDU to the produced

**–** If MESSAGE\_TIMESTAMP\_VALID\_8 is configured, then produce an instance of an 8 bit type and transfer the mtv (message\_timestamp valid: 1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4 ACF messages") associated with this L-SDU to the least signification bit of the produced instance, and set the remaing bits

**–** If CAN\_ID\_32 is configured, then produce an instance of an 32 bit type and transfer the following header field values associated with the L-SDU to the

CAN FD message") to bit position 0 to 28

∗ transfer can\_identifier (29 bits) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/-

∗ transfer fdf (CAN Flexible Data-rate (FD) format) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/CAN FD message") to bit position 29

55 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

∗ transfer eff (extended frame format) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter

∗ transfer rtr (remote transmission request) (1 bit) (see [\[1,](#page-13-3) IEEE1722]

∗ transfer brs (bit rate switch) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.3

∗ transfer esi (error state indicator) (1 bit) (see [\[1,](#page-13-3) IEEE1722] chapter

**–** If LIN\_NAD\_8 is configured, then produce an instance of an 8 bit type and transfer the lin\_identifier (8 bits) (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.5 LIN mes-

• Update PduInfoPtr.SduDataPtr of identified global PDU with memory start address of L-SDU and PduInfoPtr.SduLength of identified global PDU with length of L-SDU, and, if available, update PduInfoPtr.MetaDataPtr with

• Call LSduR\_IEEE1722TpRxIndication with RxPduId set to PduId of identified global PDU and [PduInfoPtr](#page-144-7) set to PduInfoPtr of identified global PDU.

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-54-1): Refer to [Section](#page-88-0) [8.3](#page-88-0) for details on

The creation of AVTPDU-header is based on the AVTPDU-header format specified by [\[1,](#page-13-3) IEEE1722]. [\[1,](#page-13-3) IEEE1722] specify 4 different formats of the AVTPDU-header format: AVTPDU-common-header, AVTPDU-common-stream-header, AVTPDUcommon-control-header and AVTPDU-alternative-header. Some of the header fields, which need a specific treatment and shared between the different formats (e.g. stream id), are embraced in sub-chapter [Section](#page-56-0) [7.5.10.1.](#page-56-0) The subsequential sub-chapters describe how to set the header field values of AVTPDU-common-header, AVTPDUcommon-stream-header, AVTPDU-alternative-header and the AVTP subtype specific format. Please note, AVTPDU-common-control-header fields are not considered, since the supported [IEEE1722TpStream](#page-166-0)s in AUTOSAR do not use the AVTPDU-common-

56 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**–** If CAN\_ID\_PROPS\_8 is configured, then produce an instance of an 8 bit type and transfer the following header field values associated with the L-SDU to

"9.4.3 CAN/CAN FD message") to bit position 30

CAN/CAN FD message") to bit position 1

"9.4.3 CAN/CAN FD message") to bit position 2

sage") associated with the L-SDU to the produced instance.

memory start address of produced and serialized meta data items

chapter "9.4.3 CAN/CAN FD message") to bit position 0

the produced instance:

[IEEE1722Tp\\_CommonStreamHeaderType](#page-90-2)

<span id="page-55-0"></span>**7.5.10 AVTPDU-header creation**

control-header format.

c

Module

<span id="page-56-0"></span>**7.5.10.1 Treatment of shared AVTPDU-header fields**

dThe IEEE1722Tp module shall maintain for each configured [IEEE1722TpStream](#page-166-0)

• [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-183-0)

• [IEEE1722TpStream](#page-166-0) AVTP stream data subtype [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2)

• The sequence number of an particular [IEEE1722TpStream](#page-166-0) shall be increased

• If the sequence number reaches the maximum value, then it should re-start with

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with either the following AVTPDU-stream properties:

• [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-183-0)

then the IEEE1722Tp module shall consider the following points for creation of the

• [IEEE1722TpStream](#page-166-0) AVTP stream data subtype [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2)

• If the MAC address is provided via meta data and qualified as valid, then the provided MAC address shall be used. Otherwise the IEEE1722Tp module shall use the configured MAC address ([IEEE1722TpStreamIdMacAddress](#page-167-0)) of the

• If the unique id is provided via meta data and qualified as valid, then the provided unique id shall be used. Otherwise the IEEE1722Tp module shall use the configured unique id ([IEEE1722TpStreamIdUniquePart](#page-167-1)) of the processed

57 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• [IEEE1722TpStream](#page-166-0) with AVTP common-stream-header format

• [IEEE1722TpStream](#page-166-0) with AVTP common-stream-header format

a separate sequence number and consider the following points:

with 01<sup>16</sup> on each request for header creation

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

with either the following AVTPDU-stream properties:

<span id="page-56-1"></span>**[CP\_SWS\_IEEE1722Tp\_00074]** *Status:* DRAFT

value 00<sup>16</sup>

IEEE1722 stream id:

<span id="page-56-2"></span>**[CP\_SWS\_IEEE1722Tp\_00075]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

processed [IEEE1722TpStream](#page-166-0).

[IEEE1722TpStream](#page-166-0).

c

Module

c

c

[CEED\\_MTU](#page-85-5).c

mat".

with EthIfCtrlMtu.

<span id="page-57-1"></span>**[CP\_SWS\_IEEE1722Tp\_00076]** *Status:* DRAFT

to the following rules:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

header field shall be set to 1

<span id="page-57-2"></span>**[CP\_SWS\_IEEE1722Tp\_00077]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-57-0"></span>**7.5.10.2 AVTPDU-common-header fields**

dThe IEEE1722Tp module shall call StbM\_GetTimeBaseStatus as specified with [\[CP\\_SWS\\_IEEE1722Tp\\_00015\]](#page-31-1) and determine the tu header field value with respect

• if StbM\_GetTimeBaseStatus return with E\_NOT\_OK, then tu (time uncertain)

• if StbM\_GetTimeBaseStatus return with E\_OK, then IEEE1722Tp module shall evaluate the retrieven status bits and set tu (time uncertain) header field to 1 if (GLOBAL\_TIME\_BASE is set) AND ((RATE\_CORRECTED not set) and at least one the remaining bits is set)), or GLOBAL\_TIME\_BASE is not set. Otherwise the IEEE1722Tp module shall set the tu (time uncertain) header field value to 0.

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) and the accumulated length of AVTPDU-header and AVTP-payload exceed the MTU (Maximum Transmission Unit) of the underlying physical transport layer, then the IEEE1722Tp module shall abort the AVTPDU-header creation, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-154-0) set to TRUE), report development error [IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_EX-](#page-85-5)

Note: MTU is configured in Ethernet Interface module at each EthIfController

The AVTPDU-common-header format is shared between all AVTP stream data subtypes. This chapter describe how to create and set values of the AVTPDU-commonheader fields according to [\[1,](#page-13-3) IEEE1722] chapter "4.4.3 AVTPDU common header for-

58 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-58-0"></span>**[CP\_SWS\_IEEE1722Tp\_00078]** *Status:* DRAFT

<span id="page-58-1"></span>**[CP\_SWS\_IEEE1722Tp\_00079]** *Status:* DRAFT

and chapter [Section](#page-61-0) [7.5.10.4](#page-61-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

"4.4.3 AVTPDU common header format")c

mat":

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0), then the subtype field shall be set with the AVTP stream data subtype according to [\[1,](#page-13-3) IEEE1722] chapter "4.4.3 AVTPDU common header for-

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamCRF](#page-183-0) configured, then the subtype field shall be set to AVTP stream data subtype value 04<sup>16</sup>

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamAAF](#page-189-0) configured,

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamIIDC](#page-198-0) configured, then the subtype field shall be set to AVTP stream subtype value 00<sup>16</sup>

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamRVF](#page-203-1) configured,

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamACF](#page-211-1) configured with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2),

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamACF](#page-211-1) configured with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0), then

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0), then the IEEE1722Tp module shall set the version field to the configured value of [IEEE1722TpStreamVersion](#page-169-1) (see [\[1,](#page-13-3) IEEE1722] chapter

Note: The value for the h (header specific) field is specified in chapter [Section](#page-59-0) [7.5.10.3](#page-59-0)

59 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

then the subtype field shall be set to AVTP stream subtype value 02<sup>16</sup>

then the subtype field shall be set to AVTP stream subtype value 07<sup>16</sup>

then the subtype field shall be set to AVTP stream subtype value 82<sup>16</sup>

the subtype field shall be set to AVTP stream subtype value 05<sup>16</sup>

Module

<span id="page-59-0"></span>**7.5.10.3 AVTPDU-common-stream-header fields**

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format and media clock restart value is available via meta data and qualified as valid, then the IEEE1722Tp module shall set the mr (media clock restart) field to the given value (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header"). Otherwise set this

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set sv (stream\_id valid) field to 1 (see [\[1,](#page-13-3) IEEE1722] chapter

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format and the avtp\_timestamp valid value is available via meta data and qualified as valid, then the IEEE1722Tp module shall set the tv (avtp\_timestamp valid) field to the given value (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header"). Otherwise set

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set the sequence\_num (sequence number) field to the current value with respect to (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream

60 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

header") and [\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-56-1)c

<span id="page-59-1"></span>**[CP\_SWS\_IEEE1722Tp\_00080]** *Status:* DRAFT

<span id="page-59-2"></span>**[CP\_SWS\_IEEE1722Tp\_00081]** *Status:* DRAFT

"4.4.4.2 sv (stream\_id valid) field")c

<span id="page-59-3"></span>**[CP\_SWS\_IEEE1722Tp\_00082]** *Status:* DRAFT

this header field to zero.c

<span id="page-59-4"></span>**[CP\_SWS\_IEEE1722Tp\_00083]** *Status:* DRAFT

header field to zero.c

Module

<span id="page-60-0"></span>**[CP\_SWS\_IEEE1722Tp\_00084]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

with [\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-57-1).c

<span id="page-60-1"></span>**[CP\_SWS\_IEEE1722Tp\_00085]** *Status:* DRAFT

to the constructed stream id.c

c

<span id="page-60-2"></span>**[CP\_SWS\_IEEE1722Tp\_00086]** *Status:* DRAFT

<span id="page-60-3"></span>**[CP\_SWS\_IEEE1722Tp\_00087]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set the tu (timestamp uncertain) field (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to the determined value as specified

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall construct a stream id with respect to [\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-56-2) and set the stream\_id (stream id) field of the AVTPDU-header (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header")

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format and the avtp timestamp value is available via meta data and qualified as valid, then the IEEE1722Tp module shall set the avtp\_timestamp (avtp timestamp) field of the AVTPDU-header (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to available avtp timestamp value. Otherwise the IEEE1722Tp module shall calculate avtp timestamp according the following equation and set the avtp\_timestamp (avtp

timestamp) field of the AVTPDU-headerfield to the calcuated presentation time:

Tpresentation\_time = Tcurrent\_synchronized\_globaltime + T [IEEE1722TpStreamMaxTransitTime](#page-168-0) (7.1)

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) with AVTPDU-common-stream-header format, then the IEEE1722Tp module shall set stream\_data\_length (stream data length) field of the AVTP-payload (see [\[1,](#page-13-3) IEEE1722] chapter "4.4.4 AVTPDU common stream header") to length in bytes given with [PduInfoPtr](#page-144-7) of the processed transmission request.c

61 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-61-0"></span>**7.5.10.4 AVTPDU-alternative-header fields**

<span id="page-61-1"></span>**7.5.10.5 61883\_IIDC-header fields**

IEC 61883/IIDC Format".

<span id="page-61-2"></span>**[CP\_SWS\_IEEE1722Tp\_00088]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

• Set gv (gateway\_info valid) field to zero.

[IEEE1722TpStreamIidcTCode](#page-202-0).

• Set gateway\_info field to zero.

common-stream-header fields.

c

The AVTPDU-alternative-header fields are AVTP stream data subtype specific and described in the according subchapters for [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-183-0) and [IEEE1722TpStreamACF](#page-211-1) with

This chapter describe how to create values which are specific for AVTP stream data subtype "61883\_IIDC" (IEC 61883/IIDC format) according to [\[1,](#page-13-3) IEEE1722] chapter "5.

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-198-0) and [IEEE1722TpStreamIidcTag](#page-201-0) is set to 0, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.2 IEC 61883/IIDC stream data encapsulation" in addition to the

AVTPDU-common-header fields and AVTPDU-common-stream-header fields:

• Set tag field to configured value of [IEEE1722TpStreamIidcTag](#page-201-0).

• Set sy field to configured value of [IEEE1722TpStreamIidcSy](#page-201-1).

• Set channel field to configured value of [IEEE1722TpStreamIidcChannel](#page-198-1).

• Set tcode (type code) field to configured value of

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-61-2): Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on AVTPDU-common-header fields and to [Section](#page-59-0) [7.5.10.3](#page-59-0) for details on AVTPDU-

62 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2).

Module

<span id="page-62-0"></span>**[CP\_SWS\_IEEE1722Tp\_00089]** *Status:* DRAFT

[\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-61-2):

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

• Set qi\_1 (quadlet indicator) field to 002.

• Set SID (source identifier) field to 6310.

[IEEE1722TpStreamIidcDataBlockSize](#page-199-0).

[IEEE1722TpStreamIidcFractionNumber](#page-199-1).

[IEEE1722TpStreamIidcSourcePacketHeader](#page-200-0).

is not available or invalid, set the value to 0.

[IEEE1722TpStreamIidcStreamFormat](#page-200-1).

Note: AUTOSAR do not support AVTP gateway function

available or invalid, set the value to 0.

• Set qi\_2 (quadlet indicator) field to 10<sup>2</sup>

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-62-0):

<span id="page-62-1"></span>**[CP\_SWS\_IEEE1722Tp\_00090]** *Status:* DRAFT

c

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-198-0) and [IEEE1722TpStreamIidcTag](#page-201-0) is set to 1, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.4.3 IEC 61883 CIP header encapsulation" in addition to

• Set DBS (data block size) field to configured value of

• Set FN (fraction number) field to configured value of

• Set QPC (quadlet padding count) field to value provided via meta data. If value

• Set SPH (source packet header) field to configured value of

• Set DBC (data block count) field to value provided via meta data. If value is not

• Set FMT (stream format) field to configured value of

dIf the internal transmission request processing performs an AVTPDUheader creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-198-0), [IEEE1722TpStreamIidcTag](#page-201-0) is set to 1 and [IEEE1722TpStreamIidcSourcePacketHeader](#page-200-0) is set to 0, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.4.4 IEC 61883 (SPH = 0) encapsulation" in

63 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

• Set tv (avtp\_timestamp valid) field to value provided via meta data. If value is not

• Set FDF (format dependent field) field to value provided via meta data. If value is

• Set cip\_no\_sph\_payload field to data given with [PduInfoPtr](#page-144-7) (SduDataPtr).

dIf the internal transmission request processing performs an AVTPDUheader creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamIIDC](#page-198-0), [IEEE1722TpStreamIidcTag](#page-201-0) is set to 1 and [IEEE1722TpStreamIidcSourcePacketHeader](#page-200-0) is set to 1, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "5.4.4 IEC 61883 (SPH = 1) encapsulation" in

• Set FDF (format dependent field) field to value provided via meta data. If value is

• Set cip\_with\_sph\_payload field to data given with [PduInfoPtr](#page-144-7) (SduDataPtr).

Note: The avtp\_source\_packet\_header\_timestamp field is included in the cip\_with\_sph\_payload. The cip\_with\_sph\_payload could include multiple source pack-

This chapter describe how to create values which are specific for AVTP stream data subtype "AAF" (AVTP Audio Format) according to [\[1,](#page-13-3) IEEE1722] chapter "7. AVTP

64 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set avtp\_timestamp field according to [\[CP\\_SWS\\_IEEE1722Tp\\_00086\]](#page-60-2).

available or invalid, set the value to 0.

not available or invalid, set the value to 0.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-62-0):

• Set tv (avtp\_timestamp valid) field to value 0.

not available or invalid, set the value to 0.

<span id="page-63-1"></span>**[CP\_SWS\_IEEE1722Tp\_00091]** *Status:* DRAFT

<span id="page-63-0"></span>**7.5.10.6 AAF-header fields**

c

c

ets.

Audio Format".

• Set SYT (synchronization timing) field to FFFF<sup>16</sup>

Module

<span id="page-64-0"></span>**[CP\_SWS\_IEEE1722Tp\_00092]** *Status:* DRAFT

stream-header fields:

common-stream-header fields.

<span id="page-64-1"></span>**[CP\_SWS\_IEEE1722Tp\_00093]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

encapsulation" additional to [\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-64-0):

[IEEE1722TpStreamAafPcmNominalSampleRate](#page-195-0).

[IEEE1722TpStreamAafPcmChannelsPerFrame](#page-195-1).

[IEEE1722TpStreamAafPcmBitDepth](#page-194-0).

c

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamAAF](#page-189-0), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "7.2 AAF common stream data encapsulation" in addition to the AVTPDU-common-header fields and AVTPDU-common-

• Set sp (sparse timestamp) field to value of

• Set evt field to configured value of [IEEE1722TpStreamAafEventDefault](#page-193-1).

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-64-0): Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on AVTPDU-common-header fields and to [Section](#page-59-0) [7.5.10.3](#page-59-0) for details on AVTPDU-

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamAAF](#page-189-0) and [IEEE1722TpStreamAafFormat](#page-193-0) is set to value that indicates AAF AVTP format PCM, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "7.3 AAF PCM stream data

• Set nsr (nominal sample rate) field to value of

• Set channels\_per\_frame field to value of

• Set bit\_depth field to configured value of

• Set pcm\_data\_payload field to data given with [PduInfoPtr](#page-144-7) (SduDataPtr).

65 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• Set format field to value of [IEEE1722TpStreamAafFormat](#page-193-0).

[IEEE1722TpStreamAafSparseTimestamp](#page-196-0).

Module

<span id="page-65-1"></span>**[CP\_SWS\_IEEE1722Tp\_00094]** *Status:* DRAFT

<span id="page-65-0"></span>**7.5.10.7 ACF-header fields**

(see [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-59-2))

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-65-2"></span>**[CP\_SWS\_IEEE1722Tp\_00095]** *Status:* DRAFT

Control Format".

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

encapsulation" additional to [\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-64-0):

[IEEE1722TpStreamAafAes3DataTypeH](#page-189-1).

[IEEE1722TpStreamAafAes3DataTypeRef](#page-190-0).

[IEEE1722TpStreamAafAes3DataTypeL](#page-190-1).

[IEEE1722TpStreamAafAes3NominalFrameRate](#page-191-0).

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamAAF](#page-189-0) and [IEEE1722TpStreamAafFormat](#page-193-0) is set to value that indicates AAF AVTP format AES3, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "7.3 AAF PCM stream data

• Set nfr (nominal frame rate) field to value of

• Set aes3\_data\_type\_h field to configured value of

• Set aes3\_dt\_ref field to configured value of

• Set aes3\_data\_type\_l field to configured value of

This chapter describe how to create values which are specific for AVTP stream data subtype "ACF" (AVTP Control Format) according to [\[1,](#page-13-3) IEEE1722] chapter "9. AVTP

Note: AUTOSAR do not support stream reservation protocol (SRP), but due to [\[1,](#page-13-3) IEEE1722] chapter "4.4.4.2 sv (stream\_id valid) field" the sv field is always set to 1

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to NON\_TIME\_SYNCHRONOUS, then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.2 Non-Time-Synchronous Control

• Set sv (stream\_id valid) field to 01<sup>16</sup> (see [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-59-2)).

66 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Format header" in addition to the AVTPDU-common-header fields:

• Set streams\_per\_frame field to value of [IEEE1722TpStreamAafAes3StreamsPerFrame](#page-192-0).

Module

• Set ntscf\_data\_length field to the accumlated length of all ACF-messages trans-

• Set acf\_payload\_data field to the data of the concatenated ACF-messages which

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00095\]](#page-65-2): Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_SYNCHRONOUS](#page-214-0), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.3 Time-Synchronous Control Format header" in addition to the AVTPDU-common-header fields and AVTPDU-common-

• Set stream\_data\_length to the accumlated length of all ACF-messages transmit-

• Set acf\_payload\_data field to the data of the concatenated ACF-messages which

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00096\]](#page-66-1): Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on AVTPDU-common-header fields and to [Section](#page-59-0) [7.5.10.3](#page-59-0) for details on AVTPDU-

An ACF-message is transported as ACF-message-payload of a NTSCF (non time synchronous control format) or TSCF (time synchronous control format). The ACFmesssage-payload can carry one or more arbitrary ACF-messages. This chapter describe how to create values which are common for ACF-messages according to [\[1,](#page-13-3)

67 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

ted as AVTPDU-payload of this [IEEE1722TpStream](#page-166-0).

belong to the transmission request for this [IEEE1722TpStream](#page-166-0).

mitted as AVTPDU-payload of this [IEEE1722TpStream](#page-166-0).

c

c

AVTPDU-common-header fields.

<span id="page-66-1"></span>**[CP\_SWS\_IEEE1722Tp\_00096]** *Status:* DRAFT

stream-header fields:

common-stream-header fields.

<span id="page-66-0"></span>**7.5.10.8 ACF-message creation**

IEEE1722] chapter "9.4 ACF messages"

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

belong to the transmission request for this [IEEE1722TpStream](#page-166-0).

Module

<span id="page-67-0"></span>**[CP\_SWS\_IEEE1722Tp\_00097]** *Status:* DRAFT

<span id="page-67-1"></span>**[CP\_SWS\_IEEE1722Tp\_00098]** *Status:* DRAFT

acf\_msg\_length field")c

<span id="page-67-2"></span>**[CP\_SWS\_IEEE1722Tp\_00099]** *Status:* DRAFT

chapter "9.4.1.4 acf\_msg\_payload")c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

IEEE1722] chapter "9.4.1.2 acf\_msg\_type field":

dIf the internal transmission request processing performs an ACF-message creation for an [IEEE1722TpStream](#page-166-0), then the acf message field shall be set according to [\[1,](#page-13-3)

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamACF](#page-211-1) configured with [IEEE1722TpStreamAcfPayload](#page-215-0) set to [IEEE1722TpStreamAcfCan](#page-217-0) and [IEEE1722TpStreamAcfCanMessageType](#page-218-1) is set to [CAN](#page-218-2), then the

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamACF](#page-211-1) configured with [IEEE1722TpStreamAcfPayload](#page-215-0) set to [IEEE1722TpStreamAcfCan](#page-217-0) and [IEEE1722TpStreamAcfCanMessageType](#page-218-1) is set to [CAN\\_BRIEF](#page-218-3), then the

• If the processed [IEEE1722TpStream](#page-166-0) has [IEEE1722TpStreamACF](#page-211-1) configured with [IEEE1722TpStreamAcfPayload](#page-215-0) set to [IEEE1722TpStreamAcfLin](#page-229-1),

then the acf\_msg\_type field shall be set to ACF-message type value 03<sup>16</sup>

dIf the internal transmission request processing performs an ACF-message creation for an [IEEE1722TpStreamACF](#page-211-1) configured with [IEEE1722TpStreamAcfPayload](#page-215-0), then the acf\_msg\_length field shall be set to the accumlated length of specific ACFmessage-header (e.g. ACF\_CAN (including acf\_msg\_subtype and acf\_msg\_length) and length of the corresponding ACF-message-payload given with PduInfoPtr.- SduLength of the processed transmission request (see [\[1,](#page-13-3) IEEE1722] chapter "9.4.1.3

dIf the internal transmission request processing performs an ACF-message creation for an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamAcfCan](#page-217-0) set to [CAN](#page-218-2) or [CAN\\_-](#page-218-3) [BRIEF](#page-218-3), then the acf\_msg\_payload field shall contain the payload data given with [PduInfoPtr](#page-144-7) (SduDataPtr) of the processed transmission request (see [\[1,](#page-13-3) IEEE1722]

68 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

acf\_msg\_type field shall be set to ACF-message type value 01<sup>16</sup>

acf\_msg\_type field field shall be set to ACF-message type value 02<sup>16</sup>

Module

This chapter describe how to create values which are specific for ACF\_CAN (encapsulation of CAN/CAN-FD frames) according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/CAN

dIf the internal transmission request processing performs an ACF\_CAN message creation for an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamAcfCanMessageType](#page-218-1) set to [CAN](#page-218-2), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.3 CAN/CAN FD message" in addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-67-1) and

• Set pad (padding length) field to value of accumlated length of padding bytes at

• Set mtv (message\_timestamp\_valid) field to 1 if message time stamp (see below

• Set rtr (remote\_transmission\_request) field to the value provided via meta data.

• Set eff (extended\_frame\_format) field to 0 if CAN frame has an 11-bit CAN iden-

• Set fdf (CAN Flexible Data-rate [FD] Format) to value provided via meta data. (Note: 0 == frame is an CAN frame with at most 8 byte payload, 1 == CAN-FD

• Set can\_bus\_id field to configured value of [IEEE1722TpStreamAcfBusId](#page-217-1) of the [IEEE1722TpStreamAcfCan](#page-217-0) associated with the processed

• Set message\_timestamp field with the value of the current synchronized global

• Set can\_identifier field to the CAN identifier (either re-constructed via meta data or configured as [IEEE1722TpStreamAcfCanId](#page-221-0) of the [IEEE1722TpStreamAcfCan](#page-217-0) associated with the processed

• Set can\_msg\_payload field to data given with [PduInfoPtr](#page-144-7) (SduDataPtr).

69 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

the and of the payload to align the payload to 32 bit boundary.

• Set brs (bit\_rate\_switch) field to value provided via meta data.

• Set esi (error\_state\_indicator) field to value provided via meta data.

[IEEE1722TpStream](#page-166-0), if available. Otherwise set the value to 0.

"message\_timestamp") is valid, otherwise to 0.

tifier, otherwise to 1 for 29-bit CAN identifier.

frame with at most 64 byte payload).

**7.5.10.8.1 ACF\_CAN message fields**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-68-0"></span>**[CP\_SWS\_IEEE1722Tp\_00100]** *Status:* DRAFT

[\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-67-2):

FD message".

time.

c

[IEEE1722TpStream](#page-166-0)).

Module

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-68-0): Refer to [Section](#page-30-0) [7.4](#page-30-0) for details on global

This chapter describe how to create values which are specific for ACF\_CAN\_BRIEF (encapsulation of CAN/CAN-FD frames) according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.4 Ab-

dIf the internal transmission request processing performs an ACF\_CAN\_BRIEF message creation for an [IEEE1722TpStream](#page-166-0) with IEEE1722TpStreamAcfCanMessageType set to [CAN\\_BRIEF](#page-218-3), then the IEEE1722Tp module shall set the values for the specific header fields as described in

This chapter describe how to create values which are specific for ACF\_LIN (encapsu-

dIf the internal transmission request processing performs an ACF\_LIN message creation for an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamAcfPayload](#page-215-0) set to [IEEE1722TpStreamAcfLin](#page-229-1), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.5 LIN <sup>R</sup> message" in addition to [\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-67-1) and

• Set pad (padding length) field to value of accumlated length of padding bytes at

• Set mtv (message\_timestamp\_valid) field to 1 if message time stamp (see below

70 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

the and of the payload to align the payload to 32 bit boundary.

"message\_timestamp") is valid, otherwise to 0.

lation of LIN frames) according to [\[1,](#page-13-3) IEEE1722] chapter "9.4.5 LIN <sup>R</sup> message".

[\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-68-0), but skip the message\_timestamp fieldc

time related handling.

**7.5.10.8.2 ACF\_CAN\_BRIEF message fields**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

Note: ACF\_CAN\_BRIEF has no timestamp field defined

breviated CAN/CAN FD message".

<span id="page-69-0"></span>**[CP\_SWS\_IEEE1722Tp\_00101]** *Status:* DRAFT

**7.5.10.8.3 ACF\_LIN message fields**

<span id="page-69-1"></span>**[CP\_SWS\_IEEE1722Tp\_00102]** *Status:* DRAFT

[\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-67-2):

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

Module

• Set lin\_bus\_id field to configured value of [IEEE1722TpStreamAcfBusId](#page-230-0) of the [IEEE1722TpStreamAcfCan](#page-217-0) associated with the processed

• Set lin\_identifier field to the LIN identifier (either re-constructed via meta data or configured as [IEEE1722TpStreamAcfLinId](#page-231-0) of the [IEEE1722TpStreamAcfCan](#page-217-0) associated with the processed

• Set message\_timestamp field with the value of the current synchronized global

• Set lin\_msg\_payload field to data given with [PduInfoPtr](#page-144-7) (SduDataPtr).

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00102\]](#page-69-1): Refer to [Section](#page-30-0) [7.4](#page-30-0) for details on global

This chapter describe how to create values which are specific for AVTP stream data subtype "CRF" (Clock Reference Format) according to [\[1,](#page-13-3) IEEE1722] chapter "10.

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-183-0), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "10.4 Clock Reference Format

• Set sv (stream\_id valid) field to value provided via meta data and qualified as

• Set mr (media clock reset) field to value provided via meta data and qualified as

• Set fs (frame sync) field to value provided via meta data and qualified as valid.

• Set tu (timestamp uncertain) field to value determined as specified with

• Set sequence\_num field to value determined as specified with

71 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Data encapsulation" in addition to the AVTPDU-common-header fields:

[\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-57-1). Otherwise set this field to 1.

[IEEE1722TpStream](#page-166-0), if available. Otherwise set the value to 0.

[IEEE1722TpStream](#page-166-0)).

time.

time related handling.

<span id="page-70-0"></span>**7.5.10.9 CRF-header fields**

Clock Reference Format".

<span id="page-70-1"></span>**[CP\_SWS\_IEEE1722Tp\_00103]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

valid. Otherwise set this field to 0.

valid. Otherwise set this field to 0.

[\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-56-1)

Otherwise set this field to 0.

c

Module

• Set type field to value of [IEEE1722TpStreamCrfType](#page-186-1).

• Set pull field to configured value of [IEEE1722TpStreamCrfPull](#page-184-0).

[PduInfoPtr](#page-144-7) (SduLength) of the processed transmission request.

• Set crf\_data field to data given with [PduInfoPtr](#page-144-7) (SduDataPtr).

• Set base\_frequency field to configured value of

• Set timestamp\_interval field to configured value of

• Set crf\_data\_length field to length in bytes of the AVTP-payload given with

• The remaining fields specified in [\[1,](#page-13-3) IEEE1722] chapter "10.4.13 crf\_data field" reside in the crf\_data field, which is provided within the CRF-payload by a upper layer module (e.g. CDD). The following fields are out of scope for the IEEE1722Tp module: User-specified type, Audio sample type, Video frame sync

• Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on AVTPDU-common-header fields.

This chapter describe how to create values which are specific for AVTP stream data subtype "RVF" (Raw Video Format) according to [\[1,](#page-13-3) IEEE1722] chapter "10. Clock

dIf the internal transmission request processing performs an AVTPDU-header creation for an [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamRVF](#page-203-1), then the IEEE1722Tp module shall set the values for the specific header fields to the following values according to [\[1,](#page-13-3) IEEE1722] chapter "12.2 Raw Video Stream data encapsulation" in addition to the AVTPDU-common-header fields and AVTPDU-common-

• Set active\_pixels field configured value of provided via meta data. If value is not

72 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-56-2)

Note to [\[CP\\_SWS\\_IEEE1722Tp\\_00103\]](#page-70-1):

<span id="page-71-0"></span>**7.5.10.10 RVF-header fields**

<span id="page-71-1"></span>**[CP\_SWS\_IEEE1722Tp\_00104]** *Status:* DRAFT

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

available or invalid, set this field to 0.

Reference Format".

stream-header fields:

c

[IEEE1722TpStreamCrfBaseFrequency](#page-183-1).

[IEEE1722TpStreamCrfTimestampInterval](#page-185-0).

type, Video line sync type, Machine cycle type

• Set stream\_id field to value determined as specified with

Module

• Set total\_lines field to configured value of

• Set ap (active pixels) field to configured value of

• Set f (field) field to configured value provided via meta data. If value is not avail-

• Set ef (end frame) field to configured value provided via meta data. If value is not

• Set pd (pull-down) field to configured value provided via meta data. If value is not

• Set evt field to configured value of [IEEE1722TpStreamRvfEventDefault](#page-206-0)

• Set i (interlaced) field to configured value of

• Set pixel\_depth field to configured value of

• Set pixel\_format field to configured value of

• Set colorspace field to configured value of

• Set frame\_rate field to configured value of [IEEE1722TpStreamRvfFrameRate](#page-206-1).

• Set num\_lines field to configured value of provided via meta data. If value is not

• Set i\_seq\_num field to configured value of provided via meta data. If value is not

• Set line\_number field to configured value of provided via meta data. If value is

Note for [\[CP\\_SWS\\_IEEE1722Tp\\_00104\]](#page-71-1): Refer to [Section](#page-57-0) [7.5.10.2](#page-57-0) for details on AVTPDU-common-header fields and to [Section](#page-59-0) [7.5.10.3](#page-59-0) for details on AVTPDU-

Inspection of the AVTPDU-header include consistency of the received AVTPDU-header fields compared to the corresponding configuration. This used if an IEEE1722Tp module receives an IEEE1722 stream. The inspection of AVTPDU-header consider

73 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamRvfTotalLines](#page-210-0).

[IEEE1722TpStreamRvfActivePixels](#page-204-0).

able or invalid, set this field to 0.

available or invalid, set this field to 0.

available or invalid, set this field to 0.

[IEEE1722TpStreamRvfInterlaced](#page-208-0).

[IEEE1722TpStreamRvfPixelDepth](#page-208-1).

[IEEE1722TpStreamRvfPixelFormat](#page-209-0).

[IEEE1722TpStreamRvfColorSpace](#page-205-0).

available or invalid, set this field to 0.

available or invalid, set this field to 0.

common-stream-header fields.

<span id="page-72-0"></span>**7.5.11 AVTPDU-header inspection**

c

not available or invalid, set this field to 0.

Module

the AVTPDU-header format specified by [\[1,](#page-13-3) IEEE1722]. [\[1,](#page-13-3) IEEE1722] specify 4 different formats of the AVTPDU-header format: AVTPDU-common-header, AVTPDUcommon-stream-header, AVTPDU-common-control-header and AVTPDU-alternativeheader. Please note, AVTPDU-common-control-header fields are not considered, since the supported [IEEE1722TpStream](#page-166-0)s in AUTOSAR do not use the AVTPDU-

dIf the internal reception indication processing performs an AVTPDU-header inspection, then the IEEE1722Tp module shall inspect the AVTPDU-common-header fields according the format specified by [\[1,](#page-13-3) IEEE1722] and consider the following consistency

• if value of subtype field of the inspected AVTPDU-header match to one of the supported IEEE1722 stream sub types (61883\_IIDC, AAF, CRF, TSCF, RVF, NTSCF), then the IEEE1722Tp module shall proceed with the AVTPDU-header inspection. Otherwise the IEEE1722Tp module shall abort the AVTPDU-header inspection, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-154-0) set to TRUE), report development error

• if version field of the inspected AVTPDU-header match to the corresponding [IEEE1722TpStreamVersion](#page-169-1), then the IEEE1722Tp module shall proceed with the AVTPDU-header inspection. Otherwise the IEEE1722Tp module shall abort the AVTPDU-header inspection, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-154-0) set to TRUE), report development error

dIf the internal reception indication processing performs an AVTPDU-header inspection, then the IEEE1722Tp module shall inspect the AVTPDU-common-stream-header fields according the format specified by [\[1,](#page-13-3) IEEE1722] and consider the following con-

• if avtp\_timestamp field of the inspected AVTPDU-header represents a time value that is greater than the time value of the current synchronized global time, then AVTPDU-header inspection shall proceed. Otherwise the IEEE1722Tp module shall abort the AVTPDU-header inspection, and, if development error detection is enabled ([IEEE1722TpDevErrorDetect](#page-154-0) set to TRUE), report development error

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_PRESENTATIONTIME\\_OUTDATED](#page-85-8)

74 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_NOT\\_SUPPORTED\\_SUBTYPE](#page-85-6)

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_VERSION\\_MISMATCH](#page-85-7)

common-control-header format.

<span id="page-73-0"></span>**[CP\_SWS\_IEEE1722Tp\_00105]** *Status:* DRAFT

<span id="page-73-1"></span>**[CP\_SWS\_IEEE1722Tp\_00106]** *Status:* DRAFT

sistency checks:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

checks:

c

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

Module

c

c

<span id="page-74-1"></span>**[CP\_SWS\_IEEE1722Tp\_00107]** *Status:* DRAFT

following consistency checks:

<span id="page-74-0"></span>**7.6 Meta data handling**

*Status:* DRAFT

DataTypes configured.c

<span id="page-74-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00006]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dIf the internal reception indication processing performs an AVTPDU-header inspection, then the IEEE1722Tp module shall inspect for each configured

• [IEEE1722TpStream](#page-166-0) of AVTP stream data subtype [IEEE1722TpStreamCRF](#page-183-0)

the header fields according the format specified by [\[1,](#page-13-3) IEEE1722] and consider the

• [IEEE1722TpStream](#page-166-0) AVTP stream data subtype [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2)

• if sequence\_num (sequence number) increase continuously and warp around at reaching maximum value, then the AVTPDU-header inspection shall proceed. Otherwise the IEEE1722Tp module shall report an runtime error with [IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_DISCONTINUOUS\\_SEQUENCE\\_NUMBER](#page-86-13)

• if stream id field of the inspected AVTPDU-header match to the corresponding composite of [IEEE1722TpStreamIdMacAddress](#page-167-0) and [IEEE1722TpStreamIdUniquePart](#page-167-1), then AVTPDU-header inspection shall proceed. Otherwise the IEEE1722Tp module shall abort the AVTPDUheader inspection, and, if development error detection is enabled [\(](#page-154-0) [IEEE1722TpDevErrorDetect](#page-154-0) set to TRUE), report development error

The IEEE1722Tp module uses meta data as specified in [\[5,](#page-13-7) CP-SWS-BSWGeneral].

dAll PDUs which belong to the same [IEEE1722TpStream](#page-166-0) (either referenced via [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) or [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0)) shall have the same set of Meta-

75 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStream](#page-166-0) with either the following AVTPDU-stream properties:

• [IEEE1722TpStream](#page-166-0) with AVTP common-stream-header format

[IEEE1722TP\\_E\\_IEEE1722\\_STREAM\\_ID\\_MISMATCH](#page-85-9)

Module

This sub chapters describe the expected meta data types, which are produces or con-

The following MetaDataItemType is used for transmission and reception of IEEE1722 streams which use the IEEE1722 common stream header. This Meta-DataItemType represents runtime values for common stream header fields, provided

The MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal transmission request processing. The MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed

dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) or [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0) that belongs to an

• [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to

shall have MetaDataItemType IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR con-

The following list reflect the used MetaDataItemTypes for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamIIDC](#page-198-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

76 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-75-0"></span>**7.6.1 Meta data item types**

<span id="page-75-1"></span>**7.6.1.1 IEEE1722 common stream header**

as pointer to an [IEEE1722Tp\\_CommonStreamHeaderType](#page-90-2):

[IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to

<span id="page-75-2"></span>**7.6.1.2 IEEE1722 IEC68133/IIDC specific stream header**

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

by the receiving IEEE1722 data stream consumer.

<span id="page-75-3"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00007]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Status:* DRAFT

• [IEEE1722TpStreamAAF](#page-189-0) or

• [IEEE1722TpStreamIIDC](#page-198-0) or

• [IEEE1722TpStreamRVF](#page-203-1) or

[TIME\\_SYNCHRONOUS](#page-214-0)

cording IEEE1722Tp specified type:

figured.c

sumed by IEEE1722Tp.

Module

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR represents a pointer to an

• IEEE1722TP\_TX\_IEC68133\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-96-4)

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR represents a pointer to an

• IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR represents a pointer to an

A specific MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal trans-

dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamIIDC](#page-198-0) shall have one of the following MetaDataItemTypes con-

The following list reflect the used MetaDataItemTypes for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamIIDC](#page-198-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR represents a pointer to an

• IEEE1722TP\_RX\_IEC68133\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-97-3)

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR represents a pointer to an

• IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR represents a pointer to an

77 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_TxIec68133IccType

[IEEE1722Tp\\_TxIec68133CipNoSphType](#page-102-4)

[IEEE1722Tp\\_TxIec68133CipWithSphType](#page-110-4)

[TxIec68133Type](#page-96-4)

mission request processing.

*Status:* DRAFT

figured:

c

<span id="page-76-0"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00008]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR

• IEEE1722TP\_TX\_IEC68133\_PTR

cording IEEE1722Tp specified type:

[RxIec68133Type](#page-97-3)

IEEE1722Tp\_RxIec68133IccType

[IEEE1722Tp\\_RxIec68133CipNoSphType](#page-104-4)

[IEEE1722Tp\\_RxIec68133CipWithSphType](#page-112-4)

Module

A specific MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving

dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamIIDC](#page-198-0) shall have one of the following MetaDataItemTypes con-

The following list reflect the used MetaDataItemTypes for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamAAF](#page-189-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_TX\_AAF\_PCM\_PTR represents a pointer to an [IEEE1722Tp\\_Tx-](#page-118-3)

• IEEE1722TP\_TX\_AAF\_AES3\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-121-4)

A specific MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal trans-

dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamAAF](#page-189-0) shall have one of the following MetaDataItemTypes con-

78 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 data stream consumer.

*Status:* DRAFT

figured:

c

<span id="page-77-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00009]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR

<span id="page-77-0"></span>**7.6.1.3 IEEE1722 AAF specific stream header**

cording IEEE1722Tp specified type:

[AafPcmType](#page-118-3)

[TxAafAes3Type](#page-121-4)

mission request processing.

*Status:* DRAFT

figured:

<span id="page-77-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00010]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR

• IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR

• IEEE1722TP\_RX\_IEC68133\_PTR

Module

• IEEE1722TP\_TX\_AAF\_PCM\_PTR represents a pointer to an [IEEE1722Tp\\_Tx-](#page-118-3)

• IEEE1722TP\_TX\_AAF\_AES3\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-121-4)

The following list reflect the used MetaDataItemTypes for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamAAF](#page-189-0). This MetaDataItemTypes represents runtime values provided as pointer to the ac-

• IEEE1722TP\_RX\_AAF\_PCM\_PTR represents a pointer to an [IEEE1722Tp\\_Rx-](#page-119-3)

• IEEE1722TP\_RX\_AAF\_AES3\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-122-3)

A specific MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving

dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamAAF](#page-189-0) shall have one of the following MetaDataItemTypes con-

The following MetaDataItemType is used for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamRVF](#page-203-1). This MetaDataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_TX\_RVF\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-125-4)

79 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[AafPcmType](#page-118-3)

[AafPcmType](#page-119-3)

[RxAafAes3Type](#page-122-3)

IEEE1722 data stream consumer.

*Status:* DRAFT

figured:

c

<span id="page-78-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00011]**

• IEEE1722TP\_RX\_AAF\_PCM\_PTR

• IEEE1722TP\_RX\_AAF\_AES3\_PTR

<span id="page-78-0"></span>**7.6.1.4 IEEE1722 RVF stream header**

IEEE1722Tp speficied type:

[TxRvfType](#page-125-4)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

c

[TxAafAes3Type](#page-121-4)

cording IEEE1722Tp speficied type:

Module

This MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal transmission

dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamRVF](#page-203-1) shall have the MetaDataItemType IEEE1722TP\_TX\_-

The following MetaDataItemType is used for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamRVF](#page-203-1). This Meta-DataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_RX\_RVF\_PTR represents a pointer to an [IEEE1722Tp\\_-](#page-129-2)

This MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving IEEE1722

dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamRVF](#page-203-1) shall have the MetaDataItemType IEEE1722TP\_RX\_-

The following MetaDataItemType is used for transmission of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamCRF](#page-183-0). This MetaDataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_TX\_CRF\_PTR represents a pointer to an [IEEE1722Tp\\_Tx-](#page-134-4)

80 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

request processing.

RVF\_PTR configured.c

IEEE1722Tp speficied type:

[RxRvfType](#page-129-2)

data stream consumer.

RVF\_PTR configured.c

IEEE1722Tp speficied type:

[CrfType](#page-134-4)

*Status:* DRAFT

<span id="page-79-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00012]**

<span id="page-79-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00013]**

<span id="page-79-0"></span>**7.6.1.5 IEEE1722 CRF stream header**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Status:* DRAFT

Module

This MetaDataItemType is produced for transmission by an IEEE1722 data stream provider and consumed by the IEEE1722Tp module within the internal transmission

dA PDU which is referenced by an [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamCRF](#page-183-0) shall have the MetaDataItemType IEEE1722TP\_TX\_-

The following MetaDataItemType is used for reception of IEEE1722 streams which have [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamCRF](#page-183-0). This Meta-DataItemType represents runtime values provided as pointer to the according

• IEEE1722TP\_RX\_CRF\_PTR represents a pointer to an [IEEE1722Tp\\_Rx-](#page-137-2)

This MetaDataItemType is produced for reception by the IEEE1722Tp module within the internal reception indication processing and consumed by the receiving IEEE1722

dA PDU which is referenced by an [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamCRF](#page-183-0) shall have the MetaDataItemType IEEE1722TP\_RX\_-

For IEEE1722 streams with [IEEE1722TpStreamSubtype](#page-180-1) set to [IEEE1722TpStreamACF](#page-211-1) no additional MetaDataItemType specified. For handling of encapsulated <Bus>Frames as ACF-messages the following MetaDataItemType

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR: used to forward the presentation time of an received ACF-messsage transported via an ACF-stream of type

81 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

request processing.

CRF\_PTR configured.c

IEEE1722Tp speficied type:

[CrfType](#page-137-2)

data stream consumer.

CRF\_PTR configured.c

are used:

*Status:* DRAFT

<span id="page-80-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00014]**

<span id="page-80-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00015]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

<span id="page-80-0"></span>**7.6.1.6 IEEE1722 ACF stream (NTSCF/TSCF) header**

TSCF to an receiving IEEE1722 application

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Status:* DRAFT

Module

• MESSAGE\_TIMESTAMP\_64: used to forward the message timestamp from an

• MESSAGE\_TIMESTAMP\_VALID\_8: used to forward the validity of a message timestamp from an IEEE1722 application to the IEEE1722Tp module or vice

• CAN\_ID\_32: used to forward the CAN-ID from CanIf to the IEEE1722Tp module

• CAN\_ID\_PROPS\_8: used to forward CAN frame specific information from the

• LIN\_NAD\_8: used to forward the LIN id of a LIN frame from LinIf to the

dA PDU which refer to an [IEEE1722TpStreamAcfCan](#page-217-0) that is aggregated by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamTx](#page-172-0) shall have no other MetaDataItemType configured than:

dA PDU which refer to an [IEEE1722TpStreamAcfLin](#page-229-1) that is aggregated by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamTx](#page-172-0) shall have no other MetaDataItemType configured than:

dA PDU which refer to an [IEEE1722TpStreamAcfCan](#page-217-0) that is aggregated by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_-](#page-214-0) [SYNCHRONOUS](#page-214-0) and [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamRx](#page-175-0)

82 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722 application to the IEEE1722Tp module or vice versa.

CanIf to the IEEE1722Tp module or vice versa

IEEE1722Tp module or vice versa

<span id="page-81-0"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00016]**

<span id="page-81-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00017]**

<span id="page-81-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00018]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

shall have no other MetaDataItemType configured than:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Status:* DRAFT

• CAN\_ID\_32

• LIN\_NAD\_8

c

c

• CAN\_ID\_PROPS\_8

*Status:* DRAFT

*Status:* DRAFT

versa.

or vice versa

Module

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• MESSAGE\_TIMESTAMP\_64

• CAN\_ID\_32

c

than:

c

c

• CAN\_ID\_PROPS\_8

*Status:* DRAFT

• MESSAGE\_TIMESTAMP\_64

• CAN\_ID\_32

• CAN\_ID\_PROPS\_8

*Status:* DRAFT

• MESSAGE\_TIMESTAMP\_64

• LIN\_NAD\_8

• MESSAGE\_TIMESTAMP\_VALID\_8

• MESSAGE\_TIMESTAMP\_VALID\_8

<span id="page-82-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00020]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

shall have no other MetaDataItemType configured than:

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• MESSAGE\_TIMESTAMP\_VALID\_8

<span id="page-82-0"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00019]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

dA PDU which refer to an [IEEE1722TpStreamAcfCan](#page-217-0) that is aggregated by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2) and [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamRx](#page-175-0) shall have no other MetaDataItemType configured

dA PDU which refer to an [IEEE1722TpStreamAcfLin](#page-229-1) that is aggregated by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [TIME\\_-](#page-214-0) [SYNCHRONOUS](#page-214-0) and [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamRx](#page-175-0)

83 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-83-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00021]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

dA PDU which refer to an [IEEE1722TpStreamAcfLin](#page-229-1) that is aggregated by an [IEEE1722TpStreamACF](#page-211-1) with [IEEE1722TpStreamAcfHeaderType](#page-213-0) set to [NON\\_TIME\\_SYNCHRONOUS](#page-213-2) and [IEEE1722TpStreamDirection](#page-171-1) set to [IEEE1722TpStreamRx](#page-175-0) shall have no other MetaDataItemType configured

The following MetaDataItemTypes are used for transmission of IEEE1722 streams

The MetaDataItemType are produced for transmission by the IEEE1722Tp module

dA PDU which is referenced by an [IEEE1722TpLowerLayerTxPduPoolEntry](#page-161-0) that

84 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• LISTELEM\_PTR represents a pointer to an ListElemStructType

and consumed by the EthIf within the internal transmission request processing.

belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to

*Status:* DRAFT

• MESSAGE\_TIMESTAMP\_64

• LIN\_NAD\_8

towards the lower layers.

• ETHERNET\_MAC\_64

*Status:* DRAFT

• [IEEE1722TpStreamCRF](#page-183-0) or

• [IEEE1722TpStreamAAF](#page-189-0) or

• [IEEE1722TpStreamIIDC](#page-198-0) or

• [IEEE1722TpStreamRVF](#page-203-1)

• ETHERNET\_MAC\_64

• LISTELEM\_PTR

c

• MESSAGE\_TIMESTAMP\_VALID\_8

<span id="page-83-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00022]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

shall have the following MetaDataItemTypes configured:

<span id="page-83-0"></span>**7.6.1.7 IEEE1722 stream interaction with lower layer**

than:

c

Module

<span id="page-84-1"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00023]**

<span id="page-84-2"></span>**[CP\_SWS\_IEEE1722Tp\_CONSTR\_00024]**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

*Status:* DRAFT

<span id="page-84-0"></span>**7.7 Error Classification**

the respective subsections below.

BSW modules.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015](#page-21-0)

dA PDU which is referenced by an [IEEE1722TpLowerLayerTxPduPoolEntry](#page-161-0) that belongs to an [IEEE1722TpStream](#page-166-0) with [IEEE1722TpStreamSubtype](#page-180-1) set to

The following MetaDataItemType is used for reception of IEEE1722 streams from

The MetaDataItemType is produced for reception by the EthIf and consumed by the

dA PDU which is referenced by an [IEEE1722TpLowerLayerRxPduPoolEntry](#page-163-0) that belongs to an [IEEE1722TpStream](#page-166-0) independent of [IEEE1722TpStreamSubtype](#page-180-1)

Section "Error Handling" of the document [\[5\]](#page-13-7) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

85 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• TIMETUPLE\_TYPE\_PTR represents a pointer to an TimeTupleType

[IEEE1722TpStreamACF](#page-211-1) shall have ETHERNET\_MAC\_64 configuredc

shall have MetaDataItemType TIMETUPLE\_TYPE\_PTR configured.c

*Status:* DRAFT

the lower layers.

IEEE1722Tp module

Module

<span id="page-85-3"></span><span id="page-85-2"></span>IEEE1722TP\_E\_UNINIT 0x01

IEEE1722TP\_E\_INIT\_FAILED 0x03

<span id="page-85-5"></span>IEEE1722TP\_E\_IEEE1722\_STREAM\_NOT\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_ID\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_ PRESENTATIONTIME\_OUTDATED

IEEE1722TP\_E\_LSDU\_WAITING\_AREA\_

<span id="page-85-6"></span>SUPPORTED\_SUBTYPE

<span id="page-85-7"></span>VERSION\_MISMATCH

<span id="page-85-9"></span>MISMATCH

<span id="page-85-4"></span>OVERRUN

86 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-85-1"></span>**[CP\_SWS\_IEEE1722Tp\_91020] Definiton of development errors in module**

*Type of error Related error code Error value*

The init API was called twice IEEE1722TP\_E\_REINIT 0x02

An API service was called with a NULL pointer IEEE1722TP\_E\_PARAM\_POINTER 0x04 An API service was called with a wrong ID IEEE1722TP\_E\_INVALID\_PDU\_SDU\_ID 0x05 An API service was called with a wrong stream ID IEEE1722TP\_E\_INVALID\_STREAM\_ID 0x06

Size of IEEE1722-based stream exceed MTU IEEE1722TP\_E\_IEEE1722\_STREAM\_EXCEED\_ MTU

<span id="page-85-0"></span>**7.7.1 Development Errors**

*Status:* DRAFT

An API was called while the module was

IEEE1722Tp\_Init was called with an invalid

An IEEE1722 stream with a not supported subtye

An IEEE1722 stream with a stream version was received, which do not match to the configured

An IEEE1722 stream with a stream id was received, which do not match to the configured

IEEE1722Tp module detect an outdated presentation received via an IEE1722 stream

IEEE1722Tp could not add an L-SDU to the L-SDU waiting area due missing space

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-23-4)

**IEEE1722Tp**

uninitialized

was received

stream version

stream id

c

configuration pointer

d

Module

AUTOSAR CP R24-11

<span id="page-85-11"></span><span id="page-85-10"></span>0x08

0x09

0x0A

0x0B

<span id="page-85-8"></span>0x0C

0x0D

<span id="page-86-4"></span>**[CP\_SWS\_IEEE1722Tp\_91021] Definiton of runtime errors in module IEEE1722Tp**

*Type of error Related error code Error value* A message could not be stored in the queue IEEE1722TP\_E\_RX\_QUEUE\_OVERRUN 0x40 A message could not be transmitted IEEE1722TP\_E\_TRANSMIT\_FAILED 0x41

<span id="page-86-5"></span>FAILED

<span id="page-86-7"></span>FAILED

<span id="page-86-10"></span>FAILED

ACF-message with ACF\_CAN subtype dropped IEEE1722TP\_E\_DROPPED\_RX\_CAN\_FRAME 0x49 ACF-message with ACF\_LIN subtype dropped IEEE1722TP\_E\_DROPPED\_RX\_LIN\_FRAME 0x4A

<span id="page-86-8"></span>CAN\_FRAME

An internal transmission request processing failed IEEE1722TP\_E\_TX\_INTERNAL\_PROCESSING\_

An internal reception indication processing failed IEEE1722TP\_E\_RX\_INTERNAL\_PROCESSING\_

The IEEE1722Tp module does not define production errors.

The IEEE1722Tp module does not define extended production errors.

87 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TP\_E\_PDU\_STATE\_TRANSITION\_

IEEE1722TP\_E\_CAN\_FILTER\_DROPPED\_TX\_

IEEE1722TP\_E\_IEEE1722\_STREAM\_ DISCONTINUOUS\_SEQUENCE\_NUMBER

IEEE1722TP\_E\_TX\_QUEUE\_OVERRUN 0x43

<span id="page-86-0"></span>**7.7.2 Runtime Errors**

d

already availalbe

transmission side

c

missing space in the queue

*Status:* DRAFT

A PDU is requested to be used while it is already in use or requested to be available while it is

CAN message dropped by CAN message filter at

IEEE1722Tp module detect a discontinuous procedure of the sequence number

<span id="page-86-1"></span>**7.7.3 Production Errors**

<span id="page-86-3"></span>**7.8 Security Events**

There are no security events.

<span id="page-86-2"></span>**7.7.4 Extended Production Errors**

A transmission request was rejected, due to

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-23-4)

Module

AUTOSAR CP R24-11

<span id="page-86-9"></span>0x42

<span id="page-86-6"></span>0x46

0x47

<span id="page-86-11"></span>0x48

<span id="page-86-13"></span><span id="page-86-12"></span>0x4B

<span id="page-87-0"></span>**8 API specification**

<span id="page-87-3"></span>**[CP\_SWS\_IEEE1722Tp\_00226]** *Status:* DRAFT

<span id="page-87-4"></span>**[CP\_SWS\_IEEE1722Tp\_00227]** *Status:* DRAFT

<span id="page-87-2"></span>**8.2 Imported types**

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-23-3)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-23-3)

00212].

the call:

c

<span id="page-87-1"></span>**8.1 API Parameter Checking**

The IEEE1722Tp module reports the development error [IEEE1722TP\\_E\\_PARAM\\_-](#page-85-10) [POINTER](#page-85-10) when a NULL\_PTR is not accepted as an argument to a service or callback function. The exact behavior is specified in [SWS\_BSW\_00050] and [SWS\_BSW\_-

dIf development error detection is enabled by [IEEE1722TpDevErrorDetect](#page-154-0), the IEEE1722Tp module shall check the PduIdType parameters of its service functions against the configured parameter of [IEEE1722TpStreamTxPduId](#page-174-0), [IEEE1722TpStreamRxPduId](#page-176-1), [IEEE1722TpLowerLayerTxPduId](#page-162-0) and [IEEE1722TpLowerLayerRxPduId](#page-163-1), and report the development error IEEE1722Tp\_E\_INVALID\_PDU\_SDU\_ID when an unknown ID is provided by

dIf development error detection is enabled by [IEEE1722TpDevErrorDetect](#page-154-0), the IEEE1722Tp module shall check the IEEE1722Tp\_StreamIndexType parameters of its service functions against the configured parameters [IEEE1722TpStreamIndex](#page-168-1), and shall report the development error [IEEE1722TP\\_E\\_INVALID\\_STREAM\\_ID](#page-85-11) when

88 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• [TxPduId](#page-145-4) of callback function [IEEE1722Tp\\_TxConfirmation](#page-145-3)

• [RxPduId](#page-146-4) of callback function [IEEE1722Tp\\_RxIndication](#page-146-3)

• [RxPduId](#page-145-5) of function [IEEE1722Tp\\_ReleaseRxBuffer](#page-144-8)

• [TxPduId](#page-144-6) of function [IEEE1722Tp\\_Transmit](#page-144-5)

an unknown stream index value is provided by the call.c

In this chapter all types included from the following files are listed.

Module

<span id="page-88-6"></span>**[CP\_SWS\_IEEE1722Tp\_91036] Definition of imported datatypes of module**

ComStackTypes.h TimeStampQualType (draft) ComStackTypes.h TimeStampType (draft)

StbM.h StbM\_VirtualLocalTimeType

<span id="page-88-2"></span>**[CP\_SWS\_IEEE1722Tp\_91001] Definition of datatype IEEE1722Tp\_ConfigType**

*Description* This is the base type for the configuration of the IEEE1722Tp module. A pointer to an instance of

89 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

structure is defined in chapter 10 Configuration specification.

this structure will be used in the initialization of the IEEE1722Tp module. The content of this

Std\_Types.h Std\_VersionInfoType

Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_TimeTupleType Rte\_StbM\_Type.h StbM\_UserDataType

ComStackTypes.h TimeTupleType (draft)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-23-5) [SRS\\_BSW\\_00441](#page-24-1)

<span id="page-88-5"></span>Implementation specific *Type* –

**Tags:** atp.Status=draft

*Comment* –

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType

**IEEE1722Tp** d

Comtype

StbM

<span id="page-88-4"></span><span id="page-88-3"></span>c

d

c

*Elements*

<span id="page-88-0"></span>**8.3 Type definitions**

<span id="page-88-1"></span>**8.3.1 IEEE1722Tp\_ConfigType**

*Status:* DRAFT

*Kind* Structure

*Available via* IEEE1722Tp.h

*Name* IEEE1722Tp\_ConfigType (draft)

Module

<span id="page-89-3"></span>**[CP\_SWS\_IEEE1722Tp\_91002] Definition of datatype IEEE1722Tp\_StreamIndex**

*Range* 0...65535 – Zero-based integer number, which

<span id="page-89-2"></span>**[CP\_SWS\_IEEE1722Tp\_91003] Definition of datatype IEEE1722Tp\_StreamState**

90 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Description* This type is used to address configured streams in context of the IEEE1722Tp module

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00013,](#page-20-4) [SRS\\_BSW\\_00441](#page-24-1)

<span id="page-89-0"></span>**8.3.2 IEEE1722Tp\_StreamIndexType**

*Name* IEEE1722Tp\_StreamIndexType (draft)

**Tags:** atp.Status=draft

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005,](#page-19-0) [SRS\\_BSW\\_00441](#page-24-1)

*Status:* DRAFT

*Kind* Type *Derived from* uint16

*Available via* IEEE1722Tp.h

*Status:* DRAFT

*Kind* Enumeration

*Available via* IEEE1722Tp.h

<span id="page-89-1"></span>**8.3.3 IEEE1722Tp\_StreamStateType**

*Name* IEEE1722Tp\_StreamStateType (draft)

<span id="page-89-5"></span>ACTIVATED

IEEE1722TP\_STREAM\_

<span id="page-89-4"></span>IEEE1722TP\_STREAM\_ DEACTIVATED

*Description* Indicates the state of IEEE1722-based stream **Tags:** atp.Status=draft

**Type**

d

c

**Type**

*Range*

d

c

Module

AUTOSAR CP R24-11

<span id="page-89-6"></span>represents a unique stream index to address a configured stream in context of the IEEE1722Tp

module.

0x00 Indicates that a configured stream is

stream is enabled

stream is disabled

0x01 Indicates that a configured stream is

activated. Thus, communication via this

de-activated. Thus, communication via this

<span id="page-90-0"></span>**8.3.4 IEEE1722Tp\_CommonStreamHeaderType**

*Name* IEEE1722Tp\_CommonStreamHeaderType (draft)

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint64

*Type* uint32

*Type* uint64

avtp\_timestamp\_provided *Type* uint8

**Tags:** atp.Status=draft

*Available via* IEEE1722Tp.h

c

**StreamHeaderType**

d

*Elements*

*Status:* DRAFT

*Kind* Structure

mr

tv

tu

mac\_address

unique\_id

avtp\_timestamp

<span id="page-90-1"></span>**[CP\_SWS\_IEEE1722Tp\_91004] Definition of datatype IEEE1722Tp\_Common**

<span id="page-90-2"></span>header field.

header field.

header field.

stream id.

stream id.

provided). *Description* Represents the runtime values for IEEE1722 defined common stream header fields. Used for specific IEEE1722 streams (e.g. 61883\_iidc, AAF, RVF, TSCF)

91 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-90-3"></span>IEEE1722 stream.

*Comment* Represents the IEEE1722 defined mr (media clock restart) 1 bit

*Comment* Represents the IEEE1722 defined tv (avtp\_timestamp valid) 1 bit

*Comment* Represents the IEEE1722 defined tu (timestamp uncertain) 1 bit

*Comment* Represents the MAC address part (48 bit) of the IEEE1722 specified

*Comment* Represents the unique id part (16 bit) of the IEEE1722 specified

*Comment* Represents the IEEE1722 specified presentation time (32 bit) for an

*Comment* Indicate if the avtp\_timestamp was produced (0x00 not provided; 0x01

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

Module

<span id="page-91-0"></span>**[CP\_SWS\_IEEE1722Tp\_00108] Value range definition for**

<span id="page-91-1"></span>**[CP\_SWS\_IEEE1722Tp\_00109] Value range definition for**

<span id="page-91-2"></span>**[CP\_SWS\_IEEE1722Tp\_00110] Value range definition for**

<span id="page-91-3"></span>**[CP\_SWS\_IEEE1722Tp\_00111] Value range definition for**

dThe value range for IEEE1722Tp\_CommonStreamHeaderType.mac\_address shall

92 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

**IEEE1722Tp\_CommonStreamHeaderType.mac\_address**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_CommonStreamHeaderType.tu shall be:

dThe value range for IEEE1722Tp\_CommonStreamHeaderType.tv shall be:

dThe value range for IEEE1722Tp\_CommonStreamHeaderType.mr shall be:

**IEEE1722Tp\_CommonStreamHeaderType.mr**

**IEEE1722Tp\_CommonStreamHeaderType.tv**

**IEEE1722Tp\_CommonStreamHeaderType.tu**

*Status:* DRAFT

• 0x00 ... 0x01 : valid

c

c

c

be:

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

Module

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF : valid

<span id="page-92-0"></span>**[CP\_SWS\_IEEE1722Tp\_00112] Value range definition for**

dThe value range for IEEE1722Tp\_CommonStreamHeaderType.unique\_id shall be:

<span id="page-92-1"></span>**[CP\_SWS\_IEEE1722Tp\_00113] Value range definition for**

dThe value range for IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp shall

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 00 00 FF FF FF FF : valid

<span id="page-92-2"></span>**[CP\_SWS\_IEEE1722Tp\_00114] Value range definition for [IEEE1722Tp\\_Common-](#page-90-2)**

dThe value range for [IEEE1722Tp\\_CommonStreamHeaderType](#page-90-2).[avtp\\_times-](#page-90-3)

93 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0x00 00 00 01 00 00 00 00 ... 0xFF FF FF FF FF FF FF FF :

• 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FE :

• 0xFF FF FF FF FF FF FF FF : value not provided

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

**IEEE1722Tp\_CommonStreamHeaderType.unique\_id**

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

**IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp**

**[StreamHeaderType](#page-90-2).[avtp\\_timestamp\\_provided](#page-90-3)**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

not used

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

[tamp\\_provided](#page-90-3) shall be:

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

not used

c

c

be:

c

Module

c

d

c

c

*Elements*

**Iec68133IidcType**

*Status:* DRAFT

*Kind* Structure

*Available via* IEEE1722Tp.h

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-93-0"></span>**8.3.5 IEEE1722Tp\_TxIec68133IidcType**

*Name* IEEE1722Tp\_TxIec68133IidcType (draft)

*Type* uint8

**Tags:** atp.Status=draft

sy

**IEEE1722Tp\_TxIec68133IidcType.sy**

<span id="page-93-2"></span>**[CP\_SWS\_IEEE1722Tp\_91005] Definition of datatype IEEE1722Tp\_Tx**

*Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883\_iidc stream header fields.

<span id="page-93-1"></span>**[CP\_SWS\_IEEE1722Tp\_00115] Value range definition for**

94 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined sy 4 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133IidcType.sy shall be:

Module

<span id="page-94-0"></span>**8.3.6 IEEE1722Tp\_RxIec68133IidcType**

*Name* IEEE1722Tp\_RxIec68133IidcType (draft)

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

**Tags:** atp.Status=draft

tag

channel

tcode

sy

**IEEE1722Tp\_RxIec68133IidcType.tag**

*Available via* IEEE1722Tp.h

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

**Iec68133IidcType**

d

c

c

*Elements*

*Status:* DRAFT

*Kind* Structure

<span id="page-94-2"></span>**[CP\_SWS\_IEEE1722Tp\_91006] Definition of datatype IEEE1722Tp\_Rx**

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined tag 2 bit header

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined channel 6 bit

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined tcode (type code) 4

*Comment* Represents the IEEE1722 IEC 61883\_iidc defined sy 4 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

field.

header field.

bit header field.

*Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883\_iidc stream header fields.

<span id="page-94-1"></span>**[CP\_SWS\_IEEE1722Tp\_00116] Value range definition for**

95 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133IidcType.tag shall be:

Module

<span id="page-95-0"></span>**[CP\_SWS\_IEEE1722Tp\_00117] Value range definition for**

<span id="page-95-1"></span>**[CP\_SWS\_IEEE1722Tp\_00118] Value range definition for**

<span id="page-95-2"></span>**[CP\_SWS\_IEEE1722Tp\_00119] Value range definition for**

96 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1) dThe value range for IEEE1722Tp\_RxIec68133IidcType.tcode shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133IidcType.sy shall be:

dThe value range for IEEE1722Tp\_RxIec68133IidcType.channel shall be:

**IEEE1722Tp\_RxIec68133IidcType.channel**

*Status:* DRAFT

• 0x00 ... 0x3F : valid

c

c

c

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133IidcType.sy**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133IidcType.tcode**

Module

<span id="page-96-3"></span>**[CP\_SWS\_IEEE1722Tp\_91007] Definition of datatype IEEE1722Tp\_Tx**

<span id="page-96-4"></span>header field.

bit header field.

<span id="page-96-1"></span>**[CP\_SWS\_IEEE1722Tp\_00120] Value range definition for**

<span id="page-96-2"></span>**[CP\_SWS\_IEEE1722Tp\_00121] Value range definition for**

97 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133Type.qpc shall be:

dThe value range for IEEE1722Tp\_TxIec68133Type.dbc shall be:

*Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883 stream header fields.

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 QPC (quadlet padding count) 3

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Type* uint16

*Type* uint8

*Type* uint8

**Tags:** atp.Status=draft

<span id="page-96-0"></span>**8.3.7 IEEE1722Tp\_TxIec68133Type**

*Name* IEEE1722Tp\_TxIec68133Type (draft)

dbc

qpc

sy

*Available via* IEEE1722Tp.h

**IEEE1722Tp\_TxIec68133Type.dbc**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_TxIec68133Type.qpc**

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x01 00 ... 0xFF FE : not used

*Status:* DRAFT

*Status:* DRAFT

*Kind* Structure

**Iec68133Type**

d

c

c

*Elements*

Module

<span id="page-97-1"></span>**[CP\_SWS\_IEEE1722Tp\_00122] Value range definition for**

<span id="page-97-2"></span>**[CP\_SWS\_IEEE1722Tp\_91008] Definition of datatype IEEE1722Tp\_Rx**

*Comment* Represents the IEEE1722 IEC 61883 defined tag 2 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 defined channel 6 bit header

*Comment* Represents the IEEE1722 IEC 61883 defined tcode (type code) 4 bit

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-97-3"></span>field.

header field.

5

98 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133Type.sy shall be:

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_TxIec68133Type.sy** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-97-0"></span>**8.3.8 IEEE1722Tp\_RxIec68133Type**

*Name* IEEE1722Tp\_RxIec68133Type (draft)

tag

channel

tcode

sy

*Status:* DRAFT

*Kind* Structure

c

c

d

*Elements*

**Iec68133Type**

Module

4

header field.

bit header field.

header field.

header field.

header field.

header field.

bit header field. *Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883 stream header fields.

<span id="page-98-0"></span>**[CP\_SWS\_IEEE1722Tp\_00123] Value range definition for**

99 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133Type.tag shall be:

count) 3 bit header field.

header) 1 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 qi\_1 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined SID (source identifier) 6

*Comment* Represents the IEEE1722 IEC 61883 DBS (data block size) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 FN (fraction number) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined QPC (quadlet padding

*Comment* Represents the IEEE1722 IEC 61883 defined SPH (source packet

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 qi\_2 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined FMT (stream format) 6

qi\_1

sid

dbs

fn

qpc

sph

dpc

qi\_2

fmt

*Available via* IEEE1722Tp.h

**IEEE1722Tp\_RxIec68133Type.tag** *Status:* DRAFT

• 0x00 ... 0x03 : valid

c

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

**Tags:** atp.Status=draft

Module

<span id="page-99-0"></span>**[CP\_SWS\_IEEE1722Tp\_00124] Value range definition for**

<span id="page-99-1"></span>**[CP\_SWS\_IEEE1722Tp\_00125] Value range definition for**

<span id="page-99-2"></span>**[CP\_SWS\_IEEE1722Tp\_00126] Value range definition for**

100 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1) dThe value range for IEEE1722Tp\_RxIec68133Type.channel shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133Type.sy shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.tcode shall be:

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.tcode**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.sy** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.channel**

c

c

c

c

Module

<span id="page-100-0"></span>**[CP\_SWS\_IEEE1722Tp\_00127] Value range definition for**

<span id="page-100-1"></span>**[CP\_SWS\_IEEE1722Tp\_00128] Value range definition for**

<span id="page-100-2"></span>**[CP\_SWS\_IEEE1722Tp\_00129] Value range definition for**

<span id="page-100-3"></span>**[CP\_SWS\_IEEE1722Tp\_00130] Value range definition for**

101 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133Type.fn shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.dbs shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.sid shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.qi\_1 shall be:

**IEEE1722Tp\_RxIec68133Type.qi\_1**

*Status:* DRAFT

• 0x00 ... 0x03 : valid

c

c

c

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.sid** *Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.dbs**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_RxIec68133Type.fn** *Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x01 00 ... 0xFF FE : not used

*Status:* DRAFT

Module

<span id="page-101-0"></span>**[CP\_SWS\_IEEE1722Tp\_00131] Value range definition for**

<span id="page-101-1"></span>**[CP\_SWS\_IEEE1722Tp\_00132] Value range definition for**

<span id="page-101-2"></span>**[CP\_SWS\_IEEE1722Tp\_00133] Value range definition for**

102 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133Type.dbc shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.sph shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.qpc shall be:

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.qpc**

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.sph**

*Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.dbc**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

*Status:* DRAFT

c

c

c

c

Module

<span id="page-102-1"></span>**[CP\_SWS\_IEEE1722Tp\_00134] Value range definition for**

<span id="page-102-2"></span>**[CP\_SWS\_IEEE1722Tp\_00135] Value range definition for**

<span id="page-102-3"></span>**[CP\_SWS\_IEEE1722Tp\_91009] Definition of datatype IEEE1722Tp\_Tx**

<span id="page-102-4"></span>header field.

5

103 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133Type.fmt shall be:

dThe value range for IEEE1722Tp\_RxIec68133Type.qi\_2 shall be:

**IEEE1722Tp\_RxIec68133Type.qi\_2**

*Status:* DRAFT

• 0x00 ... 0x03 : valid

c

c

d

*Elements*

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxIec68133Type.fmt** *Status:* DRAFT

• 0x00 ... 0x3F : valid

**Iec68133CipNoSphType**

*Kind* Structure

*Status:* DRAFT

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-102-0"></span>**8.3.9 IEEE1722Tp\_TxIec68133CipNoSphType**

*Name* IEEE1722Tp\_TxIec68133CipNoSphType (draft)

*Type* uint16

*Type* uint8

dbc

qpc

Module

4

bit header field.

bit header field. *Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-103-0"></span>**[CP\_SWS\_IEEE1722Tp\_00136] Value range definition for**

<span id="page-103-1"></span>**[CP\_SWS\_IEEE1722Tp\_00137] Value range definition for**

104 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133CipNoSphType.qpc shall be:

dThe value range for IEEE1722Tp\_TxIec68133CipNoSphType.dbc shall be:

sy

fdf

*Available via* IEEE1722Tp.h

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

**IEEE1722Tp\_TxIec68133CipNoSphType.qpc**

c

c

c

SPH is set to 0. **Tags:** atp.Status=draft

**IEEE1722Tp\_TxIec68133CipNoSphType.dbc**

*Type* uint8

*Type* uint16

*Comment* Represents the IEEE1722 IEC 61883 QPC (quadlet padding count) 3

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 FDF (format dependent field) 8

Module

<span id="page-104-1"></span>**[CP\_SWS\_IEEE1722Tp\_00138] Value range definition for**

<span id="page-104-2"></span>**[CP\_SWS\_IEEE1722Tp\_00139] Value range definition for**

<span id="page-104-3"></span>**[CP\_SWS\_IEEE1722Tp\_91010] Definition of datatype IEEE1722Tp\_Rx**

<span id="page-104-4"></span>5

105 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 defined tag 2 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133CipNoSphType.fdf shall be:

dThe value range for IEEE1722Tp\_TxIec68133CipNoSphType.sy shall be:

**IEEE1722Tp\_TxIec68133CipNoSphType.sy**

**IEEE1722Tp\_TxIec68133CipNoSphType.fdf**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

c

c

d

*Elements*

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**Iec68133CipNoSphType**

*Kind* Structure

*Status:* DRAFT

• 0x01 00 ... 0xFF FE : not used

<span id="page-104-0"></span>**8.3.10 IEEE1722Tp\_RxIec68133CipNoSphType**

*Name* IEEE1722Tp\_RxIec68133CipNoSphType (draft)

*Type* uint8

*Type* uint8

tag

channel

Module

4

header field.

header field.

bit header field.

header field.

header field.

header field.

header field.

bit header field.

field) 8 bit header field.

5

106 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

count) 3 bit header field.

header) 1 bit header field.

field.

tcode

sy

qi\_1

sid

dbs

fn

qpc

sph

dbc

qi\_2

fmt

fdf

syt

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint16

*Comment* Represents the IEEE1722 IEC 61883 defined channel 6 bit header

*Comment* Represents the IEEE1722 IEC 61883 defined tcode (type code) 4 bit

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 qi\_1 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined SID (source identifier) 6

*Comment* Represents the IEEE1722 IEC 61883 DBS (data block size) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 FN (fraction number) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined QPC (quadlet padding

*Comment* Represents the IEEE1722 IEC 61883 defined SPH (source packet

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 qi\_2 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined FMT (stream format) 6

*Comment* Represents the IEEE1722 IEC 61883 defined FDF (format dependent

Module

4

*Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-106-0"></span>**[CP\_SWS\_IEEE1722Tp\_00140] Value range definition for**

<span id="page-106-1"></span>**[CP\_SWS\_IEEE1722Tp\_00141] Value range definition for**

<span id="page-106-2"></span>**[CP\_SWS\_IEEE1722Tp\_00142] Value range definition for**

107 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.channel shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.tcode shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.tag shall be:

timing) 16 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 defined SYT (synchronization

*Type* uint32

SPH is set to 0. **Tags:** atp.Status=draft

**IEEE1722Tp\_RxIec68133CipNoSphType.tag**

**IEEE1722Tp\_RxIec68133CipNoSphType.channel**

**IEEE1722Tp\_RxIec68133CipNoSphType.tcode**

*Available via* IEEE1722Tp.h

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

Module

<span id="page-107-0"></span>**[CP\_SWS\_IEEE1722Tp\_00143] Value range definition for**

<span id="page-107-1"></span>**[CP\_SWS\_IEEE1722Tp\_00144] Value range definition for**

<span id="page-107-2"></span>**[CP\_SWS\_IEEE1722Tp\_00145] Value range definition for**

108 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.sid shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.qi\_1 shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.sy shall be:

**IEEE1722Tp\_RxIec68133CipNoSphType.sy**

**IEEE1722Tp\_RxIec68133CipNoSphType.qi\_1**

**IEEE1722Tp\_RxIec68133CipNoSphType.sid**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

c

Module

<span id="page-108-0"></span>**[CP\_SWS\_IEEE1722Tp\_00146] Value range definition for**

<span id="page-108-1"></span>**[CP\_SWS\_IEEE1722Tp\_00147] Value range definition for**

<span id="page-108-2"></span>**[CP\_SWS\_IEEE1722Tp\_00148] Value range definition for**

<span id="page-108-3"></span>**[CP\_SWS\_IEEE1722Tp\_00149] Value range definition for**

109 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.sph shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.qpc shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.fn shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.dbs shall be:

**IEEE1722Tp\_RxIec68133CipNoSphType.dbs**

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x01 : valid

c

c

c

• 0x01 00 ... 0xFF FE : not used

**IEEE1722Tp\_RxIec68133CipNoSphType.fn**

**IEEE1722Tp\_RxIec68133CipNoSphType.qpc**

**IEEE1722Tp\_RxIec68133CipNoSphType.sph**

Module

<span id="page-109-0"></span>**[CP\_SWS\_IEEE1722Tp\_00150] Value range definition for**

<span id="page-109-1"></span>**[CP\_SWS\_IEEE1722Tp\_00151] Value range definition for**

<span id="page-109-2"></span>**[CP\_SWS\_IEEE1722Tp\_00152] Value range definition for**

110 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.fmt shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.qi\_2 shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.dbc shall be:

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

**IEEE1722Tp\_RxIec68133CipNoSphType.qi\_2**

**IEEE1722Tp\_RxIec68133CipNoSphType.fmt**

**IEEE1722Tp\_RxIec68133CipNoSphType.dbc**

c

c

c

c

Module

<span id="page-110-1"></span>**[CP\_SWS\_IEEE1722Tp\_00153] Value range definition for**

<span id="page-110-2"></span>**[CP\_SWS\_IEEE1722Tp\_00154] Value range definition for**

<span id="page-110-3"></span>**[CP\_SWS\_IEEE1722Tp\_91011] Definition of datatype IEEE1722Tp\_Tx**

<span id="page-110-4"></span>header field.

5

111 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.syt shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipNoSphType.fdf shall be:

**IEEE1722Tp\_RxIec68133CipNoSphType.fdf**

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

**Iec68133CipWithSphType** *Status:* DRAFT

*Kind* Structure

c

c

d

*Elements*

• 0x01 00 ... 0xFF FE : not used

**IEEE1722Tp\_RxIec68133CipNoSphType.syt**

• 0xFF FF FF FF : value not provided

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

<span id="page-110-0"></span>**8.3.11 IEEE1722Tp\_TxIec68133CipWithSphType**

*Name* IEEE1722Tp\_TxIec68133CipWithSphType (draft)

*Type* uint16

*Type* uint8

dbc

qpc

• 0x00 00 01 00 ... 0xFF FF FF FE : not used

Module

4

bit header field.

bit header field. *Description* Represents the Tx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-111-0"></span>**[CP\_SWS\_IEEE1722Tp\_00155] Value range definition for**

<span id="page-111-1"></span>**[CP\_SWS\_IEEE1722Tp\_00156] Value range definition for**

112 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133CipWithSphType.qpc shall be:

dThe value range for IEEE1722Tp\_TxIec68133CipWithSphType.dbc shall be:

sy

fdf

*Available via* IEEE1722Tp.h

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

c

c

c

SPH is set to 1. **Tags:** atp.Status=draft

**IEEE1722Tp\_TxIec68133CipWithSphType.dbc**

**IEEE1722Tp\_TxIec68133CipWithSphType.qpc**

*Type* uint8

*Type* uint32

*Comment* Represents the IEEE1722 IEC 61883 QPC (quadlet padding count) 3

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 FDF (format dependent field) 24

Module

<span id="page-112-1"></span>**[CP\_SWS\_IEEE1722Tp\_00157] Value range definition for**

<span id="page-112-2"></span>**[CP\_SWS\_IEEE1722Tp\_00158] Value range definition for**

<span id="page-112-3"></span>**[CP\_SWS\_IEEE1722Tp\_91012] Definition of datatype IEEE1722Tp\_Rx**

<span id="page-112-4"></span>5

113 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 IEC 61883 defined tag 2 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxIec68133CipWithSphType.fdf shall be:

dThe value range for IEEE1722Tp\_TxIec68133CipWithSphType.sy shall be:

**IEEE1722Tp\_TxIec68133CipWithSphType.sy**

**IEEE1722Tp\_TxIec68133CipWithSphType.fdf**

• 0xFF FF FF FF : value not provided

• 0x00 00 00 00 ... 0x00 FF FF FF : valid

<span id="page-112-0"></span>**8.3.12 IEEE1722Tp\_RxIec68133CipWithSphType**

*Name* IEEE1722Tp\_RxIec68133CipWithSphType (draft)

*Type* uint8

*Type* uint8

tag

channel

• 0x01 00 00 00 ... 0xFF FF FF FE : not used

*Status:* DRAFT

• 0x00 ... 0x0F : valid

c

c

d

*Elements*

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

**Iec68133CipWithSphType** *Status:* DRAFT

*Kind* Structure

Module

4

header field.

header field.

bit header field.

header field.

header field.

header field.

header field.

bit header field.

bit header field. 5

114 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

count) 3 bit header field.

header) 1 bit header field.

field.

tcode

sy

qi\_1

sid

dbs

fn

qpc

sph

dbc

qi\_2

fmt

fdf

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint32

*Comment* Represents the IEEE1722 IEC 61883 defined channel 6 bit header

*Comment* Represents the IEEE1722 IEC 61883 defined tcode (type code) 4 bit

*Comment* Represents the IEEE1722 IEC 61883 defined sy 4 bit header field.

*Comment* Represents the IEEE1722 IEC 61883 qi\_1 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined SID (source identifier) 6

*Comment* Represents the IEEE1722 IEC 61883 DBS (data block size) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 FN (fraction number) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined QPC (quadlet padding

*Comment* Represents the IEEE1722 IEC 61883 defined SPH (source packet

*Comment* Represents the IEEE1722 IEC 61883 DBC (data block count) 8 bit

*Comment* Represents the IEEE1722 IEC 61883 qi\_2 (quadlet indicator) 2 bit

*Comment* Represents the IEEE1722 IEC 61883 defined FMT (stream format) 6

*Comment* Represents the IEEE1722 IEC 61883 FDF (format dependent field) 24

Module

4 *Description* Represents the Rx runtime values for IEEE1722 defined IEC 61883 stream header fields where

<span id="page-114-0"></span>**[CP\_SWS\_IEEE1722Tp\_00159] Value range definition for**

<span id="page-114-1"></span>**[CP\_SWS\_IEEE1722Tp\_00160] Value range definition for**

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.channel shall be:

<span id="page-114-2"></span>**[CP\_SWS\_IEEE1722Tp\_00161] Value range definition for**

115 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.tcode shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.tag shall be:

SPH is set to 1. **Tags:** atp.Status=draft

**IEEE1722Tp\_RxIec68133CipWithSphType.tag**

**IEEE1722Tp\_RxIec68133CipWithSphType.channel**

**IEEE1722Tp\_RxIec68133CipWithSphType.tcode**

*Available via* IEEE1722Tp.h

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

c

Module

<span id="page-115-0"></span>**[CP\_SWS\_IEEE1722Tp\_00162] Value range definition for**

<span id="page-115-1"></span>**[CP\_SWS\_IEEE1722Tp\_00163] Value range definition for**

<span id="page-115-2"></span>**[CP\_SWS\_IEEE1722Tp\_00164] Value range definition for**

<span id="page-115-3"></span>**[CP\_SWS\_IEEE1722Tp\_00165] Value range definition for**

116 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.dbs shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.sid shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.qi\_1 shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.sy shall be:

**IEEE1722Tp\_RxIec68133CipWithSphType.sy**

**IEEE1722Tp\_RxIec68133CipWithSphType.qi\_1**

**IEEE1722Tp\_RxIec68133CipWithSphType.sid**

**IEEE1722Tp\_RxIec68133CipWithSphType.dbs**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

c

c

c

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

Module

• 0x01 00 ... 0xFF FE : not used

**IEEE1722Tp\_RxIec68133CipWithSphType.fn**

**IEEE1722Tp\_RxIec68133CipWithSphType.qpc**

**IEEE1722Tp\_RxIec68133CipWithSphType.sph**

<span id="page-116-0"></span>**[CP\_SWS\_IEEE1722Tp\_00166] Value range definition for**

<span id="page-116-1"></span>**[CP\_SWS\_IEEE1722Tp\_00167] Value range definition for**

<span id="page-116-2"></span>**[CP\_SWS\_IEEE1722Tp\_00168] Value range definition for**

117 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.sph shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.qpc shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.fn shall be:

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

c

Module

<span id="page-117-0"></span>**[CP\_SWS\_IEEE1722Tp\_00169] Value range definition for**

<span id="page-117-1"></span>**[CP\_SWS\_IEEE1722Tp\_00170] Value range definition for**

<span id="page-117-2"></span>**[CP\_SWS\_IEEE1722Tp\_00171] Value range definition for**

<span id="page-117-3"></span>**[CP\_SWS\_IEEE1722Tp\_00172] Value range definition for**

118 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.fdf shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.fmt shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.qi\_2 shall be:

dThe value range for IEEE1722Tp\_RxIec68133CipWithSphType.dbc shall be:

**IEEE1722Tp\_RxIec68133CipWithSphType.dbc**

**IEEE1722Tp\_RxIec68133CipWithSphType.qi\_2**

**IEEE1722Tp\_RxIec68133CipWithSphType.fmt**

**IEEE1722Tp\_RxIec68133CipWithSphType.fdf**

• 0x00 00 00 00 ... 0x00 FF FF FF : valid

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x03 : valid

• 0x04 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 ... 0x3F : valid

• 0x40 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

c

c

c

• 0x01 00 ... 0xFF FE : not used

Module

• 0x01 00 00 00 ... 0xFF FF FF FE : not used

<span id="page-118-2"></span>**[CP\_SWS\_IEEE1722Tp\_91013] Definition of datatype IEEE1722Tp\_TxAafPcm**

*Comment* Represents the IEEE1722 AAF evt 4 bit header field.

*Description* Represents the Tx runtime values for IEEE1722 defined AAF stream header fields with PCM

<span id="page-118-1"></span>**[CP\_SWS\_IEEE1722Tp\_00173] Value range definition for**

119 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxAafPcmType.evt shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Type* uint8

• 0xFF FF FF FF : value not provided

<span id="page-118-0"></span>**8.3.13 IEEE1722Tp\_TxAafPcmType**

*Name* IEEE1722Tp\_TxAafPcmType (draft)

encapsulation. **Tags:** atp.Status=draft

<span id="page-118-3"></span>evt

*Status:* DRAFT

*Kind* Structure

*Available via* IEEE1722Tp.h

**IEEE1722Tp\_TxAafPcmType.evt** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

c

**Type**

*Elements*

d

c

c

Module

<span id="page-119-2"></span>**[CP\_SWS\_IEEE1722Tp\_91014] Definition of datatype IEEE1722Tp\_RxAafPcm**

<span id="page-119-3"></span>header field.

header field.

header field.

*Description* Represents the Rx runtime values for IEEE1722 defined AAF stream header fields with PCM

<span id="page-119-1"></span>**[CP\_SWS\_IEEE1722Tp\_00174] Value range definition for**

120 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxAafPcmType.format shall be:

*Comment* Represents the IEEE1722 AAF defined format 8 bit header field.

*Comment* Represents the IEEE1722 AAF defined sp (sparse timestamp) 1 bit

*Comment* Represents the IEEE1722 AAF defined nfr (nominal sample rate) 4 bit

*Comment* Represents the IEEE1722 AAF defined channels\_per\_frame 10 bit

*Comment* Represents the IEEE1722 AAF defined bit\_depth 8 bit header field.

*Comment* Represents the IEEE1722 AAF defined evt 4 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

channels\_per\_frame

bit\_depth

encapsulation. **Tags:** atp.Status=draft

*Available via* IEEE1722Tp.h

*Status:* DRAFT

**IEEE1722Tp\_RxAafPcmType.format**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

• 0x01 00 ... 0xFF FE : not used

<span id="page-119-0"></span>**8.3.14 IEEE1722Tp\_RxAafPcmType**

*Name* IEEE1722Tp\_RxAafPcmType (draft)

format

sp

evt

nsr

*Status:* DRAFT

*Kind* Structure

**Type**

*Elements*

d

c

Module

<span id="page-120-0"></span>**[CP\_SWS\_IEEE1722Tp\_00175] Value range definition for**

<span id="page-120-1"></span>**[CP\_SWS\_IEEE1722Tp\_00176] Value range definition for**

<span id="page-120-2"></span>**[CP\_SWS\_IEEE1722Tp\_00177] Value range definition for**

121 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxAafPcmType.nsr shall be:

dThe value range for IEEE1722Tp\_RxAafPcmType.evt shall be:

dThe value range for IEEE1722Tp\_RxAafPcmType.sp shall be:

c

c

c

c

**IEEE1722Tp\_RxAafPcmType.sp** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxAafPcmType.evt** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxAafPcmType.nsr** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

Module

<span id="page-121-1"></span>**[CP\_SWS\_IEEE1722Tp\_00178] Value range definition for**

dThe value range for IEEE1722Tp\_RxAafPcmType.channels\_per\_frame shall be:

<span id="page-121-2"></span>**[CP\_SWS\_IEEE1722Tp\_00179] Value range definition for**

<span id="page-121-3"></span>**[CP\_SWS\_IEEE1722Tp\_91015] Definition of datatype IEEE1722Tp\_TxAaf**

*Comment* Represents the IEEE1722 AAF evt 4 bit header field.

*Description* Represents the Tx runtime values for IEEE1722 defined AAF stream header fields with AES3

<span id="page-121-4"></span>5

122 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Type* uint8

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1) dThe value range for IEEE1722Tp\_RxAafPcmType.bit\_depth shall be:

**IEEE1722Tp\_RxAafPcmType.channels\_per\_frame**

*Status:* DRAFT

• 0x00 00 ... 0x03 FF : valid

• 0xFF FF : value not provided

c

c

d

**Aes3Type**

*Elements*

• 0x04 00 ... 0xFF FE : not used

**IEEE1722Tp\_RxAafPcmType.bit\_depth**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

<span id="page-121-0"></span>**8.3.15 IEEE1722Tp\_TxAafAes3Type**

*Name* IEEE1722Tp\_TxAafAes3Type (draft)

encapsulation. **Tags:** atp.Status=draft

evt

*Status:* DRAFT

*Kind* Structure

• 0x01 00 ... 0xFF FE : not used

*Status:* DRAFT

Module

4

<span id="page-122-1"></span>**[CP\_SWS\_IEEE1722Tp\_00180] Value range definition for**

<span id="page-122-2"></span>**[CP\_SWS\_IEEE1722Tp\_91016] Definition of datatype IEEE1722Tp\_RxAaf**

<span id="page-122-3"></span>header field.

header field.

5

123 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 AAF defined format 8 bit header field.

*Comment* Represents the IEEE1722 AAF defined sp (sparse timestamp) 1 bit

*Comment* Represents the IEEE1722 AAF defined nfr (nominal frame rate) 4 bit

*Comment* Represents the IEEE1722 AAF defined evt 4 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

streams\_per\_frame

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxAafAes3Type.evt shall be:

*Available via* IEEE1722Tp.h

**IEEE1722Tp\_TxAafAes3Type.evt** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

<span id="page-122-0"></span>**8.3.16 IEEE1722Tp\_RxAafAes3Type**

*Name* IEEE1722Tp\_RxAafAes3Type (draft)

format

sp

evt

nfr

*Status:* DRAFT

*Kind* Structure

c

c

d

**Aes3Type**

*Elements*

Module

4

header field.

header field.

header field.

<span id="page-123-0"></span>**[CP\_SWS\_IEEE1722Tp\_00181] Value range definition for**

<span id="page-123-1"></span>**[CP\_SWS\_IEEE1722Tp\_00182] Value range definition for**

124 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxAafAes3Type.sp shall be:

dThe value range for IEEE1722Tp\_RxAafAes3Type.format shall be:

field. *Description* Represents the Rx runtime values for IEEE1722 defined AAF stream header fields with AES3

*Comment* Represents the IEEE1722 AAF defined streams\_per\_frame 10 bit

*Comment* Represents the IEEE1722 AAF defined aes3\_data\_type\_h 8 bit

*Comment* Represents the IEEE1722 AAF defined DBS (data block size) 3 bit

*Comment* Represents the IEEE1722 AAF defined aes3\_data\_type\_l 8 bit header

*Type* uint16

*Type* uint16

*Type* uint8

*Type* uint16

aes3\_data\_type\_h

aes3\_dt\_ref

aes3\_data\_type\_l

encapsulation. **Tags:** atp.Status=draft

*Available via* IEEE1722Tp.h

*Status:* DRAFT

**IEEE1722Tp\_RxAafAes3Type.format**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_RxAafAes3Type.sp** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

c

c

c

Module

<span id="page-124-0"></span>**[CP\_SWS\_IEEE1722Tp\_00183] Value range definition for**

<span id="page-124-1"></span>**[CP\_SWS\_IEEE1722Tp\_00184] Value range definition for**

<span id="page-124-2"></span>**[CP\_SWS\_IEEE1722Tp\_00185] Value range definition for**

<span id="page-124-3"></span>**[CP\_SWS\_IEEE1722Tp\_00186] Value range definition for**

125 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

dThe value range for IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_h shall be:

dThe value range for IEEE1722Tp\_RxAafAes3Type.streams\_per\_frame shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxAafAes3Type.nfr shall be:

**IEEE1722Tp\_RxAafAes3Type.streams\_per\_frame**

**IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_h**

dThe value range for IEEE1722Tp\_RxAafAes3Type.evt shall be:

**IEEE1722Tp\_RxAafAes3Type.evt** *Status:* DRAFT

• 0x00 ... 0x0F : valid

c

c

c

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxAafAes3Type.nfr** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 00 ... 0x03 FF : valid

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0x04 00 ... 0xFF FE : not used

Module

• 0x01 00 ... 0xFF FE : not used

**IEEE1722Tp\_RxAafAes3Type.aes3\_dt\_ref**

**IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_l**

<span id="page-125-1"></span>**[CP\_SWS\_IEEE1722Tp\_00187] Value range definition for**

<span id="page-125-2"></span>**[CP\_SWS\_IEEE1722Tp\_00188] Value range definition for**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_l shall be:

<span id="page-125-3"></span>**[CP\_SWS\_IEEE1722Tp\_91017] Definition of datatype IEEE1722Tp\_TxRvfType**

<span id="page-125-4"></span>5

126 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxAafAes3Type.aes3\_dt\_ref shall be:

• 0xFF FF : value not provided

*Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

<span id="page-125-0"></span>**8.3.17 IEEE1722Tp\_TxRvfType**

*Status:* DRAFT

*Kind* Structure *Elements* ap

*Name* IEEE1722Tp\_TxRvfType (draft)

• 0x01 00 ... 0xFF FE : not used

c

c

c

d

Module

4

field.

field.

field.

field. *Description* Represents the Tx runtime values for IEEE1722 defined RVF stream header fields.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxRvfType.ap shall be:

<span id="page-126-0"></span>**[CP\_SWS\_IEEE1722Tp\_00189] Value range definition for**

127 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 RVF defined ap (active pixels) 1 bit header

*Comment* Represents the IEEE1722 RVF defined f (field) 1 bit header field.

*Comment* Represents the IEEE1722 RVF defined ef (end frame) 1 bit header

*Comment* Represents the IEEE1722 RVF defined pd (pull-down) 1 bit header

*Comment* Represents the IEEE1722 RVF defined num\_lines 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined i\_seq\_num 8 bit header field.

*Comment* Represents the IEEE1722 RVF defined line\_number 16 bit header

*Comment* Represents the IEEE1722 RVF defined evt 4 bit header field.

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint32

**Tags:** atp.Status=draft

f

ef

evt

pd

num\_lines

i\_seq\_num

line\_number

*Available via* IEEE1722Tp.h

**IEEE1722Tp\_TxRvfType.ap** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c

c

Module

<span id="page-127-0"></span>**[CP\_SWS\_IEEE1722Tp\_00190] Value range definition for**

<span id="page-127-1"></span>**[CP\_SWS\_IEEE1722Tp\_00191] Value range definition for**

<span id="page-127-2"></span>**[CP\_SWS\_IEEE1722Tp\_00192] Value range definition for**

<span id="page-127-3"></span>**[CP\_SWS\_IEEE1722Tp\_00193] Value range definition for**

128 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxRvfType.pd shall be:

dThe value range for IEEE1722Tp\_TxRvfType.evt shall be:

dThe value range for IEEE1722Tp\_TxRvfType.ef shall be:

dThe value range for IEEE1722Tp\_TxRvfType.f shall be:

**IEEE1722Tp\_TxRvfType.f** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_TxRvfType.ef** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_TxRvfType.evt** *Status:* DRAFT

• 0x00 ... 0x0F : valid

**IEEE1722Tp\_TxRvfType.pd** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

Module

<span id="page-128-0"></span>**[CP\_SWS\_IEEE1722Tp\_00194] Value range definition for**

<span id="page-128-1"></span>**[CP\_SWS\_IEEE1722Tp\_00195] Value range definition for**

<span id="page-128-2"></span>**[CP\_SWS\_IEEE1722Tp\_00196] Value range definition for**

129 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxRvfType.line\_number shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

dThe value range for IEEE1722Tp\_TxRvfType.i\_seq\_num shall be:

dThe value range for IEEE1722Tp\_TxRvfType.num\_lines shall be:

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_TxRvfType.num\_lines**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_TxRvfType.i\_seq\_num**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_TxRvfType.line\_number**

*Status:* DRAFT

• 0x01 00 ... 0xFF FE : not used

*Status:* DRAFT

c

c

c

c

Module

<span id="page-129-1"></span>**[CP\_SWS\_IEEE1722Tp\_91018] Definition of datatype IEEE1722Tp\_RxRvfType**

<span id="page-129-2"></span>field.

field.

field.

field.

5

130 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 RVF defined active\_pixels 16 bit header

*Comment* Represents the IEEE1722 RVF defined total\_lines 16 bit header field.

*Comment* Represents the IEEE1722 RVF defined ap (active pixels) 1 bit header

*Comment* Represents the IEEE1722 RVF defined f (field) 1 bit header field.

*Comment* Represents the IEEE1722 RVF defined ef (end frame) 1 bit header

*Comment* Represents the IEEE1722 RVF defined pd (pull-down) 1 bit header

*Comment* Represents the IEEE1722 RVF defined i (interlaced) 1 bit header field.

*Comment* Represents the IEEE1722 RVF defined pixel\_depth 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined pixel\_format 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined evt 4 bit header field.

0xFF FF FF FF Value not set

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

<span id="page-129-0"></span>**8.3.18 IEEE1722Tp\_RxRvfType**

*Status:* DRAFT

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

frame\_rate

*Type* uint32

*Type* uint32

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

d

*Elements*

Module

4

*Comment* Represents the IEEE1722 RVF defined frame\_rate 8 bit header field.

*Comment* Represents the IEEE1722 RVF defined colorspace 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined num\_lines 4 bit header field.

*Comment* Represents the IEEE1722 RVF defined i\_seq\_num 8 bit header field.

*Comment* Represents the IEEE1722 RVF defined line\_number 16 bit header

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint32

**Tags:** atp.Status=draft

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

**IEEE1722Tp\_RxRvfType.total\_lines**

*Status:* DRAFT

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

field. *Description* Represents the Rx runtime values for IEEE1722 defined RVF stream header fields.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxRvfType.active\_pixels shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxRvfType.total\_lines shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

<span id="page-130-0"></span>**[CP\_SWS\_IEEE1722Tp\_00197] Value range definition for**

<span id="page-130-1"></span>**[CP\_SWS\_IEEE1722Tp\_00198] Value range definition for**

131 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

colorspace

num\_lines

i\_seq\_num

line\_number

*Available via* IEEE1722Tp.h

*Status:* DRAFT

**IEEE1722Tp\_RxRvfType.active\_pixels**

c

c

c

Module

<span id="page-131-0"></span>**[CP\_SWS\_IEEE1722Tp\_00199] Value range definition for**

<span id="page-131-1"></span>**[CP\_SWS\_IEEE1722Tp\_00200] Value range definition for**

<span id="page-131-2"></span>**[CP\_SWS\_IEEE1722Tp\_00201] Value range definition for**

<span id="page-131-3"></span>**[CP\_SWS\_IEEE1722Tp\_00202] Value range definition for**

132 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxRvfType.evt shall be:

dThe value range for IEEE1722Tp\_RxRvfType.ef shall be:

dThe value range for IEEE1722Tp\_RxRvfType.f shall be:

dThe value range for IEEE1722Tp\_RxRvfType.ap shall be:

**IEEE1722Tp\_RxRvfType.ap** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_RxRvfType.f** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_RxRvfType.ef** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_RxRvfType.evt** *Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

Module

<span id="page-132-0"></span>**[CP\_SWS\_IEEE1722Tp\_00203] Value range definition for**

<span id="page-132-1"></span>**[CP\_SWS\_IEEE1722Tp\_00204] Value range definition for**

<span id="page-132-2"></span>**[CP\_SWS\_IEEE1722Tp\_00205] Value range definition for**

133 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxRvfType.pixel\_depth shall be:

dThe value range for IEEE1722Tp\_RxRvfType.i shall be:

dThe value range for IEEE1722Tp\_RxRvfType.pd shall be:

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxRvfType.pd** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_RxRvfType.i** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxRvfType.pixel\_depth**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c

c

c

c

Module

<span id="page-133-0"></span>**[CP\_SWS\_IEEE1722Tp\_00206] Value range definition for**

<span id="page-133-1"></span>**[CP\_SWS\_IEEE1722Tp\_00207] Value range definition for**

<span id="page-133-2"></span>**[CP\_SWS\_IEEE1722Tp\_00208] Value range definition for**

<span id="page-133-3"></span>**[CP\_SWS\_IEEE1722Tp\_00209] Value range definition for**

134 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxRvfType.num\_lines shall be:

dThe value range for IEEE1722Tp\_RxRvfType.colorspace shall be:

dThe value range for IEEE1722Tp\_RxRvfType.frame\_rate shall be:

dThe value range for IEEE1722Tp\_RxRvfType.pixel\_format shall be:

**IEEE1722Tp\_RxRvfType.pixel\_format**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

c

c

c

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxRvfType.frame\_rate**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_RxRvfType.colorspace**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxRvfType.num\_lines**

*Status:* DRAFT

• 0x00 ... 0x0F : valid

• 0x10 00 ... 0xFF FE : not used

*Status:* DRAFT

Module

<span id="page-134-1"></span>**[CP\_SWS\_IEEE1722Tp\_00210] Value range definition for**

<span id="page-134-2"></span>**[CP\_SWS\_IEEE1722Tp\_00211] Value range definition for**

<span id="page-134-3"></span>**[CP\_SWS\_IEEE1722Tp\_91019] Definition of datatype IEEE1722Tp\_TxCrfType**

<span id="page-134-4"></span>5

135 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00004](#page-19-3)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxRvfType.line\_number shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

dThe value range for IEEE1722Tp\_RxRvfType.i\_seq\_num shall be:

• 0x10 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxRvfType.i\_seq\_num**

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_RxRvfType.line\_number**

*Status:* DRAFT

<span id="page-134-0"></span>**8.3.19 IEEE1722Tp\_TxCrfType**

*Status:* DRAFT

*Kind* Structure *Elements* mr

*Name* IEEE1722Tp\_TxCrfType (draft)

• 0x10 00 ... 0xFF FE : not used

*Status:* DRAFT

c

c

c

d

Module

4

field.

field.

stream id.

stream id.

<span id="page-135-0"></span>**[CP\_SWS\_IEEE1722Tp\_00212] Value range definition for**

<span id="page-135-1"></span>**[CP\_SWS\_IEEE1722Tp\_00213] Value range definition for**

136 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Description* Represents the Tx runtime values for IEEE1722 defined CRF stream header fields.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxCrfType.tu shall be:

dThe value range for IEEE1722Tp\_TxCrfType.mr shall be:

*Comment* Represents the IEEE1722 CRF mr (media clock restart) 1 bit header

*Comment* Represents the IEEE1722 CRF tu (timestamp uncertain) 1 bit header

*Comment* Represents the MAC address part (48 bit) of the IEEE1722 specified

*Comment* Represents the unique id part (16 bit) of the IEEE1722 specified

*Comment* Represents the IEEE1722 CRF fs (frame sync) 1 bit header field.

*Type* uint8

*Type* uint8

*Type* uint64

*Type* uint32

*Type* uint8

**Tags:** atp.Status=draft

tu

mac\_address

unique\_id

fs

*Available via* IEEE1722Tp.h

**IEEE1722Tp\_TxCrfType.mr** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_TxCrfType.tu** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

c

c

Module

<span id="page-136-0"></span>**[CP\_SWS\_IEEE1722Tp\_00214] Value range definition for**

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF : valid

<span id="page-136-1"></span>**[CP\_SWS\_IEEE1722Tp\_00215] Value range definition for**

<span id="page-136-2"></span>**[CP\_SWS\_IEEE1722Tp\_00216] Value range definition for**

137 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FE :

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxCrfType.mac\_address shall be:

• 0xFF FF FF FF FF FF FF FF : value not provided

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_TxCrfType.unique\_id shall be:

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

dThe value range for IEEE1722Tp\_TxCrfType.fs shall be:

c

c

c

c

**IEEE1722Tp\_TxCrfType.mac\_address**

**IEEE1722Tp\_TxCrfType.unique\_id**

*Status:* DRAFT

**IEEE1722Tp\_TxCrfType.fs** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

not used

Module

<span id="page-137-0"></span>**8.3.20 IEEE1722Tp\_RxCrfType**

*Name* IEEE1722Tp\_RxCrfType

mr

tu

mac\_address

unique\_id

fs

type

pull

*Available via* IEEE1722Tp.h

c

base\_frequency

timestamp\_interval

*Kind* Structure

d

*Elements*

<span id="page-137-1"></span>**[CP\_SWS\_IEEE1722Tp\_91033] Definition of datatype IEEE1722Tp\_RxCrfType**

<span id="page-137-2"></span>field.

field.

stream id.

stream id.

field.

*Description* Represents the Rx runtime values for IEEE1722 defined CRF stream header fields.

header field.

138 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Comment* Represents the IEEE1722 CRF mr (media clock restart) 1 bit header

*Comment* Represents the IEEE1722 CRF tu (timestamp uncertain) 1 bit header

*Comment* Represents the MAC address part (48 bit) of the IEEE1722 specified

*Comment* Represents the unique id part (16 bit) of the IEEE1722 specified

*Comment* Represents the IEEE1722 CRF fs (frame sync) 1 bit header field.

*Comment* Represents the IEEE1722 CRF defined base\_frequency 29 bit header

*Comment* Represents the IEEE1722 CRF defined timestamp\_interval 16 bit

*Comment* Represents the IEEE1722 CRF type 8 bit header field.

*Comment* Represents the IEEE1722 CRF pull 3 bit header field.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00004](#page-19-3)

*Type* uint8

*Type* uint8

*Type* uint64

*Type* uint32

*Type* uint8

*Type* uint16

*Type* uint8

*Type* uint32

*Type* uint32

Module

<span id="page-138-0"></span>**[CP\_SWS\_IEEE1722Tp\_00217] Value range definition for**

<span id="page-138-1"></span>**[CP\_SWS\_IEEE1722Tp\_00218] Value range definition for**

<span id="page-138-2"></span>**[CP\_SWS\_IEEE1722Tp\_00219] Value range definition for**

• 0x00 00 00 00 00 00 00 00 ... 0x00 00 FF FF FF FF FF FF : valid

<span id="page-138-3"></span>**[CP\_SWS\_IEEE1722Tp\_00220] Value range definition for**

139 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• 0x00 01 00 00 00 00 00 00 ... 0xFF FF FF FF FF FF FF FE :

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxCrfType.mac\_address shall be:

• 0xFF FF FF FF FF FF FF FF : value not provided

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxCrfType.unique\_id shall be:

dThe value range for IEEE1722Tp\_RxCrfType.tu shall be:

dThe value range for IEEE1722Tp\_RxCrfType.mr shall be:

**IEEE1722Tp\_RxCrfType.mr** *Status:* DRAFT

• 0x00 ... 0x01 : valid

**IEEE1722Tp\_RxCrfType.tu** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

*Status:* DRAFT

not used

**IEEE1722Tp\_RxCrfType.mac\_address**

**IEEE1722Tp\_RxCrfType.unique\_id**

*Status:* DRAFT

c

c

c

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

Module

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0xFF FF FF FF : value not provided

**IEEE1722Tp\_RxCrfType.fs** *Status:* DRAFT

• 0x00 ... 0x01 : valid

• 0x02 ... 0xFE : not used

• 0xFF : value not provided

**IEEE1722Tp\_RxCrfType.type** *Status:* DRAFT

• 0x00 00 ... 0x00 FF : valid

• 0xFF FF : value not provided

**IEEE1722Tp\_RxCrfType.pull** *Status:* DRAFT

• 0x00 ... 0x07 : valid

• 0x08 ... 0xFE : not used

• 0xFF : value not provided

• 0x01 00 ... 0xFF FE : not used

c

c

c

c

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

dThe value range for IEEE1722Tp\_RxCrfType.fs shall be:

<span id="page-139-0"></span>**[CP\_SWS\_IEEE1722Tp\_00221] Value range definition for**

<span id="page-139-1"></span>**[CP\_SWS\_IEEE1722Tp\_00222] Value range definition for**

<span id="page-139-2"></span>**[CP\_SWS\_IEEE1722Tp\_00223] Value range definition for**

140 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxCrfType.pull shall be:

dThe value range for IEEE1722Tp\_RxCrfType.type shall be:

Module

<span id="page-140-3"></span>**[CP\_SWS\_IEEE1722Tp\_00224] Value range definition for**

<span id="page-140-4"></span>**[CP\_SWS\_IEEE1722Tp\_00225] Value range definition for**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxCrfType.base\_frequency shall be:

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00015,](#page-21-0) [FO\\_RS\\_IEEE1722\\_00002](#page-16-1)

dThe value range for IEEE1722Tp\_RxCrfType.timestamp\_interval shall be:

<span id="page-140-5"></span>**[CP\_SWS\_IEEE1722Tp\_91022] Definition of API function IEEE1722Tp\_Init**

[const IEEE1722Tp\\_ConfigType\\*](#page-88-5) ConfigPtr

<span id="page-140-6"></span>5

141 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-23-6) [SRS\\_BSW\\_00358,](#page-23-7) [SRS\\_BSW\\_00414,](#page-24-2) [SRS\\_BSW\\_-](#page-23-8)

**IEEE1722Tp\_RxCrfType.base\_frequency**

• 0x00 00 00 00 ... 0x1F FF FF FF : valid

• 0xFF FF FF FF : value not provided

**IEEE1722Tp\_RxCrfType.timestamp\_interval**

• 0xFF FF FF FF : value not provided

[00310](#page-23-8)

• 0x00 00 00 00 ... 0x00 00 FF FF : valid

• 0x00 01 00 00 ... 0xFF FF FF FE : not used

• 0x20 00 00 00 ... 0xFF FF FF FE : not used

*Status:* DRAFT

*Status:* DRAFT

<span id="page-140-0"></span>**8.4 Function definitions**

<span id="page-140-1"></span>**8.4.1 Generic Functions**

<span id="page-140-2"></span>**8.4.1.1 IEEE1722Tp\_Init**

*Status:* DRAFT

*Service Name* IEEE1722Tp\_Init (draft) *Syntax* void IEEE1722Tp\_Init (

)

c

c

d

Module

4

*Description* This function initializes the IEEE1722Tp module. In configurations, in which IEEE1722Tp is

<span id="page-141-1"></span>**[CP\_SWS\_IEEE1722Tp\_91023] Definition of API function IEEE1722Tp\_DeInit**

partitions), IEEE1722Tp may provide one init function per partition.

assigned to more than one partition (i.e. IEEE1722Tp\_Main Functions are mapped to

*Parameters (in)* ConfigPtr Pointer to post build configuration

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-23-6) [SRS\\_BSW\\_00310](#page-23-8)

*Description* This function resets the IEEE1722Tp module to the uninitialized state.

142 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-141-2"></span>**Tags:** atp.Status=draft

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IEEE1722Tp.h

<span id="page-141-0"></span>**8.4.1.2 IEEE1722Tp\_DeInit**

*Status:* DRAFT

*Service ID [hex]* 0x2

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* IEEE1722Tp.h

*Service Name* IEEE1722Tp\_DeInit (draft) *Syntax* void IEEE1722Tp\_DeInit ( void )

c

d

c

Module

<span id="page-142-4"></span>**[CP\_SWS\_IEEE1722Tp\_91024] Definition of API function IEEE1722Tp\_GetVer-**

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-24-3) [SRS\\_BSW\\_00411,](#page-24-4) [SRS\\_BSW\\_00310](#page-23-8)

<span id="page-142-5"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

<span id="page-142-3"></span>**[CP\_SWS\_IEEE1722Tp\_91027] Definition of API function IEEE1722Tp\_Activate**

[IEEE1722Tp\\_StreamIndexType](#page-89-6) StreamIndex

*Reentrancy* Reentrant for different stream index values. Non reentrant for the same stream index value.

<span id="page-142-6"></span>5

143 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-142-0"></span>**8.4.1.3 IEEE1722Tp\_GetVersionInfo**

*Service Name* IEEE1722Tp\_GetVersionInfo (draft) *Syntax* void IEEE1722Tp\_GetVersionInfo (

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

)

*Status:* DRAFT

*Service ID [hex]* 0x3

*Return value* None

<span id="page-142-1"></span>**8.4.2 Control Functions**

*Status:* DRAFT

*Service ID [hex]* 0x6

*Sync/Async* Synchronous

<span id="page-142-2"></span>**8.4.2.1 IEEE1722Tp\_ActivateStream**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

*Service Name* IEEE1722Tp\_ActivateStream (draft)

<span id="page-142-7"></span>)

*Syntax* Std\_ReturnType IEEE1722Tp\_ActivateStream (

*Parameters (in)* StreamIndex Identifier of the stream to be activated

*Available via* IEEE1722Tp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

**sionInfo**

d

c

**Stream**

d

Module

E\_NOT\_OK:Request to activate a stream has been rejected.

E\_NOT\_OK: Request to de-activate a stream has been rejected.

4

<span id="page-143-1"></span>**[CP\_SWS\_IEEE1722Tp\_91028] Definition of API function IEEE1722Tp\_Deactivate**

<span id="page-143-2"></span>[IEEE1722Tp\\_StreamIndexType](#page-89-6) StreamIndex

*Reentrancy* Reentrant for different stream index values. Non reentrant for the same stream index value.

*Return value* Std\_ReturnType E\_OK: Request to de-activate a stream has been accepted.

144 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Return value* Std\_ReturnType E\_OK: Request to activate a stream has been accepted.

*Description* Request to activate a stream of the given stream index. **Tags:** atp.Status=draft

*Parameters (inout)* None *Parameters (out)* None

c

**Stream**

d

c

*Available via* IEEE1722Tp.h

*Status:* DRAFT

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

<span id="page-143-0"></span>**8.4.2.2 IEEE1722Tp\_DeactivateStream**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00005](#page-19-0)

*Service Name* IEEE1722Tp\_DeactivateStream (draft)

<span id="page-143-3"></span>)

*Syntax* Std\_ReturnType IEEE1722Tp\_DeactivateStream (

*Parameters (in)* StreamIndex Identifier of the stream to be activated

*Description* Request to de-activate a stream of the given stream index. **Tags:** atp.Status=draft

Module

<span id="page-144-3"></span>**[CP\_SWS\_IEEE1722Tp\_91025] Definition of API function IEEE1722Tp\_Transmit**

<span id="page-144-7"></span><span id="page-144-6"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK:Transmit request has been rejected.

<span id="page-144-0"></span>**8.4.3 Communication Functions**

<span id="page-144-1"></span>**8.4.3.1 IEEE1722Tp\_Transmit**

*Status:* DRAFT

*Service ID [hex]* 0x4

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

*Status:* DRAFT

*Service ID [hex]* 0x5

*Sync/Async* Synchronous

d

c

**RxBuffer**

d

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00001](#page-16-2)

*Syntax* Std\_ReturnType IEEE1722Tp\_Transmit (

<span id="page-144-5"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-144-4"></span>**[CP\_SWS\_IEEE1722Tp\_91026] Definition of API function IEEE1722Tp\_Release**

<span id="page-144-8"></span>5

145 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Service Name* IEEE1722Tp\_Transmit (draft)

)

*Description* Requests transmission of a PDU.

<span id="page-144-2"></span>**8.4.3.2 IEEE1722Tp\_ReleaseRxBuffer**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00001](#page-16-2)

*Service Name* IEEE1722Tp\_ReleaseRxBuffer (draft) *Syntax* void IEEE1722Tp\_ReleaseRxBuffer (

)

PduIdType RxPduId

**Tags:** atp.Status=draft

Module

4

<span id="page-145-2"></span>**[CP\_SWS\_IEEE1722Tp\_91029] Definition of callback function IEEE1722Tp\_Tx**

<span id="page-145-4"></span>result E\_OK: The PDU was transmitted.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

146 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

E\_NOT\_OK:Transmission of the PDU failed.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

<span id="page-145-5"></span>**Tags:** atp.Status=draft

This is a list of functions provided for other modules.

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00001](#page-16-2)

*Service Name* IEEE1722Tp\_TxConfirmation (draft) *Syntax* void IEEE1722Tp\_TxConfirmation (

)

<span id="page-145-3"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

> failure to transmit a PDU. **Tags:** atp.Status=draft

*Description* Indication from the upper layer to release the lower layer reception buffer.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**Confirmation**

d

c

*Available via* IEEE1722Tp.h

<span id="page-145-0"></span>**8.5 Callback notifications**

<span id="page-145-1"></span>**8.5.1 IEEE1722Tp\_TxConfirmation**

*Status:* DRAFT

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

Module

<span id="page-146-2"></span>**[CP\_SWS\_IEEE1722Tp\_91030] Definition of callback function IEEE1722Tp\_Rx**

<span id="page-146-5"></span><span id="page-146-4"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

<span id="page-146-0"></span>**8.5.2 IEEE1722Tp\_RxIndication**

*Status:* DRAFT

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* IEEE1722Tp.h

<span id="page-146-1"></span>**8.6 Scheduled functions**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00001](#page-16-2)

*Service Name* IEEE1722Tp\_RxIndication (draft) *Syntax* void IEEE1722Tp\_RxIndication (

)

<span id="page-146-3"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* RxPduId ID of the PDU which is used for reception.

**Tags:** atp.Status=draft

const PduInfoType\* PduInfoPtr

*Description* The lower layer communication interface module indicates the reception of a PDU.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

147 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Indication**

d

c

Module

<span id="page-147-3"></span>**[CP\_SWS\_IEEE1722Tp\_91031] Definition of scheduled function IEEE1722Tp\_**

<span id="page-147-4"></span>**[CP\_SWS\_IEEE1722Tp\_91032] Definition of scheduled function IEEE1722Tp\_**

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006](#page-19-1)

*Upstream requirements:* [FO\\_RS\\_IEEE1722\\_00002,](#page-16-1) [FO\\_RS\\_IEEE1722\\_00006](#page-19-1)

*Description* The function issues transmission requests in polling mode **Tags:** atp.Status=draft

<span id="page-147-0"></span>**8.6.1 IEEE1722Tp\_MainFunctionTx**

<span id="page-147-5"></span>*Service Name* IEEE1722Tp\_MainFunctionTx (draft) *Syntax* void IEEE1722Tp\_MainFunctionTx ( void )

*Status:* DRAFT

*Service ID [hex]* 0xa

**MainFunctionRx**

*Available via* SchM\_IEEE1722Tp.h

<span id="page-147-1"></span>**8.6.2 IEEE1722Tp\_MainFunctionRx**

<span id="page-147-6"></span>*Service Name* IEEE1722Tp\_MainFunctionRx (draft) *Syntax* void IEEE1722Tp\_MainFunctionRx ( void )

*Description* The function issues reception indications in polling mode **Tags:** atp.Status=draft

In this chapter all interfaces required from other modules are listed.

148 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*Status:* DRAFT

*Service ID [hex]* 0xb

*Available via* SchM\_IEEE1722Tp.h

<span id="page-147-2"></span>**8.7 Expected interfaces**

**MainFunctionTx**

d

c

d

c

Module

been configured then this callout shall be called.

confirms the transmission of a PDU, or the failure to

Timebase status) and user data details Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on return of the

the current time of the PHC in an atomic operation.

**Tags:** atp.Status=draft

Synchronized (or Pure Local) Time Base.

LSduR\_<module>.h Indication from the upper layer to release the lower layer reception buffer.

communication interface module.

LSduR\_<module>.h Indication of a received PDU from a lower layer

LSduR\_<module>.h The lower layer communication interface module

transmit a PDU.

function call).

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-148-3"></span>**[CP\_SWS\_IEEE1722Tp\_91035] Definition of mandatory interfaces required by**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_GetCurrentTime StbM.h Returns a time tuple (Local time, Global time and

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-148-2"></span>**[CP\_SWS\_IEEE1722Tp\_91034] Definition of optional interfaces requested by**

EthIf\_GetCurrentTimeTuple (draft) EthIf.h Reads the current time of the timestamp clock and

149 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

*API Function Header File Description*

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

LSduR\_IEEE1722TpTransmit (draft) LSduR\_<module>.h Requests transmission of a PDU.

*API Function Header File Description*

<span id="page-148-0"></span>**8.7.1 Mandatory interfaces**

ality of the module.

(draft)

(draft)

(draft)

c

c

**module IEEE1722Tp** d

LSduR\_IEEE1722TpReleaseRxBuffer

LSduR\_IEEE1722TpRxIndication

LSduR\_IEEE1722TpTxConfirmation

<span id="page-148-1"></span>**8.7.2 Optional interfaces**

**module IEEE1722Tp** d

of the module.

Module

<span id="page-149-0"></span>**8.8 Service Interfaces**

The IEEE1722Tp module does not define service interfaces.

150 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

«module» EthIf

LSduR\_EthIfTxConfirmation()

EthIf\_Transmit()

This chapter shows explanational sequence diagrams for IEEE1722 stream handling

«module» LSduR

LSduR\_IEEE1722TpTxConfirmation()

IEEE1722Tp\_TxConfirmation() LSduR\_IEEE1722TpTxConfirmation()

**Figure 9.1: IEEE1722 stream transmission**

151 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_TxConfirmation()

IEEE1722Tp\_Transmit()

IEEE1722Tp\_Transmit() LSduR\_IEEE1722TpTransmit()

<span id="page-150-0"></span>**9 Sequence diagrams**

<CDD>

<span id="page-150-1"></span>**9.1 IEEE1722 stream transmission**

«module» IEEE1722Tp

LSduR\_<CDD>Transmit()

LSduR\_<CDD>Transmit()

<CDD>\_TxConfirmation()

Module

«module» Eth

AUTOSAR CP R24-11

EthIf\_TxConfirmation()

EthImmediateTransmit()

EthIf\_RxIndication()

EthReleaseRxBuffer()

EthIf\_ReleaseRxBuffer()

**Figure 9.2: IEEE1722 stream reception**

152 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

LSduR\_EthIfRxIndication()

«module» EthIf

<span id="page-151-0"></span>**9.2 IEEE1722 stream reception**

«module» IEEE1722Tp

LSduR\_<CDD>ReleaseRxBuffer()

LSduR\_<CDD>ReleaseRxBuffer()

<CDD>\_RxIndication()

IEEE1722Tp\_RxIndication()

LSduR\_IEEE1722TpRxIndication()

IEEE1722Tp\_RxIndication() LSduR\_IEEE1722TpRxIndication()

LSduR\_IEEE1722TpReleaseBuffer()

IEEE1722Tp\_ReleaseRxBuffer()

IEEE1722Tp\_ReleaseRxBuffer()

opt Pdu.KeepLocalPduBuffer == True

<CDD> «module»

«module» LSduR

Module

Ingress queue handler

[Ethernet frames available]:

AUTOSAR CP R24-11

Eth

<span id="page-152-0"></span>**10 Configuration specification**

<MODULE\_ABBREVIATION>.

<span id="page-152-1"></span>**10.1 How to read this chapter**

<span id="page-152-2"></span>**10.2 Containers and configuration parameters**

IEEE1722Tp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Configuration of the IEEE1722Tp module.

of the parameters describe Chapter [7](#page-25-0) and Chapter [8.](#page-87-0)

ULE\_ABBREVIATION>.

SWS\_BSWGeneral.

<span id="page-152-3"></span>**10.2.1 IEEE1722Tp**

*Status:* DRAFT

**Module Name** IEEE1722Tp

**Post-Build Variant Support** true

d

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-152-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-152-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-232-0) specifies published information of the module <MOD-

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

+container

<span id="page-152-4"></span>**Figure 10.1: IEEE1722Tp**

**[ECUC\_IEEE1722Tp\_00001] Definition of EcucModuleDef IEEE1722Tp**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

153 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+container

IEEE1722TpGeneral: EcucParamConfContainerDef

IEEE1722TpConfig: EcucParamConfContainerDef

intend to leave Chapter [10.1](#page-152-1) in the specification to guarantee comprehension.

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

+reference

+parameter

+parameter

**Figure 10.2: IEEE1722TpGeneral**

**[ECUC\_IEEE1722Tp\_00002] Definition of EcucParamConfContainerDef**

154 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

min = 0 max = INF

**Included Containers**

<span id="page-153-0"></span>**10.2.2 IEEE1722TpGeneral**

IEEE1722Tp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpGeneral: EcucParamConfContainerDef

**IEEE1722TpGeneral**

*Status:* DRAFT

d

+container

c

**Container Name Multiplicity Scope / Dependency**

[IEEE1722TpConfig](#page-159-1) 1 This container contains the configuration parameters and sub

[IEEE1722TpGeneral](#page-154-1) 1 Specifies the general configuration parameters of the

IEEE1722TpDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+subContainer

+subContainer

IEEE1722TpVersionInfoApi: EcucBooleanParamDef defaultValue = false

IEEE1722TpMainFunctionTx: EcucParamConfContainerDef

IEEE1722TpMainFunctionRx: EcucParamConfContainerDef

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

IEEE1722Tp.

Module

**Container Name** IEEE1722TpGeneral **Parent Container** [IEEE1722Tp](#page-152-4)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**DevErrorDetect** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

d

c

**Description** Specifies the general configuration parameters of the IEEE1722Tp. **Tags:** atp.Status=draft

[IEEE1722TpDevErrorDetect](#page-154-0) 1 [\[ECUC\\_IEEE1722Tp\\_00003\]](#page-154-2) [IEEE1722TpVersionInfoApi](#page-155-0) 1 [\[ECUC\\_IEEE1722Tp\\_00004\]](#page-155-1)

<span id="page-154-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-154-2"></span>**[ECUC\_IEEE1722Tp\_00003] Definition of EcucBooleanParamDef IEEE1722Tp**

**Parameter Name Multiplicity ECUC ID**

[IEEE1722TpMainFunctionRx](#page-155-2) 1 Defines the IEEE1722TpMainFunctionRx.

[IEEE1722TpMainFunctionTx](#page-157-0) 1 Defines the IEEE1722TpMainFunctionTx.

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=draft

<span id="page-154-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

155 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IEEE1722TpDevErrorDetect **Parent Container** [IEEE1722TpGeneral](#page-154-1)

**Type** EcucBooleanParamDef

Module

<span id="page-155-1"></span>**[ECUC\_IEEE1722Tp\_00004] Definition of EcucBooleanParamDef IEEE1722Tp**

<span id="page-155-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_IEEE1722Tp\_00104] Definition of EcucParamConfContainerDef**

**VersionInfoApi** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**IEEE1722TpMainFunctionRx**

**Parameter Name** IEEE1722TpVersionInfoApi **Parent Container** [IEEE1722TpGeneral](#page-154-1)

**Type** EcucBooleanParamDef

**Container Name** IEEE1722TpMainFunctionRx

**Description** Defines the IEEE1722TpMainFunctionRx.

<span id="page-155-2"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IEEE1722TpMainFunctionRxPeriod](#page-156-0) 1 [\[ECUC\\_IEEE1722Tp\\_00102\]](#page-156-1) [IEEE1722TpMainFunctionRxPartitionRef](#page-156-2) 0..1 [\[ECUC\\_IEEE1722Tp\\_00106\]](#page-156-3)

156 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Parent Container** [IEEE1722TpGeneral](#page-154-1)

**Description** If true the IEEE1722Tp\_GetVersionInfo API is available. **Tags:** atp.Status=draft

d

c

d

c

Module

<span id="page-156-1"></span>**[ECUC\_IEEE1722Tp\_00102] Definition of EcucFloatParamDef IEEE1722TpMain**

**Description** Specifies the period of the Rx main function IEEE1722Tp\_MainFunctionRx in seconds.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-156-3"></span>**[ECUC\_IEEE1722Tp\_00106] Definition of EcucReferenceDef IEEE1722TpMain**

**Description** Reference to EcucPartition, where the IEEE1722Tp\_MainFunctionRx is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

157 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-156-0"></span>**Tags:** atp.Status=draft

**FunctionRxPeriod** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**FunctionRxPartitionRef**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

**Parameter Name** IEEE1722TpMainFunctionRxPeriod **Parent Container** [IEEE1722TpMainFunctionRx](#page-155-2)

**Parameter Name** IEEE1722TpMainFunctionRxPartitionRef

<span id="page-156-2"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpMainFunctionRx](#page-155-2)

**Type** Reference to EcucPartition

d

c

d

c

Module

**[ECUC\_IEEE1722Tp\_00103] Definition of EcucParamConfContainerDef**

**IEEE1722TpMainFunctionTx**

**Container Name** IEEE1722TpMainFunctionTx **Parent Container** [IEEE1722TpGeneral](#page-154-1)

**Description** Defines the IEEE1722TpMainFunctionTx.

**Parameter Name** IEEE1722TpMainFunctionTxPeriod **Parent Container** [IEEE1722TpMainFunctionTx](#page-157-0)

<span id="page-157-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IEEE1722TpMainFunctionTxPeriod](#page-157-1) 1 [\[ECUC\\_IEEE1722Tp\\_00097\]](#page-157-2) [IEEE1722TpMainFunctionTxPartitionRef](#page-158-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00105\]](#page-158-1)

<span id="page-157-2"></span>**[ECUC\_IEEE1722Tp\_00097] Definition of EcucFloatParamDef IEEE1722TpMain**

**Description** Specifies the period of the Tx main function IEEE1722Tp\_MainFunctionTx in seconds.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

158 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-157-1"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**FunctionTxPeriod** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

d

c

d

c

Module

<span id="page-158-1"></span>**[ECUC\_IEEE1722Tp\_00105] Definition of EcucReferenceDef IEEE1722TpMain**

**Description** Reference to EcucPartition, where the IEEE1722Tp\_MainFunctionTx is assigned to.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

159 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**FunctionTxPartitionRef**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** IEEE1722TpMainFunctionTxPartitionRef

<span id="page-158-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpMainFunctionTx](#page-157-0)

**Type** Reference to EcucPartition

*Status:* DRAFT

d

c

Module

<span id="page-159-0"></span>**10.2.3 IEEE1722TpConfig**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> IEEE1722TpLowerLayerTxPduPoolEntry: EcucParamConfContainerDef

> IEEE1722TpLowerLayerRxPduPoolEntry: EcucParamConfContainerDef

**Figure 10.3: IEEE1722TpConfig**

**[ECUC\_IEEE1722Tp\_00005] Definition of EcucParamConfContainerDef**

**Description** This container contains the configuration parameters and sub containers of the AUTOSAR IEEE1722Tp module.

160 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-159-1"></span>**Tags:** atp.Status=draft

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

IEEE1722Tp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpConfig: EcucParamConfContainerDef

+container

+subContainer

IEEE1722TpLowerLayerPduPool: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**IEEE1722TpConfig**

**Configuration Parameters**

**No Included Parameters**

**Container Name** IEEE1722TpConfig **Parent Container** [IEEE1722Tp](#page-152-4)

*Status:* DRAFT

d

Module

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IEEE1722TpLowerLayerTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+destination

IEEE1722TpLowerLayerTxPduId: EcucIntegerParamDef

IEEE1722TpLowerLayerRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpLowerLayerRxPduId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

+reference

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

Rx). Each Stream then may select over which Pdu pool their

**Included Containers**

*Status:* DRAFT

c

d

**Container Name Multiplicity Scope / Dependency**

<span id="page-160-0"></span>**10.2.3.1 IEEE1722Tp Lower Layer Pdu configuration**

**Container Name** IEEE1722TpLowerLayerPduPool

**Parent Container** [IEEE1722TpConfig](#page-159-1)

**IEEE1722TpLowerLayerPduPool**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[IEEE1722TpLowerLayerRxPdu](#page-163-0)

**Included Containers**

[PoolEntry](#page-163-0)

[IEEE1722TpStream](#page-166-0) 1..\* Definition of an IEEE1722Tp stream.

[IEEE1722TpLowerLayerPduPool](#page-160-1) 1..\* Each container defines one lower layer Pdu pool (either for Tx or

**[ECUC\_IEEE1722Tp\_00031] Definition of EcucParamConfContainerDef**

**Description** Each container defines one lower layer Pdu pool (either for Tx or Rx). Each Stream

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

<span id="page-160-1"></span>then may select over which Pdu pool their transport shall be done.

from the lower layer.

5

161 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Supported MetaData entry: • TIMETUPLE\_TYPE\_PTR **Tags:** atp.Status=draft

0..\* This container defines one entry in the IEEE1722TpLowerLayer

consumed by the IEEE1722Tp module.

PduPool for Rx direction to be used for the transport of Rx Pdus

This container is only required if at least one stream is

**Pre-compile time** X All Variants

transport shall be done. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Module

PduPool for Tx direction to be used for the transport of Tx Pdus

This container is only required if at least one stream is produced

0..\* This container defines one entry in the IEEE1722TpLowerLayer

4

**[ECUC\_IEEE1722Tp\_00025] Definition of EcucParamConfContainerDef**

**Description** This container defines one entry in the IEEE1722TpLowerLayerPduPool for Tx

**Link time** –

**Post-build time** –

[IEEE1722TpLowerLayerTxPduId](#page-162-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00027\]](#page-162-1) [IEEE1722TpLowerLayerTxPduRef](#page-162-2) 1 [\[ECUC\\_IEEE1722Tp\\_00026\]](#page-162-3)

162 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Supported MetaData entries:

• LISTELEM\_PTR • ETHERNET\_MAC\_64 **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

to the lower layer.

• LISTELEM\_PTR • ETHERNET\_MAC\_64 **Tags:** atp.Status=draft

<span id="page-161-0"></span>direction to be used for the transport of Tx Pdus to the lower layer.

**Pre-compile time** X All Variants

This container is only required if at least one stream is produced by the IEEE1722Tp

by the IEEE1722Tp module. Supported MetaData entries:

**Container Name Multiplicity Scope / Dependency**

**IEEE1722TpLowerLayerTxPduPoolEntry**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IEEE1722TpLowerLayerTxPduPoolEntry **Parent Container** [IEEE1722TpLowerLayerPduPool](#page-160-1)

module.

**Included Containers**

*Status:* DRAFT

[PoolEntry](#page-161-0)

c

d

[IEEE1722TpLowerLayerTxPdu](#page-161-0)

Module

<span id="page-162-1"></span>**[ECUC\_IEEE1722Tp\_00027] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the Handle Pdu Id used by the lower layer for Tx Pdu confirmation.

**Link time** –

**Post-build time** –

<span id="page-162-3"></span>**[ECUC\_IEEE1722Tp\_00026] Definition of EcucReferenceDef IEEE1722TpLower**

**Description** Reference to the EcuC Pdu used for the transport of Tx Pdu to the lower layer.

163 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-162-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-0"></span>**Tags:** atp.Status=draft

withAuto = true

**Parameter Name** IEEE1722TpLowerLayerTxPduRef **Parent Container** [IEEE1722TpLowerLayerTxPduPoolEntry](#page-161-0)

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**LowerLayerTxPduId**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**LayerTxPduRef** *Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** IEEE1722TpLowerLayerTxPduId **Parent Container** [IEEE1722TpLowerLayerTxPduPoolEntry](#page-161-0)

*Status:* DRAFT

d

c

d

c

Module

**[ECUC\_IEEE1722Tp\_00028] Definition of EcucParamConfContainerDef**

**Description** This container defines one entry in the IEEE1722TpLowerLayerPduPool for Rx

**Link time** –

**Post-build time** –

[IEEE1722TpLowerLayerRxPduId](#page-163-1) 1 [\[ECUC\\_IEEE1722Tp\\_00030\]](#page-163-2) [IEEE1722TpLowerLayerRxPduRef](#page-164-0) 1 [\[ECUC\\_IEEE1722Tp\\_00029\]](#page-164-1)

<span id="page-163-2"></span>**[ECUC\_IEEE1722Tp\_00030] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the Handle Pdu Id used by the lower layer for Rx Pdu indication.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

164 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-163-1"></span>**Tags:** atp.Status=draft

Supported MetaData entry: • TIMETUPLE\_TYPE\_PTR **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IEEE1722TpLowerLayerRxPduId **Parent Container** [IEEE1722TpLowerLayerRxPduPoolEntry](#page-163-0)

<span id="page-163-0"></span>direction to be used for the transport of Rx Pdus from the lower layer.

**Pre-compile time** X All Variants

This container is only required if at least one stream is consumed by the IEEE1722Tp

**IEEE1722TpLowerLayerRxPduPoolEntry**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**LowerLayerRxPduId**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

*Status:* DRAFT

c

d

**Container Name** IEEE1722TpLowerLayerRxPduPoolEntry **Parent Container** [IEEE1722TpLowerLayerPduPool](#page-160-1)

module.

*Status:* DRAFT

d

Module

4

<span id="page-164-1"></span>**[ECUC\_IEEE1722Tp\_00029] Definition of EcucReferenceDef IEEE1722TpLower**

**Description** Reference to the EcuC Pdu used for the transport of Rx Pdu from the lower layer.

165 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-164-0"></span>**Tags:** atp.Status=draft

withAuto = true

**Parameter Name** IEEE1722TpLowerLayerRxPduRef **Parent Container** [IEEE1722TpLowerLayerRxPduPoolEntry](#page-163-0)

**Scope / Dependency** scope: ECU

c

d

c

**LayerRxPduRef** *Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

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

+destination

+destination

lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 255

min = 0 max = 255

<span id="page-165-0"></span>**10.2.4 IEEE1722Tp stream configuration**

upperMultiplicity = \* IEEE1722TpStreamIdUniquePart:

+parameter

+parameter

+parameter

+subContainer

EcucIntegerParamDef

IEEE1722TpStreamIndex: EcucIntegerParamDef

IEEE1722TpStreamMaxTransitTime: EcucFloatParamDef

IEEE1722TpEthIfClkUnitRef: EcucReferenceDef requiresSymbolicNameValue = true

IEEE1722TpStbMSynchronizedTimeBaseRef: EcucReferenceDef requiresSymbolicNameValue = true

+subContainer

+reference

+subContainer

+parameter

+parameter

**Figure 10.4: IEEE1722TpStream**

166 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStreamIdMacAddress: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

+subContainer

min = 0 max = 65535

min = 0 max = 65535 withAuto = true symbolicNameValue = true

maxLength = 17 minLength = 17 lowerMultiplicity = 0 upperMultiplicity = 1 IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamTxQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

+reference

+parameter

IEEE1722TpStreamRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

IEEE1722TpStreamTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamRxQueue: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpConfig: EcucParamConfContainerDef

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1

+subContainer

IEEE1722TpStreamDirection: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

Module

**[ECUC\_IEEE1722Tp\_00006] Definition of EcucParamConfContainerDef**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**IEEE1722TpStream**

**Container Name** IEEE1722TpStream **Parent Container** [IEEE1722TpConfig](#page-159-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** Definition of an IEEE1722Tp stream.

<span id="page-166-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[IEEE1722TpStreamIdMacAddress](#page-167-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00008\]](#page-167-2) [IEEE1722TpStreamIdUniquePart](#page-167-1) 1 [\[ECUC\\_IEEE1722Tp\\_00007\]](#page-167-3) [IEEE1722TpStreamIndex](#page-168-1) 1 [\[ECUC\\_IEEE1722Tp\\_00091\]](#page-168-2) [IEEE1722TpStreamMaxTransitTime](#page-168-0) 1 [\[ECUC\\_IEEE1722Tp\\_00033\]](#page-168-3) [IEEE1722TpStreamVersion](#page-169-1) 1 [\[ECUC\\_IEEE1722Tp\\_00039\]](#page-169-2) [IEEE1722TpEthIfClkUnitRef](#page-169-0) 1 [\[ECUC\\_IEEE1722Tp\\_00101\]](#page-169-3) [IEEE1722TpStbMSynchronizedTimeBaseRef](#page-170-0) 1 [\[ECUC\\_IEEE1722Tp\\_00100\]](#page-170-1) [IEEE1722TpStreamLowerLayerPduPoolRef](#page-170-2) 1 [\[ECUC\\_IEEE1722Tp\\_00032\]](#page-170-3)

[IEEE1722TpStreamDirection](#page-171-1) 1 Choice of the IEEE1722 stream direction, either Tx or Rx is

167 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamSubtype](#page-180-1) 1 Choice of the IEEE1722 stream subtype.

configurable.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*Status:* DRAFT

d

Module

<span id="page-167-2"></span>**[ECUC\_IEEE1722Tp\_00008] Definition of EcucStringParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

168 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-167-3"></span>**[ECUC\_IEEE1722Tp\_00007] Definition of EcucIntegerParamDef IEEE1722Tp**

**StreamIdMacAddress**

**Parameter Name** IEEE1722TpStreamIdMacAddress

**Regular Expression** [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

**Parameter Name** IEEE1722TpStreamIdUniquePart

**Description** Definition of the unique ID part of the Stream Id.

<span id="page-167-1"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStream](#page-166-0)

**Type** EcucIntegerParamDef

**Description** Definition of the MAC address part of the Stream Id.

<span id="page-167-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStream](#page-166-0)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**StreamIdUniquePart**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

*Status:* DRAFT

*Status:* DRAFT

d

c

d

c

Module

<span id="page-168-2"></span>**[ECUC\_IEEE1722Tp\_00091] Definition of EcucIntegerParamDef IEEE1722Tp**

UniquePart and IEEE1722TpStreamIdMacAddress.

<span id="page-168-3"></span>**[ECUC\_IEEE1722Tp\_00033] Definition of EcucFloatParamDef IEEE1722Tp**

This value is NOT related to the stream id combined out of IEEE1722TpStreamId

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

169 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Description** Definition of the Handle Index to identify this stream for API access in the

<span id="page-168-1"></span>communication stack.

**Tags:** atp.Status=draft

withAuto = true

**Parameter Name** IEEE1722TpStreamMaxTransitTime

**Description** Definition of the max transit time for the stream.

<span id="page-168-0"></span>Value in seconds. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStream](#page-166-0)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**StreamIndex**

d

c

d

c

*Status:* DRAFT

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**StreamMaxTransitTime**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** IEEE1722TpStreamIndex **Parent Container** [IEEE1722TpStream](#page-166-0)

Module

<span id="page-169-2"></span>**[ECUC\_IEEE1722Tp\_00039] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-169-3"></span>**[ECUC\_IEEE1722Tp\_00101] Definition of EcucReferenceDef IEEE1722TpEthIfClk**

**Description** Reference to the EthIfClkUnit from which the current synchronized time could be

**Link time** –

**Post-build time** –

170 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

<span id="page-169-0"></span>retrieved (e.g. determine avtp timestamp for transmission).

**Pre-compile time** X All Variants

**StreamVersion** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpEthIfClkUnitRef

**Type** Symbolic name reference to EthIfClkUnit

**Parent Container** [IEEE1722TpStream](#page-166-0)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** IEEE1722TpStreamVersion **Parent Container** [IEEE1722TpStream](#page-166-0)

**Type** EcucIntegerParamDef

**Description** Definition of the stream version.

<span id="page-169-1"></span>**Tags:** atp.Status=draft

d

c

d

c

**UnitRef**

*Status:* DRAFT

Module

<span id="page-170-1"></span>**[ECUC\_IEEE1722Tp\_00100] Definition of EcucReferenceDef IEEE1722TpStb**

**Description** Reference to the StbMSynchronizedTimeBase from which the current synchronized

**Link time** –

**Post-build time** –

<span id="page-170-3"></span>**[ECUC\_IEEE1722Tp\_00032] Definition of EcucReferenceDef IEEE1722TpStream**

**Description** Reference to one Pdu collection for the transport towards/from the lower layer.

171 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-170-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-170-0"></span>time could be retrieved (e.g. determine avtp timestamp for transmission).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**MSynchronizedTimeBaseRef**

**Multiplicity** 1

**Value Configuration Class**

**LowerLayerPduPoolRef**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

*Status:* DRAFT

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [IEEE1722TpStream](#page-166-0)

**Parent Container** [IEEE1722TpStream](#page-166-0)

**Parameter Name** IEEE1722TpStbMSynchronizedTimeBaseRef

**Parameter Name** IEEE1722TpStreamLowerLayerPduPoolRef

**Type** Reference to [IEEE1722TpLowerLayerPduPool](#page-160-1)

**Tags:** atp.Status=draft

**Type** Symbolic name reference to StbMSynchronizedTimeBase

*Status:* DRAFT

d

c

d

c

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

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+parameter

<span id="page-171-0"></span>**10.2.4.1 IEEE1722Tp Upper Layer Pdu configuration**

IEEE1722TpUpperLayerTxPduPoolEntry: EcucParamConfContainerDef

> IEEE1722TpStreamTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IEEE1722TpStreamDirection: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+choice

IEEE1722TpUpperLayerRxPduPoolEntry: EcucParamConfContainerDef

IEEE1722TpStreamRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

IEEE1722TpStreamLowerLayerPduPoolRef: EcucReferenceDef

> IEEE1722TpLowerLayerTxPduPoolEntry: EcucParamConfContainerDef

+destination

+subContainer

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.5: IEEE1722TpStreamPdus**

**[ECUC\_IEEE1722Tp\_00107] Definition of EcucChoiceContainerDef IEEE1722Tp**

172 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Description** Choice of the IEEE1722 stream direction, either Tx or Rx is configurable.

<span id="page-171-1"></span>**Tags:** atp.Status=draft

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

+reference

**Choice Container Name** IEEE1722TpStreamDirection

**Parent Container** [IEEE1722TpStream](#page-166-0)

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**StreamDirection** *Status:* DRAFT

**No Included Parameters**

d

Module

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

**Container Choices**

**IEEE1722TpStreamTx**

**Container Name** IEEE1722TpStreamTx **Parent Container** [IEEE1722TpStreamDirection](#page-171-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[IEEE1722TpUpperLayerTxPdu](#page-173-0)

**Included Containers**

[PoolEntry](#page-173-0)

c

*Status:* DRAFT

c

d

**Container Name Multiplicity Scope / Dependency**

[IEEE1722TpStreamRx](#page-175-0) 0..1 This container defines exclusive parameters for Tx direction.

[IEEE1722TpStreamTx](#page-172-0) 0..1 This container defines exclusive parameters for Tx direction.

**[ECUC\_IEEE1722Tp\_00108] Definition of EcucParamConfContainerDef**

<span id="page-172-0"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

from the upper layer.

Supported MetaData entries:

0..\* This container defines one entry in the IEEE1722TpUpperLayer

IEEE1722Tp module and is not an ACF stream.

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_TX\_IEC68133\_PTR

• IEEE1722TP\_TX\_AAF\_PCM\_PTR • IEEE1722TP\_TX\_AAF\_AES3\_PTR • IEEE1722TP\_TX\_RVF\_PTR • IEEE1722TP\_TX\_CRF\_PTR

**Tags:** atp.Status=draft

173 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR

PduPool for Tx direction to be used for the transport of Tx Pdus

This container is only required if the stream is produced by the

**Link time** –

**Post-build time** –

[IEEE1722TpStreamTxQueue](#page-177-1) 0..1 Definition of an IEEE1722Tp stream Tx queue.

**Description** This container defines exclusive parameters for Tx direction. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Module

**[ECUC\_IEEE1722Tp\_00023] Definition of EcucParamConfContainerDef**

**Description** This container defines one entry in the IEEE1722TpUpperLayerPduPool for Tx

• IEEE1722TP\_TX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_TX\_IEC68133\_PTR

• IEEE1722TP\_TX\_AAF\_PCM\_PTR • IEEE1722TP\_TX\_AAF\_AES3\_PTR • IEEE1722TP\_TX\_RVF\_PTR • IEEE1722TP\_TX\_CRF\_PTR

**Link time** –

**Post-build time** –

[IEEE1722TpStreamTxPduId](#page-174-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00020\]](#page-174-1) [IEEE1722TpStreamTxPduRef](#page-174-2) 1 [\[ECUC\\_IEEE1722Tp\\_00019\]](#page-174-3)

174 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

and is not an ACF stream. Supported MetaData entries:

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-173-0"></span>direction to be used for the transport of Tx Pdus from the upper layer.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_TX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_TX\_IEC68133\_CIP\_WITH\_SPH\_PTR

**Pre-compile time** X All Variants

This container is only required if the stream is produced by the IEEE1722Tp module

**IEEE1722TpUpperLayerTxPduPoolEntry**

**Parent Container** [IEEE1722TpStreamTx](#page-172-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IEEE1722TpUpperLayerTxPduPoolEntry

*Status:* DRAFT

d

Module

<span id="page-174-1"></span>**[ECUC\_IEEE1722Tp\_00020] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the Handle Pdu Id used by the upper layer for Tx Pdu confirmation.

**Link time** –

**Post-build time** –

<span id="page-174-3"></span>**[ECUC\_IEEE1722Tp\_00019] Definition of EcucReferenceDef IEEE1722TpStream**

**Description** Reference to the EcuC Pdu used for the transport of Tx stream Pdu from the upper

175 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-174-0"></span>**Tags:** atp.Status=draft

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**StreamTxPduId** *Status:* DRAFT

**Parameter Name** IEEE1722TpStreamTxPduId

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** IEEE1722TpStreamTxPduRef

**Parent Container** [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0)

<span id="page-174-2"></span>layer.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpUpperLayerTxPduPoolEntry](#page-173-0)

d

c

d

c

**TxPduRef**

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

Module

**[ECUC\_IEEE1722Tp\_00109] Definition of EcucParamConfContainerDef**

<span id="page-175-0"></span>**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

Pdus to the upper layer.

**Tags:** atp.Status=draft

**[ECUC\_IEEE1722Tp\_00024] Definition of EcucParamConfContainerDef**

176 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Supported MetaData entries:

0..\* This container defines one entry in the IEEE1722TpUpperLayer

IEEE1722Tp module and is not an ACF stream.

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_RX\_IEC68133\_PTR

• IEEE1722TP\_RX\_AAF\_PCM\_PTR • IEEE1722TP\_RX\_AAF\_AES3\_PTR • IEEE1722TP\_RX\_RVF\_PTR • IEEE1722TP\_RX\_CRF\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR

RxPduPool for Rx direction to be used for the transport of Rx

This container is only required if the stream is consumed by the

**Link time** –

**Post-build time** –

[IEEE1722TpStreamRxQueue](#page-179-0) 0..1 Definition of an IEEE1722Tp stream Rx queue.

**Description** This container defines exclusive parameters for Tx direction. **Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

**IEEE1722TpStreamRx**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

[IEEE1722TpUpperLayerRxPdu](#page-176-0)

**Included Containers**

[PoolEntry](#page-176-0)

c

d

*Status:* DRAFT

**Container Name** IEEE1722TpStreamRx **Parent Container** [IEEE1722TpStreamDirection](#page-171-1)

**IEEE1722TpUpperLayerRxPduPoolEntry**

*Status:* DRAFT

d

Module

**Container Name** IEEE1722TpUpperLayerRxPduPoolEntry

**Description** This container defines one entry in the IEEE1722TpUpperLayerRxPduPool for Rx

• IEEE1722TP\_RX\_IEC68133\_IIDC\_PTR • IEEE1722TP\_RX\_IEC68133\_PTR

• IEEE1722TP\_RX\_AAF\_PCM\_PTR • IEEE1722TP\_RX\_AAF\_AES3\_PTR • IEEE1722TP\_RX\_RVF\_PTR • IEEE1722TP\_RX\_CRF\_PTR

**Link time** –

**Post-build time** –

[IEEE1722TpStreamRxPduId](#page-176-1) 1 [\[ECUC\\_IEEE1722Tp\\_00022\]](#page-176-2) [IEEE1722TpStreamRxPduRef](#page-177-2) 1 [\[ECUC\\_IEEE1722Tp\\_00021\]](#page-177-3)

<span id="page-176-2"></span>**[ECUC\_IEEE1722Tp\_00022] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the Handle Pdu Id used by the upper layer for Rx Pdu indication.

5

177 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-176-1"></span>This handle Id is only required if the stream is consumed by the IEEE1722Tp module.

and is not an ACF stream. Supported MetaData entries:

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IEEE1722TpStreamRxPduId

**Parent Container** [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0)

direction to be used for the transport of Rx Pdus to the upper layer.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_RX\_IEC68133\_CIP\_NO\_SPH\_PTR • IEEE1722TP\_RX\_IEC68133\_CIP\_WITH\_SPH\_PTR

**Pre-compile time** X All Variants

This container is only required if the stream is consumed by the IEEE1722Tp module

**Parent Container** [IEEE1722TpStreamRx](#page-175-0)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**StreamRxPduId** *Status:* DRAFT

**Multiplicity** 1

**Range** 0 .. 65535

c

d

<span id="page-176-0"></span>Module

4

<span id="page-177-3"></span>**[ECUC\_IEEE1722Tp\_00021] Definition of EcucReferenceDef IEEE1722TpStream**

**Description** Reference to the EcuC Pdu used for the transport of Rx stream Pdu to the upper layer.

**[ECUC\_IEEE1722Tp\_00017] Definition of EcucParamConfContainerDef**

<span id="page-177-1"></span>5

178 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** IEEE1722TpStreamRxPduRef

**Parent Container** [IEEE1722TpUpperLayerRxPduPoolEntry](#page-176-0)

<span id="page-177-2"></span>**Tags:** atp.Status=draft

withAuto = true

**Value Configuration Class**

c

d

c

d

**RxPduRef**

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**IEEE1722TpStreamTxQueue**

**Post-Build Variant Multiplicity** false

*Status:* DRAFT

**Value Configuration Class**

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-177-0"></span>**10.2.4.2 IEEE1722TpStreamTxQueue**

**Container Name** IEEE1722TpStreamTxQueue **Parent Container** [IEEE1722TpStreamTx](#page-172-0)

**Description** Definition of an IEEE1722Tp stream Tx queue.

**Tags:** atp.Status=draft

Module

4

**Link time** –

**Post-build time** –

[IEEE1722TpStreamTxQueueSize](#page-178-1) 1 [\[ECUC\\_IEEE1722Tp\\_00018\]](#page-178-2)

<span id="page-178-2"></span>**[ECUC\_IEEE1722Tp\_00018] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the queue size for the stream Tx queue. The queue is configured in number of to be queued elements.

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_IEEE1722Tp\_00035] Definition of EcucParamConfContainerDef**

179 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-178-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IEEE1722TpStreamTxQueueSize **Parent Container** [IEEE1722TpStreamTxQueue](#page-177-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**StreamTxQueueSize**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-178-0"></span>**10.2.4.3 IEEE1722TpStreamRxQueue**

**IEEE1722TpStreamRxQueue**

*Status:* DRAFT

*Status:* DRAFT

c

d

c

d

**Pre-compile time** X All Variants

Module

**Container Name** IEEE1722TpStreamRxQueue **Parent Container** [IEEE1722TpStreamRx](#page-175-0)

**Parameter Name** IEEE1722TpStreamRxQueueSize **Parent Container** [IEEE1722TpStreamRxQueue](#page-179-0)

**Type** EcucIntegerParamDef

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**StreamRxQueueSize**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Status:* DRAFT

c

d

c

**Description** Definition of an IEEE1722Tp stream Rx queue.

<span id="page-179-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[IEEE1722TpStreamRxQueueSize](#page-179-1) 1 [\[ECUC\\_IEEE1722Tp\\_00037\]](#page-179-2)

<span id="page-179-2"></span>**[ECUC\_IEEE1722Tp\_00037] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the queue size for the stream Rx queue. The queue is configured in number of to be queued elements.

> **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

180 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-179-1"></span>**Tags:** atp.Status=draft

Module

IEEE1722TpStreamAAF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamRVF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-180-0"></span>**10.2.4.4 IEEE1722TpStreamSubtype**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Choice Container Name** IEEE1722TpStreamSubtype

**Description** Choice of the IEEE1722 stream subtype.

<span id="page-180-1"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStream](#page-166-0)

+subContainer

**StreamSubtype** *Status:* DRAFT

**No Included Parameters**

d

IEEE1722TpStreamCRF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 7

min = 0 max = 65535

min = 0 max = 65535 withAuto = true symbolicNameValue = true

maxLength = 17 minLength = 17 lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamVersion: EcucIntegerParamDef

IEEE1722TpStreamIdUniquePart: EcucIntegerParamDef

IEEE1722TpStreamIndex: EcucIntegerParamDef

IEEE1722TpStreamIdMacAddress: EcucStringParamDef regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

+choice

+choice

IEEE1722TpStreamIIDC: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamACF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: IEEE1722TpStreamSubtype**

**[ECUC\_IEEE1722Tp\_00009] Definition of EcucChoiceContainerDef IEEE1722Tp**

181 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+choice

+choice

+choice

+parameter

+parameter

+parameter

+parameter

Module

**Container Choices**

c

**Container Name Multiplicity Scope / Dependency**

[IEEE1722TpStreamAAF](#page-189-0) 0..1 Definition of an IEEE1722 AVTP Audio Format (AAF) stream.

[IEEE1722TpStreamACF](#page-211-1) 0..1 Definition of an IEEE1722 AVTP Control Format (ACF) stream.

[IEEE1722TpStreamCRF](#page-183-0) 0..1 Definition of an IEEE1722 Clock Reference Format (CRF) stream.

[IEEE1722TpStreamIIDC](#page-198-0) 0..1 Definition of an IEEE1722 61883\_IIDC (IEC 61883/IIDC over

[IEEE1722TpStreamRVF](#page-203-1) 0..1 Definition of an IEEE1722 Raw Video Format (RVF) stream.

182 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

AVTP) stream. **Tags:** atp.Status=draft Module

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

<span id="page-182-0"></span>**10.2.4.5 IEEE1722TpStreamCRF**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamCRF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**IEEE1722TpStreamCRF**

*Status:* DRAFT

d

+choice

+subContainer

IEEE1722TpStreamCrfFrameSync: EcucBooleanParamDef

+parameter

+parameter

+parameter

IEEE1722TpStreamCrfType: EcucEnumerationParamDef

IEEE1722TpStreamCrfPull: EcucEnumerationParamDef

IEEE1722TpStreamCrfBaseFrequency: EcucIntegerParamDef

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

IEEE1722TpStreamCrfTimestampInterval: EcucIntegerParamDef

**Figure 10.7: IEEE1722TpStreamCRF**

**[ECUC\_IEEE1722Tp\_00010] Definition of EcucParamConfContainerDef**

183 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

min = 0 max = 536870911

min = 0 max = 65535

+parameter

+parameter

Module

**Container Name** IEEE1722TpStreamCRF **Parent Container** [IEEE1722TpStreamSubtype](#page-180-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**StreamCrfBaseFrequency**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

**Description** Definition of an IEEE1722 Clock Reference Format (CRF) stream. **Tags:** atp.Status=draft

[IEEE1722TpStreamCrfBaseFrequency](#page-183-1) 1 [\[ECUC\\_IEEE1722Tp\\_00042\]](#page-183-2) [IEEE1722TpStreamCrfFrameSync](#page-184-1) 1 [\[ECUC\\_IEEE1722Tp\\_00038\]](#page-184-2) [IEEE1722TpStreamCrfPull](#page-184-0) 1 [\[ECUC\\_IEEE1722Tp\\_00041\]](#page-184-3) [IEEE1722TpStreamCrfTimestampInterval](#page-185-0) 1 [\[ECUC\\_IEEE1722Tp\\_00058\]](#page-185-1) [IEEE1722TpStreamCrfType](#page-186-1) 1 [\[ECUC\\_IEEE1722Tp\\_00040\]](#page-186-2)

<span id="page-183-2"></span>**[ECUC\_IEEE1722Tp\_00042] Definition of EcucIntegerParamDef IEEE1722Tp**

<span id="page-183-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

184 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IEEE1722TpStreamCrfBaseFrequency

**Description** Definition of the CRF stream base frequency. This is defined in Hz. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamCRF](#page-183-0)

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

<span id="page-183-0"></span>Module

<span id="page-184-2"></span>**[ECUC\_IEEE1722Tp\_00038] Definition of EcucBooleanParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PULL\_1\_0 value=0x00, Multiply base\_frequency field by 1.0

PULL\_1\_001 value=0x02, Multiply base\_frequency field by 1.001

PULL\_1\_1\_001 value=0x01, Multiply base\_frequency field by 1/ 1.001

PULL\_1\_8 value=0x05, Multiply base\_frequency field by 1/8

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-184-3"></span>**[ECUC\_IEEE1722Tp\_00041] Definition of EcucEnumerationParamDef**

5

185 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**StreamCrfFrameSync**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**IEEE1722TpStreamCrfPull**

**Multiplicity** 1

*Status:* DRAFT

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** IEEE1722TpStreamCrfFrameSync

**Description** Defines the CRF stream frame sync (fs). true = 1 false = 0

<span id="page-184-1"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamCRF](#page-183-0)

**Type** EcucBooleanParamDef

**Parameter Name** IEEE1722TpStreamCrfPull **Parent Container** [IEEE1722TpStreamCRF](#page-183-0)

**Type** EcucEnumerationParamDef

**Description** Definition of the CRF stream pull value.

<span id="page-184-0"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

d

c

d

**Range**

Module

PULL\_24\_25 value=0x03, Multiply base\_frequency field by 24/ 25

PULL\_25\_24 value=0x04, Multiply base\_frequency field by 25/ 24

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

<span id="page-185-1"></span>**[ECUC\_IEEE1722Tp\_00058] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the CRF stream timestamp interval. This is defined as multiple of base

186 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Value** true

**StreamCrfTimestampInterval**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamCrfTimestampInterval

<span id="page-185-0"></span>frequency.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamCRF](#page-183-0)

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* DRAFT

c

d

c

Module

<span id="page-186-2"></span>**[ECUC\_IEEE1722Tp\_00040] Definition of EcucEnumerationParamDef**

AUDIO\_SAMPLE value=0x01, CRF\_AUDIO\_SAMPLE, Audio

USER value=0x00, CRF\_USER, User specified

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

The configuration of AAF depends whether the [IEEE1722TpStreamAafFormat](#page-193-0) de-

187 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

MACHINE\_CYCLE value=0x04, CRF\_MACHINE\_CYCLE, Machine cycle timestamp **Tags:** atp.Status=draft

VIDEO\_FRAME value=0x02, CRF\_VIDEO\_FRAME, Video frame sync timestamp **Tags:** atp.Status=draft

VIDEO\_LINE value=0x03, CRF\_VIDEO\_LINE, Video line sync timestamp

<span id="page-186-1"></span>sample timestamp **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**IEEE1722TpStreamCrfType**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-186-0"></span>**10.2.4.6 IEEE1722TpStreamAAF**

fines a PCM or an AES3 format.

**Value Configuration Class**

c

**Parameter Name** IEEE1722TpStreamCrfType **Parent Container** [IEEE1722TpStreamCRF](#page-183-0)

**Type** EcucEnumerationParamDef

**Description** Definition of the CRF stream type.

**Tags:** atp.Status=draft

*Status:* DRAFT

d

**Range**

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

R\_88\_2kHz: EcucEnumerationLiteralDef

R\_96kHz: EcucEnumerationLiteralDef

R\_176\_4kHz: EcucEnumerationLiteralDef

R\_192kHz: EcucEnumerationLiteralDef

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

188 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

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

EcucBooleanParamDef IEEE1722TpStreamAafEventDefault:

+parameter

+literal

+literal

+literal

+literal

+literal +literal

+literal

+literal +literal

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

+parameter

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamAafFormat: EcucEnumerationParamDef

IEEE1722TpStreamAafSparseTimestamp:

IEEE1722TpStreamAafAes3StreamsPerFrame: EcucIntegerParamDef

IEEE1722TpStreamAafAes3NominalFrameRate: EcucEnumerationParamDef

IEEE1722TpStreamAafAes3DataTypeH: EcucIntegerParamDef

**Figure 10.9: IEEE1722TpStreamAAF with AES3**

189 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStreamAafAes3DataTypeRef: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 1023 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IEEE1722TpStreamAAF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

Module

AUTOSAR CP R24-11

EcucIntegerParamDef

R\_8kHz: EcucEnumerationLiteralDef R\_16kHz: EcucEnumerationLiteralDef R\_32kHz: EcucEnumerationLiteralDef R\_44\_1kHz: EcucEnumerationLiteralDef R\_48kHz: EcucEnumerationLiteralDef R\_88\_2kHz: EcucEnumerationLiteralDef R\_96kHz: EcucEnumerationLiteralDef R\_176\_4kHz: EcucEnumerationLiteralDef R\_192kHz: EcucEnumerationLiteralDef R\_24kHz: EcucEnumerationLiteralDef

R\_USER: EcucEnumerationLiteralDef

**[ECUC\_IEEE1722Tp\_00011] Definition of EcucParamConfContainerDef**

**Description** Definition of an IEEE1722 AVTP Audio Format (AAF) stream. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[IEEE1722TpStreamAafAes3DataTypeH](#page-189-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00049\]](#page-189-2) [IEEE1722TpStreamAafAes3DataTypeL](#page-190-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00063\]](#page-190-2) [IEEE1722TpStreamAafAes3DataTypeRef](#page-190-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00062\]](#page-190-3) [IEEE1722TpStreamAafAes3NominalFrameRate](#page-191-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00060\]](#page-191-1) [IEEE1722TpStreamAafAes3StreamsPerFrame](#page-192-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00061\]](#page-192-1) [IEEE1722TpStreamAafEventDefault](#page-193-1) 1 [\[ECUC\\_IEEE1722Tp\\_00048\]](#page-193-2) [IEEE1722TpStreamAafFormat](#page-193-0) 1 [\[ECUC\\_IEEE1722Tp\\_00043\]](#page-193-3) [IEEE1722TpStreamAafPcmBitDepth](#page-194-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00047\]](#page-194-1) [IEEE1722TpStreamAafPcmChannelsPerFrame](#page-195-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00045\]](#page-195-2) [IEEE1722TpStreamAafPcmNominalSampleRate](#page-195-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00044\]](#page-195-3) [IEEE1722TpStreamAafSparseTimestamp](#page-196-0) 1 [\[ECUC\\_IEEE1722Tp\\_00046\]](#page-196-1)

<span id="page-189-2"></span>**[ECUC\_IEEE1722Tp\_00049] Definition of EcucIntegerParamDef IEEE1722Tp**

<span id="page-189-1"></span>5

190 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**IEEE1722TpStreamAAF**

<span id="page-189-0"></span>**Container Name** IEEE1722TpStreamAAF **Parent Container** [IEEE1722TpStreamSubtype](#page-180-1)

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

**StreamAafAes3DataTypeH**

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Parameter Name** IEEE1722TpStreamAafAes3DataTypeH

**Description** Definition of the AAF AES3 aes3\_data\_type\_h default value. **Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucIntegerParamDef

c

d

d

Module

4

<span id="page-190-2"></span>**[ECUC\_IEEE1722Tp\_00063] Definition of EcucIntegerParamDef IEEE1722Tp**

<span id="page-190-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-190-3"></span>**[ECUC\_IEEE1722Tp\_00062] Definition of EcucEnumerationParamDef**

**Description** Definition of the AAF AES3 stream aes3\_data\_type reference (aes3\_dt\_ref).

<span id="page-190-0"></span>5

191 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Value Configuration Class**

c

d

c

d

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamAafAes3DataTypeL

**Description** Definition of the AAF AES3 aes3\_data\_type\_l default value. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucIntegerParamDef

**StreamAafAes3DataTypeL**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAafAes3DataTypeRef**

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Parameter Name** IEEE1722TpStreamAafAes3DataTypeRef

*Status:* DRAFT

Module

IEC61937 value=0x3, Data type reference is IEC 61937-2

SMPTE338 value=0x2, Data type reference is SMPTE ST 338

VENDOR value=0x4, Data type reference is defined by vendor

PCM value=0x1, Data type is PCM

UNSPECIFIED value=0x0, Data type not specified

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-191-1"></span>**[ECUC\_IEEE1722Tp\_00060] Definition of EcucEnumerationParamDef**

R\_16kHz value=0x2, 16 kHz

R\_176\_4kHz value=0x8, 176.4 kHz

R\_192kHz value=0x9, 192 kHz

5

192 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-191-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAafAes3NominalFrameRate**

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Parameter Name** IEEE1722TpStreamAafAes3NominalFrameRate

**Description** Definition of the AAF AES3 stream nominal frame rate (nfr). **Tags:** atp.Status=draft

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

**Range**

**Range**

**Type** EcucEnumerationParamDef

Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

R\_24kHz value=0xA, 24 kHz

R\_32kHz value=0x3, 32 kHz

R\_44\_1kHz value=0x4, 44.1 kHz

R\_48kHz value=0x5, 48 kHz

R\_88\_2kHz value=0x6, 88.2 kHz

R\_8kHz value=0x1, 8 kHz

R\_96kHz value=0x7, 96 kHz

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-192-1"></span>**[ECUC\_IEEE1722Tp\_00061] Definition of EcucIntegerParamDef IEEE1722Tp**

<span id="page-192-0"></span>5

193 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**StreamAafAes3StreamsPerFrame**

**Multiplicity** 0..1

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamAafAes3StreamsPerFrame

**Description** Definition of the AAF AES3 stream streams\_per\_frame. **Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

R\_USER value=0x0, User specified

Module

4

<span id="page-193-2"></span>**[ECUC\_IEEE1722Tp\_00048] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-193-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-193-3"></span>**[ECUC\_IEEE1722Tp\_00043] Definition of EcucEnumerationParamDef**

<span id="page-193-0"></span>5

194 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Link time** – **Post-build time** –

**Value Configuration Class**

**StreamAafEventDefault**

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAafFormat**

**Multiplicity** 1

**Parameter Name** IEEE1722TpStreamAafFormat **Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucEnumerationParamDef

**Description** Definition of the AAF stream format.

**Tags:** atp.Status=draft

*Status:* DRAFT

c

d

c

d

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamAafEventDefault

**Description** Definition of the AAF stream event (evt) default value. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucIntegerParamDef

Module

AES3\_32BIT value=0x05, AES3\_32BIT, 32-bit AES3 format, AES3

FLOAT\_32BIT value=0x01, FLOAT\_32BIT, 32bit floating, PCM

INT\_16BIT value=0x04, INT\_16BIT, 16 bit integer, PCM

INT\_24BIT value=0x03, INT\_24BIT, 24 bit integer, PCM

INT\_32BIT value=0x02, INT\_32BIT, 32bit integer, PCM

USER value=0x00, USER, user specific, PCM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-194-1"></span>**[ECUC\_IEEE1722Tp\_00047] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

195 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Range**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamAafPcmBitDepth

**Description** Definition of the AAF PCM stream bit\_depth. e.g. 16, 24, 32

<span id="page-194-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**StreamAafPcmBitDepth**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Status:* DRAFT

c

d

c

Module

<span id="page-195-2"></span>**[ECUC\_IEEE1722Tp\_00045] Definition of EcucIntegerParamDef IEEE1722Tp**

e.g. 1: mono, 2: stereo, 8: 7.1 multicannel

**Link time** –

**Post-build time** –

<span id="page-195-3"></span>**[ECUC\_IEEE1722Tp\_00044] Definition of EcucEnumerationParamDef**

R\_16kHz value=0x2, 16 kHz

R\_176\_4kHz value=0x8, 176.4 kHz

R\_192kHz value=0x9, 192 kHz

5

196 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-195-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**StreamAafPcmChannelsPerFrame**

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAafPcmNominalSampleRate**

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Parameter Name** IEEE1722TpStreamAafPcmNominalSampleRate

**Description** Definition of the AAF PCM stream nominal sample rate (nsr). **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucIntegerParamDef

**Parameter Name** IEEE1722TpStreamAafPcmChannelsPerFrame

**Description** Definition of the AAF PCM stream channels\_per\_frame.

**Tags:** atp.Status=draft

*Status:* DRAFT

d

c

d

**Range**

<span id="page-195-1"></span>Module

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

R\_24kHz value=0xA, 24 kHz

R\_32kHz value=0x3, 32 kHz

R\_44\_1kHz value=0x4, 44.1 kHz

R\_48kHz value=0x5, 48 kHz

R\_88\_2kHz value=0x6, 88.2 kHz

R\_8kHz value=0x1, 8 kHz

R\_96kHz value=0x7, 96 kHz

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-196-1"></span>**[ECUC\_IEEE1722Tp\_00046] Definition of EcucBooleanParamDef IEEE1722Tp**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**StreamAafSparseTimestamp**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parameter Name** IEEE1722TpStreamAafSparseTimestamp

**Description** Defines the CRF stream sparce timestamp (sp). true = 1 false = 0

<span id="page-196-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

197 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Parent Container** [IEEE1722TpStreamAAF](#page-189-0)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

R\_USER value=0x0, User specified

Module

4

**Scope / Dependency** scope: local

<span id="page-197-0"></span>**10.2.4.7 IEEE1722TpStreamIIDC**

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamIIDC: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+subContainer

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

> IEEE1722TpStreamIidcTag: EcucIntegerParamDef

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

+parameter

+parameter

+parameter

+parameter

**Figure 10.10: IEEE1722TpStreamIIDC**

198 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

min = 0 max = 63 Module

**[ECUC\_IEEE1722Tp\_00012] Definition of EcucParamConfContainerDef**

**Description** Definition of an IEEE1722 61883\_IIDC (IEC 61883/IIDC over AVTP) stream.

[IEEE1722TpStreamIidcChannel](#page-198-1) 1 [\[ECUC\\_IEEE1722Tp\\_00051\]](#page-198-2) [IEEE1722TpStreamIidcDataBlockSize](#page-199-0) 1 [\[ECUC\\_IEEE1722Tp\\_00053\]](#page-199-2) [IEEE1722TpStreamIidcFractionNumber](#page-199-1) 1 [\[ECUC\\_IEEE1722Tp\\_00054\]](#page-199-3) [IEEE1722TpStreamIidcSourcePacketHeader](#page-200-0) 1 [\[ECUC\\_IEEE1722Tp\\_00055\]](#page-200-2) [IEEE1722TpStreamIidcStreamFormat](#page-200-1) 1 [\[ECUC\\_IEEE1722Tp\\_00056\]](#page-200-3) [IEEE1722TpStreamIidcSy](#page-201-1) 1 [\[ECUC\\_IEEE1722Tp\\_00059\]](#page-201-2) [IEEE1722TpStreamIidcTag](#page-201-0) 1 [\[ECUC\\_IEEE1722Tp\\_00050\]](#page-201-3) [IEEE1722TpStreamIidcTCode](#page-202-0) 1 [\[ECUC\\_IEEE1722Tp\\_00052\]](#page-202-1)

<span id="page-198-2"></span>**[ECUC\_IEEE1722Tp\_00051] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

199 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-198-0"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**IEEE1722TpStreamIIDC**

**Container Name** IEEE1722TpStreamIIDC **Parent Container** [IEEE1722TpStreamSubtype](#page-180-1)

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**StreamIidcChannel**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamIidcChannel **Parent Container** [IEEE1722TpStreamIIDC](#page-198-0) **Description** Definition of the IIDC channel.

**Type** EcucIntegerParamDef

<span id="page-198-1"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

c

d

c

d

Module

<span id="page-199-2"></span>**[ECUC\_IEEE1722Tp\_00053] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

200 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-199-3"></span>**[ECUC\_IEEE1722Tp\_00054] Definition of EcucIntegerParamDef IEEE1722Tp**

**StreamIidcDataBlockSize**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**StreamIidcFractionNumber**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Status:* DRAFT

**Parameter Name** IEEE1722TpStreamIidcDataBlockSize

**Description** Definition of the IIDC data block size (DBS).

**Parameter Name** IEEE1722TpStreamIidcFractionNumber

**Description** Definition of the IIDC fractionNumber (FN).

<span id="page-199-1"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamIIDC](#page-198-0)

**Type** EcucIntegerParamDef

<span id="page-199-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamIIDC](#page-198-0)

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

c

Module

<span id="page-200-2"></span>**[ECUC\_IEEE1722Tp\_00055] Definition of EcucBooleanParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

201 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-200-3"></span>**[ECUC\_IEEE1722Tp\_00056] Definition of EcucIntegerParamDef IEEE1722Tp**

**StreamIidcSourcePacketHeader**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**StreamIidcStreamFormat**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Status:* DRAFT

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** IEEE1722TpStreamIidcSourcePacketHeader

**Description** Defines the IIDC source packet header (SPH). true = 1 false = 0

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamIIDC](#page-198-0)

**Type** EcucBooleanParamDef

**Parameter Name** IEEE1722TpStreamIidcStreamFormat

**Description** Definition of the IIDC stream format (FMT).

<span id="page-200-1"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamIIDC](#page-198-0)

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

c

<span id="page-200-0"></span>Module

<span id="page-201-2"></span>**[ECUC\_IEEE1722Tp\_00059] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

202 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-201-3"></span>**[ECUC\_IEEE1722Tp\_00050] Definition of EcucIntegerParamDef IEEE1722Tp**

**StreamIidcSy** *Status:* DRAFT

**Parameter Name** IEEE1722TpStreamIidcSy **Parent Container** [IEEE1722TpStreamIIDC](#page-198-0) **Description** Definition of the IIDC sy.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**StreamIidcTag** *Status:* DRAFT

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamIidcTag **Parent Container** [IEEE1722TpStreamIIDC](#page-198-0) **Description** Definition of the IIDC tag.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 3 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-201-1"></span>**Tags:** atp.Status=draft

<span id="page-201-0"></span>**Tags:** atp.Status=draft

d

c

d

c

Module

<span id="page-202-1"></span>**[ECUC\_IEEE1722Tp\_00052] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

203 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**StreamIidcTCode** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamIidcTCode **Parent Container** [IEEE1722TpStreamIIDC](#page-198-0) **Description** Definition of the IIDC tcode.

**Type** EcucIntegerParamDef

<span id="page-202-0"></span>**Tags:** atp.Status=draft

d

c

Module

IEEE1722TpStreamRvfActivePixels: EcucIntegerParamDef

IEEE1722TpStreamRvfTotalLines: EcucIntegerParamDef

IEEE1722TpStreamRvfEventDefault: EcucIntegerParamDef

IEEE1722TpStreamRvfInterlaced: EcucBooleanParamDef

IEEE1722TpStreamRvfPixelDepth: EcucEnumerationParamDef

IEEE1722TpStreamRvfPixelFormat: EcucEnumerationParamDef

IEEE1722TpStreamRvfFrameRate: EcucEnumerationParamDef

<span id="page-203-1"></span>IEEE1722TpStreamRvfColorSpace: EcucEnumerationParamDef

min = 0 max = 65535

min = 0 max = 65535

min = 0 max = 15 defaultValue = 0

+parameter

+parameter

+parameter

**Figure 10.11: IEEE1722TpStreamRVF**

**[ECUC\_IEEE1722Tp\_00013] Definition of EcucParamConfContainerDef**

204 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-203-0"></span>**10.2.4.8 IEEE1722TpStreamRVF**

**IEEE1722TpStreamRVF**

**Container Name** IEEE1722TpStreamRVF **Parent Container** [IEEE1722TpStreamSubtype](#page-180-1)

**Description** Definition of an IEEE1722 Raw Video Format (RVF) stream. **Tags:** atp.Status=draft

*Status:* DRAFT

**Configuration Parameters**

d

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

IEEE1722TpStreamRVF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

Module

**Included Parameters**

**No Included Containers**

**StreamRvfActivePixels**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamRvfActivePixels

**Description** Definition of the RVF stream active\_pixels.

<span id="page-204-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucIntegerParamDef

*Status:* DRAFT

c

d

c

**Parameter Name Multiplicity ECUC ID**

[IEEE1722TpStreamRvfActivePixels](#page-204-0) 1 [\[ECUC\\_IEEE1722Tp\\_00064\]](#page-204-1) [IEEE1722TpStreamRvfColorSpace](#page-205-0) 1 [\[ECUC\\_IEEE1722Tp\\_00071\]](#page-205-1) [IEEE1722TpStreamRvfEventDefault](#page-206-0) 1 [\[ECUC\\_IEEE1722Tp\\_00066\]](#page-206-2) [IEEE1722TpStreamRvfFrameRate](#page-206-1) 1 [\[ECUC\\_IEEE1722Tp\\_00070\]](#page-206-3) [IEEE1722TpStreamRvfInterlaced](#page-208-0) 1 [\[ECUC\\_IEEE1722Tp\\_00067\]](#page-208-2) [IEEE1722TpStreamRvfPixelDepth](#page-208-1) 1 [\[ECUC\\_IEEE1722Tp\\_00068\]](#page-208-3) [IEEE1722TpStreamRvfPixelFormat](#page-209-0) 1 [\[ECUC\\_IEEE1722Tp\\_00069\]](#page-209-1) [IEEE1722TpStreamRvfTotalLines](#page-210-0) 1 [\[ECUC\\_IEEE1722Tp\\_00065\]](#page-210-1)

<span id="page-204-1"></span>**[ECUC\_IEEE1722Tp\_00064] Definition of EcucIntegerParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

205 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

<span id="page-205-1"></span>**[ECUC\_IEEE1722Tp\_00071] Definition of EcucEnumerationParamDef**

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

206 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-205-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**IEEE1722TpStreamRvfColorSpace**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Parameter Name** IEEE1722TpStreamRvfColorSpace

**Description** Definition of the RVF stream colorspace.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucEnumerationParamDef

*Status:* DRAFT

d

**Range**

Module

<span id="page-206-2"></span>**[ECUC\_IEEE1722Tp\_00066] Definition of EcucIntegerParamDef IEEE1722Tp**

<span id="page-206-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-206-3"></span>**[ECUC\_IEEE1722Tp\_00070] Definition of EcucEnumerationParamDef**

FR\_1 value=0x01, 1

FR\_10 value=0x10, 10

FR\_100 value=0x30, 100

FR\_120 value=0x31, 120

FR\_15 value=0x11, 15

FR\_150 value=0x32, 150

5

207 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-206-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**StreamRvfEventDefault**

**Multiplicity** 1

**Value Configuration Class**

*Status:* DRAFT

**Range** 0 .. 15 **Default value** 0 **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamRvfFrameRate**

**Multiplicity** 1

**Parameter Name** IEEE1722TpStreamRvfFrameRate

**Description** Definition of the RVF stream frame\_rate.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucEnumerationParamDef

**Parameter Name** IEEE1722TpStreamRvfEventDefault

**Description** Definition of the RVF stream event (evt) default value. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucIntegerParamDef

*Status:* DRAFT

d

c

d

**Range**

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

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4 FR\_2 value=0x02, 2

FR\_20 value=0x12, 20

FR\_200 value=0x33, 200

FR\_24 value=0x13, 24

FR\_240 value=0x34, 240

FR\_25 value=0x14, 25

FR\_30 value=0x15, 30

FR\_300 value=0x35, 300

FR\_48 value=0x16, 48

FR\_5 value=0x03, 5

FR\_50 value=0x17, 50

FR\_60 value=0x18, 60

FR\_72 value=0x19, 72

FR\_85 value=0x1A, 85

208 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

FR\_User value=0xFF, User defined

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Module

<span id="page-208-2"></span>**[ECUC\_IEEE1722Tp\_00067] Definition of EcucBooleanParamDef IEEE1722Tp**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-208-3"></span>**[ECUC\_IEEE1722Tp\_00068] Definition of EcucEnumerationParamDef**

PD\_10 value=0x02, 10

PD\_12 value=0x03, 12

PD\_16 value=0x04, 16

PD\_8 value=0x01, 8

5

209 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

User value=0x0F, User defined

<span id="page-208-1"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**StreamRvfInterlaced**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamRvfPixelDepth**

**Multiplicity** 1

**Post-Build Variant Value** true

**Parameter Name** IEEE1722TpStreamRvfPixelDepth

**Description** Definition of the RVF stream pixel\_depth.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** IEEE1722TpStreamRvfInterlaced

**Description** Defines the RVF stream interlaced (i). true = 1 false = 0

<span id="page-208-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucBooleanParamDef

*Status:* DRAFT

d

c

d

**Range**

Module

4

<span id="page-209-1"></span>**[ECUC\_IEEE1722Tp\_00069] Definition of EcucEnumerationParamDef**

PF\_4\_1\_1 value=0x1, 4:1:1

PF\_4\_2\_0 value=0x2, 4:2:0

PF\_4\_2\_2 value=0x3, 4:2:2

PF\_4\_2\_2\_4 value=0x6, 4:2:2:4

PF\_4\_4\_4 value=0x4, 4:4:4

PF\_4\_4\_4\_4 value=0x7, 4:4:4:4

PF\_Bayer\_bggr value=0xA, Bayer bggr

PF\_Bayer\_gbrg value=0xB, Bayer gbrg

PF\_Bayer\_grbg value=0x8, Bayer grbg

PF\_Bayer\_rggb value=0x9, Bayer rggb

PF\_Monochrome value=0x0, Monochrome

PF\_User value=0xF, User defined

**Link time** X VARIANT-LINK-TIME

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

210 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-209-0"></span>**Tags:** atp.Status=draft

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

**Scope / Dependency** scope: local

**IEEE1722TpStreamRvfPixelFormat**

**Multiplicity** 1

**Post-Build Variant Value** true

**Parameter Name** IEEE1722TpStreamRvfPixelFormat

**Description** Definition of the RVF stream pixel\_format.

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucEnumerationParamDef

c

d

**Range**

*Status:* DRAFT

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD Module

4

<span id="page-210-1"></span>**[ECUC\_IEEE1722Tp\_00065] Definition of EcucIntegerParamDef IEEE1722Tp**

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamRvfTotalLines

**Description** Definition of the RVF stream total\_lines.

<span id="page-210-0"></span>**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamRVF](#page-203-1)

**Type** EcucIntegerParamDef

**StreamRvfTotalLines**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

*Status:* DRAFT

c

d

c

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

211 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

TIME\_SYNCHRONOUS: EcucEnumerationLiteralDef

IEEE1722TpLowerLayerPduPool: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

NON\_TIME\_SYNCHRONOUS: EcucEnumerationLiteralDef

EcucBooleanParamDef

upperMultiplicity = 1 IEEE1722TpStreamAcfMixedBusTypeCollection:

+destination

+parameter

+literal

+literal

<span id="page-211-0"></span>**10.2.4.9 IEEE1722TpStreamACF**

+reference

IEEE1722TpStreamAcfHeaderType: EcucEnumerationParamDef

IEEE1722TpAcfCollectionTimeout: EcucFloatParamDef

IEEE1722TpAcfCollectionThreshold: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+choice

+choice

**Container Name** IEEE1722TpStreamACF **Parent Container** [IEEE1722TpStreamSubtype](#page-180-1)

min = 0 max = 65.535 lowerMultiplicity = 0

IEEE1722TpStreamLowerLayerPduPoolRef: EcucReferenceDef

lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamAcfCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfLin: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Definition of an IEEE1722 AVTP Control Format (ACF) stream. **Tags:** atp.Status=draft

<span id="page-211-1"></span>**Figure 10.12: IEEE1722TpStreamACF**

**[ECUC\_IEEE1722Tp\_00014] Definition of EcucParamConfContainerDef**

212 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStream: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamSubtype: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

IEEE1722TpStreamACF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+subContainer

IEEE1722TpStreamAcfPayload: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**IEEE1722TpStreamACF**

*Status:* DRAFT

**Configuration Parameters**

d

+subContainer

Module

**Included Parameters**

**Included Containers**

**CollectionThreshold**

*Status:* DRAFT

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IEEE1722TpAcfCollectionThreshold

<span id="page-212-0"></span>ACF message. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamACF](#page-211-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

[IEEE1722TpAcfCollectionThreshold](#page-212-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00094\]](#page-212-1) [IEEE1722TpAcfCollectionTimeout](#page-213-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00093\]](#page-213-3) [IEEE1722TpStreamAcfHeaderType](#page-213-0) 1 [\[ECUC\\_IEEE1722Tp\\_00072\]](#page-213-4) [IEEE1722TpStreamAcfMixedBusTypeCollection](#page-214-1) 1 [\[ECUC\\_IEEE1722Tp\\_00110\]](#page-214-2)

[IEEE1722TpStreamAcfPayload](#page-215-0) 1..\* Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload.

<span id="page-212-1"></span>**[ECUC\_IEEE1722Tp\_00094] Definition of EcucIntegerParamDef IEEE1722TpAcf**

**Description** Defines the size threshold in bytes which, when exceeded, triggers the sending of the

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

213 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

Module

<span id="page-213-3"></span>**[ECUC\_IEEE1722Tp\_00093] Definition of EcucFloatParamDef IEEE1722TpAcf**

**Description** Defines a timeout which, when exceeded, triggers the sending of the ACF message.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Depending on this selection the AVTP stream data subtype will be defined.

(NTSCF).

**Tags:** atp.Status=draft

0x82.

<span id="page-213-2"></span><span id="page-213-0"></span>Non-Time-Synchronous Control Format header

This defines the AVTP stream data subtype to be

**Link time** –

**Post-build time** –

<span id="page-213-4"></span>**[ECUC\_IEEE1722Tp\_00072] Definition of EcucEnumerationParamDef**

<span id="page-213-1"></span>Defined in seconds. **Tags:** atp.Status=draft

**CollectionTimeout**

**Parameter Name** IEEE1722TpAcfCollectionTimeout

**Parent Container** [IEEE1722TpStreamACF](#page-211-1)

**Type** EcucFloatParamDef **Range** [0 .. 65.535]

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAcfHeaderType**

**Multiplicity** 1

**Parameter Name** IEEE1722TpStreamAcfHeaderType

**Description** Definition of the ACF stream header format.

**Tags:** atp.Status=draft

**Range** NON\_TIME\_SYNCHRONOUS Defines the ACF stream to use the

5

214 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Parent Container** [IEEE1722TpStreamACF](#page-211-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

*Status:* DRAFT

d

c

d

Module

Time-Synchronous Control Format header

This defines the AVTP stream data subtype to be

<span id="page-214-0"></span>4

<span id="page-214-2"></span>**[ECUC\_IEEE1722Tp\_00110] Definition of EcucBooleanParamDef IEEE1722Tp**

**Description** Defines if this ACF-stream is allowed to collect ACF-messages of different bus kinds

true = 1: mixed collection is allowed false = 0 : mixed collection is not allowed

**Link time** –

**Post-build time** –

**[ECUC\_IEEE1722Tp\_00073] Definition of EcucChoiceContainerDef IEEE1722Tp**

215 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**StreamAcfMixedBusTypeCollection**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**StreamAcfPayload**

*Status:* DRAFT

**Parent Container** [IEEE1722TpStreamACF](#page-211-1)

**Type** EcucBooleanParamDef

**Parameter Name** IEEE1722TpStreamAcfMixedBusTypeCollection

message).

this assumption.

**Tags:** atp.Status=draft

**Value Configuration Class**

*Status:* DRAFT

c

d

c

d

TIME\_SYNCHRONOUS Defines the ACF stream to use the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

(TSCF).

0x05.

<span id="page-214-1"></span>(i.e. whether it is allowed to collect CAN and LIN ACF-messages in one ACF-stream

For an ACF-stream consumer this configures that this ACF-stream was produced with

For the ACF-stream producer this configures the collection behavior.

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

Module

**Choice Container Name** IEEE1722TpStreamAcfPayload **Parent Container** [IEEE1722TpStreamACF](#page-211-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Description** Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload.

**Link time** –

**Post-build time** –

[IEEE1722TpStreamAcfCan](#page-217-0) 0..1 Definition of an IEEE1722Tp AVTP Control Format (ACF) stream

[IEEE1722TpStreamAcfLin](#page-229-1) 0..1 Definition of an IEEE1722Tp AVTP Control Format (ACF) stream

216 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

payload for CAN and CAN\_BRIEF.

**Tags:** atp.Status=draft

ACF message type = 0x03. **Tags:** atp.Status=draft

payload for LIN.

**Pre-compile time** X All Variants

<span id="page-215-0"></span>**Tags:** atp.Status=draft

**Container Name Multiplicity Scope / Dependency**

Module

CAN: EcucEnumerationLiteralDef CAN\_BRIEF: EcucEnumerationLiteralDef

> IEEE1722TpStreamAcfPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 IEEE1722TpStreamAcfPduId: EcucIntegerParamDef

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IEEE1722TpStreamAcfCanExtendedFrameFormat: EcucBooleanParamDef

IEEE1722TpStreamAcfCanFDBitRateSwitch: EcucBooleanParamDef

IEEE1722TpStreamAcfCanFDBitDataRateFormat: EcucBooleanParamDef

> IEEE1722TpStreamAcfTriggerMode: EcucEnumerationParamDef

> > TRIGGER\_NEVER: EcucEnumerationLiteralDef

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

+parameter

+parameter

+reference

+reference

+parameter

+literal

+literal

IEEE1722TpStreamAcfCanId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

<span id="page-216-0"></span>**10.2.4.10 IEEE1722TpStreamAcfCan**

+parameter

+parameter

IEEE1722TpStreamAcfBusId: EcucIntegerParamDef

IEEE1722TpStreamAcfRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IEEE1722TpStreamAcfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfCanPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

IEEE1722TpStreamAcfCanIdRange: EcucParamConfContainerDef

**Figure 10.13: IEEE1722TpStreamAcfCan**

217 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722TpStreamAcfCanPduFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfCanMessageType: EcucEnumerationParamDef

min = 0 max = 31

IEEE1722TpStreamAcfCan: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Module

Identification can be done by either explicit CAN Id or via

**[ECUC\_IEEE1722Tp\_00074] Definition of EcucParamConfContainerDef**

**Description** Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload for CAN and

[IEEE1722TpStreamAcfBusId](#page-217-1) 1 [\[ECUC\\_IEEE1722Tp\\_00078\]](#page-217-2) [IEEE1722TpStreamAcfCanMessageType](#page-218-1) 1 [\[ECUC\\_IEEE1722Tp\\_00081\]](#page-218-4)

[IEEE1722TpStreamAcfCanPdu](#page-218-0) 1..\* Definition of a CAN Pdu transported on this ACF stream.

meta-data.

<span id="page-217-2"></span>**[ECUC\_IEEE1722Tp\_00078] Definition of EcucIntegerParamDef IEEE1722Tp**

**Tags:** atp.Status=draft

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

218 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**IEEE1722TpStreamAcfCan**

**Container Name** IEEE1722TpStreamAcfCan **Parent Container** [IEEE1722TpStreamAcfPayload](#page-215-0)

<span id="page-217-0"></span>CAN\_BRIEF.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IEEE1722TpStreamAcfBusId

**Type** EcucIntegerParamDef

**Description** Definition of the ACF stream bus\_id.

**Parent Container** [IEEE1722TpStreamAcfCan,](#page-217-0) [IEEE1722TpStreamAcfLin](#page-229-1)

<span id="page-217-1"></span>**Tags:** atp.Status=draft

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**StreamAcfBusId** *Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

d

c

d

c

Module

<span id="page-218-4"></span>**[ECUC\_IEEE1722Tp\_00081] Definition of EcucEnumerationParamDef**

Depending on this selection the ACF stream acf\_msg\_type will be defined.

<span id="page-218-2"></span>CAN Defines the ACF CAN stream to use the ACF\_

to be 0x01.

<span id="page-218-3"></span>CAN\_BRIEF Defines the ACF CAN stream to use the ACF\_

to be 0x02.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_IEEE1722Tp\_00082] Definition of EcucParamConfContainerDef**

**Description** Definition of a CAN Pdu transported on this ACF stream. Identification can be done by either explicit CAN Id or via meta-data.

<span id="page-218-0"></span>5

219 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Link time** –

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-218-1"></span>CAN message type.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CAN\_BRIEF message type.

Abbreviated CAN/CAN FD message.

Controller Area Network (CAN)/CAN with Flexible Data-Rate (CAN FD) message.

This defines the ACF CAN stream acf\_msg\_type

This defines the ACF CAN stream acf\_msg\_type

**IEEE1722TpStreamAcfCanMessageType**

**Parent Container** [IEEE1722TpStreamAcfCan](#page-217-0)

**Type** EcucEnumerationParamDef

**Parameter Name** IEEE1722TpStreamAcfCanMessageType

**Description** Definition of the ACF CAN stream message type.

**Tags:** atp.Status=draft

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAcfCanPdu**

**Post-Build Variant Multiplicity** false

**Container Name** IEEE1722TpStreamAcfCanPdu **Parent Container** [IEEE1722TpStreamAcfCan](#page-217-0)

**Value Configuration Class**

*Status:* DRAFT

d

**Range**

c

d

Module

0..1 Optional definition of a Can Id filter. This specifically applies to

selects which PDUs shall be put to the stream.

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Supported MetaData entries for LIN:

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

Supported MetaData entries for LIN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

220 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[IEEE1722TpStreamAcfTxPdu](#page-223-0) 0..1 This container defines the EcuC Tx Pdu used for the transport of

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

certain PDUs shall actually pass.

**Tags:** atp.Status=draft

[IEEE1722TpStreamAcfRxPdu](#page-224-0) 0..1 This container defines the EcuC Rx Pdu used for the transport of

the case where the Can Id is taken from the meta-data and only

If the definition is from Can network to stream, then this filter

If the definition is from stream to Can network, then this filter selects which PDUs shall be put on the Can network.

4

**Post-build time** –

[IEEE1722TpStreamAcfCanExtendedFrameFormat](#page-220-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00077\]](#page-220-1) [IEEE1722TpStreamAcfCanFDBitDataRateFormat](#page-220-2) 0..1 [\[ECUC\\_IEEE1722Tp\\_00099\]](#page-220-3) [IEEE1722TpStreamAcfCanFDBitRateSwitch](#page-221-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00098\]](#page-221-2) [IEEE1722TpStreamAcfCanId](#page-221-0) 0..1 [\[ECUC\\_IEEE1722Tp\\_00079\]](#page-221-3) [IEEE1722TpStreamAcfTriggerMode](#page-222-2) 1 [\[ECUC\\_IEEE1722Tp\\_00095\]](#page-222-3)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Filter](#page-226-0)

c

[IEEE1722TpStreamAcfCanPdu](#page-226-0)

Module

<span id="page-220-1"></span>**[ECUC\_IEEE1722Tp\_00077] Definition of EcucBooleanParamDef IEEE1722Tp**

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-220-2"></span>is produced by an upper layer and transferred as encapsulated ACF\_CAN via an

**Link time** –

**Post-build time** –

<span id="page-220-3"></span>**[ECUC\_IEEE1722Tp\_00099] Definition of EcucBooleanParamDef IEEE1722Tp**

**Description** Represents the CAN-FD Data-rate (FD) format (fdf) switch. This is used, when a PDU

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

221 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**StreamAcfCanExtendedFrameFormat**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**StreamAcfCanFDBitDataRateFormat**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parameter Name** IEEE1722TpStreamAcfCanFDBitDataRateFormat

Ethernet network. **Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-218-0)

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

**Parameter Name** IEEE1722TpStreamAcfCanExtendedFrameFormat

true = 1 false = 0

**Description** Defines the ACF CAN stream extended\_frame\_format (eff).

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-218-0)

**Type** EcucBooleanParamDef

*Status:* DRAFT

d

c

d

<span id="page-220-0"></span>Module

4

<span id="page-221-2"></span>**[ECUC\_IEEE1722Tp\_00098] Definition of EcucBooleanParamDef IEEE1722Tp**

**Description** Represents the CAN-FD bit rate switch (brs). This is used, if a PDU is produced by an

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: If this parameter is configured, than also IEEE1722TpStreamAcfCan

**Link time** –

**Post-build time** –

FDBitDataRateFormat shall be configured.

<span id="page-221-3"></span>**[ECUC\_IEEE1722Tp\_00079] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Definition of the ACF stream CAN Id in case CAN Id is not taken from meta-data.

<span id="page-221-0"></span>5

222 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Tags:** atp.Status=draft

FDBitRateSwitch shall be configured.

**Scope / Dependency** scope: local

**StreamAcfCanFDBitRateSwitch**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** IEEE1722TpStreamAcfCanId **Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-218-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**StreamAcfCanId** *Status:* DRAFT

**Parameter Name** IEEE1722TpStreamAcfCanFDBitRateSwitch

**Tags:** atp.Status=draft

**Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-218-0)

**Type** EcucBooleanParamDef

*Status:* DRAFT

c

d

c

d

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

dependency: If this parameter is configured, than also IEEE1722TpStreamAcfCan

<span id="page-221-1"></span>upper layer and transferred as encapsulated ACF\_CAN via an Ethernet network.

Module

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

<span id="page-222-3"></span>**[ECUC\_IEEE1722Tp\_00095] Definition of EcucEnumerationParamDef**

triggers immediate sending of the ACF message.

223 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

TRIGGER\_ALWAYS PDU triggers the transmission of the ACF-stream message.

TRIGGER\_NEVER PDU does not trigger the transmission of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-222-1"></span><span id="page-222-0"></span>**Tags:** atp.Status=draft

might trigger the transmission. **Tags:** atp.Status=draft

ACF-stream message, other collection criteria

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**IEEE1722TpStreamAcfTriggerMode**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** IEEE1722TpStreamAcfTriggerMode

**Type** EcucEnumerationParamDef

**Parent Container** [IEEE1722TpStreamAcfCanPdu,](#page-218-0) [IEEE1722TpStreamAcfLinPdu](#page-230-1) **Description** Defines whether putting this Can/Lin Pdu to the ACF message

**Tags:** atp.Status=draft

<span id="page-222-2"></span>• always or • never

**Multiplicity Configuration Class**

**Value Configuration Class**

*Status:* DRAFT

c

d

**Range**

c

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

Module

**[ECUC\_IEEE1722Tp\_00085] Definition of EcucParamConfContainerDef**

**Description** This container defines the EcuC Tx Pdu used for the transport of the network specific

**Pre-compile time** X All Variants

Supported MetaData entries for CAN:

Supported MetaData entries for LIN:

**Link time** –

**Post-build time** –

[IEEE1722TpStreamAcfPduId](#page-223-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00087\]](#page-224-1) [IEEE1722TpStreamAcfPduRef](#page-223-2) 1 [\[ECUC\\_IEEE1722Tp\\_00086\]](#page-225-0)

<span id="page-223-1"></span>For parameter table [\[ECUC\\_IEEE1722Tp\\_00087\]](#page-224-1) [IEEE1722TpStreamAcfPduId,](#page-224-2) see

<span id="page-223-2"></span>For parameter table [\[ECUC\\_IEEE1722Tp\\_00086\]](#page-225-0) [IEEE1722TpStreamAcfPduRef,](#page-225-1) see

**[ECUC\_IEEE1722Tp\_00111] Definition of EcucParamConfContainerDef**

224 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu

**Parent Container** [IEEE1722TpStreamAcfCanPdu,](#page-218-0) [IEEE1722TpStreamAcfLinPdu](#page-230-1)

<span id="page-223-0"></span>payload (Can or Lin).

shall be provided.

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

definition below container [IEEE1722TpStreamAcfRxPdu.](#page-224-0)

definition below container [IEEE1722TpStreamAcfRxPdu.](#page-224-0)

**IEEE1722TpStreamAcfTxPdu**

**Post-Build Variant Multiplicity** false

**IEEE1722TpStreamAcfRxPdu**

*Status:* DRAFT

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

**Container Name** IEEE1722TpStreamAcfTxPdu

*Status:* DRAFT

d

Module

**Container Name** IEEE1722TpStreamAcfRxPdu

**Parent Container** [IEEE1722TpStreamAcfCanPdu,](#page-218-0) [IEEE1722TpStreamAcfLinPdu](#page-230-1)

<span id="page-224-0"></span>payload (Can or Lin).

shall be provided.

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [IEEE1722TpStreamAcfRxPdu,](#page-224-0) [IEEE1722TpStreamAcfTxPdu](#page-223-0)

**Tags:** atp.Status=draft

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parameter Name** IEEE1722TpStreamAcfPduId

**Description** Definition of the Handle Pdu Id.

**Multiplicity** 0..1

**Range** 0 .. 65535

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**StreamAcfPduId** *Status:* DRAFT

c

d

**Description** This container defines the EcuC Rx Pdu used for the transport of the network specific

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

**Pre-compile time** X All Variants

Supported MetaData entries for CAN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Supported MetaData entries for LIN:

**Link time** –

**Post-build time** –

[IEEE1722TpStreamAcfPduId](#page-224-2) 0..1 [\[ECUC\\_IEEE1722Tp\\_00087\]](#page-224-1) [IEEE1722TpStreamAcfPduRef](#page-225-1) 1 [\[ECUC\\_IEEE1722Tp\\_00086\]](#page-225-0)

<span id="page-224-1"></span>**[ECUC\_IEEE1722Tp\_00087] Definition of EcucIntegerParamDef IEEE1722Tp**

<span id="page-224-2"></span>5

225 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu

Module

4

<span id="page-225-0"></span>**[ECUC\_IEEE1722Tp\_00086] Definition of EcucReferenceDef IEEE1722TpStream**

**Link time** –

**Post-build time** –

withAuto = true

**Parent Container** [IEEE1722TpStreamAcfRxPdu,](#page-224-0) [IEEE1722TpStreamAcfTxPdu](#page-223-0)

<span id="page-225-1"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_IEEE1722Tp\_00084] Definition of EcucParamConfContainerDef**

226 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** IEEE1722TpStreamAcfPduRef

**Description** Reference to the EcuC Pdu.

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**IEEE1722TpStreamAcfCanPduFilter**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

d

**AcfPduRef**

*Status:* DRAFT

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

*Status:* DRAFT

Module

**Container Name** IEEE1722TpStreamAcfCanPduFilter **Parent Container** [IEEE1722TpStreamAcfCanPdu](#page-218-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Range](#page-227-0)

c

d

[IEEE1722TpStreamAcfCanId](#page-227-0)

**StreamAcfCanIdMask**

**Multiplicity** 0..1

**Type** EcucIntegerParamDef **Range** 0 .. 536870911 **Default value** 536870911 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

*Status:* DRAFT

be put to the stream.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** IEEE1722TpStreamAcfCanIdMask **Parent Container** [IEEE1722TpStreamAcfCanPduFilter](#page-226-0)

[IEEE1722TpStreamAcfCanIdMask](#page-226-1) 0..1 [\[ECUC\\_IEEE1722Tp\\_00083\]](#page-226-2)

CanIdMask.

<span id="page-226-2"></span>**[ECUC\_IEEE1722Tp\_00083] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Identifier mask which denotes relevant bits in the CAN Identifier. This parameter

received CAN Identifier.

**Tags:** atp.Status=draft

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

227 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

be put on the Can network. **Tags:** atp.Status=draft

**Description** Optional definition of a Can Id filter. This specifically applies to the case where the Can

<span id="page-226-0"></span>Id is taken from the meta-data and only certain PDUs shall actually pass.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Identifier range definition. This parameter defines a CAN

<span id="page-226-1"></span>defines a CAN Identifier range in an alternative way to IEEE1722TpStreamAcfCanId Range. It identifies the bits of the configured CAN Identifier that must match the

Range: 11 bits for Standard CAN Identifier, 29 bits for Extended CAN Identifier.

Identifier range in an alternative way to IEEE1722TpStreamAcf

If the definition is from Can network to stream, then this filter selects which PDUs shall

If the definition is from stream to Can network, then this filter selects which PDUs shall

Module

4

**[ECUC\_IEEE1722Tp\_00088] Definition of EcucParamConfContainerDef**

<span id="page-227-0"></span>alternative way to IEEE1722TpStreamAcfCanIdMask.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Identifier range definition. This parameter defines a CAN Identifier range in an

[IEEE1722TpStreamAcfCanIdRangeLowerCanId](#page-227-1) 1 [\[ECUC\\_IEEE1722Tp\\_00090\]](#page-227-2) [IEEE1722TpStreamAcfCanIdRangeUpperCanId](#page-228-0) 1 [\[ECUC\\_IEEE1722Tp\\_00089\]](#page-228-1)

<span id="page-227-2"></span>**[ECUC\_IEEE1722Tp\_00090] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Lower CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

5

228 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-227-1"></span>CAN Ids are mapped to one PduId.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** IEEE1722TpStreamAcfCanIdRangeLowerCanId

**Parent Container** [IEEE1722TpStreamAcfCanIdRange](#page-227-0)

**Value Configuration Class**

c

**Scope / Dependency** scope: ECU

**IEEE1722TpStreamAcfCanIdRange** d

**StreamAcfCanIdRangeLowerCanId** d

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** IEEE1722TpStreamAcfCanIdRange **Parent Container** [IEEE1722TpStreamAcfCanPduFilter](#page-226-0)

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Module

<span id="page-228-0"></span>4

<span id="page-228-1"></span>**[ECUC\_IEEE1722Tp\_00089] Definition of EcucIntegerParamDef IEEE1722Tp**

**Description** Upper CAN Identifier of a receive CAN L-PDU for identifier range definition, in which all

229 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

CAN Ids are mapped to one PduId.

**Scope / Dependency** scope: local

**StreamAcfCanIdRangeUpperCanId** d

**Type** EcucIntegerParamDef **Range** 0 .. 536870911

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** IEEE1722TpStreamAcfCanIdRangeUpperCanId

**Parent Container** [IEEE1722TpStreamAcfCanIdRange](#page-227-0)

c

c

Module

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

IEEE1722TpStreamAcfPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 IEEE1722TpStreamAcfPduId: EcucIntegerParamDef

IEEE1722TpStreamAcfLinId: EcucIntegerParamDef

min = 0 max = 63

TRIGGER\_ALWAYS: EcucEnumerationLiteralDef TRIGGER\_NEVER: EcucEnumerationLiteralDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

+reference

+literal

+literal

+parameter

<span id="page-229-0"></span>**10.2.4.11 IEEE1722TpStreamAcfLin**

IEEE1722TpStreamACF: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

IEEE1722TpStreamAcfPayload: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamAcfLin: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

**IEEE1722TpStreamAcfLin**

**Container Name** IEEE1722TpStreamAcfLin **Parent Container** [IEEE1722TpStreamAcfPayload](#page-215-0)

*Status:* DRAFT

**Configuration Parameters**

d

+subContainer

IEEE1722TpStreamAcfBusId: EcucIntegerParamDef

IEEE1722TpStreamAcfRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> IEEE1722TpStreamAcfTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +subContainer

IEEE1722TpStreamAcfLinPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

IEEE1722TpStreamAcfTriggerMode: EcucEnumerationParamDef

**Figure 10.14: IEEE1722TpStreamAcfLin**

**[ECUC\_IEEE1722Tp\_00076] Definition of EcucParamConfContainerDef**

**Description** Definition of an IEEE1722Tp AVTP Control Format (ACF) stream payload for LIN.

230 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-229-1"></span>ACF message type = 0x03. **Tags:** atp.Status=draft

+parameter

min = 0 max = 31

+subContainer

+parameter

+subContainer

Module

Identification can be done by either explicit LIN Id or via

**Included Parameters**

**Included Containers**

*Status:* DRAFT

c

d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

definition below container [IEEE1722TpStreamAcfCan.](#page-217-0)

**Container Name** IEEE1722TpStreamAcfLinPdu **Parent Container** [IEEE1722TpStreamAcfLin](#page-229-1)

**IEEE1722TpStreamAcfLinPdu**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

[IEEE1722TpStreamAcfBusId](#page-230-0) 1 [\[ECUC\\_IEEE1722Tp\\_00078\]](#page-217-2)

[IEEE1722TpStreamAcfLinPdu](#page-230-1) 1..\* Definition of a LIN Pdu transported on this ACF stream.

meta-data.

<span id="page-230-0"></span>For parameter table [\[ECUC\\_IEEE1722Tp\\_00078\]](#page-217-2) [IEEE1722TpStreamAcfBusId,](#page-217-1) see

**[ECUC\_IEEE1722Tp\_00096] Definition of EcucParamConfContainerDef**

**Description** Definition of a LIN Pdu transported on this ACF stream. Identification can be done by either explicit LIN Id or via meta-data.

**Link time** –

**Post-build time** –

[IEEE1722TpStreamAcfLinId](#page-231-0) 1 [\[ECUC\\_IEEE1722Tp\\_00080\]](#page-231-1) [IEEE1722TpStreamAcfTriggerMode](#page-232-1) 1 [\[ECUC\\_IEEE1722Tp\\_00095\]](#page-222-3)

231 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Pre-compile time** X All Variants

<span id="page-230-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Tags:** atp.Status=draft

Module

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

Supported MetaData entries for LIN:

the network specific payload (Can or Lin).

Supported MetaData entries for CAN:

Supported MetaData entries for LIN:

• MESSAGE\_TIMESTAMP\_64 • MESSAGE\_TIMESTAMP\_VALID\_8

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

• CAN\_ID\_32 • CAN\_ID\_PROPS\_8

• LIN\_NAD\_8 **Tags:** atp.Status=draft

<span id="page-231-1"></span>**[ECUC\_IEEE1722Tp\_00080] Definition of EcucIntegerParamDef IEEE1722Tp**

[IEEE1722TpStreamAcfTxPdu](#page-223-0) 0..1 This container defines the EcuC Tx Pdu used for the transport of

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

• IEEE1722TP\_COMMON\_STREAM\_HEADER\_PTR

Dependency: Either IEEE1722TpStreamAcfTxPdu or IEEE1722TpStreamAcfRxPdu shall be provided.

**Included Containers**

c

d

**StreamAcfLinId** *Status:* DRAFT

**Multiplicity** 1

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Parameter Name** IEEE1722TpStreamAcfLinId **Parent Container** [IEEE1722TpStreamAcfLinPdu](#page-230-1) **Description** Definition of the ACF stream Lin Id.

**Type** EcucIntegerParamDef

<span id="page-231-0"></span>**Tags:** atp.Status=draft

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

232 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Container Name Multiplicity Scope / Dependency**

[IEEE1722TpStreamAcfRxPdu](#page-224-0) 0..1 This container defines the EcuC Rx Pdu used for the transport of

Module

4

<span id="page-232-1"></span>For parameter table [\[ECUC\\_IEEE1722Tp\\_00095\]](#page-222-3) [IEEE1722TpStreamAcfTrigger](#page-222-2)

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

233 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[Mode,](#page-222-2) see definition below container [IEEE1722TpStreamAcfCanPdu.](#page-218-0)

**Scope / Dependency** scope: local

<span id="page-232-0"></span>**10.3 Published Information**

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD Module

<span id="page-233-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00394, SRS\_BSW\_00493, SRS\_BSW\_00492, SRS\_-

SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490

234 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

dThese requirements are not applicable to this specification.c

BSW\_00491, FO\_RS\_IEEE1722\_00003, FO\_RS\_IEEE1722\_00012, FO\_RS\_IEEE1722\_00014, SRS\_BSW\_00004, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_- 00171, SRS\_BSW\_00323, SRS\_BSW\_00330, SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_- 00369, SRS\_BSW\_00375, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_- 00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_- 00399, SRS\_BSW\_00400, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_- 00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_- 00451, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_- 00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00478,

<span id="page-233-1"></span>**[CP\_SWS\_IEEE1722Tp\_NA\_00999]**

Module

<span id="page-234-0"></span>**B Change history of AUTOSAR traceable items**

specification items do not appear as hyperlinks in the document.

**TOSAR Release R23-11**

<span id="page-234-2"></span>**B.1.1 Added Specification Items in R23-11**

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00001\]](#page-26-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00002\]](#page-27-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00003\]](#page-27-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00004\]](#page-27-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00005\]](#page-28-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00006\]](#page-28-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00007\]](#page-28-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00008\]](#page-28-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00009\]](#page-28-6) [\[CP\\_SWS\\_IEEE1722Tp\\_00010\]](#page-29-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00011\]](#page-29-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00012\]](#page-29-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00013\]](#page-30-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00014\]](#page-30-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00015\]](#page-31-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00016\]](#page-31-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00017\]](#page-33-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00018\]](#page-33-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00019\]](#page-33-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00020\]](#page-34-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00021\]](#page-35-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00022\]](#page-35-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00023\]](#page-35-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00024\]](#page-35-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00025\]](#page-36-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00026\]](#page-36-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00027\]](#page-37-0)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-234-1"></span>**B.1 Traceable item history of this document according to AU-**

5

235 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

4

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00064\]](#page-51-4) Mixing of ACF-message types

5

236 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_00065\]](#page-52-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00028\]](#page-39-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00029\]](#page-39-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00030\]](#page-39-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00031\]](#page-39-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00032\]](#page-40-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00033\]](#page-41-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00034\]](#page-41-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00035\]](#page-41-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00036\]](#page-42-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00037\]](#page-43-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00038\]](#page-44-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00039\]](#page-44-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00040\]](#page-44-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00041\]](#page-44-5) [\[CP\\_SWS\\_IEEE1722Tp\\_00042\]](#page-45-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00043\]](#page-45-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00044\]](#page-45-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00045\]](#page-46-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00046\]](#page-46-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00047\]](#page-46-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00048\]](#page-47-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00049\]](#page-48-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00050\]](#page-48-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00051\]](#page-48-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00052\]](#page-48-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00053\]](#page-49-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00054\]](#page-49-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00055\]](#page-50-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00056\]](#page-50-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00057\]](#page-50-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00058\]](#page-50-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00059\]](#page-50-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00060\]](#page-51-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00061\]](#page-51-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00062\]](#page-51-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00063\]](#page-51-3) Module

4

5

237 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00066\]](#page-52-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00067\]](#page-53-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00068\]](#page-53-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00069\]](#page-53-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00070\]](#page-53-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00071\]](#page-53-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00072\]](#page-54-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00073\]](#page-54-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00074\]](#page-56-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00075\]](#page-56-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00076\]](#page-57-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00077\]](#page-57-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00078\]](#page-58-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00079\]](#page-58-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00080\]](#page-59-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00081\]](#page-59-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00082\]](#page-59-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00083\]](#page-59-4) [\[CP\\_SWS\\_IEEE1722Tp\\_00084\]](#page-60-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00085\]](#page-60-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00086\]](#page-60-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00087\]](#page-60-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00088\]](#page-61-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00089\]](#page-62-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00090\]](#page-62-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00091\]](#page-63-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00092\]](#page-64-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00093\]](#page-64-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00094\]](#page-65-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00095\]](#page-65-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00096\]](#page-66-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00097\]](#page-67-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00098\]](#page-67-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00099\]](#page-67-2) [\[CP\\_SWS\\_IEEE1722Tp\\_00100\]](#page-68-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00101\]](#page-69-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00102\]](#page-69-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00103\]](#page-70-1) Module

4

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

5

238 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[avtp\\_timestamp\\_provided](#page-90-3)

IEEE1722Tp\_TxIec68133IidcType.sy

IEEE1722Tp\_RxIec68133IidcType.tag

IEEE1722Tp\_RxIec68133IidcType.channel

IEEE1722Tp\_RxIec68133IidcType.tcode

IEEE1722Tp\_RxIec68133IidcType.sy

IEEE1722Tp\_TxIec68133Type.dbc

IEEE1722Tp\_TxIec68133Type.qpc

IEEE1722Tp\_TxIec68133Type.sy

IEEE1722Tp\_RxIec68133Type.tag

IEEE1722Tp\_RxIec68133Type.channel

IEEE1722Tp\_RxIec68133Type.tcode

IEEE1722Tp\_RxIec68133Type.sy

IEEE1722Tp\_CommonStreamHeaderType.mr

IEEE1722Tp\_CommonStreamHeaderType.tv

IEEE1722Tp\_CommonStreamHeaderType.tu

[IEEE1722Tp\\_CommonStreamHeaderType](#page-90-2)[.](#page-90-3)

IEEE1722Tp\_CommonStreamHeaderType.mac\_address

IEEE1722Tp\_CommonStreamHeaderType.avtp\_timestamp

IEEE1722Tp\_CommonStreamHeaderType.unique\_id

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00104\]](#page-71-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00105\]](#page-73-0) [\[CP\\_SWS\\_IEEE1722Tp\\_00106\]](#page-73-1) [\[CP\\_SWS\\_IEEE1722Tp\\_00107\]](#page-74-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00108\]](#page-91-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00109\]](#page-91-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00110\]](#page-91-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00111\]](#page-91-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00112\]](#page-92-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00113\]](#page-92-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00114\]](#page-92-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00115\]](#page-93-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00116\]](#page-94-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00117\]](#page-95-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00118\]](#page-95-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00119\]](#page-95-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00120\]](#page-96-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00121\]](#page-96-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00122\]](#page-97-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00123\]](#page-98-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00124\]](#page-99-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00125\]](#page-99-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00126\]](#page-99-2)

Module

4

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

5

239 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_RxIec68133Type.qi\_1

IEEE1722Tp\_RxIec68133Type.sid

IEEE1722Tp\_RxIec68133Type.dbs

IEEE1722Tp\_RxIec68133Type.fn

IEEE1722Tp\_RxIec68133Type.qpc

IEEE1722Tp\_RxIec68133Type.sph

IEEE1722Tp\_RxIec68133Type.dbc

IEEE1722Tp\_RxIec68133Type.qi\_2

IEEE1722Tp\_RxIec68133Type.fmt

IEEE1722Tp\_TxIec68133CipNoSphType.dbc

IEEE1722Tp\_TxIec68133CipNoSphType.qpc

IEEE1722Tp\_TxIec68133CipNoSphType.sy

IEEE1722Tp\_TxIec68133CipNoSphType.fdf

IEEE1722Tp\_RxIec68133CipNoSphType.tag

IEEE1722Tp\_RxIec68133CipNoSphType.channel

IEEE1722Tp\_RxIec68133CipNoSphType.tcode

IEEE1722Tp\_RxIec68133CipNoSphType.sy

IEEE1722Tp\_RxIec68133CipNoSphType.qi\_1

IEEE1722Tp\_RxIec68133CipNoSphType.sid

IEEE1722Tp\_RxIec68133CipNoSphType.dbs

IEEE1722Tp\_RxIec68133CipNoSphType.fn

IEEE1722Tp\_RxIec68133CipNoSphType.qpc

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00127\]](#page-100-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00128\]](#page-100-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00129\]](#page-100-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00130\]](#page-100-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00131\]](#page-101-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00132\]](#page-101-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00133\]](#page-101-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00134\]](#page-102-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00135\]](#page-102-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00136\]](#page-103-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00137\]](#page-103-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00138\]](#page-104-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00139\]](#page-104-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00140\]](#page-106-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00141\]](#page-106-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00142\]](#page-106-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00143\]](#page-107-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00144\]](#page-107-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00145\]](#page-107-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00146\]](#page-108-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00147\]](#page-108-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00148\]](#page-108-2)

Module

4

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

5

240 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_RxIec68133CipNoSphType.sph

IEEE1722Tp\_RxIec68133CipNoSphType.dbc

IEEE1722Tp\_RxIec68133CipNoSphType.qi\_2

IEEE1722Tp\_RxIec68133CipNoSphType.fmt

IEEE1722Tp\_RxIec68133CipNoSphType.fdf

IEEE1722Tp\_RxIec68133CipNoSphType.syt

IEEE1722Tp\_TxIec68133CipWithSphType.dbc

IEEE1722Tp\_TxIec68133CipWithSphType.qpc

IEEE1722Tp\_TxIec68133CipWithSphType.sy

IEEE1722Tp\_TxIec68133CipWithSphType.fdf

IEEE1722Tp\_RxIec68133CipWithSphType.tag

IEEE1722Tp\_RxIec68133CipWithSphType.channel

IEEE1722Tp\_RxIec68133CipWithSphType.tcode

IEEE1722Tp\_RxIec68133CipWithSphType.sy

IEEE1722Tp\_RxIec68133CipWithSphType.qi\_1

IEEE1722Tp\_RxIec68133CipWithSphType.sid

IEEE1722Tp\_RxIec68133CipWithSphType.dbs

IEEE1722Tp\_RxIec68133CipWithSphType.fn

IEEE1722Tp\_RxIec68133CipWithSphType.qpc

IEEE1722Tp\_RxIec68133CipWithSphType.sph

IEEE1722Tp\_RxIec68133CipWithSphType.dbc

IEEE1722Tp\_RxIec68133CipWithSphType.qi\_2

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00149\]](#page-108-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00150\]](#page-109-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00151\]](#page-109-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00152\]](#page-109-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00153\]](#page-110-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00154\]](#page-110-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00155\]](#page-111-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00156\]](#page-111-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00157\]](#page-112-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00158\]](#page-112-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00159\]](#page-114-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00160\]](#page-114-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00161\]](#page-114-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00162\]](#page-115-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00163\]](#page-115-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00164\]](#page-115-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00165\]](#page-115-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00166\]](#page-116-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00167\]](#page-116-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00168\]](#page-116-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00169\]](#page-117-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00170\]](#page-117-1)

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_00173\]](#page-118-1) Value range definition for IEEE1722Tp\_TxAafPcmType.evt

[\[CP\\_SWS\\_IEEE1722Tp\\_00175\]](#page-120-0) Value range definition for IEEE1722Tp\_RxAafPcmType.sp

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

5

241 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_TxRvfType.num\_lines

IEEE1722Tp\_TxRvfType.i\_seq\_num

[\[CP\\_SWS\\_IEEE1722Tp\\_00189\]](#page-126-0) Value range definition for IEEE1722Tp\_TxRvfType.ap [\[CP\\_SWS\\_IEEE1722Tp\\_00190\]](#page-127-0) Value range definition for IEEE1722Tp\_TxRvfType.f [\[CP\\_SWS\\_IEEE1722Tp\\_00191\]](#page-127-1) Value range definition for IEEE1722Tp\_TxRvfType.ef [\[CP\\_SWS\\_IEEE1722Tp\\_00192\]](#page-127-2) Value range definition for IEEE1722Tp\_TxRvfType.evt [\[CP\\_SWS\\_IEEE1722Tp\\_00193\]](#page-127-3) Value range definition for IEEE1722Tp\_TxRvfType.pd

IEEE1722Tp\_RxAafPcmType.format

IEEE1722Tp\_RxAafPcmType.evt

IEEE1722Tp\_RxAafPcmType.nsr

IEEE1722Tp\_TxAafAes3Type.evt

IEEE1722Tp\_RxAafAes3Type.sp

IEEE1722Tp\_RxAafAes3Type.evt

IEEE1722Tp\_RxAafAes3Type.nfr

IEEE1722Tp\_RxAafAes3Type.format

IEEE1722Tp\_RxAafPcmType.bit\_depth

IEEE1722Tp\_RxIec68133CipWithSphType.fmt

IEEE1722Tp\_RxIec68133CipWithSphType.fdf

IEEE1722Tp\_RxAafPcmType.channels\_per\_frame

IEEE1722Tp\_RxAafAes3Type.streams\_per\_frame

IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_h

IEEE1722Tp\_RxAafAes3Type.aes3\_data\_type\_l

IEEE1722Tp\_RxAafAes3Type.aes3\_dt\_ref

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00171\]](#page-117-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00172\]](#page-117-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00174\]](#page-119-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00176\]](#page-120-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00177\]](#page-120-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00178\]](#page-121-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00179\]](#page-121-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00180\]](#page-122-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00181\]](#page-123-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00182\]](#page-123-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00183\]](#page-124-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00184\]](#page-124-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00185\]](#page-124-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00186\]](#page-124-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00187\]](#page-125-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00188\]](#page-125-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00194\]](#page-128-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00195\]](#page-128-1)

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_00199\]](#page-131-0) Value range definition for IEEE1722Tp\_RxRvfType.ap [\[CP\\_SWS\\_IEEE1722Tp\\_00200\]](#page-131-1) Value range definition for IEEE1722Tp\_RxRvfType.f [\[CP\\_SWS\\_IEEE1722Tp\\_00201\]](#page-131-2) Value range definition for IEEE1722Tp\_RxRvfType.ef [\[CP\\_SWS\\_IEEE1722Tp\\_00202\]](#page-131-3) Value range definition for IEEE1722Tp\_RxRvfType.evt [\[CP\\_SWS\\_IEEE1722Tp\\_00203\]](#page-132-0) Value range definition for IEEE1722Tp\_RxRvfType.pd [\[CP\\_SWS\\_IEEE1722Tp\\_00204\]](#page-132-1) Value range definition for IEEE1722Tp\_RxRvfType.i

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

Value range definition for

[\[CP\\_SWS\\_IEEE1722Tp\\_00212\]](#page-135-0) Value range definition for IEEE1722Tp\_TxCrfType.mr [\[CP\\_SWS\\_IEEE1722Tp\\_00213\]](#page-135-1) Value range definition for IEEE1722Tp\_TxCrfType.tu

[\[CP\\_SWS\\_IEEE1722Tp\\_00216\]](#page-136-2) Value range definition for IEEE1722Tp\_TxCrfType.fs [\[CP\\_SWS\\_IEEE1722Tp\\_00217\]](#page-138-0) Value range definition for IEEE1722Tp\_RxCrfType.mr [\[CP\\_SWS\\_IEEE1722Tp\\_00218\]](#page-138-1) Value range definition for IEEE1722Tp\_RxCrfType.tu

[\[CP\\_SWS\\_IEEE1722Tp\\_00221\]](#page-139-0) Value range definition for IEEE1722Tp\_RxCrfType.fs [\[CP\\_SWS\\_IEEE1722Tp\\_00222\]](#page-139-1) Value range definition for IEEE1722Tp\_RxCrfType.type [\[CP\\_SWS\\_IEEE1722Tp\\_00223\]](#page-139-2) Value range definition for IEEE1722Tp\_RxCrfType.pull 5

242 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

IEEE1722Tp\_TxRvfType.line\_number

IEEE1722Tp\_RxRvfType.active\_pixels

IEEE1722Tp\_RxRvfType.total\_lines

IEEE1722Tp\_RxRvfType.pixel\_depth

IEEE1722Tp\_RxRvfType.pixel\_format

IEEE1722Tp\_RxRvfType.frame\_rate

IEEE1722Tp\_RxRvfType.colorspace

IEEE1722Tp\_RxRvfType.num\_lines

IEEE1722Tp\_RxRvfType.i\_seq\_num

IEEE1722Tp\_RxRvfType.line\_number

IEEE1722Tp\_TxCrfType.mac\_address

IEEE1722Tp\_RxCrfType.mac\_address

IEEE1722Tp\_RxCrfType.unique\_id

IEEE1722Tp\_TxCrfType.unique\_id

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00196\]](#page-128-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00197\]](#page-130-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00198\]](#page-130-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00205\]](#page-132-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00206\]](#page-133-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00207\]](#page-133-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00208\]](#page-133-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00209\]](#page-133-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00210\]](#page-134-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00211\]](#page-134-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00214\]](#page-136-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_00215\]](#page-136-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_00219\]](#page-138-2)

[\[CP\\_SWS\\_IEEE1722Tp\\_00220\]](#page-138-3)

Module

4

[\[CP\\_SWS\\_IEEE1722Tp\\_91001\]](#page-88-2) Definition of datatype IEEE1722Tp\_ConfigType

Type

Type

SphType

SphType [\[CP\\_SWS\\_IEEE1722Tp\\_91013\]](#page-118-2) Definition of datatype IEEE1722Tp\_TxAafPcmType [\[CP\\_SWS\\_IEEE1722Tp\\_91014\]](#page-119-2) Definition of datatype IEEE1722Tp\_RxAafPcmType [\[CP\\_SWS\\_IEEE1722Tp\\_91015\]](#page-121-3) Definition of datatype IEEE1722Tp\_TxAafAes3Type [\[CP\\_SWS\\_IEEE1722Tp\\_91016\]](#page-122-2) Definition of datatype IEEE1722Tp\_RxAafAes3Type [\[CP\\_SWS\\_IEEE1722Tp\\_91017\]](#page-125-3) Definition of datatype IEEE1722Tp\_TxRvfType [\[CP\\_SWS\\_IEEE1722Tp\\_91018\]](#page-129-1) Definition of datatype IEEE1722Tp\_RxRvfType [\[CP\\_SWS\\_IEEE1722Tp\\_91019\]](#page-134-3) Definition of datatype IEEE1722Tp\_TxCrfType

[\[CP\\_SWS\\_IEEE1722Tp\\_91020\]](#page-85-1) Definiton of development errors in module IEEE1722Tp [\[CP\\_SWS\\_IEEE1722Tp\\_91021\]](#page-86-4) Definiton of runtime errors in module IEEE1722Tp

[\[CP\\_SWS\\_IEEE1722Tp\\_91024\]](#page-142-4) Definition of API function IEEE1722Tp\_GetVersionInfo

[\[CP\\_SWS\\_IEEE1722Tp\\_91026\]](#page-144-4) Definition of API function IEEE1722Tp\_ReleaseRxBuffer [\[CP\\_SWS\\_IEEE1722Tp\\_91027\]](#page-142-3) Definition of API function IEEE1722Tp\_ActivateStream [\[CP\\_SWS\\_IEEE1722Tp\\_91028\]](#page-143-1) Definition of API function IEEE1722Tp\_DeactivateStream

> Confirmation 5

243 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_91025\]](#page-144-3) Definition of API function IEEE1722Tp\_Transmit

[\[CP\\_SWS\\_IEEE1722Tp\\_91022\]](#page-140-5) Definition of API function IEEE1722Tp\_Init [\[CP\\_SWS\\_IEEE1722Tp\\_91023\]](#page-141-1) Definition of API function IEEE1722Tp\_DeInit

[\[CP\\_SWS\\_IEEE1722Tp\\_91002\]](#page-89-3) Definition of datatype IEEE1722Tp\_StreamIndexType [\[CP\\_SWS\\_IEEE1722Tp\\_91003\]](#page-89-2) Definition of datatype IEEE1722Tp\_StreamStateType

HeaderType [\[CP\\_SWS\\_IEEE1722Tp\\_91005\]](#page-93-2) Definition of datatype IEEE1722Tp\_TxIec68133IidcType [\[CP\\_SWS\\_IEEE1722Tp\\_91006\]](#page-94-2) Definition of datatype IEEE1722Tp\_RxIec68133IidcType [\[CP\\_SWS\\_IEEE1722Tp\\_91007\]](#page-96-3) Definition of datatype IEEE1722Tp\_TxIec68133Type [\[CP\\_SWS\\_IEEE1722Tp\\_91008\]](#page-97-2) Definition of datatype IEEE1722Tp\_RxIec68133Type

Value range definition for

Value range definition for

IEEE1722Tp\_RxCrfType.base\_frequency

IEEE1722Tp\_RxCrfType.timestamp\_interval

Definition of datatype IEEE1722Tp\_CommonStream

Definition of datatype IEEE1722Tp\_TxIec68133CipNoSph

Definition of datatype IEEE1722Tp\_RxIec68133CipNoSph

Definition of datatype IEEE1722Tp\_TxIec68133CipWith

Definition of datatype IEEE1722Tp\_RxIec68133CipWith

Definition of callback function IEEE1722Tp\_Tx

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_00224\]](#page-140-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_00225\]](#page-140-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_00226\]](#page-87-3) [\[CP\\_SWS\\_IEEE1722Tp\\_00227\]](#page-87-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_91004\]](#page-90-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_91009\]](#page-102-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91010\]](#page-104-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91011\]](#page-110-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91012\]](#page-112-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91029\]](#page-145-2)

Module

Definition of scheduled function IEEE1722Tp\_Main

Definition of scheduled function IEEE1722Tp\_Main

4

[\[CP\\_SWS\\_IEEE1722Tp\\_91030\]](#page-146-2) Definition of callback function IEEE1722Tp\_RxIndication

FunctionTx

FunctionRx

[\[CP\\_SWS\\_IEEE1722Tp\\_91034\]](#page-148-2) Definition of optional interfaces in module IEEE1722Tp [\[CP\\_SWS\\_IEEE1722Tp\\_91035\]](#page-148-3) Definition of mandatory interfaces in module IEEE1722Tp [\[CP\\_SWS\\_IEEE1722Tp\\_91036\]](#page-88-6) Definition of imported datatypes of module IEEE1722Tp

**Table B.1: Added Specification Items in R23-11**

5

244 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

[\[CP\\_SWS\\_IEEE1722Tp\\_91033\]](#page-137-1) Definition of datatype IEEE1722Tp\_RxCrfType

**Number Heading**

<span id="page-243-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-243-1"></span>**B.1.3 Deleted Specification Items in R23-11**

**Number Heading**

<span id="page-243-2"></span>**B.1.4 Added Constraints in R23-11**

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00001\]](#page-38-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00002\]](#page-38-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00003\]](#page-38-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00004\]](#page-38-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00005\]](#page-43-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00006\]](#page-74-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00007\]](#page-75-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00008\]](#page-76-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00009\]](#page-77-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00010\]](#page-77-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00011\]](#page-78-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00012\]](#page-79-1)

[\[CP\\_SWS\\_IEEE1722Tp\\_91031\]](#page-147-3)

[\[CP\\_SWS\\_IEEE1722Tp\\_91032\]](#page-147-4)

[\[CP\\_SWS\\_IEEE1722Tp\\_NA\\_00999\]](#page-233-1)

none

none

Module

4

**Table B.2: Added Constraints in R23-11**

<span id="page-244-2"></span>**B.2 Traceable item history of this document according to AU-**

245 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

**Number Heading**

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00013\]](#page-79-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00014\]](#page-80-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00015\]](#page-80-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00016\]](#page-81-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00017\]](#page-81-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00018\]](#page-81-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00019\]](#page-82-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00020\]](#page-82-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00021\]](#page-83-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00022\]](#page-83-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00023\]](#page-84-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00024\]](#page-84-2)

<span id="page-244-0"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-244-1"></span>**B.1.6 Deleted Constraints in R23-11**

**TOSAR Release R24-11**

<span id="page-244-3"></span>**B.2.1 Added Constraints in R24-11**

none

none

none

Module

<span id="page-245-0"></span>**B.2.2 Changed Constraints in R24-11**

[\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00006\]](#page-74-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00007\]](#page-75-3) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00008\]](#page-76-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00009\]](#page-77-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00010\]](#page-77-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00011\]](#page-78-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00012\]](#page-79-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00013\]](#page-79-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00014\]](#page-80-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00015\]](#page-80-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00016\]](#page-81-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00017\]](#page-81-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00018\]](#page-81-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00019\]](#page-82-0) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00020\]](#page-82-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00021\]](#page-83-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00022\]](#page-83-2) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00023\]](#page-84-1) [\[CP\\_SWS\\_IEEE1722Tp\\_CONSTR\\_00024\]](#page-84-2)

<span id="page-245-1"></span>**B.2.3 Deleted Constraints in R24-11**

<span id="page-245-2"></span>**B.2.4 Added Specification Items in R24-11**

none

none

**Number Heading**

**Table B.3: Changed Constraints in R24-11**

246 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

Module

Definition of mandatory interfaces required by module

IEEE1722Tp [\[CP\\_SWS\\_IEEE1722Tp\\_91036\]](#page-88-6) Definition of imported datatypes of module IEEE1722Tp **Table B.4: Changed Specification Items in R24-11**

247 of 247 Document ID 1093: AUTOSAR\_CP\_SWS\_IEEE1722TransportLayer

<span id="page-246-0"></span>**B.2.5 Changed Specification Items in R24-11**

**Number Heading**

<span id="page-246-1"></span>**B.2.6 Deleted Specification Items in R24-11**

[\[CP\\_SWS\\_IEEE1722Tp\\_00033\]](#page-41-0)

[\[CP\\_SWS\\_IEEE1722Tp\\_91035\]](#page-148-3)

none

Module