Manager for SAE J1939

• Converted to LATEX

documents tables

generated tables

Final to published

• Improved name of

• Clarified availability of

• Improved linking of terms

• Cleaned up EcuC diagrams • Improved service port tables • Changed Document Status from

• Changed header file structure

J1939Rm\_ComRxIpduCallout • Harmonized J1939RM\_E\_UNINIT • Routing of RQST/RQST2/ACKM

J1939Rm\_ComRxIpduCallout • Added internal feedback of ACKM • Clarification of extIdInfo parameter

and underlying standard • Improved parameter checks

• Fixed UserId parameter range • Extended acronym and related

• Improved structure of error sections • Replaced error descriptions with

**Document Title** Specification of a Request

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Document Identification No** 611

• Improved handling of meta data • Reliable TxConfirmation replaces

• Separate configuration of different

• Fixed names and signatures of

• Support for explicit broadcast of

• Improved interaction with COM

• Clarified availability of callbacks

• Additional development error for function parameter checks

• Clarification of Request timeout and

• Separate configuration of received

• Removed change documentation

• Fixed UserType Enum

and transmitted PGNs

state handling

Administration • Initial Release

2 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

• Introduction of further error classes

• Harmonized with SWS BSW General

• Standardized callback header names

• Request2 support

timeout

users

ACKM

service ports

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-25-0) 26

4 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[7.1 Overview](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Module Handling](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.1 Initialization](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2.2 Timing Related Functionality](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [7.3 Communication State Handling](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [7.4 Reception of Requests](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.4.1 Request Forwarding](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [7.4.2 Request Handling via COM](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [7.4.3 Request of Unknown PGNs](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [7.5 Transmission of Acknowledgements](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.6 Transmission of Requests](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.7 Reception of Acknowledgements](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [7.8 Timeout Supervision](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.9 Routing of Requests and Acknowledgements](#page-22-0) . . . . . . . . . . . . . . 23 [7.10 Error Classification](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.10.1 Development Errors](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.10.2 Runtime Errors](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.10.3 Transient Faults](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.10.4 Production Errors](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.10.5 Extended Production Errors](#page-24-1) . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . 10 [3.2 Related specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13

[1.1 Request Management according to SAE J1939](#page-6-1) . . . . . . . . . . . . . 7 [1.2 J1939 Request Manager BSW Module](#page-6-2) . . . . . . . . . . . . . . . . . . 7 [1.3 J1939 Terminology](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

[8.1 API Parameter Checking](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2 Imported types](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3 Type definitions](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.1 J1939Rm\\_ConfigType](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.2 J1939Rm\\_StateType](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . 27 [8.4 Function definitions](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.1 J1939Rm\\_Init](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.2 J1939Rm\\_DeInit](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.4.3 J1939Rm\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.4.4 J1939Rm\\_SetState](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.4.5 J1939Rm\\_SendRequest](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [8.4.6 J1939Rm\\_CancelRequestTimeout](#page-30-0) . . . . . . . . . . . . . . . 31 [8.4.7 J1939Rm\\_SendAck](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.5 Callback notifications](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.5.1 J1939Rm\\_RxIndication](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.5.2 J1939Rm\\_TxConfirmation](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [8.5.3 J1939Rm\\_CheckReceivedComIPdu](#page-34-1) . . . . . . . . . . . . . . 35 [8.6 Scheduled functions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6.1 J1939Rm\\_MainFunction](#page-35-1) . . . . . . . . . . . . . . . . . . . . 36 [8.7 Expected interfaces](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.7.1 Mandatory interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37 [8.7.2 Optional interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.7.3 Configurable interfaces](#page-36-2) . . . . . . . . . . . . . . . . . . . . . 37 [8.7.3.1 <User>\\_RequestIndication](#page-37-0) . . . . . . . . . . . . . . 38 [8.7.3.2 <User>\\_AckIndication](#page-37-1) . . . . . . . . . . . . . . . . . 38 [8.7.3.3 <User>\\_RequestTimeoutIndication](#page-38-0) . . . . . . . . . . 39

[8.8 Service Interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.8.1 Provided Service Ports](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [8.8.1.1 J1939Rm\\_SendAck](#page-39-2) . . . . . . . . . . . . . . . . . . 40 [8.8.1.2 J1939Rm\\_SendRequest](#page-40-0) . . . . . . . . . . . . . . . . 41 [8.8.1.3 J1939Rm\\_CancelRequestTimeout](#page-40-1) . . . . . . . . . . 41 [8.8.2 Required Service Ports](#page-40-2) . . . . . . . . . . . . . . . . . . . . . 41 [8.8.2.1 J1939Rm\\_AckIndication](#page-41-0) . . . . . . . . . . . . . . . . 42 [8.8.2.2 J1939Rm\\_RequestIndication](#page-41-1) . . . . . . . . . . . . . 42 [8.8.2.3 J1939Rm\\_RequestTimeoutIndication](#page-41-2) . . . . . . . . . 42 [8.8.3 Client-Server Interfaces](#page-41-3) . . . . . . . . . . . . . . . . . . . . . 42 [8.8.3.1 AppSendAck](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43 [8.8.3.2 AppSendRequest](#page-43-0) . . . . . . . . . . . . . . . . . . . . 44 [8.8.3.3 AppCancelRequestTimeout](#page-44-0) . . . . . . . . . . . . . . 45 [8.8.3.4 AppAckIndication](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [8.8.3.5 AppRequestIndication](#page-46-0) . . . . . . . . . . . . . . . . . 47 [8.8.3.6 AppRequestTimeoutIndication](#page-47-0) . . . . . . . . . . . . 48 [8.8.4 Implementation Data Types](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [8.8.4.1 J1939Rm\\_AckCode](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [8.8.4.2 J1939Rm\\_ExtIdType](#page-49-1) . . . . . . . . . . . . . . . . . . 50 [8.8.4.3 J1939Rm\\_ExtIdInfoType](#page-49-2) . . . . . . . . . . . . . . . . 50

5 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[9 Sequence diagrams](#page-51-0) 52

[10 Configuration specification](#page-55-0) 56

[A History of Constraints and Specification Items](#page-89-0) 90

6 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[to AUTOSAR Release R21-11](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . 90 [A.1.1 Added Traceables in R21-11](#page-89-2) . . . . . . . . . . . . . . . . . . 90 [A.1.2 Changed Traceables in R21-11](#page-89-3) . . . . . . . . . . . . . . . . . 90 [A.1.3 Deleted Traceables in R21-11](#page-89-4) . . . . . . . . . . . . . . . . . 90

[A.1 Constraint and Specification Item History of this Document According](#page-89-1)

[10.1 Containers and configuration parameters](#page-55-1) . . . . . . . . . . . . . . . . . 56 [10.1.1 J1939Rm](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.1.2 J1939RmGeneral](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.1.3 J1939RmConfigSet](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . 66 [10.1.4 J1939RmChannel](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 [10.1.5 J1939RmAckmRxPdu](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . 69 [10.1.6 J1939RmAckmTxPdu](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . 70 [10.1.7 J1939RmRqstRxPdu](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . 71 [10.1.8 J1939RmRqstTxPdu](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . 72 [10.1.9 J1939RmRqst2RxPdu](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [10.1.10 J1939RmRqst2TxPdu](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74 [10.1.11 J1939RmNode](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.1.12 J1939RmUser](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.1.13 J1939RmNmUser](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.1.14 J1939RmDcmUser](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . 77 [10.1.15 J1939RmCddUser](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.1.16 J1939RmRteUser](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . 82 [10.1.17 J1939RmComUser](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86 [10.1.18 J1939RmComIPdu](#page-85-1) . . . . . . . . . . . . . . . . . . . . . . . 86 [10.2 Published Information](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 89

[9.1 Reception of Request PG](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [9.2 Transmission of Acknowledgement PG](#page-51-2) . . . . . . . . . . . . . . . . . . 52 [9.3 Handling of Request for a COM Pdu](#page-52-0) . . . . . . . . . . . . . . . . . . . 53 [9.4 Handling of Request for a Diagnostic Pdu](#page-52-1) . . . . . . . . . . . . . . . . 53 [9.5 Transmission of Request PG](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . 54 [9.6 Reception of Acknowledgement PG](#page-53-1) . . . . . . . . . . . . . . . . . . . . 54 [9.7 Monitoring of Request Timeout](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . 55

<span id="page-6-0"></span>**1 Introduction and functional overview**

<span id="page-6-1"></span>**1.1 Request Management according to SAE J1939**

Basic Software module [J1939 Request Manager](#page-8-1).

[rameter group](#page-8-2).

following extensions:

cast [PGs](#page-8-2) by nature.

from multiple ECUs.

a multiplexed message.

<span id="page-6-2"></span>**1.2 J1939 Request Manager BSW Module**

at all.

This specification specifies the functionality, API and the configuration of the AUTOSAR

J1939 defines a special [parameter group](#page-8-2) ([PG](#page-8-2)) called [Request](#page-8-3) ([RQST](#page-8-3), [PGN](#page-8-4) = 0x0EA00), which may be used to request transmission of any other [parameter](#page-8-2) [group](#page-8-2). The [Request](#page-8-3) parameter group just contains the [PGN](#page-8-4) of the requested [pa-](#page-8-2)

Depending on the [destination address](#page-8-5) used by the [Request](#page-8-3) [PG](#page-8-2), the response must be sent directly to the requesting ECU, or to all ECUs. For short parameter

[parameter groups](#page-8-2) the suitable transport protocol mode (BAM or CMDT, see [\[1,](#page-9-2)

Depending on the requested [parameter group](#page-8-2) and the [destination address](#page-8-5) of the [Request](#page-8-3) [PG](#page-8-2), ECUs answer either with the requested [parameter group](#page-8-2), with the special [Acknowledgement](#page-8-7) [parameter group](#page-8-2) ([ACKM](#page-8-7), [PGN](#page-8-4) = 0x0E800), or not

Finally, J1939 defines that the response to a [Request](#page-8-3) will be expected within 1.25s after the [Request](#page-8-3) was sent. The responding node is required to answer within 200ms.

Besides the [Request](#page-8-3) [PG](#page-8-2), J1939 also defines a [Request2](#page-8-8) [PG](#page-8-2) ([RQST2](#page-8-8), [PGN](#page-8-4) = 0x0C900). The behavior of this [PG](#page-8-2) is identical to that of the [Request](#page-8-3) [PG](#page-8-2), with the

• A transmission with the [Transfer](#page-8-9) [PG](#page-8-2) can be requested to provide the same [PG](#page-8-2)

• [Extended identifier bytes](#page-8-10) can be specified to request a defined layout of

The [J1939 Request Manager](#page-8-1) ([J1939Rm](#page-8-1)) handles received and transmitted [Re](#page-8-3)[quest](#page-8-3), [Request2](#page-8-8), and [Acknowledgement](#page-8-7) [PGs](#page-8-2). It natively supports handling of incoming requests for the [AddressClaimed](#page-8-11) [PG](#page-8-2) and is configurable to support incoming requests for diagnostic and other J1939 [PGNs](#page-8-4). Unknown incoming requests are

<span id="page-6-3"></span><sup>1</sup>Short [parameter groups](#page-8-2) with [PDU2](#page-8-12) format have no [destination address](#page-8-5), they are broad-

7 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

groups with [PDU1](#page-8-6) format, the [destination address](#page-8-5) is set accordingly[1](#page-6-3)

SWS SAE J1939 Transport Layer] and [\[2,](#page-9-3) SAE J1939-21]) is used.

AUTOSAR CP R21-11

, for large

answered with a negative [Acknowledgement](#page-8-7) [PG](#page-8-2) if they address a specific [destina-](#page-8-5)

The [J1939Rm](#page-8-1) also supports transmission of requests and timeout supervision for the

The terminology of J1939 differs noticeably from the usual AUTOSAR terminology. For consistency reasons, this introduction used the terms of the J1939 specification, while the remainder of this specification will use terms that are more common within

8 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[tion address](#page-8-5).

AUTOSAR:

resulting [PG](#page-8-2) or acknowledgement.

<span id="page-7-0"></span>**1.3 J1939 Terminology**

• 'I-PDU' replaces 'parameter group'

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Description**

<span id="page-8-13"></span>BSW Basic Software (module)

<span id="page-8-11"></span>AC J1939 AddressClaimed [PG](#page-8-2) ([PGN](#page-8-4) = 0x0EE00)

<span id="page-8-7"></span>ACKM J1939 Acknowledgement [PG](#page-8-2) ([PGN](#page-8-4) = 0x0E800)

not defined by AUTOSAR

quested via [RQST2](#page-8-8)

<span id="page-8-24"></span>MetaData Meta data transferred alongside a PDU

stack, also known as I-PDU

<span id="page-8-18"></span><span id="page-8-17"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-8-4) PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-8-4)

<span id="page-8-8"></span><span id="page-8-3"></span>RQST J1939 Request [PG](#page-8-2) ([PGN](#page-8-4) = 0x0EA00) RQST2 J1939 Request2 [PG](#page-8-2) ([PGN](#page-8-4) = 0x0C900) RTE AUTOSAR Runtime Environment

<span id="page-8-9"></span>XFER J1939 Transfer [PG](#page-8-2) ([PGN](#page-8-4) = 0x0CA00)

<span id="page-8-1"></span>J1939Rm SAE J1939 Request Manager

[address](#page-8-5)

<span id="page-8-2"></span>PG Parameter Group

**Abbreviation / Acronym**

<span id="page-8-10"></span>Extended Identifier Bytes

The glossary below includes acronyms and abbreviations relevant to the [J1939 Re-](#page-8-1)

<span id="page-8-22"></span>CDD Complex Driver, any software that interfaces directly with AUTOSAR [BSW](#page-8-13), but is

<span id="page-8-14"></span>PDU Protocol Data Unit, a message transferred between the layers of the AUTOSAR

<span id="page-8-6"></span>PDU1 J1939 PDU Type 1, this kind of [PDUs](#page-8-14) can be sent to a specific [destination](#page-8-5)

9 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-8-12"></span>PDU2 J1939 PDU Type 2, this kind of [PDUs](#page-8-14) is always sent to the whole network

<span id="page-8-4"></span>PGN Parameter Group Number (18 bits, contains [EDP](#page-8-15), [DP](#page-8-16), [PDUF](#page-8-17), [PDUS](#page-8-18))

<span id="page-8-23"></span><span id="page-8-21"></span><span id="page-8-20"></span>SA Source address, the address of the transmitter of a [PG](#page-8-2). SW-C AUTOSAR Software Component (of the Application)

These bytes represent multiplexor values in a multiplexed message which is re-

<span id="page-8-19"></span>DET Default Error Tracer, supports development and runtime error reporting

[quest Manager](#page-8-1) that are not included in the [\[3,](#page-9-4) AUTOSAR Glossary].

ACK J1939 [Acknowledgement](#page-8-7) [PG](#page-8-2) ([ACKM](#page-8-7)) with control byte set to 0

CA Controller Application, role of an ECU tied to one address

<span id="page-8-5"></span>DA Destination address, the address of the receiver of a [PG](#page-8-2).

<span id="page-8-16"></span><span id="page-8-15"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-8-4) EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-8-4)

<span id="page-8-25"></span>NACK J1939 [Acknowledgement](#page-8-7) [PG](#page-8-2) ([ACKM](#page-8-7)) with control byte set to 1

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-4"></span><span id="page-9-3"></span>[2] SAE J1939-21 Data Link Layer

AUTOSAR\_TR\_Glossary

<span id="page-9-6"></span>[5] Layered Software Architecture

<span id="page-9-7"></span>[6] Specification of Communication AUTOSAR\_SWS\_COM

AUTOSAR\_SWS\_PDURouter

<span id="page-9-11"></span>[10] Specification of Default Error Tracer

<span id="page-9-14"></span>[13] Specification of ECU Configuration

AUTOSAR\_SWS\_CANInterface

AUTOSAR\_SRS\_SAEJ1939

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-15"></span>[14] Specification of CAN Interface

AUTOSAR\_TPS\_ECUConfiguration

<span id="page-9-16"></span>[15] Specification of Communication Manager AUTOSAR\_SWS\_COMManager

<span id="page-9-17"></span>[16] Requirements on BSW Modules for SAE J1939

<span id="page-9-18"></span>[17] General Requirements on Basic Software Modules

10 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-9-12"></span>[11] Specification of RTE Software AUTOSAR\_SWS\_RTE

AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-9-13"></span>[12] Complex Driver design and integration guideline

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-9-8"></span>[7] Specification of PDU Router

AUTOSAR\_SWS\_BSWGeneral

[3] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-2"></span>[1] Specification of a Transport Layer for SAE J1939 AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-9-5"></span>[4] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-9-9"></span>[8] Specification of Network Management for SAE J1939 AUTOSAR\_SWS\_SAEJ1939NetworkManagement

<span id="page-9-10"></span>[9] Specification of a Diagnostic Communication Manager for SAE J1939 AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-10-1"></span>[18] Specification of Communication Stack Types

<span id="page-10-2"></span>[19] Specification of Standard Types

<span id="page-10-3"></span>[20] List of Basic Software Modules

<span id="page-10-0"></span>**3.2 Related specification**

<span id="page-10-4"></span>[21] System Template

AUTOSAR\_SWS\_StandardTypes

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-9-5) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

General], which is also valid for [SAE J1939 Request Manager](#page-8-1).

quired specification for [SAE J1939 Request Manager](#page-8-1).

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

The [J1939 Request Manager](#page-8-1) only implements [Request](#page-8-3), [Request2](#page-8-8), and [Ac-](#page-8-7)

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming, and

12 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[knowledgement](#page-8-7) [PGs](#page-8-2). It does not provide support for the [Transfer](#page-8-9) [PG](#page-8-2).

construction vehicles. It is not applicable to passenger cars or light trucks.

<span id="page-11-1"></span>**4.1 Limitations**

<span id="page-12-0"></span>**5 Dependencies to other modules**

modules of the [J1939 Request Manager](#page-8-1).

PduR, [DET](#page-8-19), [CDDs](#page-8-22), and the [RTE](#page-8-21).

<span id="page-12-1"></span>**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Code file structure**

<span id="page-12-3"></span>**5.1.2 Header file structure**

[J1939RmComUser](#page-85-2) is configured.c*()*

one [J1939RmNmUser](#page-76-2) is configured.c*()*

least one [J1939RmDcmUser](#page-76-3) is configured.c*()*

The [\[5,](#page-9-6) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Request Manager](#page-8-1) ([J1939Rm](#page-8-1)) has direct interfaces towards COM ([\[6,](#page-9-7) SWS Communication]), the PDU Router (PduR, [\[7,](#page-9-8) SWS PDU Router]), the J1939 Network Management module (J1939Nm, [\[8,](#page-9-9) SWS SAE J1939 Network Management]), the J1939 Diagnostic Communication Management module (J1939Dcm, [\[9,](#page-9-10) SWS SAE J1939 Diagnostic Communication Manager]), and the [De](#page-8-19)[fault Error Tracer](#page-8-19) ([DET](#page-8-19), [\[10,](#page-9-11) SWS Default Error Tracer]), and also to application software components ([SW-Cs](#page-8-20)) via the [AUTOSAR Runtime Environment](#page-8-21) ([RTE](#page-8-21), [\[11,](#page-9-12) SWS RTE]) and [Complex Drivers](#page-8-22) ([CDD](#page-8-22), see [\[12,](#page-9-13) CDD Design And Integration Guideline] and [\[13,](#page-9-14) TPS ECU Configuration]). Besides these, there are also indirect dependencies towards the CAN Interface (CanIf, [\[14,](#page-9-15) SWS CAN Interface]) and

the Communication Manager (ComM, [\[15,](#page-9-16) SWS Communication Manager]).

The [J1939 Request Manager](#page-8-1) includes header files of COM, J1939Nm, J1939Dcm,

For details, refer to the section 5.1.6 "Code file structure" of the [\[4,](#page-9-5) SWS BSW General].

Besides the files defined in section 5.1.7 "Header file structure" of the [\[4,](#page-9-5) SWS BSW General], the [J1939 Request Manager](#page-8-1) needs to include the files defined below.

**[SWS\_J1939Rm\_00114]** d[J1939Rm](#page-8-1) shall include the header file Com.h if at least one

**[SWS\_J1939Rm\_00111]** d[J1939Rm](#page-8-1) shall include the header file J1939Nm.h if at least

**[SWS\_J1939Rm\_00112]** d[J1939Rm](#page-8-1) shall include the header file J1939Dcm.h if at

**[SWS\_J1939Rm\_00113]** d[J1939Rm](#page-8-1) shall include a header file named <apiSer-

Please note: [Complex driver](#page-8-22) ([CDD](#page-8-22)) APIs use the module prefix configured by the

13 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

vicePrefix>\_Cbk.h for every configured [J1939RmCddUser](#page-77-1).c*()*

apiServicePrefix of the [CDD](#page-8-22)'s module description file.

[\[SWS\\_J1939Rm\\_00039\]](#page-28-2)

[\[SWS\\_J1939Rm\\_00012\]](#page-15-4) [\[SWS\\_J1939Rm\\_00037\]](#page-27-3) [\[SWS\\_J1939Rm\\_00073\]](#page-16-3)

[\[SWS\\_J1939Rm\\_00013\]](#page-16-4) [\[SWS\\_J1939Rm\\_00038\]](#page-27-4)

[\[SWS\\_J1939Rm\\_00002\]](#page-17-2) [\[SWS\\_J1939Rm\\_00003\]](#page-17-3) [\[SWS\\_J1939Rm\\_00007\]](#page-17-4) [\[SWS\\_J1939Rm\\_00008\]](#page-18-2) [\[SWS\\_J1939Rm\\_00063\]](#page-37-2) [\[SWS\\_J1939Rm\\_00100\]](#page-41-4) [\[SWS\\_J1939Rm\\_00107\]](#page-46-1) [\[SWS\\_J1939Rm\\_00115\]](#page-17-5) [\[SWS\\_J1939Rm\\_00116\]](#page-17-6)

[\[SWS\\_J1939Rm\\_00026\]](#page-20-1) [\[SWS\\_J1939Rm\\_00027\]](#page-21-1) [\[SWS\\_J1939Rm\\_00028\]](#page-21-2) [\[SWS\\_J1939Rm\\_00064\]](#page-37-3) [\[SWS\\_J1939Rm\\_00066\]](#page-21-3) [\[SWS\\_J1939Rm\\_00101\]](#page-41-5) [\[SWS\\_J1939Rm\\_00106\]](#page-45-1) [\[SWS\\_J1939Rm\\_00126\]](#page-19-1)

[\[SWS\\_J1939Rm\\_00016\]](#page-19-2) [\[SWS\\_J1939Rm\\_00021\]](#page-20-2) [\[SWS\\_J1939Rm\\_00022\]](#page-20-3) [\[SWS\\_J1939Rm\\_00023\]](#page-20-4) [\[SWS\\_J1939Rm\\_00025\]](#page-20-5) [\[SWS\\_J1939Rm\\_00054\]](#page-29-1) [\[SWS\\_J1939Rm\\_00097\]](#page-40-3) [\[SWS\\_J1939Rm\\_00104\]](#page-43-1) [\[SWS\\_J1939Rm\\_00118\]](#page-20-6)

[\[SWS\\_J1939Rm\\_00008\]](#page-18-2) [\[SWS\\_J1939Rm\\_00009\]](#page-18-3) [\[SWS\\_J1939Rm\\_00018\]](#page-18-4) [\[SWS\\_J1939Rm\\_00019\]](#page-19-3) [\[SWS\\_J1939Rm\\_00020\]](#page-19-4) [\[SWS\\_J1939Rm\\_00056\]](#page-32-1) [\[SWS\\_J1939Rm\\_00098\]](#page-39-3) [\[SWS\\_J1939Rm\\_00103\]](#page-42-1)

The following tables reference the requirements specified in [\[16,](#page-9-17) SRS SAE J1939] and [\[17,](#page-9-18) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

**Requirement Description Satisfied by**

a function to read out the version information of a dedicated module implementation

The J1939 Request Manager shall provide an interface for

The J1939 Request Manager shall provide an interface for

The J1939 Request Manager shall forward incoming requests to configured destinations

The J1939 Request Manager shall forward incoming acknowledgements to configured destinations

The J1939 Request Manager shall provide an interface for transmission of request

The J1939 Request Manager shall provide an interface for

acknowledgement messages

14 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

messages

transmission of

module initialization

module shutdown

<span id="page-13-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-13-0"></span>**6 Requirements Tracing**

not fulfilled by this document.

<span id="page-13-1"></span>**[SRS\_J1939\_-**

<span id="page-13-2"></span>**[SRS\_J1939\_-**

<span id="page-13-3"></span>**[SRS\_J1939\_-**

<span id="page-13-5"></span>**[SRS\_J1939\_-**

<span id="page-13-6"></span>**[SRS\_J1939\_-**

<span id="page-13-4"></span>**[SRS\_J1939\_-**

**00017]**

**00015]**

**00016]**

**00012]**

**00013]**

**00014]**

[\[SWS\\_J1939Rm\\_00017\]](#page-21-4) [\[SWS\\_J1939Rm\\_00024\]](#page-20-7) [\[SWS\\_J1939Rm\\_00029\]](#page-21-5) [\[SWS\\_J1939Rm\\_00030\]](#page-21-6) [\[SWS\\_J1939Rm\\_00055\]](#page-30-1) [\[SWS\\_J1939Rm\\_00065\]](#page-38-1) [\[SWS\\_J1939Rm\\_00099\]](#page-40-4) [\[SWS\\_J1939Rm\\_00102\]](#page-41-6) [\[SWS\\_J1939Rm\\_00105\]](#page-44-1) [\[SWS\\_J1939Rm\\_00108\]](#page-47-1)

[\[SWS\\_J1939Rm\\_00127\]](#page-22-1) [\[SWS\\_J1939Rm\\_00128\]](#page-22-2) [\[SWS\\_J1939Rm\\_00129\]](#page-22-3)

**Requirement Description Satisfied by**

shall support timeout supervision for outgoing

requests

The J1939 Request Manager

The J1939 Request Manager shall route incoming requests and acknowledgements to connected channels

15 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-14-0"></span>**[SRS\_J1939\_-**

<span id="page-14-1"></span>**[SRS\_J1939\_-**

**00050]**

**00026]**

This chapter defines the behavior of the [J1939 Request Manager](#page-8-1). The API of the

On one side, the [J1939 Request Manager](#page-8-1) is responsible for routing incoming [RQST](#page-8-3) and [RQST2](#page-8-8) [PGs](#page-8-2) to the correct destination, and to provide an infrastructure for sending

On the other side, the [J1939 Request Manager](#page-8-1) also provides an infrastructure to send [RQST](#page-8-3) and [RQST2](#page-8-8) [PGs](#page-8-2), and to supervise timeout of the response(s), including but

The [J1939 Request Manager](#page-8-1) uses meta data items of type CAN\_ID\_32 of the received and transmitted [ACKM](#page-8-7) and [RQST](#page-8-3) [PGs](#page-8-2) to access the [source address](#page-8-23), the

**[SWS\_J1939Rm\_00119]** dMeta data items of type CAN\_ID\_32 contain the [source](#page-8-23)

**[SWS\_J1939Rm\_00120]** dMeta data items of type CAN\_ID\_32 contain the [destina-](#page-8-5)

**[SWS\_J1939Rm\_00121]** dMeta data items of type CAN\_ID\_32 contain the priority in the bits 2-4 of the first (most significant) byte, where bit 0 is the least significant bit of a

This section contains description of auxiliary functionality of the [J1939 Request](#page-8-1)

The [J1939 Request Manager](#page-8-1) is initialized via [J1939Rm\\_Init](#page-27-5), and de-initialized via [J1939Rm\\_DeInit](#page-27-6). Except for [J1939Rm\\_GetVersionInfo](#page-28-3) and [J1939Rm\\_Init](#page-27-5), the API functions of the [J1939 Request Manager](#page-8-1) may only be called after the mod-

<span id="page-15-4"></span>**[SWS\_J1939Rm\_00012]** dA call to [J1939Rm\\_Init](#page-27-5) initializes all internal variables and sets the [J1939 Request Manager](#page-8-1) to the initialized state.c*[\(SRS\\_J1939\\_00012\)](#page-13-1)*

16 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[destination address](#page-8-5), and the priority which are encoded in the CAN ID.

module is defined in chapter [8,](#page-25-0) while the configuration is defined in chapter [10.](#page-55-0)

<span id="page-15-0"></span>**7 Functional specification**

[address](#page-8-23) in the fourth (least significant) byte.c*()*

[tion address](#page-8-5) in the third byte.c*()*

<span id="page-15-2"></span>**7.2 Module Handling**

ule has been properly initialized.

<span id="page-15-1"></span>**7.1 Overview**

responding [ACKM](#page-8-7) [PGs](#page-8-2).

not limited to [ACKM](#page-8-7) [PGs](#page-8-2).

byte.c*()*

[Manager](#page-8-1).

<span id="page-15-3"></span>**7.2.1 Initialization**

<span id="page-16-4"></span>**[SWS\_J1939Rm\_00013]** dA call to [J1939Rm\\_DeInit](#page-27-6) sets the [J1939 Request](#page-8-1)

**[SWS\_J1939Rm\_00011]** dWhen [J1939Rm\\_Init](#page-27-5) is called in initialized state, the [J1939 Request Manager](#page-8-1) shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939Rm.J1939RM\\_E\\_REINIT](#page-23-4) if [DET](#page-8-19)

To be able to measure times, the [J1939 Request Manager](#page-8-1) is triggered cyclically via

**[SWS\_J1939Rm\_00072]** dThe [J1939 Request Manager](#page-8-1) shall use the [J1939Rm\\_-](#page-35-3)

In general, request handling is only active when the ECU is online (see [\[8,](#page-9-9) SWS SAE J1939 Network Management] for details). The exceptions to this rule are received and transmitted requests for the [AddressClaimed](#page-8-11) [PG](#page-8-2), which must be possible in all cases. The [J1939 Request Manager](#page-8-1) provides an API that is used by the BSW Mode

<span id="page-16-3"></span>**[SWS\_J1939Rm\_00073]** dDuring initialization via [J1939Rm\\_Init](#page-27-5), the [J1939 Re](#page-8-1)[quest Manager](#page-8-1) assumes the offline state for all nodes on all channels.c*[\(SRS\\_-](#page-13-1)*

**[SWS\_J1939Rm\_00014]** dA call to [J1939Rm\\_SetState](#page-28-4) sets the state of a node's

**[SWS\_J1939Rm\_00015]** dIn the offline state, the [J1939 Request Manager](#page-8-1) only processes requests for the [AddressClaimed](#page-8-11) [PG](#page-8-2), while timeout supervision and ac-

The [J1939 Request Manager](#page-8-1) receives request [PGs](#page-8-2) ([RQST](#page-8-3) and [RQST2](#page-8-8)) via [J1939Rm\\_RxIndication](#page-33-2) from the CAN Interface. The [J1939 Request Man](#page-8-1)[ager](#page-8-1) shall use the meta data item type CAN\_ID\_32 to be able to identify the sender,

**[SWS\_J1939Rm\_00122]** dThe [J1939 Request Manager](#page-8-1) shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-8-23), [destination ad-](#page-8-5)

17 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[Manager](#page-8-1) back to the uninitialized state.c*[\(SRS\\_J1939\\_00013\)](#page-13-2)*

reporting is enabled (see [J1939RmDevErrorDetect](#page-62-2)).c*()*

<span id="page-16-0"></span>**7.2.2 Timing Related Functionality**

[MainFunction](#page-35-3) for timing related purposes.c*()*

<span id="page-16-1"></span>**7.3 Communication State Handling**

Manager (BswM) to notify the J1939 communication state.

knowledgement handling are completely disabled.c*()*

the [destination address](#page-8-5), and the priority of the request.

[dress](#page-8-5), and priority of received request [PGs](#page-8-2).c*()*

the [J1939Rm\\_MainFunction](#page-35-3).

*[J1939\\_00012\)](#page-13-1)*

channel to online or offline.c*()*

<span id="page-16-2"></span>**7.4 Reception of Requests**

<span id="page-17-4"></span>**[SWS\_J1939Rm\_00007]** dThe [J1939 Request Manager](#page-8-1) shall only accept requests addressed to the whole network (global [DA](#page-8-5)), or to one of the configured ad-

Requests for the [AddressClaimed](#page-8-11) [PG](#page-8-2) ([AC](#page-8-11), [PGN](#page-8-4) = 0x0EE00) always go to the J1939 Network Management module. Requests for the DMx [PGs](#page-8-2) (DM01 to DM57) always go to the J1939 Diagnostic Communication Manager, the destination of these

Besides forwarding to the J1939 Network Management module, the J1939 Diagnostic Communication Manager, and [CDDs](#page-8-22), the [J1939 Request Manager](#page-8-1)

Forwarding to other [BSW](#page-8-13) modules is done via the generic callout function [User\\_Re](#page-37-4)[questIndication](#page-37-4). Forwarding to [SW-C](#page-8-20) uses a dedicated service port function with

<span id="page-17-2"></span>**[SWS\_J1939Rm\_00002]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-8-4) is configured via [J1939RmUserRequestPGN](#page-77-2) to trigger either the J1939 Diagnostic Communication Manager or a [CDD](#page-8-22), the [J1939 Request Manager](#page-8-1) shall call the corresponding

<span id="page-17-6"></span>**[SWS\_J1939Rm\_00116]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-8-4) is [AddressClaimed](#page-8-11) ([AC](#page-8-11), 0x0EE00), the [J1939 Request Manager](#page-8-1) shall call

<span id="page-17-3"></span>**[SWS\_J1939Rm\_00003]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-8-4) is configured via [J1939RmUserRequestPGN](#page-83-0) to be forwarded to the [RTE](#page-8-21), the [J1939 Request Man-](#page-8-1)

If COM is configured as destination for the request of a certain [PGN](#page-8-4), the [J1939 Re](#page-8-1)[quest Manager](#page-8-1) will prepare the [MetaData](#page-8-24), and request COM to send the [PDU](#page-8-14) with the [MetaData](#page-8-24) provided via Com\_TriggerIPDUSendWithMetaData. This sequence

<span id="page-17-5"></span>**[SWS\_J1939Rm\_00115]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-8-4) is configured via [J1939RmComIPduPGN](#page-87-0) to be handled via COM, and when the [extended identi](#page-8-10)[fier bytes](#page-8-10) of an [RQST2](#page-8-8) match the multiplexor values of a multiplexed message, the [J1939 Request Manager](#page-8-1) shall prepare the [MetaData](#page-8-24) from the given information

18 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[ager](#page-8-1) shall call the corresponding service port function.c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

can also forward requests to [SW-Cs](#page-8-20), and trigger COM to send requested [PGs](#page-8-2).

dresses of the ECU (see [J1939RmNmNodeRef](#page-74-1)).c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

and other [PGNs](#page-8-4) is configured via [J1939RmUserRequestPGN](#page-77-2).

the same signature as the [User\\_RequestIndication](#page-37-4).

[User\\_RequestIndication](#page-37-4).c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

J1939Nm\_RequestIndication.c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

<span id="page-17-1"></span>**7.4.2 Request Handling via COM**

is shown in Figure [9.3.](#page-52-2)

<span id="page-17-0"></span>**7.4.1 Request Forwarding**

and provide it to COM via Com\_TriggerIPDUSendWithMetaData together with the PduId of the transmitted COM [I-PDU](#page-8-14) referenced by [J1939RmComIPduRef](#page-88-1).c*[\(SRS\\_-](#page-13-3)*

The [J1939 Request Manager](#page-8-1) shall respond to requests for unknown [PGNs](#page-8-4) with a [NACK](#page-8-25), but only when the request was sent to a specific [destination address](#page-8-5).

<span id="page-18-2"></span>**[SWS\_J1939Rm\_00008]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of a request, and the requested [PGN](#page-8-4) or the requested [extended identifier bytes](#page-8-10) are not configured, and the [destina](#page-8-5)[tion address](#page-8-5) is not the broadcast address, the [J1939 Request Manager](#page-8-1) shall call PduR\_J1939RmTransmit to send a negative acknowledgement ([NACK](#page-8-25)).c*[\(SRS\\_-](#page-13-3)*

For unknown [PGNs](#page-8-4), the [J1939 Request Manager](#page-8-1) transmits a negative acknowledgement by itself (see section [7.4.3](#page-18-0) above). Modules that receive requests from the [J1939 Request Manager](#page-8-1) may use the API [J1939Rm\\_SendAck](#page-32-2) to transmit the acknowledgement variants defined by the J1939 standard (see section 5.4.4 in [\[2,](#page-9-3) SAE

The [Acknowledgement](#page-8-7) [PG](#page-8-2) is supposed to have a fixed [destination address](#page-8-5) (0xFF), configured via CanIfTxPduCanId in the CAN Interface. The [J1939 Re](#page-8-1)[quest Manager](#page-8-1) shall use the meta data item type CAN\_ID\_32 so that it can modify

<span id="page-18-3"></span>**[SWS\_J1939Rm\_00009]** dWhen a [BSW](#page-8-13) module, a [CDD](#page-8-22), or an [SW-C](#page-8-20) (via service port and [RTE](#page-8-21)) calls [J1939Rm\\_SendAck](#page-32-2), the [J1939 Request Manager](#page-8-1) shall call PduR\_J1939RmTransmit to send the required acknowledgement.c*[\(SRS\\_J1939\\_-](#page-13-4)*

**[SWS\_J1939Rm\_00123]** dThe [J1939 Request Manager](#page-8-1) shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-8-23) and priority of transmitted

There is only one [I-PDU](#page-8-14) available to send [Acknowledgement](#page-8-7) [PGs](#page-8-2). Still, it must be ensured, that no [Acknowledgement](#page-8-7) [PG](#page-8-2) is lost, even when a new transmission is initiated while this [I-PDU](#page-8-14) is already occupied by another transmission. To achieve this,

<span id="page-18-4"></span>**[SWS\_J1939Rm\_00018]** dTransmission requests for the [Acknowledgement](#page-8-7) [PG](#page-8-2) shall be queued when a previous transmission of this [PG](#page-8-2) is still pending. The size of this

19 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

the [J1939 Request Manager](#page-8-1) needs to queue [Acknowledgement](#page-8-7) [PGs](#page-8-2).

queue is determined by [J1939RmAckQueueSize](#page-66-1).c*[\(SRS\\_J1939\\_00017\)](#page-13-4)*

*[J1939\\_00014\)](#page-13-3)*

J1939-21]).

*[00017\)](#page-13-4)*

<span id="page-18-0"></span>**7.4.3 Request of Unknown PGNs**

*[J1939\\_00014,](#page-13-3) [SRS\\_J1939\\_00017\)](#page-13-4)*

the priority and [source address](#page-8-23).

[Acknowledgement](#page-8-7) [PGs](#page-8-2).c*()*

<span id="page-18-1"></span>**7.5 Transmission of Acknowledgements**

<span id="page-19-3"></span>**[SWS\_J1939Rm\_00019]** dThe [J1939 Request Manager](#page-8-1) shall use the [J1939Rm\\_-](#page-34-2) [TxConfirmation](#page-34-2) with result E\_OK of the associated [I-PDU](#page-8-14) to trigger transmission of

<span id="page-19-4"></span>**[SWS\_J1939Rm\_00020]** dIf the [J1939Rm\\_TxConfirmation](#page-34-2) is called with result E\_NOT\_OK, the [J1939 Request Manager](#page-8-1) shall flush the [Acknowledgement](#page-8-7) [PG](#page-8-2)

The acknowledgement type (Control byte), the [extended identifier bytes](#page-8-10), and the Address parameter of the [Acknowledgement](#page-8-7) [PG](#page-8-2) are set according to the arguments of the [J1939Rm\\_SendAck](#page-32-2) function. The [destination address](#page-8-5) is always

<span id="page-19-1"></span>**[SWS\_J1939Rm\_00126]** dWhen an acknowledgement is sent, it shall also be handled internally as if it was received via [J1939Rm\\_RxIndication](#page-33-2).c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

As stated in section [7.1,](#page-15-1) the [J1939 Request Manager](#page-8-1) also supports transmission of requests, reception of responding acknowledgements, and timeout supervision for

To trigger the transmission of a request, the [J1939 Request Manager](#page-8-1) provides the

The [J1939 Request Manager](#page-8-1) shall use the meta data item type CAN\_ID\_32 to be able to set the priority and the source and [destination address](#page-8-5) freely. The CAN Interface must be configured such that the [PDUF](#page-8-17) and data page bits are fixed, while

<span id="page-19-2"></span>**[SWS\_J1939Rm\_00016]** dWhen a [BSW](#page-8-13) module, a [CDD](#page-8-22), or an [SW-C](#page-8-20) (via service port and [RTE](#page-8-21)) calls [J1939Rm\\_SendRequest](#page-29-2), the [J1939 Request Manager](#page-8-1) shall call

**[SWS\_J1939Rm\_00117]** dWhen no [extended identifier bytes](#page-8-10) are provided with [J1939Rm\\_SendRequest](#page-29-2), J1939Rm shall send an [RQST](#page-8-3) [PG](#page-8-2). When one or more

<span id="page-19-5"></span>**[SWS\_J1939Rm\_00124]** dThe [J1939 Request Manager](#page-8-1) shall use a meta data item of type CAN\_ID\_32 to provide the [source address](#page-8-23), [destination address](#page-8-5),

There is only one [I-PDU](#page-8-14) available to send [Request](#page-8-3) [PGs](#page-8-2), and one for [Request2](#page-8-8) [PGs](#page-8-2). Still, it must be ensured that no request [PG](#page-8-2) is lost, even when a new transmission is initiated while this [I-PDU](#page-8-14) is already occupied by another transmission. To achieve this,

20 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

PduR\_J1939RmTransmit to send the request.c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

extended identifier bytes are provided, an [RQST2](#page-8-8) [PG](#page-8-2) shall be sent.c*()*

and priority of transmitted [Request](#page-8-3) and [Request2](#page-8-8) [PGs](#page-8-2).c*()*

the [J1939 Request Manager](#page-8-1) needs to queue request [PGs](#page-8-2).

pending [Acknowledgement](#page-8-7) [PGs](#page-8-2).c*[\(SRS\\_J1939\\_00017\)](#page-13-4)*

the global address, as defined in [\[2,](#page-9-3) SAE J1939-21].

<span id="page-19-0"></span>**7.6 Transmission of Requests**

the remaining bits of the CAN ID are variable.

API [J1939Rm\\_SendRequest](#page-29-2).

the responses.

queue.c*[\(SRS\\_J1939\\_00017\)](#page-13-4)*

<span id="page-20-2"></span>**[SWS\_J1939Rm\_00021]** dTransmission requests for the [Request](#page-8-3) [PG](#page-8-2) shall be queued when a previous transmission of this [PG](#page-8-2) is still pending. The size of this queue is

<span id="page-20-6"></span>**[SWS\_J1939Rm\_00118]** dTransmission requests for the [Request2](#page-8-8) [PG](#page-8-2) shall be queued when a previous transmission of this [PG](#page-8-2) is still pending. The size of this queue

<span id="page-20-3"></span>**[SWS\_J1939Rm\_00022]** dThe [J1939 Request Manager](#page-8-1) shall use the [J1939Rm\\_-](#page-34-2) [TxConfirmation](#page-34-2) with result E\_OK of the associated [I-PDU](#page-8-14) to trigger transmission of

<span id="page-20-4"></span>**[SWS\_J1939Rm\_00023]** dIf the [J1939Rm\\_TxConfirmation](#page-34-2) is called with result E\_NOT\_OK, the [J1939 Request Manager](#page-8-1) shall flush the corresponding request [PG](#page-8-2)

To be able to do timeout supervision, the [J1939 Request Manager](#page-8-1) needs to remember the initiator, the [destination address](#page-8-5), [extended identifier](#page-8-10)

<span id="page-20-7"></span>**[SWS\_J1939Rm\_00024]** dWhen [J1939Rm\\_SendRequest](#page-29-2) is called with the parameter checkTimeout set to TRUE and a [destination address](#page-8-5) that is not the broadcast address (0xFF), and timeout handling is enabled for the caller via [J1939RmUserTimeoutSupervision](#page-85-3): The [J1939 Request Manager](#page-8-1) shall store (separately for each node) the calling module's user ID, the [PGN](#page-8-4), [extended iden](#page-8-10)[tifier bytes](#page-8-10), the [source address](#page-8-23), and the [destination address](#page-8-5) of the re-

Finally, requests to the global address must also be handled internally as described in

<span id="page-20-5"></span>**[SWS\_J1939Rm\_00025]** dWhen a request is sent with the global [destination ad](#page-8-5)[dress](#page-8-5), it shall also be handled internally as if it was received via [J1939Rm\\_RxIndi-](#page-33-2)

The [J1939 Request Manager](#page-8-1) receives [Acknowledgement](#page-8-7) [PGs](#page-8-2) ([ACKM](#page-8-7)) via [J1939Rm\\_RxIndication](#page-33-2) from the CAN Interface. The [J1939 Request Manager](#page-8-1) shall use the meta data item type CAN\_ID\_32 to be able to identify the priority and the

**[SWS\_J1939Rm\_00125]** dThe [J1939 Request Manager](#page-8-1) shall use a meta data item of type CAN\_ID\_32 to determine the [source address](#page-8-23) and priority of received

<span id="page-20-1"></span>**[SWS\_J1939Rm\_00026]** dThe [J1939 Request Manager](#page-8-1) shall only accept acknowledgements where the AddressAcknowledged is set to one of the configured ad-

21 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

dresses of the ECU (see [J1939RmNmNodeRef](#page-74-1)).c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

determined by [J1939RmRequestQueueSize](#page-67-0).c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

is determined by [J1939RmRequestQueue2Size](#page-67-1).c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

pending [Request](#page-8-3) and [Request2](#page-8-8) [PGs](#page-8-2).c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

queue.c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

quest.c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

[cation](#page-33-2).c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

sender of the acknowledgement.

[Acknowledgement](#page-8-7) [PGs](#page-8-2).c*()*

<span id="page-20-0"></span>**7.7 Reception of Acknowledgements**

section [7.4.](#page-16-2)

[bytes](#page-8-10), and the [PGN](#page-8-4) of the request.

The scheduling of received [Acknowledgement](#page-8-7) [PGs](#page-8-2) is configured similarly to the Request [PG](#page-8-2), see section [7.4.1,](#page-17-0) but the destinations are restricted to [CDD](#page-8-22) and Application, because the J1939Nm and the J1939Dcm currently do not need to request any infor-

<span id="page-21-3"></span>**[SWS\_J1939Rm\_00066]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of an acknowledgement which matches a pending request (acknowledged [PGN](#page-8-4), [source address](#page-8-23), acknowledged address), the [J1939](#page-8-1) [Request Manager](#page-8-1) shall call the [User\\_AckIndication](#page-37-5) or the service port function

<span id="page-21-1"></span>**[SWS\_J1939Rm\_00027]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged [PGN](#page-8-4) is configured via [J1939RmUserAckPGN](#page-78-0) to trigger a [CDD](#page-8-22), the [J1939 Request Manager](#page-8-1) shall call the corresponding [User\\_AckIndi-](#page-37-5)

<span id="page-21-2"></span>**[SWS\_J1939Rm\_00028]** dWhen [J1939Rm\\_RxIndication](#page-33-2) is called by the PDU Router to indicate reception of an acknowledgement which does not match a pending request, and the acknowledged [PGN](#page-8-4) is configured via [J1939RmUserAckPGN](#page-82-0) to be forwarded to the [RTE](#page-8-21), the [J1939 Request Manager](#page-8-1) shall call the corresponding

The SAE J1939 specification [\[2,](#page-9-3) SAE J1939-21] defines a maximum delay of 200ms for the answer to a request. This delay is not supervised by the [J1939 Request](#page-8-1) [Manager](#page-8-1). On the other hand, the timeout of 1.25s for the reception of the answer to a request will be supervised by the [J1939 Request Manager](#page-8-1), if configured accordingly via [J1939RmUserTimeoutSupervision](#page-85-3). In that case, when the request is transmitted, the timer is started and the request data is stored as described in

<span id="page-21-4"></span>**[SWS\_J1939Rm\_00017]** dIf timeout supervision is enabled for the caller of [J1939Rm\\_SendRequest](#page-29-2) via [J1939RmUserTimeoutSupervision](#page-85-3), and the parameter checkTimeout is TRUE, and the [destination address](#page-8-5) is not the broadcast address (0xFF): The [J1939 Request Manager](#page-8-1) shall start timeout supervision.c*[\(SRS\\_-](#page-14-0)*

<span id="page-21-5"></span>**[SWS\_J1939Rm\_00029]** dWhen an acknowledgement matching the request is received, when a configured COM RxIPduCallout is triggered which matches the request, or when a [CDD](#page-8-22) or an application [SW-C](#page-8-20) calls [J1939Rm\\_CancelRequestTimeout](#page-31-0), the

<span id="page-21-6"></span>**[SWS\_J1939Rm\_00030]** dIf the timeout supervision for a request reaches 1.25s, the [J1939 Request Manager](#page-8-1) shall call the [User\\_RequestTimeoutIndication](#page-38-2) cor-

22 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

timeout supervision of the request is stopped.c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

corresponding to the stored user ID.c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

mation from other ECUs.

[cation](#page-37-5).c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

<span id="page-21-0"></span>**7.8 Timeout Supervision**

[\[SWS\\_J1939Rm\\_00024\]](#page-20-7).

*[J1939\\_00026\)](#page-14-0)*

service port function.c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

responding to the userId parameter of the initial [J1939Rm\\_SendRequest](#page-29-2).c*[\(SRS\\_-](#page-14-0)*

Depending on the configuration of J1939NmSharedAddressSpace and J1939NmExternalNodeGatewayedChannelRef referring to J1939NmChannels that reference the same ComMChannels as the [J1939RmChannel](#page-66-2)s, the [Re](#page-8-3)[quest](#page-8-3), [Request2](#page-8-8), and [Acknowledgement](#page-8-7) [PGs](#page-8-2) need to be routed from one

<span id="page-22-1"></span>**[SWS\_J1939Rm\_00127]** dIf [J1939RmGatewaySupport](#page-63-0) is enabled, and a [J1939RmChannel](#page-66-2) is linked to another [J1939RmChannel](#page-66-2) via a J1939NmSharedAddressSpace: All [Request](#page-8-3), [Request2](#page-8-8), and [Acknowledgement](#page-8-7) [PGs](#page-8-2) that are received on the first [J1939RmChannel](#page-66-2) shall be forwarded to the second

Note: The complete path between two [J1939RmChannel](#page-66-2)s linked via a

[J1939RmChannel](#page-66-2) → [J1939RmComMNetworkHandleRef](#page-68-1) → ComM-Channel ← J1939NmComMNetworkHandleRef ← J1939NmChannel ← J1939NmSharedChannelRef ← J1939NmSharedAddressSpace → J1939NmSharedChannelRef → J1939NmChannel →

<span id="page-22-2"></span>**[SWS\_J1939Rm\_00128]** dIf [J1939RmGatewaySupport](#page-63-0) is enabled, and a [J1939RmChannel](#page-66-2) is referenced by another [J1939RmChannel](#page-66-2) via a J1939NmExternalNodeGatewayedChannelRef: All [Request](#page-8-3), [Request2](#page-8-8), and [Acknowledgement](#page-8-7) [PGs](#page-8-2) that are received on the first [J1939RmChannel](#page-66-2) shall be

Note: The complete path between two [J1939RmChannel](#page-66-2)s linked via a

[J1939RmChannel](#page-66-2) → [J1939RmComMNetworkHandleRef](#page-68-1) → ComMChannel ← J1939NmComMNetworkHandleRef ← J1939NmChannel ← J1939NmExternalNodeGatewayedChannelRef ← J1939NmExternalNode → J1939NmExternalNodeChannelRef → J1939NmChannel

<span id="page-22-3"></span>**[SWS\_J1939Rm\_00129]** d[Request](#page-8-3) and [Request2](#page-8-8) [PGs](#page-8-2) shall only be forwarded if the [destination address](#page-8-5) of the [PG](#page-8-2) is the global address (0xFF) or a [destination](#page-8-5) [address](#page-8-5) that does not correspond to any J1939NmNodePreferredAddress referenced by a [J1939RmNode](#page-74-2) that references the [J1939RmChannel](#page-66-2) on which the [PG](#page-8-2) was

23 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

→ J1939NmComMNetworkHandleRef → ComMChannel ←

J1939NmComMNetworkHandleRef → ComMChannel ←

[J1939RmComMNetworkHandleRef](#page-68-1) ← [J1939RmChannel](#page-66-2)

J1939NmExternalNodeGatewayedChannelRef is:

[J1939RmComMNetworkHandleRef](#page-68-1) ← [J1939RmChannel](#page-66-2)

received.c*[\(SRS\\_J1939\\_00050\)](#page-14-1)*

forwarded to the second [J1939RmChannel](#page-66-2).c*[\(SRS\\_J1939\\_00050\)](#page-14-1)*

<span id="page-22-0"></span>**7.9 Routing of Requests and Acknowledgements**

*[J1939\\_00026\)](#page-14-0)*

[J1939RmChannel](#page-66-2) to another.

[J1939RmChannel](#page-66-2).c*[\(SRS\\_J1939\\_00050\)](#page-14-1)*

J1939NmSharedAddressSpace is:

<span id="page-23-4"></span>J1939RM\_E\_UNINIT 0x01

<span id="page-23-9"></span><span id="page-23-5"></span>J1939RM\_E\_INIT\_FAILED 0x03

<span id="page-23-7"></span><span id="page-23-6"></span>J1939RM\_E\_INVALID\_NETWORK\_ID 0x12

<span id="page-23-14"></span><span id="page-23-13"></span><span id="page-23-11"></span><span id="page-23-10"></span>J1939RM\_E\_INVALID\_STATE 0x13

<span id="page-23-17"></span><span id="page-23-16"></span><span id="page-23-15"></span><span id="page-23-12"></span><span id="page-23-8"></span>J1939RM\_E\_INVALID\_EXTID\_INFO 0x1b

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[4,](#page-9-5) SWS BSW General] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types

Based on this foundation, this section specifies particular errors arranged in the re-

*Type of error Related error code Error value*

The Init API was called twice J1939RM\_E\_REINIT 0x02

An API service was called with a NULL pointer J1939RM\_E\_PARAM\_POINTER 0x10 An API service was called with a wrong ID J1939RM\_E\_INVALID\_PDU\_SDU\_ID 0x11

An API was called with an illegal user ID J1939RM\_E\_INVALID\_USER 0x14 An API was called with an unknown or illegal PGN J1939RM\_E\_INVALID\_PGN 0x15 An API was called with an illegal priority J1939RM\_E\_INVALID\_PRIO 0x16 An API was called with an illegal node address J1939RM\_E\_INVALID\_ADDRESS 0x17 An API was called with an illegal Boolean option J1939RM\_E\_INVALID\_OPTION 0x18 An API was called with an illegal AckCode J1939RM\_E\_INVALID\_ACK\_CODE 0x19 An API was called with an illegal node ID J1939RM\_E\_INVALID\_NODE\_ID 0x1a

24 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-23-0"></span>**7.10 Error Classification**

which may occur in [BSW](#page-8-13) modules.

spective subsections below.

<span id="page-23-1"></span>**7.10.1 Development Errors**

**[SWS\_J1939Rm\_00031]** d

An API was called while the module was

J1939Rm\_Init was called with an invalid

An API service was called with wrong network

The API J1939Rm\_SetState was called with a

An API was called with invalid extended identifier

Runtime errors have not yet been classified.

<span id="page-23-2"></span>**7.10.2 Runtime Errors**

<span id="page-23-3"></span>**7.10.3 Transient Faults**

There are no transient faults.

uninitialized

handle

bytes

c*()*

wrong state

configuration pointer

<span id="page-24-0"></span>**7.10.4 Production Errors**

There are no production errors.

<span id="page-24-1"></span>**7.10.5 Extended Production Errors**

There are no extended production errors.

25 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

The [J1939 Request Manager](#page-8-1) performs parameter checks for all called APIs. It reports the development error [J1939Rm.J1939RM\\_E\\_PARAM\\_POINTER](#page-23-5) when a call provides a NULL pointer, [J1939Rm.J1939RM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-23-6) when a check of a [PDU](#page-8-14) ID fails, [J1939Rm.J1939RM\\_E\\_INVALID\\_NETWORK\\_ID](#page-23-7) when a check of a network handle fails, and [J1939Rm.J1939RM\\_E\\_INVALID\\_NODE\\_ID](#page-23-8) when a

[J1939Rm.J1939RM\\_E\\_PARAM\\_POINTER](#page-23-5) shall be reported as specified in [\[4,](#page-9-5) SWS

<span id="page-25-3"></span>**[SWS\_J1939Rm\_00033]** dIf [DET](#page-8-19) reporting is enabled via [J1939RmDevErrorDetect](#page-62-2), the [J1939 Request Manager](#page-8-1) shall check PduIdType parameters ([PDU](#page-8-14) IDs) of its API functions against the configured IDs, and shall report the development error [J1939Rm.J1939RM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-23-6) when an unknown ID is provided by

**[SWS\_J1939Rm\_00041]** dIf [DET](#page-8-19) reporting is enabled via [J1939RmDevErrorDetect](#page-62-2), the [J1939 Request Manager](#page-8-1) shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of ComM, and shall report the development error [J1939Rm.J1939RM\\_E\\_INVALID\\_NETWORK\\_ID](#page-23-7)

**[SWS\_J1939Rm\_00096]** dIf [DET](#page-8-19) reporting is enabled via [J1939RmDevErrorDetect](#page-62-2), the [J1939 Request Manager](#page-8-1) shall check node handle parameters of its API functions against the node handles of J1939Nm referenced via [J1939RmNmNodeRef](#page-74-1), and shall report the development error [J1939Rm.J1939RM\\_E\\_INVALID\\_NODE\\_ID](#page-23-8) when

In this section, all types used by the [J1939 Request Manager](#page-8-1) are listed together

5

26 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

<span id="page-25-0"></span>**8 API specification**

check of a node handle fails.

the call.c*()*

<span id="page-25-1"></span>**8.1 API Parameter Checking**

BSW General] by [SWS\_BSW\_00212].

when an unknown handle is provided by the call.c*()*

an unknown handle is provided by the call.c*()*

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-25-2"></span>**8.2 Imported types**

with the defining module:

ComStack\_Types

**[SWS\_J1939Rm\_00035]** d

4

The types that are declared in ComStack\_Types.h are defined in [\[18,](#page-10-1) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[19,](#page-10-2)

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

c*()*

SWS Standard Types].

<span id="page-26-0"></span>**8.3 Type definitions**

**[SWS\_J1939Rm\_00036]** d

*Kind* Structure

*Available via* J1939Rm.h

<span id="page-26-2"></span>**8.3.2 J1939Rm\_StateType**

**[SWS\_J1939Rm\_00049]** d

*Kind* Enumeration

*Available via* J1939Rm.h

*Name* J1939Rm\_StateType

*Elements*

c*()*

c*()*

<span id="page-26-1"></span>**8.3.1 J1939Rm\_ConfigType**

*Name* J1939Rm\_ConfigType

implementation specific *Type* –

Manager.

*Comment* –

*Description* This is the base type for the configuration of the J1939 Request Manager.

*Range* J1939RM\_STATE\_OFFLINE 0x00 Only Request for AC

*Description* This type represents the communication state of the J1939 Request Manager.

A pointer to an instance of this structure will be used in the initialization of the J1939 Request

The content of this structure is defined in chapter 10 Configuration specification.

J1939RM\_STATE\_ONLINE 0x01 Normal communication

27 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-27-0"></span>**8.4 Function definitions**

<span id="page-27-1"></span>**8.4.1 J1939Rm\_Init**

<span id="page-27-3"></span>**[SWS\_J1939Rm\_00037]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00012\)](#page-13-1)*

*Available via* J1939Rm.h

See section [7.2.1](#page-15-3) for details.

<span id="page-27-2"></span>**8.4.2 J1939Rm\_DeInit**

<span id="page-27-4"></span>**[SWS\_J1939Rm\_00038]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

See section [8.1](#page-25-1) for parameter checks.

General] by [SWS\_BSW\_00050].

*Service Name* J1939Rm\_DeInit

*Syntax* void J1939Rm\_DeInit **(**

<span id="page-27-6"></span>void **)**

*Service Name* J1939Rm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void J1939Rm\_Init **(**

**)**

This is a list of functions provided for upper layer modules.

<span id="page-27-5"></span>const J1939Rm\_ConfigType**\*** configPtr

[J1939Rm.J1939RM\\_E\\_INIT\\_FAILED](#page-23-9) shall be reported as specified in [\[4,](#page-9-5) SWS BSW

5

28 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Request Manager.

4

*Description* This function resets the J1939 Request Manager to the uninitialized state.

<span id="page-28-3"></span>Std\_VersionInfoType**\*** versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

See section 8.3.4 "Get Version Information" of [\[4,](#page-9-5) SWS BSW General] for details. The module ID of the [J1939 Request Manager](#page-8-1) is defined in [\[20,](#page-10-3) TR BSW Module List].

<span id="page-28-4"></span>5

29 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00013\)](#page-13-2)*

*Available via* J1939Rm.h

See section [7.2.1](#page-15-3) for details.

<span id="page-28-2"></span>**[SWS\_J1939Rm\_00039]** d

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(SRS\\_BSW\\_00407\)](#page-13-7)*

*Available via* J1939Rm.h

<span id="page-28-1"></span>**8.4.4 J1939Rm\_SetState**

**[SWS\_J1939Rm\_00048]** d

See section [8.1](#page-25-1) for parameter checks.

*Service Name* J1939Rm\_SetState

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-28-0"></span>**8.4.3 J1939Rm\_GetVersionInfo**

*Service Name* J1939Rm\_GetVersionInfo

**)**

*Syntax* void J1939Rm\_GetVersionInfo **(**

*Description* Returns the version information of this module.

E\_NOT\_OK: Communication state was not changed due to wrong value in NewState or wrong initialization state of the module.

4

channel Channel for which the state shall be changed. node Node for which the state shall be changed.

<span id="page-29-3"></span>newState New state the J1939Rm shall enter, see definition of J1939Rm\_ StateType for available states.

*Syntax* Std\_ReturnType J1939Rm\_SetState **(**

**)**

online.

[J1939RM\\_E\\_INVALID\\_STATE](#page-23-10) shall be reported.c*()*

*Syntax* Std\_ReturnType J1939Rm\_SendRequest **(** uint8 userId,

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

<span id="page-29-0"></span>**8.4.5 J1939Rm\_SendRequest**

*Service Name* J1939Rm\_SendRequest

<span id="page-29-4"></span>**)**

<span id="page-29-1"></span>**[SWS\_J1939Rm\_00054]** d

*Service ID [hex]* 0x07

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (in)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

uint8 node,

NetworkHandleType channel,

J1939Rm\_StateType newState

*Return value* Std\_ReturnType E\_OK: New communication state was set

*Description* Changes the communication state of J1939Rm to offline (only Request for AC supported) or

**[SWS\_J1939Rm\_00040]** dThe [J1939 Request Manager](#page-8-1) shall reject the state change by returning E\_NOT\_OK when the [newState](#page-29-3) is not in the valid range. If [DET](#page-8-19) is enabled via [J1939RmDevErrorDetect](#page-62-2), the development error [J1939Rm.-](#page-23-10)

See section [7.2.1](#page-15-3) for error handling and section [8.1](#page-25-1) for parameter checks.

<span id="page-29-2"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 destAddress, uint8 priority, boolean checkTimeout

*Parameters (in)* userId Identification of the calling module.

const J1939Rm\_ExtIdInfoType**\*** extIdInfo,

5

30 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

4

<span id="page-30-2"></span>requestedPgn PGN of the requested PG.

<span id="page-30-5"></span><span id="page-30-4"></span>priority Priority of the Request PG.

**[SWS\_J1939Rm\_00074]** dThe [J1939Rm\\_SendRequest](#page-29-2) API function shall only be

**[SWS\_J1939Rm\_00067]** dThe [J1939 Request Manager](#page-8-1) shall reject transmission of a request by returning E\_NOT\_OK when the [requestedPgn](#page-30-2), the [extIdType](#page-49-3) element within the [extIdInfo](#page-30-3), the [destAddress](#page-30-4), or the [priority](#page-30-5) are not in the valid range, or when the [userId](#page-29-4) is not one of the configured user IDs (see [J1939RmUserId](#page-78-1)), or when [checkTimeout](#page-30-6) is true but timeout handling is disabled for the calling module (see [J1939RmUserTimeoutSupervision](#page-81-1)). If [DET](#page-8-19) is enabled via [J1939RmDevErrorDetect](#page-62-2), the corresponding development error shall be reported: [J1939Rm.J1939RM\\_E\\_INVALID\\_USER](#page-23-11) for [userId](#page-29-4), [J1939Rm.J1939RM\\_E\\_IN-](#page-23-12)[VALID\\_EXTID\\_INFO](#page-23-12) for [extIdInfo](#page-30-3), [J1939Rm.J1939RM\\_E\\_INVALID\\_PGN](#page-23-13) for [re](#page-30-2)[questedPgn](#page-30-2), [J1939Rm.J1939RM\\_E\\_INVALID\\_PRIO](#page-23-14) for [priority](#page-30-5), [J1939Rm.-](#page-23-15) [J1939RM\\_E\\_INVALID\\_ADDRESS](#page-23-15) for [destAddress](#page-30-4), and [J1939Rm.J1939RM\\_E\\_-](#page-23-16)

**[SWS\_J1939Rm\_00068]** dThe [J1939 Request Manager](#page-8-1) shall reject transmission of a request by returning E\_NOT\_OK when another request is pending and the request

See section [7.2.1](#page-15-3) for further error handling and section [8.1](#page-25-1) for further parameter

31 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Return value* Std\_ReturnType E\_OK: Transmission request is accepted

available if [J1939RmUserSendRequest](#page-80-0) is set for at least one user.c*()*

*Description* Requests transmission of a Request or Request2 PG.

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

See section [7.6](#page-19-0) for details.

queue is full.c*()*

checks.

[INVALID\\_OPTION](#page-23-16) for [checkTimeout](#page-30-6).c*()*

<span id="page-30-0"></span>**8.4.6 J1939Rm\_CancelRequestTimeout**

<span id="page-30-1"></span>**[SWS\_J1939Rm\_00055]** d

channel Channel on which the request shall be sent.

<span id="page-30-3"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided. destAddress Address of the destination node or 0xFF for broadcast.

<span id="page-30-6"></span>checkTimeout TRUE: Timeout supervision will be performed FALSE: No timeout supervision will be started

E\_NOT\_OK: Transmission request is not accepted

*Service Name* J1939Rm\_CancelRequestTimeout

**)**

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

See section [7.8](#page-21-0) for details.

user.c*()*

[dress](#page-31-3).c*()*

checks.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType J1939Rm\_CancelRequestTimeout **(** uint8 userId,

uint8 destAddress

<span id="page-31-0"></span>NetworkHandleType channel, uint32 requestedPgn,

const J1939Rm\_ExtIdInfoType**\*** extIdInfo,

<span id="page-31-4"></span>userId Identification of the calling module. channel Channel on which the request was sent.

<span id="page-31-2"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided.

E\_NOT\_OK: Cancellation of request timeout was not successful

<span id="page-31-3"></span>destAddress Address of the destination node or 0xFF for broadcast.

<span id="page-31-1"></span>requestedPgn PGN of the requested PG.

*Return value* Std\_ReturnType E\_OK: Cancellation of request timeout was successful

not requested, this call has no effect.

*Description* Cancels timeout monitoring of a request. If the request is not active, or timeout monitoring was

**[SWS\_J1939Rm\_00075]** dThe [J1939Rm\\_CancelRequestTimeout](#page-31-0) API function shall only be available if [J1939RmUserTimeoutSupervision](#page-81-1) is set for at least one

**[SWS\_J1939Rm\_00069]** dThe [J1939 Request Manager](#page-8-1) shall ignore the timeout cancellation request when the [requestedPgn](#page-31-1), the [extIdType](#page-49-3) element within the [extIdInfo](#page-31-2), or the [destAddress](#page-31-3) are not in the valid range, or when the [userId](#page-31-4) is not one of the configured user IDs (see [J1939RmUserId](#page-78-1)), or if no suitable entry can be found in the list of pending requests. If [DET](#page-8-19) is enabled via [J1939RmDevErrorDetect](#page-62-2), the corresponding development error shall be reported: [J1939Rm.J1939RM\\_E\\_INVALID\\_USER](#page-23-11) for [userId](#page-31-4), [J1939Rm.J1939RM\\_-](#page-23-13) [E\\_INVALID\\_PGN](#page-23-13) for [requestedPgn](#page-31-1), [J1939Rm.J1939RM\\_E\\_INVALID\\_EXTID\\_-](#page-23-12) [INFO](#page-23-12) for [extIdInfo](#page-31-2), and [J1939Rm.J1939RM\\_E\\_INVALID\\_ADDRESS](#page-23-15) for [destAd-](#page-31-3)

See section [7.2.1](#page-15-3) for further error handling and section [8.1](#page-25-1) for further parameter

32 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-32-0"></span>**8.4.7 J1939Rm\_SendAck**

<span id="page-32-1"></span>**[SWS\_J1939Rm\_00056]** d

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Rm.h

c*[\(SRS\\_J1939\\_00017\)](#page-13-4)*

See section [7.5](#page-18-1) for details.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* J1939Rm\_SendAck

*Syntax* Std\_ReturnType J1939Rm\_SendAck **(** uint8 userId,

**)**

uint32 ackPgn,

<span id="page-32-2"></span>NetworkHandleType channel,

J1939Rm\_AckCode ackCode, uint8 ackAddress, uint8 priority, boolean broadcast

const J1939Rm\_ExtIdInfoType**\*** extIdInfo,

<span id="page-32-7"></span>userId Identification of the calling module.

<span id="page-32-3"></span>ackPgn Acknowledged PGN.

*Return value* Std\_ReturnType E\_OK: Transmission request is accepted

*Description* Requests transmission of an Acknowledgement PG.

able if [J1939RmUserSendAck](#page-80-1) is set for at least one user.c*()*

channel Channel on which the acknowledgement shall be sent.

<span id="page-32-8"></span><span id="page-32-5"></span>for available codes. ackAddress Address of the node that sent the request. priority Priority of the Acknowledgement PG.

request.

**[SWS\_J1939Rm\_00076]** dThe [J1939Rm\\_SendAck](#page-32-2) API function shall only be avail-

**[SWS\_J1939Rm\_00070]** dThe [J1939 Request Manager](#page-8-1) shall reject transmission of an acknowledgement by returning E\_NOT\_OK when the [ackPgn](#page-32-3), the [extId-](#page-49-3)[Type](#page-49-3) element within the [extIdInfo](#page-32-4), the [ackAddress](#page-32-5), or the [priority](#page-32-6) are not in the valid range, or when the [userId](#page-32-7) is not one of the configured user IDs (see [J1939RmUserId](#page-78-1)). If [DET](#page-8-19) is enabled via [J1939RmDevErrorDetect](#page-62-2), the corresponding development error shall be reported: [J1939Rm.J1939RM\\_E\\_INVALID\\_-](#page-23-11) [USER](#page-23-11) for [userId](#page-32-7), [J1939Rm.J1939RM\\_E\\_INVALID\\_EXTID\\_INFO](#page-23-12) for [extId-](#page-32-4)[Info](#page-32-4), [J1939Rm.J1939RM\\_E\\_INVALID\\_PGN](#page-23-13) for [ackPgn](#page-32-3), [J1939Rm.J1939RM\\_E\\_-](#page-23-17)

33 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-32-6"></span>broadcast Indicates whether the ACKM is a response to a broadcast

E\_NOT\_OK: Transmission request is not accepted

<span id="page-32-4"></span>extIdInfo Extended identifier bytes. J1939RM\_EXTID\_NONE is assumed if a NULL pointer is provided. ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

[INVALID\\_ACK\\_CODE](#page-23-17) for [ackCode](#page-32-8), [J1939Rm.J1939RM\\_E\\_INVALID\\_ADDRESS](#page-23-15) for

**[SWS\_J1939Rm\_00071]** dThe [J1939 Request Manager](#page-8-1) shall reject transmission of an acknowledgement by returning E\_NOT\_OK when another acknowledgement is

See section [7.2.1](#page-15-3) for further error handling and section [8.1](#page-25-1) for further parameter

[ackAddress](#page-32-5), and [J1939Rm.J1939RM\\_E\\_INVALID\\_PRIO](#page-23-14) for [priority](#page-32-6).c*()*

pending and the acknowledgement queue is full.c*()*

This is a list of functions provided for other modules.

<span id="page-33-0"></span>**8.5 Callback notifications**

<span id="page-33-1"></span>**8.5.1 J1939Rm\_RxIndication**

*Service Name* J1939Rm\_RxIndication

*Syntax* void J1939Rm\_RxIndication **(**

**)**

<span id="page-33-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType**\*** PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

[J1939RmUserRequestIndication](#page-79-0) is set for at least one user.c*()*

See section [7.2.1](#page-15-3) for error handling and section [8.1](#page-25-1) for parameter checks.

**[SWS\_J1939Rm\_00080]** dThe [J1939Rm\\_RxIndication](#page-33-2) call back function shall only be available if [J1939RmUserAckIndication](#page-78-2) or

34 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

**[SWS\_J1939Rm\_00058]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Available via* J1939Rm.h

See sections [7.4](#page-16-2) and [7.7](#page-20-0) for details.

*Sync/Async* Synchronous

checks.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

PduInfoPtr Length (SduLength) of the received ComIPdu and a pointer to the data of the ComIPdu (SduDataPtr).

5

35 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**[SWS\_J1939Rm\_00081]** dThe [J1939Rm\\_TxConfirmation](#page-34-2) call back function shall only be available if [J1939RmUserSendAck](#page-80-1) or [J1939RmUserSendRequest](#page-80-0) is set for

See section [7.2.1](#page-15-3) for error handling and section [8.1](#page-25-1) for parameter checks.

<span id="page-34-3"></span>const PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* PduId ID of the received ComIPdu.

<span id="page-34-0"></span>**8.5.2 J1939Rm\_TxConfirmation**

*Service Name* J1939Rm\_TxConfirmation

**)**

*Syntax* void J1939Rm\_TxConfirmation **(**

<span id="page-34-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

**[SWS\_J1939Rm\_00059]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Rm.h

See sections [7.5](#page-18-1) and [7.6](#page-19-0) for details.

**[SWS\_J1939Rm\_00062]** d

*Service ID [hex]* 0x28

*Parameters (inout)* None

*Sync/Async* Synchronous

<span id="page-34-1"></span>**8.5.3 J1939Rm\_CheckReceivedComIPdu**

*Service Name* J1939Rm\_CheckReceivedComIPdu

**)**

*Syntax* boolean J1939Rm\_CheckReceivedComIPdu **(** PduIdType PduId,

at least one user.c*()*

c*()*

*Sync/Async* Synchronous

4

**[SWS\_J1939Rm\_00079]** dThe [J1939Rm\\_CheckReceivedComIPdu](#page-34-3) call back function shall only be available if [J1939RmUserTimeoutSupervision](#page-81-1) is set for at least

See section [7.2.1](#page-15-3) for error handling and section [8.1](#page-25-1) for parameter checks.

*Description* Main function of the J1939 Request Manager. Used for scheduling purposes and timeout

**[SWS\_J1939Rm\_00043]** dThe frequency of invocations of [J1939Rm\\_MainFunction](#page-35-3) is determined by the configuration parameter [J1939RmMainFunctionPeriod](#page-63-1).c*()*

36 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

In this section, all interfaces required from other modules are listed.

This function is directly called by Basic Software Scheduler (SchM).

the SendRequest service operation, a request timeout for this request is stopped.

*Return value* boolean Shall be always true to ensure the ComIPdu is received. *Description* Reports a received ComIPdu. If this ComIPdu was requested via J1939Rm\_SendRequest or

*Parameters (out)* None

See section [7.8](#page-21-0) for details.

<span id="page-35-0"></span>**8.6 Scheduled functions**

<span id="page-35-1"></span>**8.6.1 J1939Rm\_MainFunction**

*Service Name* J1939Rm\_MainFunction

*Available via* SchM\_J1939Rm.h

<span id="page-35-2"></span>**8.7 Expected interfaces**

*Syntax* void J1939Rm\_MainFunction **(** void **)**

<span id="page-35-3"></span>supervision.

**[SWS\_J1939Rm\_00042]** d

*Service ID [hex]* 0x04

c*()*

c*()*

one user.c*()*

*Available via* J1939Rm\_Com.h

the AUTOSAR COM module updates its internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured Meta DataType of this I-PDU. Then the I-PDU is triggered

for transmission.

This section defines all interfaces that are required to fulfill the core functionality of the

This section defines all interfaces that are required to fulfill an optional functionality of

Com\_TriggerIPDUSendWithMetaData Com.h By a call to Com\_TriggerIPDUSendWithMetaData

J1939Dcm\_RequestIndication J1939Dcm.h Indicates reception of a Request or Request2 PG. J1939Nm\_RequestIndication J1939Nm.h Indicates reception of a Request or Request2 PG.

**[SWS\_J1939Rm\_00082]** dThe Com\_TriggerIPDUSendWithMetaData function is

**[SWS\_J1939Rm\_00083]** dThe J1939Dcm\_RequestIndication function is only re-

**[SWS\_J1939Rm\_00084]** dThe J1939Nm\_RequestIndication function is only re-

In this section, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of interfaces

37 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

only required if at least one J1939RmComUser is configured.c*()*

quired if at least one J1939RmDcmUser is configured.c*()*

quired if at least one J1939RmNmUser is configured.c*()*

<span id="page-36-2"></span>**8.7.3 Configurable interfaces**

is not fixed because they are configurable.

PduR\_J1939RmTransmit PduR\_J1939Rm.h Requests transmission of a PDU.

<span id="page-36-0"></span>**8.7.1 Mandatory interfaces**

**[SWS\_J1939Rm\_00044]** d

<span id="page-36-1"></span>**8.7.2 Optional interfaces**

**[SWS\_J1939Rm\_00045]** d

module.

c*()*

c*()*

the module.

<span id="page-37-0"></span>**8.7.3.1 <User>\_RequestIndication**

*Service Name* < User >\_RequestIndication

**)**

*Syntax* void < User >\_RequestIndication **(** uint8 node,

*Description* Indicates reception of a Request or Request2 PG.

<span id="page-37-4"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

const J1939Rm\_ExtIdInfoType**\*** extIdInfo,

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

**[SWS\_J1939Rm\_00085]** dThe configured [User\\_RequestIndication](#page-37-4) function shall be available for each user that has [J1939RmUserRequestIndication](#page-79-0) enabled.c*()*

<span id="page-37-5"></span>5

38 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

node Node by which the request was received. channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

<span id="page-37-2"></span>**[SWS\_J1939Rm\_00063]** d

*Service ID [hex]* 0x47

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

See section [7.4](#page-16-2) for details.

<span id="page-37-3"></span>**[SWS\_J1939Rm\_00064]** d

<span id="page-37-1"></span>**8.7.3.2 <User>\_AckIndication**

*Service Name* < User >\_AckIndication

*Available via* configurable

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

node Node by which the acknowledgement was received. channel Channel on which the acknowledgement was received.

for available codes.

priority Priority of the Acknowledgement PG.

**[SWS\_J1939Rm\_00086]** dThe configured [User\\_AckIndication](#page-37-5) function shall be

available for each user that has [J1939RmUserAckIndication](#page-78-2) enabled.c*()*

sourceAddress Address of the node that sent the Acknowledgement PG.

ackCode Type of acknowledgement, see definition of J1939Rm\_AckCode

const J1939Rm\_ExtIdInfoType**\*** extIdInfo,

ackPgn Acknowledged PGN. extIdInfo Extended identifier bytes.

ackAddress Address of this node.

*Syntax* void < User >\_AckIndication **(**

**)**

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

See section [7.7](#page-20-0) for details.

<span id="page-38-1"></span>**[SWS\_J1939Rm\_00065]** d

*Service ID [hex]* 0x4e

*Available via* configurable

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

uint8 node,

*Description* Indicates reception of an Acknowledgement PG.

<span id="page-38-0"></span>**8.7.3.3 <User>\_RequestTimeoutIndication**

*Service Name* < User >\_RequestTimeoutIndication

**)**

*Syntax* void < User >\_RequestTimeoutIndication **(** uint8 node,

uint8 destAddress

NetworkHandleType channel, uint32 requestedPgn,

const J1939Rm\_ExtIdInfoType**\*** extIdInfo,

<span id="page-38-2"></span>5

39 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

uint32 ackPgn,

NetworkHandleType channel,

J1939Rm\_AckCode ackCode, uint8 ackAddress, uint8 sourceAddress, uint8 priority

4

node Node by which the request was sent. channel Channel on which the request was sent.

**[SWS\_J1939Rm\_00087]** dThe configured [User\\_RequestTime](#page-38-2)[outIndication](#page-38-2) function shall be available for each user that has

This section defines the client server interfaces and the derived service ports used by

These service ports provide API functions of the [J1939Rm](#page-8-1) to the application [SWCs](#page-8-20).

Please note: All three ports use a port defined argument value to provide the userId

5

40 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

[J1939Rm](#page-8-1) to communicate with application software components ([SWCs](#page-8-20)).

destAddress Address of the destination node or 0xFF for broadcast.

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

*Description* Indicates timeout of a request triggered with the same parameters.

[J1939RmUserTimeoutSupervision](#page-81-1) enabled.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

See section [7.8](#page-21-0) for details.

<span id="page-39-0"></span>**8.8 Service Interfaces**

<span id="page-39-1"></span>**8.8.1 Provided Service Ports**

<span id="page-39-2"></span>**8.8.1.1 J1939Rm\_SendAck**

*Name* J1939Rm\_SendAck\_{user}

<span id="page-39-3"></span>**[SWS\_J1939Rm\_00098]** d

*Description* –

argument of the corresponding [BSW](#page-8-13) interfaces.

*Kind* ProvidedPort *Interface* [AppSendAck](#page-42-2)

*Available via* configurable

*Parameters (in)*

4

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

*Argument Value(s) Value* {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser/J1939Rm RteUser/J1939RmUserId.value)}

These service ports provide call back functions of the J1939Rm to the application

41 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

*Port Defined Type* uint8

<span id="page-40-0"></span>**8.8.1.2 J1939Rm\_SendRequest**

*Name* J1939Rm\_SendRequest\_{user}

<span id="page-40-1"></span>**8.8.1.3 J1939Rm\_CancelRequestTimeout**

*Name* J1939Rm\_CancelRequestTimeout\_{user}

*Port Defined Type* uint8

*Kind* ProvidedPort *Interface* [AppCancelRequestTimeout](#page-44-2)

*Port Defined Type* uint8

*Kind* ProvidedPort *Interface* [AppSendRequest](#page-43-2)

<span id="page-40-3"></span>**[SWS\_J1939Rm\_00097]** d

*Description* –

c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

<span id="page-40-4"></span>**[SWS\_J1939Rm\_00099]** d

*Description* –

c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

[SWCs](#page-8-20).

<span id="page-40-2"></span>**8.8.2 Required Service Ports**

c*[\(SRS\\_J1939\\_00017\)](#page-13-4)*

<span id="page-41-0"></span>**8.8.2.1 J1939Rm\_AckIndication**

*Name* J1939Rm\_AckIndication\_{user}

<span id="page-41-1"></span>**8.8.2.2 J1939Rm\_RequestIndication**

*Name* J1939Rm\_RequestIndication\_{user}

<span id="page-41-2"></span>**8.8.2.3 J1939Rm\_RequestTimeoutIndication**

*Name* J1939Rm\_RequestTimeoutIndication\_{user}

*Kind* RequiredPort *Interface* [AppAckIndication](#page-45-2)

*Kind* RequiredPort *Interface* [AppRequestIndication](#page-46-2)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

*Kind* RequiredPort *Interface* [AppRequestTimeoutIndication](#page-47-2)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

This section lists the client-server interfaces used by the ports provided and required

42 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

user = {ecuc(J1939Rm/J1939RmConfigSet/J1939RmNode/J1939RmUser.SHORT-NAME)}

<span id="page-41-5"></span>**[SWS\_J1939Rm\_00101]** d

*Description* –

c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

<span id="page-41-4"></span>**[SWS\_J1939Rm\_00100]** d

*Description* –

c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

<span id="page-41-6"></span>**[SWS\_J1939Rm\_00102]** d

*Description* –

c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

<span id="page-41-3"></span>**8.8.3 Client-Server Interfaces**

by the [J1939 Request Manager](#page-8-1).

Please note: The availability of these interfaces depends on the configuration of the [J1939 Request Manager](#page-8-1). The relevant parameters of the [J1939 Request Man-](#page-8-1)

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckTransmission)} == true

<span id="page-42-4"></span><span id="page-42-3"></span><span id="page-42-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the acknowledgement shall be sent.

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for available

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* [J1939Rm\\_ExtIdInfoType](#page-49-4)

*Type* [J1939Rm\\_AckCode](#page-49-5)

codes.

*Comment* Address of the node that sent the request.

5

43 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Comment* Requests transmission of an Acknowledgement PG.

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN *Comment* – *Variation* –

*Direction* IN

*Variation* – ackAddress

*Variation* –

*Type* uint8

priority

*Type* uint8 *Direction* IN

*Type* uint32 *Direction* IN

channel

ackPgn

extIdInfo

ackCode

[ager](#page-8-1) configuration are listed as "Variation" of the operations.

<span id="page-42-0"></span>**8.8.3.1 AppSendAck**

*Comment* – *IsService* true

<span id="page-42-1"></span>**[SWS\_J1939Rm\_00103]** d

*Name* AppSendAck

*Operation* SendAck

*Variation* –

*Parameters*

4

*Comment* Indicates whether the ACKM is a response to a broadcast request.

*Comment* Priority of the Acknowledgement PG.

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestTransmission)} == true

<span id="page-43-4"></span><span id="page-43-3"></span><span id="page-43-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the request shall be sent.

5

44 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-49-4)

*Comment* Requests transmission of a Request or Request2 PG.

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN *Comment* – *Variation* – destAddress

*Type* uint8

*Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

channel

*Direction* IN

*Variation* – broadcast

*Variation* –

[E\\_NOT\\_OK](#page-42-4)

*Possible Errors* [E\\_OK](#page-42-3)

<span id="page-43-0"></span>**8.8.3.2 AppSendRequest**

<span id="page-43-1"></span>**[SWS\_J1939Rm\_00104]** d

*Comment* – *IsService* true

*Variation* –

*Parameters*

*Name* AppSendRequest

*Operation* SendRequest

c*[\(SRS\\_J1939\\_00017\)](#page-13-4)*

*Type* boolean *Direction* IN

4 *Comment* Address of the destination node or 0xFF for broadcast.

*Comment* TRUE: Timeout supervision will be performed

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

<span id="page-44-4"></span><span id="page-44-3"></span><span id="page-44-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Channel on which the request was sent.

5

45 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Comment* Cancels timeout monitoring of a request. If the request is not active, or timeout monitoring was

*Possible Errors* 0 E\_OK Operation successful

not requested, this call has no effect.

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-49-4)

FALSE: No timeout supervision will be started

*Variation* –

*Variation* – checkTimeout

*Variation* –

[E\\_NOT\\_OK](#page-43-4)

<span id="page-44-0"></span>**8.8.3.3 AppCancelRequestTimeout**

*Name* AppCancelRequestTimeout

*Operation* CancelRequestTimeout

channel

*Direction* IN

*Variation* – requestedPgn

*Variation* –

extIdInfo

*Type* uint32 *Direction* IN

*Possible Errors* [E\\_OK](#page-43-3)

<span id="page-44-1"></span>**[SWS\_J1939Rm\_00105]** d

*Comment* – *IsService* true

*Variation* –

*Parameters*

c*[\(SRS\\_J1939\\_00016\)](#page-13-6)*

*Type* boolean *Direction* IN

*Type* uint8 *Direction* IN

*Comment* Priority of the Request PG.

priority

4

*Comment* Address of the destination node or 0xFF for broadcast.

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportAckIndication)} == true

<span id="page-45-4"></span><span id="page-45-3"></span><span id="page-45-2"></span>1 E\_NOT\_OK Operation failed

*Comment* Node by which the acknowledgement was received.

*Comment* Channel on which the acknowledgement was received.

5

46 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Type* NetworkHandleType

*Comment* Acknowledged PGN.

*Type* [J1939Rm\\_ExtIdInfoType](#page-49-4)

*Comment* Indicates reception of an Acknowledgement PG.

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* –

*Variation* –

*Direction* IN

*Type* uint32 *Direction* IN

node

channel

ackPgn

extIdInfo

*Direction* IN *Comment* – *Variation* – destAddress

*Type* uint8 *Direction* IN

*Variation* –

[E\\_NOT\\_OK](#page-44-4)

*Possible Errors* [E\\_OK](#page-44-3)

<span id="page-45-0"></span>**8.8.3.4 AppAckIndication**

<span id="page-45-1"></span>**[SWS\_J1939Rm\_00106]** d

*Comment* – *IsService* true

*Variation* –

*Parameters*

*Name* AppAckIndication

*Operation* AckIndication

c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

4

*Comment* Address of the node that sent the Acknowledgement PG.

*Comment* Priority of the Acknowledgement PG.

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportRequestIndication)} == true

<span id="page-46-4"></span><span id="page-46-3"></span><span id="page-46-2"></span>1 E\_NOT\_OK Operation failed

5

47 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates reception of a Request or Request2 PG.

*Type* uint8

*Direction* IN

node

*Comment* Type of acknowledgement, see definition of J1939Rm\_AckCode for available

*Comment* Extended identifier bytes.

*Type* [J1939Rm\\_AckCode](#page-49-5)

codes.

*Comment* Address of this node.

*Variation* –

*Direction* IN

*Variation* – ackAddress

*Variation* – sourceAddress *Type* uint8 *Direction* IN

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-45-4)

*Type* uint8 *Direction* IN

priority

*Possible Errors* [E\\_OK](#page-45-3)

<span id="page-46-0"></span>**8.8.3.5 AppRequestIndication**

*Name* AppRequestIndication

*Operation* RequestIndication

<span id="page-46-1"></span>**[SWS\_J1939Rm\_00107]** d

*Comment* – *IsService* true

*Variation* –

*Parameters*

c*[\(SRS\\_J1939\\_00015\)](#page-13-5)*

*Type* uint8 *Direction* IN

ackCode

4

*Comment* Node by which the request was received.

*Comment* Channel on which the request was received.

*Comment* Address of the node that sent the Request PG.

*Comment* Address of this node or 0xFF for broadcast.

<span id="page-47-2"></span>5

48 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Comment* Priority of the Request PG.

*Variation* –

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN

*Variation* – sourceAddress *Type* uint8 *Direction* IN

*Variation* – destAddress

*Variation* –

*Variation* –

[E\\_NOT\\_OK](#page-46-4)

<span id="page-47-0"></span>**8.8.3.6 AppRequestTimeoutIndication**

*Name* AppRequestTimeoutIndication

*Type* uint8 *Direction* IN

priority

*Possible Errors* [E\\_OK](#page-46-3)

<span id="page-47-1"></span>**[SWS\_J1939Rm\_00108]** d

*Comment* – *IsService* true

c*[\(SRS\\_J1939\\_00014\)](#page-13-3)*

*Type* uint8 *Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-49-4)

*Comment* Extended identifier bytes.

channel

<span id="page-48-2"></span><span id="page-48-1"></span>4

*Variation* {ecuc(J1939Rm/J1939RmGeneral.J1939RmSupportTimeoutSupervision)} == true

*Comment* Node by which the request was sent.

*Comment* Channel on which the request was sent.

1 E\_NOT\_OK Operation failed

*Possible Errors* 0 E\_OK Operation successful

*Comment* Indicates timeout of a request triggered with the same parameters.

*Type* NetworkHandleType

*Comment* PGN of the requested PG.

*Type* [J1939Rm\\_ExtIdInfoType](#page-49-4)

*Comment* Extended identifier bytes.

*Comment* Address of the destination node or 0xFF for broadcast.

In this section, the implementation data types used by the client-server interfaces of

Please note: It is essential that the implementation of the [J1939 Request Manager](#page-8-1) does not define these data types twice, by including them both from the [RTE](#page-8-21) generated

49 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Operation* RequestTimeoutIndication

node

channel

*Type* uint8 *Direction* IN

*Variation* –

*Direction* IN

*Variation* – requestedPgn

*Variation* –

*Direction* IN

*Variation* – destAddress

*Variation* –

[E\\_NOT\\_OK](#page-48-2)

*Possible Errors* [E\\_OK](#page-48-1)

<span id="page-48-0"></span>**8.8.4 Implementation Data Types**

header and the own types header.

the [J1939 Request Manager](#page-8-1) are listed.

c*[\(SRS\\_J1939\\_00026\)](#page-14-0)*

*Type* uint8 *Direction* IN

extIdInfo

*Type* uint32 *Direction* IN

*Variation* –

*Parameters*

J1939RM\_ACK\_POSITIVE 0x00 Positive Acknowledgement J1939RM\_ACK\_NEGATIVE 0x01 Negative Acknowledgement

<span id="page-49-6"></span>J1939RM\_EXTID\_NONE 0x00 No extended identifier bytes (0) J1939RM\_EXTID\_ONE 0x01 One extended identifier byte (1) J1939RM\_EXTID\_TWO 0x02 Two extended identifier bytes (2) J1939RM\_EXTID\_THREE 0x03 Three extended identifier bytes (3)

J1939RM\_EXTID\_GF 0x04 Group function value, only for ACKM (4)

<span id="page-49-5"></span>0x02 Access Denied

0x03 Cannot Respond

<span id="page-49-0"></span>**8.8.4.1 J1939Rm\_AckCode**

*Name* J1939Rm\_AckCode *Kind* Enumeration

*Available via* Rte\_J1939Rm\_Type.h

<span id="page-49-1"></span>**8.8.4.2 J1939Rm\_ExtIdType**

*Name* J1939Rm\_ExtIdType *Kind* Enumeration

*Available via* Rte\_J1939Rm\_Type.h

<span id="page-49-2"></span>**8.8.4.3 J1939Rm\_ExtIdInfoType**

*Name* J1939Rm\_ExtIdInfoType

**[SWS\_J1939Rm\_91001]** d

*Kind* Structure *Elements* extIdType

**[SWS\_J1939Rm\_91000]** d

*Variation* –

J1939RM\_ACK\_ACCESS\_

J1939RM\_ACK\_CANNOT\_

*Description* This type represents the available kinds of acknowledgements.

*Description* This type represents the available kinds of extended identifier usage.

<span id="page-49-3"></span>*Type* [J1939Rm\\_ExtIdType](#page-49-6)

<span id="page-49-4"></span>5

50 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

DENIED

RESPOND

**[SWS\_J1939Rm\_00057]** d

*Variation* –

*Range*

c*()*

*Range*

c*()*

4 *Comment* Denotes the number of extended identifier bytes.

*Comment* Second extended identifier byte.

*Comment* Third extended identifier byte.

51 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

*Comment* First extended identifier byte or group function for ACKM.

extId1

extId2

extId3

*Available via* Rte\_J1939Rm\_Type.h

*Variation* –

c*()*

*Type* uint8

*Type* uint8

*Type* uint8

*Description* This type represents a set of extended identifiers.

The following sequence diagrams shall give an impression of the way the [J1939 Re](#page-8-1)[quest Manager](#page-8-1) shall behave and interoperate with other [BSW](#page-8-13) modules. They are not

The following diagram shows the interaction with PduR and a [J1939Rm](#page-8-1) User when a

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 9.1: Reception of Request PG**

The following diagram shows the interaction with a [J1939Rm](#page-8-1) User and PduR when an

52 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

«module» J1939Rm

ref

<span id="page-51-2"></span>**9.2 Transmission of Acknowledgement PG**

[Acknowledgement](#page-8-7) [PG](#page-8-2) is transmitted.

«module» PduR

J1939Rm Ack Transmission

<span id="page-51-0"></span>**9 Sequence diagrams**

<span id="page-51-1"></span>**9.1 Reception of Request PG**

[Request](#page-8-3) [PG](#page-8-2) is received.

alt Requested PGN is configured

[YES]

[NO]

complete and not binding for the implementation.

<User>\_RequestIndication()

AUTOSAR CP R21-11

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

The following diagram shows the interaction with PduR and COM when the [J1939 Re](#page-8-1)[quest Manager](#page-8-1) receives a Request for a [PG](#page-8-2) of [PDU1](#page-8-6) format that is transmitted as

> «module» PduR

**Figure 9.3: Handling of Request for a COM PDU with PDU1 format**

The following diagram shows the interaction with PduR and J1939Dcm when a request

53 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

J1939Rm\_RxIndication()

-

 -

J1939Tp\_Transmit()

J1939Rm\_TxConfirmation()

«module» J1939Rm

J1939Rm\_SendAck()

J1939Rm\_SendAck()

<span id="page-52-0"></span>**9.3 Handling of Request for a COM Pdu**

«module» J1939Rm

PduR\_ComTransmit()

Com\_TriggerIPDUSendWithMetaData()

<span id="page-52-2"></span>PduR\_ComTransmit()

<span id="page-52-1"></span>**9.4 Handling of Request for a Diagnostic Pdu**

opt Ack Queue is full

opt Ack Queue is empty

«module» Com

opt COM IPdu requested

for a diagnostic [PG](#page-8-2) is received.

alt TP API used [NO]

[YES]

[YES]

[NO]

[NO]

COM [PDU](#page-8-14).

AUTOSAR CP R21-11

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

The following diagram shows the interaction with a [J1939Rm](#page-8-1) User and PduR when a

J1939Rm User «module»

PduR\_J1939RmTransmit()

J1939Rm\_TxConfirmation()

**Figure 9.5: Transmission of Request PG**

The following diagram shows the interaction with PduR and a [J1939Rm](#page-8-1) User when an

54 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

J1939Rm\_TxConfirmation()

PduR\_J1939RmTransmit()

«module» PduR

«module» J1939Rm

PduR\_J1939DcmTransmit()

«module» J1939Rm

«module» J1939Dcm

ref

alt Request answered by [Requested PG]

[Acknowledgement]

[Request](#page-8-3) [PG](#page-8-2) is transmitted.

opt Request Queue is full

()

()

[Acknowledgement](#page-8-7) [PG](#page-8-2) is received.

opt Request Queue is empty

[NO]

[NO]

J1939Rm\_SendAck()

<span id="page-53-0"></span>**9.5 Transmission of Request PG**

J1939Rm\_SendRequest

J1939Rm\_SendRequest

<span id="page-53-1"></span>**9.6 Reception of Acknowledgement PG**

AUTOSAR CP R21-11

«module» CanIf

CanIf

PduR\_CanIfRxIndication()

PduR\_CanIfRxIndication()

«module» PduR

J1939Rm User «module»

J1939Rm\_RxIndication()

J1939Rm\_RxIndication()

**Figure 9.6: Reception of Acknowledgement PG**

The following diagram shows the interaction with a [J1939Rm](#page-8-1) User and PduR when the

J1939Rm User «module»

J1939Rm Request Transmission

J1939Rm Ack Reception

**Figure 9.7: Monitoring of Request Timeout**

55 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

«module» PduR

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

J1939Rm\_CheckReceivedComIPdu

J1939Rm\_CancelRequestTimeout()

<User>\_RequestTimeoutIndication()

<User>\_AckIndication()

<span id="page-54-0"></span>**9.7 Monitoring of Request Timeout**

[J1939Rm](#page-8-1) monitors timeout of a transmitted [Request](#page-8-3) [PG](#page-8-2).

«module» J1939Rm

[YES]

AUTOSAR CP R21-11

CanIf

CanIf

--  

<span id="page-55-0"></span>**10 Configuration specification**

<span id="page-55-1"></span>**10.1 Containers and configuration parameters**

+container

+container

[SAE J1939 Request Manager](#page-8-1).

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

General].

[Manager](#page-8-1).

J1939Rm:

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[4,](#page-9-5) SWS BSW

Section [10.1](#page-55-1) specifies the structure (containers) and the parameters of the module

Section [10.2](#page-88-0) specifies published information of the module [SAE J1939 Request](#page-8-1)

The following sections summarize all configuration parameters of the [J1939 Request](#page-8-1) [Manager](#page-8-1). The detailed meaning of the parameters is described in chapters [7](#page-15-0) and [8.](#page-25-0)

Some of these containers and parameters are derived from classes and attributes of the [\[21,](#page-10-4) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

J1939RmConfigSet: EcucParamConfContainerDef

**Figure 10.1: Configuration container J1939Rm with subcontainer J1939RmConfigSet**

56 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R21-11

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

J1939RmVersionInfoApi: EcucBooleanParamDef defaultValue = false

EcucFloatParamDef

J1939RmSupportAckIndication: EcucBooleanParamDef

J1939RmSupportRequestIndication: EcucBooleanParamDef

J1939RmSupportTimeoutSupervision: EcucBooleanParamDef

J1939RmGatewaySupport: EcucBooleanParamDef

max = INF min = 0

+parameter

+parameter

+parameter

+parameter

**Figure 10.2: Configuration container J1939RmGeneral**

57 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

+parameter

+parameter

J1939Rm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

AUTOSAR CP R21-11

de J1939RmMainFunctionPeriod:

+parameter

+parameter

+parameter

J1939 Ecuc

+parameter

J1939RmSuppo EcucBoole

J1939RmSupportRe EcucBoolea

> J1939RmSup EcucBoolea

+destination

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+reference

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

J1939RmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmAckQueueSize: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRequestQueueSize: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmRequestTimeoutMonitors: EcucIntegerParamDef

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 J1939RmRequestQueue2Size: EcucIntegerParamDef

> min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.3: Configuration container J1939RmChannel**

58 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R21-11

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMChannelId: EcucIntegerParamDef symbolicNameValue = true

max = 255 min = 0

+parameter

J1939RmRqst2RxPduRef: EcucReferenceDef

+reference +destination

J1939RmRqst2RxPduId: EcucIntegerParamDef

J1939RmRqst2TxPduRef: EcucReferenceDef

J1939RmRqst2TxPduId: EcucIntegerParamDef

J1939RmAckmRxPduId: EcucIntegerParamDef

J1939RmAckmRxPduRef: EcucReferenceDef

+destination

+destination

+destination

+destination

+destination

J1939RmAckmTxPduRef: EcucReferenceDef

J1939RmAckmTxPduId: EcucIntegerParamDef

J1939RmRqstRxPduId: EcucIntegerParamDef

J1939RmRqstTxPduId: EcucIntegerParamDef

J1939RmRqstTxPduRef: EcucReferenceDef

J1939RmRqstRxPduRef: EcucReferenceDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+reference

+parameter

+parameter

+parameter

+reference

+reference

+reference

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

**Figure 10.4: Configuration container J1939RmChannel with PDUs**

59 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

+reference

min = 0 max = 65535 symbolicNameValue = true

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939RmRqst2RxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmRqst2TxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

J1939RmAckmRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmAckmTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939RmRqstTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+subContainer

J1939RmRqstRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R21-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

(from EcucPdu)

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination +parameter

J1939RmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+destination

J1939RmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939RmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> > +choice

+choice

+choice

+choice

+choice

**Figure 10.5: Configuration container J1939RmNode**

J1939RmCddUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmNmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: Configuration container J1939RmUser**

60 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

+subContainer

J1939RmUser: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

+reference

J1939RmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R21-11

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939Nm EcucIntege min = 0 max = 255 symbolicNa

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

> J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> > J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserId: EcucIntegerParamDef

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

+parameter

+parameter

+reference

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: Configuration container J1939RmCddUser**

+parameter

**Figure 10.8: Configuration container J1939RmDcmUser**

61 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

+parameter

min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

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

J1939RmUserId: EcucIntegerParamDef

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 254 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

J1939RmUserRequestIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserRequestPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

> J1939RmUserSendAck: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserTimeoutSupervision: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939RmUserId: EcucIntegerParamDef

J1939RmUserAckIndication: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmUserSendRequest: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+destination

+parameter

+parameter

J1939RmUserAckPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.9: Configuration container J1939RmRteUser**

J1939RmComIPduPGN: EcucIntegerParamDef min = 0 max = 262143 lowerMultiplicity = 1 upperMultiplicity = 1

J1939RmComIPduRef: EcucReferenceDef

J1939RmComIPduExtId1: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComIPduExtId2: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 J1939RmComIPduExtId3: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.10: Configuration container J1939RmComIPdu**

62 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

J1939RmRteUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

<span id="page-62-3"></span>and sub containers of the AUTOSAR J1939Rm

<span id="page-62-0"></span>**10.1.1 J1939Rm**

**Post-Build Variant**

**Supported Config**

**Included Containers**

<span id="page-62-1"></span>**10.1.2 J1939RmGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Support**

**Variants**

**Module SWS Item** ECUC\_J1939Rm\_00043

**SWS Item** [ECUC\_J1939Rm\_00001]

**Container Name** J1939RmGeneral

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucBooleanParamDef

false

**Parent Container** [J1939Rm](#page-62-4)

**Module Description** Configuration of the J1939 Request Manager.

[J1939RmConfigSet](#page-66-3) 1 This container contains the configuration parameters

module. [J1939RmGeneral](#page-62-3) 1 Contains the general configuration parameters of the module.

**Description** Contains the general configuration parameters of the module.

**Description** Switches the development error detection and notification on or off.

<span id="page-62-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

63 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** – **Post-build time** –

**Name** J1939RmDevErrorDetect [ECUC\_J1939Rm\_00003]

COMPILE

**Container Name Multiplicity Scope / Dependency**

<span id="page-62-4"></span>true

**Module Name** J1939Rm

**Name** J1939RmGatewaySupport [ECUC\_J1939Rm\_00084]

<span id="page-63-0"></span>messages.

false

**Description** Enables/disables support for routing Request and Acknowledgement

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

<span id="page-63-1"></span>**Link time** – **Post-build time** –

**Name** J1939RmMainFunctionPeriod [ECUC\_J1939Rm\_00004]

**Description** Execution cycle of J1939Rm\_MainFunction in seconds.

**Post-build time** –

**Name** J1939RmSupportAckIndication [ECUC\_J1939Rm\_00054]

**Description** Pre-processor switch for enabling support of acknowledgement

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

64 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Parent Container** [J1939RmGeneral](#page-62-3)

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucFloatParamDef

false

indications.

false

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Range** ]0 .. INF[

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucBooleanParamDef

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Name** J1939RmSupportAckTransmission [ECUC\_J1939Rm\_00055]

**Description** Pre-processor switch for enabling support of acknowledgement

**Link time** – **Post-build time** –

**Name** J1939RmSupportRequest2 [ECUC\_J1939Rm\_00073]

note: Transfer is not supported.

**Link time** – **Post-build time** –

**Name** J1939RmSupportRequestIndication [ECUC\_J1939Rm\_00056]

**Description** Pre-processor switch for enabling support of request indications.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

65 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X All Variants

**Description** Pre-processor switch for enabling support of the Request2 PG. Please

**Pre-compile time** X All Variants

transmission.

**Parent Container** [J1939RmGeneral](#page-62-3)

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucBooleanParamDef

false

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucBooleanParamDef

false

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** J1939RmSupportRequestTransmission [ECUC\_J1939Rm\_00057]

**Description** Pre-processor switch for enabling support of request transmission.

**Link time** – **Post-build time** –

**Name** J1939RmSupportTimeoutSupervision [ECUC\_J1939Rm\_00058]

**Description** Pre-processor switch for enabling support of request timeout

**Link time** – **Post-build time** –

**Description** Pre-processor switch for enabling version info API support.

**Link time** – **Post-build time** –

**Name** J1939RmVersionInfoApi [ECUC\_J1939Rm\_00002]

supervision.

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

66 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Parent Container** [J1939RmGeneral](#page-62-3)

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucBooleanParamDef

false

**Parent Container** [J1939RmGeneral](#page-62-3)

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-65-0"></span>**10.1.3 J1939RmConfigSet**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_J1939Rm\_00017] **Container Name** J1939RmConfigSet

**SWS Item** [ECUC\_J1939Rm\_00009]

true

<span id="page-66-1"></span>stored.

false

**Container Name** J1939RmChannel **Parent Container** [J1939RmConfigSet](#page-66-3)

**Parent Container** [J1939RmChannel](#page-66-2)

**Type** EcucIntegerParamDef

**Container Name Multiplicity Scope / Dependency**

**Description** This container contains the configuration parameters and sub

<span id="page-66-3"></span>containers of the AUTOSAR J1939Rm module.

[J1939RmChannel](#page-66-2) 1..\* Contains the parameters for a CAN channel supported

[J1939RmNode](#page-74-2) 1..\* Contains the parameters for the support of a logical

**Description** Contains the parameters for a CAN channel supported by the J1939

Request Manager.

**Name** J1939RmAckQueueSize [ECUC\_J1939Rm\_00007]

**Description** Number of transmitted Acknowledgement messages that can be

**Post-build time** –

67 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

by the J1939 Request Manager.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-66-2"></span>J1939 node (identified by an ECU address).

**Parent Container** [J1939Rm](#page-62-4)

**Configuration Parameters**

<span id="page-66-0"></span>**10.1.4 J1939RmChannel**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Included Containers**

<span id="page-67-1"></span><span id="page-67-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Name** J1939RmRequestQueue2Size [ECUC\_J1939Rm\_00074]

**Description** Number of transmitted Request2 messages that can be stored.

**Post-build time** –

**Name** J1939RmRequestQueueSize [ECUC\_J1939Rm\_00006]

**Description** Number of transmitted Request messages that can be stored.

**Post-build time** –

**Name** J1939RmRequestTimeoutMonitors [ECUC\_J1939Rm\_00008]

**Post-build time** –

68 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Description** Number of transmitted requests that can be monitored for timeout.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Parent Container** [J1939RmChannel](#page-66-2)

**Type** EcucIntegerParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Parent Container** [J1939RmChannel](#page-66-2)

**Type** EcucIntegerParamDef

false

**Parent Container** [J1939RmChannel](#page-66-2)

**Type** EcucIntegerParamDef

false

<span id="page-68-1"></span>VARIANT-POST-BUILD

the Acknowledgement PG. This PDU consumes a meta

the Acknowledgement PG. This PDU produces a meta

the Request2 PG. This PDU consumes a meta data

the Request2 PG. This PDU produces a meta data item

the Request PG. This PDU consumes a meta data item

the Request PG. This PDU produces a meta data item

Acknowledgement PG. This PDU consumes a meta data item of type

**Name** J1939RmComMNetworkHandleRef [ECUC\_J1939Rm\_00051]

**Post-build time** –

[J1939RmAckmRxPdu](#page-68-2) 0..1 Contains the configuration of the I-PDU used to receive

[J1939RmAckmTxPdu](#page-69-1) 0..1 Contains the configuration of the I-PDU used to transmit

[J1939RmRqst2RxPdu](#page-72-1) 0..1 Contains the configuration of the I-PDU used to receive

[J1939RmRqst2TxPdu](#page-73-1) 0..1 Contains the configuration of the I-PDU used to transmit

[J1939RmRqstRxPdu](#page-70-1) 0..1 Contains the configuration of the I-PDU used to receive

[J1939RmRqstTxPdu](#page-71-1) 0..1 Contains the configuration of the I-PDU used to transmit

**Description** Contains the configuration of the I-PDU used to receive the

69 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

CAN\_ID\_32.

**Type** Symbolic name reference to ComMChannel

false

**Container Name Multiplicity Scope / Dependency**

**Description** Reference to the channel defined by the ComMChannel providing

access to the unique channel index ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

data item of type CAN\_ID\_32.

data item of type CAN\_ID\_32.

item of type CAN\_ID\_32.

of type CAN\_ID\_32.

of type CAN\_ID\_32.

<span id="page-68-2"></span>of type CAN\_ID\_32.

**Parent Container** [J1939RmChannel](#page-66-2)

**Scope / Dependency** scope: local

<span id="page-68-0"></span>**10.1.5 J1939RmAckmRxPdu**

**Configuration Parameters**

**SWS Item** [ECUC\_J1939Rm\_00011] **Container Name** J1939RmAckmRxPdu **Parent Container** [J1939RmChannel](#page-66-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

**Value**

**Class**

**Name** J1939RmAckmRxPduId [ECUC\_J1939Rm\_00015]

**Description** The I-PDU identifier used for RxIndication from PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-69-1"></span>Acknowledgement PG. This PDU produces a meta data item of type

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** – **Post-build time** –

**Name** J1939RmAckmRxPduRef [ECUC\_J1939Rm\_00016]

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** Contains the configuration of the I-PDU used to transmit the

CAN\_ID\_32.

**Name** J1939RmAckmTxPduId [ECUC\_J1939Rm\_00018]

**Description** The I-PDU identifier used for TxConfirmation from PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

70 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Parent Container** [J1939RmAckmRxPdu](#page-68-2)

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Parent Container** [J1939RmAckmRxPdu](#page-68-2)

false

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-69-0"></span>**10.1.6 J1939RmAckmTxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 65535

**SWS Item** [ECUC\_J1939Rm\_00012] **Container Name** J1939RmAckmTxPdu **Parent Container** [J1939RmChannel](#page-66-2)

**Parent Container** [J1939RmAckmTxPdu](#page-69-1)

**Default Value Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-70-0"></span>**10.1.7 J1939RmRqstRxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

**Range** 0 .. 65535

**Value**

**Class**

**Parent Container** [J1939RmAckmTxPdu](#page-69-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Rm\_00013] **Container Name** J1939RmRqstRxPdu **Parent Container** [J1939RmChannel](#page-66-2)

**Parent Container** [J1939RmRqstRxPdu](#page-70-1)

false

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-70-1"></span>PG. This PDU consumes a meta data item of type CAN\_ID\_32.

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Link time** – **Post-build time** –

**Name** J1939RmAckmTxPduRef [ECUC\_J1939Rm\_00019]

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** Contains the configuration of the I-PDU used to receive the Request

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

71 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Name** J1939RmRqstRxPduId [ECUC\_J1939Rm\_00020]

**Description** The I-PDU identifier used for RxIndication from PduR.

**Value**

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-71-1"></span>PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Link time** X VARIANT-LINK-TIME,

**Link time** – **Post-build time** –

**Name** J1939RmRqstRxPduRef [ECUC\_J1939Rm\_00021]

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** Contains the configuration of the I-PDU used to transmit the Request

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

72 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Name** J1939RmRqstTxPduId [ECUC\_J1939Rm\_00022]

**Description** The I-PDU identifier used for TxConfirmation from PduR.

**Link time** – **Post-build time** –

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-71-0"></span>**10.1.8 J1939RmRqstTxPdu**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value**

**Class**

**Parent Container** [J1939RmRqstRxPdu](#page-70-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Rm\_00014] **Container Name** J1939RmRqstTxPdu **Parent Container** [J1939RmChannel](#page-66-2)

**Parent Container** [J1939RmRqstTxPdu](#page-71-1)

false

false

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-72-1"></span>PG. This PDU consumes a meta data item of type CAN\_ID\_32.

**Link time** X VARIANT-LINK-TIME,

**Name** J1939RmRqstTxPduRef [ECUC\_J1939Rm\_00023]

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** Contains the configuration of the I-PDU used to receive the Request2

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

73 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** – **Post-build time** –

**Name** J1939RmRqst2RxPduId [ECUC\_J1939Rm\_00078]

**Description** The I-PDU identifier used for RxIndication from PduR.

**Parent Container** [J1939RmRqstTxPdu](#page-71-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-72-0"></span>**10.1.9 J1939RmRqst2RxPdu**

**SWS Item** [ECUC\_J1939Rm\_00075] **Container Name** J1939RmRqst2RxPdu **Parent Container** [J1939RmChannel](#page-66-2)

**Parent Container** [J1939RmRqst2RxPdu](#page-72-1)

false

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value**

**Class**

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME,

**Name** J1939RmRqst2RxPduRef [ECUC\_J1939Rm\_00077]

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** Contains the configuration of the I-PDU used to transmit the Request2

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

74 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Name** J1939RmRqst2TxPduId [ECUC\_J1939Rm\_00080]

**Description** The I-PDU identifier used for TxConfirmation from PduR.

**Link time** – **Post-build time** –

<span id="page-73-1"></span>PG. This PDU produces a meta data item of type CAN\_ID\_32.

**Parent Container** [J1939RmRqst2RxPdu](#page-72-1)

false

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-73-0"></span>**10.1.10 J1939RmRqst2TxPdu**

**SWS Item** [ECUC\_J1939Rm\_00076] **Container Name** J1939RmRqst2TxPdu **Parent Container** [J1939RmChannel](#page-66-2)

**Parent Container** [J1939RmRqst2TxPdu](#page-73-1)

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Value**

**Class**

<span id="page-74-2"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

<span id="page-74-1"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Name** J1939RmRqst2TxPduRef [ECUC\_J1939Rm\_00079]

**Description** Reference to the Pdu object representing the I-PDU.

**Post-build time** –

**Description** Contains the parameters for the support of a logical J1939 node (identified by an ECU address).

**Parent Container** [J1939RmRqst2TxPdu](#page-73-1)

false

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Rm\_00049]

true

**Name** J1939RmNmNodeRef [ECUC\_J1939Rm\_00005]

**Description** Reference to the corresponding J1939Nm node.

**Post-build time** –

75 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Type** Symbolic name reference to J1939NmNode

false

**Container Name** J1939RmNode **Parent Container** [J1939RmConfigSet](#page-66-3)

**Parent Container** [J1939RmNode](#page-74-2)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-74-0"></span>**10.1.11 J1939RmNode**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-75-1"></span>request and acknowledgement interfaces of J1939Rm.

CDDs may use all services provided by J1939Rm.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

requests for COM I-PDUs.

request indication and transmission of

**Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

**Name** J1939RmNodeChannelRef [ECUC\_J1939Rm\_00052]

**Post-build time** –

**Post-build time** –

[J1939RmUser](#page-75-1) 1..\* Contains the configuration of a module that uses the

**Description** Contains the configuration of a module that uses the request and acknowledgement interfaces of J1939Rm.

[J1939RmCddUser](#page-77-1) 0..1 J1939Rm User representing a complex driver (CDD).

[J1939RmComUser](#page-85-2) 0..1 J1939Rm User representing AUTOSAR COM. Supports

[J1939RmDcmUser](#page-76-3) 0..1 J1939Rm User representing the J1939Dcm. Requires

76 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

acknowledgement.

**Description** Reference to the channels this node has access to.

**Parent Container** [J1939RmNode](#page-74-2)

**Scope / Dependency** scope: local

**Type** Reference to J1939RmChannel

false

false

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_J1939Rm\_00010]

true

**Container Name Multiplicity Scope / Dependency**

**Container Name** J1939RmUser **Parent Container** [J1939RmNode](#page-74-2)

**Multiplicity** 1..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

<span id="page-75-0"></span>**10.1.12 J1939RmUser**

**Post-Build Variant**

**Configuration Class**

**Container Choices**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

<span id="page-76-2"></span>component (SW-C). SW-Cs may use all services provided by the J1939Rm via service ports.

[J1939RmNmUser](#page-76-2) 0..1 J1939Rm User representing the J1939Nm. Requires

[J1939RmRteUser](#page-81-2) 0..1 J1939Rm User representing an application software

**Description** J1939Rm User representing the J1939Nm. Requires request

**Description** J1939Rm User representing the J1939Dcm. Requires request

**Description** Identifier used by J1939Dcm when calling J1939Rm\_SendAck.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

77 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-76-3"></span>indication and transmission of acknowledgement.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-76-0"></span>**10.1.13 J1939RmNmUser**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

<span id="page-76-1"></span>**10.1.14 J1939RmDcmUser**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** 0 .. 254

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_J1939Rm\_00071]

**SWS Item** [ECUC\_J1939Rm\_00068]

true

**Name** J1939RmUserId [ECUC\_J1939Rm\_00072]

false

**Container Name** J1939RmDcmUser **Parent Container** [J1939RmUser](#page-75-1)

**Parent Container** [J1939RmDcmUser](#page-76-3)

indication.

true

**Container Name** J1939RmNmUser **Parent Container** [J1939RmUser](#page-75-1)

request indication.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Description** J1939Rm User representing a complex driver (CDD). CDDs may use all services provided by J1939Rm.

> **Link time** – **Post-build time** –

**Pre-compile time** X All Variants

78 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-77-2"></span>**Link time** – **Post-build time** –

**Name** J1939RmUserRequestPGN [ECUC\_J1939Rm\_00070]

**Description** PGN of DMx PG supported by J1939Dcm.

**Value Configuration**

**Scope / Dependency** scope: ECU

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Rm\_00066]

<span id="page-77-1"></span>false

**Container Name** J1939RmCddUser **Parent Container** [J1939RmUser](#page-75-1)

**Multiplicity** 0..\*

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-77-0"></span>**10.1.15 J1939RmCddUser**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Parent Container** [J1939RmDcmUser](#page-76-3)

**Type** EcucIntegerParamDef

true

true

**Class**

<span id="page-78-2"></span><apiServicePrefix>\_AckIndication. In case of RTE, the operation AckIndication of the required port J1939Rm\_AckIndication\_{user} is

<span id="page-78-0"></span>supported by different modules should usually be disjunctive.

**Name** J1939RmUserAckIndication [ECUC\_J1939Rm\_00028]

**Description** Enable AckIndication for this module. In case of CDD, the name is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Identifier used by a module using J1939Rm. This parameter is only

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

79 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-78-1"></span>required when the module uses transmission of requests or

**Name** J1939RmUserId [ECUC\_J1939Rm\_00025]

false

acknowledgements.

**Link time** – **Post-build time** –

**Description** PGN supported to be acknowledged to this module. The PGNs

**Name** J1939RmUserAckPGN [ECUC\_J1939Rm\_00061]

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Multiplicity**

**Range** 0 .. 254

**Parent Container** [J1939RmCddUser](#page-77-1)

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucIntegerParamDef

false

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

called.

false

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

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

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 262143

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucIntegerParamDef

false

false

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** J1939RmUserRequestIndication [ECUC\_J1939Rm\_00027]

**Description** Enable RequestIndication for this module. In case of J1939Nm or

J1939Rm\_RequestIndication\_{user}.

**Link time** – **Post-build time** –

**Name** J1939RmUserRequestPGN [ECUC\_J1939Rm\_00026]

**Description** PGN supported to be requested from this module. The PGNs

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

80 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-79-0"></span>J1939Dcm, the name is fixed. In case of CDD, the name is

supported by different modules should usually be disjunctive.

call the operation RequestIndication of the required port

<apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will

**Value**

**Class**

**Multiplicity**

**Pre-compile time** X All Variants

**Description** Enable the SendAck API for this module. In case of RTE, the operation

**Pre-compile time** X All Variants

<span id="page-80-0"></span>**Link time** – **Post-build time** –

**Name** J1939RmUserSendRequest [ECUC\_J1939Rm\_00029]

**Description** Enable the SendRequest API for this module. In case of RTE, the operation SendRequest of the provided port J1939Rm\_SendRequest\_{user} is called.

**Pre-compile time** X All Variants

81 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** – **Post-build time** –

<span id="page-80-1"></span>SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

**Link time** – **Post-build time** –

**Name** J1939RmUserSendAck [ECUC\_J1939Rm\_00030]

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucBooleanParamDef

false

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

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucBooleanParamDef

false

**Class**

**Name** J1939RmUserTimeoutSupervision [ECUC\_J1939Rm\_00031]

**Description** Enable RequestTimeoutIndication and CancelRequestTimeout for this

RequestTimeoutIndication: In case of CDD, the name is

operation RequestTimeoutIndication of the required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

CancelRequestTimeout: In case of RTE, the operation

J1939Rm\_CancelRequestTimeout\_{user} is called.

CancelRequestTimeout of the provided port

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** – **Post-build time** –

**Description** J1939Rm User representing an application software component

82 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

<span id="page-81-2"></span>(SW-C). SW-Cs may use all services provided by the J1939Rm via

**Pre-compile time** X All Variants

**Name** J1939RmUserCddRef [ECUC\_J1939Rm\_00042]

**Description** Reference to the CDD module description.

false

<apiServicePrefix>\_RequestTimeoutIndication. In case of RTE, the

**Parent Container** [J1939RmCddUser](#page-77-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Rm\_00069]

service ports.

**Container Name** J1939RmRteUser **Parent Container** [J1939RmUser](#page-75-1)

**Parent Container** [J1939RmCddUser](#page-77-1)

false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-81-0"></span>**10.1.16 J1939RmRteUser**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-81-1"></span>module.

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Value Configuration**

**Value**

**Class**

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucIntegerParamDef

false

false

false

called.

false

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** J1939RmUserAckIndication [ECUC\_J1939Rm\_00028]

**Description** Enable AckIndication for this module. In case of CDD, the name is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

83 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** PGN supported to be acknowledged to this module. The PGNs

**Name** J1939RmUserAckPGN [ECUC\_J1939Rm\_00061]

<apiServicePrefix>\_AckIndication. In case of RTE, the operation AckIndication of the required port J1939Rm\_AckIndication\_{user} is

<span id="page-82-0"></span>supported by different modules should usually be disjunctive.

**Multiplicity**

**Multiplicity**

**Name** J1939RmUserId [ECUC\_J1939Rm\_00025]

false

false

acknowledgements.

**Description** Identifier used by a module using J1939Rm. This parameter is only

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** J1939RmUserRequestIndication [ECUC\_J1939Rm\_00027]

**Description** Enable RequestIndication for this module. In case of J1939Nm or

J1939Rm\_RequestIndication\_{user}.

**Link time** – **Post-build time** –

**Name** J1939RmUserRequestPGN [ECUC\_J1939Rm\_00026]

**Description** PGN supported to be requested from this module. The PGNs

84 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X All Variants

J1939Dcm, the name is fixed. In case of CDD, the name is

<span id="page-83-0"></span>supported by different modules should usually be disjunctive.

call the operation RequestIndication of the required port

<apiServicePrefix>\_RequestIndication. In case of RTE, J1939Rm will

required when the module uses transmission of requests or

**Parent Container** [J1939RmRteUser](#page-81-2)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 254

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value**

**Value Configuration**

**Value**

**Class**

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Range** 0 .. 262143

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucIntegerParamDef

false

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucBooleanParamDef

false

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

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucBooleanParamDef

false

false

false

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Enable the SendAck API for this module. In case of RTE, the operation

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** J1939RmUserSendRequest [ECUC\_J1939Rm\_00029]

**Description** Enable the SendRequest API for this module. In case of RTE, the operation SendRequest of the provided port J1939Rm\_SendRequest\_{user} is called.

**Pre-compile time** X All Variants

85 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** – **Post-build time** –

SendAck of the provided port J1939Rm\_SendAck\_{user} is called.

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** J1939RmUserSendAck [ECUC\_J1939Rm\_00030]

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** J1939RmUserTimeoutSupervision [ECUC\_J1939Rm\_00031]

**Description** Enable RequestTimeoutIndication and CancelRequestTimeout for this

RequestTimeoutIndication: In case of CDD, the name is

operation RequestTimeoutIndication of the required port J1939Rm\_RequestTimeoutIndication\_{user} is called.

CancelRequestTimeout: In case of RTE, the operation

J1939Rm\_CancelRequestTimeout\_{user} is called.

CancelRequestTimeout of the provided port

**Pre-compile time** X All Variants

**Description** J1939Rm User representing AUTOSAR COM. Supports requests for

[J1939RmComIPdu](#page-86-0) 0..\* Contains the configuration of an I-PDU that is to be

86 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Pre-compile time** X VARIANT-PRE-COMPILE

transmitted on request by COM.

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

<apiServicePrefix>\_RequestTimeoutIndication. In case of RTE, the

**Parent Container** [J1939RmRteUser](#page-81-2)

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_J1939Rm\_00067]

<span id="page-85-2"></span>COM I-PDUs.

true

**Container Name Multiplicity Scope / Dependency**

**Container Name** J1939RmComUser **Parent Container** [J1939RmUser](#page-75-1)

**Scope / Dependency** scope: local

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Configuration Parameters**

<span id="page-85-1"></span>**10.1.18 J1939RmComIPdu**

**Multiplicity**

**Multiplicity**

<span id="page-85-0"></span>**10.1.17 J1939RmComUser**

**Value**

**Class**

<span id="page-85-3"></span>module.

**SWS Item** [ECUC\_J1939Rm\_00032]

true

**Description** Contains the configuration of an I-PDU that is to be transmitted on

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

87 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-86-0"></span>request by COM.

**Name** J1939RmComIPduExtId1 [ECUC\_J1939Rm\_00081]

**Name** J1939RmComIPduExtId2 [ECUC\_J1939Rm\_00082]

**Description** Second extended identifier byte of the COM I-PDU.

**Description** First extended identifier byte of the COM I-PDU.

**Container Name** J1939RmComIPdu **Parent Container** [J1939RmComUser](#page-85-2)

**Parent Container** [J1939RmComIPdu](#page-86-0)

**Type** EcucIntegerParamDef

true

true

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Range** 0 .. 255

**Parent Container** [J1939RmComIPdu](#page-86-0)

**Type** EcucIntegerParamDef

true

true

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

88 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-87-0"></span>**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Name** J1939RmComIPduExtId3 [ECUC\_J1939Rm\_00083]

**Description** Third extended identifier byte of the COM I-PDU.

**Name** J1939RmComIPduPGN [ECUC\_J1939Rm\_00033]

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [J1939RmComIPdu](#page-86-0) **Description** PGN of the COM I-PDU.

**Type** EcucIntegerParamDef

true

**Parent Container** [J1939RmComIPdu](#page-86-0)

**Type** EcucIntegerParamDef

true

true

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

For details refer to the chapter 10.3 "Published Information" [\[4,](#page-9-5) SWS BSW General].

89 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager

**Name** J1939RmComIPduRef [ECUC\_J1939Rm\_00065]

**Description** Reference to the Pdu object representing the I-PDU.

**Parent Container** [J1939RmComIPdu](#page-86-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-88-0"></span>**10.2 Published Information**

<span id="page-88-1"></span>false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

<span id="page-89-0"></span>**A History of Constraints and Specification Items**

specification items do not appear as hyperlinks in the document.

**According to AUTOSAR Release R21-11**

[J1939Rm\\_00127\]](#page-22-1) [\[SWS\\_J1939Rm\\_00128\]](#page-22-2) [\[SWS\\_J1939Rm\\_00129\]](#page-22-3)

<span id="page-89-2"></span>**A.1.1 Added Traceables in R21-11**

<span id="page-89-3"></span>**A.1.2 Changed Traceables in R21-11**

<span id="page-89-4"></span>**A.1.3 Deleted Traceables in R21-11**

none

none

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-89-1"></span>**A.1 Constraint and Specification Item History of this Document**

[\[SWS\\_J1939Rm\\_00033\]](#page-25-3) [\[SWS\\_J1939Rm\\_00118\]](#page-20-6) [\[SWS\\_J1939Rm\\_00124\]](#page-19-5) [\[SWS\\_-](#page-22-1)

90 of 90 Document ID 611: AUTOSAR\_SWS\_SAEJ1939RequestManager