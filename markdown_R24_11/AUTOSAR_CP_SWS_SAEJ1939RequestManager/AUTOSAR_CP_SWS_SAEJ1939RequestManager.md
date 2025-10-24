• Clarified internal feedback of RQST(2)

• Fixed included header for CDD user

[J1939Rm\\_CheckReceivedComIPdu](#page-42-0),

[J1939RmRequest2QueueSize](#page-79-0), fixed

[J1939Rm\\_CancelRequestTimeout](#page-37-0)

• Fixed include file for configurable

description of [destAddress](#page-38-0) of

• Added information about automatic

[J1939Rm\\_ExtIdType](#page-59-0) changed to

handle IDs to configuration

• [J1939Rm\\_AckCode](#page-58-0) and

• No content changes

Manager for SAE J1939

and ACKM

callouts

callouts

uint8

5

1 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

• Fixed reference to

fixed name of

**Document Title** Specification of a Request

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

**Document Identification No** 611

• Fixed UserId parameter range

• Extended acronym and related

• Improved structure of error sections

• Changed Document Status from Final to

• Replaced error descriptions with

• Cleaned up EcuC diagrams

• Improved service port tables

• Changed header file structure

J1939Rm\_ComRxIpduCallout

• Harmonized J1939RM\_E\_UNINIT

• Routing of RQST/RQST2/ACKM

J1939Rm\_ComRxIpduCallout

• Added internal feedback of ACKM

• Clarification of extIdInfo parameter and

• Converted to LATEX

documents tables

generated tables

published

• Improved name of

• Clarified availability of

underlying standard

• Request2 support

timeout

ports

5

2 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

• Improved parameter checks

• Improved handling of meta data

• Reliable TxConfirmation replaces

• Separate configuration of different users

• Fixed names and signatures of service

• Support for explicit broadcast of ACKM

• Introduction of further error classes

• Improved linking of terms

4

AUTOSAR Release Management

AUTOSAR Release Management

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

2016-11-30 4.3.0

2015-07-31 4.2.2

• Improved interaction with COM

• Clarified availability of callbacks

• Fixed UserType Enum

parameter checks

transmitted PGNs

state handling

• Harmonized with SWS BSW General

• Standardized callback header names

• Clarification of Request timeout and

• Separate configuration of received and

• Removed change documentation

• Additional development error for function

4

Administration • Initial Release

3 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-13-0) 14

[5 Dependencies to other modules](#page-14-0) 15

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-18-0) 19

[8 API specification](#page-31-0) 32

5 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[8.1 API Parameter Checking](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[7.1 Overview](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Module Handling](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Initialization](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Timing Related Functionality](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [7.3 Communication State Handling](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Reception of Requests](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 Request Forwarding](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.4.2 Request Handling via COM](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [7.4.3 Request of Unknown PGNs](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [7.5 Transmission of Acknowledgements](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.6 Transmission of Requests](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.7 Reception of Acknowledgements](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [7.8 Timeout Supervision](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.9 Routing of Requests and Acknowledgements](#page-28-0) . . . . . . . . . . . . . . 29 [7.10 Error Classification](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.10.1 Development Errors](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.10.2 Runtime Errors](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.10.3 Production Errors](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.10.4 Extended Production Errors](#page-30-2) . . . . . . . . . . . . . . . . . . . 31

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 File structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.2 Header file structure](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Request Management according to SAE J1939](#page-8-1) . . . . . . . . . . . . . 9 [1.2 J1939 Request Manager BSW Module](#page-8-2) . . . . . . . . . . . . . . . . . . 9 [1.3 J1939 Terminology](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.2 Imported types](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3 Type definitions](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 J1939Rm\\_ConfigType](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 J1939Rm\\_StateType](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [8.4 Function definitions](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.1 J1939Rm\\_Init](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.4.2 J1939Rm\\_DeInit](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.4.3 J1939Rm\\_GetVersionInfo](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35 [8.4.4 J1939Rm\\_SetState](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.5 J1939Rm\\_SendRequest](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [8.4.6 J1939Rm\\_CancelRequestTimeout](#page-37-1) . . . . . . . . . . . . . . . 38 [8.4.7 J1939Rm\\_SendAck](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.5 Callback notifications](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.5.1 J1939Rm\\_RxIndication](#page-40-1) . . . . . . . . . . . . . . . . . . . . . 41 [8.5.2 J1939Rm\\_TxConfirmation](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [8.5.3 J1939Rm\\_CheckReceivedComIPdu](#page-42-1) . . . . . . . . . . . . . . 43 [8.6 Scheduled functions](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.1 J1939Rm\\_MainFunction](#page-43-1) . . . . . . . . . . . . . . . . . . . . 44 [8.7 Expected interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.7.1 Mandatory interfaces](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . 44 [8.7.2 Optional interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.7.3 Configurable interfaces](#page-44-1) . . . . . . . . . . . . . . . . . . . . . 45 [8.7.3.1 <User>\\_RequestIndication](#page-45-0) . . . . . . . . . . . . . . 46 [8.7.3.2 <User>\\_AckIndication](#page-46-0) . . . . . . . . . . . . . . . . . 47 [8.7.3.3 <User>\\_RequestTimeoutIndication](#page-47-0) . . . . . . . . . . 48

[8.8 Service Interfaces](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.8.1 Provided Service Ports](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [8.8.1.1 J1939Rm\\_SendAck](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [8.8.1.2 J1939Rm\\_SendRequest](#page-48-2) . . . . . . . . . . . . . . . . 49 [8.8.1.3 J1939Rm\\_CancelRequestTimeout](#page-49-0) . . . . . . . . . . 50 [8.8.2 Required Service Ports](#page-49-1) . . . . . . . . . . . . . . . . . . . . . 50 [8.8.2.1 J1939Rm\\_AckIndication](#page-49-2) . . . . . . . . . . . . . . . . 50 [8.8.2.2 J1939Rm\\_RequestIndication](#page-50-0) . . . . . . . . . . . . . 51 [8.8.2.3 J1939Rm\\_RequestTimeoutIndication](#page-50-1) . . . . . . . . . 51 [8.8.3 Client-Server Interfaces](#page-50-2) . . . . . . . . . . . . . . . . . . . . . 51 [8.8.3.1 AppSendAck](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . 52 [8.8.3.2 AppSendRequest](#page-52-0) . . . . . . . . . . . . . . . . . . . . 53 [8.8.3.3 AppCancelRequestTimeout](#page-53-0) . . . . . . . . . . . . . . 54 [8.8.3.4 AppAckIndication](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [8.8.3.5 AppRequestIndication](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.8.3.6 AppRequestTimeoutIndication](#page-57-0) . . . . . . . . . . . . 58 [8.8.4 Implementation Data Types](#page-58-1) . . . . . . . . . . . . . . . . . . . 59 [8.8.4.1 J1939Rm\\_AckCode](#page-58-2) . . . . . . . . . . . . . . . . . . 59 [8.8.4.2 J1939Rm\\_ExtIdType](#page-59-1) . . . . . . . . . . . . . . . . . . 60 [8.8.4.3 J1939Rm\\_ExtIdInfoType](#page-59-2) . . . . . . . . . . . . . . . . 60

[9 Sequence diagrams](#page-61-0) 62

6 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[9.1 Reception of Request PG](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.2 Transmission of Acknowledgement PG](#page-61-2) . . . . . . . . . . . . . . . . . . 62 [9.3 Handling of Request for a COM Pdu](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [9.4 Handling of Request for a Diagnostic Pdu](#page-62-1) . . . . . . . . . . . . . . . . 63 [9.5 Transmission of Request PG](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.6 Reception of Acknowledgement PG](#page-63-1) . . . . . . . . . . . . . . . . . . . . 64 [9.7 Monitoring of Request Timeout](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65

[10 Configuration specification](#page-65-0) 66

[A Not Applicable Requirements](#page-102-0) 103

[B Change History of AUTOSAR Traceable Items](#page-103-0) 104

[lease R24-11](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [B.1.1 Added Specification Items in R24-11](#page-103-2) . . . . . . . . . . . . . . 104 [B.1.2 Changed Specification Items in R24-11](#page-103-3) . . . . . . . . . . . . 104 [B.1.3 Deleted Specification Items in R24-11](#page-103-4) . . . . . . . . . . . . . 104

[lease R23-11](#page-103-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [B.2.1 Added Specification Items in R23-11](#page-103-6) . . . . . . . . . . . . . . 104 [B.2.2 Changed Specification Items in R23-11](#page-103-7) . . . . . . . . . . . . 104 [B.2.3 Deleted Specification Items in R23-11](#page-103-8) . . . . . . . . . . . . . 104

[lease R22-11](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [B.3.1 Added Specification Items in R22-11](#page-104-1) . . . . . . . . . . . . . . 105 [B.3.2 Changed Specification Items in R22-11](#page-104-2) . . . . . . . . . . . . 105

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-103-1)

[B.2 Traceable Item History of this Document According to AUTOSAR Re-](#page-103-5)

[B.3 Traceable Item History of this Document According to AUTOSAR Re-](#page-104-0)

7 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[10.1 Containers and configuration parameters](#page-65-1) . . . . . . . . . . . . . . . . . 66 [10.1.1 J1939Rm](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.1.2 J1939RmGeneral](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . 73 [10.1.3 J1939RmConfigSet](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . 78 [10.1.4 J1939RmChannel](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.1.5 J1939RmAckmRxPdu](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . 82 [10.1.6 J1939RmAckmTxPdu](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . 83 [10.1.7 J1939RmRqstRxPdu](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.8 J1939RmRqstTxPdu](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . 85 [10.1.9 J1939RmRqst2RxPdu](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . 87 [10.1.10 J1939RmRqst2TxPdu](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . 88 [10.1.11 J1939RmNode](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 89 [10.1.12 J1939RmUser](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.1.13 J1939RmNmUser](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.1.14 J1939RmDcmUser](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . 92 [10.1.15 J1939RmCddUser](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.1.16 J1939RmRteUser](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . 98 [10.1.17 J1939RmComUser](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [10.1.18 J1939RmComIPdu](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . 99 [10.2 Published Information](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 102

[B.3.3 Deleted Specification Items in R22-11](#page-104-3) . . . . . . . . . . . . . 105

[lease R21-11](#page-104-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [B.4.1 Added Specification Items in R21-11](#page-104-5) . . . . . . . . . . . . . . 105 [B.4.2 Changed Specification Items in R21-11](#page-104-6) . . . . . . . . . . . . 105 [B.4.3 Deleted Specification Items in R21-11](#page-104-7) . . . . . . . . . . . . . 105

[B.4 Traceable Item History of this Document According to AUTOSAR Re-](#page-104-4)

8 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-8-0"></span>**1 Introduction and functional overview**

<span id="page-8-1"></span>**1.1 Request Management according to SAE J1939**

Basic Software module [J1939 Request Manager](#page-10-1).

[rameter group](#page-10-2).

following extensions:

cast [PGs](#page-10-3) by nature.

from multiple ECUs.

a multiplexed message.

<span id="page-8-2"></span>**1.2 J1939 Request Manager BSW Module**

at all.

This specification specifies the functionality, API and the configuration of the AUTOSAR

J1939 defines a special [parameter group](#page-10-2) ([PG](#page-10-3)) called [Request](#page-10-4) ([RQST](#page-10-5), [PGN](#page-10-6) = 0x0EA00), which may be used to request transmission of any other [parameter](#page-10-2) [group](#page-10-2). The [Request](#page-10-4) parameter group just contains the [PGN](#page-10-6) of the requested [pa-](#page-10-2)

Depending on the [destination address](#page-10-7) used by the [Request](#page-10-4) [PG](#page-10-3), the response must be sent directly to the requesting ECU, or to all ECUs. For short parameter

[parameter groups](#page-10-2) the suitable transport protocol mode (BAM or CMDT, see [\[1,](#page-11-2)

Depending on the requested [parameter group](#page-10-2) and the [destination address](#page-10-7) of the [Request](#page-10-4) [PG](#page-10-3), ECUs answer either with the requested [parameter group](#page-10-2), with the special [Acknowledgement](#page-10-9) [parameter group](#page-10-2) ([ACKM](#page-10-10), [PGN](#page-10-6) = 0x0E800), or not

Finally, J1939 defines that the response to a [Request](#page-10-4) will be expected within 1.25s after the [Request](#page-10-4) was sent. The responding node is required to answer within 200ms.

Besides the [Request](#page-10-4) [PG](#page-10-3), J1939 also defines a [Request2](#page-10-11) [PG](#page-10-3) ([RQST2](#page-10-12), [PGN](#page-10-6) = 0x0C900). The behavior of this [PG](#page-10-3) is identical to that of the [Request](#page-10-4) [PG](#page-10-3), with the

• A transmission with the [Transfer](#page-10-13) [PG](#page-10-3) can be requested to provide the same [PG](#page-10-3)

• [Extended identifier bytes](#page-10-14) can be specified to request a defined layout of

The [J1939 Request Manager](#page-10-1) ([J1939Rm](#page-10-15)) handles received and transmitted [Re](#page-10-4)[quest](#page-10-4), [Request2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3). It natively supports handling of incoming requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3) and is configurable to support incoming requests for diagnostic and other J1939 [PGNs](#page-10-6). Unknown incoming requests are

<span id="page-8-3"></span><sup>1</sup>Short [parameter groups](#page-10-2) with [PDU2](#page-10-17) format have no [destination address](#page-10-7), they are broad-

9 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

groups with [PDU1](#page-10-8) format, the [destination address](#page-10-7) is set accordingly[1](#page-8-3)

SWS SAE J1939 Transport Layer] and [\[2,](#page-11-3) SAE J1939-21]) is used.

AUTOSAR CP R24-11

, for large

answered with a negative [Acknowledgement](#page-10-9) [PG](#page-10-3) if they address a specific [destina-](#page-10-7)

The [J1939Rm](#page-10-15) also supports transmission of requests and timeout supervision for the

The terminology of J1939 differs noticeably from the usual AUTOSAR terminology. For consistency reasons, this introduction used the terms of the J1939 specification, while the remainder of this specification will use terms that are more common within

10 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[tion address](#page-10-7).

AUTOSAR:

resulting [PG](#page-10-3) or acknowledgement.

<span id="page-9-0"></span>**1.3 J1939 Terminology**

• 'I-PDU' replaces 'parameter group'

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

<span id="page-10-16"></span><span id="page-10-9"></span>**Description**

<span id="page-10-18"></span>BSW Basic Software (module)

<span id="page-10-33"></span>AC J1939 AddressClaimed [PG](#page-10-3) ([PGN](#page-10-6) = 0x0EE00)

<span id="page-10-10"></span>ACKM J1939 Acknowledgement [PG](#page-10-3) ([PGN](#page-10-6) = 0x0E800)

<span id="page-10-29"></span><span id="page-10-24"></span><span id="page-10-7"></span>not defined by AUTOSAR

<span id="page-10-1"></span>quested via [RQST2](#page-10-12)

<span id="page-10-34"></span>MetaData Meta data transferred alongside a PDU

stack, also known as I-PDU

<span id="page-10-23"></span><span id="page-10-22"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-10-6) PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-10-6)

<span id="page-10-12"></span><span id="page-10-5"></span>RQST J1939 Request [PG](#page-10-3) ([PGN](#page-10-6) = 0x0EA00) RQST2 J1939 Request2 [PG](#page-10-3) ([PGN](#page-10-6) = 0x0C900) RTE AUTOSAR Runtime Environment

<span id="page-10-13"></span>XFER J1939 Transfer [PG](#page-10-3) ([PGN](#page-10-6) = 0x0CA00)

<span id="page-10-15"></span>J1939Rm SAE J1939 Request Manager

<span id="page-10-11"></span><span id="page-10-4"></span><span id="page-10-2"></span>[address](#page-10-7)

<span id="page-10-3"></span>PG Parameter Group

**Abbreviation / Acronym**

<span id="page-10-14"></span>Extended Identifier Bytes

The glossary below includes acronyms and abbreviations relevant to the [J1939 Re-](#page-10-1)

<span id="page-10-30"></span>CDD Complex Driver, any software that interfaces directly with AUTOSAR [BSW](#page-10-18), but is

<span id="page-10-19"></span>PDU Protocol Data Unit, a message transferred between the layers of the AUTOSAR

<span id="page-10-8"></span>PDU1 J1939 PDU Type 1, this kind of [PDUs](#page-10-19) can be sent to a specific [destination](#page-10-7)

11 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-10-17"></span>PDU2 J1939 PDU Type 2, this kind of [PDUs](#page-10-19) is always sent to the whole network

<span id="page-10-6"></span>PGN Parameter Group Number (18 bits, contains [EDP](#page-10-20), [DP](#page-10-21), [PDUF](#page-10-22), [PDUS](#page-10-23))

<span id="page-10-31"></span><span id="page-10-28"></span><span id="page-10-27"></span><span id="page-10-26"></span>SA Source address, the address of the transmitter of a [PG](#page-10-3). SW-C AUTOSAR Software Component (of the Application)

These bytes represent multiplexor values in a multiplexed message which is re-

<span id="page-10-25"></span>DET Default Error Tracer, supports development and runtime error reporting

[quest Manager](#page-10-1) that are not included in the [\[3,](#page-11-4) AUTOSAR Glossary].

ACK J1939 [Acknowledgement](#page-10-9) [PG](#page-10-3) ([ACKM](#page-10-10)) with control byte set to 0

CA Controller Application, role of an ECU tied to one address

<span id="page-10-32"></span>DA Destination address, the address of the receiver of a [PG](#page-10-3).

<span id="page-10-21"></span><span id="page-10-20"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-10-6) EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-10-6)

<span id="page-10-35"></span>NACK J1939 [Acknowledgement](#page-10-9) [PG](#page-10-3) ([ACKM](#page-10-10)) with control byte set to 1

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-4"></span><span id="page-11-3"></span>[2] SAE J1939-21 Data Link Layer

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-6"></span>[5] Layered Software Architecture

<span id="page-11-7"></span>[6] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-11-8"></span>[7] Specification of PDU Router

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-11-11"></span>[10] Specification of Default Error Tracer

<span id="page-11-14"></span>[13] Specification of ECU Configuration

<span id="page-11-15"></span>[14] Specification of CAN Interface

<span id="page-11-12"></span>[11] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-11-13"></span>[12] Complex Driver design and integration guideline

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-11-16"></span>[15] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_RS\_SAEJ1939

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-17"></span>[16] Requirements on BSW Modules for SAE J1939

<span id="page-11-18"></span>[17] General Requirements on Basic Software Modules

12 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[3] Glossary

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-2"></span>[1] Specification of a Transport Layer for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-11-5"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-9"></span>[8] Specification of Network Management for SAE J1939

AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-11-10"></span>[9] Specification of a Diagnostic Communication Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-12-1"></span>[18] Specification of Communication Stack Types

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-12-2"></span>[19] Specification of Standard Types

<span id="page-12-0"></span>**3.2 Related specification**

<span id="page-12-3"></span>[20] System Template

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

General], which is also valid for [SAE J1939 Request Manager](#page-10-1).

quired specification for [SAE J1939 Request Manager](#page-10-1).

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-11-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

The [J1939 Request Manager](#page-10-1) only implements [Request](#page-10-4), [Request2](#page-10-11), and [Ac-](#page-10-9)

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming, and

14 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[knowledgement](#page-10-9) [PGs](#page-10-3). It does not provide support for the [Transfer](#page-10-13) [PG](#page-10-3).

construction vehicles. It is not applicable to passenger cars or light trucks.

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-14-0"></span>**5 Dependencies to other modules**

modules of the [J1939 Request Manager](#page-10-1).

PduR, [DET](#page-10-25), [CDDs](#page-10-30), and the [RTE](#page-10-28).

<span id="page-14-1"></span>**5.1 File structure**

<span id="page-14-2"></span>**5.1.1 Code file structure**

<span id="page-14-3"></span>**5.1.2 Header file structure**

<span id="page-14-5"></span>**[SWS\_J1939Rm\_00114]**

<span id="page-14-4"></span>**[SWS\_J1939Rm\_00111]**

configured.c

configured.c

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-16-1)

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-16-1)

The [\[5,](#page-11-6) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Request Manager](#page-10-1) ([J1939Rm](#page-10-15)) has direct interfaces towards COM ([\[6,](#page-11-7) SWS Communication]), the PDU Router (PduR, [\[7,](#page-11-8) SWS PDU Router]), the J1939 Network Management module (J1939Nm, [\[8,](#page-11-9) SWS SAE J1939 Network Management]), the J1939 Diagnostic Communication Management module ( J1939Dcm, [\[9,](#page-11-10) SWS SAE J1939 Diagnostic Communication Manager]), and the [De](#page-10-24)[fault Error Tracer](#page-10-24) ([DET](#page-10-25), [\[10,](#page-11-11) SWS Default Error Tracer]), and also to application software components ([SW-Cs](#page-10-26)) via the [AUTOSAR Runtime Environment](#page-10-27) ([RTE](#page-10-28), [\[11,](#page-11-12) SWS RTE]) and [Complex Drivers](#page-10-29) ([CDD](#page-10-30), see [\[12,](#page-11-13) CDD Design And Integration Guideline] and [\[13,](#page-11-14) TPS ECU Configuration]). Besides these, there are also indirect dependencies towards the CAN Interface (CanIf, [\[14,](#page-11-15) SWS CAN Interface]) and

the Communication Manager (ComM, [\[15,](#page-11-16) SWS Communication Manager]).

The [J1939 Request Manager](#page-10-1) includes header files of COM, J1939Nm, J1939Dcm,

For details, refer to the section 5.1.6 "Code file structure" of the [\[4,](#page-11-5) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" of the [\[4,](#page-11-5) SWS BSW General], the [J1939 Request Manager](#page-10-1) needs to include the files defined below.

d[J1939Rm](#page-10-15) shall include the header file Com.h if at least one [J1939RmComUser](#page-98-2) is

d[J1939Rm](#page-10-15) shall include the header file J1939Nm.h if at least one [J1939RmNmUser](#page-90-2) is

15 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

d[J1939Rm](#page-10-15) shall include the header file J1939Dcm.h if at least one [J1939RmDcmUser](#page-91-1)

d[J1939Rm](#page-10-15) shall include a header file named <apiServicePrefix>\_J1939Rm.h for

Please note: [Complex driver](#page-10-29) ([CDD](#page-10-30)) APIs use the module prefix configured by the

16 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-15-0"></span>**[SWS\_J1939Rm\_00112]**

<span id="page-15-1"></span>**[SWS\_J1939Rm\_00113]**

is configured.c

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-16-1)

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-16-1)

every configured [J1939RmCddUser](#page-92-1).c

apiServicePrefix of the [CDD](#page-10-30)'s module description file.

[\[SWS\\_J1939Rm\\_00074\]](#page-36-1) [\[SWS\\_J1939Rm\\_00075\]](#page-38-1) [\[SWS\\_J1939Rm\\_00076\]](#page-39-1) [\[SWS\\_J1939Rm\\_00079\]](#page-42-2) [\[SWS\\_J1939Rm\\_00080\]](#page-41-1) [\[SWS\\_J1939Rm\\_00081\]](#page-42-3) [\[SWS\\_J1939Rm\\_00082\]](#page-44-2) [\[SWS\\_J1939Rm\\_00083\]](#page-44-3) [\[SWS\\_J1939Rm\\_00084\]](#page-44-4) [\[SWS\\_J1939Rm\\_00085\]](#page-45-1) [\[SWS\\_J1939Rm\\_00086\]](#page-46-1) [\[SWS\\_J1939Rm\\_00087\]](#page-47-2)

[\[SWS\\_J1939Rm\\_00111\]](#page-14-4) [\[SWS\\_J1939Rm\\_00112\]](#page-15-0) [\[SWS\\_J1939Rm\\_00113\]](#page-15-1) [\[SWS\\_J1939Rm\\_00114\]](#page-14-5)

[\[SWS\\_J1939Rm\\_00011\]](#page-19-3) [\[SWS\\_J1939Rm\\_00033\]](#page-31-3) [\[SWS\\_J1939Rm\\_00040\]](#page-35-1) [\[SWS\\_J1939Rm\\_00041\]](#page-31-4) [\[SWS\\_J1939Rm\\_00067\]](#page-37-2) [\[SWS\\_J1939Rm\\_00068\]](#page-37-3) [\[SWS\\_J1939Rm\\_00069\]](#page-38-2) [\[SWS\\_J1939Rm\\_00070\]](#page-40-2) [\[SWS\\_J1939Rm\\_00071\]](#page-40-3) [\[SWS\\_J1939Rm\\_00096\]](#page-31-5)

[\[SWS\\_J1939Rm\\_00012\]](#page-19-5) [\[SWS\\_J1939Rm\\_00037\]](#page-33-3)

[\[SWS\\_J1939Rm\\_00013\]](#page-19-6) [\[SWS\\_J1939Rm\\_00038\]](#page-34-3)

[\[SWS\\_J1939Rm\\_00002\]](#page-21-2) [\[SWS\\_J1939Rm\\_00003\]](#page-21-3) [\[SWS\\_J1939Rm\\_00007\]](#page-20-2) [\[SWS\\_J1939Rm\\_00008\]](#page-22-2) [\[SWS\\_J1939Rm\\_00063\]](#page-45-2) [\[SWS\\_J1939Rm\\_00100\]](#page-50-3) [\[SWS\\_J1939Rm\\_00107\]](#page-56-1) [\[SWS\\_J1939Rm\\_00115\]](#page-22-3) [\[SWS\\_J1939Rm\\_00116\]](#page-21-4) [\[SWS\\_J1939Rm\\_00122\]](#page-20-3)

[\[SWS\\_J1939Rm\\_00026\]](#page-26-1) [\[SWS\\_J1939Rm\\_00027\]](#page-27-1) [\[SWS\\_J1939Rm\\_00028\]](#page-27-2) [\[SWS\\_J1939Rm\\_00064\]](#page-46-2) [\[SWS\\_J1939Rm\\_00066\]](#page-26-2) [\[SWS\\_J1939Rm\\_00101\]](#page-49-3) [\[SWS\\_J1939Rm\\_00106\]](#page-54-1) [\[SWS\\_J1939Rm\\_00125\]](#page-26-3)

[\[SWS\\_J1939Rm\\_00016\]](#page-24-2) [\[SWS\\_J1939Rm\\_00021\]](#page-25-0) [\[SWS\\_J1939Rm\\_00022\]](#page-25-1) [\[SWS\\_J1939Rm\\_00023\]](#page-25-2) [\[SWS\\_J1939Rm\\_00025\]](#page-26-4) [\[SWS\\_J1939Rm\\_00054\]](#page-36-2) [\[SWS\\_J1939Rm\\_00097\]](#page-48-3) [\[SWS\\_J1939Rm\\_00104\]](#page-52-1) [\[SWS\\_J1939Rm\\_00117\]](#page-24-3) [\[SWS\\_J1939Rm\\_00118\]](#page-25-3)

[\[SWS\\_J1939Rm\\_00008\]](#page-22-2) [\[SWS\\_J1939Rm\\_00009\]](#page-23-0) [\[SWS\\_J1939Rm\\_00018\]](#page-23-1) [\[SWS\\_J1939Rm\\_00019\]](#page-23-2) [\[SWS\\_J1939Rm\\_00020\]](#page-23-3) [\[SWS\\_J1939Rm\\_00056\]](#page-39-2) [\[SWS\\_J1939Rm\\_00098\]](#page-48-4) [\[SWS\\_J1939Rm\\_00103\]](#page-51-1)

[\[SWS\\_J1939Rm\\_00011\]](#page-19-3)

[\[SWS\\_J1939Rm\\_00039\]](#page-34-2)

[\[SWS\\_J1939Rm\\_00073\]](#page-20-1)

[\[SWS\\_J1939Rm\\_00126\]](#page-24-1)

[\[SWS\\_J1939Rm\\_00124\]](#page-24-4)

[\[SWS\\_J1939Rm\\_00123\]](#page-23-4)

The following tables reference the requirements specified in [\[16,](#page-11-17) SRS SAE J1939] and [\[17,](#page-11-18) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-16-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

Modules shall only import the necessary information

Modules shall allow the enabling/ disabling of detection and reporting of

configuration and conditions for

function to read out the version information of a dedicated module

provide an interface for module

provide an interface for module

forward incoming requests to configured destinations

to configured destinations

of request messages

forward incoming acknowledgements

provide an interface for transmission

provide an interface for transmission of acknowledgement messages

5

17 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-16-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_J1939Rm\\_00043\]](#page-43-4) [\[SWS\\_J1939Rm\\_00072\]](#page-19-4)

component that is not required in the ECU shall be configurable at

<span id="page-16-12"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-16-1"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-16-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-16-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-16-11"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-16-2"></span>**[SRS\_J1939\_00012]** The J1939 Request Manager shall

<span id="page-16-3"></span>**[SRS\_J1939\_00013]** The J1939 Request Manager shall

<span id="page-16-7"></span>**[SRS\_J1939\_00014]** The J1939 Request Manager shall

<span id="page-16-9"></span>**[SRS\_J1939\_00015]** The J1939 Request Manager shall

<span id="page-16-10"></span>**[SRS\_J1939\_00016]** The J1939 Request Manager shall

<span id="page-16-8"></span>**[SRS\_J1939\_00017]** The J1939 Request Manager shall

initialization

shutdown

pre-compile-time

development errors.

detecting an error

implementation

not fulfilled by this document.

[\[SWS\\_J1939Rm\\_00017\]](#page-27-3) [\[SWS\\_J1939Rm\\_00024\]](#page-25-4) [\[SWS\\_J1939Rm\\_00029\]](#page-27-4) [\[SWS\\_J1939Rm\\_00030\]](#page-28-1) [\[SWS\\_J1939Rm\\_00055\]](#page-37-4) [\[SWS\\_J1939Rm\\_00065\]](#page-47-3) [\[SWS\\_J1939Rm\\_00099\]](#page-49-4) [\[SWS\\_J1939Rm\\_00102\]](#page-50-4) [\[SWS\\_J1939Rm\\_00105\]](#page-53-1) [\[SWS\\_J1939Rm\\_00108\]](#page-57-1)

[\[SWS\\_J1939Rm\\_00119\]](#page-18-3) [\[SWS\\_J1939Rm\\_00120\]](#page-18-4) [\[SWS\\_J1939Rm\\_00121\]](#page-18-5) [\[SWS\\_J1939Rm\\_00122\]](#page-20-3) [\[SWS\\_J1939Rm\\_00123\]](#page-23-4) [\[SWS\\_J1939Rm\\_00124\]](#page-24-4)

[\[SWS\\_J1939Rm\\_00127\]](#page-28-2) [\[SWS\\_J1939Rm\\_00128\]](#page-28-3)

[\[SWS\\_J1939Rm\\_00125\]](#page-26-3)

[\[SWS\\_J1939Rm\\_00129\]](#page-29-2)

4

**Table 6.1: Requirements Tracing**

18 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Requirement Description Satisfied by**

outgoing requests

support timeout supervision for

route incoming requests and acknowledgements to connected

<span id="page-17-1"></span>**[SRS\_J1939\_00026]** The J1939 Request Manager shall

<span id="page-17-0"></span>**[SRS\_J1939\_00049]** J1939 Modules shall support Meta Data

<span id="page-17-2"></span>**[SRS\_J1939\_00050]** The J1939 Request Manager shall

channels

This chapter defines the behavior of the [J1939 Request Manager](#page-10-1). The API of the

On one side, the [J1939 Request Manager](#page-10-1) is responsible for routing incoming [RQST](#page-10-5) and [RQST2](#page-10-12) [PGs](#page-10-3) to the correct destination, and to provide an infrastructure for sending

On the other side, the [J1939 Request Manager](#page-10-1) also provides an infrastructure to send [RQST](#page-10-5) and [RQST2](#page-10-12) [PGs](#page-10-3), and to supervise timeout of the response(s), including but

The [J1939 Request Manager](#page-10-1) uses meta data items of type CAN\_ID\_32 of the received and transmitted [ACKM](#page-10-10) and [RQST](#page-10-5) [PGs](#page-10-3) to access the [source address](#page-10-31), the

dMeta data items of type CAN\_ID\_32 contain the [source address](#page-10-31) in the fourth

dMeta data items of type CAN\_ID\_32 contain the [destination address](#page-10-7) in the third

dMeta data items of type CAN\_ID\_32 contain the priority in the bits 2-4 of the first

This section contains description of auxiliary functionality of the [J1939 Request](#page-10-1)

19 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

(most significant) byte, where bit 0 is the least significant bit of a byte.c

[destination address](#page-10-7), and the priority which are encoded in the CAN ID.

module is defined in chapter [8,](#page-31-0) while the configuration is defined in chapter [10.](#page-65-0)

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-1"></span>**7.1 Overview**

responding [ACKM](#page-10-10) [PGs](#page-10-3).

not limited to [ACKM](#page-10-10) [PGs](#page-10-3).

<span id="page-18-3"></span>**[SWS\_J1939Rm\_00119]**

(least significant) byte.c

<span id="page-18-4"></span>**[SWS\_J1939Rm\_00120]**

<span id="page-18-5"></span>**[SWS\_J1939Rm\_00121]**

<span id="page-18-2"></span>**7.2 Module Handling**

byte.c

[Manager](#page-10-1).

*Upstream requirements:* [SRS\\_J1939\\_00049](#page-17-0)

*Upstream requirements:* [SRS\\_J1939\\_00049](#page-17-0)

*Upstream requirements:* [SRS\\_J1939\\_00049](#page-17-0)

The [J1939 Request Manager](#page-10-1) is initialized via [J1939Rm\\_Init](#page-33-4), and de-initialized via [J1939Rm\\_DeInit](#page-34-4). Except for [J1939Rm\\_GetVersionInfo](#page-34-5) and [J1939Rm\\_Init](#page-33-4), the API functions of the [J1939 Request Manager](#page-10-1) may only be called after the mod-

dA call to [J1939Rm\\_Init](#page-33-4) initializes all internal variables and sets the [J1939 Re-](#page-10-1)

dA call to [J1939Rm\\_DeInit](#page-34-4) sets the [J1939 Request Manager](#page-10-1) back to the unini-

dWhen [J1939Rm\\_Init](#page-33-4) is called in initialized state, the [J1939 Request Manager](#page-10-1) shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939RM\\_E\\_REINIT](#page-29-3) if development error detection is enabled (see

To be able to measure times, the [J1939 Request Manager](#page-10-1) is triggered cyclically via

dThe [J1939 Request Manager](#page-10-1) shall use the [J1939Rm\\_MainFunction](#page-43-5) for timing

In general, request handling is only active when the ECU is online (see [\[8,](#page-11-9) SWS SAE J1939 Network Management] for details). The exceptions to this rule are received

20 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-19-0"></span>**7.2.1 Initialization**

ule has been properly initialized.

*Upstream requirements:* [SRS\\_J1939\\_00012](#page-16-2)

[quest Manager](#page-10-1) to the initialized state.c

*Upstream requirements:* [SRS\\_J1939\\_00013](#page-16-3)

*Upstream requirements:* [SRS\\_BSW\\_00350,](#page-16-4) [SRS\\_BSW\\_00386](#page-16-5)

<span id="page-19-5"></span>**[SWS\_J1939Rm\_00012]**

<span id="page-19-6"></span>**[SWS\_J1939Rm\_00013]**

<span id="page-19-3"></span>**[SWS\_J1939Rm\_00011]**

[J1939RmDevErrorDetect](#page-73-0)).c

the [J1939Rm\\_MainFunction](#page-43-5).

<span id="page-19-4"></span>**[SWS\_J1939Rm\_00072]**

related purposes.c

<span id="page-19-1"></span>**7.2.2 Timing Related Functionality**

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-16-6)

<span id="page-19-2"></span>**7.3 Communication State Handling**

tialized state.c

and transmitted requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3), which must be possible in all cases. The [J1939 Request Manager](#page-10-1) provides an API that is used by the BSW Mode

dDuring initialization via [J1939Rm\\_Init](#page-33-4), the [J1939 Request Manager](#page-10-1) assumes

**[SWS\_J1939Rm\_00014]** dA call to [J1939Rm\\_SetState](#page-35-2) sets the state of a node's

**[SWS\_J1939Rm\_00015]** dIn the offline state, the [J1939 Request Manager](#page-10-1) only processes requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3), while timeout supervision and ac-

The [J1939 Request Manager](#page-10-1) receives request [PGs](#page-10-3) ([RQST](#page-10-5) and [RQST2](#page-10-12)) via [J1939Rm\\_RxIndication](#page-40-4) from the CAN Interface. The [J1939 Request Man](#page-10-1)[ager](#page-10-1) shall use the meta data item type CAN\_ID\_32 to be able to identify the sender,

dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-10-31), [destination address](#page-10-7), and priority of received

dThe [J1939 Request Manager](#page-10-1) shall only accept requests addressed to the whole network (global [DA](#page-10-32)), or to one of the configured addresses of the ECU (see

Requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3) ([AC](#page-10-33), [PGN](#page-10-6) = 0x0EE00) always go to the J1939 Network Management module. Requests for the DMx [PGs](#page-10-3) (DM01 to DM57) always go to the J1939 Diagnostic Communication Manager, the destination of these

21 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

Manager (BswM) to notify the J1939 communication state.

<span id="page-20-1"></span>**[SWS\_J1939Rm\_00073]**

channel to online or offline.c

<span id="page-20-0"></span>**7.4 Reception of Requests**

<span id="page-20-3"></span>**[SWS\_J1939Rm\_00122]**

<span id="page-20-2"></span>**[SWS\_J1939Rm\_00007]**

[J1939RmNmNodeRef](#page-89-0)).c

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

request [PGs](#page-10-3).c

*Upstream requirements:* [SRS\\_J1939\\_00012](#page-16-2)

the offline state for all nodes on all channels.c

knowledgement handling are completely disabled.c

the [destination address](#page-10-7), and the priority of the request.

*Upstream requirements:* [SRS\\_J1939\\_00014,](#page-16-7) [SRS\\_J1939\\_00049](#page-17-0)

and other [PGNs](#page-10-6) is configured via [J1939RmUserRequestPGN](#page-92-2).

Besides forwarding to the J1939 Network Management module, the J1939 Diagnostic Communication Manager, and [CDDs](#page-10-30), the [J1939 Request Manager](#page-10-1)

Forwarding to other [BSW](#page-10-18) modules is done via the generic callout function [User\\_Re](#page-45-3)[questIndication](#page-45-3). Forwarding to [SW-C](#page-10-26) uses a dedicated service port function with

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is configured via [J1939RmUserRequestPGN](#page-92-2) to trigger either the J1939 Diagnostic Communication Manager or a [CDD](#page-10-30), the [J1939 Request Manager](#page-10-1) shall call the corresponding [User\\_RequestIndica-](#page-45-3)

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is [AddressClaimed](#page-10-16) ([AC](#page-10-33), 0x0EE00), the [J1939](#page-10-1)

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is configured via [J1939RmUserRequestPGN](#page-98-3) to be forwarded to the [RTE](#page-10-28), the [J1939 Request Manager](#page-10-1) shall call the corresponding

If COM is configured as destination for the request of a certain [PGN](#page-10-6), the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) will prepare the [MetaData](#page-10-34), and request COM to send the [PDU](#page-10-19) with the [MetaData](#page-10-34) provided via Com\_TriggerIPDUSendWithMetaData. This sequence

22 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[Request Manager](#page-10-1) shall call J1939Nm\_RequestIndication.c

can also forward requests to [SW-Cs](#page-10-26), and trigger COM to send requested [PGs](#page-10-3).

the same signature as the [User\\_RequestIndication](#page-45-3).

<span id="page-21-0"></span>**7.4.1 Request Forwarding**

<span id="page-21-2"></span>**[SWS\_J1939Rm\_00002]**

<span id="page-21-4"></span>**[SWS\_J1939Rm\_00116]**

<span id="page-21-3"></span>**[SWS\_J1939Rm\_00003]**

service port function.c

is shown in Figure [9.3.](#page-62-2)

[tion](#page-45-3).c

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

<span id="page-21-1"></span>**7.4.2 Request Handling via COM**

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is configured via [J1939RmComIPduPGN](#page-101-1) to be handled via COM, and when the [extended identifier bytes](#page-10-14) of an [RQST2](#page-10-12) match the multiplexor values of a multiplexed message, the [J1939 Request Man](#page-10-1)[ager](#page-10-1) shall prepare the [MetaData](#page-10-34) from the given information and provide it to COM via Com\_TriggerIPDUSendWithMetaData together with the PduId of the transmitted

The [J1939 Request Manager](#page-10-1) shall respond to requests for unknown [PGNs](#page-10-6) with a [NACK](#page-10-35), but only when the request was sent to a specific [destination address](#page-10-7).

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) or the requested [extended identifier](#page-10-14) [bytes](#page-10-14) are not configured, and the [destination address](#page-10-7) is not the broadcast address, the [J1939 Request Manager](#page-10-1) shall call PduR\_J1939RmTransmit to send a

For unknown [PGNs](#page-10-6), the [J1939 Request Manager](#page-10-1) transmits a negative acknowledgement by itself (see section [7.4.3](#page-22-0) above). Modules that receive requests from the [J1939 Request Manager](#page-10-1) may use the API [J1939Rm\\_SendAck](#page-39-3) to transmit the acknowledgement variants defined by the J1939 standard (see section 5.4.4 in [\[2,](#page-11-3) SAE

The [Acknowledgement](#page-10-9) [PG](#page-10-3) is supposed to have a fixed [destination address](#page-10-7) (0xFF), configured via CanIfTxPduCanId in the CAN Interface. The [J1939 Re](#page-10-1)[quest Manager](#page-10-1) shall use the meta data item type CAN\_ID\_32 so that it can modify

23 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-22-3"></span>**[SWS\_J1939Rm\_00115]**

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

<span id="page-22-0"></span>**7.4.3 Request of Unknown PGNs**

negative acknowledgement ([NACK](#page-10-35)).c

the priority and [source address](#page-10-31).

<span id="page-22-2"></span>**[SWS\_J1939Rm\_00008]**

J1939-21]).

COM [I-PDU](#page-10-19) referenced by [J1939RmComIPduRef](#page-101-2).c

*Upstream requirements:* [SRS\\_J1939\\_00014,](#page-16-7) [SRS\\_J1939\\_00017](#page-16-8)

<span id="page-22-1"></span>**7.5 Transmission of Acknowledgements**

dWhen a [BSW](#page-10-18) module, a [CDD](#page-10-30), or an [SW-C](#page-10-26) (via service port and [RTE](#page-10-28)) calls [J1939Rm\\_-](#page-39-3) [SendAck](#page-39-3), the [J1939 Request Manager](#page-10-1) shall call PduR\_J1939RmTransmit to

dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-10-31) and priority of transmitted [Acknowledgement](#page-10-9) [PGs](#page-10-3).c

There is only one [I-PDU](#page-10-19) available to send [Acknowledgement](#page-10-9) [PGs](#page-10-3). Still, it must be ensured, that no [Acknowledgement](#page-10-9) [PG](#page-10-3) is lost, even when a new transmission is initiated while this [I-PDU](#page-10-19) is already occupied by another transmission. To achieve this,

dTransmission requests for the [Acknowledgement](#page-10-9) [PG](#page-10-3) shall be queued when a previous transmission of this [PG](#page-10-3) is still pending. The size of this queue is determined by

dThe [J1939 Request Manager](#page-10-1) shall use the [J1939Rm\\_TxConfirmation](#page-41-2) with result E\_OK of the associated [I-PDU](#page-10-19) to trigger transmission of pending [Acknowledge-](#page-10-9)

dIf the [J1939Rm\\_TxConfirmation](#page-41-2) is called with result E\_NOT\_OK, the [J1939 Re-](#page-10-1)

The acknowledgement type (Control byte), the [extended identifier bytes](#page-10-14), and the Address parameter of the [Acknowledgement](#page-10-9) [PG](#page-10-3) are set according to the arguments of the [J1939Rm\\_SendAck](#page-39-3) function. The [destination address](#page-10-7) is always

24 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[quest Manager](#page-10-1) shall flush the [Acknowledgement](#page-10-9) [PG](#page-10-3) queue.c

the global address, as defined in [\[2,](#page-11-3) SAE J1939-21].

the [J1939 Request Manager](#page-10-1) needs to queue [Acknowledgement](#page-10-9) [PGs](#page-10-3).

<span id="page-23-0"></span>**[SWS\_J1939Rm\_00009]**

<span id="page-23-4"></span>**[SWS\_J1939Rm\_00123]**

<span id="page-23-1"></span>**[SWS\_J1939Rm\_00018]**

[J1939RmAckQueueSize](#page-79-1).c

<span id="page-23-2"></span>**[SWS\_J1939Rm\_00019]**

<span id="page-23-3"></span>**[SWS\_J1939Rm\_00020]**

[ment](#page-10-9) [PGs](#page-10-3).c

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

send the required acknowledgement.c

*Upstream requirements:* [SRS\\_J1939\\_00017,](#page-16-8) [SRS\\_J1939\\_00049](#page-17-0)

dWhen an acknowledgement is sent, it shall also be handled internally as if it was

As stated in section [7.1,](#page-18-1) the [J1939 Request Manager](#page-10-1) also supports transmission of requests, reception of responding acknowledgements, and timeout supervision for

To trigger the transmission of a request, the [J1939 Request Manager](#page-10-1) provides the

The [J1939 Request Manager](#page-10-1) shall use the meta data item type CAN\_ID\_32 to be able to set the priority and the source and [destination address](#page-10-7) freely. The CAN Interface must be configured such that the [PDUF](#page-10-22) and data page bits are fixed, while

dWhen a [BSW](#page-10-18) module, a [CDD](#page-10-30), or an [SW-C](#page-10-26) (via service port and [RTE](#page-10-28)) calls [J1939Rm\\_-](#page-36-3) [SendRequest](#page-36-3), the [J1939 Request Manager](#page-10-1) shall call PduR\_J1939RmTransmit

dWhen no [extended identifier bytes](#page-10-14) are provided with [J1939Rm\\_-](#page-36-3) [SendRequest](#page-36-3), J1939Rm shall send an [RQST](#page-10-5) [PG](#page-10-3). When one or more extended

dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-10-31), [destination address](#page-10-7), and priority of transmitted

There is only one [I-PDU](#page-10-19) available to send [Request](#page-10-4) [PGs](#page-10-3), and one for [Request2](#page-10-11) [PGs](#page-10-3). Still, it must be ensured that no request [PG](#page-10-3) is lost, even when a new transmission is initiated while this [I-PDU](#page-10-19) is already occupied by another transmission. To achieve this,

25 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

received via [J1939Rm\\_RxIndication](#page-40-4) on the same channel.c

<span id="page-24-1"></span>**[SWS\_J1939Rm\_00126]**

the responses.

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

<span id="page-24-0"></span>**7.6 Transmission of Requests**

the remaining bits of the CAN ID are variable.

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

identifier bytes are provided, an [RQST2](#page-10-12) [PG](#page-10-3) shall be sent.c

*Upstream requirements:* [SRS\\_J1939\\_00016,](#page-16-10) [SRS\\_J1939\\_00049](#page-17-0)

the [J1939 Request Manager](#page-10-1) needs to queue request [PGs](#page-10-3).

API [J1939Rm\\_SendRequest](#page-36-3).

<span id="page-24-2"></span>**[SWS\_J1939Rm\_00016]**

to send the request.c

<span id="page-24-3"></span>**[SWS\_J1939Rm\_00117]**

<span id="page-24-4"></span>**[SWS\_J1939Rm\_00124]**

[Request](#page-10-4) and [Request2](#page-10-11) [PGs](#page-10-3).c

dTransmission requests for the [Request](#page-10-4) [PG](#page-10-3) shall be queued when a previous transmission of this [PG](#page-10-3) is still pending. The size of this queue is determined by

dTransmission requests for the [Request2](#page-10-11) [PG](#page-10-3) shall be queued when a previous transmission of this [PG](#page-10-3) is still pending. The size of this queue is determined by

dThe [J1939 Request Manager](#page-10-1) shall use the [J1939Rm\\_TxConfirmation](#page-41-2) with result E\_OK of the associated [I-PDU](#page-10-19) to trigger transmission of pending [Request](#page-10-4) and

dIf the [J1939Rm\\_TxConfirmation](#page-41-2) is called with result E\_NOT\_OK, the [J1939 Re-](#page-10-1)

To be able to do timeout supervision, the [J1939 Request Manager](#page-10-1) needs to remember the initiator, the [destination address](#page-10-7), [extended identifier](#page-10-14)

dWhen [J1939Rm\\_SendRequest](#page-36-3) is called with the parameter checkTimeout set to TRUE and a [destination address](#page-10-7) that is not the broadcast address (0xFF), and timeout handling is enabled for the caller via [J1939RmUserTimeoutSupervision](#page-98-4): The [J1939 Request Manager](#page-10-1) shall store (separately for each node) the calling module's user ID, the [PGN](#page-10-6), [extended identifier bytes](#page-10-14), the [source address](#page-10-31),

Finally, requests to the global address must also be handled internally as described in

26 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[quest Manager](#page-10-1) shall flush the corresponding request [PG](#page-10-3) queue.c

<span id="page-25-0"></span>**[SWS\_J1939Rm\_00021]**

<span id="page-25-3"></span>**[SWS\_J1939Rm\_00118]**

<span id="page-25-1"></span>**[SWS\_J1939Rm\_00022]**

<span id="page-25-2"></span>**[SWS\_J1939Rm\_00023]**

<span id="page-25-4"></span>**[SWS\_J1939Rm\_00024]**

section [7.4.](#page-20-0)

[Request2](#page-10-11) [PGs](#page-10-3).c

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

[bytes](#page-10-14), and the [PGN](#page-10-6) of the request.

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

and the [destination address](#page-10-7) of the request.c

[J1939RmRequestQueueSize](#page-79-2).c

[J1939RmRequest2QueueSize](#page-79-0).c

dWhen a request is sent with the global [destination address](#page-10-7), it shall also be handled internally as if it was received via [J1939Rm\\_RxIndication](#page-40-4) on the same

The [J1939 Request Manager](#page-10-1) receives [Acknowledgement](#page-10-9) [PGs](#page-10-3) ([ACKM](#page-10-10)) via [J1939Rm\\_RxIndication](#page-40-4) from the CAN Interface. The [J1939 Request Manager](#page-10-1) shall use the meta data item type CAN\_ID\_32 to be able to identify the priority and the

dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-10-31) and priority of received [Acknowledgement](#page-10-9) [PGs](#page-10-3).c

dThe [J1939 Request Manager](#page-10-1) shall only accept acknowledgements where the AddressAcknowledged is set to one of the configured addresses of the ECU (see

The scheduling of received [Acknowledgement](#page-10-9) [PGs](#page-10-3) is configured similarly to the Request [PG](#page-10-3), see section [7.4.1,](#page-21-0) but the destinations are restricted to [CDD](#page-10-30) and Application, because the J1939Nm and the J1939Dcm currently do not need to request any infor-

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of an acknowledgement which matches a pending request (acknowledged [PGN](#page-10-6), [source address](#page-10-31), acknowledged address), the [J1939 Request Manager](#page-10-1) shall call the [User\\_AckIndication](#page-46-3) or the service port function corresponding to the

27 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-26-4"></span>**[SWS\_J1939Rm\_00025]**

channel.c

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

<span id="page-26-0"></span>**7.7 Reception of Acknowledgements**

*Upstream requirements:* [SRS\\_J1939\\_00015,](#page-16-9) [SRS\\_J1939\\_00049](#page-17-0)

sender of the acknowledgement.

<span id="page-26-3"></span>**[SWS\_J1939Rm\_00125]**

<span id="page-26-1"></span>**[SWS\_J1939Rm\_00026]**

[J1939RmNmNodeRef](#page-89-0)).c

mation from other ECUs.

<span id="page-26-2"></span>**[SWS\_J1939Rm\_00066]**

stored user ID.c

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged [PGN](#page-10-6) is configured via [J1939RmUserAckPGN](#page-93-0) to trigger a [CDD](#page-10-30), the [J1939 Re-](#page-10-1)

dWhen [J1939Rm\\_RxIndication](#page-40-4) is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged [PGN](#page-10-6) is configured via [J1939RmUserAckPGN](#page-97-1) to be forwarded to the [RTE](#page-10-28), the

The SAE J1939 specification [\[2,](#page-11-3) SAE J1939-21] defines a maximum delay of 200ms for the answer to a request. This delay is not supervised by the [J1939 Request](#page-10-1) [Manager](#page-10-1). On the other hand, the timeout of 1.25s for the reception of the answer to a request will be supervised by the [J1939 Request Manager](#page-10-1), if configured accordingly via [J1939RmUserTimeoutSupervision](#page-98-4). In that case, when the request is transmitted, the timer is started and the request data is stored as described in

dIf timeout supervision is enabled for the caller of [J1939Rm\\_SendRequest](#page-36-3) via [J1939RmUserTimeoutSupervision](#page-98-4), and the parameter checkTimeout is TRUE, and the [destination address](#page-10-7) is not the broadcast address (0xFF): The [J1939](#page-10-1)

dWhen an acknowledgement matching the request is received, when [J1939Rm\\_-](#page-42-0) [CheckReceivedComIPdu](#page-42-0) is called which matches the request, or when a [CDD](#page-10-30) or an application [SW-C](#page-10-26) calls [J1939Rm\\_CancelRequestTimeout](#page-37-0), the timeout supervision

28 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939 Request Manager](#page-10-1) shall call the corresponding service port function.c

[quest Manager](#page-10-1) shall call the corresponding [User\\_AckIndication](#page-46-3).c

<span id="page-27-1"></span>**[SWS\_J1939Rm\_00027]**

<span id="page-27-2"></span>**[SWS\_J1939Rm\_00028]**

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

<span id="page-27-0"></span>**7.8 Timeout Supervision**

[\[SWS\\_J1939Rm\\_00024\]](#page-25-4).

<span id="page-27-3"></span>**[SWS\_J1939Rm\_00017]**

<span id="page-27-4"></span>**[SWS\_J1939Rm\_00029]**

of the request is stopped.c

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

[Request Manager](#page-10-1) shall start timeout supervision.c

dIf the timeout supervision for a request reaches 1.25s, the [J1939 Request Man](#page-10-1)[ager](#page-10-1) shall call the [User\\_RequestTimeoutIndication](#page-47-4) corresponding to the userId

Depending on the configuration of J1939NmSharedAddressSpace and J1939NmExternalNodeGatewayedChannelRef referring to J1939NmChannels that reference the same ComMChannels as the [J1939RmChannel](#page-78-1)s, the [Re](#page-10-4)[quest](#page-10-4), [Request2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3) need to be routed from one

dIf [J1939RmGatewaySupport](#page-74-0) is enabled, and a [J1939RmChannel](#page-78-1) is linked to another [J1939RmChannel](#page-78-1) via a J1939NmSharedAddressSpace: All [Request](#page-10-4), [Re](#page-10-11)[quest2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3) that are received on the first [J1939RmChannel](#page-78-1)

Note: The complete path between two [J1939RmChannel](#page-78-1)s linked via a

[J1939RmChannel](#page-78-1) → [J1939RmComMNetworkHandleRef](#page-80-0) → ComM-Channel ← J1939NmComMNetworkHandleRef ← J1939NmChannel ← J1939NmSharedChannelRef ← J1939NmSharedAddressSpace → J1939NmSharedChannelRef → J1939NmChannel →

dIf [J1939RmGatewaySupport](#page-74-0) is enabled, and a [J1939RmChannel](#page-78-1) is referenced by another [J1939RmChannel](#page-78-1) via a J1939NmExternalNodeGatewayedChannelRef: All [Request](#page-10-4), [Request2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3) that are received on the first

Note: The complete path between two [J1939RmChannel](#page-78-1)s linked via a

29 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939NmComMNetworkHandleRef → ComMChannel ←

[J1939RmChannel](#page-78-1) shall be forwarded to the second [J1939RmChannel](#page-78-1).c

<span id="page-28-1"></span>**[SWS\_J1939Rm\_00030]**

[J1939RmChannel](#page-78-1) to another.

*Upstream requirements:* [SRS\\_J1939\\_00050](#page-17-2)

J1939NmSharedAddressSpace is:

*Upstream requirements:* [SRS\\_J1939\\_00050](#page-17-2)

shall be forwarded to the second [J1939RmChannel](#page-78-1).c

[J1939RmComMNetworkHandleRef](#page-80-0) ← [J1939RmChannel](#page-78-1)

J1939NmExternalNodeGatewayedChannelRef is:

<span id="page-28-2"></span>**[SWS\_J1939Rm\_00127]**

<span id="page-28-3"></span>**[SWS\_J1939Rm\_00128]**

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

parameter of the initial [J1939Rm\\_SendRequest](#page-36-3).c

<span id="page-28-0"></span>**7.9 Routing of Requests and Acknowledgements**

[J1939RmChannel](#page-78-1) → [J1939RmComMNetworkHandleRef](#page-80-0) → ComMChannel ← J1939NmComMNetworkHandleRef ← J1939NmChannel ← J1939NmExternalNodeGatewayedChannelRef ← J1939NmExternalNode → J1939NmExternalNodeChannelRef → J1939NmChannel

d[Request](#page-10-4) and [Request2](#page-10-11) [PGs](#page-10-3) shall only be forwarded if the [destination address](#page-10-7) of the [PG](#page-10-3) is the global address (0xFF) or a [destination address](#page-10-7) that does not correspond to any J1939NmNodePreferredAddress referenced by a [J1939RmNode](#page-88-1)

The section 7.2 "Error Handling" of the [\[4,](#page-11-5) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme

Based on this foundation, this section specifies particular errors arranged in the re-

**[SWS\_J1939Rm\_00031] Definiton of development errors in module J1939Rm** d

*Type of error Related error code Error value*

The Init API was called twice J1939RM\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939RM\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID J1939RM\_E\_INVALID\_PDU\_SDU\_ID 0x11

An API was called with an illegal user ID J1939RM\_E\_INVALID\_USER 0x14 An API was called with an unknown or illegal PGN J1939RM\_E\_INVALID\_PGN 0x15 An API was called with an illegal priority J1939RM\_E\_INVALID\_PRIO 0x16

<span id="page-29-11"></span><span id="page-29-10"></span><span id="page-29-9"></span><span id="page-29-8"></span>5

30 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-29-3"></span>J1939RM\_E\_UNINIT 0x01

<span id="page-29-7"></span><span id="page-29-4"></span>J1939RM\_E\_INIT\_FAILED 0x03

<span id="page-29-6"></span><span id="page-29-5"></span>J1939RM\_E\_INVALID\_NETWORK\_ID 0x12

J1939RM\_E\_INVALID\_STATE 0x13

that references the [J1939RmChannel](#page-78-1) on which the [PG](#page-10-3) was received.c

consisting of five error types which may occur in [BSW](#page-10-18) modules.

→ J1939NmComMNetworkHandleRef → ComMChannel ←

[J1939RmComMNetworkHandleRef](#page-80-0) ← [J1939RmChannel](#page-78-1)

<span id="page-29-2"></span>**[SWS\_J1939Rm\_00129]**

*Upstream requirements:* [SRS\\_J1939\\_00050](#page-17-2)

<span id="page-29-0"></span>**7.10 Error Classification**

spective subsections below.

<span id="page-29-1"></span>**7.10.1 Development Errors**

An API was called while the module was

J1939Rm\_Init was called with an invalid

An API service was called with wrong network

The API J1939Rm\_SetState was called with a

uninitialized

handle

wrong state

configuration pointer

<span id="page-30-7"></span><span id="page-30-6"></span><span id="page-30-5"></span><span id="page-30-4"></span><span id="page-30-3"></span>J1939RM\_E\_INVALID\_EXTID\_INFO 0x1b

4 *Type of error Related error code Error value* An API was called with an illegal node address J1939RM\_E\_INVALID\_ADDRESS 0x17 An API was called with an illegal Boolean option J1939RM\_E\_INVALID\_OPTION 0x18 An API was called with an illegal AckCode J1939RM\_E\_INVALID\_ACK\_CODE 0x19 An API was called with an illegal node ID J1939RM\_E\_INVALID\_NODE\_ID 0x1a

31 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

An API was called with invalid extended identifier

Runtime errors have not yet been classified.

<span id="page-30-0"></span>**7.10.2 Runtime Errors**

<span id="page-30-1"></span>**7.10.3 Production Errors**

There are no production errors.

<span id="page-30-2"></span>**7.10.4 Extended Production Errors**

There are no extended production errors.

bytes

c

The [J1939 Request Manager](#page-10-1) performs parameter checks for all called APIs. It reports the development error [J1939RM\\_E\\_PARAM\\_POINTER](#page-29-4) when a call provides a NULL pointer, [J1939RM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-29-5) when a check of a [PDU](#page-10-19) ID fails, [J1939RM\\_E\\_INVALID\\_NETWORK\\_ID](#page-29-6) when a check of a network handle fails, and

[J1939RM\\_E\\_PARAM\\_POINTER](#page-29-4) shall be reported as specified in [\[4,](#page-11-5) SWS BSW Gen-

dIf development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the [J1939](#page-10-1) [Request Manager](#page-10-1) shall check PduIdType parameters ([PDU](#page-10-19) IDs) of its API functions against the configured IDs, and shall report the development error [J1939RM\\_E\\_IN-](#page-29-5)

dIf development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the [J1939](#page-10-1) [Request Manager](#page-10-1) shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of ComM, and shall report the development error [J1939RM\\_E\\_INVALID\\_NETWORK\\_ID](#page-29-6) when an unknown handle is

dIf development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the [J1939](#page-10-1) [Request Manager](#page-10-1) shall check node handle parameters of its API functions against the node handles of J1939Nm referenced via [J1939RmNmNodeRef](#page-89-0), and shall report the development error [J1939RM\\_E\\_INVALID\\_NODE\\_ID](#page-30-3) when an unknown handle is

In this section, all types used by the [J1939 Request Manager](#page-10-1) are listed together

32 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939RM\\_E\\_INVALID\\_NODE\\_ID](#page-30-3) when a check of a node handle fails.

[VALID\\_PDU\\_SDU\\_ID](#page-29-5) when an unknown ID is provided by the call.c

<span id="page-31-0"></span>**8 API specification**

eral] by [SWS\_BSW\_00212].

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

<span id="page-31-3"></span>**[SWS\_J1939Rm\_00033]**

<span id="page-31-4"></span>**[SWS\_J1939Rm\_00041]**

provided by the call.c

provided by the call.c

<span id="page-31-2"></span>**8.2 Imported types**

with the defining module:

<span id="page-31-5"></span>**[SWS\_J1939Rm\_00096]**

<span id="page-31-1"></span>**8.1 API Parameter Checking**

**[SWS\_J1939Rm\_00035] Definition of imported datatypes of module J1939Rm** d

The types that are declared in ComStack\_Types.h are defined in [\[18,](#page-12-1) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[19,](#page-12-2)

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Std\_Types.h Std\_VersionInfoType

**[SWS\_J1939Rm\_00036] Definition of datatype J1939Rm\_ConfigType** d

*Description* This is the base type for the configuration of the J1939 Request Manager.

A pointer to an instance of this structure will be used in the initialization of the J1939 Request

The content of this structure is defined in chapter 10 Configuration specification.

33 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

Comtype

SWS Standard Types].

<span id="page-32-0"></span>**8.3 Type definitions**

*Kind* Structure

*Available via* J1939Rm.h

*Elements*

c

<span id="page-32-1"></span>**8.3.1 J1939Rm\_ConfigType**

*Name* J1939Rm\_ConfigType

<span id="page-32-2"></span>implementation specific *Type* –

Manager.

*Comment* –

c

<span id="page-33-0"></span>**8.3.2 J1939Rm\_StateType**

*Name* J1939Rm\_StateType

*Kind* Enumeration

*Available via* J1939Rm.h

<span id="page-33-1"></span>**8.4 Function definitions**

*Upstream requirements:* [SRS\\_J1939\\_00012](#page-16-2)

*Syntax* void J1939Rm\_Init (

)

*Service Name* J1939Rm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Rm.h

See section [7.2.1](#page-19-0) for details.

See section [8.1](#page-31-1) for parameter checks.

<span id="page-33-2"></span>**8.4.1 J1939Rm\_Init**

c

d

c

**[SWS\_J1939Rm\_00049] Definition of datatype J1939Rm\_StateType** d

<span id="page-33-5"></span>J1939RM\_STATE\_ONLINE 0x01 Normal communication

*Range* J1939RM\_STATE\_OFFLINE 0x00 Only Request for AC

This is a list of functions provided for upper layer modules.

<span id="page-33-3"></span>**[SWS\_J1939Rm\_00037] Definition of API function J1939Rm\_Init**

<span id="page-33-4"></span>[const J1939Rm\\_ConfigType\\*](#page-32-2) configPtr

34 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Request Manager.

*Description* This type represents the communication state of the J1939 Request Manager.

[J1939RM\\_E\\_INIT\\_FAILED](#page-29-7) shall be reported as specified in [\[4,](#page-11-5) SWS BSW General]

<span id="page-34-3"></span>**[SWS\_J1939Rm\_00038] Definition of API function J1939Rm\_DeInit**

*Description* This function resets the J1939 Request Manager to the uninitialized state.

<span id="page-34-2"></span>**[SWS\_J1939Rm\_00039] Definition of API function J1939Rm\_GetVersionInfo**

<span id="page-34-5"></span>Std\_VersionInfoType\* versionInfo

5

35 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

by [SWS\_BSW\_00050].

<span id="page-34-0"></span>**8.4.2 J1939Rm\_DeInit**

d

c

d

*Upstream requirements:* [SRS\\_J1939\\_00013](#page-16-3)

*Syntax* void J1939Rm\_DeInit (

<span id="page-34-4"></span>void )

*Service Name* J1939Rm\_DeInit

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* J1939Rm.h

See section [7.2.1](#page-19-0) for details.

<span id="page-34-1"></span>**8.4.3 J1939Rm\_GetVersionInfo**

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-16-11)

*Service Name* J1939Rm\_GetVersionInfo

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* void J1939Rm\_GetVersionInfo (

4 *Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See section 8.3.4 "Get Version Information" of [\[4,](#page-11-5) SWS BSW General] for details. The module ID of the [SAE J1939 Request Manager](#page-10-1) is also defined in [\[4,](#page-11-5) SWS BSW

**[SWS\_J1939Rm\_00048] Definition of API function J1939Rm\_SetState** d

channel Channel for which the state shall be changed. node Node for which the state shall be changed.

<span id="page-35-3"></span>newState New state the J1939Rm shall enter, see definition of J1939Rm\_ StateType for available states.

> E\_NOT\_OK: Communication state was not changed due to wrong value in NewState or wrong initialization state of the module.

<span id="page-35-2"></span>NetworkHandleType channel,

[J1939Rm\\_StateType](#page-33-5) newState

*Return value* Std\_ReturnType E\_OK: New communication state was set

*Description* Changes the communication state of J1939Rm to offline (only Request for AC supported) or

dThe [J1939 Request Manager](#page-10-1) shall reject the state change by returning E\_NOT\_OK when the [newState](#page-35-3) is not in the valid range. If development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the development error [J1939RM\\_E\\_IN-](#page-29-8)

36 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Return value* None

c

General].

*Available via* J1939Rm.h

See section [8.1](#page-31-1) for parameter checks.

*Service Name* J1939Rm\_SetState

)

online.

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

[VALID\\_STATE](#page-29-8) shall be reported.c

*Syntax* Std\_ReturnType J1939Rm\_SetState (

uint8 node,

<span id="page-35-0"></span>**8.4.4 J1939Rm\_SetState**

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

<span id="page-35-1"></span>**[SWS\_J1939Rm\_00040]**

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Description* Returns the version information of this module.

See section [7.2.1](#page-19-0) for error handling and section [8.1](#page-31-1) for parameter checks.

<span id="page-36-2"></span>**[SWS\_J1939Rm\_00054] Definition of API function J1939Rm\_SendRequest**

[const J1939Rm\\_ExtIdInfoType\\*](#page-59-3) extIdInfo,

<span id="page-36-8"></span>userId Identification of the calling module.

<span id="page-36-4"></span>requestedPgn PGN of the requested PG.

<span id="page-36-7"></span><span id="page-36-6"></span>priority Priority of the Request PG.

dThe [J1939Rm\\_SendRequest](#page-36-3) API function shall only be available if

37 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Return value* Std\_ReturnType E\_OK: Transmission request is accepted

*Description* Requests transmission of a Request or Request2 PG.

[J1939RmUserSendRequest](#page-96-0) is set for at least one user.c

channel Channel on which the request shall be sent.

<span id="page-36-5"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided. destAddress Address of the destination node or 0xFF for broadcast.

<span id="page-36-9"></span>checkTimeout TRUE: Timeout supervision will be performed FALSE: No timeout supervision will be started

E\_NOT\_OK: Transmission request is not accepted

<span id="page-36-0"></span>**8.4.5 J1939Rm\_SendRequest**

d

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Service Name* J1939Rm\_SendRequest

)

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

<span id="page-36-1"></span>**[SWS\_J1939Rm\_00074]**

See section [7.6](#page-24-0) for details.

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType J1939Rm\_SendRequest ( uint8 userId,

> <span id="page-36-3"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 destAddress, uint8 priority, boolean checkTimeout

dThe [J1939 Request Manager](#page-10-1) shall reject transmission of a request by returning E\_NOT\_OK when the [requestedPgn](#page-36-4), the [extIdType](#page-59-4) element within the [ex](#page-36-5)[tIdInfo](#page-36-5), the [destAddress](#page-36-6), or the [priority](#page-36-7) are not in the valid range, or when the [userId](#page-36-8) is not one of the configured user IDs (see [J1939RmUserId](#page-94-0)), or when [checkTimeout](#page-36-9) is true but timeout handling is disabled for the calling module (see [J1939RmUserTimeoutSupervision](#page-96-1)). If development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the corresponding development error shall be reported: [J1939RM\\_E\\_INVALID\\_USER](#page-29-9) for [userId](#page-36-8), [J1939RM\\_E\\_INVALID\\_EXTID\\_-](#page-30-4) [INFO](#page-30-4) for [extIdInfo](#page-36-5), [J1939RM\\_E\\_INVALID\\_PGN](#page-29-10) for [requestedPgn](#page-36-4), [J1939RM\\_-](#page-29-11) [E\\_INVALID\\_PRIO](#page-29-11) for [priority](#page-36-7), [J1939RM\\_E\\_INVALID\\_ADDRESS](#page-30-5) for [destAd-](#page-36-6)

dThe [J1939 Request Manager](#page-10-1) shall reject transmission of a request by returning

See section [7.2.1](#page-19-0) for further error handling and section [8.1](#page-31-1) for further parameter

<span id="page-37-4"></span>**[SWS\_J1939Rm\_00055] Definition of API function J1939Rm\_CancelRequest**

E\_NOT\_OK when another request is pending and the request queue is full.c

[dress](#page-36-6), and [J1939RM\\_E\\_INVALID\\_OPTION](#page-30-6) for [checkTimeout](#page-36-9).c

<span id="page-37-2"></span>**[SWS\_J1939Rm\_00067]**

<span id="page-37-3"></span>**[SWS\_J1939Rm\_00068]**

checks.

**Timeout**

d

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

<span id="page-37-1"></span>**8.4.6 J1939Rm\_CancelRequestTimeout**

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Service Name* J1939Rm\_CancelRequestTimeout

)

*Service ID [hex]* 0x08

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType J1939Rm\_CancelRequestTimeout ( uint8 userId,

uint8 destAddress

*Parameters (in)* userId Identification of the calling module.

<span id="page-37-0"></span>NetworkHandleType channel, uint32 requestedPgn,

[const J1939Rm\\_ExtIdInfoType\\*](#page-59-3) extIdInfo,

<span id="page-37-5"></span>channel Channel on which the request was sent. 5

38 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

E\_NOT\_OK: Cancellation of request timeout was not successful

<span id="page-38-4"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided.

4

<span id="page-38-0"></span>destAddress Address of the destination node.

*Description* Cancels timeout monitoring of a request. If the request is not active, or timeout monitoring was

dThe [J1939Rm\\_CancelRequestTimeout](#page-37-0) API function shall only be available if

dThe [J1939 Request Manager](#page-10-1) shall ignore the timeout cancellation request when the [requestedPgn](#page-38-3), the [extIdType](#page-59-4) element within the [extIdInfo](#page-38-4), or the [destAd](#page-38-0)[dress](#page-38-0) are not in the valid range, or when the [userId](#page-37-5) is not one of the configured user IDs (see [J1939RmUserId](#page-94-0)), or if no suitable entry can be found in the list of pending requests. If development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the corresponding development error shall be reported: [J1939RM\\_E\\_INVALID\\_-](#page-29-9) [USER](#page-29-9) for [userId](#page-37-5), [J1939RM\\_E\\_INVALID\\_PGN](#page-29-10) for [requestedPgn](#page-38-3), [J1939RM\\_E\\_-](#page-30-4) [INVALID\\_EXTID\\_INFO](#page-30-4) for [extIdInfo](#page-38-4), and [J1939RM\\_E\\_INVALID\\_ADDRESS](#page-30-5) for

See section [7.2.1](#page-19-0) for further error handling and section [8.1](#page-31-1) for further parameter

39 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-38-3"></span>requestedPgn PGN of the requested PG.

*Return value* Std\_ReturnType E\_OK: Cancellation of request timeout was successful

not requested, this call has no effect.

[J1939RmUserTimeoutSupervision](#page-96-1) is set for at least one user.c

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

<span id="page-38-1"></span>**[SWS\_J1939Rm\_00075]**

See section [7.8](#page-27-0) for details.

<span id="page-38-2"></span>**[SWS\_J1939Rm\_00069]**

[destAddress](#page-38-0).c

checks.

c

<span id="page-39-0"></span>**8.4.7 J1939Rm\_SendAck**

d

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

)

*Syntax* Std\_ReturnType J1939Rm\_SendAck ( uint8 userId,

uint32 ackPgn,

*Service Name* J1939Rm\_SendAck

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

<span id="page-39-1"></span>**[SWS\_J1939Rm\_00076]**

See section [7.5](#page-22-1) for details.

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-39-2"></span>**[SWS\_J1939Rm\_00056] Definition of API function J1939Rm\_SendAck**

<span id="page-39-3"></span>NetworkHandleType channel,

[J1939Rm\\_AckCode](#page-58-0) ackCode, uint8 ackAddress, uint8 priority, boolean broadcast

[const J1939Rm\\_ExtIdInfoType\\*](#page-59-3) extIdInfo,

<span id="page-39-8"></span>userId Identification of the calling module.

<span id="page-39-4"></span>ackPgn Acknowledged PGN.

*Return value* Std\_ReturnType E\_OK: Transmission request is accepted

*Description* Requests transmission of an Acknowledgement PG.

[J1939RmUserSendAck](#page-95-0) is set for at least one user.c

channel Channel on which the acknowledgement shall be sent.

<span id="page-39-9"></span><span id="page-39-6"></span>for available codes. ackAddress Address of the node that sent the request. priority Priority of the Acknowledgement PG.

request.

dThe [J1939Rm\\_SendAck](#page-39-3) API function shall only be available if

40 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-39-7"></span>broadcast Indicates whether the ACKM is a response to a broadcast

E\_NOT\_OK: Transmission request is not accepted

<span id="page-39-5"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided. ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

dThe [J1939 Request Manager](#page-10-1) shall reject transmission of an acknowledgement by returning E\_NOT\_OK when the [ackPgn](#page-39-4), the [extIdType](#page-59-4) element within the [extId-](#page-39-5)[Info](#page-39-5), the [ackAddress](#page-39-6), or the [priority](#page-39-7) are not in the valid range, or when the [userId](#page-39-8) is not one of the configured user IDs (see [J1939RmUserId](#page-94-0)). If development error detection is enabled via [J1939RmDevErrorDetect](#page-73-0), the corresponding development error shall be reported: [J1939RM\\_E\\_INVALID\\_USER](#page-29-9) for [userId](#page-39-8), [J1939RM\\_-](#page-30-4) [E\\_INVALID\\_EXTID\\_INFO](#page-30-4) for [extIdInfo](#page-39-5), [J1939RM\\_E\\_INVALID\\_PGN](#page-29-10) for [ackPgn](#page-39-4), [J1939RM\\_E\\_INVALID\\_ACK\\_CODE](#page-30-7) for [ackCode](#page-39-9), [J1939RM\\_E\\_INVALID\\_ADDRESS](#page-30-5)

dThe [J1939 Request Manager](#page-10-1) shall reject transmission of an acknowledgement by returning E\_NOT\_OK when another acknowledgement is pending and the acknowl-

See section [7.2.1](#page-19-0) for further error handling and section [8.1](#page-31-1) for further parameter

**[SWS\_J1939Rm\_00058] Definition of callback function J1939Rm\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

5

41 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

to a buffer (SduDataPtr) containing the PDU, and the MetaData

for [ackAddress](#page-39-6), and [J1939RM\\_E\\_INVALID\\_PRIO](#page-29-11) for [priority](#page-39-7).c

<span id="page-40-2"></span>**[SWS\_J1939Rm\_00070]**

<span id="page-40-3"></span>**[SWS\_J1939Rm\_00071]**

edgement queue is full.c

checks.

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

*Upstream requirements:* [SRS\\_BSW\\_00386](#page-16-5)

<span id="page-40-0"></span>**8.5 Callback notifications**

<span id="page-40-1"></span>**8.5.1 J1939Rm\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service Name* J1939Rm\_RxIndication

*Syntax* void J1939Rm\_RxIndication (

)

<span id="page-40-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

This is a list of functions provided for other modules.

4

dThe [J1939Rm\\_RxIndication](#page-40-4) call back function shall only be available if [J1939RmUserAckIndication](#page-93-1) or [J1939RmUserRequestIndication](#page-94-1) is set for at

**[SWS\_J1939Rm\_00059] Definition of callback function J1939Rm\_TxConfirma-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

42 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

See section [7.2.1](#page-19-0) for error handling and section [8.1](#page-31-1) for parameter checks.

*Description* Indication of a received PDU from a lower layer communication interface module.

*Parameters (out)* None *Return value* None

<span id="page-41-1"></span>**[SWS\_J1939Rm\_00080]**

least one user.c

**tion** d

c

c

*Available via* J1939Rm.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

See sections [7.4](#page-20-0) and [7.7](#page-26-0) for details.

<span id="page-41-0"></span>**8.5.2 J1939Rm\_TxConfirmation**

*Service Name* J1939Rm\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Rm.h

*Sync/Async* Synchronous

)

*Syntax* void J1939Rm\_TxConfirmation (

<span id="page-41-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

dThe [J1939Rm\\_TxConfirmation](#page-41-2) call back function shall only be available if [J1939RmUserSendAck](#page-95-0) or [J1939RmUserSendRequest](#page-96-0) is set for at least one user.c

**[SWS\_J1939Rm\_00062] Definition of callback function J1939Rm\_CheckRe-**

PduInfoPtr Length (SduLength) of the received ComIPdu and a pointer to the data of the ComIPdu (SduDataPtr).

the SendRequest service operation, a request timeout for this request is stopped.

See section [7.2.1](#page-19-0) for error handling and section [8.1](#page-31-1) for parameter checks.

<span id="page-42-0"></span>const PduInfoType\* PduInfoPtr

*Return value* boolean Shall be always true to ensure the ComIPdu is received. *Description* Reports a received ComIPdu. If this ComIPdu was requested via J1939Rm\_SendRequest or

dThe [J1939Rm\\_CheckReceivedComIPdu](#page-42-0) call back function shall only be available if

43 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* PduId ID of the received ComIPdu.

[J1939RmUserTimeoutSupervision](#page-96-1) is set for at least one user.c

See section [7.2.1](#page-19-0) for error handling and section [8.1](#page-31-1) for parameter checks.

<span id="page-42-3"></span>**[SWS\_J1939Rm\_00081]**

**ceivedComIPdu** d

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None

<span id="page-42-2"></span>**[SWS\_J1939Rm\_00079]**

See section [7.8](#page-27-0) for details.

c

*Sync/Async* Synchronous

*Available via* J1939Rm\_Com.h

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

See sections [7.5](#page-22-1) and [7.6](#page-24-0) for details.

<span id="page-42-1"></span>**8.5.3 J1939Rm\_CheckReceivedComIPdu**

*Service Name* J1939Rm\_CheckReceivedComIPdu

)

*Syntax* boolean J1939Rm\_CheckReceivedComIPdu ( PduIdType PduId,

<span id="page-43-0"></span>**8.6 Scheduled functions**

<span id="page-43-1"></span>**8.6.1 J1939Rm\_MainFunction**

*Service Name* J1939Rm\_MainFunction

*Available via* SchM\_J1939Rm.h

*Upstream requirements:* [SRS\\_BSW\\_00478](#page-16-6)

*Service ID [hex]* 0x04

<span id="page-43-4"></span>**[SWS\_J1939Rm\_00043]**

<span id="page-43-2"></span>**8.7 Expected interfaces**

<span id="page-43-3"></span>**8.7.1 Mandatory interfaces**

module.

c

**J1939Rm** d

*Syntax* void J1939Rm\_MainFunction ( void )

<span id="page-43-5"></span>supervision.

figuration parameter [J1939RmMainFunctionPeriod](#page-74-1).c

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

PduR\_J1939RmTransmit PduR\_J1939Rm.h Requests transmission of a PDU.

**tion** d

c

This function is directly called by Basic Software Scheduler (SchM).

**[SWS\_J1939Rm\_00042] Definition of scheduled function J1939Rm\_MainFunc-**

*Description* Main function of the J1939 Request Manager. Used for scheduling purposes and timeout

dThe frequency of invocations of [J1939Rm\\_MainFunction](#page-43-5) is determined by the con-

This section defines all interfaces that are required to fulfill the core functionality of the

**[SWS\_J1939Rm\_00044] Definition of mandatory interfaces required by module**

44 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

the AUTOSAR COM module updates its internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured Meta DataType of this I-PDU. Then the I-PDU is triggered

for transmission.

This section defines all interfaces that are required to fulfill an optional functionality of

**[SWS\_J1939Rm\_00045] Definition of optional interfaces requested by module**

Com\_TriggerIPDUSendWithMetaData Com.h By a call to Com\_TriggerIPDUSendWithMetaData

J1939Dcm\_RequestIndication J1939Dcm.h Indicates reception of a Request or Request2 PG. J1939Nm\_RequestIndication J1939Nm.h Indicates reception of a Request or Request2 PG.

dThe Com\_TriggerIPDUSendWithMetaData function is only required if at least one

dThe J1939Dcm\_RequestIndication function is only required if at least one

dThe J1939Nm\_RequestIndication function is only required if at least one

In this section, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of interfaces

45 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-44-0"></span>**8.7.2 Optional interfaces**

<span id="page-44-2"></span>**[SWS\_J1939Rm\_00082]**

<span id="page-44-3"></span>**[SWS\_J1939Rm\_00083]**

<span id="page-44-4"></span>**[SWS\_J1939Rm\_00084]**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

is not fixed because they are configurable.

J1939RmComUser is configured.c

J1939RmDcmUser is configured.c

J1939RmNmUser is configured.c

<span id="page-44-1"></span>**8.7.3 Configurable interfaces**

the module.

**J1939Rm** d

c

<span id="page-45-2"></span>**[SWS\_J1939Rm\_00063] Definition of configurable interface < User >\_Request**

<span id="page-45-0"></span>**8.7.3.1 <User>\_RequestIndication**

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

*Service Name* < User >\_RequestIndication

)

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-45-1"></span>**[SWS\_J1939Rm\_00085]**

See section [7.4](#page-20-0) for details.

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void < User >\_RequestIndication ( uint8 node,

*Description* Indicates reception of a Request or Request2 PG.

that has [J1939RmUserRequestIndication](#page-94-1) enabled.c

<span id="page-45-3"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

[const J1939Rm\\_ExtIdInfoType\\*](#page-59-3) extIdInfo,

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

*Available via* <apiServicePrefix>\_J1939Rm.h, where apiServicePrefix is taken from the CDD's module

dThe configured [User\\_RequestIndication](#page-45-3) function shall be available for each user

46 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

definition reference via J1939RmUserCddRef

node Node by which the request was received. channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

**Indication**

d

<span id="page-46-2"></span>**[SWS\_J1939Rm\_00064] Definition of configurable interface < User >\_AckIndica-**

<span id="page-46-0"></span>**8.7.3.2 <User>\_AckIndication**

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

*Syntax* void < User >\_AckIndication (

)

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-46-1"></span>**[SWS\_J1939Rm\_00086]**

See section [7.7](#page-26-0) for details.

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

has [J1939RmUserAckIndication](#page-93-1) enabled.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-46-3"></span>uint8 node,

*Description* Indicates reception of an Acknowledgement PG.

uint32 ackPgn,

NetworkHandleType channel,

[J1939Rm\\_AckCode](#page-58-0) ackCode, uint8 ackAddress, uint8 sourceAddress, uint8 priority

[const J1939Rm\\_ExtIdInfoType\\*](#page-59-3) extIdInfo,

ackPgn Acknowledged PGN. extIdInfo Extended identifier bytes.

ackAddress Address of this node.

node Node by which the acknowledgement was received. channel Channel on which the acknowledgement was received.

for available codes.

priority Priority of the Acknowledgement PG.

*Available via* <apiServicePrefix>\_J1939Rm.h, where apiServicePrefix is taken from the CDD's module

dThe configured [User\\_AckIndication](#page-46-3) function shall be available for each user that

47 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

definition reference via J1939RmUserCddRef

sourceAddress Address of the node that sent the Acknowledgement PG.

ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

*Service Name* < User >\_AckIndication

**tion**

d

<span id="page-47-3"></span>**[SWS\_J1939Rm\_00065] Definition of configurable interface < User >\_Request**

<span id="page-47-0"></span>**8.7.3.3 <User>\_RequestTimeoutIndication**

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Service Name* < User >\_RequestTimeoutIndication

)

*Syntax* void < User >\_RequestTimeoutIndication ( uint8 node,

uint8 destAddress

<span id="page-47-4"></span>NetworkHandleType channel, uint32 requestedPgn,

*Description* Indicates timeout of a request triggered with the same parameters.

definition reference via J1939RmUserCddRef

each user that has [J1939RmUserTimeoutSupervision](#page-96-1) enabled.c

[J1939Rm](#page-10-15) to communicate with application software components ([SWCs](#page-10-26)).

[const J1939Rm\\_ExtIdInfoType\\*](#page-59-3) extIdInfo,

node Node by which the request was sent. channel Channel on which the request was sent.

destAddress Address of the destination node or 0xFF for broadcast.

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

*Available via* <apiServicePrefix>\_J1939Rm.h, where apiServicePrefix is taken from the CDD's module

dThe configured [User\\_RequestTimeoutIndication](#page-47-4) function shall be available for

This section defines the client server interfaces and the derived service ports used by

48 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**TimeoutIndication**

*Service ID [hex]* 0x4e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-47-2"></span>**[SWS\_J1939Rm\_00087]**

See section [7.8](#page-27-0) for details.

<span id="page-47-1"></span>**8.8 Service Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-16-12)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

These service ports provide API functions of the [J1939Rm](#page-10-15) to the application [SWCs](#page-10-26).

Please note: All three ports use a port defined argument value to provide the userId

<span id="page-48-4"></span>**[SWS\_J1939Rm\_00098] Definition of Port J1939Rm\_SendAck\_{user} provided**

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

<span id="page-48-3"></span>**[SWS\_J1939Rm\_00097] Definition of Port J1939Rm\_SendRequest\_{user} pro-**

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

49 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

<span id="page-48-0"></span>**8.8.1 Provided Service Ports**

<span id="page-48-1"></span>**8.8.1.1 J1939Rm\_SendAck**

**by module J1939Rm**

*Description* –

d

c

d

c

argument of the corresponding [BSW](#page-10-18) interfaces.

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

*Name* J1939Rm\_SendAck\_{user}

*Port Defined Type* uint8

<span id="page-48-2"></span>**8.8.1.2 J1939Rm\_SendRequest**

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Name* J1939Rm\_SendRequest\_{user}

*Port Defined Type* uint8

*Kind* ProvidedPort *Interface* [AppSendRequest](#page-52-2)

**vided by module J1939Rm**

*Description* –

*Kind* ProvidedPort *Interface* [AppSendAck](#page-51-2)

<span id="page-49-4"></span>**[SWS\_J1939Rm\_00099] Definition of Port J1939Rm\_CancelRequestTime-**

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

These service ports provide call back functions of the J1939Rm to the application

<span id="page-49-3"></span>**[SWS\_J1939Rm\_00101] Definition of Port J1939Rm\_AckIndication\_{user} re-**

50 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

<span id="page-49-0"></span>**8.8.1.3 J1939Rm\_CancelRequestTimeout**

**out\_{user} provided by module J1939Rm** *Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Name* J1939Rm\_CancelRequestTimeout\_{user}

*Port Defined Type* uint8

<span id="page-49-1"></span>**8.8.2 Required Service Ports**

<span id="page-49-2"></span>**8.8.2.1 J1939Rm\_AckIndication**

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

*Name* J1939Rm\_AckIndication\_{user}

*Kind* RequiredPort *Interface* [AppAckIndication](#page-54-2)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

**quired by module J1939Rm**

*Description* –

*Kind* ProvidedPort *Interface* [AppCancelRequestTimeout](#page-53-2)

d

c

[SWCs](#page-10-26).

d

c

*Description* –

<span id="page-50-3"></span>**[SWS\_J1939Rm\_00100] Definition of Port J1939Rm\_RequestIndication\_{user}**

<span id="page-50-4"></span>**[SWS\_J1939Rm\_00102] Definition of Port J1939Rm\_RequestTimeoutIndica-**

This section lists the client-server interfaces used by the ports provided and required

Please note: The availability of these interfaces depends on the configuration of the [J1939 Request Manager](#page-10-1). The relevant parameters of the [J1939 Request Man-](#page-10-1)

51 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

<span id="page-50-0"></span>**8.8.2.2 J1939Rm\_RequestIndication**

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

*Name* J1939Rm\_RequestIndication\_{user}

<span id="page-50-1"></span>**8.8.2.3 J1939Rm\_RequestTimeoutIndication**

*Name* J1939Rm\_RequestTimeoutIndication\_{user}

*Kind* RequiredPort *Interface* [AppRequestTimeoutIndication](#page-57-2)

[ager](#page-10-1) configuration are listed as "Variation" of the operations.

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

**tion\_{user} required by module J1939Rm** *Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Kind* RequiredPort *Interface* [AppRequestIndication](#page-56-2)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

**required by module J1939Rm**

*Description* –

*Description* –

<span id="page-50-2"></span>**8.8.3 Client-Server Interfaces**

by the [J1939 Request Manager](#page-10-1).

d

c

d

c

<span id="page-51-1"></span>**[SWS\_J1939Rm\_00103] Definition of ClientServerInterface AppSendAck**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

<span id="page-51-4"></span><span id="page-51-3"></span><span id="page-51-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the acknowledgement shall be sent.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for available

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* [J1939Rm\\_ExtIdInfoType](#page-59-3)

*Type* [J1939Rm\\_AckCode](#page-58-0)

codes.

*Comment* Address of the node that sent the request.

5

52 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Comment* Requests transmission of an Acknowledgement PG.

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN *Comment* – *Variation* –

*Direction* IN

*Variation* – ackAddress

*Variation* –

*Type* uint8

*Direction* IN

priority

*Type* uint8 *Direction* IN

*Type* uint32 *Direction* IN

channel

ackPgn

extIdInfo

ackCode

<span id="page-51-0"></span>**8.8.3.1 AppSendAck**

*Comment* – *IsService* true

d

*Upstream requirements:* [SRS\\_J1939\\_00017](#page-16-8)

*Name* AppSendAck

*Operation* SendAck

*Variation* –

*Parameters*

*Mapped to API* [J1939Rm\\_SendAck](#page-39-3)

4

*Comment* Indicates whether the ACKM is a response to a broadcast request.

*Comment* Priority of the Acknowledgement PG.

<span id="page-52-1"></span>**[SWS\_J1939Rm\_00104] Definition of ClientServerInterface AppSendRequest**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true

<span id="page-52-4"></span><span id="page-52-3"></span><span id="page-52-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the request shall be sent.

5

53 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-59-3)

*Comment* Requests transmission of a Request or Request2 PG.

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

*Variation* – broadcast

*Variation* –

[E\\_NOT\\_OK](#page-51-4)

*Possible Errors* [E\\_OK](#page-51-3)

<span id="page-52-0"></span>**8.8.3.2 AppSendRequest**

*Upstream requirements:* [SRS\\_J1939\\_00016](#page-16-10)

*Name* AppSendRequest

*Operation* SendRequest

*Mapped to API* [J1939Rm\\_SendRequest](#page-36-3)

channel

*Comment* – *IsService* true

*Variation* –

*Parameters*

c

d

*Type* boolean *Direction* IN

4

*Comment* Address of the destination node or 0xFF for broadcast.

*Comment* TRUE: Timeout supervision will be performed

<span id="page-53-1"></span>**[SWS\_J1939Rm\_00105] Definition of ClientServerInterface AppCancelRequest**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

<span id="page-53-4"></span><span id="page-53-3"></span><span id="page-53-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Cancels timeout monitoring of a request. If the request is not active, or timeout monitoring was

5

54 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

not requested, this call has no effect.

FALSE: No timeout supervision will be started

*Comment* – *Variation* – destAddress

*Type* uint8 *Direction* IN

*Variation* –

*Variation* – checkTimeout

*Variation* –

[E\\_NOT\\_OK](#page-52-4)

<span id="page-53-0"></span>**8.8.3.3 AppCancelRequestTimeout**

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Name* AppCancelRequestTimeout

*Operation* CancelRequestTimeout

*Mapped to API* [J1939Rm\\_CancelRequestTimeout](#page-37-0)

*Comment* – *IsService* true

*Variation* – *Parameters* channel

*Possible Errors* [E\\_OK](#page-52-3)

c

**Timeout**

d

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

*Comment* Priority of the Request PG.

priority

4

*Comment* Channel on which the request was sent.

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-59-3)

*Comment* Address of the destination node.

<span id="page-54-1"></span>**[SWS\_J1939Rm\_00106] Definition of ClientServerInterface AppAckIndication**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

<span id="page-54-4"></span><span id="page-54-3"></span><span id="page-54-2"></span>1 E\_NOT\_OK Operation failed

5

55 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates reception of an Acknowledgement PG.

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN *Comment* – *Variation* – destAddress

*Type* uint8 *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-53-4)

*Possible Errors* [E\\_OK](#page-53-3)

<span id="page-54-0"></span>**8.8.3.4 AppAckIndication**

*Upstream requirements:* [SRS\\_J1939\\_00015](#page-16-9)

*Name* AppAckIndication

*Operation* AckIndication

*Mapped to API* [< User >\\_AckIndication](#page-46-3)

*Comment* – *IsService* true

*Variation* – *Parameters* node

c

d

extIdInfo

*Type* uint32 *Direction* IN

4

*Comment* Node by which the acknowledgement was received.

*Comment* Channel on which the acknowledgement was received.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for available

*Comment* Address of the node that sent the Acknowledgement PG.

*Comment* Priority of the Acknowledgement PG.

56 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – ackAddress

*Variation* – sourceAddress *Type* uint8 *Direction* IN

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-54-4)

*Type* uint8 *Direction* IN

priority

*Possible Errors* [E\\_OK](#page-54-3)

c

*Type* uint8 *Direction* IN

*Type* uint32 *Direction* IN

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* [J1939Rm\\_ExtIdInfoType](#page-59-3)

*Comment* Extended identifier bytes.

*Type* [J1939Rm\\_AckCode](#page-58-0)

codes.

*Comment* Address of this node.

channel

ackPgn

extIdInfo

ackCode

<span id="page-56-1"></span>**[SWS\_J1939Rm\_00107] Definition of ClientServerInterface AppRequestIndica-**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

<span id="page-56-4"></span><span id="page-56-3"></span><span id="page-56-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Node by which the request was received.

*Comment* Channel on which the request was received.

*Comment* Address of the node that sent the Request PG.

5

57 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates reception of a Request or Request2 PG.

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN

*Variation* – sourceAddress *Type* uint8 *Direction* IN

*Variation* – destAddress

*Type* uint8

*Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-59-3)

*Comment* Extended identifier bytes.

<span id="page-56-0"></span>**8.8.3.5 AppRequestIndication**

*Upstream requirements:* [SRS\\_J1939\\_00014](#page-16-7)

*Name* AppRequestIndication

*Operation* RequestIndication

*Mapped to API* [< User >\\_RequestIndication](#page-45-3)

node

channel

*Comment* – *IsService* true

*Variation* –

*Parameters*

**tion**

d

4 *Comment* Address of this node or 0xFF for broadcast.

<span id="page-57-1"></span>**[SWS\_J1939Rm\_00108] Definition of ClientServerInterface AppRequestTimeout**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

*Comment* Node by which the request was sent.

*Comment* Channel on which the request was sent.

5

58 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-57-4"></span><span id="page-57-3"></span><span id="page-57-2"></span>1 E\_NOT\_OK Operation failed

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates timeout of a request triggered with the same parameters.

*Type* NetworkHandleType

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-56-4)

<span id="page-57-0"></span>**8.8.3.6 AppRequestTimeoutIndication**

*Upstream requirements:* [SRS\\_J1939\\_00026](#page-17-1)

*Name* AppRequestTimeoutIndication

*Operation* RequestTimeoutIndication

*Mapped to API* [< User >\\_RequestTimeoutIndication](#page-47-4)

node

channel

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* – requestedPgn

*Type* uint32

*Type* uint8 *Direction* IN

*Comment* Priority of the Request PG.

priority

*Possible Errors* [E\\_OK](#page-56-3)

c

d

**Indication**

*Comment* – *IsService* true

*Variation* –

*Parameters*

4

*Comment* Address of the destination node or 0xFF for broadcast.

In this section, the implementation data types used by the client-server interfaces of

Please note: It is essential that the implementation of the [J1939 Request Manager](#page-10-1) does not define these data types twice, by including them both from the [RTE](#page-10-28) generated

<span id="page-58-3"></span>**[SWS\_J1939Rm\_00057] Definition of ImplementationDataType J1939Rm\_Ack**

5

59 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-58-0"></span>J1939RM\_ACK\_POSITIVE 0x00 Positive Acknowledgement J1939RM\_ACK\_NEGATIVE 0x01 Negative Acknowledgement

0x02 Access Denied

0x03 Cannot Respond

*Direction* IN

*Variation* –

*Direction* IN

*Variation* – destAddress

*Variation* –

[E\\_NOT\\_OK](#page-57-4)

*Possible Errors* [E\\_OK](#page-57-3)

<span id="page-58-1"></span>**8.8.4 Implementation Data Types**

header and the own types header.

<span id="page-58-2"></span>**8.8.4.1 J1939Rm\_AckCode**

*Name* J1939Rm\_AckCode

J1939RM\_ACK\_ACCESS\_

J1939RM\_ACK\_CANNOT\_

*Description* This type represents the available kinds of acknowledgements.

DENIED

RESPOND

*Kind* Type *Derived from* uint8

the [J1939 Request Manager](#page-10-1) are listed.

c

**Code** d

*Range*

*Type* uint8 *Direction* IN

extIdInfo

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-59-3)

*Comment* Extended identifier bytes.

4

<span id="page-59-5"></span>**[SWS\_J1939Rm\_91000] Definition of ImplementationDataType J1939Rm\_ExtId**

**[SWS\_J1939Rm\_91001] Definition of ImplementationDataType J1939Rm\_ExtId**

*Comment* Denotes the number of extended identifier bytes.

5

60 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Comment* First extended identifier byte or group function for ACKM.

*Type* [J1939Rm\\_ExtIdType](#page-59-0)

*Type* uint8

*Description* This type represents the available kinds of extended identifier usage.

<span id="page-59-0"></span>J1939RM\_EXTID\_NONE 0x00 No extended identifier bytes (0) J1939RM\_EXTID\_ONE 0x01 One extended identifier byte (1) J1939RM\_EXTID\_TWO 0x02 Two extended identifier bytes (2) J1939RM\_EXTID\_THREE 0x03 Three extended identifier bytes (3)

J1939RM\_EXTID\_GF 0x04 Group function value, only for

ACKM (4)

*Variation* –

c

**Type** d

*Range*

c

**InfoType** d

*Elements*

*Available via* Rte\_J1939Rm\_Type.h

<span id="page-59-1"></span>**8.8.4.2 J1939Rm\_ExtIdType**

*Name* J1939Rm\_ExtIdType

*Available via* Rte\_J1939Rm\_Type.h

<span id="page-59-2"></span>**8.8.4.3 J1939Rm\_ExtIdInfoType**

*Name* J1939Rm\_ExtIdInfoType

<span id="page-59-4"></span><span id="page-59-3"></span>extIdType

extId1

extId2

*Kind* Structure

*Kind* Type *Derived from* uint8

*Variation* –

4

61 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Comment* Second extended identifier byte.

*Comment* Third extended identifier byte.

*Type* uint8

*Type* uint8

*Description* This type represents a set of extended identifiers.

extId3

*Available via* Rte\_J1939Rm\_Type.h

*Variation* –

c

The following sequence diagrams shall give an impression of the way the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) shall behave and interoperate with other [BSW](#page-10-18) modules. They are not

The following diagram shows the interaction with PduR and a [J1939Rm](#page-10-15) User when a

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 9.1: Reception of Request PG**

The following diagram shows the interaction with a [J1939Rm](#page-10-15) User and PduR when an

62 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

«module» J1939Rm

ref

<span id="page-61-2"></span>**9.2 Transmission of Acknowledgement PG**

[Acknowledgement](#page-10-9) [PG](#page-10-3) is transmitted.

«module» PduR

J1939Rm Ack Transmission

<span id="page-61-0"></span>**9 Sequence diagrams**

<span id="page-61-1"></span>**9.1 Reception of Request PG**

[Request](#page-10-4) [PG](#page-10-3) is received.

alt Requested PGN is configured

[YES]

[NO]

complete and not binding for the implementation.

<User>\_RequestIndication()

AUTOSAR CP R24-11

CanIf

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

-

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

«module» J1939Tp

PduR\_CanIfRxIndication()

CanIf\_Transmit()

«module» PduR

J1939Rm User «module»

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

**Figure 9.2: Transmission of Acknowledgement PG**

The following diagram shows the interaction with PduR and COM when the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) receives a Request for a [PG](#page-10-3) of [PDU1](#page-10-8) format that is transmitted as

> «module» PduR

**Figure 9.3: Handling of Request for a COM PDU with PDU1 format**

The following diagram shows the interaction with PduR and J1939Dcm when a request

63 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939Rm\_RxIndication()

-

 -

J1939Tp\_Transmit()

J1939Rm\_TxConfirmation()

PduR\_J1939RmTransmit()

«module» J1939Rm

opt Ack Queue is full

J1939Rm\_SendAck()

<span id="page-62-0"></span>**9.3 Handling of Request for a COM Pdu**

«module» J1939Rm

<span id="page-62-2"></span>PduR\_ComTransmit()

<span id="page-62-1"></span>**9.4 Handling of Request for a Diagnostic Pdu**

PduR\_ComTransmit()

Com\_TriggerIPDUSendWithMetaData()

J1939Rm\_SendAck()

opt Ack Queue is empty

«module» Com

opt COM IPdu requested

for a diagnostic [PG](#page-10-3) is received.

alt TP API used [NO]

[YES]

[YES]

[NO]

[NO]

COM [PDU](#page-10-19).

AUTOSAR CP R24-11

CanIf

«module» CanIf

CanIf\_Transmit()

CanIf\_Transmit()

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation()

CanIf\_Transmit()

«module» PduR

J1939Rm Request Reception

PduR\_J1939RmTransmit()

**Figure 9.4: Handling of Request for a Diagnostic Pdu**

The following diagram shows the interaction with a [J1939Rm](#page-10-15) User and PduR when a

J1939Rm User «module»

PduR\_J1939RmTransmit()

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

J1939Rm\_TxConfirmation()

**Figure 9.5: Transmission of Request PG**

The following diagram shows the interaction with PduR and a [J1939Rm](#page-10-15) User when an

64 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

«module» PduR

«module» J1939Rm

PduR\_J1939DcmTransmit()

«module» J1939Rm

«module» J1939Dcm

ref

alt Request answered by [Requested PG]

[Acknowledgement]

[Request](#page-10-4) [PG](#page-10-3) is transmitted.

opt Request Queue is full

opt Request Queue is empty

[NO]

[NO]

J1939Rm\_SendAck()

<span id="page-63-0"></span>**9.5 Transmission of Request PG**

J1939Rm\_SendRequest

<span id="page-63-1"></span>**9.6 Reception of Acknowledgement PG**

J1939Rm\_SendRequest

()

[Acknowledgement](#page-10-9) [PG](#page-10-3) is received.

()

AUTOSAR CP R24-11

«module» CanIf

CanIf

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

«module» PduR

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 9.6: Reception of Acknowledgement PG**

The following diagram shows the interaction with a [J1939Rm](#page-10-15) User and PduR when the

J1939Rm Request Transmission

J1939Rm Ack Reception

**Figure 9.7: Monitoring of Request Timeout**

65 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

«module» PduR

J1939Rm User «module»

«module» J1939Rm

opt Acknowledged PGN is configured

ref

ref

break Timer canceled

opt Timeout occurred

break PGN received via COM

()

loop until Timeout

break Ack for requested PGN received

J1939Rm\_CancelRequestTimeout()

J1939Rm\_CheckReceivedComIPdu

<User>\_RequestTimeoutIndication()

<User>\_AckIndication()

<span id="page-64-0"></span>**9.7 Monitoring of Request Timeout**

[J1939Rm](#page-10-15) monitors timeout of a transmitted [Request](#page-10-4) [PG](#page-10-3).

«module» J1939Rm

[YES]

AUTOSAR CP R24-11

CanIf

CanIf

--  

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

<span id="page-65-0"></span>**10 Configuration specification**

<span id="page-65-1"></span>**10.1 Containers and configuration parameters**

+container

+container

[SAE J1939 Request Manager](#page-10-1).

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

General].

[Manager](#page-10-1).

J1939Rm:

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[4,](#page-11-5) SWS BSW

Section [10.1](#page-65-1) specifies the structure (containers) and the parameters of the module

Section [10.2](#page-101-0) specifies published information of the module [SAE J1939 Request](#page-10-1)

The following sections summarize all configuration parameters of the [J1939 Request](#page-10-1) [Manager](#page-10-1). The detailed meaning of the parameters is described in chapters [7](#page-18-0) and [8.](#page-31-0)

Some of these containers and parameters are derived from classes and attributes of the [\[20,](#page-12-3) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

J1939RmConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Configuration container J1939Rm with subcontainer J1939RmConfigSet**

66 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

EcucBooleanParamDef defaultValue = false

J1939RmSupportAckTransmission: EcucBooleanParamDef

J1939RmSupportRequestTransmission: EcucBooleanParamDef

> J1939RmSupportRequest2: EcucBooleanParamDef

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

J1939RmVersionInfoApi: EcucBooleanParamDef

J1939RmMainFunctionPeriod: EcucFloatParamDef

J1939RmSupportAckIndication: EcucBooleanParamDef

J1939RmSupportRequestIndication: EcucBooleanParamDef

J1939RmSupportTimeoutSupervision: EcucBooleanParamDef

J1939RmGatewaySupport: EcucBooleanParamDef

**Figure 10.2: Configuration container J1939RmGeneral**

67 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

max = INF min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false J1939RmDevErrorDetect:

+parameter

+parameter

+parameter

+parameter

+destination

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmAckQueueSize: EcucIntegerParamDef

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRequestQueueSize: EcucIntegerParamDef

J1939RmRequestTimeoutMonitors: EcucIntegerParamDef

**Figure 10.3: Configuration container J1939RmChannel**

68 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+reference

+subContainer

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 J1939RmRequest2QueueSize: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R24-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> ComMChannelId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

+destination

J1939RmRqst2RxPduRef: EcucReferenceDef J1939RmRqst2RxPduId: EcucIntegerParamDef

J1939RmRqst2TxPduRef: EcucReferenceDef J1939RmRqst2TxPduId: EcucIntegerParamDef

J1939RmAckmRxPduId: EcucIntegerParamDef

J1939RmAckmRxPduRef: EcucReferenceDef

J1939RmAckmTxPduRef: EcucReferenceDef

J1939RmAckmTxPduId: EcucIntegerParamDef

J1939RmRqstRxPduId: EcucIntegerParamDef

J1939RmRqstTxPduId: EcucIntegerParamDef

J1939RmRqstTxPduRef: EcucReferenceDef

+destination

+destination

+destination

J1939RmRqstRxPduRef: EcucReferenceDef

+reference +destination

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+parameter

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+parameter

**Figure 10.4: Configuration container J1939RmChannel with PDUs**

69 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

min = 0 max = 65535 withAuto = true symbolicNameValue = true

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

+destination

+destination

J1939RmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939RmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.5: Configuration container J1939RmNode**

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice +subContainer

J1939RmNmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: Configuration container J1939RmUser**

70 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

+subContainer

+choice

+choice

+choice

+choice

+reference

+reference

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R24-11

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNodeId: EcucIntegerParamDef

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

> J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserId: EcucIntegerParamDef

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: Configuration container J1939RmCddUser**

71 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

+reference

+parameter

min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Ecu Configuration Description Template

J1939RmUserCddRef: EcucForeignReferenceDef

+parameter

+parameter

+parameter

+parameter

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

EcucModuleConfigurationValues

ARElement

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

> J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

J1939RmUserId: EcucIntegerParamDef

J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Configuration container J1939RmRteUser**

72 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Figure 10.8: Configuration container J1939RmDcmUser**

min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+parameter

J1939RmUserId: EcucIntegerParamDef

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmComIPduPGN: EcucIntegerParamDef

J1939RmComIPduRef: EcucReferenceDef

+reference +destination

J1939RmComIPduExtId1: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComIPduExtId2: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComIPduExtId3: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: Configuration container J1939RmComIPdu**

+parameter

**[ECUC\_J1939Rm\_00043] Definition of EcucModuleDef J1939Rm** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939RmConfigSet](#page-77-1) 1 This container contains the configuration parameters and sub

[J1939RmGeneral](#page-73-1) 1 Contains the general configuration parameters of the module.

**[ECUC\_J1939Rm\_00001] Definition of EcucParamConfContainerDef J1939Rm**

73 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-72-2"></span>containers of the AUTOSAR J1939Rm module.

**Description** Configuration of the J1939 Request Manager.

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

min = 0 max = 262143 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-72-0"></span>**10.1.1 J1939Rm**

**Included Containers**

<span id="page-72-1"></span>**10.1.2 J1939RmGeneral**

c

**General** d

**Module Name** J1939Rm

**Post-Build Variant Support** true

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-73-1"></span>**Container Name** J1939RmGeneral **Parent Container** [J1939Rm](#page-72-2)

**Parameter Name** J1939RmDevErrorDetect **Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Detect** d

**Description** Contains the general configuration parameters of the module.

**Parameter Name Multiplicity ECUC ID**

[J1939RmDevErrorDetect](#page-73-0) 1 [\[ECUC\\_J1939Rm\\_00003\]](#page-73-2) [J1939RmGatewaySupport](#page-74-0) 1 [\[ECUC\\_J1939Rm\\_00084\]](#page-74-2) [J1939RmMainFunctionPeriod](#page-74-1) 1 [\[ECUC\\_J1939Rm\\_00004\]](#page-74-3) [J1939RmSupportAckIndication](#page-74-4) 1 [\[ECUC\\_J1939Rm\\_00054\]](#page-74-5) [J1939RmSupportAckTransmission](#page-75-0) 1 [\[ECUC\\_J1939Rm\\_00055\]](#page-75-1) [J1939RmSupportRequest2](#page-75-2) 1 [\[ECUC\\_J1939Rm\\_00073\]](#page-75-3) [J1939RmSupportRequestIndication](#page-76-0) 1 [\[ECUC\\_J1939Rm\\_00056\]](#page-76-1) [J1939RmSupportRequestTransmission](#page-76-2) 1 [\[ECUC\\_J1939Rm\\_00057\]](#page-76-3) [J1939RmSupportTimeoutSupervision](#page-76-4) 1 [\[ECUC\\_J1939Rm\\_00058\]](#page-76-5) [J1939RmVersionInfoApi](#page-77-2) 1 [\[ECUC\\_J1939Rm\\_00002\]](#page-77-3)

<span id="page-73-2"></span>**[ECUC\_J1939Rm\_00003] Definition of EcucBooleanParamDef J1939RmDevError**

<span id="page-73-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

74 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-74-2"></span>**[ECUC\_J1939Rm\_00084] Definition of EcucBooleanParamDef J1939RmGateway**

**Description** Enables/disables support for routing Request and Acknowledgement messages.

**Link time** –

**Post-build time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of acknowledgement indications.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-74-5"></span>**[ECUC\_J1939Rm\_00054] Definition of EcucBooleanParamDef J1939RmSupport**

<span id="page-74-4"></span>5

75 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-74-3"></span>**[ECUC\_J1939Rm\_00004] Definition of EcucFloatParamDef J1939RmMainFunc-**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-74-1"></span>VARIANT-POST-BUILD

<span id="page-74-0"></span>**Pre-compile time** X All Variants

**Support** d

c

c

**tionPeriod** d

**Parameter Name** J1939RmGatewaySupport

**Type** EcucBooleanParamDef

**Parameter Name** J1939RmMainFunctionPeriod

**Description** Execution cycle of J1939Rm\_MainFunction in seconds.

**Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**AckIndication** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** J1939RmSupportAckIndication

**Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Parent Container** [J1939RmGeneral](#page-73-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-75-0"></span>4

<span id="page-75-1"></span>**[ECUC\_J1939Rm\_00055] Definition of EcucBooleanParamDef J1939RmSupport**

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Pre-processor switch for enabling support of acknowledgement transmission.

**Link time** –

**Post-build time** –

<span id="page-75-3"></span>**[ECUC\_J1939Rm\_00073] Definition of EcucBooleanParamDef J1939RmSupport**

**Description** Pre-processor switch for enabling support of the Request2 PG. Please note: Transfer is

**Link time** –

**Post-build time** –

76 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** J1939RmSupportAckTransmission

**Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Parameter Name** J1939RmSupportRequest2

**Type** EcucBooleanParamDef

<span id="page-75-2"></span>not supported.

**Parent Container** [J1939RmGeneral](#page-73-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**AckTransmission** d

c

c

c

**Request2** d

<span id="page-76-1"></span>**[ECUC\_J1939Rm\_00056] Definition of EcucBooleanParamDef J1939RmSupport**

<span id="page-76-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of request transmission.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of request timeout supervision.

**Link time** –

**Post-build time** –

<span id="page-76-4"></span>5

77 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-76-5"></span>**[ECUC\_J1939Rm\_00058] Definition of EcucBooleanParamDef J1939RmSupport**

**Pre-compile time** X All Variants

<span id="page-76-3"></span>**[ECUC\_J1939Rm\_00057] Definition of EcucBooleanParamDef J1939RmSupport**

<span id="page-76-2"></span>**Pre-compile time** X All Variants

**Description** Pre-processor switch for enabling support of request indications.

**RequestIndication** d

**Value Configuration Class**

**RequestTransmission** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**TimeoutSupervision** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

**Parameter Name** J1939RmSupportRequestIndication

**Parameter Name** J1939RmSupportRequestTransmission

**Parameter Name** J1939RmSupportTimeoutSupervision

**Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

<span id="page-77-2"></span>4

<span id="page-77-3"></span>**[ECUC\_J1939Rm\_00002] Definition of EcucBooleanParamDef J1939RmVersion**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_J1939Rm\_00017] Definition of EcucParamConfContainerDef J1939Rm**

**Description** This container contains the configuration parameters and sub containers of the

[J1939RmChannel](#page-78-1) 1..\* Contains the parameters for a CAN channel supported by the

[J1939RmNode](#page-88-1) 1..\* Contains the parameters for the support of a logical J1939 node

78 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939 Request Manager.

(identified by an ECU address).

<span id="page-77-1"></span>AUTOSAR J1939Rm module.

**Container Name Multiplicity Scope / Dependency**

**Description** Pre-processor switch for enabling version info API support.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** J1939RmConfigSet

**Parent Container** [J1939Rm](#page-72-2)

<span id="page-77-0"></span>**10.1.3 J1939RmConfigSet**

**Parameter Name** J1939RmVersionInfoApi **Parent Container** [J1939RmGeneral](#page-73-1)

**Type** EcucBooleanParamDef

c

c

**ConfigSet** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**InfoApi** d

Acknowledgement PG. This PDU consumes a meta data item of

Acknowledgement PG. This PDU produces a meta data item of

Request2 PG. This PDU consumes a meta data item of type

Request2 PG. This PDU produces a meta data item of type

Request PG. This PDU consumes a meta data item of type

Request PG. This PDU produces a meta data item of type CAN\_

**[ECUC\_J1939Rm\_00009] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the parameters for a CAN channel supported by the J1939 Request Manager.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[J1939RmAckQueueSize](#page-79-1) 1 [\[ECUC\\_J1939Rm\\_00007\]](#page-79-3) [J1939RmRequest2QueueSize](#page-79-0) 1 [\[ECUC\\_J1939Rm\\_00074\]](#page-79-4) [J1939RmRequestQueueSize](#page-79-2) 1 [\[ECUC\\_J1939Rm\\_00006\]](#page-79-5) [J1939RmRequestTimeoutMonitors](#page-80-1) 1 [\[ECUC\\_J1939Rm\\_00008\]](#page-80-2) [J1939RmComMNetworkHandleRef](#page-80-0) 1 [\[ECUC\\_J1939Rm\\_00051\]](#page-80-3)

[J1939RmAckmRxPdu](#page-81-1) 0..1 Contains the configuration of the I-PDU used to receive the

[J1939RmAckmTxPdu](#page-82-1) 0..1 Contains the configuration of the I-PDU used to transmit the

[J1939RmRqst2RxPdu](#page-86-1) 0..1 Contains the configuration of the I-PDU used to receive the

[J1939RmRqst2TxPdu](#page-87-1) 0..1 Contains the configuration of the I-PDU used to transmit the

[J1939RmRqstRxPdu](#page-83-1) 0..1 Contains the configuration of the I-PDU used to receive the

[J1939RmRqstTxPdu](#page-84-1) 0..1 Contains the configuration of the I-PDU used to transmit the

ID\_32.

79 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

type CAN\_ID\_32.

type CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

<span id="page-78-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-78-0"></span>**10.1.4 J1939RmChannel**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** J1939RmChannel **Parent Container** [J1939RmConfigSet](#page-77-1)

**Channel** d

<span id="page-79-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-79-3"></span>**[ECUC\_J1939Rm\_00007] Definition of EcucIntegerParamDef J1939RmAckQueue**

<span id="page-79-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** Number of transmitted Acknowledgement messages that can be stored.

**Post-build time** –

**Description** Number of transmitted Request2 messages that can be stored.

**Description** Number of transmitted Request messages that can be stored.

**Post-build time** –

<span id="page-79-5"></span>**[ECUC\_J1939Rm\_00006] Definition of EcucIntegerParamDef J1939RmRequest**

<span id="page-79-2"></span>5

80 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-79-4"></span>**[ECUC\_J1939Rm\_00074] Definition of EcucIntegerParamDef J1939RmRe-**

**Size** d

c

c

**QueueSize** d

**Parameter Name** J1939RmAckQueueSize **Parent Container** [J1939RmChannel](#page-78-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**quest2QueueSize** d

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939RmRequestQueueSize

**Parent Container** [J1939RmChannel](#page-78-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939RmRequest2QueueSize

**Parent Container** [J1939RmChannel](#page-78-1)

**Type** EcucIntegerParamDef

<span id="page-80-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-80-0"></span>VARIANT-POST-BUILD

4

<span id="page-80-2"></span>**[ECUC\_J1939Rm\_00008] Definition of EcucIntegerParamDef J1939RmRequest**

**Post-build time** –

**Description** Number of transmitted requests that can be monitored for timeout.

**Post-build time** –

<span id="page-80-3"></span>**[ECUC\_J1939Rm\_00051] Definition of EcucReferenceDef J1939RmComMNet-**

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

channel index ComMChannelId.

**Post-build time** –

81 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939RmRequestTimeoutMonitors

**Parameter Name** J1939RmComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Parent Container** [J1939RmChannel](#page-78-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939RmChannel](#page-78-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TimeoutMonitors** d

**Value Configuration Class**

**workHandleRef** d

c

c

c

**[ECUC\_J1939Rm\_00011] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the configuration of the I-PDU used to receive the Acknowledgement PG.

[J1939RmAckmRxPduId](#page-81-2) 1 [\[ECUC\\_J1939Rm\\_00015\]](#page-81-3) [J1939RmAckmRxPduRef](#page-81-4) 1 [\[ECUC\\_J1939Rm\\_00016\]](#page-81-5)

<span id="page-81-3"></span>**[ECUC\_J1939Rm\_00015] Definition of EcucIntegerParamDef J1939RmAckmRx**

<span id="page-81-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Description** The I-PDU identifier used for RxIndication from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-81-5"></span>**[ECUC\_J1939Rm\_00016] Definition of EcucReferenceDef J1939RmAckmRxPdu**

<span id="page-81-4"></span>5

82 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-81-1"></span>This PDU consumes a meta data item of type CAN\_ID\_32.

<span id="page-81-0"></span>**10.1.5 J1939RmAckmRxPdu**

**Container Name** J1939RmAckmRxPdu **Parent Container** [J1939RmChannel](#page-78-1)

**Parameter Name** J1939RmAckmRxPduId **Parent Container** [J1939RmAckmRxPdu](#page-81-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939RmAckmRxPduRef **Parent Container** [J1939RmAckmRxPdu](#page-81-1)

**AckmRxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Ref** d

**PduId** d

VARIANT-POST-BUILD

4

**[ECUC\_J1939Rm\_00012] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the configuration of the I-PDU used to transmit the Acknowledgement PG.

<span id="page-82-3"></span>**[ECUC\_J1939Rm\_00018] Definition of EcucIntegerParamDef J1939RmAckmTx**

<span id="page-82-2"></span>**Pre-compile time** X All Variants

[J1939RmAckmTxPduId](#page-82-2) 1 [\[ECUC\\_J1939Rm\\_00018\]](#page-82-3) [J1939RmAckmTxPduRef](#page-83-2) 1 [\[ECUC\\_J1939Rm\\_00019\]](#page-83-3)

**Parameter Name Multiplicity ECUC ID**

**Description** The I-PDU identifier used for TxConfirmation from PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

83 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-82-1"></span>This PDU produces a meta data item of type CAN\_ID\_32.

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-82-0"></span>**10.1.6 J1939RmAckmTxPdu**

**Container Name** J1939RmAckmTxPdu **Parent Container** [J1939RmChannel](#page-78-1)

**Parameter Name** J1939RmAckmTxPduId **Parent Container** [J1939RmAckmTxPdu](#page-82-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Post-Build Variant Value** false

**Value Configuration Class**

**AckmTxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**PduId** d

c

4

<span id="page-83-3"></span>**[ECUC\_J1939Rm\_00019] Definition of EcucReferenceDef J1939RmAckmTxPdu**

<span id="page-83-1"></span>**Post-build time** –

**[ECUC\_J1939Rm\_00013] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the configuration of the I-PDU used to receive the Request PG. This PDU consumes a meta data item of type CAN\_ID\_32.

84 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939RmRqstRxPduId](#page-84-2) 1 [\[ECUC\\_J1939Rm\\_00020\]](#page-84-3) [J1939RmRqstRxPduRef](#page-84-4) 1 [\[ECUC\\_J1939Rm\\_00021\]](#page-84-5)

**Parameter Name Multiplicity ECUC ID**

<span id="page-83-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

<span id="page-83-0"></span>**10.1.7 J1939RmRqstRxPdu**

**Container Name** J1939RmRqstRxPdu **Parent Container** [J1939RmChannel](#page-78-1)

**RqstRxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parameter Name** J1939RmAckmTxPduRef **Parent Container** [J1939RmAckmTxPdu](#page-82-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

c

c

**Ref** d

<span id="page-84-3"></span>**[ECUC\_J1939Rm\_00020] Definition of EcucIntegerParamDef J1939RmRqstRx**

<span id="page-84-2"></span>**Pre-compile time** X All Variants

**PduId** d

c

c

**Ref** d

**Parameter Name** J1939RmRqstRxPduId **Parent Container** [J1939RmRqstRxPdu](#page-83-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

<span id="page-84-0"></span>**10.1.8 J1939RmRqstTxPdu**

**Container Name** J1939RmRqstTxPdu **Parent Container** [J1939RmChannel](#page-78-1)

**RqstTxPdu** d

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939RmRqstRxPduRef **Parent Container** [J1939RmRqstRxPdu](#page-83-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Description** The I-PDU identifier used for RxIndication from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-84-1"></span>**Post-build time** –

**[ECUC\_J1939Rm\_00014] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the configuration of the I-PDU used to transmit the Request PG. This PDU produces a meta data item of type CAN\_ID\_32.

85 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-84-5"></span>**[ECUC\_J1939Rm\_00021] Definition of EcucReferenceDef J1939RmRqstRxPdu**

<span id="page-84-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Included Parameters**

**No Included Containers**

**Parameter Name** J1939RmRqstTxPduId **Parent Container** [J1939RmRqstTxPdu](#page-84-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939RmRqstTxPduRef **Parent Container** [J1939RmRqstTxPdu](#page-84-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

c

c

c

**Ref** d

**PduId** d

**Parameter Name Multiplicity ECUC ID**

**Description** The I-PDU identifier used for TxConfirmation from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

86 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-85-3"></span>**[ECUC\_J1939Rm\_00023] Definition of EcucReferenceDef J1939RmRqstTxPdu**

<span id="page-85-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

[J1939RmRqstTxPduId](#page-85-0) 1 [\[ECUC\\_J1939Rm\\_00022\]](#page-85-1) [J1939RmRqstTxPduRef](#page-85-2) 1 [\[ECUC\\_J1939Rm\\_00023\]](#page-85-3)

<span id="page-85-1"></span>**[ECUC\_J1939Rm\_00022] Definition of EcucIntegerParamDef J1939RmRqstTx**

<span id="page-85-0"></span>**Pre-compile time** X All Variants

**[ECUC\_J1939Rm\_00075] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the configuration of the I-PDU used to receive the Request2 PG. This PDU consumes a meta data item of type CAN\_ID\_32.

<span id="page-86-3"></span>**[ECUC\_J1939Rm\_00078] Definition of EcucIntegerParamDef J1939RmRqst2Rx**

<span id="page-86-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Description** The I-PDU identifier used for RxIndication from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-86-5"></span>**[ECUC\_J1939Rm\_00077] Definition of EcucReferenceDef J1939RmRqst2RxPdu**

<span id="page-86-4"></span>5

87 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939RmRqst2RxPduId](#page-86-2) 1 [\[ECUC\\_J1939Rm\\_00078\]](#page-86-3) [J1939RmRqst2RxPduRef](#page-86-4) 1 [\[ECUC\\_J1939Rm\\_00077\]](#page-86-5)

<span id="page-86-0"></span>**10.1.9 J1939RmRqst2RxPdu**

<span id="page-86-1"></span>**Container Name** J1939RmRqst2RxPdu **Parent Container** [J1939RmChannel](#page-78-1)

**Parameter Name** J1939RmRqst2RxPduId **Parent Container** [J1939RmRqst2RxPdu](#page-86-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939RmRqst2RxPduRef **Parent Container** [J1939RmRqst2RxPdu](#page-86-1)

**Rqst2RxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Ref** d

**PduId** d

VARIANT-POST-BUILD

4

<span id="page-87-1"></span>**Post-build time** –

**[ECUC\_J1939Rm\_00076] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the configuration of the I-PDU used to transmit the Request2 PG. This PDU produces a meta data item of type CAN\_ID\_32.

<span id="page-87-3"></span>**[ECUC\_J1939Rm\_00080] Definition of EcucIntegerParamDef J1939RmRqst2Tx**

<span id="page-87-2"></span>5

88 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Parameter Name Multiplicity ECUC ID**

**Description** The I-PDU identifier used for TxConfirmation from PduR.

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

[J1939RmRqst2TxPduId](#page-87-2) 1 [\[ECUC\\_J1939Rm\\_00080\]](#page-87-3) [J1939RmRqst2TxPduRef](#page-88-2) 1 [\[ECUC\\_J1939Rm\\_00079\]](#page-88-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity** 1

**Value Configuration Class**

**Rqst2TxPdu** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**PduId** d

c

**Post-Build Variant Value** false

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-87-0"></span>**10.1.10 J1939RmRqst2TxPdu**

**Container Name** J1939RmRqst2TxPdu **Parent Container** [J1939RmChannel](#page-78-1)

**Parameter Name** J1939RmRqst2TxPduId **Parent Container** [J1939RmRqst2TxPdu](#page-87-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

4

<span id="page-88-3"></span>**[ECUC\_J1939Rm\_00079] Definition of EcucReferenceDef J1939RmRqst2TxPdu**

**Post-build time** –

**[ECUC\_J1939Rm\_00049] Definition of EcucParamConfContainerDef J1939Rm**

**Description** Contains the parameters for the support of a logical J1939 node (identified by an ECU

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-88-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Link time** – **Post-build time** –

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

<span id="page-88-0"></span>**10.1.11 J1939RmNode**

**Post-Build Variant Value** false

**Parameter Name** J1939RmRqst2TxPduRef **Parent Container** [J1939RmRqst2TxPdu](#page-87-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** J1939RmNode **Parent Container** [J1939RmConfigSet](#page-77-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

<span id="page-88-1"></span>address).

**Parameter Name Multiplicity ECUC ID**

[J1939RmNmNodeRef](#page-89-0) 1 [\[ECUC\\_J1939Rm\\_00005\]](#page-89-1) [J1939RmNodeChannelRef](#page-89-2) 1..\* [\[ECUC\\_J1939Rm\\_00052\]](#page-89-3)

89 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

c

c

**Node** d

**Ref** d

<span id="page-89-0"></span>acknowledgement interfaces of J1939Rm.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-89-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Included Containers**

c

d

c

c

**Ref** d

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the corresponding J1939Nm node.

**Type** Symbolic name reference to J1939NmNode

**Parameter Name** J1939RmNmNodeRef **Parent Container** [J1939RmNode](#page-88-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939RmNodeChannelRef

**Type** Reference to [J1939RmChannel](#page-78-1)

**Description** Reference to the channels this node has access to.

**Parent Container** [J1939RmNode](#page-88-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

[J1939RmUser](#page-90-3) 1..\* Contains the configuration of a module that uses the request and

<span id="page-89-1"></span>**[ECUC\_J1939Rm\_00005] Definition of EcucReferenceDef J1939RmNmNodeRef**

**Post-build time** –

**Post-build time** –

**Post-build time** –

90 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-89-3"></span>**[ECUC\_J1939Rm\_00052] Definition of EcucReferenceDef J1939RmNodeChannel**

**[ECUC\_J1939Rm\_00010] Definition of EcucChoiceContainerDef J1939RmUser** d

**Description** Contains the configuration of a module that uses the request and acknowledgement

[J1939RmCddUser](#page-92-1) 0..1 J1939Rm User representing a complex driver (CDD). CDDs may

[J1939RmDcmUser](#page-91-1) 0..1 J1939Rm User representing the J1939Dcm. Requires request

[J1939RmNmUser](#page-90-2) 0..1 J1939Rm User representing the J1939Nm. Requires request indication. [J1939RmRteUser](#page-97-2) 0..1 J1939Rm User representing an application software component

**[ECUC\_J1939Rm\_00071] Definition of EcucParamConfContainerDef J1939Rm**

91 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-90-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** J1939Rm User representing the J1939Nm. Requires request indication.

[J1939RmComUser](#page-98-2) 0..1 J1939Rm User representing AUTOSAR COM. Supports

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

requests for COM I-PDUs.

via service ports.

use all services provided by J1939Rm.

indication and transmission of acknowledgement.

(SW-C). SW-Cs may use all services provided by the J1939Rm

<span id="page-90-3"></span>interfaces of J1939Rm.

**Container Name Multiplicity Scope / Dependency**

<span id="page-90-0"></span>**10.1.12 J1939RmUser**

**Choice Container Name** J1939RmUser **Parent Container** [J1939RmNode](#page-88-1)

**Post-Build Variant Multiplicity** true

<span id="page-90-1"></span>**10.1.13 J1939RmNmUser**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**Container Name** J1939RmNmUser **Parent Container** [J1939RmUser](#page-90-3)

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

c

**NmUser** d

**[ECUC\_J1939Rm\_00068] Definition of EcucParamConfContainerDef J1939Rm**

<span id="page-91-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** J1939Rm User representing the J1939Dcm. Requires request indication and transmission of acknowledgement.

[J1939RmUserId](#page-91-2) 1 [\[ECUC\\_J1939Rm\\_00072\]](#page-91-3) [J1939RmUserRequestPGN](#page-92-2) 0..\* [\[ECUC\\_J1939Rm\\_00070\]](#page-92-3)

<span id="page-91-3"></span>**[ECUC\_J1939Rm\_00072] Definition of EcucIntegerParamDef J1939RmUserId** d

<span id="page-91-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Description** Identifier used by J1939Dcm when calling J1939Rm\_SendAck.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

92 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

c

**DcmUser** d

<span id="page-91-0"></span>**10.1.14 J1939RmDcmUser**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** J1939RmDcmUser **Parent Container** [J1939RmUser](#page-90-3)

**Parameter Name** J1939RmUserId **Parent Container** [J1939RmDcmUser](#page-91-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-92-3"></span>**[ECUC\_J1939Rm\_00070] Definition of EcucIntegerParamDef J1939RmUserRe-**

<span id="page-92-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_J1939Rm\_00066] Definition of EcucParamConfContainerDef J1939Rm**

**Description** J1939Rm User representing a complex driver (CDD). CDDs may use all services

**Link time** –

**Post-build time** –

[J1939RmUserAckIndication](#page-93-1) 1 [\[ECUC\\_J1939Rm\\_00028\]](#page-93-2) [J1939RmUserAckPGN](#page-93-0) 0..\* [\[ECUC\\_J1939Rm\\_00061\]](#page-93-3) [J1939RmUserId](#page-94-0) 0..1 [\[ECUC\\_J1939Rm\\_00025\]](#page-94-2) [J1939RmUserRequestIndication](#page-94-1) 1 [\[ECUC\\_J1939Rm\\_00027\]](#page-94-3) [J1939RmUserRequestPGN](#page-95-1) 0..\* [\[ECUC\\_J1939Rm\\_00026\]](#page-95-2)

5

93 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X All Variants

<span id="page-92-1"></span>provided by J1939Rm.

**Parameter Name Multiplicity ECUC ID**

**questPGN** d

**Parameter Name** J1939RmUserRequestPGN

**Description** PGN of DMx PG supported by J1939Dcm.

**Parent Container** [J1939RmDcmUser](#page-91-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**CddUser** d

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Container Name** J1939RmCddUser **Parent Container** [J1939RmUser](#page-90-3)

<span id="page-92-0"></span>**10.1.15 J1939RmCddUser**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

4

<span id="page-93-2"></span>**[ECUC\_J1939Rm\_00028] Definition of EcucBooleanParamDef J1939RmUserAck**

**Description** Enable AckIndication for this module. In case of CDD, the name is <apiServicePrefix>\_

**Pre-compile time** X All Variants

J1939Rm\_AckIndication\_{user} is called.

**Link time** –

<span id="page-93-0"></span>**Post-build time** –

<span id="page-93-3"></span>**[ECUC\_J1939Rm\_00061] Definition of EcucIntegerParamDef J1939RmUserAck**

**Description** PGN supported to be acknowledged to this module. The PGNs supported by different modules should usually be disjunctive.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

94 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-93-1"></span>AckIndication. In case of RTE, the operation AckIndication of the required port

[J1939RmUserSendAck](#page-95-0) 1 [\[ECUC\\_J1939Rm\\_00030\]](#page-95-3) [J1939RmUserSendRequest](#page-96-0) 1 [\[ECUC\\_J1939Rm\\_00029\]](#page-96-2) [J1939RmUserTimeoutSupervision](#page-96-1) 1 [\[ECUC\\_J1939Rm\\_00031\]](#page-96-3) [J1939RmUserCddRef](#page-96-4) 1 [\[ECUC\\_J1939Rm\\_00042\]](#page-96-5)

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** J1939RmUserAckIndication

**Type** EcucBooleanParamDef

**Parameter Name** J1939RmUserAckPGN

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Range** 0 .. 262143

**Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

**Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Indication** d

c

c

**PGN** d

4

**Link time** –

**Post-build time** –

<span id="page-94-2"></span>**[ECUC\_J1939Rm\_00025] Definition of EcucIntegerParamDef J1939RmUserId** d

**Description** Identifier used by a module using J1939Rm. This parameter is only required when the

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-94-3"></span>**[ECUC\_J1939Rm\_00027] Definition of EcucBooleanParamDef J1939RmUserRe-**

**Description** Enable RequestIndication for this module. In case of J1939Nm or J1939Dcm, the

**Pre-compile time** X All Variants

J1939Rm\_RequestIndication\_{user}.

**Link time** –

**Post-build time** –

95 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-94-1"></span>name is fixed. In case of CDD, the name is <apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will call the operation RequestIndication of the required port

withAuto = true

**Parameter Name** J1939RmUserRequestIndication **Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

**Type** EcucBooleanParamDef

<span id="page-94-0"></span>module uses transmission of requests or acknowledgements.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** J1939RmUserId

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**questIndication** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

**Pre-compile time** X All Variants

<span id="page-95-2"></span>**[ECUC\_J1939Rm\_00026] Definition of EcucIntegerParamDef J1939RmUserRe-**

**Description** PGN supported to be requested from this module. The PGNs supported by different modules should usually be disjunctive.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-95-3"></span>**[ECUC\_J1939Rm\_00030] Definition of EcucBooleanParamDef J1939RmUser**

**Description** Enable the SendAck API for this module. In case of RTE, the operation SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

**Link time** –

**Post-build time** –

96 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-95-0"></span>**Pre-compile time** X All Variants

<span id="page-95-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**questPGN** d

**Parameter Name** J1939RmUserRequestPGN

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**SendAck** d

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** J1939RmUserSendAck

**Type** EcucBooleanParamDef

**Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

**Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

<span id="page-96-2"></span>**[ECUC\_J1939Rm\_00029] Definition of EcucBooleanParamDef J1939RmUser**

**Description** Enable the SendRequest API for this module. In case of RTE, the operation Send

**Link time** –

**Post-build time** –

<span id="page-96-3"></span>**[ECUC\_J1939Rm\_00031] Definition of EcucBooleanParamDef J1939RmUser**

**Description** Enable RequestTimeoutIndication and CancelRequestTimeout for this module.

**Link time** –

**Post-build time** –

<span id="page-96-5"></span>**[ECUC\_J1939Rm\_00042] Definition of EcucForeignReferenceDef J1939RmUser**

<span id="page-96-4"></span>5

97 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-96-0"></span>Request of the provided port J1939Rm\_SendRequest\_{user} is called.

<span id="page-96-1"></span>RequestTimeoutIndication: In case of CDD, the name is <apiServicePrefix>\_Request TimeoutIndication. In case of RTE, the operation RequestTimeoutIndication of the

CancelRequestTimeout: In case of RTE, the operation CancelRequestTimeout of the

required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

provided port J1939Rm\_CancelRequestTimeout\_{user} is called.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SendRequest** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**TimeoutSupervision** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** J1939RmUserCddRef **Parent Container** [J1939RmCddUser](#page-92-1)

**Description** Reference to the CDD module description.

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Value Configuration Class**

**Type** EcucBooleanParamDef

c

c

**CddRef** d

**Parameter Name** J1939RmUserSendRequest

**Type** EcucBooleanParamDef

**Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

**Parameter Name** J1939RmUserTimeoutSupervision **Parent Container** [J1939RmCddUser,](#page-92-1) [J1939RmRteUser](#page-97-2)

4

**[ECUC\_J1939Rm\_00069] Definition of EcucParamConfContainerDef J1939Rm**

**Description** J1939Rm User representing an application software component (SW-C). SW-Cs may

**Link time** –

**Post-build time** –

[J1939RmUserAckIndication](#page-97-3) 1 [\[ECUC\\_J1939Rm\\_00028\]](#page-93-2) [J1939RmUserAckPGN](#page-97-1) 0..\* [\[ECUC\\_J1939Rm\\_00061\]](#page-93-3) [J1939RmUserId](#page-98-5) 0..1 [\[ECUC\\_J1939Rm\\_00025\]](#page-94-2) [J1939RmUserRequestIndication](#page-98-6) 1 [\[ECUC\\_J1939Rm\\_00027\]](#page-94-3) [J1939RmUserRequestPGN](#page-98-3) 0..\* [\[ECUC\\_J1939Rm\\_00026\]](#page-95-2) [J1939RmUserSendAck](#page-98-7) 1 [\[ECUC\\_J1939Rm\\_00030\]](#page-95-3) [J1939RmUserSendRequest](#page-98-8) 1 [\[ECUC\\_J1939Rm\\_00029\]](#page-96-2) [J1939RmUserTimeoutSupervision](#page-98-4) 1 [\[ECUC\\_J1939Rm\\_00031\]](#page-96-3)

<span id="page-97-3"></span>For parameter table [\[ECUC\\_J1939Rm\\_00028\]](#page-93-2) [J1939RmUserAckIndication,](#page-93-1) see defi-

<span id="page-97-1"></span>For parameter table [\[ECUC\\_J1939Rm\\_00061\]](#page-93-3) [J1939RmUserAckPGN,](#page-93-0) see definition

98 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Parameter Name Multiplicity ECUC ID**

<span id="page-97-2"></span>use all services provided by the J1939Rm via service ports.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

<span id="page-97-0"></span>**10.1.16 J1939RmRteUser**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

nition below container [J1939RmCddUser.](#page-92-1)

below container [J1939RmCddUser.](#page-92-1)

c

**Scope / Dependency** scope: local

**Container Name** J1939RmRteUser **Parent Container** [J1939RmUser](#page-90-3)

**Value Configuration Class**

c

**RteUser** d

<span id="page-98-5"></span>For parameter table [\[ECUC\\_J1939Rm\\_00025\]](#page-94-2) [J1939RmUserId,](#page-94-0) see definition below

<span id="page-98-6"></span>For parameter table [\[ECUC\\_J1939Rm\\_00027\]](#page-94-3) [J1939RmUserRequestIndication,](#page-94-1) see

<span id="page-98-3"></span>For parameter table [\[ECUC\\_J1939Rm\\_00026\]](#page-95-2) [J1939RmUserRequestPGN,](#page-95-1) see defi-

<span id="page-98-7"></span>For parameter table [\[ECUC\\_J1939Rm\\_00030\]](#page-95-3) [J1939RmUserSendAck,](#page-95-0) see definition

<span id="page-98-8"></span>For parameter table [\[ECUC\\_J1939Rm\\_00029\]](#page-96-2) [J1939RmUserSendRequest,](#page-96-0) see defi-

<span id="page-98-4"></span>For parameter table [\[ECUC\\_J1939Rm\\_00031\]](#page-96-3) [J1939RmUserTimeoutSupervision,](#page-96-1)

**[ECUC\_J1939Rm\_00067] Definition of EcucParamConfContainerDef J1939Rm**

**Description** J1939Rm User representing AUTOSAR COM. Supports requests for COM I-PDUs.

[J1939RmComIPdu](#page-99-0) 0..\* Contains the configuration of an I-PDU that is to be transmitted

**[ECUC\_J1939Rm\_00032] Definition of EcucParamConfContainerDef J1939Rm**

99 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-98-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

on request by COM.

container [J1939RmCddUser.](#page-92-1)

definition below container [J1939RmCddUser.](#page-92-1)

nition below container [J1939RmCddUser.](#page-92-1)

nition below container [J1939RmCddUser.](#page-92-1)

**Container Name** J1939RmComUser **Parent Container** [J1939RmUser](#page-90-3)

**Container Name Multiplicity Scope / Dependency**

see definition below container [J1939RmCddUser.](#page-92-1)

below container [J1939RmCddUser.](#page-92-1)

<span id="page-98-0"></span>**10.1.17 J1939RmComUser**

**Post-Build Variant Multiplicity** true

<span id="page-98-1"></span>**10.1.18 J1939RmComIPdu**

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ComIPdu** d

c

**ComUser** d

**Description** Contains the configuration of an I-PDU that is to be transmitted on request by COM.

**Parameter Name Multiplicity ECUC ID**

[J1939RmComIPduExtId1](#page-99-1) 0..1 [\[ECUC\\_J1939Rm\\_00081\]](#page-99-2) [J1939RmComIPduExtId2](#page-100-0) 0..1 [\[ECUC\\_J1939Rm\\_00082\]](#page-100-1) [J1939RmComIPduExtId3](#page-100-2) 0..1 [\[ECUC\\_J1939Rm\\_00083\]](#page-100-3) [J1939RmComIPduPGN](#page-101-1) 1 [\[ECUC\\_J1939Rm\\_00033\]](#page-101-3) [J1939RmComIPduRef](#page-101-2) 1 [\[ECUC\\_J1939Rm\\_00065\]](#page-101-4)

<span id="page-99-2"></span>**[ECUC\_J1939Rm\_00081] Definition of EcucIntegerParamDef J1939RmComIPdu**

<span id="page-99-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

100 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-99-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** J1939RmComIPdu **Parent Container** [J1939RmComUser](#page-98-2)

**Parameter Name** J1939RmComIPduExtId1 **Parent Container** [J1939RmComIPdu](#page-99-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Description** First extended identifier byte of the COM I-PDU.

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**ExtId1** d

<span id="page-100-1"></span>**[ECUC\_J1939Rm\_00082] Definition of EcucIntegerParamDef J1939RmComIPdu**

<span id="page-100-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-100-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

101 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-100-3"></span>**[ECUC\_J1939Rm\_00083] Definition of EcucIntegerParamDef J1939RmComIPdu**

**ExtId2** d

**Parameter Name** J1939RmComIPduExtId2 **Parent Container** [J1939RmComIPdu](#page-99-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**ExtId3** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** J1939RmComIPduExtId3 **Parent Container** [J1939RmComIPdu](#page-99-0)

**Type** EcucIntegerParamDef

**Description** Third extended identifier byte of the COM I-PDU.

**Description** Second extended identifier byte of the COM I-PDU.

<span id="page-101-3"></span>**[ECUC\_J1939Rm\_00033] Definition of EcucIntegerParamDef J1939RmComIPdu**

<span id="page-101-4"></span>**[ECUC\_J1939Rm\_00065] Definition of EcucReferenceDef J1939RmComIPduRef**

For details refer to the chapter 10.3 "Published Information" [\[4,](#page-11-5) SWS BSW General].

102 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-101-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-101-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**PGN** d

c

d

c

**Parameter Name** J1939RmComIPduPGN **Parent Container** [J1939RmComIPdu](#page-99-0) **Description** PGN of the COM I-PDU.

**Type** EcucIntegerParamDef

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Parameter Name** J1939RmComIPduRef **Parent Container** [J1939RmComIPdu](#page-99-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-101-0"></span>**10.2 Published Information**

**Description** Reference to the Pdu object representing the I-PDU.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

<span id="page-102-0"></span>**A Not Applicable Requirements**

dThese requirements are not applicable to this specification.c

**[SWS\_J1939Rm\_NA\_00001] Requirements Not Applicable to this Specification**

103 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-103-0"></span>**B Change History of AUTOSAR Traceable Items**

[\[SWS\\_J1939Rm\\_00025\]](#page-26-4) [\[SWS\\_J1939Rm\\_00113\]](#page-15-1) [\[SWS\\_J1939Rm\\_00126\]](#page-24-1)

<span id="page-103-5"></span>**B.2 Traceable Item History of this Document According to**

[\[SWS\\_J1939Rm\\_00029\]](#page-27-4) [\[SWS\\_J1939Rm\\_00055\]](#page-37-4) [\[SWS\\_J1939Rm\\_00057\]](#page-58-3) [\[SWS\\_-](#page-45-2) [J1939Rm\\_00063\]](#page-45-2) [\[SWS\\_J1939Rm\\_00064\]](#page-46-2) [\[SWS\\_J1939Rm\\_00065\]](#page-47-3) [\[SWS\\_-](#page-53-1)

104 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939Rm\\_00105\]](#page-53-1) [\[SWS\\_J1939Rm\\_00118\]](#page-25-3) [\[SWS\\_J1939Rm\\_91000\]](#page-59-5)

links in the document.

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-103-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-103-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-103-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-103-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-103-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-103-8"></span>**B.2.3 Deleted Specification Items in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-103-1"></span>**B.1 Traceable Item History of this Document According to**

<span id="page-104-0"></span>**B.3 Traceable Item History of this Document According to**

<span id="page-104-4"></span>**B.4 Traceable Item History of this Document According to**

[\[SWS\\_J1939Rm\\_00033\]](#page-31-3) [\[SWS\\_J1939Rm\\_00118\]](#page-25-3) [\[SWS\\_J1939Rm\\_00124\]](#page-24-4) [\[SWS\\_-](#page-28-2)

105 of 105 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939Rm\\_00127\]](#page-28-2) [\[SWS\\_J1939Rm\\_00128\]](#page-28-3) [\[SWS\\_J1939Rm\\_00129\]](#page-29-2)

**AUTOSAR Release R22-11**

<span id="page-104-1"></span>**B.3.1 Added Specification Items in R22-11**

<span id="page-104-2"></span>**B.3.2 Changed Specification Items in R22-11**

<span id="page-104-3"></span>**B.3.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R21-11**

<span id="page-104-5"></span>**B.4.1 Added Specification Items in R21-11**

<span id="page-104-6"></span>**B.4.2 Changed Specification Items in R21-11**

<span id="page-104-7"></span>**B.4.3 Deleted Specification Items in R21-11**

[SWS\_J1939Rm\_NA]

none

none

none

none