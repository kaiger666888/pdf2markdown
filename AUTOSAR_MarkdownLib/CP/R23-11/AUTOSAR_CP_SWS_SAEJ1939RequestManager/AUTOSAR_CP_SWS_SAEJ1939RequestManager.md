• Fixed include file for configurable

description of [destAddress](#page-33-0) of

• Added information about automatic

[J1939Rm\\_ExtIdType](#page-52-0) changed to

handle IDs to configuration

• Fixed UserId parameter range

• Extended acronym and related

• Improved structure of error sections

• Replaced error descriptions with

• [J1939Rm\\_AckCode](#page-51-0) and

• No content changes

• Converted to LATEX

documents tables

generated tables

5

1 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

• Improved linking of terms

[J1939Rm\\_CheckReceivedComIPdu](#page-36-0),

[J1939RmRequest2QueueSize](#page-69-0), fixed

[J1939Rm\\_CancelRequestTimeout](#page-32-0)

Manager for SAE J1939

**Document Title** Specification of a Request

**Document Change History**

callouts

uint8

• Fixed reference to

fixed name of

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

**Document Identification No** 611

• Cleaned up EcuC diagrams

• Improved service port tables

• Changed header file structure

J1939Rm\_ComRxIpduCallout

• Harmonized J1939RM\_E\_UNINIT

• Routing of RQST/RQST2/ACKM

J1939Rm\_ComRxIpduCallout

• Added internal feedback of ACKM

• Clarification of extIdInfo parameter and

published

• Improved name of

• Clarified availability of

underlying standard

• Request2 support

timeout

ports

5

2 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

• Improved parameter checks

• Improved handling of meta data

• Reliable TxConfirmation replaces

• Separate configuration of different users

• Fixed names and signatures of service

• Support for explicit broadcast of ACKM

• Introduction of further error classes

• Harmonized with SWS BSW General

• Standardized callback header names

• Improved interaction with COM

• Clarified availability of callbacks

• Fixed UserType Enum

• Changed Document Status from Final to

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

parameter checks

transmitted PGNs

state handling

• Additional development error for function

• Clarification of Request timeout and

• Separate configuration of received and

• Removed change documentation

4

Administration • Initial Release

3 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

AUTOSAR Release Management

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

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

[6 Requirements Tracing](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-27-0) 28

5 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[7.1 Overview](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Module Handling](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Initialization](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Timing Related Functionality](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [7.3 Communication State Handling](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4 Reception of Requests](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.1 Request Forwarding](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.2 Request Handling via COM](#page-19-1) . . . . . . . . . . . . . . . . . . . . 20 [7.4.3 Request of Unknown PGNs](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [7.5 Transmission of Acknowledgements](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21 [7.6 Transmission of Requests](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7 Reception of Acknowledgements](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.8 Timeout Supervision](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.9 Routing of Requests and Acknowledgements](#page-24-0) . . . . . . . . . . . . . . . 25 [7.10 Error Classification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.10.1 Development Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.10.2 Runtime Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.10.3 Transient Faults](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.10.4 Production Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.10.5 Extended Production Errors](#page-26-3) . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . . 12 [3.2 Related specification](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to car domains](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . 14

[5.1 File structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.2 Header file structure](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Request Management according to SAE J1939](#page-8-1) . . . . . . . . . . . . . . 9 [1.2 J1939 Request Manager BSW Module](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [1.3 J1939 Terminology](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.1 API Parameter Checking](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Imported types](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3 Type definitions](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 J1939Rm\\_ConfigType](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.2 J1939Rm\\_StateType](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.1 J1939Rm\\_Init](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.2 J1939Rm\\_DeInit](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.3 J1939Rm\\_GetVersionInfo](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.4.4 J1939Rm\\_SetState](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.5 J1939Rm\\_SendRequest](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [8.4.6 J1939Rm\\_CancelRequestTimeout](#page-32-1) . . . . . . . . . . . . . . . . 33 [8.4.7 J1939Rm\\_SendAck](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5 Callback notifications](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5.1 J1939Rm\\_RxIndication](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . 36 [8.5.2 J1939Rm\\_TxConfirmation](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [8.5.3 J1939Rm\\_CheckReceivedComIPdu](#page-36-2) . . . . . . . . . . . . . . . 37 [8.6 Scheduled functions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6.1 J1939Rm\\_MainFunction](#page-37-1) . . . . . . . . . . . . . . . . . . . . . 38 [8.7 Expected interfaces](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.7.1 Mandatory interfaces](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [8.7.2 Optional interfaces](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.7.3 Configurable interfaces](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . 39 [8.7.3.1 <User>\\_RequestIndication](#page-39-0) . . . . . . . . . . . . . . . 40 [8.7.3.2 <User>\\_AckIndication](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [8.7.3.3 <User>\\_RequestTimeoutIndication](#page-41-0) . . . . . . . . . . . 42

[8.8 Service Interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.8.1 Provided Service Ports](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . 42 [8.8.1.1 J1939Rm\\_SendAck](#page-42-0) . . . . . . . . . . . . . . . . . . . 43 [8.8.1.2 J1939Rm\\_SendRequest](#page-42-1) . . . . . . . . . . . . . . . . . 43 [8.8.1.3 J1939Rm\\_CancelRequestTimeout](#page-42-2) . . . . . . . . . . . 43 [8.8.2 Required Service Ports](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [8.8.2.1 J1939Rm\\_AckIndication](#page-43-1) . . . . . . . . . . . . . . . . . 44 [8.8.2.2 J1939Rm\\_RequestIndication](#page-43-2) . . . . . . . . . . . . . . 44 [8.8.2.3 J1939Rm\\_RequestTimeoutIndication](#page-43-3) . . . . . . . . . . 44 [8.8.3 Client-Server Interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . 45 [8.8.3.1 AppSendAck](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . 45 [8.8.3.2 AppSendRequest](#page-45-0) . . . . . . . . . . . . . . . . . . . . . 46 [8.8.3.3 AppCancelRequestTimeout](#page-46-0) . . . . . . . . . . . . . . . 47 [8.8.3.4 AppAckIndication](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [8.8.3.5 AppRequestIndication](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [8.8.3.6 AppRequestTimeoutIndication](#page-50-0) . . . . . . . . . . . . . 51 [8.8.4 Implementation Data Types](#page-51-1) . . . . . . . . . . . . . . . . . . . . 52 [8.8.4.1 J1939Rm\\_AckCode](#page-51-2) . . . . . . . . . . . . . . . . . . . 52 [8.8.4.2 J1939Rm\\_ExtIdType](#page-52-1) . . . . . . . . . . . . . . . . . . . 53 [8.8.4.3 J1939Rm\\_ExtIdInfoType](#page-52-2) . . . . . . . . . . . . . . . . . 53

6 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[9 Sequence diagrams](#page-53-0) 54

[10 Configuration specification](#page-58-0) 59

[A History of Constraints and Specification Items](#page-89-0) 90

[to AUTOSAR Release R21-11](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . 90 [A.1.1 Added Specification Items in R21-11](#page-89-2) . . . . . . . . . . . . . . . 90 [A.1.2 Changed Specification Items in R21-11](#page-89-3) . . . . . . . . . . . . . 90 [A.1.3 Deleted Specification Items in R21-11](#page-89-4) . . . . . . . . . . . . . . 90

[to AUTOSAR Release R22-11](#page-89-5) . . . . . . . . . . . . . . . . . . . . . . . . 90 [A.2.1 Added Specification Items in R22-11](#page-89-6) . . . . . . . . . . . . . . . 90 [A.2.2 Changed Specification Items in R22-11](#page-89-7) . . . . . . . . . . . . . 90 [A.2.3 Deleted Specification Items in R22-11](#page-89-8) . . . . . . . . . . . . . . 90

[to AUTOSAR Release R23-11](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . 91 [A.3.1 Added Specification Items in R23-11](#page-90-1) . . . . . . . . . . . . . . . 91 [A.3.2 Changed Specification Items in R23-11](#page-90-2) . . . . . . . . . . . . . 91

[A.1 Constraint and Specification Item History of this Document According](#page-89-1)

[A.2 Constraint and Specification Item History of this Document According](#page-89-5)

[A.3 Constraint and Specification Item History of this Document According](#page-90-0)

7 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[10.1 Containers and configuration parameters](#page-58-1) . . . . . . . . . . . . . . . . . . 59 [10.1.1 J1939Rm](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.1.2 J1939RmGeneral](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . 66 [10.1.3 J1939RmConfigSet](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.1.4 J1939RmChannel](#page-69-2) . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.1.5 J1939RmAckmRxPdu](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . 72 [10.1.6 J1939RmAckmTxPdu](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [10.1.7 J1939RmRqstRxPdu](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . 74 [10.1.8 J1939RmRqstTxPdu](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . 75 [10.1.9 J1939RmRqst2RxPdu](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . 76 [10.1.10 J1939RmRqst2TxPdu](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . 76 [10.1.11 J1939RmNode](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.1.12 J1939RmUser](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.1.13 J1939RmNmUser](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.1.14 J1939RmDcmUser](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.1.15 J1939RmCddUser](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . 80 [10.1.16 J1939RmRteUser](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.1.17 J1939RmComUser](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.1.18 J1939RmComIPdu](#page-86-1) . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2 Published Information](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89

[9.1 Reception of Request PG](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.2 Transmission of Acknowledgement PG](#page-53-2) . . . . . . . . . . . . . . . . . . . 54 [9.3 Handling of Request for a COM Pdu](#page-54-0) . . . . . . . . . . . . . . . . . . . . 55 [9.4 Handling of Request for a Diagnostic Pdu](#page-55-0) . . . . . . . . . . . . . . . . . 56 [9.5 Transmission of Request PG](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.6 Reception of Acknowledgement PG](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [9.7 Monitoring of Request Timeout](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . 57

[A.3.3 Deleted Specification Items in R23-11](#page-90-3) . . . . . . . . . . . . . . 91

[B Not Applicable Requirements](#page-91-0) 92

8 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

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

9 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

groups with [PDU1](#page-10-8) format, the [destination address](#page-10-7) is set accordingly[1](#page-8-3)

SWS SAE J1939 Transport Layer] and [\[2,](#page-11-3) SAE J1939-21]) is used.

AUTOSAR CP R23-11

, for large

answered with a negative [Acknowledgement](#page-10-9) [PG](#page-10-3) if they address a specific [destina-](#page-10-7)

The [J1939Rm](#page-10-15) also supports transmission of requests and timeout supervision for the

The terminology of J1939 differs noticeably from the usual AUTOSAR terminology. For consistency reasons, this introduction used the terms of the J1939 specification, while the remainder of this specification will use terms that are more common within

10 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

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

11 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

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

AUTOSAR\_CP\_SRS\_SAEJ1939

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-11-17"></span>[16] Requirements on BSW Modules for SAE J1939

<span id="page-11-18"></span>[17] General Requirements on Basic Software Modules

12 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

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

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-12-2"></span>[19] Specification of Standard Types

<span id="page-12-3"></span>[20] List of Basic Software Modules

<span id="page-12-0"></span>**3.2 Related specification**

<span id="page-12-4"></span>[21] System Template

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-11-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

13 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

General], which is also valid for [SAE J1939 Request Manager](#page-10-1).

quired specification for [SAE J1939 Request Manager](#page-10-1).

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

The [J1939 Request Manager](#page-10-1) only implements [Request](#page-10-4), [Request2](#page-10-11), and [Ac-](#page-10-9)

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming, and

14 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[knowledgement](#page-10-9) [PGs](#page-10-3). It does not provide support for the [Transfer](#page-10-13) [PG](#page-10-3).

construction vehicles. It is not applicable to passenger cars or light trucks.

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-14-0"></span>**5 Dependencies to other modules**

modules of the [J1939 Request Manager](#page-10-1).

PduR, [DET](#page-10-25), [CDDs](#page-10-30), and the [RTE](#page-10-28).

<span id="page-14-1"></span>**5.1 File structure**

<span id="page-14-2"></span>**5.1.1 Code file structure**

<span id="page-14-3"></span>**5.1.2 Header file structure**

[J1939RmComUser](#page-86-2) is configured.c*[\(SRS\\_BSW\\_00301\)](#page-15-1)*

one [J1939RmNmUser](#page-78-2) is configured.c*[\(SRS\\_BSW\\_00301\)](#page-15-1)*

apiServicePrefix of the [CDD](#page-10-30)'s module description file.

least one [J1939RmDcmUser](#page-78-3) is configured.c*[\(SRS\\_BSW\\_00301\)](#page-15-1)*

The [\[5,](#page-11-6) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Request Manager](#page-10-1) ([J1939Rm](#page-10-15)) has direct interfaces towards COM ([\[6,](#page-11-7) SWS Communication]), the PDU Router (PduR, [\[7,](#page-11-8) SWS PDU Router]), the J1939 Network Management module (J1939Nm, [\[8,](#page-11-9) SWS SAE J1939 Network Management]), the J1939 Diagnostic Communication Management module ( J1939Dcm, [\[9,](#page-11-10) SWS SAE J1939 Diagnostic Communication Manager]), and the [De](#page-10-24)[fault Error Tracer](#page-10-24) ([DET](#page-10-25), [\[10,](#page-11-11) SWS Default Error Tracer]), and also to application software components ([SW-Cs](#page-10-26)) via the [AUTOSAR Runtime Environment](#page-10-27) ([RTE](#page-10-28), [\[11,](#page-11-12) SWS RTE]) and [Complex Drivers](#page-10-29) ([CDD](#page-10-30), see [\[12,](#page-11-13) CDD Design And Integration Guideline] and [\[13,](#page-11-14) TPS ECU Configuration]). Besides these, there are also indirect dependencies towards the CAN Interface (CanIf, [\[14,](#page-11-15) SWS CAN Interface]) and

the Communication Manager (ComM, [\[15,](#page-11-16) SWS Communication Manager]).

The [J1939 Request Manager](#page-10-1) includes header files of COM, J1939Nm, J1939Dcm,

For details, refer to the section 5.1.6 "Code file structure" of the [\[4,](#page-11-5) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" of the [\[4,](#page-11-5) SWS BSW General], the [J1939 Request Manager](#page-10-1) needs to include the files defined below.

<span id="page-14-7"></span>**[SWS\_J1939Rm\_00114]** d[J1939Rm](#page-10-15) shall include the header file Com.h if at least one

<span id="page-14-4"></span>**[SWS\_J1939Rm\_00111]** d[J1939Rm](#page-10-15) shall include the header file J1939Nm.h if at least

<span id="page-14-5"></span>**[SWS\_J1939Rm\_00112]** d[J1939Rm](#page-10-15) shall include the header file J1939Dcm.h if at

<span id="page-14-6"></span>**[SWS\_J1939Rm\_00113]** d[J1939Rm](#page-10-15) shall include a header file named <apiServicePrefix>\_Cbk.h for every configured [J1939RmCddUser](#page-79-1).c*[\(SRS\\_BSW\\_00301\)](#page-15-1)*

Please note: [Complex driver](#page-10-29) ([CDD](#page-10-30)) APIs use the module prefix configured by the

15 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[\[SWS\\_J1939Rm\\_00074\]](#page-32-2) [\[SWS\\_J1939Rm\\_00075\]](#page-33-1) [\[SWS\\_J1939Rm\\_00076\]](#page-34-1) [\[SWS\\_J1939Rm\\_00079\]](#page-37-3) [\[SWS\\_J1939Rm\\_00080\]](#page-35-2) [\[SWS\\_J1939Rm\\_00081\]](#page-36-3) [\[SWS\\_J1939Rm\\_00082\]](#page-38-3) [\[SWS\\_J1939Rm\\_00083\]](#page-38-4) [\[SWS\\_J1939Rm\\_00084\]](#page-38-5) [\[SWS\\_J1939Rm\\_00085\]](#page-39-1) [\[SWS\\_J1939Rm\\_00086\]](#page-40-1) [\[SWS\\_J1939Rm\\_00087\]](#page-41-3)

[\[SWS\\_J1939Rm\\_00111\]](#page-14-4) [\[SWS\\_J1939Rm\\_00112\]](#page-14-5) [\[SWS\\_J1939Rm\\_00113\]](#page-14-6) [\[SWS\\_J1939Rm\\_00114\]](#page-14-7)

[\[SWS\\_J1939Rm\\_00011\]](#page-18-3) [\[SWS\\_J1939Rm\\_00033\]](#page-27-3) [\[SWS\\_J1939Rm\\_00040\]](#page-31-1) [\[SWS\\_J1939Rm\\_00041\]](#page-27-4) [\[SWS\\_J1939Rm\\_00067\]](#page-32-3) [\[SWS\\_J1939Rm\\_00068\]](#page-32-4) [\[SWS\\_J1939Rm\\_00069\]](#page-33-2) [\[SWS\\_J1939Rm\\_00070\]](#page-34-2) [\[SWS\\_J1939Rm\\_00071\]](#page-35-3) [\[SWS\\_J1939Rm\\_00096\]](#page-27-5)

[\[SWS\\_J1939Rm\\_00012\]](#page-17-4) [\[SWS\\_J1939Rm\\_00037\]](#page-29-3)

[\[SWS\\_J1939Rm\\_00013\]](#page-18-6) [\[SWS\\_J1939Rm\\_00038\]](#page-29-4)

[\[SWS\\_J1939Rm\\_00002\]](#page-19-2) [\[SWS\\_J1939Rm\\_00003\]](#page-19-3) [\[SWS\\_J1939Rm\\_00007\]](#page-19-4) [\[SWS\\_J1939Rm\\_00008\]](#page-20-2) [\[SWS\\_J1939Rm\\_00063\]](#page-39-2) [\[SWS\\_J1939Rm\\_00100\]](#page-43-4) [\[SWS\\_J1939Rm\\_00107\]](#page-48-1) [\[SWS\\_J1939Rm\\_00115\]](#page-20-3) [\[SWS\\_J1939Rm\\_00116\]](#page-19-5) [\[SWS\\_J1939Rm\\_00122\]](#page-18-7)

[\[SWS\\_J1939Rm\\_00026\]](#page-23-1) [\[SWS\\_J1939Rm\\_00027\]](#page-23-2) [\[SWS\\_J1939Rm\\_00028\]](#page-23-3) [\[SWS\\_J1939Rm\\_00064\]](#page-40-2) [\[SWS\\_J1939Rm\\_00066\]](#page-23-4) [\[SWS\\_J1939Rm\\_00101\]](#page-43-5) [\[SWS\\_J1939Rm\\_00106\]](#page-47-1) [\[SWS\\_J1939Rm\\_00125\]](#page-23-5)

[\[SWS\\_J1939Rm\\_00016\]](#page-21-2) [\[SWS\\_J1939Rm\\_00021\]](#page-22-1) [\[SWS\\_J1939Rm\\_00022\]](#page-22-2) [\[SWS\\_J1939Rm\\_00023\]](#page-22-3) [\[SWS\\_J1939Rm\\_00025\]](#page-22-4) [\[SWS\\_J1939Rm\\_00054\]](#page-31-2) [\[SWS\\_J1939Rm\\_00097\]](#page-42-3) [\[SWS\\_J1939Rm\\_00104\]](#page-45-1) [\[SWS\\_J1939Rm\\_00117\]](#page-21-3) [\[SWS\\_J1939Rm\\_00118\]](#page-22-5)

[\[SWS\\_J1939Rm\\_00008\]](#page-20-2) [\[SWS\\_J1939Rm\\_00009\]](#page-20-4) [\[SWS\\_J1939Rm\\_00018\]](#page-21-5) [\[SWS\\_J1939Rm\\_00019\]](#page-21-6) [\[SWS\\_J1939Rm\\_00020\]](#page-21-7) [\[SWS\\_J1939Rm\\_00056\]](#page-34-3) [\[SWS\\_J1939Rm\\_00098\]](#page-42-4) [\[SWS\\_J1939Rm\\_00103\]](#page-44-2)

[\[SWS\\_J1939Rm\\_00011\]](#page-18-3)

[\[SWS\\_J1939Rm\\_00039\]](#page-30-2)

[\[SWS\\_J1939Rm\\_00073\]](#page-18-5)

[\[SWS\\_J1939Rm\\_00126\]](#page-21-1)

[\[SWS\\_J1939Rm\\_00124\]](#page-21-4)

[\[SWS\\_J1939Rm\\_00123\]](#page-20-5)

The following tables reference the requirements specified in [\[16,](#page-11-17) SRS SAE J1939] and [\[17,](#page-11-18) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

<span id="page-15-0"></span>**6 Requirements Tracing**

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

16 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-15-6"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_J1939Rm\\_00043\]](#page-37-4) [\[SWS\\_J1939Rm\\_00072\]](#page-18-4)

component that is not required in the ECU shall be configurable at

<span id="page-15-12"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-15-1"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-15-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-15-5"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-15-11"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-2"></span>**[SRS\_J1939\_00012]** The J1939 Request Manager shall

<span id="page-15-3"></span>**[SRS\_J1939\_00013]** The J1939 Request Manager shall

<span id="page-15-7"></span>**[SRS\_J1939\_00014]** The J1939 Request Manager shall

<span id="page-15-9"></span>**[SRS\_J1939\_00015]** The J1939 Request Manager shall

<span id="page-15-10"></span>**[SRS\_J1939\_00016]** The J1939 Request Manager shall

<span id="page-15-8"></span>**[SRS\_J1939\_00017]** The J1939 Request Manager shall

initialization

shutdown

pre-compile-time

development errors.

detecting an error

implementation

not fulfilled by this document.

[\[SWS\\_J1939Rm\\_00017\]](#page-23-6) [\[SWS\\_J1939Rm\\_00024\]](#page-22-6) [\[SWS\\_J1939Rm\\_00029\]](#page-24-1) [\[SWS\\_J1939Rm\\_00030\]](#page-24-2) [\[SWS\\_J1939Rm\\_00055\]](#page-32-5) [\[SWS\\_J1939Rm\\_00065\]](#page-41-4) [\[SWS\\_J1939Rm\\_00099\]](#page-42-5) [\[SWS\\_J1939Rm\\_00102\]](#page-43-6) [\[SWS\\_J1939Rm\\_00105\]](#page-46-1) [\[SWS\\_J1939Rm\\_00108\]](#page-50-1)

[\[SWS\\_J1939Rm\\_00119\]](#page-17-5) [\[SWS\\_J1939Rm\\_00120\]](#page-17-6) [\[SWS\\_J1939Rm\\_00121\]](#page-17-7) [\[SWS\\_J1939Rm\\_00122\]](#page-18-7) [\[SWS\\_J1939Rm\\_00123\]](#page-20-5) [\[SWS\\_J1939Rm\\_00124\]](#page-21-4)

[\[SWS\\_J1939Rm\\_00127\]](#page-24-3) [\[SWS\\_J1939Rm\\_00128\]](#page-24-4)

[\[SWS\\_J1939Rm\\_00125\]](#page-23-5)

[\[SWS\\_J1939Rm\\_00129\]](#page-25-2)

4

**Table 6.1: RequirementsTracing**

17 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Requirement Description Satisfied by**

outgoing requests

support timeout supervision for

route incoming requests and acknowledgements to connected

<span id="page-16-1"></span>**[SRS\_J1939\_00026]** The J1939 Request Manager shall

<span id="page-16-0"></span>**[SRS\_J1939\_00049]** J1939 Modules shall support Meta Data

<span id="page-16-2"></span>**[SRS\_J1939\_00050]** The J1939 Request Manager shall

channels

This chapter defines the behavior of the [J1939 Request Manager](#page-10-1). The API of the

On one side, the [J1939 Request Manager](#page-10-1) is responsible for routing incoming [RQST](#page-10-5) and [RQST2](#page-10-12) [PGs](#page-10-3) to the correct destination, and to provide an infrastructure for sending

On the other side, the [J1939 Request Manager](#page-10-1) also provides an infrastructure to send [RQST](#page-10-5) and [RQST2](#page-10-12) [PGs](#page-10-3), and to supervise timeout of the response(s), including but

The [J1939 Request Manager](#page-10-1) uses meta data items of type CAN\_ID\_32 of the received and transmitted [ACKM](#page-10-10) and [RQST](#page-10-5) [PGs](#page-10-3) to access the [source address](#page-10-31), the

<span id="page-17-5"></span>**[SWS\_J1939Rm\_00119]** dMeta data items of type CAN\_ID\_32 contain the [source](#page-10-31)

<span id="page-17-6"></span>**[SWS\_J1939Rm\_00120]** dMeta data items of type CAN\_ID\_32 contain the [destina-](#page-10-7)

<span id="page-17-7"></span>**[SWS\_J1939Rm\_00121]** dMeta data items of type CAN\_ID\_32 contain the priority in the bits 2-4 of the first (most significant) byte, where bit 0 is the least significant bit of a

This section contains description of auxiliary functionality of the [J1939 Request](#page-10-1)

The [J1939 Request Manager](#page-10-1) is initialized via [J1939Rm\\_Init](#page-29-5), and de-initialized via [J1939Rm\\_DeInit](#page-29-6). Except for [J1939Rm\\_GetVersionInfo](#page-30-3) and [J1939Rm\\_Init](#page-29-5), the API functions of the [J1939 Request Manager](#page-10-1) may only be called after the mod-

<span id="page-17-4"></span>**[SWS\_J1939Rm\_00012]** dA call to [J1939Rm\\_Init](#page-29-5) initializes all internal variables and sets the [J1939 Request Manager](#page-10-1) to the initialized state.c*[\(SRS\\_J1939\\_00012\)](#page-15-2)*

18 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[destination address](#page-10-7), and the priority which are encoded in the CAN ID.

[address](#page-10-31) in the fourth (least significant) byte.c*[\(SRS\\_J1939\\_00049\)](#page-16-0)*

[tion address](#page-10-7) in the third byte.c*[\(SRS\\_J1939\\_00049\)](#page-16-0)*

module is defined in chapter [8,](#page-27-0) while the configuration is defined in chapter [10.](#page-58-0)

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Overview**

responding [ACKM](#page-10-10) [PGs](#page-10-3).

not limited to [ACKM](#page-10-10) [PGs](#page-10-3).

byte.c*[\(SRS\\_J1939\\_00049\)](#page-16-0)*

<span id="page-17-2"></span>**7.2 Module Handling**

ule has been properly initialized.

[Manager](#page-10-1).

<span id="page-17-3"></span>**7.2.1 Initialization**

<span id="page-18-6"></span>**[SWS\_J1939Rm\_00013]** dA call to [J1939Rm\\_DeInit](#page-29-6) sets the [J1939 Request](#page-10-1)

<span id="page-18-3"></span>**[SWS\_J1939Rm\_00011]** dWhen [J1939Rm\\_Init](#page-29-5) is called in initialized state, the [J1939 Request Manager](#page-10-1) shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939RM\\_E\\_REINIT](#page-25-3) if development error detection is enabled (see [J1939RmDevErrorDetect](#page-66-0)).c*[\(SRS\\_BSW\\_00350,](#page-15-4) [SRS\\_-](#page-15-5)*

To be able to measure times, the [J1939 Request Manager](#page-10-1) is triggered cyclically via

<span id="page-18-4"></span>**[SWS\_J1939Rm\_00072]** dThe [J1939 Request Manager](#page-10-1) shall use the [J1939Rm\\_-](#page-37-5)

In general, request handling is only active when the ECU is online (see [\[8,](#page-11-9) SWS SAE J1939 Network Management] for details). The exceptions to this rule are received and transmitted requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3), which must be possible in all cases. The [J1939 Request Manager](#page-10-1) provides an API that is used by the BSW Mode

<span id="page-18-5"></span>**[SWS\_J1939Rm\_00073]** dDuring initialization via [J1939Rm\\_Init](#page-29-5), the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) assumes the offline state for all nodes on all channels.c*[\(SRS\\_-](#page-15-2)*

**[SWS\_J1939Rm\_00014]** dA call to [J1939Rm\\_SetState](#page-30-4) sets the state of a node's

**[SWS\_J1939Rm\_00015]** dIn the offline state, the [J1939 Request Manager](#page-10-1) only processes requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3), while timeout supervision and ac-

The [J1939 Request Manager](#page-10-1) receives request [PGs](#page-10-3) ([RQST](#page-10-5) and [RQST2](#page-10-12)) via [J1939Rm\\_RxIndication](#page-35-4) from the CAN Interface. The [J1939 Request Man](#page-10-1)[ager](#page-10-1) shall use the meta data item type CAN\_ID\_32 to be able to identify the sender,

<span id="page-18-7"></span>**[SWS\_J1939Rm\_00122]** dThe [J1939 Request Manager](#page-10-1) shall use a meta data [i](#page-10-7)tem of type CAN\_ID\_32 to determine the [source address](#page-10-31), [destination ad-](#page-10-7)

19 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[Manager](#page-10-1) back to the uninitialized state.c*[\(SRS\\_J1939\\_00013\)](#page-15-3)*

[MainFunction](#page-37-5) for timing related purposes.c*[\(SRS\\_BSW\\_00478\)](#page-15-6)*

Manager (BswM) to notify the J1939 communication state.

knowledgement handling are completely disabled.c*()*

the [destination address](#page-10-7), and the priority of the request.

*[BSW\\_00386\)](#page-15-5)*

*[J1939\\_00012\)](#page-15-2)*

channel to online or offline.c*()*

<span id="page-18-2"></span>**7.4 Reception of Requests**

<span id="page-18-0"></span>**7.2.2 Timing Related Functionality**

<span id="page-18-1"></span>**7.3 Communication State Handling**

the [J1939Rm\\_MainFunction](#page-37-5).

[dress](#page-10-7), and priority of received request [PGs](#page-10-3).c*[\(SRS\\_J1939\\_00014,](#page-15-7) [SRS\\_J1939\\_-](#page-16-0)*

<span id="page-19-4"></span>**[SWS\_J1939Rm\_00007]** dThe [J1939 Request Manager](#page-10-1) shall only accept requests addressed to the whole network (global [DA](#page-10-32)), or to one of the configured ad-

Requests for the [AddressClaimed](#page-10-16) [PG](#page-10-3) ([AC](#page-10-33), [PGN](#page-10-6) = 0x0EE00) always go to the J1939 Network Management module. Requests for the DMx [PGs](#page-10-3) (DM01 to DM57) always go to the J1939 Diagnostic Communication Manager, the destination of these

Besides forwarding to the J1939 Network Management module, the J1939 Diagnostic Communication Manager, and [CDDs](#page-10-30), the [J1939 Request Manager](#page-10-1)

Forwarding to other [BSW](#page-10-18) modules is done via the generic callout function [User\\_Re](#page-39-3)[questIndication](#page-39-3). Forwarding to [SW-C](#page-10-26) uses a dedicated service port function with

<span id="page-19-2"></span>**[SWS\_J1939Rm\_00002]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is configured via [J1939RmUserRequestPGN](#page-79-2) to trigger either the J1939 Diagnostic Communication Manager or a [CDD](#page-10-30), the [J1939 Request Manager](#page-10-1) shall call the corresponding

<span id="page-19-5"></span>**[SWS\_J1939Rm\_00116]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is [AddressClaimed](#page-10-16) ([AC](#page-10-33), 0x0EE00), the [J1939 Request Manager](#page-10-1) shall call

<span id="page-19-3"></span>**[SWS\_J1939Rm\_00003]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is configured via [J1939RmUserRequestPGN](#page-85-0) to be forwarded to the [RTE](#page-10-28), the [J1939 Request Man-](#page-10-1)

If COM is configured as destination for the request of a certain [PGN](#page-10-6), the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) will prepare the [MetaData](#page-10-34), and request COM to send the [PDU](#page-10-19) with the [MetaData](#page-10-34) provided via Com\_TriggerIPDUSendWithMetaData. This sequence

20 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[ager](#page-10-1) shall call the corresponding service port function.c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

can also forward requests to [SW-Cs](#page-10-26), and trigger COM to send requested [PGs](#page-10-3).

dresses of the ECU (see [J1939RmNmNodeRef](#page-77-1)).c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

and other [PGNs](#page-10-6) is configured via [J1939RmUserRequestPGN](#page-79-2).

the same signature as the [User\\_RequestIndication](#page-39-3).

[User\\_RequestIndication](#page-39-3).c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

J1939Nm\_RequestIndication.c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

<span id="page-19-1"></span>**7.4.2 Request Handling via COM**

is shown in Figure [9.3.](#page-54-1)

*[00049\)](#page-16-0)*

<span id="page-19-0"></span>**7.4.1 Request Forwarding**

<span id="page-20-3"></span>**[SWS\_J1939Rm\_00115]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) is configured via [J1939RmComIPduPGN](#page-88-1) to be handled via COM, and when the [extended identi](#page-10-14)[fier bytes](#page-10-14) of an [RQST2](#page-10-12) match the multiplexor values of a multiplexed message, the [J1939 Request Manager](#page-10-1) shall prepare the [MetaData](#page-10-34) from the given information and provide it to COM via Com\_TriggerIPDUSendWithMetaData together with the PduId of the transmitted COM [I-PDU](#page-10-19) referenced by [J1939RmComIPduRef](#page-88-2).c*[\(SRS\\_-](#page-15-7)*

The [J1939 Request Manager](#page-10-1) shall respond to requests for unknown [PGNs](#page-10-6) with a [NACK](#page-10-35), but only when the request was sent to a specific [destination address](#page-10-7).

<span id="page-20-2"></span>**[SWS\_J1939Rm\_00008]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-10-6) or the requested [extended identifier bytes](#page-10-14) are not configured, and the [destina](#page-10-7)[tion address](#page-10-7) is not the broadcast address, the [J1939 Request Manager](#page-10-1) shall call PduR\_J1939RmTransmit to send a negative acknowledgement ([NACK](#page-10-35)).c*[\(SRS\\_-](#page-15-7)*

For unknown [PGNs](#page-10-6), the [J1939 Request Manager](#page-10-1) transmits a negative acknowledgement by itself (see section [7.4.3](#page-20-0) above). Modules that receive requests from the [J1939 Request Manager](#page-10-1) may use the API [J1939Rm\\_SendAck](#page-34-4) to transmit the acknowledgement variants defined by the J1939 standard (see section 5.4.4 in [\[2,](#page-11-3) SAE

The [Acknowledgement](#page-10-9) [PG](#page-10-3) is supposed to have a fixed [destination address](#page-10-7) (0xFF), configured via CanIfTxPduCanId in the CAN Interface. The [J1939 Re](#page-10-1)[quest Manager](#page-10-1) shall use the meta data item type CAN\_ID\_32 so that it can modify

<span id="page-20-4"></span>**[SWS\_J1939Rm\_00009]** dWhen a [BSW](#page-10-18) module, a [CDD](#page-10-30), or an [SW-C](#page-10-26) (via service port and [RTE](#page-10-28)) calls [J1939Rm\\_SendAck](#page-34-4), the [J1939 Request Manager](#page-10-1) shall call PduR\_J1939RmTransmit to send the required acknowledgement.c*[\(SRS\\_J1939\\_-](#page-15-8)*

<span id="page-20-5"></span>**[SWS\_J1939Rm\_00123]** dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-10-31) and priority of transmitted

There is only one [I-PDU](#page-10-19) available to send [Acknowledgement](#page-10-9) [PGs](#page-10-3). Still, it must be ensured, that no [Acknowledgement](#page-10-9) [PG](#page-10-3) is lost, even when a new transmission is

21 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[Acknowledgement](#page-10-9) [PGs](#page-10-3).c*[\(SRS\\_J1939\\_00017,](#page-15-8) [SRS\\_J1939\\_00049\)](#page-16-0)*

*[J1939\\_00014\)](#page-15-7)*

J1939-21]).

*[00017\)](#page-15-8)*

<span id="page-20-0"></span>**7.4.3 Request of Unknown PGNs**

*[J1939\\_00014,](#page-15-7) [SRS\\_J1939\\_00017\)](#page-15-8)*

the priority and [source address](#page-10-31).

<span id="page-20-1"></span>**7.5 Transmission of Acknowledgements**

initiated while this [I-PDU](#page-10-19) is already occupied by another transmission. To achieve this,

<span id="page-21-5"></span>**[SWS\_J1939Rm\_00018]** dTransmission requests for the [Acknowledgement](#page-10-9) [PG](#page-10-3) shall be queued when a previous transmission of this [PG](#page-10-3) is still pending. The size of this

<span id="page-21-6"></span>**[SWS\_J1939Rm\_00019]** dThe [J1939 Request Manager](#page-10-1) shall use the [J1939Rm\\_-](#page-36-4) [TxConfirmation](#page-36-4) with result E\_OK of the associated [I-PDU](#page-10-19) to trigger transmission of

<span id="page-21-7"></span>**[SWS\_J1939Rm\_00020]** dIf the [J1939Rm\\_TxConfirmation](#page-36-4) is called with result E\_NOT\_OK, the [J1939 Request Manager](#page-10-1) shall flush the [Acknowledgement](#page-10-9) [PG](#page-10-3)

The acknowledgement type (Control byte), the [extended identifier bytes](#page-10-14), and the Address parameter of the [Acknowledgement](#page-10-9) [PG](#page-10-3) are set according to the arguments of the [J1939Rm\\_SendAck](#page-34-4) function. The [destination address](#page-10-7) is always

<span id="page-21-1"></span>**[SWS\_J1939Rm\_00126]** dWhen an acknowledgement is sent, it shall also be handled internally as if it was received via [J1939Rm\\_RxIndication](#page-35-4).c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

As stated in section [7.1,](#page-17-1) the [J1939 Request Manager](#page-10-1) also supports transmission of requests, reception of responding acknowledgements, and timeout supervision for

To trigger the transmission of a request, the [J1939 Request Manager](#page-10-1) provides the

The [J1939 Request Manager](#page-10-1) shall use the meta data item type CAN\_ID\_32 to be able to set the priority and the source and [destination address](#page-10-7) freely. The CAN Interface must be configured such that the [PDUF](#page-10-22) and data page bits are fixed, while

<span id="page-21-2"></span>**[SWS\_J1939Rm\_00016]** dWhen a [BSW](#page-10-18) module, a [CDD](#page-10-30), or an [SW-C](#page-10-26) (via service port and [RTE](#page-10-28)) calls [J1939Rm\\_SendRequest](#page-31-3), the [J1939 Request Manager](#page-10-1) shall call

<span id="page-21-3"></span>**[SWS\_J1939Rm\_00117]** dWhen no [extended identifier bytes](#page-10-14) are provided with [J1939Rm\\_SendRequest](#page-31-3), J1939Rm shall send an [RQST](#page-10-5) [PG](#page-10-3). When one or more extended identifier bytes are provided, an [RQST2](#page-10-12) [PG](#page-10-3) shall be sent.c*[\(SRS\\_J1939\\_-](#page-15-10)*

<span id="page-21-4"></span>**[SWS\_J1939Rm\_00124]** dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-10-31), [destination address](#page-10-7),

22 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

PduR\_J1939RmTransmit to send the request.c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

the [J1939 Request Manager](#page-10-1) needs to queue [Acknowledgement](#page-10-9) [PGs](#page-10-3).

queue is determined by [J1939RmAckQueueSize](#page-69-3).c*[\(SRS\\_J1939\\_00017\)](#page-15-8)*

pending [Acknowledgement](#page-10-9) [PGs](#page-10-3).c*[\(SRS\\_J1939\\_00017\)](#page-15-8)*

the global address, as defined in [\[2,](#page-11-3) SAE J1939-21].

<span id="page-21-0"></span>**7.6 Transmission of Requests**

the remaining bits of the CAN ID are variable.

API [J1939Rm\\_SendRequest](#page-31-3).

the responses.

*[00016\)](#page-15-10)*

queue.c*[\(SRS\\_J1939\\_00017\)](#page-15-8)*

and priority of transmitted [Request](#page-10-4) and [Request2](#page-10-11) [PGs](#page-10-3).c*[\(SRS\\_J1939\\_00016,](#page-15-10) [SRS\\_-](#page-16-0)*

There is only one [I-PDU](#page-10-19) available to send [Request](#page-10-4) [PGs](#page-10-3), and one for [Request2](#page-10-11) [PGs](#page-10-3). Still, it must be ensured that no request [PG](#page-10-3) is lost, even when a new transmission is initiated while this [I-PDU](#page-10-19) is already occupied by another transmission. To achieve this,

<span id="page-22-1"></span>**[SWS\_J1939Rm\_00021]** dTransmission requests for the [Request](#page-10-4) [PG](#page-10-3) shall be queued when a previous transmission of this [PG](#page-10-3) is still pending. The size of this queue is

<span id="page-22-5"></span>**[SWS\_J1939Rm\_00118]** dTransmission requests for the [Request2](#page-10-11) [PG](#page-10-3) shall be queued when a previous transmission of this [PG](#page-10-3) is still pending. The size of this queue

<span id="page-22-2"></span>**[SWS\_J1939Rm\_00022]** dThe [J1939 Request Manager](#page-10-1) shall use the [J1939Rm\\_-](#page-36-4) [TxConfirmation](#page-36-4) with result E\_OK of the associated [I-PDU](#page-10-19) to trigger transmission of

<span id="page-22-3"></span>**[SWS\_J1939Rm\_00023]** dIf the [J1939Rm\\_TxConfirmation](#page-36-4) is called with result E\_NOT\_OK, the [J1939 Request Manager](#page-10-1) shall flush the corresponding request [PG](#page-10-3)

To be able to do timeout supervision, the [J1939 Request Manager](#page-10-1) needs to remember the initiator, the [destination address](#page-10-7), [extended identifier](#page-10-14)

<span id="page-22-6"></span>**[SWS\_J1939Rm\_00024]** dWhen [J1939Rm\\_SendRequest](#page-31-3) is called with the parameter checkTimeout set to TRUE and a [destination address](#page-10-7) that is not the broadcast address (0xFF), and timeout handling is enabled for the caller via [J1939RmUserTimeoutSupervision](#page-86-3): The [J1939 Request Manager](#page-10-1) shall store (separately for each node) the calling module's user ID, the [PGN](#page-10-6), [extended iden](#page-10-14)[tifier bytes](#page-10-14), the [source address](#page-10-31), and the [destination address](#page-10-7) of the re-

Finally, requests to the global address must also be handled internally as described in

<span id="page-22-4"></span>**[SWS\_J1939Rm\_00025]** dWhen a request is sent with the global [destination ad](#page-10-7)[dress](#page-10-7), it shall also be handled internally as if it was received via [J1939Rm\\_RxIndi-](#page-35-4)

The [J1939 Request Manager](#page-10-1) receives [Acknowledgement](#page-10-9) [PGs](#page-10-3) ([ACKM](#page-10-10)) via [J1939Rm\\_RxIndication](#page-35-4) from the CAN Interface. The [J1939 Request Manager](#page-10-1) shall use the meta data item type CAN\_ID\_32 to be able to identify the priority and the

23 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

the [J1939 Request Manager](#page-10-1) needs to queue request [PGs](#page-10-3).

pending [Request](#page-10-4) and [Request2](#page-10-11) [PGs](#page-10-3).c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

determined by [J1939RmRequestQueueSize](#page-70-0).c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

is determined by [J1939RmRequest2QueueSize](#page-69-0).c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

*[J1939\\_00049\)](#page-16-0)*

queue.c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

quest.c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

[cation](#page-35-4).c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

sender of the acknowledgement.

<span id="page-22-0"></span>**7.7 Reception of Acknowledgements**

section [7.4.](#page-18-2)

[bytes](#page-10-14), and the [PGN](#page-10-6) of the request.

<span id="page-23-5"></span>**[SWS\_J1939Rm\_00125]** dThe [J1939 Request Manager](#page-10-1) shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-10-31) and priority of received

<span id="page-23-1"></span>**[SWS\_J1939Rm\_00026]** dThe [J1939 Request Manager](#page-10-1) shall only accept acknowledgements where the AddressAcknowledged is set to one of the configured ad-

The scheduling of received [Acknowledgement](#page-10-9) [PGs](#page-10-3) is configured similarly to the Request [PG](#page-10-3), see section [7.4.1,](#page-19-0) but the destinations are restricted to [CDD](#page-10-30) and Application, because the J1939Nm and the J1939Dcm currently do not need to request any infor-

<span id="page-23-4"></span>**[SWS\_J1939Rm\_00066]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of an acknowledgement which matches a pending request (acknowledged [PGN](#page-10-6), [source address](#page-10-31), acknowledged address), the [J1939](#page-10-1) [Request Manager](#page-10-1) shall call the [User\\_AckIndication](#page-40-3) or the service port function

<span id="page-23-2"></span>**[SWS\_J1939Rm\_00027]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged [PGN](#page-10-6) is configured via [J1939RmUserAckPGN](#page-80-0) to trigger a [CDD](#page-10-30), the [J1939 Request Manager](#page-10-1) shall call the corresponding [User\\_AckIndi-](#page-40-3)

<span id="page-23-3"></span>**[SWS\_J1939Rm\_00028]** dWhen [J1939Rm\\_RxIndication](#page-35-4) is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged [PGN](#page-10-6) is configured via [J1939RmUserAckPGN](#page-83-1) to be forwarded to the [RTE](#page-10-28), the [J1939 Request Manager](#page-10-1) shall call the corresponding

The SAE J1939 specification [\[2,](#page-11-3) SAE J1939-21] defines a maximum delay of 200ms for the answer to a request. This delay is not supervised by the [J1939 Request](#page-10-1) [Manager](#page-10-1). On the other hand, the timeout of 1.25s for the reception of the answer to a request will be supervised by the [J1939 Request Manager](#page-10-1), if configured accordingly via [J1939RmUserTimeoutSupervision](#page-86-3). In that case, when the request is transmitted, the timer is started and the request data is stored as described in

<span id="page-23-6"></span>**[SWS\_J1939Rm\_00017]** dIf timeout supervision is enabled for the caller of [J1939Rm\\_SendRequest](#page-31-3) via [J1939RmUserTimeoutSupervision](#page-86-3), and the parameter checkTimeout is TRUE, and the [destination address](#page-10-7) is not the broadcast address (0xFF): The [J1939 Request Manager](#page-10-1) shall start timeout supervision.c*[\(SRS\\_-](#page-16-1)*

24 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[Acknowledgement](#page-10-9) [PGs](#page-10-3).c*[\(SRS\\_J1939\\_00015,](#page-15-9) [SRS\\_J1939\\_00049\)](#page-16-0)*

dresses of the ECU (see [J1939RmNmNodeRef](#page-77-1)).c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

corresponding to the stored user ID.c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

mation from other ECUs.

[cation](#page-40-3).c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

<span id="page-23-0"></span>**7.8 Timeout Supervision**

[\[SWS\\_J1939Rm\\_00024\]](#page-22-6).

*[J1939\\_00026\)](#page-16-1)*

service port function.c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

<span id="page-24-1"></span>**[SWS\_J1939Rm\_00029]** dWhen an acknowledgement matching the request is received, when [J1939Rm\\_CheckReceivedComIPdu](#page-36-0) is called which matches the request, or when a [CDD](#page-10-30) or an application [SW-C](#page-10-26) calls [J1939Rm\\_CancelRequestTime-](#page-32-0)

<span id="page-24-2"></span>**[SWS\_J1939Rm\_00030]** dIf the timeout supervision for a request reaches 1.25s, the [J1939 Request Manager](#page-10-1) shall call the [User\\_RequestTimeoutIndication](#page-41-5) corresponding to the userId parameter of the initial [J1939Rm\\_SendRequest](#page-31-3).c*[\(SRS\\_-](#page-16-1)*

Depending on the configuration of J1939NmSharedAddressSpace and J1939NmExternalNodeGatewayedChannelRef referring to J1939NmChannels that reference the same ComMChannels as the [J1939RmChannel](#page-69-4)s, the [Re](#page-10-4)[quest](#page-10-4), [Request2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3) need to be routed from one

<span id="page-24-3"></span>**[SWS\_J1939Rm\_00127]** dIf [J1939RmGatewaySupport](#page-66-1) is enabled, and a [J1939RmChannel](#page-69-4) is linked to another [J1939RmChannel](#page-69-4) via a J1939NmSharedAddressSpace: All [Request](#page-10-4), [Request2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3) that are received on the first [J1939RmChannel](#page-69-4) shall be forwarded to the second

Note: The complete path between two [J1939RmChannel](#page-69-4)s linked via a

[J1939RmChannel](#page-69-4) → [J1939RmComMNetworkHandleRef](#page-70-1) → ComM-Channel ← J1939NmComMNetworkHandleRef ← J1939NmChannel ← J1939NmSharedChannelRef ← J1939NmSharedAddressSpace → J1939NmSharedChannelRef → J1939NmChannel →

<span id="page-24-4"></span>**[SWS\_J1939Rm\_00128]** dIf [J1939RmGatewaySupport](#page-66-1) is enabled, and a [J1939RmChannel](#page-69-4) is referenced by another [J1939RmChannel](#page-69-4) via a J1939NmExternalNodeGatewayedChannelRef: All [Request](#page-10-4), [Request2](#page-10-11), and [Acknowledgement](#page-10-9) [PGs](#page-10-3) that are received on the first [J1939RmChannel](#page-69-4) shall be

Note: The complete path between two [J1939RmChannel](#page-69-4)s linked via a

[J1939RmChannel](#page-69-4) → [J1939RmComMNetworkHandleRef](#page-70-1) → ComMChannel ← J1939NmComMNetworkHandleRef ← J1939NmChannel ← J1939NmExternalNodeGatewayedChannelRef ← J1939NmExternalNode → J1939NmExternalNodeChannelRef → J1939NmChannel

25 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939NmComMNetworkHandleRef → ComMChannel ←

[J1939RmComMNetworkHandleRef](#page-70-1) ← [J1939RmChannel](#page-69-4)

J1939NmExternalNodeGatewayedChannelRef is:

forwarded to the second [J1939RmChannel](#page-69-4).c*[\(SRS\\_J1939\\_00050\)](#page-16-2)*

[out](#page-32-0), the timeout supervision of the request is stopped.c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

<span id="page-24-0"></span>**7.9 Routing of Requests and Acknowledgements**

*[J1939\\_00026\)](#page-16-1)*

[J1939RmChannel](#page-69-4) to another.

[J1939RmChannel](#page-69-4).c*[\(SRS\\_J1939\\_00050\)](#page-16-2)*

J1939NmSharedAddressSpace is:

→ J1939NmComMNetworkHandleRef → ComMChannel ←

<span id="page-25-2"></span>**[SWS\_J1939Rm\_00129]** d[Request](#page-10-4) and [Request2](#page-10-11) [PGs](#page-10-3) shall only be forwarded if the [destination address](#page-10-7) of the [PG](#page-10-3) is the global address (0xFF) or a [destination](#page-10-7) [address](#page-10-7) that does not correspond to any J1939NmNodePreferredAddress referenced by a [J1939RmNode](#page-76-1) that references the [J1939RmChannel](#page-69-4) on which the [PG](#page-10-3) was

The section 7.2 "Error Handling" of the [\[4,](#page-11-5) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme

Based on this foundation, this section specifies particular errors arranged in the re-

**[SWS\_J1939Rm\_00031] Definiton of development errors in module J1939Rm** d

*Type of error Related error code Error value*

The Init API was called twice J1939RM\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939RM\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID J1939RM\_E\_INVALID\_PDU\_SDU\_ID 0x11

An API was called with an illegal user ID J1939RM\_E\_INVALID\_USER 0x14 An API was called with an unknown or illegal PGN J1939RM\_E\_INVALID\_PGN 0x15 An API was called with an illegal priority J1939RM\_E\_INVALID\_PRIO 0x16 An API was called with an illegal node address J1939RM\_E\_INVALID\_ADDRESS 0x17 An API was called with an illegal Boolean option J1939RM\_E\_INVALID\_OPTION 0x18 An API was called with an illegal AckCode J1939RM\_E\_INVALID\_ACK\_CODE 0x19 An API was called with an illegal node ID J1939RM\_E\_INVALID\_NODE\_ID 0x1a

26 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939RM\_E\_UNINIT 0x01

<span id="page-25-8"></span><span id="page-25-4"></span><span id="page-25-3"></span>J1939RM\_E\_INIT\_FAILED 0x03

<span id="page-25-6"></span><span id="page-25-5"></span>J1939RM\_E\_INVALID\_NETWORK\_ID 0x12

<span id="page-25-13"></span><span id="page-25-12"></span><span id="page-25-10"></span><span id="page-25-9"></span>J1939RM\_E\_INVALID\_STATE 0x13

<span id="page-25-16"></span><span id="page-25-15"></span><span id="page-25-14"></span><span id="page-25-11"></span><span id="page-25-7"></span>J1939RM\_E\_INVALID\_EXTID\_INFO 0x1b

[J1939RmComMNetworkHandleRef](#page-70-1) ← [J1939RmChannel](#page-69-4)

consisting of five error types which may occur in [BSW](#page-10-18) modules.

received.c*[\(SRS\\_J1939\\_00050\)](#page-16-2)*

<span id="page-25-0"></span>**7.10 Error Classification**

spective subsections below.

<span id="page-25-1"></span>**7.10.1 Development Errors**

An API was called while the module was

J1939Rm\_Init was called with an invalid

An API service was called with wrong network

The API J1939Rm\_SetState was called with a

An API was called with invalid extended identifier

uninitialized

handle

bytes

c*()*

wrong state

configuration pointer

<span id="page-26-0"></span>**7.10.2 Runtime Errors**

<span id="page-26-1"></span>**7.10.3 Transient Faults**

There are no transient faults.

<span id="page-26-2"></span>**7.10.4 Production Errors**

There are no production errors.

<span id="page-26-3"></span>**7.10.5 Extended Production Errors**

There are no extended production errors.

27 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

Runtime errors have not yet been classified.

The [J1939 Request Manager](#page-10-1) performs parameter checks for all called APIs. It reports the development error [J1939RM\\_E\\_PARAM\\_POINTER](#page-25-4) when a call provides a NULL pointer, [J1939RM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-25-5) when a check of a [PDU](#page-10-19) ID fails, [J1939RM\\_E\\_INVALID\\_NETWORK\\_ID](#page-25-6) when a check of a network handle fails, and

[J1939RM\\_E\\_PARAM\\_POINTER](#page-25-4) shall be reported as specified in [\[4,](#page-11-5) SWS BSW Gen-

<span id="page-27-3"></span>**[SWS\_J1939Rm\_00033]** dIf development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the [J1939 Request Manager](#page-10-1) shall check PduId-Type parameters ([PDU](#page-10-19) IDs) of its API functions against the configured IDs, and shall report the development error [J1939RM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-25-5) when an unknown

<span id="page-27-4"></span>**[SWS\_J1939Rm\_00041]** dIf development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the [J1939 Request Manager](#page-10-1) shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of ComM, and shall report the development error [J1939RM\\_E\\_INVALID\\_NETWORK\\_ID](#page-25-6) when an unknown handle is provided by the

<span id="page-27-5"></span>**[SWS\_J1939Rm\_00096]** dIf development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the [J1939 Request Manager](#page-10-1) shall check node handle parameters of its API functions against the node handles of J1939Nm referenced via [J1939RmNmNodeRef](#page-77-1), and shall report the development error [J1939RM\\_E\\_INVALID\\_NODE\\_ID](#page-25-7) when an unknown handle is provided by the call.c

In this section, all types used by the [J1939 Request Manager](#page-10-1) are listed together

**[SWS\_J1939Rm\_00035] Definition of imported datatypes of module J1939Rm** d

5

28 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

[J1939RM\\_E\\_INVALID\\_NODE\\_ID](#page-25-7) when a check of a node handle fails.

<span id="page-27-0"></span>**8 API specification**

eral] by [SWS\_BSW\_00212].

call.c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

<span id="page-27-2"></span>**8.2 Imported types**

with the defining module:

ComStack\_Types

*Module Header File Imported Type*

ID is provided by the call.c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

<span id="page-27-1"></span>**8.1 API Parameter Checking**

4

The types that are declared in ComStack\_Types.h are defined in [\[18,](#page-12-1) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[19,](#page-12-2)

Std\_Types.h Std\_VersionInfoType

**[SWS\_J1939Rm\_00036] Definition of datatype J1939Rm\_ConfigType** d

*Description* This is the base type for the configuration of the J1939 Request Manager.

**[SWS\_J1939Rm\_00049] Definition of datatype J1939Rm\_StateType** d

*Range* J1939RM\_STATE\_OFFLINE 0x00 Only Request for AC

*Description* This type represents the communication state of the J1939 Request Manager.

A pointer to an instance of this structure will be used in the initialization of the J1939 Request

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-28-4"></span>J1939RM\_STATE\_ONLINE 0x01 Normal communication

29 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

c*()*

SWS Standard Types].

<span id="page-28-0"></span>**8.3 Type definitions**

*Kind* Structure

*Available via* J1939Rm.h

<span id="page-28-2"></span>**8.3.2 J1939Rm\_StateType**

*Kind* Enumeration

*Available via* J1939Rm.h

*Name* J1939Rm\_StateType

*Elements*

c*()*

c*()*

<span id="page-28-1"></span>**8.3.1 J1939Rm\_ConfigType**

*Name* J1939Rm\_ConfigType

<span id="page-28-3"></span>implementation specific *Type* –

Manager.

*Comment* –

<span id="page-29-0"></span>**8.4 Function definitions**

*Service Name* J1939Rm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00012\)](#page-15-2)*

by [SWS\_BSW\_00050].

<span id="page-29-2"></span>**8.4.2 J1939Rm\_DeInit**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* J1939Rm\_DeInit

*Syntax* void J1939Rm\_DeInit (

<span id="page-29-6"></span>void )

*Available via* J1939Rm.h

See section [7.2.1](#page-17-3) for details.

See section [8.1](#page-27-1) for parameter checks.

*Syntax* void J1939Rm\_Init (

)

<span id="page-29-1"></span>**8.4.1 J1939Rm\_Init**

This is a list of functions provided for upper layer modules.

<span id="page-29-3"></span>**[SWS\_J1939Rm\_00037] Definition of API function J1939Rm\_Init** d

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Request Manager.

<span id="page-29-5"></span>[const J1939Rm\\_ConfigType\\*](#page-28-3) configPtr

[J1939RM\\_E\\_INIT\\_FAILED](#page-25-8) shall be reported as specified in [\[4,](#page-11-5) SWS BSW General]

5

30 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-29-4"></span>**[SWS\_J1939Rm\_00038] Definition of API function J1939Rm\_DeInit** d

4

<span id="page-30-2"></span>**[SWS\_J1939Rm\_00039] Definition of API function J1939Rm\_GetVersionInfo** d

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See section 8.3.4 "Get Version Information" of [\[4,](#page-11-5) SWS BSW General] for details. The module ID of the [J1939 Request Manager](#page-10-1) is defined in [\[20,](#page-12-3) TR BSW Module List].

**[SWS\_J1939Rm\_00048] Definition of API function J1939Rm\_SetState** d

<span id="page-30-4"></span>NetworkHandleType channel,

[J1939Rm\\_StateType](#page-28-4) newState

*Parameters (in)* channel Channel for which the state shall be changed.

5

31 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-30-3"></span>Std\_VersionInfoType\* versionInfo

*Description* This function resets the J1939 Request Manager to the uninitialized state.

*Available via* J1939Rm.h

See section [7.2.1](#page-17-3) for details.

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(SRS\\_BSW\\_00407\)](#page-15-11)*

*Available via* J1939Rm.h

<span id="page-30-1"></span>**8.4.4 J1939Rm\_SetState**

*Service ID [hex]* 0x05

*Sync/Async* Synchronous *Reentrancy* Reentrant

See section [8.1](#page-27-1) for parameter checks.

*Service Name* J1939Rm\_SetState

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-30-0"></span>**8.4.3 J1939Rm\_GetVersionInfo**

*Service Name* J1939Rm\_GetVersionInfo

)

*Syntax* void J1939Rm\_GetVersionInfo (

*Description* Returns the version information of this module.

*Syntax* Std\_ReturnType J1939Rm\_SetState (

uint8 node,

c*[\(SRS\\_J1939\\_00013\)](#page-15-3)*

E\_NOT\_OK: Communication state was not changed due to wrong value in NewState or wrong initialization state of the module.

4

*Description* Changes the communication state of J1939Rm to offline (only Request for AC supported) or

<span id="page-31-1"></span>**[SWS\_J1939Rm\_00040]** dThe [J1939 Request Manager](#page-10-1) shall reject the state change by returning E\_NOT\_OK when the [newState](#page-31-4) is not in the valid range. If development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the development

error [J1939RM\\_E\\_INVALID\\_STATE](#page-25-9) shall be reported.c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

<span id="page-31-2"></span>**[SWS\_J1939Rm\_00054] Definition of API function J1939Rm\_SendRequest** d

[const J1939Rm\\_ExtIdInfoType\\*](#page-52-3) extIdInfo,

<span id="page-31-9"></span>userId Identification of the calling module.

<span id="page-31-5"></span>requestedPgn PGN of the requested PG.

<span id="page-31-8"></span><span id="page-31-7"></span>priority Priority of the Request PG.

5

32 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

channel Channel on which the request shall be sent.

<span id="page-31-6"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided. destAddress Address of the destination node or 0xFF for broadcast.

<span id="page-31-10"></span>checkTimeout TRUE: Timeout supervision will be performed FALSE: No timeout supervision will be started

See section [7.2.1](#page-17-3) for error handling and section [8.1](#page-27-1) for parameter checks.

<span id="page-31-3"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 destAddress, uint8 priority, boolean checkTimeout

*Return value* Std\_ReturnType E\_OK: New communication state was set

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

<span id="page-31-0"></span>**8.4.5 J1939Rm\_SendRequest**

*Service Name* J1939Rm\_SendRequest

)

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType J1939Rm\_SendRequest ( uint8 userId,

c*()*

online.

node Node for which the state shall be changed.

<span id="page-31-4"></span>newState New state the J1939Rm shall enter, see definition of J1939Rm\_ StateType for available states.

E\_NOT\_OK: Transmission request is not accepted

4

<span id="page-32-2"></span>**[SWS\_J1939Rm\_00074]** dThe [J1939Rm\\_SendRequest](#page-31-3) API function shall only be available if [J1939RmUserSendRequest](#page-82-0) is set for at least one user.c*[\(SRS\\_BSW\\_-](#page-15-12)*

<span id="page-32-3"></span>**[SWS\_J1939Rm\_00067]** dThe [J1939 Request Manager](#page-10-1) shall reject transmission of a request by returning E\_NOT\_OK when the [requestedPgn](#page-31-5), the [extIdType](#page-52-4) element within the [extIdInfo](#page-31-6), the [destAddress](#page-31-7), or the [priority](#page-31-8) are not in the valid range, or when the [userId](#page-31-9) is not one of the configured user IDs (see [J1939RmUserId](#page-80-1)), or when [checkTimeout](#page-31-10) is true but timeout handling is disabled for the calling module (see [J1939RmUserTimeoutSupervision](#page-82-1)). If development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the corresponding development error shall be reported: [J1939RM\\_E\\_INVALID\\_USER](#page-25-10) for [userId](#page-31-9), [J1939RM\\_E\\_-](#page-25-11) [INVALID\\_EXTID\\_INFO](#page-25-11) for [extIdInfo](#page-31-6), [J1939RM\\_E\\_INVALID\\_PGN](#page-25-12) for [request](#page-31-5)[edPgn](#page-31-5), [J1939RM\\_E\\_INVALID\\_PRIO](#page-25-13) for [priority](#page-31-8), [J1939RM\\_E\\_INVALID\\_AD-](#page-25-14)[DRESS](#page-25-14) for [destAddress](#page-31-7), and [J1939RM\\_E\\_INVALID\\_OPTION](#page-25-15) for [checkTimeout](#page-31-10).c

<span id="page-32-4"></span>**[SWS\_J1939Rm\_00068]** dThe [J1939 Request Manager](#page-10-1) shall reject transmission of a request by returning E\_NOT\_OK when another request is pending and the request

See section [7.2.1](#page-17-3) for further error handling and section [8.1](#page-27-1) for further parameter

<span id="page-32-5"></span>**[SWS\_J1939Rm\_00055] Definition of API function J1939Rm\_CancelRequest**

[const J1939Rm\\_ExtIdInfoType\\*](#page-52-3) extIdInfo,

<span id="page-32-0"></span>5

33 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Return value* Std\_ReturnType E\_OK: Transmission request is accepted

*Description* Requests transmission of a Request or Request2 PG.

*Available via* J1939Rm.h

c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

See section [7.6](#page-21-0) for details.

*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

checks.

**Timeout** d

queue is full.c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

<span id="page-32-1"></span>**8.4.6 J1939Rm\_CancelRequestTimeout**

*Service Name* J1939Rm\_CancelRequestTimeout

)

*Service ID [hex]* 0x08

*Syntax* Std\_ReturnType J1939Rm\_CancelRequestTimeout ( uint8 userId,

uint8 destAddress

NetworkHandleType channel, uint32 requestedPgn,

*[00171\)](#page-15-12)*

E\_NOT\_OK: Cancellation of request timeout was not successful

4

<span id="page-33-5"></span>userId Identification of the calling module. channel Channel on which the request was sent.

<span id="page-33-0"></span>destAddress Address of the destination node.

*Description* Cancels timeout monitoring of a request. If the request is not active, or timeout monitoring was

<span id="page-33-1"></span>**[SWS\_J1939Rm\_00075]** dThe [J1939Rm\\_CancelRequestTimeout](#page-32-0) API function shall only be available if [J1939RmUserTimeoutSupervision](#page-82-1) is set for at least one

<span id="page-33-2"></span>**[SWS\_J1939Rm\_00069]** dThe [J1939 Request Manager](#page-10-1) shall ignore the timeout cancellation request when the [requestedPgn](#page-33-3), the [extIdType](#page-52-4) element within the [extIdInfo](#page-33-4), or the [destAddress](#page-33-0) are not in the valid range, or when the [userId](#page-33-5) is not one of the configured user IDs (see [J1939RmUserId](#page-80-1)), or if no suitable entry can be found in the list of pending requests. If development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the corresponding development error shall be reported: [J1939RM\\_E\\_INVALID\\_USER](#page-25-10) for [userId](#page-33-5), [J1939RM\\_E\\_INVALID\\_PGN](#page-25-12) for [request](#page-33-3)[edPgn](#page-33-3), [J1939RM\\_E\\_INVALID\\_EXTID\\_INFO](#page-25-11) for [extIdInfo](#page-33-4), and [J1939RM\\_E\\_IN-](#page-25-14)

See section [7.2.1](#page-17-3) for further error handling and section [8.1](#page-27-1) for further parameter

34 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-33-4"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided.

<span id="page-33-3"></span>requestedPgn PGN of the requested PG.

*Return value* Std\_ReturnType E\_OK: Cancellation of request timeout was successful

not requested, this call has no effect.

[VALID\\_ADDRESS](#page-25-14) for [destAddress](#page-33-0).c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

user.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

See section [7.8](#page-23-0) for details.

checks.

*Parameters (in)*

<span id="page-34-0"></span>**8.4.7 J1939Rm\_SendAck**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

c*[\(SRS\\_J1939\\_00017\)](#page-15-8)*

See section [7.5](#page-20-1) for details.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* J1939Rm\_SendAck

*Syntax* Std\_ReturnType J1939Rm\_SendAck ( uint8 userId,

)

uint32 ackPgn,

<span id="page-34-3"></span>**[SWS\_J1939Rm\_00056] Definition of API function J1939Rm\_SendAck** d

[const J1939Rm\\_ExtIdInfoType\\*](#page-52-3) extIdInfo,

<span id="page-34-9"></span>userId Identification of the calling module.

<span id="page-34-5"></span>ackPgn Acknowledged PGN.

*Return value* Std\_ReturnType E\_OK: Transmission request is accepted

*Description* Requests transmission of an Acknowledgement PG.

channel Channel on which the acknowledgement shall be sent.

<span id="page-34-10"></span><span id="page-34-7"></span>for available codes. ackAddress Address of the node that sent the request. priority Priority of the Acknowledgement PG.

request.

<span id="page-34-1"></span>**[SWS\_J1939Rm\_00076]** dThe [J1939Rm\\_SendAck](#page-34-4) API function shall only be avail-

<span id="page-34-2"></span>**[SWS\_J1939Rm\_00070]** dThe [J1939 Request Manager](#page-10-1) shall reject transmission of an acknowledgement by returning E\_NOT\_OK when the [ackPgn](#page-34-5), the [extIdType](#page-52-4) element within the [extIdInfo](#page-34-6), the [ackAddress](#page-34-7), or the [prior](#page-34-8)[ity](#page-34-8) are not in the valid range, or when the [userId](#page-34-9) is not one of the configured user IDs (see [J1939RmUserId](#page-80-1)). If development error detection is enabled via [J1939RmDevErrorDetect](#page-66-0), the corresponding development error shall be reported: [J1939RM\\_E\\_INVALID\\_USER](#page-25-10) for [userId](#page-34-9), [J1939RM\\_E\\_INVALID\\_EXTID\\_-](#page-25-11) [INFO](#page-25-11) for [extIdInfo](#page-34-6), [J1939RM\\_E\\_INVALID\\_PGN](#page-25-12) for [ackPgn](#page-34-5), [J1939RM\\_E\\_IN-](#page-25-16)[VALID\\_ACK\\_CODE](#page-25-16) for [ackCode](#page-34-10), [J1939RM\\_E\\_INVALID\\_ADDRESS](#page-25-14) for [ackAddress](#page-34-7),

35 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

able if [J1939RmUserSendAck](#page-81-0) is set for at least one user.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

and [J1939RM\\_E\\_INVALID\\_PRIO](#page-25-13) for [priority](#page-34-8).c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

<span id="page-34-8"></span>broadcast Indicates whether the ACKM is a response to a broadcast

E\_NOT\_OK: Transmission request is not accepted

<span id="page-34-6"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided. ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

<span id="page-34-4"></span>NetworkHandleType channel,

[J1939Rm\\_AckCode](#page-51-0) ackCode, uint8 ackAddress, uint8 priority, boolean broadcast

<span id="page-35-3"></span>**[SWS\_J1939Rm\_00071]** dThe [J1939 Request Manager](#page-10-1) shall reject transmission of an acknowledgement by returning E\_NOT\_OK when another acknowledgement is

See section [7.2.1](#page-17-3) for further error handling and section [8.1](#page-27-1) for further parameter

**[SWS\_J1939Rm\_00058] Definition of callback function J1939Rm\_RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

pending and the acknowledgement queue is full.c*[\(SRS\\_BSW\\_00386\)](#page-15-5)*

checks.

<span id="page-35-0"></span>**8.5 Callback notifications**

<span id="page-35-1"></span>**8.5.1 J1939Rm\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*[00171\)](#page-15-12)*

*Available via* J1939Rm.h

See sections [7.4](#page-18-2) and [7.7](#page-22-0) for details.

*Sync/Async* Synchronous

*Service Name* J1939Rm\_RxIndication

*Syntax* void J1939Rm\_RxIndication (

)

<span id="page-35-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

See section [7.2.1](#page-17-3) for error handling and section [8.1](#page-27-1) for parameter checks.

<span id="page-35-2"></span>**[SWS\_J1939Rm\_00080]** dThe [J1939Rm\\_RxIndication](#page-35-4) call back function shall only be available if [J1939RmUserAckIndication](#page-80-2) or [J1939RmUserRequestIndication](#page-81-1) is set for at least one user.c*[\(SRS\\_BSW\\_-](#page-15-12)*

36 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

This is a list of functions provided for other modules.

**[SWS\_J1939Rm\_00059] Definition of callback function J1939Rm\_TxConfirma-**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-36-3"></span>**[SWS\_J1939Rm\_00081]** dThe [J1939Rm\\_TxConfirmation](#page-36-4) call back function shall only be available if [J1939RmUserSendAck](#page-81-0) or [J1939RmUserSendRequest](#page-82-0) is set for

**[SWS\_J1939Rm\_00062] Definition of callback function J1939Rm\_CheckRe-**

5

37 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

PduInfoPtr Length (SduLength) of the received ComIPdu and a pointer to the data of the ComIPdu (SduDataPtr).

See section [7.2.1](#page-17-3) for error handling and section [8.1](#page-27-1) for parameter checks.

<span id="page-36-0"></span>const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* PduId ID of the received ComIPdu.

<span id="page-36-1"></span>**8.5.2 J1939Rm\_TxConfirmation**

*Service Name* J1939Rm\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Rm.h

at least one user.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

<span id="page-36-2"></span>**8.5.3 J1939Rm\_CheckReceivedComIPdu**

*Service Name* J1939Rm\_CheckReceivedComIPdu

)

*Syntax* boolean J1939Rm\_CheckReceivedComIPdu ( PduIdType PduId,

See sections [7.5](#page-20-1) and [7.6](#page-21-0) for details.

**ceivedComIPdu** d

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous

)

*Syntax* void J1939Rm\_TxConfirmation (

<span id="page-36-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

**tion** d

c*()*

4

<span id="page-37-3"></span>**[SWS\_J1939Rm\_00079]** dThe [J1939Rm\\_CheckReceivedComIPdu](#page-36-0) call back function shall only be available if [J1939RmUserTimeoutSupervision](#page-82-1) is set for at least

**[SWS\_J1939Rm\_00042] Definition of scheduled function J1939Rm\_MainFunc-**

*Description* Main function of the J1939 Request Manager. Used for scheduling purposes and timeout

<span id="page-37-4"></span>**[SWS\_J1939Rm\_00043]** dThe frequency of invocations of [J1939Rm\\_MainFunction](#page-37-5) is determined by the configuration parameter [J1939RmMainFunctionPeriod](#page-66-2).c

38 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

In this section, all interfaces required from other modules are listed.

See section [7.2.1](#page-17-3) for error handling and section [8.1](#page-27-1) for parameter checks.

This function is directly called by Basic Software Scheduler (SchM).

the SendRequest service operation, a request timeout for this request is stopped.

*Return value* boolean Shall be always true to ensure the ComIPdu is received. *Description* Reports a received ComIPdu. If this ComIPdu was requested via J1939Rm\_SendRequest or

*Parameters (out)* None

c*()*

**tion** d

c*()*

*Available via* J1939Rm\_Com.h

one user.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

<span id="page-37-0"></span>**8.6 Scheduled functions**

<span id="page-37-1"></span>**8.6.1 J1939Rm\_MainFunction**

*Service ID [hex]* 0x04

*[\(SRS\\_BSW\\_00478\)](#page-15-6)*

*Service Name* J1939Rm\_MainFunction

*Available via* SchM\_J1939Rm.h

<span id="page-37-2"></span>**8.7 Expected interfaces**

*Syntax* void J1939Rm\_MainFunction ( void )

<span id="page-37-5"></span>supervision.

See section [7.8](#page-23-0) for details.

the AUTOSAR COM module updates its internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured Meta DataType of this I-PDU. Then the I-PDU is triggered

for transmission.

This section defines all interfaces that are required to fulfill the core functionality of the

**[SWS\_J1939Rm\_00044] Definition of mandatory interfaces in module J1939Rm** d

This section defines all interfaces that are required to fulfill an optional functionality of

**[SWS\_J1939Rm\_00045] Definition of optional interfaces in module J1939Rm** d

Com\_TriggerIPDUSendWithMetaData Com.h By a call to Com\_TriggerIPDUSendWithMetaData

J1939Dcm\_RequestIndication J1939Dcm.h Indicates reception of a Request or Request2 PG. J1939Nm\_RequestIndication J1939Nm.h Indicates reception of a Request or Request2 PG.

<span id="page-38-3"></span>**[SWS\_J1939Rm\_00082]** dThe Com\_TriggerIPDUSendWithMetaData function is only required if at least one J1939RmComUser is configured.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

<span id="page-38-4"></span>**[SWS\_J1939Rm\_00083]** dThe J1939Dcm\_RequestIndication function is only re-

<span id="page-38-5"></span>**[SWS\_J1939Rm\_00084]** dThe J1939Nm\_RequestIndication function is only re-

In this section, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of interfaces

39 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

Det\_ReportError Det.h Service to report development errors.

quired if at least one J1939RmDcmUser is configured.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

quired if at least one J1939RmNmUser is configured.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

*API Function Header File Description*

*API Function Header File Description*

PduR\_J1939RmTransmit PduR\_J1939Rm.h Requests transmission of a PDU.

<span id="page-38-0"></span>**8.7.1 Mandatory interfaces**

<span id="page-38-1"></span>**8.7.2 Optional interfaces**

<span id="page-38-2"></span>**8.7.3 Configurable interfaces**

is not fixed because they are configurable.

module.

c*()*

c*()*

the module.

<span id="page-39-2"></span>**[SWS\_J1939Rm\_00063] Definition of configurable interface < User >\_Request**

[const J1939Rm\\_ExtIdInfoType\\*](#page-52-3) extIdInfo,

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

*Available via* <apiServicePrefix>\_J1939Rm.h, where apiServicePrefix is taken from the CDD's module

<span id="page-39-1"></span>**[SWS\_J1939Rm\_00085]** dThe configured [User\\_RequestIndication](#page-39-3) function shall be available for each user that has [J1939RmUserRequestIndication](#page-81-1) enabled.c

40 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

definition reference via J1939RmUserCddRef

node Node by which the request was received. channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

<span id="page-39-0"></span>**8.7.3.1 <User>\_RequestIndication**

*Service Name* < User >\_RequestIndication

)

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

See section [7.4](#page-18-2) for details.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void < User >\_RequestIndication ( uint8 node,

*Description* Indicates reception of a Request or Request2 PG.

<span id="page-39-3"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

**Indication** d

*Parameters (in)*

<span id="page-40-2"></span>**[SWS\_J1939Rm\_00064] Definition of configurable interface < User >\_AckIndica-**

[const J1939Rm\\_ExtIdInfoType\\*](#page-52-3) extIdInfo,

ackPgn Acknowledged PGN. extIdInfo Extended identifier bytes.

ackAddress Address of this node.

node Node by which the acknowledgement was received. channel Channel on which the acknowledgement was received.

for available codes.

priority Priority of the Acknowledgement PG.

*Available via* <apiServicePrefix>\_J1939Rm.h, where apiServicePrefix is taken from the CDD's module

<span id="page-40-1"></span>**[SWS\_J1939Rm\_00086]** dThe configured [User\\_AckIndication](#page-40-3) function shall be available for each user that has [J1939RmUserAckIndication](#page-80-2) enabled.c*[\(SRS\\_-](#page-15-12)*

41 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

definition reference via J1939RmUserCddRef

sourceAddress Address of the node that sent the Acknowledgement PG.

ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

<span id="page-40-0"></span>**8.7.3.2 <User>\_AckIndication**

*Service Name* < User >\_AckIndication

*Syntax* void < User >\_AckIndication (

)

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

See section [7.7](#page-22-0) for details.

*[BSW\\_00171\)](#page-15-12)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-40-3"></span>uint8 node,

*Description* Indicates reception of an Acknowledgement PG.

uint32 ackPgn,

NetworkHandleType channel,

[J1939Rm\\_AckCode](#page-51-0) ackCode, uint8 ackAddress, uint8 sourceAddress, uint8 priority

**tion** d

<span id="page-41-4"></span>**[SWS\_J1939Rm\_00065] Definition of configurable interface < User >\_Request**

[const J1939Rm\\_ExtIdInfoType\\*](#page-52-3) extIdInfo,

node Node by which the request was sent. channel Channel on which the request was sent.

destAddress Address of the destination node or 0xFF for broadcast.

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

*Available via* <apiServicePrefix>\_J1939Rm.h, where apiServicePrefix is taken from the CDD's module

<span id="page-41-3"></span>**[SWS\_J1939Rm\_00087]** dThe configured [User\\_RequestTime](#page-41-5)[outIndication](#page-41-5) function shall be available for each user that has

This section defines the client server interfaces and the derived service ports used by

These service ports provide API functions of the [J1939Rm](#page-10-15) to the application [SWCs](#page-10-26).

Please note: All three ports use a port defined argument value to provide the userId

42 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-41-0"></span>**8.7.3.3 <User>\_RequestTimeoutIndication**

*Service Name* < User >\_RequestTimeoutIndication

)

*Syntax* void < User >\_RequestTimeoutIndication ( uint8 node,

uint8 destAddress

<span id="page-41-5"></span>NetworkHandleType channel, uint32 requestedPgn,

*Description* Indicates timeout of a request triggered with the same parameters.

definition reference via J1939RmUserCddRef

[J1939RmUserTimeoutSupervision](#page-82-1) enabled.c*[\(SRS\\_BSW\\_00171\)](#page-15-12)*

[J1939Rm](#page-10-15) to communicate with application software components ([SWCs](#page-10-26)).

**TimeoutIndication** d

*Service ID [hex]* 0x4e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

See section [7.8](#page-23-0) for details.

<span id="page-41-1"></span>**8.8 Service Interfaces**

<span id="page-41-2"></span>**8.8.1 Provided Service Ports**

argument of the corresponding [BSW](#page-10-18) interfaces.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-42-4"></span>**[SWS\_J1939Rm\_00098] Definition of Port J1939Rm\_SendAck\_{user} provided**

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

<span id="page-42-3"></span>**[SWS\_J1939Rm\_00097] Definition of Port J1939Rm\_SendRequest\_{user} pro-**

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

<span id="page-42-5"></span>**[SWS\_J1939Rm\_00099] Definition of Port J1939Rm\_CancelRequestTime-**

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

43 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

<span id="page-42-0"></span>**8.8.1.1 J1939Rm\_SendAck**

*Name* J1939Rm\_SendAck\_{user}

*Port Defined Type* uint8

<span id="page-42-1"></span>**8.8.1.2 J1939Rm\_SendRequest**

*Name* J1939Rm\_SendRequest\_{user}

<span id="page-42-2"></span>**8.8.1.3 J1939Rm\_CancelRequestTimeout**

**out\_{user} provided by module J1939Rm** d

*Port Defined Type* uint8

*Name* J1939Rm\_CancelRequestTimeout\_{user}

*Kind* ProvidedPort *Interface* [AppCancelRequestTimeout](#page-46-2)

*Port Defined Type* uint8

*Kind* ProvidedPort *Interface* [AppSendRequest](#page-45-2)

**vided by module J1939Rm** d

*Kind* ProvidedPort *Interface* [AppSendAck](#page-44-3)

**by module J1939Rm** d

*Description* –

c*[\(SRS\\_J1939\\_00017\)](#page-15-8)*

*Description* –

c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

*Description* –

c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

These service ports provide call back functions of the J1939Rm to the application

<span id="page-43-5"></span>**[SWS\_J1939Rm\_00101] Definition of Port J1939Rm\_AckIndication\_{user} re-**

<span id="page-43-4"></span>**[SWS\_J1939Rm\_00100] Definition of Port J1939Rm\_RequestIndication\_{user}**

<span id="page-43-6"></span>**[SWS\_J1939Rm\_00102] Definition of Port J1939Rm\_RequestTimeoutIndica-**

44 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

<span id="page-43-0"></span>**8.8.2 Required Service Ports**

<span id="page-43-1"></span>**8.8.2.1 J1939Rm\_AckIndication**

*Name* J1939Rm\_AckIndication\_{user}

<span id="page-43-2"></span>**8.8.2.2 J1939Rm\_RequestIndication**

*Name* J1939Rm\_RequestIndication\_{user}

<span id="page-43-3"></span>**8.8.2.3 J1939Rm\_RequestTimeoutIndication**

**tion\_{user} required by module J1939Rm** d

*Name* J1939Rm\_RequestTimeoutIndication\_{user}

**required by module J1939Rm** d

*Kind* RequiredPort *Interface* [AppAckIndication](#page-47-2)

*Kind* RequiredPort *Interface* [AppRequestIndication](#page-49-0)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

*Kind* RequiredPort *Interface* [AppRequestTimeoutIndication](#page-50-2)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

**quired by module J1939Rm** d

*Description* –

c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

*Description* –

c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

*Description* –

c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

[SWCs](#page-10-26).

This section lists the client-server interfaces used by the ports provided and required

Please note: The availability of these interfaces depends on the configuration of the [J1939 Request Manager](#page-10-1). The relevant parameters of the [J1939 Request Man-](#page-10-1)

<span id="page-44-2"></span>**[SWS\_J1939Rm\_00103] Definition of ClientServerInterface AppSendAck** d

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

<span id="page-44-5"></span><span id="page-44-4"></span><span id="page-44-3"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the acknowledgement shall be sent.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for available

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* [J1939Rm\\_ExtIdInfoType](#page-52-3)

*Type* [J1939Rm\\_AckCode](#page-51-0)

codes.

5

45 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Comment* Requests transmission of an Acknowledgement PG.

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN *Comment* – *Variation* –

*Direction* IN

*Variation* –

ackAddress

*Type* uint32 *Direction* IN

channel

ackPgn

extIdInfo

ackCode

[ager](#page-10-1) configuration are listed as "Variation" of the operations.

<span id="page-44-0"></span>**8.8.3 Client-Server Interfaces**

by the [J1939 Request Manager](#page-10-1).

<span id="page-44-1"></span>**8.8.3.1 AppSendAck**

*Comment* – *IsService* true

*Name* AppSendAck

*Operation* SendAck

*Variation* –

*Parameters*

*Mapped to API* [J1939Rm\\_SendAck](#page-34-4)

4

*Comment* Address of the node that sent the request.

*Comment* Priority of the Acknowledgement PG.

<span id="page-45-1"></span>**[SWS\_J1939Rm\_00104] Definition of ClientServerInterface AppSendRequest** d

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true

<span id="page-45-4"></span><span id="page-45-3"></span><span id="page-45-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the request shall be sent.

5

46 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Comment* Requests transmission of a Request or Request2 PG.

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Type* uint32 *Direction* IN

*Comment* Indicates whether the ACKM is a response to a broadcast request.

*Type* uint8 *Direction* IN

*Variation* –

*Variation* – broadcast

*Variation* –

[E\\_NOT\\_OK](#page-44-5)

*Possible Errors* [E\\_OK](#page-44-4)

<span id="page-45-0"></span>**8.8.3.2 AppSendRequest**

*Name* AppSendRequest

*Operation* SendRequest

*Mapped to API* [J1939Rm\\_SendRequest](#page-31-3)

channel

c*[\(SRS\\_J1939\\_00017\)](#page-15-8)*

*Comment* – *IsService* true

*Variation* –

*Parameters*

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

priority

4

*Comment* Address of the destination node or 0xFF for broadcast.

*Comment* TRUE: Timeout supervision will be performed

<span id="page-46-1"></span>**[SWS\_J1939Rm\_00105] Definition of ClientServerInterface AppCancelRequest**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

<span id="page-46-4"></span><span id="page-46-3"></span><span id="page-46-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Cancels timeout monitoring of a request. If the request is not active, or timeout monitoring was

5

47 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

not requested, this call has no effect.

*Type* NetworkHandleType

FALSE: No timeout supervision will be started

*Type* [J1939Rm\\_ExtIdInfoType](#page-52-3)

*Comment* Priority of the Request PG.

extIdInfo

*Direction* IN *Comment* – *Variation* – destAddress

*Type* uint8 *Direction* IN

*Variation* –

*Variation* – checkTimeout

*Variation* –

[E\\_NOT\\_OK](#page-45-4)

<span id="page-46-0"></span>**8.8.3.3 AppCancelRequestTimeout**

*Name* AppCancelRequestTimeout

*Operation* CancelRequestTimeout

*Mapped to API* [J1939Rm\\_CancelRequestTimeout](#page-32-0)

*Possible Errors* [E\\_OK](#page-45-3)

c*[\(SRS\\_J1939\\_00016\)](#page-15-10)*

*Comment* – *IsService* true

*Variation* – *Parameters* channel

**Timeout** d

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

priority

4

*Comment* Channel on which the request was sent.

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-52-3)

*Comment* Address of the destination node.

<span id="page-47-1"></span>**[SWS\_J1939Rm\_00106] Definition of ClientServerInterface AppAckIndication** d

<span id="page-47-4"></span><span id="page-47-3"></span><span id="page-47-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Node by which the acknowledgement was received.

5

48 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates reception of an Acknowledgement PG.

*Type* uint8 *Direction* IN

*Variation* –

*Type* NetworkHandleType

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN *Comment* – *Variation* – destAddress

*Type* uint8 *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-46-4)

*Possible Errors* [E\\_OK](#page-46-3)

<span id="page-47-0"></span>**8.8.3.4 AppAckIndication**

*Name* AppAckIndication

*Operation* AckIndication

*Mapped to API* [< User >\\_AckIndication](#page-40-3)

node

channel

c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

*Comment* – *IsService* true

*Variation* –

*Parameters*

extIdInfo

*Type* uint32 *Direction* IN

4

*Comment* Channel on which the acknowledgement was received.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for available

*Comment* Address of the node that sent the Acknowledgement PG.

*Comment* Priority of the Acknowledgement PG.

<span id="page-48-1"></span>**[SWS\_J1939Rm\_00107] Definition of ClientServerInterface AppRequestIndica-**

49 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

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

[E\\_NOT\\_OK](#page-47-4)

*Type* uint8 *Direction* IN

priority

*Possible Errors* [E\\_OK](#page-47-3)

<span id="page-48-0"></span>**8.8.3.5 AppRequestIndication**

c*[\(SRS\\_J1939\\_00015\)](#page-15-9)*

**tion** d

*Type* uint8 *Direction* IN

*Type* uint32 *Direction* IN

*Comment* Acknowledged PGN.

*Type* [J1939Rm\\_ExtIdInfoType](#page-52-3)

*Comment* Extended identifier bytes.

*Type* [J1939Rm\\_AckCode](#page-51-0)

codes.

*Comment* Address of this node.

ackPgn

extIdInfo

ackCode

*Name* AppRequestIndication

*Operation* RequestIndication

*Mapped to API* [< User >\\_RequestIndication](#page-39-3)

node

channel

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

<span id="page-49-2"></span><span id="page-49-1"></span><span id="page-49-0"></span>1 E\_NOT\_OK Operation failed

*Comment* Node by which the request was received.

*Comment* Channel on which the request was received.

*Comment* Address of the node that sent the Request PG.

*Comment* Address of this node or 0xFF for broadcast.

5

50 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Comment* Priority of the Request PG.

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

*Variation* –

*Variation* –

*Type* uint8 *Direction* IN

priority

*Type* uint8 *Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-52-3)

*Comment* Extended identifier bytes.

*Comment* – *IsService* true

*Variation* –

*Parameters*

4

<span id="page-50-1"></span>**[SWS\_J1939Rm\_00108] Definition of ClientServerInterface AppRequestTimeout**

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

*Comment* Node by which the request was sent.

*Comment* Channel on which the request was sent.

<span id="page-50-4"></span><span id="page-50-3"></span><span id="page-50-2"></span>1 E\_NOT\_OK Operation failed

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates timeout of a request triggered with the same parameters.

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-52-3)

*Comment* Extended identifier bytes.

*Comment* Address of the destination node or 0xFF for broadcast. 5

51 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Possible Errors* [E\\_OK](#page-49-1)

c*[\(SRS\\_J1939\\_00014\)](#page-15-7)*

*Comment* – *IsService* true

*Variation* –

*Parameters*

**Indication** d

[E\\_NOT\\_OK](#page-49-2)

<span id="page-50-0"></span>**8.8.3.6 AppRequestTimeoutIndication**

*Name* AppRequestTimeoutIndication

*Operation* RequestTimeoutIndication

*Mapped to API* [< User >\\_RequestTimeoutIndication](#page-41-5)

node

channel

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN

*Variation* – destAddress

*Type* uint8 *Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

4

In this section, the implementation data types used by the client-server interfaces of

Please note: It is essential that the implementation of the [J1939 Request Manager](#page-10-1) does not define these data types twice, by including them both from the [RTE](#page-10-28) generated

<span id="page-51-3"></span>**[SWS\_J1939Rm\_00057] Definition of ImplementationDataType J1939Rm\_Ack**

52 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-51-0"></span>J1939RM\_ACK\_POSITIVE 0x00 Positive Acknowledgement J1939RM\_ACK\_NEGATIVE 0x01 Negative Acknowledgement

0x02 Access Denied

0x03 Cannot Respond

*Variation* –

[E\\_NOT\\_OK](#page-50-4)

*Possible Errors* [E\\_OK](#page-50-3)

<span id="page-51-1"></span>**8.8.4 Implementation Data Types**

header and the own types header.

<span id="page-51-2"></span>**8.8.4.1 J1939Rm\_AckCode**

*Name* J1939Rm\_AckCode

*Available via* Rte\_J1939Rm\_Type.h

J1939RM\_ACK\_ACCESS\_

J1939RM\_ACK\_CANNOT\_

*Description* This type represents the available kinds of acknowledgements.

DENIED

RESPOND

*Kind* Type *Derived from* uint8

*Variation* –

**Code** d

*Range*

c*()*

the [J1939 Request Manager](#page-10-1) are listed.

c*[\(SRS\\_J1939\\_00026\)](#page-16-1)*

ACKM (4)

<span id="page-52-5"></span>**[SWS\_J1939Rm\_91000] Definition of ImplementationDataType J1939Rm\_ExtId**

**[SWS\_J1939Rm\_91001] Definition of ImplementationDataType J1939Rm\_ExtId**

*Comment* Denotes the number of extended identifier bytes.

*Comment* First extended identifier byte or group function for ACKM.

*Description* This type represents the available kinds of extended identifier usage.

*Type* [J1939Rm\\_ExtIdType](#page-52-0)

*Comment* Second extended identifier byte.

*Comment* Third extended identifier byte.

53 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

*Type* uint8

*Type* uint8

*Type* uint8

*Description* This type represents a set of extended identifiers.

<span id="page-52-0"></span>J1939RM\_EXTID\_NONE 0x00 No extended identifier bytes (0) J1939RM\_EXTID\_ONE 0x01 One extended identifier byte (1) J1939RM\_EXTID\_TWO 0x02 Two extended identifier bytes (2) J1939RM\_EXTID\_THREE 0x03 Three extended identifier bytes (3)

J1939RM\_EXTID\_GF 0x04 Group function value, only for

<span id="page-52-1"></span>**8.8.4.2 J1939Rm\_ExtIdType**

*Name* J1939Rm\_ExtIdType

*Available via* Rte\_J1939Rm\_Type.h

<span id="page-52-2"></span>**8.8.4.3 J1939Rm\_ExtIdInfoType**

*Name* J1939Rm\_ExtIdInfoType

<span id="page-52-4"></span><span id="page-52-3"></span>extIdType

extId1

extId2

extId3

*Available via* Rte\_J1939Rm\_Type.h

*Kind* Structure

*Variation* –

c*()*

*Kind* Type *Derived from* uint8

*Variation* –

**Type** d

*Range*

c*()*

**InfoType** d

*Elements*

The following sequence diagrams shall give an impression of the way the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) shall behave and interoperate with other [BSW](#page-10-18) modules. They are not

The following diagram shows the interaction with PduR and a [J1939Rm](#page-10-15) User when a

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 9.1: Reception of Request PG**

The following diagram shows the interaction with a [J1939Rm](#page-10-15) User and PduR when an

54 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

«module» J1939Rm

ref

<span id="page-53-2"></span>**9.2 Transmission of Acknowledgement PG**

[Acknowledgement](#page-10-9) [PG](#page-10-3) is transmitted.

«module» PduR

J1939Rm Ack Transmission

<span id="page-53-0"></span>**9 Sequence diagrams**

<span id="page-53-1"></span>**9.1 Reception of Request PG**

<User>\_RequestIndication()

[Request](#page-10-4) [PG](#page-10-3) is received.

alt Requested PGN is configured

[YES]

[NO]

complete and not binding for the implementation.

AUTOSAR CP R23-11

CanIf

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

-

PduR\_CanIfTxConfirmation()

«module» J1939Tp

PduR\_CanIfRxIndication()

CanIf\_Transmit()

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

CanIf\_Transmit()

«module» PduR

J1939Rm User «module»

PduR\_J1939RmTransmit()

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

**Figure 9.2: Transmission of Acknowledgement PG**

The following diagram shows the interaction with PduR and COM when the [J1939 Re](#page-10-1)[quest Manager](#page-10-1) receives a Request for a [PG](#page-10-3) of [PDU1](#page-10-8) format that is transmitted as

> «module» PduR

**Figure 9.3: Handling of Request for a COM PDU with PDU1 format**

55 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939Rm\_RxIndication()

-

 -

J1939Tp\_Transmit()

J1939Rm\_TxConfirmation()

«module» J1939Rm

J1939Rm\_SendAck()

J1939Rm\_SendAck()

<span id="page-54-0"></span>**9.3 Handling of Request for a COM Pdu**

«module» J1939Rm

PduR\_ComTransmit()

Com\_TriggerIPDUSendWithMetaData()

<span id="page-54-1"></span>PduR\_ComTransmit()

opt Ack Queue is full

opt Ack Queue is empty

[NO]

[NO]

COM [PDU](#page-10-19).

«module» Com

opt COM IPdu requested

alt TP API used [NO]

[YES]

[YES]

AUTOSAR CP R23-11

CanIf

«module» CanIf

CanIf\_Transmit()

CanIf\_Transmit()

CanIf\_Transmit()

PduR\_CanIfTxConfirmation()

PduR\_CanIfTxConfirmation()

CanIf\_Transmit()

«module» PduR

<span id="page-55-0"></span>**9.4 Handling of Request for a Diagnostic Pdu**

«module» J1939Rm

PduR\_J1939DcmTransmit()

«module» J1939Rm

for a diagnostic [PG](#page-10-3) is received.

«module» J1939Dcm

ref

alt Request answered by [Requested PG]

[Acknowledgement]

J1939Rm\_SendAck()

<span id="page-55-1"></span>**9.5 Transmission of Request PG**

J1939Rm\_SendRequest

J1939Rm\_SendRequest

[Request](#page-10-4) [PG](#page-10-3) is transmitted.

()

()

opt Request Queue is full

opt Request Queue is empty

[NO]

[NO]

The following diagram shows the interaction with PduR and J1939Dcm when a request

J1939Rm Request Reception

PduR\_J1939RmTransmit()

**Figure 9.4: Handling of Request for a Diagnostic Pdu**

The following diagram shows the interaction with a [J1939Rm](#page-10-15) User and PduR when a

J1939Rm User «module»

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

**Figure 9.5: Transmission of Request PG**

56 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939Rm\_TxConfirmation()

PduR\_J1939RmTransmit()

«module» PduR

AUTOSAR CP R23-11

«module» CanIf

CanIf

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

<span id="page-56-0"></span>**9.6 Reception of Acknowledgement PG**

«module» J1939Rm

[Acknowledgement](#page-10-9) [PG](#page-10-3) is received.

opt Acknowledged PGN is configured

<User>\_AckIndication()

<span id="page-56-1"></span>**9.7 Monitoring of Request Timeout**

[J1939Rm](#page-10-15) monitors timeout of a transmitted [Request](#page-10-4) [PG](#page-10-3).

[YES]

The following diagram shows the interaction with PduR and a [J1939Rm](#page-10-15) User when an

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 9.6: Reception of Acknowledgement PG**

The following diagram shows the interaction with a [J1939Rm](#page-10-15) User and PduR when the

57 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

«module» PduR

AUTOSAR CP R23-11

CanIf

«module» PduR

J1939Rm User «module»

J1939Rm Request Transmission

J1939Rm Ack Reception

**Figure 9.7: Monitoring of Request Timeout**

58 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

«module» J1939Rm

ref

ref

break Timer canceled

opt Timeout occurred

break PGN received via COM

()

loop until Timeout

break Ack for requested PGN received

J1939Rm\_CheckReceivedComIPdu

J1939Rm\_CancelRequestTimeout()

<User>\_RequestTimeoutIndication()

AUTOSAR CP R23-11

--  

CanIf

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

<span id="page-58-0"></span>**10 Configuration specification**

<span id="page-58-1"></span>**10.1 Containers and configuration parameters**

+container

+container

[SAE J1939 Request Manager](#page-10-1).

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

General].

[Manager](#page-10-1).

J1939Rm:

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[4,](#page-11-5) SWS BSW

Section [10.1](#page-58-1) specifies the structure (containers) and the parameters of the module

Section [10.2](#page-88-0) specifies published information of the module [SAE J1939 Request](#page-10-1)

The following sections summarize all configuration parameters of the [J1939 Request](#page-10-1) [Manager](#page-10-1). The detailed meaning of the parameters is described in chapters [7](#page-17-0) and [8.](#page-27-0)

Some of these containers and parameters are derived from classes and attributes of the [\[21,](#page-12-4) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

J1939RmConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.1: Configuration container J1939Rm with subcontainer J1939RmConfigSet**

59 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

EcucBooleanParamDef defaultValue = false

J1939RmSupportAckTransmission: EcucBooleanParamDef

J1939RmSupportRequestTransmission: EcucBooleanParamDef

> J1939RmSupportRequest2: EcucBooleanParamDef

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

J1939RmVersionInfoApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

J1939RmMainFunctionPeriod: EcucFloatParamDef

J1939RmSupportAckIndication: EcucBooleanParamDef

J1939RmSupportRequestIndication: EcucBooleanParamDef

J1939RmSupportTimeoutSupervision: EcucBooleanParamDef

J1939RmGatewaySupport: EcucBooleanParamDef

**Figure 10.2: Configuration container J1939RmGeneral**

60 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

max = INF min = 0

defaultValue = false J1939RmDevErrorDetect:

+parameter

+parameter

+parameter

+parameter

+destination

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+reference

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+subContainer

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmAckQueueSize: EcucIntegerParamDef

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRequestQueueSize: EcucIntegerParamDef

J1939RmRequestTimeoutMonitors: EcucIntegerParamDef

**Figure 10.3: Configuration container J1939RmChannel**

61 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 J1939RmRequest2QueueSize: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> ComMChannelId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

+destination

J1939RmRqst2RxPduRef: EcucReferenceDef J1939RmRqst2RxPduId: EcucIntegerParamDef

J1939RmRqst2TxPduRef: EcucReferenceDef J1939RmRqst2TxPduId: EcucIntegerParamDef

J1939RmAckmRxPduId: EcucIntegerParamDef

J1939RmAckmTxPduRef: EcucReferenceDef

J1939RmAckmTxPduId: EcucIntegerParamDef

J1939RmRqstRxPduId: EcucIntegerParamDef

J1939RmRqstTxPduId: EcucIntegerParamDef

J1939RmRqstTxPduRef: EcucReferenceDef

+destination

+destination

+destination

J1939RmRqstRxPduRef: EcucReferenceDef

J1939RmAckmRxPduRef: EcucReferenceDef

+reference +destination

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+reference

+reference

+parameter

+parameter

+parameter

+parameter

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+reference

+reference

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

**Figure 10.4: Configuration container J1939RmChannel with PDUs**

62 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

+parameter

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

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

+destination

J1939RmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939RmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.5: Configuration container J1939RmNode**

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmNmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: Configuration container J1939RmUser**

63 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

+subContainer

+choice

+choice

+choice

+choice

+choice

+reference

+reference

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R23-11

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNodeId: EcucIntegerParamDef

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

+subContainer

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

> J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> > J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserId: EcucIntegerParamDef

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+reference

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: Configuration container J1939RmCddUser**

64 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+parameter

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

Ecu Configuration Description Template

J1939RmUserCddRef: EcucForeignReferenceDef

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

EcucModuleConfigurationValues

ARElement

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

> J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

+parameter

+parameter

min = 0 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

J1939RmUserId: EcucIntegerParamDef

J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Configuration container J1939RmRteUser**

65 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Figure 10.8: Configuration container J1939RmDcmUser**

min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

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

+parameter

+parameter

+parameter

+parameter

**SWS Item [ECUC\_J1939Rm\_00043]**

**SWS Item [ECUC\_J1939Rm\_00001]**

**Container Name** J1939RmGeneral **Parent Container** [J1939Rm](#page-65-3)

**Description** Configuration of the J1939 Request Manager.

**Container Name Multiplicity Scope / Dependency**

**Description** Contains the general configuration parameters of the module.

**Module Name** J1939Rm

**Post-Build Variant Support** true

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939RmConfigSet](#page-69-5) 1 This container contains the configuration parameters and sub

[J1939RmGeneral](#page-65-2) 1 Contains the general configuration parameters of the module.

66 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-65-3"></span><span id="page-65-2"></span>containers of the AUTOSAR J1939Rm module.

**Figure 10.10: Configuration container J1939RmComIPdu**

min = 0 max = 262143 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-65-0"></span>**10.1.1 J1939Rm**

**Included Containers**

<span id="page-65-1"></span>**10.1.2 J1939RmGeneral**

**Configuration Parameters**

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**SWS Item [ECUC\_J1939Rm\_00003] Parameter Name** J1939RmDevErrorDetect **Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00084] Parameter Name** J1939RmGatewaySupport

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00004] Parameter Name** J1939RmMainFunctionPeriod

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [J1939RmGeneral](#page-65-2)

**SWS Item [ECUC\_J1939Rm\_00054] Parameter Name** J1939RmSupportAckIndication

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucFloatParamDef

**Value Configuration Class**

**Description** Switches the development error detection and notification on or off.

<span id="page-66-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-66-1"></span>**Post-build time** –

**Description** Enables/disables support for routing Request and Acknowledgement messages.

**Link time** –

<span id="page-66-2"></span>**Post-build time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of acknowledgement indications.

5

67 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Execution cycle of J1939Rm\_MainFunction in seconds.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

4

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of acknowledgement transmission.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

68 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Pre-processor switch for enabling support of request indications.

**Description** Pre-processor switch for enabling support of the Request2 PG. Please note: Transfer is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00056]**

**Parameter Name** J1939RmSupportRequestIndication

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00073] Parameter Name** J1939RmSupportRequest2

not supported.

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00055] Parameter Name** J1939RmSupportAckTransmission

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00058]**

**Parameter Name** J1939RmSupportTimeoutSupervision

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00002] Parameter Name** J1939RmVersionInfoApi **Parent Container** [J1939RmGeneral](#page-65-2)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00057]**

**Parameter Name** J1939RmSupportRequestTransmission

**Description** Pre-processor switch for enabling support of request transmission.

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling support of request timeout supervision.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

69 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Pre-processor switch for enabling version info API support.

<span id="page-69-1"></span>**10.1.3 J1939RmConfigSet**

**Configuration Parameters**

<span id="page-69-2"></span>**10.1.4 J1939RmChannel**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00074] Parameter Name** J1939RmRequest2QueueSize

**Parent Container** [J1939RmChannel](#page-69-4)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Included Containers**

**Parent Container** [J1939Rm](#page-65-3)

**SWS Item [ECUC\_J1939Rm\_00017] Container Name** J1939RmConfigSet

**SWS Item [ECUC\_J1939Rm\_00009]**

**SWS Item [ECUC\_J1939Rm\_00007] Parameter Name** J1939RmAckQueueSize **Parent Container** [J1939RmChannel](#page-69-4)

**Type** EcucIntegerParamDef

**Container Name** J1939RmChannel **Parent Container** [J1939RmConfigSet](#page-69-5)

**Description** This container contains the configuration parameters and sub containers of the

[J1939RmChannel](#page-69-4) 1..\* Contains the parameters for a CAN channel supported by the

[J1939RmNode](#page-76-1) 1..\* Contains the parameters for the support of a logical J1939 node

**Description** Contains the parameters for a CAN channel supported by the J1939 Request Manager.

**Description** Number of transmitted Acknowledgement messages that can be stored.

**Post-build time** –

<span id="page-69-0"></span>5

70 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

J1939 Request Manager.

(identified by an ECU address).

<span id="page-69-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-69-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-69-5"></span>AUTOSAR J1939Rm module.

**Container Name Multiplicity Scope / Dependency**

<span id="page-70-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-70-1"></span>VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Post-build time** –

channel index ComMChannelId.

**Description** Reference to the channel defined by the ComMChannel providing access to the unique

5

71 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Number of transmitted requests that can be monitored for timeout.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** Number of transmitted Request2 messages that can be stored.

**Description** Number of transmitted Request messages that can be stored.

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00006] Parameter Name** J1939RmRequestQueueSize

**Parent Container** [J1939RmChannel](#page-69-4)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00008]**

**Parent Container** [J1939RmChannel](#page-69-4)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item [ECUC\_J1939Rm\_00051]**

**Parent Container** [J1939RmChannel](#page-69-4)

**Parameter Name** J1939RmComMNetworkHandleRef

**Parameter Name** J1939RmRequestTimeoutMonitors

**Type** EcucIntegerParamDef

VARIANT-POST-BUILD

Acknowledgement PG. This PDU consumes a meta data item of

Acknowledgement PG. This PDU produces a meta data item of

Request2 PG. This PDU consumes a meta data item of type

Request2 PG. This PDU produces a meta data item of type

Request PG. This PDU consumes a meta data item of type

Request PG. This PDU produces a meta data item of type CAN\_

4

**Post-build time** –

[J1939RmAckmRxPdu](#page-71-1) 0..1 Contains the configuration of the I-PDU used to receive the

[J1939RmAckmTxPdu](#page-72-1) 0..1 Contains the configuration of the I-PDU used to transmit the

[J1939RmRqst2RxPdu](#page-75-2) 0..1 Contains the configuration of the I-PDU used to receive the

[J1939RmRqst2TxPdu](#page-75-3) 0..1 Contains the configuration of the I-PDU used to transmit the

[J1939RmRqstRxPdu](#page-73-1) 0..1 Contains the configuration of the I-PDU used to receive the

[J1939RmRqstTxPdu](#page-74-1) 0..1 Contains the configuration of the I-PDU used to transmit the

**Description** Contains the configuration of the I-PDU used to receive the Acknowledgement PG.

5

72 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-71-1"></span>This PDU consumes a meta data item of type CAN\_ID\_32.

ID\_32.

type CAN\_ID\_32.

type CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

CAN\_ID\_32.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-71-0"></span>**10.1.5 J1939RmAckmRxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item [ECUC\_J1939Rm\_00011] Container Name** J1939RmAckmRxPdu **Parent Container** [J1939RmChannel](#page-69-4)

**SWS Item [ECUC\_J1939Rm\_00015] Parameter Name** J1939RmAckmRxPduId **Parent Container** [J1939RmAckmRxPdu](#page-71-1)

**Description** The I-PDU identifier used for RxIndication from PduR.

**Value Configuration Class Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class**

**Included Containers**

VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Link time** – **Post-build time** –

**Post-build time** –

**Description** Contains the configuration of the I-PDU used to transmit the Acknowledgement PG.

<span id="page-72-1"></span>This PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Post-Build Variant Value** false

**SWS Item [ECUC\_J1939Rm\_00016] Parameter Name** J1939RmAckmRxPduRef **Parent Container** [J1939RmAckmRxPdu](#page-71-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-72-0"></span>**10.1.6 J1939RmAckmTxPdu**

**SWS Item [ECUC\_J1939Rm\_00012] Container Name** J1939RmAckmTxPdu **Parent Container** [J1939RmChannel](#page-69-4)

**SWS Item [ECUC\_J1939Rm\_00018] Parameter Name** J1939RmAckmTxPduId **Parent Container** [J1939RmAckmTxPdu](#page-72-1)

**Description** The I-PDU identifier used for TxConfirmation from PduR.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

73 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**SWS Item [ECUC\_J1939Rm\_00019] Parameter Name** J1939RmAckmTxPduRef **Parent Container** [J1939RmAckmTxPdu](#page-72-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00021] Parameter Name** J1939RmRqstRxPduRef **Parent Container** [J1939RmRqstRxPdu](#page-73-1)

**Type** Reference to Pdu

**Post-Build Variant Value** false

<span id="page-73-0"></span>**10.1.7 J1939RmRqstRxPdu**

**SWS Item [ECUC\_J1939Rm\_00013] Container Name** J1939RmRqstRxPdu **Parent Container** [J1939RmChannel](#page-69-4)

**SWS Item [ECUC\_J1939Rm\_00020] Parameter Name** J1939RmRqstRxPduId **Parent Container** [J1939RmRqstRxPdu](#page-73-1)

**Description** The I-PDU identifier used for RxIndication from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

5

74 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Reference to the Pdu object representing the I-PDU.

<span id="page-73-1"></span>**Post-build time** –

**Description** Contains the configuration of the I-PDU used to receive the Request PG. This PDU consumes a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

VARIANT-POST-BUILD

4

<span id="page-74-1"></span>**Post-build time** –

**Description** Contains the configuration of the I-PDU used to transmit the Request PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

<span id="page-74-0"></span>**10.1.8 J1939RmRqstTxPdu**

**SWS Item [ECUC\_J1939Rm\_00014] Container Name** J1939RmRqstTxPdu **Parent Container** [J1939RmChannel](#page-69-4)

**SWS Item [ECUC\_J1939Rm\_00022] Parameter Name** J1939RmRqstTxPduId **Parent Container** [J1939RmRqstTxPdu](#page-74-1)

**Description** The I-PDU identifier used for TxConfirmation from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

75 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00023] Parameter Name** J1939RmRqstTxPduRef **Parent Container** [J1939RmRqstTxPdu](#page-74-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-75-0"></span>**10.1.9 J1939RmRqst2RxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00077] Parameter Name** J1939RmRqst2RxPduRef **Parent Container** [J1939RmRqst2RxPdu](#page-75-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-75-1"></span>**10.1.10 J1939RmRqst2TxPdu**

**SWS Item [ECUC\_J1939Rm\_00076] Container Name** J1939RmRqst2TxPdu **Parent Container** [J1939RmChannel](#page-69-4)

<span id="page-75-2"></span>**SWS Item [ECUC\_J1939Rm\_00075] Container Name** J1939RmRqst2RxPdu **Parent Container** [J1939RmChannel](#page-69-4)

**SWS Item [ECUC\_J1939Rm\_00078] Parameter Name** J1939RmRqst2RxPduId **Parent Container** [J1939RmRqst2RxPdu](#page-75-2)

**Description** The I-PDU identifier used for RxIndication from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

<span id="page-75-3"></span>5

76 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Contains the configuration of the I-PDU used to receive the Request2 PG. This PDU consumes a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

4 **Description** Contains the configuration of the I-PDU used to transmit the Request2 PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-76-0"></span>**10.1.11 J1939RmNode**

**Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00079] Parameter Name** J1939RmRqst2TxPduRef **Parent Container** [J1939RmRqst2TxPdu](#page-75-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00049]**

<span id="page-76-1"></span>address).

**Container Name** J1939RmNode **Parent Container** [J1939RmConfigSet](#page-69-5)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00080] Parameter Name** J1939RmRqst2TxPduId **Parent Container** [J1939RmRqst2TxPdu](#page-75-3)

**Description** The I-PDU identifier used for TxConfirmation from PduR.

withAuto = true

**Description** Reference to the Pdu object representing the I-PDU.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Post-build time** –

**Description** Contains the parameters for the support of a logical J1939 node (identified by an ECU

5

77 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-77-1"></span>4

**Post-build time** –

**Post-build time** –

**Post-build time** –

[J1939RmUser](#page-77-2) 1..\* Contains the configuration of a module that uses the request and

**Description** Contains the configuration of a module that uses the request and acknowledgement

5

78 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-77-2"></span>interfaces of J1939Rm.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

acknowledgement interfaces of J1939Rm.

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939RmNode](#page-76-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-77-0"></span>**10.1.12 J1939RmUser**

**SWS Item [ECUC\_J1939Rm\_00052] Parameter Name** J1939RmNodeChannelRef

**Type** Reference to [J1939RmChannel](#page-69-4)

**SWS Item [ECUC\_J1939Rm\_00005] Parameter Name** J1939RmNmNodeRef **Parent Container** [J1939RmNode](#page-76-1)

**Description** Reference to the corresponding J1939Nm node.

**Description** Reference to the channels this node has access to.

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_J1939Rm\_00010]**

**Choice Container Name** J1939RmUser **Parent Container** [J1939RmNode](#page-76-1)

**Post-Build Variant Multiplicity** true

**Type** Symbolic name reference to J1939NmNode

4

[J1939RmCddUser](#page-79-1) 0..1 J1939Rm User representing a complex driver (CDD). CDDs may

[J1939RmDcmUser](#page-78-3) 0..1 J1939Rm User representing the J1939Dcm. Requires request

[J1939RmNmUser](#page-78-2) 0..1 J1939Rm User representing the J1939Nm. Requires request indication. [J1939RmRteUser](#page-83-2) 0..1 J1939Rm User representing an application software component

**Description** J1939Rm User representing the J1939Nm. Requires request indication.

**Description** J1939Rm User representing the J1939Dcm. Requires request indication and transmission of acknowledgement.

79 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

[J1939RmComUser](#page-86-2) 0..1 J1939Rm User representing AUTOSAR COM. Supports

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

<span id="page-78-0"></span>**10.1.13 J1939RmNmUser**

**Post-Build Variant Multiplicity** true

<span id="page-78-1"></span>**10.1.14 J1939RmDcmUser**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Containers**

**SWS Item [ECUC\_J1939Rm\_00071]**

**SWS Item [ECUC\_J1939Rm\_00068] Container Name** J1939RmDcmUser **Parent Container** [J1939RmUser](#page-77-2)

**Container Name** J1939RmNmUser **Parent Container** [J1939RmUser](#page-77-2)

**Container Choices**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

requests for COM I-PDUs.

<span id="page-78-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-78-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

via service ports.

use all services provided by J1939Rm.

indication and transmission of acknowledgement.

(SW-C). SW-Cs may use all services provided by the J1939Rm

**SWS Item [ECUC\_J1939Rm\_00072]**

**Description** Identifier used by J1939Dcm when calling J1939Rm\_SendAck.

<span id="page-79-2"></span>withAuto = true

**Description** PGN of DMx PG supported by J1939Dcm.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** J1939Rm User representing a complex driver (CDD). CDDs may use all services

**Link time** –

5

80 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-79-1"></span>provided by J1939Rm.

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Parameter Name** J1939RmUserId **Parent Container** [J1939RmDcmUser](#page-78-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00070] Parameter Name** J1939RmUserRequestPGN

**Parent Container** [J1939RmDcmUser](#page-78-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00066] Container Name** J1939RmCddUser **Parent Container** [J1939RmUser](#page-77-2)

<span id="page-79-0"></span>**10.1.15 J1939RmCddUser**

**Post-Build Variant Multiplicity** false

<span id="page-80-2"></span>4

**Description** Enable AckIndication for this module. In case of CDD, the name is <apiServicePrefix>\_

**Pre-compile time** X All Variants

J1939Rm\_AckIndication\_{user} is called.

**Link time** –

<span id="page-80-0"></span>**Post-build time** –

**Description** PGN supported to be acknowledged to this module. The PGNs supported by different modules should usually be disjunctive.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Identifier used by a module using J1939Rm. This parameter is only required when the

5

81 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-80-1"></span>module uses transmission of requests or acknowledgements.

AckIndication. In case of RTE, the operation AckIndication of the required port

**Post-build time** –

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Parameter Name** J1939RmUserId **Parent Container** [J1939RmCddUser](#page-79-1)

**Multiplicity** 0..1

**Range** 0 .. 254 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_J1939Rm\_00025]**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00028] Parameter Name** J1939RmUserAckIndication

**Parent Container** [J1939RmCddUser](#page-79-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00061] Parameter Name** J1939RmUserAckPGN **Parent Container** [J1939RmCddUser](#page-79-1)

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enable RequestIndication for this module. In case of J1939Nm or J1939Dcm, the

J1939Rm\_RequestIndication\_{user}.

**Link time** –

**Post-build time** –

**Description** PGN supported to be requested from this module. The PGNs supported by different modules should usually be disjunctive.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-81-0"></span>5

82 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-81-1"></span>withAuto = true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00027] Parameter Name** J1939RmUserRequestIndication

**Parent Container** [J1939RmCddUser](#page-79-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00026] Parameter Name** J1939RmUserRequestPGN

**Parent Container** [J1939RmCddUser](#page-79-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00030] Parameter Name** J1939RmUserSendAck **Parent Container** [J1939RmCddUser](#page-79-1)

**Value Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

name is fixed. In case of CDD, the name is <apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will call the operation RequestIndication of the required port

4 **Description** Enable the SendAck API for this module. In case of RTE, the operation SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

**Pre-compile time** X All Variants

<span id="page-82-0"></span>Request of the provided port J1939Rm\_SendRequest\_{user} is called.

<span id="page-82-1"></span>RequestTimeoutIndication: In case of CDD, the name is <apiServicePrefix>\_Request TimeoutIndication. In case of RTE, the operation RequestTimeoutIndication of the

CancelRequestTimeout: In case of RTE, the operation CancelRequestTimeout of the

required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

provided port J1939Rm\_CancelRequestTimeout\_{user} is called.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enable the SendRequest API for this module. In case of RTE, the operation Send

**Link time** –

**Post-build time** –

**Description** Enable RequestTimeoutIndication and CancelRequestTimeout for this module.

**Link time** –

**Post-build time** –

5

83 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00029] Parameter Name** J1939RmUserSendRequest

**Parent Container** [J1939RmCddUser](#page-79-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00031] Parameter Name** J1939RmUserTimeoutSupervision

**Parent Container** [J1939RmCddUser](#page-79-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00042] Parameter Name** J1939RmUserCddRef **Parent Container** [J1939RmCddUser](#page-79-1)

**Description** Reference to the CDD module description.

4

**Pre-compile time** X All Variants

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** –

**Post-build time** –

**Description** J1939Rm User representing an application software component (SW-C). SW-Cs may

**Description** Enable AckIndication for this module. In case of CDD, the name is <apiServicePrefix>\_

**Pre-compile time** X All Variants

J1939Rm\_AckIndication\_{user} is called.

**Link time** –

**Post-build time** –

**Description** PGN supported to be acknowledged to this module. The PGNs supported by different modules should usually be disjunctive.

<span id="page-83-1"></span>5

84 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

AckIndication. In case of RTE, the operation AckIndication of the required port

**Link time** –

**Post-build time** –

<span id="page-83-2"></span>use all services provided by the J1939Rm via service ports.

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

<span id="page-83-0"></span>**10.1.16 J1939RmRteUser**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 262143

**Value Configuration Class**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_J1939Rm\_00069]**

**SWS Item [ECUC\_J1939Rm\_00028] Parameter Name** J1939RmUserAckIndication

**Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00061] Parameter Name** J1939RmUserAckPGN **Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucIntegerParamDef

**Container Name** J1939RmRteUser **Parent Container** [J1939RmUser](#page-77-2)

**Value Configuration Class**

**No Included Containers**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enable RequestIndication for this module. In case of J1939Nm or J1939Dcm, the

J1939Rm\_RequestIndication\_{user}.

**Link time** –

**Post-build time** –

85 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

withAuto = true

**Description** Identifier used by a module using J1939Rm. This parameter is only required when the

module uses transmission of requests or acknowledgements.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

name is fixed. In case of CDD, the name is <apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will call the operation RequestIndication of the required port

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939RmUserId **Parent Container** [J1939RmRteUser](#page-83-2)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_J1939Rm\_00027] Parameter Name** J1939RmUserRequestIndication

**Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00025]**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00026] Parameter Name** J1939RmUserRequestPGN

**Description** PGN supported to be requested from this module. The PGNs supported by different modules should usually be disjunctive.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enable the SendRequest API for this module. In case of RTE, the operation Send

**Link time** –

**Post-build time** –

86 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Description** Enable the SendAck API for this module. In case of RTE, the operation SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

**Pre-compile time** X All Variants

Request of the provided port J1939Rm\_SendRequest\_{user} is called.

**Pre-compile time** X All Variants

<span id="page-85-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00030] Parameter Name** J1939RmUserSendAck **Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00029] Parameter Name** J1939RmUserSendRequest

**Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucBooleanParamDef

<span id="page-86-3"></span>RequestTimeoutIndication: In case of CDD, the name is <apiServicePrefix>\_Request TimeoutIndication. In case of RTE, the operation RequestTimeoutIndication of the

CancelRequestTimeout: In case of RTE, the operation CancelRequestTimeout of the

required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

provided port J1939Rm\_CancelRequestTimeout\_{user} is called.

**Pre-compile time** X All Variants

**SWS Item [ECUC\_J1939Rm\_00031] Parameter Name** J1939RmUserTimeoutSupervision

**Description** Enable RequestTimeoutIndication and CancelRequestTimeout for this module.

**Link time** –

**Post-build time** –

**Description** J1939Rm User representing AUTOSAR COM. Supports requests for COM I-PDUs.

[J1939RmComIPdu](#page-86-4) 0..\* Contains the configuration of an I-PDU that is to be transmitted

**Description** Contains the configuration of an I-PDU that is to be transmitted on request by COM. 5

87 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-86-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-86-4"></span>on request by COM.

**Parent Container** [J1939RmRteUser](#page-83-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_J1939Rm\_00067] Container Name** J1939RmComUser **Parent Container** [J1939RmUser](#page-77-2)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-86-0"></span>**10.1.17 J1939RmComUser**

**Post-Build Variant Multiplicity** true

<span id="page-86-1"></span>**10.1.18 J1939RmComIPdu**

**SWS Item [ECUC\_J1939Rm\_00032] Container Name** J1939RmComIPdu **Parent Container** [J1939RmComUser](#page-86-2)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

**Value Configuration Class**

**No Included Containers**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

88 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_J1939Rm\_00083] Parameter Name** J1939RmComIPduExtId3 **Parent Container** [J1939RmComIPdu](#page-86-4)

**Description** Third extended identifier byte of the COM I-PDU.

**SWS Item [ECUC\_J1939Rm\_00082] Parameter Name** J1939RmComIPduExtId2 **Parent Container** [J1939RmComIPdu](#page-86-4)

**Type** EcucIntegerParamDef

**Description** Second extended identifier byte of the COM I-PDU.

**SWS Item [ECUC\_J1939Rm\_00081] Parameter Name** J1939RmComIPduExtId1 **Parent Container** [J1939RmComIPdu](#page-86-4)

**Type** EcucIntegerParamDef

**Description** First extended identifier byte of the COM I-PDU.

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-88-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-88-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

For details refer to the chapter 10.3 "Published Information" [\[4,](#page-11-5) SWS BSW General].

89 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**Type** EcucIntegerParamDef

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_J1939Rm\_00033] Parameter Name** J1939RmComIPduPGN **Parent Container** [J1939RmComIPdu](#page-86-4) **Description** PGN of the COM I-PDU.

**Type** EcucIntegerParamDef

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-88-0"></span>**10.2 Published Information**

**SWS Item [ECUC\_J1939Rm\_00065] Parameter Name** J1939RmComIPduRef **Parent Container** [J1939RmComIPdu](#page-86-4)

**Description** Reference to the Pdu object representing the I-PDU.

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-89-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release R21-11**

[J1939Rm\\_00127\]](#page-24-3) [\[SWS\\_J1939Rm\\_00128\]](#page-24-4) [\[SWS\\_J1939Rm\\_00129\]](#page-25-2)

**According to AUTOSAR Release R22-11**

<span id="page-89-2"></span>**A.1.1 Added Specification Items in R21-11**

<span id="page-89-3"></span>**A.1.2 Changed Specification Items in R21-11**

<span id="page-89-4"></span>**A.1.3 Deleted Specification Items in R21-11**

<span id="page-89-6"></span>**A.2.1 Added Specification Items in R22-11**

<span id="page-89-7"></span>**A.2.2 Changed Specification Items in R22-11**

<span id="page-89-8"></span>**A.2.3 Deleted Specification Items in R22-11**

none

none

none

none

[\[SWS\\_J1939Rm\\_NA\]](#page-91-1)

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-89-1"></span>**A.1 Constraint and Specification Item History of this Document**

[\[SWS\\_J1939Rm\\_00033\]](#page-27-3) [\[SWS\\_J1939Rm\\_00118\]](#page-22-5) [\[SWS\\_J1939Rm\\_00124\]](#page-21-4) [\[SWS\\_-](#page-24-3)

<span id="page-89-5"></span>**A.2 Constraint and Specification Item History of this Document**

90 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-90-0"></span>**A.3 Constraint and Specification Item History of this Document**

[\[SWS\\_J1939Rm\\_00029\]](#page-24-1) [\[SWS\\_J1939Rm\\_00055\]](#page-32-5) [\[SWS\\_J1939Rm\\_00057\]](#page-51-3) [\[SWS\\_-](#page-39-2) [J1939Rm\\_00063\]](#page-39-2) [\[SWS\\_J1939Rm\\_00064\]](#page-40-2) [\[SWS\\_J1939Rm\\_00065\]](#page-41-4) [\[SWS\\_-](#page-46-1)

91 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

**According to AUTOSAR Release R23-11**

[J1939Rm\\_00105\]](#page-46-1) [\[SWS\\_J1939Rm\\_00118\]](#page-22-5) [\[SWS\\_J1939Rm\\_91000\]](#page-52-5)

<span id="page-90-1"></span>**A.3.1 Added Specification Items in R23-11**

<span id="page-90-2"></span>**A.3.2 Changed Specification Items in R23-11**

<span id="page-90-3"></span>**A.3.3 Deleted Specification Items in R23-11**

none

none

<span id="page-91-0"></span>**B Not Applicable Requirements**

*00047, SRS\_J1939\_00048, SRS\_J1939\_00051, SRS\_J1939\_NA)*

<span id="page-91-1"></span>**[SWS\_J1939Rm\_NA]** dThese requirements are not applicable to this specification.c*(SRS\_J1939\_00001, SRS\_J1939\_00002, SRS\_J1939\_00003, SRS\_J1939\_- 00004, SRS\_J1939\_00006, SRS\_J1939\_00010, SRS\_J1939\_00011, SRS\_J1939\_- 00018, SRS\_J1939\_00019, SRS\_J1939\_00020, SRS\_J1939\_00021, SRS\_J1939\_- 00022, SRS\_J1939\_00023, SRS\_J1939\_00024, SRS\_J1939\_00025, SRS\_J1939\_- 00027, SRS\_J1939\_00028, SRS\_J1939\_00029, SRS\_J1939\_00030, SRS\_J1939\_- 00031, SRS\_J1939\_00032, SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_- 00035, SRS\_J1939\_00036, SRS\_J1939\_00037, SRS\_J1939\_00038, SRS\_J1939\_- 00039, SRS\_J1939\_00040, SRS\_J1939\_00041, SRS\_J1939\_00042, SRS\_J1939\_- 00043, SRS\_J1939\_00044, SRS\_J1939\_00045, SRS\_J1939\_00046, SRS\_J1939\_-*

92 of 92 Document ID 611: AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager