Vehicle-2-X Message

• Editorial Cleanup

• Initial release

**Document Title** Specification of Chinese

**Document Change History**

1 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 990

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional Specification](#page-18-0) 19

[7.1 Startup Behavior](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Shutdown Behavior](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 General Format Specification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 BSM Functional Specification](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.1 BSM Initialization](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20

[7.4.2 BSM Generation, Sending and Receiving, Frequency Man-](#page-19-3)

3 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[7.4.3 BSM Time Requirement](#page-20-0) . . . . . . . . . . . . . . . . . . . . . 21 [7.4.4 BSM Format Specification](#page-20-1) . . . . . . . . . . . . . . . . . . . 21 [7.4.5 Path History](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[agement](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.3 V2X Vehicle Data Provider](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 V2X Proxy](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 AUTOSAR CnV2xNet](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.6 AUTOSAR CnV2xSec](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.7 AUTOSAR V2xDm](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Architecture Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional Overview](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.1 Basic Safety Message \(BSM\)](#page-7-0) . . . . . . . . . . . . . . . . . . 8 [1.2.2 Road Side Information \(RSI\)](#page-7-1) . . . . . . . . . . . . . . . . . . 8 [1.2.3 Road Side Message \(RSM\)](#page-7-2) . . . . . . . . . . . . . . . . . . . 8 [1.2.4 Signal Phase and Time \(SPAT\)](#page-7-3) . . . . . . . . . . . . . . . . . 8 [1.2.5 MAP](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2.6 Position and Time Management\(POTI\)](#page-8-1) . . . . . . . . . . . . 9 [1.2.7 Identity Management](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9 [1.2.8 Frequency Management](#page-8-3) . . . . . . . . . . . . . . . . . . . . 9 [1.2.9 Messages Reception Service Via V2xDm](#page-8-4) . . . . . . . . . . . 9

**Contents**

[7.5 RSI Functional Specification](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5.1 RSI Reception Management](#page-22-1) . . . . . . . . . . . . . . . . . . 23 [7.5.2 RSI Format Specification](#page-22-2) . . . . . . . . . . . . . . . . . . . . 23 [7.6 RSM Functional Specification](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.6.1 RSM Reception Management](#page-22-4) . . . . . . . . . . . . . . . . . 23 [7.6.2 RSM Format Specification](#page-22-5) . . . . . . . . . . . . . . . . . . . 23 [7.7 SPAT Functional Specification](#page-22-6) . . . . . . . . . . . . . . . . . . . . . . . 23 [7.7.1 SPAT Reception Management](#page-22-7) . . . . . . . . . . . . . . . . . 23 [7.7.2 SPAT Format Specification](#page-23-0) . . . . . . . . . . . . . . . . . . . 24 [7.8 MAP Functional Specification](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.8.1 MAP Reception Management](#page-23-2) . . . . . . . . . . . . . . . . . . 24 [7.8.2 MAP Format Specification](#page-23-3) . . . . . . . . . . . . . . . . . . . 24 [7.9 Position and Time](#page-23-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.10 ID Management](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.11 Messages Reception Service Via V2xDm](#page-25-0) . . . . . . . . . . . . . . . . 26 [7.12 Error Classification](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.12.1 Development Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.12.2 Runtime Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.12.3 Transient Faults](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.12.4 Production Errors](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.12.5 Extended Production Errors](#page-26-3) . . . . . . . . . . . . . . . . . . . 27

[8 API specification](#page-27-0) 28

4 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[8.1 Imported types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Type definitions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.1 CnV2xMsg\\_RxParamsType](#page-27-3) . . . . . . . . . . . . . . . . . . . 28 [8.2.2 CnV2xMsg\\_RxParamsPresenceType](#page-28-0) . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.1 CnV2xMsg\\_Init](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.2 CnV2xMsg\\_GetVersionInfo](#page-29-2) . . . . . . . . . . . . . . . . . . . 30 [8.3.3 CnV2xMsg\\_GetRefTimePtr](#page-30-0) . . . . . . . . . . . . . . . . . . . 31 [8.3.4 CnV2xMsg\\_CheckDistance](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [8.3.5 CnV2xMsg\\_GetVehickeEventFlagsStatus](#page-31-1) . . . . . . . . . . . 32 [8.3.6 CnV2xMsg\\_PreparePseudonymChange](#page-32-0) . . . . . . . . . . . 33 [8.3.7 CnV2xMsg\\_CommitPseudonymChange](#page-33-0) . . . . . . . . . . . . 34 [8.3.8 CnV2xMsg\\_AbortPseudonymChange](#page-34-0) . . . . . . . . . . . . . 35 [8.3.9 CnV2xMsg\\_GetTime32](#page-34-1) . . . . . . . . . . . . . . . . . . . . . 35 [8.3.10 CnV2xMsg\\_SetPositionAndTime](#page-35-0) . . . . . . . . . . . . . . . . 36 [8.4 Callback notifications](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.4.1 CnV2xMsg\\_TxConfirmation](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [8.4.2 CnV2xMsg\\_RxIndication](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [8.4.3 CnV2xMsg\\_EncapConfirmation](#page-37-0) . . . . . . . . . . . . . . . . 38 [8.4.4 CnV2xMsg\\_DecapConfirmation](#page-38-0) . . . . . . . . . . . . . . . . 39 [8.5 Scheduled functions](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.5.1 CnV2xMsg\\_BsmBs\\_MainFunction](#page-39-0) . . . . . . . . . . . . . . . 40 [8.5.2 CnV2xMsg\\_Mgt\\_MainFunction](#page-39-1) . . . . . . . . . . . . . . . . . 40

[8.5.3 CnV2xMsg\\_RsiS\\_MainFunction](#page-40-0) . . . . . . . . . . . . . . . . 41 [8.5.4 CnV2xMsg\\_RsmS\\_MainFunction](#page-40-1) . . . . . . . . . . . . . . . 41 [8.5.5 CnV2xMsg\\_SpatS\\_MainFunction](#page-41-0) . . . . . . . . . . . . . . . 42 [8.5.6 CnV2xMsg\\_MapS\\_MainFunction](#page-41-1) . . . . . . . . . . . . . . . . 42 [8.5.7 CnV2xMsg\\_RxS\\_MainFunction](#page-42-0) . . . . . . . . . . . . . . . . 43 [8.6 Expected interfaces](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.1 Mandatory interfaces](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . 43 [8.6.2 Optional interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.7 Service Interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.7.1 Sender-Receiver-Interfaces](#page-43-2) . . . . . . . . . . . . . . . . . . . 44 [8.7.1.1 CnV2xMsgVdp](#page-43-3) . . . . . . . . . . . . . . . . . . . . . 44 [8.7.1.2 CnV2xApplRxIndicationBsm](#page-44-0) . . . . . . . . . . . . . . 45 [8.7.1.3 CnV2xApplRxIndicationzRsi](#page-44-1) . . . . . . . . . . . . . . 45 [8.7.1.4 CnV2xApplRxIndicationRsm](#page-45-0) . . . . . . . . . . . . . . 46 [8.7.1.5 CnV2xApplRxIndicationSpat](#page-45-1) . . . . . . . . . . . . . . 46 [8.7.1.6 CnV2xApplRxIndicationMap](#page-46-0) . . . . . . . . . . . . . . 47 [8.7.2 Client-Server-Interfaces](#page-46-1) . . . . . . . . . . . . . . . . . . . . . 47 [8.7.2.1 CnV2xMsgPoti](#page-46-2) . . . . . . . . . . . . . . . . . . . . . 47 [8.7.3 Implementation Data Types](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [8.7.3.1 BSM Data Element Types](#page-47-1) . . . . . . . . . . . . . . . 48 [8.7.3.2 BSM Data Frame Types](#page-71-0) . . . . . . . . . . . . . . . . 72 [8.7.4 Ports](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.7.4.1 CnV2xMsg\\_CnV2xMsg\\_Vdp](#page-99-1) . . . . . . . . . . . . . 100 [8.7.4.2 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationBSM](#page-99-2) 100 [8.7.4.3 CnV2xMsg\\_CnV2xMsg\\_Poti](#page-100-0) . . . . . . . . . . . . . . 101 [8.7.4.4 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationRSI](#page-100-1) 101 [8.7.4.5 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationRSM](#page-100-2) 101 [8.7.4.6 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationSPAT](#page-101-0) 102 [8.7.4.7 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationMAP](#page-101-1) 102

[9 Sequence diagrams](#page-102-0) 103

[10 Configuration specification](#page-110-0) 111

5 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[10.1 Containers and configuration parameters](#page-110-1) . . . . . . . . . . . . . . . . . 111 [10.1.1 Variants](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.1.2 CnV2xMsg](#page-110-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [10.1.3 CnV2xMsgGeneral](#page-110-4) . . . . . . . . . . . . . . . . . . . . . . . 111

[9.1 time Initialization](#page-102-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [9.2 Position and Time Update](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . 104 [9.3 BSM Generation and Transmission](#page-104-0) . . . . . . . . . . . . . . . . . . . . 105 [9.4 BSM Reception](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.5 RSI Reception](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [9.6 RSM Reception](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [9.7 SPAT Reception](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.8 MAP Reception](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [9.9 Update Pseudonym](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [9.10 Messages Reception via V2xDM](#page-109-0) . . . . . . . . . . . . . . . . . . . . . 110

[10.1.4 CnV2xMsgConfig](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.1.5 CnV2xMsgDmMsgConfig](#page-118-0) . . . . . . . . . . . . . . . . . . . . 119

[lease R23-11](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [B.1.1 Added Specification Items in R23-11](#page-121-2) . . . . . . . . . . . . . . 122 [B.1.2 Changed Specification Items in R23-11](#page-121-3) . . . . . . . . . . . . 122 [B.1.3 Deleted Specification Items in R23-11](#page-121-4) . . . . . . . . . . . . . 122

[A Not applicable requirements](#page-120-0) 121

[B Change history of AUTOSAR traceable items](#page-121-0) 122

6 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-121-1)

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module Chinese Vehicle-2-X Message (CnV2xMsg).

layer forms the Chinese V2X stack within the AUTOSAR architecture.

<span id="page-6-1"></span>**1.1 Architecture Overview**

<span id="page-6-2"></span>**1.2 Functional Overview**

ware architecture is shown in Figure 1.

on lower CnV2xNet module, and provides services to the V2xDm module.

This document specifies the functionality, API and the configuration of the AUTOSAR

The Chinese Vehicle-2-X Message together with the Chinese Vehicle-2-X Network (CnV2xNet), Chinese Vehicle-2-X Management (CnV2xM), Chinese Vehicle-2-X Security (CnV2xSec), Vehicle-2-X Data Manager (V2xDm) and the communication driver

The CnV2xMsg module is designed to be hardware independent. The CnV2xMsg module is dependent on services of Chinese V2X entities in the application layer and

Positioning of the CnV2xMsg module within the AUTOSAR BSW and the Layered Soft-

**Figure 1.1: AUTOSAR BSW software architecture - CnV2xMsg scope**

The CnV2xMsg module provides basic services of Basic Safety Message (BSM) and

The CnV2xMsg module implements the basic service of BSM sending and receiving, and RSI/RSM/SPAT/MAP receiving. Besides that, management functions including Frequency Management, POTI management and ID management related to BSM

7 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

supports related management functions for BSM exchange.

sending are also implemented in current CnV2xMsg module.

The BSM basic service is a message layer entity that operates the BSM protocol. It provides two services: sending and receiving of BSMs. The BSM basic service generates and sends BSMs to other Vehicles/RSUs or it receives BSMs from Vehicles and provides them to the applications. It may interface with the AUTOSAR application layer in order to collect relevant information for BSM generation. The BSM basic service uses the services provided by the protocol entities of the lower layers of the Chinese V2X stack to disseminate the BSM. Upon receiving a BSM, the BSM basic service makes the content of the BSM available to the V2X applications. Received BSMs can be given to the upper application layer via their standardized AUTOSAR service inter-

For sending and receiving BSMs, the BSM basic service part of the CnV2xMsg shall

The RSI service is a message layer entity that provides receiving of RSI messages. The RSI service receives RSIs from RSU and provides them to applications. Received RSIs can be given to the upper application layer via standardized AUTOSAR service

The RSM service is a Message layer entity that provides receiving of RSM messages. The RSM service receives RSMs from RSU and provides them to V2X applications. Received RSMs can be given to the upper application layer via standardized AUTOSAR

The SPAT service is a Message layer entity that provides receiving of SPAT messages. The SPAT service receives SPATs from RSU and provides them to V2X appli-

8 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-7-0"></span>**1.2.1 Basic Safety Message (BSM)**

face CnV2xApplRxIndicationBsm or via V2xDm.

provide the following sub-functions:

• BSM transmission management

• BSM reception management

<span id="page-7-1"></span>**1.2.2 Road Side Information (RSI)**

<span id="page-7-2"></span>**1.2.3 Road Side Message (RSM)**

<span id="page-7-3"></span>**1.2.4 Signal Phase and Time (SPAT)**

interface CnV2xApplRxIndicationRsi or via V2xDm.

service interface CnV2xApplRxIndicationRsm or via V2xDm.

For details see [\[1\]](#page-10-3) chapter 6.

• Encode BSM

• Decode BSM

cations. Received SPATs can be given to the upper application layer via standardized

The MAP service is a Message layer entity that provides receiving of MAP messages. The MAP service receives MAPs from RSU and provides them to V2X applications. Received MAPs can be given to the upper application layer via standardized AUTOSAR

POTI management in CnV2xMsg module gets position and time information from application layer and makes is available to itself, and also provides distances to CnV2xSec

CnV2xMsg shall implement of identity management including Vehicle ID and Message Count. From security and privacy perspective, these identities shall be changed when

CnV2xMsg shall control message sending frequency to lower layers according to chan-

If the received V2X messages are sent to application layer or PDUR via V2xDm module, the CnV2xMsg shall provides interface to V2xDm module. Upon receiving a message (BSM/RSI/RSM/SPAT/MAP), the CnV2xMsg makes the content of the message available to the V2xDm module. The received messages are given to the upper application layer by the V2xDm module via the standardized AUTOSAR service interface.

9 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

AUTOSAR service interface CnV2xApplRxIndicationSpat or via V2xDm.

service interface CnV2xApplRxIndicationMap or via V2xDm.

<span id="page-8-1"></span>**1.2.6 Position and Time Management(POTI)**

<span id="page-8-0"></span>**1.2.5 MAP**

module.

<span id="page-8-2"></span>**1.2.7 Identity Management**

pseudonym certificate updated.

<span id="page-8-3"></span>**1.2.8 Frequency Management**

nel state, vehicle state, Message Type, etc.

<span id="page-8-4"></span>**1.2.9 Messages Reception Service Via V2xDm**

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

API Application programming Interface

C-V2X Cellular based Vehicle to Everything

CnV2xMsg Chinese Vehicle-2-X Message CnV2xNet Chinese Vehicle-2-X Network CnV2xSec Chinese Vehicle-2-X Security

DEM Diagnostic Event Manager DET Default Error Tracer

NVM Non-Volatile Memory

SPAT Signal Phase And Time VDP Vehicle Data provider

EcuM Electronic Control Unit Manager

CCSA China Communications Standards Association

NTCAS National Technical Committee of Auto Standardization

10 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Abbreviation / Acronym: Description:**

BS Basic Service BSW Basic Software BSM Basic safety Message

DE Data Element

DF Data Frame

PH Path History POTI Position and Time RSI Road Side Information RSM Road Side Message RSU Roadside Unit

IF Interface

<span id="page-10-0"></span>**3 Related documentation**

<http://www.catarc.org.cn/>

communication

<http://www.ccsa.org.cn/>

<span id="page-10-2"></span>**3.2 Related specification**

quired specification for CnV2xMsg.

<span id="page-10-10"></span>[8] Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

General], which is also valid for CnV2xMsg.

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-10-7"></span>[5] Specification of Chinese Vehicle-2-X Network AUTOSAR\_CP\_SWS\_ChineseV2XNetwork

<span id="page-10-8"></span>[6] Requirements on Chinese Vehicle-2-X Communication AUTOSAR\_CP\_SRS\_ChineseV2XCommunication

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-5"></span>[3] Specification of Default Error Tracer

<span id="page-10-6"></span>[4] Specification of ECU State Manager

<span id="page-10-3"></span>[1] GB/T:Technical requirements and test methods of vehicular communication sys-

<span id="page-10-9"></span>[7] YD/T 3709-2020:Technical requirements of Message layer of LTE-based vehicular

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

tem based on LTE-V2X direct communication (Draft Edition:2022-04-01)

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

The Chinese V2X modules follow the technical requirements regarding the Day-1 scenarios defined by CCSA and NTCAS. Data types of RSI, RSM, SPAT and MAP messages, which are used in service interfaces, are also planed to develop in future re-

The current version does not yet support Messages Reception Service Via V2xDm because V2xDm is not currently available. This function will be supported in subsequent

12 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-11-1"></span>**4.1 Limitations**

lease.

releases.

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-12-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

mits it to one or more ECU's via in-vehicle networks.

function of DET Module [\[3\]](#page-10-5).

[8.3.1](#page-29-1) in this document.

<span id="page-12-4"></span>**5.4 V2X Proxy**

<span id="page-12-3"></span>**5.3 V2X Vehicle Data Provider**

[\[CP\\_SWS\\_CnV2xMsg\\_01101\]](#page-43-4)).

[\[CP\\_SWS\\_CnV2xMsg\\_01105\]](#page-44-3)).

[\[CP\\_SWS\\_CnV2xMsg\\_01107\]](#page-45-2)).

[\[CP\\_SWS\\_CnV2xMsg\\_01109\]](#page-45-3)).

[\[CP\\_SWS\\_CnV2xMsg\\_01111\]](#page-46-3)).

In development mode, CnV2xMsg module reports errors through the Det\_ReportError

The EcuM [\[4\]](#page-10-6) initializes the CnV2xMsg module by calling CnV2xMsg\_Init specified in

The CnV2xMsg module retrieves vehicle relevant data from the VDP application by using the Sender-Receiver-Interface CnV2xMsgVdp (see

The V2x Proxy is an Application that listens to every BSM via the Sender-Receiver-Interface CnV2xApplRxIndicationBsm (See [\[CP\\_SWS\\_CnV2xMsg\\_01103\]](#page-44-2)) and trans-

The CnV2xMsg module delivers received RSI data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationRsi (see

The CnV2xMsg module delivers received RSM data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationRsm (see

The CnV2xMsg module delivers received SPAT data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationSpat (see

The CnV2xMsg module delivers received MAP data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationMap (see

13 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

The CnV2xMsg module assumes a transmit request primitive (CnV2xNet\_Transmit [\[5\]](#page-10-7), see CnV2xSec\_ReqEncap, CnV2xSec\_ReqDecap, and CnV2xSec\_VehicleEventFlagsIndication, [\[CP\\_SWS\\_CnV2xMsg\\_01049\]](#page-42-3)) to be

Security mechanisms are configured by the CnV2xSec and are used by CnV2xMsg.The CnV2xMsg module assumes a request primitive (see

If the received V2X messages are sent to application layer or PDUR via V2xDm module, the CnV2xMsg module shall delivers the received messages to the V2xDm module. The CnV2xMsg module assumes a request primitive to be provided by the Vehicle-2-X

14 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[\[CP\\_SWS\\_CnV2xMsg\\_01049\]](#page-42-3)) to be provided by the CnV2xSec module.

<span id="page-13-0"></span>**5.5 AUTOSAR CnV2xNet**

<span id="page-13-1"></span>**5.6 AUTOSAR CnV2xSec**

<span id="page-13-2"></span>**5.7 AUTOSAR V2xDm**

Data Manager (V2xDm) module.

provided by the CnV2xNet.

[\[CP\\_SWS\\_CnV2xMsg\\_00105\]](#page-18-3) [\[CP\\_SWS\\_CnV2xMsg\\_00106\]](#page-18-4) [\[CP\\_SWS\\_CnV2xMsg\\_00107\]](#page-18-5) [\[CP\\_SWS\\_CnV2xMsg\\_00108\]](#page-19-4) [\[CP\\_SWS\\_CnV2xMsg\\_00109\]](#page-19-5) [\[CP\\_SWS\\_CnV2xMsg\\_00110\]](#page-18-6) [\[CP\\_SWS\\_CnV2xMsg\\_00111\]](#page-18-7) [\[CP\\_SWS\\_CnV2xMsg\\_00201\]](#page-19-6) [\[CP\\_SWS\\_CnV2xMsg\\_00403\]](#page-23-5) [\[CP\\_SWS\\_CnV2xMsg\\_00405\]](#page-23-6) [\[CP\\_SWS\\_CnV2xMsg\\_00406\]](#page-24-1) [\[SWS\\_CnV2xMsg\\_00202\]](#page-19-7)

[\[CP\\_SWS\\_CnV2xMsg\\_00404\]](#page-23-7)

[\[CP\\_SWS\\_CnV2xMsg\\_00401\]](#page-23-8) [\[CP\\_SWS\\_CnV2xMsg\\_00402\]](#page-23-9)

[\[CP\\_SWS\\_CnV2xMsg\\_00100\]](#page-18-8) [\[CP\\_SWS\\_CnV2xMsg\\_00204\]](#page-19-8) [\[CP\\_SWS\\_CnV2xMsg\\_01002\]](#page-27-4) [\[CP\\_SWS\\_CnV2xMsg\\_01003\]](#page-29-3) [\[CP\\_SWS\\_CnV2xMsg\\_01004\]](#page-29-4) [\[CP\\_SWS\\_CnV2xMsg\\_01009\]](#page-30-1) [\[CP\\_SWS\\_CnV2xMsg\\_01012\]](#page-31-2) [\[CP\\_SWS\\_CnV2xMsg\\_01014\]](#page-32-1) [\[CP\\_SWS\\_CnV2xMsg\\_01018\]](#page-33-1) [\[CP\\_SWS\\_CnV2xMsg\\_01024\]](#page-36-2) [\[CP\\_SWS\\_CnV2xMsg\\_01026\]](#page-36-3) [\[CP\\_SWS\\_CnV2xMsg\\_01030\]](#page-37-1) [\[CP\\_SWS\\_CnV2xMsg\\_01033\]](#page-38-2) [\[CP\\_SWS\\_CnV2xMsg\\_01036\]](#page-39-2) [\[CP\\_SWS\\_CnV2xMsg\\_01038\]](#page-39-3) [\[CP\\_SWS\\_CnV2xMsg\\_01041\]](#page-40-2) [\[CP\\_SWS\\_CnV2xMsg\\_01043\]](#page-40-3) [\[CP\\_SWS\\_CnV2xMsg\\_01045\]](#page-41-2) [\[CP\\_SWS\\_CnV2xMsg\\_01047\]](#page-41-3) [\[CP\\_SWS\\_CnV2xMsg\\_01049\]](#page-42-3) [\[CP\\_SWS\\_CnV2xMsg\\_01050\]](#page-43-5) [\[CP\\_SWS\\_CnV2xMsg\\_01056\]](#page-28-1) [\[CP\\_SWS\\_CnV2xMsg\\_01061\]](#page-31-3) [\[CP\\_SWS\\_CnV2xMsg\\_01102\]](#page-44-4) [\[CP\\_SWS\\_CnV2xMsg\\_01104\]](#page-44-5) [\[CP\\_SWS\\_CnV2xMsg\\_01106\]](#page-45-4) [\[CP\\_SWS\\_CnV2xMsg\\_01108\]](#page-45-5) [\[CP\\_SWS\\_CnV2xMsg\\_01110\]](#page-46-4) [\[CP\\_SWS\\_CnV2xMsg\\_01112\]](#page-46-5) [\[CP\\_SWS\\_CnV2xMsg\\_01201\]](#page-46-6) [\[CP\\_SWS\\_CnV2xMsg\\_02001\]](#page-47-2) [\[CP\\_SWS\\_CnV2xMsg\\_02002\]](#page-48-0) [\[CP\\_SWS\\_CnV2xMsg\\_02003\]](#page-48-1) [\[CP\\_SWS\\_CnV2xMsg\\_02004\]](#page-49-0) [\[CP\\_SWS\\_CnV2xMsg\\_02005\]](#page-50-0) [\[CP\\_SWS\\_CnV2xMsg\\_02006\]](#page-50-1) [\[CP\\_SWS\\_CnV2xMsg\\_02007\]](#page-51-0) [\[CP\\_SWS\\_CnV2xMsg\\_02008\]](#page-51-1)

5

The following tables reference the requirements specified in [\[6\]](#page-10-8) and links to the fulfill-

5

15 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-14-0"></span>**6 Requirements Tracing**

NTCAS

clock

**Requirement Description Satisfied by**

The implementation of Chinese V2X communication shall follow technical requirements given by CCSA and

The Chinese V2X communication shall use UTC time as the reference

The Chinese V2X communication shall use GCJ-02 coordinate system as the reference coordinate

BSM basic service of Chinese V2X message layer shall be compliant to CCSA Specification of Message layer

of LTE-based vehicular communication

ment of these.

<span id="page-14-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-14-4"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-14-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-14-1"></span>**[CP\_SRS\_CnV2X\_-**

**00100]**

**00201]**

**00203]**

**00501]**

4

5

5

16 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[\[CP\\_SWS\\_CnV2xMsg\\_02009\]](#page-52-0) [\[CP\\_SWS\\_CnV2xMsg\\_02010\]](#page-54-0) [\[CP\\_SWS\\_CnV2xMsg\\_02011\]](#page-54-1) [\[CP\\_SWS\\_CnV2xMsg\\_02012\]](#page-55-0) [\[CP\\_SWS\\_CnV2xMsg\\_02013\]](#page-55-1) [\[CP\\_SWS\\_CnV2xMsg\\_02014\]](#page-56-0) [\[CP\\_SWS\\_CnV2xMsg\\_02015\]](#page-56-1) [\[CP\\_SWS\\_CnV2xMsg\\_02016\]](#page-56-2) [\[CP\\_SWS\\_CnV2xMsg\\_02017\]](#page-57-0) [\[CP\\_SWS\\_CnV2xMsg\\_02018\]](#page-57-1) [\[CP\\_SWS\\_CnV2xMsg\\_02019\]](#page-57-2) [\[CP\\_SWS\\_CnV2xMsg\\_02020\]](#page-58-0) [\[CP\\_SWS\\_CnV2xMsg\\_02021\]](#page-58-1) [\[CP\\_SWS\\_CnV2xMsg\\_02022\]](#page-58-2) [\[CP\\_SWS\\_CnV2xMsg\\_02023\]](#page-59-0) [\[CP\\_SWS\\_CnV2xMsg\\_02024\]](#page-59-1) [\[CP\\_SWS\\_CnV2xMsg\\_02025\]](#page-59-2) [\[CP\\_SWS\\_CnV2xMsg\\_02026\]](#page-60-0) [\[CP\\_SWS\\_CnV2xMsg\\_02027\]](#page-61-0) [\[CP\\_SWS\\_CnV2xMsg\\_02028\]](#page-61-1) [\[CP\\_SWS\\_CnV2xMsg\\_02029\]](#page-62-0) [\[CP\\_SWS\\_CnV2xMsg\\_02030\]](#page-63-0) [\[CP\\_SWS\\_CnV2xMsg\\_02031\]](#page-71-1) [\[CP\\_SWS\\_CnV2xMsg\\_02032\]](#page-64-0) [\[CP\\_SWS\\_CnV2xMsg\\_02033\]](#page-64-1) [\[CP\\_SWS\\_CnV2xMsg\\_02034\]](#page-65-0) [\[CP\\_SWS\\_CnV2xMsg\\_02035\]](#page-66-0) [\[CP\\_SWS\\_CnV2xMsg\\_02036\]](#page-67-0) [\[CP\\_SWS\\_CnV2xMsg\\_02037\]](#page-68-0) [\[CP\\_SWS\\_CnV2xMsg\\_02038\]](#page-69-0) [\[CP\\_SWS\\_CnV2xMsg\\_02101\]](#page-71-2) [\[CP\\_SWS\\_CnV2xMsg\\_02102\]](#page-72-0) [\[CP\\_SWS\\_CnV2xMsg\\_02103\]](#page-73-0) [\[CP\\_SWS\\_CnV2xMsg\\_02104\]](#page-74-0) [\[CP\\_SWS\\_CnV2xMsg\\_02105\]](#page-75-0) [\[CP\\_SWS\\_CnV2xMsg\\_02106\]](#page-70-0) [\[CP\\_SWS\\_CnV2xMsg\\_02107\]](#page-76-0) [\[CP\\_SWS\\_CnV2xMsg\\_02108\]](#page-77-0) [\[CP\\_SWS\\_CnV2xMsg\\_02109\]](#page-77-1) [\[CP\\_SWS\\_CnV2xMsg\\_02110\]](#page-78-0) [\[CP\\_SWS\\_CnV2xMsg\\_02111\]](#page-78-1) [\[CP\\_SWS\\_CnV2xMsg\\_02112\]](#page-79-0) [\[CP\\_SWS\\_CnV2xMsg\\_02113\]](#page-79-1) [\[CP\\_SWS\\_CnV2xMsg\\_02114\]](#page-81-0) [\[CP\\_SWS\\_CnV2xMsg\\_02115\]](#page-81-1) [\[CP\\_SWS\\_CnV2xMsg\\_02116\]](#page-82-0) [\[CP\\_SWS\\_CnV2xMsg\\_02117\]](#page-82-1) [\[CP\\_SWS\\_CnV2xMsg\\_02118\]](#page-83-0) [\[CP\\_SWS\\_CnV2xMsg\\_02119\]](#page-83-1) [\[CP\\_SWS\\_CnV2xMsg\\_02120\]](#page-84-0) [\[CP\\_SWS\\_CnV2xMsg\\_02121\]](#page-84-1) [\[CP\\_SWS\\_CnV2xMsg\\_02122\]](#page-85-0) [\[CP\\_SWS\\_CnV2xMsg\\_02123\]](#page-86-0) [\[CP\\_SWS\\_CnV2xMsg\\_02124\]](#page-86-1) [\[CP\\_SWS\\_CnV2xMsg\\_02125\]](#page-87-0) [\[CP\\_SWS\\_CnV2xMsg\\_02126\]](#page-87-1) [\[CP\\_SWS\\_CnV2xMsg\\_02127\]](#page-91-0) [\[CP\\_SWS\\_CnV2xMsg\\_02128\]](#page-92-0) [\[CP\\_SWS\\_CnV2xMsg\\_02129\]](#page-88-0) [\[CP\\_SWS\\_CnV2xMsg\\_02130\]](#page-89-0) [\[CP\\_SWS\\_CnV2xMsg\\_02131\]](#page-90-0) [\[CP\\_SWS\\_CnV2xMsg\\_02132\]](#page-90-1)

4

**Requirement Description Satisfied by**

4

[\[CP\\_SWS\\_CnV2xMsg\\_02133\]](#page-91-1) [\[CP\\_SWS\\_CnV2xMsg\\_02134\]](#page-93-0) [\[CP\\_SWS\\_CnV2xMsg\\_02135\]](#page-93-1) [\[CP\\_SWS\\_CnV2xMsg\\_02136\]](#page-94-0) [\[CP\\_SWS\\_CnV2xMsg\\_02137\]](#page-96-0) [\[CP\\_SWS\\_CnV2xMsg\\_02138\]](#page-96-1) [\[CP\\_SWS\\_CnV2xMsg\\_02139\]](#page-97-0) [\[CP\\_SWS\\_CnV2xMsg\\_02140\]](#page-72-1) [\[CP\\_SWS\\_CnV2xMsg\\_02141\]](#page-74-1) [\[CP\\_SWS\\_CnV2xMsg\\_02142\]](#page-75-1) [\[CP\\_SWS\\_CnV2xMsg\\_02143\]](#page-88-1) [\[CP\\_SWS\\_CnV2xMsg\\_02144\]](#page-80-0) [\[CP\\_SWS\\_CnV2xMsg\\_07001\]](#page-99-3) [\[CP\\_SWS\\_CnV2xMsg\\_07002\]](#page-99-4) [\[CP\\_SWS\\_CnV2xMsg\\_07003\]](#page-100-3) [\[CP\\_SWS\\_CnV2xMsg\\_07004\]](#page-100-4) [\[CP\\_SWS\\_CnV2xMsg\\_07005\]](#page-100-5) [\[CP\\_SWS\\_CnV2xMsg\\_07006\]](#page-101-2) [\[CP\\_SWS\\_CnV2xMsg\\_07007\]](#page-101-3) [\[CP\\_SWS\\_CnV2xMsg\\_10057\]](#page-69-1) [\[SWS\\_CnV2xMsg\\_00205\]](#page-19-9)

[\[CP\\_SWS\\_CnV2xMsg\\_00206\]](#page-19-10)

[\[CP\\_SWS\\_CnV2xMsg\\_00209\]](#page-20-3) [\[CP\\_SWS\\_CnV2xMsg\\_00210\]](#page-20-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00213\]](#page-20-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00211\]](#page-20-6) [\[CP\\_SWS\\_CnV2xMsg\\_00214\]](#page-20-7) [\[CP\\_SWS\\_CnV2xMsg\\_00215\]](#page-20-8) [\[CP\\_SWS\\_CnV2xMsg\\_00216\]](#page-21-0) [\[CP\\_SWS\\_CnV2xMsg\\_00217\]](#page-21-1) [\[CP\\_SWS\\_CnV2xMsg\\_00218\]](#page-21-2) [\[CP\\_SWS\\_CnV2xMsg\\_00219\]](#page-21-3) [\[CP\\_SWS\\_CnV2xMsg\\_00220\]](#page-21-4) [\[CP\\_SWS\\_CnV2xMsg\\_00221\]](#page-21-5) [\[CP\\_SWS\\_CnV2xMsg\\_00222\]](#page-21-6) [\[CP\\_SWS\\_CnV2xMsg\\_00223\]](#page-22-8)

[\[CP\\_SWS\\_CnV2xMsg\\_00208\]](#page-19-11) [\[CP\\_SWS\\_CnV2xMsg\\_00212\]](#page-20-9) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-25-3) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-25-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00101\]](#page-18-9) [\[CP\\_SWS\\_CnV2xMsg\\_00203\]](#page-19-12) [\[CP\\_SWS\\_CnV2xMsg\\_00301\]](#page-22-9) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-25-3) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-25-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00102\]](#page-18-10) [\[CP\\_SWS\\_CnV2xMsg\\_00302\]](#page-22-10) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-25-3) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-25-4)

4

**Requirement Description Satisfied by**

The message layer of Chinese V2X communication shall meet the minimum criteria for data transmission when sending BSM

The message layer of Chinese V2X communication shall support critical

The message layer of Chinese V2X communication shall support priority setting for different types of BSMs

The message layer of Chinese V2X communication shall generate and send path histories in BSMs

The message layer of Chinese V2X communication shall manage BSM transmission in such a way that no outdated BSM will be transmitted

The message layer of Chinese V2X communication shall support receiving RSI messages

The message layer of Chinese V2X communication shall support receiving RSM messages

5

17 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

messages

BSM messages

<span id="page-16-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-16-4"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-16-6"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-16-5"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-16-3"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-16-0"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-16-1"></span>**[CP\_SRS\_CnV2X\_-**

**00502]**

**00503]**

**00504]**

**00506]**

**00507]**

**00508]**

**00509]**

[\[CP\\_SWS\\_CnV2xMsg\\_00103\]](#page-18-11) [\[CP\\_SWS\\_CnV2xMsg\\_00303\]](#page-22-11) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-25-3) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-25-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00104\]](#page-18-12) [\[CP\\_SWS\\_CnV2xMsg\\_00304\]](#page-23-10) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-25-3) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-25-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00230\]](#page-19-13)

[\[CP\\_SWS\\_CnV2xMsg\\_00410\]](#page-24-2) [\[CP\\_SWS\\_CnV2xMsg\\_00411\]](#page-24-3) [\[CP\\_SWS\\_CnV2xMsg\\_00413\]](#page-24-4) [\[CP\\_SWS\\_CnV2xMsg\\_00414\]](#page-24-5) [\[CP\\_SWS\\_CnV2xMsg\\_00415\]](#page-24-6) [\[CP\\_SWS\\_CnV2xMsg\\_00416\]](#page-24-7) [\[CP\\_SWS\\_CnV2xMsg\\_00417\]](#page-24-8) [\[CP\\_SWS\\_CnV2xMsg\\_00418\]](#page-24-9)

[\[SWS\\_CnV2xMsg\\_08001\]](#page-110-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-25-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-25-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-25-5) [\[CP\\_SWS\\_CnV2xMsg\\_01051\]](#page-42-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-25-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-25-5)

4

**Requirement Description Satisfied by**

The message layer of Chinese V2X communication shall support receiving SPAT messages

The message layer of Chinese V2X communication shall support receiving MAP messages

The Chinese V2X communication shall not transmit BSMs when it has

The Chinese V2X communication shall randomize the identifiers related to BSM to in order to support privacy

no valid certificates

pre-compile configuration

shall be compliant to ETSI Specification of Cooperative Awareness Basic Service

shall be compliant to ETSI Specifications of Decentralized Environmental Notification Basic

support receiving IVI messages

support receiving MAPEM messages

**Table 6.1: RequirementsTracing**

18 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

support receiving SPAT extended

<span id="page-17-9"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-17-4"></span>**[SRS\_V2X\_00711]** The V2X system's CA basic service

<span id="page-17-5"></span>**[SRS\_V2X\_00741]** The V2X system's DEN basic service

Service

<span id="page-17-6"></span>**[SRS\_V2X\_10001]** The V2X system's Facility layer shall

<span id="page-17-7"></span>**[SRS\_V2X\_10003]** The V2X system's Facility layer shall

<span id="page-17-8"></span>**[SRS\_V2X\_10004]** The V2X system's Facility layer shall

messages

<span id="page-17-0"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-17-1"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-17-2"></span>**[CP\_SRS\_CnV2X\_-**

<span id="page-17-3"></span>**[CP\_SRS\_CnV2X\_-**

**00510]**

**00511]**

**00604]**

**00605]**

<span id="page-18-0"></span>**7 Functional Specification**

MAP.

*[CnV2X\\_00501\)](#page-14-1)*

*[CnV2X\\_00508\)](#page-16-0)*

*[CnV2X\\_00509\)](#page-16-1)*

*[CnV2X\\_00510\)](#page-17-0)*

*[CnV2X\\_00511\)](#page-17-1)*

<span id="page-18-1"></span>**7.1 Startup Behavior**

*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

<span id="page-18-2"></span>**7.2 Shutdown Behavior**

The CnV2xMsg module operates the basic services of BSM, RSI, RSM, SPAT and

<span id="page-18-8"></span>**[CP\_SWS\_CnV2xMsg\_00100]**{DRAFT} dThe CnV2xMsg module shall implement the BSM Basic Service following technical requirements specified in [\[1\]](#page-10-3) [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_-](#page-14-1)*

<span id="page-18-9"></span>**[CP\_SWS\_CnV2xMsg\_00101]**{DRAFT} dThe CnV2xMsg module shall implement the RSI Basic Service following technical requirements specified in [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_-](#page-16-0)*

<span id="page-18-10"></span>**[CP\_SWS\_CnV2xMsg\_00102]**{DRAFT} dThe CnV2xMsg module shall implement the RSM Basic Service following technical requirements specified in [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_-](#page-16-1)*

<span id="page-18-11"></span>**[CP\_SWS\_CnV2xMsg\_00103]**{DRAFT} dThe CnV2xMsg module shall implement the SPAT Basic Service following technical requirements specified in [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_-](#page-17-0)*

<span id="page-18-12"></span>**[CP\_SWS\_CnV2xMsg\_00104]**{DRAFT} dThe CnV2xMsg module shall implement the MAP Basic Service following technical requirements specified in [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_-](#page-17-1)*

<span id="page-18-3"></span>**[CP\_SWS\_CnV2xMsg\_00105]**{DRAFT} dThe function CnV2xMsg\_Init (see Chapter 8.3.1) of the CnV2xMsg shall initialize the internal states of the CnV2xMsg module.c

<span id="page-18-4"></span>**[CP\_SWS\_CnV2xMsg\_00106]**{DRAFT} dThe function CnV2xMsg\_Init shall initialize the basic services of BSM, RSI, RSM, SPAT and MAP if the received V2X messages

<span id="page-18-7"></span>**[CP\_SWS\_CnV2xMsg\_00111]**{DRAFT} dThe function CnV2xMsg\_Init shall initialize message reception service (see chapter 8.5.7) if the received V2X messages are sent

<span id="page-18-5"></span>**[CP\_SWS\_CnV2xMsg\_00107]**{DRAFT} dWhen system start-up, the CnV2xMsg shall

<span id="page-18-6"></span>**[CP\_SWS\_CnV2xMsg\_00110]**{DRAFT} dWhen system shutdown, the CnV2xMsg

19 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

are directly sent to application layer via RTE.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

to application layer or PDUR via V2xDm module.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

shall store the last known heading value in NvM.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

read the heading value from NvM as the initial value.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

<span id="page-19-0"></span>**7.3 General Format Specification**

<span id="page-19-1"></span>**7.4 BSM Functional Specification**

the transmission of BSMs.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

<span id="page-19-2"></span>**7.4.1 BSM Initialization**

*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

ceived.c*[\(CP\\_SRS\\_CnV2X\\_00604\)](#page-17-2)*

[\[1\]](#page-10-3)).c*[\(CP\\_SRS\\_CnV2X\\_00508\)](#page-16-0)*

until the criteria is met.c*[\(CP\\_SRS\\_CnV2X\\_00502\)](#page-16-2)*

*[SRS\\_CnV2X\\_00501\)](#page-14-1)*

*[00501\)](#page-14-1)*

*[00100\)](#page-14-2)*

<span id="page-19-4"></span>**[CP\_SWS\_CnV2xMsg\_00108]**{DRAFT} dThe data elements which constitute the con-

<span id="page-19-5"></span>**[CP\_SWS\_CnV2xMsg\_00109]**{DRAFT} dThe data elements which constitute the content of the RSI, RSM, SPAT and MAP shall be compliant to [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_CnV2X\\_-](#page-14-2)*

<span id="page-19-6"></span>**[CP\_SWS\_CnV2xMsg\_00201]**{DRAFT} dBSM basic service initialization shall enable

<span id="page-19-7"></span>**[SWS\_CnV2xMsg\_00202]**{DRAFT} dThe function CnV2xMsg\_Init shall initialize the generation interval of BSM to default value (100ms) according to chapter 6.3.4 [\[1\]](#page-10-3).c

<span id="page-19-13"></span>**[CP\_SWS\_CnV2xMsg\_00230]**{DRAFT} dCnV2xMsg module shall begin to compose and send BSM messages when CnV2xMsg\_CommitPseudonymChange is first re-

<span id="page-19-12"></span>**[CP\_SWS\_CnV2xMsg\_00203]**{DRAFT} dThe BSM basic service shall periodically generate BSMs controlled by the frequency management (For details see chapter 6.3.4

<span id="page-19-8"></span>**[CP\_SWS\_CnV2xMsg\_00204]**{DRAFT} dThe generated BSMs shall be transmitted by the CnV2xNet using the API function CnV2xNet\_Transmit (see chapter 8.6.1)c*[\(CP\\_-](#page-14-1)*

<span id="page-19-9"></span>**[SWS\_CnV2xMsg\_00205]**{DRAFT} dThe BSM basic service shall receive BSMs via the callback function CnV2xMsg\_RxIndication (see chapter 8.4.2)c*[\(CP\\_SRS\\_CnV2X\\_-](#page-14-1)*

<span id="page-19-10"></span>**[CP\_SWS\_CnV2xMsg\_00206]**{DRAFT} dThe BSM basic service shall transmit a BSM only if the BSM meets the minimum criteria for BSM transmission specified in chapter 6.3.2 [\[1\]](#page-10-3). If at any time the BSM basic service cannot formulate a BSM that meets the minimum transmission criteria, the BSM basic service shall stop transmitting BSMs

<span id="page-19-11"></span>**[CP\_SWS\_CnV2xMsg\_00208]**{DRAFT} dFor the first regular BSM to be transmitted after the vehicle startup, the CnV2xMsg module shall generate this message within [0,100] ms since the minimum transmission criteria is met.c*[\(CP\\_SRS\\_CnV2X\\_00507\)](#page-16-3)*

20 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-19-3"></span>**7.4.2 BSM Generation, Sending and Receiving, Frequency Management**

tent of the BSM shall be compliant to [\[1\]](#page-10-3) [\[7\]](#page-10-9).c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

<span id="page-20-3"></span>**[CP\_SWS\_CnV2xMsg\_00209]**{DRAFT} dWhen a critical-event trigger condition (for details see chapter 6.3.3 [\[1\]](#page-10-3)) is first satisfied, the CnV2xMsg module shall cancel the next BSM transmission, and generate a critical BSM immediately and sent it out as soon as possible. CnV2xMsg module shall include all valid critical event flags (up to the time of BSM composition) into this BSM. During the time that the trigger condition is valid, the CnV2xMsg module shall generate critical BSM with a default period of 100 ms starting at the time of the above critical BSM is generated.c*[\(CP\\_SRS\\_CnV2X\\_00503\)](#page-16-4)*

<span id="page-20-4"></span>**[CP\_SWS\_CnV2xMsg\_00210]**{DRAFT} dWhen a specific trigger condition is invalid, the corresponding critical key event flag carried in the BSM message shall be can-

<span id="page-20-6"></span>**[CP\_SWS\_CnV2xMsg\_00211]**{DRAFT} dThe path history information shall be carried in the first BSM after the time elapsed since the last BSM carries path history informa-

<span id="page-20-9"></span>**[CP\_SWS\_CnV2xMsg\_00212]**{DRAFT} dThe CnV2xMsg module shall make sure the time deviation between the value indicated by DSecond in BSM and the UTC time

<span id="page-20-5"></span>**[CP\_SWS\_CnV2xMsg\_00213]**{DRAFT} dThe priority value of a regular BSM message (without carrying critical flags) shall be set to 112 . The priority value of a critical BSM

<span id="page-20-7"></span>**[CP\_SWS\_CnV2xMsg\_00214]**{DRAFT} dThe CnV2xMsg module shall clear path history cache when the security entity changes its pseudonym certificate.c*[\(CP\\_SRS\\_-](#page-16-5)*

<span id="page-20-8"></span>**[CP\_SWS\_CnV2xMsg\_00215]**{DRAFT} dFor the seting of DF\_PathHistoryPoint included in DF\_PathHistoryPointList for a BSM that includes path history information, The CnV2xMsg module shall select the corresponding data frame format according to the actual size of the data to be sent, and the larger data frame format shall not be

21 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

message (carrying critical flags) shall be set to 208 .c*[\(CP\\_SRS\\_CnV2X\\_00504\)](#page-16-6)*

tion is equal to or greater than 500 ms.c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

generating the BSM less than 150 ms.c*[\(CP\\_SRS\\_CnV2X\\_00507\)](#page-16-3)*

For details about BSM data format refer to the following documents:

used to send the smaller size data.c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

celed.c*[\(CP\\_SRS\\_CnV2X\\_00503\)](#page-16-4)*

<span id="page-20-0"></span>**7.4.3 BSM Time Requirement**

<span id="page-20-1"></span>**7.4.4 BSM Format Specification**

See [\[1\]](#page-10-3) chapter 6.3.1 and chapter 6.3.2

See [\[7\]](#page-10-9) chapter 5

<span id="page-20-2"></span>**7.4.5 Path History**

*[CnV2X\\_00506\)](#page-16-5)*

<span id="page-21-0"></span>**[CP\_SWS\_CnV2xMsg\_00216]**{DRAFT} dCnV2xMsg\_PathHistoryType shall not include any additional data that already exist in other part of the BSM.c*[\(CP\\_SRS\\_-](#page-16-5)*

<span id="page-21-1"></span>**[CP\_SWS\_CnV2xMsg\_00217]**{DRAFT} dThe CnV2xMsg module shall include path history point in DF\_PathHistory for a BSM that includes path history information, and the length of path history (i.e. the distance between the first path history point and last path history point) shall equal to or greater than vMinPHistDistance (200 m) and no

• After the vehicle selects a new pseudonym certificate, the physical distance between the current vehicle's position and the position that the vehicles starting to use the current pseudonym certificate is less than vMinPHistDistance (200 m);

• The position information is unavailable, and the length of path history is less than

• The number of path history points included in BSM is greater than vMaxPHist-Points, and the length of path history is still less than vMinPHistDistance (200

<span id="page-21-2"></span>**[CP\_SWS\_CnV2xMsg\_00218]**{DRAFT} dThe CnV2xMsg module shall maintain a vehicle path comprised of data elements derived from the Positioning Subsystem sampled at a periodic time interval (typically the same as the rate of BSM transmissions) representing the vehicle's recent movement over a corresponding distance.c*[\(CP\\_-](#page-16-5)*

<span id="page-21-3"></span>**[CP\_SWS\_CnV2xMsg\_00219]**{DRAFT} dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with path history points such that the perpendicular distance between any point on the vehicle path and the straight line connecting its two adjacent path history points is less than vPathPerpendicularDist (1 m). (For details,

<span id="page-21-4"></span>**[CP\_SWS\_CnV2xMsg\_00220]**{DRAFT} dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with the minimum number of path history points, which are selected from a subset of the available vehicle position data.c*[\(CP\\_SRS\\_CnV2X\\_-](#page-16-5)*

<span id="page-21-5"></span>**[CP\_SWS\_CnV2xMsg\_00221]**{DRAFT} dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with path history points in chronological time-ordered path history points, with the The first path history point being generating time is the

Note: Time-ordered path history points are not required to be spaced equally in time.

<span id="page-21-6"></span>**[CP\_SWS\_CnV2xMsg\_00222]**{DRAFT} dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with not more than vMaxPHistPoints points(15) from the

22 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

closest in time to the current UTC time.c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

more than vMaxPHistDistance (400 m), unless the following conditions:

Note: path history related parameter setting is listed in [\[1\]](#page-10-3), Appendix B.

*[CnV2X\\_00506\)](#page-16-5)*

m).

c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

*[SRS\\_CnV2X\\_00506\)](#page-16-5)*

*[00506\)](#page-16-5)*

vMinPHistDistance(200 m);

see [\[1\]](#page-10-3) appendix B)c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

computed set of points.c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

<span id="page-22-8"></span>**[CP\_SWS\_CnV2xMsg\_00223]**{DRAFT} dThe offset value of each path history point shall be based on CnV2xMsg\_Position3DType in the BSM.c*[\(CP\\_SRS\\_CnV2X\\_00506\)](#page-16-5)*

<span id="page-22-9"></span>**[CP\_SWS\_CnV2xMsg\_00301]**{DRAFT} dUpon receiving a RSI, the RSI service makes the content of the RSI available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received RSIs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationRsi or via V2xDm. It can be configured by CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c*[\(CP\\_SRS\\_CnV2X\\_-](#page-16-0)*

<span id="page-22-10"></span>**[CP\_SWS\_CnV2xMsg\_00302]**{DRAFT} dUpon receiving a RSM, the RSM service makes the content of the RSM available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received RSMs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationRsm or via V2xDm. It can be configured by CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c*[\(CP\\_SRS\\_-](#page-16-1)*

<span id="page-22-11"></span>**[CP\_SWS\_CnV2xMsg\_00303]**{DRAFT} dUpon receiving a SPAT, the SPAT service makes the content of the SPAT available to the V2X applications (for details see [\[7\]](#page-10-9)

23 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

For details about RSI data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

For details about RSM data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

<span id="page-22-0"></span>**7.5 RSI Functional Specification**

<span id="page-22-1"></span>**7.5.1 RSI Reception Management**

<span id="page-22-2"></span>**7.5.2 RSI Format Specification**

<span id="page-22-3"></span>**7.6 RSM Functional Specification**

<span id="page-22-4"></span>**7.6.1 RSM Reception Management**

<span id="page-22-5"></span>**7.6.2 RSM Format Specification**

<span id="page-22-6"></span>**7.7 SPAT Functional Specification**

<span id="page-22-7"></span>**7.7.1 SPAT Reception Management**

*[00508\)](#page-16-0)*

*[CnV2X\\_00509\)](#page-16-1)*

chapter 5). Received SPATs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationSpat or via V2xDm. It can be configured by CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c*[\(CP\\_SRS\\_-](#page-17-0)*

<span id="page-23-10"></span>**[CP\_SWS\_CnV2xMsg\_00304]**{DRAFT} dUpon receiving a MAP, the MAP service makes the content of the MAP available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received MAPs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationMap or via V2xDm. It can be configured by CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c*[\(CP\\_SRS\\_-](#page-17-1)*

<span id="page-23-8"></span>**[CP\_SWS\_CnV2xMsg\_00401]**{DRAFT} dGCJ-02 shall be used as the reference co-

<span id="page-23-9"></span>**[CP\_SWS\_CnV2xMsg\_00402]**{DRAFT} dHeading shall describe the direction of the vehicle reference point, and its value increases clockwise from north as defined in [\[7\]](#page-10-9).c

<span id="page-23-5"></span>**[CP\_SWS\_CnV2xMsg\_00403]**{DRAFT} dThe function CnV2xMsg\_CheckDistance shall provide the currently distance between current position and the position where

<span id="page-23-7"></span>**[CP\_SWS\_CnV2xMsg\_00404]**{DRAFT} dThe function CnV2xMsg\_GetRefTimePtr shall provide an address pointer to 32 bit data containing the current UTC Time.c*[\(CP\\_-](#page-14-4)*

<span id="page-23-6"></span>**[CP\_SWS\_CnV2xMsg\_00405]**{DRAFT} dThe function CnV2xMsg\_CalcDistance shall calculate the distance between two geographical points.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

24 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

the current Pseudonym beginning to be used.c*[\(CP\\_SRS\\_CnV2X\\_00100\)](#page-14-2)*

For details about SPAT data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

For details about MAP data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

ordinate system as defined in [\[1\]](#page-10-3).c*[\(CP\\_SRS\\_CnV2X\\_00203\)](#page-14-3)*

*[CnV2X\\_00510\)](#page-17-0)*

*[CnV2X\\_00511\)](#page-17-1)*

<span id="page-23-0"></span>**7.7.2 SPAT Format Specification**

<span id="page-23-1"></span>**7.8 MAP Functional Specification**

<span id="page-23-2"></span>**7.8.1 MAP Reception Management**

<span id="page-23-3"></span>**7.8.2 MAP Format Specification**

<span id="page-23-4"></span>**7.9 Position and Time**

*[\(CP\\_SRS\\_CnV2X\\_00203\)](#page-14-3)*

*[SRS\\_CnV2X\\_00201\)](#page-14-4)*

<span id="page-24-1"></span>**[CP\_SWS\_CnV2xMsg\_00406]**{DRAFT} dCnV2xMsg module shall update and record the vehicle position when received CnV2xMsg\_CommitPseudonymChange, which is used for calculating the distance by the function CnV2xMsg\_CheckDistance.c*[\(CP\\_-](#page-14-2)*

<span id="page-24-2"></span>**[CP\_SWS\_CnV2xMsg\_00410]**{DRAFT} dThe CnV2xMsg module shall implement the identity management. Specific modules shall be notified with the current identity to ensure a consistent value is used in each layer of Chinese V2X stack.c*[\(CP\\_SRS\\_-](#page-17-3)*

<span id="page-24-3"></span>**[CP\_SWS\_CnV2xMsg\_00411]**{DRAFT} dWhen received the pseudonym certificate change from CnV2xSec, CnV2xMsg module shall change application identifiers (Vehicle ID and Message count), and inform the CnV2xNet module the changes. Those changes are necessary to ensure the privacy of the vehicle.c*[\(CP\\_SRS\\_CnV2X\\_00605\)](#page-17-3)*

<span id="page-24-4"></span>**[CP\_SWS\_CnV2xMsg\_00413]**{DRAFT} dThe CnV2xMsg\_Mgt\_MainFunction shall be

<span id="page-24-5"></span>**[CP\_SWS\_CnV2xMsg\_00414]**{DRAFT} dThe CnV2xMsg shall initiate a change of the identifiers within two phases. A first prepare phase and a second commit or abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful, the commit phase shall be initiated, if the first phase was unsuccessful, the abort phase shall be initiated.c*[\(CP\\_SRS\\_CnV2X\\_00605\)](#page-17-3)*

<span id="page-24-6"></span>**[CP\_SWS\_CnV2xMsg\_00415]**{DRAFT} dIn the prepare phase, the API CnV2xMsg\_PreparePseudonymChange() shall be called by CnV2xSec and then CnV2xNet\_PrepareAppLayerIdChange() shall be called by CnV2xMsg.c*[\(CP\\_SRS\\_-](#page-17-3)*

<span id="page-24-7"></span>**[CP\_SWS\_CnV2xMsg\_00416]**{DRAFT} dIn the commit phase, the API CnV2xMsg\_CommitPseudonymChange() shall be called by CnV2xSec and then CnV2xNet\_CommitAppLayerIdChange() shall be called by CnV2xMsg. After that new Pseudonym certificate and Pseudonym Count value shall take effect, V2X Message

<span id="page-24-8"></span>**[CP\_SWS\_CnV2xMsg\_00417]**{DRAFT} dIn the abort phase, the API CnV2xMsg\_CommitPseudonymChange() shall be called by CnV2xSec and then CnV2xNet\_AbortAppLayerIdChange() shall be called.c*[\(CP\\_SRS\\_CnV2X\\_00605\)](#page-17-3)*

<span id="page-24-9"></span>**[CP\_SWS\_CnV2xMsg\_00418]**{DRAFT} dWhen the vehicle Event Flags are changed to the status that all bits are unset or from the status that all bits are unset to the status that any bit is set, the function CnV2xMsg\_GetVehicleEventFlagsStatus shall be called by CnV2xSec to initiate a change of the pseudonym certificate.c*[\(CP\\_SRS\\_CnV2X\\_-](#page-17-3)*

25 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

with old Pseudonym count value shall be discarded.c*[\(CP\\_SRS\\_CnV2X\\_00605\)](#page-17-3)*

used to manage identifier changes.c*[\(CP\\_SRS\\_CnV2X\\_00605\)](#page-17-3)*

*[SRS\\_CnV2X\\_00100\)](#page-14-2)*

*[CnV2X\\_00605\)](#page-17-3)*

*[CnV2X\\_00605\)](#page-17-3)*

*[00605\)](#page-17-3)*

<span id="page-24-0"></span>**7.10 ID Management**

<span id="page-25-0"></span>**7.11 Messages Reception Service Via V2xDm**

<span id="page-25-3"></span>**[CP\_SWS\_CnV2xMsg\_00306]**{DRAFT} d

*[CnV2X\\_00510,](#page-17-0) [CP\\_SRS\\_CnV2X\\_00511\)](#page-17-1)*

<span id="page-25-4"></span>**[CP\_SWS\_CnV2xMsg\_00307]**{DRAFT} d

BSM 111(Non-Emergeny vehicle,regular BSM)

*[SRS\\_CnV2X\\_00510,](#page-17-0) [CP\\_SRS\\_CnV2X\\_00511\)](#page-17-1)*

RSI 3620(Static roadside information)

<span id="page-25-1"></span>**7.12 Error Classification**

API function called before the CnV2xMsg module

has been fully initialized

<span id="page-25-2"></span>**7.12.1 Development Errors**

**Msg** d

c*()*

*[V2X\\_00741,](#page-17-5) [SRS\\_V2X\\_10001,](#page-17-6) [SRS\\_V2X\\_10003,](#page-17-7) [SRS\\_V2X\\_10004\)](#page-17-8)*

<span id="page-25-5"></span>**[CP\_SWS\_CnV2xMsg\_00305]**{DRAFT} dIf the received V2X messages are configured to be sent to V2xDm module, the received messages shall be sent via the callback function V2xDm\_RxIndication (see chapter 8.6.2).c*[\(SRS\\_V2X\\_00711,](#page-17-4) [SRS\\_-](#page-17-5)*

AIDs need to be assigned to the corresponding instance of the configuration container of CnV2xMsgConfig (see Chapter 10.1.5). The CnV2xMsg module shall check whether the AID of the received message matches the configuration as specified in [SWS\_CnV2xMsg\_00307]. If not, the message shall be discarded.c*[\(CP\\_-](#page-16-3) [SRS\\_CnV2X\\_00507,](#page-16-3) [CP\\_SRS\\_CnV2X\\_00508,](#page-16-0) [CP\\_SRS\\_CnV2X\\_00509,](#page-16-1) [CP\\_SRS\\_-](#page-17-0)*

*Message Type AID Rx/Tx*

RSM 3623 Rx only SPAT 3619 Rx only MAP 3618 Rx only

c*[\(CP\\_SRS\\_CnV2X\\_00507,](#page-16-3) [CP\\_SRS\\_CnV2X\\_00508,](#page-16-0) [CP\\_SRS\\_CnV2X\\_00509,](#page-16-1) [CP\\_-](#page-17-0)*

**[CP\_SWS\_CnV2xMsg\_00501] Definiton of development errors in module CnV2x**

26 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_E\_UNINIT 0x04

*Type of error Related error code Error value* API service called with wrong parameter CNV2XMSG\_E\_PARAM 0x01 API service called with invalid pointer CNV2XMSG\_E\_PARAM\_POINTER 0x02 CnV2xMsg initialization failed CNV2XMSG\_E\_INIT\_FAILED 0x03

112 (Non-Emergency vehicle, event-triggered BSM)

113(Emergency vehicle, regular BSM) 114(Emergency vehicle, event-triggered BSM) 3617(for V2X terminal installed after market )

3621(Semi-dynamic roadside information) 3622(Dynamic roadside information)

AUTOSAR CP R23-11

Rx and Tx

Rx only

<span id="page-26-0"></span>**7.12.2 Runtime Errors**

There is no runtime errors.

<span id="page-26-1"></span>**7.12.3 Transient Faults**

There is no Transient Faults.

<span id="page-26-2"></span>**7.12.4 Production Errors**

There is no production errors.

<span id="page-26-3"></span>**7.12.5 Extended Production Errors**

There is no extended production errors.

27 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-27-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

**[CP\_SWS\_CnV2xMsg\_01001] Definition of imported datatypes of module CnV2x**

CnV2x\_GeneralTypes.h CnV2x\_CbrType (draft) CnV2x\_GeneralTypes.h CnV2x\_Layer2IdType (draft) CnV2x\_GeneralTypes.h CnV2x\_MaxDataRateType (draft) CnV2x\_GeneralTypes.h CnV2x\_NetTxResultType (draft) CnV2x\_GeneralTypes.h CnV2x\_NetworkProtocolType (draft) CnV2x\_GeneralTypes.h CnV2x\_TrafficPeriodType (draft)

CnV2xNet.h CnV2xNet\_TxParamsType (draft) CnV2x\_GeneralTypes.h CnV2xSec\_SecReportType (draft) CnV2x\_Sec.h CnV2xSec\_SecProfileType (draft)

CnV2x\_Sec.h CnV2xSec\_SecReturnType (draft)

<span id="page-27-4"></span>**[CP\_SWS\_CnV2xMsg\_01002]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_RxParamsPresenceType](#page-28-2) *Comment* Mark optional child present or not

*Comment* DSMP protocol version type. Range: 0..7

5

28 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Std\_Types.h Std\_VersionInfoType

CnV2x\_GeneralTypes.h CnV2xNet\_TxParamsPresenceType (draft)

<span id="page-27-1"></span>**8.1 Imported types**

**Msg** d

CnV2xNet

CnV2xSec

<span id="page-27-2"></span>**8.2 Type definitions**

**V2xMsg\_RxParamsType** d

*Kind* Structure

*Elements*

<span id="page-27-3"></span>**8.2.1 CnV2xMsg\_RxParamsType**

*Name* CnV2xMsg\_RxParamsType (draft)

<span id="page-27-5"></span>presence

DsmpVersion

Aid

*Type* uint8

*Type* uint64

c*()*

4 *Comment* The value of the AID (Application Identifier)

*Comment* Source MAC address of V2X-CN packet

*Comment* Destination MAC address of V2X-CN packet

*Comment* Specify the priority of V2X-CN message

<span id="page-28-1"></span>**[CP\_SWS\_CnV2xMsg\_01056]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

29 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit SourceMACAddr 0x08 Bit 3: Optional child present bit DestinationLayer2Id 0x04 Bit 2: Optional child present bit Cbr 0x02 Bit 1: Optional child present

bit MaxdataRate 0x01 Bit 0 (LSB): Optional child

<span id="page-28-2"></span>present

*Comment* Indication of Channel busy ratio

*Type* CnV2x\_MaxDataRateType *Comment* Indication of Max data rate

*Type* CnV2x\_Layer2IdType

*Type* CnV2x\_Layer2IdType

*Type* CnV2x\_CbrType

SourceLayer2Id

DestinationLayer2Id

*Type* uint8

Priority

Cbr

*Variation* –

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Elements*

MaxDataRate

<span id="page-28-0"></span>**8.2.2 CnV2xMsg\_RxParamsPresenceType**

*Name* CnV2xMsg\_RxParamsPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_RxParamsType **Tags:** atp.Status=draft

**V2xMsg\_RxParamsPresenceType** d

*Description* Wraps Network layer parameters from CnV2xNet **Tags:** atp.Status=draft

<span id="page-29-3"></span>**[CP\_SWS\_CnV2xMsg\_01003]**{DRAFT} **Definition of API function CnV2xMsg\_Init**

**[CP\_SWS\_CnV2xMsg\_01053]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise the development error

<span id="page-29-4"></span>**[CP\_SWS\_CnV2xMsg\_01004]**{DRAFT} **Definition of API function CnV2xMsg\_Get**

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

5

30 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Std\_VersionInfoType\* VersionInfoPtr

<span id="page-29-0"></span>**8.3 Function definitions**

*Service Name* CnV2xMsg\_Init (draft) *Syntax* void CnV2xMsg\_Init (

)

*Description* Initialize the CnV2xMsg module

void\* CfgPtr

*Parameters (in)* CfgPtr Points to a null pointer

**Tags:** atp.Status=draft

<span id="page-29-1"></span>**8.3.1 CnV2xMsg\_Init**

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xMsg.h

CNV2XMSG\_E\_INIT\_FAILED.c*()*

<span id="page-29-2"></span>**8.3.2 CnV2xMsg\_GetVersionInfo**

*Service Name* CnV2xMsg\_GetVersionInfo (draft) *Syntax* void CnV2xMsg\_GetVersionInfo (

)

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**VersionInfo** d

*Service ID [hex]* 0x2

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

4

**[CP\_SWS\_CnV2xMsg\_01005]**{DRAFT} dIf CnV2xMsgDevErrorDetect (for details see Chapter 10.1.3) is enabled: If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code CNV2XMSG\_E\_PARAM\_POINTER shall be reported to the

<span id="page-30-1"></span>**[CP\_SWS\_CnV2xMsg\_01009]**{DRAFT} **Definition of API function CnV2xMsg\_Get**

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

*Available via* CnV2xMsg.h

<span id="page-30-0"></span>**8.3.3 CnV2xMsg\_GetRefTimePtr**

*Service Name* CnV2xMsg\_GetRefTimePtr (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_GetRefTimePtr (

const uint32\*\* RefTimePtr

*Parameters (out)* RefTimePtr Pointer to the current time information.

*Description* Provides a pointer to the time reference of the Chinese V2X Stack.

**Tags:** atp.Status=draft

*Return value* Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

**[CP\_SWS\_CnV2xMsg\_01010]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

**[CP\_SWS\_CnV2xMsg\_01011]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter RefTimePtr for being valid. If the check fails, the function shall raise the development error CNV2XMSG\_E\_PARAM\_POINTER.c*()*

31 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

DET module.c*()*

**RefTimePtr** d

*Service ID [hex]* 0x3

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-31-2"></span>**[CP\_SWS\_CnV2xMsg\_01012]**{DRAFT} **Definition of API function CnV2xMsg\_**

*Parameters (out)* Distance Distance between geographical points A and B [m]

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

*Description* Check the distance between the current geographical point and the point when the CnV2xSec commit the pseudonym certificate change on elevation 0.

**[CP\_SWS\_CnV2xMsg\_01013]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter Distance for being valid. If the check fails, the function shall raise the development error CNV2XMSG\_E\_PARAM\_POINTER.c*()*

<span id="page-31-3"></span>**[CP\_SWS\_CnV2xMsg\_01061]**{DRAFT} **Definition of API function CnV2xMsg\_Get**

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

32 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

change rejected

[CnV2xMsg\\_VehicleEventFlagsType\\*\\*](#page-61-2) vehicleEventFlagsPtr

change rejected

<span id="page-31-0"></span>**8.3.4 CnV2xMsg\_CheckDistance**

*Service Name* CnV2xMsg\_CheckDistance (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_CheckDistance ( float32\* Distance

**Tags:** atp.Status=draft

<span id="page-31-1"></span>**8.3.5 CnV2xMsg\_GetVehickeEventFlagsStatus**

*Service Name* CnV2xMsg\_GetVehickeEventFlagsStatus (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_GetVehickeEventFlagsStatus (

*Parameters (out)* vehicleEventFlagsPtr Pointer to the current Event flags status.

*Description* Provides a pointer to the current vehicle event status. **Tags:** atp.Status=draft

**CheckDistance** d

*Service ID [hex]* 0x4

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**VehickeEventFlagsStatus** d

*Service ID [hex]* 0x5

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**[CP\_SWS\_CnV2xMsg\_01062]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter vehicleEventFlagsPtr for being valid. If the check fails, the function shall raise the development error

<span id="page-32-1"></span>**[CP\_SWS\_CnV2xMsg\_01014]**{DRAFT} **Definition of API function CnV2xMsg\_Pre-**

module.

certificate and hereby the Msg count and Vehicle ID is about to be changed.

*Description* By this API primitive the CnV2xMsg module gets an indication that the given Pseudonym

**[CP\_SWS\_CnV2xMsg\_01015]**{DRAFT} dThe function CnV2xMsg\_PreparePseudonymChange shall prepare the setting of message

**[CP\_SWS\_CnV2xMsg\_01016]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

33 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

pseudonymCount16 Oder of the Pseudonym certificate change correspond to specific

message type . This count value is created in the CnV2xSec

CNV2XMSG\_E\_PARAM\_POINTERc*()*

**parePseudonymChange** d

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-32-0"></span>**8.3.6 CnV2xMsg\_PreparePseudonymChange**

*Service Name* CnV2xMsg\_PreparePseudonymChange (draft) *Syntax* void CnV2xMsg\_PreparePseudonymChange ( uint16 msgClass, uint16 pseudonymCount16

*Parameters (in)* msgClass Indicate message Class

**Tags:** atp.Status=draft

count and vehicle ID used for packet transmission.c*()*

)

<span id="page-33-0"></span>**8.3.7 CnV2xMsg\_CommitPseudonymChange**

*Service Name* CnV2xMsg\_CommitPseudonymChange (draft)

*Parameters (in)* msgClass Indicate message Class

**Tags:** atp.Status=draft

ID used for packet transmission and clean the path history.c*()*

via an API call to CnV2xMsg\_PreparePseudonymChange.

)

*Syntax* Std\_ReturnType CnV2xMsg\_CommitPseudonymChange ( uint16 msgClass, uint16 pseudonymCount16

**CommitPseudonymChange** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-33-1"></span>**[CP\_SWS\_CnV2xMsg\_01018]**{DRAFT} **Definition of API function CnV2xMsg\_**

module.

change rejected

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

*Description* This function is called by the CnV2xSec module when all modules are OK with the pseudonym

**[CP\_SWS\_CnV2xMsg\_01019]**{DRAFT} dThe function CnV2xMsg\_CommitPseudonymChange shall set the message count and vehicle

**[CP\_SWS\_CnV2xMsg\_01020]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

Note: The function requires previous preparation of the pseudonym certificate

34 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

certificate change and the change is to be committed.

pseudonymCount16 Oder of the Pseudonym certificate change correspond to specific

message type . This count value is created in the CnV2xSec

<span id="page-34-0"></span>**8.3.8 CnV2xMsg\_AbortPseudonymChange**

*Service Name* CnV2xMsg\_AbortPseudonymChange (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_AbortPseudonymChange ( uint16 msgClass, uint16 pseudonymCount16

*Parameters (in)* msgClass Indicate message Class

**Tags:** atp.Status=draft

via an API call to CnV2xMsg\_PreparePseudonymChange.

uint32 Time32

**AbortPseudonymChange** d

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xMsg.h

<span id="page-34-1"></span>**8.3.9 CnV2xMsg\_GetTime32**

*Service ID [hex]* 0x14

*Service Name* CnV2xMsg\_GetTime32

*Syntax* void CnV2xMsg\_GetTime32 (

)

certificate change.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[CP\_SWS\_CnV2xMsg\_01021]**{DRAFT} **Definition of API function CnV2xMsg\_**

module.

change rejected

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

pseudonym certificate change and the change is to be rolled back.

**[CP\_SWS\_CnV2xMsg\_01022]**{DRAFT} dThe function CnV2xMsg\_AbortPseudonymChange shall roll back the prepared pseudonym

**[CP\_SWS\_CnV2xMsg\_01023]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

Note: The function requires previous preparation of the pseudonym certificate

<span id="page-34-3"></span>**[CP\_SWS\_CnV2xMsg\_01063] Definition of API function CnV2xMsg\_GetTime32** d

<span id="page-34-2"></span>5

35 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* This function is called by the CnV2xSec module when not all modules are OK with the

pseudonymCount16 Oder of the Pseudonym certificate change correspond to specific

message type . This count value is created in the CnV2xSec

4

<span id="page-35-3"></span>**[CP\_SWS\_CnV2xMsg\_01064] Definition of API function CnV2xMsg\_SetPosition**

<span id="page-35-2"></span>[CnV2xMsg\\_PositionAndTimeType](#page-97-1) PositionAndTime

36 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Service for setting positional and time information relevant for the V2X-Stack

*Parameters (out)* Time32 UTC reference time, Timestamp [1 ms]

*Description* Service to get the current reference time

<span id="page-35-0"></span>**8.3.10 CnV2xMsg\_SetPositionAndTime**

*Service Name* CnV2xMsg\_SetPositionAndTime

)

*Parameters (in)* PositionAndTime –

*Syntax* void CnV2xMsg\_SetPositionAndTime (

This is a list of functions provided for other modules.

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-35-1"></span>**8.4 Callback notifications**

*Available via*

**AndTime** d

*Available via*

c*()*

c*()*

<span id="page-36-2"></span>**[CP\_SWS\_CnV2xMsg\_01024]**{DRAFT} **Definition of callback function CnV2x**

<span id="page-36-0"></span>**8.4.1 CnV2xMsg\_TxConfirmation**

*Service Name* CnV2xMsg\_TxConfirmation (draft) *Syntax* void CnV2xMsg\_TxConfirmation (

)

uint16 TransactionId16

certain ID was send successfully.

uint32 TransactionId32,

uint16 Length, const uint8\* DataPtr

**Tags:** atp.Status=draft

*Parameters (in)* TransactionId16 TransactionId of the packet that has been transmitted

*Description* By this API primitive, the CnV2xMsg module gets a confirmation that the V2X message with a

**[CP\_SWS\_CnV2xMsg\_01025]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

<span id="page-36-3"></span>**[CP\_SWS\_CnV2xMsg\_01026]**{DRAFT} **Definition of callback function CnV2x**

TransactionId32 ID of the received packet. This ID is created in the CnV2xNet

verification on demand.

module and handed up in the protocol stack to be used for

[CnV2xMsg\\_RxParamsType\\*](#page-27-5) ReceiveParams,

ReceiveParams Wraps RxIndication parameters. Length Length of the data pointed by DataPtr.

DataPtr Payload of the received Network packet.

5

37 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Msg\_TxConfirmation** d

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CnV2xMsg.h

<span id="page-36-1"></span>**8.4.2 CnV2xMsg\_RxIndication**

*Service Name* CnV2xMsg\_RxIndication (draft) *Syntax* void CnV2xMsg\_RxIndication (

)

**Msg\_RxIndication** d

*Service ID [hex]* 0xa

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

4

*Description* By this API primitive the CnV2xMsg module gets a confirmation that the V2X message with a

**[CP\_SWS\_CnV2xMsg\_01027]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

**[CP\_SWS\_CnV2xMsg\_01028]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the development error CNV2XMSG\_E\_PARAM\_POINTER.c*()*

**[CP\_SWS\_CnV2xMsg\_01029]**{DRAFT} dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development error CNV2XMSG\_E\_PARAM\_POINTER.c*()*

<span id="page-37-1"></span>**[CP\_SWS\_CnV2xMsg\_01030]**{DRAFT} **Definition of callback function CnV2x**

TransactionId16 TransactionId of the encapsulated packet

SecuredDataLength lenght of Secured Data

SecuredDataPtr Pointer of Secured Data

*Description* This function is called by the V2xSecCN module when an encapsulation has been finished.

38 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Tags:** atp.Status=draft

certain ID was send successfully. This API primitive is called by the CnV2xNet module providing the data and the Network parameters of a received DSMP packet to CnV2xMsg module.

*Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

<span id="page-37-0"></span>**8.4.3 CnV2xMsg\_EncapConfirmation**

*Service Name* CnV2xMsg\_EncapConfirmation (draft) *Syntax* void CnV2xMsg\_EncapConfirmation (

)

uint16 TransactionId16, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

**Tags:** atp.Status=draft

**Msg\_EncapConfirmation** d

*Service ID [hex]* 0xb

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**[CP\_SWS\_CnV2xMsg\_01031]**{DRAFT} dThe function CnV2xMsg\_EncapConfirmation shall finalize the packet transmission by transmitting

**[CP\_SWS\_CnV2xMsg\_01032]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

<span id="page-38-2"></span>**[CP\_SWS\_CnV2xMsg\_01033]**{DRAFT} **Definition of callback function CnV2x**

TransactionId32 ID of the decapsulated packet

Aid The numerical value of the AID

*Description* This function is called by the CnV2xSec module when a decapsulation has been finished.

**[CP\_SWS\_CnV2xMsg\_01034]**{DRAFT} dThe function CnV2xMsg\_DecapConfirmation shall continue the processing of a received packet by

**[CP\_SWS\_CnV2xMsg\_01035]**{DRAFT} dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the development error CNV2XMSG\_E\_UNINIT.c*()*

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

39 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CertificateId The identification of the used for verification (by certificate hash)

SecReport The security report.

the packet to the lower layer.c*()*

**Msg\_DecapConfirmation** d

*Service ID [hex]* 0xc

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

<span id="page-38-1"></span>**8.5 Scheduled functions**

proceeding with CnV2xMsg operations.c*()*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-38-0"></span>**8.4.4 CnV2xMsg\_DecapConfirmation**

*Service Name* CnV2xMsg\_DecapConfirmation (draft) *Syntax* void CnV2xMsg\_DecapConfirmation (

)

uint32 TransactionId32, [CnV2x\\_SecReportType](#page-69-2) SecReport,

uint64 CertificateId,

uint64 Aid

**Tags:** atp.Status=draft

<span id="page-39-0"></span>**8.5.1 CnV2xMsg\_BsmBs\_MainFunction**

*Service Name* CnV2xMsg\_BsmBs\_MainFunction (draft) *Syntax* void CnV2xMsg\_BsmBs\_MainFunction ( void )

*Description* This is the main processing function of the BSM basic service

**Tags:** atp.Status=draft

**Msg\_BsmBs\_MainFunction** d

*Available via* SchM\_CnV2xMsg.h

<span id="page-39-1"></span>**8.5.2 CnV2xMsg\_Mgt\_MainFunction**

*Service Name* CnV2xMsg\_Mgt\_MainFunction (draft) *Syntax* void CnV2xMsg\_Mgt\_MainFunction ( void )

*Description* Scheduled Management Function of CnV2xMsg **Tags:** atp.Status=draft

*Service ID [hex]* 0x0d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

scribed in chapter 7.4.c*()*

**Msg\_Mgt\_MainFunction** d

*Service ID [hex]* 0x0e

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

eration.c*()*

*Available via* SchM\_CnV2xMsg.h

<span id="page-39-2"></span>**[CP\_SWS\_CnV2xMsg\_01036]**{DRAFT} **Definition of scheduled function CnV2x**

**[CP\_SWS\_CnV2xMsg\_01037]**{DRAFT} dThe function shall process the BSMs as de-

<span id="page-39-3"></span>**[CP\_SWS\_CnV2xMsg\_01038]**{DRAFT} **Definition of scheduled function CnV2x**

**[CP\_SWS\_CnV2xMsg\_01039]**{DRAFT} dThe function shall handle sending frequency management, ID management, Position and Time management and Path History Gen-

40 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-40-2"></span>**[CP\_SWS\_CnV2xMsg\_01041]**{DRAFT} **Definition of scheduled function CnV2x**

**[CP\_SWS\_CnV2xMsg\_01042]**{DRAFT} dThe function shall process the received RSIs

<span id="page-40-3"></span>**[CP\_SWS\_CnV2xMsg\_01043]**{DRAFT} **Definition of scheduled function CnV2x**

**[CP\_SWS\_CnV2xMsg\_01044]**{DRAFT} dThe function shall process the received

41 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-40-0"></span>**8.5.3 CnV2xMsg\_RsiS\_MainFunction**

*Service Name* CnV2xMsg\_RsiS\_MainFunction (draft) *Syntax* void CnV2xMsg\_RsiS\_MainFunction ( void )

*Description* This is the main processing function of the RSI service **Tags:** atp.Status=draft

**Msg\_RsiS\_MainFunction** d

*Service ID [hex]* 0x0f

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

as described in chapter 7.5.c*()*

**Msg\_RsmS\_MainFunction** d

*Service ID [hex]* 0x10

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* SchM\_CnV2xMsg.h

RSMs as described in chapter 7.6.c*()*

*Available via* SchM\_CnV2xMsg.h

<span id="page-40-1"></span>**8.5.4 CnV2xMsg\_RsmS\_MainFunction**

*Service Name* CnV2xMsg\_RsmS\_MainFunction (draft) *Syntax* void CnV2xMsg\_RsmS\_MainFunction ( void )

*Description* This is the main processing function of the RSM service **Tags:** atp.Status=draft

<span id="page-41-0"></span>**8.5.5 CnV2xMsg\_SpatS\_MainFunction**

*Service Name* CnV2xMsg\_SpatS\_MainFunction (draft) *Syntax* void CnV2xMsg\_SpatS\_MainFunction ( void )

*Description* This is the main processing function of the SPAT service **Tags:** atp.Status=draft

**S\_MainFunction** d

*Service ID [hex]* 0x11

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**Msg\_MapS\_MainFunction** d

*Service ID [hex]* 0x12

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* SchM\_CnV2xMsg.h

MAPs as described in chapter 7.8.c*()*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Available via* SchM\_CnV2xMsg.h

SPATs as described in chapter 7.7.c*()*

<span id="page-41-1"></span>**8.5.6 CnV2xMsg\_MapS\_MainFunction**

*Service Name* CnV2xMsg\_MapS\_MainFunction (draft) *Syntax* void CnV2xMsg\_MapS\_MainFunction ( void )

*Description* This is the main processing function of the MAP service **Tags:** atp.Status=draft

<span id="page-41-2"></span>**[CP\_SWS\_CnV2xMsg\_01045]**{DRAFT} **Definition of API function CnV2xMsg\_Spat**

**[CP\_SWS\_CnV2xMsg\_01046]**{DRAFT} dThe function shall process the received

<span id="page-41-3"></span>**[CP\_SWS\_CnV2xMsg\_01047]**{DRAFT} **Definition of scheduled function CnV2x**

**[CP\_SWS\_CnV2xMsg\_01048]**{DRAFT} dThe function shall process the received

42 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-42-4"></span>**[CP\_SWS\_CnV2xMsg\_01051]**{DRAFT} **Definition of scheduled function CnV2x**

*Description* This is the main processing function of the message reception service when the received V2X messages are sent to application layer or PDUR via V2xDm module.

**[CP\_SWS\_CnV2xMsg\_01052]**{DRAFT} dWhen the received V2X messages are sent to application layer or PDUR via V2xDm module, the function shall process the mes-

This section defines all interfaces, which are required to fulfill the core functionality of

<span id="page-42-3"></span>**[CP\_SWS\_CnV2xMsg\_01049] Definition of mandatory interfaces in module Cn**

5

43 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CnV2xNet.h The CnV2xMsg module calls this function when not

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CnV2xNet.h By this API primitive the CnV2xNet module gets an

**Tags:** atp.Status=draft

changed.

CnV2xNet.h The CnV2xMsg module calls this function when all

all modules are OK with the pseudonym certificate change and the change is to be rolled back.

modules are OK with the pseudonym certificate change and the change is to be committed.

indication that Application Layer Id is about to change and hereby source Layer-2 ID is about to be

<span id="page-42-0"></span>**8.5.7 CnV2xMsg\_RxS\_MainFunction**

*Service Name* CnV2xMsg\_RxS\_MainFunction (draft) *Syntax* void CnV2xMsg\_RxS\_MainFunction ( void )

**Tags:** atp.Status=draft

sage reception service as described in chapter 7.11.c*()*

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

**Msg\_RxS\_MainFunction** d

*Service ID [hex]* 0x15

c*[\(SRS\\_V2X\\_10001\)](#page-17-6)*

*Available via* SchM\_CnV2xMsg.h

<span id="page-42-1"></span>**8.6 Expected interfaces**

<span id="page-42-2"></span>**8.6.1 Mandatory interfaces**

CnV2xNet\_AbortAppLayerIdChange

CnV2xNet\_CommitAppLayerIdChange

CnV2xNet\_PrepareAppLayerIdChange

the module.

**V2xMsg** d

(draft)

(draft)

(draft)

peer Network entity. **Tags:** atp.Status=draft

CnV2xMsg of the result. **Tags:** atp.Status=draft

CnV2xMsg of the result. **Tags:** atp.Status=draft

request sending a Network Layer V2X PDU to the

decapsulate the SPDU. An asynchronous CnV2x Msg\_DecapConfirmation call will be used to notify

the SPDU, which includes the V2X message, the signature and pseudonym. An asynchronous CnV2x Msg\_EncapConfirmation call will be used to notify

4

CnV2xSec\_ReqEncap (draft) CnV2xSec.h This function is called by the CnV2xMsg to generate

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-43-5"></span>**[CP\_SWS\_CnV2xMsg\_01050] Definition of optional interfaces in module CnV2x**

<span id="page-43-4"></span>**[CP\_SWS\_CnV2xMsg\_01101]**{DRAFT} dThe CnV2xMsg requires an interface

44 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CnV2xMsgVdp as defined below to get data from the VDP application.c*()*

Det\_ReportError Det.h Service to report development errors.

CnV2xNet\_Transmit (draft) CnV2xNet.h This API is called by the CvxMsgCN module to

CnV2xSec\_ReqDecap (draft) CnV2xSec.h This function is called by the CnV2xMsg to

*API Function Header File Description*

*API Function Header File Description*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-43-0"></span>**8.6.2 Optional interfaces**

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-43-1"></span>**8.7 Service Interfaces**

<span id="page-43-3"></span>**8.7.1.1 CnV2xMsgVdp**

<span id="page-43-2"></span>**8.7.1 Sender-Receiver-Interfaces**

of the module.

**Msg** d

<span id="page-44-4"></span>**[CP\_SWS\_CnV2xMsg\_01102]**{DRAFT} **Definition of SenderReceiverInterface Cn**

<span id="page-44-2"></span>**[CP\_SWS\_CnV2xMsg\_01103]**{DRAFT} dFor the CnV2xMsg, an interface CnV2xApplRxIndicationBsm shall be provided as defined below to provide the

<span id="page-44-5"></span>**[CP\_SWS\_CnV2xMsg\_01104]**{DRAFT} **Definition of SenderReceiverInterface Cn**

<span id="page-44-3"></span>**[CP\_SWS\_CnV2xMsg\_01105]**{DRAFT} dFor the CnV2xMsg, an interface CnV2xApplRxIndicationRsi shall be provided as defined below to provide the

45 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**V2xMsgVdp** d

*Data Elements*

*Name* CnV2xMsgVdp (draft)

<span id="page-44-0"></span>**8.7.1.2 CnV2xApplRxIndicationBsm**

*Name* CnV2xApplRxIndicationBsm (draft) *Comment* Deliver received BSMs to Applications

BsmData

*Variation* –

capability of delivering received RSIs to applications.c*()*

*IsService* false *Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xApplRxIndicationBsm** d

*IsService* true *Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-44-1"></span>**8.7.1.3 CnV2xApplRxIndicationzRsi**

*Data Elements*

*Comment* Interface to receive data from VDP application **Tags:** atp.Status=draft

*Variation* –

capability of delivering received BSMs to applications.c*()*

<span id="page-44-7"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_BsmRootType](#page-96-2)

*Type* [CnV2xMsg\\_BsmType](#page-94-1)

<span id="page-44-6"></span>VdpData

<span id="page-45-4"></span>**[CP\_SWS\_CnV2xMsg\_01106]**{DRAFT} **Definition of SenderReceiverInterface Cn**

<span id="page-45-2"></span>**[CP\_SWS\_CnV2xMsg\_01107]**{DRAFT} dFor the CnV2xMsg, an interface CnV2xApplRxIndicationRsm shall be provided as defined below to provide the

<span id="page-45-5"></span>**[CP\_SWS\_CnV2xMsg\_01108]**{DRAFT} **Definition of SenderReceiverInterface Cn**

<span id="page-45-3"></span>**[CP\_SWS\_CnV2xMsg\_01109]**{DRAFT} dFor the CnV2xMsg, an interface CnV2xApplRxIndicationSpat shall be provided as defined below to provide the

46 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**V2xApplRxIndicationRsi** d

*IsService* true *Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xApplRxIndicationRsm** d

*IsService* true *Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-45-1"></span>**8.7.1.5 CnV2xApplRxIndicationSpat**

*Data Elements*

*Data Elements*

*Name* CnV2xApplRxIndicationRsi (draft) *Comment* Deliver received RSIs to Applications

RsiData

<span id="page-45-0"></span>**8.7.1.4 CnV2xApplRxIndicationRsm**

*Name* CnV2xApplRxIndicationRsm (draft) *Comment* Deliver received RSMs to Applications

RsmData

*Variation* –

capability of delivering received SPATs to applications.c*()*

<span id="page-45-6"></span>**Tags:** atp.Status=draft

*Variation* –

capability of delivering received RSMs to applications.c*()*

<span id="page-45-7"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_RsmRootType](#page-98-1)

*Type* [CnV2xMsg\\_RsiRootType](#page-98-0)

<span id="page-46-4"></span>**[CP\_SWS\_CnV2xMsg\_01110]**{DRAFT} **Definition of SenderReceiverInterface Cn**

<span id="page-46-3"></span>**[CP\_SWS\_CnV2xMsg\_01111]**{DRAFT} dFor the CnV2xMsg, an interface CnV2xApplRxIndicationMap shall be provided as defined below to provide the

<span id="page-46-5"></span>**[CP\_SWS\_CnV2xMsg\_01112]**{DRAFT} **Definition of SenderReceiverInterface Cn**

<span id="page-46-6"></span>**[CP\_SWS\_CnV2xMsg\_01201]**{DRAFT} **Definition of ClientServerInterface CnV2x**

<span id="page-46-7"></span>5

47 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Interfaces for CnV2xMsg to get and set Position and time in the BSW CNV2X-Stack

**V2xApplRxIndicationSpat** d

*IsService* true *Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xApplRxIndicationMap** d

*IsService* true *Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-46-2"></span>**8.7.2.1 CnV2xMsgPoti**

<span id="page-46-1"></span>**8.7.2 Client-Server-Interfaces**

*Name* CnV2xMsgPoti (draft)

*Data Elements*

**MsgPoti** d

<span id="page-46-0"></span>**8.7.1.6 CnV2xApplRxIndicationMap**

*Name* CnV2xApplRxIndicationMap (draft) *Comment* Deliver received MAPs to Applications

MapData

*Variation* –

**Tags:** atp.Status=draft

*Data Elements*

*Name* CnV2xApplRxIndicationSpat (draft) *Comment* Deliver received SPATs to Applications

SpatData

*Variation* –

capability of delivering received MAPs to applications.c*()*

<span id="page-46-9"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_MapRootType](#page-97-2)

<span id="page-46-8"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_SpatRootType](#page-99-5)

<span id="page-47-4"></span><span id="page-47-3"></span>4

1 E\_NOT\_OK Operation failed

*Comment* UTC reference time, Timestamp [1 ms]

*Comment* Service for setting positional and time information relevant for the V2X-Stack

*Type* [CnV2xMsg\\_PositionAndTimeType](#page-97-1)

<span id="page-47-2"></span>**[CP\_SWS\_CnV2xMsg\_02001]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-47-5"></span>5

48 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Possible Errors* 0 E\_OK Operation successful

*Comment* Service to get the current reference time

Time32

*Type* uint32 *Direction* OUT

*Variation* –

PositionAndTime

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-47-4)

**8.7.3.1.1 CnV2xMsg\_BrakePedalStatusType**

*Name* CnV2xMsg\_BrakePedalStatusType (draft)

[E\\_NOT\\_OK](#page-47-4)

*Mapped to API* [CnV2xMsg\\_SetPositionAndTime](#page-35-2)

*IsService* true *Variation* –

*Operation* GetTime32

*Variation* –

*Possible Errors* [E\\_OK](#page-47-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-47-3)

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-47-0"></span>**8.7.3 Implementation Data Types**

<span id="page-47-1"></span>**8.7.3.1 BSM Data Element Types**

**V2xMsg\_BrakePedalStatusType** d

*Kind* Type *Derived from* uint8

*Parameters*

*Parameters*

*Mapped to API* [CnV2xMsg\\_GetTime32](#page-34-2)

*Operation* SetPositionAndTime

0x00 Vehicle brake pedal detector is

0x01 Vehicle's brake pedal is not

0x02 Vehicle's brake pedal is pressed

unavailable

pressed

4

<span id="page-48-0"></span>**[CP\_SWS\_CnV2xMsg\_02002]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

<span id="page-48-1"></span>**[CP\_SWS\_CnV2xMsg\_02003]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-48-3"></span>5

49 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit Unavailable 0x10 Bit 4: When set, the brake

bit Leftfront 0x08 Bit 3: left front active bit LeftRear 0x04 Bit 2: left rear active bit RightFront 0x02 Bit 1: right front active

bit RightRear 0x01 Bit 0: right rear active

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

OFF

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_BrakeAppliedStatusType** d

*Range*

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_TractionControlStatusType** d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Elements*

BRAKEPEDALSTATUS\_ UNAVAILABLE

BRAKEPEDALSTATUS\_

BRAKEPEDALSTATUS\_ON

**Tags:** atp.Status=draft

**8.7.3.1.2 CnV2xMsg\_BrakeAppliedStatusType**

*Name* CnV2xMsg\_BrakeAppliedStatusType (draft)

**Tags:** atp.Status=draft

**8.7.3.1.3 CnV2xMsg\_TractionControlStatusType**

*Name* CnV2xMsg\_TractionControlStatusType (draft)

*Description* Enumeration of DE\_BrakePedalStatus as defined in CCSA YD/T 3709-2020.

*Description* BitString DE\_AccelerationControl as defined in CCSA YD/T 3709-2020

AUTOSAR CP R23-11

<span id="page-48-2"></span>applied status is unavailable

0x00 Not equipped or unavailable

0x01 Traction control is off

0x02 Traction control is on

0x03 Traction control is engaged

<span id="page-49-1"></span>0x00 Not equipped or unavailable

0x01 Vehicle's ABS is off

0x02 Vehicle's ABS is on

0x03 Vehicle's ABS is engaged

4

<span id="page-49-0"></span>**[CP\_SWS\_CnV2xMsg\_02004]**{DRAFT} **Definition of ImplementationDataType Cn**

CNV2XMSG\_TRACTION-CONTROLSTATUS\_ UNAVAILABLE

CNV2XMSG\_TRACTION-CONTROLSTATUS\_

CNV2XMSG\_TRACTION-CONTROLSTATUS\_

CNV2XMSG\_TRACTION-CONTROLSTATUS\_ ENGAGED

**Tags:** atp.Status=draft

**8.7.3.1.4 CnV2xMsg\_AntiLockBrakeStatusType**

*Name* CnV2xMsg\_AntiLockBrakeStatusType (draft)

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_ UNAVAILABLE

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_ ENGAGED

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_AntiLockBrakeStatus as defined in CCSA YD/T 3709-2020.

50 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Enumeration of DE\_TractionControlStatus as defined in CCSA YD/T 3709-2020.

OFF

*Range*

ON

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_AntiLockBrakeStatusType** d

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Range*

<span id="page-50-2"></span>0x00 Not equipped or unavailable

0x01 Vehicle's stability control is off

0x02 Vehicle's stability control is on

0x03 Vehicle's stability control is

<span id="page-50-3"></span>0x00 Not equipped or unavailable

0x01 Vehicle's brake boost is off

0x02 Vehicle's brake boost is on

engaged

**8.7.3.1.5 CnV2xMsg\_StabilityControlStatusType**

*Name* CnV2xMsg\_StabilityControlStatusType (draft)

CNV2XMSG\_STABILITY-CONTROLSTATUS\_ UNAVAILABLE

CNV2XMSG\_STABILITY-CONTROLSTATUS\_

CNV2XMSG\_STABILITY-CONTROLSTATUS\_

CNV2XMSG\_STABILITY-CONTROLSTATUS\_ ENGAGED

**Tags:** atp.Status=draft

**8.7.3.1.6 CnV2xMsg\_BrakeBoostAppliedType**

*Name* CnV2xMsg\_BrakeBoostAppliedType (draft)

CNV2XMSG\_

UNAVAILABLE

CNV2XMSG\_

CNV2XMSG\_

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

BRAKEBOOSTAPPLIED\_

BRAKEBOOSTAPPLIED\_

BRAKEBOOSTAPPLIED\_

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_BrakeBoostApplied as defined in CCSA YD/T 3709-2020.

*Description* Enumeration of DE\_StabilityControlStatus as defined in CCSA YD/T 3709-2020.

<span id="page-50-1"></span>**[CP\_SWS\_CnV2xMsg\_02006]**{DRAFT} **Definition of ImplementationDataType Cn**

51 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**V2xMsg\_StabilityControlStatusType** d

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_BrakeBoostAppliedType** d

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Range*

*Range*

<span id="page-50-0"></span>**[CP\_SWS\_CnV2xMsg\_02005]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-51-2"></span>0x00 Not equipped or unavailable

0x01 Vehicle's AUX brakes is off

0x02 Vehicle's AUX brakes is on

0x03 reserved

<span id="page-51-3"></span>0x00 Neutral

0x01 Park

0x02 Forward gears

0x03 Reverse gears

0x04 Reserved

**8.7.3.1.7 CnV2xMsg\_AuxiliaryBrakeStatusType**

*Name* CnV2xMsg\_AuxiliaryBrakeStatusType (draft)

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_ UNAVAILABLE

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_ RESERVED

**Tags:** atp.Status=draft

**8.7.3.1.8 CnV2xMsg\_TransmissionStateType**

*Name* CnV2xMsg\_TransmissionStateType (draft)

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

RESERVED1

NEUTRAL

PARK

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_ FORWARDGEARS

TRANSMISSIONSTATE\_ REVERSEGEARS

TRANSMISSIONSTATE\_

*Description* Enumeration of DE\_AuxiliaryBrakeStatus as defined in CCSA YD/T 3709-2020.

<span id="page-51-1"></span>**[CP\_SWS\_CnV2xMsg\_02008]**{DRAFT} **Definition of ImplementationDataType Cn**

5

52 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**V2xMsg\_AuxiliaryBrakeStatusType** d

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_TransmissionStateType** d

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Range*

*Range*

<span id="page-51-0"></span>**[CP\_SWS\_CnV2xMsg\_02007]**{DRAFT} **Definition of ImplementationDataType Cn**

0x07 not-equipped or unavailable value

<span id="page-52-1"></span>0x00 Not Equipped or unavailable

0x01 Better than 100 Seconds

0x02 Better than 50 Seconds

0x03 Better than 20 Seconds

0x04 Better than 10 Seconds

0x05 Better than 2 Seconds

0x06 Better than 1 Second

0x07 Better than 0.5 Seconds

0x08 Better than 0.2 Seconds

0x09 Better than 0.1 Seconds

0x0a Better than 0.05 Seconds

0x0b Better than 0.02 Seconds

0x0c Better than 0.01 Seconds

0x05 Reserved

0x06 Reserved

4

<span id="page-52-0"></span>**[CP\_SWS\_CnV2xMsg\_02009]**{DRAFT} **Definition of ImplementationDataType Cn**

5

53 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_

RESERVED2

CNV2XMSG\_

RESERVED3

CNV2XMSG\_

UNAVAILABLE

**8.7.3.1.9 CnV2xMsg\_TimeConfidenceType**

*Name* CnV2xMsg\_TimeConfidenceType (draft)

CNV2XMSG\_ TIMECONFIDENCE\_ UNAVAILABLE

CNV2XMSG\_TIMECONFI-DENCE\_100\_000

CNV2XMSG\_TIMECONFI-DENCE\_050\_000

CNV2XMSG\_TIMECONFI-DENCE\_020\_000

CNV2XMSG\_TIMECONFI-DENCE\_010\_000

CNV2XMSG\_TIMECONFI-DENCE\_002\_000

CNV2XMSG\_TIMECONFI-DENCE\_001\_000

CNV2XMSG\_TIMECONFI-DENCE\_000\_500

CNV2XMSG\_TIMECONFI-DENCE\_000\_200

CNV2XMSG\_TIMECONFI-DENCE\_000\_100

CNV2XMSG\_TIMECONFI-DENCE\_000\_050

CNV2XMSG\_TIMECONFI-DENCE\_000\_020

CNV2XMSG\_TIMECONFI-DENCE\_000\_010

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_TimeConfidenceType** d

*Kind* Type *Derived from* uint8

*Range*

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_TransmissionState as defined in CCSA YD/T 3709-2020.

0x0d Better than 0.005 Seconds

0x0e Better than 0.002 Seconds

0x0f Better than 0.001 Seconds

0x10 Better than 0.000,5 Seconds

0x11 Better than 0.000,2 Seconds

0x12 Better than 0.000,1 Seconds

0x13 Better than 0.000,05 Seconds

0x14 Better than 0.000,02 Seconds

0x15 Better than 0.000,01 Seconds

0x16 Better than 0.000,005 Seconds

0x17 Better than 0.000,002 Seconds

0x18 Better than 0.000,001 Seconds

0x19 Better than 0.000,000,5 Seconds

0x1a Better than 0.000,000,2 Seconds

0x1b Better than 0.000,000,1 Seconds

0x1c Better than 0.000,000,05 Seconds

0x1d Better than 0.000,000,02 Seconds

0x1e Better than 0.000,000,01 Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

0x1f Better than 0.000,000,005

0x20 Better than 0.000,000,002

0x21 Better than 0.000,000,001

0x22 Better than 0.000,000,000,5

0x23 Better than 0.000,000,000,2

0x24 Better than 0.000,000,000,1

0x25 Better than 0.000,000,000,05

0x26 Better than 0.000,000,000,02

0x27 Better than 0.000,000,000,01

4

CNV2XMSG\_TIMECONFI-DENCE\_000\_005

CNV2XMSG\_TIMECONFI-DENCE\_000\_002

CNV2XMSG\_TIMECONFI-DENCE\_000\_001

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_5

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_2

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_1

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_05

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_02

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_01

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_005

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_002

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_001

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_5

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_2

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_1

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_05

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_02

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_01

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_005

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_002

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_001

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_5

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_2

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_1

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_05

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_02

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_01

5

54 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-54-3"></span>unavailable

monitored

base station

greater than 5

view

used

4

<span id="page-54-0"></span>**[CP\_SWS\_CnV2xMsg\_02010]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

<span id="page-54-1"></span>**[CP\_SWS\_CnV2xMsg\_02011]**{DRAFT} **Definition of datatype CnV2xMsg\_Offset**

<span id="page-54-2"></span>5

55 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit Unavailable 0x80 Bit 7: Not Equipped or

bit isMonitored 0x20 Bit 5: When set, GNSS is

bit baseStationType 0x10 Bit 4: Set to zero if a moving

bit aPDOPofUnder5 0x08 Bit 3: A dilution of precision

bit inViewOfUnder5 0x04 Bit 2: Less than 5 satellites in

bit localCorrectionsPresent 0x02 Bit 1: DGPS type corrections

bit networkCorrectionsPresent 0x01 Bit 0: RTK type corrections used

bit isHealthy 0x40 Bit 6: When set, GNSS is healthy

*Description* Enumeration of DE\_TimeConfidence as defined in CCSA YD/T 3709-2020.

**Tags:** atp.Status=draft

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_GNSSStatusType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

**LLB12Type** d

*Kind* Type *Derived from* sint16

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.11 CnV2xMsg\_OffsetLLB12Type**

*Name* CnV2xMsg\_OffsetLLB12Type (draft)

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.10 CnV2xMsg\_GNSSStatusType**

*Name* CnV2xMsg\_GNSSStatusType (draft)

*Description* BitString DE\_GNSSStatus as defined in CCSA YD/T 3709-2020

**Tags:** atp.Status=draft

<span id="page-55-2"></span>4

<span id="page-55-0"></span>**[CP\_SWS\_CnV2xMsg\_02012]**{DRAFT} **Definition of datatype CnV2xMsg\_Offset**

<span id="page-55-1"></span>**[CP\_SWS\_CnV2xMsg\_02013]**{DRAFT} **Definition of datatype CnV2xMsg\_Offset**

56 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Range* -2048..2047 – –

*Range* -8192..8191 – –

*Range* -32768..32767 – –

*Description* DE\_OffsetLL-B16 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B14 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B12 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.12 CnV2xMsg\_OffsetLLB14Type**

*Name* CnV2xMsg\_OffsetLLB14Type (draft)

**8.7.3.1.13 CnV2xMsg\_OffsetLLB16Type**

<span id="page-55-3"></span>*Name* CnV2xMsg\_OffsetLLB16Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**LLB14Type** d

**LLB16Type** d

*Kind* Type *Derived from* sint16

*Kind* Type *Derived from* sint16

**8.7.3.1.14 CnV2xMsg\_OffsetLLB18Type**

<span id="page-56-3"></span>*Name* CnV2xMsg\_OffsetLLB18Type (draft)

**8.7.3.1.15 CnV2xMsg\_OffsetLLB22Type**

<span id="page-56-4"></span>*Name* CnV2xMsg\_OffsetLLB22Type (draft)

**8.7.3.1.16 CnV2xMsg\_OffsetLLB24Type**

<span id="page-56-5"></span>*Name* CnV2xMsg\_OffsetLLB24Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Range* -131072..131071 – –

*Range* -2097152..2097151 – –

*Range* -8388608..8388607 – –

*Description* DE\_OffsetLL-B24 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B22 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B18 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

**LLB18Type** d

**LLB22Type** d

**LLB24Type** d

*Kind* Type *Derived from* sint32

*Kind* Type *Derived from* sint32

*Kind* Type *Derived from* sint32

<span id="page-56-0"></span>**[CP\_SWS\_CnV2xMsg\_02014]**{DRAFT} **Definition of datatype CnV2xMsg\_Offset**

<span id="page-56-1"></span>**[CP\_SWS\_CnV2xMsg\_02015]**{DRAFT} **Definition of datatype CnV2xMsg\_Offset**

<span id="page-56-2"></span>**[CP\_SWS\_CnV2xMsg\_02016]**{DRAFT} **Definition of datatype CnV2xMsg\_Offset**

57 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-57-0"></span>**[CP\_SWS\_CnV2xMsg\_02017]**{DRAFT} **Definition of datatype CnV2xMsg\_Longti-**

*Description* 1/10 micro degree; The value 1800000001 shall be used for invalid; DE\_Longtitude as defined in

<span id="page-57-1"></span>**[CP\_SWS\_CnV2xMsg\_02018]**{DRAFT} **Definition of datatype CnV2xMsg\_Latitude**

*Description* 1/10 micro degree. The value 900000001 shall be used for invalid; DE\_Latitude as defined in

<span id="page-57-2"></span>**[CP\_SWS\_CnV2xMsg\_02019]**{DRAFT} **Definition of datatype CnV2xMsg\_VerOff-**

58 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.17 CnV2xMsg\_LongitudeType**

*Name* CnV2xMsg\_LongtitudeType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.18 CnV2xMsg\_LatitudeType**

*Name* CnV2xMsg\_LatitudeType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.19 CnV2xMsg\_VerOffsetB07Type**

*Name* CnV2xMsg\_VerOffsetB07Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-57-5"></span>**Tags:** atp.Status=draft

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**setB07Type** d

*Kind* Type *Derived from* sint8

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* sint32

*Range* -1799999999..1800000001 – –

*Range* -900000000..900000001 – –

*Range* -64..63 – – *Description* DE\_VertOffset-B07 as defined in CCSA YD/T 3709-2020.

<span id="page-57-4"></span>CCSA YD/T 3709-2020 **Tags:** atp.Status=draft

<span id="page-57-3"></span>CCSA YD/T 3709-2020; **Tags:** atp.Status=draft

**tudeType** d

**Type** d

*Kind* Type *Derived from* sint32

**8.7.3.1.20 CnV2xMsg\_VerOffsetB08Type**

*Name* CnV2xMsg\_VerOffsetB08Type (draft)

**8.7.3.1.21 CnV2xMsg\_VerOffsetB09Type**

*Name* CnV2xMsg\_VerOffsetB09Type (draft)

**8.7.3.1.22 CnV2xMsg\_VerOffsetB10Type**

*Name* CnV2xMsg\_VerOffsetB10Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-58-5"></span>**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-58-4"></span>**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-58-3"></span>**Tags:** atp.Status=draft

*Range* -128..127 – – *Description* DE\_VertOffset-B08 as defined in CCSA YD/T 3709-2020.

*Range* -256..255 – – *Description* DE\_VertOffset-B09 as defined in CCSA YD/T 3709-2020.

*Range* -512..511 – – *Description* DE\_VertOffset-B10 as defined in CCSA YD/T 3709-2020.

**setB08Type** d

**setB09Type** d

**setB10Type** d

*Kind* Type *Derived from* sint16

*Kind* Type *Derived from* sint16

*Kind* Type *Derived from* sint8

<span id="page-58-0"></span>**[CP\_SWS\_CnV2xMsg\_02020]**{DRAFT} **Definition of datatype CnV2xMsg\_VerOff-**

<span id="page-58-1"></span>**[CP\_SWS\_CnV2xMsg\_02021]**{DRAFT} **Definition of datatype CnV2xMsg\_VerOff-**

<span id="page-58-2"></span>**[CP\_SWS\_CnV2xMsg\_02022]**{DRAFT} **Definition of datatype CnV2xMsg\_VerOff-**

59 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.23 CnV2xMsg\_VerOffsetB11Type**

*Name* CnV2xMsg\_VerOffsetB11Type (draft)

**8.7.3.1.24 CnV2xMsg\_VerOffsetB12Type**

*Name* CnV2xMsg\_VerOffsetB12Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_ResponseTypeType** d

*Kind* Type *Derived from* uint8

<span id="page-59-4"></span>**Tags:** atp.Status=draft

**8.7.3.1.25 CnV2xMsg\_ResponseTypeType**

*Name* CnV2xMsg\_ResponseTypeType (draft)

CNV2XMSG\_ RESPONSETYPE\_ UNAVAILABLE

CNV2XMSG\_ RESPONSETYPE\_ EMERGENCY

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-59-3"></span>**Tags:** atp.Status=draft

*Range* -1024..1023 – – *Description* DE\_VertOffset-B11 as defined in CCSA YD/T 3709-2020.

*Range* -2048..2047 – – *Description* DE\_VertOffset-B12 as defined in CCSA YD/T 3709-2020.

**setB11Type** d

**setB12Type** d

*Kind* Type *Derived from* sint16

*Kind* Type *Derived from* sint16

<span id="page-59-0"></span>**[CP\_SWS\_CnV2xMsg\_02023]**{DRAFT} **Definition of datatype CnV2xMsg\_VerOff-**

<span id="page-59-1"></span>**[CP\_SWS\_CnV2xMsg\_02024]**{DRAFT} **Definition of datatype CnV2xMsg\_VerOff-**

<span id="page-59-2"></span>**[CP\_SWS\_CnV2xMsg\_02025]**{DRAFT} **Definition of ImplementationDataType Cn**

*Range* 0x00 Not In Use Or Not Equipped

5

60 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-59-5"></span>0x01 active service call at emergency level

0x02 also used when returning from

0x03 sender driving may be erratic

0x04 sender is not moving, stopped

0x06 such as school bus or garbage truck

<span id="page-60-1"></span>0x00 Unavailable or not equipped

0x01 Not in use

0x03 For future use

0x02 In use

0x05 such as a litter trucks, etc

service call

along roadside

4

<span id="page-60-0"></span>**[CP\_SWS\_CnV2xMsg\_02026]**{DRAFT} **Definition of ImplementationDataType Cn**

61 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_ RESPONSETYPE\_ NONEMERGENCY

CNV2XMSG\_ RESPONSETYPE\_ PURSUIT

CNV2XMSG\_ RESPONSETYPE\_ STATIONARY

CNV2XMSG\_ RESPONSETYPE\_ SLOWMOVING

CNV2XMSG\_ RESPONSETYPE\_ STOPANDGOMOVEMENT

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_SirenInUseType** d

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Range*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.26 CnV2xMsg\_SirenInUseType**

*Name* CnV2xMsg\_SirenInUseType (draft)

CNV2XMSG\_ SIRENINUSE\_ UNAVAILABLE

CNV2XMSG\_

CNV2XMSG\_ SIRENINUSE\_INUSE

CNV2XMSG\_

*Available via* Rte\_CnV2xMsg\_Type.h

SIRENINUSE\_NOTINUSE

SIRENINUSE\_RESERVED

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_SirenInUse as defined in CCSA YD/T 3709-2020.

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_ResponseType as defined in CCSA YD/T 3709-2020.

<span id="page-61-3"></span>0x00 Unavailable or not equipped

0x01 None active

0x03 Yellow caution lights

0x04 School bus lights

0x05 Arrow signs active

0x06 Slow moving vehicle

0x07 Frequent stops

0x02 In use

**8.7.3.1.27 CnV2xMsg\_LightbarInUseType**

*Name* CnV2xMsg\_LightbarInUseType (draft)

CNV2XMSG\_ LIGHTBARINUSE\_ UNAVAILABLE

CNV2XMSG\_ LIGHTBARINUSE\_ NOTINUSE

CNV2XMSG\_

CNV2XMSG\_ LIGHTBARINUSE\_ YELLOWCAUTIONLIGHTS

CNV2XMSG\_ LIGHTBARINUSE\_ SCHOOLBUSLIGHTS

CNV2XMSG\_ LIGHTBARINUSE\_ ARROWSIGNSACTIVE

CNV2XMSG\_ LIGHTBARINUSE\_ SLOWMOVINGVEHICLE

CNV2XMSG\_ LIGHTBARINUSE\_ FREQSTOPS

**Tags:** atp.Status=draft

**8.7.3.1.28 CnV2xMsg\_VehicleEventFlagsType**

*Name* CnV2xMsg\_VehicleEventFlagsType (draft)

*Description* Enumeration of DE\_LightbarInUse as defined in CCSA YD/T 3709-2020.

<span id="page-61-1"></span>**[CP\_SWS\_CnV2xMsg\_02028]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

<span id="page-61-2"></span>5

62 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit eventHazardLights 0x1000 Bit 12: Hazard Lights bit eventStopLineViolation 0x800 Bit 11: Stop Line Violation bit eventABSactivated 0x400 Bit 10: ABS activated

bit eventTractionControlLoss 0x200 Bit 9: Traction Control

LIGHTBARINUSE\_INUSE

**V2xMsg\_LightbarInUseType** d

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint16

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_VehicleEventFlagsType** d

*Range*

<span id="page-61-0"></span>**[CP\_SWS\_CnV2xMsg\_02027]**{DRAFT} **Definition of ImplementationDataType Cn**

4

bit eventStabilityControlactivated 0x100 Bit 8: Stability Control bit eventHazardousMaterials 0x80 Bit 7: Hazardous Materials

bit eventReserved1 0x40 Bit 6: Reserved bit eventHardBraking 0x20 Bit 5: Hard Braking bit eventLightsChanged 0x10 Bit 4: Lights Changed bit eventWipersChanged 0x08 Bit 3: Wipers Changed

bit eventFlatTire 0x04 Bit 2: Flat tire

<span id="page-62-0"></span>**[CP\_SWS\_CnV2xMsg\_02029]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-62-1"></span>*Kind Name Mask Description*

bit lowBeamHeadlightsOn 0x100 Bit 8: lowBeamHeadlightsOn bit highBeamHeadlightsOn 0x80 Bit 7: highBeamHeadlightsOn bit leftTurnSignalOn 0x40 Bit 6: leftTurnSignalOn bit rightTurnSignalOn 0x20 Bit 5: rightTurnSignalOn bit hazardSignalOn 0x10 Bit 4: hazardSignalOn

bit automaticLightControlOn 0x08 Bit 3: automaticLightControlOn bit daytimeRunningLightsOn 0x04 Bit 2: daytimeRunningLightsOn

bit fogLightOn 0x02 Bit 1: fogLightOn

63 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit parkingLightsOn 0x01 Bit 0: parkingLightsOn

*Description* BitString DE\_VehicleEventFlags as defined in CCSA YD/T 3709-2020

*Description* BitString DE\_ExteriorLights as defined in CCSA YD/T 3709-2020

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**8.7.3.1.29 CnV2xMsg\_ExteriorLightsType**

*Name* CnV2xMsg\_ExteriorLightsType (draft)

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_ExteriorLightsType** d

*Kind* Bitfield *Derived from* uint16

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Elements*

bit eventDisabledVehicle 0x02 Bit 1: Disabled Vehicle bit eventAirBagDeployment 0x01 Bit 0: Air Bag Deploymen

**8.7.3.1.30 CnV2xMsg\_BasicVehicleClassType**

*Name* CnV2xMsg\_BasicVehicleClassType (draft)

CNV2XMSG\_VC\_ PASSENGER

LIGHT

SEMITRAILER

CNV2XMSG\_VC\_GOODS\_

CNV2XMSG\_VC\_GOODS\_

CNV2XMSG\_VC\_EM\_ FIRETRUCK\_LIGHT

CNV2XMSG\_VC\_EM\_ FIRETRUCK\_HEAVY

CNV2XMSG\_VC\_EM\_

CNV2XMSG\_VC\_EM\_ AMBULANCE

CNV2XMSG\_VC\_EM\_ POLICE\_LIGHT

CNV2XMSG\_VC\_EM\_ POLICE\_HEAVY

CNV2XMSG\_VC\_EM\_ ENGINEERING

**Tags:** atp.Status=draft

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

NURSING

**V2xMsg\_BasicVehicleClassType** d

*Kind* Type *Derived from* uint8

*Range*

<span id="page-63-0"></span>**[CP\_SWS\_CnV2xMsg\_02030]**{DRAFT} **Definition of ImplementationDataType Cn**

CNV2XMSG\_VC\_UNKOWN 0x0 Not known or unavailable

CNV2XMSG\_VC\_SPECIAL 0x01 Special Vehicle including specical

CNV2XMSG\_VC\_BUS 0x32 Basic Bus type, including minibus,

*Description* Integer of DE\_BasicVehicleClass see "GB/T Technical Requirements of Vehicular Communication

64 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

System based on LTE-V2X Direct Communication"

AUTOSAR CP R23-11

<span id="page-63-1"></span>bus, special purpose passenger car, motor caravan, armoured passenger car, hearse, special operating vehicle, special goods

convertible sallon, pullman saloon, coupe, convertible, hatchback, station wagon, multipurpose passenger car, forward control passenger car and

off-road passenger car

city-bus, interurban coach, articulated bus, trolly bus and

off-road bus

vehicle.

0x0A Passenger cars,including saloon,

0x14 Light goods vehicle

0x19 Semi-trailer towing vehicle

0x3E Emergency vehicle: Light fire truck

0x3F Emergency vehicle: Heavy fire truck

0x40 Emergency vehicle: Nursing car

0x41 Emergency vehicle: ambulence

0x42 Emergency vehicle: Light police car

0x43 Emergency vehicle: Heavy police car

0x44 Emergency vehicle: Engineering vehicle

<span id="page-64-2"></span>0x00 Not equipment or unavailable

0x01 the position accuracy is equal to

0x02 the position accuracy is equal to

0x03 the position accuracy is equal to

0x04 the position accuracy is equal to

0x05 the position accuracy is equal to

0x06 the position accuracy is equal to

0x07 the position accuracy is equal to

or less than 500 meter

or less than 200 meter

or less than 100 meter

or less than 50 meter

or less than 20 meter

or less than 10 meter

or less than 5 meters

<span id="page-64-0"></span>**[CP\_SWS\_CnV2xMsg\_02032]**{DRAFT} **Definition of ImplementationDataType Cn**

*Description* Vehicle ID as defined in CCSA YD/T 3709-2020. Values for data elements within this structure

<span id="page-64-1"></span>**[CP\_SWS\_CnV2xMsg\_02033]**{DRAFT} **Definition of ImplementationDataType Cn**

5

65 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.31 CnV2xMsg\_VehicleIDType**

*Name* CnV2xMsg\_VehicleIDType (draft)

<span id="page-64-3"></span>Values

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_PositionConfidenceType** d

*Type* Array of uint8

shall be used according that document.

*Size* 8

*Comment* –

**Tags:** atp.Status=draft

**8.7.3.1.32 CnV2xMsg\_PositionConfidenceType**

*Name* CnV2xMsg\_PositionConfidenceType (draft)

CNV2XMSG\_

CNV2XMSG\_

POS\_500\_00

CNV2XMSG\_

POS\_200\_00

CNV2XMSG\_

POS\_100\_00

CNV2XMSG\_

POS\_050\_00

CNV2XMSG\_

POS\_020\_00

CNV2XMSG\_

POS\_010\_00

CNV2XMSG\_

POS\_005\_00

POSITIONCONFIDENCE\_ POS\_UNAVAILABLE

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

**V2xMsg\_VehicleIDType** d

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Range*

*Elements*

0x08 the position accuracy is equal to

0x09 the position accuracy is equal to

0x0a the position accuracy is equal to

0x0b the position accuracy is equal to

0x0c the position accuracy is equal to

0x0d the position accuracy is equal to

0x0e he position accuracy is equal to or

0x0f he position accuracy is equal to or

<span id="page-65-1"></span>0x00 Not equipment or unavailable

0x01 the elevation accuracy is equal to

0x02 the elevation accuracy is equal to

0x03 the elevation accuracy is equal to

or less than 500 meter

or less than 200 meter

or less than 100 meter

or less than 2 meters

or less than 1 meters

or less than 0.5 meters

or less than 0.2 meters

or less than 0.1 meters

or less than 0.05 meters

less than 0.02 meters

less than 0.01 meters

4

CNV2XMSG\_

POS\_002\_00

CNV2XMSG\_

POS\_001\_00

CNV2XMSG\_

POS\_000\_50

CNV2XMSG\_

POS\_000\_20

CNV2XMSG\_

POS\_000\_10

CNV2XMSG\_

POS\_000\_05

CNV2XMSG\_

POS\_000\_02

CNV2XMSG\_

POS\_000\_01

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_ElevationConfidenceType** d

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Range*

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

**Tags:** atp.Status=draft

**8.7.3.1.33 CnV2xMsg\_ElevationConfidenceType**

*Name* CnV2xMsg\_ElevationConfidenceType (draft)

CNV2XMSG\_

CNV2XMSG\_

ALT\_500\_00

CNV2XMSG\_

ALT\_200\_00

CNV2XMSG\_

ALT\_100\_00

ELEVATIONCONFIDENCE\_ ALT\_UNAVAILABLE

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

*Description* Enumeration of DE\_PositionConfidence as defined in CCSA YD/T 3709-2020.

<span id="page-65-0"></span>**[CP\_SWS\_CnV2xMsg\_02034]**{DRAFT} **Definition of ImplementationDataType Cn**

5

66 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

0x04 the elevation accuracy is equal to

0x05 the elevation accuracy is equal to

0x06 the elevation accuracy is equal to

0x07 the elevation accuracy is equal to

0x08 the elevation accuracy is equal to

0x09 the elevation accuracy is equal to

0x0a the elevation accuracy is equal to

0x0b the elevation accuracy is equal to

0x0c the elevation accuracy is equal to

0x0d the elevation accuracy is equal to

0x0e the elevation accuracy is equal to

0x0f the elevation accuracy is equal to

or less than 50 meter

or less than 20 meter

or less than 10 meter

or less than 5 meters

or less than 2 meters

or less than 1 meters

or less than 0.5 meters

or less than 0.2 meters

or less than 0.1 meters

or less than 0.05 meters

or less than 0.02 meters

or less than 0.01 meters

4

CNV2XMSG\_

ALT\_050\_00

CNV2XMSG\_

ALT\_020\_00

CNV2XMSG\_

ALT\_010\_00

CNV2XMSG\_

ALT\_005\_00

CNV2XMSG\_

ALT\_002\_00

CNV2XMSG\_

ALT\_001\_00

CNV2XMSG\_

ALT\_000\_50

CNV2XMSG\_

ALT\_000\_20

CNV2XMSG\_

ALT\_000\_10

CNV2XMSG\_

ALT\_000\_05

CNV2XMSG\_

ALT\_000\_02

CNV2XMSG\_

ALT\_000\_01

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_SpeedConfidenceType** d

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

**Tags:** atp.Status=draft

**8.7.3.1.34 CnV2xMsg\_SpeedConfidenceType**

*Name* CnV2xMsg\_SpeedConfidenceType (draft)

*Description* Enumeration of DE\_ElevationConfidence as defined in CCSA YD/T 3709-2020.

<span id="page-66-0"></span>**[CP\_SWS\_CnV2xMsg\_02035]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-66-1"></span>5

67 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

0x00 Not equipment or unavailable

0x01 the speed accuracy is equal to or

0x02 the speed accuracy is equal to or

0x03 the speed accuracy is equal to or

0x04 the speed accuracy is equal to or

0x05 the speed accuracy is equal to or

0x06 the speed accuracy is equal to or

0x07 the speed accuracy is equal to or

<span id="page-67-1"></span>0x00 Not equipment or unavailable

0x01 the heading accuracy is equal to

0x02 the heading accuracy is equal to

0x03 the heading accuracy is equal to

or less than 10 degree

or less than 5 degree

or less than 1 degree

4

CNV2XMSG\_ SPEEDCONFIDENCE\_ SPD\_UNAVAILABLE

*Range*

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_100\_00

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_010\_00

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_005\_00

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_001\_00

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_000\_10

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_000\_05

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_000\_01

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_HeadingConfidenceType** d

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Range*

**Tags:** atp.Status=draft

**8.7.3.1.35 CnV2xMsg\_HeadingConfidenceType**

*Name* CnV2xMsg\_HeadingConfidenceType (draft)

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

HEAD\_10\_0000

HEAD\_05\_0000

HEAD\_01\_0000

HEADINGCONFIDENCE\_ HEAD\_UNAVAILABLE

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

*Description* Enumeration of DE\_SpeedConfidence as defined in CCSA YD/T 3709-2020.

<span id="page-67-0"></span>**[CP\_SWS\_CnV2xMsg\_02036]**{DRAFT} **Definition of ImplementationDataType Cn**

5

68 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

AUTOSAR CP R23-11

less than 100 meter / sec

less than 10 meter /sec

less than 5 meter /sec

less than 1 meter /sec

less than 0.1 meter /sec

less than 0.05 meter /sec

less than 0.01 meters /sec

0x04 the heading accuracy is equal to

0x05 the heading accuracy is equal to

0x06 the heading accuracy is equal to

0x07 the heading accuracy is equal to

<span id="page-68-1"></span>0x00 Not equipment or unavailable

0x01 the steering wheel angle accuracy

0x02 the steering wheel angle accuracy

0x03 the steering wheel angle accuracy

degree

is equal to or less than 2 degree

is equal to or less than 1 degree

is equal to or less than 0.02

4

<span id="page-68-0"></span>**[CP\_SWS\_CnV2xMsg\_02037]**{DRAFT} **Definition of ImplementationDataType Cn**

*Description* Enumeration of DE\_SteeringWheelAngleConfidence as defined in CCSA YD/T 3709-2020.

69 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

*Range*

*Available via* Rte\_CnV2xMsg\_Type.h

HEAD\_00\_1000

HEAD\_00\_0500

HEAD\_00\_0100

HEAD\_00\_0125

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

**Tags:** atp.Status=draft

**V2xMsg\_SteeringWheelAngleConfidenceType** d

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CONFIDENCE\_ SWA\_0\_02

**Tags:** atp.Status=draft

CONFIDENCE\_ SWA\_1\_00

CONFIDENCE\_ SWA\_2\_00

*Name* CnV2xMsg\_SteeringWheelAngleConfidenceType (draft)

STEERINGWHEELANGLE-CONFIDENCE\_SWA\_ UNAVAILABLE

STEERINGWHEELANGLE-

STEERINGWHEELANGLE-

STEERINGWHEELANGLE-

*Description* Enumeration of DE\_HeadingConfidence as defined in CCSA YD/T 3709-2020.

**8.7.3.1.36 CnV2xMsg\_SteeringWheelAngleConfidenceType**

AUTOSAR CP R23-11

or less than 0.1 degree

or less than 0.05 degree

or less than 0.01 degree

or less than 0.0125 degree

<span id="page-69-2"></span>0x00 Indicating security service has

0x01 Indicating false signature

0x02 Indicating invalid certificate

0x03 Indicating revoked certificate

0x05 Indicating invalid timestamp

0x06 Indicating duplicate message

0x07 Indicating invalid mobility data

0x04 Indicating inconsistent certificate chain

successfully executed

<span id="page-69-0"></span>**[CP\_SWS\_CnV2xMsg\_02038]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-69-1"></span>**[CP\_SWS\_CnV2xMsg\_10057]**{DRAFT} **Definition of datatype CnV2x\_SecReport**

5

70 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.37 CnV2xMsg\_FuelType**

*Name* CnV2xMsg\_FuelType (draft)

*Description* unknownFuel FuelType::= 0

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.38 CnV2xMsg\_SecReportType**

*Name* CnV2x\_SecReportType (draft)

CNV2X\_SECREP\_ SUCCESS

CNV2X\_SECREP\_ INVALID\_CERTIFICATE

CNV2X\_SECREP\_ REVOKED\_CERTIFICATE

CNV2X\_SECREP\_ INCONSISTENT\_CHAIN

CNV2X\_SECREP\_ INVALID\_TIMESTAMP

CNV2X\_SECREP\_ DUPLICATE\_MESSAGE

CNV2X\_SECREP\_ INVALID\_MOBILITY\_DATA

SIGNATURE

CNV2X\_SECREP\_FALSE\_

*Range* 0..15 – –

natGasLiquid FuelType::= 7 – Liquefied natGasComp FuelType::= 8 – Compressed

as defined in CCSA YD/T 3709-2020.

propane FuelType::= 9

**Tags:** atp.Status=draft

<span id="page-69-3"></span>gasoline FuelType::= 1 – Gasoline Powered ethanol FuelType::= 2 – Including blends diesel FuelType::= 3 – All types electric FuelType::= 4 hybrid FuelType::= 5 – All types hydrogen FuelType::= 6

**V2xMsg\_FuelType** d

*Kind* Type *Derived from* uint8

*Variation* –

**Type** d

*Range*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Type *Derived from* uint8

0x08 Indicating unsigned message

0x09 Indicating signer certificate not found

0x0a Indicating unsupported signer

0x0b Indicating incompatible protocol version

0x0c Indicating unencrypted message

0x0e Indicating unsupported signature algorithm

0x0f Indicating mismatch between AID

0x0fe Indicating security service error

CNV2X\_SECREP\_NONE 0xff Indicating no security service has

*Description* Used to describe the security report after invocation of security services for Decapsulation (verify

<span id="page-70-0"></span>**[CP\_SWS\_CnV2xMsg\_02106]**{DRAFT} **Definition of datatype CnV2xMsg\_Accel-**

*Kind Name Mask Description*

71 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit LatAcceleration 0x02 Bit 1: Optional child present

bit VerticalAcceleration 0x01 Bit 0 (LSB): Optional child

in Secured protocol data Unit(SPDU) and AID in Pseudonym Certifate

caused by other reasons

been executed

present

0x0d Indicating decryption error

identifier type

4

CNV2X\_SECREP\_ UNSIGNED\_MESSAGE

CNV2X\_SECREP\_ SIGNER\_CERTIFICATE\_

CNV2X\_SECREP\_ UNSUPPORTED\_SIGNER\_ IDENTIFIER\_TYPE

CNV2X\_SECREP\_ INCOMPATIBLE\_ PROTOCOL

CNV2X\_SECREP\_ UNENCRYPTED\_ MESSAGE

CNV2X\_SECREP\_ DECRYPTION\_ERROR

CNV2X\_SECREP\_ UNSUPPORTED\_ SIGNATURE\_ALGORITHM

CNV2X\_ SECREP\_ ERROR\_OTHER

**Tags:** atp.Status=draft

**8.7.3.1.39 CnV2xMsg\_AccelerationSet4WayPresenceType**

*Name* CnV2xMsg\_AccelerationSet4WayPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_AccelerationSet4WayType

**Tags:** atp.Status=draft

MISMATCH

or decrypt)

*Available via* CnV2x\_GeneralTypes.h

**erationSet4WayPresenceType** d

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Elements*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

CNV2X\_ SECREP\_AID\_

NOT\_FOUND

<span id="page-71-1"></span>**[CP\_SWS\_CnV2xMsg\_02031]**{DRAFT} **Definition of datatype CnV2xMsg\_Fuel**

0x00 – unknownFuel FuelType 0x01 – gasoline FuelType 0x02 – ethanol FuelType 0x03 – diesel FuelType 0x04 – electric FuelType 0x05 – hybrid FuelType 0x06 – hydrogen FuelType 0x07 – natGasLiquid FuelType 0x08 – natGasComp FuelType

0x09 – propane FuelType

<span id="page-71-2"></span>**[CP\_SWS\_CnV2xMsg\_02101]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_Position3DPresenceType](#page-72-2) *Comment* Mark optional childs present or not

invalid;

invalid

5

72 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Latitude of the geographical point, 1/10 micro degree. Range:

*Comment* Longtitude of the geographical point, 1/10 micro degree. Range:

<span id="page-71-3"></span>-900000000..900000001; The value 900000001 shall be used for

-1799999999..1800000001; The value 1800000001 shall be used for

*Description* Integer of DE\_FuelType as defined in CCSA YD/T 3709-2020.

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-71-0"></span>**8.7.3.2 BSM Data Frame Types**

**8.7.3.2.1 CnV2xMsg\_Position3DType**

*Name* CnV2xMsg\_Position3DType (draft)

Presence

Latitude

Longtitude

*Type* sint32

*Type* sint32

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_Position3DType** d

*Kind* Structure

*Elements*

**8.7.3.1.40 CnV2xMsg\_FuelTypeType**

*Name* CnV2xMsg\_FuelTypeType (draft)

**TypeType** d

*Range*

*Kind* Type *Derived from* uint8

4

<span id="page-72-1"></span>**[CP\_SWS\_CnV2xMsg\_02140]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-72-0"></span>**[CP\_SWS\_CnV2xMsg\_02102]**{DRAFT} **Definition of ImplementationDataType Cn**

5

73 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* semi-major axis accuracy at one standard dev; Range: 0..255 (0-12.7

255: unavailable semi-major axis value

<span id="page-72-3"></span>meter) Value 254: any value equal or greater than 12.70 meter ; Value

bit Elevation 0x01 Bit 0 (LSB): Optional child

<span id="page-72-2"></span>present

*Description* DF\_Position3D as defined in CCSA YD/T 3709-2020. Values for data elements within this

structure shall be used according that document.

*Elements Kind Name Mask Description*

*Comment* Elevation of the geographical point, in units of 10 cm steps above or

below the reference ellipsoid. Range: -4096..61439

Elevation

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_Position3DPresenceType** d

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_PositionAccuracyType** d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Elements*

*Type* sint32

**Tags:** atp.Status=draft

**8.7.3.2.2 CnV2xMsg\_Position3DPresenceType**

*Name* CnV2xMsg\_Position3DPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_Position3DType **Tags:** atp.Status=draft

**8.7.3.2.3 CnV2xMsg\_PositionAccuracyType**

*Name* CnV2xMsg\_PositionAccuracyType (draft)

SemiMajorAxisAccuracy *Type* uint8

SemiMinorAxisAccuracy

*Type* uint8

meter) Value 254: any value equal or greater than 12.70 meter ; Value

0.0054932479; Range: 0..65536 – a value of 0 shall be 0 degrees – a value of 1 shall be 0.0054932479 degrees – a value of 65534 shall be 359.9945078786 deg – a value of 65535 shall be used for orientation

4

unavailable *Description* DF\_PositionAccuracy as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-73-0"></span>**[CP\_SWS\_CnV2xMsg\_02103]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_PositionConfidenceSetPresenceType](#page-74-2)

*Comment* Absolute accuracy of a reported latitude and longtitude value

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PositionConfidenceType](#page-64-2)

*Type* [CnV2xMsg\\_ElevationConfidenceType](#page-65-1)

this structure shall be used according that document.

*Comment* Absolute accuracy of a reported elevation value *Description* DF\_PositionConfidenceSet as defined in CCSA YD/T 3709-2020. Values for data elements within

74 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

structure shall be used according that document.

SemiMajorAxisOrientation *Type* uint16

**Tags:** atp.Status=draft

**8.7.3.2.4 CnV2xMsg\_PositionConfidenceSetType**

*Name* CnV2xMsg\_PositionConfidenceSetType (draft)

PositionConfidence

Elevationconfidence

**Tags:** atp.Status=draft

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_PositionConfidenceSetType** d

<span id="page-73-1"></span>Presence

*Comment* semi-minor axis accuracy at one standard dev; Range: 0..255 (0-12.7

255: unavailable semi-major axis

*Comment* Orientation of semi-major axis ; Units of 360/65535 deg =

<span id="page-74-2"></span>present

**8.7.3.2.5 CnV2xMsg\_PositionConfidenceSetPresenceType**

*Elements Kind Name Mask Description*

**V2xMsg\_PositionConfidenceSetPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_MotionConfidenceSetType** d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

*Elements*

*Name* CnV2xMsg\_PositionConfidenceSetPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PositionConfidenceSetType

**Tags:** atp.Status=draft

**8.7.3.2.6 CnV2xMsg\_MotionConfidenceSetType**

*Name* CnV2xMsg\_MotionConfidenceSetType (draft)

SpeedConfidence

HeadingConfidence

**Tags:** atp.Status=draft

SteeringWheelAngleConfidence

<span id="page-74-3"></span>Presence

<span id="page-74-1"></span>**[CP\_SWS\_CnV2xMsg\_02141]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-74-0"></span>**[CP\_SWS\_CnV2xMsg\_02104]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_MotionConfidenceSetType](#page-74-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_SpeedConfidenceType](#page-66-1) *Comment* Absolute accuracy of speed value

*Type* [CnV2xMsg\\_HeadingConfidenceType](#page-67-1) *Comment* Absolute accuracy of Heading value

this structure shall be used according that document.

*Type* [CnV2xMsg\\_SteeringWheelAngleConfidenceType](#page-68-1)

*Comment* Absolute accuracy of steering wheelAngle value *Description* DF\_MotionConfidenceSet as defined in CCSA YD/T 3709-2020. Values for data elements within

75 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit ElevationConfidence 0x01 Bit 0 (LSB): Optional child

present

**8.7.3.2.7 CnV2xMsg\_MotionConfidenceSetPresenceType**

*Name* CnV2xMsg\_MotionConfidenceSetPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_MotionConfidenceSetType

**Tags:** atp.Status=draft

**8.7.3.2.8 CnV2xMsg\_AccelerationSet4WayType**

*Name* CnV2xMsg\_AccelerationSet4WayType (draft)

LongAcceleration

LatAcceleration

VerticalAcceleration

*Type* sint16

*Type* sint16

*Type* sint8

**ConfidenceSetPresenceType** d

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_AccelerationSet4WayType** d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Elements*

*Kind* Bitfield *Derived from* uint8

*Elements*

<span id="page-75-1"></span>**[CP\_SWS\_CnV2xMsg\_02142]**{DRAFT} **Definition of datatype CnV2xMsg\_Motion**

*Kind Name Mask Description*

<span id="page-75-0"></span>**[CP\_SWS\_CnV2xMsg\_02105]**{DRAFT} **Definition of ImplementationDataType Cn**

*Comment* acceleration at longitudinal direction,

*Comment* acceleration at latitude direction

<span id="page-75-2"></span>– LSB units are 0.01 m/sˆ2

– LSB units are 0.01 m/sˆ2

Range: -2000..2001

Range: -2000..2001

5

76 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

– the value 2000 shall be used for values greater than 2000 – the value -2000 shall be used for values less than -2000

– the value 2000 shall be used for values greater than 2000 – the value -2000 shall be used for values less than -2000

– a value of 2001 shall be used for Unavailable

– a value of 2001 shall be used for Unavailable

bit SteeringWheelAngleConfidence 0x04 Bit 2: Optional child present bit HeadingConfidence 0x02 Bit 1: Optional child present

bit SpeedConfidence 0x01 Bit 0 (LSB): Optional child

– LSB units of 0.02 G steps over -2.52 to +2.54 G – The value +127 shall be used for ranges >= 2.54 G – The value -126 shall be used for ranges <= 2.52 G – The value -127 shall be used for unavailable

*Comment* rotation around z-axis, LSB units of 0.01 degrees per second (signed)

4 *Comment* Vehicle acceleration at vertical direction

Rang: -127..127

Range: -32767..32767 *Description* DF\_AccelerationSet4Way as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-76-0"></span>**[CP\_SWS\_CnV2xMsg\_02107]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_BrakeSystemStatusPresenceType](#page-77-2)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_BrakePedalStatusType](#page-47-5) *Comment* Indicate the Vehicle pedal status

*Type* [CnV2xMsg\\_BrakeAppliedStatusType](#page-48-2) *Comment* Indicate the vehicle multiple brakes status

*Type* [CnV2xMsg\\_TractionControlStatusType](#page-48-3) *Comment* Indicate vehicle traction control status

*Type* [CnV2xMsg\\_AntiLockBrakeStatusType](#page-49-1)

*Type* [CnV2xMsg\\_StabilityControlStatusType](#page-50-2)

*Type* [CnV2xMsg\\_BrakeBoostAppliedType](#page-50-3)

77 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate vehicle brake boost status 5

*Comment* Indicate vehicle ABS status

*Comment* Indicate stability control status

YawRate

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_BrakeSystemStatusType** d

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Elements*

*Type* sint16

**Tags:** atp.Status=draft

**8.7.3.2.9 CnV2xMsg\_BrakeSystemStatusType**

*Name* CnV2xMsg\_BrakeSystemStatusType (draft)

BrakePedalStatus

BrakeAppliedStatus

TractionControlStatus

AntiLockBrakeStatus

StabilityControlStatus

BrakeBoostApplied

<span id="page-76-1"></span>Presence

this structure shall be used according that document.

4

*Type* [CnV2xMsg\\_AuxiliaryBrakeStatusType](#page-51-2)

*Description* DF\_BrakeSystemStatus as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-77-0"></span>**[CP\_SWS\_CnV2xMsg\_02108]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

<span id="page-77-1"></span>**[CP\_SWS\_CnV2xMsg\_02109]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_VehicleSizePresenceType](#page-78-2) *Comment* Mark optional childs present or not

<span id="page-77-3"></span>5

78 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit AntiLockBrakeStatus 0x08 Bit 3: Optional child present bit StabilityControlStatus 0x04 Bit 2: Optional child present bit BrakeBoostApplied 0x02 Bit 1: Optional child present

bit AuxiliaryBrakeStatus 0x01 Bit 0 (LSB): Optional child

<span id="page-77-2"></span>present

*Comment* Indicate auxiliary brake status

this structure shall be used according that document.

AuxiliaryBrakeStatus

**Tags:** atp.Status=draft

**V2xMsg\_BrakeSystemStatusPresenceType** d

*Name* CnV2xMsg\_BrakeSystemStatusPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_BrakeSystemStatusType **Tags:** atp.Status=draft

**8.7.3.2.10 CnV2xMsg\_BrakeSystemStatusPresenceType**

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.11 CnV2xMsg\_VehicleSizeType**

*Name* CnV2xMsg\_VehicleSizeType (draft)

Presence

VehicleWidth

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_VehicleSizeType** d

*Kind* Structure

*Elements*

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

4

*Comment* Vehicle width, LSB units are 1 cm Range: 0..1023

*Comment* Vehicle length, LSB units of 1 cm Range: 0..4095

*Comment* Vehicle height, LSB units of 5 cm Range: 0..127

<span id="page-78-0"></span>**[CP\_SWS\_CnV2xMsg\_02110]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-78-1"></span>**[CP\_SWS\_CnV2xMsg\_02111]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-78-3"></span>*Type* [CnV2xMsg\\_VehicleClassificationPresenceType](#page-79-2) 5

79 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit VehicleHeight 0x01 Bit 0 (LSB): Optional child

<span id="page-78-2"></span>present

*Description* DF\_VehicleSize as defined in CCSA YD/T 3709-2020. Values for data elements within this

structure shall be used according that document.

*Elements Kind Name Mask Description*

*Type* uint16

*Type* uint16

*Type* uint8

**Tags:** atp.Status=draft

**8.7.3.2.12 CnV2xMsg\_VehicleSizePresenceType**

*Name* CnV2xMsg\_VehicleSizePresenceType (draft)

*Description* Presence flags for CnV2xMsg\_VehicleSizeType **Tags:** atp.Status=draft

**8.7.3.2.13 CnV2xMsg\_VehicleClassificationType**

*Name* CnV2xMsg\_VehicleClassificationType (draft)

VehicleLength

VehicleHeight

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_VehicleSizePresenceType** d

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_VehicleClassificationType** d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure *Elements* Presence

4

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_BasicVehicleClassType](#page-63-1)

*Description* DF\_VehicleClassification as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-79-0"></span>**[CP\_SWS\_CnV2xMsg\_02112]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-79-1"></span>**[CP\_SWS\_CnV2xMsg\_02113]**{DRAFT} **Definition of datatype CnV2xMsg\_DDate**

*Type* [CnV2xMsg\\_DDateTimePresenceType](#page-80-1)

80 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Mark optional childs present or not 5

bit FuelType 0x01 Bit 0 (LSB): Optional child

<span id="page-79-2"></span>present

*Comment* Vehicle basic type

*Type* [CnV2xMsg\\_FuelType](#page-69-3) *Comment* Vehicle fule type

this structure shall be used according that document.

BasicVehicleClass

**Tags:** atp.Status=draft

**V2xMsg\_VehicleClassificationPresenceType** d

*Name* CnV2xMsg\_VehicleClassificationPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_VehicleClassificationType

**Tags:** atp.Status=draft

**8.7.3.2.14 CnV2xMsg\_VehicleClassificationPresenceType**

*Elements Kind Name Mask Description*

FuelType

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

**TimeType** d

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.15 CnV2xMsg\_DDateTimeType**

*Name* CnV2xMsg\_DDateTimeType (draft)

Presence

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

4

*Comment* Indicate calendar year, 0 indicate unkown Range: 0..4095

*Comment* Indicate months of a year, 0 indicate unkown Range: 0..12

*Comment* Indicate Days of a month, 0 indicate unkown Range:0..31

*Comment* Indicate hours in a day, =24 present unkonwn Range:0..31

*Comment* Indicate minutes in one hour, 60 present unkown Range: 0..60

*Comment* unit: millisecond, indicate milliseconds in a minute, =60000 present

*Comment* Indicates the minute difference from UTC time Range: -840..840

unknown Range: 0..65536

*Description* DF\_DDateTime as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-80-0"></span>**[CP\_SWS\_CnV2xMsg\_02144]**{DRAFT} **Definition of datatype CnV2xMsg\_DDate**

*Kind Name Mask Description*

<span id="page-80-1"></span>5

81 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit DYear 0x40 Bit 6: Optional child present bit DMonth 0x20 Bit 5: Optional child present bit DDay 0x10 Bit 4: Optional child present bit DHour 0x08 Bit 3: Optional child present bit DMinute 0x04 Bit 2: Optional child present

bit DSecond 0x02 Bit 1: Optional child present

structure shall be used according that document.

DYear

DMonth

DDay

DHour

DMinute

DSecond

DTimeoffset

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**TimePresenceType** d

*Kind* Bitfield *Derived from* uint8

*Elements*

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* sint16

**Tags:** atp.Status=draft

**8.7.3.2.16 CnV2xMsg\_DDateTimePresenceType**

*Name* CnV2xMsg\_DDateTimePresenceType (draft)

present

4

<span id="page-81-0"></span>**[CP\_SWS\_CnV2xMsg\_02114]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 12-bit value indicating latitude and longitude deviation

*Comment* 12-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-24B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-81-1"></span>**[CP\_SWS\_CnV2xMsg\_02115]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 14-bit value indicating latitude and longitude deviation

*Comment* 14-bit value indicating latitude and longtitude deviation

<span id="page-81-3"></span>5

82 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_OffsetLLB14Type](#page-55-2)

*Type* [CnV2xMsg\\_OffsetLLB14Type](#page-55-2)

*Type* [CnV2xMsg\\_OffsetLLB12Type](#page-54-2)

*Type* [CnV2xMsg\\_OffsetLLB12Type](#page-54-2)

this structure shall be used according that document.

*Description* Presence flags for CnV2xMsg\_DDateTimeType **Tags:** atp.Status=draft

**8.7.3.2.17 CnV2xMsg\_PositionOffsetLL24BType**

*Name* CnV2xMsg\_PositionOffsetLL24BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.18 CnV2xMsg\_PositionOffsetLL28BType**

*Name* CnV2xMsg\_PositionOffsetLL28BType (draft)

Lon

Lat

<span id="page-81-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLL28BType** d

*Elements*

*Kind* Structure

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLL24BType** d

*Elements*

*Kind* Structure

bit DTimeOffset 0x01 Bit 0 (LSB): Optional child

4 *Description* DF\_PositionOffset-LL-28B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-82-0"></span>**[CP\_SWS\_CnV2xMsg\_02116]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 16-bit value indicating latitude and longitude deviation

*Comment* 16-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-32B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-82-1"></span>**[CP\_SWS\_CnV2xMsg\_02117]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 18-bit value indicating latitude and longitude deviation

*Comment* 18-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-36B as defined in CCSA YD/T 3709-2020. Values for data elements within

83 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_OffsetLLB18Type](#page-56-3)

*Type* [CnV2xMsg\\_OffsetLLB18Type](#page-56-3)

this structure shall be used according that document.

*Type* [CnV2xMsg\\_OffsetLLB16Type](#page-55-3)

*Type* [CnV2xMsg\\_OffsetLLB16Type](#page-55-3)

this structure shall be used according that document.

this structure shall be used according that document.

**Tags:** atp.Status=draft

**8.7.3.2.19 CnV2xMsg\_PositionOffsetLL32BType**

*Name* CnV2xMsg\_PositionOffsetLL32BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.20 CnV2xMsg\_PositionOffsetLL36BType**

*Name* CnV2xMsg\_PositionOffsetLL36BType (draft)

**Tags:** atp.Status=draft

<span id="page-82-3"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-82-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLL36BType** d

*Elements*

*Kind* Structure

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLL32BType** d

*Elements*

*Kind* Structure

**8.7.3.2.21 CnV2xMsg\_PositionOffsetLL44BType**

*Name* CnV2xMsg\_PositionOffsetLL44BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.22 CnV2xMsg\_PositionOffsetLL48BType**

*Name* CnV2xMsg\_PositionOffsetLL48BType (draft)

**Tags:** atp.Status=draft

<span id="page-83-3"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

<span id="page-83-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLL48BType** d

*Elements*

*Kind* Structure

**OffsetLL44BType** d

*Elements*

*Kind* Structure

<span id="page-83-0"></span>**[CP\_SWS\_CnV2xMsg\_02118]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 22-bit value indicating latitude and longitude deviation

*Comment* 22-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-44B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-83-1"></span>**[CP\_SWS\_CnV2xMsg\_02119]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 24-bit value indicating latitude and longitude deviation

*Comment* 24-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-48B as defined in CCSA YD/T 3709-2020. Values for data elements within

84 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_OffsetLLB24Type](#page-56-5)

*Type* [CnV2xMsg\\_OffsetLLB24Type](#page-56-5)

this structure shall be used according that document.

*Type* [CnV2xMsg\\_OffsetLLB22Type](#page-56-4)

*Type* [CnV2xMsg\\_OffsetLLB22Type](#page-56-4)

this structure shall be used according that document.

**8.7.3.2.23 CnV2xMsg\_PositionOffsetLL64BType**

*Name* CnV2xMsg\_PositionOffsetLL64BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.24 CnV2xMsg\_PositionOffsetLLType**

*Name* CnV2xMsg\_PositionOffsetLLType (draft)

<span id="page-84-3"></span>PositonLL24B

PositionLL28B

PositionLL32B

PositionLL36B

PositionLL44B

PositionLL48B

<span id="page-84-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLLType** d

*Elements*

*Kind* Union

**OffsetLL64BType** d

*Elements*

*Kind* Structure

<span id="page-84-0"></span>**[CP\_SWS\_CnV2xMsg\_02120]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Comment* 32-bit value indicating latitude and longitude deviation

*Comment* 32-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-64B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-84-1"></span>**[CP\_SWS\_CnV2xMsg\_02121]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Type* [CnV2xMsg\\_PositionOffsetLL24BType](#page-81-2)

*Type* [CnV2xMsg\\_PositionOffsetLL28BType](#page-81-3)

*Type* [CnV2xMsg\\_PositionOffsetLL32BType](#page-82-2)

*Type* [CnV2xMsg\\_PositionOffsetLL36BType](#page-82-3)

*Type* [CnV2xMsg\\_PositionOffsetLL44BType](#page-83-2)

*Type* [CnV2xMsg\\_PositionOffsetLL48BType](#page-83-3)

5

85 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* 12-bit value indicating latitude and longitude deviation

*Comment* 14-bit value indicating latitude and longitude deviation

*Comment* 16-bit value indicating latitude and longitude deviation

*Comment* 18-bit value indicating latitude and longitude deviation

*Comment* 22-bit value indicating latitude and longitude deviation

*Comment* 24-bit value indicating latitude and longitude deviation

*Type* [CnV2xMsg\\_LongtitudeType](#page-57-3)

*Type* [CnV2xMsg\\_LatitudeType](#page-57-4)

this structure shall be used according that document.

4

*Comment* 32-bit value indicating latitude and longitude deviation **Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_PositionOffsetLL64BType](#page-84-2)

*Description* DF\_PositionOffsetLL as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-85-0"></span>**[CP\_SWS\_CnV2xMsg\_02122]**{DRAFT} **Definition of datatype CnV2xMsg\_Vertical**

*Type* [CnV2xMsg\\_VerOffsetB07Type](#page-57-5) *Comment* 7-bit value indicating vertical deviation

*Type* [CnV2xMsg\\_VerOffsetB08Type](#page-58-3) *Comment* 8-bit value indicating vertical deviation

*Type* [CnV2xMsg\\_VerOffsetB09Type](#page-58-4) *Comment* 9-bit value indicating vertical deviation

*Type* [CnV2xMsg\\_VerOffsetB10Type](#page-58-5)

*Type* [CnV2xMsg\\_VerOffsetB11Type](#page-59-3)

*Type* [CnV2xMsg\\_VerOffsetB12Type](#page-59-4)

structure shall be used according that document.

*Comment* 10-bit value indicating vertical deviation

*Comment* 11-bit value indicating vertical deviation

*Comment* 12-bit value indicating vertical deviation *Description* DF\_VerticalOffset as defined in CCSA YD/T 3709-2020. Values for data elements within this

86 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

structure shall be used according that document.

PositionLL64B

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.25 CnV2xMsg\_VertcalOffsetType**

*Name* CnV2xMsg\_VerticalOffsetType (draft)

<span id="page-85-1"></span>VerOffsetB07

VerOffsetB08

VerOffsetB09

VerOffsetB10

VerOffsetB11

VerOffsetB12

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**Tags:** atp.Status=draft

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Union

**OffsetType** d

*Elements*

**8.7.3.2.26 CnV2xMsg\_PositionOffsetLLVType**

*Name* CnV2xMsg\_PositionOffsetLLVType (draft)

PositionOffsetLL

VerticalOffset

VerticalOffsetTypeIndicator *Type* uint8

**Tags:** atp.Status=draft

**8.7.3.2.27 CnV2xMsg\_PositionOffsetLLVPresenceType**

*Name* CnV2xMsg\_PositionOffsetLLVPresenceType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**OffsetLLVPresenceType** d

*Kind* Bitfield *Derived from* uint8

PositionOffsetLLTypeIndicator *Type* uint8

Presence

**OffsetLLVType** d

*Elements*

*Kind* Structure

<span id="page-86-0"></span>**[CP\_SWS\_CnV2xMsg\_02123]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

*Type* [CnV2xMsg\\_PositionOffsetLLVPresenceType](#page-86-2)

0x01: PositonLL28B 0x02: PositonLL32B 0x03: PositonLL36B 0x04: PositonLL44B 0x05: PositonLL48B 0x06: PositonLL64B

*Comment* Indicatiing the exact Union type of PositionOffsetLL 0x00: Positon

*Comment* Indicating the exact Union type of VerticalOffset, 0x00: VerOffsetB07,

VerOffsetB11, 0x05: VerOffsetB12

0x01: VerOffsetB08, 0x02: VerOffsetB09, 0x03: VerOffsetB10, 0x04:

*Comment* Mark optional childs present or not

<span id="page-86-3"></span>LL24B

*Type* [CnV2xMsg\\_PositionOffsetLLType](#page-84-3)

*Type* [CnV2xMsg\\_VerticalOffsetType](#page-85-1) *Comment* Indicating vertical deviation

structure shall be used according that document.

*Elements Kind Name Mask Description*

*Comment* Indicating latitude and longitude deviation

*Description* DF\_PositionOffsetLLV as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-86-1"></span>**[CP\_SWS\_CnV2xMsg\_02124]**{DRAFT} **Definition of datatype CnV2xMsg\_Position**

<span id="page-86-2"></span>5

87 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

present

4

<span id="page-87-0"></span>**[CP\_SWS\_CnV2xMsg\_02125]**{DRAFT} **Definition of ImplementationDataType Cn**

*Comment* Radius of curvature, Unit is 0.1m Range: 0..65535

*Description* DF\_PathPrediction as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-87-1"></span>**[CP\_SWS\_CnV2xMsg\_02126]**{DRAFT} **Definition of ImplementationDataType Cn**

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_ResponseTypeType](#page-59-5)

<span id="page-87-3"></span>5

88 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Response type

*Type* [CnV2xMsg\\_VehicleEmergencyExtensionsPresenceType](#page-88-2)

structure shall be used according that document.

*Comment* Confidence of path prediction, LSB units of 0.5 percent. Range: 0..200

*Description* Presence flags for CnV2xMsg\_PositionOffsetLLVType **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_PathPredictionType** d

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

*Elements*

**8.7.3.2.28 CnV2xMsg\_PathPredictionType**

*Name* CnV2xMsg\_PathPredictionType (draft)

<span id="page-87-2"></span>radiusOfCurve

Confidence

*Type* uint16

*Type* uint8

**8.7.3.2.29 CnV2xMsg\_VehicleEmergencyExtensionsType**

**Tags:** atp.Status=draft

**V2xMsg\_VehicleEmergencyExtensionsType** d

Presence

ResponseType

SirenInUse

*Name* CnV2xMsg\_VehicleEmergencyExtensionsType (draft)

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

bit VerticalOffset 0x01 Bit 0 (LSB): Optional child

4

*Description* DF\_VehicleEmergencyExtensions as defined in CCSA YD/T 3709-2020. Values for data elements

<span id="page-88-1"></span>**[CP\_SWS\_CnV2xMsg\_02143]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

<span id="page-88-0"></span>**[CP\_SWS\_CnV2xMsg\_02129]**{DRAFT} **Definition of datatype CnV2xMsg\_Path**

*Type* [CnV2xMsg\\_PathHistoryPointPresenceType](#page-89-1)

89 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Mark optional childs present or not 5

bit ResponseType 0x04 Bit 2: Optional child present bit SirenInUse 0x02 Bit 1: Optional child present

bit LightBarInUse 0x01 Bit 0 (LSB): Optional child

<span id="page-88-2"></span>present

*Type* [CnV2xMsg\\_SirenInUseType](#page-60-1)

*Type* [CnV2xMsg\\_LightbarInUseType](#page-61-3)

within this structure shall be used according that document.

**8.7.3.2.30 CnV2xMsg\_VehicleEmergencyExtensionsPresenceType**

*Comment* Siren status

*Comment* Light bar status

LightbarInUse

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

**HistoryPointType** d

*Elements*

*Kind* Structure

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**Tags:** atp.Status=draft

**V2xMsg\_VehicleEmergencyExtensionsPresenceType** d

*Name* CnV2xMsg\_VehicleEmergencyExtensionsPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_VehicleEmergencyExtensionsType

**Tags:** atp.Status=draft

**8.7.3.2.31 CnV2xMsg\_PathHistoryPointType**

*Name* CnV2xMsg\_PathHistoryPointType (draft)

Presence

Range: 1..65535 ; A value of 65534 to be used for 655.34 seconds or

4

*Comment* Indicate time offset of reference time point, LSB units of of 10 mSec.

greater, a value of 65535 to be unavailable

*Comment* Indicate vehicle tspeed, Units of 0.02 m/s. Range: 0..8191; The value 8191 indicates that speed is unavailable

*Comment* Indicate vehicle heading, LSB is in units of 1.5 degrees. Range:

0..240; the value 240 shall be used for unavailable

*Type* [CnV2xMsg\\_PositionOffsetLLVType](#page-86-3) *Comment* Indicate vehicle 3D position offset

*Type* [CnV2xMsg\\_PositionConfidenceSetType](#page-73-1) *Comment* Indicate confidence of Vehicle position

*Description* DF\_PathHistoryPoint as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-89-0"></span>**[CP\_SWS\_CnV2xMsg\_02130]**{DRAFT} **Definition of datatype CnV2xMsg\_Path**

90 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit PositonConfidenceSet 0x01 Bit 0 (LSB): Optional child

<span id="page-89-1"></span>present

structure shall be used according that document.

*Elements Kind Name Mask Description*

PositionOffsetLLV

*Type* uint16

*Type* uint16

*Type* uint8

PositonConfidenceSet

**Tags:** atp.Status=draft

**8.7.3.2.32 CnV2xMsg\_PathHistoryPointPresenceType**

*Name* CnV2xMsg\_PathHistoryPointPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PathHistoryPointType **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**HistoryPointPresenceType** d

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

CroseHeading

TimeOffset

Speed

**8.7.3.2.33 CnV2xMsg\_PathHistoryPointListType**

*Name* CnV2xMsg\_PathHistoryPointListType (draft)

PositionOffsetLLV

*Type* uint8

*Size* 23

**Tags:** atp.Status=draft

**V2xMsg\_PathHistoryPointListType** d

<span id="page-90-2"></span>Count

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_PathHistoryType** d

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.34 CnV2xMsg\_PathHistoryType**

*Name* CnV2xMsg\_PathHistoryType (draft)

<span id="page-90-3"></span>Presence

GNSSStatus

CrumbData

InitialPositionFullVector

**Tags:** atp.Status=draft

*Elements*

<span id="page-90-0"></span>**[CP\_SWS\_CnV2xMsg\_02131]**{DRAFT} **Definition of ImplementationDataType Cn**

*Comment* Number of valid elements within array.

*Comment* Indicate vehicle 3D position offset *Description* DF\_PathHistoryPointList as defined in CCSA YD/T 3709-2020. Values for data elements within

this structure shall be used according that document.

*Type* Array of [CnV2xMsg\\_PathHistoryPointListType](#page-90-2)

<span id="page-90-1"></span>**[CP\_SWS\_CnV2xMsg\_02132]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_PathHistoryPresenceType](#page-91-2) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_FullPositionVectorType](#page-91-3) *Comment* Indicate initial vehicle position vecor

*Type* [CnV2xMsg\\_PathHistoryPointListType](#page-90-2)

91 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_GNSSStatusType](#page-54-3)

*Comment* Indicate path history points list *Description* DF\_PathHistory as defined in CCSA YD/T 3709-2020. Values for data elements within this

*Comment* Indicate time offset

structure shall be used according that document.

<span id="page-91-2"></span>present

**8.7.3.2.35 CnV2xMsg\_PathHistoryPresenceType**

*Name* CnV2xMsg\_PathHistoryPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PathHistoryType **Tags:** atp.Status=draft

**8.7.3.2.36 CnV2xMsg\_FullPositionVectorType**

*Name* CnV2xMsg\_FullPositionVectorType (draft)

<span id="page-91-3"></span>Presence

Positon3D

Heading

Speed

TransmissionState

*Type* uint16

*Type* uint16

PositionConfidenceSet

TimeConfidence

**V2xMsg\_PathHistoryPresenceType** d

*Available via* Rte\_CnV2xMsg\_Type.h

**V2xMsg\_FullPositionVectorType** d

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Structure

*Elements*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Elements*

<span id="page-91-1"></span>**[CP\_SWS\_CnV2xMsg\_02133]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

<span id="page-91-0"></span>**[CP\_SWS\_CnV2xMsg\_02127]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_FullPositionVectorPresenceType](#page-92-1)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_TransmissionStateType](#page-51-3) *Comment* Indicate vehicle transmission state

*Type* [CnV2xMsg\\_PositionConfidenceSetType](#page-73-1) *Comment* Indicate vehicle position confidence

5

92 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_Position3DType](#page-71-3) *Comment* Indicate vehicle 3D position

*Comment* Indicate vehicle heading

*Comment* Indicate vehicle speed

bit InitialPositionFullVector 0x02 Bit 1: Optional child present

bit GNSSStatus 0x01 Bit 0 (LSB): Optional child

4

*Type* [CnV2xMsg\\_TimeConfidenceType](#page-52-1)

*Type* [CnV2xMsg\\_MotionConfidenceSetType](#page-74-3) *Comment* Indicate vehicle Motion confidence *Description* DF\_FullPositionVector as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-92-0"></span>**[CP\_SWS\_CnV2xMsg\_02128]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

93 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit DDataTime 0x40 Bit 3: Optional child present bit Heading 0x20 Bit 5:Optional child present bit TransmissionState 0x10 Bit 4:Optional child present bit Speed 0x08 Bit 3:Optional child present bit PositionConfidenceSet 0x04 Bit 2: Optional child present bit TimeConfidence 0x02 Bit 1: Optional child present

bit MotionConfidenceSet 0x01 Bit 0 (LSB): Optional child

<span id="page-92-1"></span>present

*Comment* Indicate time confidence

structure shall be used according that document.

MotionConfidenceSet

**Tags:** atp.Status=draft

**8.7.3.2.37 CnV2xMsg\_FullPositionVectorPresenceType**

**V2xMsg\_FullPositionVectorPresenceType** d

*Name* CnV2xMsg\_FullPositionVectorPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_FullPositionVectorType **Tags:** atp.Status=draft

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.38 CnV2xMsg\_VehicleSafetyExtensionsType**

*Name* CnV2xMsg\_VehicleSafetyExtensionsType (draft)

VehicleEventFlags

PathHistory

PathPrediction

ExteriorLights

**Tags:** atp.Status=draft

**V2xMsg\_VehicleSafetyExtensionsPresenceType** d

*Name* CnV2xMsg\_VehicleSafetyExtensionsPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_VehicleSafetyExtensionsType

**Tags:** atp.Status=draft

**8.7.3.2.39 CnV2xMsg\_VehicleSafetyExtensionsPresenceType**

**V2xMsg\_VehicleSafetyExtensionsType** d

<span id="page-93-3"></span>Presence

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Kind* Bitfield *Derived from* uint8

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

*Elements*

<span id="page-93-0"></span>**[CP\_SWS\_CnV2xMsg\_02134]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_VehicleSafetyExtensionsPresenceType](#page-93-2)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_VehicleEventFlagsType](#page-61-2) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PathHistoryType](#page-90-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PathPredictionType](#page-87-2) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_ExteriorLightsType](#page-62-1)

*Comment* Mark optional childs present or not *Description* DF\_VehicleSafetyExtensions as defined in CCSA YD/T 3709-2020. Values for data elements within this structure shall be used according that document.

<span id="page-93-1"></span>**[CP\_SWS\_CnV2xMsg\_02135]**{DRAFT} **Definition of ImplementationDataType Cn**

*Kind Name Mask Description*

5

94 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit VehicleEventFlags 0x04 Bit 2: Optional child present bit PathPrediction 0x02 Bit 1: Optional child present

bit ExteriorLights 0x01 Bit 0 (LSB): Optional child

<span id="page-93-2"></span>present

4

<span id="page-94-0"></span>**[CP\_SWS\_CnV2xMsg\_02136]**{DRAFT} **Definition of ImplementationDataType Cn**

*Comment* Msg count, Range: 0..127; After the number reaches 127, the next one

*Comment* Indicate milliseconds in a minute, Range: 0..65535; a value =6000

*Type* [CnV2xMsg\\_BsmPresenceType](#page-96-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_VehicleIDType](#page-64-3)

*Type* [CnV2xMsg\\_TimeConfidenceType](#page-52-1)

*Type* [CnV2xMsg\\_PositionAccuracyType](#page-72-3) *Comment* Accuracy for GNSS system

*Comment* Realtime position confidence

*Type* [CnV2xMsg\\_PositonConfidenceSetType](#page-98-2)

*Type* [CnV2xMsg\\_TransmissionStateType](#page-51-3) *Comment* Indicate vehicle transmission state

5

95 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate time confidence

*Type* [CnV2xMsg\\_Position3DType](#page-71-3) *Comment* Indicate vehicle 3D position

goes back to 0

indicate invalid value

*Variation* –

**V2xMsg\_BsmType** d

*Elements*

*Kind* Structure

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.40 CnV2xMsg\_BsmType**

*Name* CnV2xMsg\_BsmType (draft)

<span id="page-94-1"></span>Presence

MsgCount

DSecond

TimeConfidence

PositionAccuracy

PositionConfidenceSet

TransmissionState

*Type* uint16

Speed

Position3D

Id

*Type* uint8

*Comment* Vehicle ID

*Type* uint16

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

4

for unavailable

*Type* [CnV2xMsg\\_MotionConfidenceSetType](#page-74-3) *Comment* Indicate vehicle Motion confidence

*Type* [CnV2xMsg\\_AccelerationSet4WayType](#page-75-2)

*Type* [CnV2xMsg\\_BrakeSystemStatusType](#page-76-1) *Comment* Indicate vehicle brake system status

*Type* [CnV2xMsg\\_VehicleClassificationType](#page-78-3)

*Type* [CnV2xMsg\\_VehicleSafetyExtensionsType](#page-93-3) *Comment* Vehicle safety auxiliary information

*Type* [CnV2xMsg\\_VehicleEmergencyExtensionsType](#page-87-3) *Comment* Auxiliary information for emergency vehicles *Description* BSM frame as defined in CCSA YD/T 3709-2020. Values for data elements within this structure

96 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate 4 way acceleration

*Type* [CnV2xMsg\\_VehicleSizeType](#page-77-3)

*Comment* Indicate vehicle size

*Comment* Indicate vehicle types

Heading

*Type* uint16

*Type* sint8

SteeringWheelAngle

MotionConfidenceSet

AccelerationSet4Way

BrakeSystemStatus

VehicleClassification

VehicleSafetyExtensions

**Tags:** atp.Status=draft

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Available via* Rte\_CnV2xMsg\_Type.h

VehicleEmergencyExtensions

shall be used according that document.

VehicleSize

*Comment* Indicate vehicle speed, Units of 0.02 m/s, Range: 0..8191; The value 8191 indicates that speed is unavailable

*Comment* Indicate vehicle heading, LSB of 0.0125 degrees Range: 0..28800

*Comment* Absolute accuracy of steering wheelAngle value, Units of 1.5 degrees.

Range: -126..127; A range of 189 to +189 degrees, +127 to be used

present

**8.7.3.2.41 CnV2xMsg\_BsmPresenceType**

*Name* CnV2xMsg\_BsmPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_BsmType **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.42 CnV2xMsg\_BsmRootType**

*Name* CnV2xMsg\_BsmRootType (draft)

<span id="page-96-2"></span>Bsm

TransactionID

RxParams

*Available via* Rte\_CnV2xMsg\_Type.h

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_BsmRootType** d

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Elements*

**V2xMsg\_BsmPresenceType** d

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Elements*

<span id="page-96-0"></span>**[CP\_SWS\_CnV2xMsg\_02137]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-96-3"></span>*Kind Name Mask Description*

<span id="page-96-1"></span>**[CP\_SWS\_CnV2xMsg\_02138]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_BsmType](#page-94-1) *Comment* Structure of the BSM data

*Comment* TransactionId for received BSM

*Comment* Rx parameters of the received BSM packet

97 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_RxParamsType](#page-27-5)

*Type* uint32

*Description* BSM root message structure delivered to Applications **Tags:** atp.Status=draft

bit TimeConfidence 0x04 Bit 2: Optional child present bit MotionConfidenceSet 0x02 Bit 1: Optional child present

bit VehicleEmergencyExtesnsions 0x01 Bit 0 (LSB): Optional child

**8.7.3.2.43 CnV2xMsg\_PositionAndTimeType**

*Name* CnV2xMsg\_PositionAndTimeType (draft)

<span id="page-97-1"></span>Position3D

Timestamp

Heading

Speed

Position3DValid

PositionAccuracyValid

**Tags:** atp.Status=draft

PositionAccuracy

**V2xMsg\_PositionAndTimeType** d

*Kind* Structure

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

**V2xMsg\_MapRootType** d

*Kind* Structure *Description* –

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.44 CnV2xMsg\_MapRootType**

*Name* CnV2xMsg\_MapRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-97-2"></span>**Tags:** atp.Status=draft

*Elements*

<span id="page-97-0"></span>**[CP\_SWS\_CnV2xMsg\_02139]**{DRAFT} **Definition of ImplementationDataType Cn**

*Type* [CnV2xMsg\\_Position3DType](#page-71-3)

*Type* [CnV2xMsg\\_PositionAccuracyType](#page-72-3) *Comment* Accuracy for GNSS system

*Comment* Heading [0.0125 degree] Range: 0..28800

*Comment* Speed [0.02 m/s] Range: 0..8192

*Comment* Indicates that position3Dis valid

*Description* Position and time related information as defined within CCSA YD/T 3709-2020

*Comment* Indicates that PositionAccuracy is valid

<span id="page-97-3"></span>**[CP\_SWS\_CnV2xMsg\_91005]**{DRAFT} **Definition of ImplementationDataType Cn**

98 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate 3D position

*Comment* Timestamp [1 ms]

*Type* uint32

*Type* uint16

*Type* uint16

*Type* boolean

*Type* boolean

c*()*

c*()*

c*()*

c*()*

**8.7.3.2.45 CnV2xMsg\_PositonConfidenceSetType**

*Name* CnV2xMsg\_PositonConfidenceSetType (draft)

<span id="page-98-2"></span>**Tags:** atp.Status=draft

**V2xMsg\_PositonConfidenceSetType** d

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.46 CnV2xMsg\_RsiRootType**

*Name* CnV2xMsg\_RsiRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.47 CnV2xMsg\_RsmRootType**

*Name* CnV2xMsg\_RsmRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-98-1"></span>**Tags:** atp.Status=draft

<span id="page-98-0"></span>**Tags:** atp.Status=draft

*Kind* Structure *Description* –

*Variation* –

**V2xMsg\_RsiRootType** d

*Kind* Structure *Description* –

**V2xMsg\_RsmRootType** d

*Kind* Structure *Description* –

*Variation* –

*Variation* –

<span id="page-98-5"></span>**[CP\_SWS\_CnV2xMsg\_91003]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-98-3"></span>**[CP\_SWS\_CnV2xMsg\_91000]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-98-4"></span>**[CP\_SWS\_CnV2xMsg\_91001]**{DRAFT} **Definition of ImplementationDataType Cn**

99 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-99-6"></span>**[CP\_SWS\_CnV2xMsg\_91002]**{DRAFT} **Definition of ImplementationDataType Cn**

<span id="page-99-3"></span>**[CP\_SWS\_CnV2xMsg\_07001]**{DRAFT} **Definition of Port CnV2xMsg\_Vdp re-**

<span id="page-99-4"></span>**[CP\_SWS\_CnV2xMsg\_07002]**{DRAFT} **Definition of Port CnV2xMsg\_CnV2xAppl**

100 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.2.48 CnV2xMsg\_SpatRootType**

*Name* CnV2xMsg\_SpatRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-99-1"></span>**8.7.4.1 CnV2xMsg\_CnV2xMsg\_Vdp**

**quired by module CnV2xMsg** d

*Variation* –

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Name* CnV2xMsg\_Vdp (draft)

<span id="page-99-5"></span>**Tags:** atp.Status=draft

*Kind* RequiredPort *Interface* [CnV2xMsgVdp](#page-44-6)

<span id="page-99-2"></span>**8.7.4.2 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationBSM**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationBsm](#page-44-7)

**RxIndicationBSM provided by module CnV2xMsg** d

*Description* Port for delivering received BSMs to application layer **Tags:** atp.Status=draft

*Name* CnV2xMsg\_CnV2xApplRxIndicationBSM (draft)

*Description* Port for retrieving data from VDP application **Tags:** atp.Status=draft

**V2xMsg\_SpatRootType** d

*Kind* Structure *Description* –

*Variation* –

c*()*

<span id="page-99-0"></span>**8.7.4 Ports**

<span id="page-100-3"></span>**[CP\_SWS\_CnV2xMsg\_07003]**{DRAFT} **Definition of Port CnV2xMsg\_Poti pro-**

<span id="page-100-4"></span>**[CP\_SWS\_CnV2xMsg\_07004]**{DRAFT} **Definition of Port CnV2xMsg\_CnV2xAppl**

<span id="page-100-5"></span>**[CP\_SWS\_CnV2xMsg\_07005]**{DRAFT} **Definition of Port CnV2xMsg\_CnV2xAppl**

101 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-100-0"></span>**8.7.4.3 CnV2xMsg\_CnV2xMsg\_Poti**

**vided by module CnV2xMsg** d

*Variation* –

*Variation* –

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Name* CnV2xMsg\_Poti (draft)

*Kind* ProvidedPort *Interface* [CnV2xMsgPoti](#page-46-7) *Description* Service port for exchange of Postion and Time info. **Tags:** atp.Status=draft

<span id="page-100-1"></span>**8.7.4.4 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationRSI**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationRsi](#page-45-6)

<span id="page-100-2"></span>**8.7.4.5 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationRSM**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationRsm](#page-45-7)

**RxIndicationRSI provided by module CnV2xMsg** d

*Description* Port for delivering received RSIs to application layer **Tags:** atp.Status=draft

**RxIndicationRSM provided by module CnV2xMsg** d

*Description* Port for delivering received RSMs to application layer **Tags:** atp.Status=draft

*Name* CnV2xMsg\_CnV2xApplRxIndicationRSM (draft)

*Name* CnV2xMsg\_CnV2xApplRxIndicationRSI (draft)

<span id="page-101-0"></span>**8.7.4.6 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationSPAT**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationSpat](#page-46-8)

<span id="page-101-1"></span>**8.7.4.7 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationMAP**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationMap](#page-46-9)

**tionSPAT provided by module CnV2xMsg** d

**tionMAP provided by module CnV2xMsg** d

*Name* CnV2xMsg\_CnV2xApplRxIndicationMAP

*Description* Port for delivering received MAPs to application layer

*Variation* –

*Variation* –

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

c*[\(CP\\_SRS\\_CnV2X\\_00501\)](#page-14-1)*

*Name* CnV2xMsg\_CnV2xApplRxIndicationSPAT

*Description* Port for delivering received SPATs to application layer

<span id="page-101-2"></span>**[CP\_SWS\_CnV2xMsg\_07006] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

<span id="page-101-3"></span>**[CP\_SWS\_CnV2xMsg\_07007] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

102 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Figure 9.1: Time Initialization**

103 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-102-0"></span>**9 Sequence diagrams**

<span id="page-102-1"></span>**9.1 time Initialization**

**Figure 9.2: Position and Time Update**

104 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-103-0"></span>**9.2 Position and Time Update**

<span id="page-104-0"></span>**9.3 BSM Generation and Transmission**

**Figure 9.3: BSM Generation and Transmission**

105 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Figure 9.4: BSM Reception**

**Figure 9.5: RSI Reception**

106 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-105-0"></span>**9.4 BSM Reception**

<span id="page-105-1"></span>**9.5 RSI Reception**

**Figure 9.6: RSM Reception**

107 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-106-0"></span>**9.6 RSM Reception**

**Figure 9.7: SPAT Reception**

**Figure 9.8: MAP Reception**

108 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-107-0"></span>**9.7 SPAT Reception**

<span id="page-107-1"></span>**9.8 MAP Reception**

**Figure 9.9: Update Pseudonym**

109 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-108-0"></span>**9.9 Update Pseudonym**

<span id="page-109-0"></span>**9.10 Messages Reception via V2xDM**

V2X messages reception via V2xDM please refer to [\[8\]](#page-10-10) chapter 9.3.

110 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-110-0"></span>**10 Configuration specification**

**SWS Item [ECUC\_CnV2xMsg\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**SWS Item [ECUC\_CnV2xMsg\_00002]**

<span id="page-110-6"></span>Msg module.

**Tags:** atp.Status=draft

**Container Name** CnV2xMsgGeneral **Parent Container** [CnV2xMsg](#page-110-7)

**Description** Configuration of the CnV2xMsg module.

**Container Name Multiplicity Scope / Dependency**

**Module Name** CnV2xMsg

**Post-Build Variant Support** false

<span id="page-110-4"></span>**10.1.3 CnV2xMsgGeneral**

**Configuration Parameters**

<span id="page-110-2"></span>**10.1.1 Variants**

<span id="page-110-3"></span>**10.1.2 CnV2xMsg**

**Included Containers**

COMPILEc*[\(SRS\\_BSW\\_00345\)](#page-17-9)*

<span id="page-110-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-18-0) and Chapter [8.](#page-27-0)

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-110-5"></span>**[SWS\_CnV2xMsg\_08001]** dThe CnV2xMsg module only supports VARIANT-PRE-

[CnV2xMsgConfig](#page-117-1) 1 This container contains the configuration parameters of the BSW

[CnV2xMsgGeneral](#page-110-6) 1 This container contains the general configuration parameters of

**Description** This container contains the general configuration parameters of the AUTOSAR CnV2x

111 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-110-7"></span>module CnV2xMsg. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the AUTOSAR CnV2xMsg module.

**SWS Item [ECUC\_CnV2xMsg\_00003] Parameter Name** CnV2xMsgBsmBsMainFunction

**Description** This parameter defines the schedule period of CnV2xMsg\_BsmBs\_Main

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** This parameter defines the schedule period of CnV2xMsg\_RsiS\_MainFunction.Unit:[s]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

112 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Pre-compile time** X All Variants

Function.Unit:[s] **Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00004] Parameter Name** CnV2xMsgDevErrorDetect **Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CnV2xMsg\_00007] Parameter Name** Cnv2xMsgCRsiSMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_CnV2xMsg\_00010] Parameter Name** CnV2xMsgMapSMainFunction

**Description** This parameter defines the schedule period of CnV2xMsg\_MapS\_MainFunction.Unit:[s]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of CnV2xMsg\_Mgt\_MainFunction.Unit:[s]

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of CnV2xMsg\_RsmS\_Main

**Link time** –

**Post-build time** –

113 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Function.Unit:[s] **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00008] Parameter Name** CnV2xMsgRsmSMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef

**SWS Item [ECUC\_CnV2xMsg\_00006] Parameter Name** CnV2xMsgMgtMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef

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

65

68

63

62

67

66

20

25

**SWS Item [ECUC\_CnV2xMsg\_00009] Parameter Name** CnV2xMsgSpatSMainFunction

**Description** This parameter defines the schedule period of CnV2xMsg\_SpatS\_Main

**Link time** –

**Post-build time** –

**Description** This configuration value defines the Vehicle Class information, Road Side Unit not

CNV2XMSG\_VC\_BUS 50

CNV2XMSG\_VC\_EM\_NURSING 64

CNV2XMSG\_VC\_EM\_POLICE\_

CNV2XMSG\_VC\_EM\_POLICE\_

CNV2XMSG\_VC\_GOODS\_

CNV2XMSG\_VC\_GOODS\_

5

114 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

supported by AUTOSAR. **Tags:** atp.Status=draft

CNV2XMSG\_VC\_EM\_ AMBULANCE

CNV2XMSG\_VC\_EM\_ ENGINEERING

CNV2XMSG\_VC\_EM\_ FIRETRUCK\_HEAVY

CNV2XMSG\_VC\_EM\_ FIRETRUCK\_LIGHT

HEAVY

LIGHT

LIGHT

SEMITRAILER

**Pre-compile time** X All Variants

Function.Unit:[s] **Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_CnV2xMsg\_00011] Parameter Name** CnV2xMsgVehicleClass **Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucEnumerationParamDef

**Tags:** atp.Status=draft

<span id="page-114-0"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

4

**Pre-compile time** X All Variants

CNV2XMSG\_VC\_PASSENGER 10

CNV2XMSG\_VC\_SPECIAL 1

CNV2XMSG\_VC\_UNKNOWN 0

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Enable/disables the API for reading the version information of the CnV2xMsg Module. true: enabled (ON) - false: disabled (OFF)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

115 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Link time** –

**Post-build time** –

**Default value** [CNV2XMSG\\_VC\\_UNKNOWN](#page-114-0)

**SWS Item [ECUC\_CnV2xMsg\_00005] Parameter Name** CnV2xMsgVersionInfoApi **Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CnV2xMsg\_00017] Parameter Name** CnV2xMsgvMaxCurveRadius

**Description** The maximum Curve Radius

**SWS Item [ECUC\_CnV2xMsg\_00013] Parameter Name** CnV2xMsgvMaxPHistDistance

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** 2500 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

4 **Description** The Maximum distance between the first and last path history point along the vehicle

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

116 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Link time** –

**Post-build time** –

**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

path), Unit:[m]

**Multiplicity** 1

**Default value** 300 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 15 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 100 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00016] Parameter Name** CnV2xMsgvMinCurveRadius

**Description** The minimum Curve Radius

**SWS Item [ECUC\_CnV2xMsg\_00012] Parameter Name** CnV2xMsgvMinPHistDistance

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00015] Parameter Name** CnV2xMsgvMaxPHistPoints

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Tags:** atp.Status=draft

**Description** Maximum number of path history points in a BSM packet **Tags:** atp.Status=draft

4 **Description** The Minimum distance between the first and last path history point along the vehicle

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The perpendicular distance between any point on the vehicle path and the straight line connecting two adjacent path history points, unit:[m]

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

117 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Link time** –

**Post-build time** –

path), Unit:[m]

**Multiplicity** 1

**Default value** 200 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 200 **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 100 **Default value** 2 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00018] Parameter Name** CnV2xMsgvPPredRadiusError

**Description** The error from the actual radius, Unit:[%]

**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00014] Parameter Name** CnV2xMsgvPathPerpendicularDist

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**SWS Item [ECUC\_CnV2xMsg\_00019] Parameter Name** CnV2xMsgvPPredTransitionTime

**Description** The transition time from a constant radius of curvature (R1) to a new constant radius of

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This container contains the configuration parameters of the BSW module CnV2xMsg.

118 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-117-1"></span>**Tags:** atp.Status=draft

**Link time** –

**Post-build time** –

curvature (R2), unit: [s] **Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Multiplicity** 1

**Default value** 4 **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00022]**

**Container Name** CnV2xMsgConfig **Parent Container** [CnV2xMsg](#page-110-7)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

<span id="page-117-0"></span>**10.1.4 CnV2xMsgConfig**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CnV2xMsg\_00020] Parameter Name** CnV2xMsgvStationarySpeedThresh

**Description** The threshold of vehicle speed, unit:[m/s]

**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-110-6)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Value Configuration Class**

**SWS Item [ECUC\_CnV2xMsg\_00021] Parameter Name** CnV2xMsgV2xDmServiceConfig

**Description** Enable/disables the messages reception service via V2xDm. - true: enabled (ON) -

**Link time** –

**Post-build time** –

[CnV2xMsgDmMsgConfig](#page-118-1) 1..\* This container contains the configuration of all messages that

**Description** This container contains the configuration of all messages that are passed on to the V2x

**Link time** –

**Post-build time** –

**Description** When message is processed by the V2X Data Manager (CnV2xMsgV2xDmService

5

119 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

Config is enabled), this configuration is used to indicate the type of message.

**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

are passed on to the V2x Data Manager.

**Tags:** atp.Status=draft

false: disabled (OFF)

**Container Name Multiplicity Scope / Dependency**

<span id="page-118-1"></span>Data Manager. **Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgConfig](#page-117-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-118-0"></span>**10.1.5 CnV2xMsgDmMsgConfig**

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_CnV2xMsg\_00023] Container Name** CnV2xMsgDmMsgConfig **Parent Container** [CnV2xMsgConfig](#page-117-1)

**SWS Item [ECUC\_CnV2xMsg\_00025]**

**Type** EcucEnumerationParamDef

**Range** CNV2XMSG\_AID\_DYNAMIC\_RSI 3622

**Parameter Name** CnV2xMsgDmAid **Parent Container** [CnV2xMsgDmMsgConfig](#page-118-1)

4

3617

113

112

111

3621

3617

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

CNV2XMSG\_AID\_ EMERGENCY\_

CNV2XMSG\_AID\_

CNV2XMSG\_AID\_ NONEMERGENCY\_ EVENTTRIGGERED\_BSM

CNV2XMSG\_AID\_

CNV2XMSG\_AID\_ SEMIDYNAMIC\_RSI

CNV2XMSG\_AID\_V2X\_ TERMINAL\_AFTERMARKET

BSM

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

EVENTTRIGGERED\_BSM

EMERGENCY\_REGULAR\_BSM

NONEMERGENCY\_REGULAR\_

CNV2XMSG\_AID\_MAP 3618

CNV2XMSG\_AID\_RSM 3623

CNV2XMSG\_AID\_SPAT 3619

CNV2XMSG\_AID\_STATIC\_RSI 3620

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

120 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-120-0"></span>**A Not applicable requirements**

121 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-121-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R23-11**

<span id="page-121-2"></span>**B.1.1 Added Specification Items in R23-11**

Type

<span id="page-121-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-121-4"></span>**B.1.3 Deleted Specification Items in R23-11**

**Number Heading**

[\[CP\\_SWS\\_-](#page-34-3) [CnV2xMsg\\_01063\]](#page-34-3)

[\[CP\\_SWS\\_-](#page-35-3) [CnV2xMsg\\_01064\]](#page-35-3)

[\[CP\\_SWS\\_-](#page-71-1) [CnV2xMsg\\_02031\]](#page-71-1)

[\[CP\\_SWS\\_-](#page-70-0) [CnV2xMsg\\_02106\]](#page-70-0)

[\[CP\\_SWS\\_-](#page-69-1) [CnV2xMsg\\_10057\]](#page-69-1)

[\[CP\\_SWS\\_-](#page-98-3) [CnV2xMsg\\_91000\]](#page-98-3)

[\[CP\\_SWS\\_-](#page-98-4) [CnV2xMsg\\_91001\]](#page-98-4)

[\[CP\\_SWS\\_-](#page-99-6) [CnV2xMsg\\_91002\]](#page-99-6)

[\[CP\\_SWS\\_-](#page-98-5) [CnV2xMsg\\_91003\]](#page-98-5)

[\[CP\\_SWS\\_-](#page-97-3) [CnV2xMsg\\_91005\]](#page-97-3)

none

none

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-121-1"></span>**B.1 Traceable item history of this document according to**

Definition of API function CnV2xMsg\_GetTime32

Definition of datatype CnV2xMsg\_FuelTypeType

Definition of datatype CnV2x\_SecReportType

Definition of API function CnV2xMsg\_SetPositionAndTime

Definition of datatype CnV2xMsg\_AccelerationSet4WayPresenceType

Definition of ImplementationDataType CnV2xMsg\_RsiRootType

Definition of ImplementationDataType CnV2xMsg\_RsmRootType

Definition of ImplementationDataType CnV2xMsg\_SpatRootType

Definition of ImplementationDataType CnV2xMsg\_MapRootType

**Table B.1: Added Specification Items in R23-11**

122 of 122 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Definition of ImplementationDataType CnV2xMsg\_PositonConfidenceSet