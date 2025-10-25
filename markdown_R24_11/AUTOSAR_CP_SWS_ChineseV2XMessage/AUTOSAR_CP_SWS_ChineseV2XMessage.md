• Align information of scheduled functions

• Editorial Cleanup

• Initial release

Vehicle-2-X Message

**Document Title** Specification of Chinese

**Document Change History**

1 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

**Document Identification No** 990

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

[7.1 Startup Behavior](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Shutdown Behavior](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 General Format Specification](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4 BSM Functional Specification](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.1 BSM Initialization](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . 21

[7.4.2 BSM Generation, Sending and Receiving, Frequency Man-](#page-21-0)

3 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[7.4.3 BSM Time Requirement](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [7.4.4 BSM Format Specification](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.4.5 Path History](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[agement](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 AUTOSAR Default Error Tracer \(DET\)](#page-12-1) . . . . . . . . . . . . . . . . . . 13 [5.2 AUTOSAR Ecu State Manager \(EcuM\)](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.3 V2X Vehicle Data Provider](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 V2X Proxy](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 AUTOSAR CnV2xNet](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.6 AUTOSAR CnV2xSec](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.7 AUTOSAR V2xDm](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[1.1 Architecture Overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Functional Overview](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2.1 Basic Safety Message \(BSM\)](#page-7-0) . . . . . . . . . . . . . . . . . . 8 [1.2.2 Road Side Information \(RSI\)](#page-7-1) . . . . . . . . . . . . . . . . . . 8 [1.2.3 Road Side Message \(RSM\)](#page-7-2) . . . . . . . . . . . . . . . . . . . 8 [1.2.4 Signal Phase and Time \(SPAT\)](#page-7-3) . . . . . . . . . . . . . . . . . 8 [1.2.5 MAP](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2.6 Position and Time Management\(POTI\)](#page-8-1) . . . . . . . . . . . . 9 [1.2.7 Identity Management](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . 9 [1.2.8 Frequency Management](#page-8-3) . . . . . . . . . . . . . . . . . . . . 9 [1.2.9 Messages Reception Service Via V2xDm](#page-8-4) . . . . . . . . . . . 9

**Contents**

[7.5 RSI Functional Specification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.1 RSI Reception Management](#page-25-1) . . . . . . . . . . . . . . . . . . 26 [7.5.2 RSI Format Specification](#page-25-2) . . . . . . . . . . . . . . . . . . . . 26 [7.6 RSM Functional Specification](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.6.1 RSM Reception Management](#page-25-4) . . . . . . . . . . . . . . . . . 26 [7.6.2 RSM Format Specification](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [7.7 SPAT Functional Specification](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.7.1 SPAT Reception Management](#page-26-2) . . . . . . . . . . . . . . . . . 27 [7.7.2 SPAT Format Specification](#page-26-3) . . . . . . . . . . . . . . . . . . . 27 [7.8 MAP Functional Specification](#page-26-4) . . . . . . . . . . . . . . . . . . . . . . . 27 [7.8.1 MAP Reception Management](#page-26-5) . . . . . . . . . . . . . . . . . . 27 [7.8.2 MAP Format Specification](#page-26-6) . . . . . . . . . . . . . . . . . . . 27 [7.9 Position and Time](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.10 ID Management](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.11 Messages Reception Service Via V2xDm](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.12 Error Classification](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.12.1 Development Errors](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.12.2 Runtime Errors](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.12.3 Production Errors](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.12.4 Extended Production Errors](#page-31-1) . . . . . . . . . . . . . . . . . . . 32

[8 API specification](#page-32-0) 33

4 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[8.1 Imported types](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2 Type definitions](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.2.1 CnV2xMsg\\_RxParamsType](#page-32-3) . . . . . . . . . . . . . . . . . . . 33 [8.2.2 CnV2xMsg\\_RxParamsPresenceType](#page-33-0) . . . . . . . . . . . . . 34 [8.3 Function definitions](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.1 CnV2xMsg\\_Init](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.2 CnV2xMsg\\_GetVersionInfo](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.3.3 CnV2xMsg\\_GetRefTimePtr](#page-36-0) . . . . . . . . . . . . . . . . . . . 37 [8.3.4 CnV2xMsg\\_CheckDistance](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [8.3.5 CnV2xMsg\\_GetVehickeEventFlagsStatus](#page-38-0) . . . . . . . . . . . 39 [8.3.6 CnV2xMsg\\_PreparePseudonymChange](#page-39-0) . . . . . . . . . . . 40 [8.3.7 CnV2xMsg\\_CommitPseudonymChange](#page-40-0) . . . . . . . . . . . . 41 [8.3.8 CnV2xMsg\\_AbortPseudonymChange](#page-41-0) . . . . . . . . . . . . . 42 [8.3.9 CnV2xMsg\\_GetTime32](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43 [8.3.10 CnV2xMsg\\_SetPositionAndTime](#page-42-1) . . . . . . . . . . . . . . . . 43 [8.4 Callback notifications](#page-42-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.4.1 CnV2xMsg\\_TxConfirmation](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [8.4.2 CnV2xMsg\\_RxIndication](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [8.4.3 CnV2xMsg\\_EncapConfirmation](#page-45-0) . . . . . . . . . . . . . . . . 46 [8.4.4 CnV2xMsg\\_DecapConfirmation](#page-46-0) . . . . . . . . . . . . . . . . 47 [8.5 Scheduled functions](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.5.1 CnV2xMsg\\_BsmBs\\_MainFunction](#page-47-1) . . . . . . . . . . . . . . . 48 [8.5.2 CnV2xMsg\\_Mgt\\_MainFunction](#page-48-0) . . . . . . . . . . . . . . . . . 49 [8.5.3 CnV2xMsg\\_RsiS\\_MainFunction](#page-48-1) . . . . . . . . . . . . . . . . 49

[8.5.4 CnV2xMsg\\_RsmS\\_MainFunction](#page-49-0) . . . . . . . . . . . . . . . 50 [8.5.5 CnV2xMsg\\_SpatS\\_MainFunction](#page-50-0) . . . . . . . . . . . . . . . 51 [8.5.6 CnV2xMsg\\_MapS\\_MainFunction](#page-50-1) . . . . . . . . . . . . . . . . 51 [8.5.7 CnV2xMsg\\_RxS\\_MainFunction](#page-51-0) . . . . . . . . . . . . . . . . 52 [8.6 Expected interfaces](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.1 Mandatory interfaces](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.2 Optional interfaces](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.7 Service Interfaces](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.7.1 Sender-Receiver-Interfaces](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [8.7.1.1 CnV2xMsgVdp](#page-53-2) . . . . . . . . . . . . . . . . . . . . . 54 [8.7.1.2 CnV2xApplRxIndicationBsm](#page-53-3) . . . . . . . . . . . . . . 54 [8.7.1.3 CnV2xApplRxIndicationzRsi](#page-54-0) . . . . . . . . . . . . . . 55 [8.7.1.4 CnV2xApplRxIndicationRsm](#page-55-0) . . . . . . . . . . . . . . 56 [8.7.1.5 CnV2xApplRxIndicationSpat](#page-55-1) . . . . . . . . . . . . . . 56 [8.7.1.6 CnV2xApplRxIndicationMap](#page-56-0) . . . . . . . . . . . . . . 57 [8.7.2 Client-Server-Interfaces](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58 [8.7.2.1 CnV2xMsgPoti](#page-57-1) . . . . . . . . . . . . . . . . . . . . . 58 [8.7.3 Implementation Data Types](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [8.7.3.1 BSM Data Element Types](#page-58-1) . . . . . . . . . . . . . . . 59 [8.7.3.2 BSM Data Frame Types](#page-88-0) . . . . . . . . . . . . . . . . 89 [8.7.4 Ports](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [8.7.4.1 CnV2xMsg\\_CnV2xMsg\\_Vdp](#page-122-1) . . . . . . . . . . . . . 123 [8.7.4.2 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationBSM](#page-123-0) 124 [8.7.4.3 CnV2xMsg\\_CnV2xMsg\\_Poti](#page-123-1) . . . . . . . . . . . . . . 124 [8.7.4.4 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationRSI](#page-124-0) 125 [8.7.4.5 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationRSM](#page-124-1) 125 [8.7.4.6 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationSPAT](#page-125-0) 126 [8.7.4.7 CnV2xMsg\\_CnV2xMsg\\_Cnv2xApplRxIndicationMAP](#page-125-1) 126

[9 Sequence diagrams](#page-126-0) 127

[10 Configuration specification](#page-134-0) 135

5 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[10.1 Containers and configuration parameters](#page-134-1) . . . . . . . . . . . . . . . . . 135 [10.1.1 Variants](#page-134-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.2 CnV2xMsg](#page-134-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.1.3 CnV2xMsgGeneral](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . . 136 [10.1.4 CnV2xMsgConfig](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . 146

[9.1 time Initialization](#page-126-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [9.2 Position and Time Update](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . . . . 128 [9.3 BSM Generation and Transmission](#page-128-0) . . . . . . . . . . . . . . . . . . . . 129 [9.4 BSM Reception](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [9.5 RSI Reception](#page-129-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [9.6 RSM Reception](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [9.7 SPAT Reception](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [9.8 MAP Reception](#page-131-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 132 [9.9 Update Pseudonym](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [9.10 Messages Reception via V2xDM](#page-133-0) . . . . . . . . . . . . . . . . . . . . . 134

[10.1.5 CnV2xMsgDmMsgConfig](#page-146-0) . . . . . . . . . . . . . . . . . . . . 147

[lease R23-11](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [B.1.1 Added Specification Items in R24-11](#page-149-2) . . . . . . . . . . . . . . 150 [B.1.2 Changed Specification Items in R24-11](#page-149-3) . . . . . . . . . . . . 150 [B.1.3 Deleted Specification Items in R24-11](#page-149-4) . . . . . . . . . . . . . 150 [B.1.4 Added Specification Items in R23-11](#page-149-5) . . . . . . . . . . . . . . 150 [B.1.5 Changed Specification Items in R23-11](#page-150-0) . . . . . . . . . . . . 151 [B.1.6 Deleted Specification Items in R23-11](#page-150-1) . . . . . . . . . . . . . 151

[A Not applicable requirements](#page-148-0) 149

[B Change history of AUTOSAR traceable items](#page-149-0) 150

6 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-149-1)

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

7 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

supports related management functions for BSM exchange.

sending are also implemented in current CnV2xMsg module.

The BSM basic service is a message layer entity that operates the BSM protocol. It provides two services: sending and receiving of BSMs. The BSM basic service generates and sends BSMs to other Vehicles/RSUs or it receives BSMs from Vehicles and provides them to the applications. It may interface with the AUTOSAR application layer in order to collect relevant information for BSM generation. The BSM basic service uses the services provided by the protocol entities of the lower layers of the Chinese V2X stack to disseminate the BSM. Upon receiving a BSM, the BSM basic service makes the content of the BSM available to the V2X applications. Received BSMs can be given to the upper application layer via their standardized AUTOSAR service inter-

For sending and receiving BSMs, the BSM basic service part of the CnV2xMsg shall

The RSI service is a message layer entity that provides receiving of RSI messages. The RSI service receives RSIs from RSU and provides them to applications. Received RSIs can be given to the upper application layer via standardized AUTOSAR service

The RSM service is a Message layer entity that provides receiving of RSM messages. The RSM service receives RSMs from RSU and provides them to V2X applications. Received RSMs can be given to the upper application layer via standardized AUTOSAR

The SPAT service is a Message layer entity that provides receiving of SPAT messages. The SPAT service receives SPATs from RSU and provides them to V2X appli-

8 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

9 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

10 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

<span id="page-10-8"></span>[6] Requirements on Chinese Vehicle-2-X Communication AUTOSAR\_CP\_RS\_ChineseV2XCommunication

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-5"></span>[3] Specification of Default Error Tracer

<span id="page-10-6"></span>[4] Specification of ECU State Manager

<span id="page-10-3"></span>[1] GB/T: Technical requirements and test methods of vehicular communication system based on LTE-V2X direct communication (Draft Edition: 2022-04-01)

<span id="page-10-9"></span>[7] YD/T 3709-2020:Technical requirements of Message layer of LTE-based vehicular

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

This specification is applicable to all car domains.

The Chinese V2X modules follow the technical requirements regarding the Day-1 scenarios defined by CCSA and NTCAS. Data types of RSI, RSM, SPAT and MAP messages, which are used in service interfaces, are also planed to develop in future re-

The current version does not yet support Messages Reception Service Via V2xDm because V2xDm is not currently available. This function will be supported in subsequent

12 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-11-1"></span>**4.1 Limitations**

lease.

releases.

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 AUTOSAR Default Error Tracer (DET)**

<span id="page-12-2"></span>**5.2 AUTOSAR Ecu State Manager (EcuM)**

mits it to one or more ECU's via in-vehicle networks.

function of DET Module [\[3\]](#page-10-5).

[8.3.1](#page-34-1) in this document.

<span id="page-12-4"></span>**5.4 V2X Proxy**

<span id="page-12-3"></span>**5.3 V2X Vehicle Data Provider**

[\[CP\\_SWS\\_CnV2xMsg\\_01101\]](#page-53-4)).

[\[CP\\_SWS\\_CnV2xMsg\\_01105\]](#page-54-1)).

[\[CP\\_SWS\\_CnV2xMsg\\_01107\]](#page-55-2)).

[\[CP\\_SWS\\_CnV2xMsg\\_01109\]](#page-55-3)).

[\[CP\\_SWS\\_CnV2xMsg\\_01111\]](#page-56-1)).

In development mode, CnV2xMsg module reports errors through the Det\_ReportError

The EcuM [\[4\]](#page-10-6) initializes the CnV2xMsg module by calling CnV2xMsg\_Init specified in

The CnV2xMsg module retrieves vehicle relevant data from the VDP application by using the Sender-Receiver-Interface CnV2xMsgVdp (see

The V2x Proxy is an Application that listens to every BSM via the Sender-Receiver-Interface CnV2xApplRxIndicationBsm (See [\[CP\\_SWS\\_CnV2xMsg\\_01103\]](#page-53-5)) and trans-

The CnV2xMsg module delivers received RSI data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationRsi (see

The CnV2xMsg module delivers received RSM data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationRsm (see

The CnV2xMsg module delivers received SPAT data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationSpat (see

The CnV2xMsg module delivers received MAP data to the V2x Proxy by using the Sender-Receiver-Interface CnV2xApplRxIndicationMap (see

13 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

The CnV2xMsg module assumes a transmit request primitive (CnV2xNet\_Transmit [\[5\]](#page-10-7), see CnV2xSec\_ReqEncap, CnV2xSec\_ReqDecap, and CnV2xSec\_VehicleEventFlagsIndication, [\[CP\\_SWS\\_CnV2xMsg\\_01049\]](#page-52-1)) to be

Security mechanisms are configured by the CnV2xSec and are used by CnV2xMsg.The CnV2xMsg module assumes a request primitive (see

If the received V2X messages are sent to application layer or PDUR via V2xDm module, the CnV2xMsg module shall delivers the received messages to the V2xDm module. The CnV2xMsg module assumes a request primitive to be provided by the Vehicle-2-X

14 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[\[CP\\_SWS\\_CnV2xMsg\\_01049\]](#page-52-1)) to be provided by the CnV2xSec module.

<span id="page-13-0"></span>**5.5 AUTOSAR CnV2xNet**

<span id="page-13-1"></span>**5.6 AUTOSAR CnV2xSec**

<span id="page-13-2"></span>**5.7 AUTOSAR V2xDm**

Data Manager (V2xDm) module.

provided by the CnV2xNet.

[\[CP\\_SWS\\_CnV2xMsg\\_00105\]](#page-19-2) [\[CP\\_SWS\\_CnV2xMsg\\_00106\]](#page-19-3) [\[CP\\_SWS\\_CnV2xMsg\\_00107\]](#page-19-4) [\[CP\\_SWS\\_CnV2xMsg\\_00108\]](#page-20-3) [\[CP\\_SWS\\_CnV2xMsg\\_00109\]](#page-20-4) [\[CP\\_SWS\\_CnV2xMsg\\_00110\]](#page-19-5) [\[CP\\_SWS\\_CnV2xMsg\\_00111\]](#page-19-6) [\[CP\\_SWS\\_CnV2xMsg\\_00201\]](#page-20-5) [\[CP\\_SWS\\_CnV2xMsg\\_00403\]](#page-27-1) [\[CP\\_SWS\\_CnV2xMsg\\_00405\]](#page-27-2) [\[CP\\_SWS\\_CnV2xMsg\\_00406\]](#page-27-3) [\[SWS\\_CnV2xMsg\\_00202\]](#page-20-6)

[\[CP\\_SWS\\_CnV2xMsg\\_00404\]](#page-27-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00401\]](#page-27-5) [\[CP\\_SWS\\_CnV2xMsg\\_00402\]](#page-27-6)

[\[CP\\_SWS\\_CnV2xMsg\\_00100\]](#page-18-1) [\[CP\\_SWS\\_CnV2xMsg\\_00204\]](#page-21-1) [\[CP\\_SWS\\_CnV2xMsg\\_01002\]](#page-32-4) [\[CP\\_SWS\\_CnV2xMsg\\_01003\]](#page-34-2) [\[CP\\_SWS\\_CnV2xMsg\\_01004\]](#page-35-1) [\[CP\\_SWS\\_CnV2xMsg\\_01009\]](#page-36-1) [\[CP\\_SWS\\_CnV2xMsg\\_01012\]](#page-37-1) [\[CP\\_SWS\\_CnV2xMsg\\_01014\]](#page-39-1) [\[CP\\_SWS\\_CnV2xMsg\\_01018\]](#page-40-1) [\[CP\\_SWS\\_CnV2xMsg\\_01024\]](#page-43-1) [\[CP\\_SWS\\_CnV2xMsg\\_01026\]](#page-44-1) [\[CP\\_SWS\\_CnV2xMsg\\_01030\]](#page-45-1) [\[CP\\_SWS\\_CnV2xMsg\\_01033\]](#page-46-1) [\[CP\\_SWS\\_CnV2xMsg\\_01036\]](#page-47-2) [\[CP\\_SWS\\_CnV2xMsg\\_01038\]](#page-48-2) [\[CP\\_SWS\\_CnV2xMsg\\_01041\]](#page-48-3) [\[CP\\_SWS\\_CnV2xMsg\\_01043\]](#page-49-1) [\[CP\\_SWS\\_CnV2xMsg\\_01045\]](#page-50-2) [\[CP\\_SWS\\_CnV2xMsg\\_01047\]](#page-50-3) [\[CP\\_SWS\\_CnV2xMsg\\_01049\]](#page-52-1) [\[CP\\_SWS\\_CnV2xMsg\\_01050\]](#page-52-2) [\[CP\\_SWS\\_CnV2xMsg\\_01056\]](#page-33-1) [\[CP\\_SWS\\_CnV2xMsg\\_01061\]](#page-38-1) [\[CP\\_SWS\\_CnV2xMsg\\_01102\]](#page-53-6) [\[CP\\_SWS\\_CnV2xMsg\\_01104\]](#page-54-2) [\[CP\\_SWS\\_CnV2xMsg\\_01106\]](#page-54-3) [\[CP\\_SWS\\_CnV2xMsg\\_01108\]](#page-55-4) [\[CP\\_SWS\\_CnV2xMsg\\_01110\]](#page-56-2) [\[CP\\_SWS\\_CnV2xMsg\\_01112\]](#page-56-3) [\[CP\\_SWS\\_CnV2xMsg\\_01201\]](#page-57-2) [\[CP\\_SWS\\_CnV2xMsg\\_02001\]](#page-58-2) [\[CP\\_SWS\\_CnV2xMsg\\_02002\]](#page-58-3) [\[CP\\_SWS\\_CnV2xMsg\\_02003\]](#page-59-0) [\[CP\\_SWS\\_CnV2xMsg\\_02004\]](#page-60-0) [\[CP\\_SWS\\_CnV2xMsg\\_02005\]](#page-60-1) [\[CP\\_SWS\\_CnV2xMsg\\_02006\]](#page-61-0) [\[CP\\_SWS\\_CnV2xMsg\\_02007\]](#page-62-0) [\[CP\\_SWS\\_CnV2xMsg\\_02008\]](#page-62-1)

5

The following tables reference the requirements specified in [\[6\]](#page-10-8) and links to the fulfill-

5

15 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

16 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[\[CP\\_SWS\\_CnV2xMsg\\_02009\]](#page-63-0) [\[CP\\_SWS\\_CnV2xMsg\\_02010\]](#page-65-0) [\[CP\\_SWS\\_CnV2xMsg\\_02011\]](#page-66-0) [\[CP\\_SWS\\_CnV2xMsg\\_02012\]](#page-67-0) [\[CP\\_SWS\\_CnV2xMsg\\_02013\]](#page-67-1) [\[CP\\_SWS\\_CnV2xMsg\\_02014\]](#page-68-0) [\[CP\\_SWS\\_CnV2xMsg\\_02015\]](#page-68-1) [\[CP\\_SWS\\_CnV2xMsg\\_02016\]](#page-69-0) [\[CP\\_SWS\\_CnV2xMsg\\_02017\]](#page-69-1) [\[CP\\_SWS\\_CnV2xMsg\\_02018\]](#page-70-0) [\[CP\\_SWS\\_CnV2xMsg\\_02019\]](#page-70-1) [\[CP\\_SWS\\_CnV2xMsg\\_02020\]](#page-71-0) [\[CP\\_SWS\\_CnV2xMsg\\_02021\]](#page-71-1) [\[CP\\_SWS\\_CnV2xMsg\\_02022\]](#page-72-0) [\[CP\\_SWS\\_CnV2xMsg\\_02023\]](#page-72-1) [\[CP\\_SWS\\_CnV2xMsg\\_02024\]](#page-73-0) [\[CP\\_SWS\\_CnV2xMsg\\_02025\]](#page-73-1) [\[CP\\_SWS\\_CnV2xMsg\\_02026\]](#page-74-0) [\[CP\\_SWS\\_CnV2xMsg\\_02027\]](#page-75-0) [\[CP\\_SWS\\_CnV2xMsg\\_02028\]](#page-76-0) [\[CP\\_SWS\\_CnV2xMsg\\_02029\]](#page-77-0) [\[CP\\_SWS\\_CnV2xMsg\\_02030\]](#page-77-1) [\[CP\\_SWS\\_CnV2xMsg\\_02031\]](#page-87-0) [\[CP\\_SWS\\_CnV2xMsg\\_02032\]](#page-79-0) [\[CP\\_SWS\\_CnV2xMsg\\_02033\]](#page-79-1) [\[CP\\_SWS\\_CnV2xMsg\\_02034\]](#page-81-0) [\[CP\\_SWS\\_CnV2xMsg\\_02035\]](#page-82-0) [\[CP\\_SWS\\_CnV2xMsg\\_02036\]](#page-83-0) [\[CP\\_SWS\\_CnV2xMsg\\_02037\]](#page-84-0) [\[CP\\_SWS\\_CnV2xMsg\\_02038\]](#page-85-0) [\[CP\\_SWS\\_CnV2xMsg\\_02101\]](#page-88-1) [\[CP\\_SWS\\_CnV2xMsg\\_02102\]](#page-89-0) [\[CP\\_SWS\\_CnV2xMsg\\_02103\]](#page-90-0) [\[CP\\_SWS\\_CnV2xMsg\\_02104\]](#page-91-0) [\[CP\\_SWS\\_CnV2xMsg\\_02105\]](#page-93-0) [\[CP\\_SWS\\_CnV2xMsg\\_02106\]](#page-87-1) [\[CP\\_SWS\\_CnV2xMsg\\_02107\]](#page-94-0) [\[CP\\_SWS\\_CnV2xMsg\\_02108\]](#page-95-0) [\[CP\\_SWS\\_CnV2xMsg\\_02109\]](#page-95-1) [\[CP\\_SWS\\_CnV2xMsg\\_02110\]](#page-96-0) [\[CP\\_SWS\\_CnV2xMsg\\_02111\]](#page-97-0) [\[CP\\_SWS\\_CnV2xMsg\\_02112\]](#page-97-1) [\[CP\\_SWS\\_CnV2xMsg\\_02113\]](#page-98-0) [\[CP\\_SWS\\_CnV2xMsg\\_02114\]](#page-100-0) [\[CP\\_SWS\\_CnV2xMsg\\_02115\]](#page-100-1) [\[CP\\_SWS\\_CnV2xMsg\\_02116\]](#page-101-0) [\[CP\\_SWS\\_CnV2xMsg\\_02117\]](#page-101-1) [\[CP\\_SWS\\_CnV2xMsg\\_02118\]](#page-102-0) [\[CP\\_SWS\\_CnV2xMsg\\_02119\]](#page-103-0) [\[CP\\_SWS\\_CnV2xMsg\\_02120\]](#page-103-1) [\[CP\\_SWS\\_CnV2xMsg\\_02121\]](#page-104-0) [\[CP\\_SWS\\_CnV2xMsg\\_02122\]](#page-105-0) [\[CP\\_SWS\\_CnV2xMsg\\_02123\]](#page-106-0) [\[CP\\_SWS\\_CnV2xMsg\\_02124\]](#page-107-0) [\[CP\\_SWS\\_CnV2xMsg\\_02125\]](#page-107-1) [\[CP\\_SWS\\_CnV2xMsg\\_02126\]](#page-108-0) [\[CP\\_SWS\\_CnV2xMsg\\_02127\]](#page-113-0) [\[CP\\_SWS\\_CnV2xMsg\\_02128\]](#page-114-0) [\[CP\\_SWS\\_CnV2xMsg\\_02129\]](#page-109-0) [\[CP\\_SWS\\_CnV2xMsg\\_02130\]](#page-110-0) [\[CP\\_SWS\\_CnV2xMsg\\_02131\]](#page-111-0) [\[CP\\_SWS\\_CnV2xMsg\\_02132\]](#page-111-1)

4

**Requirement Description Satisfied by**

4

[\[CP\\_SWS\\_CnV2xMsg\\_02133\]](#page-112-0) [\[CP\\_SWS\\_CnV2xMsg\\_02134\]](#page-114-1) [\[CP\\_SWS\\_CnV2xMsg\\_02135\]](#page-115-0) [\[CP\\_SWS\\_CnV2xMsg\\_02136\]](#page-116-0) [\[CP\\_SWS\\_CnV2xMsg\\_02137\]](#page-118-0) [\[CP\\_SWS\\_CnV2xMsg\\_02138\]](#page-118-1) [\[CP\\_SWS\\_CnV2xMsg\\_02139\]](#page-119-0) [\[CP\\_SWS\\_CnV2xMsg\\_02140\]](#page-89-1) [\[CP\\_SWS\\_CnV2xMsg\\_02141\]](#page-91-1) [\[CP\\_SWS\\_CnV2xMsg\\_02142\]](#page-92-0) [\[CP\\_SWS\\_CnV2xMsg\\_02143\]](#page-108-1) [\[CP\\_SWS\\_CnV2xMsg\\_02144\]](#page-99-0) [\[CP\\_SWS\\_CnV2xMsg\\_07001\]](#page-122-2) [\[CP\\_SWS\\_CnV2xMsg\\_07002\]](#page-123-2) [\[CP\\_SWS\\_CnV2xMsg\\_07003\]](#page-123-3) [\[CP\\_SWS\\_CnV2xMsg\\_07004\]](#page-124-2) [\[CP\\_SWS\\_CnV2xMsg\\_07005\]](#page-124-3) [\[CP\\_SWS\\_CnV2xMsg\\_07006\]](#page-125-2) [\[CP\\_SWS\\_CnV2xMsg\\_07007\]](#page-125-3) [\[CP\\_SWS\\_CnV2xMsg\\_10057\]](#page-85-1) [\[SWS\\_CnV2xMsg\\_00205\]](#page-21-2)

[\[CP\\_SWS\\_CnV2xMsg\\_00206\]](#page-21-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00209\]](#page-21-4) [\[CP\\_SWS\\_CnV2xMsg\\_00210\]](#page-22-2)

[\[CP\\_SWS\\_CnV2xMsg\\_00213\]](#page-22-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00211\]](#page-22-4) [\[CP\\_SWS\\_CnV2xMsg\\_00214\]](#page-23-1) [\[CP\\_SWS\\_CnV2xMsg\\_00215\]](#page-23-2) [\[CP\\_SWS\\_CnV2xMsg\\_00216\]](#page-23-3) [\[CP\\_SWS\\_CnV2xMsg\\_00217\]](#page-23-4) [\[CP\\_SWS\\_CnV2xMsg\\_00218\]](#page-24-0) [\[CP\\_SWS\\_CnV2xMsg\\_00219\]](#page-24-1) [\[CP\\_SWS\\_CnV2xMsg\\_00220\]](#page-24-2) [\[CP\\_SWS\\_CnV2xMsg\\_00221\]](#page-24-3) [\[CP\\_SWS\\_CnV2xMsg\\_00222\]](#page-24-4) [\[CP\\_SWS\\_CnV2xMsg\\_00223\]](#page-25-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00208\]](#page-21-5) [\[CP\\_SWS\\_CnV2xMsg\\_00212\]](#page-22-5) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-29-1) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-30-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00101\]](#page-18-2) [\[CP\\_SWS\\_CnV2xMsg\\_00203\]](#page-21-6) [\[CP\\_SWS\\_CnV2xMsg\\_00301\]](#page-25-6) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-29-1) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-30-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00102\]](#page-18-3) [\[CP\\_SWS\\_CnV2xMsg\\_00302\]](#page-25-7) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-29-1) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-30-3)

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

17 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

[\[CP\\_SWS\\_CnV2xMsg\\_00103\]](#page-18-4) [\[CP\\_SWS\\_CnV2xMsg\\_00303\]](#page-26-7) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-29-1) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-30-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00104\]](#page-18-5) [\[CP\\_SWS\\_CnV2xMsg\\_00304\]](#page-26-8) [\[CP\\_SWS\\_CnV2xMsg\\_00306\]](#page-29-1) [\[CP\\_SWS\\_CnV2xMsg\\_00307\]](#page-30-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00230\]](#page-20-7)

[\[CP\\_SWS\\_CnV2xMsg\\_00410\]](#page-28-1) [\[CP\\_SWS\\_CnV2xMsg\\_00411\]](#page-28-2) [\[CP\\_SWS\\_CnV2xMsg\\_00413\]](#page-28-3) [\[CP\\_SWS\\_CnV2xMsg\\_00414\]](#page-28-4) [\[CP\\_SWS\\_CnV2xMsg\\_00415\]](#page-28-5) [\[CP\\_SWS\\_CnV2xMsg\\_00416\]](#page-29-2) [\[CP\\_SWS\\_CnV2xMsg\\_00417\]](#page-29-3) [\[CP\\_SWS\\_CnV2xMsg\\_00418\]](#page-29-4)

[\[SWS\\_CnV2xMsg\\_08001\]](#page-134-4)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-29-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-29-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-29-5) [\[CP\\_SWS\\_CnV2xMsg\\_01051\]](#page-51-3)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-29-5)

[\[CP\\_SWS\\_CnV2xMsg\\_00305\]](#page-29-5)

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

**Table 6.1: Requirements Tracing**

18 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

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

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00508](#page-16-0)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00509](#page-16-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00510](#page-17-0)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00511](#page-17-1)

<span id="page-18-1"></span>**[CP\_SWS\_CnV2xMsg\_00100]** *Status:* DRAFT

requirements specified in [\[1\]](#page-10-3) [\[7\]](#page-10-9).c

<span id="page-18-2"></span>**[CP\_SWS\_CnV2xMsg\_00101]** *Status:* DRAFT

requirements specified in [\[7\]](#page-10-9).c

<span id="page-18-3"></span>**[CP\_SWS\_CnV2xMsg\_00102]** *Status:* DRAFT

requirements specified in [\[7\]](#page-10-9).c

<span id="page-18-4"></span>**[CP\_SWS\_CnV2xMsg\_00103]** *Status:* DRAFT

requirements specified in [\[7\]](#page-10-9).c

<span id="page-18-5"></span>**[CP\_SWS\_CnV2xMsg\_00104]** *Status:* DRAFT

requirements specified in [\[7\]](#page-10-9).c

MAP.

The CnV2xMsg module operates the basic services of BSM, RSI, RSM, SPAT and

dThe CnV2xMsg module shall implement the BSM Basic Service following technical

dThe CnV2xMsg module shall implement the RSI Basic Service following technical

dThe CnV2xMsg module shall implement the RSM Basic Service following technical

dThe CnV2xMsg module shall implement the SPAT Basic Service following technical

dThe CnV2xMsg module shall implement the MAP Basic Service following technical

19 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-19-0"></span>**7.1 Startup Behavior**

<span id="page-19-2"></span>**[CP\_SWS\_CnV2xMsg\_00105]** *Status:* DRAFT

<span id="page-19-3"></span>**[CP\_SWS\_CnV2xMsg\_00106]** *Status:* DRAFT

<span id="page-19-6"></span>**[CP\_SWS\_CnV2xMsg\_00111]** *Status:* DRAFT

<span id="page-19-4"></span>**[CP\_SWS\_CnV2xMsg\_00107]** *Status:* DRAFT

<span id="page-19-1"></span>**7.2 Shutdown Behavior**

<span id="page-19-5"></span>**[CP\_SWS\_CnV2xMsg\_00110]** *Status:* DRAFT

RTE.c

module.c

initial value.c

NvM.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

internal states of the CnV2xMsg module.c

dThe function CnV2xMsg\_Init (see Chapter 8.3.1) of the CnV2xMsg shall initialize the

dThe function CnV2xMsg\_Init shall initialize the basic services of BSM, RSI, RSM, SPAT and MAP if the received V2X messages are directly sent to application layer via

dThe function CnV2xMsg\_Init shall initialize message reception service (see chapter 8.5.7) if the received V2X messages are sent to application layer or PDUR via V2xDm

dWhen system start-up, the CnV2xMsg shall read the heading value from NvM as the

dWhen system shutdown, the CnV2xMsg shall store the last known heading value in

20 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-20-0"></span>**7.3 General Format Specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

<span id="page-20-1"></span>**7.4 BSM Functional Specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

value (100ms) according to chapter 6.3.4 [\[1\]](#page-10-3).c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00604](#page-17-2)

CnV2xMsg\_CommitPseudonymChange is first received.c

dThe data elements which constitute the content of the BSM shall be compliant to [\[1\]](#page-10-3)

dThe data elements which constitute the content of the RSI, RSM, SPAT and MAP shall

dBSM basic service initialization shall enable the transmission of BSMs.c

dThe function CnV2xMsg\_Init shall initialize the generation interval of BSM to default

dCnV2xMsg module shall begin to compose and send BSM messages when

21 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-20-3"></span>**[CP\_SWS\_CnV2xMsg\_00108]** *Status:* DRAFT

<span id="page-20-4"></span>**[CP\_SWS\_CnV2xMsg\_00109]** *Status:* DRAFT

be compliant to [\[7\]](#page-10-9).c

<span id="page-20-2"></span>**7.4.1 BSM Initialization**

<span id="page-20-6"></span>**[SWS\_CnV2xMsg\_00202]** *Status:* DRAFT

<span id="page-20-7"></span>**[CP\_SWS\_CnV2xMsg\_00230]** *Status:* DRAFT

<span id="page-20-5"></span>**[CP\_SWS\_CnV2xMsg\_00201]** *Status:* DRAFT

[\[7\]](#page-10-9).c

<span id="page-21-0"></span>**7.4.2 BSM Generation, Sending and Receiving, Frequency Management**

dThe BSM basic service shall periodically generate BSMs controlled by the frequency

dThe generated BSMs shall be transmitted by the CnV2xNet using the API function

dThe BSM basic service shall receive BSMs via the callback function

dThe BSM basic service shall transmit a BSM only if the BSM meets the minimum criteria for BSM transmission specified in chapter 6.3.2 [\[1\]](#page-10-3). If at any time the BSM basic service cannot formulate a BSM that meets the minimum transmission criteria,

dFor the first regular BSM to be transmitted after the vehicle startup, the CnV2xMsg module shall generate this message within [0,100] ms since the minimum transmission

dWhen a critical-event trigger condition (for details see chapter 6.3.3 [\[1\]](#page-10-3)) is first satisfied, the CnV2xMsg module shall cancel the next BSM transmission, and generate a critical BSM immediately and sent it out as soon as possible. CnV2xMsg module shall

22 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

the BSM basic service shall stop transmitting BSMs until the criteria is met.c

<span id="page-21-6"></span>**[CP\_SWS\_CnV2xMsg\_00203]** *Status:* DRAFT

<span id="page-21-1"></span>**[CP\_SWS\_CnV2xMsg\_00204]** *Status:* DRAFT

<span id="page-21-2"></span>**[SWS\_CnV2xMsg\_00205]** *Status:* DRAFT

<span id="page-21-3"></span>**[CP\_SWS\_CnV2xMsg\_00206]** *Status:* DRAFT

<span id="page-21-5"></span>**[CP\_SWS\_CnV2xMsg\_00208]** *Status:* DRAFT

<span id="page-21-4"></span>**[CP\_SWS\_CnV2xMsg\_00209]** *Status:* DRAFT

criteria is met.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00508](#page-16-0)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

CnV2xMsg\_RxIndication (see chapter 8.4.2)c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00502](#page-16-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00507](#page-16-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00503](#page-16-4)

CnV2xNet\_Transmit (see chapter 8.6.1)c

management (For details see chapter 6.3.4 [\[1\]](#page-10-3)).c

include all valid critical event flags (up to the time of BSM composition) into this BSM. During the time that the trigger condition is valid, the CnV2xMsg module shall generate critical BSM with a default period of 100 ms starting at the time of the above critical

dWhen a specific trigger condition is invalid, the corresponding critical key event flag

dThe path history information shall be carried in the first BSM after the time elapsed since the last BSM carries path history information is equal to or greater than 500 ms.c

dThe CnV2xMsg module shall make sure the time deviation between the value indicated by DSecond in BSM and the UTC time generating the BSM less than 150 ms.c

dThe priority value of a regular BSM message (without carrying critical flags) shall be set to 112 . The priority value of a critical BSM message (carrying critical flags) shall

23 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

For details about BSM data format refer to the following documents:

BSM is generated.c

<span id="page-22-2"></span>**[CP\_SWS\_CnV2xMsg\_00210]** *Status:* DRAFT

<span id="page-22-4"></span>**[CP\_SWS\_CnV2xMsg\_00211]** *Status:* DRAFT

<span id="page-22-0"></span>**7.4.3 BSM Time Requirement**

<span id="page-22-5"></span>**[CP\_SWS\_CnV2xMsg\_00212]** *Status:* DRAFT

<span id="page-22-1"></span>**7.4.4 BSM Format Specification**

See [\[1\]](#page-10-3) chapter 6.3.1 and chapter 6.3.2

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00504](#page-16-6)

<span id="page-22-3"></span>**[CP\_SWS\_CnV2xMsg\_00213]** *Status:* DRAFT

See [\[7\]](#page-10-9) chapter 5

be set to 208 .c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00503](#page-16-4)

carried in the BSM message shall be canceled.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00507](#page-16-3)

<span id="page-23-0"></span>**7.4.5 Path History**

<span id="page-23-1"></span>**[CP\_SWS\_CnV2xMsg\_00214]** *Status:* DRAFT

changes its pseudonym certificate.c

<span id="page-23-2"></span>**[CP\_SWS\_CnV2xMsg\_00215]** *Status:* DRAFT

<span id="page-23-3"></span>**[CP\_SWS\_CnV2xMsg\_00216]** *Status:* DRAFT

<span id="page-23-4"></span>**[CP\_SWS\_CnV2xMsg\_00217]** *Status:* DRAFT

other part of the BSM.c

the following conditions:

m).

c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

vMinPHistDistance(200 m);

dThe CnV2xMsg module shall clear path history cache when the security entity

dFor the seting of DF\_PathHistoryPoint included in DF\_PathHistoryPointList for a BSM that includes path history information, The CnV2xMsg module shall select the corresponding data frame format according to the actual size of the data to be sent, and the

dCnV2xMsg\_PathHistoryType shall not include any additional data that already exist in

dThe CnV2xMsg module shall include path history point in DF\_PathHistory for a BSM that includes path history information, and the length of path history (i.e. the distance between the first path history point and last path history point) shall equal to or greater than vMinPHistDistance (200 m) and no more than vMaxPHistDistance (400 m), unless

• After the vehicle selects a new pseudonym certificate, the physical distance between the current vehicle's position and the position that the vehicles starting to use the current pseudonym certificate is less than vMinPHistDistance (200 m);

• The position information is unavailable, and the length of path history is less than

• The number of path history points included in BSM is greater than vMaxPHist-Points, and the length of path history is still less than vMinPHistDistance (200

24 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

larger data frame format shall not be used to send the smaller size data.c

Note: path history related parameter setting is listed in [\[1\]](#page-10-3), Appendix B.

dThe CnV2xMsg module shall maintain a vehicle path comprised of data elements derived from the Positioning Subsystem sampled at a periodic time interval (typically the same as the rate of BSM transmissions) representing the vehicle's recent movement

dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with path history points such that the perpendicular distance between any point on the vehicle path and the straight line connecting its two adjacent path history points is less than vPathPer-

dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with the minimum number of path history points, which are selected from a subset of the available vehicle

dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with path history points in chronological time-ordered path history points, with the The first path history

Note: Time-ordered path history points are not required to be spaced equally in time.

dThe CnV2xMsg module shall populate CnV2xMsg\_PathHistoryType with not more

25 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

point being generating time is the closest in time to the current UTC time.c

than vMaxPHistPoints points(15) from the computed set of points.c

<span id="page-24-0"></span>**[CP\_SWS\_CnV2xMsg\_00218]** *Status:* DRAFT

over a corresponding distance.c

<span id="page-24-1"></span>**[CP\_SWS\_CnV2xMsg\_00219]** *Status:* DRAFT

<span id="page-24-2"></span>**[CP\_SWS\_CnV2xMsg\_00220]** *Status:* DRAFT

<span id="page-24-3"></span>**[CP\_SWS\_CnV2xMsg\_00221]** *Status:* DRAFT

<span id="page-24-4"></span>**[CP\_SWS\_CnV2xMsg\_00222]** *Status:* DRAFT

position data.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

pendicularDist (1 m). (For details, see [\[1\]](#page-10-3) appendix B)c

<span id="page-25-5"></span>**[CP\_SWS\_CnV2xMsg\_00223]** *Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00506](#page-16-5)

CnV2xMsg\_Position3DType in the BSM.c

<span id="page-25-0"></span>**7.5 RSI Functional Specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00508](#page-16-0)

CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c

<span id="page-25-1"></span>**7.5.1 RSI Reception Management**

<span id="page-25-6"></span>**[CP\_SWS\_CnV2xMsg\_00301]** *Status:* DRAFT

<span id="page-25-2"></span>**7.5.2 RSI Format Specification**

<span id="page-25-3"></span>**7.6 RSM Functional Specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00509](#page-16-1)

CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c

<span id="page-25-4"></span>**7.6.1 RSM Reception Management**

<span id="page-25-7"></span>**[CP\_SWS\_CnV2xMsg\_00302]** *Status:* DRAFT

dThe offset value of each path history point shall be based on

dUpon receiving a RSI, the RSI service makes the content of the RSI available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received RSIs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationRsi or via V2xDm. It can be configured by

dUpon receiving a RSM, the RSM service makes the content of the RSM available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received RSMs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationRsm or via V2xDm. It can be configured by

26 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

For details about RSI data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

<span id="page-26-0"></span>**7.6.2 RSM Format Specification**

<span id="page-26-1"></span>**7.7 SPAT Functional Specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00510](#page-17-0)

CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c

<span id="page-26-2"></span>**7.7.1 SPAT Reception Management**

<span id="page-26-7"></span>**[CP\_SWS\_CnV2xMsg\_00303]** *Status:* DRAFT

<span id="page-26-3"></span>**7.7.2 SPAT Format Specification**

<span id="page-26-4"></span>**7.8 MAP Functional Specification**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00511](#page-17-1)

CnV2xMsgV2xDmServiceConfig (See chapter 10.1.5).c

<span id="page-26-5"></span>**7.8.1 MAP Reception Management**

<span id="page-26-8"></span>**[CP\_SWS\_CnV2xMsg\_00304]** *Status:* DRAFT

<span id="page-26-6"></span>**7.8.2 MAP Format Specification**

For details about RSM data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

dUpon receiving a SPAT, the SPAT service makes the content of the SPAT available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received SPATs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationSpat or via V2xDm. It can be configured by

dUpon receiving a MAP, the MAP service makes the content of the MAP available to the V2X applications (for details see [\[7\]](#page-10-9) chapter 5). Received MAPs can be sent to the upper application layer via standardized AUTOSAR service interface CnV2xAppRxIndicationMap or via V2xDm. It can be configured by

27 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

For details about MAP data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

For details about SPAT data format refer to CCSA standards: [\[7\]](#page-10-9) chapter 5.

<span id="page-27-0"></span>**7.9 Position and Time**

<span id="page-27-5"></span>**[CP\_SWS\_CnV2xMsg\_00401]** *Status:* DRAFT

<span id="page-27-6"></span>**[CP\_SWS\_CnV2xMsg\_00402]** *Status:* DRAFT

<span id="page-27-1"></span>**[CP\_SWS\_CnV2xMsg\_00403]** *Status:* DRAFT

<span id="page-27-4"></span>**[CP\_SWS\_CnV2xMsg\_00404]** *Status:* DRAFT

<span id="page-27-2"></span>**[CP\_SWS\_CnV2xMsg\_00405]** *Status:* DRAFT

<span id="page-27-3"></span>**[CP\_SWS\_CnV2xMsg\_00406]** *Status:* DRAFT

graphical points.c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00203](#page-14-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00203](#page-14-3)

creases clockwise from north as defined in [\[7\]](#page-10-9).c

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00201](#page-14-4)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00100](#page-14-2)

the function CnV2xMsg\_CheckDistance.c

data containing the current UTC Time.c

dGCJ-02 shall be used as the reference coordinate system as defined in [\[1\]](#page-10-3).c

dHeading shall describe the direction of the vehicle reference point, and its value in-

dThe function CnV2xMsg\_CheckDistance shall provide the currently distance between current position and the position where the current Pseudonym beginning to be used.c

dThe function CnV2xMsg\_GetRefTimePtr shall provide an address pointer to 32 bit

dThe function CnV2xMsg\_CalcDistance shall calculate the distance between two geo-

dCnV2xMsg module shall update and record the vehicle position when received CnV2xMsg\_CommitPseudonymChange, which is used for calculating the distance by

28 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-28-0"></span>**7.10 ID Management**

<span id="page-28-1"></span>**[CP\_SWS\_CnV2xMsg\_00410]** *Status:* DRAFT

layer of Chinese V2X stack.c

of the vehicle.c

shall be initiated.c

by CnV2xMsg.c

<span id="page-28-2"></span>**[CP\_SWS\_CnV2xMsg\_00411]** *Status:* DRAFT

<span id="page-28-3"></span>**[CP\_SWS\_CnV2xMsg\_00413]** *Status:* DRAFT

<span id="page-28-4"></span>**[CP\_SWS\_CnV2xMsg\_00414]** *Status:* DRAFT

<span id="page-28-5"></span>**[CP\_SWS\_CnV2xMsg\_00415]** *Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

dThe CnV2xMsg module shall implement the identity management. Specific modules shall be notified with the current identity to ensure a consistent value is used in each

dWhen received the pseudonym certificate change from CnV2xSec, CnV2xMsg module shall change application identifiers (Vehicle ID and Message count), and inform the CnV2xNet module the changes. Those changes are necessary to ensure the privacy

dThe CnV2xMsg\_Mgt\_MainFunction shall be used to manage identifier changes.c

dThe CnV2xMsg shall initiate a change of the identifiers within two phases. A first prepare phase and a second commit or abort phase. The second phase depends on the result of all called modules within the first phase. If the first phase was successful, the commit phase shall be initiated, if the first phase was unsuccessful, the abort phase

dIn the prepare phase, the API CnV2xMsg\_PreparePseudonymChange() shall be called by CnV2xSec and then CnV2xNet\_PrepareAppLayerIdChange() shall be called

29 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-29-2"></span>**[CP\_SWS\_CnV2xMsg\_00416]** *Status:* DRAFT

<span id="page-29-3"></span>**[CP\_SWS\_CnV2xMsg\_00417]** *Status:* DRAFT

<span id="page-29-4"></span>**[CP\_SWS\_CnV2xMsg\_00418]** *Status:* DRAFT

<span id="page-29-5"></span>**[CP\_SWS\_CnV2xMsg\_00305]** *Status:* DRAFT

<span id="page-29-1"></span>**[CP\_SWS\_CnV2xMsg\_00306]** *Status:* DRAFT

chapter 8.6.2).c

d

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00605](#page-17-3)

<span id="page-29-0"></span>**7.11 Messages Reception Service Via V2xDm**

[10003,](#page-17-7) [SRS\\_V2X\\_10004](#page-17-8)

a change of the pseudonym certificate.c

dIn the commit phase, the API CnV2xMsg\_CommitPseudonymChange() shall be called by CnV2xSec and then CnV2xNet\_CommitAppLayerIdChange() shall be called by CnV2xMsg. After that new Pseudonym certificate and Pseudonym Count value shall

dIn the abort phase, the API CnV2xMsg\_CommitPseudonymChange() shall be called

dWhen the vehicle Event Flags are changed to the status that all bits are unset or from the status that all bits are unset to the status that any bit is set, the function CnV2xMsg\_GetVehicleEventFlagsStatus shall be called by CnV2xSec to initiate

*Upstream requirements:* [SRS\\_V2X\\_00711,](#page-17-4) [SRS\\_V2X\\_00741,](#page-17-5) [SRS\\_V2X\\_10001,](#page-17-6) [SRS\\_V2X\\_-](#page-17-7)

dIf the received V2X messages are configured to be sent to V2xDm module, the received messages shall be sent via the callback function V2xDm\_RxIndication (see

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00507,](#page-16-3) [CP\\_SRS\\_CnV2X\\_00508,](#page-16-0) [CP\\_SRS\\_CnV2X\\_-](#page-16-1)

AIDs need to be assigned to the corresponding instance of the configuration container of CnV2xMsgConfig (see Chapter 10.1.5). The CnV2xMsg module shall check

30 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

[00509,](#page-16-1) [CP\\_SRS\\_CnV2X\\_00510,](#page-17-0) [CP\\_SRS\\_CnV2X\\_00511](#page-17-1)

take effect, V2X Message with old Pseudonym count value shall be discarded.c

by CnV2xSec and then CnV2xNet\_AbortAppLayerIdChange() shall be called.c

whether the AID of the received message matches the configuration as specified in

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00507,](#page-16-3) [CP\\_SRS\\_CnV2X\\_00508,](#page-16-0) [CP\\_SRS\\_CnV2X\\_-](#page-16-1)

*Message Type AID Rx/Tx*

RSM 3623 Rx only SPAT 3619 Rx only MAP 3618 Rx only

**[CP\_SWS\_CnV2xMsg\_00501] Definiton of development errors in module CnV2x**

31 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_E\_UNINIT 0x04

*Type of error Related error code Error value* API service called with wrong parameter CNV2XMSG\_E\_PARAM 0x01 API service called with invalid pointer CNV2XMSG\_E\_PARAM\_POINTER 0x02 CnV2xMsg initialization failed CNV2XMSG\_E\_INIT\_FAILED 0x03

[00509,](#page-16-1) [CP\\_SRS\\_CnV2X\\_00510,](#page-17-0) [CP\\_SRS\\_CnV2X\\_00511](#page-17-1)

[SWS\_CnV2xMsg\_00307]. If not, the message shall be discarded.c

112 (Non-Emergency vehicle, event-triggered BSM)

113(Emergency vehicle, regular BSM) 114(Emergency vehicle, event-triggered BSM) 3617(for V2X terminal installed after market )

3621(Semi-dynamic roadside information) 3622(Dynamic roadside information)

<span id="page-30-3"></span>**[CP\_SWS\_CnV2xMsg\_00307]** *Status:* DRAFT

BSM 111(Non-Emergeny vehicle,regular BSM)

RSI 3620(Static roadside information)

<span id="page-30-0"></span>**7.12 Error Classification**

API function called before the CnV2xMsg module

has been fully initialized

<span id="page-30-2"></span>**7.12.2 Runtime Errors**

There is no runtime errors.

<span id="page-30-1"></span>**7.12.1 Development Errors**

d

c

**Msg** d

c

AUTOSAR CP R24-11

Rx and Tx

Rx only

<span id="page-31-0"></span>**7.12.3 Production Errors**

There is no production errors.

<span id="page-31-1"></span>**7.12.4 Extended Production Errors**

There is no extended production errors.

32 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-32-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

**[CP\_SWS\_CnV2xMsg\_01001] Definition of imported datatypes of module CnV2x**

CnV2x\_GeneralTypes.h CnV2x\_CbrType (draft) CnV2x\_GeneralTypes.h CnV2x\_Layer2IdType (draft) CnV2x\_GeneralTypes.h CnV2x\_MaxDataRateType (draft) CnV2x\_GeneralTypes.h CnV2x\_NetTxResultType (draft) CnV2x\_GeneralTypes.h CnV2x\_NetworkProtocolType (draft) CnV2x\_GeneralTypes.h CnV2x\_TrafficPeriodType (draft)

CnV2xNet.h CnV2xNet\_TxParamsType (draft) CnV2x\_GeneralTypes.h CnV2xSec\_SecReportType (draft) CnV2x\_Sec.h CnV2xSec\_SecProfileType (draft)

CnV2x\_Sec.h CnV2xSec\_SecReturnType (draft)

<span id="page-32-4"></span>**[CP\_SWS\_CnV2xMsg\_01002] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-32-5"></span>*Type* [CnV2xMsg\\_RxParamsPresenceType](#page-33-2) 5

33 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Std\_Types.h Std\_VersionInfoType

CnV2x\_GeneralTypes.h CnV2xNet\_TxParamsPresenceType (draft)

<span id="page-32-1"></span>**8.1 Imported types**

**Msg** d

CnV2xNet

CnV2xSec

<span id="page-32-2"></span>**8.2 Type definitions**

**RxParamsType**

<span id="page-32-3"></span>**8.2.1 CnV2xMsg\_RxParamsType**

*Status:* DRAFT

*Kind* Structure *Elements* presence

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_RxParamsType (draft)

c

d

4

*Comment* DSMP protocol version type. Range: 0..7

*Comment* The value of the AID (Application Identifier)

*Comment* Source MAC address of V2X-CN packet

*Comment* Destination MAC address of V2X-CN packet

*Comment* Specify the priority of V2X-CN message

<span id="page-33-1"></span>**[CP\_SWS\_CnV2xMsg\_01056] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-33-2"></span>5

34 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Elements Kind Name Mask Description*

*Comment* Indication of Channel busy ratio

*Type* CnV2x\_MaxDataRateType *Comment* Indication of Max data rate

*Comment* Mark optional child present or not

DsmpVersion

SourceLayer2Id

DestinationLayer2Id

Priority

Cbr

*Variation* –

c

d

*Available via* CnV2xMsg.h

**RxParamsPresenceType**

*Kind* Bitfield *Derived from* uint8

*Status:* DRAFT

MaxDataRate

<span id="page-33-0"></span>**8.2.2 CnV2xMsg\_RxParamsPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_RxParamsPresenceType (draft)

*Description* Wraps Network layer parameters from CnV2xNet **Tags:** atp.Status=draft

Aid

*Type* uint8

*Type* uint64

*Type* uint8

*Type* CnV2x\_Layer2IdType

*Type* CnV2x\_Layer2IdType

*Type* CnV2x\_CbrType

present

4

<span id="page-34-2"></span>**[CP\_SWS\_CnV2xMsg\_01003] Definition of API function CnV2xMsg\_Init**

dIf development error detection is enabled: the function shall check the parameter CfgPtr for containing a valid configuration. If the check fails, the function shall raise the

35 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Presence flags for CnV2xMsg\_RxParamsType **Tags:** atp.Status=draft

*Variation* –

c

d

c

*Available via* CnV2xMsg.h

<span id="page-34-0"></span>**8.3 Function definitions**

*Status:* DRAFT

*Service Name* CnV2xMsg\_Init (draft) *Syntax* void CnV2xMsg\_Init (

)

*Description* Initialize the CnV2xMsg module

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

void\* CfgPtr

*Parameters (in)* CfgPtr Points to a null pointer

**Tags:** atp.Status=draft

development error CNV2XMSG\_E\_INIT\_FAILED.c

<span id="page-34-1"></span>**8.3.1 CnV2xMsg\_Init**

*Service ID [hex]* 0x1

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01053]**

*Status:* DRAFT

bit SourceMACAddr 0x08 Bit 3: Optional child present bit DestinationLayer2Id 0x04 Bit 2: Optional child present bit Cbr 0x02 Bit 1: Optional child present bit MaxdataRate 0x01 Bit 0 (LSB): Optional child

<span id="page-35-1"></span>**[CP\_SWS\_CnV2xMsg\_01004] Definition of API function CnV2xMsg\_GetVersion**

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to where to store the version information of this module.

dIf CnV2xMsgDevErrorDetect (for details see Chapter 10.1.3) is enabled: If the VersionInfoPtr pointer parameter is invalid (e.g. NULL), the error-code

36 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_E\_PARAM\_POINTER shall be reported to the DET module.c

<span id="page-35-0"></span>**8.3.2 CnV2xMsg\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0x2

*Return value* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01005]**

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_GetVersionInfo (draft) *Syntax* void CnV2xMsg\_GetVersionInfo (

)

*Description* Returns the version information of this module. **Tags:** atp.Status=draft

**Info**

d

c

<span id="page-36-1"></span>**[CP\_SWS\_CnV2xMsg\_01009] Definition of API function CnV2xMsg\_GetRefTime**

<span id="page-36-0"></span>**8.3.3 CnV2xMsg\_GetRefTimePtr**

*Status:* DRAFT

*Service ID [hex]* 0x3

*Parameters (in)* None *Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01010]**

**[CP\_SWS\_CnV2xMsg\_01011]**

development error CNV2XMSG\_E\_UNINIT.c

error CNV2XMSG\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_GetRefTimePtr (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_GetRefTimePtr (

const uint32\*\* RefTimePtr

*Parameters (out)* RefTimePtr Pointer to the current time information.

*Description* Provides a pointer to the time reference of the Chinese V2X Stack.

**Tags:** atp.Status=draft

*Return value* Std\_ReturnType E\_OK: request successful E\_NOT\_OK: request failed

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter RefTimePtr for being valid. If the check fails, the function shall raise the development

37 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Ptr**

d

c

<span id="page-37-1"></span>**[CP\_SWS\_CnV2xMsg\_01012] Definition of API function CnV2xMsg\_CheckDis-**

*Parameters (out)* Distance Distance between geographical points A and B [m]

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

*Description* Check the distance between the current geographical point and the point when the CnV2xSec commit the pseudonym certificate change on elevation 0.

dIf development error detection is enabled: the function shall check the parameter Distance for being valid. If the check fails, the function shall raise the development

38 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

change rejected

<span id="page-37-0"></span>**8.3.4 CnV2xMsg\_CheckDistance**

*Status:* DRAFT

*Service ID [hex]* 0x4

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01013]**

error CNV2XMSG\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_CheckDistance (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_CheckDistance ( float32\* Distance

**Tags:** atp.Status=draft

**tance**

d

c

<span id="page-38-0"></span>**8.3.5 CnV2xMsg\_GetVehickeEventFlagsStatus**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

)

*Service Name* CnV2xMsg\_GetVehickeEventFlagsStatus (draft)

*Syntax* Std\_ReturnType CnV2xMsg\_GetVehickeEventFlagsStatus (

*Parameters (out)* vehicleEventFlagsPtr Pointer to the current Event flags status.

*Description* Provides a pointer to the current vehicle event status. **Tags:** atp.Status=draft

development error CNV2XMSG\_E\_PARAM\_POINTERc

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

dIf development error detection is enabled: the function shall check the parameter vehicleEventFlagsPtr for being valid. If the check fails, the function shall raise the

39 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

change rejected

**EventFlagsStatus**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x5

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01062]**

*Status:* DRAFT

<span id="page-38-1"></span>**[CP\_SWS\_CnV2xMsg\_01061] Definition of API function CnV2xMsg\_GetVehicke**

[CnV2xMsg\\_VehicleEventFlagsType\\*\\*](#page-76-1) vehicleEventFlagsPtr

<span id="page-39-0"></span>**8.3.6 CnV2xMsg\_PreparePseudonymChange**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

)

*Service Name* CnV2xMsg\_PreparePseudonymChange (draft) *Syntax* void CnV2xMsg\_PreparePseudonymChange ( uint16 msgClass, uint16 pseudonymCount16

*Parameters (in)* msgClass Indicate message Class

**Tags:** atp.Status=draft

message count and vehicle ID used for packet transmission.c

**PseudonymChange**

*Service ID [hex]* 0x6

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01015]**

**[CP\_SWS\_CnV2xMsg\_01016]**

development error CNV2XMSG\_E\_UNINIT.c

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Status:* DRAFT

<span id="page-39-1"></span>**[CP\_SWS\_CnV2xMsg\_01014] Definition of API function CnV2xMsg\_Prepare**

module.

certificate and hereby the Msg count and Vehicle ID is about to be changed.

*Description* By this API primitive the CnV2xMsg module gets an indication that the given Pseudonym

dThe function CnV2xMsg\_PreparePseudonymChange shall prepare the setting of

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

40 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

pseudonymCount16 Oder of the Pseudonym certificate change correspond to specific

message type . This count value is created in the CnV2xSec

<span id="page-40-0"></span>**8.3.7 CnV2xMsg\_CommitPseudonymChange**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

)

*Service Name* CnV2xMsg\_CommitPseudonymChange (draft)

*Parameters (in)* msgClass Indicate message Class

**Tags:** atp.Status=draft

*Syntax* Std\_ReturnType CnV2xMsg\_CommitPseudonymChange ( uint16 msgClass, uint16 pseudonymCount16

**PseudonymChange**

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01019]**

**[CP\_SWS\_CnV2xMsg\_01020]**

development error CNV2XMSG\_E\_UNINIT.c

API call to CnV2xMsg\_PreparePseudonymChange.

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Status:* DRAFT

<span id="page-40-1"></span>**[CP\_SWS\_CnV2xMsg\_01018] Definition of API function CnV2xMsg\_Commit**

module.

change rejected

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

*Description* This function is called by the CnV2xSec module when all modules are OK with the pseudonym

dThe function CnV2xMsg\_CommitPseudonymChange shall set the message count

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous preparation of the pseudonym certificate via an

41 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

and vehicle ID used for packet transmission and clean the path history.c

certificate change and the change is to be committed.

pseudonymCount16 Oder of the Pseudonym certificate change correspond to specific

message type . This count value is created in the CnV2xSec

<span id="page-41-0"></span>**8.3.8 CnV2xMsg\_AbortPseudonymChange**

*Service Name* CnV2xMsg\_AbortPseudonymChange (draft)

)

*Syntax* Std\_ReturnType CnV2xMsg\_AbortPseudonymChange ( uint16 msgClass, uint16 pseudonymCount16

*Parameters (in)* msgClass Indicate message Class

**Tags:** atp.Status=draft

**PseudonymChange**

*Service ID [hex]* 0x8

*Parameters (inout)* None *Parameters (out)* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01022]**

pseudonym certificate change.c

**[CP\_SWS\_CnV2xMsg\_01023]**

development error CNV2XMSG\_E\_UNINIT.c

API call to CnV2xMsg\_PreparePseudonymChange.

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Status:* DRAFT

d

c

**[CP\_SWS\_CnV2xMsg\_01021] Definition of API function CnV2xMsg\_Abort**

module.

change rejected

*Return value* Std\_ReturnType E\_OK: operation successful E\_NOT\_OK: pseudonym certificate

pseudonym certificate change and the change is to be rolled back.

dThe function CnV2xMsg\_AbortPseudonymChange shall roll back the prepared

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

Note: The function requires previous preparation of the pseudonym certificate via an

42 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* This function is called by the CnV2xSec module when not all modules are OK with the

pseudonymCount16 Oder of the Pseudonym certificate change correspond to specific

message type . This count value is created in the CnV2xSec

<span id="page-42-5"></span>**[CP\_SWS\_CnV2xMsg\_01063] Definition of API function CnV2xMsg\_GetTime32** d

<span id="page-42-6"></span>**[CP\_SWS\_CnV2xMsg\_01064] Definition of API function CnV2xMsg\_SetPosition**

<span id="page-42-4"></span>[CnV2xMsg\\_PositionAndTimeType](#page-119-1) PositionAndTime

43 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Service for setting positional and time information relevant for the V2X-Stack

<span id="page-42-0"></span>**8.3.9 CnV2xMsg\_GetTime32**

*Service ID [hex]* 0x14

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-42-2"></span>**8.4 Callback notifications**

This is a list of functions provided for other modules.

*Available via*

**AndTime** d

*Available via*

c

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* CnV2xMsg\_GetTime32

*Syntax* void CnV2xMsg\_GetTime32 (

*Description* Service to get the current reference time

<span id="page-42-1"></span>**8.3.10 CnV2xMsg\_SetPositionAndTime**

*Service Name* CnV2xMsg\_SetPositionAndTime

)

*Parameters (in)* PositionAndTime –

*Syntax* void CnV2xMsg\_SetPositionAndTime (

)

<span id="page-42-3"></span>uint32 Time32

*Parameters (out)* Time32 UTC reference time, Timestamp [1 ms]

<span id="page-43-1"></span>**[CP\_SWS\_CnV2xMsg\_01024] Definition of callback function CnV2xMsg\_TxCon-**

<span id="page-43-0"></span>**8.4.1 CnV2xMsg\_TxConfirmation**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_TxConfirmation (draft) *Syntax* void CnV2xMsg\_TxConfirmation (

)

uint16 TransactionId16

certain ID was send successfully.

**Tags:** atp.Status=draft

*Parameters (in)* TransactionId16 TransactionId of the packet that has been transmitted

*Description* By this API primitive, the CnV2xMsg module gets a confirmation that the V2X message with a

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

44 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Status:* DRAFT

*Service ID [hex]* 0x9

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01025]**

development error CNV2XMSG\_E\_UNINIT.c

*Status:* DRAFT

**firmation**

d

c

<span id="page-44-1"></span>**[CP\_SWS\_CnV2xMsg\_01026] Definition of callback function CnV2xMsg\_RxIndi-**

<span id="page-44-0"></span>**8.4.2 CnV2xMsg\_RxIndication**

*Status:* DRAFT

*Service ID [hex]* 0xa

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01027]**

**[CP\_SWS\_CnV2xMsg\_01028]**

development error CNV2XMSG\_E\_UNINIT.c

error CNV2XMSG\_E\_PARAM\_POINTER.c

*Status:* DRAFT

*Status:* DRAFT

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_RxIndication (draft) *Syntax* void CnV2xMsg\_RxIndication (

)

uint32 TransactionId32,

uint16 Length, const uint8\* DataPtr

**Tags:** atp.Status=draft

[CnV2xMsg\\_RxParamsType\\*](#page-32-5) ReceiveParams,

ReceiveParams Wraps RxIndication parameters. Length Length of the data pointed by DataPtr.

*Description* By this API primitive the CnV2xMsg module gets a confirmation that the V2X message with a

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

dIf development error detection is enabled: the function shall check the parameter ReceiveParams for being valid. If the check fails, the function shall raise the development

45 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

DataPtr Payload of the received Network packet.

TransactionId32 ID of the received packet. This ID is created in the CnV2xNet

certain ID was send successfully. This API primitive is called by the CnV2xNet module providing the data and the Network parameters of a received DSMP packet to CnV2xMsg module.

verification on demand.

module and handed up in the protocol stack to be used for

**cation**

d

c

dIf development error detection is enabled: the function shall check the parameter DataPtr for being valid. If the check fails, the function shall raise the development error

<span id="page-45-1"></span>**[CP\_SWS\_CnV2xMsg\_01030] Definition of callback function CnV2xMsg\_Encap**

TransactionId16 TransactionId of the encapsulated packet

SecuredDataLength lenght of Secured Data

SecuredDataPtr Pointer of Secured Data

*Description* This function is called by the V2xSecCN module when an encapsulation has been finished.

dThe function CnV2xMsg\_EncapConfirmation shall finalize the packet transmission by

46 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**[CP\_SWS\_CnV2xMsg\_01029]**

*Status:* DRAFT

*Service ID [hex]* 0xb

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01031]**

transmitting the packet to the lower layer.c

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

CNV2XMSG\_E\_PARAM\_POINTER.c

<span id="page-45-0"></span>**8.4.3 CnV2xMsg\_EncapConfirmation**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_EncapConfirmation (draft) *Syntax* void CnV2xMsg\_EncapConfirmation (

)

uint16 TransactionId16, uint16\* SecuredDataLength, uint8\* SecuredDataPtr

**Tags:** atp.Status=draft

*Status:* DRAFT

**Confirmation**

*Parameters (in)*

d

c

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

<span id="page-46-1"></span>**[CP\_SWS\_CnV2xMsg\_01033] Definition of callback function CnV2xMsg\_Decap**

TransactionId32 ID of the decapsulated packet

Aid The numerical value of the AID

*Description* This function is called by the CnV2xSec module when a decapsulation has been finished.

dThe function CnV2xMsg\_DecapConfirmation shall continue the processing of a re-

47 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CertificateId The identification of the used for verification (by certificate hash)

SecReport The security report.

**[CP\_SWS\_CnV2xMsg\_01032]**

*Status:* DRAFT

*Service ID [hex]* 0xc

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01034]**

*Status:* DRAFT

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

development error CNV2XMSG\_E\_UNINIT.c

<span id="page-46-0"></span>**8.4.4 CnV2xMsg\_DecapConfirmation**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_DecapConfirmation (draft) *Syntax* void CnV2xMsg\_DecapConfirmation (

)

uint32 TransactionId32, [CnV2x\\_SecReportType](#page-85-2) SecReport,

uint64 CertificateId,

uint64 Aid

**Tags:** atp.Status=draft

ceived packet by proceeding with CnV2xMsg operations.c

*Status:* DRAFT

**Confirmation**

d

c

dIf development error detection is enabled: the function shall check that the service CnV2xMsg\_Init was previously called. If the check fails, the function shall raise the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-47-2"></span>**[CP\_SWS\_CnV2xMsg\_01036] Definition of scheduled function CnV2xMsg\_Bsm**

**[CP\_SWS\_CnV2xMsg\_01035]**

<span id="page-47-0"></span>**8.5 Scheduled functions**

development error CNV2XMSG\_E\_UNINIT.c

<span id="page-47-1"></span>**8.5.1 CnV2xMsg\_BsmBs\_MainFunction**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_BsmBs\_MainFunction (draft) *Syntax* void CnV2xMsg\_BsmBs\_MainFunction ( void )

*Description* This is the main processing function of the BSM basic service

dThe function shall process the BSMs as described in chapter 7.4.c

48 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Tags:** atp.Status=draft

*Status:* DRAFT

**Bs\_MainFunction**

d

c

*Status:* DRAFT

*Service ID [hex]* 0x0d

*Available via* SchM\_CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01037]**

*Status:* DRAFT

<span id="page-48-2"></span>**[CP\_SWS\_CnV2xMsg\_01038] Definition of scheduled function CnV2xMsg\_Mgt\_**

dThe function shall handle sending frequency management, ID management, Position

<span id="page-48-3"></span>**[CP\_SWS\_CnV2xMsg\_01041] Definition of scheduled function CnV2xMsg\_RsiS\_**

49 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-48-0"></span>**8.5.2 CnV2xMsg\_Mgt\_MainFunction**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_Mgt\_MainFunction (draft) *Syntax* void CnV2xMsg\_Mgt\_MainFunction ( void )

*Description* Scheduled Management Function of CnV2xMsg **Tags:** atp.Status=draft

and Time management and Path History Generation.c

<span id="page-48-1"></span>**8.5.3 CnV2xMsg\_RsiS\_MainFunction**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_RsiS\_MainFunction (draft) *Syntax* void CnV2xMsg\_RsiS\_MainFunction ( void )

*Description* This is the main processing function of the RSI service **Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x0e

*Available via* SchM\_CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01039]**

*Status:* DRAFT

*Service ID [hex]* 0x0f

*Available via* SchM\_CnV2xMsg.h

*Status:* DRAFT

**MainFunction**

d

c

**MainFunction**

d

c

**[CP\_SWS\_CnV2xMsg\_01042]**

*Status:* DRAFT

*Service ID [hex]* 0x10

*Available via* SchM\_CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01044]**

*Status:* DRAFT

<span id="page-49-0"></span>**8.5.4 CnV2xMsg\_RsmS\_MainFunction**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_RsmS\_MainFunction (draft) *Syntax* void CnV2xMsg\_RsmS\_MainFunction ( void )

*Description* This is the main processing function of the RSM service **Tags:** atp.Status=draft

dThe function shall process the received RSMs as described in chapter 7.6.c

50 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

dThe function shall process the received RSIs as described in chapter 7.5.c

<span id="page-49-1"></span>**[CP\_SWS\_CnV2xMsg\_01043] Definition of scheduled function CnV2xMsg\_Rsm**

*Status:* DRAFT

**S\_MainFunction**

d

c

<span id="page-50-0"></span>**8.5.5 CnV2xMsg\_SpatS\_MainFunction**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_SpatS\_MainFunction (draft) *Syntax* void CnV2xMsg\_SpatS\_MainFunction ( void )

*Description* This is the main processing function of the SPAT service **Tags:** atp.Status=draft

dThe function shall process the received SPATs as described in chapter 7.7.c

<span id="page-50-3"></span>**[CP\_SWS\_CnV2xMsg\_01047] Definition of scheduled function CnV2xMsg\_Map**

51 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**S\_MainFunction**

d

c

d

c

*Status:* DRAFT

*Service ID [hex]* 0x11

*Available via* SchM\_CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01046]**

*Status:* DRAFT

*Service ID [hex]* 0x12

*Available via* SchM\_CnV2xMsg.h

<span id="page-50-1"></span>**8.5.6 CnV2xMsg\_MapS\_MainFunction**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Service Name* CnV2xMsg\_MapS\_MainFunction (draft) *Syntax* void CnV2xMsg\_MapS\_MainFunction ( void )

*Description* This is the main processing function of the MAP service **Tags:** atp.Status=draft

*Status:* DRAFT

**S\_MainFunction**

<span id="page-50-2"></span>**[CP\_SWS\_CnV2xMsg\_01045] Definition of scheduled function CnV2xMsg\_Spat**

**[CP\_SWS\_CnV2xMsg\_01048]**

*Status:* DRAFT

*Service ID [hex]* 0x15

*Available via* SchM\_CnV2xMsg.h

**[CP\_SWS\_CnV2xMsg\_01052]**

<span id="page-51-1"></span>**8.6 Expected interfaces**

<span id="page-51-2"></span>**8.6.1 Mandatory interfaces**

*Status:* DRAFT

chapter 7.11.c

the module.

<span id="page-51-0"></span>**8.5.7 CnV2xMsg\_RxS\_MainFunction**

*Upstream requirements:* [SRS\\_V2X\\_10001](#page-17-6)

*Service Name* CnV2xMsg\_RxS\_MainFunction (draft) *Syntax* void CnV2xMsg\_RxS\_MainFunction ( void )

**Tags:** atp.Status=draft

In this chapter all interfaces required from other modules are listed.

dThe function shall process the received MAPs as described in chapter 7.8.c

<span id="page-51-3"></span>**[CP\_SWS\_CnV2xMsg\_01051] Definition of scheduled function CnV2xMsg\_RxS\_**

*Description* This is the main processing function of the message reception service when the received V2X messages are sent to application layer or PDUR via V2xDm module.

dWhen the received V2X messages are sent to application layer or PDUR via V2xDm module, the function shall process the message reception service as described in

This section defines all interfaces, which are required to fulfill the core functionality of

52 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Status:* DRAFT

**MainFunction**

d

c

all modules are OK with the pseudonym certificate change and the change is to be rolled back.

modules are OK with the pseudonym certificate change and the change is to be committed.

indication that Application Layer Id is about to change and hereby source Layer-2 ID is about to be

request sending a Network Layer V2X PDU to the

decapsulate the SPDU. An asynchronous CnV2x Msg\_DecapConfirmation call will be used to notify

the SPDU, which includes the V2X message, the signature and pseudonym. An asynchronous CnV2x Msg\_EncapConfirmation call will be used to notify

CnV2xNet.h The CnV2xMsg module calls this function when not

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

CnV2xNet.h By this API primitive the CnV2xNet module gets an

**Tags:** atp.Status=draft

peer Network entity. **Tags:** atp.Status=draft

CnV2xMsg of the result. **Tags:** atp.Status=draft

CnV2xMsg of the result. **Tags:** atp.Status=draft

changed.

CnV2xNet.h The CnV2xMsg module calls this function when all

<span id="page-52-1"></span>**[CP\_SWS\_CnV2xMsg\_01049] Definition of mandatory interfaces required by**

CnV2xNet\_Transmit (draft) CnV2xNet.h This API is called by the CvxMsgCN module to

CnV2xSec\_ReqDecap (draft) CnV2xSec.h This function is called by the CnV2xMsg to

CnV2xSec\_ReqEncap (draft) CnV2xSec.h This function is called by the CnV2xMsg to generate

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-52-2"></span>**[CP\_SWS\_CnV2xMsg\_01050] Definition of optional interfaces requested by mod-**

53 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Det\_ReportError Det.h Service to report development errors.

**module CnV2xMsg**

CnV2xNet\_AbortAppLayerIdChange

CnV2xNet\_CommitAppLayerIdChange

CnV2xNet\_PrepareAppLayerIdChange

<span id="page-52-0"></span>**8.6.2 Optional interfaces**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*API Function Header File Description*

of the module.

**ule CnV2xMsg**

d

(draft)

(draft)

(draft)

c

d

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*API Function Header File Description*

c

<span id="page-53-0"></span>**8.7 Service Interfaces**

<span id="page-53-4"></span>**[CP\_SWS\_CnV2xMsg\_01101]**

*Status:* DRAFT

*IsService* false *Variation* –

*Data Elements*

*Name* CnV2xMsgVdp (draft)

<span id="page-53-3"></span>**8.7.1.2 CnV2xApplRxIndicationBsm**

<span id="page-53-5"></span>**[CP\_SWS\_CnV2xMsg\_01103]**

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Comment* Interface to receive data from VDP application **Tags:** atp.Status=draft

*Variation* –

*Type* [CnV2xMsg\\_BsmType](#page-116-1)

<span id="page-53-7"></span>VdpData

from the VDP application.c

dThe CnV2xMsg requires an interface CnV2xMsgVdp as defined below to get data

<span id="page-53-6"></span>**[CP\_SWS\_CnV2xMsg\_01102] Definition of SenderReceiverInterface CnV2xMsg**

dFor the CnV2xMsg, an interface CnV2xApplRxIndicationBsm shall be provided as defined below to provide the capability of delivering received BSMs to applications.c

54 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-53-2"></span>**8.7.1.1 CnV2xMsgVdp**

*Status:* DRAFT

**Vdp**

d

c

<span id="page-53-1"></span>**8.7.1 Sender-Receiver-Interfaces**

<span id="page-54-2"></span>**[CP\_SWS\_CnV2xMsg\_01104] Definition of SenderReceiverInterface CnV2xAppl**

dFor the CnV2xMsg, an interface CnV2xApplRxIndicationRsi shall be provided as de-

<span id="page-54-3"></span>**[CP\_SWS\_CnV2xMsg\_01106] Definition of SenderReceiverInterface CnV2xAppl**

55 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

fined below to provide the capability of delivering received RSIs to applications.c

**RxIndicationBsm**

d

c

d

c

*Status:* DRAFT

*IsService* true *Variation* –

*Data Elements*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xApplRxIndicationBsm (draft) *Comment* Deliver received BSMs to Applications

BsmData

<span id="page-54-0"></span>**8.7.1.3 CnV2xApplRxIndicationzRsi**

<span id="page-54-1"></span>**[CP\_SWS\_CnV2xMsg\_01105]**

*Status:* DRAFT

*IsService* true *Variation* –

*Data Elements*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xApplRxIndicationRsi (draft) *Comment* Deliver received RSIs to Applications

RsiData

<span id="page-54-5"></span>**Tags:** atp.Status=draft

*Variation* –

*Type* [CnV2xMsg\\_RsiRootType](#page-121-0)

*Status:* DRAFT

**RxIndicationRsi**

*Variation* –

<span id="page-54-4"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_BsmRootType](#page-118-2)

dFor the CnV2xMsg, an interface CnV2xApplRxIndicationRsm shall be provided as defined below to provide the capability of delivering received RSMs to applications.c

<span id="page-55-4"></span>**[CP\_SWS\_CnV2xMsg\_01108] Definition of SenderReceiverInterface CnV2xAppl**

dFor the CnV2xMsg, an interface CnV2xApplRxIndicationSpat shall be provided as defined below to provide the capability of delivering received SPATs to applications.c

56 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-55-0"></span>**8.7.1.4 CnV2xApplRxIndicationRsm**

<span id="page-55-2"></span>**[CP\_SWS\_CnV2xMsg\_01107]**

*Status:* DRAFT

*IsService* true *Variation* –

*Data Elements*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xApplRxIndicationRsm (draft) *Comment* Deliver received RSMs to Applications

RsmData

<span id="page-55-1"></span>**8.7.1.5 CnV2xApplRxIndicationSpat**

<span id="page-55-3"></span>**[CP\_SWS\_CnV2xMsg\_01109]**

*Status:* DRAFT

*Variation* –

<span id="page-55-5"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_RsmRootType](#page-121-1)

*Status:* DRAFT

**RxIndicationRsm**

d

c

<span id="page-56-2"></span>**[CP\_SWS\_CnV2xMsg\_01110] Definition of SenderReceiverInterface CnV2xAppl**

dFor the CnV2xMsg, an interface CnV2xApplRxIndicationMap shall be provided as defined below to provide the capability of delivering received MAPs to applications.c

<span id="page-56-3"></span>**[CP\_SWS\_CnV2xMsg\_01112] Definition of SenderReceiverInterface CnV2xAppl**

57 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**RxIndicationSpat**

d

c

d

c

*Status:* DRAFT

*IsService* true *Variation* –

*Data Elements*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xApplRxIndicationSpat (draft) *Comment* Deliver received SPATs to Applications

SpatData

<span id="page-56-0"></span>**8.7.1.6 CnV2xApplRxIndicationMap**

<span id="page-56-1"></span>**[CP\_SWS\_CnV2xMsg\_01111]**

*Status:* DRAFT

*IsService* true *Variation* –

*Data Elements*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xApplRxIndicationMap (draft) *Comment* Deliver received MAPs to Applications

MapData

*Variation* –

<span id="page-56-5"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_MapRootType](#page-120-0)

*Status:* DRAFT

**RxIndicationMap**

*Variation* –

<span id="page-56-4"></span>**Tags:** atp.Status=draft

*Type* [CnV2xMsg\\_SpatRootType](#page-122-3)

<span id="page-57-2"></span>**[CP\_SWS\_CnV2xMsg\_01201] Definition of ClientServerInterface CnV2xMsgPoti**

*Comment* Interfaces for CnV2xMsg to get and set Position and time in the BSW CNV2X-Stack

<span id="page-57-4"></span><span id="page-57-3"></span>1 E\_NOT\_OK Operation failed

*Comment* UTC reference time, Timestamp [1 ms]

*Comment* Service for setting positional and time information relevant for the V2X-Stack

*Type* [CnV2xMsg\\_PositionAndTimeType](#page-119-1)

58 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-57-0"></span>**8.7.2 Client-Server-Interfaces**

*Status:* DRAFT

*Name* CnV2xMsgPoti (draft)

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-57-5"></span>**Tags:** atp.Status=draft

*Comment* Service to get the current reference time

Time32

*Type* uint32 *Direction* OUT

*Variation* –

PositionAndTime

*Direction* IN *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-57-4)

[E\\_NOT\\_OK](#page-57-4)

*Mapped to API* [CnV2xMsg\\_SetPositionAndTime](#page-42-4)

*Possible Errors* 0 E\_OK Operation successful

<span id="page-57-1"></span>**8.7.2.1 CnV2xMsgPoti**

*IsService* true *Variation* –

*Operation* GetTime32

*Variation* –

*Possible Errors* [E\\_OK](#page-57-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-57-3)

*Parameters*

*Parameters*

c

*Mapped to API* [CnV2xMsg\\_GetTime32](#page-42-3)

*Operation* SetPositionAndTime

d

<span id="page-58-4"></span>0x00 Vehicle brake pedal detector is

0x01 Vehicle's brake pedal is not

0x02 Vehicle's brake pedal is pressed

unavailable

pressed

applied status is unavailable

<span id="page-58-0"></span>**8.7.3 Implementation Data Types**

<span id="page-58-1"></span>**8.7.3.1 BSM Data Element Types**

**BrakePedalStatusType**

*Kind* Type *Derived from* uint8

*Variation* –

**BrakeAppliedStatusType** *Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

d

c

d

*Range*

*Status:* DRAFT

**8.7.3.1.1 CnV2xMsg\_BrakePedalStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_BrakePedalStatusType (draft)

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

OFF

*Available via* Rte\_CnV2xMsg\_Type.h

BRAKEPEDALSTATUS\_ UNAVAILABLE

BRAKEPEDALSTATUS\_

BRAKEPEDALSTATUS\_ON

**Tags:** atp.Status=draft

**8.7.3.1.2 CnV2xMsg\_BrakeAppliedStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_BrakeAppliedStatusType (draft)

*Description* Enumeration of DE\_BrakePedalStatus as defined in CCSA YD/T 3709-2020.

*Elements Kind Name Mask Description*

<span id="page-58-3"></span>**[CP\_SWS\_CnV2xMsg\_02002] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-58-5"></span>5

59 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit Unavailable 0x10 Bit 4: When set, the brake

<span id="page-58-2"></span>**[CP\_SWS\_CnV2xMsg\_02001] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-59-1"></span>0x00 Not equipped or unavailable

0x01 Traction control is off

0x02 Traction control is on

0x03 Traction control is engaged

4

<span id="page-59-0"></span>**[CP\_SWS\_CnV2xMsg\_02003] Definition of ImplementationDataType CnV2xMsg\_**

*Description* BitString DE\_AccelerationControl as defined in CCSA YD/T 3709-2020

**Tags:** atp.Status=draft

**8.7.3.1.3 CnV2xMsg\_TractionControlStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

*Name* CnV2xMsg\_TractionControlStatusType (draft)

CNV2XMSG\_TRACTION-CONTROLSTATUS\_ UNAVAILABLE

CNV2XMSG\_TRACTION-CONTROLSTATUS\_

CNV2XMSG\_TRACTION-CONTROLSTATUS\_

CNV2XMSG\_TRACTION-CONTROLSTATUS\_ ENGAGED

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_TractionControlStatus as defined in CCSA YD/T 3709-2020.

60 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Variation* –

c

d

c

*Range*

*Available via* Rte\_CnV2xMsg\_Type.h

**TractionControlStatusType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

bit Leftfront 0x08 Bit 3: left front active bit LeftRear 0x04 Bit 2: left rear active bit RightFront 0x02 Bit 1: right front active bit RightRear 0x01 Bit 0: right rear active

<span id="page-60-2"></span>0x00 Not equipped or unavailable

0x01 Vehicle's ABS is off

0x02 Vehicle's ABS is on

0x03 Vehicle's ABS is engaged

<span id="page-60-3"></span>0x00 Not equipped or unavailable

**8.7.3.1.4 CnV2xMsg\_AntiLockBrakeStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

**StabilityControlStatusType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

*Name* CnV2xMsg\_AntiLockBrakeStatusType (draft)

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_ UNAVAILABLE

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_

CNV2XMSG\_ANTILOCK-BRAKESTATUS\_ ENGAGED

**Tags:** atp.Status=draft

**8.7.3.1.5 CnV2xMsg\_StabilityControlStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Range* CNV2XMSG\_STABILITY-

*Name* CnV2xMsg\_StabilityControlStatusType (draft)

CONTROLSTATUS\_ UNAVAILABLE

*Description* Enumeration of DE\_AntiLockBrakeStatus as defined in CCSA YD/T 3709-2020.

<span id="page-60-1"></span>**[CP\_SWS\_CnV2xMsg\_02005] Definition of ImplementationDataType CnV2xMsg\_**

5

61 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**AntiLockBrakeStatusType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

d

c

d

*Range*

<span id="page-60-0"></span>**[CP\_SWS\_CnV2xMsg\_02004] Definition of ImplementationDataType CnV2xMsg\_**

0x01 Vehicle's stability control is off

0x02 Vehicle's stability control is on

0x03 Vehicle's stability control is

<span id="page-61-1"></span>0x00 Not equipped or unavailable

0x01 Vehicle's brake boost is off

0x02 Vehicle's brake boost is on

engaged

4

<span id="page-61-0"></span>**[CP\_SWS\_CnV2xMsg\_02006] Definition of ImplementationDataType CnV2xMsg\_**

*Description* Enumeration of DE\_StabilityControlStatus as defined in CCSA YD/T 3709-2020.

CNV2XMSG\_STABILITY-CONTROLSTATUS\_

CNV2XMSG\_STABILITY-CONTROLSTATUS\_

CNV2XMSG\_STABILITY-CONTROLSTATUS\_ ENGAGED

**Tags:** atp.Status=draft

**8.7.3.1.6 CnV2xMsg\_BrakeBoostAppliedType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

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

62 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

**BrakeBoostAppliedType**

*Kind* Type *Derived from* uint8

*Variation* –

*Status:* DRAFT

c

d

c

*Range*

<span id="page-62-2"></span>0x00 Not equipped or unavailable

0x01 Vehicle's AUX brakes is off

0x02 Vehicle's AUX brakes is on

0x03 reserved

<span id="page-62-3"></span>0x00 Neutral

**8.7.3.1.7 CnV2xMsg\_AuxiliaryBrakeStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

OFF

ON

*Available via* Rte\_CnV2xMsg\_Type.h

*Name* CnV2xMsg\_AuxiliaryBrakeStatusType (draft)

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_ UNAVAILABLE

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_

CNV2XMSG\_AUXILIARY-BRAKESTATUS\_ RESERVED

**Tags:** atp.Status=draft

**8.7.3.1.8 CnV2xMsg\_TransmissionStateType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_TransmissionStateType (draft)

NEUTRAL

TRANSMISSIONSTATE\_

*Description* Enumeration of DE\_AuxiliaryBrakeStatus as defined in CCSA YD/T 3709-2020.

<span id="page-62-1"></span>**[CP\_SWS\_CnV2xMsg\_02008] Definition of ImplementationDataType CnV2xMsg\_**

5

63 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**AuxiliaryBrakeStatusType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

**TransmissionStateType**

*Kind* Type *Derived from* uint8

*Range* CNV2XMSG\_

*Status:* DRAFT

d

c

d

*Range*

<span id="page-62-0"></span>**[CP\_SWS\_CnV2xMsg\_02007] Definition of ImplementationDataType CnV2xMsg\_**

4

0x01 Park

0x02 Forward gears

0x03 Reverse gears

0x04 Reserved

0x05 Reserved

0x06 Reserved

0x07 not-equipped or unavailable value

<span id="page-63-1"></span>0x00 Not Equipped or unavailable

0x01 Better than 100 Seconds

0x02 Better than 50 Seconds

0x03 Better than 20 Seconds

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

RESERVED1

CNV2XMSG\_

RESERVED2

CNV2XMSG\_

RESERVED3

CNV2XMSG\_

UNAVAILABLE

**8.7.3.1.9 CnV2xMsg\_TimeConfidenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_TimeConfidenceType (draft)

CNV2XMSG\_ TIMECONFIDENCE\_ UNAVAILABLE

CNV2XMSG\_TIMECONFI-DENCE\_100\_000

CNV2XMSG\_TIMECONFI-DENCE\_050\_000

CNV2XMSG\_TIMECONFI-DENCE\_020\_000

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

**TimeConfidenceType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

c

d

*Range*

PARK

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_ FORWARDGEARS

TRANSMISSIONSTATE\_ REVERSEGEARS

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_

TRANSMISSIONSTATE\_

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_TransmissionState as defined in CCSA YD/T 3709-2020.

<span id="page-63-0"></span>**[CP\_SWS\_CnV2xMsg\_02009] Definition of ImplementationDataType CnV2xMsg\_**

5

64 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

0x04 Better than 10 Seconds

0x05 Better than 2 Seconds

0x06 Better than 1 Second

0x07 Better than 0.5 Seconds

0x08 Better than 0.2 Seconds

0x09 Better than 0.1 Seconds

0x0a Better than 0.05 Seconds

0x0b Better than 0.02 Seconds

0x0c Better than 0.01 Seconds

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

4

CNV2XMSG\_TIMECONFI-DENCE\_010\_000

CNV2XMSG\_TIMECONFI-DENCE\_002\_000

CNV2XMSG\_TIMECONFI-DENCE\_001\_000

CNV2XMSG\_TIMECONFI-DENCE\_000\_500

CNV2XMSG\_TIMECONFI-DENCE\_000\_200

CNV2XMSG\_TIMECONFI-DENCE\_000\_100

CNV2XMSG\_TIMECONFI-DENCE\_000\_050

CNV2XMSG\_TIMECONFI-DENCE\_000\_020

CNV2XMSG\_TIMECONFI-DENCE\_000\_010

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

5

65 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

Seconds

<span id="page-65-1"></span>unavailable

monitored

base station

greater than 5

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

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_005

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_002

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_001

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_5

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_2

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_1

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_05

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_02

CNV2XMSG\_TIMECONFI-DENCE\_000\_000\_000\_000\_01

**Tags:** atp.Status=draft

*Variation* –

**GNSSStatusType**

*Kind* Bitfield *Derived from* uint8

*Status:* DRAFT

c

d

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.10 CnV2xMsg\_GNSSStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_GNSSStatusType (draft)

*Description* Enumeration of DE\_TimeConfidence as defined in CCSA YD/T 3709-2020.

<span id="page-65-0"></span>**[CP\_SWS\_CnV2xMsg\_02010] Definition of ImplementationDataType CnV2xMsg\_**

*Kind Name Mask Description*

5

66 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit Unavailable 0x80 Bit 7: Not Equipped or

bit isMonitored 0x20 Bit 5: When set, GNSS is

bit baseStationType 0x10 Bit 4: Set to zero if a moving

bit aPDOPofUnder5 0x08 Bit 3: A dilution of precision

bit isHealthy 0x40 Bit 6: When set, GNSS is healthy

view

used

4

<span id="page-66-0"></span>**[CP\_SWS\_CnV2xMsg\_02011] Definition of datatype CnV2xMsg\_Offset**

67 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* BitString DE\_GNSSStatus as defined in CCSA YD/T 3709-2020

**Tags:** atp.Status=draft

*Variation* –

c

d

c

**LLB12Type**

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint16

**8.7.3.1.11 CnV2xMsg\_OffsetLLB12Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-66-1"></span>*Name* CnV2xMsg\_OffsetLLB12Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

*Range* -2048..2047 – –

*Description* DE\_OffsetLL-B12 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

bit inViewOfUnder5 0x04 Bit 2: Less than 5 satellites in

bit localCorrectionsPresent 0x02 Bit 1: DGPS type corrections

bit networkCorrectionsPresent 0x01 Bit 0: RTK type corrections used

**8.7.3.1.12 CnV2xMsg\_OffsetLLB14Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-67-2"></span>*Name* CnV2xMsg\_OffsetLLB14Type (draft)

**8.7.3.1.13 CnV2xMsg\_OffsetLLB16Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-67-3"></span>*Name* CnV2xMsg\_OffsetLLB16Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint16

*Range* -8192..8191 – –

*Range* -32768..32767 – –

*Description* DE\_OffsetLL-B16 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B14 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* sint16

**LLB14Type**

d

c

d

c

**LLB16Type**

<span id="page-67-0"></span>**[CP\_SWS\_CnV2xMsg\_02012] Definition of datatype CnV2xMsg\_Offset**

<span id="page-67-1"></span>**[CP\_SWS\_CnV2xMsg\_02013] Definition of datatype CnV2xMsg\_Offset**

68 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.14 CnV2xMsg\_OffsetLLB18Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-68-2"></span>*Name* CnV2xMsg\_OffsetLLB18Type (draft)

**8.7.3.1.15 CnV2xMsg\_OffsetLLB22Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-68-3"></span>*Name* CnV2xMsg\_OffsetLLB22Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint32

*Range* -131072..131071 – –

*Range* -2097152..2097151 – –

*Description* DE\_OffsetLL-B22 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B18 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* sint32

**LLB18Type**

d

c

d

c

**LLB22Type**

<span id="page-68-0"></span>**[CP\_SWS\_CnV2xMsg\_02014] Definition of datatype CnV2xMsg\_Offset**

<span id="page-68-1"></span>**[CP\_SWS\_CnV2xMsg\_02015] Definition of datatype CnV2xMsg\_Offset**

69 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.16 CnV2xMsg\_OffsetLLB24Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-69-2"></span>*Name* CnV2xMsg\_OffsetLLB24Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.17 CnV2xMsg\_LongitudeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_LongtitudeType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint32

*Range* -8388608..8388607 – –

*Range* -1799999999..1800000001 – –

<span id="page-69-3"></span>CCSA YD/T 3709-2020; **Tags:** atp.Status=draft

*Description* DE\_OffsetLL-B24 as defined in CCSA YD/T 3709-2020. **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Type *Derived from* sint32

**LLB24Type**

d

c

d

c

<span id="page-69-0"></span>**[CP\_SWS\_CnV2xMsg\_02016] Definition of datatype CnV2xMsg\_Offset**

<span id="page-69-1"></span>**[CP\_SWS\_CnV2xMsg\_02017] Definition of datatype CnV2xMsg\_LongtitudeType**

*Description* 1/10 micro degree; The value 1800000001 shall be used for invalid; DE\_Longtitude as defined in

70 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.18 CnV2xMsg\_LatitudeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Range* -900000000..900000001 – –

<span id="page-70-2"></span>CCSA YD/T 3709-2020 **Tags:** atp.Status=draft

*Name* CnV2xMsg\_LatitudeType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint8

**8.7.3.1.19 CnV2xMsg\_VerOffsetB07Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerOffsetB07Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-70-3"></span>**Tags:** atp.Status=draft

*Range* -64..63 – – *Description* DE\_VertOffset-B07 as defined in CCSA YD/T 3709-2020.

*Status:* DRAFT

*Kind* Type *Derived from* sint32

d

c

**B07Type**

d

c

<span id="page-70-0"></span>**[CP\_SWS\_CnV2xMsg\_02018] Definition of datatype CnV2xMsg\_LatitudeType**

*Description* 1/10 micro degree. The value 900000001 shall be used for invalid; DE\_Latitude as defined in

<span id="page-70-1"></span>**[CP\_SWS\_CnV2xMsg\_02019] Definition of datatype CnV2xMsg\_VerOffset**

71 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.20 CnV2xMsg\_VerOffsetB08Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerOffsetB08Type (draft)

**8.7.3.1.21 CnV2xMsg\_VerOffsetB09Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerOffsetB09Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-71-3"></span>**Tags:** atp.Status=draft

*Range* -256..255 – – *Description* DE\_VertOffset-B09 as defined in CCSA YD/T 3709-2020.

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint16

<span id="page-71-2"></span>**Tags:** atp.Status=draft

*Range* -128..127 – – *Description* DE\_VertOffset-B08 as defined in CCSA YD/T 3709-2020.

*Status:* DRAFT

*Kind* Type *Derived from* sint8

**B08Type**

d

c

**B09Type**

d

c

<span id="page-71-0"></span>**[CP\_SWS\_CnV2xMsg\_02020] Definition of datatype CnV2xMsg\_VerOffset**

<span id="page-71-1"></span>**[CP\_SWS\_CnV2xMsg\_02021] Definition of datatype CnV2xMsg\_VerOffset**

72 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.1.22 CnV2xMsg\_VerOffsetB10Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerOffsetB10Type (draft)

**8.7.3.1.23 CnV2xMsg\_VerOffsetB11Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerOffsetB11Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-72-3"></span>**Tags:** atp.Status=draft

*Range* -1024..1023 – – *Description* DE\_VertOffset-B11 as defined in CCSA YD/T 3709-2020.

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Type *Derived from* sint16

<span id="page-72-2"></span>**Tags:** atp.Status=draft

*Range* -512..511 – – *Description* DE\_VertOffset-B10 as defined in CCSA YD/T 3709-2020.

*Status:* DRAFT

*Kind* Type *Derived from* sint16

**B10Type**

d

c

**B11Type**

d

c

<span id="page-72-0"></span>**[CP\_SWS\_CnV2xMsg\_02022] Definition of datatype CnV2xMsg\_VerOffset**

<span id="page-72-1"></span>**[CP\_SWS\_CnV2xMsg\_02023] Definition of datatype CnV2xMsg\_VerOffset**

73 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-73-3"></span>0x00 Not In Use Or Not Equipped

0x01 active service call at emergency level

0x02 also used when returning from

0x03 sender driving may be erratic

0x04 sender is not moving, stopped

service call

along roadside

**8.7.3.1.24 CnV2xMsg\_VerOffsetB12Type**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerOffsetB12Type (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-73-2"></span>**Tags:** atp.Status=draft

**8.7.3.1.25 CnV2xMsg\_ResponseTypeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_ResponseTypeType (draft)

CNV2XMSG\_ RESPONSETYPE\_ UNAVAILABLE

CNV2XMSG\_ RESPONSETYPE\_ EMERGENCY

CNV2XMSG\_ RESPONSETYPE\_ NONEMERGENCY

CNV2XMSG\_ RESPONSETYPE\_ PURSUIT

CNV2XMSG\_ RESPONSETYPE\_ STATIONARY

*Range* -2048..2047 – – *Description* DE\_VertOffset-B12 as defined in CCSA YD/T 3709-2020.

*Status:* DRAFT

*Kind* Type *Derived from* sint16

**ResponseTypeType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

**B12Type**

d

c

d

*Range*

<span id="page-73-0"></span>**[CP\_SWS\_CnV2xMsg\_02024] Definition of datatype CnV2xMsg\_VerOffset**

<span id="page-73-1"></span>**[CP\_SWS\_CnV2xMsg\_02025] Definition of ImplementationDataType CnV2xMsg\_**

5

74 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

0x05 such as a litter trucks, etc

0x06 such as school bus or garbage truck

<span id="page-74-1"></span>0x00 Unavailable or not equipped

0x01 Not in use

0x03 For future use

0x02 In use

4

<span id="page-74-0"></span>**[CP\_SWS\_CnV2xMsg\_02026] Definition of ImplementationDataType CnV2xMsg\_**

75 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Enumeration of DE\_ResponseType as defined in CCSA YD/T 3709-2020.

CNV2XMSG\_ RESPONSETYPE\_ SLOWMOVING

CNV2XMSG\_ RESPONSETYPE\_ STOPANDGOMOVEMENT

*Variation* –

**SirenInUseType**

*Kind* Type *Derived from* uint8

*Variation* –

*Status:* DRAFT

c

d

c

*Range*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.26 CnV2xMsg\_SirenInUseType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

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

<span id="page-75-1"></span>0x00 Unavailable or not equipped

0x01 None active

0x03 Yellow caution lights

0x04 School bus lights

0x05 Arrow signs active

0x06 Slow moving vehicle

0x07 Frequent stops

0x02 In use

**8.7.3.1.27 CnV2xMsg\_LightbarInUseType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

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

*Description* Enumeration of DE\_LightbarInUse as defined in CCSA YD/T 3709-2020.

76 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

LIGHTBARINUSE\_INUSE

**LightbarInUseType**

*Kind* Type *Derived from* uint8

*Variation* –

c

*Available via* Rte\_CnV2xMsg\_Type.h

d

*Range*

*Status:* DRAFT

<span id="page-75-0"></span>**[CP\_SWS\_CnV2xMsg\_02027] Definition of ImplementationDataType CnV2xMsg\_**

**8.7.3.1.28 CnV2xMsg\_VehicleEventFlagsType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleEventFlagsType (draft)

**VehicleEventFlagsType**

*Kind* Bitfield *Derived from* uint16

*Variation* –

c

*Available via* Rte\_CnV2xMsg\_Type.h

d

*Elements*

*Status:* DRAFT

<span id="page-76-0"></span>**[CP\_SWS\_CnV2xMsg\_02028] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-76-1"></span>*Kind Name Mask Description*

bit eventReserved1 0x40 Bit 6: Reserved bit eventHardBraking 0x20 Bit 5: Hard Braking bit eventLightsChanged 0x10 Bit 4: Lights Changed bit eventWipersChanged 0x08 Bit 3: Wipers Changed

bit eventFlatTire 0x04 Bit 2: Flat tire

77 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* BitString DE\_VehicleEventFlags as defined in CCSA YD/T 3709-2020

**Tags:** atp.Status=draft

bit eventDisabledVehicle 0x02 Bit 1: Disabled Vehicle

bit eventAirBagDeployment 0x01 Bit 0: Air Bag Deploymen

bit eventHazardLights 0x1000 Bit 12: Hazard Lights bit eventStopLineViolation 0x800 Bit 11: Stop Line Violation bit eventABSactivated 0x400 Bit 10: ABS activated bit eventTractionControlLoss 0x200 Bit 9: Traction Control bit eventStabilityControlactivated 0x100 Bit 8: Stability Control bit eventHazardousMaterials 0x80 Bit 7: Hazardous Materials

**8.7.3.1.29 CnV2xMsg\_ExteriorLightsType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_ExteriorLightsType (draft)

**ExteriorLightsType**

*Kind* Bitfield *Derived from* uint16

*Variation* –

**BasicVehicleClassType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

*Available via* Rte\_CnV2xMsg\_Type.h

d

c

d

*Elements*

*Status:* DRAFT

<span id="page-77-0"></span>**[CP\_SWS\_CnV2xMsg\_02029] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-77-3"></span>*Kind Name Mask Description*

bit lowBeamHeadlightsOn 0x100 Bit 8: lowBeamHeadlightsOn bit highBeamHeadlightsOn 0x80 Bit 7: highBeamHeadlightsOn bit leftTurnSignalOn 0x40 Bit 6: leftTurnSignalOn bit rightTurnSignalOn 0x20 Bit 5: rightTurnSignalOn bit hazardSignalOn 0x10 Bit 4: hazardSignalOn

bit automaticLightControlOn 0x08 Bit 3: automaticLightControlOn bit daytimeRunningLightsOn 0x04 Bit 2: daytimeRunningLightsOn

bit fogLightOn 0x02 Bit 1: fogLightOn

<span id="page-77-1"></span>**[CP\_SWS\_CnV2xMsg\_02030] Definition of ImplementationDataType CnV2xMsg\_**

*Range* CNV2XMSG\_VC\_UNKOWN 0x0 Not known or unavailable

<span id="page-77-2"></span>5

78 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* BitString DE\_ExteriorLights as defined in CCSA YD/T 3709-2020

**Tags:** atp.Status=draft

**8.7.3.1.30 CnV2xMsg\_BasicVehicleClassType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_BasicVehicleClassType (draft)

bit parkingLightsOn 0x01 Bit 0: parkingLightsOn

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

4

*Description* Integer of DE\_BasicVehicleClass see "GB/T Technical Requirements of Vehicular Communication

79 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

System based on LTE-V2X Direct Communication"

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

c

*Available via* Rte\_CnV2xMsg\_Type.h

NURSING

CNV2XMSG\_VC\_SPECIAL 0x01 Special Vehicle including specical

CNV2XMSG\_VC\_BUS 0x32 Basic Bus type, including minibus,

AUTOSAR CP R24-11

bus, special purpose passenger car, motor caravan, armoured passenger car, hearse, special operating vehicle, special goods

convertible sallon, pullman saloon, coupe, convertible, hatchback, station wagon, multipurpose passenger car, forward control passenger car and

off-road passenger car

city-bus, interurban coach, articulated bus, trolly bus and

off-road bus

<span id="page-79-0"></span>**[CP\_SWS\_CnV2xMsg\_02032] Definition of ImplementationDataType CnV2xMsg\_**

*Description* Vehicle ID as defined in CCSA YD/T 3709-2020. Values for data elements within this structure

<span id="page-79-1"></span>**[CP\_SWS\_CnV2xMsg\_02033] Definition of ImplementationDataType CnV2xMsg\_**

5

80 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-79-2"></span>0x00 Not equipment or unavailable

0x01 the position accuracy is equal to

0x02 the position accuracy is equal to

or less than 500 meter

or less than 200 meter

**8.7.3.1.31 CnV2xMsg\_VehicleIDType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleIDType (draft)

<span id="page-79-3"></span>Values

*Available via* Rte\_CnV2xMsg\_Type.h

*Type* Array of uint8

shall be used according that document.

*Size* 8

*Comment* –

**Tags:** atp.Status=draft

**8.7.3.1.32 CnV2xMsg\_PositionConfidenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionConfidenceType (draft)

CNV2XMSG\_

CNV2XMSG\_

POS\_500\_00

CNV2XMSG\_

POS\_200\_00

POSITIONCONFIDENCE\_ POS\_UNAVAILABLE

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

*Status:* DRAFT

*Kind* Structure

*Variation* –

**PositionConfidenceType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

**VehicleIDType**

d

c

d

*Range*

*Elements*

0x03 the position accuracy is equal to

0x04 the position accuracy is equal to

0x05 the position accuracy is equal to

0x06 the position accuracy is equal to

0x07 the position accuracy is equal to

0x08 the position accuracy is equal to

0x09 the position accuracy is equal to

0x0a the position accuracy is equal to

0x0b the position accuracy is equal to

0x0c the position accuracy is equal to

0x0d the position accuracy is equal to

0x0e he position accuracy is equal to or

0x0f he position accuracy is equal to or

4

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

*Variation* –

c

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

POSITIONCONFIDENCE\_

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_PositionConfidence as defined in CCSA YD/T 3709-2020.

81 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

AUTOSAR CP R24-11

or less than 100 meter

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

less than 0.02 meters

less than 0.01 meters

<span id="page-81-1"></span>0x00 Not equipment or unavailable

0x01 the elevation accuracy is equal to

0x02 the elevation accuracy is equal to

0x03 the elevation accuracy is equal to

0x04 the elevation accuracy is equal to

0x05 the elevation accuracy is equal to

0x06 the elevation accuracy is equal to

0x07 the elevation accuracy is equal to

0x08 the elevation accuracy is equal to

0x09 the elevation accuracy is equal to

0x0a the elevation accuracy is equal to

0x0b the elevation accuracy is equal to

0x0c the elevation accuracy is equal to

or less than 500 meter

or less than 200 meter

or less than 100 meter

or less than 50 meter

or less than 20 meter

or less than 10 meter

or less than 5 meters

or less than 2 meters

or less than 1 meters

or less than 0.5 meters

or less than 0.2 meters

or less than 0.1 meters

**8.7.3.1.33 CnV2xMsg\_ElevationConfidenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_ElevationConfidenceType (draft)

CNV2XMSG\_

CNV2XMSG\_

ALT\_500\_00

CNV2XMSG\_

ALT\_200\_00

CNV2XMSG\_

ALT\_100\_00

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

ELEVATIONCONFIDENCE\_ ALT\_UNAVAILABLE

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

5

82 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**ElevationConfidenceType** *Status:* DRAFT

*Kind* Type *Derived from* uint8

d

*Range*

<span id="page-81-0"></span>**[CP\_SWS\_CnV2xMsg\_02034] Definition of ImplementationDataType CnV2xMsg\_**

0x0d the elevation accuracy is equal to

0x0e the elevation accuracy is equal to

0x0f the elevation accuracy is equal to

<span id="page-82-1"></span>0x00 Not equipment or unavailable

0x01 the speed accuracy is equal to or

0x02 the speed accuracy is equal to or

0x03 the speed accuracy is equal to or

0x04 the speed accuracy is equal to or

0x05 the speed accuracy is equal to or

0x06 the speed accuracy is equal to or

less than 100 meter / sec

less than 10 meter /sec

less than 5 meter /sec

less than 1 meter /sec

less than 0.1 meter /sec

less than 0.05 meter /sec

4

<span id="page-82-0"></span>**[CP\_SWS\_CnV2xMsg\_02035] Definition of ImplementationDataType CnV2xMsg\_**

5

83 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

CNV2XMSG\_

ALT\_000\_05

CNV2XMSG\_

ALT\_000\_02

CNV2XMSG\_

ALT\_000\_01

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

**SpeedConfidenceType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

c

d

*Range*

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

ELEVATIONCONFIDENCE\_

**Tags:** atp.Status=draft

**8.7.3.1.34 CnV2xMsg\_SpeedConfidenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_SpeedConfidenceType (draft)

CNV2XMSG\_ SPEEDCONFIDENCE\_ SPD\_UNAVAILABLE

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

*Description* Enumeration of DE\_ElevationConfidence as defined in CCSA YD/T 3709-2020.

AUTOSAR CP R24-11

or less than 0.05 meters

or less than 0.02 meters

or less than 0.01 meters

0x07 the speed accuracy is equal to or

<span id="page-83-1"></span>0x00 Not equipment or unavailable

0x01 the heading accuracy is equal to

0x02 the heading accuracy is equal to

0x03 the heading accuracy is equal to

0x04 the heading accuracy is equal to

0x05 the heading accuracy is equal to

0x06 the heading accuracy is equal to

0x07 the heading accuracy is equal to

or less than 10 degree

or less than 5 degree

or less than 1 degree

or less than 0.1 degree

or less than 0.05 degree

or less than 0.01 degree

or less than 0.0125 degree

4

<span id="page-83-0"></span>**[CP\_SWS\_CnV2xMsg\_02036] Definition of ImplementationDataType CnV2xMsg\_**

*Description* Enumeration of DE\_SpeedConfidence as defined in CCSA YD/T 3709-2020.

CNV2XMSG\_ SPEEDCONFIDENCE\_

SPD\_000\_01

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

**HeadingConfidenceType**

*Kind* Type *Derived from* uint8

*Status:* DRAFT

c

d

*Range*

**Tags:** atp.Status=draft

**8.7.3.1.35 CnV2xMsg\_HeadingConfidenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_HeadingConfidenceType (draft)

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

CNV2XMSG\_

HEAD\_10\_0000

HEAD\_05\_0000

HEAD\_01\_0000

HEAD\_00\_1000

HEAD\_00\_0500

HEAD\_00\_0100

HEAD\_00\_0125

HEADINGCONFIDENCE\_ HEAD\_UNAVAILABLE

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

HEADINGCONFIDENCE\_

**Tags:** atp.Status=draft

*Description* Enumeration of DE\_HeadingConfidence as defined in CCSA YD/T 3709-2020.

5

84 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

AUTOSAR CP R24-11

less than 0.01 meters /sec

<span id="page-84-1"></span>0x00 Not equipment or unavailable

0x01 the steering wheel angle accuracy

0x02 the steering wheel angle accuracy

0x03 the steering wheel angle accuracy

degree

is equal to or less than 2 degree

is equal to or less than 1 degree

is equal to or less than 0.02

4

<span id="page-84-0"></span>**[CP\_SWS\_CnV2xMsg\_02037] Definition of ImplementationDataType CnV2xMsg\_**

**8.7.3.1.36 CnV2xMsg\_SteeringWheelAngleConfidenceType**

*Variation* –

c

d

*Range*

*Available via* Rte\_CnV2xMsg\_Type.h

**SteeringWheelAngleConfidenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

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

*Description* Enumeration of DE\_SteeringWheelAngleConfidence as defined in CCSA YD/T 3709-2020.

85 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

c

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-85-0"></span>**[CP\_SWS\_CnV2xMsg\_02038] Definition of ImplementationDataType CnV2xMsg\_**

**8.7.3.1.37 CnV2xMsg\_FuelType**

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Variation* –

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Range* 0..15 – –

natGasLiquid FuelType::= 7 -- Liquefied natGasComp FuelType::= 8 -- Compressed

as defined in CCSA YD/T 3709-2020.

<span id="page-85-1"></span>**[CP\_SWS\_CnV2xMsg\_10057] Definition of datatype CnV2x\_SecReportType**

5

86 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-85-2"></span>0x00 Indicating security service has

0x01 Indicating false signature

0x02 Indicating invalid certificate

successfully executed

electric FuelType::= 4

propane FuelType::= 9

**Tags:** atp.Status=draft

hybrid FuelType::= 5 -- All types hydrogen FuelType::= 6

<span id="page-85-3"></span>gasoline FuelType::= 1 -- Gasoline Powered ethanol FuelType::= 2 -- Including blends diesel FuelType::= 3 -- All types

*Name* CnV2xMsg\_FuelType (draft)

*Description* unknownFuel FuelType::= 0

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.38 CnV2xMsg\_SecReportType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

CNV2X\_SECREP\_ SUCCESS

CNV2X\_SECREP\_ INVALID\_CERTIFICATE

SIGNATURE

CNV2X\_SECREP\_FALSE\_

*Name* CnV2x\_SecReportType (draft)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

**FuelType**

d

c

d

*Range*

0x03 Indicating revoked certificate

0x05 Indicating invalid timestamp

0x06 Indicating duplicate message

0x07 Indicating invalid mobility data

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

87 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

in Secured protocol data Unit(SPDU) and AID in Pseudonym Certifate

caused by other reasons

been executed

0x0d Indicating decryption error

identifier type

0x04 Indicating inconsistent certificate chain

4

CNV2X\_SECREP\_ REVOKED\_CERTIFICATE

CNV2X\_SECREP\_ INCONSISTENT\_CHAIN

CNV2X\_SECREP\_ INVALID\_TIMESTAMP

CNV2X\_SECREP\_ DUPLICATE\_MESSAGE

CNV2X\_SECREP\_ INVALID\_MOBILITY\_DATA

CNV2X\_SECREP\_ UNSIGNED\_MESSAGE

CNV2X\_SECREP\_ SIGNER\_CERTIFICATE\_

CNV2X\_SECREP\_ UNSUPPORTED\_SIGNER\_ IDENTIFIER\_TYPE

CNV2X\_SECREP\_ INCOMPATIBLE\_ PROTOCOL

CNV2X\_SECREP\_ UNENCRYPTED\_ MESSAGE

CNV2X\_SECREP\_ DECRYPTION\_ERROR

CNV2X\_SECREP\_ UNSUPPORTED\_ SIGNATURE\_ALGORITHM

CNV2X\_ SECREP\_ ERROR\_OTHER

**Tags:** atp.Status=draft

MISMATCH

or decrypt)

*Available via* CnV2x\_GeneralTypes.h

c

CNV2X\_ SECREP\_AID\_

NOT\_FOUND

present

**8.7.3.1.39 CnV2xMsg\_AccelerationSet4WayPresenceType**

**Set4WayPresenceType**

*Kind* Bitfield *Derived from* uint8

d

c

d

*Range*

*Elements*

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_AccelerationSet4WayPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_AccelerationSet4WayType

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.1.40 CnV2xMsg\_FuelTypeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_FuelTypeType (draft)

*Status:* DRAFT

*Kind* Type *Derived from* uint8

<span id="page-87-1"></span>**[CP\_SWS\_CnV2xMsg\_02106] Definition of datatype CnV2xMsg\_Acceleration**

*Kind Name Mask Description*

<span id="page-87-0"></span>**[CP\_SWS\_CnV2xMsg\_02031] Definition of datatype CnV2xMsg\_FuelTypeType**

0x00 – unknownFuel FuelType 0x01 – gasoline FuelType 0x02 – ethanol FuelType 0x03 – diesel FuelType 0x04 – electric FuelType 0x05 – hybrid FuelType 0x06 – hydrogen FuelType 0x07 – natGasLiquid FuelType 0x08 – natGasComp FuelType

0x09 – propane FuelType

5

88 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit LatAcceleration 0x02 Bit 1: Optional child present

bit VerticalAcceleration 0x01 Bit 0 (LSB): Optional child

4

<span id="page-88-1"></span>**[CP\_SWS\_CnV2xMsg\_02101] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_Position3DPresenceType](#page-89-2) *Comment* Mark optional childs present or not

invalid;

invalid

*Description* DF\_Position3D as defined in CCSA YD/T 3709-2020. Values for data elements within this

89 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

structure shall be used according that document.

*Comment* Latitude of the geographical point, 1/10 micro degree. Range:

*Comment* Longtitude of the geographical point, 1/10 micro degree. Range:

*Comment* Elevation of the geographical point, in units of 10 cm steps above or

below the reference ellipsoid. Range: -4096..61439

<span id="page-88-2"></span>-900000000..900000001; The value 900000001 shall be used for

-1799999999..1800000001; The value 1800000001 shall be used for

*Description* Integer of DE\_FuelType as defined in CCSA YD/T 3709-2020.

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-88-0"></span>**8.7.3.2 BSM Data Frame Types**

*Status:* DRAFT

*Kind* Structure

*Variation* –

c

*Available via* Rte\_CnV2xMsg\_Type.h

**Position3DType**

**8.7.3.2.1 CnV2xMsg\_Position3DType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_Position3DType (draft)

Presence

Latitude

Longtitude

Elevation

*Type* sint32

*Type* sint32

*Type* sint32

**Tags:** atp.Status=draft

c

d

*Elements*

<span id="page-89-2"></span>present

**8.7.3.2.2 CnV2xMsg\_Position3DPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_Position3DPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_Position3DType **Tags:** atp.Status=draft

**8.7.3.2.3 CnV2xMsg\_PositionAccuracyType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionAccuracyType (draft)

SemiMajorAxisAccuracy *Type* uint8

SemiMinorAxisAccuracy *Type* uint8

SemiMajorAxisOrientation

*Type* uint16

**Position3DPresenceType** *Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

**PositionAccuracyType**

*Kind* Structure

*Status:* DRAFT

*Available via* Rte\_CnV2xMsg\_Type.h

d

c

d

*Elements*

<span id="page-89-1"></span>**[CP\_SWS\_CnV2xMsg\_02140] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-89-0"></span>**[CP\_SWS\_CnV2xMsg\_02102] Definition of ImplementationDataType CnV2xMsg\_**

*Comment* semi-major axis accuracy at one standard dev; Range: 0..255 (0-12.7

*Comment* semi-minor axis accuracy at one standard dev; Range: 0..255 (0-12.7

255: unavailable semi-major axis

5

90 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

255: unavailable semi-major axis value

<span id="page-89-3"></span>meter) Value 254: any value equal or greater than 12.70 meter ; Value

meter) Value 254: any value equal or greater than 12.70 meter ; Value

bit Elevation 0x01 Bit 0 (LSB): Optional child

*Elements Kind Name Mask Description*

0.0054932479; Range: 0..65536 -- a value of 0 shall be 0 degrees -- a value of 1 shall be 0.0054932479 degrees -- a value of 65534 shall be 359.9945078786 deg -- a value of 65535 shall be used for orientation

4

unavailable *Description* DF\_PositionAccuracy as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-90-0"></span>**[CP\_SWS\_CnV2xMsg\_02103] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_PositionConfidenceSetPresenceType](#page-91-2)

*Comment* Absolute accuracy of a reported latitude and longtitude value

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PositionConfidenceType](#page-79-2)

*Type* [CnV2xMsg\\_ElevationConfidenceType](#page-81-1)

this structure shall be used according that document.

*Comment* Absolute accuracy of a reported elevation value *Description* DF\_PositionConfidenceSet as defined in CCSA YD/T 3709-2020. Values for data elements within

91 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

structure shall be used according that document.

**Tags:** atp.Status=draft

**8.7.3.2.4 CnV2xMsg\_PositionConfidenceSetType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-90-1"></span>Presence

*Name* CnV2xMsg\_PositionConfidenceSetType (draft)

PositionConfidence

Elevationconfidence

**Tags:** atp.Status=draft

*Variation* –

c

d

c

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**PositionConfidenceSetType** *Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

*Comment* Orientation of semi-major axis ; Units of 360/65535 deg =

<span id="page-91-2"></span>present

**8.7.3.2.5 CnV2xMsg\_PositionConfidenceSetPresenceType**

**PositionConfidenceSetPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionConfidenceSetPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PositionConfidenceSetType

**Tags:** atp.Status=draft

**8.7.3.2.6 CnV2xMsg\_MotionConfidenceSetType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-91-3"></span>Presence

*Name* CnV2xMsg\_MotionConfidenceSetType (draft)

SpeedConfidence

HeadingConfidence

SteeringWheelAngleConfidence

*Elements Kind Name Mask Description*

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**MotionConfidenceSetType** *Status:* DRAFT

*Kind* Structure

d

c

d

*Elements*

<span id="page-91-1"></span>**[CP\_SWS\_CnV2xMsg\_02141] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-91-0"></span>**[CP\_SWS\_CnV2xMsg\_02104] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_MotionConfidenceSetType](#page-91-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_SpeedConfidenceType](#page-82-1) *Comment* Absolute accuracy of speed value

*Type* [CnV2xMsg\\_HeadingConfidenceType](#page-83-1) *Comment* Absolute accuracy of Heading value

*Type* [CnV2xMsg\\_SteeringWheelAngleConfidenceType](#page-84-1) 5

92 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit ElevationConfidence 0x01 Bit 0 (LSB): Optional child

4 *Comment* Absolute accuracy of steering wheelAngle value *Description* DF\_MotionConfidenceSet as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-92-0"></span>**[CP\_SWS\_CnV2xMsg\_02142] Definition of datatype CnV2xMsg\_MotionConfi-**

*Kind Name Mask Description*

93 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit SteeringWheelAngleConfidence 0x04 Bit 2: Optional child present bit HeadingConfidence 0x02 Bit 1: Optional child present

bit SpeedConfidence 0x01 Bit 0 (LSB): Optional child

present

this structure shall be used according that document.

**Tags:** atp.Status=draft

**8.7.3.2.7 CnV2xMsg\_MotionConfidenceSetPresenceType**

*Variation* –

**denceSetPresenceType**

*Kind* Bitfield *Derived from* uint8

*Status:* DRAFT

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_MotionConfidenceSetPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_MotionConfidenceSetType

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

c

d

c

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.8 CnV2xMsg\_AccelerationSet4WayType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_AccelerationSet4WayType (draft)

LongAcceleration

LatAcceleration

VerticalAcceleration

YawRate

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

c

*Type* sint16

*Type* sint16

*Type* sint8

*Type* sint16

**Tags:** atp.Status=draft

this structure shall be used according that document.

**AccelerationSet4WayType** *Status:* DRAFT

*Kind* Structure

d

*Elements*

<span id="page-93-0"></span>**[CP\_SWS\_CnV2xMsg\_02105] Definition of ImplementationDataType CnV2xMsg\_**

*Comment* acceleration at longitudinal direction,

*Comment* acceleration at latitude direction

<span id="page-93-1"></span>-- LSB units are 0.01 m/sˆ2

-- LSB units are 0.01 m/sˆ2

Range: -2000..2001

Range: -2000..2001

*Comment* Vehicle acceleration at vertical direction

Rang: -127..127

Range: -32767..32767 *Description* DF\_AccelerationSet4Way as defined in CCSA YD/T 3709-2020. Values for data elements within

94 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

-- the value 2000 shall be used for values greater than 2000 -- the value -2000 shall be used for values less than -2000

-- the value 2000 shall be used for values greater than 2000 -- the value -2000 shall be used for values less than -2000

-- a value of 2001 shall be used for Unavailable

-- a value of 2001 shall be used for Unavailable

-- LSB units of 0.02 G steps over -2.52 to +2.54 G -- The value +127 shall be used for ranges >= 2.54 G -- The value -126 shall be used for ranges <= 2.52 G -- The value -127 shall be used for unavailable

*Comment* rotation around z-axis, LSB units of 0.01 degrees per second (signed)

**8.7.3.2.9 CnV2xMsg\_BrakeSystemStatusType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-94-1"></span>Presence

*Name* CnV2xMsg\_BrakeSystemStatusType (draft)

BrakePedalStatus

BrakeAppliedStatus

TractionControlStatus

AntiLockBrakeStatus

StabilityControlStatus

BrakeBoostApplied

AuxiliaryBrakeStatus

**Tags:** atp.Status=draft

*Variation* –

c

*Available via* Rte\_CnV2xMsg\_Type.h

**BrakeSystemStatusType** *Status:* DRAFT

*Kind* Structure

d

*Elements*

<span id="page-94-0"></span>**[CP\_SWS\_CnV2xMsg\_02107] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_BrakeSystemStatusPresenceType](#page-95-2)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_BrakePedalStatusType](#page-58-4) *Comment* Indicate the Vehicle pedal status

*Type* [CnV2xMsg\\_BrakeAppliedStatusType](#page-58-5) *Comment* Indicate the vehicle multiple brakes status

*Type* [CnV2xMsg\\_TractionControlStatusType](#page-59-1) *Comment* Indicate vehicle traction control status

*Type* [CnV2xMsg\\_AntiLockBrakeStatusType](#page-60-2)

*Type* [CnV2xMsg\\_StabilityControlStatusType](#page-60-3)

*Type* [CnV2xMsg\\_BrakeBoostAppliedType](#page-61-1) *Comment* Indicate vehicle brake boost status

*Type* [CnV2xMsg\\_AuxiliaryBrakeStatusType](#page-62-2)

*Description* DF\_BrakeSystemStatus as defined in CCSA YD/T 3709-2020. Values for data elements within

95 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate auxiliary brake status

this structure shall be used according that document.

*Comment* Indicate vehicle ABS status

*Comment* Indicate stability control status

<span id="page-95-2"></span>present

**8.7.3.2.10 CnV2xMsg\_BrakeSystemStatusPresenceType**

**BrakeSystemStatusPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_BrakeSystemStatusPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_BrakeSystemStatusType **Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

**VehicleSizeType**

*Status:* DRAFT

*Kind* Structure

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.11 CnV2xMsg\_VehicleSizeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleSizeType (draft)

<span id="page-95-3"></span>Presence

VehicleWidth

VehicleLength

*Type* uint16

*Type* uint16

d

c

d

*Elements*

*Elements*

<span id="page-95-0"></span>**[CP\_SWS\_CnV2xMsg\_02108] Definition of ImplementationDataType CnV2xMsg\_**

*Kind Name Mask Description*

<span id="page-95-1"></span>**[CP\_SWS\_CnV2xMsg\_02109] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_VehicleSizePresenceType](#page-96-1) *Comment* Mark optional childs present or not

*Comment* Vehicle width, LSB units are 1 cm Range: 0..1023

5

96 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit AntiLockBrakeStatus 0x08 Bit 3: Optional child present bit StabilityControlStatus 0x04 Bit 2: Optional child present bit BrakeBoostApplied 0x02 Bit 1: Optional child present

bit AuxiliaryBrakeStatus 0x01 Bit 0 (LSB): Optional child

4 *Comment* Vehicle length, LSB units of 1 cm Range: 0..4095

*Comment* Vehicle height, LSB units of 5 cm Range: 0..127

<span id="page-96-0"></span>**[CP\_SWS\_CnV2xMsg\_02110] Definition of ImplementationDataType CnV2xMsg\_**

97 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit VehicleHeight 0x01 Bit 0 (LSB): Optional child

<span id="page-96-1"></span>present

*Description* DF\_VehicleSize as defined in CCSA YD/T 3709-2020. Values for data elements within this

structure shall be used according that document.

*Elements Kind Name Mask Description*

VehicleHeight

*Variation* –

**VehicleSizePresenceType** *Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

c

d

c

*Available via* Rte\_CnV2xMsg\_Type.h

*Type* uint8

**Tags:** atp.Status=draft

**8.7.3.2.12 CnV2xMsg\_VehicleSizePresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleSizePresenceType (draft)

*Description* Presence flags for CnV2xMsg\_VehicleSizeType **Tags:** atp.Status=draft

**8.7.3.2.13 CnV2xMsg\_VehicleClassificationType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-97-3"></span>Presence

FuelType

*Available via* Rte\_CnV2xMsg\_Type.h

**VehicleClassificationPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleClassificationPresenceType (draft)

*Elements Kind Name Mask Description*

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Name* CnV2xMsg\_VehicleClassificationType (draft)

BasicVehicleClass

**Tags:** atp.Status=draft

**VehicleClassificationType** *Status:* DRAFT

*Kind* Structure

*Variation* –

d

c

d

*Elements*

<span id="page-97-0"></span>**[CP\_SWS\_CnV2xMsg\_02111] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_VehicleClassificationPresenceType](#page-97-2)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_BasicVehicleClassType](#page-77-2)

*Description* DF\_VehicleClassification as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-97-1"></span>**[CP\_SWS\_CnV2xMsg\_02112] Definition of ImplementationDataType CnV2xMsg\_**

5

98 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit FuelType 0x01 Bit 0 (LSB): Optional child

<span id="page-97-2"></span>present

*Comment* Vehicle basic type

*Comment* Vehicle fule type

**8.7.3.2.14 CnV2xMsg\_VehicleClassificationPresenceType**

*Type* [CnV2xMsg\\_FuelType](#page-85-3)

this structure shall be used according that document.

4

<span id="page-98-0"></span>**[CP\_SWS\_CnV2xMsg\_02113] Definition of datatype CnV2xMsg\_DDateTimeType**

*Type* [CnV2xMsg\\_DDateTimePresenceType](#page-99-1) *Comment* Mark optional childs present or not

*Comment* Indicate calendar year, 0 indicate unkown Range: 0..4095

*Comment* Indicate months of a year, 0 indicate unkown Range: 0..12

*Comment* Indicate Days of a month, 0 indicate unkown Range:0..31

*Comment* Indicate hours in a day, =24 present unkonwn Range:0..31

*Comment* Indicate minutes in one hour, 60 present unkown Range: 0..60

*Comment* unit: millisecond, indicate milliseconds in a minute, =60000 present

*Comment* Indicates the minute difference from UTC time Range: -840..840

unknown Range: 0..65536

5

99 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Presence flags for CnV2xMsg\_VehicleClassificationType

**Tags:** atp.Status=draft

*Variation* –

c

d

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure

**8.7.3.2.15 CnV2xMsg\_DDateTimeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_DDateTimeType (draft)

Presence

DYear

DMonth

DDay

DHour

DMinute

DSecond

DTimeoffset

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint8

*Type* uint16

*Type* sint16

4

<span id="page-99-0"></span>**[CP\_SWS\_CnV2xMsg\_02144] Definition of datatype CnV2xMsg\_DDateTimePres-**

<span id="page-99-1"></span>*Kind Name Mask Description*

100 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit DYear 0x40 Bit 6: Optional child present bit DMonth 0x20 Bit 5: Optional child present bit DDay 0x10 Bit 4: Optional child present bit DHour 0x08 Bit 3: Optional child present bit DMinute 0x04 Bit 2: Optional child present bit DSecond 0x02 Bit 1: Optional child present

bit DTimeOffset 0x01 Bit 0 (LSB): Optional child

present

*Description* DF\_DDateTime as defined in CCSA YD/T 3709-2020. Values for data elements within this

structure shall be used according that document.

**Tags:** atp.Status=draft

**8.7.3.2.16 CnV2xMsg\_DDateTimePresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_DDateTimePresenceType (draft)

*Description* Presence flags for CnV2xMsg\_DDateTimeType **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

c

d

c

**enceType**

*Elements*

**8.7.3.2.17 CnV2xMsg\_PositionOffsetLL24BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-100-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure

*Name* CnV2xMsg\_PositionOffsetLL24BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.18 CnV2xMsg\_PositionOffsetLL28BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

Lon

Lat

*Name* CnV2xMsg\_PositionOffsetLL28BType (draft)

**Tags:** atp.Status=draft

**LL24BType**

*Elements*

d

c

d

**LL28BType**

*Elements*

*Status:* DRAFT

*Kind* Structure

<span id="page-100-0"></span>**[CP\_SWS\_CnV2xMsg\_02114] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_OffsetLLB12Type](#page-66-1)

*Type* [CnV2xMsg\\_OffsetLLB12Type](#page-66-1)

this structure shall be used according that document.

*Comment* 12-bit value indicating latitude and longitude deviation

*Comment* 12-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-24B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-100-1"></span>**[CP\_SWS\_CnV2xMsg\_02115] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_OffsetLLB14Type](#page-67-2)

*Type* [CnV2xMsg\\_OffsetLLB14Type](#page-67-2)

this structure shall be used according that document.

*Comment* 14-bit value indicating latitude and longitude deviation

*Comment* 14-bit value indicating latitude and longtitude deviation

*Description* DF\_PositionOffset-LL-28B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-100-3"></span>5

101 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

4

<span id="page-101-0"></span>**[CP\_SWS\_CnV2xMsg\_02116] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_OffsetLLB16Type](#page-67-3)

*Type* [CnV2xMsg\\_OffsetLLB16Type](#page-67-3)

this structure shall be used according that document.

*Comment* 16-bit value indicating latitude and longitude deviation

*Comment* 16-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-32B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-101-1"></span>**[CP\_SWS\_CnV2xMsg\_02117] Definition of datatype CnV2xMsg\_PositionOffset**

<span id="page-101-3"></span>5

102 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure

**8.7.3.2.19 CnV2xMsg\_PositionOffsetLL32BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-101-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure *Elements* Lon

*Name* CnV2xMsg\_PositionOffsetLL32BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.20 CnV2xMsg\_PositionOffsetLL36BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionOffsetLL36BType (draft)

c

d

c

d

**LL36BType**

**LL32BType**

*Elements*

4

*Description* DF\_PositionOffset-LL-36B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-102-0"></span>**[CP\_SWS\_CnV2xMsg\_02118] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_OffsetLLB22Type](#page-68-3)

*Type* [CnV2xMsg\\_OffsetLLB22Type](#page-68-3)

this structure shall be used according that document.

*Comment* 22-bit value indicating latitude and longitude deviation

*Comment* 22-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-44B as defined in CCSA YD/T 3709-2020. Values for data elements within

103 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* 18-bit value indicating latitude and longitude deviation

*Comment* 18-bit value indicating latitude and longitude deviation

*Type* [CnV2xMsg\\_OffsetLLB18Type](#page-68-2)

*Type* [CnV2xMsg\\_OffsetLLB18Type](#page-68-2)

this structure shall be used according that document.

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure

c

d

c

**LL44BType**

*Elements*

**Tags:** atp.Status=draft

**8.7.3.2.21 CnV2xMsg\_PositionOffsetLL44BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-102-1"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

*Name* CnV2xMsg\_PositionOffsetLL44BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.22 CnV2xMsg\_PositionOffsetLL48BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-103-2"></span>Lon

Lat

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure

*Name* CnV2xMsg\_PositionOffsetLL48BType (draft)

**Tags:** atp.Status=draft

**8.7.3.2.23 CnV2xMsg\_PositionOffsetLL64BType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

Lon

Lat

*Name* CnV2xMsg\_PositionOffsetLL64BType (draft)

**Tags:** atp.Status=draft

**LL48BType**

*Elements*

d

c

d

**LL64BType**

*Elements*

*Status:* DRAFT

*Kind* Structure

<span id="page-103-0"></span>**[CP\_SWS\_CnV2xMsg\_02119] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_OffsetLLB24Type](#page-69-2)

*Type* [CnV2xMsg\\_OffsetLLB24Type](#page-69-2)

this structure shall be used according that document.

*Comment* 24-bit value indicating latitude and longitude deviation

*Comment* 24-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-48B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-103-1"></span>**[CP\_SWS\_CnV2xMsg\_02120] Definition of datatype CnV2xMsg\_PositionOffset**

*Comment* 32-bit value indicating latitude and longitude deviation

*Comment* 32-bit value indicating latitude and longitude deviation

*Description* DF\_PositionOffset-LL-64B as defined in CCSA YD/T 3709-2020. Values for data elements within

<span id="page-103-3"></span>5

104 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_LongtitudeType](#page-69-3)

*Type* [CnV2xMsg\\_LatitudeType](#page-70-2)

this structure shall be used according that document.

4

<span id="page-104-0"></span>**[CP\_SWS\_CnV2xMsg\_02121] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_PositionOffsetLL24BType](#page-100-2)

*Type* [CnV2xMsg\\_PositionOffsetLL28BType](#page-100-3)

*Type* [CnV2xMsg\\_PositionOffsetLL32BType](#page-101-2)

*Type* [CnV2xMsg\\_PositionOffsetLL36BType](#page-101-3)

*Type* [CnV2xMsg\\_PositionOffsetLL44BType](#page-102-1)

*Type* [CnV2xMsg\\_PositionOffsetLL48BType](#page-103-2)

*Type* [CnV2xMsg\\_PositionOffsetLL64BType](#page-103-3)

*Description* DF\_PositionOffsetLL as defined in CCSA YD/T 3709-2020. Values for data elements within this

105 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

structure shall be used according that document.

*Comment* 12-bit value indicating latitude and longitude deviation

*Comment* 14-bit value indicating latitude and longitude deviation

*Comment* 16-bit value indicating latitude and longitude deviation

*Comment* 18-bit value indicating latitude and longitude deviation

*Comment* 22-bit value indicating latitude and longitude deviation

*Comment* 24-bit value indicating latitude and longitude deviation

*Comment* 32-bit value indicating latitude and longitude deviation **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Union

**8.7.3.2.24 CnV2xMsg\_PositionOffsetLLType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionOffsetLLType (draft)

<span id="page-104-1"></span>PositonLL24B

PositionLL28B

PositionLL32B

PositionLL36B

PositionLL44B

PositionLL48B

PositionLL64B

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

c

**LLType**

*Elements*

d

c

**8.7.3.2.25 CnV2xMsg\_VertcalOffsetType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VerticalOffsetType (draft)

<span id="page-105-1"></span>VerOffsetB07

VerOffsetB08

VerOffsetB09

VerOffsetB10

VerOffsetB11

VerOffsetB12

*Available via* Rte\_CnV2xMsg\_Type.h

**Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Union

**Type**

*Elements*

d

c

<span id="page-105-0"></span>**[CP\_SWS\_CnV2xMsg\_02122] Definition of datatype CnV2xMsg\_VerticalOffset**

*Type* [CnV2xMsg\\_VerOffsetB07Type](#page-70-3) *Comment* 7-bit value indicating vertical deviation

*Type* [CnV2xMsg\\_VerOffsetB08Type](#page-71-2) *Comment* 8-bit value indicating vertical deviation

*Type* [CnV2xMsg\\_VerOffsetB09Type](#page-71-3) *Comment* 9-bit value indicating vertical deviation

*Type* [CnV2xMsg\\_VerOffsetB10Type](#page-72-2)

*Type* [CnV2xMsg\\_VerOffsetB11Type](#page-72-3)

*Type* [CnV2xMsg\\_VerOffsetB12Type](#page-73-2)

structure shall be used according that document.

*Comment* 10-bit value indicating vertical deviation

*Comment* 11-bit value indicating vertical deviation

*Comment* 12-bit value indicating vertical deviation *Description* DF\_VerticalOffset as defined in CCSA YD/T 3709-2020. Values for data elements within this

106 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.2.26 CnV2xMsg\_PositionOffsetLLVType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionOffsetLLVType (draft)

PositionOffsetLL

VerticalOffset

VerticalOffsetTypeIndicator *Type* uint8

**Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

PositionOffsetLLTypeIndicator *Type* uint8

Presence

**LLVType**

*Elements*

d

c

*Status:* DRAFT

*Kind* Structure

<span id="page-106-0"></span>**[CP\_SWS\_CnV2xMsg\_02123] Definition of datatype CnV2xMsg\_PositionOffset**

*Type* [CnV2xMsg\\_PositionOffsetLLVPresenceType](#page-107-2)

0x01: PositonLL28B 0x02: PositonLL32B 0x03: PositonLL36B 0x04: PositonLL44B 0x05: PositonLL48B 0x06: PositonLL64B

*Comment* Indicatiing the exact Union type of PositionOffsetLL 0x00: Positon

*Comment* Indicating the exact Union type of VerticalOffset, 0x00: VerOffsetB07,

VerOffsetB11, 0x05: VerOffsetB12

0x01: VerOffsetB08, 0x02: VerOffsetB09, 0x03: VerOffsetB10, 0x04:

*Comment* Mark optional childs present or not

<span id="page-106-1"></span>LL24B

*Type* [CnV2xMsg\\_PositionOffsetLLType](#page-104-1)

*Type* [CnV2xMsg\\_VerticalOffsetType](#page-105-1) *Comment* Indicating vertical deviation

structure shall be used according that document.

*Comment* Indicating latitude and longitude deviation

*Description* DF\_PositionOffsetLLV as defined in CCSA YD/T 3709-2020. Values for data elements within this

107 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-107-2"></span>present

**8.7.3.2.27 CnV2xMsg\_PositionOffsetLLVPresenceType**

**LLVPresenceType**

*Kind* Bitfield *Derived from* uint8

**PathPredictionType**

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

d

c

d

c

*Elements*

*Status:* DRAFT

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.28 CnV2xMsg\_PathPredictionType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PathPredictionType (draft)

<span id="page-107-3"></span>radiusOfCurve

Confidence

*Type* uint16

*Type* uint8

**Tags:** atp.Status=draft

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionOffsetLLVPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PositionOffsetLLVType **Tags:** atp.Status=draft

*Elements Kind Name Mask Description*

<span id="page-107-0"></span>**[CP\_SWS\_CnV2xMsg\_02124] Definition of datatype CnV2xMsg\_PositionOffset**

<span id="page-107-1"></span>**[CP\_SWS\_CnV2xMsg\_02125] Definition of ImplementationDataType CnV2xMsg\_**

*Comment* Radius of curvature, Unit is 0.1m Range: 0..65535

*Description* DF\_PathPrediction as defined in CCSA YD/T 3709-2020. Values for data elements within this

108 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

structure shall be used according that document.

*Comment* Confidence of path prediction, LSB units of 0.5 percent. Range: 0..200

bit VerticalOffset 0x01 Bit 0 (LSB): Optional child

**8.7.3.2.29 CnV2xMsg\_VehicleEmergencyExtensionsType**

**VehicleEmergencyExtensionsType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-108-3"></span>Presence

ResponseType

SirenInUse

LightbarInUse

**VehicleEmergencyExtensionsPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleEmergencyExtensionsPresenceType (draft)

**Tags:** atp.Status=draft

*Name* CnV2xMsg\_VehicleEmergencyExtensionsType (draft)

*Status:* DRAFT

*Kind* Structure

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

d

c

d

*Elements*

<span id="page-108-0"></span>**[CP\_SWS\_CnV2xMsg\_02126] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_VehicleEmergencyExtensionsPresenceType](#page-108-2)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_ResponseTypeType](#page-73-3)

*Type* [CnV2xMsg\\_SirenInUseType](#page-74-1)

*Type* [CnV2xMsg\\_LightbarInUseType](#page-75-1)

within this structure shall be used according that document.

**8.7.3.2.30 CnV2xMsg\_VehicleEmergencyExtensionsPresenceType**

*Elements Kind Name Mask Description*

*Description* DF\_VehicleEmergencyExtensions as defined in CCSA YD/T 3709-2020. Values for data elements

<span id="page-108-1"></span>**[CP\_SWS\_CnV2xMsg\_02143] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-108-2"></span>5

109 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Response type

*Comment* Siren status

*Comment* Light bar status

present

4

<span id="page-109-0"></span>**[CP\_SWS\_CnV2xMsg\_02129] Definition of datatype CnV2xMsg\_PathHistory**

*Type* [CnV2xMsg\\_PathHistoryPointPresenceType](#page-110-1)

*Comment* Indicate time offset of reference time point, LSB units of of 10 mSec.

greater, a value of 65535 to be unavailable

*Comment* Indicate vehicle tspeed, Units of 0.02 m/s. Range: 0..8191; The value 8191 indicates that speed is unavailable

Range: 1..65535 ; A value of 65534 to be used for 655.34 seconds or

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PositionOffsetLLVType](#page-106-1) *Comment* Indicate vehicle 3D position offset

*Type* [CnV2xMsg\\_PositionConfidenceSetType](#page-90-1) *Comment* Indicate confidence of Vehicle position

5

110 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Description* Presence flags for CnV2xMsg\_VehicleEmergencyExtensionsType

**Tags:** atp.Status=draft

**8.7.3.2.31 CnV2xMsg\_PathHistoryPointType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PathHistoryPointType (draft)

PositionOffsetLLV

*Type* uint16

*Type* uint16

*Type* uint8

PositonConfidenceSet

CroseHeading

Presence

TimeOffset

Speed

*Variation* –

c

d

**PointType**

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

*Status:* DRAFT

*Kind* Structure

bit ResponseType 0x04 Bit 2: Optional child present bit SirenInUse 0x02 Bit 1: Optional child present bit LightBarInUse 0x01 Bit 0 (LSB): Optional child

4

*Description* DF\_PathHistoryPoint as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-110-0"></span>**[CP\_SWS\_CnV2xMsg\_02130] Definition of datatype CnV2xMsg\_PathHistory**

111 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit PositonConfidenceSet 0x01 Bit 0 (LSB): Optional child

<span id="page-110-1"></span>present

structure shall be used according that document.

**Tags:** atp.Status=draft

**8.7.3.2.32 CnV2xMsg\_PathHistoryPointPresenceType**

*Available via* Rte\_CnV2xMsg\_Type.h

**PointPresenceType**

*Kind* Bitfield *Derived from* uint8

*Status:* DRAFT

*Available via* Rte\_CnV2xMsg\_Type.h

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PathHistoryPointPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PathHistoryPointType **Tags:** atp.Status=draft

*Elements Kind Name Mask Description*

c

d

c

*Comment* Indicate vehicle heading, LSB is in units of 1.5 degrees. Range:

0..240; the value 240 shall be used for unavailable

**8.7.3.2.33 CnV2xMsg\_PathHistoryPointListType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-111-2"></span>Count

*Name* CnV2xMsg\_PathHistoryPointListType (draft)

PositionOffsetLLV

*Type* uint8

*Size* 23

**Tags:** atp.Status=draft

**PathHistoryPointListType** *Status:* DRAFT

*Kind* Structure

*Variation* –

**PathHistoryType**

*Status:* DRAFT

*Kind* Structure

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.34 CnV2xMsg\_PathHistoryType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PathHistoryType (draft)

Presence

GNSSStatus

InitialPositionFullVector

d

c

d

*Elements*

*Elements*

<span id="page-111-0"></span>**[CP\_SWS\_CnV2xMsg\_02131] Definition of ImplementationDataType CnV2xMsg\_**

*Comment* Number of valid elements within array.

*Comment* Indicate vehicle 3D position offset *Description* DF\_PathHistoryPointList as defined in CCSA YD/T 3709-2020. Values for data elements within

this structure shall be used according that document.

*Type* Array of [CnV2xMsg\\_PathHistoryPointListType](#page-111-2)

<span id="page-111-1"></span>**[CP\_SWS\_CnV2xMsg\_02132] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_PathHistoryPresenceType](#page-112-1) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_FullPositionVectorType](#page-113-1) *Comment* Indicate initial vehicle position vecor

<span id="page-111-3"></span>5

112 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

4

*Type* [CnV2xMsg\\_GNSSStatusType](#page-65-1)

*Type* [CnV2xMsg\\_PathHistoryPointListType](#page-111-2) *Comment* Indicate path history points list *Description* DF\_PathHistory as defined in CCSA YD/T 3709-2020. Values for data elements within this

<span id="page-112-0"></span>**[CP\_SWS\_CnV2xMsg\_02133] Definition of ImplementationDataType CnV2xMsg\_**

*Kind Name Mask Description*

113 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit InitialPositionFullVector 0x02 Bit 1: Optional child present

<span id="page-112-1"></span>present

bit GNSSStatus 0x01 Bit 0 (LSB): Optional child

*Comment* Indicate time offset

structure shall be used according that document.

CrumbData

*Variation* –

**PathHistoryPresenceType** *Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

c

d

c

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**Tags:** atp.Status=draft

**8.7.3.2.35 CnV2xMsg\_PathHistoryPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PathHistoryPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_PathHistoryType **Tags:** atp.Status=draft

**8.7.3.2.36 CnV2xMsg\_FullPositionVectorType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_FullPositionVectorType (draft)

<span id="page-113-1"></span>Presence

Positon3D

Heading

Speed

TransmissionState

*Type* uint16

*Type* uint16

PositionConfidenceSet

TimeConfidence

MotionConfidenceSet

**Tags:** atp.Status=draft

*Variation* –

c

*Available via* Rte\_CnV2xMsg\_Type.h

**FullPositionVectorType**

*Kind* Structure

d

*Elements*

*Status:* DRAFT

<span id="page-113-0"></span>**[CP\_SWS\_CnV2xMsg\_02127] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_FullPositionVectorPresenceType](#page-114-2)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_TransmissionStateType](#page-62-3) *Comment* Indicate vehicle transmission state

*Type* [CnV2xMsg\\_PositionConfidenceSetType](#page-90-1) *Comment* Indicate vehicle position confidence

*Type* [CnV2xMsg\\_TimeConfidenceType](#page-63-1)

*Type* [CnV2xMsg\\_MotionConfidenceSetType](#page-91-3)

114 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate vehicle Motion confidence *Description* DF\_FullPositionVector as defined in CCSA YD/T 3709-2020. Values for data elements within this

*Comment* Indicate time confidence

structure shall be used according that document.

*Type* [CnV2xMsg\\_Position3DType](#page-88-2) *Comment* Indicate vehicle 3D position

*Comment* Indicate vehicle heading

*Comment* Indicate vehicle speed

<span id="page-114-2"></span>present

**8.7.3.2.37 CnV2xMsg\_FullPositionVectorPresenceType**

**FullPositionVectorPresenceType** *Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**VehicleSafetyExtensionsType** *Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-114-3"></span>Presence

*Name* CnV2xMsg\_VehicleSafetyExtensionsType (draft)

VehicleEventFlags

d

c

d

*Elements*

*Elements*

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_FullPositionVectorPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_FullPositionVectorType **Tags:** atp.Status=draft

**8.7.3.2.38 CnV2xMsg\_VehicleSafetyExtensionsType**

<span id="page-114-0"></span>**[CP\_SWS\_CnV2xMsg\_02128] Definition of ImplementationDataType CnV2xMsg\_**

*Kind Name Mask Description*

<span id="page-114-1"></span>**[CP\_SWS\_CnV2xMsg\_02134] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_VehicleSafetyExtensionsPresenceType](#page-115-1)

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_VehicleEventFlagsType](#page-76-1) 5

115 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit DDataTime 0x40 Bit 3: Optional child present bit Heading 0x20 Bit 5:Optional child present bit TransmissionState 0x10 Bit 4:Optional child present bit Speed 0x08 Bit 3:Optional child present bit PositionConfidenceSet 0x04 Bit 2: Optional child present bit TimeConfidence 0x02 Bit 1: Optional child present

bit MotionConfidenceSet 0x01 Bit 0 (LSB): Optional child

4

*Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PathHistoryType](#page-111-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_PathPredictionType](#page-107-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_ExteriorLightsType](#page-77-3) *Comment* Mark optional childs present or not *Description* DF\_VehicleSafetyExtensions as defined in CCSA YD/T 3709-2020. Values for data elements within this structure shall be used according that document.

PathHistory

PathPrediction

ExteriorLights

*Variation* –

c

d

c

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

**VehicleSafetyExtensionsPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_VehicleSafetyExtensionsPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_VehicleSafetyExtensionsType

**Tags:** atp.Status=draft

*Status:* DRAFT

*Kind* Bitfield *Derived from* uint8

*Variation* –

*Available via* Rte\_CnV2xMsg\_Type.h

**Tags:** atp.Status=draft

**8.7.3.2.39 CnV2xMsg\_VehicleSafetyExtensionsPresenceType**

<span id="page-115-0"></span>**[CP\_SWS\_CnV2xMsg\_02135] Definition of ImplementationDataType CnV2xMsg\_**

*Kind Name Mask Description*

116 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

bit VehicleEventFlags 0x04 Bit 2: Optional child present bit PathPrediction 0x02 Bit 1: Optional child present

bit ExteriorLights 0x01 Bit 0 (LSB): Optional child

<span id="page-115-1"></span>present

<span id="page-116-0"></span>**[CP\_SWS\_CnV2xMsg\_02136] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_BsmPresenceType](#page-118-3) *Comment* Mark optional childs present or not

*Type* [CnV2xMsg\\_VehicleIDType](#page-79-3)

*Type* [CnV2xMsg\\_TimeConfidenceType](#page-63-1)

*Type* [CnV2xMsg\\_PositionAccuracyType](#page-89-3) *Comment* Accuracy for GNSS system

*Comment* Realtime position confidence

*Type* [CnV2xMsg\\_PositonConfidenceSetType](#page-120-1)

*Type* [CnV2xMsg\\_TransmissionStateType](#page-62-3) *Comment* Indicate vehicle transmission state

5

117 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate time confidence

*Type* [CnV2xMsg\\_Position3DType](#page-88-2) *Comment* Indicate vehicle 3D position

goes back to 0

indicate invalid value

*Comment* Msg count, Range: 0..127; After the number reaches 127, the next one

*Comment* Indicate milliseconds in a minute, Range: 0..65535; a value =6000

*Comment* Indicate vehicle speed, Units of 0.02 m/s, Range: 0..8191; The value 8191 indicates that speed is unavailable

**8.7.3.2.40 CnV2xMsg\_BsmType**

*Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

<span id="page-116-1"></span>Presence

MsgCount

DSecond

TimeConfidence

PositionAccuracy

PositionConfidenceSet

TransmissionState

*Type* uint16

Speed

Heading

Position3D

Id

*Type* uint8

*Comment* Vehicle ID

*Type* uint16

*Name* CnV2xMsg\_BsmType (draft)

**BsmType**

*Elements*

d

Range: -126..127; A range of 189 to +189 degrees, +127 to be used

4

for unavailable

*Type* [CnV2xMsg\\_MotionConfidenceSetType](#page-91-3) *Comment* Indicate vehicle Motion confidence

*Type* [CnV2xMsg\\_AccelerationSet4WayType](#page-93-1)

*Type* [CnV2xMsg\\_BrakeSystemStatusType](#page-94-1) *Comment* Indicate vehicle brake system status

*Type* [CnV2xMsg\\_VehicleClassificationType](#page-97-3)

*Type* [CnV2xMsg\\_VehicleSafetyExtensionsType](#page-114-3) *Comment* Vehicle safety auxiliary information

*Type* [CnV2xMsg\\_VehicleEmergencyExtensionsType](#page-108-3) *Comment* Auxiliary information for emergency vehicles *Description* BSM frame as defined in CCSA YD/T 3709-2020. Values for data elements within this structure

118 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate 4 way acceleration

*Type* [CnV2xMsg\\_VehicleSizeType](#page-95-3)

*Comment* Indicate vehicle size

*Comment* Indicate vehicle types

*Comment* Indicate vehicle heading, LSB of 0.0125 degrees Range: 0..28800

*Comment* Absolute accuracy of steering wheelAngle value, Units of 1.5 degrees.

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

c

*Available via* Rte\_CnV2xMsg\_Type.h

VehicleEmergencyExtensions

shall be used according that document.

VehicleSize

present

**8.7.3.2.41 CnV2xMsg\_BsmPresenceType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_BsmPresenceType (draft)

*Description* Presence flags for CnV2xMsg\_BsmType **Tags:** atp.Status=draft

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.42 CnV2xMsg\_BsmRootType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_BsmRootType (draft)

<span id="page-118-2"></span>Bsm

TransactionID

RxParams

*Status:* DRAFT

*Kind* Structure

**BsmPresenceType**

*Kind* Bitfield *Derived from* uint8

*Variation* –

**BsmRootType**

d

c

d

*Elements*

*Elements*

*Status:* DRAFT

<span id="page-118-0"></span>**[CP\_SWS\_CnV2xMsg\_02137] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-118-3"></span>*Kind Name Mask Description*

<span id="page-118-1"></span>**[CP\_SWS\_CnV2xMsg\_02138] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_BsmType](#page-116-1) *Comment* Structure of the BSM data

*Comment* TransactionId for received BSM

*Comment* Rx parameters of the received BSM packet 5

119 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Type* [CnV2xMsg\\_RxParamsType](#page-32-5)

*Type* uint32

bit TimeConfidence 0x04 Bit 2: Optional child present bit MotionConfidenceSet 0x02 Bit 1: Optional child present

bit VehicleEmergencyExtesnsions 0x01 Bit 0 (LSB): Optional child

4

<span id="page-119-0"></span>**[CP\_SWS\_CnV2xMsg\_02139] Definition of ImplementationDataType CnV2xMsg\_**

*Type* [CnV2xMsg\\_Position3DType](#page-88-2)

*Type* [CnV2xMsg\\_PositionAccuracyType](#page-89-3) *Comment* Accuracy for GNSS system

*Comment* Heading [0.0125 degree] Range: 0..28800

*Comment* Speed [0.02 m/s] Range: 0..8192

*Comment* Indicates that position3Dis valid

*Description* Position and time related information as defined within CCSA YD/T 3709-2020

*Comment* Indicates that PositionAccuracy is valid

5

120 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Comment* Indicate 3D position

*Comment* Timestamp [1 ms]

*Type* uint32

*Type* uint16

*Type* uint16

*Type* boolean

*Type* boolean

*Description* BSM root message structure delivered to Applications **Tags:** atp.Status=draft

**8.7.3.2.43 CnV2xMsg\_PositionAndTimeType**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_PositionAndTimeType (draft)

<span id="page-119-1"></span>Position3D

Timestamp

Heading

Speed

Position3DValid

PositionAccuracyValid

**Tags:** atp.Status=draft

PositionAccuracy

*Variation* –

**PositionAndTimeType**

*Kind* Structure

*Variation* –

*Status:* DRAFT

c

d

*Elements*

*Available via* Rte\_CnV2xMsg\_Type.h

4

<span id="page-120-3"></span>**[CP\_SWS\_CnV2xMsg\_91005] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-120-2"></span>**[CP\_SWS\_CnV2xMsg\_91003] Definition of ImplementationDataType CnV2xMsg\_**

121 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.44 CnV2xMsg\_MapRootType**

*Name* CnV2xMsg\_MapRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-120-0"></span>**Tags:** atp.Status=draft

**8.7.3.2.45 CnV2xMsg\_PositonConfidenceSetType**

*Name* CnV2xMsg\_PositonConfidenceSetType (draft)

<span id="page-120-1"></span>**Tags:** atp.Status=draft

*Kind* Structure *Description* –

**PositonConfidenceSetType**

*Kind* Structure *Description* –

*Available via* Rte\_CnV2xMsg\_Type.h

*Variation* –

*Status:* DRAFT

*Variation* –

c

d

c

d

c

**MapRootType** *Status:* DRAFT

<span id="page-121-2"></span>**[CP\_SWS\_CnV2xMsg\_91000] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-121-3"></span>**[CP\_SWS\_CnV2xMsg\_91001] Definition of ImplementationDataType CnV2xMsg\_**

122 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.2.46 CnV2xMsg\_RsiRootType**

*Name* CnV2xMsg\_RsiRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

**8.7.3.2.47 CnV2xMsg\_RsmRootType**

*Name* CnV2xMsg\_RsmRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-121-1"></span>**Tags:** atp.Status=draft

*Kind* Structure *Description* –

*Variation* –

<span id="page-121-0"></span>**Tags:** atp.Status=draft

**RsiRootType**

d

c

d

c

*Status:* DRAFT

*Kind* Structure *Description* –

*Variation* –

**RsmRootType** *Status:* DRAFT

<span id="page-122-4"></span>**[CP\_SWS\_CnV2xMsg\_91002] Definition of ImplementationDataType CnV2xMsg\_**

<span id="page-122-2"></span>**[CP\_SWS\_CnV2xMsg\_07001] Definition of Port CnV2xMsg\_Vdp required by**

123 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**8.7.3.2.48 CnV2xMsg\_SpatRootType**

*Name* CnV2xMsg\_SpatRootType (draft)

*Available via* Rte\_CnV2xMsg\_Type.h

<span id="page-122-1"></span>**8.7.4.1 CnV2xMsg\_CnV2xMsg\_Vdp**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Kind* RequiredPort *Interface* [CnV2xMsgVdp](#page-53-7)

*Description* Port for retrieving data from VDP application **Tags:** atp.Status=draft

<span id="page-122-3"></span>**Tags:** atp.Status=draft

*Kind* Structure *Description* –

*Variation* –

<span id="page-122-0"></span>**8.7.4 Ports**

**module CnV2xMsg**

*Variation* –

*Status:* DRAFT

*Name* CnV2xMsg\_Vdp (draft)

**SpatRootType** *Status:* DRAFT

d

c

d

c

<span id="page-123-0"></span>**8.7.4.2 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationBSM**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationBsm](#page-54-4)

**tionBSM provided by module CnV2xMsg**

<span id="page-123-1"></span>**8.7.4.3 CnV2xMsg\_CnV2xMsg\_Poti**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Kind* ProvidedPort *Interface* [CnV2xMsgPoti](#page-57-5) *Description* Service port for exchange of Postion and Time info. **Tags:** atp.Status=draft

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_CnV2xApplRxIndicationBSM (draft)

*Description* Port for delivering received BSMs to application layer **Tags:** atp.Status=draft

*Status:* DRAFT

*Variation* –

**module CnV2xMsg**

*Variation* –

*Status:* DRAFT

*Name* CnV2xMsg\_Poti (draft)

d

c

d

c

<span id="page-123-2"></span>**[CP\_SWS\_CnV2xMsg\_07002] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

<span id="page-123-3"></span>**[CP\_SWS\_CnV2xMsg\_07003] Definition of Port CnV2xMsg\_Poti provided by**

124 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-124-0"></span>**8.7.4.4 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationRSI**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationRsi](#page-54-5)

<span id="page-124-1"></span>**8.7.4.5 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationRSM**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationRsm](#page-55-5)

**tionRSI provided by module CnV2xMsg**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

**tionRSM provided by module CnV2xMsg**

*Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_CnV2xApplRxIndicationRSM (draft)

*Description* Port for delivering received RSMs to application layer **Tags:** atp.Status=draft

*Status:* DRAFT

*Variation* –

*Name* CnV2xMsg\_CnV2xApplRxIndicationRSI (draft)

*Description* Port for delivering received RSIs to application layer **Tags:** atp.Status=draft

*Status:* DRAFT

*Variation* –

d

c

d

c

<span id="page-124-2"></span>**[CP\_SWS\_CnV2xMsg\_07004] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

<span id="page-124-3"></span>**[CP\_SWS\_CnV2xMsg\_07005] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

125 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-125-0"></span>**8.7.4.6 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationSPAT**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationSpat](#page-56-4)

<span id="page-125-1"></span>**8.7.4.7 CnV2xMsg\_CnV2xMsg\_Cnv2xApplRxIndicationMAP**

*Kind* ProvidedPort *Interface* [CnV2xApplRxIndicationMap](#page-56-5)

**tionSPAT provided by module CnV2xMsg** *Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_CnV2xApplRxIndicationSPAT

**tionMAP provided by module CnV2xMsg** *Upstream requirements:* [CP\\_SRS\\_CnV2X\\_00501](#page-14-1)

*Name* CnV2xMsg\_CnV2xApplRxIndicationMAP

*Description* Port for delivering received MAPs to application layer

*Description* Port for delivering received SPATs to application layer

d

c

d

c

*Variation* –

*Variation* –

<span id="page-125-2"></span>**[CP\_SWS\_CnV2xMsg\_07006] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

<span id="page-125-3"></span>**[CP\_SWS\_CnV2xMsg\_07007] Definition of Port CnV2xMsg\_CnV2xApplRxIndica-**

126 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Figure 9.1: Time Initialization**

127 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-126-0"></span>**9 Sequence diagrams**

<span id="page-126-1"></span>**9.1 time Initialization**

**Figure 9.2: Position and Time Update**

128 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-127-0"></span>**9.2 Position and Time Update**

<span id="page-128-0"></span>**9.3 BSM Generation and Transmission**

**Figure 9.3: BSM Generation and Transmission**

129 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Figure 9.4: BSM Reception**

**Figure 9.5: RSI Reception**

130 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-129-0"></span>**9.4 BSM Reception**

<span id="page-129-1"></span>**9.5 RSI Reception**

**Figure 9.6: RSM Reception**

131 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-130-0"></span>**9.6 RSM Reception**

**Figure 9.7: SPAT Reception**

**Figure 9.8: MAP Reception**

132 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-131-0"></span>**9.7 SPAT Reception**

<span id="page-131-1"></span>**9.8 MAP Reception**

**Figure 9.9: Update Pseudonym**

133 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-132-0"></span>**9.9 Update Pseudonym**

<span id="page-133-0"></span>**9.10 Messages Reception via V2xDM**

V2X messages reception via V2xDM please refer to [\[8\]](#page-10-10) chapter 9.3.

134 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-134-0"></span>**10 Configuration specification**

<span id="page-134-2"></span>**10.1.1 Variants**

<span id="page-134-3"></span>**10.1.2 CnV2xMsg**

*Status:* DRAFT

**Included Containers**

d

c

<span id="page-134-4"></span>**[SWS\_CnV2xMsg\_08001]**

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-17-9)

**Module Name** CnV2xMsg

**Post-Build Variant Support** false

<span id="page-134-1"></span>**10.1 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-18-0) and Chapter [8.](#page-32-0)

dThe CnV2xMsg module only supports VARIANT-PRE-COMPILEc

**[ECUC\_CnV2xMsg\_00001] Definition of EcucModuleDef CnV2xMsg**

[CnV2xMsgConfig](#page-145-1) 1 This container contains the configuration parameters of the BSW

[CnV2xMsgGeneral](#page-135-1) 1 This container contains the general configuration parameters of

135 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-134-5"></span>module CnV2xMsg. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

the AUTOSAR CnV2xMsg module.

**Description** Configuration of the CnV2xMsg module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

The following chapters summarize all configuration parameters. The detailed meanings

**[ECUC\_CnV2xMsg\_00002] Definition of EcucParamConfContainerDef CnV2xMsg**

**Description** This container contains the general configuration parameters of the AUTOSAR CnV2x

<span id="page-135-0"></span>**10.1.3 CnV2xMsgGeneral**

**Container Name** CnV2xMsgGeneral **Parent Container** [CnV2xMsg](#page-134-5)

<span id="page-135-1"></span>Msg module.

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[CnV2xMsgBsmBsMainFunction](#page-136-0) 1 [\[ECUC\\_CnV2xMsg\\_00003\]](#page-136-1) [Cnv2xMsgCRsiSMainFunction](#page-136-2) 1 [\[ECUC\\_CnV2xMsg\\_00007\]](#page-136-3) [CnV2xMsgDevErrorDetect](#page-137-0) 1 [\[ECUC\\_CnV2xMsg\\_00004\]](#page-137-1) [CnV2xMsgMapSMainFunction](#page-137-2) 1 [\[ECUC\\_CnV2xMsg\\_00010\]](#page-137-3) [CnV2xMsgMgtMainFunction](#page-138-0) 1 [\[ECUC\\_CnV2xMsg\\_00006\]](#page-138-1) [CnV2xMsgRsmSMainFunction](#page-138-2) 1 [\[ECUC\\_CnV2xMsg\\_00008\]](#page-138-3) [CnV2xMsgSpatSMainFunction](#page-139-0) 1 [\[ECUC\\_CnV2xMsg\\_00009\]](#page-139-1) [CnV2xMsgVehicleClass](#page-139-2) 1 [\[ECUC\\_CnV2xMsg\\_00011\]](#page-139-3) [CnV2xMsgVersionInfoApi](#page-140-0) 1 [\[ECUC\\_CnV2xMsg\\_00005\]](#page-140-1) [CnV2xMsgvMaxCurveRadius](#page-141-0) 1 [\[ECUC\\_CnV2xMsg\\_00017\]](#page-141-1) [CnV2xMsgvMaxPHistDistance](#page-141-2) 1 [\[ECUC\\_CnV2xMsg\\_00013\]](#page-141-3) [CnV2xMsgvMaxPHistPoints](#page-142-0) 1 [\[ECUC\\_CnV2xMsg\\_00015\]](#page-142-1) [CnV2xMsgvMinCurveRadius](#page-142-2) 1 [\[ECUC\\_CnV2xMsg\\_00016\]](#page-142-3) [CnV2xMsgvMinPHistDistance](#page-143-0) 1 [\[ECUC\\_CnV2xMsg\\_00012\]](#page-143-1) [CnV2xMsgvPathPerpendicularDist](#page-143-2) 1 [\[ECUC\\_CnV2xMsg\\_00014\]](#page-143-3) [CnV2xMsgvPPredRadiusError](#page-144-0) 1 [\[ECUC\\_CnV2xMsg\\_00018\]](#page-144-1) [CnV2xMsgvPPredTransitionTime](#page-144-2) 1 [\[ECUC\\_CnV2xMsg\\_00019\]](#page-144-3) [CnV2xMsgvStationarySpeedThresh](#page-145-2) 1 [\[ECUC\\_CnV2xMsg\\_00020\]](#page-145-3)

136 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**General**

d

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-136-1"></span>**[ECUC\_CnV2xMsg\_00003] Definition of EcucFloatParamDef CnV2xMsgBsmBs**

**Pre-compile time** X All Variants

**Description** This parameter defines the schedule period of CnV2xMsg\_BsmBs\_Main

**Link time** –

**Post-build time** –

<span id="page-136-3"></span>**[ECUC\_CnV2xMsg\_00007] Definition of EcucFloatParamDef Cnv2xMsgCRsi**

**Description** This parameter defines the schedule period of CnV2xMsg\_RsiS\_MainFunction.Unit:[s]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

137 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-136-2"></span>**Tags:** atp.Status=draft

<span id="page-136-0"></span>Function.Unit:[s] **Tags:** atp.Status=draft

**MainFunction** *Status:* DRAFT

**Parameter Name** CnV2xMsgBsmBsMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**SMainFunction** *Status:* DRAFT

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** Cnv2xMsgCRsiSMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-137-1"></span>**[ECUC\_CnV2xMsg\_00004] Definition of EcucBooleanParamDef CnV2xMsgDev**

**Description** Switches the Default Error Tracer (Det) detection and notification ON or OFF. - true: enabled (ON) - false: disabled (OFF)

**Link time** –

**Post-build time** –

<span id="page-137-3"></span>**[ECUC\_CnV2xMsg\_00010] Definition of EcucFloatParamDef CnV2xMsgMap**

**Description** This parameter defines the schedule period of CnV2xMsg\_MapS\_MainFunction.Unit:[s]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

138 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-137-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

<span id="page-137-0"></span>**Tags:** atp.Status=draft

**ErrorDetect**

d

c

d

c

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**SMainFunction** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMsgDevErrorDetect **Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucBooleanParamDef

**Parameter Name** CnV2xMsgMapSMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-138-1"></span>**[ECUC\_CnV2xMsg\_00006] Definition of EcucFloatParamDef CnV2xMsgMgtMain**

**Description** This parameter defines the schedule period of CnV2xMsg\_Mgt\_MainFunction.Unit:[s]

**Link time** –

**Post-build time** –

**Description** This parameter defines the schedule period of CnV2xMsg\_RsmS\_Main

**Link time** –

**Post-build time** –

139 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-138-2"></span>Function.Unit:[s] **Tags:** atp.Status=draft

<span id="page-138-3"></span>**[ECUC\_CnV2xMsg\_00008] Definition of EcucFloatParamDef CnV2xMsgRsm**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-138-0"></span>**Tags:** atp.Status=draft

**Function**

d

c

d

c

*Status:* DRAFT

**Parameter Name** CnV2xMsgMgtMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**SMainFunction** *Status:* DRAFT

**Range** ]0 .. 1[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMsgRsmSMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-139-1"></span>**[ECUC\_CnV2xMsg\_00009] Definition of EcucFloatParamDef CnV2xMsgSpat**

**Pre-compile time** X All Variants

**Description** This parameter defines the schedule period of CnV2xMsg\_SpatS\_Main

**Link time** –

**Post-build time** –

<span id="page-139-3"></span>**[ECUC\_CnV2xMsg\_00011] Definition of EcucEnumerationParamDef CnV2xMsg**

**Description** This configuration value defines the Vehicle Class information, Road Side Unit not

CNV2XMSG\_VC\_BUS 50

5

140 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

65

68

63

62

<span id="page-139-2"></span>supported by AUTOSAR. **Tags:** atp.Status=draft

CNV2XMSG\_VC\_EM\_ AMBULANCE

CNV2XMSG\_VC\_EM\_ ENGINEERING

CNV2XMSG\_VC\_EM\_ FIRETRUCK\_HEAVY

CNV2XMSG\_VC\_EM\_ FIRETRUCK\_LIGHT

<span id="page-139-0"></span>Function.Unit:[s] **Tags:** atp.Status=draft

**SMainFunction** *Status:* DRAFT

**Parameter Name** CnV2xMsgSpatSMainFunction

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**VehicleClass**

*Status:* DRAFT

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** 0.1 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMsgVehicleClass **Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucEnumerationParamDef

d

c

d

**Range**

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

<span id="page-140-2"></span>**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

67

66

20

25

4

CNV2XMSG\_VC\_EM\_NURSING 64

CNV2XMSG\_VC\_EM\_POLICE\_

CNV2XMSG\_VC\_EM\_POLICE\_

CNV2XMSG\_VC\_GOODS\_

CNV2XMSG\_VC\_GOODS\_

CNV2XMSG\_VC\_PASSENGER 10

CNV2XMSG\_VC\_SPECIAL 1

CNV2XMSG\_VC\_UNKNOWN 0

**Link time** –

**Post-build time** –

<span id="page-140-1"></span>**[ECUC\_CnV2xMsg\_00005] Definition of EcucBooleanParamDef CnV2xMsgVer-**

**Description** Enable/disables the API for reading the version information of the CnV2xMsg Module. true: enabled (ON) - false: disabled (OFF)

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

141 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-140-0"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

HEAVY

LIGHT

LIGHT

**Default value** [CNV2XMSG\\_VC\\_UNKNOWN](#page-140-2)

**Parameter Name** CnV2xMsgVersionInfoApi **Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucBooleanParamDef

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

d

c

**sionInfoApi**

*Status:* DRAFT

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

SEMITRAILER

<span id="page-141-1"></span>**[ECUC\_CnV2xMsg\_00017] Definition of EcucIntegerParamDef CnV2xMsgvMax**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-141-3"></span>**[ECUC\_CnV2xMsg\_00013] Definition of EcucIntegerParamDef CnV2xMsgvMax**

**Description** The Maximum distance between the first and last path history point along the vehicle

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

142 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**CurveRadius**

d

c

d

c

*Status:* DRAFT

**Parameter Name** CnV2xMsgvMaxCurveRadius

**Description** The maximum Curve Radius

**Parameter Name** CnV2xMsgvMaxPHistDistance

<span id="page-141-2"></span>path), Unit:[m]

**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 300 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-141-0"></span>**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 2500 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**PHistDistance** *Status:* DRAFT

<span id="page-142-1"></span>**[ECUC\_CnV2xMsg\_00015] Definition of EcucIntegerParamDef CnV2xMsgvMax**

<span id="page-142-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-142-3"></span>**[ECUC\_CnV2xMsg\_00016] Definition of EcucIntegerParamDef CnV2xMsgvMin**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

143 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**PHistPoints**

d

c

d

c

*Status:* DRAFT

**Parameter Name** CnV2xMsgvMaxPHistPoints

**Description** Maximum number of path history points in a BSM packet **Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 15 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMsgvMinCurveRadius

**Description** The minimum Curve Radius

<span id="page-142-2"></span>**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 100 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**CurveRadius**

*Status:* DRAFT

<span id="page-143-1"></span>**[ECUC\_CnV2xMsg\_00012] Definition of EcucIntegerParamDef CnV2xMsgvMin**

**Description** The Minimum distance between the first and last path history point along the vehicle

**Link time** –

**Post-build time** –

<span id="page-143-3"></span>**[ECUC\_CnV2xMsg\_00014] Definition of EcucIntegerParamDef CnV2xMsgvPath**

**Description** The perpendicular distance between any point on the vehicle path and the straight line connecting two adjacent path history points, unit:[m]

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

144 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-143-2"></span>**Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**PHistDistance** *Status:* DRAFT

**Parameter Name** CnV2xMsgvMinPHistDistance

<span id="page-143-0"></span>path), Unit:[m]

**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 200 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMsgvPathPerpendicularDist

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 200 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**PerpendicularDist** *Status:* DRAFT

d

c

d

c

<span id="page-144-1"></span>**[ECUC\_CnV2xMsg\_00018] Definition of EcucIntegerParamDef CnV2xMsgvPPred**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-144-3"></span>**[ECUC\_CnV2xMsg\_00019] Definition of EcucFloatParamDef CnV2xMsgvPPred**

**Description** The transition time from a constant radius of curvature (R1) to a new constant radius of

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

145 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-144-2"></span>curvature (R2), unit: [s] **Tags:** atp.Status=draft

**RadiusError**

d

c

d

c

*Status:* DRAFT

**Parameter Name** CnV2xMsgvPPredRadiusError

**Description** The error from the actual radius, Unit:[%]

<span id="page-144-0"></span>**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**TransitionTime** *Status:* DRAFT

**Range** 0 .. 100 **Default value** 2 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CnV2xMsgvPPredTransitionTime

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucFloatParamDef **Range** [-INF .. INF]

**Multiplicity** 1

**Default value** 4 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-145-3"></span>**[ECUC\_CnV2xMsg\_00020] Definition of EcucIntegerParamDef CnV2xMsgvSta-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_CnV2xMsg\_00022] Definition of EcucParamConfContainerDef CnV2xMsg**

**Description** This container contains the configuration parameters of the BSW module CnV2xMsg.

[CnV2xMsgV2xDmServiceConfig](#page-146-1) 1 [\[ECUC\\_CnV2xMsg\\_00021\]](#page-146-2)

[CnV2xMsgDmMsgConfig](#page-146-3) 1..\* This container contains the configuration of all messages that

146 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

are passed on to the V2x Data Manager.

**Tags:** atp.Status=draft

<span id="page-145-1"></span>**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**tionarySpeedThresh**

**Parameter Name** CnV2xMsgvStationarySpeedThresh

**Description** The threshold of vehicle speed, unit:[m/s]

<span id="page-145-2"></span>**Tags:** atp.Status=draft

**Parent Container** [CnV2xMsgGeneral](#page-135-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Value** false

<span id="page-145-0"></span>**10.1.4 CnV2xMsgConfig**

**Scope / Dependency** scope: local

**Container Name** CnV2xMsgConfig **Parent Container** [CnV2xMsg](#page-134-5)

**Value Configuration Class**

*Status:* DRAFT

d

c

**Config**

d

c

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**Included Containers**

<span id="page-146-2"></span>**[ECUC\_CnV2xMsg\_00021] Definition of EcucBooleanParamDef CnV2xMsgV2x**

**Description** Enable/disables the messages reception service via V2xDm. - true: enabled (ON) -

**Link time** –

**Post-build time** –

**[ECUC\_CnV2xMsg\_00023] Definition of EcucParamConfContainerDef CnV2xMsg**

**Description** This container contains the configuration of all messages that are passed on to the V2x

**Link time** –

**Post-build time** –

[CnV2xMsgDmAid](#page-147-0) 0..\* [\[ECUC\\_CnV2xMsg\\_00025\]](#page-147-1)

147 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-146-1"></span>false: disabled (OFF)

**DmServiceConfig** d

**Value Configuration Class**

**DmMsgConfig** *Status:* DRAFT

c

d

c

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-146-0"></span>**10.1.5 CnV2xMsgDmMsgConfig**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** CnV2xMsgDmMsgConfig **Parent Container** [CnV2xMsgConfig](#page-145-1)

> <span id="page-146-3"></span>Data Manager. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** CnV2xMsgV2xDmServiceConfig

**Parent Container** [CnV2xMsgConfig](#page-145-1)

**Type** EcucBooleanParamDef

<span id="page-147-1"></span>**[ECUC\_CnV2xMsg\_00025] Definition of EcucEnumerationParamDef CnV2xMsg**

**Description** When message is processed by the V2X Data Manager (CnV2xMsgV2xDmService

CNV2XMSG\_AID\_DYNAMIC\_RSI 3622

CNV2XMSG\_AID\_MAP 3618

CNV2XMSG\_AID\_RSM 3623

CNV2XMSG\_AID\_SPAT 3619

CNV2XMSG\_AID\_STATIC\_RSI 3620

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

148 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Tags:** atp.Status=draft

CNV2XMSG\_AID\_ EMERGENCY\_

CNV2XMSG\_AID\_

CNV2XMSG\_AID\_ NONEMERGENCY\_ EVENTTRIGGERED\_BSM

CNV2XMSG\_AID\_

CNV2XMSG\_AID\_ SEMIDYNAMIC\_RSI

CNV2XMSG\_AID\_V2X\_ TERMINAL\_AFTERMARKET

BSM

EVENTTRIGGERED\_BSM

EMERGENCY\_REGULAR\_BSM

NONEMERGENCY\_REGULAR\_

<span id="page-147-0"></span>Config is enabled), this configuration is used to indicate the type of message.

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

**Tags:** atp.Status=draft

**DmAid**

**Range**

d

*Status:* DRAFT

**Parameter Name** CnV2xMsgDmAid **Parent Container** [CnV2xMsgDmMsgConfig](#page-146-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-148-0"></span>**A Not applicable requirements**

149 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

<span id="page-149-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

[\[CP\\_SWS\\_-](#page-50-2) [CnV2xMsg\\_01045\]](#page-50-2)

[\[CP\\_SWS\\_-](#page-85-0) [CnV2xMsg\\_02038\]](#page-85-0)

[\[CP\\_SWS\\_-](#page-89-0) [CnV2xMsg\\_02102\]](#page-89-0)

[\[CP\\_SWS\\_-](#page-93-0) [CnV2xMsg\\_02105\]](#page-93-0)

none

[\[CP\\_SWS\\_-](#page-42-5) [CnV2xMsg\\_01063\]](#page-42-5)

[\[CP\\_SWS\\_-](#page-42-6) [CnV2xMsg\\_01064\]](#page-42-6)

**AUTOSAR Release R23-11**

<span id="page-149-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-149-3"></span>**B.1.2 Changed Specification Items in R24-11**

Type

<span id="page-149-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-149-5"></span>**B.1.4 Added Specification Items in R23-11**

**Number Heading**

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-149-1"></span>**B.1 Traceable item history of this document according to**

Definition of scheduled function CnV2xMsg\_SpatS\_MainFunction

Definition of ImplementationDataType CnV2xMsg\_PositionAccuracyType

Definition of ImplementationDataType CnV2xMsg\_AccelerationSet4Way

Definition of ImplementationDataType CnV2xMsg\_FuelType

**Table B.1: Changed Specification Items in R24-11**

Definition of API function CnV2xMsg\_GetTime32

5

150 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Definition of API function CnV2xMsg\_SetPositionAndTime

4

Definition of datatype CnV2xMsg\_FuelTypeType

Definition of datatype CnV2x\_SecReportType

Definition of datatype CnV2xMsg\_AccelerationSet4WayPresenceType

Definition of ImplementationDataType CnV2xMsg\_RsiRootType

Definition of ImplementationDataType CnV2xMsg\_RsmRootType

Definition of ImplementationDataType CnV2xMsg\_SpatRootType

Definition of ImplementationDataType CnV2xMsg\_MapRootType

**Table B.2: Added Specification Items in R23-11**

151 of 151 Document ID 990: AUTOSAR\_CP\_SWS\_ChineseV2XMessage

Definition of ImplementationDataType CnV2xMsg\_PositonConfidenceSet

**Number Heading**

Type

<span id="page-150-0"></span>**B.1.5 Changed Specification Items in R23-11**

<span id="page-150-1"></span>**B.1.6 Deleted Specification Items in R23-11**

[\[CP\\_SWS\\_-](#page-87-0) [CnV2xMsg\\_02031\]](#page-87-0)

[\[CP\\_SWS\\_-](#page-87-1) [CnV2xMsg\\_02106\]](#page-87-1)

[\[CP\\_SWS\\_-](#page-85-1) [CnV2xMsg\\_10057\]](#page-85-1)

[\[CP\\_SWS\\_-](#page-121-2) [CnV2xMsg\\_91000\]](#page-121-2)

[\[CP\\_SWS\\_-](#page-121-3) [CnV2xMsg\\_91001\]](#page-121-3)

[\[CP\\_SWS\\_-](#page-122-4) [CnV2xMsg\\_91002\]](#page-122-4)

[\[CP\\_SWS\\_-](#page-120-2) [CnV2xMsg\\_91003\]](#page-120-2)

[\[CP\\_SWS\\_-](#page-120-3) [CnV2xMsg\\_91005\]](#page-120-3)

none

none