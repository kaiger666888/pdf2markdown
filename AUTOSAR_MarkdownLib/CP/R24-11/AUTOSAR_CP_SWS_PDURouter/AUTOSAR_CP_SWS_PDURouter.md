• Added support for Linklayer SDU Router

• Clarification for buffering in case of fan-in and multicast routings

• Sequence diagram chapters for TP Gatewaying have been improved

• Introduced production error for buffer

• Added support for Data Distribution

• Added multicast (1:n) support from a transport protocol module to local upper

• Added fan-in (n:1) support for multiple communication interface modules to a

• Cleaned up chapter 7 and clarified

• Same PduRRoutingPath may be

5

PduRRoutingPathGroups

• Clarification for fan-in support

local upper layer module

buffering concept

assigned to multiple

5

1 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• Editorial changes

• Editorial changes

overflow handling

Service (DDS)

• Editorial changes

layer modules

**Document Title** Specification of PDU Router

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 35

4

Relations are described in more detail

• Description of and requirements related to PduRRoutingPathGroup has been

• CancelTransmit for gateways has

• Structure of "Error Section" has been

• "Draft" tags have been removed from Multicore Distribution spec. items

• Change [\[SWS\\_PduR\\_00783\]](#page-53-0) to process

• Changed Document Status from Final to

• Remove dummy implementations for

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Add additional parameters in the PduRBswModules container

• Removal of obsolete elements

CancelTransmit APIs

• Add Multicore Distribution

overlength PDUs

published

• Error classification has been harmonized

• Clarification and clean up of Multicast

• Inter-Partition Gateway Routing

TP Tx PDU Forwarding

• Editorial changes

updated

improved

been clarified

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Relase

Management

5

2 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

• API parameter RetryInfoType\*

rendered obsolete

retry has become pointer to const in PduR\_<User:LoTp>CopyTxData

• The ChangeParameter API has been

• DET Runtime Errors PDUR\_E\_TP\_TX\_ REQ\_REJECTED and PDUR\_E\_PDU\_ INSTANCES\_LOST introduced

• Det\_ReportRuntimeError has become a Mandatory Interface and inclusion of DET is not optional anymore

• Clarification of the disabled APIs and

their behavior if PduR\_ DisableRouting called

PduRTxBuffer

• Editorial changes

MetaData

messages

5

3 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

when calling DET

• Corrections in description of PduRDestTxBufferRef and

• Reliable TxConfirmation

• Addressing in Upper Layers using

• Clarification on unknown message length handling for the TP gateway

• Added support for n:1 routing

• Added support for FIFO for TP

• Removed module specific dependencies

4

AUTOSAR Relase

AUTOSAR Release Management

Management

2017-12-08 4.3.1

2016-11-30 4.3.0

• Added support of TriggerTransmit

for dynamic length PDUs

Transmit> API

of upper layer

Incorporation

Transmit> API

incorporation

• Editorial changes

• Clarify behaviour for

Transmit fails

functions

5

4 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

threshold

modules

API

• Clarification on output parameter 'availableDataPtr' of PduR\_ <User:LoTp>CopyTxData

• Clarification for releasing of buffer on return of E\_NOT\_OK from <DstLoTp\_

• Clarified behavior for disabled TxPduId

• Clarified Routing PDUs between local

• Cleanup of references to former SoAd

• Clarification for releasing of buffer on return of E\_NOT\_OK from <DstLoTp\_

• Improved Cancel Transmission handling

TriggerTransmit data provision depending on used buffering strategy

• Harmonize descriptions of identical API

• Introduced DET when <DstLo>\_

• DET Renaming and Extension

• Support multi-frame TP fanout

• CAN-FD and SecOC Concept

in case of gatewaying

• Clarified handling of routing on-the-fly for unreached TP

• LdCom as upper module

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

• Revised list of optional interfaces

• Deleted NotifyResultType

abort in case of gatewaying.

• Removed chapter(s) on change

during run-time.

• Editorial changes

documentation

routing

• Deleted handling of misconfigured PDUs

• Added error handling after destination

• Added support for extended PDUs as part of the heavy duty vehicle support

• Removed minimum routing feature

• Clarifications regarding non-TP PDU

• New feature: non-TP PDU routing idependent of the Pdu lengh

• Service ID's for generic serivices

• DEM error reporting removed

• Introduced new version check

<Lo>TriggerTransmit

• Added functionality of PduR\_ <LoTp>CopyTxData when TsSduLength is zero

• FIFO handling for non-TP PDU routing

• Clarification regarding multicast routing

• Added Std\_ReturnType to PduR\_

• Improved multicast behavior

• Post-build loadable support

clarified / improved

introduced

of TP-PDU's

4

AUTOSAR Release Management

Administration

Administration

Administration

5

5 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• The PDU Router module is made generic to allow any combination of busses, TPs and upper modules. The upper and lower modules are modeled

generic and handled by the

• The Transport Protocol API has been redesgined. Compatibility between TP in

• Cancel transmission of communication interface I-PDUs has been added.

• Cancel reception of Transport Protocol

• Change parameter of Transport Protocol

parameters has been extended.

• Tables generated from UML-models, UML-diagrams linked to UML-model, general improvements of requirements in preparation of CT-development. No changes in the technical contents of the

• Variants have been renamed.

• New Callbacks PduR\_LinT-

firmation has been

• New API's PduR\_

pChangeParameterConfirmation, PduR\_FrTpChangeParameterCon-

• PduR\_CanTpChangeParameterCon-

ChangeParameterRequest, PduR\_ CancelTransmitRequest has been

5

AR3.x and AR4.0 is described.

I-PDUs has been added.

• Legal disclaimer revised

• Legal disclaimer revised

specification.

firmation

added.

added

5

6 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

configuration.

4

2010-02-02 3.1.4 AUTOSAR

2009-07-24 3.1.3 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-08-10 2.1.17 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

Administration

Administration

Technical Office

Administration

Administration • Correction figure 3

4

ParameterValueType, PduR\_ CancelReasonType has been added

• Small layout adaptations made

• Unnecessary development errors

• SchM\_PduR.h and MemMap.h added

• Corrections of configuration parameters

• Document structure adapted to common

• Structure of document changed partly

• Clarifications added (FIFO,

• More details in Chapter 13

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template.

• Major changes in chapter 10

• Other changes see chapter

• Release Notes added

TxConf, . . . )

removed

• Document meta information extended

• New type defines PduR\_

4

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration • Initial Release

7 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

8 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-13-0) 14

[2 Acronyms and abbreviations](#page-18-0) 19

[3 Related documentation](#page-20-0) 21

[4 Constraints and assumptions](#page-21-0) 22

[5 Dependencies to other modules](#page-23-0) 24

[6 Requirements Tracing](#page-25-0) 26

[7 Functional Specification](#page-30-0) 31

[7.1 I-PDU handling](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.1.1 Buffering concept](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.1.1 Type of buffers](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [7.1.1.2 Buffering strategies](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.1.1.3 Buffer sharing](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36 [7.1.1.4 Buffering in case of fan-in and multicast routings](#page-35-1) . . 36 [7.1.2 I-PDU Reception to upper layer module\(s\)](#page-36-0) . . . . . . . . . . 37 [7.1.2.1 Communication Interface](#page-36-1) . . . . . . . . . . . . . . . 37 [7.1.2.2 Transport Protocol](#page-37-0) . . . . . . . . . . . . . . . . . . . 38 [7.1.3 I-PDU Transmission from upper layer module\(s\)](#page-41-0) . . . . . . . 42 [7.1.3.1 Multicast](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.1.3.2 Communication Interface](#page-42-0) . . . . . . . . . . . . . . . 43 [7.1.3.3 Transport Protocol](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [7.1.4 I-PDU Gatewaying](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.1.4.1 Communication interface](#page-49-0) . . . . . . . . . . . . . . . 50 [7.1.4.2 Transport Protocol](#page-53-1) . . . . . . . . . . . . . . . . . . . 54 [7.1.4.3 Forwarding to upper layers](#page-58-0) . . . . . . . . . . . . . . . 59 [7.1.4.4 Error handling](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61

[7.2 Cancel transmission](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [7.3 Cancel reception](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65

9 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[5.1 File structure](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.1.1 Code file structure](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.1.2 Header file structure](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [5.2 Version check](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

[3.1 Input documents & related standards and norms](#page-20-1) . . . . . . . . . . . . 21 [3.2 Related specification](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[4.1 Limitations](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [4.1.1 Limitations on supported functionality](#page-21-2) . . . . . . . . . . . . . 22 [4.2 Applicability to car domains](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23

[1.1 AUTOSAR architecture](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.2 PDU Router module function overview](#page-14-0) . . . . . . . . . . . . . . . . . . 15 [1.3 I-PDU handling](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

**Contents**

[7.4 Zero Copy Operation](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.5 Zero Cost Operation](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.6 State Management](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.7 Routing path groups](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.7.1 PduRRoutingPathGroup definitions](#page-68-1) . . . . . . . . . . . . . . 69 [7.7.2 Initialization of PduRRoutingPathGroups](#page-69-0) . . . . . . . . . . . 70 [7.7.3 Switching of PduRRoutingPathGroups](#page-69-1) . . . . . . . . . . . . . 70 [7.8 Complex Driver Interaction](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . 72 [7.9 Error classification](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73 [7.9.1 Development Errors](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . 74 [7.9.2 Runtime Errors](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.9.3 Production Errors](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.9.4 Extended Production Errors](#page-74-1) . . . . . . . . . . . . . . . . . . . 75 [7.10 API parameter checking](#page-74-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.11 Multicore Distribution](#page-74-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.11.1 Intra-partition Routing Path](#page-76-0) . . . . . . . . . . . . . . . . . . . 77 [7.11.2 Inter-partition Routing Path](#page-76-1) . . . . . . . . . . . . . . . . . . . 77 [7.11.2.1 Upper layer module interaction](#page-76-2) . . . . . . . . . . . . 77

[7.11.2.2 Lower layer Communication Interface module inter-](#page-77-0)

[8 API specification](#page-82-0) 83

[8.1 Imported types](#page-82-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.2 Type definitions](#page-82-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83 [8.2.1 PduR\\_PBConfigType](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . 83 [8.2.2 PduR\\_PBConfigIdType](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [8.2.3 PduR\\_RoutingPathGroupIdType](#page-84-0) . . . . . . . . . . . . . . . . 85 [8.2.4 PduR\\_StateType](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.3 Function definitions](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.1 General functions provided by the PDU Router](#page-85-1) . . . . . . . . 86 [8.3.1.1 PduR\\_Init](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.1.2 PduR\\_GetVersionInfo](#page-86-0) . . . . . . . . . . . . . . . . . 87 [8.3.1.3 PduR\\_GetConfigurationId](#page-86-1) . . . . . . . . . . . . . . . 87 [8.3.1.4 PduR\\_EnableRouting](#page-87-0) . . . . . . . . . . . . . . . . . 88 [8.3.1.5 PduR\\_DisableRouting](#page-88-0) . . . . . . . . . . . . . . . . . 89

[8.3.2 Configurable interfaces definitions for interaction with upper](#page-89-0)

[8.3.3 Configurable interfaces definitions for lower layer communi-](#page-91-1)

10 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[layer module](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90

[cation interface module interaction](#page-91-1) . . . . . . . . . . . . . . . 92

[8.3.2.1 PduR\\_<User:Up>Transmit](#page-89-1) . . . . . . . . . . . . . . . 90 [8.3.2.2 PduR\\_<User:Up>CancelTransmit](#page-90-0) . . . . . . . . . . . 91 [8.3.2.3 PduR\\_<User:Up>CancelReceive](#page-90-1) . . . . . . . . . . . 91 [8.3.2.4 PduR\\_<User:Up>ReleaseRxBuffer](#page-91-0) . . . . . . . . . . 92

[7.11.2.3 Lower layer Transport Protocol module interaction](#page-78-0) . 79 [7.11.2.4 Communication Interface Gatewaying](#page-80-0) . . . . . . . . 81 [7.11.2.5 Transport Protocol Gatewaying](#page-81-0) . . . . . . . . . . . . 82

[action](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[8.3.3.1 PduR\\_<User:Lo>RxIndication](#page-92-0) . . . . . . . . . . . . . 93 [8.3.3.2 PduR\\_<User:Lo>TxConfirmation](#page-92-1) . . . . . . . . . . . 93 [8.3.3.3 PduR\\_<User:Lo>TriggerTransmit](#page-93-0) . . . . . . . . . . . 94

[8.3.4.1 PduR\\_<User:LoTp>CopyRxData](#page-94-1) . . . . . . . . . . . 95 [8.3.4.2 PduR\\_<User:LoTp>RxIndication](#page-95-0) . . . . . . . . . . . 96 [8.3.4.3 PduR\\_<User:LoTp>StartOfReception](#page-95-1) . . . . . . . . 96 [8.3.4.4 PduR\\_<User:LoTp>CopyTxData](#page-96-0) . . . . . . . . . . . 97 [8.3.4.5 PduR\\_<User:LoTp>TxConfirmation](#page-98-0) . . . . . . . . . 99

[protocol module interaction](#page-94-0) . . . . . . . . . . . . . . . . . . . 95

[8.3.4 Configurable interfaces definitions for lower layer transport](#page-94-0)

[8.4 Scheduled functions](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.5 Expected Interfaces](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99

[9 Sequence diagrams](#page-101-0) 102

[9.1 I-PDU Reception](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [9.1.1 CanIf module I-PDU reception](#page-101-2) . . . . . . . . . . . . . . . . . 102 [9.1.2 FrIf module I-PDU reception](#page-102-0) . . . . . . . . . . . . . . . . . . 103 [9.1.3 LinIf module I-PDU reception](#page-102-1) . . . . . . . . . . . . . . . . . . 103 [9.1.4 CanTp module I-PDU reception](#page-102-2) . . . . . . . . . . . . . . . . 103 [9.2 I-PDU transmission](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [9.2.1 CanIf module I-PDU transmission](#page-104-1) . . . . . . . . . . . . . . . 105 [9.2.2 FrIf module I-PDU transmission](#page-105-0) . . . . . . . . . . . . . . . . 106 [9.2.3 LinIf module I-PDU transmission](#page-106-0) . . . . . . . . . . . . . . . . 107 [9.2.4 CanTp module I-PDU transmission](#page-108-0) . . . . . . . . . . . . . . 109 [9.2.5 Multicast I-PDU transmission on Transport Protocol modules](#page-109-0) 110 [9.3 Gateway of I-PDU](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [9.3.1 Gateway between two CanIfs](#page-110-1) . . . . . . . . . . . . . . . . . . 111 [9.3.2 Gateway from CAN to FlexRay](#page-111-0) . . . . . . . . . . . . . . . . . 112 [9.3.3 Gateway from CAN to LIN](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [9.3.4 Gateway from CAN to CAN and received by the COM module](#page-113-0) 114 [9.3.5 Singlecast Gateway TP I-PDU](#page-114-0) . . . . . . . . . . . . . . . . . 115 [9.3.6 Multicast Gateway TP I-PDU with Forwarding to Upper Layer](#page-115-0) 116

[9.3.7 Gateway Single Frame TP I-PDU with Forwarding to Upper](#page-116-0)

[10 Configuration specification](#page-118-0) 119

11 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[10.1 How to read this chapter](#page-118-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [10.1.1 Variants](#page-118-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [10.2 Containers and configuration parameters](#page-119-0) . . . . . . . . . . . . . . . . . 120 [10.2.1 PduR](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2.2 PduRDemEventParameterRefs](#page-121-0) . . . . . . . . . . . . . . . . . 122 [10.2.3 PduRBswModules](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.4 PduRGeneral](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [10.2.5 PduRRoutingPathGroup](#page-135-0) . . . . . . . . . . . . . . . . . . . . . 136

[9.3.8 Gateway Broadcast Announce Message of J1939Tp](#page-117-0) . . . . . 118

[Layer](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117

[8.5.1 Mandatory Interfaces](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . 100 [8.5.2 Optional Interfaces](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . 100

[10.2.6 PduRRoutingPaths](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.7 PduRRoutingPath](#page-140-0) . . . . . . . . . . . . . . . . . . . . . . . . 141 [10.2.8 PduRDestPdu](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [10.2.9 PduRSrcPdu](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.10 PduRDefaultValue](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . 149 [10.2.11 PduRDefaultValueElement](#page-149-0) . . . . . . . . . . . . . . . . . . . 150 [10.2.12 PduRBuffer](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.3 Published Information](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 152

[11 PDU Router module design notes](#page-152-0) 153

[11.1 Configuration parameter considerations](#page-152-1) . . . . . . . . . . . . . . . . . 153 [11.2 Generic interfaces concept](#page-152-2) . . . . . . . . . . . . . . . . . . . . . . . . . 153 [11.3 Example structure of Routing tables](#page-153-0) . . . . . . . . . . . . . . . . . . . 154 [11.3.1 Single and Multicast transmission via communication inter-](#page-153-1)

[11.3.2 Reception and gatewaying via communication interface mod-](#page-153-2)

[11.4 Configuration generator](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [11.4.1 CanIf and Com routing path example](#page-154-1) . . . . . . . . . . . . . 155 [11.5 Post-build considerations](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 157

[A Not applicable requirements](#page-157-0) 158

[B Change history of AUTOSAR traceable items](#page-158-0) 159

[lease R22-11](#page-158-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [B.1.1 Added Specification Items in R22-11](#page-158-2) . . . . . . . . . . . . . . 159 [B.1.2 Changed Specification Items in R22-11](#page-158-3) . . . . . . . . . . . . 159 [B.1.3 Deleted Specification Items in R22-11](#page-159-0) . . . . . . . . . . . . . 160 [B.1.4 Added Constraints in R22-11](#page-159-1) . . . . . . . . . . . . . . . . . . 160 [B.1.5 Changed Constraints in R22-11](#page-159-2) . . . . . . . . . . . . . . . . 160 [B.1.6 Deleted Constraints in R22-11](#page-159-3) . . . . . . . . . . . . . . . . . 160

[lease R23-11](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 161 [B.2.1 Added Specification Items in R23-11](#page-160-1) . . . . . . . . . . . . . . 161 [B.2.2 Changed Specification Items in R23-11](#page-160-2) . . . . . . . . . . . . 161 [B.2.3 Deleted Specification Items in R23-11](#page-160-3) . . . . . . . . . . . . . 161 [B.2.4 Added Constraints in R23-11](#page-160-4) . . . . . . . . . . . . . . . . . . 161 [B.2.5 Changed Constraints in R23-11](#page-160-5) . . . . . . . . . . . . . . . . 161 [B.2.6 Deleted Constraints in R23-11](#page-160-6) . . . . . . . . . . . . . . . . . 161

[lease R24-11](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [B.3.1 Added Constraints in R24-11](#page-161-1) . . . . . . . . . . . . . . . . . . 162 [B.3.2 Changed Constraints in R24-11](#page-161-2) . . . . . . . . . . . . . . . . 162 [B.3.3 Deleted Constraints in R24-11](#page-161-3) . . . . . . . . . . . . . . . . . 162 [B.3.4 Added Specification Items in R24-11](#page-161-4) . . . . . . . . . . . . . . 162 [B.3.5 Changed Specification Items in R24-11](#page-162-0) . . . . . . . . . . . . 163

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-158-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-160-0)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-161-0)

12 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[face modules](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 154

[ules](#page-153-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 154

[B.3.6 Deleted Specification Items in R24-11](#page-162-1) . . . . . . . . . . . . . 163

13 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-13-0"></span>**1 Introduction and functional overview**

tocol Data Units) using the following module types:

module and lower layer communication interface module).

(CDDs) as upper or lower layer modules of the PDU Router.

• I-PDU Multiplexer and Communication Interface modules.

of upper and lower layer pairs is listed below:

PDU Multiplexer,

<span id="page-13-1"></span>**1.1 AUTOSAR architecture**

(PduR) module.

Com, Dcm.

This specification describes the functionality and APIs of the AUTOSAR PDU Router

The PDU Router module provides services for routing I-PDUs (Interaction Layer Pro-

<Provider:Lo> APIs, e.g. Com, IPduM, CanNm, FrNm, LSduR;

I-PDU is routed dynamically during run-time, e.g. dependent on its payload.

• Communication interface modules, that use the <Provider:Up> or

• Transport Protocol modules, that use the <Provider:UpTp> or <Provider:Lo Tp> APIs, e.g. J1939Tp, CanTp, FrTp, LinTp (part of LinIf connected via LSduR),

The routing of I-PDUs is performed based on statically defined I-PDU identifiers. No

The location of related modules can be "upper" (e.g. Dlt, Dcm, Com, IpduM) and/or "lower" (CanIf, FrIf, LinTp, IpduM, CanNm, FrNm). Note that the IpduM is listed as an upper and a lower module because it has two different roles (lower: communication between Com module and IpduM module, upper: communication between IpduM

The PDU Router module is based on a generic approach of interfaced modules. The module that is interfaced is configured in the PDU Router module configuration. The listed modules in parenthesis in the previous paragraph are just examples, and not an exhaustive list. The PDU Router can be easily configured to support other upper and lower layer modules. This approach also allows to integrate Complex Device Drivers

The list of users of the PDU Router module is not fixed. The most common combination

• Diagnostic Communication Manager (Dcm) and Transport Protocol modules,

The PDU Router module is a central module in the AUTOSAR communication structure [\[1\]](#page-20-3). [Figure](#page-14-1) [1.1](#page-14-1) gives an overview of the AUTOSAR communication structure.

14 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• Com and Communication Interface modules, Transport Protocol modules or I-

<span id="page-14-1"></span>**Figure 1.1: CommunicationStructure**

The PDU Router module is part of the AUTOSAR Basic SW, and is mandatory instan-

15 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-14-0"></span>**1.2 PDU Router module function overview**

The detailed PDU Router module structure is shown in [Figure](#page-15-1) [1.2.](#page-15-1)

tiated in every AUTOSAR ECU.

<span id="page-15-1"></span>**Figure 1.2: Detailed PDU Router Structure showing FlexRAy, CAN and LIN**

• The **PDU Router routing paths**: static routing paths describing the routing attributes for each I-PDU to be routed. The routing paths can be (if supported) updated post-build loadable in the programming state of the ECU or selected when initializing the PDU Router by post-build selectable (see section [10.1.1\)](#page-118-2).

• The **PDU Router Engine**: the actual code performing routing actions according to the PDU Router routing paths. The PDU Router Engine has to deal with:

I-PDUs are identified by static I-PDU IDs. The PDU Router module determines the destination of an I-PDU by using the I-PDU ID in a static configuration table. I-PDUs are used for the data exchange of the modules directly above the PDU Router module, e.g. the Com module and Dcm module. The routing operation of the PDU Router module does not modify the I-PDU, it simply forwards the I-PDU to the destination module. In case of TP gatewaying, forwarding the I-PDU to the destinaiton(s) may

16 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**–** Translating the source I-PDU ID to the destination I-PDU ID (e.g. PduR\_Com Transmit to CanIf\_Transmit, PduR\_CanIfTxConfirmation to Com\_

**–** Routing the I-PDU from source(s) to destination(s),

start before the full I-PDU is received ("**on-the-fly gatewaying**").

The PDU Router module mainly consists of two parts:

TxConfirmation).

<span id="page-15-0"></span>**1.3 I-PDU handling**

The I-PDU ID is set in the configuration that also implements the API. This will allow an efficient implementation of look-up tables in each module receiving an I-PDU ID (e.g. the PDU Router module's configuration contains the I-PDU ID for the PduR\_CanIf TxConfirmation, while CanIf module's configuration contains the I-PDU ID for the

∗ Singlecast (1:1) an I-PDU from a local module to a communication

∗ Multicast (1:n) an I-PDU from a local module to communication in-

∗ Singlecast (1:1) an I-PDU (both Single Frame and Multi Frame) from

∗ Multicast (1:n) an I-PDU (both Single Frame and Multi Frame) from

∗ Singlecast (1:1) an I-PDU from a communication interface module

∗ Multicast (1:n) an I-PDU from a communication interface module to

∗ Fan-in (n:1) an I-PDU from communication interface modules to a

∗ Singlecast (1:1) an I-PDU (both Single Frame and Multi Frame) from

∗ Multicast (1:n) an I-PDU (both Single Frame and Multi Frame) from

a local module to a transport protocol module.

a local module to transport protocol modules.

a transport protocol module to a local module.

a transport protocol module to local modules.

17 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The following list summarizes the routing capabilities of PduR:

• Transmission from upper layer

**–** Communication Interface

interface module.

terface modules.

**–** Transport Protocol

• Reception to upper layer

**–** Communication Interface

to a local module.

local modules.

local module.

**–** Transport Protocol

• Communication Interface

2. I-PDU Gatewaying

CanIf\_Transmit).

1. I-PDU Forwarding

**–** Gateway (1:1) an I-PDU from a communication interface module to a communication interface module using last-is-best buffer/ FIFO buffer/

**–** Gateway (1:n) an I-PDU from a communication interface module to multiple communication interface modules using last-is-best buffer/ FIFO

**–** Gateway (n:1) an I-PDU from multiple communication interface modules to a communication interface module using last-is-best buffer/ FIFO

**–** Gateway (1:1) an I-PDU from a transport protocol module to a transport

**–** Gateway (1:n) an I-PDU from a transport protocol module to multiple

**–** Gateway (n:1) an I-PDU from multiple transport protocol modules to a transport protocol module using buffer, only one source shall be enabled

**–** An I-PDU may be received by one or more upper modules in the same time as gatewayed to one or more communication interfaces using last-

**–** An I-PDU (only Single Frame) may be received by one or more upper modules in the same time as gatewayed to one or more lower layer

18 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

buffer/ no buffer, only one source shall be enabled at once.

no buffer.

• Transport Protocol

at once.

• Transport Protocol

• Communication Interface

buffer/ no buffer.

protocol module using buffer.

3. Combined I-PDU gatewaying and forwarding

is-best/FIFO/ no buffer.

transport protocol modules using buffer.

transport protocol modules using buffer.

<span id="page-18-0"></span>**2 Acronyms and abbreviations**

Manager (Dcm).

saves memory and time.

FIFO buffering Buffer concept, which uses first in first out strategy.

specific, e.g. CAN frame.

SF Single Frame, Transport Protocol term. FF First Frame, Transport Protocol term. CF Consecutive Frame, Transport Protocol term.

always one.

one to many. <Lo> Lower layer communication interface module.

one.

may by one to many.

data provision Provision of data to interface modules.

function.

contained in the AUTOSAR glossary.

Acronym: Description:

Upper Layer Modules

Lower Layer Modules

on-the-fly gatewaying

last-is-best buffering

Abbreviation: Description: I-PDU ID I-PDU Identifier.

PDU Protocol Data Unit. BSW Basic Software.

(Up)

(Lo)

The following acronyms and abbreviations have a local scope and are therefore not

Communication Interface modules and the respective TP modules. PDU Router Module that transfers I-PDUs from one module to another module. The PDU Router module can be utilized for gateway operations and for internal routing purposes.

specified threshold is reached) before all data have been received.

Buffering strategy where the latest value overwrites the last value.

I-PDU Interaction Layer PDU. An I-PDU consists of data (buffer), length and I-PDU ID. The PDU Router will mainly route I-PDUs (exception is **on-the-fly gatewaying**).

L-PDU Data Link Layer PDU. One or more I-PDUs are packed into one L-PDU. The L-PDU is bus

<SrcLo> Lower layer Communication Interface module acting as a source of the I-PDU. The SrcLo is

<DstLo> Lower layer Communication Interface module acting as a destination of the I-PDU. The DstLo

<SrcLoTp> Lower layer Transport Protocol module acting as a source of the I-PDU. The SrcLoTp is always

<DstLoTp> Lower layer Transport Protocol module acting as a destination of the I-PDU. The DstLoTp may by

5

19 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<Up> Upper layer Communication Interface and/or Transport Protocol module.

N-PDU Network Layer PDU. Used by Transport Protocol modules to fragment an I-PDU.

multicast operation Simultaneous transmission of PDUs to a group of receivers, i.e. 1:n routing.

directly or defer the copy to a trigger transmit.

Modules above the PDU Router. This layer usually includes Com and Diagnostic Communication

Gateway capability; routing between two TP modules where forwarding of data is started (when a

If larger amount of data is transported between two interfaces it is desirable to be able to start the transmission on the destination network before receiving all data from the source network. This

(a) direct data provision: data to be transmitted are provided directly at the transmit request. The destination Communication Interface may behave in two ways, either copy the data

(b) trigger transmit data provision: data to be transmitted are not provided at the transmit request, but will be retrieved by the Communication Interface module via a callback

Modules below the PDU Router. This layer may include CAN, LIN, FlexRay, Ethernet

4

20 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Abbreviation: Description:

<LoTp> Lower layer Transport Protocol module.

<module> Any type of module <...>.

<span id="page-20-0"></span>**3 Related documentation**

<span id="page-20-3"></span>[1] Layered Software Architecture

<span id="page-20-5"></span>[3] Requirements on Gateway

<span id="page-20-9"></span>[7] Guide to BSW Distribution

<span id="page-20-2"></span>**3.2 Related specification**

quired specification for PDU Router.

also valid for PDU Router.

AUTOSAR\_CP\_RS\_Gateway

<span id="page-20-6"></span>[4] Specification of I-PDU Multiplexer

<span id="page-20-7"></span>[5] Specification of ECU Configuration

<span id="page-20-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-20-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_IPDUMultiplexer

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-20-8"></span>[6] Specification of Communication Stack Types

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-20-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

21 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-21-0"></span>**4 Constraints and assumptions**

• have mechanisms for signal extraction or conversion,

• make any PDU payload dependent routing decisions,

• have mechanisms for data integrity checking (like checksums),

• support routing between TP modules and Communication Interface modules or

• support routing of I-PDUs between Communication Interface modules with rate conversion. (This functionality will be supported in cooperation with an upper

The PDU Router module supports fan-out of I-PDUs transmitted from a local module (e.g. Com module) to more than one destinations. There are some limitations if the I-PDU shall be transmitted to more than one destination (fan-out 1:n; n>1), because

• The PDU Router reports E\_OK for a Transmit request from an upper layer if at

• The PDU Router gives a TxConfirmation to the upper layer when it receives

• The PDU Router returns E\_OK for a CancelTransmit requested from the upper

• The TxConfirmation of the Communication Interface API will be handled in the way that the local module (e.g. Com module) will be informed when the last destination has confirmed the transmission. This means that deadline monitoring is made with respect to the last TxConfirmation (i.e. there is no difference if

22 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

If the I-PDU fan-out is performed by the PDU Router, this has further consequences

the upper layer module is not aware how many destinations there are:

the last TxConfirmation from destination lower layer.

layer only if all destination lower layers return E\_OK.

all the I-PDUs were transmitted successfully or not).

• Starting and stopping of I-PDU groups affects all destinations.

least one destination lower layer reports E\_OK.

<span id="page-21-1"></span>**4.1 Limitations**

vice versa,

The PDU Router module does not:

• change or modify the I-PDU,

layer module, e.g. the Com module).

<span id="page-21-2"></span>**4.1.1 Limitations on supported functionality**

for the Com as upper layer module:

• Update bits will not work.

Note that above limitations are not set as requirements since they do not concern functionality provided by the PduR module. But implication of the use of the PduR

If the I-PDU fan-in is performed by the PDU Router, update bits and I-PDU sequence

The PDU Router module has not been specified to work with MOST communication network. Thus the applicability to multimedia and telematic car domains may be limited.

23 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The PDU Router is used in all ECUs where communication is necessary.

module will affect these functionalities.

counter will not work with Com module.

<span id="page-22-0"></span>**4.2 Applicability to car domains**

<span id="page-23-0"></span>**5 Dependencies to other modules**

Communication Interface modules:

Transport Protocol Modules:

Transmit)

Transmit)

ceive)

modules:

<span id="page-23-1"></span>**5.1 File structure**

<span id="page-23-2"></span>**5.1.1 Code file structure**

mit)

The PDU Router module depends on the APIs and capabilities of the used communication hardware abstraction layer modules and the used communication service layer

• <Lo>\_Transmit (e.g. CanIf\_Transmit, FrIf\_Transmit, LinIf\_Trans-

• <LoTp>\_Transmit (e.g. CanTp\_Transmit, FrTp\_Transmit, LinTp\_

• <LoTp>\_CancelTransmit (e.g. CanTp\_CancelTransmit, FrTp\_Cancel

• <LoTp>\_CancelReceive (e.g. CanTp\_CancelReceive, FrTp\_CancelRe-

Upper layer modules which process I-PDUs originating from Communication Interface

For details refer to the Chapter 5.1.6 "Code file structure" in [\[2,](#page-20-4) SWS\_BSWGeneral].

24 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

modules. Basically the API functions required by the PDU Router module are:

• <Lo>\_CancelTransmit (e.g. FrIf\_CancelTransmit)

Upper layer modules which use Transport Protocol modules:

• <Up>\_CopyRxData (e.g. Dcm\_CopyRxData)

• <Up>\_CopyTxData (e.g. Dcm\_CopyTxData)

• <Up>\_StartOfReception (e.g. Dcm\_StartOfReception)

• <Up>\_TpTxConfirmation (e.g. Dcm\_TpTxConfirmation)

• <Up>\_TpRxIndication (e.g. Dcm\_TpRxIndication)

• <Up>\_RxIndication (e.g. Com\_RxIndication),

• <Up>\_TxConfirmation (e.g. Com\_TxConfirmation),

• <Up>\_TriggerTransmit (e.g. Com\_TriggerTransmit)

The code file structure is not defined within this specification completely. However to

dThe PDU Router module shall provide the functions used by the different modules in

Example: If CanIf, CanTp and FrIf are used then the PDU Router module shall provide

dAll PDU Router header files shall contain a software and specification version num-

This structure allows the separation between platform, compiler and implementation specific definitions and declarations from general definitions as well as the separation

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-20-4) SWS\_BSWGeneral].

25 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

allow integration to other modules the following structure is needed.

<span id="page-24-0"></span>**5.1.2 Header file structure**

*Upstream requirements:* [SRS\\_BSW\\_00415](#page-26-0)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-25-1)

*Upstream requirements:* [SRS\\_BSW\\_00003](#page-25-2)

of source code and configuration.

<span id="page-24-1"></span>**5.2 Version check**

PduR\_CanIf.h, PduR\_CanTp.h and PduR\_FrIf.h.

dThe PduR implementation shall include Det.h.c

<span id="page-24-4"></span>**[SWS\_PduR\_00216]**

separate header files.c

<span id="page-24-3"></span>**[SWS\_PduR\_00802]**

<span id="page-24-2"></span>**[SWS\_PduR\_00762]**

ber.c

<span id="page-25-0"></span>**6 Requirements Tracing**

<span id="page-25-2"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-25-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-25-7"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-25-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-25-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-25-14"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-25-8"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-25-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

they require

post-build configuration

<span id="page-25-15"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-25-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

The following table reference the requirements specified in [\[2\]](#page-20-4) and [\[3\]](#page-20-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_PduR\\_00762\]](#page-24-2)

[\[SWS\\_PduR\\_00334\]](#page-85-3)

[\[SWS\\_PduR\\_00333\]](#page-82-4)

[\[SWS\\_PduR\\_00802\]](#page-24-3)

[\[SWS\\_PduR\\_00334\]](#page-85-3)

[\[SWS\\_PduR\\_00743\]](#page-83-1)

[\[SWS\\_PduR\\_00743\]](#page-83-1)

[\[SWS\\_PduR\\_00771\]](#page-83-2)

[\[SWS\\_PduR\\_00743\]](#page-83-1) [\[SWS\\_PduR\\_00771\]](#page-83-2)

[\[SWS\\_PduR\\_00341\]](#page-86-3) [\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00375\]](#page-95-2) [\[SWS\\_PduR\\_00381\]](#page-98-3) [\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00504\]](#page-72-1) [\[SWS\\_PduR\\_00507\]](#page-95-3) [\[SWS\\_PduR\\_00512\]](#page-94-2) [\[SWS\\_PduR\\_00518\]](#page-96-1) [\[SWS\\_PduR\\_00615\]](#page-87-1) [\[SWS\\_PduR\\_00617\]](#page-88-1) [\[SWS\\_PduR\\_00767\]](#page-90-2) [\[SWS\\_PduR\\_00769\]](#page-90-3) [\[SWS\\_PduR\\_00800\]](#page-152-3)

[\[SWS\\_PduR\\_00100\]](#page-73-2) [\[SWS\\_PduR\\_00221\]](#page-74-4) [\[SWS\\_PduR\\_00647\]](#page-87-2) [\[SWS\\_PduR\\_00648\]](#page-87-3) [\[SWS\\_PduR\\_00649\]](#page-88-2) [\[SWS\\_PduR\\_00716\]](#page-88-3)

[\[SWS\\_PduR\\_00424\]](#page-99-2) [\[SWS\\_PduR\\_91001\]](#page-99-3)

[\[SWS\\_PduR\\_00241\]](#page-83-3) [\[SWS\\_PduR\\_00281\]](#page-119-1) [\[SWS\\_PduR\\_00295\]](#page-118-3) [\[SWS\\_PduR\\_00296\]](#page-118-4)

[\[SWS\\_PduR\\_00324\]](#page-66-2) [\[SWS\\_PduR\\_00325\]](#page-67-0) [\[SWS\\_PduR\\_00326\]](#page-67-1) [\[SWS\\_PduR\\_00328\]](#page-67-2) [\[SWS\\_PduR\\_00330\]](#page-67-3) [\[SWS\\_PduR\\_00644\]](#page-66-3) [\[SWS\\_PduR\\_00645\]](#page-68-4) [\[SWS\\_PduR\\_00742\]](#page-84-3)

requirement this means that this requirement is not fulfilled by this document.

<span id="page-25-10"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_PduR\\_00654\]](#page-84-2) [\[SWS\\_PduR\\_00742\]](#page-84-3)

<span id="page-25-4"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_PduR\\_00334\]](#page-85-3) [\[SWS\\_PduR\\_00338\]](#page-86-2)

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

Modules shall check passed API

<span id="page-25-12"></span><span id="page-25-5"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_PduR\\_00742\]](#page-84-3) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_PduR\\_00100\]](#page-73-2)

> Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

<span id="page-25-3"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_PduR\\_00119\]](#page-68-2) [\[SWS\\_PduR\\_00308\]](#page-68-3)

5

26 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

parameters for validity

development errors.

version and identification information

4

[\[SWS\\_PduR\\_00338\]](#page-86-2)

[\[SWS\\_PduR\\_00338\]](#page-86-2)

[\[SWS\\_PduR\\_00334\]](#page-85-3)

[\[SWS\\_PduR\\_00216\]](#page-24-4)

[\[SWS\\_PduR\\_00883\]](#page-81-2)

[\[SWS\\_PduR\\_00883\]](#page-81-2)

[\[SWS\\_PduR\\_00295\]](#page-118-3)

[\[SWS\\_PduR\\_00766\]](#page-32-1)

[\[SWS\\_PduR\\_00241\]](#page-83-3) [\[SWS\\_PduR\\_00743\]](#page-83-1)

[\[SWS\\_PduR\\_00836\]](#page-75-0) [\[SWS\\_PduR\\_00837\]](#page-75-1) [\[SWS\\_PduR\\_00838\]](#page-75-2) [\[SWS\\_PduR\\_00839\]](#page-75-3) [\[SWS\\_PduR\\_00840\]](#page-75-4) [\[SWS\\_PduR\\_00841\]](#page-75-5) [\[SWS\\_PduR\\_00843\]](#page-76-3) [\[SWS\\_PduR\\_00844\]](#page-76-4) [\[SWS\\_PduR\\_00845\]](#page-77-1) [\[SWS\\_PduR\\_00846\]](#page-77-2) [\[SWS\\_PduR\\_00847\]](#page-77-3) [\[SWS\\_PduR\\_00848\]](#page-77-4) [\[SWS\\_PduR\\_00849\]](#page-77-5) [\[SWS\\_PduR\\_00850\]](#page-78-1) [\[SWS\\_PduR\\_00851\]](#page-78-2) [\[SWS\\_PduR\\_00852\]](#page-78-3) [\[SWS\\_PduR\\_00853\]](#page-78-4) [\[SWS\\_PduR\\_00854\]](#page-79-0) [\[SWS\\_PduR\\_00855\]](#page-79-1) [\[SWS\\_PduR\\_00856\]](#page-79-2) [\[SWS\\_PduR\\_00857\]](#page-79-3) [\[SWS\\_PduR\\_00858\]](#page-79-4) [\[SWS\\_PduR\\_00859\]](#page-80-1) [\[SWS\\_PduR\\_00860\]](#page-80-2) [\[SWS\\_PduR\\_00881\]](#page-80-3) [\[SWS\\_PduR\\_00882\]](#page-81-1)

[\[SWS\\_PduR\\_00838\]](#page-75-2) [\[SWS\\_PduR\\_00839\]](#page-75-3) [\[SWS\\_PduR\\_00840\]](#page-75-4) [\[SWS\\_PduR\\_00841\]](#page-75-5) [\[SWS\\_PduR\\_00843\]](#page-76-3) [\[SWS\\_PduR\\_00844\]](#page-76-4) [\[SWS\\_PduR\\_00845\]](#page-77-1) [\[SWS\\_PduR\\_00846\]](#page-77-2) [\[SWS\\_PduR\\_00847\]](#page-77-3) [\[SWS\\_PduR\\_00848\]](#page-77-4) [\[SWS\\_PduR\\_00849\]](#page-77-5) [\[SWS\\_PduR\\_00850\]](#page-78-1) [\[SWS\\_PduR\\_00851\]](#page-78-2) [\[SWS\\_PduR\\_00852\]](#page-78-3) [\[SWS\\_PduR\\_00853\]](#page-78-4) [\[SWS\\_PduR\\_00854\]](#page-79-0) [\[SWS\\_PduR\\_00855\]](#page-79-1) [\[SWS\\_PduR\\_00856\]](#page-79-2) [\[SWS\\_PduR\\_00857\]](#page-79-3) [\[SWS\\_PduR\\_00858\]](#page-79-4) [\[SWS\\_PduR\\_00859\]](#page-80-1) [\[SWS\\_PduR\\_00860\]](#page-80-2) [\[SWS\\_PduR\\_00881\]](#page-80-3) [\[SWS\\_PduR\\_00882\]](#page-81-1)

[\[SWS\\_PduR\\_00296\]](#page-118-4) [\[SWS\\_PduR\\_00308\]](#page-68-3) [\[SWS\\_PduR\\_00328\]](#page-67-2) [\[SWS\\_PduR\\_00330\]](#page-67-3)

[\[SWS\\_PduR\\_00161\]](#page-32-0) [\[SWS\\_PduR\\_00162\]](#page-33-2)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

<span id="page-26-4"></span><span id="page-26-3"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_PduR\\_00100\]](#page-73-2) **[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_PduR\\_00921\]](#page-74-5)

> execute a service offered by a BSW module in different partitions

reconfigured while the configuration table to be reconfigured is not in use

shall be updateable at post-build time

5

27 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

shall be defined for gateways

<span id="page-26-6"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_PduR\\_00836\]](#page-75-0) [\[SWS\\_PduR\\_00837\]](#page-75-1)

<span id="page-26-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-26-10"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-26-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

the API

<span id="page-26-8"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-26-7"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-26-5"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-26-2"></span>**[SRS\_GTW\_06001]** Gateway shall be only be

<span id="page-26-11"></span>**[SRS\_GTW\_06002]** The Routing Configuration

<span id="page-26-1"></span>**[SRS\_GTW\_06003]** Static Routing Configuration

implementation

[\[SWS\\_PduR\\_00164\]](#page-36-2) [\[SWS\\_PduR\\_00255\]](#page-60-1) [\[SWS\\_PduR\\_00256\]](#page-60-2) [\[SWS\\_PduR\\_00307\]](#page-35-2) [\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00430\]](#page-44-1) [\[SWS\\_PduR\\_00436\]](#page-49-1) [\[SWS\\_PduR\\_00437\]](#page-50-0) [\[SWS\\_PduR\\_00621\]](#page-36-3) [\[SWS\\_PduR\\_00626\]](#page-43-0) [\[SWS\\_PduR\\_00627\]](#page-43-1) [\[SWS\\_PduR\\_00629\]](#page-41-2) [\[SWS\\_PduR\\_00638\]](#page-48-0) [\[SWS\\_PduR\\_00640\]](#page-52-0) [\[SWS\\_PduR\\_00665\]](#page-51-0) [\[SWS\\_PduR\\_00666\]](#page-52-1) [\[SWS\\_PduR\\_00667\]](#page-51-1) [\[SWS\\_PduR\\_00669\]](#page-61-0) [\[SWS\\_PduR\\_00670\]](#page-61-1) [\[SWS\\_PduR\\_00744\]](#page-36-4) [\[SWS\\_PduR\\_00745\]](#page-43-2) [\[SWS\\_PduR\\_00746\]](#page-50-1) [\[SWS\\_PduR\\_00783\]](#page-53-0) [\[SWS\\_PduR\\_00784\]](#page-51-2) [\[SWS\\_PduR\\_00785\]](#page-34-1) [\[SWS\\_PduR\\_00786\]](#page-52-2) [\[SWS\\_PduR\\_00787\]](#page-34-2) [\[SWS\\_PduR\\_00788\]](#page-60-3) [\[SWS\\_PduR\\_00793\]](#page-51-3) [\[SWS\\_PduR\\_00807\]](#page-60-4) [\[SWS\\_PduR\\_00808\]](#page-58-1)

[\[SWS\\_PduR\\_00287\]](#page-66-4) [\[SWS\\_PduR\\_00619\]](#page-66-5)

[\[SWS\\_PduR\\_00299\]](#page-45-0) [\[SWS\\_PduR\\_00301\]](#page-45-1) [\[SWS\\_PduR\\_00317\]](#page-58-2) [\[SWS\\_PduR\\_00375\]](#page-95-2) [\[SWS\\_PduR\\_00381\]](#page-98-3) [\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00428\]](#page-38-0) [\[SWS\\_PduR\\_00429\]](#page-39-0) [\[SWS\\_PduR\\_00507\]](#page-95-3) [\[SWS\\_PduR\\_00512\]](#page-94-2) [\[SWS\\_PduR\\_00518\]](#page-96-1) [\[SWS\\_PduR\\_00549\]](#page-38-1) [\[SWS\\_PduR\\_00551\]](#page-56-0) [\[SWS\\_PduR\\_00625\]](#page-43-3) [\[SWS\\_PduR\\_00629\]](#page-41-2) [\[SWS\\_PduR\\_00634\]](#page-45-2) [\[SWS\\_PduR\\_00637\]](#page-56-1) [\[SWS\\_PduR\\_00638\]](#page-48-0) [\[SWS\\_PduR\\_00673\]](#page-38-2) [\[SWS\\_PduR\\_00687\]](#page-61-2) [\[SWS\\_PduR\\_00689\]](#page-61-3) [\[SWS\\_PduR\\_00696\]](#page-55-0) [\[SWS\\_PduR\\_00697\]](#page-56-2) [\[SWS\\_PduR\\_00705\]](#page-56-3) [\[SWS\\_PduR\\_00707\]](#page-58-3) [\[SWS\\_PduR\\_00708\]](#page-57-0) [\[SWS\\_PduR\\_00727\]](#page-64-1) [\[SWS\\_PduR\\_00740\]](#page-56-4) [\[SWS\\_PduR\\_00767\]](#page-90-2) [\[SWS\\_PduR\\_00789\]](#page-59-0) [\[SWS\\_PduR\\_00790\]](#page-59-1) [\[SWS\\_PduR\\_00791\]](#page-59-2) [\[SWS\\_PduR\\_00792\]](#page-59-3) [\[SWS\\_PduR\\_00794\]](#page-54-0) [\[SWS\\_PduR\\_00797\]](#page-34-3) [\[SWS\\_PduR\\_00798\]](#page-34-4) [\[SWS\\_PduR\\_00799\]](#page-61-4) [\[SWS\\_PduR\\_00808\]](#page-58-1) [\[SWS\\_PduR\\_00813\]](#page-57-1) [\[SWS\\_PduR\\_00814\]](#page-57-2) [\[SWS\\_PduR\\_00815\]](#page-57-3) [\[SWS\\_PduR\\_00818\]](#page-56-5) [\[SWS\\_PduR\\_00821\]](#page-41-3) [\[SWS\\_PduR\\_00823\]](#page-58-4) [\[SWS\\_PduR\\_00826\]](#page-49-2) [\[SWS\\_PduR\\_00829\]](#page-49-3) [\[SWS\\_PduR\\_00830\]](#page-55-1) [\[SWS\\_PduR\\_00831\]](#page-55-2) [\[SWS\\_PduR\\_00832\]](#page-55-3) [\[SWS\\_PduR\\_00833\]](#page-55-4) [\[SWS\\_PduR\\_00835\]](#page-55-5) [\[SWS\\_PduR\\_00911\]](#page-59-4) [\[SWS\\_PduR\\_00912\]](#page-40-0) [\[SWS\\_PduR\\_00913\]](#page-40-1) [\[SWS\\_PduR\\_00914\]](#page-40-2) [\[SWS\\_PduR\\_00915\]](#page-40-3) [\[SWS\\_PduR\\_00916\]](#page-39-1) [\[SWS\\_PduR\\_00917\]](#page-39-2)

[\[SWS\\_PduR\\_00551\]](#page-56-0) [\[SWS\\_PduR\\_00631\]](#page-46-0) [\[SWS\\_PduR\\_00632\]](#page-46-1) [\[SWS\\_PduR\\_00633\]](#page-42-1) [\[SWS\\_PduR\\_00701\]](#page-64-2) [\[SWS\\_PduR\\_00717\]](#page-70-0) [\[SWS\\_PduR\\_00724\]](#page-63-0) [\[SWS\\_PduR\\_00765\]](#page-47-1) [\[SWS\\_PduR\\_00789\]](#page-59-0) [\[SWS\\_PduR\\_00790\]](#page-59-1) [\[SWS\\_PduR\\_00791\]](#page-59-2) [\[SWS\\_PduR\\_00792\]](#page-59-3) [\[SWS\\_PduR\\_00803\]](#page-62-1) [\[SWS\\_PduR\\_00804\]](#page-62-2) [\[SWS\\_PduR\\_00805\]](#page-70-1) [\[SWS\\_PduR\\_00812\]](#page-47-2) [\[SWS\\_PduR\\_00818\]](#page-56-5) [\[SWS\\_PduR\\_00821\]](#page-41-3) [\[SWS\\_PduR\\_00822\]](#page-47-3) [\[SWS\\_PduR\\_00871\]](#page-46-2) [\[SWS\\_PduR\\_00872\]](#page-46-3) [\[SWS\\_PduR\\_00911\]](#page-59-4) [\[SWS\\_PduR\\_00912\]](#page-40-0) [\[SWS\\_PduR\\_00913\]](#page-40-1) [\[SWS\\_PduR\\_00914\]](#page-40-2) [\[SWS\\_PduR\\_00915\]](#page-40-3)

[\[SWS\\_PduR\\_00764\]](#page-154-2)

4

**Requirement Description Satisfied by**

with transparency between layers

shall be scalable to zero in case no

<span id="page-27-1"></span>**[SRS\_GTW\_06012]** PDU router shall route non-TP PDUs

<span id="page-27-3"></span>**[SRS\_GTW\_06020]** The PDU Router resource usage

<span id="page-27-2"></span>**[SRS\_GTW\_06029]** The PDU Router shall be able to

support routing of TP PDUs independent from the source to more

5

28 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

than one destinations

PDU gateway

<span id="page-27-0"></span>**[SRS\_GTW\_06026]** Data buffers for TP shall be provided on request

[\[SWS\\_PduR\\_00164\]](#page-36-2) [\[SWS\\_PduR\\_00436\]](#page-49-1) [\[SWS\\_PduR\\_00633\]](#page-42-1) [\[SWS\\_PduR\\_00701\]](#page-64-2) [\[SWS\\_PduR\\_00717\]](#page-70-0) [\[SWS\\_PduR\\_00723\]](#page-63-1)

[\[SWS\\_PduR\\_00255\]](#page-60-1) [\[SWS\\_PduR\\_00303\]](#page-50-2) [\[SWS\\_PduR\\_00306\]](#page-50-3) [\[SWS\\_PduR\\_00307\]](#page-35-2) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00430\]](#page-44-1) [\[SWS\\_PduR\\_00640\]](#page-52-0) [\[SWS\\_PduR\\_00662\]](#page-52-3) [\[SWS\\_PduR\\_00663\]](#page-71-1) [\[SWS\\_PduR\\_00665\]](#page-51-0) [\[SWS\\_PduR\\_00666\]](#page-52-1) [\[SWS\\_PduR\\_00667\]](#page-51-1) [\[SWS\\_PduR\\_00669\]](#page-61-0) [\[SWS\\_PduR\\_00670\]](#page-61-1) [\[SWS\\_PduR\\_00746\]](#page-50-1) [\[SWS\\_PduR\\_00783\]](#page-53-0) [\[SWS\\_PduR\\_00784\]](#page-51-2) [\[SWS\\_PduR\\_00785\]](#page-34-1) [\[SWS\\_PduR\\_00786\]](#page-52-2) [\[SWS\\_PduR\\_00787\]](#page-34-2) [\[SWS\\_PduR\\_00793\]](#page-51-3) [\[SWS\\_PduR\\_00809\]](#page-53-2) [\[SWS\\_PduR\\_00810\]](#page-70-2) [\[SWS\\_PduR\\_00819\]](#page-52-4)

[\[SWS\\_PduR\\_00280\]](#page-87-4) [\[SWS\\_PduR\\_00281\]](#page-119-1) [\[SWS\\_PduR\\_00341\]](#page-86-3) [\[SWS\\_PduR\\_00771\]](#page-83-2)

[\[SWS\\_PduR\\_00221\]](#page-74-4) [\[SWS\\_PduR\\_00824\]](#page-31-2)

[\[SWS\\_PduR\\_00207\]](#page-39-3) [\[SWS\\_PduR\\_00432\]](#page-45-3) [\[SWS\\_PduR\\_00623\]](#page-38-3) [\[SWS\\_PduR\\_00626\]](#page-43-0) [\[SWS\\_PduR\\_00661\]](#page-44-2) [\[SWS\\_PduR\\_00676\]](#page-45-4) [\[SWS\\_PduR\\_00700\]](#page-64-3) [\[SWS\\_PduR\\_00701\]](#page-64-2) [\[SWS\\_PduR\\_00824\]](#page-31-2) [\[SWS\\_PduR\\_00828\]](#page-33-3)

[\[SWS\\_PduR\\_00256\]](#page-60-2) [\[SWS\\_PduR\\_00640\]](#page-52-0) [\[SWS\\_PduR\\_00662\]](#page-52-3) [\[SWS\\_PduR\\_00687\]](#page-61-2) [\[SWS\\_PduR\\_00689\]](#page-61-3) [\[SWS\\_PduR\\_00705\]](#page-56-3) [\[SWS\\_PduR\\_00732\]](#page-65-1) [\[SWS\\_PduR\\_00788\]](#page-60-3) [\[SWS\\_PduR\\_00790\]](#page-59-1) [\[SWS\\_PduR\\_00791\]](#page-59-2) [\[SWS\\_PduR\\_00792\]](#page-59-3) [\[SWS\\_PduR\\_00799\]](#page-61-4) [\[SWS\\_PduR\\_00807\]](#page-60-4) [\[SWS\\_PduR\\_00815\]](#page-57-3) [\[SWS\\_PduR\\_00819\]](#page-52-4) [\[SWS\\_PduR\\_00824\]](#page-31-2) [\[SWS\\_PduR\\_00828\]](#page-33-3) [\[SWS\\_PduR\\_00912\]](#page-40-0) [\[SWS\\_PduR\\_00913\]](#page-40-1) [\[SWS\\_PduR\\_00914\]](#page-40-2)

[\[SWS\\_PduR\\_00670\]](#page-61-1) [\[SWS\\_PduR\\_00824\]](#page-31-2)

[\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00767\]](#page-90-2)

[\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00767\]](#page-90-2)

[\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00767\]](#page-90-2) [\[SWS\\_PduR\\_00769\]](#page-90-3)

[\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00800\]](#page-152-3)

[\[SWS\\_PduR\\_00805\]](#page-70-1)

[\[SWS\\_PduR\\_00160\]](#page-31-1)

[\[SWS\\_PduR\\_00915\]](#page-40-3)

[\[SWS\\_PduR\\_00769\]](#page-90-3)

[\[SWS\\_PduR\\_00769\]](#page-90-3)

4

**Requirement Description Satisfied by**

the PDU Router

than one destination independent from the source shall be supported by

strategy shall be configured for each PDU to be routed by the PDU Router

consistent during the time needed to

be identified by an unique ID number

for local reception or transmission

<span id="page-28-6"></span>**[SRS\_GTW\_06030]** Routing of non-TP PDUs to more

<span id="page-28-5"></span>**[SRS\_GTW\_06032]** The non-TP transmit buffering

<span id="page-28-4"></span>**[SRS\_GTW\_06049]** PDU buffer content shall be

read this data

for unknown PDU-ID

<span id="page-28-8"></span>**[SRS\_GTW\_06097]** A Routing Configuration shall

<span id="page-28-0"></span>**[SRS\_GTW\_06103]** PDU Router error shall be provided

<span id="page-28-1"></span>**[SRS\_GTW\_06104]** PDU Router error shall be provided

<span id="page-28-2"></span>**[SRS\_GTW\_06105]** PDU Router error shall be provided in gateway case

<span id="page-28-3"></span>**[SRS\_GTW\_06106]** PDU Router error shall be provided

<span id="page-28-9"></span>**[SRS\_GTW\_06114]** The PDU Router provides an

<span id="page-28-10"></span>**[SRS\_GTW\_06115]** The PDU Router provides an

<span id="page-28-11"></span>**[SRS\_GTW\_06116]** The PDU Router provides an

<span id="page-28-12"></span>**[SRS\_GTW\_06117]** The PDU Router provides an

functionality

for FIFO handling

interface (API) for usage by COM, to use the PDU Router functionality

interface (API) for usage by DCM, to use the PDU Router functionality

interface (API) for usage by IpduM, to use the PDU Router functionality

interface (API) for usage by bus interfaces, to use the PDU Router

<span id="page-28-7"></span>**[SRS\_GTW\_06119]** Confirmation in case of multicast [\[SWS\\_PduR\\_00589\]](#page-42-2)

5

29 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[\[SWS\\_PduR\\_00615\]](#page-87-1) [\[SWS\\_PduR\\_00617\]](#page-88-1) [\[SWS\\_PduR\\_00647\]](#page-87-2) [\[SWS\\_PduR\\_00648\]](#page-87-3) [\[SWS\\_PduR\\_00649\]](#page-88-2) [\[SWS\\_PduR\\_00654\]](#page-84-2) [\[SWS\\_PduR\\_00663\]](#page-71-1) [\[SWS\\_PduR\\_00709\]](#page-85-4) [\[SWS\\_PduR\\_00710\]](#page-63-2) [\[SWS\\_PduR\\_00715\]](#page-70-3) [\[SWS\\_PduR\\_00716\]](#page-88-3) [\[SWS\\_PduR\\_00717\]](#page-70-0) [\[SWS\\_PduR\\_00726\]](#page-64-4) [\[SWS\\_PduR\\_00805\]](#page-70-1) [\[SWS\\_PduR\\_00810\]](#page-70-2) [\[SWS\\_PduR\\_00891\]](#page-68-5) [\[SWS\\_PduR\\_00892\]](#page-69-2) [\[SWS\\_PduR\\_00894\]](#page-69-3) [\[SWS\\_PduR\\_00895\]](#page-69-4) [\[SWS\\_PduR\\_00896\]](#page-89-3) [\[SWS\\_PduR\\_00897\]](#page-69-5) [\[SWS\\_PduR\\_00898\]](#page-69-6)

[\[SWS\\_PduR\\_00375\]](#page-95-2) [\[SWS\\_PduR\\_00381\]](#page-98-3) [\[SWS\\_PduR\\_00507\]](#page-95-3) [\[SWS\\_PduR\\_00512\]](#page-94-2) [\[SWS\\_PduR\\_00518\]](#page-96-1) [\[SWS\\_PduR\\_00800\]](#page-152-3)

[\[SWS\\_PduR\\_00700\]](#page-64-3) [\[SWS\\_PduR\\_00701\]](#page-64-2) [\[SWS\\_PduR\\_00710\]](#page-63-2) [\[SWS\\_PduR\\_00721\]](#page-63-3) [\[SWS\\_PduR\\_00722\]](#page-63-4) [\[SWS\\_PduR\\_00723\]](#page-63-1) [\[SWS\\_PduR\\_00724\]](#page-63-0) [\[SWS\\_PduR\\_00726\]](#page-64-4) [\[SWS\\_PduR\\_00727\]](#page-64-1) [\[SWS\\_PduR\\_00732\]](#page-65-1) [\[SWS\\_PduR\\_00736\]](#page-64-5) [\[SWS\\_PduR\\_00769\]](#page-90-3)

[\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3)

[\[SWS\\_PduR\\_00317\]](#page-58-2) [\[SWS\\_PduR\\_00551\]](#page-56-0) [\[SWS\\_PduR\\_00637\]](#page-56-1) [\[SWS\\_PduR\\_00663\]](#page-71-1) [\[SWS\\_PduR\\_00687\]](#page-61-2) [\[SWS\\_PduR\\_00689\]](#page-61-3) [\[SWS\\_PduR\\_00696\]](#page-55-0) [\[SWS\\_PduR\\_00697\]](#page-56-2) [\[SWS\\_PduR\\_00705\]](#page-56-3) [\[SWS\\_PduR\\_00707\]](#page-58-3) [\[SWS\\_PduR\\_00708\]](#page-57-0) [\[SWS\\_PduR\\_00740\]](#page-56-4) [\[SWS\\_PduR\\_00794\]](#page-54-0) [\[SWS\\_PduR\\_00797\]](#page-34-3) [\[SWS\\_PduR\\_00798\]](#page-34-4) [\[SWS\\_PduR\\_00799\]](#page-61-4) [\[SWS\\_PduR\\_00808\]](#page-58-1) [\[SWS\\_PduR\\_00810\]](#page-70-2) [\[SWS\\_PduR\\_00811\]](#page-58-5) [\[SWS\\_PduR\\_00813\]](#page-57-1) [\[SWS\\_PduR\\_00814\]](#page-57-2) [\[SWS\\_PduR\\_00815\]](#page-57-3) [\[SWS\\_PduR\\_00818\]](#page-56-5) [\[SWS\\_PduR\\_00826\]](#page-49-2) [\[SWS\\_PduR\\_00829\]](#page-49-3) [\[SWS\\_PduR\\_00830\]](#page-55-1) [\[SWS\\_PduR\\_00831\]](#page-55-2) [\[SWS\\_PduR\\_00832\]](#page-55-3) [\[SWS\\_PduR\\_00833\]](#page-55-4) [\[SWS\\_PduR\\_00835\]](#page-55-5)

[\[SWS\\_PduR\\_00218\]](#page-41-4) [\[SWS\\_PduR\\_00589\]](#page-42-2) [\[SWS\\_PduR\\_00701\]](#page-64-2) [\[SWS\\_PduR\\_00765\]](#page-47-1) [\[SWS\\_PduR\\_00806\]](#page-61-5) [\[SWS\\_PduR\\_00912\]](#page-40-0) [\[SWS\\_PduR\\_00913\]](#page-40-1) [\[SWS\\_PduR\\_00914\]](#page-40-2)

[\[SWS\\_PduR\\_00825\]](#page-49-4) [\[SWS\\_PduR\\_00901\]](#page-36-5) [\[SWS\\_PduR\\_00902\]](#page-37-1) [\[SWS\\_PduR\\_00903\]](#page-37-2) [\[SWS\\_PduR\\_00904\]](#page-37-3) [\[SWS\\_PduR\\_00905\]](#page-37-4)

[\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00767\]](#page-90-2) [\[SWS\\_PduR\\_00769\]](#page-90-3)

[\[SWS\\_PduR\\_00899\]](#page-88-4)

[\[SWS\\_PduR\\_00369\]](#page-93-1)

[\[SWS\\_PduR\\_00915\]](#page-40-3)

4

**Requirement Description Satisfied by**

enabled and disabled if required

TP (ISO 15765-2) shall be supported

method that enables COM layer to request cancellation of I-PDU

interface (API) for usage by bus network management, to use the PDU Router functionality for partial

shall be configured for each PDU to be routed by the PDU Router

shall behave such that the source module does not need to know that there is more than one destination

than one source to one destination using a FIFO shall be supported by

interface (API) for usage by Dds, to use the PDU Router functionality

**Table 6.1: Requirements Tracing**

30 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-29-4"></span>**[SRS\_GTW\_06120]** A predefined set of PDUs shall be

<span id="page-29-7"></span>**[SRS\_GTW\_06121]** J1939 TP as an alternative to CAN

<span id="page-29-3"></span>**[SRS\_GTW\_06122]** The PDU Router shall provide a

<span id="page-29-6"></span>**[SRS\_GTW\_06123]** The PDU Router shall provide an

transmission

networking

<span id="page-29-0"></span>**[SRS\_GTW\_06124]** The TP transmit buffering strategy

<span id="page-29-2"></span>**[SRS\_GTW\_06125]** Multicast implementation in PduR

<span id="page-29-1"></span>**[SRS\_GTW\_06126]** Routing of non-TP PDUs from more

<span id="page-29-5"></span>**[SRS\_GTW\_06130]** The PDU Router provides an

module configured

the PDU Router

<span id="page-30-0"></span>**7 Functional Specification**

(upper layer modules), see [Figure](#page-14-1) [1.1.](#page-14-1)

• **PDU Reception to local module(s)**:

more upper layer modules,

layer module (fan-in reception)

layer modules on request of one upper layer module,

via the same or other Transport Protocol module(s)

interface/transport protocol module (fan-in gatewaying).

layer module.

classes of operations:

• **PDU Gateway**:

ule(s)

is not supported.

The PDU Router module is an I-PDU transfer unit placed above Communication Interface and Transport Protocol modules (lower layer modules) and below Com and Dcm

Beside the PDU Router module there is the I-PDU Multiplexer (IpduM) module [\[4\]](#page-20-6) that provides support for multiplexed I-PDUs. The IpduM has to be considered as an upper layer module when it calls the PDU Router module to Transmit multiplexed I-PDUs or when it is called by the PDU Router module for the RxIndication or TxConfirmation of multiplexed I-PDUs or to provide data via TriggerTransmit. In case the IpduM calls the PDU Router module to forward a TxConfirmation or an RxIndication to an upper layer (e.g. Com) or when it is called by the PDU Router module to update an I-PDU belonging to a multiplexed I-PDU it has to be considered as lower

From the ECU point of view, the PDU Router module can perform three different

**–** receive I-PDUs from one lower layer module and forward them to one or

**–** receive I-PDUs from multiple lower layer modules and forward them to one

1. receive I-PDUs from a Communication Interface module and transmit the I-PDUs immediately via the same or other Communication Interface mod-

2. receive I-PDUs from a Transport Protocol module and transmit the I-PDUs

3. receive I-PDUs from multiple lower layer Communication Interface/Transport Protocol modules and transmit the I-PDU to one lower layer communication

The combination of PDU Reception and PDU Gateway is allowed. Example: The Com module is receiving an I-PDU in the same time that it is gatewayed to another lower layer module. However the combination of PDU Reception and fan-in PDU Gatewaying

31 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• **PDU Transmission from local module(s)**: transmit I-PDUs to one or more lower

*Upstream requirements:* [SRS\\_GTW\\_06103,](#page-28-0) [SRS\\_GTW\\_06104,](#page-28-1) [SRS\\_GTW\\_06105,](#page-28-2) [SRS\\_GTW\\_-](#page-28-3)

dWhen the PduR reports a development, runtime, or transient error, it shall use the moduleId of the caller module as instanceId when calling the Default Error Tracer

For example: When an error is detected during the PduR\_FrIfRxIndication, Det\_ReportError(51 (Module id of PduR), 61 (ModuleId (used as InstanceId) of

Note: The standardized module ID is found in the List of Basic Software Modules document [\[2\]](#page-20-4). The parameter [PduRBswModuleRef](#page-131-0) identifies the module used. With this information the moduleId can be retrieved in the BswModuleDescription.module

dThe PDU Router module shall transfer an I-PDU without modification in a consistent

An I-PDU is identified by the I-PDU ID and/or the symbolic name (i.e. the Symbolic NameValue of the container of the I-PDU [\[5,](#page-20-7) Specification of ECU Configuration]). For post-build the I-PDU ID is required because the I-PDU must be identified after the PDU Router module is compiled. If the PDU Router module is pre-compile (i.e. in source code) the symbolic names may be used, see [\[5,](#page-20-7) Specification of ECU Configu-

Each BSW module that handles I-PDUs and provides an API for I-PDUs must contain a list of I-PDU IDs [\[5\]](#page-20-7). This means that each called module will have a look-up table

Example: The Com module calls PduR\_ComTransmit (here the PDU Router module configuration contains the I-PDU ID), the PDU Router module will call CanIf\_Transmit (here the CanIf module configuration contains the I-PDU ID), the CanIf will call PduR\_CanIfTxConfirmation (here the PDU Router module configuration contains the I-PDU ID), and PDU Router module will call Com\_TxConfirmation (here the Com module configuration contains the I-PDU ID). The example is illustrated in the following

32 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-31-2"></span>**[SWS\_PduR\_00824]**

<span id="page-31-0"></span>**7.1 I-PDU handling**

*Upstream requirements:* [SRS\\_GTW\\_06049](#page-28-4)

[Figure](#page-32-2) [7.1](#page-32-2) (only I-PDU ID is shown as parameter):

<span id="page-31-1"></span>**[SWS\_PduR\_00160]**

identifying the I-PDU.

module.c

Id.

ration].

[06106](#page-28-3)

FrIf), 0x42, [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-73-3)) shall be called.

manner from the source module to the destination module(s).c

<span id="page-32-2"></span>**Figure 7.1: I-PDU ID Example**

dThe PDU Router module shall identify a routing path uniquely by the combination of source module I-PDU ID (located in the PDU Router configuration) and destination

dThe PDU Router module shall convert the I-PDU ID to the destination module(s) for

Example: The Com module transmits an I-PDU to CanIf and LinIf. The PduR\_Com Transmit is called. The PDU Router module will convert the source I-PDU ID (PDU Router module configuration) to one I-PDU ID for LinIf (LinIf module configuration) and one I-PDU ID for CanIf (CanIf module configuration). The PduInfoType value received from the Com module is copied to the CanIf and LinIf modules without

Example: The LinIf will call PduR\_LinIfTxConfirmation with an I-PDU ID and, dependent on the success of the transmission, with a [result](#page-93-2) E\_OK (successful transmission) or E\_NOT\_OK (not successful transmission). Then the PDU Router module will convert this I-PDU ID and forward the call to Com using Com\_TxConfirmation

33 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

I-PDU IDs (located in the called destination module configurations).c

both Transmit path and TxConfirmation/RxIndication path.c

with the converted I-PDU ID and the received [result](#page-93-2).

<span id="page-32-0"></span>**[SWS\_PduR\_00161]**

<span id="page-32-1"></span>**[SWS\_PduR\_00766]**

change.

*Upstream requirements:* [SRS\\_GTW\\_06003](#page-26-1)

*Upstream requirements:* [SRS\\_GTW\\_06003](#page-26-1)

<span id="page-33-2"></span>**[SWS\_PduR\_00162]**

in the configuration.c

<span id="page-33-3"></span>**[SWS\_PduR\_00828]**

*Status:* DRAFT

<span id="page-33-4"></span>**[SWS\_PduR\_CONSTR\_00920]**

<span id="page-33-0"></span>**7.1.1 Buffering concept**

• TP gateways.

<span id="page-33-1"></span>**7.1.1.1 Type of buffers**

*Upstream requirements:* [SRS\\_GTW\\_06003](#page-26-1)

*Upstream requirements:* [SRS\\_GTW\\_06104,](#page-28-1) [SRS\\_GTW\\_06105](#page-28-2)

MetaDataTypes are connected by a routing path.c

dThe PDU Router module shall only route I-PDUs according to the routing paths given

dPduR generator (validation) shall deny configurations where I-PDUs with different

dThe PDU Router shall reject the configuration if an I-PDU owned by the Dds module is routed to/from a module that is not SoAd or LdCom (see [PduRRoutingPath](#page-140-1))c

PduR shall be able to buffer I-PDUs. A routing path is expected to buffer I-PDUs when its related [PduRQueueDepth](#page-141-0) is set. As of today, I-PDU buffering is applicable only for gatewayed I-PDUs and for fan-in reception from multiple comunication interface

In the following chapter the term "FIFO" or "FIFO queue" is used as a synomym for the I-PDU buffer of the PduR. The following subsections explains the type of buffers, their

Buffers can be defined by [PduRBuffer](#page-151-1) container. There are two types of buffers from routhing paths' assingment point of view. [PduRBuffer](#page-151-1) which are not referred by any [PduRRoutingPath](#page-140-1) are called global buffers, while the ones which are referred by at least one [PduRRoutingPath](#page-140-1) are the dedicated buffers. Global buffers can be occupied by any [PduRRoutingPath](#page-140-1)s, while dedicated buffers can be occupied only by the [PduRRoutingPath](#page-140-1)s by which they are referred to via [PduRDestBufferRef](#page-142-0).

The main reason for having dedicated buffers is that functional diagnostic requests and especially OBD request have a very high priority and must not be delayed by buffer

34 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

modules to a local module. Buffering is mandatory in the following cases:

• IF gateway destinations having trigger transmit data provision,

configuration possibilities and relation to routhing paths.

allocation strategies that occur because of the lack of memory.

<span id="page-34-3"></span>**[SWS\_PduR\_00797]**

<span id="page-34-4"></span>**[SWS\_PduR\_00798]**

[PduRQueueDepth](#page-141-0).c

<span id="page-34-0"></span>**7.1.1.2 Buffering strategies**

protect those concurrent calls.

<span id="page-34-1"></span>**[SWS\_PduR\_00785]**

<span id="page-34-2"></span>**[SWS\_PduR\_00787]**

number of I-PDUs a routing path can buffer.

have a first in - first out (FIFO) behavior.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

buffer with respect to [PduRQueueDepth](#page-141-0).c

dWhen an I-PDU needs to get buffered, and the required size is not larger than the configured [PduRPduMaxLength](#page-151-2) of at least one of the free dedicated buffers ([PduR-](#page-151-1)[Buffer](#page-151-1) referenced by [PduRDestBufferRef](#page-142-0)), the PduR shall use that dedicated

dWhen an I-PDU needs to get buffered, and the required size is larger than the configured [PduRPduMaxLength](#page-151-2) of all free dedicated buffers ([PduRBuffer](#page-151-1) referenced by [PduRDestBufferRef](#page-142-0)), the PduR shall dynamically allocate a suitably sized global buffer ([PduRBuffer](#page-151-1) not referenced by any [PduRDestBufferRef](#page-142-0)s) with respect of

The type of buffering strategy is deteremined by the value of [PduRQueueDepth](#page-141-0) configuration parameter. This parameter specifies the maximum number of [PduRBuffer](#page-151-1)s a routing path can occupy simoultanously: [PduRBuffer](#page-151-1)s can be taken from the dedicated buffers and form the global buffers (for buffer types see [7.1.1.1](#page-33-1) Section). Since a [PduRBuffer](#page-151-1) can hold zero or one I-PDU, [PduRQueueDepth](#page-141-0) implicitly specifies the

If the value of [PduRQueueDepth](#page-141-0) is greater than 1, FIFO queue buffering is available. The FIFO has states, and these states may change when various PduR APIs are being called from different contexes. E.g., a [PduR\\_<SrcLo>RxIndication](#page-92-4) call could be interrupted by a [PduR\\_<DstLo>TxConfirmation](#page-92-5) call. Thus, there is a need to

dIf [PduRQueueDepth](#page-141-0) is configured to a value greater than 1, the I-PDU buffer shall

dIn case of FIFO buffering, when a new I-PDU needs to get buffered, and the FIFO

35 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

queue is not empty then the new I-PDU shall be copied as latest entry.c

<span id="page-35-2"></span>**[SWS\_PduR\_00307]**

pendent from each other.c

<span id="page-35-0"></span>**7.1.1.3 Buffer sharing**

queue with the following rules:

[DestBufferRef](#page-142-0) setting.c

to [PDUR\\_COMMON\\_QUEUE](#page-141-2).

[PDUR\\_DEDICATED\\_QUEUE](#page-141-3).

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

can be occupied by only one [PduRRoutingPath](#page-140-1).

<span id="page-35-1"></span>**7.1.1.4 Buffering in case of fan-in and multicast routings**

dIn case of multicast routing the [PduRQueueDepth](#page-141-0) and the [PduRDestBufferRef](#page-142-0) can be individually configured. This means buffers of multicast destinations are inde-

On configuration level, it is possible for a [PduRBuffer](#page-151-1) to be referred by multiple [PduRDestBufferRef](#page-142-0)s. Such [PduRBuffer](#page-151-1) can be occupied by any of the referrer [PduRRoutingPath](#page-140-1)s as dedicated buffer, but during runtime, at a specific moment, it

In case of N:1 (fan-in) and 1:N (multicast) routing, [PduRQueueingStrategy](#page-141-1) parameter determines whether Routing Paths referring to the same source or destination use a shared common queue, or whether each source/destination has its own dedicated

• **Fan-in:** all [PduRRoutingPath](#page-140-1)s shall have their [PduRQueueingStrategy](#page-141-1) set

• **Multicast:** [PduRQueueingStrategy](#page-141-1) can either be [PDUR\\_COMMON\\_QUEUE](#page-141-2) or

<span id="page-35-3"></span>**[SWS\_PduR\_CONSTR\_00871] [PduRQueueingStrategy](#page-141-1) setting constraint for fan-in/fan-out [PduRRoutingPath](#page-140-1)s that share the same source or destination.** dIn case of a fan-in or fan-out operation, all [PduRRoutingPath](#page-140-1)s that refer to the same

<span id="page-35-4"></span>**[SWS\_PduR\_CONSTR\_00872] Constraint for setting [PduRQueueingStrategy](#page-141-1) for [PduRRoutingPath](#page-140-1) destinations in a fan-in operation.** dIn case of a fan-in operation, all [PduRRoutingPath](#page-140-1)s that refer to the same destination shall have the

<span id="page-35-5"></span>**[SWS\_PduR\_CONSTR\_00873] [PduRQueueingStrategy](#page-141-1) constraint for [PduR-](#page-142-0)[DestBufferRef](#page-142-0) setting.** dIn case of fan-in or fan-out operation, where [PduRQueue](#page-141-1)[ingStrategy](#page-141-1) is set to [PDUR\\_COMMON\\_QUEUE](#page-141-2), all [PduRRoutingPath](#page-140-1)s that refer to the same source or destination shall have the same [PduRQueueDepth](#page-141-0) and [PduR-](#page-142-0)

36 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

source or destination shall have the same [PduRQueueingStrategy](#page-141-1) setting.c

[PduRQueueingStrategy](#page-141-1) set to [PDUR\\_COMMON\\_QUEUE](#page-141-2).c

<span id="page-36-0"></span>**7.1.2 I-PDU Reception to upper layer module(s)**

<span id="page-36-1"></span>**7.1.2.1 Communication Interface**

modules configured by the routing path.

*Upstream requirements:* [SRS\\_GTW\\_06012](#page-27-1)

*Upstream requirements:* [SRS\\_GTW\\_06012](#page-27-1)

that are longer/shorter than configured.

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-29-1)

check the length of the I-PDU.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06030](#page-28-6)

Example: An I-PDU is received on CanIf and forwarded to Com.

call <Up>\_RxIndication for each destination upper layer module.c

communication interface modules to one upper layer module.c

<span id="page-36-2"></span>**[SWS\_PduR\_00164]**

<span id="page-36-3"></span>**[SWS\_PduR\_00621]**

<span id="page-36-4"></span>**[SWS\_PduR\_00744]**

<span id="page-36-5"></span>**[SWS\_PduR\_00901]**

The receive operation of the PDU Router module is always finalized by an RxIndication ([PduR\\_<User:Lo>RxIndication](#page-92-4) or [PduR\\_<User:LoTp>RxIndication](#page-95-4)) from a lower layer module (Communication Interface or Transport Protocol module). The RxIndication function is originated from the lower layer either in the context of a cyclic function after polling a communication driver or in the context of an interrupt.

The source Communication Interface module indicates a received I-PDU by calling [PduR\\_<User:Lo>RxIndication](#page-92-4). The I-PDU may have multiple local destination

dThe PDU Router module shall provide 1:n routing for an I-PDU received from a Com-

Note: An I-PDU may be received by one or more upper layer modules in the same time

dWhen the [PduR\\_<User:Lo>RxIndication](#page-92-4) is called the PDU Router module shall

dIf an I-PDU received by a local module is directly forwarded, the PDU Router shall not

Since the PDU Router module will not buffer this I-PDU it does not have to reject I-PDU

dThe PDU Router module shall provide n:1 routing for I-PDUs received from multiple

37 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

munication Interface module and routed to one or more upper layer module(s).c

as gatewayed to one or more Communication Interface destinations, see [7.1.4.](#page-47-0)

<span id="page-37-1"></span>**[SWS\_PduR\_00902]**

<span id="page-37-2"></span>**[SWS\_PduR\_00903]**

<span id="page-37-3"></span>**[SWS\_PduR\_00904]**

<span id="page-37-4"></span>**[SWS\_PduR\_00905]**

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-29-1)

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-29-1)

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-29-1)

the PDU Router shall buffer the I-PDU.c

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-29-1)

upper layer module configured per routing path.

to the upper layer, if available.c

<span id="page-37-0"></span>**7.1.2.2 Transport Protocol**

layer modules.

Cluster).

dThe PDU Router module shall optionally support a reception FIFO in case of n:1 routing from multiple communication interface modules to one upper layer module.c

Note: If the user cannot rule out the possibility of concurrent requests for an n:1 routing

dIf [PduR\\_<User:Lo>RxIndication](#page-92-4) is called for a n:1 routing point without a FIFO configured and the <Up>\_RxIndication call of the most recent request has not returned, the PDU Router shall return immediately without calling <Up>\_RxIndication

dIf [PduR\\_<User:Lo>RxIndication](#page-92-4) is called for a n:1 routing point with a FIFO configured and the <Up>\_RxIndication call of the most recent request has not returned,

dAfter <DstUp>\_RxIndication, called with an I-PDU from the FIFO buffer returns, the I-PDU shall be removed from the FIFO and the next FIFO entry shall be provided

The standard use case for reception of I-PDU through Transport Protocol is only one

In case of multiple Software Clusters, this I-PDU may also be received by several upper

Example: A functional addressed request is received from the CanTp module (residing in the Host Software Cluster) and routed to two Dcm module instances (residingin different Application Software Clusters on the same partition as the Host Software

In case source and destination reside on different partitions the inter-partition routing

38 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

principles described in section [7.11](#page-74-3) need to be taken in account.

point, a FIFO is required to serialize the concurrent reception requests.

and report [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-73-3) to the DET module.c

**7.1.2.2.1 1:1 routing for an I-PDU received from a source transport protocol**

In case of a Transport Protocol module the PDU Router module is first notified with a start of reception notification when receiving a first frame (FF) or Single Frame (SF). This call is be forwarded to the related upper layer module by calling <Up>\_StartOf Reception. The payload of each segment (N-PDU) is to be copied in the upper layer destination module within the subsequent <Up>\_CopyRxData calls. After reception of the last N-PDU the Transport Protocol module will indicate the PDU Router module that the complete I-PDU has been received and the PDU Router module will forward this indication to the related upper layer module by calling <Up>\_TpRxIndication.

dThe PDU Router module shall provide 1:1 routing for an I-PDU received from a source

Example: A functional addressed request (in a SF) is received from the CanTp module

dWhen a source Transport Protocol module indicates the start of a reception of a PDU that has only upper layer destination using [PduR\\_<User:LoTp>StartOfRe](#page-95-5)[ception](#page-95-5), the PDU Router module shall forward the request to the upper layer desti-

dThe PDU Router shall forward the return value of the <Up>\_StartOfReception to

dWhen a source Transport Protocol module requests the PDU Router module to copy the received data using [PduR\\_<User:LoTp>CopyRxData](#page-94-3), the PDU Router module shall forward the request to the upper layer destination module by calling <Up>\_Copy

39 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Transport Protocol module and routed to one upper layer destination module.c

**module**

<span id="page-38-2"></span>**[SWS\_PduR\_00673]**

<span id="page-38-1"></span>**[SWS\_PduR\_00549]**

<span id="page-38-3"></span>**[SWS\_PduR\_00623]**

<span id="page-38-0"></span>**[SWS\_PduR\_00428]**

RxData.c

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06104](#page-28-1)

the source Transport Protocol module.c

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

nation module by calling <Up>\_StartOfReception.c

and routed to the Dcm module.

<span id="page-39-0"></span>**[SWS\_PduR\_00429]**

<span id="page-39-3"></span>**[SWS\_PduR\_00207]**

**module**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

<span id="page-39-1"></span>**[SWS\_PduR\_00916]**

<span id="page-39-2"></span>**[SWS\_PduR\_00917]**

*Status:* DRAFT

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

<UpTp>\_RxIndication will be called in this order.c

ules.c

tion.c

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06104](#page-28-1)

dWhen a source Transport Protocol module calls [PduR\\_<User:LoTp>RxIndica](#page-95-4)[tion](#page-95-4) indicating reception of the complete I-PDU, the PDU Router module shall forward the indication to the upper layer destination module by calling <Up>\_TpRxIndica-

dIf the source Transport Protocol module reports an error using [PduR\\_<User:LoTp>](#page-95-4) [RxIndication](#page-95-4), the PDU Router module shall not perform any error handling other

**7.1.2.2.2 1:n forwarding for an I-PDU received from a source transport protocol**

dThe PDU Router module shall provide 1:n forwarding for an IPDU received from a source Transport Protocol module and routed to several upper layer destination mod-

If the I-PDU is received by more than one local upper layer modules, the forwarding to these upper layers is handled similar to direct Transport Protocol gatewaying. The PduR buffers 1:n forwarding PDUs in dedicated buffers ([PduRBuffer](#page-151-1)s) configured via [PduRDestBufferRef](#page-142-0) and informs the upper layers in the context of RxIndication.

dWhen a successful RxIndication is received by PduR from the lower layer, the module shall initiate a reception session for each configured upper layer destination: <UpTp>\_StartOfReception, <UpTp>\_CopyRxData, and

40 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

than forwarding the RxIndication to the upper layer module.c

<span id="page-40-0"></span>**[SWS\_PduR\_00912]**

layer module.

<span id="page-40-1"></span>**[SWS\_PduR\_00913]**

<span id="page-40-2"></span>**[SWS\_PduR\_00914]**

tive upper layer module.c

tive upper layer module.c

*Status:* DRAFT

<span id="page-40-3"></span>**[SWS\_PduR\_00915]**

*Status:* DRAFT

vidually for each destination.c

*Status:* DRAFT

*Status:* DRAFT

[06125](#page-29-2)

[06125](#page-29-2)

[06125](#page-29-2)

[06125](#page-29-2)

**7.1.2.2.3 Handling I-PDUs with unknown length**

reception without further interaction with the upper layer.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105,](#page-28-2) [SRS\\_GTW\\_-](#page-29-2)

dIn case of several local destinations, the PduR shall perform the error handling indi-

The other destinations should not be affected by the error of one destination upper

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105,](#page-28-2) [SRS\\_GTW\\_-](#page-29-2)

dWhen an error is returned by <Provider:UpTp>\_StartOfReception for a multicast with several local destinations, the PduR shall stop the respective upper layer

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105,](#page-28-2) [SRS\\_GTW\\_-](#page-29-2)

dWhen <Provider:UpTp>StartOfReception returns BUFREQ\_OK, but the available buffer is too small to receive the whole message, the PduR shall call <Provider:UpTp>\_TpRxIndication with result = E\_NOT\_OK for the respec-

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105,](#page-28-2) [SRS\\_GTW\\_-](#page-29-2)

dWhen <Provider:UpTp>\_CopyRxData returns an error, the PduR shall call <Provider:UpTp>\_TpRxIndication with result = E\_NOT\_OK for the respec-

The PduR is able to handle unknown length I-PDUs (i.e. streaming type of data) using

41 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the TP API. The definition of unknown length is indicated by [TpSduLength](#page-96-2)=0.

<span id="page-41-3"></span>**[SWS\_PduR\_00821]**

firmation (Transport Protocol).

to lower layer destination(s).

<span id="page-41-2"></span>**[SWS\_PduR\_00629]**

<span id="page-41-1"></span>**7.1.3.1 Multicast**

<span id="page-41-4"></span>**[SWS\_PduR\_00218]**

[Length](#page-96-2)=0.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029](#page-27-2)

<span id="page-41-0"></span>**7.1.3 I-PDU Transmission from upper layer module(s)**

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06026](#page-27-0)

sion from an upper layer source module.c

feature as described in Section [4.1.1.](#page-21-2)

*Upstream requirements:* [SRS\\_GTW\\_06125](#page-29-2)

[PduR\\_<User:Up>Transmit](#page-89-4) shall return E\_OK.c

dIn a local receive situation, when [PduR\\_<User:LoTp>StartOfReception](#page-95-5) is called with [TpSduLength](#page-96-2)=0, PduR shall call <Up>\_StartOfReception with [TpSdu-](#page-96-2)

The transmit operations of the lower layer destination modules are always asynchronous. This means that a transmission service request returns immediately after the I-PDU has been passed by the PDU Router module to the lower layer destination(s). If the PDU Router module is notified by lower layer destination modules via [PduR\\_<User:Lo>TxConfirmation](#page-92-5) (Communication Interface) or [PduR\\_<User:-](#page-98-4) [LoTp>TxConfirmation](#page-98-4) (Transport Protocol) after successful or failed transmission of the I-PDU, the PDU Router module will forward this confirmation to the upper layer module via <Up>\_TxConfirmation (Communication Interface) or <Up>\_TpTxCon-

The transmit operation of the PDU Router module is triggered by a PDU Transmit request from an upper layer source module and the PDU Router forwards the request

dThe I-PDU shall not be buffered in the PDU Router module in case of PDU transmis-

The multicast feature is separated to an own section since there are issues using this

dIf the provided I-PDU ID represents a group of PDUs (multicast transmit request) and at least one of the forwarded transmit requests returns successfully, the function

42 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Further requirements that are directly handled by the PDU Router module:

Note that Communication Interfaces returning with E\_OK will transmit their data either

The other Transport Protocol modules may return E\_NOT\_OK, and therefore these modules will not call the [PduR\\_<User:LoTp>CopyTxData](#page-96-3). Since the upper layer source module has been informed that at least one transmission was successful, at least one Transport Protocol module will call [PduR\\_<User:LoTp>CopyTxData](#page-96-3).

dIf there are more than one lower layer destination modules in a transmission request (1:n, n>1), all of these modules must either be Communication Interface modules or

Example: Above requirement means basically that the Com module cannot request a transmission to CanTp and CanIf modules at the same time via PduR\_ComTransmit.

dIn case of a multicast (1:n, n>1) Communication Interface transmission, the PDU Router shall call the transmit confirmation API of the upper layer module when the last transmit confirmation from a Communication Interface module which supports

Note: The above requirement even works if not all destinations provide TxConfirma-

Implementation note: When the source module requests a transmission and the PduR will make a multicast (1:n, n>1), all the I-PDUs in the request and the multicast will have different I-PDU IDs. Therefore the PduR must remember the I-PDU ID from the

There are three ways that I-PDUs can be transmitted on Communication Interface:

1. **Direct data provision** - where the upper layer module is calling the [PduR\\_-](#page-89-4) [<User:Up>Transmit](#page-89-4) function, the PDU Router module forwards the call to <Lo>\_Transmit and the data is copied by the lower Communication Interface

43 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

transmission request so the transmission can be confirmed correctly.

*Upstream requirements:* [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06030](#page-28-6)

*Upstream requirements:* [SRS\\_GTW\\_06125,](#page-29-2) [SRS\\_GTW\\_06119](#page-28-7)

Transport Protocol modules. Not a mix of them.c

transmit confirmation has been received.c

<span id="page-42-0"></span>**7.1.3.2 Communication Interface**

module in the call.

directly or via trigger transmit.

<span id="page-42-1"></span>**[SWS\_PduR\_00633]**

<span id="page-42-2"></span>**[SWS\_PduR\_00589]**

tions.

2. **Direct data provision** - where the lower Communication Interface module requests transmission of an I-PDU by using the [PduR\\_<User:Lo>Trigger-](#page-93-3)[Transmit](#page-93-3), and PDU Router module forwards the call to <Up>\_TriggerTransmit and the data is copied to the destination's buffer by the upper layer module.

3. Where the upper layer module calls the [PduR\\_<User:Up>Transmit](#page-89-4) function, the PDU Router module forwards the call to <Lo>\_Transmit and the data is not copied by the lower module (Communication Interface module). The data will later be requested by the lower layer using [PduR\\_<User:Lo>TriggerTrans-](#page-93-3)

The confirmation of the transmission of the I-PDU is the same for the **direct** and **trigger**

dWhen the Communication Interface module calls [PduR\\_<User:Lo>TxConfirma](#page-92-5)[tion](#page-92-5) the PDU Router shall call <Up>\_TxConfirmation in the upper layer module

dIf the I-PDU is transmitted by an upper layer module the PDU Router module shall not

dWhen upper layer source module calls [PduR\\_<User:Up>Transmit](#page-89-4) the PDU Router shall call <Lo>\_Transmit for each Communication Interface destination module.c

dIf singlecast (1:1) the return value of the <Lo>\_Transmit call shall be forwarded to

The upper layer module must be informed whether it has to reset the update-bits.

44 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

and forward the transmission [result](#page-93-2) from the lower to the upper layer module.c

[mit](#page-93-3).

**transmit data provision**:

*Upstream requirements:* [SRS\\_GTW\\_06012](#page-27-1)

*Upstream requirements:* [SRS\\_GTW\\_06012](#page-27-1)

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06104](#page-28-1)

check the length of the I-PDU.c

the upper layer source module.c

**7.1.3.2.1 Trigger transmit data provision**

<span id="page-43-1"></span>**[SWS\_PduR\_00627]**

<span id="page-43-2"></span>**[SWS\_PduR\_00745]**

<span id="page-43-3"></span>**[SWS\_PduR\_00625]**

<span id="page-43-0"></span>**[SWS\_PduR\_00626]**

<span id="page-44-1"></span>**[SWS\_PduR\_00430]**

<span id="page-44-2"></span>**[SWS\_PduR\_00661]**

calling <Up>\_TriggerTransmit.c

mit to the lower layer module.c

**7.1.3.2.2 Error handling**

upper layer source module.

<span id="page-44-0"></span>**7.1.3.3 Transport Protocol**

(SF) or multiple N-PDU (FF, CF, . . . ).

per layer source module.

*Upstream requirements:* [SRS\\_GTW\\_06104](#page-28-1)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

dThe PDU Router module shall forward a [PduR\\_<User:Lo>TriggerTransmit](#page-93-3) request by the Communication Interface lower layer module to the upper layer module by

dThe PDU Router module shall copy the return value from the <Up>\_TriggerTrans-

For errors occurred using singlecast or multicast over Communication Interface modules, no specific error handling is done. Errors in return values are forwarded to the

Transmitting I-PDU using Transport Protocol has two flavors, singlecast and multicast. A singlecast (1:1) transmission consists of one upper layer source module and one lower layer Transport Protocol destination module. A multicast (1:n, n>1) transmission consists of more than one lower layer Transport Protocol destination module. The PDU Router module will not check if the transmission request contains a single N-PDU

Initiation of transmission of I-PDU is made by a [PduR\\_<User:Up>Transmit](#page-89-4) request by an upper layer source module. The PduR will forward the request to one or more lower layer Transport Protocol destination modules using <Lo>\_Transmit according to the routing paths. Note that the <Lo>\_Transmit may or may not contain data.

The destination module(s) will request data by calling the [PduR\\_<User:LoTp>Copy-](#page-96-3)[TxData](#page-96-3). Retransmission (if supported by the Transport Protocol) of data is made by the RetryInfoType parameter. Finalizing the transmission the destination module(s) calls the [PduR\\_<User:LoTp>TxConfirmation](#page-98-4), which is forwarded to the up-

45 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The multicast TP transmission is described in chapter [7.1.3.3.1.](#page-45-5)

<span id="page-45-2"></span>**[SWS\_PduR\_00634]**

<span id="page-45-0"></span>**[SWS\_PduR\_00299]**

<span id="page-45-4"></span>**[SWS\_PduR\_00676]**

<span id="page-45-1"></span>**[SWS\_PduR\_00301]**

<span id="page-45-3"></span>**[SWS\_PduR\_00432]**

upper layer source module.c

<span id="page-45-5"></span>**7.1.3.3.1 Multicast transmission**

using Transport Protocol modules.

module.c

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06104](#page-28-1)

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

*Upstream requirements:* [SRS\\_GTW\\_06104](#page-28-1)

layer Transport Protocol destination module.c

dWhen an upper layer module calls the [PduR\\_<User:Up>Transmit](#page-89-4) the PDU Router module shall call <LoTp>\_Transmit for each Transport Protocol destination module.c

dWhen a Transport Protocol destination module calls [PduR\\_<User:LoTp>CopyTx-](#page-96-3)[Data](#page-96-3) the PDU Router module shall call <Up>\_CopyTxData in the upper layer source

dThe return value from the <Up>\_CopyTxData shall be forwarded to the calling lower

dIn case of singlecast the PDU Router module shall forward the confirmation [PduR\\_-](#page-98-4) [<User:LoTp>TxConfirmation](#page-98-4) from the lower layer Transport Protocol destination

dIn case of singlecast and after calling <Lo>\_Transmit then the PDU Router module shall return with the same return value to the calling [PduR\\_<User:Up>Transmit](#page-89-4) from

This subsection contains specific requirements for the multicast transmission of I-PDU

Since the 1:n, n>1 routing is made in the PDU Router module the PDU Router module must request the same data several times from the upper layer source module. Also

As the upper layer shall copy the same data several times, the PDU Router will use the RetryInfoPtr [\[6\]](#page-20-8) in order to query the same data several times. The RetryInfo

46 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the confirmation of the multicast must be handled specifically.

Ptr contains a state type called TpDataState .

module to upper layer source module using <Up>\_TpTxConfirmation.c

Therefore the transport protocol destinations do not set the TpDataState to TP\_

dWhen [PduR\\_<User:LoTp>CopyTxData](#page-96-3) is called with a TpDataState set to TP\_DATARETRY for a multicast TP transmission type routing path, PduR shall return

The multicast transmission of N-PDUs is performed in a lock-step mode, where the slowest destination dictates the rate of transmission. The use-case behind the multicast multiframe transmission is the broadcast of J1939Tp BAM messages (messages like DM1 or CommandedAddress have more than 8 Bytes and need to be broadcast to

dWhen [PduR\\_<User:LoTp>CopyTxData](#page-96-3)is called for a multicast TP transmission session for a destination which previously had already fetched more data than the upper layer buffer's read index currently points to, PduR shall return BUFREQ\_E\_BUSY.c

Implementation hint: In this case for each destination PduR must remember how many

dFor a new multicast TP transmission session, the request of [PduR\\_<User:LoTp>](#page-96-3) [CopyTxData](#page-96-3) of the first destination shall be forwarded with TpDataState set to

dFor all subsequential calls of [PduR\\_<User:LoTp>CopyTxData](#page-96-3) for the same multicast TP transmission session, PduR shall overwrite TpDataState to TP\_ DATARETRY and adjust Tx TpData Cnt to request data to be transmitted from the upper layer source buffer from the previous transmission point related to that destina-

Note: Tx TpData Cnt is an "Offset from the current position." see Specification of

47 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

bytes have been transmitted so far and also shall keep tracking.

DATARETRY.

E\_NOT\_OK.c

<span id="page-46-2"></span>**[SWS\_PduR\_00871]**

several destinations).

<span id="page-46-3"></span>**[SWS\_PduR\_00872]**

<span id="page-46-0"></span>**[SWS\_PduR\_00631]**

TP\_CONFPENDING.c

<span id="page-46-1"></span>**[SWS\_PduR\_00632]**

tion.c

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

Communication Stack Types [\[6\]](#page-20-8).

<span id="page-47-2"></span>**[SWS\_PduR\_00812]**

<span id="page-47-1"></span>**[SWS\_PduR\_00765]**

reported E\_OK.c

**7.1.3.3.2 Error handling**

<span id="page-47-3"></span>**[SWS\_PduR\_00822]**

<span id="page-47-0"></span>**7.1.4 I-PDU Gatewaying**

ules.c

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

confirm the data to the upper layer module.c

*Upstream requirements:* [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06125](#page-29-2)

handling is in the responsibility of the upper layer module.

**7.1.3.3.3 Handling I-PDUs with unknown length**

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

dAfter all Transport Protocols have received their data the PDU Router module may

dIn case of multicast transmission, the PDU Router module shall call the upper layer module using <Up>\_TpTxConfirmation after receiving the last [PduR\\_<User:-](#page-98-4) [LoTp>TxConfirmation](#page-98-4) from the lower layer Transport Protocol modules. The [re](#page-98-5)[sult](#page-98-5) parameter shall be E\_OK if at least one [PduR\\_<User:LoTp>TxConfirmation](#page-98-4)

The PDU Router module will not take specific actions on errors occurred, the errors will be forwarded to the upper layer source module via return value. Appropriate error

The PduR is able to handlle unknown length I-PDUs (i.e. streaming type of data) using

dIn a local transmit situation, when [PduR\\_<User:Up>Transmit](#page-89-4) is called with Pdu InfoType.SduLength=0 and I-PDU is routed to a TP-module, the PduR shall call <LoTp>\_Transmit with PduInfoType.SduLength=0 to all destination TP mod-

The PDU Router module supports gatewaying of I-PDUs from source bus(es) to destination bus(es), in the following manner: 1:1, 1:n, n:1, but not n:m. In addition, it is possible to forward gatewayed I-PDUs to upper layer modules. Moreover, multiple sources can be configured and enabled at the same time with one destination set, to realize a fan-in gateway. The difference from a transmission and reception from/to a

48 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the TP API. The definition of unknown length is indicated by [TpSduLength](#page-96-2)=0.

local module is that the PDU Router module must be a receiver and transmitter at the

The gateway requirements are deliberately separated to allow an efficient implementation of the PDU Router module in case gatewaying is not needed. In case the PDU Router module allows gatewaying of I-PDUs, these requirements are seen as

• I-PDUs may be gatewayed from one or multiple sources of Communication Interface modules to one (1:1 or n:1) destination. Or from a single source of a Communication Interface module to multiple destinations of Communication In-

**–** PDU Router module may set the type of buffering for each destination inde-

**–** An I-PDU may be received by destinations of upper layer module(s) at the same time as gatewayed to n destinations of Communication Interface.

**–** Both Single Frames and Multi Frames can be gatewayed to more than one destination of TP module(s) and in the meantime forwarded to one or more

**–** Multi Frames may be gatewayed "**on-the-fly gatewaying**" to one destination, meaning that complete I-PDU does not need to be received before

**–** TP gateway I-PDUs must be buffered, and the buffer depth must be fonfig-

urable. Last is best behaviour of Single Frames are not appicable.

This means the PDU Router module shall forward an I-PDU received from one lower layer module (source network) to lower layer modules (destination networks) identified

Note that in this section "Src" and "Dst" are used for the configurable APIs. This is

dAn I-PDU may only be gatewayed either between Communication Interface modules

49 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

just to be clear which call belongs to the source module and destination module.

• I-PDUs transported using TP may be gatewayed from a single or multiple sources to one destination of TP module, or from a single source to more destinations of

same time, and in some cases also provides buffering for the I-PDUs.

Following list gives an overview of the features of the I-PDU gateway:

pendently (i.e., FIFO if more than one I-PDU).

destinations of local module(s) (e.g., Dcm).

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06026](#page-27-0)

or between Transport Protocol modules, not a mix of them.c

Example: An I-PDU received from FrIf may not be gatewayed to CanTp.

starting transmission on the destination TP module

additional and not replacing previous requirements.

terface module(s) (1:n I-PDU gateway).

TP module(s), with the following scope:

by the provided I-PDU ID.

<span id="page-48-0"></span>**[SWS\_PduR\_00638]**

<span id="page-49-4"></span>**[SWS\_PduR\_00825]**

<span id="page-49-2"></span>**[SWS\_PduR\_00826]**

<span id="page-49-3"></span>**[SWS\_PduR\_00829]**

is preserved on the destination.c

<span id="page-49-0"></span>**7.1.4.1 Communication interface**

of module (not local module however).

destination module(s) (1:n gatewaying).c

below:

<span id="page-49-1"></span>**[SWS\_PduR\_00436]**

*Upstream requirements:* [SRS\\_GTW\\_06126](#page-29-1)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

shall in addition to the I-PDU also buffer the Meta Data.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06030](#page-28-6)

dIt shall be possible in a gatewaying situation, to gateway I-PDUs in a n:1 fashion.c

dIf using n:1 gatewaying the PduR shall ensure that the sequence of incoming I-PDUs

dIn a gateway situation, Meta Data is contained and buffering is needed, the PduR

An I-PDU can be configured to be received on one Communication Interface module and gatewayed to n destinations of Communication Interface modules including local module(s), i.e. 1:n gatewaying; or received on one or more communication interface modules, and be gatewayed to one lower layer communication interface module (i.e n:1 gatewaying). Parallel source requests shall be serialized using a FIFO: all I-PDUs shall be put into the same common FIFO in an ordered way. For gatewaying it is also possible to configure a buffer for each lower layer Communication Interface destination

General requirements applicable for Communication Interface type gateways are listed

dThe PDU Router module shall support routing of I-PDUs between a source Communication Interface module and one or more destinations of Communication Interface

50 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Note: Combined forwarding and gatewaying in n:1 fashion is not supported.

<span id="page-50-0"></span>**[SWS\_PduR\_00437]**

<span id="page-50-2"></span>• **[SWS\_PduR\_00303]**

<span id="page-50-3"></span>• **[SWS\_PduR\_00306]**

**7.1.4.1.1 Buffered gatewaying**

Section.

<span id="page-50-1"></span>**[SWS\_PduR\_00746]**

mitted I-PDU any longer.c

*Upstream requirements:* [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06032](#page-28-5)

Lo>TriggerTransmit call from the <DstLo> module.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

shall copy the data of the I-PDU up to smallest of the following values:

PDU Router).c

*Upstream requirements:* [SRS\\_GTW\\_06012](#page-27-1)

dThe PDU Router module shall support routing of I-PDUs between Communication Interface modules with immediate transmission (without rate generation by

Routing of I-PDUs between Communication Interface modules with different period or rate (rate conversion) is not supported, this can be done via the Com module using

There are two flavors of gatewaying an I-PDU depending on the the Communication

d**Direct data provision**: The [PduRDestPduDataProvision](#page-144-1) of the destination I-PDU is configured to [PDUR\\_DIRECT](#page-144-2). When <DstLo>\_Transmit is called the <DstLo> module copies the data and the PDU Router does not buffer the trans-

d**Trigger transmit data provision**: The [PduRDestPduDataProvision](#page-144-1) of the destination I-PDU is configured to [PDUR\\_TRIGGERTRANSMIT](#page-144-3). When <Dst Lo>\_Transmit is called the <DstLo> module does not copy the data and the PDU Router module shall buffer the I-PDU and wait for the PduR\_<Dst

Please note that, for Communication Interface gateway destinations having [PDUR\\_-](#page-144-2) [DIRECT](#page-144-2) type [PduRDestPduDataProvision](#page-144-1), buffering is not mandatory. See [7.1.1.2](#page-34-0)

It is possible that an I-PDU that will be gatewayed will have different lengths. Therefore:

dIn case the I-PDU is buffered in the PDU Router module: The PDU Router module

51 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

signal gateway. In this case the I-PDU has to be routed to the Com module.

Interface destination module. The used flavor is controlled by the configuration:

• the received data length (PduLength of received I-PDU)

I-PDU shall be dropped.

than the length of the destination I-PDU.

was copied to the buffer as SduLength.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

<span id="page-51-2"></span>**[SWS\_PduR\_00784]**

<span id="page-51-3"></span>**[SWS\_PduR\_00793]**

<span id="page-51-0"></span>**[SWS\_PduR\_00665]**

<span id="page-51-1"></span>**[SWS\_PduR\_00667]**

c

• the configured length of the destination I-PDU. In this case the rest of the received

Note: [\[SWS\\_PduR\\_00746\]](#page-50-1) gives the possibility to avoid buffer over run when [PduR\\_](#page-93-3) [<DstLo>TriggerTransmit](#page-93-3) is called. The dedicated buffer length can not be greater

dIf **direct data provision** is used with a FIFO: when the I-PDU is transmitted from the PduR buffer to the destination module, the PduR shall pass the number of bytes which

dIf **direct data provision** is used with a FIFO: the PduR shall enqueue new data in the FIFO when PduR\_<SrcLo>RxIndication is called and the last transmission of the

dIf **direct data provision** is used with a FIFO: when PduR\_<SrcLo>RxIndication is called and the FIFO queue is empty and no confirmation is outstanding for the same

dIf **direct data provision** is used with a FIFO: when PduR\_<DstLo>TxConfirmation is called and the FIFO queue is not empty <DstLo>\_Transmit shall be called with the oldest I-PDU of the FIFO. The transmitted I-PDU shall be removed afterwards.c

Note: If [PDUR\\_COMMON\\_QUEUE](#page-141-2) is used, the <DstLo>\_Transmit cannot be called till

52 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

same PDU has not yet been confirmed via PduR\_<DstLo>TxConfirmation.c

PDU, <DstLo>\_Transmit shall be called directly. The FIFO stays empty.c

all the active destinations fetched the current PDU instance from the FIFO.

<span id="page-52-2"></span>**[SWS\_PduR\_00786]**

<span id="page-52-3"></span>**[SWS\_PduR\_00662]**

<span id="page-52-0"></span>**[SWS\_PduR\_00640]**

<span id="page-52-4"></span>**[SWS\_PduR\_00819]**

<span id="page-52-1"></span>**[SWS\_PduR\_00666]**

do anything.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

*Upstream requirements:* [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06105](#page-28-2)

teresting (except for FIFO of a **direct data provision** I-PDU).

*Upstream requirements:* [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06105](#page-28-2)

and not process the TriggerTransmit call any further.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

does mean that the PDU shall not be removed from the PduR buffer.

queued into the FIFO and <DstLo>\_Transmit shall be called.c

dIf **trigger transmit data provision** is used with a FIFO: when PduR\_<SrcLo>Rx Indication is called and the FIFO queue is empty the received I-PDU shall be en-

dIf **trigger transmit data provision** is used with a FIFO: when the destination comunication interface module is requesting the I-PDU buffer using [PduR\\_<DstLo>Trigger](#page-93-3)

Note that for a gateway of an I-PDU the [PduR\\_<DstLo>TxConfirmation](#page-92-5) is not in-

dIf the Communication Interface destination module confirms the transmission of the I-PDU (successful or failed) using [PduR\\_<DstLo>TxConfirmation](#page-92-5) and destination is not a **direct data provision** PDU with FIFO buffer, the PDU Router module shall not

dIf **trigger transmit data provision** is used with a FIFO: when [PduR\\_<DstLo>Trig](#page-93-3)[gerTransmit](#page-93-3) is called to copy an I-PDU from the PduR buffer to the destination module, the PduR shall check the lower layer's buffer size provided as SduLength. In case the buffer is too small for the stored PDU data, the PduR shall return E\_NOT\_OK

Note: Not processing the TriggerTransmit call as defined in [\[SWS\\_PduR\\_00819\]](#page-52-4)

dIf **trigger transmit data provision** is used with a FIFO: when [PduR\\_<DstLo>Trig](#page-93-3)[gerTransmit](#page-93-3) is called and will return E\_OK according to [\[SWS\\_PduR\\_00819\]](#page-52-4), the oldest FIFO entry shall be copied and then removed. If afterwards the FIFO queue is not empty <DstLo>\_Transmit shall be called with the oldest I-PDU of the FIFO.c

53 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[Transmit](#page-93-3) and the FIFO is empty the return value E\_NOT\_OK shall be used.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06105](#page-28-2)

Note: In case of the destination module is FrIf the FrIfCounterLimit of the PDU needs to be configured > 1 because the new transmit will be called before the counter is decremented. For LinIf there is no such a constraint, however FIFO queue routing to

Note: If [PDUR\\_COMMON\\_QUEUE](#page-141-2) is used, the oldest FIFO element cannot be removed till all the active destinations fetched that PDU instance. In addition the

dIf **trigger transmit data provision** is used with **last-is-best buffering** [\(](#page-141-0)

The reason why it must be stored for **trigger transmit data provision** is that the Communication Interface destination may transmit the I-PDU according to a schedule. Then the Communication Interface will call the [PduR\\_<DstLo>TriggerTransmit](#page-93-3) without

Immediate gatewaying means that an I-PDU must be gatewayed without any buffering mechanism of PduR. This can be realized only by Communication Interface gateways

It is possible that an I-PDU that will be gatewayed will have different lengths. Therefore:

dIn case the I-PDU is gatewayed without buffering in the PDU Router, the PDU Router

• or the configured data length of the destination I-PDU (PduLength of [PduR-](#page-144-4)

An I-PDU can be configured to be received on one transport protocol module and gatewayed to n lower layer transport protocol modules, i.e. 1:n gatewaying; or received

54 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

shall forward the length of the I-PDU up to the smallest of the following values:

• either the received data length (PduLength of received I-PDU)

[PduRQueueDepth](#page-141-0) set to 1): the PDU Router shall buffer the latest I-PDU.c

sporadic frames is not supported.

*Upstream requirements:* [SRS\\_GTW\\_06032](#page-28-5)

a preceding <DstLo>\_Transmit call.

having destination direct data provision type.

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

**7.1.4.1.2 Immediate gatewaying**

<span id="page-53-2"></span>**[SWS\_PduR\_00809]**

<span id="page-53-0"></span>**[SWS\_PduR\_00783]**

[DestPdu](#page-144-4)

<span id="page-53-1"></span>**7.1.4.2 Transport Protocol**

c

<DstLo>\_Transmit call as well shall be postponed.

on one or n transport protocol module, and gatewayed to one lower layer transport protocol module fan-in (i.e n:1) gatewaying. Parallel source requests shall be serialized using a FIFO: all I-PDUs shall be put into the same common FIFO in an ordered way.

Gatewaying transport protocol I-PDUs can be performed either in a direct way as a complete I-PDU (complete set of N-PDUs building up the I-PDU is received before transmitted) or in a routing on-the-fly way as fragmented I-PDUs where a configured

On-the-fly routing will only work for the first SDU if n:1 gatewaying is configured. However, if routing on-the-fly is combined with fan-in gatewaying and there are parallel gatewaying requests from multiple sources on run-time, then only the first one can be on-the-fly gatewayed, while the other ones will be direct gatewayed after the gateway-

In general the PDU Router will gateway the payload only, and will not be aware of Transport Protocol details such as SF, FF, CF, PCI etc. But the PduR shall also support gatewaying of I-PDUs with MetaData, configured using the MetaDataType of the global PDU. This type of I-PDUs requires no special treatment during interface routing or forwarding, but for TP routing, the additional information has to be forwarded separately. The following requirement is relevant both for direct gatewaying and **on-the-fly**

dThe MetaData of I-PDUs provided by PduR\_<SrcLoTp>StartOfReception shall

On a Transport Protocol module an I-PDU can be transported in multiple N-PDUs (FF and CFs) or in a single N-PDU (SF). One use-case is that an I-PDU transported in multiple N-PDUs is not multicast (i.e., physical addressing) and in single N-PDU may be multicast (i.e. functional addressing). Another use-case is multicast of a Multi Frame

For example: A SF received on CAN and shall be transmitted on two LIN busses. The received SF can carry up to data 6 bytes but a SF on LIN only up to data 5 bytes. Therefore the SF on CAN is limited to data 5 bytes if gatewayed to the two LIN busses.

Note that an I-PDU transported over Transport Protocol modules may also be gatewayed frame by frame directly through the Communication Interfaces (i.e. by gatewaying the N-PDUs directly). This requires no special treatment here of the PDU Router module and can be handled by gatewaying through Communication Interface modules, see Section [7.1.4.1.](#page-49-0) However, this requires that the source and destination busses

55 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

number of bytes ([PduRTpThreshold](#page-142-1)) are received before transmission.

ing of the previous source is finished.

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

be stored and provided with the I-PDU to <DstLoTp>\_Transmit.c

message to a local receiver and to multiple gateway destinations.

have exactly same packing of N-PDUs (e.g. from CAN to CAN).

**gatewaying**:

<span id="page-54-0"></span>**[SWS\_PduR\_00794]**

<span id="page-55-1"></span>**[SWS\_PduR\_00830]**

<span id="page-55-2"></span>**[SWS\_PduR\_00831]**

<span id="page-55-3"></span>**[SWS\_PduR\_00832]**

<span id="page-55-4"></span>**[SWS\_PduR\_00833]**

<span id="page-55-5"></span>**[SWS\_PduR\_00835]**

<span id="page-55-0"></span>**[SWS\_PduR\_00696]**

tination).c

is received.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

be stored and not to be forwarded to the desintation TP.

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

PDU Router may free the already copied data.c

then PduR shall enqueue the I-PDU instance into the FIFO.c

dWhen PduR\_<SrcLoTp>StartOfReception the PduR shall allocate enough buffers ([\[SWS\\_PduR\\_00797\]](#page-34-3), [\[SWS\\_PduR\\_00798\]](#page-34-4)) from [PduRBuffer](#page-151-1) (for each des-

dThe PduR shall start transmission on destination Transport Protocol when either [PduRTpThreshold](#page-142-1) or complete (PduR\_<DstLoTp>RxIndication is called) I-PDU

dIf another PduR\_<SrcLoTp>StartOfReception for same routing path(s) is called,

dWhen PduR\_<DstLoTp>TxConfirmation is received from Transport Protocol destination module, the PduR shall start transmission of next I-PDU if FIFO is not empty.c

dIf FIFO queue is already containing at least one entry the received message shall be stored in the FIFO, and <DstLoTp>\_Transmit shall be called as soon as this FIFO queue entry is due for transmission (i.e. when this message is first on the FIFO).c

Note: The effect of **on-the-fly gatewaying** using FIFO is that it will be a faster way to gateway the TP messages. Obviously if the FIFO is not empty then the message must

dIf PduR\_<DstLoTp>CopyTxData is called and state is TP\_DATACONF then the

56 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-56-1"></span>**[SWS\_PduR\_00637]**

<span id="page-56-4"></span>**[SWS\_PduR\_00740]**

<span id="page-56-5"></span>**[SWS\_PduR\_00818]**

(gateway) TP buffer.c

<span id="page-56-0"></span>**[SWS\_PduR\_00551]**

<span id="page-56-2"></span>**[SWS\_PduR\_00697]**

<span id="page-56-3"></span>**[SWS\_PduR\_00705]**

data.c

**7.1.4.2.1 Direct gatewaying**

rently available data respectively.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

the PDU Router shall free the I-PDU buffer for this destination.c

dWhen the PDU Router module receives the [PduR\\_<DstLoTp>TxConfirmation](#page-98-4),

dIf the Transport Protocol module calls [PduR\\_<DstLoTp>CopyTxData](#page-96-3) or [PduR\\_](#page-94-3) [<SrcLoTp>CopyRxData](#page-94-3) with zero length (PduInfoType.SduLength = 0) the PDU Router module shall return the size of the currently available buffer or the cur-

dFor TP gateway scenario, the [availableDataPtr](#page-97-0) of the [PduR\\_<DstLoTp>Copy-](#page-96-3)[TxData](#page-96-3) shall indicate the remaining number of bytes that are available in the PduR's

dThe <DstLoTp>\_Transmit shall be called on each destination of transport protocol

dFor Single Frame transmission, if [PduR\\_<DstLoTp>CopyTxData](#page-96-3) is called with Tp DataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. If not enough data is avilalble, the PDU Router shall return BUFREQ\_E\_BUSY without copying any

dFor Single Frame transmission, if [PduR\\_<DstLoTp>CopyTxData](#page-96-3) is called with Tp DataState TP\_DATARETRY, the PDU Router shall set back the current position by Tx TpData Cnt bytes and copy SduLength bytes of data. If the PDU Router cannot set back the position as requested, it shall return BUFREQ\_E\_NOT\_OK without changing

57 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124,](#page-29-0) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

module(s) within the [PduR\\_<SrcLoTp>RxIndication](#page-95-4), if [result](#page-95-6) is E\_OK.c

the current position or copying any data. If, after resetting the current position, not enough data is available for copying, the PDU Router shall return BUFREQ\_E\_BUSY

dFor Multi Frame transmission, if [PduR\\_<DstLoTp>CopyTxData](#page-96-3) is called with Tp DataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. In case of [PDUR\\_COMMON\\_QUEUE](#page-141-2) is used, only the call from the last destination module shall increase the buffer position, otherwise the position may be increased immediately after

dIf not enough data is availalble or when [PDUR\\_COMMON\\_QUEUE](#page-141-2) is used, and not all other destination Transport Protocol modules have called [PduR\\_<DstLoTp>CopyTx-](#page-96-3)[Data](#page-96-3) for the previous frame, the PDU Router shall return BUFREQ\_E\_BUSY without

dIn case [PDUR\\_COMMON\\_QUEUE](#page-141-2) is used for Multi Frame transmission, if [PduR\\_<Dst-](#page-96-3)[LoTp>CopyTxData](#page-96-3) is called with TpDataState TP\_DATARETRY, the PDU Router

In **on-the-fly gatewaying** the PDU Router module will start transmission to the Transport Protocol destination module when a specific threshold (configured by

dUsing **on-the-fly gatewaying** only one destination of transport protocol module is

58 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124,](#page-29-0) [SRS\\_GTW\\_06105](#page-28-2)

without copying any data.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

shall return BUFREQ\_E\_NOT\_OK without copying any data.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

<span id="page-57-1"></span>**[SWS\_PduR\_00813]**

<span id="page-57-2"></span>**[SWS\_PduR\_00814]**

copying any data.c

<span id="page-57-3"></span>**[SWS\_PduR\_00815]**

**7.1.4.2.2 On-the-fly gatewaying**

[PduRTpThreshold](#page-142-1)) is reached.

<span id="page-57-0"></span>**[SWS\_PduR\_00708]**

allowed.c

call.c

<span id="page-58-2"></span>**[SWS\_PduR\_00317]**

specific destination.c

<span id="page-58-5"></span>**[SWS\_PduR\_00811]**

<span id="page-58-1"></span>**[SWS\_PduR\_00808]**

already transmitted data:

<span id="page-58-3"></span>**[SWS\_PduR\_00707]**

<span id="page-58-4"></span>**[SWS\_PduR\_00823]**

not supported.

*Upstream requirements:* [SRS\\_GTW\\_06026](#page-27-0)

<span id="page-58-0"></span>**7.1.4.3 Forwarding to upper layers**

= 0.c

data.c

*Upstream requirements:* [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

dThe PDU Router module shall start the TP transmission on the destination by calling <DstLoTp>\_Transmit as soon as the [PduRTpThreshold](#page-142-1) has been reached for the

dIf a TP transmission is started via [PduR\\_<SrcLoTp>StartOfReception](#page-95-5), the PDU Router module shall directly call <DstLoTp>\_Transmit if [PduRTpThreshold](#page-142-1)

dThe PDU Router module shall start the TP transmission on the destination by calling <DstLoTp>\_Transmit if [result](#page-95-6) value is E\_OK in the [PduR\\_<SrcLoTp>RxIndi-](#page-95-4)

If **on-the-fly gatewaying** is used the PDU Router shall not support retransmission of

dIf [PduR\\_<DstLoTp>CopyTxData](#page-96-3) is called with TpDataState TP\_DATACONF or if the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of

dIn a gateway situation and [PduR\\_<SrcLo>StartOfReception](#page-95-5) is called with [TpS-](#page-96-2)

If the I-PDU is gatewayed (direct Transport Protocol gateway) to one or more destinations of transport protocol module(s), this I-PDU may be also received by a local upper layer module. However combined forwarding and gatewaying in n:1 fashion is

59 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

[cation](#page-95-4) even if the [PduRTpThreshold](#page-142-1) was not reached.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124](#page-29-0)

[duLength](#page-96-2)=0 only **on-the-fly gatewaying** is supported.c

In case of multiple Software Clusters, this I-PDU may also be received by several upper layer modules. As the relevance of such scenario is limited to functional addressing of multiple Dcm instances in a clusters software architecture, the constraint to support it for direct gatewaying only, does not pose a problem because only I-PDUs of limited

Implementations may choose to report (via DET) whenever the upper layer reception was not successful. The gatewaying to lower layers should not be aborted in this case.

dIn case of gatewaying, when a successful RxIndication is received by PduR from the lower layer, the module shall initiate a reception session for a configured upper layer destination: <UpTp>\_StartOfReception, <UpTp>\_CopyRxData, and <UpTp>\_Rx

dIn case of forwarding to multiple upper layers, the module shall initiate a reception

dWhen an error is returned by <UpTp>\_StartOfReception for a multicast TP gatewaying with configured local destination, the PduR shall stop the upper layer reception

dWhen <UpTp>\_StartOfReception returns BUFREQ\_OK, but the available buffer is too small to receive the whole message, the PduR shall call <UpTp>\_RxIndication

dWhen <UpTp>\_CopyRxData returns an error, the PduR shall call <UpTp>\_RxIndi-

60 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06105](#page-28-2)

The reception to the upper layers of direct gatewaying is specified below:

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029](#page-27-2)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06029](#page-27-2)

session for each configured upper layer destination.c

without further interaction with the upper layer.c

Indication will be called in this order.c

size can be expected.

<span id="page-59-0"></span>**[SWS\_PduR\_00789]**

<span id="page-59-4"></span>**[SWS\_PduR\_00911]**

<span id="page-59-1"></span>**[SWS\_PduR\_00790]**

<span id="page-59-2"></span>**[SWS\_PduR\_00791]**

<span id="page-59-3"></span>**[SWS\_PduR\_00792]**

with result = E\_NOT\_OK.c

cation with result = E\_NOT\_OK.c

*Status:* DRAFT

<span id="page-60-0"></span>**7.1.4.4 Error handling**

shall be transmitted, if available.c

**7.1.4.4.1 Communication interface**

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

dIf <DstLo/DstLoTp>\_Transmit(), called with an I-PDU from the FIFO buffer, returns E\_NOT\_OK the I-PDU shall be removed from the FIFO and the next FIFO entry

dWhen <DstLo/DstLoTp>\_Transmit() returns E\_NOT\_OK for a routing path using a FIFO, the PDU Router shall report [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-73-3) to the DET

The PDU Router module shall not perform any error handling for an I-PDU instance if an interface module rejects a transmit request which belongs to a gateway operation.

dThe PDU Router module shall not retry transmission if the Communication Interface

Here the destination returned E\_NOT\_OK for some reason, will also report this error.

dIf the FIFO is full and a new PduR\_<SrcLo>RxIndication is called, the FIFO shall

Note: That means in case of [PduRQueueDepth](#page-141-0) is configured to 1 and the [PduR-](#page-144-1)[DestPduDataProvision](#page-144-1) is configured to [PDUR\\_TRIGGERTRANSMIT](#page-144-3) the new I-Pdu will be always copied within the next PduR\_<SrcLo>TriggerTransmit call. That is

61 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

destination module returns E\_NOT\_OK after calling <DstLo>\_Transmit.c

The PDU Router module cannot do anything else than discarding the I-PDU.

<span id="page-60-3"></span>**[SWS\_PduR\_00788]**

<span id="page-60-4"></span>**[SWS\_PduR\_00807]**

<span id="page-60-2"></span>**[SWS\_PduR\_00256]**

<span id="page-60-1"></span>**[SWS\_PduR\_00255]**

a "**last-is-best buffering**" behaviour.

be flushedc

module.c

<span id="page-61-0"></span>**[SWS\_PduR\_00669]**

<span id="page-61-1"></span>**[SWS\_PduR\_00670]**

to the DET module.c

<span id="page-61-5"></span>**[SWS\_PduR\_00806]**

<span id="page-61-4"></span>**[SWS\_PduR\_00799]**

<span id="page-61-2"></span>**[SWS\_PduR\_00687]**

<span id="page-61-3"></span>**[SWS\_PduR\_00689]**

gateway shall be stopped.c

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032](#page-28-5)

shall be handled as if the FIFO is empty.c

*Upstream requirements:* [SRS\\_GTW\\_06125](#page-29-2)

**7.1.4.4.2 Transport protocol**

NOT\_OK), the other destinations shall continue.c

ules handles the communication errors properly.

processing of this I-PDU and return BUFREQ\_E\_OVFL.c

dIf the FIFO is flushed the new I-PDU delivered by the PduR\_<SrcLo>RxIndication

dIf the FIFO is flushed the PDU Router shall report [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-73-3)

dIn case of gatewaying between IFs, when one destination fails (Transmit returns E\_

Error handling for I-PDUs gatewayed using Transport Protocol modules is simple: the PDU Router module will not do anything and rely on that the Transport Protocol mod-

dIf no buffer could be allocated during the call of [PduR\\_<SrcLoTp>StartOfRecep](#page-95-5)[tion](#page-95-5) for the reception of a gatewayed TP PDU, the PduR shall immediately stop further

dIf [PduR\\_<SrcLoTp>CopyRxData](#page-94-3) is called and the provided data cannot be stored in the buffer, then BUFREQ\_E\_NOT\_OK shall be returned and the execution of the I-PDU

dIf the [result](#page-95-6) value is not E\_OK in the [PduR\\_<SrcLoTp>RxIndication](#page-95-4), the

62 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124,](#page-29-0) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124,](#page-29-0) [SRS\\_GTW\\_06105](#page-28-2)

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06124,](#page-29-0) [SRS\\_GTW\\_06105](#page-28-2)

PDU Router shall immediately stop further processing of the I-PDU.c

The new I-PDU that causes the FIFO flush will be served and not discarded.

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06106](#page-28-3)

Note: The PDU Router shall not expect a [PduR\\_<SrcLoTp>RxIndication](#page-95-4) after [PduR\\_<SrcLo>StartOfReception](#page-95-5) failed. The PDU Router shall not expect a

dIn case of gatewaying between TPs, when one destination fails (Transmit returns E\_ NOT\_OK or TpTxConfirmation is called with an error), the other destinations shall

dIn case of gatewaying between TPs, when all destinations fail, the reception side shall be stopped by returning BUFREQ\_E\_NOT\_OK for the current call of CopyRxData

An upper layer module may request cancellation of an I-PDU (transported by Communication Interface module or Transport Protocol module). The PDU Router module will forward the request to either one destination module (singlecast) or multiple destination

The PduR\_<Up>CancelTransmit is used to cancel Communication Interface I-PDU

The cancel transmission is optional and enabled in the configuration per module, see

In case of forwarding, an upper layer module requests cancellation of an I-PDU, and the PDU Router will forward the request to one or more destination modules according

In case of gatewaying, PDU Router can optionally cancel the transmission when a connection is stopped based on e.g. after a negative return value or a negative

Note: This may happen e.g. during TP **on-the-fly gatewaying** or disabling a routing

63 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<SrcLoTp>RxIndication from the source side of the routing path.

and to cancel Transport Protocol I-PDUs in the case of forwarding.

[PduRCancelTransmit](#page-125-0) configuration parameter.

[PduR\\_<DstLoTp>TxConfirmation](#page-98-4) after <LoTp>\_Transmit failed.

<span id="page-62-1"></span>**[SWS\_PduR\_00803]**

<span id="page-62-2"></span>**[SWS\_PduR\_00804]**

or StartOfReception.c

modules (multicast).

to the routing path.

path group.

<span id="page-62-0"></span>**7.2 Cancel transmission**

continue.c

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

*Upstream requirements:* [SRS\\_GTW\\_06029](#page-27-2)

<span id="page-63-2"></span>**[SWS\_PduR\_00710]**

<span id="page-63-3"></span>**[SWS\_PduR\_00721]**

<span id="page-63-1"></span>**[SWS\_PduR\_00723]**

<span id="page-63-4"></span>**[SWS\_PduR\_00722]**

<span id="page-63-0"></span>**[SWS\_PduR\_00724]**

dTransport Protocol module

dTransport Protocol module

*Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06120](#page-29-4)

*Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06030](#page-28-6)

*Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06029](#page-27-2)

PduR\_<Up>CancelTransmit is called:

*Upstream requirements:* [SRS\\_GTW\\_06122](#page-29-3)

dCommunication Interface module

dCommunication Interface module

*Upstream requirements:* [SRS\\_GTW\\_06122](#page-29-3)

Transmit shall return E\_NOT\_OK directly without any further action.c

dIf the routing path for the requested I-PDU is disabled, then PduR\_<Up>Cancel

Following requirements describes the behavior in the PDU Router module when the

PduR\_<Up>CancelTransmit and single destination: The PDU Router module shall

PduR\_<Up>CancelTransmit and multiple destinations: The PDU Router module shall call the <Lo>\_CancelTransmit for each destination module of the I-PDU.c

PduR\_<Up>CancelTransmit and single destination: The PDU Router module shall

PduR\_<Up>CancelTransmit and multiple destinations: The PDU Router module shall call the <LoTp>\_CancelTransmit for each destination module of the I-PDU.c

Following requirements describes the behavior in the PDU Router module when the return value of <Lo>\_CancelTransmit or <LoTp>\_CancelTransmit is received:

64 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

call the <LoTp>\_CancelTransmit for the destination module of the I-PDU.c

call the <Lo>\_CancelTransmit for the destination module of the I-PDU.c

<span id="page-64-3"></span>**[SWS\_PduR\_00700]**

<span id="page-64-2"></span>**[SWS\_PduR\_00701]**

<span id="page-64-0"></span>**7.3 Cancel reception**

<span id="page-64-4"></span>**[SWS\_PduR\_00726]**

<span id="page-64-5"></span>**[SWS\_PduR\_00736]**

<span id="page-64-1"></span>**[SWS\_PduR\_00727]**

I-PDU.c

*Upstream requirements:* [SRS\\_GTW\\_06122](#page-29-3)

shall be able to identify this I-PDU correctly.c

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06122](#page-29-3)

to the calling upper layer module.c

*Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06104](#page-28-1)

[06122,](#page-29-3) [SRS\\_GTW\\_06104](#page-28-1)

layer module as return value of PduR\_<Up>CancelReceive.

Receive shall return E\_NOT\_OK directly without any further action.c

tially) received I-PDU for which the reception shall be canceled.

*Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06120](#page-29-4)

nation modules return E\_OK. Otherwise, E\_NOT\_OK shall be returned.c

dFor a single destination, the PDU Router module shall return the same return value

*Upstream requirements:* [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06030,](#page-28-6) [SRS\\_GTW\\_06125,](#page-29-2) [SRS\\_GTW\\_-](#page-29-3)

dFor multiple destinations, E\_OK shall be returned to the calling upper layer if all desti-

An upper layer module may request cancellation of an I-PDU transported on Transport Protocol module(s). The PDU Router module will get a request through the PduR\_<Up>CancelReceive. The confirmation of the cancellation request is made through the return value of <LoTp>\_CancelReceive that is forwarded to the upper

dIf the routing path for the requested I-PDUs is disabled, then PduR\_<Up>Cancel

The flow of the I-PDU id on the receiving side is from lower to upper layer modules. Here the flow is from upper to lower modules, since the id belongs to an already (par-

dThe I-PDU id provided in the call is Rx I-PDU ID and therefore the PDU Router module

dWhen the PduR\_<Up>CancelReceive is called the PDU Router module shall call the <LoTp>\_CancelReceive for the Transport Protocol destination module of the

65 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-65-1"></span>**[SWS\_PduR\_00732]**

layer module.c

path group.

<span id="page-65-0"></span>**7.4 Zero Copy Operation**

<Provider:Lo>\_ReleaseRxBuffer.

until (IF)TxConfirmation.

*Status:* DRAFT

[ReleaseRxBuffer](#page-127-0) configuration parameter.

and EcuC/Pdu/PduBufferAlignment.c

of [\[5,](#page-20-7) Specification of ECU Configuration])

*Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06105](#page-28-2)

Confirmation from the destination of the routing path.

a lower layer module. See ECUC\_EcuC\_00087 for reference.

dThe return value of the <LoTp>\_CancelReceive shall be forwarded to the upper

In case of gatewaying, PDU Router can optionally cancel the reception when a connection is stopped, e.g. after a negative return value or a negative PduR\_<DstLoTp>Tx

Note: This may happen e.g. during TP **on-the-fly gatewaying** or disabling a routing

An upper layer module may request to release the temporary local buffer managed by

This functionality, Release Rx Buffer on reception side is used to explicitly free a buffer provided with (IF)RxIndication, so that the buffer can be handled asynchronously in the upper layer, especially for hardware accelerated copying (zerocopy approach). The PDU Router module will get the request through [PduR\\_-](#page-91-2) [<User:Up>ReleaseRxBuffer](#page-91-2) and forward it to the lower layer module by calling

Release Rx Buffer is optional and enabled in the configuration per module, see [PduR-](#page-127-0)

On transmission side, said temporary local buffer is kept by the upper layer module

<span id="page-65-2"></span>**[SWS\_PduR\_CONSTR\_00931] Constraint regarding EcuC/Pdu configuration for**

dIn a [PduRRoutingPath](#page-140-1), EcucPdus referred by [PduRDestPduRef](#page-146-1) and [PduRSrcP](#page-148-1)[duRef](#page-148-1) shall be configured with the same settings for EcuC/Pdu/KeepLocalBuffer

Note: PDUs configured in the communication stack and linked across BSW modules need to have the same configuration. Please refer to **constr\_3793** and **constr\_3794**

66 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**[PduRDestPduRef](#page-146-1) and [PduRSrcPduRef](#page-148-1) in the same [PduRRoutingPath](#page-140-1).**

<span id="page-66-0"></span>**7.5 Zero Cost Operation**

becomes a macro layer.

<span id="page-66-4"></span>**[SWS\_PduR\_00287]**

<span id="page-66-5"></span>**[SWS\_PduR\_00619]**

shall report an error.c

<span id="page-66-3"></span>**[SWS\_PduR\_00644]**

<span id="page-66-2"></span>**[SWS\_PduR\_00324]**

<span id="page-66-1"></span>**7.6 State Management**

*Upstream requirements:* [SRS\\_GTW\\_06020](#page-27-3)

*Upstream requirements:* [SRS\\_GTW\\_06020](#page-27-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-25-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-25-3)

[LINE](#page-84-5) as defined in [PduR\\_StateType](#page-84-6)c

call each other without using PduR module functions.c

Compile.

Zero cost operation is an optimization that may be done where source and destination modules are single and in source code (one of the modules must be in source code otherwise the PDU Router must create glue-code for the function call). For example an ECU with a Com module and a single CAN bus, the PduR\_ComTransmit may directly call the CanIf\_Transmit without any logic inside the PduR Module. The PDU Router

This optimization is only possible where routing paths are of configuration class Pre-

dIf [PduRZeroCostOperation](#page-134-0) is set to true and all routing paths are of configuration class Pre-Compile; modules directly above or below the PDU Router may directly

dIf [PduRZeroCostOperation](#page-134-0) is set to true and at least one routing path is not of configuration class Pre-Compile; the PDU Router module configuration generator

The state machine of the PDU Router module is depicted in [Figure](#page-67-4) [7.2.](#page-67-4)

dOnly one instance of the state machine shall exist in the PDU Router module.c

dThe PDU Router module shall consist of two states, [PDUR\\_UNINIT](#page-84-4) and [PDUR\\_ON-](#page-84-5)

67 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-67-0"></span>**[SWS\_PduR\_00325]**

<span id="page-67-1"></span>**[SWS\_PduR\_00326]**

<span id="page-67-2"></span>**[SWS\_PduR\_00328]**

<span id="page-67-3"></span>**[SWS\_PduR\_00330]**

[PDUR\\_UNINIT](#page-84-4)c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-25-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-25-3)

dThe PDU Router module shall be in the state [PDUR\\_UNINIT](#page-84-4) after power up the

dThe PDU Router module shall change to the state [PDUR\\_ONLINE](#page-84-5) when the

<span id="page-67-4"></span>**Figure 7.2: PDU Router states**

dThe PDU Router module shall perform routing of PDUs according to the PDU Router

dThe PDU Router module shall perform no routing when it is in the uninitialized state

68 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-25-3) [SRS\\_GTW\\_06001](#page-26-2)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-25-3) [SRS\\_GTW\\_06001](#page-26-2)

routing tables only when it is in the online state [PDUR\\_ONLINE](#page-84-5)c

PDU Router has successfully been initialized via the function [PduR\\_Init](#page-85-5)c

PDU Router module (i.e. before calling the [PduR\\_Init](#page-85-5) function).c

<span id="page-68-4"></span>**[SWS\_PduR\_00645]**

<span id="page-68-3"></span>**[SWS\_PduR\_00308]**

<span id="page-68-2"></span>**[SWS\_PduR\_00119]**

<span id="page-68-5"></span>**[SWS\_PduR\_00891]**

all

mit buffers.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-25-3)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-25-3)

<span id="page-68-0"></span>**7.7 Routing path groups**

certain network or a certain kind of PDUs.

<span id="page-68-1"></span>**7.7.1 PduRRoutingPathGroup definitions**

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

For a [PduRRoutingPathGroup](#page-135-1) the following rules apply:

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-25-3) [SRS\\_GTW\\_06001](#page-26-2)

dThe PDU Router module shall release all buffers in the [PduR\\_Init](#page-85-5) function.c

dThe function [PduR\\_Init](#page-85-5) shall initialize all configured default value to the PDU trans-

dIf the PDU Router module has not been initialized (state [PDUR\\_UNINIT](#page-84-4) all functions except [PduR\\_Init](#page-85-5) and [PduR\\_GetVersionInfo](#page-86-4) shall report the error [PDUR\\_E\\_-](#page-73-4)

A routing path group is a group of routing paths that can be disabled and enabled during runtime. This allows for enabling/disabling a set of routing paths related to a

Enabling and disabling of routing path groups is typically used by the BswM module.

1. A [PduRRoutingPath](#page-140-1) can belong to any [PduRRoutingPathGroup](#page-135-1).

dA [PduRRoutingPath](#page-140-1) shall be enabled under either of the following conditions:

• if at least one [PduRRoutingPathGroup](#page-135-1) is enabled it refers to

2. A [PduRRoutingPath](#page-140-1) shall be enabled, if it belong to a enabled [PduRRout](#page-135-1)[ingPathGroup](#page-135-1) (see [\[SWS\\_PduR\\_00891\]](#page-68-5)). If a [PduRRoutingPath](#page-140-1), does not belong to any [PduRRoutingPath](#page-140-1), the [PduRRoutingPath](#page-140-1) is always enabled.

• if the [PduRRoutingPath](#page-140-1) does not reference any [PduRRoutingPathGroup](#page-135-1) at

69 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[UNINIT](#page-73-4) via the DET when called, when [PduRDevErrorDetect](#page-133-0) is enabled.c

c

<span id="page-69-2"></span>**[SWS\_PduR\_00892]**

ences are disabled.c

<span id="page-69-3"></span>**[SWS\_PduR\_00894]**

<span id="page-69-4"></span>**[SWS\_PduR\_00895]**

shall be disabled.c

<span id="page-69-5"></span>**[SWS\_PduR\_00897]**

<span id="page-69-6"></span>**[SWS\_PduR\_00898]**

<span id="page-69-0"></span>**7.7.2 Initialization of PduRRoutingPathGroups**

dA [PduRRoutingPath](#page-140-1) shall be disabled, if all [PduRRoutingPathGroup](#page-135-1)s it refer-

dAll [PduRRoutingPathGroup](#page-135-1)s where [PduRIsEnabledAtInit](#page-135-2) is set to TRUE shall

dAll [PduRRoutingPathGroup](#page-135-1)s where [PduRIsEnabledAtInit](#page-135-2) is set to FALSE

dIf a [PduRRoutingPathGroup](#page-135-1) is disabled by [PduR\\_DisableRouting](#page-88-5), the PDU Router module shall re-evaluate all [PduRRoutingPath](#page-140-1)s which are referencing the

dIf a [PduRRoutingPathGroup](#page-135-1) is enabled by [PduR\\_EnableRouting](#page-87-5), the PDU Router module shall re-evaluate all [PduRRoutingPath](#page-140-1)s which are referencing the

70 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

affected [PduRRoutingPathGroup](#page-135-1) according to [\[SWS\\_PduR\\_00892\]](#page-69-2).c

affected [PduRRoutingPathGroup](#page-135-1) according to [\[SWS\\_PduR\\_00891\]](#page-68-5).c

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

<span id="page-69-1"></span>**7.7.3 Switching of PduRRoutingPathGroups**

be enabled after initialization of the PDU Router module.c

<span id="page-70-0"></span>**[SWS\_PduR\_00717]**

<span id="page-70-3"></span>**[SWS\_PduR\_00715]**

<span id="page-70-1"></span>**[SWS\_PduR\_00805]**

<span id="page-70-2"></span>**[SWS\_PduR\_00810]**

retained.c

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

• [PduR\\_<User:Up>Transmit](#page-89-4),

• [PduR\\_<User:Lo>RxIndication](#page-92-4),

• [PduR\\_<User:LoTp>CopyRxData](#page-94-3),

• [PduR\\_<User:LoTp>CopyTxData](#page-96-3).

• [PduR\\_<User:Lo>TriggerTransmit](#page-93-3),

• [PduR\\_<User:LoTp>StartOfReception](#page-95-5),

Req\_ReturnType, it shall return BUFREQ\_E\_NOT\_OK.c

Note: This does not affect [PduR\\_<User:LoTp>RxIndication](#page-95-4)

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06124](#page-29-0)

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06030](#page-28-6)

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_GTW\\_06029,](#page-27-2) [SRS\\_GTW\\_06030](#page-28-6)

shall directly return for following functions for this routing path group:

NOT\_OK (if possible) shall be returned with no further action.c

dEnabling of I-PDU routing path groups shall be immediatec

dIf the I-PDU ID associated with a disabled routing path is used in any API, then E\_

Example: A subsequent call to PduR\_<Up>Transmit shall serve this I-PDU directly.

dIf a routing path group is disabled (by the call [PduR\\_DisableRouting](#page-88-5)) the PduR

If the function has a Std\_ReturnType, it shall return E\_NOT\_OK. If function has a Buf

dWhen a routing path associated with a single buffer [PduRQueueDepth](#page-141-0) == 1) is stopped, the according buffer shall be set to the default value if [PduR\\_DisableR](#page-88-5)[outing](#page-88-5) is called with [initialize](#page-88-6) set to true, otherwise the current value shall be

71 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-71-1"></span>**[SWS\_PduR\_00663]**

nication Interface.

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06124](#page-29-0)

[STANCES\\_LOST](#page-73-3) to the DET if DET reporting is enabled.c

<span id="page-71-0"></span>**7.8 Complex Driver Interaction**

[PduRBswModules](#page-123-1) configuration.

[\[SWS\\_PduR\\_00504\]](#page-72-1).

Transmit, see Section [8.3.3.](#page-91-1)

target function of the CDD.

sible as upper or lower layer modules for the PduR.

invokes the corresponding target function of the CDD.

dWhen a routing path associated with a FIFO [PduRQueueDepth](#page-141-0) > 1) is stopped, the according FIFO shall be flushed, and the PduR shall report [PDUR\\_E\\_PDU\\_IN-](#page-73-3)

Example: If a gateway operation is made and the PDU Router module has buffered an I-PDU and is waiting for the destination communication module to call trigger transmit, the buffer is cleared and the buffer not available is returned to the destination Commu-

Besides the AUTOSAR Com and Dcm modules, Complex Drivers (CDD) are also pos-

Whether a CDD is an upper layer or a lower layer module for the PduR is configurable via the [PduRUpperModule](#page-131-1) or [PduRLowerModule](#page-126-0) configuration parameters of the

A CDD can require both a Communication Interface API or a Transport Protocol API, depending on the configuration parameters [PduRCommunicationInterface](#page-125-1) and [PduRTransportProtocol](#page-130-0) of the [PduRBswModules](#page-123-1) configuration. The API functions provided by the PduR for the CDD interaction contain the CDD's service prefix as specified by the apiServicePrefix configuration parameter, see

The PduR provides the unique transmit function PduR\_<Cdd>Transmit for each upper layer CDD. When a callout function of the PduR is invoked from a lower layer module for a PDU that is transmitted or received by an upper layer CDD, the PduR

For a lower layer CDD that requires a Communication Interface API, the PduR provides a unique set of Communication Interface API functions PduR\_<Cdd>RxIndication and - if configured - PduR\_<Cdd>TxConfirmation and PduR\_<Cdd>Trigger

For a lower layer CDD that requires a Transport Protocol API, the PduR provides a unique set of Transport Protocol API functions PduR\_<Cdd>CopyRxData, PduR\_<Cdd>CopyTxData, PduR\_<Cdd>RxIndication, PduR\_<Cdd>StartOf

When an API function of the PduR is invoked from an upper layer module for a PDU that is transmitted or received by a lower layer CDD, the PduR invokes the corresponding

72 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Reception and PduR\_<Cdd>TxConfirmation, see Section [8.3.4.](#page-94-0)

To determine if a PDU is transmitted or received by a CDD, the PduR has to examine

referenced by an upper layer CDD, the PDU is transmitted by the CDD.

also referenced by an upper layer CDD, the PDU is received by the CDD.

referenced by a lower layer CDD, the PDU is received from the CDD.

• If the source PDU of a routing path references a PDU in the PDU list that is also

• If the destination PDU of a routing path references a PDU in the PDU list that is

• If the source PDU of a routing path references a PDU in the PDU list that is also

• If the destination PDU of a routing path references a PDU in the PDU list that is also referenced by a lower layer CDD, the PDU is transmitted via the CDD.

dThe PduR shall use the apiServicePrefix attribute of the CDD's vendor specific module definition (EcucModuleDef element) to replace the <Lo>, <Up>, and <LoTp> tags of the GenericComServices APIs. The CDD's vendor specific module definition can be indirectly accessed via the configuration parameter [PduRBswModuleRef](#page-131-0) which references the top-level element of the concrete configuration of the CDD (i.e., EcucModuleConfigurationValues element) which references the CDD's vendor

For details refer to the Chapter 7.2 "Error classification" in [\[2,](#page-20-4) SWS BSW General].

73 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the origin of the references to the PDU list in the EcuC module:

<span id="page-72-1"></span>**[SWS\_PduR\_00504]**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-25-4)

<span id="page-72-0"></span>**7.9 Error classification**

specific module definition (EcucModuleDef element).c

Note that the PduR does not report production errors.

<span id="page-73-0"></span>**7.9.1 Development Errors**

API service (except PduR\_GetVersionInfo) used without module initialization or PduR\_Init called in

If the routing table is invalid that is given to the PduR\_EnableRouting or PduR\_DisableRouting

TP module rejected a transmit request for a valid PDU identifier in case of gateway operation

Loss of a PDU instance (buffer overrun in gateway

any state other than PDUR\_UNINIT

<span id="page-73-1"></span>**7.9.2 Runtime Errors**

d

functions

operation)

c

c

<span id="page-73-2"></span>**[SWS\_PduR\_00100] Definiton of development errors in module PduR** *Upstream requirements:* [SRS\\_BSW\\_00337,](#page-25-5) [SRS\\_BSW\\_00323,](#page-25-6) [SRS\\_BSW\\_00452](#page-26-3)

*Type of error Related error code Error value* Invalid configuration pointer PDUR\_E\_INIT\_FAILED 0x00

Invalid PDU identifier PDUR\_E\_PDU\_ID\_INVALID 0x02

Null pointer has been passed as an argument PDUR\_E\_PARAM\_POINTER 0x09

<span id="page-73-7"></span>**[SWS\_PDUR\_00816] Definiton of runtime errors in module PduR** d

*Type of error Related error code Error value*

74 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-73-4"></span>PDUR\_E\_UNINIT 0x01

<span id="page-73-6"></span><span id="page-73-5"></span>PDUR\_E\_ROUTING\_PATH\_GROUP\_ID\_INVALID 0x08

PDUR\_E\_TP\_GW\_TX\_REQ\_REJECTED 0x03

<span id="page-73-3"></span>PDUR\_E\_PDU\_INSTANCES\_LOST 0x0a

<span id="page-74-0"></span>**7.9.3 Production Errors**

*Upstream requirements:* [SRS\\_BSW\\_00458](#page-26-4)

<span id="page-74-1"></span>**7.9.4 Extended Production Errors**

There are no extended production errors.

<span id="page-74-2"></span>**7.10 API parameter checking**

<span id="page-74-3"></span>**7.11 Multicore Distribution**

*Upstream requirements:* [SRS\\_GTW\\_06103,](#page-28-0) [SRS\\_BSW\\_00323](#page-25-6)

Stack Distribution" within the [\[7,](#page-20-9) Guide to BSW Distribution].

module, when [PduRDevErrorDetect](#page-133-0) is enabled.c

<span id="page-74-4"></span>**[SWS\_PduR\_00221]**

multicast use cases.

*Error Name:* PDUR\_E\_ROUTING\_PATH\_BUFFER\_OVERFLOW

**Short Descrtiption:** PDU Router shall report a **PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW** Production

**Secondary Parameters:** The condition under which the FAIL and/or PASS detection is active: **None**

**Time Required:** Not applicable. (there is no timeout monitoring in the PDU Router) **Monitor Frequency:** Upon a PduR API related to the [PduRRoutingPath](#page-140-1) is called.

**Detection Criteria: FAIL** - Every PduRTxBuffer becomes occupied **PASS** - At least one PduRTxBuffer available

dIf development error detection is enabled, a PDU identifier is not within the specified range, and the PDU identifier is configured to be used by the PDU Router module, the PDU Router module shall report the error [PDUR\\_E\\_PDU\\_ID\\_INVALID](#page-73-5) to the DET

The PduR module is distributed over all partitions and acts as a central inter-partition dispatcher for any inter-partition (inter-core) routing path(s), mainly for gateway and

For further explanations about the distribution principles, please see chapter "Com-

75 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Error to **Dem** when there is a change in the overall [PduRBuffer](#page-151-1) occupancy.

<span id="page-74-5"></span>**[SWS\_PduR\_00921]**

d

c

<span id="page-75-0"></span>**[SWS\_PduR\_00836]**

<span id="page-75-1"></span>**[SWS\_PduR\_00837]**

<span id="page-75-2"></span>**[SWS\_PduR\_00838]**

<span id="page-75-3"></span>**[SWS\_PduR\_00839]**

the same partition.c

<span id="page-75-4"></span>**[SWS\_PduR\_00840]**

different partitions.c

<span id="page-75-5"></span>**[SWS\_PduR\_00841]**

the same partition.c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

PduR may provide one init function per ECUC partition.c

ment of each source/destination I-PDU of all routing path instances.c

dThe PDU Router module configuration generator shall examine the partition assign-

dThe PDU Router module configuration generator shall take over the dedicated partition reference if an EcucPduDedicatedPartition container is available for the respective module, referred by EcucPduDedicatedPartitionBswModuleRef.c

dIn case no module individual dedicated partition reference (EcucPduDedicated Partition) is available for the respective module, the PDU Router module config-

dThe PDU Router module configuration generator shall process a routing path as intrapartition communication, if both connected I-PDUs (source and target) are assigned to

dThe PDU Router module configuration generator shall process a routing path as interpartition communication, if the connected source and target I-PDU are assigned to

dIn configurations, in which upper and/or lower layers reside in different partitions,

**[SWS\_PduR\_CONSTR\_00861]** dThe PDU Router shall only accept PduRRoutingPath Groups, which contain [PduRRoutingPaths](#page-138-1) having all destination I-PDUs assigned to

76 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

uration generator shall take over the default partition reference of the I-PDU.c

<span id="page-76-0"></span>**7.11.1 Intra-partition Routing Path**

<span id="page-76-1"></span>**7.11.2 Inter-partition Routing Path**

<span id="page-76-2"></span>**7.11.2.1 Upper layer module interaction**

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

ing source Pdu.

call context.

Systems".

<span id="page-76-3"></span>**[SWS\_PduR\_00843]**

<span id="page-76-4"></span>**[SWS\_PduR\_00844]**

[DestPduRef](#page-146-1)).c

The intra-partition communication behavior should not be altered, even though there

**[SWS\_PduR\_CONSTR\_00842]** dFor routing paths with TriggerTransmit Transmission from an upper layer module the PDU Router shall accept intra-partition routings only.c

This chapter describes, how the PduR shall handle inter-partition routing paths. This means a destination PDU is mapped to a different ECUC partition than the correspond-

PduR shall perform the actual cross-partition communication with respect to data and

Note: The [\[7,](#page-20-9) Guide to BSW Distribution] describes the ways how to solve a context switch in a multicore environment within its chapter "BSW Distribution in Multi-Core

dFor inter-partition routing paths, the return value of the function [PduR\\_<User:Up>](#page-89-4) [Transmit](#page-89-4) shall reflect if the PduR itself has accepted the transmit request or not.c

dFor inter-partition routing paths, the call to the function [PduR\\_<User:Up>Transmit](#page-89-4) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Lo>\_Transmit in the call context of [PduR\\_<User:Up>Trans](#page-89-4)[mit](#page-89-4). PduR shall call <Provider:Lo>\_Transmit in the ECUC partition context of the <Provider:Lo> module (in fact of the ECUC partition defined via the EcucPdu DefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [PduR-](#page-146-1)

77 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

are upper and/or lower layers, which reside in different partitions.

<span id="page-77-1"></span>**[SWS\_PduR\_00845]**

<span id="page-77-2"></span>**[SWS\_PduR\_00846]**

<span id="page-77-3"></span>**[SWS\_PduR\_00847]**

<span id="page-77-4"></span>**[SWS\_PduR\_00848]**

<span id="page-77-5"></span>**[SWS\_PduR\_00849]**

or not.c

or not.c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

DedicatedPartitionRef of the [PduRSrcPduRef](#page-148-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

<span id="page-77-0"></span>**7.11.2.2 Lower layer Communication Interface module interaction**

dFor inter-partition routing paths, the return value of the function [PduR\\_<User:Up>](#page-90-4) [CancelTransmit](#page-90-4) shall reflect if the PduR itself has accepted the transmit cancellation

dFor inter-partition routing paths, the call to the function [PduR\\_<User:Up>Cancel-](#page-90-4)[Transmit](#page-90-4) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Lo/LoTp>\_CancelTransmit in the call context of [PduR\\_<User:Up>CancelTransmit](#page-90-4). PduR shall call <Provider:Lo/LoTp>\_CancelTransmit in the ECUC partition context of the <Provider:Lo/LoTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartition

dFor inter-partition routing paths, the return value of the function [PduR\\_<User:Up>](#page-90-5) [CancelReceive](#page-90-5) shall reflect if the PduR itself has accepted the reception cancellation

dFor inter-partition routing paths, the call to the function [PduR\\_<User:Up>Cancel-](#page-90-5)[Receive](#page-90-5) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:LoTp>\_CancelReceive in the call context of [PduR\\_-](#page-90-5) [<User:Up>CancelReceive](#page-90-5). PduR shall call<Provider:LoTp>\_CancelReceive in the ECUC partition context of the <Provider:LoTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPdu

dFor inter-partition routing paths, the call to the function [PduR\\_<User:Lo>RxIndi](#page-92-4)[cation](#page-92-4) shall only execute code that is assigned to the same ECUC partition. PduR

78 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Ref or the EcucPduDedicatedPartitionRef of the [PduRDestPduRef](#page-146-1)).c

shall not call the <Provider:Up>\_RxIndication in the call context of [PduR\\_-](#page-92-4) [<User:Lo>RxIndication](#page-92-4). PduR shall call <Provider:Up>\_RxIndication in the ECUC partition context of the <Provider:Up> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPduDedi-

dFor inter-partition routing paths, the call to the function [PduR\\_<User:Lo>TxCon](#page-92-5)[firmation](#page-92-5) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Up>\_TxConfirmation in the call context of [PduR\\_<User:Lo>TxConfirmation](#page-92-5). PduR shall call <Provider:Up>\_TxConfirmation in the ECUC partition context of the <Provider:Up> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the Ecuc

dFor inter-partition routing paths, the call to the function [PduR\\_<User:LoTp>Copy-](#page-94-3)[RxData](#page-94-3) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_CopyRxData in the call context of [PduR\\_-](#page-94-3) [<User:LoTp>CopyRxData](#page-94-3). PduR shall call <Provider:UpTp>\_CopyRxData in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPdu

dFor inter-partition routing paths, the return value of the function [PduR\\_<User:LoTp>](#page-94-3)

dFor inter-partition routing paths, the call to the function [PduR\\_<User:LoTp>](#page-95-4) [RxIndication](#page-95-4) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_RxIndication in the call context of [PduR\\_<User:LoTp>RxIndication](#page-95-4). PduR shall call <Provider:UpTp>\_RxIndication in the ECUC partition context of the <Provider:UpTp> module (in fact of

79 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[CopyRxData](#page-94-3) shall reflect the status of the PduR but not of Provider:UpTp.c

catedPartitionRef of the [PduRSrcPduRef](#page-148-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

PduDedicatedPartitionRef of the [PduRSrcPduRef](#page-148-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

DedicatedPartitionRef of the [PduRDestPduRef](#page-146-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

<span id="page-78-0"></span>**7.11.2.3 Lower layer Transport Protocol module interaction**

<span id="page-78-1"></span>**[SWS\_PduR\_00850]**

<span id="page-78-2"></span>**[SWS\_PduR\_00851]**

<span id="page-78-3"></span>**[SWS\_PduR\_00852]**

<span id="page-78-4"></span>**[SWS\_PduR\_00853]**

the ECUC partition context defined via the EcucPduDefaultPartitionRef or the

dFor inter-partition routing paths, the call to the function [PduR\\_<User:LoTp>](#page-95-5) [StartOfReception](#page-95-5) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_StartOfReception in the call context of [PduR\\_<User:LoTp>StartOfReception](#page-95-5). PduR shall call <Provider:Up Tp>\_StartOfReception in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [PduRDestPduRef](#page-146-1)).c

dFor inter-partition routing paths, the return value of the function PduR\_<User:Lo Tp>StartOfReception shall reflect the status of the PduR but not of Provider:Up

dFor inter-partition routing paths, the call to the function [PduR\\_<User:LoTp>Copy-](#page-96-3)[TxData](#page-96-3) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_CopyTxData in the call context of [PduR\\_-](#page-96-3) [<User:LoTp>CopyTxData](#page-96-3). PduR shall call <Provider:UpTp>\_CopyTxData in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPdu

dFor inter-partition routing paths, the return value of the function [PduR\\_<User:LoTp>](#page-96-3)

dFor inter-partition routing paths, the call to the function [PduR\\_<User:LoTp>TxCon](#page-98-4)[firmation](#page-98-4) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_TxConfirmation in the call context of [PduR\\_<User:LoTp>TxConfirmation](#page-98-4). PduR shall call <Provider:UpTp>\_Tx Confirmation in the ECUC partition context of the <Provider:UpTp> module (in

80 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[CopyTxData](#page-96-3) shall reflect the status of the PduR but not of Provider:UpTp.c

EcucPduDedicatedPartitionRef of the [PduRDestPduRef](#page-146-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

DedicatedPartitionRef of the [PduRSrcPduRef](#page-148-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

<span id="page-79-0"></span>**[SWS\_PduR\_00854]**

<span id="page-79-1"></span>**[SWS\_PduR\_00855]**

<span id="page-79-2"></span>**[SWS\_PduR\_00856]**

<span id="page-79-3"></span>**[SWS\_PduR\_00857]**

<span id="page-79-4"></span>**[SWS\_PduR\_00858]**

Tp.c

fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef

dFor inter-partition Transport Protocol module interactions, PduR shall be the relay between <User:Lo/UpTp> and <Provider:Lo/UpTp> routing paths and decouple

Note: The reception behavior on the source bus depends on the PduR's configuration

dPduR shall treat inter-partition Transport Protocol module interactions as gateway

Note: Configurations, in which upper and/or lower Transport Protocol layers reside in different partitions will have an effect on the timing (latency) and potentially the behavior on the bus (late abort of Rx transmission in case the <User:Lo/UpTp> was not ready to receive). If this cannot be tolerated, all participating modules have to be mapped to

dFor inter-partition routing paths, the call to the following functions shall only execute

PduR shall not call the <DstLo>\_Transmit in the call context of [PduR\\_<SrcLo>](#page-92-4) [RxIndication](#page-92-4). PduR shall call <DstLo>\_Transmit in the ECUC partition context of the <DstLo> module (in fact of the ECUC partition context defined via the EcucPdu DefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [PduR-](#page-146-1)

81 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

or the EcucPduDedicatedPartitionRef of the [PduRSrcPduRef](#page-148-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

([PduRTpThreshold](#page-142-1)/[PduRSourcePduBlockSize](#page-147-0)).

<span id="page-80-0"></span>**7.11.2.4 Communication Interface Gatewaying**

code that is assigned to the same ECUC partition:

• [PduR\\_<SrcLo>RxIndication](#page-92-4),

• [PduR\\_<DstLo>TriggerTransmit](#page-93-3),

• [PduR\\_<DstLo>TxConfirmation](#page-92-5).

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

the call context by intermediate buffering.c

<span id="page-80-1"></span>**[SWS\_PduR\_00859]**

<span id="page-80-2"></span>**[SWS\_PduR\_00860]**

the same partition.

<span id="page-80-3"></span>**[SWS\_PduR\_00881]**

[DestPduRef](#page-146-1)).c

routings.c

<span id="page-81-0"></span>**7.11.2.5 Transport Protocol Gatewaying**

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

code that is assigned to the same ECUC partition:

• [PduR\\_<SrcLoTp>StartOfReception](#page-95-5),

• [PduR\\_<SrcLoTp>CopyRxData](#page-94-3),

• [PduR\\_<DstLoTp>CopyTxData](#page-96-3),

• [PduR\\_<SrcLoTp>RxIndication](#page-95-4),

ing API-pairs from different ECUC partitions

• [PduR\\_<DstLoTp>TxConfirmation](#page-98-4).

dFor inter-partition routing paths, the call to the following functions shall only execute

PduR shall not call the <DstLoTp>\_Transmit in the call context of [PduR\\_<Sr](#page-95-5)[cLoTp>CopyRxData](#page-95-5), [PduR\\_<DstLoTp>TxConfirmation](#page-98-4). PduR shall call <Dst LoTp>\_Transmit in the ECUC partition context of the <DstLoTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the

dFor inter-partition routing paths, PduR shall allow concurrent invocations of the follow-

• [PduR\\_<SrcLoTp>CopyRxData](#page-94-3) **and** [PduR\\_<DstLoTp>CopyTxData](#page-96-3),

• [PduR\\_<SrcLoTp>RxIndication](#page-95-4) **and** [PduR\\_<DstLoTp>CopyTxData](#page-96-3),

• [PduR\\_<SrcLoTp>CopyRxData](#page-94-3) **and** [PduR\\_<DstLoTp>TxConfirmation](#page-98-4),

82 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• [PduR\\_<SrcLoTp>RxIndication](#page-95-4) **and** [PduR\\_<DstLoTp>TxConfirmation](#page-98-4).

EcucPduDedicatedPartitionRef of the [PduRDestPduRef](#page-146-1)).c

*Upstream requirements:* [SRS\\_BSW\\_00459,](#page-26-5) [SRS\\_BSW\\_00460](#page-26-6)

<span id="page-81-1"></span>**[SWS\_PduR\_00882]**

<span id="page-81-2"></span>**[SWS\_PduR\_00883]**

c

<span id="page-82-0"></span>**8 API specification**

<span id="page-82-1"></span>**8.1 Imported types**

<span id="page-82-2"></span>**8.2 Type definitions**

<span id="page-82-3"></span>**8.2.1 PduR\_PBConfigType**

affecting other modules/applications.

d

c

Comtype

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-25-7)

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

The post-build-time configuration fulfills two functionalities:

ration may be reprogrammed after compile-time

and one is selected at init of the PDU Router module

The following paragraphs specify the API of the PDU Router module.

In this chapter all types included from the following modules are listed:

<span id="page-82-4"></span>**[SWS\_PduR\_00333] Definition of imported datatypes of module PduR**

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

• Post-build selectable, where more than one configuration is located in the ECU,

• Post-build loadable, where one configuration is located in the ECU. This configu-

Basically there is no restriction to mix both selectable and loadable. Typically the postbuild loadable is located in its own flash sector where it can be reprogrammed without

83 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-83-1"></span>**[SWS\_PduR\_00743] Definition of datatype PduR\_PBConfigType**

*Comment* implementation specific *Description* Data structure containing post-build-time configuration data of the PDU Router.

<span id="page-83-4"></span>[00305](#page-25-10)

*Type* –

*Upstream requirements:* [SRS\\_BSW\\_00438,](#page-26-7) [SRS\\_BSW\\_00404](#page-25-9)

This type is returned by the [PduR\\_GetConfigurationId](#page-86-5) API.

<span id="page-83-2"></span>**[SWS\_PduR\_00771] Definition of datatype PduR\_PBConfigIdType** *Upstream requirements:* [SRS\\_BSW\\_00405,](#page-25-11) [SRS\\_BSW\\_00305,](#page-25-10) [SRS\\_GTW\\_06097](#page-28-8)

(see Chapter [Section](#page-23-2) [5.1.1](#page-23-2) and [Section](#page-119-0) [10.2\)](#page-119-0).

<span id="page-83-0"></span>**8.2.2 PduR\_PBConfigIdType**

<span id="page-83-5"></span>*Name* PduR\_PBConfigIdType

*Kind* Type *Derived from* uint16

*Available via* PduR.h

*Name* PduR\_PBConfigType

--

*Kind* Structure

*Available via* PduR.h

<span id="page-83-3"></span>**[SWS\_PduR\_00241]**

R\_PBcfg.c.c

d

c

d

c

*Elements*

*Upstream requirements:* [SRS\\_BSW\\_00400,](#page-25-8) [SRS\\_BSW\\_00438,](#page-26-7) [SRS\\_BSW\\_00404,](#page-25-9) [SRS\\_BSW\\_-](#page-25-10)

dThe type [PduR\\_PBConfigType](#page-83-4) is an external data structure containing post-buildtime configuration data of the PDU Router module which shall be implemented in Pdu

*Description* Identification of the post-build configuration currently used for routing I-PDUs. An ECU may contain several configurations (post-build selectable), each have unique Id.

84 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-84-0"></span>**8.2.3 PduR\_RoutingPathGroupIdType**

<span id="page-84-7"></span>*Name* PduR\_RoutingPathGroupIdType

*Description* Identification of a Routing Table

*Kind* Type *Derived from* uint16

*Available via* PduR.h

<span id="page-84-1"></span>**8.2.4 PduR\_StateType**

*Name* PduR\_StateType *Kind* Enumeration

*Available via* PduR.h

*Description* States of the PDU Router

d

c

d

c

to enable/disable routing per network or per PDU kind.

*Upstream requirements:* [SRS\\_BSW\\_00305,](#page-25-10) [SRS\\_GTW\\_06120](#page-29-4)

<span id="page-84-3"></span>**[SWS\_PduR\_00742] Definition of datatype PduR\_StateType**

*Upstream requirements:* [SRS\\_BSW\\_00305,](#page-25-10) [SRS\\_BSW\\_00335,](#page-25-12) [SRS\\_BSW\\_00406](#page-25-3)

*Range* PDUR\_UNINIT – PDU Router not initialised

<span id="page-84-6"></span><span id="page-84-5"></span><span id="page-84-4"></span>PDUR\_ONLINE – PDU Router initialized successfully

85 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The routing path group ID is used for identifying a specific group of routing paths. Since a [PduRRoutingPath](#page-140-1) links one source I-PDU and one destination I-PDU, it is possible

<span id="page-84-2"></span>**[SWS\_PduR\_00654] Definition of datatype PduR\_RoutingPathGroupIdType**

<span id="page-85-0"></span>**8.3 Function definitions**

*Service Name* PduR\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0xf0

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

<span id="page-85-4"></span>**[SWS\_PduR\_00709]**

configuration parameter.c

*Syntax* void PduR\_Init (

)

*Description* Initializes the PDU Router

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

<span id="page-85-2"></span>**8.3.1.1 PduR\_Init**

d

c

<span id="page-85-1"></span>**8.3.1 General functions provided by the PDU Router**

<span id="page-85-3"></span>**[SWS\_PduR\_00334] Definition of API function PduR\_Init**

*Parameters (in)* ConfigPtr Pointer to post build configuration

[00310](#page-25-4)

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-25-13) [SRS\\_BSW\\_00358,](#page-25-14) [SRS\\_BSW\\_00414,](#page-26-8) [SRS\\_BSW\\_-](#page-25-4)

Integration note: To avoid problems calling the PDU Router module uninitialized it is

dAfter initialization all I-PDU routing groups shall be enabled according enable at start

Note: NULL pointer checking is specified within document [\[2,](#page-20-4) SWS BSW General].

86 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

important that the PDU Router module is initialized before interfaced modules.

<span id="page-85-5"></span>[const PduR\\_PBConfigType\\*](#page-83-4) ConfigPtr

<span id="page-86-0"></span>**8.3.1.2 PduR\_GetVersionInfo**

*Service Name* PduR\_GetVersionInfo

*Service ID [hex]* 0xf1

*Return value* None

*Available via* PduR.h

<span id="page-86-1"></span>**8.3.1.3 PduR\_GetConfigurationId**

*Service Name* PduR\_GetConfigurationId

*Service ID [hex]* 0xf2

*Available via* PduR.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-86-5"></span>void )

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void PduR\_GetVersionInfo (

*Description* Returns the version information of this module.

*Upstream requirements:* [SRS\\_GTW\\_06097,](#page-28-8) [SRS\\_BSW\\_00310](#page-25-4)

*Syntax* [PduR\\_PBConfigIdType](#page-83-5) PduR\_GetConfigurationId (

*Return value* [PduR\\_PBConfigIdType](#page-83-5) Identifier of the post-build time configuration

*Description* Returns the unique identifier of the post-build time configuration of the PDU Router

87 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

)

d

c

d

c

<span id="page-86-2"></span>**[SWS\_PduR\_00338] Definition of API function PduR\_GetVersionInfo** *Upstream requirements:* [SRS\\_BSW\\_00407,](#page-26-9) [SRS\\_BSW\\_00411,](#page-26-10) [SRS\\_BSW\\_00310](#page-25-4)

<span id="page-86-4"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

<span id="page-86-3"></span>**[SWS\_PduR\_00341] Definition of API function PduR\_GetConfigurationId**

<span id="page-87-4"></span>**[SWS\_PduR\_00280]**

d

c

*Upstream requirements:* [SRS\\_GTW\\_06097](#page-28-8)

<span id="page-87-0"></span>**8.3.1.4 PduR\_EnableRouting**

*Service Name* PduR\_EnableRouting

*Service ID [hex]* 0xf3

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

<span id="page-87-2"></span>**[SWS\_PduR\_00647]**

<span id="page-87-3"></span>**[SWS\_PduR\_00648]**

with no action.c

[INVALID](#page-73-6).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void PduR\_EnableRouting (

)

*Description* Enables a routing path group.

post-build time configuration of the PDU Router module.c

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_BSW\\_00310](#page-25-4)

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_BSW\\_00323](#page-25-6)

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_BSW\\_00323](#page-25-6)

dThe function [PduR\\_GetConfigurationId](#page-86-5) shall return the unique identifier of the

<span id="page-87-1"></span>**[SWS\_PduR\_00615] Definition of API function PduR\_EnableRouting**

<span id="page-87-5"></span>[PduR\\_RoutingPathGroupIdType](#page-84-7) id

*Parameters (in)* id Identification of the routing path group. Routing path groups are

dIf the routing path group id does not exist, then the PDU Router module shall return

dIf the routing path group id does not exist and the [PduRDevErrorDetect](#page-133-0) is enabled, the PDU Router module shall report [PDUR\\_E\\_ROUTING\\_PATH\\_GROUP\\_ID\\_-](#page-73-6)

88 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

defined in the PDU router configuration.

<span id="page-88-4"></span>**[SWS\_PduR\_00899]**

d

c

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

<span id="page-88-0"></span>**8.3.1.5 PduR\_DisableRouting**

*Service Name* PduR\_DisableRouting

*Service ID [hex]* 0xf4

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

<span id="page-88-3"></span>**[SWS\_PduR\_00716]**

<span id="page-88-2"></span>**[SWS\_PduR\_00649]**

with no action.c

[INVALID](#page-73-6).c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void PduR\_DisableRouting (

)

*Description* Disables a routing path group.

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_BSW\\_00323](#page-25-6)

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_BSW\\_00323](#page-25-6)

the PDU Router module shall return with no action.c

*Upstream requirements:* [SRS\\_GTW\\_06120,](#page-29-4) [SRS\\_BSW\\_00310](#page-25-4)

boolean initialize

dIf the routing path group exists and the routing path group is already enabled, then

<span id="page-88-1"></span>**[SWS\_PduR\_00617] Definition of API function PduR\_DisableRouting**

<span id="page-88-5"></span>[PduR\\_RoutingPathGroupIdType](#page-84-7) id,

id Identification of the routing path group. Routing path groups are defined in the PDU router configuration.

<span id="page-88-6"></span>initialize true: initialize single buffers to the default value false: retain current value of single buffers

dIf the routing path group id does not exist, then the PDU Router module shall return

dIf the routing path table id does not exist and the [PduRDevErrorDetect](#page-133-0) is enabled, the PDU Router module shall report [PDUR\\_E\\_ROUTING\\_PATH\\_GROUP\\_ID\\_-](#page-73-6)

89 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-89-3"></span>**[SWS\_PduR\_00896]**

**ule**

d

c

*Upstream requirements:* [SRS\\_GTW\\_06120](#page-29-4)

<span id="page-89-1"></span>**8.3.2.1 PduR\_<User:Up>Transmit**

*Service Name* PduR\_<User:Up>Transmit

)

*Description* Requests transmission of a PDU.

*Available via* PduR\_<module>.h

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType PduR\_<User:Up>Transmit ( PduIdType TxPduId,

the PDU Router module shall return with no action.c

dIf the routing path group exists and the routing path group is already disabled, then

<span id="page-89-0"></span>**8.3.2 Configurable interfaces definitions for interaction with upper layer mod-**

Since the API description now has a generic approach, the serviceIds of the upper layer API functions are generic as well. To differentiate between several upper layers, the PduR uses the moduleIds of the upper layer modules as the instanceId

<span id="page-89-2"></span>**[SWS\_PduR\_00406] Definition of API function PduR\_<User:Up>Transmit**

<span id="page-89-4"></span>const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

90 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06114,](#page-28-9) [SRS\\_GTW\\_-](#page-28-10)

[06115,](#page-28-10) [SRS\\_GTW\\_06116,](#page-28-11) [SRS\\_GTW\\_06130,](#page-29-5) [SRS\\_BSW\\_00310](#page-25-4)

<span id="page-89-5"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

argument in the Det call originated from APIs listed in this section.

<span id="page-90-0"></span>**8.3.2.2 PduR\_<User:Up>CancelTransmit**

*Service Name* PduR\_<User:Up>CancelTransmit

<span id="page-90-4"></span>)

module.

<span id="page-90-1"></span>**8.3.2.3 PduR\_<User:Up>CancelReceive**

*Service Name* PduR\_<User:Up>CancelReceive

<span id="page-90-5"></span>)

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType PduR\_<User:Up>CancelReceive ( PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* PduR\_<module>.h

*Syntax* Std\_ReturnType PduR\_<User:Up>CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

d

c

d

<span id="page-90-3"></span>**[SWS\_PduR\_00769] Definition of API function PduR\_<User:Up>CancelTransmit** *Upstream requirements:* [SRS\\_GTW\\_06122,](#page-29-3) [SRS\\_GTW\\_06114,](#page-28-9) [SRS\\_GTW\\_06115,](#page-28-10) [SRS\\_GTW\\_-](#page-28-11) [06116,](#page-28-11) [SRS\\_GTW\\_06130,](#page-29-5) [SRS\\_BSW\\_00310](#page-25-4)

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

<span id="page-90-2"></span>**[SWS\_PduR\_00767] Definition of API function PduR\_<User:Up>CancelReceive** *Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06114,](#page-28-9) [SRS\\_GTW\\_06115,](#page-28-10) [SRS\\_GTW\\_-](#page-28-11) [06116,](#page-28-11) [SRS\\_GTW\\_06130,](#page-29-5) [SRS\\_BSW\\_00310](#page-25-4)

5

91 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

E\_NOT\_OK: Cancellation was rejected by the destination module.

E\_NOT\_OK: Cancellation was rejected by the destination module.

4 *Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

<span id="page-91-3"></span>**[SWS\_PduR\_91002] Definition of API function PduR\_<User:Up>ReleaseRxBuffer**

module.

<span id="page-91-0"></span>**8.3.2.4 PduR\_<User:Up>ReleaseRxBuffer**

*Service Name* PduR\_<User:Up>ReleaseRxBuffer (draft) *Syntax* void PduR\_<User:Up>ReleaseRxBuffer ( PduIdType RxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId *Parameters (in)* RxPduId Identifier of the received PDU.

**Tags:** atp.Status=draft

*Description* Indication from the upper layer to release the lower layer reception buffer.

argument in the Det call originated from APIs listed in this section.

<span id="page-91-1"></span>**8.3.3 Configurable interfaces definitions for lower layer communication inter-**

Since the API description now has a generic approach, the serviceIds of the lower layer API functions are generic as well. To differentiate between several lower layers, the PduR uses the moduleIds of the lower layer modules as the instanceId

92 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-91-2"></span>)

*Available via* PduR\_<module>.h

c

d

c

*Status:* DRAFT

*Service ID [hex]* 0x7

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* LSduR\_<module>.h

**face module interaction**

<span id="page-92-0"></span>**8.3.3.1 PduR\_<User:Lo>RxIndication**

*Service Name* PduR\_<User:Lo>RxIndication

)

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR\_<module>.h

<span id="page-92-1"></span>**8.3.3.2 PduR\_<User:Lo>TxConfirmation**

*Service Name* PduR\_<User:Lo>TxConfirmation

)

*Service ID [hex]* 0x40

*Sync/Async* Synchronous

*Syntax* void PduR\_<User:Lo>TxConfirmation (

<span id="page-92-5"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

*Sync/Async* Synchronous

*Syntax* void PduR\_<User:Lo>RxIndication (

<span id="page-92-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-92-3"></span>**[SWS\_PduR\_00365] Definition of callback function PduR\_<User:Lo>TxConfirma-**

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06116,](#page-28-11) [SRS\\_GTW\\_06117,](#page-28-12) [SRS\\_GTW\\_-](#page-29-6) [06123,](#page-29-6) [SRS\\_GTW\\_06130,](#page-29-5) [SRS\\_BSW\\_00310](#page-25-4)

5

93 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**tion**

d

c

**tion**

d

<span id="page-92-2"></span>**[SWS\_PduR\_00362] Definition of callback function PduR\_<User:Lo>RxIndica-**

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06116,](#page-28-11) [SRS\\_GTW\\_06117,](#page-28-12) [SRS\\_GTW\\_-](#page-29-6) [06123,](#page-29-6) [SRS\\_GTW\\_06130,](#page-29-5) [SRS\\_BSW\\_00310](#page-25-4)

<span id="page-92-7"></span><span id="page-92-6"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

4

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

<span id="page-93-1"></span>**[SWS\_PduR\_00369] Definition of callback function PduR\_<User:Lo>Trigger**

*Upstream requirements:* [SRS\\_GTW\\_06012,](#page-27-1) [SRS\\_GTW\\_06032,](#page-28-5) [SRS\\_GTW\\_06116,](#page-28-11) [SRS\\_GTW\\_-](#page-28-12)

<span id="page-93-3"></span>[06117,](#page-28-12) [SRS\\_GTW\\_06123,](#page-29-6) [SRS\\_GTW\\_06130,](#page-29-5) [SRS\\_BSW\\_00310](#page-25-4)

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

failure to transmit a PDU.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**Transmit**

d

c

*Available via* PduR\_<module>.h

<span id="page-93-0"></span>**8.3.3.3 PduR\_<User:Lo>TriggerTransmit**

*Service Name* PduR\_<User:Lo>TriggerTransmit

)

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* PduR\_<module>.h

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType PduR\_<User:Lo>TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

94 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

the PDU failed.

<span id="page-93-2"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

<span id="page-94-0"></span>**8.3.4 Configurable interfaces definitions for lower layer transport protocol mod-**

Since the API description now has a generic approach, the serviceIds of the lower layer transport protocol API functions are generic as well. To differentiate between several lower layers, the PduR uses the moduleIds of the lower layer modules as the

<span id="page-94-2"></span>**[SWS\_PduR\_00512] Definition of callback function PduR\_<User:LoTp>CopyRx**

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06121,](#page-29-7) [SRS\\_BSW\\_00310](#page-25-4)

*Syntax* BufReq\_ReturnType PduR\_<User:LoTp>CopyRxData ( PduIdType id,

> <span id="page-94-3"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

95 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

instanceId argument in the Det call originated from APIs listed in this section.

**ule interaction**

**Data**

d

c

<span id="page-94-1"></span>**8.3.4.1 PduR\_<User:LoTp>CopyRxData**

*Service Name* PduR\_<User:LoTp>CopyRxData

)

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* PduR\_<module>.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-95-0"></span>**8.3.4.2 PduR\_<User:LoTp>RxIndication**

*Service Name* PduR\_<User:LoTp>RxIndication

)

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* PduR\_<module>.h

<span id="page-95-1"></span>**8.3.4.3 PduR\_<User:LoTp>StartOfReception**

*Service Name* PduR\_<User:LoTp>StartOfReception

)

*Service ID [hex]* 0x46

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-95-5"></span>PduIdType id,

*Parameters (in)* id Identification of the I-PDU.

*Syntax* void PduR\_<User:LoTp>RxIndication ( PduIdType id,

<span id="page-95-4"></span>Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

**tion**

d

c

d

**Reception**

<span id="page-95-2"></span>**[SWS\_PduR\_00375] Definition of callback function PduR\_<User:LoTp>RxIndica-**

<span id="page-95-6"></span>result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

<span id="page-95-3"></span>**[SWS\_PduR\_00507] Definition of callback function PduR\_<User:LoTp>StartOf**

5

96 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06121,](#page-29-7) [SRS\\_BSW\\_00310](#page-25-4)

*Syntax* BufReq\_ReturnType PduR\_<User:LoTp>StartOfReception (

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06121,](#page-29-7) [SRS\\_BSW\\_00310](#page-25-4)

4

<span id="page-96-2"></span>TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-96-1"></span>**[SWS\_PduR\_00518] Definition of callback function PduR\_<User:LoTp>CopyTx**

5

97 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06121,](#page-29-7) [SRS\\_BSW\\_00310](#page-25-4)

*Syntax* BufReq\_ReturnType PduR\_<User:LoTp>CopyTxData ( PduIdType id,

> <span id="page-96-3"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

Length equal to 0.

*Available via* PduR\_<module>.h

<span id="page-96-0"></span>**8.3.4.4 PduR\_<User:LoTp>CopyTxData**

*Service Name* PduR\_<User:LoTp>CopyTxData

)

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

**Data**

d

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Parameters (inout)* None

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

4

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

98 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Parameters (inout)* None

*Available via* PduR\_<module>.h

c

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

<span id="page-97-0"></span>upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

<span id="page-98-0"></span>**8.3.4.5 PduR\_<User:LoTp>TxConfirmation**

*Service Name* PduR\_<User:LoTp>TxConfirmation

)

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* PduR\_<module>.h

<span id="page-98-1"></span>**8.4 Scheduled functions**

<span id="page-98-2"></span>**8.5 Expected Interfaces**

PDU Router does not require scheduled functions.

In this chapter all interfaces required from other modules are listed.

*Syntax* void PduR\_<User:LoTp>TxConfirmation ( PduIdType id,

<span id="page-98-4"></span>Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

**mation**

d

c

<span id="page-98-3"></span>**[SWS\_PduR\_00381] Definition of callback function PduR\_<User:LoTp>TxConfir-**

<span id="page-98-5"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

As any PDU Router operation is triggered by an adjacent communication module the

The PDU router module is modeled as a generic module that can interface to different upper and lower modules. The approach taken to model this generic approach is to have a virtual module called GenericComServices. This virtual module contains a set of APIs that the PDU router will call in upper layer or lower layer modules. These APIs are generic in the way that they contain a tag <Lo>, <Up> and <LoTp> that is replaced with the interfaced module. The tag is set by the configuration in the [PduRBswModules](#page-123-1) container using the [PduRBswModuleRef](#page-131-0) reference parameter.

99 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

whether the transmission was successful or not.

*Upstream requirements:* [SRS\\_GTW\\_06026,](#page-27-0) [SRS\\_GTW\\_06121,](#page-29-7) [SRS\\_BSW\\_00310](#page-25-4)

been configured then this callout shall be called.

a PDU in a lower layer communication module.

PDU in a lower layer transport protocol module.

a PDU in a lower layer communication module.

communication interface module.

layer reception buffer.

<span id="page-99-0"></span>**8.5.1 Mandatory Interfaces**

depend on the configuration.

<span id="page-99-1"></span>**8.5.2 Optional Interfaces**

of the module.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-25-15)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-25-15)

*API Function Header File Description*

*API Function Header File Description*

**R**

d

c

d

The PDU Router does not require mandatory interfaces. The required API functions

<span id="page-99-3"></span>**[SWS\_PduR\_91001] Definition of mandatory interfaces required by module Pdu**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-99-2"></span>**[SWS\_PduR\_00424] Definition of optional interfaces requested by module PduR**

<Provider:Lo>\_CancelTransmit – Requests cancellation of an ongoing transmission of

<Provider:Lo>\_ReleaseRxBuffer LSduR\_<module>.h Indication from the upper layer to release the lower

<Provider:LoTp>\_CancelReceive – Requests cancellation of an ongoing reception of a

<Provider:LoTp>\_CancelTransmit – Requests cancellation of an ongoing transmission of

5

100 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<Provider:Up>\_RxIndication – Indication of a received PDU from a lower layer

<Provider:Lo>\_Transmit – Requests transmission of a PDU.

<Provider:LoTp>\_Transmit – Requests transmission of a PDU.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

API, the result indicates whether the transmission

transmitted on its network, the result indicates whether the transmission was successful or not.

changing PduInfoPtr.

transmit a PDU.

availableDataPtr.

Length equal to 0.

was successful or not.

4

<Provider:Up>\_TriggerTransmit – Within this API, the upper layer module (called

<Provider:Up>\_TxConfirmation – The lower layer communication interface module

<Provider:UpTp>\_CopyRxData – This function is called to provide the received data of

<Provider:UpTp>\_CopyTxData – This function is called to acquire the transmit data of

<Provider:UpTp>\_StartOfReception – This function is called at the start of receiving an

<Provider:UpTp>\_TpRxIndication – Called after an I-PDU has been received via the TP

101 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<Provider:UpTp>\_TpTxConfirmation – This function is called after the I-PDU has been

Det\_ReportError Det.h Service to report development errors.

c

*API Function Header File Description*

«module» CanIf

<span id="page-101-0"></span>**9 Sequence diagrams**

layer module of the PDU Router.

<span id="page-101-1"></span>**9.1 I-PDU Reception**

module.

The goal of this chapter is to make the understanding of the PDU Router easier. For this purpose sequence diagrams which show different communication scenarios are used. Please consider that the sequence diagrams are not exhaustive and are only used to support the functional specification (Chapter [7\)](#page-30-0) and API specification (Chapter [8\)](#page-82-0).

Focus of the sequence diagrams is the PDU Router and therefore interactions between

Note: The sequence diagrams of the I-PDU Multiplexer are shown in [\[4\]](#page-20-6). Depending on the interaction scenario the IpduM has to be considered as an upper layer or a lower

Note: The diagrams in this chapter are to show specific use-cases. They are not

The reception of an I-PDU received from a Communication Interface module or from

Note that the PDU Router is not the only customer for the Communication Interface modules and I-PDUs. Other modules such as NM and TP modules receive PDUs

Following [Figure](#page-101-3) [9.1](#page-101-3) shows reception of I-PDU from the CanIf module to the COM

«module» PduR

--

<span id="page-101-3"></span> -

 -

  ---

**Figure 9.1: CanIf to COM I-PDU reception**

102 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

other modules (e.g. between an interface and its driver) are not shown.

requirements for an implementation of the PDU Router module.

Transport Protocol module and forwarded to the COM module.

directly from the Communication Interface modules.

<span id="page-101-2"></span>**9.1.1 CanIf module I-PDU reception**

copy buffer()

Com\_RxIndication(PduIdType, const PduInfoType\*)

«module» Com

«module» FrIf

> «module» LinIf

<span id="page-102-0"></span>**9.1.2 FrIf module I-PDU reception**

«module» Com

ule.

ule.

Following [Figure](#page-102-3) [9.2](#page-102-3) shows reception of I-PDU from the FrIf module to the COM mod-

«module» PduR

--

--

module. The reception is made using the Transport Protocol APIs.

Com\_RxIndication(PduIdType, const PduInfoType\*)

copy buffer()

<span id="page-102-2"></span>**9.1.4 CanTp module I-PDU reception**

<span id="page-102-4"></span> -

 -

  ---

**Figure 9.3: LinIf to COM I-PDU reception**

Following [Figure](#page-103-0) [9.4](#page-103-0) shows reception of I-PDU from the CanTp module to the DCM

103 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

Com\_RxIndication(PduIdType, const PduInfoType\*)

copy buffer()

<span id="page-102-1"></span>**9.1.3 LinIf module I-PDU reception**

«module» Com

<span id="page-102-3"></span> -

 -

  ---

**Figure 9.2: FrIf to COM I-PDU reception**

Following [Figure](#page-102-4) [9.3](#page-102-4) shows reception of I-PDU from the LinIf module to the COM mod-

«module» PduR

const PduInfoType\*)

PduR\_<User:Lo>RxIndication(PduIdType,

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

PduLengthType\*)

«module» PduR

<span id="page-103-0"></span>**Figure 9.4: CanTp to Dcm TP PDU reception**

104 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

«module» Dcm

copy data()

copy data()

copy data()

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

AUTOSAR CP R24-11

«module» CanTp

«module» CanIf

copy data()

<span id="page-104-0"></span>**9.2 I-PDU transmission**

module.

«module» Com

Interface module or a Transport Protocol module.

<span id="page-104-1"></span>**9.2.1 CanIf module I-PDU transmission**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

The transmission of an I-PDU transmitted from the COM module to a Communication

Following [Figure](#page-104-2) [9.5](#page-104-2) shows transmission of I-PDU from the COM module to the CanIf

 

**Figure 9.5: Com to CanIf I-PDU transmission**

105 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:lo>TxConfirmation(PduIdType, Std\_ReturnType)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

 

«module» PduR

-

<span id="page-104-2"></span>-

<span id="page-105-0"></span>**9.2.2 FrIf module I-PDU transmission**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType,

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

-

-

 

<span id="page-105-1"></span> --

 --

**Figure 9.6: Com to FrIf I-PDU transmission**

106 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType\*)

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

module using trigger transmit.

copy buffer()

PduInfoType\*)

«module» Com

Following [Figure](#page-105-1) [9.6](#page-105-1) shows transmission of I-PDU from the COM module to the FrIf

«module» PduR

AUTOSAR CP R24-11

«module» FrIf

> -

 

set flag()

«module» LinIf

<span id="page-106-0"></span>**9.2.3 LinIf module I-PDU transmission**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

LIN sporadic frame.

«module» Com

Following [Figure](#page-106-1) [9.7](#page-106-1) shows transmission of I-PDU from the COM module to the LinIf module using transmit and later trigger transmit functions. In this case the I-PDU is a

> «module» PduR

-

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

copy buffer()

-

 - -

<span id="page-106-1"></span>-

 -

 --

 -

**Figure 9.7: Com to LinIf I-PDU transmission (LIN sporadic frame)**

107 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 --

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>TriggerTransmit(Std\_ReturnType,

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduIdType, PduInfoType\*)

AUTOSAR CP R24-11

- 

set flag()

 

«module» LinIf

PduR\_<User:Lo>TriggerTransmit(PduIdType,

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*)

Following [Figure](#page-107-0) [9.8](#page-107-0) shows transmission of I-PDU from the COM module to the LinIf module using trigger transmit. In this case the I-PDU is all other types except LIN

> «module» PduR

-

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

 - -

<span id="page-107-0"></span>

-

 

 -

 -

**Figure 9.8: Com to LinIf I-PDU transmission (LIN sporadic non-frame)**

108 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

--

  -

sporadic frame.

«module» Com

copy buffer()

AUTOSAR CP R24-11

 ---

 

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-108-0"></span>**9.2.4 CanTp module I-PDU transmission**

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_TpTxConfirmation(PduIdType, Std\_ReturnType)

module using the Transport Protocol API.

copy data()

copy data()

«module» Dcm

Following [Figure](#page-108-1) [9.9](#page-108-1) shows transmission of I-PDU from the DCM module to the CanTp

<span id="page-108-1"></span>**Figure 9.9: Dcm to CanTp PDU transmission**

109 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

«module» PduR

AUTOSAR CP R24-11

«module» CanTp

«module» LinIf

-

-

-

 -

 -

 -

 !"# !"#

 -

 

<span id="page-109-0"></span>**9.2.5 Multicast I-PDU transmission on Transport Protocol modules**

«module» PduR

the Transport Protocol API.

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_TpTxConfirmation(PduIdType,

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

<span id="page-109-1"></span>Std\_ReturnType)

**and LIN**

«module» Dcm

Following [Figure](#page-109-1) [9.10](#page-109-1) shows transmission of I-PDU from the DCM module to the CanTp, FrTp and LinTp (LinIf includes the Transport Protocol module) module using

> «module» CanTp

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

FrTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.10: Local PDU transmission on Transport Protocol from Dcm to CAN, FlexRay**

110 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

«module» FrTp

<span id="page-110-0"></span>**9.3 Gateway of I-PDU**

<span id="page-110-1"></span>**9.3.1 Gateway between two CanIfs**

-

-

#!-

 

 !!
 "  -

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

<span id="page-110-2"></span> -!!

! # -

 

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

-

 

**Figure 9.11: Gateway of I-PDU from CAN1 to CAN2**

111 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

-

(CAN1 and CAN2) using CanIf.

«module» PduR

Following use-cases shows how the PDU Router modules will gateway I-PDUs.

Following [Figure](#page-110-2) [9.11](#page-110-2) shows how an I-PDU is gatewayed between two CAN networks

«module» CanIf

> ---

 

copy data()

 

 

<span id="page-111-0"></span>**9.3.2 Gateway from CAN to FlexRay**

«module» PduR

alt

alt

[NOT ImmediateBufferAccess]

[NOT ImmediateBufferAccess]

[ImmediateBufferAccess]

using trigger transmit (with buffering and without buffering).

copy buffer()

copy buffer()

--

-

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

 

!" -

<span id="page-111-1"></span>-

 - -

 -

**Figure 9.12: Gateway of I-PDU from CAN to FlexRay**

112 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

 ## \$ -

 

copy buffer()

 

 - 

Following [Figure](#page-111-1) [9.12](#page-111-1) shows how an I-PDU is gatewayed between CAN and FlexRay,

PduR\_<User:Lo>RxIndication(PduIdType, const PduInfoType\*)

«module» FrIf

AUTOSAR CP R24-11

«module» CanIf

«module» LinIf

<span id="page-112-0"></span>**9.3.3 Gateway from CAN to LIN**

«module» PduR

-

 

alt

[if LIN sporadic frame]

-

[otherwise]

 

  - 

 

Following [Figure](#page-112-1) [9.13](#page-112-1) shows how an I-PDU is gatewayed from CAN to LIN, using trigger

 

-

-

<span id="page-112-1"></span>&

! -

 % 

 
 -

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

#\$

**Figure 9.13: Gateway of I-PDU from CAN to LIN**

113 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

"

«module» CanIf

transmit (LIN sporadic frame and all other LIN frame types).

PduR\_<User:Lo>RxIndication(PduIdType,

buffer IPDU()

copy data()

const PduInfoType\*)

AUTOSAR CP R24-11

flag frame for transmission()

«module» CanIf

> 

> > -

-

copy data()

<span id="page-113-0"></span>**9.3.4 Gateway from CAN to CAN and received by the COM module**

«module» PduR

received locally by the COM module.

«module» Com

Com\_RxIndication(PduIdType, const PduInfoType\*)

-

 

 -

 -


! " #

 - 

 - 

Following [Figure](#page-113-1) [9.14](#page-113-1) shows how an I-PDU is gatewayed from CAN1 to CAN2 and also

PduR\_<User:Lo>TxConfirmation(PduIdType,

<span id="page-113-1"></span>**Figure 9.14: Gateway of I-PDU from CAN to CAN and Com**

114 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

CanIf\_Transmit(Std\_ReturnType, PduIdType,

PduR\_<User:Lo>RxIndication(PduIdType,

Std\_ReturnType)

const PduInfoType\*)

const PduInfoType\*)

AUTOSAR CP R24-11

-

- 

 

<span id="page-114-0"></span>**9.3.5 Singlecast Gateway TP I-PDU**

«module» PduR

-

 

 -

--

 -

 

 

 

 

 

 

 

 

 

 

 

 -

 

 

 

 

Fly Gatewayed between two CAN networks.

copy data()

copy data()

Following [Figure](#page-114-1) [9.15](#page-114-1) shows how a Transport Protocol (multi N-PDU) I-PDU is On-The-

PduR\_<User:LoTp>StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

<span id="page-114-1"></span>PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.15: TP PDU On-The-Fly Gatewaying**

115 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>RxIndication(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

AUTOSAR CP R24-11

«module» CanTp

<span id="page-115-0"></span>**9.3.6 Multicast Gateway TP I-PDU with Forwarding to Upper Layer**

ticast Gatewaying from J1939Tp to CAN and LIN with forwarding to DCM.

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

copy data()

PduR\_J1939TpRxIndication(PduIdType, Std\_ReturnType)

copy data()

copy data()

copy data()

copy data()

«module» PduR

«module» Dcm

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

copy data()

The following [Figure](#page-115-1) [9.16](#page-115-1) shows a Transport Protocol (multi N-PDU) I-PDU Direct Mul-

PduR\_J1939TpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

«module» J1939Tp

-

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_LinTpTxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-115-1"></span>**Figure 9.16: TP PDU Direct Multicast Gatewaying with Forwarding to Upper Layer**

116 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_LinTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_LinTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

 -

«module» CanTp

> -

 -

 

 

-

 -

AUTOSAR CP R24-11

«module» LinTp

<span id="page-116-0"></span>**9.3.7 Gateway Single Frame TP I-PDU with Forwarding to Upper Layer**

«module» PduR

Gatewaying from CAN1 to CAN2 with forwarding to DCM.

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

and cannot be processed by the DCM.

copy data()

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

«module» Dcm

The following [Figure](#page-116-1) [9.17](#page-116-1) shows a Transport Protocol I-PDU (contained in a SF) Direct

copy data()

copy data()

<span id="page-116-1"></span>**Figure 9.17: TP PDU Direct Gatewaying with Forwarding to Upper Layer**

The I-PDU must be buffered in the PDU Router since the DCM module is not aware of that it will be Gatewayed to CAN2. Such gatewaying is controlled by the configuration

117 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduInfoType\*, PduLengthType\*)

PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

AUTOSAR CP R24-11

«module» CanTp

> -

-

 -

 

-

 

«module» CanTp

<span id="page-117-0"></span>**9.3.8 Gateway Broadcast Announce Message of J1939Tp**

J1939Tp) is performed in a Direct Gatewaying fashion.

«module» PduR

 

-

 

 -

--

 

 -

 

 

 -

 

 

 !" 

 

> 

 

 

 

 

 

 

 

 

 

 

copy data()

copy data()

 

!"

!"

The following [Figure](#page-117-1) [9.18](#page-117-1) shows how routing of a broadcast TP protocol (e.g. BAM of

PduR\_J1939TpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

<span id="page-117-1"></span>PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.18: Routing of Broadcast Tp protocol**

118 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_J1939TpRxIndication(PduIdType, const PduInfoType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

AUTOSAR CP R24-11

«module» J1939Tp

<span id="page-118-0"></span>**10 Configuration specification**

<span id="page-118-1"></span>**10.1 How to read this chapter**

Router module, see further section [10.1.1.](#page-118-2)

*Upstream requirements:* [SRS\\_GTW\\_06002,](#page-26-11) [SRS\\_BSW\\_00404](#page-25-9)

*Upstream requirements:* [SRS\\_GTW\\_06001,](#page-26-2) [SRS\\_BSW\\_00404](#page-25-9)

possible when the PDU Router module is uninitialized.c

PDU Router.

SWS\_BSWGeneral].

<span id="page-118-2"></span>**10.1.1 Variants**

<span id="page-118-3"></span>**[SWS\_PduR\_00295]**

<span id="page-118-4"></span>**[SWS\_PduR\_00296]**

update the ECU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-118-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-119-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2,](#page-20-4)

dThe PDU Router module shall support the update of the routing configuration (i.e. the

Support of post-build update of the routing table is not always desired. Therefore postbuild update of the routing table is only supported in the variant post-build of the PDU

The post-build comes in two flavors: Selectable and Loadable, there is no restriction

dIf the variant post-build is supported, the update of the routing tables shall only be

Remark: The process how the update of the routing tables is performed is not restricted. Most likely a reflashing of the memory segment that holds the table will be done by the bootloader - a separate program which may be loaded after a reboot to

119 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

on using any of them in the PDU Router module or even a combination of them.

PDU Router routing tables) at post build-time if this variant is supported.c

intend to leave Chapter [10.1](#page-118-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-151-0) specifies published information of the module PDU Router.

<span id="page-119-1"></span>**[SWS\_PduR\_00281]**

[tionId](#page-86-5) see section [8.3.1.3.](#page-86-1)

*Upstream requirements:* [SRS\\_GTW\\_06097,](#page-28-8) [SRS\\_BSW\\_00404](#page-25-9)

the unique configuration identifier: [PduRConfigurationId](#page-138-2)c

<span id="page-119-0"></span>**10.2 Containers and configuration parameters**

level PDU Router configuration container PduR is shown in [Figure](#page-120-1) [10.1.](#page-120-1)

dThe post-build time configuration of the PDU Router module shall be identifiable by

Remark: The unique configuration identifier is not used to select one of multiple postbuild configuration sets of the PDU Router module, but for unique identification of the current PDU Router module post-build configuration, e.g. for Diagnostics or for checking at runtime that the post-build configurations of related communication modules match. The configuration identifier can be read via the API [PduR\\_GetConfigura-](#page-86-5)

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in chapter [7](#page-30-0) and chapter [8.](#page-82-0) An overview of the top-

120 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW: EcucReferenceDef

+reference

+destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRRoutingPaths: EcucParamConfContainerDef

+container

<span id="page-120-0"></span>**10.2.1 PduR**

PduRGeneral: EcucParamConfContainerDef

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> PduRConfigurationId: EcucIntegerParamDef

PduRMaxRoutingPathGroupCnt: EcucIntegerParamDef

PduRMaxRoutingPathCnt: EcucIntegerParamDef

**Figure 10.1: PDU Router Configuration Overview - [PduR](#page-121-1)**

121 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

min = 0 max = 65535

+subContainer

+subContainer

+parameter

+parameter

+parameter

+subContainer

+container

+container

+container

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-120-1"></span>min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

**[ECUC\_PduR\_00293] Definition of EcucModuleDef PduR** d

PduRPduMaxLength: EcucIntegerParamDef

+subContainer

PduRSrcPduRRef: EcucReferenceDef

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+subContainer

+parameter

+reference

min = 1 max = 4294967295 AUTOSAR CP R24-11

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

PduRDestPduRRef: EcucReferenceDef

**Module Name** PduR

**Post-Build Variant Support** true

<span id="page-121-0"></span>**10.2.2 PduRDemEventParameterRefs**

**Container Name** PduRDemEventParameterRefs

**Included Containers**

c

**ParameterRefs** d

**Parent Container** [PduR](#page-121-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Configuration of the PduR (PDU Router) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[PduRBswModules](#page-123-1) 0..\* Each container describes a specific BSW module (upper/CDD/

[PduRDemEventParameterRefs](#page-121-2) 0..1 Container for the references to DemEventParameter elements

[PduRGeneral](#page-132-1) 1 This container is a subcontainer of PduR and specifies the

**[ECUC\_PduR\_00365] Definition of EcucParamConfContainerDef PduRDemEvent**

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Link time** –

**Post-build time** –

122 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-121-2"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

[PduRRoutingPaths](#page-138-1) 1 Represents one table of routing paths.

<span id="page-121-1"></span>lower/IpduM) that the PDU Router shall interface to.

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future configurations may include these modules).

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and link-time for variant handling.

can be extended by vendor-specific error references.

general configuration parameters of the PDU Router.

**Container Name Multiplicity Scope / Dependency**

**Included Parameters**

**No Included Containers**

**BUFFER\_OVERFLOW** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [PduRDemEventParameterRefs](#page-121-2)

[PDUR\\_ROUTING\\_PATH\\_BUFFER\\_OVERFLOW](#page-122-0) 0..1 [\[ECUC\\_PduR\\_00366\]](#page-122-1)

<span id="page-122-1"></span>**[ECUC\_PduR\_00366] Definition of EcucReferenceDef PDUR\_ROUTING\_PATH\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

123 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-122-0"></span>Dem\_SetEventStatus in case PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

PduRTransmit: EcucBooleanParamDef

PduRRxIndication: EcucBooleanParamDef

PduRStartOfReception: EcucBooleanParamDef

PduRCopyRxData: EcucBooleanParamDef

PduRTpTransmit: EcucBooleanParamDef

PduRCopyTxData: EcucBooleanParamDef

PduRTpTxConfirmation: EcucBooleanParamDef

PduRTpRxIndication: EcucBooleanParamDef

PduRReleaseRxBuffer: EcucBooleanParamDef

VARIANT-POST-BUILD

Ecu Configuration Description Template

EcucModuleConfigurationValues

ARElement

+parameter

+parameter

+parameter

<span id="page-123-2"></span>+parameter

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future

**Pre-compile time** X VARIANT-PRE-COMPILE,

+parameter

+parameter

+parameter

+parameter

+parameter

PduRBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

PduRTxConfirmation: EcucBooleanParamDef

PduRRetransmission: EcucBooleanParamDef

PduRCancelReceive: EcucBooleanParamDef

PduRCancelTransmit: EcucBooleanParamDef

PduRCommunicationInterface: EcucBooleanParamDef PduRTransportProtocol: EcucBooleanParamDef

PduRUpperModule: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

<span id="page-123-0"></span>**10.2.3 PduRBswModules**

**Container Name** PduRBswModules

**Parent Container** [PduR](#page-121-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**ules** d

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

PduRTriggertransmit: EcucBooleanParamDef

PduRLowerModule: EcucBooleanParamDef

**Figure 10.2: [PduRBswModules](#page-123-1)**

<span id="page-123-3"></span>**[ECUC\_PduR\_00295] Definition of EcucParamConfContainerDef PduRBswMod-**

**Description** Each container describes a specific BSW module (upper/CDD/lower/IpduM) that the

configurations may include these modules).

**Link time** –

**Post-build time** –

5

124 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-123-1"></span>PDU Router shall interface to.

lowerMultiplicity = 1 upperMultiplicity = 1

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

4

<span id="page-124-1"></span>**[ECUC\_PduR\_00340] Definition of EcucBooleanParamDef PduRCancelReceive** d

**Description** Specifies if the Transport protocol module supports the CancelReceive API or not.

**Link time** –

**Post-build time** –

125 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

<span id="page-124-0"></span>Value true the API is supported.

**Parameter Name Multiplicity ECUC ID**

[PduRCancelReceive](#page-124-0) 1 [\[ECUC\\_PduR\\_00340\]](#page-124-1) [PduRCancelTransmit](#page-125-0) 1 [\[ECUC\\_PduR\\_00297\]](#page-125-2) [PduRCommunicationInterface](#page-125-1) 1 [\[ECUC\\_PduR\\_00298\]](#page-125-3) [PduRCopyRxData](#page-125-4) 1 [\[ECUC\\_PduR\\_00360\]](#page-125-5) [PduRCopyTxData](#page-126-1) 1 [\[ECUC\\_PduR\\_00362\]](#page-126-2) [PduRLowerModule](#page-126-0) 1 [\[ECUC\\_PduR\\_00307\]](#page-126-3) [PduRReleaseRxBuffer](#page-127-0) 1 [\[ECUC\\_PduR\\_00368\]](#page-127-1) [PduRRetransmission](#page-127-2) 1 [\[ECUC\\_PduR\\_00332\]](#page-127-3) [PduRRxIndication](#page-127-4) 1 [\[ECUC\\_PduR\\_00358\]](#page-127-5) [PduRStartOfReception](#page-128-0) 1 [\[ECUC\\_PduR\\_00359\]](#page-128-1) [PduRTpRxIndication](#page-128-2) 1 [\[ECUC\\_PduR\\_00364\]](#page-128-3) [PduRTpTransmit](#page-129-0) 1 [\[ECUC\\_PduR\\_00361\]](#page-129-1) [PduRTpTxConfirmation](#page-129-2) 1 [\[ECUC\\_PduR\\_00363\]](#page-129-3) [PduRTransmit](#page-129-4) 1 [\[ECUC\\_PduR\\_00357\]](#page-129-5) [PduRTransportProtocol](#page-130-0) 1 [\[ECUC\\_PduR\\_00312\]](#page-130-1) [PduRTriggertransmit](#page-130-2) 1 [\[ECUC\\_PduR\\_00313\]](#page-130-3) [PduRTxConfirmation](#page-131-2) 1 [\[ECUC\\_PduR\\_00314\]](#page-131-3) [PduRUpperModule](#page-131-1) 1 [\[ECUC\\_PduR\\_00338\]](#page-131-4) [PduRBswModuleRef](#page-131-0) 1 [\[ECUC\\_PduR\\_00294\]](#page-131-5)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** PduRCancelReceive **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-125-2"></span>**[ECUC\_PduR\_00297] Definition of EcucBooleanParamDef PduRCancelTransmit**

**Description** Specifies if the BSW module supports the CancelTransmit API or not. Value true the

**Link time** –

**Post-build time** –

<span id="page-125-3"></span>**[ECUC\_PduR\_00298] Definition of EcucBooleanParamDef PduRCommunication**

**Description** Specifies if the BSW module supports the Communication Interface APIs or not. Value

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-125-5"></span>**[ECUC\_PduR\_00360] Definition of EcucBooleanParamDef PduRCopyRxData** d

**Description** Specifies if the Transport protocol module supports the CopyRxData API or not. Value

5

126 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-125-4"></span>true the API is supported.

A module can have both Communication Interface APIs and Transport Protocol APIs

<span id="page-125-1"></span>true the APIs are supported.

(e.g. the COM module).

**Pre-compile time** X All Variants

<span id="page-125-0"></span>API is supported.

d

c

c

**Interface** d

**Parameter Name** PduRCancelTransmit **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Parameter Name** PduRCommunicationInterface

**Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** PduRCopyRxData **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

<span id="page-126-2"></span>**[ECUC\_PduR\_00362] Definition of EcucBooleanParamDef PduRCopyTxData** d

**Description** Specifies if the Transport protocol module supports the CopyTxData API or not. Value

**Link time** –

**Post-build time** –

<span id="page-126-3"></span>**[ECUC\_PduR\_00307] Definition of EcucBooleanParamDef PduRLowerModule** d

**Description** The PduRLowerModule will decide who will call the APIs and who will implement the

Transmit API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

127 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

For example, if the CanIf module is referenced then the PDU Router module will implement the PduR\_CanIfRxIndication API. And the PDUR module will call the CanIf\_

An upper module can also be an lower module (e.g. the IpduM module).

**Pre-compile time** X All Variants

<span id="page-126-1"></span>true the API is supported.

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: ECU

**Parameter Name** PduRCopyTxData **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** PduRLowerModule **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

<span id="page-126-0"></span>APIs.

**Value Configuration Class**

**Pre-compile time** X All Variants

<span id="page-127-1"></span>**[ECUC\_PduR\_00368] Definition of EcucBooleanParamDef PduRReleaseRxBuffer**

**Description** Specifies if BSW module supports the ReleaseRxBuffer API or not. Value true the API

**Link time** –

**Post-build time** –

<span id="page-127-3"></span>**[ECUC\_PduR\_00332] Definition of EcucBooleanParamDef PduRRetransmission**

**Description** If set to true this means that the destination transport protocol module will use the

**Link time** –

**Post-build time** –

<span id="page-127-5"></span>**[ECUC\_PduR\_00358] Definition of EcucBooleanParamDef PduRRxIndication** d

**Description** Specifies if BSW module supports the RxIndication API or not. Value true the API is

<span id="page-127-4"></span>5

128 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

retransmission.

supported.

<span id="page-127-2"></span>retransmission feature. This parameter might be set to false if the retransmission feature is not used, even though the destination transport protocol is supporting it. This parameter is only valid for transport protocol modules and gateway operations. If

transmission from a local upper layer module this module will handle the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

*Status:* DRAFT

**Parameter Name** PduRReleaseRxBuffer **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** PduRRxIndication **Parent Container** [PduRBswModules](#page-123-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** PduRRetransmission **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-127-0"></span>is supported.

**Tags:** atp.Status=draft

d

c

d

c

4

**Link time** –

**Post-build time** –

<span id="page-128-1"></span>**[ECUC\_PduR\_00359] Definition of EcucBooleanParamDef PduRStartOfRecep-**

**Description** Specifies if the Transport protocol module supports the StartOfReception API or not.

**Pre-compile time** X All Variants

<span id="page-128-0"></span>Value true the API is supported.

**Link time** –

**Post-build time** –

<span id="page-128-3"></span>**[ECUC\_PduR\_00364] Definition of EcucBooleanParamDef PduRTpRxIndication**

**Description** Specifies if the Transport protocol module supports the TpRxIndication API or not.

**Link time** –

**Post-build time** –

129 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

<span id="page-128-2"></span>Value true the API is supported.

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** PduRTpRxIndication **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

d

c

**tion** d

**Type** EcucBooleanParamDef

**Parameter Name** PduRStartOfReception **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

<span id="page-129-1"></span>**[ECUC\_PduR\_00361] Definition of EcucBooleanParamDef PduRTpTransmit** d

**Description** Specifies if BSW module supports the TP Transmit API or not. Value true the API is

**Link time** –

**Post-build time** –

<span id="page-129-3"></span>**[ECUC\_PduR\_00363] Definition of EcucBooleanParamDef PduRTpTxConfirma-**

**Description** Specifies if the Transport protocol module supports the TpTxConfirmation API or not.

**Pre-compile time** X All Variants

<span id="page-129-2"></span>Value true the API is supported.

**Link time** –

**Post-build time** –

<span id="page-129-5"></span>**[ECUC\_PduR\_00357] Definition of EcucBooleanParamDef PduRTransmit** d

**Link time** –

**Post-build time** –

5

130 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-129-4"></span>supported.

**Description** Specifies if BSW module supports the (IF) Transmit API or not. Value true the API is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-129-0"></span>supported.

**Parameter Name** PduRTpTransmit **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Parameter Name** PduRTpTxConfirmation **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** PduRTransmit **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

**tion** d

4

<span id="page-130-1"></span>**[ECUC\_PduR\_00312] Definition of EcucBooleanParamDef PduRTransportProto-**

**Description** The PDU Router module shall use the API parameters specified for transport protocol

**Link time** –

**Post-build time** –

<span id="page-130-3"></span>**[ECUC\_PduR\_00313] Definition of EcucBooleanParamDef PduRTriggertransmit**

**Description** Specifies if the BSW module supports the TriggerTransmit API or not. Value true

Transmit interface of an upper layer module.

**Link time** –

**Post-build time** –

131 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

<span id="page-130-2"></span>means that the BSW module supports the TriggerTransmit interface which a lower layer module can call and also that it can call the TriggerTransmit interface of an upper layer module. Value false means that the BSW module does not support the TriggerTransmit interface which a lower layer module can call and also that it shall not call the Trigger

**Pre-compile time** X All Variants

**Scope / Dependency** scope: ECU

**Parameter Name** PduRTransportProtocol **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** PduRTriggertransmit **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-130-0"></span>interface.

c

c

d

c

**col** d

<span id="page-131-3"></span>**[ECUC\_PduR\_00314] Definition of EcucBooleanParamDef PduRTxConfirmation**

**Description** Specifies if the BSW module supports the TxConfirmation API or not. Value true the

**Link time** –

**Post-build time** –

<span id="page-131-4"></span>**[ECUC\_PduR\_00338] Definition of EcucBooleanParamDef PduRUpperModule** d

**Description** The PduRUpperModule will decide who will call the APIs and who will implement the

Indication API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-131-5"></span>**[ECUC\_PduR\_00294] Definition of EcucForeignReferenceDef PduRBswModule**

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter

5

132 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-131-0"></span>definition template).

of them.

For example, if the COM module is referenced then the PDU Router module will implement the PduR\_Transmit API. And the PDUR module will call the Com\_Rx

Example, there could be several configurations of LinIf and this reference selects one

An upper module can also be an lower module (e.g. the IpduM module).

**Pre-compile time** X All Variants

<span id="page-131-2"></span>API is supported.

d

c

c

**Ref** d

**Parameter Name** PduRTxConfirmation **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** PduRBswModuleRef **Parent Container** [PduRBswModules](#page-123-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** PduRUpperModule **Parent Container** [PduRBswModules](#page-123-1)

**Type** EcucBooleanParamDef

<span id="page-131-1"></span>APIs.

**Value Configuration Class**

4

**Pre-compile time** X All Variants

+parameter

+parameter

+parameter

+parameter

**Figure 10.3: [PduRGeneral](#page-132-1)**

**[ECUC\_PduR\_00305] Definition of EcucParamConfContainerDef PduRGeneral** d

133 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Description** This container is a subcontainer of PduR and specifies the general configuration

<span id="page-132-1"></span>parameters of the PDU Router.

[PduRDevErrorDetect](#page-133-0) 1 [\[ECUC\\_PduR\\_00302\]](#page-133-1) [PduRMetaDataSupport](#page-133-2) 0..1 [\[ECUC\\_PduR\\_00347\]](#page-133-3) [PduRVersionInfoApi](#page-134-1) 1 [\[ECUC\\_PduR\\_00316\]](#page-134-2) [PduRZeroCostOperation](#page-134-0) 1 [\[ECUC\\_PduR\\_00317\]](#page-134-3)

**Parameter Name Multiplicity ECUC ID**

PduRDevErrorDetect: EcucBooleanParamDef defaultValue = false

PduRVersionInfoApi: EcucBooleanParamDef defaultValue = false

PduRZeroCostOperation: EcucBooleanParamDef PduRMetaDataSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRGeneral: EcucParamConfContainerDef

+container

**Link time** –

**Post-build time** –

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-132-0"></span>**10.2.4 PduRGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** PduRGeneral **Parent Container** [PduR](#page-121-1)

c

<span id="page-133-1"></span>**[ECUC\_PduR\_00302] Definition of EcucBooleanParamDef PduRDevErrorDetect**

<span id="page-133-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-133-3"></span>**[ECUC\_PduR\_00347] Definition of EcucBooleanParamDef PduRMetaDataSup-**

**Description** Enable support for MetaData handling. The MetaData is defined by the referenced

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

134 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-133-2"></span>MetaDataType of the global PDU definitions. This feature may be used for efficient address based routing and generic CAN-CAN-routing, where the MetaData contains

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

c

d

c

c

**port** d

**Parameter Name** PduRDevErrorDetect **Parent Container** [PduRGeneral](#page-132-1)

**Type** EcucBooleanParamDef

**Parameter Name** PduRMetaDataSupport

**Type** EcucBooleanParamDef

the CAN ID.

**Parent Container** [PduRGeneral](#page-132-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-134-2"></span>**[ECUC\_PduR\_00316] Definition of EcucBooleanParamDef PduRVersionInfoApi** d

<span id="page-134-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-134-3"></span>**[ECUC\_PduR\_00317] Definition of EcucBooleanParamDef PduRZeroCostOpera-**

**Description** If set the PduR configuration generator will report an error if zero-cost-operation cannot

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer +reference

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: [PduRRoutingPathGroup](#page-135-1)**

135 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-134-0"></span>be fulfilled. This parameter shall be seen as an input requirement to the configuration

PduRRoutingPathGroupId: EcucIntegerParamDef

PduRIsEnabledAtInit: EcucBooleanParamDef

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

+destination

**Parameter Name** PduRVersionInfoApi **Parent Container** [PduRGeneral](#page-132-1)

**Type** EcucBooleanParamDef

**Parameter Name** PduRZeroCostOperation

**Type** EcucBooleanParamDef

generator.

+subContainer

**Parent Container** [PduRGeneral](#page-132-1)

**Scope / Dependency** scope: local

PduRRoutingPaths: EcucParamConfContainerDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

c

c

**tion** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** If true the PduR\_GetVersionInfo API is available.

<span id="page-135-0"></span>**10.2.5 PduRRoutingPathGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Container Name** PduRRoutingPathGroup **Parent Container** [PduRRoutingPaths](#page-138-1)

**Parameter Name** PduRIsEnabledAtInit **Parent Container** [PduRRoutingPathGroup](#page-135-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**PathGroup** d

**[ECUC\_PduR\_00308] Definition of EcucParamConfContainerDef PduRRouting**

<span id="page-135-1"></span>routings related to one network, or to one kind of PDUs. PduRRoutingPaths link one source with one destination. Enabling and disabling of routing path groups is done

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This container groups routing paths. By this grouping, it is possible to switch all

**Link time** –

using the PduR API.

**Parameter Name Multiplicity ECUC ID**

[PduRIsEnabledAtInit](#page-135-2) 1 [\[ECUC\\_PduR\\_00329\]](#page-135-3) [PduRRoutingPathGroupId](#page-136-0) 1 [\[ECUC\\_PduR\\_00309\]](#page-136-1)

<span id="page-135-3"></span>**[ECUC\_PduR\_00329] Definition of EcucBooleanParamDef PduRIsEnabledAtInit**

**Description** If set to true this routing path group will be enabled after initializing the PDU Router module (i.e. enabled in the PduR\_Init function).

**Link time** –

136 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-135-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-136-1"></span>**[ECUC\_PduR\_00309] Definition of EcucIntegerParamDef PduRRoutingPath**

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

137 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

withAuto = true

<span id="page-136-0"></span>The identification will be used by the disable/enable API in the PDU Router module API.

**GroupId** d

**Parameter Name** PduRRoutingPathGroupId **Parent Container** [PduRRoutingPathGroup](#page-135-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Description** Identification of the routing group.

PduRDefaultValueElement: EcucIntegerParamDef

PduRDefaultValueElementBytePosition: EcucIntegerParamDef

+subContainer

max = 255 min = 0

min = 0 max = 4294967294

PDUR\_COMMON\_QUEUE: EcucEnumerationLiteralDef

PDUR\_DEDICATED\_QUEUE: EcucEnumerationLiteralDef

PduRBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+parameter

+parameter

+literal

+destination

+destination

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRDestPduRRef: EcucReferenceDef

+reference

+destination

+subContainer

PduRRoutingPaths: EcucParamConfContainerDef

PduRDefaultValue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

+reference

PduRSrcPduRRef: EcucReferenceDef

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRQueueingStrategy: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+reference

+reference

+parameter

+parameter

PduRDestBufferRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRTpThreshold: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

PduRQueueDepth: EcucIntegerParamDef min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

> PduRDefaultValueElement: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 10.5: [PduRRoutingPath](#page-140-1)**

138 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-138-0"></span>**10.2.6 PduRRoutingPaths**

**Parent Container** [PduR](#page-121-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** PduRRoutingPaths

**Description** Represents one table of routing paths.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** PduRConfigurationId **Parent Container** [PduRRoutingPaths](#page-138-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** –

**Range** 0 .. 65535

[PduRConfigurationId](#page-138-2) 1 [\[ECUC\\_PduR\\_00327\]](#page-138-3) [PduRMaxRoutingPathCnt](#page-139-0) 0..1 [\[ECUC\\_PduR\\_00350\]](#page-139-1) [PduRMaxRoutingPathGroupCnt](#page-139-2) 0..1 [\[ECUC\\_PduR\\_00348\]](#page-139-3)

[PduRBuffer](#page-151-1) 0..\* Specifies a buffer used for gatewaying via communication

[PduRDestPdu](#page-144-4) 0..\* This container is a subcontainer of PduRRoutingPath and

[PduRRoutingPath](#page-140-1) 0..\* This container is a subcontainer of PduRRoutingTable and

[PduRRoutingPathGroup](#page-135-1) 0..\* This container groups routing paths. By this grouping, it is

[PduRSrcPdu](#page-146-2) 0..\* This container is a subcontainer of PduRRoutingPath and

<span id="page-138-3"></span>**[ECUC\_PduR\_00327] Definition of EcucIntegerParamDef PduRConfigurationId** d

**Description** Identification of the configuration of the PduR configuration. This identification can be

5

139 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-138-2"></span>read using the PduR API.

modules.

**Paths** d

**[ECUC\_PduR\_00310] Definition of EcucParamConfContainerDef PduRRouting**

<span id="page-138-1"></span>This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and link-time for variant handling.

> interfaces or transport protocols, transport protocol 1:n receiving, or for fan-in reception routing for communication interface

possible to switch all routings related to one network, or to one kind of PDUs. PduRRoutingPaths link one source with one destination. Enabling and disabling of routing path groups is

specifies one destination for the PDU to be routed.

specifies the source of the PDU to be routed.

specifies the routing path of a PDU.

done using the PduR API.

4

<span id="page-139-1"></span>**[ECUC\_PduR\_00350] Definition of EcucIntegerParamDef PduRMaxRoutingPath**

**Description** Maximum number of RoutingPaths in all RoutingTables. This parameter is needed only

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-139-3"></span>**[ECUC\_PduR\_00348] Definition of EcucIntegerParamDef PduRMaxRoutingPath**

**Description** Maximum number of RoutingPathGroups. This parameter is needed only in case of

**Link time** –

5

140 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-139-2"></span>post-build loadable implementation using static memory allocation.

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-139-0"></span>in case of post-build loadable implementation using static memory allocation.

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** PduRMaxRoutingPathGroupCnt

**Parent Container** [PduRRoutingPaths](#page-138-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** PduRMaxRoutingPathCnt **Parent Container** [PduRRoutingPaths](#page-138-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

**GroupCnt** d

**Cnt** d

4

<span id="page-140-2"></span>**[ECUC\_PduR\_00248] Definition of EcucParamConfContainerDef PduRRouting**

**Description** This container is a subcontainer of PduRRoutingTable and specifies the routing path of

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

gateway operation and if at least one PDU specified by Pdu

RDestPdu uses TriggerTransmit Data provision. Represented as an array of IntegerParamDef.

**Pre-compile time** X All Variants

**Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

c

**Path** d

**Scope / Dependency** scope: local

**Container Name** PduRRoutingPath **Parent Container** [PduRRoutingPaths](#page-138-1)

<span id="page-140-1"></span>a PDU.

**Container Name Multiplicity Scope / Dependency**

**Parameter Name Multiplicity ECUC ID**

[PduRQueueDepth](#page-141-0) 0..1 [\[ECUC\\_PduR\\_00356\]](#page-141-4) [PduRQueueingStrategy](#page-141-1) 0..1 [\[ECUC\\_PduR\\_00367\]](#page-141-5) [PduRTpThreshold](#page-142-1) 0..1 [\[ECUC\\_PduR\\_00320\]](#page-142-2) [PduRDestBufferRef](#page-142-0) 0..\* [\[ECUC\\_PduR\\_00304\]](#page-142-3) [PduRDestPduRRef](#page-143-0) 1 [\[ECUC\\_PduR\\_00354\]](#page-143-1) [PduRRoutingPathGroupRef](#page-143-2) 0..\* [\[ECUC\\_PduR\\_00352\]](#page-143-3) [PduRSrcPduRRef](#page-143-4) 1 [\[ECUC\\_PduR\\_00353\]](#page-143-5)

[PduRDefaultValue](#page-149-1) 0..1 Specifies the default value of the I-PDU. Only required for

141 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-140-0"></span>**10.2.7 PduRRoutingPath**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-141-4"></span>**[ECUC\_PduR\_00356] Definition of EcucIntegerParamDef PduRQueueDepth** d

**Link time** –

**Link time** –

<span id="page-141-5"></span>**[ECUC\_PduR\_00367] Definition of EcucEnumerationParamDef PduRQueueing**

**Description** Specifies the buffering strategy in case of fan-in or multicast operations, relating to

**Link time** –

**Link time** –

142 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

(Not applicable for 1:1 routing.)

<span id="page-141-1"></span>queue usage.

<span id="page-141-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

PDUR\_COMMON\_QUEUE Each source/destination shares the same

PDUR\_DEDICATED\_QUEUE Each source/destination has a dedicated

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: PduRQueueingStrategy is only applicable for N:1 or 1:N type routings.

<span id="page-141-3"></span><span id="page-141-2"></span>common queue.

independent queue.

**Description** This parameter defines the queue depth for this routing path.

**Parameter Name** PduRQueueDepth **Parent Container** [PduRRoutingPath](#page-140-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Strategy** d

**Range**

c

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** PduRQueueingStrategy **Parent Container** [PduRRoutingPath](#page-140-1)

**Type** EcucEnumerationParamDef

<span id="page-142-2"></span>**[ECUC\_PduR\_00320] Definition of EcucIntegerParamDef PduRTpThreshold** d

**Link time** –

**Link time** –

<span id="page-142-3"></span>**[ECUC\_PduR\_00304] Definition of EcucReferenceDef PduRDestBufferRef** d

**Description** Reference to a buffer in the PduR. This buffer is required for communication interface

communication interface modules.

**Link time** –

**Link time** –

143 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-142-1"></span>When configured, it enables on-the-fly routing and defines the number of bytes which must have been received before transmission on the destination bus may start. When omitted, direct TP routing is enforced. The PduRouter shall ensure that a buffer

is allocated for this routing path which is at least as large as the threshold.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-142-0"></span>gatewaying, and for transport protocol gatewaying or for fan-in reception routing for

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** PduRTpThreshold **Parent Container** [PduRRoutingPath](#page-140-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** PduRDestBufferRef **Parent Container** [PduRRoutingPath](#page-140-1)

**Type** Reference to [PduRBuffer](#page-151-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This parameter is only relevant for TP routings.

<span id="page-143-1"></span>**[ECUC\_PduR\_00354] Definition of EcucReferenceDef PduRDestPduRRef** d

**Link time** –

**Link time** –

<span id="page-143-5"></span>**[ECUC\_PduR\_00353] Definition of EcucReferenceDef PduRSrcPduRRef** d

**Link time** –

144 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-143-3"></span>**[ECUC\_PduR\_00352] Definition of EcucReferenceDef PduRRoutingPathGroup**

<span id="page-143-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-143-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-143-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** PduRDestPduRRef **Parent Container** [PduRRoutingPath](#page-140-1)

**Type** Reference to [PduRDestPdu](#page-144-4)

**Parameter Name** PduRRoutingPathGroupRef

**Description** Reference to routing paths.

**Type** Reference to [PduRRoutingPathGroup](#page-135-1)

**Parent Container** [PduRRoutingPath](#page-140-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PduRSrcPduRRef **Parent Container** [PduRRoutingPath](#page-140-1)

**Type** Reference to [PduRSrcPdu](#page-146-2)

**Description** – **Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Value Configuration Class**

**Description** – **Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

c

c

c

**Ref** d

**[ECUC\_PduR\_00249] Definition of EcucParamConfContainerDef PduRDestPdu** d

**Description** This container is a subcontainer of PduRRoutingPath and specifies one destination for

<span id="page-144-5"></span>**[ECUC\_PduR\_00289] Definition of EcucEnumerationParamDef PduRDestPdu**

**Description** Specifies how data are provided: direct (as part of the Transmit call) or via the Trigger

**Link time** –

5

145 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

Transmit callback function. Only required for non-TP gatewayed I-PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-2"></span>PDUR\_DIRECT The PDU Router module shall call the transmit

<span id="page-144-3"></span>the I-PDU

PDUR\_TRIGGERTRANSMIT The PDU Router module shall call the transmit

be buffered.

<span id="page-144-1"></span>function in the destination module and not buffer

function in the destination module. The destination module will request the I-PDU using the triggerTransmit function. The I-PDU is shall

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-4"></span>the PDU to be routed.

**Parameter Name Multiplicity ECUC ID**

[PduRDestPduDataProvision](#page-144-1) 0..1 [\[ECUC\\_PduR\\_00289\]](#page-144-5) [PduRDestPduHandleId](#page-145-0) 0..1 [\[ECUC\\_PduR\\_00322\]](#page-145-1) [PduRTransmissionConfirmation](#page-145-2) 1 [\[ECUC\\_PduR\\_00339\]](#page-145-3) [PduRDestPduRef](#page-146-1) 1 [\[ECUC\\_PduR\\_00291\]](#page-146-3)

<span id="page-144-0"></span>**10.2.8 PduRDestPdu**

**Container Name** PduRDestPdu **Parent Container** [PduRRoutingPaths](#page-138-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**DataProvision** d

**Parameter Name** PduRDestPduDataProvision

**Type** EcucEnumerationParamDef

**Parent Container** [PduRDestPdu](#page-144-4)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

c

**Range**

4

<span id="page-145-1"></span>**[ECUC\_PduR\_00322] Definition of EcucIntegerParamDef PduRDestPduHandleId**

**Description** PDU identifier assigned by PDU Router. Used by communication interface and

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-145-3"></span>**[ECUC\_PduR\_00339] Definition of EcucBooleanParamDef PduRTransmission**

**Description** This parameter is only for communication interfaces. Transport protocol modules will always call the TxConfirmation function.

5

146 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

block until the TxConfirmation is called.

confirmed a multicast operation.

<span id="page-145-2"></span>If set the destination communication interface module will call the TxConfirmation. However the TxConfirmation may be not called due to error. So the PduR shall not

One background for this parameter is for the PduR to know when all modules have

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

TriggerTransmit (PduR\_<Lo>TriggerTransmit).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Ref is required.

**Scope / Dependency** scope: local

**Parameter Name** PduRDestPduHandleId

**Parent Container** [PduRDestPdu](#page-144-4)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Confirmation** d

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [PduRDestPdu](#page-144-4)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false

**Parameter Name** PduRTransmissionConfirmation

c

d

c

**Post-build time** X VARIANT-POST-BUILD

dependency: In case of PDUR\_TRIGGERTRANSMIT the parameter PduRDestBuffer

<span id="page-145-0"></span>transport protocol modules for confirmation (PduR\_<Lo>TxConfirmation) and for

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-146-3"></span>**[ECUC\_PduR\_00291] Definition of EcucReferenceDef PduRDestPduRef** d

**Link time** –

**[ECUC\_PduR\_00288] Definition of EcucParamConfContainerDef PduRSrcPdu** d

**Description** This container is a subcontainer of PduRRoutingPath and specifies the source of the

147 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-146-2"></span>PDU to be routed.

**Parameter Name Multiplicity ECUC ID**

[PduRSourcePduBlockSize](#page-147-0) 0..1 [\[ECUC\\_PduR\\_00355\]](#page-147-1) [PduRSourcePduHandleId](#page-147-2) 1 [\[ECUC\\_PduR\\_00311\]](#page-147-3) [PduRSrcPduUpTxConf](#page-148-2) 1 [\[ECUC\\_PduR\\_00351\]](#page-148-3) [PduRSrcPduRef](#page-148-1) 1 [\[ECUC\\_PduR\\_00318\]](#page-148-4)

destination module.

**Description** Destination PDU reference; reference to unique PDU identifier which shall be used by

<span id="page-146-1"></span>the PDU Router instead of the source PDU ID when calling the related function of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** PduRDestPduRef **Parent Container** [PduRDestPdu](#page-144-4)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Container Name** PduRSrcPdu **Parent Container** [PduRRoutingPaths](#page-138-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-146-0"></span>**10.2.9 PduRSrcPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-147-1"></span>**[ECUC\_PduR\_00355] Definition of EcucIntegerParamDef PduRSourcePduBlock**

**Description** Minimum amount of buffer space required by receiving transport protocol layer to

**Pre-compile time** – **Link time** –

**Post-build time** – **Pre-compile time** – **Link time** –

<span id="page-147-2"></span>**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

148 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

withAuto = true

<span id="page-147-3"></span>**[ECUC\_PduR\_00311] Definition of EcucIntegerParamDef PduRSourcePduHandle**

**Pre-compile time** X All Variants

<span id="page-147-0"></span>continue reception.

c

c

**Id** d

c

**Size** d

**Parameter Name** PduRSourcePduBlockSize

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Parent Container** [PduRSrcPdu](#page-146-2)

**Scope / Dependency** scope: local

**Parent Container** [PduRSrcPdu](#page-146-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** PduRSourcePduHandleId

**Description** PDU identifier assigned by PDU Router.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-148-3"></span>**[ECUC\_PduR\_00351] Definition of EcucBooleanParamDef PduRSrcPduUpTx**

**Description** When enabled, the TxConfirmation will be forwarded to the upper layer. Prerequisites: Lower layer and upper layer support TxConfirmation.

**Link time** –

**Link time** –

<span id="page-148-4"></span>**[ECUC\_PduR\_00318] Definition of EcucReferenceDef PduRSrcPduRef** d

<span id="page-148-1"></span>requested PDU Router operation.

**Link time** –

**[ECUC\_PduR\_00299] Definition of EcucParamConfContainerDef PduRDefault**

149 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Description** Source PDU reference; reference to unique PDU identifier which shall be used for the

<span id="page-148-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Conf** d

c

c

**Value** d

**Parameter Name** PduRSrcPduUpTxConf

**Type** EcucBooleanParamDef

**Parent Container** [PduRSrcPdu](#page-146-2)

**Scope / Dependency** scope: ECU

**Parameter Name** PduRSrcPduRef **Parent Container** [PduRSrcPdu](#page-146-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-148-0"></span>**10.2.10 PduRDefaultValue**

**Value Configuration Class**

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Container Name** PduRDefaultValue **Parent Container** [PduRRoutingPath](#page-140-1)

<span id="page-149-0"></span>**10.2.11 PduRDefaultValueElement**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** PduRDefaultValueElement **Parent Container** [PduRDefaultValue](#page-149-1)

**Container Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ValueElement** d

c

**Description** Specifies the default value of the I-PDU. Only required for gateway operation and if at

Represented as an array of IntegerParamDef.

[PduRDefaultValueElement](#page-149-2) 0..\* Each value element is represented by the element and the

**[ECUC\_PduR\_00300] Definition of EcucParamConfContainerDef PduRDefault**

<span id="page-149-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Each value element is represented by the element and the position in an array.

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[PduRDefaultValueElement](#page-150-1) 1 [\[ECUC\\_PduR\\_00290\]](#page-150-2) [PduRDefaultValueElementBytePosition](#page-150-3) 1 [\[ECUC\\_PduR\\_00292\]](#page-150-4)

150 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

position in an array.

<span id="page-149-1"></span>least one PDU specified by PduRDestPdu uses TriggerTransmit Data provision.

<span id="page-150-2"></span>**[ECUC\_PduR\_00290] Definition of EcucIntegerParamDef PduRDefaultValueEle-**

**Description** The default value consists of a number of elements. Each element is one byte long and

**Link time** –

<span id="page-150-4"></span>**[ECUC\_PduR\_00292] Definition of EcucIntegerParamDef PduRDefaultValueEle-**

**Description** This parameter specifies the byte position of the element within the default value

**Link time** –

**[ECUC\_PduR\_00336] Definition of EcucParamConfContainerDef PduRBuffer** d

151 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-150-1"></span>the number of elements is specified by SduLength. The position of this parameter in

the container is specified by the PduRElementBytePosition parameter.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-150-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**ment** d

c

c

**Parameter Name** PduRDefaultValueElement **Parent Container** [PduRDefaultValueElement](#page-149-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**mentBytePosition** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-150-0"></span>**10.2.12 PduRBuffer**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** PduRDefaultValueElementBytePosition

**Parent Container** [PduRDefaultValueElement](#page-149-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

VARIANT-POST-BUILD

**Container Name** PduRBuffer **Parent Container** [PduRRoutingPaths](#page-138-1)

**Parameter Name** PduRPduMaxLength

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

<span id="page-151-2"></span>PDUs.

**Parent Container** [PduRBuffer](#page-151-1)

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.3 Published Information**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Specifies a buffer used for gatewaying via communication interfaces or transport

communication interface modules.

**Link time** –

**Post-build time** –

[PduRPduMaxLength](#page-151-2) 1 [\[ECUC\\_PduR\\_00324\]](#page-151-3)

<span id="page-151-3"></span>**[ECUC\_PduR\_00324] Definition of EcucIntegerParamDef PduRPduMaxLength** d

**Description** Length of the PDU buffer in bytes. This parameter limits the size of buffered routed

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in [\[2,](#page-20-4) SWS\_BSWGeneral].

152 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the source network.

**Pre-compile time** X All Variants

dependency: When this buffer is used for TP routing path or 1:n reception the Pdu RPduMaxLength has to be large enough to contain the largest possible single frame of

**Parameter Name Multiplicity ECUC ID**

<span id="page-151-1"></span>protocols, transport protocol 1:n receiving, or for fan-in reception routing for

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-152-0"></span>**11 PDU Router module design notes**

<span id="page-152-1"></span>**11.1 Configuration parameter considerations**

module.

usage of buffers.

etc.) of the BSW module.

<span id="page-152-3"></span>**[SWS\_PduR\_00800]**

module.

<span id="page-152-2"></span>**11.2 Generic interfaces concept**

This chapter collects a set of notes that describes features of this document.

The configuration parameters listed in chapter [10](#page-118-0) contain restrictions for the parameters themselves. But no restrictions are set that affects more than one parameter. The intention of this section is to list some of these to better understand the configuration parameters and also to allow a simpler configuration generator tool for the PDU Router

The buffers needed for gatewaying (communication interface and transport protocol) are specified per destination in the configuration. Since no specific traffic shaping can be specified it is assumed that worst case where all I-PDUs are gatewayed at the same time. It is possible to extend the configuration with parameters that allow more efficient

The provided and used APIs of the PDU Router module are not connected to specific busses. The API names in chapter [8.3.1.3](#page-86-1) have a generic part (<Up>, <Lo>, etc) that

The way to identify the name is using the reference to an ECUC description, see

The [PduRBswModules](#page-123-1) container contain parameters that describe the supported functionality (if it is communication interface, transport layer, upper layer, lower layer,

dIn case the lower layer module supports both TP and IF, the infixes Tp and If shall be added to the function names directly in front of the function, e.g.

The connection between the generic interface configuration of a BSW module and the I-PDUs are made using the routing paths and the I-PDU configuration in the ECUC

153 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

will be exchanged with the name of the module using or implementing the API.

[Figure](#page-123-2) [10.2.](#page-123-2) The short-name will be used in the referenced ECUC description.

*Upstream requirements:* [SRS\\_GTW\\_06117,](#page-28-12) [SRS\\_GTW\\_06121,](#page-29-7) [SRS\\_BSW\\_00310](#page-25-4)

<Lo>\_[Tp]Transmit, PduR\_<Lo>[If]TxConfirmation.c

<span id="page-153-0"></span>**11.3 Example structure of Routing tables**

as example for better understanding of APIs and I-PDUs.

focuses more on understandability than optimizing implementation.

Routing table used by PduR\_ComTransmit for I-PDUs transmitted by Com:

id TargetFctPtr TargetPduId Description

0 CanIf\_Tansmit 0 Transmission on CanIf 1 FrIf\_Transmit 0 Transmission on FrIf 2 CanIf\_Tansmit 1 Transmission on CanIf

> 0 2

> 2 3

The first three entries represent normal PDU transmit operations from Com via CanIf or FrIf respectively, the remaining two entries are related to multicast I-PDU transmit operations from Com module to two different CAN busses and Com module to LinIf and CanIf. For the latter an internal PDU Router function (MultiIf\_Transmit) and an

The destination module will confirm the transmission of the I-PDU using the configured

Routing table used by [PduR\\_<User:Lo>RxIndication](#page-92-4) for receiving I-PDUs re-

0 Com\_RxIndication 0 Routed to Com module 5

154 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

I-PDU id, and it might not be the same as in the <User:Lo>\_Transmit call.

<span id="page-153-2"></span>**11.3.2 Reception and gatewaying via communication interface modules**

id TargetFctPtr1 TargetPduId Description

The IpduM is not considered by these examples.

PduR\_ComTransmit (PduIdType TxPduId,const PduInfoType\* [PduInfoPtr](#page-89-5))

CanIf\_Transmit

CanIf\_Transmit

ceived from the lower layer communication interfaces:

[PduR\\_<User:Lo>RxIndication](#page-92-4) (PduIdType [RxPduId](#page-92-6) const PduInfoType\* [PduInfoPtr](#page-92-7))

3 CanIf\_Transmit

4 LinIf\_Transmit

additional routing table is used.

This chapter shows example structures of routing tables that contain the properties of each I-PDU. It does not specify the internals of the PDU Router but shall rather serve

Note: This chapter is by no means the recommended implementation way. The chapter

<span id="page-153-1"></span>**11.3.1 Single and Multicast transmission via communication interface modules**

AUTOSAR CP R24-11

Multicast using CanIf on two

Multicast using CanIf and LinIf. Note that for LinIf this is a sporadic frame (will later be a TriggerTransmit call).

CAN busses

Routed to Com and gatewayed to CanIf

4

0 1

1 2

The PDU Router configuration generator will take the ECU configuration description XML file containing the PDU Router configuration as input. And the generator will

One aim of the configuration generator is to allow the generator to produce an efficient PDU Router module implementation. Since the PDU Router module is a central module it is important that the final executable including configuration be as efficient as

dThe PDU Router module generator shall be able to optimize away features based on

One part of the job made by the generator is to lookup all routing paths and produces the correct look-up tables and the correct APIs to be used. Here are some examples

This is an example that shows how an I-PDU received by the CanIf module and for-

In [Figure](#page-155-0) [11.1](#page-155-0) the configuration of CanIf, Com and PDU Router is shown. The PDU Router has a routing path with a source I-PDU [PduRSrcPduRef](#page-148-1) and destination I-PDU

155 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

if they are used or not. At least following features shall be considered:

1 Com\_RxIndication

<span id="page-154-0"></span>**11.4 Configuration generator**

*Upstream requirements:* [SRS\\_GTW\\_06020](#page-27-3)

possible:

<span id="page-154-2"></span>**[SWS\_PduR\_00764]**

• Gateway

c

• Transport protocol

• FIFO queue handling

• Communication interfaces

how the generator may handle the routing paths.

<span id="page-154-1"></span>**11.4.1 CanIf and Com routing path example**

warded by the Com module is handled.

2 CanIf\_Transmit

CanIf\_Transmit

produce .c and .h files containing the configuration.

LIN

AUTOSAR CP R24-11

Gatewayed to CanIf and to LinIf. In the LinIf case the LinIf will later call Trigger Transmit. The PDU Router ill not call LinIf\_Transmit

PduRSrcPduRef: EcucReferenceDef

PduRSourcePduHandleId: EcucIntegerParamDef

+parameter

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

CanIfRxPduId: EcucIntegerParamDef

+reference

+reference

+destination

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true CanIfRxPduRef: EcucReferenceDef

+reference

+parameter

+destination

PduRSrcPduRRef: EcucReferenceDef

PduRDestPduRRef: EcucReferenceDef

[PduRDestPduRef](#page-146-1). When following the I-PDU [PduRSrcPduRef](#page-148-1) it is found that the CanIf PduIdRef is pointing at the same I-PDU in the ECUC. The [PduRDestPduRef](#page-146-1) is followed and it is found that Com PduIdRef is pointing at the same I-PDU in the

> PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

HandleId reveals the I-PDU ID for the destination I-PDU.

[PduR\\_<User:Lo>RxIndication](#page-92-4) (PduIdType [RxPduId](#page-92-6) const PduInfoType\* [PduInfoPtr](#page-92-7))

id Source TargetPduId Destination 12 PduR\_CanIfRxIndication 13 Com\_RxIndication

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Pdu: EcucParamConfContainerDef

<span id="page-155-0"></span>**Figure 11.1: PDU Router, CanIf and Com configuration example**

The CanIfCanRxPduId reveals the I-PDU ID for the source I-PDU and the ComIPdu

The shortname of the CanIf module and the Com module (and that the I-PDU is transported on a communication interface module) will generate the routing table and APIs

156 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+destination

+reference

ECUC.

PduRRoutingPaths: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

to be used:

PduR\_CanIf.h

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

CanIfInitCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

void PduR\_CanIfRxIndication(PduIdType [RxPduId](#page-92-6) const PduInfo

#define PduR\_CanIfRxIndication Com\_RxIndication

If [PduRZeroCostOperation](#page-134-0) is enabled and the CanIf module only forwards (through PDU Router module) to the Com module, the PduR generator may optimize the gen-

This section describes some important behavior when using the post-build variant of the PDU Router. It contains no requirements, just important issues that need to be

NVRAM and RAM memory size can potentially grow if a new post-build configuration is downloaded into the ECU. Estimation at design time must be done to allow such grow so other areas are not overwritten (in case of RAM) or memory borders are not

It is not possible to configure restrictions/locations/etc of memory in the PduR module configuration since this is implementation specific and relitevly difficult to implement (pre-compile and link-time does not really need this). It is recommended for implementations of PduR module generators to extend the configuration with specific memory

157 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Type\* [PduInfoPtr\)](#page-92-7);

considered.

crossed.

constraints if needed.

erated code (if source code is used):

<span id="page-156-0"></span>**11.5 Post-build considerations**

<span id="page-157-0"></span>**A Not applicable requirements**

06089

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_-

158 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

00437, SRS\_BSW\_00168, SRS\_BSW\_00425, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_GTW\_- 06055, SRS\_GTW\_06056, SRS\_GTW\_06061, SRS\_GTW\_06098, SRS\_GTW\_06099, SRS\_GTW\_06077, SRS\_GTW\_06064, SRS\_GTW\_-

<span id="page-157-1"></span>**[SWS\_PduR\_NA\_00777]**

<span id="page-158-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

<span id="page-158-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-158-3"></span>**B.1.2 Changed Specification Items in R22-11**

**Number Heading**

**Number Heading**

[\[SWS\\_PDUR\\_00816\]](#page-73-7) [\[SWS\\_PduR\\_00100\]](#page-73-2) [\[SWS\\_PduR\\_00333\]](#page-82-4) [\[SWS\\_PduR\\_00334\]](#page-85-3) [\[SWS\\_PduR\\_00338\]](#page-86-2) [\[SWS\\_PduR\\_00341\]](#page-86-3) [\[SWS\\_PduR\\_00362\]](#page-92-2) [\[SWS\\_PduR\\_00365\]](#page-92-3) [\[SWS\\_PduR\\_00369\]](#page-93-1) [\[SWS\\_PduR\\_00375\]](#page-95-2) [\[SWS\\_PduR\\_00381\]](#page-98-3) [\[SWS\\_PduR\\_00406\]](#page-89-2) [\[SWS\\_PduR\\_00424\]](#page-99-2) [\[SWS\\_PduR\\_00507\]](#page-95-3) [\[SWS\\_PduR\\_00512\]](#page-94-2)

[\[SWS\\_PduR\\_00921\]](#page-74-5)

[\[SWS\\_PduR\\_-](#page-33-4) [CONSTR\\_00920\]](#page-33-4) [\[SWS\\_PduR\\_NA\\_-](#page-157-1)

[00777\]](#page-157-1)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-158-1"></span>**B.1 Traceable item history of this document according to**

**Table B.1: Added Specification Items in R22-11**

5

159 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

4

**Table B.2: Changed Specification Items in R22-11**

**Table B.3: Deleted Specification Items in R22-11**

160 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Number Heading**

<span id="page-159-0"></span>**B.1.3 Deleted Specification Items in R22-11**

**Number Heading**

<span id="page-159-1"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-159-2"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-159-3"></span>**B.1.6 Deleted Constraints in R22-11**

[SWS\_PduR\_00777] [SWS\_PduR\_00827]

none

none

none

[\[SWS\\_PduR\\_00518\]](#page-96-1) [\[SWS\\_PduR\\_00615\]](#page-87-1) [\[SWS\\_PduR\\_00617\]](#page-88-1) [\[SWS\\_PduR\\_00654\]](#page-84-2) [\[SWS\\_PduR\\_00742\]](#page-84-3) [\[SWS\\_PduR\\_00743\]](#page-83-1) [\[SWS\\_PduR\\_00767\]](#page-90-2) [\[SWS\\_PduR\\_00769\]](#page-90-3) [\[SWS\\_PduR\\_00771\]](#page-83-2) [\[SWS\\_PduR\\_00824\]](#page-31-2) [\[SWS\\_PduR\\_91001\]](#page-99-3)

<span id="page-160-0"></span>**B.2 Traceable item history of this document according to**

**Table B.4: Changed Specification Items in R23-11**

161 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**AUTOSAR Release R23-11**

<span id="page-160-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-160-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-160-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-160-4"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-160-5"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-160-6"></span>**B.2.6 Deleted Constraints in R23-11**

[\[SWS\\_PduR\\_91001\]](#page-99-3) Definition of mandatory interfaces in module PduR

**Number Heading**

[\[SWS\\_PduR\\_00913\]](#page-40-1) [\[SWS\\_PduR\\_00914\]](#page-40-2) [\[SWS\\_PduR\\_00915\]](#page-40-3)

none

none

none

none

none

<span id="page-161-0"></span>**B.3 Traceable item history of this document according to**

[PduRQueueingStrategy](#page-141-1) setting constraint for fan-in/fan-out [PduRRoutingPath](#page-140-1)s that share the same source or destination.

Constraint for setting [PduRQueueingStrategy](#page-141-1) for [PduRRoutingPath](#page-140-1)

[PduRQueueingStrategy](#page-141-1) constraint for [PduRDestBufferRef](#page-142-0) setting.

Constraint regarding EcuC/Pdu configuration for [PduRDestPduRef](#page-146-1) and

**Table B.5: Added Constraints in R24-11**

[PduRSrcPduRef](#page-148-1) in the same [PduRRoutingPath](#page-140-1).

[\[ECUC\\_PduR\\_00367\]](#page-141-5) Definition of EcucEnumerationParamDef PduRQueueingStrategy

**Table B.6: Added Specification Items in R24-11**

162 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[\[ECUC\\_PduR\\_00368\]](#page-127-1) Definition of EcucBooleanParamDef PduRReleaseRxBuffer [\[SWS\\_PduR\\_91002\]](#page-91-3) Definition of API function PduR\_<User:Up>ReleaseRxBuffer

**AUTOSAR Release R24-11**

destinations in a fan-in operation.

<span id="page-161-1"></span>**B.3.1 Added Constraints in R24-11**

<span id="page-161-2"></span>**B.3.2 Changed Constraints in R24-11**

<span id="page-161-3"></span>**B.3.3 Deleted Constraints in R24-11**

**Number Heading**

<span id="page-161-4"></span>**B.3.4 Added Specification Items in R24-11**

**Number Heading**

[\[SWS\\_PduR\\_-](#page-35-3) [CONSTR\\_-](#page-35-3) [00871\]](#page-35-3)

[\[SWS\\_PduR\\_-](#page-35-4) [CONSTR\\_-](#page-35-4) [00872\]](#page-35-4)

[\[SWS\\_PduR\\_-](#page-35-5) [CONSTR\\_-](#page-35-5) [00873\]](#page-35-5)

[\[SWS\\_PduR\\_-](#page-65-2) [CONSTR\\_-](#page-65-2) [00931\]](#page-65-2)

none

none

<span id="page-162-0"></span>**B.3.5 Changed Specification Items in R24-11**

<span id="page-162-1"></span>**B.3.6 Deleted Specification Items in R24-11**

[\[ECUC\\_PduR\\_00248\]](#page-140-2) Definition of EcucParamConfContainerDef PduRRoutingPath [\[ECUC\\_PduR\\_00295\]](#page-123-3) Definition of EcucParamConfContainerDef PduRBswModules

[\[SWS\\_PduR\\_00424\]](#page-99-2) Definition of optional interfaces requested by module PduR

**Table B.7: Changed Specification Items in R24-11**

163 of 163 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[\[SWS\\_PduR\\_00333\]](#page-82-4) Definition of imported datatypes of module PduR

[\[SWS\\_PduR\\_00743\]](#page-83-1) Definition of datatype PduR\_PBConfigType

**Number Heading**

[\[SWS\\_PduR\\_00813\]](#page-57-1) [\[SWS\\_PduR\\_00814\]](#page-57-2) [\[SWS\\_PduR\\_00815\]](#page-57-3)

none