**Document Title** Specification of PDU Router

**Document Change History**

• Description of and requirements

• Cancel Transmit for gateways has

• Structure of "Error Section" has been

• "Draft" tags have been removed from Multicore Distribution spec. items

• Error classification has been

• Add Multicore Distribution

Final to published

• Change [\[SWS\\_PduR\\_00783\]](#page-39-0) to process overlength PDUs • Add additional parameters in the PduRBswModules container • Changed Document Status from

• Removal of obsolete elements

• minor corrections / clarifications /

CancelTransmit APIs

• Remove dummy implementations for

editorial changes; For details please refer to the ChangeDocumentation

has been updated

been clarified

harmonized

improved

related to PduRRoutingPathGroup

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Relase

Management

1 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Document Identification No** 35

• API parameter RetryInfoType\* retry has become pointer to const

• The ChangeParameter API has been

• Clarification of the disabled APIs and

their behavior if PduR\_ DisableRouting called • Corrections in description of PduRDestTxBufferRef and

• Reliable TxConfirmation

• Added support for n:1 routing • Added support for FIFO for TP

• Removed module specific

• Addressing in Upper Layers using

• Clarification on unknown message length handling for the TP gateway

dependencies when calling DET

PduRTxBuffer • Editorial changes

MetaData

messages

2 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

• DET Runtime Errors PDUR\_E\_TP\_ TX\_REQ\_REJECTED and PDUR\_E\_ PDU\_INSTANCES\_LOST introduced • Det\_ReportRuntimeError has become a Mandatory Interface and inclusion of DET is not optional

<User:LoTp>CopyTxData

in PduR\_

anymore

rendered obsolete

2017-12-08 4.3.1

2016-11-30 4.3.0

AUTOSAR Relase

AUTOSAR Release Management

Management

• Added support of

length PDUs

local modules

Incorporation

incorporation

• Editorial changes

• Clarify behaviour for

Transmit fails

API functions

3 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

threshold

SoAd API

TriggerTransmit for dynamic

• Clarification on output parameter 'availableDataPtr' of PduR\_ <User:LoTp>CopyTxData

return of E\_NOT\_OK from <DstLoTp\_Transmit> API • Clarified behavior for disabled TxPduId of upper layer

• Clarified Routing PDUs between

• Cleanup of references to former

• DET Renaming and Extension

• Clarification for releasing of buffer on

• LdCom as upper module

return of E\_NOT\_OK from <DstLoTp\_Transmit> API

• Support multi-frame TP fanout • CAN-FD and SecOC Concept

• Improved Cancel Transmission handling in case of gatewaying

• Clarified handling of routing

on-the-fly for unreached TP

• Introduced DET when <DstLo>\_

• Harmonize descriptions of identical

TriggerTransmit data provision depending on used buffering strategy

• Clarification for releasing of buffer on

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Revised list of optional interfaces • Deleted handling of misconfigured

• Deleted NotifyResultType • Added error handling after destination abort in case of

• Removed chapter(s) on change

• Added support for extended PDUs as part of the heavy duty vehicle

• Removed minimum routing feature

• Clarifications regarding non-TP PDU

• New feature: non-TP PDU routing idependent of the Pdu lengh • FIFO handling for non-TP PDU routing clarified / improved • Service ID's for generic serivices

• Clarification regarding multicast

• DEM error reporting removed

• Introduced new version check

<Lo>TriggerTransmit • Added functionality of PduR\_ <LoTp>CopyTxData when

TsSduLength is zero

• Added Std\_ReturnType to PduR\_

routing of TP-PDU's

• Improved multicast behavior • Post-build loadable support

PDUs during run-time.

gatewaying. • Editorial changes

documentation

support

routing

introduced

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

AUTOSAR Release Management

Administration

Administration

Administration

4 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

• The PDU Router module is made generic to allow any combination of busses, TPs and upper modules. The upper and lower modules are modeled generic and handled by the

• The Transport Protocol API has been redesgined. Compatibility between TP in AR3.x and AR4.0 is described.

communication interface I-PDUs has

Protocol I-PDUs has been added. • Change parameter of Transport Protocol parameters has been

• Tables generated from UML-models, UML-diagrams linked to UML-model,

CT-development. No changes in the

configuration.

been added.

extended.

Administration • Legal disclaimer revised

Administration • Correction figure 3

5 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

• Cancel transmission of

• Legal disclaimer revised

general improvements of

technical contents of the

specification.

requirements in preparation of

• Cancel reception of Transport

2010-02-02 3.1.4 AUTOSAR

2009-07-24 3.1.3 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-08-10 2.1.17 AUTOSAR

Administration

Technical Office

• Variants have been renamed.

LinTpChangeParameterConfir-

FrTpChangeParameterConfir-

• PduR\_CanTpChangeParameter-

ChangeParameterRequest, PduR\_CancelTransmitRequest

ParameterValueType, PduR\_ CancelReasonType has been

Confirmation has been

• New Callbacks PduR\_

mation, PduR\_

• New API's PduR\_

has been added

• New type defines PduR\_

• Document meta information

• Clarifications added (FIFO,

• Small layout adaptations made

• Unnecessary development errors

• SchM\_PduR.h and MemMap.h

• Corrections of configuration

• More details in Chapter 13 • Legal disclaimer revised • Release Notes added • "Advice for users" revised • "Revision Information" added

• Document structure adapted to common Release 2.0 SWS

• Major changes in chapter 10 • Structure of document changed

• Other changes see chapter

mation

added.

added

extended

TxConf, . . . )

removed

parameters

Template.

partly

Administration • Initial Release

6 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

added

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

7 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and abbreviations](#page-15-0) 16

[3 Related documentation](#page-16-0) 17

[4 Constraints and assumptions](#page-17-0) 18

[5 Dependencies to other modules](#page-18-1) 19

[6 Requirements Tracing](#page-19-4) 20

[7 Functional Specification](#page-27-0) 28

[7.1 I-PDU handling](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.1.1 I-PDU Reception to upper module\(s\)](#page-30-0) . . . . . . . . . . . . . . 31 [7.1.1.1 Communication Interface](#page-30-1) . . . . . . . . . . . . . . . 31 [7.1.1.2 Transport Protocol](#page-31-0) . . . . . . . . . . . . . . . . . . . 32 [7.1.2 I-PDU Transmission from upper module\(s\)](#page-32-0) . . . . . . . . . . 33 [7.1.2.1 Multicast](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.2.2 Communication Interface](#page-33-0) . . . . . . . . . . . . . . . 34 [7.1.2.3 Transport Protocol](#page-34-0) . . . . . . . . . . . . . . . . . . . 35 [7.1.3 I-PDU Gateway](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.1.3.1 Communication interface modules](#page-38-0) . . . . . . . . . . 39 [7.1.3.2 Transport Protocol](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [7.1.3.3 FIFO](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

[7.2 Cancel transmission](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.3 Cancel reception](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4 Zero Cost Operation](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.5 State Management](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.6 Routing path groups](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [7.7 Complex Driver Interaction](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.8 Error classification](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.8.1 Development Errors](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . 54

8 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[5.1 File structure](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.1 Code file structure](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.1.2 Header file structure](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2 Version check](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[4.1 Limitations](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.1 Limitations on supported functionality](#page-17-2) . . . . . . . . . . . . . 18 [4.2 Applicabil ity to car domains](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19

[1.1 AUTOSAR architecture](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 PDU Router module function overview](#page-12-0) . . . . . . . . . . . . . . . . . . 13 [1.3 I-PDU handling](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[7.8.2 Runtime Errors](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.8.3 Transient Faults](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.8.4 Production Errors](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.8.5 Extended Production Errors](#page-54-3) . . . . . . . . . . . . . . . . . . . 55 [7.9 API parameter checking](#page-54-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.10 Multicore Distribution](#page-54-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.10.1 Intra-partition Routing Path](#page-55-0) . . . . . . . . . . . . . . . . . . . 56 [7.10.2 Inter-partition Routing Path](#page-55-1) . . . . . . . . . . . . . . . . . . . 56 [7.10.2.1 Upper layer module interaction](#page-56-0) . . . . . . . . . . . . 57

[7.10.2.2 Lower layer communication interface module interac-](#page-56-1)

[8 API specification](#page-58-0) 59

[8.1 Imported types](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2 Type definitions](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.1 PduR\\_PBConfigType](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . 59 [8.2.2 PduR\\_PBConfigIdType](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [8.2.3 PduR\\_RoutingPathGroupIdType](#page-59-1) . . . . . . . . . . . . . . . . 60 [8.2.4 PduR\\_StateType](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3 Function definitions](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.1 General functions provided by the PDU Router](#page-60-2) . . . . . . . . 61 [8.3.1.1 PduR\\_Init](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.1.2 PduR\\_GetVersionInfo](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.3.1.3 PduR\\_GetConfigurationId](#page-61-1) . . . . . . . . . . . . . . . 62 [8.3.1.4 PduR\\_EnableRouting](#page-62-0) . . . . . . . . . . . . . . . . . 63 [8.3.1.5 PduR\\_DisableRouting](#page-62-1) . . . . . . . . . . . . . . . . . 63

[8.3.2 Configurable interfaces definitions for interaction with upper](#page-63-0)

[8.3.3 Configurable interfaces definitions for lower layer communi-](#page-65-0)

[8.3.4 Configurable interfaces definitions for lower layer transport](#page-67-0)

[8.4 Scheduled functions](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.5 Expected Interfaces](#page-71-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

9 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[layer module](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[cation interface module interaction](#page-65-0) . . . . . . . . . . . . . . . 66

[protocol module interaction](#page-67-0) . . . . . . . . . . . . . . . . . . . 68

[8.3.2.1 PduR\\_<User:Up>Transmit](#page-63-1) . . . . . . . . . . . . . . . 64 [8.3.2.2 PduR\\_<User:Up>CancelTransmit](#page-64-0) . . . . . . . . . . . 65 [8.3.2.3 PduR\\_<User:Up>CancelReceive](#page-64-1) . . . . . . . . . . . 65

[8.3.3.1 PduR\\_<User:Lo>RxIndication](#page-65-1) . . . . . . . . . . . . . 66 [8.3.3.2 PduR\\_<User:Lo>TxConfirmation](#page-66-0) . . . . . . . . . . . 67 [8.3.3.3 PduR\\_<User:Lo>TriggerTransmit](#page-66-1) . . . . . . . . . . . 67

[8.3.4.1 PduR\\_<User:LoTp>CopyRxData](#page-67-1) . . . . . . . . . . . 68 [8.3.4.2 PduR\\_<User:LoTp>RxIndication](#page-68-0) . . . . . . . . . . . 69 [8.3.4.3 PduR\\_<User:LoTp>StartOfReception](#page-69-0) . . . . . . . . 70 [8.3.4.4 PduR\\_<User:LoTp>CopyTxData](#page-69-1) . . . . . . . . . . . 70 [8.3.4.5 PduR\\_<User:LoTp>TxConfirmation](#page-71-0) . . . . . . . . . 72

[7.10.2.3 Lower layer transport protocol module interaction](#page-57-0) . . 58

[tion](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[8.5.1 Mandatory Interfaces](#page-71-3) . . . . . . . . . . . . . . . . . . . . . . 72 [8.5.2 Optional Interfaces](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . 73

[9 Sequence diagrams](#page-73-0) 74

[9.1 I-PDU Reception](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [9.1.1 CanIf module I-PDU reception](#page-74-0) . . . . . . . . . . . . . . . . . 75 [9.1.2 FrIf module I-PDU reception](#page-75-0) . . . . . . . . . . . . . . . . . . 76 [9.1.3 LinIf module reception of I-PDU](#page-75-1) . . . . . . . . . . . . . . . . 76 [9.1.4 CanTp module reception of I-PDU](#page-76-0) . . . . . . . . . . . . . . . 77 [9.2 I-PDU transmission](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [9.2.1 CanIf module transmission of I-PDU](#page-77-1) . . . . . . . . . . . . . . 78 [9.2.2 FrIf module transmission of I-PDU](#page-78-0) . . . . . . . . . . . . . . . 79 [9.2.3 LinIf module transmission of I-PDU](#page-79-0) . . . . . . . . . . . . . . 80 [9.2.4 CanTp module transmission of I-PDU](#page-81-0) . . . . . . . . . . . . . 82 [9.2.5 Multicast transmission of I-PDU on transport protocol modules](#page-82-0) 83 [9.3 Gateway of I-PDU](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [9.3.1 Gateway between two CanIfs](#page-83-1) . . . . . . . . . . . . . . . . . . 84 [9.3.2 Gateway from CAN to FlexRay](#page-84-0) . . . . . . . . . . . . . . . . . 85 [9.3.3 Gateway from CAN to LIN](#page-85-0) . . . . . . . . . . . . . . . . . . . . 86 [9.3.4 Gateway from CAN to CAN and received by the COM module](#page-86-0) 87 [9.3.5 Singlecast-Gateway I-PDU using transport protocol modules](#page-87-0) 88 [9.3.6 Multicast-Gateway I-PDU using transport protocol modules](#page-88-0) . 89 [9.3.7 Gateway Single-Frame I-PDU from CAN1 to DCM and CAN2](#page-90-0) 91

[9.3.8 Gateway Multi-Frame I-PDU from J1939Tp to DCM, CAN and](#page-91-0)

[10.1 How to read this chapter](#page-92-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.1.1 Variants](#page-92-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2 Containers and configuration parameters](#page-93-0) . . . . . . . . . . . . . . . . . 94 [10.2.1 PduR](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.2.2 PduRBswModules](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.3 PduRGeneral](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.4 PduRRoutingPathGroup](#page-105-0) . . . . . . . . . . . . . . . . . . . . . 106 [10.2.5 PduRRoutingPaths](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . 108 [10.2.6 PduRRoutingPath](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.7 PduRDestPdu](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 113 [10.2.8 PduRSrcPdu](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.9 PduRDefaultValue](#page-116-0) . . . . . . . . . . . . . . . . . . . . . . . . 117 [10.2.10 PduRDefaultValueElement](#page-117-0) . . . . . . . . . . . . . . . . . . . 118 [10.2.11 PduRTxBuffer](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [10.3 Published Information](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 120

[10 Configuration specification](#page-92-0) 93

[11 PDU Router module design notes](#page-119-1) 120

10 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[11.1 Configuration parameter considerations](#page-119-2) . . . . . . . . . . . . . . . . . 120 [11.2 Generic interfaces concept](#page-119-3) . . . . . . . . . . . . . . . . . . . . . . . . . 120 [11.3 Example structure of Routing tables](#page-120-0) . . . . . . . . . . . . . . . . . . . 121

[LIN](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92

[11.3.1 Single and Multicast transmission via communication inter-](#page-121-0)

[11.3.2 Reception and gatewaying via communication interface mod-](#page-121-1)

[11.4 Configuration generator](#page-122-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 123 [11.4.1 CanIf and Com routing path example](#page-122-1) . . . . . . . . . . . . . 123 [11.5 Post-build considerations](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 125

[A Not applicable requirements](#page-124-1) 125

11 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[face modules](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 122

[ules](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122

<span id="page-11-0"></span>**1 Introduction and functional overview**

Protocol Data Units) using the following module types:

module and lower layer communication interface module).

(CDDs) as upper or lower layer modules of the PDU Router.

• I-PDU Multiplexer and communication interface modules.

of upper and lower layer pairs is listed below:

Multiplexer,

<span id="page-11-1"></span>**1.1 AUTOSAR architecture**

CanNm, FrIf and FrNm;

(PduR) module.

Dcm.

This specification describes the functionality and API for the AUTOSAR PDU Router

The PDU Router module provides services for routing of I-PDUs (Interaction Layer

• Communication interface modules, that are modules that use the <Provider:Up> or <Provider:Lo> APIs, e.g. Com, IPduM, LinIf, CanIf,

• Transport Protocol modules, that are modules using the <Provider:UpTp> or <Provider:LoTp> APIs, e.g. J1939Tp, LinTp (part of LinIf), CanTp, FrTp, Com,

The routing of I-PDUs is performed based on statically defined I-PDU identifiers. No

The location of related modules can be "upper" (e.g. Dlt, Dcm, Com, IpduM) and/or "lower" (CanIf, FrIf, LinTp, IpduM, CanNm, FrNm). Note that the IpduM is listed as an upper and a lower module because it has two different roles (lower: Communication between Com module and IpduM module, upper: communication between IpduM

The PDU Router module is based on a generic approach of interfaced modules. The module that is interfaced is configured in the PDU Router module configuration. The listed modules in parenthesis in the previous paragraph are just examples, and not an exhaustive list. The PDU Router can be easily configured to support other upper and lower layer modules. This approach also allows to integrate Complex Device Drivers

The list of users of the PDU Router module is not fixed. The most common combination

• Diagnostic Communication Manager (Dcm) and Transport Protocol modules,

The PDU Router module is a central module in the AUTOSAR communication structure [\[1\]](#page-16-3). [Figure](#page-12-1) [1.1](#page-12-1) gives an overview of the AUTOSAR communication structure.

12 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

• Com and communication interface modules, Transport protocol modules or I-PDU

I-PDU is routed dynamically during run-time, e.g. dependent on its payload.

<span id="page-12-1"></span>**Figure 1.1: CommunicationStructure**

The PDU Router module is part of the AUTOSAR Basic SW, and is mandatory instan-

13 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<span id="page-12-0"></span>**1.2 PDU Router module function overview**

The detailed PDU Router module structure is shown in [Figure](#page-13-1) [1.2.](#page-13-1)

tiated in every AUTOSAR ECU.

<span id="page-13-1"></span>**Figure 1.2: Detailed PDU Router Structure showing FlexRAy, CAN and LIN**

• The **PDU Router routing paths**: static routing paths describing the routing attributes for each I-PDU to be routed. The routing paths can be (if supported) updated post-build loadable in the programming state of the ECU or selected when initializing the PDU router by post-build selectable (see section [10.1.1\)](#page-92-2).

• The **PDU Router Engine**: the actual code performing routing actions according

I-PDUs are identified by static I-PDU IDs. The PDU Router module determines the destination of an I-PDU by using the I-PDU ID in a static configuration table. I-PDUs are used for the data exchange of the modules directly above the PDU Router module, e.g. the Com module and Dcm module. The routing operation of the PDU Router module does not modify the I-PDU, it simply forwards the I-PDU to the destination module. In case of TP gatewaying, forwarding the I-PDU to the destinaiton(s) may

14 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**–** Translating the source I-PDU ID to the destination I-PDU ID (e.g. PduR\_Com Transmit to CanIf\_Transmit, PduR\_CanIfTxConfirmation to Com\_

to the PDU Router routing paths. The router engine has to deal with:

**–** Route the I-PDU from source to destination(s),

start before the full I-PDU is received ("on-the-fly gatewaying").

The PDU Router module mainly consists of two parts:

TxConfirmation).

<span id="page-13-0"></span>**1.3 I-PDU handling**

The I-PDU ID is set in the configuration that also implements the API. This will allow an efficient implementation of look-up tables in each module receiving an I-PDU ID (e.g. the PDU Router module's configuration contains the I-PDU ID for the PduR\_CanIfTx

• Singlecast (1:1) an I-PDU from a local module to a communication interface mod-

• Multicast (1:n) an I-PDU from a local module to communication interface modules.

• Singlecast (1:1) an I-PDU (Single Frame (SF) or Multiple frames (FF and CFs))

• Multicast (1:n) an I-PDU (Single Frame (SF)) from a local module to transport

• Singlecast (1:1) an I-PDU from a communication interface module to a local mod-

• Multicast (1:n) an I-PDU from a communication interface module to local modules.

• Singlecast (1:1) an I-PDU (Single Frame (SF)) from a transport protocol module

• Multicast (1:n) an I-PDU (Single Frame (SF)) from a transport protocol module to

• Gateway (1:1) an I-PDU from a communication interface module to a communi-

• Gateway (1:n) an I-PDU from a communication interface module to communica-

• Gateway (1:1) an I-PDU from a communication interface module to a communi-

• Gateway (1:n) an I-PDU from a communication interface module to communica-

• Gateway (n:1) an I-PDU from communication interface modules to a communica-

• Gateway (1:1) an I-PDU from a transport protocol module to a transport protocol

• Gateway (1:n) an I-PDU from a transport protocol module to transport protocol

• Gateway (n:1) an I-PDU from transport protocol modules to a transport protocol

15 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

For Network Management data exchange the PDU Router module is bypassed.

from a local module to a transport protocol module.

cation interface module using last-is-best buffer.

tion interface modules using last-is-best buffer.

cation interface module using FIFO.

tion interface modules using FIFO.

tion interface module using FIFO.

module using FIFO.

modules using FIFO.

module using FIFO.

Confirmation).

ule.

ule.

The PDU Router module can:

protocol modules.

to local module.

local modules.

<span id="page-15-0"></span>**2 Acronyms and abbreviations**

in the configuration.

saves memory and time.

FIFO buffering Buffer concept, which uses first in first out strategy.

specific, e.g. CAN frame.

SF Single Frame, Transport Protocol term FF First Frame, Transport Protocol term CF Consecutive Frame, Transport Protocol term

always one.

one.

by one to many.

one to many.

data provision Provision of data to interface modules.

contained in the AUTOSAR glossary.

Acronym: Description:

Upper Layer Modules

Lower Layer Modules

on-the-fly gatewaying

last-is-best buffering

Abbreviation: Description: I-PDU ID PDU Identifier

PDU Protocol Data Unit BSW Basic Software

(Up)

(Lo)

The following acronyms and abbreviations have a local scope and are therefore not

PDU Router Module that transfers I-PDUs from one module to another module. The PDU Router module can be utilized for gateway operations and for internal routing purposes.

specified threshold is reached) before all data have been received.

Buffering strategy where the latest value overwrites the last value.

I-PDU Interaction Layer PDU. An I-PDU consists of data (buffer), length and I-PDU ID. The PDU Router will mainly route I-PDUs (exception is on-the-fly gatewaying).

L-PDU Data Link Layer PDU. One or more I-PDUs are packed into one L-PDU. The L-PDU is bus

<SrcLo> Lower layer communication interface module acting as a source of the I-PDU. The SrcLo is

<DstLo> Lower layer communication interface module acting as a destination of the I-PDU. The DstLo may

<SrcLoTp> Lower layer Transport Protocol module acting as a source of the I-PDU. The SrcLoTp is always

<DstLoTp> Lower layer Transport Protocol module acting as a destination of the I-PDU. The DstLoTp may by

5

16 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

N-PDU Network Layer PDU. Used by Transport Protocol modules to fragment an I-PDU.

multicast operation Simultaneous transmission of PDUs to a group of receivers, i.e. 1:n routing.

directly or defer the copy to a trigger transmit.

Manager (Dcm). The upper layer modules are configured in the configuration.

Modules below the PDU Router. This layer may include CAN, LIN, FlexRay, Ethernet

Modules above the PDU Router. This layer usually includes Com and Diagnostic Communication

communication interface modules and the respective TP modules. Modules used are configured

Gateway capability; routing between two TP modules where forwarding of data is started (when a

If larger amount of data is transported between two interfaces it is desirable to be able to start the transmission on the destination network before receiving all data from the source network. This

(a) direct data provision: data to be transmitted are provided directly at the transmit request. The destination communication interface may behave in two ways, either copy the data

(b) trigger transmit data provision: data to be transmitted are not provided at the transmit request, but will be retrieved by the interface module via a callback function.

4

Abbreviation: Description:

<Up> Upper layer module

<module> Any type of module <...>

<span id="page-16-0"></span>**3 Related documentation**

<span id="page-16-3"></span>[1] Layered Software Architecture

<span id="page-16-5"></span>[3] Requirements on Gateway AUTOSAR\_SRS\_Gateway

AUTOSAR\_SWS\_BSWGeneral

<span id="page-16-6"></span>[4] Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer

<span id="page-16-7"></span>[5] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-16-10"></span>[8] Guide to BSW Distribution

<span id="page-16-2"></span>**3.2 Related specification**

quired specification for PDU Router.

also valid for PDU Router.

<span id="page-16-8"></span>[6] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

<span id="page-16-9"></span>[7] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-16-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

17 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<Lo> Lower layer communication interface module

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-16-4"></span>[2] General Specification of Basic Software Modules

<LoTp> Lower layer Transport Protocol module

<span id="page-17-0"></span>**4 Constraints and assumptions**

• have mechanisms for signal extraction or conversion,

• make any PDU payload dependent routing decisions,

• have mechanisms for data integrity checking (like checksums).

• support routing between TP modules and communication interface modules or

• support routing of I-PDUs between communication interface modules with rate conversion. (This functionality will be supported in cooperation with an upper

The PDU Router module supports fan-out of I-PDUs transmitted from a local module (e.g. Com module). There are some limitations if the I-PDU shall be transmitted to more than one destination (i.e. fan-out 1:n; n>1), because the upper layer module is

• The PDU Router reports E\_OK for a transmit request from an upper layer if at

• The PDU Router gives a transmit confirmation to the upper layer when it receives

• The PDU Router returns E\_OK for a transmit cancellation requested from the

• The Tx confirmation of the communication interface API will be handled in the way that the local module (e.g. Com module) will be informed when the last destination has confirmed the transmission. This means that deadline monitoring is made with respect to the last Tx confirmation (i.e. there is no difference if all

18 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

If the I-PDU fan-out is performed by the PDU Router, this has further consequences

<span id="page-17-1"></span>**4.1 Limitations**

vice versa,

The PDU Router module does not:

• change or modify the I-PDU,

layer module, e.g. the Com module).

<span id="page-17-2"></span>**4.1.1 Limitations on supported functionality**

not aware how many destinations there are:

for the Com as upper layer module:

• I-PDU sequence counter will not work

the I-PDUs were transmitted successfully or not).

• Starting and stopping of I-PDU groups affects all destinations.

• Update bits will not work

least one destination lower layer reports E\_OK.

the last transmit confirmation from destination lower layer.

upper layer only if all destination lower layers return E\_OK.

Note that above limitations are not set as requirements since they do not concern functionality provided by the PduR module. But implication of the use of the PduR

The PDU Router module has not been specified to work with MOST communication network. Thus the applicability to multimedia and telematic car domains may be lim-

The PDU Router module depends on the API and capabilities of the used communication hardware abstraction layer modules and the used communication service layer

• <Lo>\_Transmit (e.g. CanIf\_Transmit, FrIf\_Transmit, LinIf\_Trans-

• <LoTp>\_Transmit (e.g. CanTp\_Transmit, FrTp\_Transmit, LinTp\_

• <LoTp>\_CancelTransmit (e.g. CanTp\_CancelTransmit, FrTp\_Cancel

• <LoTp>\_CancelReceive (e.g. CanTp\_CancelReceive, FrTp\_CancelRe-

Upper layer modules which process I-PDUs originating from communication interface

19 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

modules. Basically the API functions required by the PDU Router module are:

• <Lo>\_CancelTransmit (e.g. FrIf\_CancelTransmit)

Upper layer modules which use transport protocol modules:

• <Up>\_CopyRxData (e.g. Dcm\_CopyRxData)

• <Up>\_CopyTxData (e.g. Dcm\_CopyTxData)

• <Up>\_StartOfReception (e.g. Dcm\_StartOfReception)

• <Up>\_TpTxConfirmation (e.g. Dcm\_TpTxConfirmation)

• <Up>\_TpRxIndication (e.g. Dcm\_TpRxIndication)

The PDU Router is used in all ECUs where communication is necessary.

module will affect these functionalities.

Communication interface modules:

Transport Protocol Modules:

Transmit)

Transmit)

ceive)

modules:

mit)

ited.

<span id="page-18-0"></span>**4.2 Applicabil ity to car domains**

<span id="page-18-1"></span>**5 Dependencies to other modules**

• <Up>\_RxIndication (e.g. Com\_RxIndication),

<span id="page-19-0"></span>**5.1 File structure**

<span id="page-19-1"></span>**5.1.1 Code file structure**

<span id="page-19-2"></span>**5.1.2 Header file structure**

*[00350\)](#page-21-0)*

• <Up>\_TxConfirmation (e.g. Com\_TxConfirmation),

• <Up>\_TriggerTransmit (e.g. Com\_TriggerTransmit)

allow integration to other modules the following structure is needed.

different modules in separate header files.c*[\(SRS\\_BSW\\_00415\)](#page-22-0)*

PduR\_CanIf.h, PduR\_CanTp.h and PduR\_FrIf.h.

fication version number.c*[\(SRS\\_BSW\\_00003\)](#page-20-0)*

of source code and configuration.

<span id="page-19-4"></span>**6 Requirements Tracing**

<span id="page-19-3"></span>**5.2 Version check**

For details refer to the chapter 5.1.6 "Code file structure" in [\[2,](#page-16-4) SWS\_BSWGeneral].

The code file structure is not defined within this specification completely. However to

<span id="page-19-7"></span>**[SWS\_PduR\_00216]** dThe PDU Router module shall provide the functions used by the

Example: If CanIf, CanTp and FrIf are used then the PDU Router module shall provide

<span id="page-19-6"></span>**[SWS\_PduR\_00802]** dThe PduR implementation shall include Det.h.c*[\(SRS\\_BSW\\_-](#page-21-0)*

<span id="page-19-5"></span>**[SWS\_PduR\_00762]** dAll PDU Router header files shall contain a software and speci-

This structure allows the separation between platform, compiler and implementation specific definitions and declarations from general definitions as well as the separation

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-16-4) SWS\_BSWGeneral].

The following table reference the requirements specified in [\[2\]](#page-16-4) and [\[3\]](#page-16-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

20 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_PduR\\_00762\]](#page-19-5)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00334\]](#page-60-4)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00333\]](#page-58-4)

[\[SWS\\_PduR\\_00742\]](#page-60-5) [\[SWS\\_PduR\\_00743\]](#page-58-5) [\[SWS\\_PduR\\_00771\]](#page-59-3)

[\[SWS\\_PduR\\_00338\]](#page-61-2) [\[SWS\\_PduR\\_00341\]](#page-61-3) [\[SWS\\_PduR\\_00362\]](#page-65-2) [\[SWS\\_PduR\\_00365\]](#page-66-2) [\[SWS\\_PduR\\_00369\]](#page-66-3) [\[SWS\\_PduR\\_00375\]](#page-68-1) [\[SWS\\_PduR\\_00381\]](#page-71-4) [\[SWS\\_PduR\\_00406\]](#page-63-2) [\[SWS\\_PduR\\_00504\]](#page-53-2) [\[SWS\\_PduR\\_00507\]](#page-69-2) [\[SWS\\_PduR\\_00512\]](#page-67-2) [\[SWS\\_PduR\\_00518\]](#page-69-3) [\[SWS\\_PduR\\_00615\]](#page-62-2) [\[SWS\\_PduR\\_00617\]](#page-62-3) [\[SWS\\_PduR\\_00767\]](#page-64-2) [\[SWS\\_PduR\\_00769\]](#page-64-3) [\[SWS\\_PduR\\_00800\]](#page-120-1)

**Requirement Description Satisfied by**

may not have hard coded horizontal

initialize variables and hardware in a separate

module shall be readable for human beings

a microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

defined in a common API in the Basis-SW

provide information about their dependency from faults, signal qualities, driver demands

Basic Software Modules shall be compatible

<span id="page-20-3"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_PduR\\_00654\]](#page-59-2)

<span id="page-20-1"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_PduR\\_00334\]](#page-60-4)

21 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

with the strategy used in the system

only import the necessary information

and identification information

<span id="page-20-0"></span>**[SRS\_BSW\_00003]** All software modules shall provide version

interfaces

<span id="page-20-9"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer (MCAL)

<span id="page-20-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to

initialization function

<span id="page-20-11"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR Basic SW

<span id="page-20-7"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall provide

<span id="page-20-8"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall provide

<span id="page-20-6"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a function

<span id="page-20-12"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built inside the

<span id="page-20-2"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software Modules shall

a hardware abstraction layer

software layers

<span id="page-20-10"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service

<span id="page-20-5"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components shall

[\[SWS\\_PduR\\_00100\]](#page-53-3) [\[SWS\\_PduR\\_00221\]](#page-54-6) [\[SWS\\_PduR\\_00647\]](#page-62-4) [\[SWS\\_PduR\\_00648\]](#page-62-5) [\[SWS\\_PduR\\_00649\]](#page-63-3) [\[SWS\\_PduR\\_00716\]](#page-63-4)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00802\]](#page-19-6)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00334\]](#page-60-4)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00424\]](#page-72-1) [\[SWS\\_PduR\\_91001\]](#page-72-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00743\]](#page-58-5)

[\[SWS\\_PduR\\_00241\]](#page-59-4) [\[SWS\\_PduR\\_00281\]](#page-92-3) [\[SWS\\_PduR\\_00295\]](#page-92-4) [\[SWS\\_PduR\\_00296\]](#page-92-5) [\[SWS\\_PduR\\_00743\]](#page-58-5)

[\[SWS\\_PduR\\_00771\]](#page-59-3)

**Requirement Description Satisfied by**

XML file that contains the meta data

<span id="page-21-6"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_PduR\\_00742\]](#page-60-5)

<span id="page-21-10"></span><span id="page-21-1"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_PduR\\_00100\]](#page-53-3)

configuration of Basic SW modules shall be

allow the enabling/disabling of detection and

compiler specific scope shall be placed and

implemented by AUTOSAR Basic Software

compiler specific scope shall be placed and organized in a compiler specific type and

shall specify at least in the description which

sets of parameters after code has been

22 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

preferably in physical time unit

reporting of development errors.

organized in a single type header

return type shall be defined

check passed API parameters for validity

<span id="page-21-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

<span id="page-21-17"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

<span id="page-21-16"></span>**[SRS\_BSW\_00341]** Module documentation shall contains all needed informations

<span id="page-21-0"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software Modules shall

<span id="page-21-15"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a standard

Modules shall be void

<span id="page-21-14"></span>**[SRS\_BSW\_00361]** All mappings of not standardized keywords of

<span id="page-21-9"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up

other modules they require

keyword header

<span id="page-21-8"></span>**[SRS\_BSW\_00384]** The Basic Software Module specifications

<span id="page-21-11"></span>**[SRS\_BSW\_00386]** The BSW shall specify the configuration for detecting an error

<span id="page-21-3"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from multiple

<span id="page-21-4"></span>**[SRS\_BSW\_00404]** BSW Modules shall support post-build configuration

<span id="page-21-5"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

loaded and started

<span id="page-21-13"></span>**[SRS\_BSW\_00353]** All integer type definitions of target and

<span id="page-21-7"></span>**[SRS\_BSW\_00358]** The return type of init() functions

reasons

<span id="page-21-12"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

[\[SWS\\_PduR\\_00119\]](#page-51-1) [\[SWS\\_PduR\\_00308\]](#page-50-1) [\[SWS\\_PduR\\_00324\]](#page-50-2) [\[SWS\\_PduR\\_00325\]](#page-50-3) [\[SWS\\_PduR\\_00326\]](#page-50-4) [\[SWS\\_PduR\\_00328\]](#page-50-5) [\[SWS\\_PduR\\_00330\]](#page-50-6) [\[SWS\\_PduR\\_00644\]](#page-50-7) [\[SWS\\_PduR\\_00645\]](#page-50-8) [\[SWS\\_PduR\\_00742\]](#page-60-5)

[\[SWS\\_PduR\\_00338\]](#page-61-2)

[\[SWS\\_PduR\\_00338\]](#page-61-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00334\]](#page-60-4)

[\[SWS\\_PduR\\_00216\]](#page-19-7)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00241\]](#page-59-4) [\[SWS\\_PduR\\_00743\]](#page-58-5)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00777\]](#page-124-2)

[\[SWS\\_PduR\\_00841\]](#page-55-2)

[\[SWS\\_PduR\\_00308\]](#page-50-1) [\[SWS\\_PduR\\_00328\]](#page-50-5) [\[SWS\\_PduR\\_00330\]](#page-50-6)

**Requirement Description Satisfied by**

read out the version information of a dedicated module implementation

apply a naming rule for enabling/disabling the

configuration structure as single parameter

report error events only after the DEM is fully

provide means to model the defined trigger

processing functions for read/receive and

to define RAM segments which are not to be

<span id="page-22-17"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts [\[SWS\\_PduR\\_00777\]](#page-124-2)

<span id="page-22-3"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_PduR\\_00100\]](#page-53-3)

service offered by a BSW module in different

<span id="page-22-5"></span><span id="page-22-2"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_PduR\\_00841\]](#page-55-2) **[SRS\_PduR\_06001]** No description [\[SWS\\_PduR\\_00296\]](#page-92-5)

23 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

Modules Implementing Autosar Service

Application Software shall return a Std\_

conditions of schedulable objects

one module shall be separated into a

module is initialized shall be initialized with value 0 before any APIs of the BSW module

<span id="page-22-1"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a BSW

<span id="page-22-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a function to

<span id="page-22-9"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software Modules shall

existence of the API

<span id="page-22-15"></span>**[SRS\_BSW\_00413]** An index-based accessing of the instances of

<span id="page-22-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided exclusively for

dedicated header file

<span id="page-22-10"></span>**[SRS\_BSW\_00416]** The sequence of modules to be initialized shall be configurable

operational.

<span id="page-22-13"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-22-14"></span>**[SRS\_BSW\_00417]** Software which is not part of the SW-C shall

<span id="page-22-12"></span>**[SRS\_BSW\_00425]** The BSW module description template shall

write/transmit data path

initialized during startup

<span id="page-22-11"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the possibility

<span id="page-22-6"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-22-18"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

ReturnType

partitions

<span id="page-22-16"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of BSW

<span id="page-22-4"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently execute a

<span id="page-22-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

BSW modules shall be done

is called

[\[SWS\\_PduR\\_00162\]](#page-30-2) [\[SWS\\_PduR\\_00766\]](#page-29-1)

[\[SWS\\_PduR\\_00255\]](#page-47-1) [\[SWS\\_PduR\\_00256\]](#page-40-1) [\[SWS\\_PduR\\_00307\]](#page-45-1) [\[SWS\\_PduR\\_00362\]](#page-65-2) [\[SWS\\_PduR\\_00365\]](#page-66-2) [\[SWS\\_PduR\\_00369\]](#page-66-3) [\[SWS\\_PduR\\_00406\]](#page-63-2) [\[SWS\\_PduR\\_00430\]](#page-34-1) [\[SWS\\_PduR\\_00436\]](#page-38-1) [\[SWS\\_PduR\\_00437\]](#page-38-2) [\[SWS\\_PduR\\_00621\]](#page-30-4) [\[SWS\\_PduR\\_00626\]](#page-34-2) [\[SWS\\_PduR\\_00627\]](#page-33-1) [\[SWS\\_PduR\\_00629\]](#page-32-2) [\[SWS\\_PduR\\_00638\]](#page-37-0) [\[SWS\\_PduR\\_00640\]](#page-39-1) [\[SWS\\_PduR\\_00665\]](#page-45-2) [\[SWS\\_PduR\\_00666\]](#page-46-0) [\[SWS\\_PduR\\_00667\]](#page-45-3) [\[SWS\\_PduR\\_00669\]](#page-47-2) [\[SWS\\_PduR\\_00670\]](#page-47-3) [\[SWS\\_PduR\\_00744\]](#page-30-5) [\[SWS\\_PduR\\_00745\]](#page-34-3) [\[SWS\\_PduR\\_00746\]](#page-39-2) [\[SWS\\_PduR\\_00783\]](#page-39-0) [\[SWS\\_PduR\\_00784\]](#page-39-3) [\[SWS\\_PduR\\_00785\]](#page-45-4) [\[SWS\\_PduR\\_00786\]](#page-45-5) [\[SWS\\_PduR\\_00787\]](#page-45-6) [\[SWS\\_PduR\\_00788\]](#page-46-1) [\[SWS\\_PduR\\_00793\]](#page-45-7) [\[SWS\\_PduR\\_00807\]](#page-47-4) [\[SWS\\_PduR\\_00808\]](#page-43-0)

[\[SWS\\_PduR\\_00619\]](#page-49-2) [\[SWS\\_PduR\\_00764\]](#page-122-2)

**Requirement Description Satisfied by**

<span id="page-23-3"></span><span id="page-23-0"></span>**[SRS\_PduR\_06002]** No description [\[SWS\\_PduR\\_00295\]](#page-92-4) **[SRS\_PduR\_06003]** No description [\[SWS\\_PduR\\_00161\]](#page-29-0)

<span id="page-23-1"></span>**[SRS\_PduR\_06012]** No description [\[SWS\\_PduR\\_00164\]](#page-30-3)

<span id="page-23-2"></span>**[SRS\_PduR\_06020]** No description [\[SWS\\_PduR\\_00287\]](#page-49-1)

24 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[\[SWS\\_PduR\\_00301\]](#page-35-1) [\[SWS\\_PduR\\_00317\]](#page-43-1) [\[SWS\\_PduR\\_00375\]](#page-68-1) [\[SWS\\_PduR\\_00381\]](#page-71-4) [\[SWS\\_PduR\\_00406\]](#page-63-2) [\[SWS\\_PduR\\_00428\]](#page-31-1) [\[SWS\\_PduR\\_00429\]](#page-31-2) [\[SWS\\_PduR\\_00507\]](#page-69-2) [\[SWS\\_PduR\\_00512\]](#page-67-2) [\[SWS\\_PduR\\_00518\]](#page-69-3) [\[SWS\\_PduR\\_00549\]](#page-31-3) [\[SWS\\_PduR\\_00551\]](#page-41-0) [\[SWS\\_PduR\\_00625\]](#page-34-4) [\[SWS\\_PduR\\_00629\]](#page-32-2) [\[SWS\\_PduR\\_00634\]](#page-35-2) [\[SWS\\_PduR\\_00637\]](#page-43-2) [\[SWS\\_PduR\\_00638\]](#page-37-0) [\[SWS\\_PduR\\_00673\]](#page-31-4) [\[SWS\\_PduR\\_00687\]](#page-44-0) [\[SWS\\_PduR\\_00689\]](#page-44-1) [\[SWS\\_PduR\\_00696\]](#page-43-3) [\[SWS\\_PduR\\_00697\]](#page-41-1) [\[SWS\\_PduR\\_00705\]](#page-41-2) [\[SWS\\_PduR\\_00707\]](#page-43-4) [\[SWS\\_PduR\\_00708\]](#page-43-5) [\[SWS\\_PduR\\_00727\]](#page-49-3) [\[SWS\\_PduR\\_00740\]](#page-44-2) [\[SWS\\_PduR\\_00767\]](#page-64-2) [\[SWS\\_PduR\\_00789\]](#page-42-0) [\[SWS\\_PduR\\_00790\]](#page-42-1) [\[SWS\\_PduR\\_00791\]](#page-42-2) [\[SWS\\_PduR\\_00792\]](#page-43-6) [\[SWS\\_PduR\\_00794\]](#page-40-2) [\[SWS\\_PduR\\_00797\]](#page-41-3) [\[SWS\\_PduR\\_00798\]](#page-41-4) [\[SWS\\_PduR\\_00799\]](#page-41-5) [\[SWS\\_PduR\\_00808\]](#page-43-0) [\[SWS\\_PduR\\_00813\]](#page-42-3) [\[SWS\\_PduR\\_00814\]](#page-42-4) [\[SWS\\_PduR\\_00815\]](#page-42-5)

[\[SWS\\_PduR\\_00631\]](#page-35-3) [\[SWS\\_PduR\\_00632\]](#page-35-4) [\[SWS\\_PduR\\_00633\]](#page-33-2) [\[SWS\\_PduR\\_00701\]](#page-48-1) [\[SWS\\_PduR\\_00717\]](#page-51-2) [\[SWS\\_PduR\\_00724\]](#page-48-2) [\[SWS\\_PduR\\_00765\]](#page-36-1) [\[SWS\\_PduR\\_00789\]](#page-42-0) [\[SWS\\_PduR\\_00790\]](#page-42-1) [\[SWS\\_PduR\\_00791\]](#page-42-2) [\[SWS\\_PduR\\_00792\]](#page-43-6) [\[SWS\\_PduR\\_00812\]](#page-36-2)

**Requirement Description Satisfied by**

<span id="page-24-0"></span>**[SRS\_PduR\_06026]** No description [\[SWS\\_PduR\\_00299\]](#page-35-0)

<span id="page-24-1"></span>**[SRS\_PduR\_06029]** No description [\[SWS\\_PduR\\_00551\]](#page-41-0)

25 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[\[SWS\\_PduR\\_00436\]](#page-38-1) [\[SWS\\_PduR\\_00633\]](#page-33-2) [\[SWS\\_PduR\\_00701\]](#page-48-1) [\[SWS\\_PduR\\_00717\]](#page-51-2) [\[SWS\\_PduR\\_00723\]](#page-48-3)

[\[SWS\\_PduR\\_00303\]](#page-38-3) [\[SWS\\_PduR\\_00306\]](#page-38-4) [\[SWS\\_PduR\\_00307\]](#page-45-1) [\[SWS\\_PduR\\_00369\]](#page-66-3) [\[SWS\\_PduR\\_00430\]](#page-34-1) [\[SWS\\_PduR\\_00640\]](#page-39-1) [\[SWS\\_PduR\\_00662\]](#page-38-5) [\[SWS\\_PduR\\_00663\]](#page-52-1) [\[SWS\\_PduR\\_00665\]](#page-45-2) [\[SWS\\_PduR\\_00666\]](#page-46-0) [\[SWS\\_PduR\\_00667\]](#page-45-3) [\[SWS\\_PduR\\_00669\]](#page-47-2) [\[SWS\\_PduR\\_00670\]](#page-47-3) [\[SWS\\_PduR\\_00746\]](#page-39-2) [\[SWS\\_PduR\\_00783\]](#page-39-0) [\[SWS\\_PduR\\_00784\]](#page-39-3) [\[SWS\\_PduR\\_00785\]](#page-45-4) [\[SWS\\_PduR\\_00786\]](#page-45-5) [\[SWS\\_PduR\\_00787\]](#page-45-6) [\[SWS\\_PduR\\_00793\]](#page-45-7) [\[SWS\\_PduR\\_00809\]](#page-38-6) [\[SWS\\_PduR\\_00810\]](#page-51-3)

[\[SWS\\_PduR\\_00281\]](#page-92-3) [\[SWS\\_PduR\\_00341\]](#page-61-3) [\[SWS\\_PduR\\_00771\]](#page-59-3)

[\[SWS\\_PduR\\_00432\]](#page-35-5) [\[SWS\\_PduR\\_00623\]](#page-31-6) [\[SWS\\_PduR\\_00626\]](#page-34-2) [\[SWS\\_PduR\\_00661\]](#page-34-5) [\[SWS\\_PduR\\_00676\]](#page-35-6) [\[SWS\\_PduR\\_00700\]](#page-48-4) [\[SWS\\_PduR\\_00701\]](#page-48-1)

**Requirement Description Satisfied by**

<span id="page-25-1"></span>**[SRS\_PduR\_06030]** No description [\[SWS\\_PduR\\_00164\]](#page-30-3)

<span id="page-25-3"></span>**[SRS\_PduR\_06032]** No description [\[SWS\\_PduR\\_00255\]](#page-47-1)

<span id="page-25-12"></span><span id="page-25-11"></span><span id="page-25-8"></span><span id="page-25-7"></span><span id="page-25-6"></span><span id="page-25-0"></span>**[SRS\_PduR\_06049]** No description [\[SWS\\_PduR\\_00160\]](#page-28-1) **[SRS\_PduR\_06055]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06056]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06061]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06064]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06077]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06089]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06097]** No description [\[SWS\\_PduR\\_00280\]](#page-62-6)

<span id="page-25-13"></span><span id="page-25-10"></span><span id="page-25-9"></span><span id="page-25-5"></span><span id="page-25-4"></span><span id="page-25-2"></span>**[SRS\_PduR\_06098]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06099]** No description [\[SWS\\_PduR\\_00777\]](#page-124-2) **[SRS\_PduR\_06103]** No description [\[SWS\\_PduR\\_00221\]](#page-54-6) **[SRS\_PduR\_06104]** No description [\[SWS\\_PduR\\_00207\]](#page-31-5)

26 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[\[SWS\\_PduR\\_00640\]](#page-39-1) [\[SWS\\_PduR\\_00662\]](#page-38-5) [\[SWS\\_PduR\\_00687\]](#page-44-0) [\[SWS\\_PduR\\_00689\]](#page-44-1) [\[SWS\\_PduR\\_00705\]](#page-41-2) [\[SWS\\_PduR\\_00732\]](#page-49-4) [\[SWS\\_PduR\\_00788\]](#page-46-1) [\[SWS\\_PduR\\_00790\]](#page-42-1) [\[SWS\\_PduR\\_00791\]](#page-42-2) [\[SWS\\_PduR\\_00792\]](#page-43-6) [\[SWS\\_PduR\\_00799\]](#page-41-5) [\[SWS\\_PduR\\_00807\]](#page-47-4) [\[SWS\\_PduR\\_00815\]](#page-42-5)

[\[SWS\\_PduR\\_00767\]](#page-64-2) [\[SWS\\_PduR\\_00769\]](#page-64-3)

[\[SWS\\_PduR\\_00767\]](#page-64-2) [\[SWS\\_PduR\\_00769\]](#page-64-3)

[\[SWS\\_PduR\\_00365\]](#page-66-2) [\[SWS\\_PduR\\_00369\]](#page-66-3) [\[SWS\\_PduR\\_00406\]](#page-63-2) [\[SWS\\_PduR\\_00767\]](#page-64-2) [\[SWS\\_PduR\\_00769\]](#page-64-3)

[\[SWS\\_PduR\\_00365\]](#page-66-2) [\[SWS\\_PduR\\_00369\]](#page-66-3) [\[SWS\\_PduR\\_00800\]](#page-120-1)

[\[SWS\\_PduR\\_00617\]](#page-62-3) [\[SWS\\_PduR\\_00647\]](#page-62-4) [\[SWS\\_PduR\\_00648\]](#page-62-5) [\[SWS\\_PduR\\_00649\]](#page-63-3) [\[SWS\\_PduR\\_00654\]](#page-59-2) [\[SWS\\_PduR\\_00663\]](#page-52-1) [\[SWS\\_PduR\\_00709\]](#page-61-4) [\[SWS\\_PduR\\_00710\]](#page-48-5) [\[SWS\\_PduR\\_00715\]](#page-51-4) [\[SWS\\_PduR\\_00716\]](#page-63-4) [\[SWS\\_PduR\\_00717\]](#page-51-2) [\[SWS\\_PduR\\_00726\]](#page-49-5) [\[SWS\\_PduR\\_00810\]](#page-51-3)

[\[SWS\\_PduR\\_00381\]](#page-71-4) [\[SWS\\_PduR\\_00507\]](#page-69-2) [\[SWS\\_PduR\\_00512\]](#page-67-2) [\[SWS\\_PduR\\_00518\]](#page-69-3) [\[SWS\\_PduR\\_00800\]](#page-120-1)

**Requirement Description Satisfied by**

<span id="page-26-1"></span>**[SRS\_PduR\_06105]** No description [\[SWS\\_PduR\\_00256\]](#page-40-1)

<span id="page-26-4"></span><span id="page-26-2"></span>**[SRS\_PduR\_06106]** No description [\[SWS\\_PduR\\_00670\]](#page-47-3) **[SRS\_PduR\_06114]** No description [\[SWS\\_PduR\\_00406\]](#page-63-2)

<span id="page-26-5"></span>**[SRS\_PduR\_06115]** No description [\[SWS\\_PduR\\_00406\]](#page-63-2)

<span id="page-26-6"></span>**[SRS\_PduR\_06116]** No description [\[SWS\\_PduR\\_00362\]](#page-65-2)

<span id="page-26-7"></span>**[SRS\_PduR\_06117]** No description [\[SWS\\_PduR\\_00362\]](#page-65-2)

<span id="page-26-3"></span><span id="page-26-0"></span>**[SRS\_PduR\_06119]** No description [\[SWS\\_PduR\\_00589\]](#page-33-3) **[SRS\_PduR\_06120]** No description [\[SWS\\_PduR\\_00615\]](#page-62-2)

<span id="page-26-8"></span>**[SRS\_PduR\_06121]** No description [\[SWS\\_PduR\\_00375\]](#page-68-1)

27 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[\[SWS\\_PduR\\_00701\]](#page-48-1) [\[SWS\\_PduR\\_00710\]](#page-48-5) [\[SWS\\_PduR\\_00721\]](#page-48-6) [\[SWS\\_PduR\\_00722\]](#page-48-7) [\[SWS\\_PduR\\_00723\]](#page-48-3) [\[SWS\\_PduR\\_00724\]](#page-48-2) [\[SWS\\_PduR\\_00726\]](#page-49-5) [\[SWS\\_PduR\\_00727\]](#page-49-3) [\[SWS\\_PduR\\_00732\]](#page-49-4) [\[SWS\\_PduR\\_00736\]](#page-49-6) [\[SWS\\_PduR\\_00769\]](#page-64-3)

[\[SWS\\_PduR\\_00365\]](#page-66-2) [\[SWS\\_PduR\\_00369\]](#page-66-3)

[\[SWS\\_PduR\\_00551\]](#page-41-0) [\[SWS\\_PduR\\_00637\]](#page-43-2) [\[SWS\\_PduR\\_00663\]](#page-52-1) [\[SWS\\_PduR\\_00687\]](#page-44-0) [\[SWS\\_PduR\\_00689\]](#page-44-1) [\[SWS\\_PduR\\_00696\]](#page-43-3) [\[SWS\\_PduR\\_00697\]](#page-41-1) [\[SWS\\_PduR\\_00705\]](#page-41-2) [\[SWS\\_PduR\\_00707\]](#page-43-4) [\[SWS\\_PduR\\_00708\]](#page-43-5) [\[SWS\\_PduR\\_00740\]](#page-44-2) [\[SWS\\_PduR\\_00794\]](#page-40-2) [\[SWS\\_PduR\\_00797\]](#page-41-3) [\[SWS\\_PduR\\_00798\]](#page-41-4) [\[SWS\\_PduR\\_00799\]](#page-41-5) [\[SWS\\_PduR\\_00808\]](#page-43-0) [\[SWS\\_PduR\\_00810\]](#page-51-3) [\[SWS\\_PduR\\_00811\]](#page-43-7) [\[SWS\\_PduR\\_00813\]](#page-42-3) [\[SWS\\_PduR\\_00814\]](#page-42-4) [\[SWS\\_PduR\\_00815\]](#page-42-5)

[\[SWS\\_PduR\\_00589\]](#page-33-3) [\[SWS\\_PduR\\_00701\]](#page-48-1) [\[SWS\\_PduR\\_00765\]](#page-36-1)

**Requirement Description Satisfied by**

<span id="page-27-3"></span>**[SRS\_PduR\_06122]** No description [\[SWS\\_PduR\\_00700\]](#page-48-4)

<span id="page-27-4"></span>**[SRS\_PduR\_06123]** No description [\[SWS\\_PduR\\_00362\]](#page-65-2)

<span id="page-27-2"></span>**[SRS\_PduR\_06124]** No description [\[SWS\\_PduR\\_00317\]](#page-43-1)

<span id="page-27-1"></span>**[SRS\_PduR\_06125]** No description [\[SWS\\_PduR\\_00218\]](#page-32-3)

The PDU Router module is an I-PDU transfer unit placed above interface modules and transport protocol modules (lower layer modules) and below Com and Dcm (upper

Beside the PDU Router module there is the I-PDU Multiplexer (IpduM) module [\[4\]](#page-16-6) that provides support for multiplexed I-PDUs. The IpduM has to be considered as an upper layer module when it calls the PDU Router module to transmit multiplexed I-PDUs or

28 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<span id="page-27-0"></span>**7 Functional Specification**

layer modules), see [Figure](#page-12-1) [1.1.](#page-12-1)

when it is called by the PDU Router module for the reception or transmit confirmation of multiplexed I-PDUs or to provide data via trigger transmit. In case the IpduM calls the PDU Router module to forward a transmit confirmation or a receive indication to an upper layer (e.g. Com) or when it is called by the PDU Router module to update an I-PDU belonging to a multiplexed I-PDU it has to be considered as lower layer module.

From the ECU point of view, the PDU Router module can perform three different

and forward them to one or more upper layer modules,

layer modules on request of upper layer module,

• **PDU Reception to local module(s)**: receive I-PDUs from lower layer modules

• **PDU Transmission from local module(s)**: transmit I-PDUs to one or more lower

1. receive I-PDUs from an interface module and transmit the I-PDUs immedi-

2. receive I-PDUs from a transport protocol module and transmit the I-PDUs

ately via the same or other communication interface module(s)

The combination PDU Reception and PDU Gateway is allowed. Example: The Com module is receiving an I-PDU in the same time that it is gatewayed to another lower

**[SWS\_PduR\_00824]** dWhen the PduR detects a development, runtime, or transient error, it shall use the module Id of the calling module as instance Id when calling the

Note: The standardized module ID is found in the List of Basic Software Modules document [\[5\]](#page-16-7). The parameter [PduRBswModuleRef](#page-102-0) identifies the module used. With this information the moduleID can be retrieved in the BswModuleDescription.module

<span id="page-28-1"></span>**[SWS\_PduR\_00160]** dThe PDU Router module shall transfer an I-PDU without modification in a consistent manner from the source module to the destination module(s).c

An I-PDU is identified by the I-PDU ID and/or the symbolic name (i.e. the Symbolic NameValue of the container of the I-PDU [\[6,](#page-16-8) Specification of ECU Configuration]). For post-build the I-PDU ID is required because the I-PDU must be identified after the PDU Router module is compiled. If the PDU Router module is pre-compile (i.e. in source code) the symbolic names may be used, see [\[6,](#page-16-8) Specification of ECU Configu-

29 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

via the same or other transport protocol module(s).

classes of operations:

• **PDU Gateway**:

Default Error Tracer module.c*()*

<span id="page-28-0"></span>**7.1 I-PDU handling**

*[\(SRS\\_PduR\\_06049\)](#page-25-0)*

layer module.

Id.

ration].

Each BSW module that handles I-PDUs and provides an API for I-PDUs must contain a list of I-PDU IDs [\[6\]](#page-16-8). This means that each called module will have a look-up table

Example: The Com module calls PduR\_ComTransmit (here the PDU Router module will list the I-PDU ID), the PDU Router module will call CanIf\_Transmit (here the CanIf module configuration will list the I-PDU ID), the CanIf will call PduR\_CanIf TxConfirmation (here the PDU Router module configuration will list the I-PDU ID), and PDU Router module will call Com\_TxConfirmation (here the Com module configuration will list the I-PDU ID). The example is illustrated in the following [Figure](#page-29-2) [7.1](#page-29-2)

<span id="page-29-2"></span>**Figure 7.1: I-PDU ID Example**

<span id="page-29-0"></span>**[SWS\_PduR\_00161]** dThe PDU Router module shall identify routing path uniquely by the combination of source module I-PDU ID (located in the PDU Router configuration) and destination I-PDU IDs (located in the called destination module configurations).c

<span id="page-29-1"></span>**[SWS\_PduR\_00766]** dThe PDU Router module shall convert the I-PDU ID to the destination module(s) for both transmission path and confirmation/indication path.c*[\(SRS\\_-](#page-23-0)*

Example: The Com module transmits an I-PDU to CanIf and LinIf. The PduR\_Com Transmit is called. The PDU Router module will convert the source I-PDU ID (PDU Router module configuration) to one I-PDU ID for LinIf (LinIf module configuration) and one I-PDU ID for CanIf (CanIf module configuration). The PduInfoType value received from the Com module is copied to the CanIf and LinIf modules without

30 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

identifying the I-PDU.

*[\(SRS\\_PduR\\_06003\)](#page-23-0)*

*[PduR\\_06003\)](#page-23-0)*

change.

(only I-PDU ID is shown as parameter):

Example: The LinIf will call PduR\_LinIfTxConfirmation with an I-PDU ID and, dependent of the success of the transmission, with a result E\_OK (successful transmission) or E\_NOT\_OK (not successful transmission). Then the PDU Router module will convert this I-PDU ID and forward the call to Com using Com\_TxConfirmation

<span id="page-30-2"></span>**[SWS\_PduR\_00162]** dThe PDU Router module shall only route I-PDUs according to

**[SWS\_PduR\_00828]** dPduR generator (validation) shall deny configurations where I-

The receive operation of the PDU Router module is always be finalized by an indication (PduR\_<User:Lo>RxIndication or PduR\_<User:LoTp>RxIndication) from a lower layer module (communication interface module or transport protocol module). The indication function is executed by the lower layer either in the context of a cyclic

The source communication interface module indicates a received I-PDU by calling PduR\_<User:Lo>RxIndication. The I-PDU may have multiple destination local

<span id="page-30-3"></span>**[SWS\_PduR\_00164]** dThe PDU Router module shall provide 1:n routing for an I-PDU received from a communication interface module and routed to one or more upper layer

Note: An I-PDU may be received by one or more upper modules in the same time as

<span id="page-30-4"></span>**[SWS\_PduR\_00621]** dWhen the PduR\_<User:Lo>RxIndication is called the PDU Router module shall call <Up>\_RxIndication for each destination upper mod-

<span id="page-30-5"></span>**[SWS\_PduR\_00744]** dIf the I-PDU is received by a local module the PDU Router shall not check the length of the I-PDU, just forward the indication to the upper layer module.c

Since the PDU Router module will not buffer this I-PDU it does not have to reject I-PDU

31 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

with the converted I-PDU ID and the received result.

<span id="page-30-0"></span>**7.1.1 I-PDU Reception to upper module(s)**

<span id="page-30-1"></span>**7.1.1.1 Communication Interface**

ule.c*[\(SRS\\_PduR\\_06012\)](#page-23-1)*

that are longer/shorter than configured.

*[\(SRS\\_PduR\\_06012\)](#page-23-1)*

modules as configured by the routing path.

module(s).c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06030\)](#page-25-1)*

Example: An I-PDU is received on CanIf and forwarded to Com.

gatewayed to one or more communication interfaces, see [7.1.3.](#page-36-0)

the routing paths given in the configuration.c*[\(SRS\\_PduR\\_06003\)](#page-23-0)*

PDUs with different MetaDataTypes are connected by a routing path.c*()*

function after polling a communication driver or in the context of an interrupt.

<span id="page-31-0"></span>**7.1.1.2 Transport Protocol**

module configured by the routing paths.

module.c*[\(SRS\\_PduR\\_06026\)](#page-24-0)*

and routed to the Dcm module.

*[06026\)](#page-24-0)*

*[PduR\\_06104\)](#page-25-2)*

In case of the transport protocol module the PDU Router module is first notified with a start of reception notification when receiving a first frame (FF) or single frame (SF). This call is be forwarded to the related upper layer module by calling <Up>\_StartOf Reception. The payload of each segment (N-PDU) is to be copied in the destination upper layer module by the within subsequent <Lo>\_CopyRxData calls. After reception of the last N-PDU the transport protocol module will indicate the PDU Router module that the complete I-PDU has been received and the PDU Router module will forward this indication to the related upper layer module by calling <Up>\_TpRxIndication.

Reception of I-PDU through Transport Protocol module may have only one upper layer

<span id="page-31-4"></span>**[SWS\_PduR\_00673]** dThe PDU Router module shall provide 1:1 routing for an I-PDU received from a source transport protocol module and routed to one destination upper

Example: A functional addressed request (in a SF) is received from the CanTp module

<span id="page-31-3"></span>**[SWS\_PduR\_00549]** dWhen a source transport protocol module indicates the start of a reception of a PDU that has only upper layer destinations using PduR\_<User:- LoTp>StartOfReception, the PDU Router module shall forward the request to the destination upper layer module by calling <Up>\_StartOfReception.c*[\(SRS\\_PduR\\_-](#page-24-0)*

<span id="page-31-6"></span>**[SWS\_PduR\_00623]** dThe PDU Router shall forward the return value of the <Up>\_

<span id="page-31-1"></span>**[SWS\_PduR\_00428]** dWhen a source transport protocol module requests the PDU Router module to copy the received data using PduR\_<User:LoTp>CopyRx-Data, the PDU Router module shall forward the request to the destination upper layer

<span id="page-31-2"></span>**[SWS\_PduR\_00429]** dWhen a source transport protocol module calls PduR\_<User:- LoTp>RxIndication indicating reception of the complete I-PDU, the PDU Router module shall forward the indication to the destination upper layer module by calling

<span id="page-31-5"></span>**[SWS\_PduR\_00207]** dIf the source transport protocol module reports an error using

PduR\_<User:LoTp>RxIndication, the PDU Router module shall not perform any error handling other than forwarding the indication to the upper layer module.c*[\(SRS\\_-](#page-25-2)*

32 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

StartOfReception to the source transport protocol.c*[\(SRS\\_PduR\\_06104\)](#page-25-2)*

module by calling <Up>\_CopyRxData.c*[\(SRS\\_PduR\\_06026\)](#page-24-0)*

<Up>\_TpRxIndication.c*[\(SRS\\_PduR\\_06026\)](#page-24-0)*

**7.1.1.2.1 Handling I-PDUs with unknown length**

<span id="page-32-0"></span>**7.1.2 I-PDU Transmission from upper module(s)**

Reception with TpSduLength=0.c*()*

Confirmation (transport protocol).

feature as described in section [4.1.1.](#page-17-2)

directly or via trigger transmit.

tion lower layer module.

*[SRS\\_PduR\\_06026\)](#page-24-0)*

<span id="page-32-1"></span>**7.1.2.1 Multicast**

The PduR is able to handling unknown length I-PDUs (i.e. streaming type of data) using the TP API. The definition of unknown length is indicated by TpSduLength=0.

**[SWS\_PduR\_00821]** dIn a local receive situation and PduR\_<User:LoTp> StartOfReception is called with TpSduLength=0, PduR shall call <Up>\_StartOf

The transmit operations of the destination lower layer modules are always asynchronous. This means that a transmission service request returns immediately after the I-PDU has been passed by the PDU Router module to the destination lower layer module. If the PDU Router module is notified by destination lower layer modules via PduR\_<User:Lo>TxConfirmation (communication interface) or PduR\_- <User:LoTp>TxConfirmation (transport protocol) after successful or failed transmission of the I-PDU, the PDU Router module will forward this indication to the upper layer module via <Up>\_TxConfirmation (communication interface) or <Up>\_TpTx

The transmit operation of the PDU Router module is triggered by a PDU transmit request from a source upper layer source module and forwards the request to a destina-

<span id="page-32-2"></span>**[SWS\_PduR\_00629]** dThe I-PDU shall not be buffered in the PDU Router module in case of PDU transmission from a source upper layer module.c*[\(SRS\\_PduR\\_06012,](#page-23-1)*

The multicast feature is separated to an own section since there are issues using this

<span id="page-32-3"></span>**[SWS\_PduR\_00218]** dIf the provided I-PDU ID represents a group of PDUs (multicast transmit request) and at least one of the forwarded transmit requests returns successfully, the function PduR\_<Up>Transmit shall return E\_OK.c*[\(SRS\\_PduR\\_06125\)](#page-27-1)*

Note that communication interfaces returning with E\_OK will transmit their data either

The other transport protocol modules may return E\_NOT\_OK, and therefore these modules will not call the PduR\_<User:LoTp>CopyTxData. Since the source upper layer module has been informed that at least one transmission was successful, at least one

33 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

Further requirements that are directly handled by the PDU Router module:

transport protocol module will call PduR<User:LoTp>CopyTxData.

<span id="page-33-2"></span>**[SWS\_PduR\_00633]** dIf there are more than one lower layer destination modules in a transmission request (1:n, n>1), all of these modules must either be communication interface modules or transport protocol modules. Not a mix of them.c*[\(SRS\\_PduR\\_-](#page-24-1)*

Example: Above requirement means basically that the Com module cannot request a transmission, and then the PDU Router module routes the transmission to CanTp

<span id="page-33-3"></span>**[SWS\_PduR\_00589]** dIn case of a multicast (1:n, n>1), communication interface transmission, the PDU Router shall call the transmit confirmation API of the upper layer module when the last transmit confirmation from a communication interface module which supports transmit confirmation has been received.c*[\(SRS\\_PduR\\_06125,](#page-27-1) [SRS\\_-](#page-26-0)*

Note: The above requirement even works if not all destinations provide Tx confirma-

Implementation note: When the source module requests a transmission and the PduR will make a multicast (1:n, n>1), all the I-PDUs in the request and the multicast will have different I-PDU IDs. Therefore the PduR must remember the I-PDU ID from the

There are three ways that I-PDUs can be transmitted on the communication interface:

1. Direct data provision - where the upper module is calling the PduR\_- <User:Up>Transmit function, the PDU Router module forwards the call to <Lo>\_Transmit and the data is copied by the lower communication interface mod-

2. Trigger transmit provision - where the lower communication interface module requests transmission of an I-PDU by using the PduR\_<User:Lo> TriggerTransmit, and PDU Router module forwards the call to <Up>\_Trigger

3. Where the upper module is calling the PduR\_<User:Up>Transmit function, the PDU Router module forwards the call to <Lo>\_Transmit and the data is not copied by the lower module (communication interface module). The data will later be requested by the lower layer using PduR\_<User:Lo>TriggerTransmit.

The confirmation of the transmission of the I-PDU is the same for the direct and trig-

<span id="page-33-1"></span>**[SWS\_PduR\_00627]** dWhen the communication interface module calls PduR\_- <User:Lo>TxConfirmation the PDU Router shall call <Up>\_TxConfirmation in the upper module and forward the transmission result from the lower to the upper

34 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

transmission request so the transmission can be confirmed correctly.

Transmit and the data is copied by the upper module.

*[06029,](#page-24-1) [SRS\\_PduR\\_06030\)](#page-25-1)*

<span id="page-33-0"></span>**7.1.2.2 Communication Interface**

ger transmit data provision:

layer interface.c*[\(SRS\\_PduR\\_06012\)](#page-23-1)*

ule in the call.

*[PduR\\_06119\)](#page-26-0)*

tions.

module and CanIf module using the same I-PDU.

<span id="page-34-3"></span>**[SWS\_PduR\_00745]** dIf the I-PDU is transmitted by an upper layer module the PDU Router module shall not check the length of the I-PDU.c*[\(SRS\\_PduR\\_06012\)](#page-23-1)*

<span id="page-34-4"></span>**[SWS\_PduR\_00625]** dWhen source upper layer module calls PduR\_<User:Up> Transmit the PDU Router shall call <Lo>\_Transmit for each destination communi-

<span id="page-34-2"></span>**[SWS\_PduR\_00626]** dIf singlecast (1:1) the return value of the <Lo>\_Transmit call shall be forwarded to the source upper layer module.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_-](#page-25-2)*

The upper layer module must be informed if it has to reset the update-bits or not and

<span id="page-34-1"></span>**[SWS\_PduR\_00430]** dThe PDU Router module shall forward a PduR\_<User:Lo> TriggerTransmit request by the communication interface module to the upper module by calling <Up>\_TriggerTransmit.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

<span id="page-34-5"></span>**[SWS\_PduR\_00661]** dThe PDU Router module shall copy the return value from the

For errors occurred using singlecast or multicast over communication interface modules, no specific error handling is done. Errors in return values are forwarded to the

Transmitting I-PDU using transport protocol has two flavors, singlecast and multicast. A singlecast (1:1) transmission consists of one source upper layer module and one destination lower layer transport protocol module. A multicast (1:n, n>1) transmission consists of more than one destination lower layer transport protocol module. The PDU Router module will not check if the transmission request contains a single N-PDU

Initiation of transmission of I-PDU is made by a PduR\_<User:Up>Transmit request by an upper layer source module. The PduR will forward the request to one or more destination lower layer transport protocol modules using <Lo>\_Transmit according to the routing paths. Note that the <Lo>\_Transmit may or may not contain data.

The destination module(s) will request data by calling the PduR\_<User:LoTp>Copy-TxData. Retransmission (if supported by the transport protocol) of data is made by

35 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<Up>\_TriggerTransmit to the lower layer module.c*[\(SRS\\_PduR\\_06104\)](#page-25-2)*

cation interface module.c*[\(SRS\\_PduR\\_06026\)](#page-24-0)*

**7.1.2.2.1 Trigger transmit data provision**

handle the I-PDU counter in a proper way.

**7.1.2.2.2 Error handling**

source upper layer module.

<span id="page-34-0"></span>**7.1.2.3 Transport Protocol**

(SF) or multiple N-PDU (FF, CF, . . . ).

*[PduR\\_06104\)](#page-25-2)*

the RetryInfoType parameter. Finalizing the transmission the destination module(s) calls the PduR\_<User:LoTp>TxConfirmation, which is forwarded to the source

<span id="page-35-2"></span>**[SWS\_PduR\_00634]** dWhen an upper layer module calls the PduR\_<User:Up> Transmit the PDU Router module shall call <LoTp>\_Transmit for each destina-

<span id="page-35-0"></span>**[SWS\_PduR\_00299]** dWhen a destination transport protocol module calls PduR\_- <User:LoTp>CopyTxData the PDU Router module shall call <Up>\_CopyTxData

<span id="page-35-6"></span>**[SWS\_PduR\_00676]** dThe return value from the <Up>\_CopyTxData shall be forwarded to the calling destination lower layer transport protocol module.c*[\(SRS\\_PduR\\_-](#page-25-2)*

<span id="page-35-1"></span>**[SWS\_PduR\_00301]** dIn case of singlecast the PDU Router module shall forward the confirmation PduR\_<User:LoTp>TxConfirmation from the lower layer transport protocol module to upper layer module using <Up>\_TpTxConfirmation.c*[\(SRS\\_-](#page-24-0)*

<span id="page-35-5"></span>**[SWS\_PduR\_00432]** dIn case of singlecast and after calling <Lo>\_Transmit then the PDU Router module shall return with the same return value to the calling PduR\_-

This subsection contains specific requirements for the multicast transmission of I-PDU

Since the 1:n, n>1 routing is made in the PDU Router module the PDU Router module must request the same data several times from the source upper layer module. Also

As the upper layer shall copy the same data several times, the PDU Router will use the RetryInfoPtr [\[7\]](#page-16-9) in order to query the same data several times. The RetryInfo

<span id="page-35-3"></span>**[SWS\_PduR\_00631]** dFor each position in the transmission, the request of PduR\_- <User:LoTp>CopyTxData of the first destination lower layer module shall be for-

<span id="page-35-4"></span>**[SWS\_PduR\_00632]** dAll following calls of PduR\_<User:LoTp>CopyTxData requests shall be forwarded with TP\_DATARETRY to allow the same data to be copied.c

36 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

warded with TpDataState set to TP\_CONFPENDING.c*[\(SRS\\_PduR\\_06029\)](#page-24-1)*

the confirmation of the multicast must be handled specifically.

Ptr contains a state type called TpDataState .

<User:Up>Transmit from source upper layer module.c*[\(SRS\\_PduR\\_06104\)](#page-25-2)*

The transmission of multicast multi-frames is described in chapter [7.1.2.3.1.](#page-35-7)

tion transport protocol module.c*[\(SRS\\_PduR\\_06026\)](#page-24-0)*

in the source upper layer module.c*[\(SRS\\_PduR\\_06026\)](#page-24-0)*

upper layer module.

*[06104\)](#page-25-2)*

*[PduR\\_06026\)](#page-24-0)*

<span id="page-35-7"></span>**7.1.2.3.1 Multicast transmission**

using transport protocol modules.

*[\(SRS\\_PduR\\_06029\)](#page-24-1)*

<span id="page-36-2"></span>**[SWS\_PduR\_00812]** dAfter all transport protocols have received their data the PDU Router module may confirm the data to the upper layer module.c*[\(SRS\\_PduR\\_-](#page-24-1)*

<span id="page-36-1"></span>**[SWS\_PduR\_00765]** dIn case of multi cast transmission, the PDU Router module shall call the upper layer module using <Up>\_TpTxConfirmation after receiving the last PduR\_<User:LoTp>TxConfirmation from the lower layer transport protocol modules. The result parameter shall be E\_OK if at least one PduR\_<User:LoTp>Tx-

The PDU Router module will not take specific actions on errors occurred, the errors will be forwarded to the source upper layer module. Appropriate error handling is in the

The PduR is able to handling unknown length I-PDUs (i.e. streaming type of data) using the TP API. The definition of unknown length is indicated by TpSduLength=0.

**[SWS\_PduR\_00822]** dIn a local transmit situation and PduR\_<User:Up>Transmit is called with PduInfoType.SduLength=0 and I-PDU is routed to a TP-module, the PduR shall call <LoTp>\_Transmit with PduInfoType.SduLength=0 to all destina-

The PDU Router module supports gatewaying of I-PDUs from one source bus to one or more destination busses. The difference from a transmission and reception from/to a local module is that the PDU Router module must be a receiver and transmitter at

The gateway requirements are deliberately separated to allow an efficient implementation of the PDU Router module in case gatewaying is not needed. In case the PDU Router module allows gatewaying of I-PDUs, these requirements are seen as

• I-PDUs may be gatewayed from a source communication interface module to one (1:1) or more destination communication interface modules (1:n I-PDU gateway)

an I-PDU in configurable depth (i.e. FIFO if more than one I-PDU).

37 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**–** For each destination the PDU Router module may buffer each destination of

the same time, and in some cases also provides buffering for the I-PDU.

Following list gives an overview of the features of the I-PDU gateway:

Confirmation reported E\_OK.c*[\(SRS\\_PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06125\)](#page-27-1)*

*[06029\)](#page-24-1)*

**7.1.2.3.2 Error handling**

tion TP modules.c*()*

<span id="page-36-0"></span>**7.1.3 I-PDU Gateway**

responsibility of the upper layer module.

**7.1.2.3.3 Handling I-PDUs with unknown length**

additional and not replacing previous requirements.

**–** An I-PDU may be received by an upper layer module in the same time as

**–** Both Single Frames and Multi Frames may be gatewayed to more than one

**–** I-PDU transported in multiple N-PDUs may be routed to one destination in a "on-the-fly gatewaying" manner, meaning that complete I-PDU does not need to be received before starting transmission on the destination TP

**–** I-PDU transported in multiple N-PDUs may be gatewayed to another TP

**–** I-PDUs transported using TP module may be FIFO buffered. This applies to

• I-PDUs can only be gatewayed between communication interface modules or TP modules, not a mix of them. For example an I-PDU cannot be received from CanIf

This means the PDU Router module shall forward an I-PDU received from one lower layer module (source network) to lower layer modules (destination networks) identified

Note that in this section "Src" and "Dst" are used for the configurable APIs. This is

<span id="page-37-0"></span>**[SWS\_PduR\_00638]** dAn I-PDU may only be gatewayed between communication in-

**[SWS\_PduR\_00826]** dIf using n:1 gatewaying the PduR shall ensure that the se-

**[SWS\_PduR\_00827]** dIt shall be possible to forward I-PDUs in a n:1 fashion. Only one source shall be enabled at one time, using the [PduR\\_EnableRouting](#page-62-7) and [PduR\\_-](#page-62-8) [DisableRouting](#page-62-8) respectively. [PduRIsEnabledAtInit](#page-106-0) shall be used to ensure this

**[SWS\_PduR\_00829]** dIn a gateway situation, Meta Data is contained and buffering is

38 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

just to be clear which call belongs to the source module and destination module.

**[SWS\_PduR\_00825]** dIt shall be possible to gateway I-PDUs in a n:1 fashion.c*()*

terfaces or TPs, not a mix of them.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06026\)](#page-24-0)*

Note: Combined forwarding and gatewaying in n:1 fashion is not supported.

needed, the PduR shall in addition to the I-PDU also buffer the Meta Data.c*()*

Example: An I-PDU received from FrIf may not be gatewayed to CanTp.

quence of incoming I-PDUs is preserved on the destination.c*()*

• I-PDUs transported using TP may be gatewayed to one or more destination TP

gatewayed to n destination communication interface(s).

destination TP module or local module (e.g. Dcm).

module or received by a local module, not both.

both Single Frame and Multi Frame I-PDUs.

modules, with following scope:

module

and gatewayed to LinTp.

by the provided I-PDU ID.

condition at startup.c*()*

<span id="page-38-0"></span>**7.1.3.1 Communication interface modules**

generation by PDU Router).c*[\(SRS\\_PduR\\_06012\)](#page-23-1)*

*[06032\)](#page-25-3)*

*[\(SRS\\_PduR\\_06032\)](#page-25-3)*

out a preceding <DstLo>\_Transmit call.

An I-PDU can be configured to be received on one communication interface module and gatewayed to n communication interface modules including local module(s), i.e. 1:n gatewaying. For gatewaying it is also possible to configure a FIFO for each desti-

<span id="page-38-1"></span>**[SWS\_PduR\_00436]** dThe PDU Router module shall support routing of I-PDUs between a source communication interface module and one or more destination communication interface modules (1:n gatewaying).c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06030\)](#page-25-1)*

<span id="page-38-2"></span>**[SWS\_PduR\_00437]** dThe PDU Router module shall support routing of I-PDUs between communication interface modules with immediate transmission (without rate

Routing of I-PDUs between communication interface modules with different period or rate (rate conversion) is not supported, this can be done via the Com module using

There are two flavors of gatewaying an I-PDU depending on the the destination inter-

<span id="page-38-3"></span>• **[SWS\_PduR\_00303]** dDirect data provision: The [PduRDestPduDat](#page-113-0)[aProvision](#page-113-0) of the destination I-PDU is configured to [PDUR\\_DIRECT](#page-113-1). When <DstLo>\_Transmit is called the <DstLo> module copies the data and the PDU Router does not buffer the transmitted I-PDU any longer.c*[\(SRS\\_PduR\\_-](#page-25-3)*

<span id="page-38-4"></span>• **[SWS\_PduR\_00306]** dTrigger transmit data provision: The [PduR-](#page-113-0)[DestPduDataProvision](#page-113-0) of the destination I-PDU is configured to [PDUR\\_-](#page-113-2) [TRIGGERTRANSMIT](#page-113-2). When <DstLo>\_Transmit is called the <DstLo> module does not copy the data and the PDU Router module shall buffer the I-PDU and wait for the PduR\_<DstLo>TriggerTransmit call from the <DstLo> module.c

<span id="page-38-6"></span>**[SWS\_PduR\_00809]** dIn case of last-is-best buffering (see [PduRQueueDepth](#page-110-0)) the PduRouter shall buffer the latest I-PDU in case of a

The reason why it must be stored for trigger transmit data provision is that the destination communication interface may transmit the I-PDU according to a schedule. Then the communication interface will call the PduR\_<DstLo>TriggerTransmit with-

<span id="page-38-5"></span>**[SWS\_PduR\_00662]** dIn case usage of a FIFO-Buffer (see [PduRQueueDepth](#page-110-0)) if the destination communication interface module is requesting the I-PDU buffer using PduR\_<DstLo>TriggerTransmit and the FIFO is empty the return value E\_NOT\_

Note that for a gateway of an I-PDU the PduR\_<Lo>TxConfirmation is not interest-

39 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

signal gateway. In this case the I-PDU has to be routed to the Com module.

face module. The used flavor is controlled by the configuration:

trigger transmit data provision.c*[\(SRS\\_PduR\\_06032\)](#page-25-3)*

OK shall be used.c*[\(SRS\\_PduR\\_06032,](#page-25-3) [SRS\\_PduR\\_06105\)](#page-26-1)*

ing (except for FIFO of a direct data provision PDU).

nation communication interface module (not local module however).

<span id="page-39-1"></span>**[SWS\_PduR\_00640]** dIf the destination communication interface module confirms the (successful or failed) transmission of the I-PDU using PduR\_<DstLo>TxConfirmation and destination is not a direct data provision Pdu with FIFO buffer the PDU Router module shall not do anything.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032,](#page-25-3)*

It is possible that an I-PDU that will be gatewayed will have different lengths. Therefore:

<span id="page-39-0"></span>**[SWS\_PduR\_00783]** dIn case the I-PDU is gatewayed without buffering in the PDU Router, the PDU Router shall forward the length of the I-PDU up to the small-

• the configured data length of the destination I-PDU (PduLenght of [PduRDest-](#page-112-1)

<span id="page-39-2"></span>**[SWS\_PduR\_00746]** dIn case the I-PDU is buffered in the PDU Router module: The PDU Router module shall copy the data of the I-PDU up to smallest of the following

• the configured maximum PduLength in the buffer [PduRPduMaxLength](#page-118-1). In this

Note: [\[SWS\\_PduR\\_00746\]](#page-39-2) gives the user the possibility to avoid buffer over run when PduR\_<Lo>TriggerTransmit is called. The user needs to configure [PduRPdu-](#page-118-1)

<span id="page-39-3"></span>**[SWS\_PduR\_00784]** dWhen the I-PDU is transmitted (direct data provision) from the PduR buffer to the destination module the PduR shall pass the number of bytes which was copied to the buffer as SduLength.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_-](#page-25-3)*

<span id="page-39-4"></span>**[SWS\_PduR\_00819]** dWhen the I-PDU is copied (trigger transmit data provision) from the PduR buffer to the destination module the PduR shall check the lower layer's buffer size provided as SduLength. In case the buffer is too small for the stored PDU data, the PduR shall return E\_NOT\_OK and not process the Trigger

Note: Not processing the TriggerTransmit call as defined in [\[SWS\\_PduR\\_00819\]](#page-39-4)

40 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

• the received data length (PduLength of received I-PDU)

• the received data length (PduLength of received I-PDU)

case the rest of the received I-PDU shall be dropped.

[MaxLength](#page-118-1) not greater then the length of the destination I-PDU.

does mean that the PDU shall not be removed from the PduR buffer.

*[SRS\\_PduR\\_06105\)](#page-26-1)*

est value:

values:

[Pdu](#page-112-1)

*[PduR\\_06032\)](#page-25-3)*

Transmit call any further.c*()*

c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

**7.1.3.1.1 Error handling**

<span id="page-40-0"></span>**7.1.3.2 Transport Protocol**

and on-the-fly gatewaying:

Transmit.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06105\)](#page-26-1)*

[PduRTpThreshold](#page-110-1) are received before transmission.

The PDU Router module shall not perform any error handling for an I-PDU instance if an interface module rejects a transmit request which belongs to a gateway operation.

<span id="page-40-1"></span>**[SWS\_PduR\_00256]** dThe PDU Router module shall not retry transmission if the destination communication interface module returns E\_NOT\_OK after calling <DstLo>\_

Here the destination returned E\_NOT\_OK for some reason, will also report this error.

Gatewaying I-PDU from a source transport protocol to one or more destination transport protocol module may either be gatewayed direct as a complete I-PDU (complete set of N-PDUs building up the I-PDU is received before transmitted) or as fragmented I-PDU (on-the-fly gatewaying) where a configured number of bytes

In general the PDU Router will gateway the payload only, and will not be aware of transport protocol details such as SF, FF, CF, PCI etc. But the PduR shall also support gatewaying of I-PDUs with MetaData, configured using the MetaDataType of the global PDU. This type of I-PDUs requires no special treatment during interface routing or forwarding, but for TP routing, the additional information has to be forwarded separately. The following requirement is relevant both for direct gatewaying

<span id="page-40-2"></span>**[SWS\_PduR\_00794]** dThe MetaData of I-PDUs provided by PduR\_<SrcLoTp>StartOfReception shall be stored and provided with the

On a transport protocol module an I-PDU can be transported in multiple N-PDUs (FF and CFs) or in a single N-PDU (SF). One use-case is that an I-PDU transported in multiple N-PDUs is not multicast (i.e. physical addressing) and in single N-PDU may be multicast (i.e. functional addressing). Another use-case is multicast of a Multi Frame

For example: A SF received on CAN and shall be transmitted on two LIN busses. The received SF can carry up to data 6 bytes but a SF on LIN only up to data 5 bytes. Therefore the SF on CAN is limited to data 5 bytes if gatewayed to the two LIN busses.

Note that an I-PDU transported over transport protocol modules may also be gatewayed frame by frame directly through the communication interfaces (i.e. by gatewaying the N-PDUs directly). This requires no special treatment here of the PDU Router module and can be handled by gatewaying through communication interface modules, see [7.1.3.1.](#page-38-0) However, this requires that the source and destination busses have exactly

41 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

I-PDU to <DstLoTp>\_Transmit.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

message to a local receiver and to multiple gateway destinations.

same packing of N-PDUs (e.g. from CAN to CAN).

The PDU Router module cannot do anything else than discarding the I-PDU.

**7.1.3.2.1 Buffer allocation**

allocation strategies.

The PduR uses two different buffers for gatewaying of transport protocol PDUs: The pool of large TP buffers configured via [PduRRoutingPaths](#page-107-1) and the dedicated buffers configured via [PduRDestTxBufferRef](#page-111-0). The dedicated buffers are used for single frame routing and must be large enough to contain the largest possible single frame of the involved bus systems. The large [PduRTxBuffer](#page-118-2)s are used for Multi Frame routing, and must be large enough to contain one block of TP data in case of on-the-fly gatewaying, and for the complete PDU in case of direct gatewaying. The main reason for having dedicated buffers for single frames is that functional diagnostic requests and especially OBD request have a very high priority and must not be delayed by buffer

<span id="page-41-3"></span>**[SWS\_PduR\_00797]** dIf a gatewayed TP PDU reception is indicated via PduR\_<SrcLoTp>StartOfReceptionand the total SDU size reported by the parameter TpSduLength is not larger than the configured [PduRPduMaxLength](#page-118-1) of the dedicated buffer referenced by [PduRDestTxBufferRef](#page-111-0) the PduR shall use the dedi-

<span id="page-41-4"></span>**[SWS\_PduR\_00798]** dIf a gatewayed TP PDU reception is indicated via PduR\_<SrcLoTp>StartOfReceptionand the total SDU size reported by the parameter TpSduLength is larger than the configured [PduRPduMaxLength](#page-118-1) of the dedicated buffer, the PduR shall dynamically allocate a buffer from the [PduRTxBuffer](#page-118-2).c

<span id="page-41-5"></span>**[SWS\_PduR\_00799]** dIf no buffer could be allocated during a call of PduR\_<SrcLoTp>StartOfReceptionfor the reception of a gatewayed TP PDU, the PduR shall immediately stop further processing of this I-PDU and return BUFREQ\_E\_

**[SWS\_PduR\_00818]** dFor TP gateway scenario, the availableDataPtr of the PduR\_<LoTp>CopyTxData indicates the remaining number of bytes that are available

<span id="page-41-0"></span>**[SWS\_PduR\_00551]** dThe <DstLoTp>\_Transmit shall be called on each destination transport protocol module within the PduR\_<SrcLoTp>TpRxIndication, if re-

<span id="page-41-1"></span>**[SWS\_PduR\_00697]** dFor Single Frame transmission, if PduR\_<DstLoTp>CopyTx Data is called with TpDataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. If not enough data is avilalble, the PDU Router shall return BUFREQ\_E\_BUSY

<span id="page-41-2"></span>**[SWS\_PduR\_00705]** dFor Single Frame transmission, if PduR\_<DstLoTp>CopyTx Data is called with TpDataState TP\_DATARETRY, the PDU Router shall set back

42 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

sult is E\_OK.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06124\)](#page-27-2)*

without copying any data.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

OVFL.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124,](#page-27-2) [SRS\\_PduR\\_06105\)](#page-26-1)*

cated buffer.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

in the PduR's (gateway) TP buffer.c*()*

**7.1.3.2.2 Direct gatewaying**

the current position by Tx TpData Cnt bytes and copy SduLength bytes of data. If the PDU Router cannot set back the position as requested, it shall return BUFREQ\_E\_ NOT\_OK without changing the current position or copying any data. If, after resetting the current position, not enough data is available for copying, the PDU Router shall return BUFREQ\_E\_BUSY without copying any data.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124,](#page-27-2)*

<span id="page-42-3"></span>**[SWS\_PduR\_00813]** dFor Multi Frame transmission, if PduR\_<DstLoTp>CopyTx Data is called with TpDataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. Only the call from the last destination module shall increase the buffer position.c

<span id="page-42-4"></span>**[SWS\_PduR\_00814]** dIf not enough data is availalble or not all other destination transport protocoll modules have called PduR\_<DstLoTp>CopyTxData for the previous frame, the PDU Router shall return BUFREQ\_E\_BUSY without copying any data.c

<span id="page-42-5"></span>**[SWS\_PduR\_00815]** dFor Multi Frame transmission, if PduR\_<DstLoTp>CopyTx Data is called with TpDataState TP\_DATARETRY, the PDU Router shall return BUFREQ\_E\_NOT\_OK without copying any data.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_-](#page-27-2)*

If the I-PDU is gatewayed (direct Transport Protocol gateway) to one or more destination transport protocol modules, this I-PDU may be also received by a local upper layer

Implementations may choose to report (via DET) whenever the upper layer reception was not successful. The gatewaying to lower layers should not be aborted in this case.

<span id="page-42-0"></span>**[SWS\_PduR\_00789]** dIn case of gatewaying, when a successful RxIndication is received by PduR from the lower layer, the module shall initiate a reception session for a configured upper layer destination: <UpTp>\_StartOfReception, <UpTp>\_CopyRx Data, and <UpTp>\_RxIndication will be called in this order.c*[\(SRS\\_PduR\\_06026,](#page-24-0)*

<span id="page-42-1"></span>**[SWS\_PduR\_00790]** dWhen an error is returned by <UpTp>\_StartOfReception for a multicast TP gatewaying with configured local destination, the PduR shall stop the upper layer reception without further interaction with the upper layerc*[\(SRS\\_PduR\\_-](#page-24-0)*

<span id="page-42-2"></span>**[SWS\_PduR\_00791]** dWhen <UpTp>\_StartOfReception returns BUFREQ\_OK, but the available buffer is too small to receive the whole message, the PduR shall call <UpTp>\_RxIndication with result = E\_NOT\_OK.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_-](#page-24-1)*

43 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

The reception to the upper layers part of direct gatewaying is specified below:

*[SRS\\_PduR\\_06105\)](#page-26-1)*

*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

**7.1.3.2.3 Forwarding to upper layers**

*[06026,](#page-24-0) [SRS\\_PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06105\)](#page-26-1)*

*[PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06105\)](#page-26-1)*

*[06124,](#page-27-2) [SRS\\_PduR\\_06105\)](#page-26-1)*

module.

*[SRS\\_PduR\\_06029\)](#page-24-1)*

<span id="page-43-6"></span>**[SWS\_PduR\_00792]** dWhen <UpTp>\_CopyRxData returns an error, the PduR shall call <UpTp>\_RxIndication with result = E\_NOT\_OK.c*[\(SRS\\_PduR\\_06026,](#page-24-0)*

In on-the-fly gatewaying the PDU Router module will start transmission to the destination transport protocol module when a specific threshold [PduRTpThreshold](#page-110-1)

<span id="page-43-5"></span>**[SWS\_PduR\_00708]** dUsing on-the-fly gatewaying only one destination trans-

<span id="page-43-1"></span>**[SWS\_PduR\_00317]** dThe PDU Router module shall start the TP transmission on the destination bus by calling <DstLoTp>\_Transmit as soon as the [PduRTpThresh](#page-110-1)[old](#page-110-1) has been reached for the specific destination.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_-](#page-27-2)*

<span id="page-43-7"></span>**[SWS\_PduR\_00811]** dIf a TP transmission is started via PduR\_<SrcLo>StartOf Reception, the PDU Router module shall directly call <DstLoTp>\_Transmit if

If on-the-fly gatewaying is used the PDU Router shall not support retransmis-

<span id="page-43-0"></span>**[SWS\_PduR\_00808]** dThe PDU Router module shall start the TP transmission on the destination bus by calling <DstLoTp>\_Transmit if result value is E\_OK in thePduR\_<SrcLoTp>RxIndication even if the [PduRTpThreshold](#page-110-1) was not

<span id="page-43-4"></span>**[SWS\_PduR\_00707]** dIf PduR\_<DstLoTp>CopyTxData is called with TpDataState TP\_DATACONF or if the RetryInfoType pointer is NULL, the PDU Router shall copy

Following requirements applies to both direct gatewaying and on-the-fly gate-

<span id="page-43-3"></span>**[SWS\_PduR\_00696]** dIf PduR\_<DstLoTp>CopyTxData is called and state is TP\_ DATACONF then the PDU Router may free the already copied data.c*[\(SRS\\_PduR\\_-](#page-24-0)*

<span id="page-43-2"></span>**[SWS\_PduR\_00637]** dWhen the PDU Router module receives the PduR\_<DstLo Tp>TxConfirmation, the PDU Router shall free the I-PDU buffer for this destina-

44 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

reached.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

SduLength bytes of data.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

port protocol module is allowed.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

*[SRS\\_PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06105\)](#page-26-1)*

[PduRTpThreshold](#page-110-1) = 0.c*[\(SRS\\_PduR\\_06124\)](#page-27-2)*

sion of already transmitted data:

**7.1.3.2.5 Common requirements**

tion.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

*[06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

**7.1.3.2.4 Gatewaying on-the-fly**

is reached.

*[06124\)](#page-27-2)*

waying.

<span id="page-44-2"></span>**[SWS\_PduR\_00740]** dIf the transport protocol module calls PduR\_<LoTp>CopyTx Data or PduR\_<LoTp>CopyRxData with length zero (PduInfoType.SduLength = 0) the PDU Router module shall return the size of the current available buffer or the

Error handling for I-PDUs gatewayed using transport protocol modules is simple, the PDU Router module will not do anything and rely that the transport protocol modules

<span id="page-44-0"></span>**[SWS\_PduR\_00687]** dIf on-the-fly gatewaying is used and PduR\_<SrcLo Tp>CopyRxData is called and the provided data cannot be stored in the buffer, then BUFREQ\_E\_NOT\_OK shall be returned and the execution of the I-PDU gateway shall be

<span id="page-44-1"></span>**[SWS\_PduR\_00689]** dIf the result value is not E\_OK in the PduR\_<SrcLoTp>Rx Indication, the PDU Router shall immediately stop further processing of the I-PDU.c

Note:The PDU Router shall not expect a PduR\_<SrcLoTp>RxIndication after PduR\_<SrcLoTp>StartOfRecpetion failed. The PDU Router shall not expect a

**[SWS\_PduR\_00803]** dIn case of gatewaying between TPs, when one destination fails (Transmit returns E\_NOT\_OK or TpTxConfirmation is called with an error), the other

**[SWS\_PduR\_00804]** dIn case of gatewaying between TPs, when all destinations fail, the reception side shall be stopped by returning BUFREQ\_E\_NOT\_OK for the current

The PduR is able to handling unknown length I-PDUs (i.e. streaming type of data) using the TP API. The definition of unknown length is indicated by TpSduLength=0.

**[SWS\_PduR\_00823]** dIn a gateway situation and PduR\_<SrcLoTp>StartOfReception is called with TpSduLength=0 only

45 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

stopped.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124,](#page-27-2) [SRS\\_PduR\\_06105\)](#page-26-1)*

PduR\_<DstLoTp>TxConfirmation after <LoTp>\_Transmit failed.

*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124,](#page-27-2) [SRS\\_PduR\\_06105\)](#page-26-1)*

current available data respectively.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06124\)](#page-27-2)*

**7.1.3.2.6 Error handling**

destinations shall continue.c*()*

call of CopyRxData or StartOfReception.c*()*

on-the-fly gatewaying is supported.c*()*

**7.1.3.2.7 Handling I-PDUs with unknown length**

handles the communication errors properly.

It is possible to Gateway an I-PDU using a FIFO queued behavior from one source to multiple destination lower layer modules. FIFO queues can be used for Communication

<span id="page-45-4"></span>**[SWS\_PduR\_00785]** dIf [PduRQueueDepth](#page-110-0) is configured to a value greater then 1 the Tx Pdu buffer shall have a first in - first out (FIFO) behavior.c*[\(SRS\\_PduR\\_06012,](#page-23-1)*

In the following chapter the term "FIFO" or "FIFO queue" is used as a synomym for the

The FIFO has states and these states may change when calling various PduR API's called from different contexes. E.g. a PduR\_<SrcLo>RxIndication call could be interrupted by a PduR\_<DstLo>TxConfirmation call. Thus there is a need to protect

If a FIFO is used in case of direct data provision the destination I-PDU must be configured to call the PduR\_<DstLo/DstLoTp>TxConfirmation, see [PduR-](#page-114-0)

<span id="page-45-1"></span>**[SWS\_PduR\_00307]** dIt shall be possible to configure a FIFO for each destination

<span id="page-45-7"></span>**[SWS\_PduR\_00793]** dIf direct data provision is used with a FIFO: The PduR shall enqueue new data in the FIFO when PduR\_<SrcLo/SrcLoTp>RxIndication is called and the last transmission of the same PDU has not yet been confirmed via PduR\_< DstLo/DstLoTp >TxConfirmation.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_-](#page-25-3)*

<span id="page-45-2"></span>**[SWS\_PduR\_00665]** dIf direct data provision is used with a FIFO: When PduR\_<SrcLo/SrcLoTp>RxIndication is called and the FIFO queue is empty and no confirmation is outstanding for the same PDU, <DstLo/DstLoTp>\_Transmit shall be called directly. The FIFO stays empty.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_-](#page-25-3)*

<span id="page-45-5"></span>**[SWS\_PduR\_00786]** dWhen PduR\_<SrcLo/SrcLo>RxIndication is called and the FIFO queue is empty in case of trigger transmit data provision the received I-PDU shall be copied to the FIFO and <DstLo/DstLoTp >\_Transmit shall

<span id="page-45-6"></span>**[SWS\_PduR\_00787]** dWhen PduR\_<SrcLo/SrcLoTp>RxIndication is called and the FIFO queue is not empty then the received I-PDU shall be copied as latest entry.c

<span id="page-45-3"></span>**[SWS\_PduR\_00667]** dWhen PduR\_<DstLo/DstLoTp>TxConfirmation is called and the FIFO queue is not empty in case of direct data provision <DstLo/Dst LoTp>\_Transmit shall be called with the oldest I-PDU of the FIFO. The transmitted

46 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

I-PDU shall be removed afterwards.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

Interfaces and Transport Protocols (even with multi N-PDU messages)

<span id="page-45-0"></span>**7.1.3.3 FIFO**

*[SRS\\_PduR\\_06032\)](#page-25-3)*

those concurrent calls.

*[06032\)](#page-25-3)*

*[06032\)](#page-25-3)*

Tx I-PDU buffer of the PduR.

[TransmissionConfirmation](#page-114-0).

I-PDU.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

be called.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

**7.1.3.3.1 Communication Interface**

sporadic frames is not supported.

**7.1.3.3.2 Transport Protocol**

tion is called) I-PDU is received.c*()*

when the [PduRTpThreshold](#page-110-1) is reached.c*()*

tion in case of 1:n).c*()*

if FIFO is not empty.c*()*

sage is first ion the FIFO).c*()*

**7.1.3.3.3 Error handling**

<span id="page-46-0"></span>**[SWS\_PduR\_00666]** dWhen PduR\_<DstLo>TriggerTransmit is called and will return E\_OK according to [\[SWS\\_PduR\\_00819\]](#page-39-4), the oldest FIFO entry shall be copied and then removed. If afterwards the FIFO queue is not empty <DstLo>\_Transmit shall be called with the oldest I-PDU of the FIFO.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

Note: In case of the destination module is FrIf the FrIfCounterLimit of the Pdu needs to be configured > 1 because the new transmit will be called before the counter is decremented. For LinIf there is no such a constraint, however FIFO queue routing to

**[SWS\_PduR\_00830]** dWhen PduR\_<SrcLoTp>StartOfReception and FIFO is enabled, the PduR shall reserve enough buffers from [PduRTxBuffer](#page-118-2) (for each destina-

**[SWS\_PduR\_00831]** dThe PduR shall start transmission on destination Transport Protocol when either [PduRTpThreshold](#page-110-1) or complete (PduR\_<DstLoTp>RxIndica-

**[SWS\_PduR\_00832]** dIf another PduR\_<SrcLoTp>StartOfReception for same

**[SWS\_PduR\_00833]** dWhen PduR\_<DstLoTp>TxConfirmation is received from destination transport protocol module, the PduR shall start transmission of next I-PDU

**[SWS\_PduR\_00834]** dIt shall be allowed to use on-the-fly gatewaying on gatewaying. If FIFO queue is empty then PduR can call <DstLoTp>\_Transmit each time

**[SWS\_PduR\_00835]** dIf FIFO queue is already containing at least one entry the received message shall be stored in the FIFO, and <DstLoTp>\_Transmit shall be called as soon as this FIFO queue entry is due for transmission (i.e. when this mes-

Note: The effect of on-the-fly gatewaying using FIFO is that it will be a faster way to gateway the TP messages. Obviously if the FIFO is not empty then the received message the message must be stored and not to be forwarded to the desintation TP.

<span id="page-46-1"></span>**[SWS\_PduR\_00788]** dIf <DstLo>\_Transmit(), called with an I-PDU from the FIFO buffer, returns E\_NOT\_OK the I-PDU shall be removed from the FIFO and the next FIFO

47 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

entry shall be transmitted, if available.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06105\)](#page-26-1)*

routing path(s) is called, then PduR shall store the I-PDU in a FIFO.c*()*

<span id="page-47-4"></span>**[SWS\_PduR\_00807]** dWhen <DstLo>\_Transmit() returns E\_NOT\_OK for a routing path using a FIFO, the PDU Router shall report [PduR.PDUR\\_E\\_PDU\\_INSTANCES\\_-](#page-54-7)

**[SWS\_PduR\_00806]** dWhen one destination fails (Transmit returns E\_NOT\_OK), the

<span id="page-47-1"></span>**[SWS\_PduR\_00255]** dIf the FIFO is full and a new PduR\_<SrcLo>RxIndication is

Note: That means in case of [PduRQueueDepth](#page-110-0) is configured to 1 and the [PduR-](#page-113-0)[DestPduDataProvision](#page-113-0) is configured to [PDUR\\_TRIGGERTRANSMIT](#page-113-2) the new I-Pdu will be always copied within the next PduR\_<Lo>TriggerTransmit call. That is a "

<span id="page-47-3"></span>**[SWS\_PduR\_00670]** dIf the FIFO is flushed the PDU Router shall report [PduR.-](#page-54-7) [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-54-7) to the DET module.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_-](#page-25-3)*

<span id="page-47-2"></span>**[SWS\_PduR\_00669]** dIf the FIFO is flushed the new I-PDU delivered by the PduR\_<SrcLo>RxIndication shall be handled as if the FIFO is empty.c*[\(SRS\\_-](#page-23-1)*

An upper layer module may request cancellation of an I-PDU (transported by communication interface module or transport protocol module). The PDU Router module will forward the request to either one destination module (singlecast) or multiple destination

The PduR\_<Up>CancelTransmit is used to cancel communication interface I-PDU

The cancel transmission is optional and enabled in the configuration per module, see

In case of forwarding, an upper layer module requests cancellation of an I-PDU, and the PDU Router will forward the request to one or more destination modules according

In case of gatewaying, PDU Router can optionally cancel the transmission when a connection is stopped based on e.g. after a negative return value or a negative

Note: This may happen e.g. during TP on-the-fly gatewaying or disabling a

48 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_<SrcLoTp>RxIndication from the source side of the routing path.

and to cancel transport protocol I-PDUs in the case of forwarding.

[PduRCancelTransmit](#page-96-0) configuration parameter.

The new I-PDU that causes the FIFO flush will be served and not discarded.

called, the FIFO shall be flushedc*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

[LOST](#page-54-7) to the DET module.c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06105\)](#page-26-1)*

other destinations shall continue.c*()*

last-is-best buffering" behaviour.

*[PduR\\_06032,](#page-25-3) [SRS\\_PduR\\_06106\)](#page-26-2)*

*[PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032\)](#page-25-3)*

<span id="page-47-0"></span>**7.2 Cancel transmission**

modules (multicast).

to the routing path.

routing path group.

<span id="page-48-5"></span>**[SWS\_PduR\_00710]** dIf the routing path for the requested I-PDU is disabled, then PduR\_<Up>CancelTransmit shall return E\_NOT\_OK directly without any further ac-

Following requirements describes the behavior in the PDU Router module when the

PduR\_<Up>CancelTransmit and Single destination: The PDU Router module shall call the <Lo>\_CancelTransmit for the destination module of the I-PDU.c*[\(SRS\\_-](#page-27-3)*

PduR\_<Up>CancelTransmit and Multiple destinations: The PDU Router module shall call the <Lo>\_CancelTransmit for each destination module of the I-PDU.c

PduR\_<Up>CancelTransmit and Single destination: The PDU Router module shall call the <LoTp>\_CancelTransmit for the destination module of the I-PDU.c*[\(SRS\\_-](#page-27-3)*

PduR\_<Up>CancelTransmit and Multiple destinations: The PDU Router module shall call the <LoTp>\_CancelTransmit for each destination module of the I-PDU.c

Following requirements describes the behavior in the PDU Router module when the return value of <Lo>\_CancelTransmit or <LoTp>\_CancelTransmit is received:

<span id="page-48-4"></span>**[SWS\_PduR\_00700]** dFor a Single destination the PDU Router module shall return same return value to the calling upper layer module.c*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_-](#page-25-2)*

<span id="page-48-1"></span>**[SWS\_PduR\_00701]** dFor Multi destination, E\_OK shall be returned to the calling upper layer if all destination modules return E\_OK. Otherwise, E\_NOT\_OK shall be returned.c*[\(SRS\\_PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06030,](#page-25-1) [SRS\\_PduR\\_06125,](#page-27-1) [SRS\\_PduR\\_-](#page-27-3)*

An upper layer module may request cancellation of an I-PDU transported on transport protocol module(s). The PDU Router module will get a request through the PduR\_<Up>CancelReceive. The confirmation of the cancellation request is made through the return value of <LoTp>\_CancelReceive that is forwarded to the upper

49 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

layer module as return value of PduR\_<Up>CancelReceive.

tion.c*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_PduR\\_06120\)](#page-26-3)*

<span id="page-48-6"></span>**[SWS\_PduR\_00721]** dCommunication interface module

<span id="page-48-3"></span>**[SWS\_PduR\_00723]** dCommunication interface module

PduR\_<Up>CancelTransmit is called:

*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_PduR\\_06030\)](#page-25-1)*

*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_PduR\\_06029\)](#page-24-1)*

<span id="page-48-7"></span>**[SWS\_PduR\_00722]** dTransport protocol module

<span id="page-48-2"></span>**[SWS\_PduR\_00724]** dTransport protocol module

*[PduR\\_06122\)](#page-27-3)*

*[PduR\\_06122\)](#page-27-3)*

*[PduR\\_06104\)](#page-25-2)*

*[06122,](#page-27-3) [SRS\\_PduR\\_06104\)](#page-25-2)*

<span id="page-48-0"></span>**7.3 Cancel reception**

<span id="page-49-5"></span>**[SWS\_PduR\_00726]** dIf the routing path for the requested I-PDUs is disabled, then PduR\_<Up>CancelReceive shall return E\_NOT\_OK directly without any further ac-

The flow of the I-PDU id on the receiving side is from lower to upper modules. Here the flow is from upper to lower modules, since the id belongs to an already (partially)

<span id="page-49-6"></span>**[SWS\_PduR\_00736]** dThe I-PDU id provided in the call is Rx I-PDU ID and therefore the PDU Router module shall be able to identify this I-PDU correctly.c*[\(SRS\\_PduR\\_-](#page-27-3)*

<span id="page-49-3"></span>**[SWS\_PduR\_00727]** dWhen the PduR\_<Up>CancelReceive is called the PDU Router module shall call the <LoTp>\_CancelReceive for the destination transport protocol module of the I-PDU.c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06122\)](#page-27-3)*

<span id="page-49-4"></span>**[SWS\_PduR\_00732]** dThe return value of the <LoTp>\_CancelReceive shall be for-

In case of gatewaying, PDU Router can optionally cancel the reception when a connection is stopped, e.g. after a negative return value or a negative PduR\_<DstLo/Dst

Note: This may happen e.g. during TP on-the-fly gatewaying or disabling a

Zero cost operation is an optimization that may be done where source and destination modules are single and in source code (one of the modules must be in source code otherwise the PDU Router must create glue-code for the function call). For example an ECU with a Com module and a single CAN bus, the PduR\_ComTransmit may directly call the CanIf\_Transmit without any logic inside the PduR Module. The PDU Router

This optimization is only possible where routing paths are of configuration class Pre-

<span id="page-49-1"></span>**[SWS\_PduR\_00287]** dIf [PduRZeroCostOperation](#page-104-0) is set to true and all routing paths are of configuration class Pre-Compile; modules directly above or below the PDU Router may directly call each other without using PduR module functions.c*[\(SRS\\_-](#page-23-2)*

<span id="page-49-2"></span>**[SWS\_PduR\_00619]** dIf [PduRZeroCostOperation](#page-104-0) is set to true and at least one routing path is not of configuration class Pre-Compile; the PDU Router module con-

50 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

figuration generator shall report an error.c*[\(SRS\\_PduR\\_06020\)](#page-23-2)*

warded to the upper layer module.c*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_PduR\\_06105\)](#page-26-1)*

LoTp>TxConfirmation from the destination of the routing path.

tion.c*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_PduR\\_06120\)](#page-26-3)*

*[06122\)](#page-27-3)*

routing path group.

becomes a macro layer.

Compile.

*[PduR\\_06020\)](#page-23-2)*

<span id="page-49-0"></span>**7.4 Zero Cost Operation**

received I-PDU for which the reception shall be canceled.

<span id="page-50-0"></span>**7.5 State Management**

module.c*[\(SRS\\_BSW\\_00406\)](#page-22-1)*

*[\(SRS\\_BSW\\_00406\)](#page-22-1)*

[Init](#page-60-9)c*[\(SRS\\_BSW\\_00406\)](#page-22-1)*

*[\(SRS\\_BSW\\_00406,](#page-22-1) [SRS\\_PduR\\_06001\)](#page-22-2)*

[Init](#page-60-9) function.c*[\(SRS\\_BSW\\_00406\)](#page-22-1)*

The state machine of the PDU Router module is depicted in [Figure](#page-50-9) [7.2.](#page-50-9)

<span id="page-50-7"></span>**[SWS\_PduR\_00644]** dOnly one instance of the state machine shall exist in the PDUR

<span id="page-50-2"></span>**[SWS\_PduR\_00324]** dThe PDU Router module shall consist of two states, [PDUR\\_-](#page-60-6) [UNINIT](#page-60-6) and [PDUR\\_ONLINE](#page-60-7) as defined in [PduR\\_StateType](#page-60-8)c*[\(SRS\\_BSW\\_00406\)](#page-22-1)*

<span id="page-50-3"></span>**[SWS\_PduR\_00325]** dThe PDU Router module shall be in the state [PDUR\\_UNINIT](#page-60-6) after power up the PDU Router module (i.e. before calling the [PduR\\_Init](#page-60-9) function).c

<span id="page-50-4"></span>**[SWS\_PduR\_00326]** dThe PDU Router module shall change to the state [PDUR\\_ON-](#page-60-7)[LINE](#page-60-7) when the PDU Router has successfully been initialized via the function [PduR\\_-](#page-60-9)

<span id="page-50-9"></span>**Figure 7.2: PDU Router states**

<span id="page-50-5"></span>**[SWS\_PduR\_00328]** dThe PDU Router module shall perform routing of PDUs according to the PDU Router routing tables only when it is in the online state [PDUR\\_ONLINE](#page-60-7)c

<span id="page-50-6"></span>**[SWS\_PduR\_00330]** dThe PDU Router module shall perform no routing when it is in

<span id="page-50-8"></span>**[SWS\_PduR\_00645]** dThe PDU Router module shall release all buffers in the [PduR\\_-](#page-60-9)

<span id="page-50-1"></span>**[SWS\_PduR\_00308]** dThe function [PduR\\_Init](#page-60-9) shall initialize all configured default

51 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

the uninitialized state [PDUR\\_UNINIT](#page-60-6)c*[\(SRS\\_BSW\\_00406,](#page-22-1) [SRS\\_PduR\\_06001\)](#page-22-2)*

value to the PDU transmit buffers.c*[\(SRS\\_BSW\\_00406,](#page-22-1) [SRS\\_PduR\\_06001\)](#page-22-2)*

<span id="page-51-1"></span>**[SWS\_PduR\_00119]** dIf the PDU Router module has not been initialized (state [PDUR\\_UNINIT](#page-60-6) all functions except [PduR\\_Init](#page-60-9) and [PduR\\_GetVersionInfo](#page-61-5) shall report the error [PduR.PDUR\\_E\\_UNINIT](#page-53-4) via the DET when called, when [PduRDevEr-](#page-103-1)

A routing path group is a group of routing paths that can be disabled and enabled during runtime. This allows for enabling/disabling a set of routing paths related to a

Enabling and disabling of routing path groups is typically used by the BswM module.

<span id="page-51-2"></span>**[SWS\_PduR\_00717]** dIf the I-PDU ID associated with a disabled routing path is used in any API, then E\_NOT\_OK (if possible) shall be returned with no further action.c*[\(SRS\\_-](#page-26-3)*

<span id="page-51-4"></span>**[SWS\_PduR\_00715]** dEnabling of I-PDU routing path groups shall be immediatec

Example: A subsequent call to PduR\_<Up>Transmit shall serve this I-PDU directly.

**[SWS\_PduR\_00805]** dIf a routing path group is disabled (by the call [PduR\\_Dis](#page-62-8)[ableRouting](#page-62-8) the PduR shall directly return for following functions for this routing

If the function has a Std\_ReturnType, it shall return E\_NOT\_OK. If function has a Buf

<span id="page-51-3"></span>**[SWS\_PduR\_00810]** dWhen a routing path associated with a single buffer [PduRQueueDepth](#page-110-0) == 1) is stopped, the according buffer shall be set to the default value if [PduR\\_DisableRouting](#page-62-8) is called with [initialize](#page-63-5) set to true, otherwise the current value shall be retained.c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_PduR\\_06032,](#page-25-3) [SRS\\_-](#page-27-2)*

52 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[rorDetect](#page-103-1) is enabled.c*[\(SRS\\_BSW\\_00406\)](#page-22-1)*

certain network or a certain kind of PDUs.

• PduR\_<User:Up>Transmit

• PduR\_<User:Lo>RxIndication

• PduR\_<User:LoTp>CopyRxData

• PduR\_<User:LoTp>CopyTxData

• PduR\_<User:Lo>TriggerTransmit

• PduR\_<User:LoTp>StartOfReception

Req\_ReturnType, it shall return BUFREQ\_E\_NOT\_OK.c*()*

Note: This does not affect PduR\_<User:LoTp>RxIndication

*[PduR\\_06120,](#page-26-3) [SRS\\_PduR\\_06029,](#page-24-1) [SRS\\_PduR\\_06030\)](#page-25-1)*

<span id="page-51-0"></span>**7.6 Routing path groups**

*[\(SRS\\_PduR\\_06120\)](#page-26-3)*

path group:

*[PduR\\_06124\)](#page-27-2)*

<span id="page-52-1"></span>**[SWS\_PduR\_00663]** dWhen a routing path associated with a FIFO [PduRQueueDepth](#page-110-0) > 1) is stopped, the according FIFO shall be flushed, and the PduR shall report [PduR.-](#page-54-7) [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-54-7) to the DET if DET reporting is enabled.c*[\(SRS\\_-](#page-26-3)*

Example: If a gateway operation is made and the PDU Router module has buffered an I-PDU and is waiting for the destination communication module to call trigger transmit, the buffer is cleared and the buffer not available is returned to the destination commu-

Besides the AUTOSAR Com and Dcm modules, Complex Drivers (CDD) are also pos-

Whether a CDD is an upper layer or a lower layer module for the PduR is configurable via the [PduRUpperModule](#page-101-0) or [PduRLowerModule](#page-97-0) configuration parameters of the

A CDD can require both a communication interface API or a transport protocol API, depending on the configuration parameters [PduRCommunicationInterface](#page-96-1) and [PduRTransportProtocol](#page-100-0) of the [PduRBswModules](#page-95-1) configuration. The API functions provided by the PduR for the CDD interaction contain the CDD's service prefix as specified by the apiServicePrefix configuration parameter, see

The PduR provides the unique transmit function PduR\_<Cdd>Transmit for each upper layer CDD. When a callout function of the PduR is invoked from a lower layer module for a Pdu that is transmitted or received by an upper layer CDD, the PduR invokes

For a lower layer CDD that requires a communication interface API, the PduR provides a unique set of communication interface API functions PduR\_<Cdd>RxIndication and - if configured - PduR\_<Cdd>TxConfirmation and PduR\_<Cdd>Trigger

For a lower layer CDD that requires a transport protocol API, the PduR provides a unique set of transport protocol API functions PduR\_<Cdd>CopyRxData, PduR\_<Cdd>CopyTxData, PduR\_<Cdd>RxIndication, PduR\_<Cdd>StartOf

When an API function of the PduR is invoked from an upper layer module for a Pdu that is transmitted or received by a lower layer CDD, the PduR invokes the corresponding

To determine if a Pdu is transmitted or received by a CDD, the PduR has to examine

53 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

Reception and PduR\_<Cdd>TxConfirmation, see Section [8.3.4.](#page-67-0)

the origin of the references to the Pdu list in the EcuC module:

*[PduR\\_06120,](#page-26-3) [SRS\\_PduR\\_06032,](#page-25-3) [SRS\\_PduR\\_06124\)](#page-27-2)*

<span id="page-52-0"></span>**7.7 Complex Driver Interaction**

[PduRBswModules](#page-95-1) configuration.

[\[SWS\\_PduR\\_00504\]](#page-53-2).

Transmit, see Section [8.3.3.](#page-65-0)

target function of the CDD.

sible as upper or lower layer modules for the PduR.

the corresponding target function of the CDD.

nication interface.

• If the source Pdu of a routing path references a Pdu in the Pdu list that is also

• If the destination Pdu of a routing path references a Pdu in the Pdu list that is

• If the source Pdu of a routing path references a Pdu in the Pdu list that is also

• If the destination Pdu of a routing path references a Pdu in the Pdu list that is also referenced by a lower layer CDD, the Pdu is transmitted via the CDD.

<span id="page-53-2"></span>**[SWS\_PduR\_00504]** dThe PduR shall use the apiServicePrefix attribute of the CDD's vendor specific module definition (EcucModuleDef element) to replace the <Lo>, <Up>, and <LoTp> tags of the GenericComServices APIs. The CDD's vendor specific module definition can be indirectly accessed via the configuration parameter [PduRBswModuleRef](#page-102-0) which references the top-level element of the concrete configuration of the CDD (i.e., EcucModuleConfigurationValues element) which references the CDD's vendor specific module definition (EcucModuleDef element).c

For details refer to the chapter 7.2 "Error classification" in [\[2,](#page-16-4) SWS BSW General].

*Type of error Related error code Error value* Invalid configuration pointer PDUR\_E\_INIT\_FAILED 0x00

Invalid PDU identifier PDUR\_E\_PDU\_ID\_INVALID 0x02

Null pointer has been passed as an argument PDUR\_E\_PARAM\_POINTER 0x09

54 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

c*[\(SRS\\_BSW\\_00337,](#page-21-1) [SRS\\_BSW\\_00323,](#page-21-2) [SRS\\_BSW\\_00452\)](#page-22-3)*

<span id="page-53-4"></span>PDUR\_E\_UNINIT 0x01

<span id="page-53-6"></span><span id="page-53-5"></span>PDUR\_E\_ROUTING\_PATH\_GROUP\_ID\_INVALID 0x08

referenced by an upper layer CDD, the Pdu is transmitted by the CDD.

also referenced by an upper layer CDD, the Pdu is received by the CDD.

referenced by a lower layer CDD, the Pdu is received from the CDD.

*[\(SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-53-0"></span>**7.8 Error classification**

<span id="page-53-1"></span>**7.8.1 Development Errors**

API service (except PduR\_GetVersionInfo) used without module initialization or PduR\_Init called in

If the routing table is invalid that is given to the PduR\_EnableRouting or PduR\_DisableRouting

<span id="page-53-3"></span>**[SWS\_PduR\_00100]** d

any state other than PDUR\_UNINIT

functions

Note that the PduR does not report production errors.

<span id="page-54-0"></span>**7.8.2 Runtime Errors**

**[SWS\_PDUR\_00816]** d

<span id="page-54-1"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-54-2"></span>**7.8.4 Production Errors**

There are no production errors.

<span id="page-54-3"></span>**7.8.5 Extended Production Errors**

<span id="page-54-4"></span>**7.9 API parameter checking**

*[\(SRS\\_PduR\\_06103,](#page-25-4) [SRS\\_BSW\\_00323\)](#page-21-2)*

<span id="page-54-5"></span>**7.10 Multicore Distribution**

multicast use cases.

There are no extended production errors.

PDU identifier

operation)

c*()*

TP module rejects a transmit request for a valid

Loss of a PDU instance (buffer overrun in gateway

*Type of error Related error code Error value*

<span id="page-54-6"></span>**[SWS\_PduR\_00221]** dIf development error detection is enabled, a PDU identifier is not within the specified range, and the PDU identifier is configured to be used by the PDU Router module, the PDU Router module shall report the error [PduR.PDUR\\_-](#page-53-5) [E\\_PDU\\_ID\\_INVALID](#page-53-5) to the DET module, when [PduRDevErrorDetect](#page-103-1) is enabled.c

The PduR module is distributed over all partitions and acts as a central inter-partition dispatcher for any inter-partition (inter-core) routing path(s), mainly for gateway and

For further explanations about the distribution principles, please see chapter "Com-

55 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

Stack Distribution" within the [\[8,](#page-16-10) Guide to BSW Distribution].

PDUR\_E\_TP\_TX\_REQ\_REJECTED 0x03

<span id="page-54-7"></span>PDUR\_E\_PDU\_INSTANCES\_LOST 0x0a

**[SWS\_PduR\_00836]** dThe PDU Router module configuration generator shall examine the partition assignment of each source/destination I-PDU of all routing path in-

**[SWS\_PduR\_00837]** dThe PDU Router module configuration generator shall take over the dedicated partition reference if an EcucPduDedicatedPartition container is available for the respective module, referred by EcucPduDedicatedPartitionBsw

**[SWS\_PduR\_00838]** dIn case no module individual dedicated partition reference (EcucPduDedicatedPartition) is available for the respective module, the PDU Router module configuration generator shall take over the default partition refer-

**[SWS\_PduR\_00839]** dThe PDU Router module configuration generator shall process a routing path as intra-partition communication, if both connected I-PDUs (source and

**[SWS\_PduR\_00840]** dThe PDU Router module configuration generator shall process a routing path as inter-partition communication, if the connected source and target

<span id="page-55-2"></span>**[SWS\_PduR\_00841]** dIn configurations, in which upper and/or lower layers reside in different partitions, PduR may provide one init function per ECUC partition.c*[\(SRS\\_-](#page-22-4)*

**[SWS\_PduR\_CONSTR\_00861]** dThe PDU Router shall only accept PduRRoutingPath Groups, which contain [PduRRoutingPaths](#page-107-1) having all destination I-PDUs assigned to

The intra-partition communication behavior should not be altered, even though there

**[SWS\_PduR\_CONSTR\_00842]** dFor routing paths with TriggerTransmit Transmission from an upper module the PDU Router shall accept intra-partition routings only.c*()*

This chapter describes, how the PduR shall handle Pdu inter-partition routing paths. This means a destination Pdu is mapped to a different ECUC partition than the corre-

PduR shall perform the actual cross-partition communication with respect to data and

56 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

are upper and/or lower layers, which reside in different partitions.

stances.c*()*

ModuleRef.c*()*

ence of the I-PDU.c*()*

the same partition.c*()*

sponding source Pdu.

call context.

target) are assigned to the same partition.c*()*

I-PDU are assigned to different partitions.c*()*

*[BSW\\_00459,](#page-22-4) [SRS\\_BSW\\_00460\)](#page-22-5)*

<span id="page-55-0"></span>**7.10.1 Intra-partition Routing Path**

<span id="page-55-1"></span>**7.10.2 Inter-partition Routing Path**

Note: The [\[8,](#page-16-10) Guide to BSW Distribution] describes the ways how to solve a context switch in a multicore environment within its chapter "BSW Distribution in Multi-Core

**[SWS\_PduR\_00843]** dFor inter-partition routing paths, the return value of the function PduR\_<User:Up>Transmit shall reflect if the PduR itself has accepted the transmit

**[SWS\_PduR\_00844]** dFor inter-partition routing paths, the call to the function PduR\_- <User:Up>Transmit shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Lo>\_Transmit in the same context.c*()*

**[SWS\_PduR\_00845]** dFor inter-partition routing paths, the return value of the function PduR\_<User:Up>CancelTransmit shall reflect if the PduR itself has accepted the

**[SWS\_PduR\_00846]** dFor inter-partition routing paths, the call to the function PduR\_- <User:Up>CancelTransmit shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:LoTp>\_CancelTransmit in the

**[SWS\_PduR\_00847]** dFor inter-partition routing paths, the return value of the function PduR\_<User:Up>CancelReceive shall reflect if the PduR itself has accepted the

**[SWS\_PduR\_00848]** dFor inter-partition routing paths, the call to the function PduR\_- <User:Up>CancelReceive shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:LoTp>\_CancelReceive in the

**[SWS\_PduR\_00849]** dFor inter-partition routing paths, the call to the function PduR\_- <User:Lo>RxIndication shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Up>\_RxIndication in the

**[SWS\_PduR\_00850]** dFor inter-partition routing paths, the call to the function PduR\_- <User:Lo>TxConfirmation shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Up>\_TxConfirmation in the

57 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<span id="page-56-1"></span>**7.10.2.2 Lower layer communication interface module interaction**

Systems".

request or not.c*()*

same context.c*()*

same context.c*()*

same context.c*()*

same context.c*()*

transmit cancellation or not.c*()*

reception cancellation or not.c*()*

<span id="page-56-0"></span>**7.10.2.1 Upper layer module interaction**

<span id="page-57-0"></span>**7.10.2.3 Lower layer transport protocol module interaction**

in the same context.c*()*

Provider:UpTp.c*()*

tion in the same context.c*()*

of Provider:UpTp.c*()*

in the same context.c*()*

Provider:UpTp.c*()*

mation in the same context.c*()*

actions as gateway routings.c*()*

OfReception in the same context.c*()*

**[SWS\_PduR\_00851]** dFor inter-partition routing paths, the call to the function PduR\_- <User:LoTp>CopyRxData shall only execute code that is assigned to the same ECUC partition. PduR shall not call the upper layer <Provider:UpTp>\_CopyRxData

**[SWS\_PduR\_00852]** dFor inter-partition routing paths, the return value of the function PduR\_<User:LoTp>CopyRxData shall reflect the status of the PduR but not of

**[SWS\_PduR\_00853]** dFor inter-partition routing paths, the call to the function PduR\_- <User:LoTp>RxIndication shall only execute code that is assigned to the same ECUC partition. PduR shall not call the upper layer <Provider:UpTp>\_RxIndica-

**[SWS\_PduR\_00854]** dFor inter-partition routing paths, the call to the function PduR\_- <User:LoTp>StartOfReception shall only execute code that is assigned to the same ECUC partition. PduR shall not call the upper layer <Provider:UpTp>\_Start

**[SWS\_PduR\_00855]** dFor inter-partition routing paths, the return value of the function PduR\_<User:LoTp>StartOfReception shall reflect the status of the PduR but not

**[SWS\_PduR\_00856]** dFor inter-partition routing paths, the call to the function PduR\_- <User:LoTp>CopyTxData shall only execute code that is assigned to the same ECUC partition. PduR shall not call the upper layer <Provider:UpTp>\_CopyTxData

**[SWS\_PduR\_00857]** dFor inter-partition routing paths, the return value of the function PduR\_<User:LoTp>CopyTxData shall reflect the status of the PduR but not of

**[SWS\_PduR\_00858]** dFor inter-partition routing paths, the call to the function PduR\_- <User:LoTp>TxConfirmation shall only execute code that is assigned to the same ECUC partition. PduR shall not call the upper layer <Provider:UpTp>\_TxConfir-

**[SWS\_PduR\_00859]** dFor inter-partition transport protocol module interactions, PduR shall be the relay between <User:Lo/UpTp> and <Provider:Lo/UpTp> routing

Note: The reception behavior on the source bus depends on the PduR's configuration

**[SWS\_PduR\_00860]** dPduR shall treat inter-partition transport protocol module inter-

Note: Configurations, in which upper and/or lower transport protocol layers reside in different partitions will have an effect on the timing (latency) and potentially the behavior

58 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

paths and decouple the call context by intermediate buffering.c*()*

([PduRTpThreshold](#page-110-1)/[PduRSourcePduBlockSize](#page-115-1)).

on the bus (late abort of Rx transmission in case the <User:Lo/UpTp> was not ready to receive). If this cannot be tolerated, all participating modules have to be mapped to

The following paragraphs specify the API of the PDU Router module.

In this chapter all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

• Post-build selectable, where more than one configuration is located in the ECU,

• Post-build loadable, where one configuration is located in the ECU. This configu-

Basically there is no restriction to mix both selectable and loadable. Typically the postbuild loadable is located in its own flash sector where it can be reprogrammed without

59 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

The post-build-time configuration fulfills two functionalities:

ration may be reprogrammed after compile-time

and one is selected at init of the PDU Router module

the same partition.

<span id="page-58-0"></span>**8 API specification**

<span id="page-58-1"></span>**8.1 Imported types**

<span id="page-58-4"></span>**[SWS\_PduR\_00333]** d

c*[\(SRS\\_BSW\\_00301\)](#page-20-2)*

<span id="page-58-2"></span>**8.2 Type definitions**

<span id="page-58-3"></span>**8.2.1 PduR\_PBConfigType**

affecting other modules/applications.

<span id="page-58-5"></span>**[SWS\_PduR\_00743]** d

ComStack\_Types

*Name* PduR\_PBConfigType

[subsection](#page-19-1) [5.1.1](#page-19-1) and [section](#page-93-0) [10.2\)](#page-93-0).

<span id="page-59-0"></span>**8.2.2 PduR\_PBConfigIdType**

<span id="page-59-6"></span>*Name* PduR\_PBConfigIdType

<span id="page-59-1"></span>**8.2.3 PduR\_RoutingPathGroupIdType**

*Name* PduR\_RoutingPathGroupIdType

<span id="page-59-3"></span>**[SWS\_PduR\_00771]** d

*Kind* Type *Derived from* uint16

*Available via* PduR.h

<span id="page-59-2"></span>**[SWS\_PduR\_00654]** d

*Kind* Type *Derived from* uint16

<span id="page-59-5"></span>–

*Type* –

This type is returned by the [PduR\\_GetConfigurationId](#page-61-6) API.

c*[\(SRS\\_BSW\\_00405,](#page-21-5) [SRS\\_BSW\\_00305,](#page-20-3) [SRS\\_PduR\\_06097\)](#page-25-5)*

to enable/disable routing per network or per PDU kind.

*Comment* implementation specific *Description* Data structure containing post-build-time configuration data of the PDU Router.

c*[\(SRS\\_BSW\\_00400,](#page-21-3) [SRS\\_BSW\\_00438,](#page-22-6) [SRS\\_BSW\\_00404,](#page-21-4) [SRS\\_BSW\\_00305\)](#page-20-3)*

<span id="page-59-4"></span>**[SWS\_PduR\_00241]** dThe type [PduR\\_PBConfigType](#page-59-5) is an external data structure containing post-build-time configuration data of the PDU Router module which shall be implemented in PduR\_PBcfg.c.c*[\(SRS\\_BSW\\_00438,](#page-22-6) [SRS\\_BSW\\_00404\)](#page-21-4)* (see chapter

*Description* Identification of the post-build configuration currently used for routing I-PDUs. An ECU may contain several configurations (post-build selectable), each have unique Id.

The routing path group ID is used for identifying a specific group of routing paths. Since a [PduRRoutingPath](#page-109-1) links one source I-PDU and one destination I-PDU, it is possible

5

60 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

*Kind* Structure

*Available via* PduR.h

*Elements*

4

*Range* PDUR\_UNINIT – PDU Router not initialised

<span id="page-60-9"></span>const PduR\_PBConfigType**\*** ConfigPtr

c*[\(SRS\\_BSW\\_00101,](#page-20-4) [SRS\\_BSW\\_00358,](#page-21-7) [SRS\\_BSW\\_00414,](#page-22-7) [SRS\\_BSW\\_00310\)](#page-20-1)* Integration note: To avoid problems calling the PDU Router module uninitialized it is

61 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

important that the PDU Router module is initialized before interfaced modules.

*Parameters (in)* ConfigPtr Pointer to post build configuration

c*[\(SRS\\_BSW\\_00305,](#page-20-3) [SRS\\_BSW\\_00335,](#page-21-6) [SRS\\_BSW\\_00406\)](#page-22-1)*

<span id="page-60-2"></span>**8.3.1 General functions provided by the PDU Router**

<span id="page-60-8"></span><span id="page-60-7"></span><span id="page-60-6"></span>PDUR\_ONLINE – PDU Router initialized successfully

*Description* Identification of a Routing Table

c*[\(SRS\\_BSW\\_00305,](#page-20-3) [SRS\\_PduR\\_06120\)](#page-26-3)*

*Available via* PduR.h

<span id="page-60-0"></span>**8.2.4 PduR\_StateType**

<span id="page-60-5"></span>**[SWS\_PduR\_00742]** d

*Available via* PduR.h

<span id="page-60-3"></span>**8.3.1.1 PduR\_Init**

<span id="page-60-4"></span>**[SWS\_PduR\_00334]** d

*Service Name* PduR\_Init

*Service ID [hex]* 0xf0

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void PduR\_Init **(**

**)**

*Description* Initializes the PDU Router

*Name* PduR\_StateType *Kind* Enumeration

*Description* States of the PDU Router

<span id="page-60-1"></span>**8.3 Function definitions**

<span id="page-61-4"></span>**[SWS\_PduR\_00709]** dAfter initialization all I-PDU routing groups shall be enabled ac-

Note: NULL pointer checking is specified within document [\[2,](#page-16-4) SWS BSW General].

cording enable at start configuration parameter.c*[\(SRS\\_PduR\\_06120\)](#page-26-3)*

<span id="page-61-5"></span>Std\_VersionInfoType**\*** versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

<span id="page-61-0"></span>**8.3.1.2 PduR\_GetVersionInfo**

*Service Name* PduR\_GetVersionInfo

*Syntax* void PduR\_GetVersionInfo **(**

*Description* Returns the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-22-8) [SRS\\_BSW\\_00411,](#page-22-9) [SRS\\_BSW\\_00310\)](#page-20-1)*

*Syntax* PduR\_PBConfigIdType PduR\_GetConfigurationId **(**

*Return value* [PduR\\_PBConfigIdType](#page-59-6) Identifier of the post-build time configuration

*Description* Returns the unique identifier of the post-build time configuration of the PDU Router

62 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**)**

<span id="page-61-2"></span>**[SWS\_PduR\_00338]** d

*Service ID [hex]* 0xf1

*Return value* None

*Available via* PduR.h

<span id="page-61-3"></span>**[SWS\_PduR\_00341]** d

*Service ID [hex]* 0xf2

*Available via* PduR.h

c*[\(SRS\\_PduR\\_06097,](#page-25-5) [SRS\\_BSW\\_00310\)](#page-20-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-61-1"></span>**8.3.1.3 PduR\_GetConfigurationId**

*Service Name* PduR\_GetConfigurationId

<span id="page-61-6"></span>void **)**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-62-6"></span>**[SWS\_PduR\_00280]** dThe function [PduR\\_GetConfigurationId](#page-61-6) shall return the unique identifier of the post-build time configuration of the PDU Router module.c*[\(SRS\\_-](#page-25-5)*

<span id="page-62-7"></span>PduR\_RoutingPathGroupIdType id

*Parameters (in)* id Identification of the routing path group. Routing path groups are

<span id="page-62-4"></span>**[SWS\_PduR\_00647]** dIf the routing path group id does not exist, then the PDU Router

<span id="page-62-5"></span>**[SWS\_PduR\_00648]** dIf the routing path group id does not exist and the [PduRDevEr](#page-103-1)[rorDetect](#page-103-1) is enabled, the PDU Router module shall report [PduR.PDUR\\_E\\_ROUT-](#page-53-6)

5

63 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

module shall return with no action.c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_BSW\\_00323\)](#page-21-2)*

[ING\\_PATH\\_GROUP\\_ID\\_INVALID](#page-53-6).c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_BSW\\_00323\)](#page-21-2)*

<span id="page-62-8"></span>PduR\_RoutingPathGroupIdType id,

boolean initialize

defined in the PDU router configuration.

*[PduR\\_06097\)](#page-25-5)*

<span id="page-62-0"></span>**8.3.1.4 PduR\_EnableRouting**

*Service Name* PduR\_EnableRouting

*Syntax* void PduR\_EnableRouting **(**

**)**

*Description* Enables a routing path group.

c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-62-2"></span>**[SWS\_PduR\_00615]** d

*Service ID [hex]* 0xf3

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

<span id="page-62-1"></span>**8.3.1.5 PduR\_DisableRouting**

*Service Name* PduR\_DisableRouting

*Syntax* void PduR\_DisableRouting **(**

**)**

<span id="page-62-3"></span>**[SWS\_PduR\_00617]** d

*Service ID [hex]* 0xf4

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

<span id="page-63-4"></span>**[SWS\_PduR\_00716]** dIf the routing path group id does not exist, then the PDU Router

<span id="page-63-3"></span>**[SWS\_PduR\_00649]** dIf the routing path table id does not exist and the [PduRDevEr](#page-103-1)[rorDetect](#page-103-1) is enabled, the PDU Router module shall report [PduR.PDUR\\_E\\_ROUT-](#page-53-6)

<span id="page-63-0"></span>**8.3.2 Configurable interfaces definitions for interaction with upper layer mod-**

Since the API description now has a generic approach, the service ids of the upper layer API functions are generic as well. To differ between several upper layers, the PduR uses the module ids of the upper layer modules as the instance id argument in

<span id="page-63-6"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

5

64 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

module shall return with no action.c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_BSW\\_00323\)](#page-21-2)*

[ING\\_PATH\\_GROUP\\_ID\\_INVALID](#page-53-6).c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_BSW\\_00323\)](#page-21-2)*

id Identification of the routing path group. Routing path groups are defined in the PDU router configuration.

<span id="page-63-5"></span>initialize true: initialize single buffers to the default value false: retain current value of single buffers

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

**ule**

<span id="page-63-2"></span>**[SWS\_PduR\_00406]** d

*Service ID [hex]* 0x49

*Sync/Async* Synchronous

the Det call.

*Description* Disables a routing path group.

c*[\(SRS\\_PduR\\_06120,](#page-26-3) [SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-63-1"></span>**8.3.2.1 PduR\_<User:Up>Transmit**

*Service Name* PduR\_<User:Up>Transmit

**)**

*Syntax* Std\_ReturnType PduR\_<User**:**Up>Transmit **(** PduIdType TxPduId,

const PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Parameters (in)*

E\_NOT\_OK: Transmit request has not been accepted.

E\_NOT\_OK: Cancellation was rejected by the destination

4

c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06114,](#page-26-4) [SRS\\_PduR\\_06115,](#page-26-5)*

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

module. *Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

c*[\(SRS\\_PduR\\_06122,](#page-27-3) [SRS\\_PduR\\_06114,](#page-26-4) [SRS\\_PduR\\_06115,](#page-26-5) [SRS\\_PduR\\_06116,](#page-26-6)*

65 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Parameters (inout)* None *Parameters (out)* None

<span id="page-64-3"></span>**[SWS\_PduR\_00769]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*[SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-64-2"></span>**[SWS\_PduR\_00767]** d

*Sync/Async* Synchronous

*Description* Requests transmission of a PDU.

*Available via* PduR\_<module>.h

*[SRS\\_PduR\\_06116,](#page-26-6) [SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-64-0"></span>**8.3.2.2 PduR\_<User:Up>CancelTransmit**

*Service Name* PduR\_<User:Up>CancelTransmit

**)**

module.

<span id="page-64-1"></span>**8.3.2.3 PduR\_<User:Up>CancelReceive**

*Available via* PduR\_<module>.h

*Syntax* Std\_ReturnType PduR\_<User**:**Up>CancelTransmit **(** PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Service Name* PduR\_<User:Up>CancelReceive

**)**

module.

*Available via* PduR\_<module>.h

**face module interaction**

<span id="page-65-1"></span>**8.3.3.1 PduR\_<User:Lo>RxIndication**

*Service Name* PduR\_<User:Lo>RxIndication

<span id="page-65-3"></span>**)**

*Syntax* void PduR\_<User**:**Lo>RxIndication **(**

PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType**\*** PduInfoPtr

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*[SRS\\_BSW\\_00310\)](#page-20-1)*

the Det call.

<span id="page-65-2"></span>**[SWS\_PduR\_00362]** d

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType PduR\_<User**:**Up>CancelReceive **(** PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

module. *Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06114,](#page-26-4) [SRS\\_PduR\\_06115,](#page-26-5) [SRS\\_PduR\\_06116,](#page-26-6)*

<span id="page-65-0"></span>**8.3.3 Configurable interfaces definitions for lower layer communication inter-**

Since the API description now has a generic approach, the service ids of the lower layer API functions are generic as well. To differ between several lower layers, the PduR uses the module ids of the lower layer modules as the instance id argument in

5

66 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

E\_NOT\_OK: Cancellation was rejected by the destination

4

c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06116,](#page-26-6) [SRS\\_PduR\\_06117,](#page-26-7) [SRS\\_PduR\\_06123,](#page-27-4)*

*Description* Indication of a received PDU from a lower layer communication interface module.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*[SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-66-2"></span>**[SWS\_PduR\_00365]** d

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*[SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-66-3"></span>**[SWS\_PduR\_00369]** d

*Sync/Async* Synchronous

*Available via* PduR\_<module>.h

<span id="page-66-1"></span>**8.3.3.3 PduR\_<User:Lo>TriggerTransmit**

*Available via* PduR\_<module>.h

<span id="page-66-0"></span>**8.3.3.2 PduR\_<User:Lo>TxConfirmation**

*Service Name* PduR\_<User:Lo>TxConfirmation

**)**

*Syntax* void PduR\_<User**:**Lo>TxConfirmation **(**

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-66-4"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06116,](#page-26-6) [SRS\\_PduR\\_06117,](#page-26-7) [SRS\\_PduR\\_06123,](#page-27-4)*

67 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

*Service Name* PduR\_<User:Lo>TriggerTransmit

**)**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* PduR\_<module>.h

**ule interaction**

id argument in the Det call.

<span id="page-67-2"></span>**[SWS\_PduR\_00512]** d

*[SRS\\_PduR\\_06123,](#page-27-4) [SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-67-1"></span>**8.3.4.1 PduR\_<User:LoTp>CopyRxData**

*Service Name* PduR\_<User:LoTp>CopyRxData

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType PduR\_<User**:**Lo>TriggerTransmit **(** PduIdType TxPduId, PduInfoType**\*** PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

c*[\(SRS\\_PduR\\_06012,](#page-23-1) [SRS\\_PduR\\_06032,](#page-25-3) [SRS\\_PduR\\_06116,](#page-26-6) [SRS\\_PduR\\_06117,](#page-26-7)*

<span id="page-67-0"></span>**8.3.4 Configurable interfaces definitions for lower layer transport protocol mod-**

Since the API description now has a generic approach, the service ids of the lower layer transport protocol API functions are generic as well. To differ between several lower layers, the PduR uses the module ids of the lower layer modules as the instance

5

68 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

4

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

*Syntax* BufReq\_ReturnType PduR\_<User**:**LoTp>CopyRxData **(**

const PduInfoType**\*** info, PduLengthType**\*** bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06121,](#page-26-8) [SRS\\_BSW\\_00310\)](#page-20-1)*

PduIdType id,

**)**

*Service ID [hex]* 0x44

*Parameters (inout)* None

<span id="page-68-1"></span>**[SWS\_PduR\_00375]** d

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* PduR\_<module>.h

*Available via* PduR\_<module>.h

<span id="page-68-0"></span>**8.3.4.2 PduR\_<User:LoTp>RxIndication**

*Service Name* PduR\_<User:LoTp>RxIndication

**)**

*Syntax* void PduR\_<User**:**LoTp>RxIndication **(** PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06121,](#page-26-8) [SRS\\_BSW\\_00310\)](#page-20-1)*

result Result of the reception.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

69 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-69-0"></span>**8.3.4.3 PduR\_<User:LoTp>StartOfReception**

*Service Name* PduR\_<User:LoTp>StartOfReception

**)**

PduIdType id,

Length equal to 0.

c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06121,](#page-26-8) [SRS\\_BSW\\_00310\)](#page-20-1)*

*Available via* PduR\_<module>.h

<span id="page-69-3"></span>**[SWS\_PduR\_00518]** d

<span id="page-69-1"></span>**8.3.4.4 PduR\_<User:LoTp>CopyTxData**

*Service Name* PduR\_<User:LoTp>CopyTxData

*Syntax* BufReq\_ReturnType PduR\_<User**:**LoTp>StartOfReception **(**

id Identification of the I-PDU.

TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

5

70 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

is aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

const PduInfoType**\*** info, PduLengthType TpSduLength, PduLengthType**\*** bufferSizePtr

<span id="page-69-2"></span>**[SWS\_PduR\_00507]** d

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

4

id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

failed. *Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

71 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06121,](#page-26-8) [SRS\\_BSW\\_00310\)](#page-20-1)*

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

*Syntax* BufReq\_ReturnType PduR\_<User**:**LoTp>CopyTxData **(**

const PduInfoType**\*** info, const RetryInfoType**\*** retry, PduLengthType**\*** availableDataPtr

PduIdType id,

**)**

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Available via* PduR\_<module>.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-71-0"></span>**8.3.4.5 PduR\_<User:LoTp>TxConfirmation**

*Service Name* PduR\_<User:LoTp>TxConfirmation

**)**

*Syntax* void PduR\_<User**:**LoTp>TxConfirmation **(** PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

c*[\(SRS\\_PduR\\_06026,](#page-24-0) [SRS\\_PduR\\_06121,](#page-26-8) [SRS\\_BSW\\_00310\)](#page-20-1)*

In this chapter all interfaces required from other modules are listed.

PDU Router does not require scheduled functions.

result Result of the transmission of the I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

As any PDU Router operation is triggered by an adjacent communication module the

The PDU router module is modeled as a generic module that can interface to different upper and lower modules. The approach taken to model this generic approach is to have a virtual module called GenericComServices. This virtual module contains a set of APIs that the PDU router will call in upper layer or lower layer modules. These APIs are generic in the way that they contain a tag <Lo>, <Up> and <LoTp> that is replaced with the interfaced module. The tag is set by the configuration in the [PduRBswModules](#page-95-1) container using the [PduRBswModuleRef](#page-102-0) reference parameter.

The PDU Router does not require mandatory interfaces. The required API functions

72 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

whether the transmission was successful or not.

<span id="page-71-4"></span>**[SWS\_PduR\_00381]** d

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* PduR\_<module>.h

<span id="page-71-1"></span>**8.4 Scheduled functions**

<span id="page-71-2"></span>**8.5 Expected Interfaces**

<span id="page-71-3"></span>**8.5.1 Mandatory Interfaces**

depend on the configuration.

been configured then this callout shall be called.

a PDU in a lower layer communication module.

PDU in a lower layer transport protocol module.

a PDU in a lower layer communication module.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

communication interface module.

changing PduInfoPtr.

transmit a PDU.

availableDataPtr.

<span id="page-72-2"></span>**[SWS\_PduR\_91001]** d

c*[\(SRS\\_BSW\\_00384\)](#page-21-8)*

of the module.

<span id="page-72-0"></span>**8.5.2 Optional Interfaces**

<span id="page-72-1"></span>**[SWS\_PduR\_00424]** d

*API Function Header File Description*

*API Function Header File Description*

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

<Provider:Lo>\_CancelTransmit – Requests cancellation of an ongoing transmission of

<Provider:LoTp>\_CancelReceive – Requests cancellation of an ongoing reception of a

<Provider:LoTp>\_CancelTransmit – Requests cancellation of an ongoing transmission of

<Provider:Up>\_RxIndication – Indication of a received PDU from a lower layer

<Provider:Up>\_TriggerTransmit – Within this API, the upper layer module (called

<Provider:Up>\_TxConfirmation – The lower layer communication interface module

<Provider:UpTp>\_CopyRxData – This function is called to provide the received data of

<Provider:UpTp>\_CopyTxData – This function is called to acquire the transmit data of

5

73 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<Provider:Lo>\_Transmit – Requests transmission of a PDU.

<Provider:LoTp>\_Transmit – Requests transmission of a PDU.

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

API, the result indicates whether the transmission

transmitted on its network, the result indicates whether the transmission was successful or not.

Length equal to 0.

was successful or not.

4

<Provider:UpTp>\_StartOfReception – This function is called at the start of receiving an

<Provider:UpTp>\_TpRxIndication – Called after an I-PDU has been received via the TP

The goal of this chapter is to make the understanding of the PDU Router easier. For this purpose sequence diagrams which show different communication scenarios are used. Please consider that the sequence diagrams are not exhaustive and are only used to support the functional specification (chapter [7\)](#page-27-0) and API specification (chapter

Focus of the sequence diagrams is the PDU Router and therefore interactions between

Note: The sequence diagrams of the I-PDU Multiplexer are shown in [\[4\]](#page-16-6). Depending on the interaction scenario the IpduM has to be considered as an upper layer or a lower

Note: The diagrams in this chapter are to show specific use-cases. They are not

The reception of an I-PDU received from a communication interface module or from

Note that the PDU Router is not the only customer for the communication interface modules and I-PDUs. Other modules such as NM and TP modules receive PDUs

74 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

other modules (e.g. between an interface and its driver) are not shown.

requirements for an implementation of the PDU Router module.

transport protocol module and forwarded to the COM module.

directly from the communication interface modules.

<Provider:UpTp>\_TpTxConfirmation – This function is called after the I-PDU has been

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00384\)](#page-21-8)*

[8\)](#page-58-0).

<span id="page-73-0"></span>**9 Sequence diagrams**

layer module of the PDU Router.

<span id="page-73-1"></span>**9.1 I-PDU Reception**

<span id="page-74-0"></span>**9.1.1 CanIf module I-PDU reception**

copy buffer()

Com\_RxIndication(PduIdType, const PduInfoType\*)

module.

«module» Com

Following [Figure](#page-74-1) [9.1](#page-74-1) shows reception of I-PDU from the CanIf module to the COM

«module» PduR

--

 -

 -

<span id="page-74-1"></span>  ---

**Figure 9.1: CanIf to COM I-PDU reception**

75 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

AUTOSAR CP R20-11

«module» CanIf

<span id="page-75-0"></span>**9.1.2 FrIf module I-PDU reception**

Com\_RxIndication(PduIdType, const PduInfoType\*)

copy buffer()

<span id="page-75-1"></span>**9.1.3 LinIf module reception of I-PDU**

Com\_RxIndication(PduIdType, const PduInfoType\*)

copy buffer()

ule.

ule.

«module» Com

«module» Com

Following [Figure](#page-75-2) [9.2](#page-75-2) shows reception of I-PDU from the FrIf module to the COM mod-

«module» PduR

--

--

 -

 -

<span id="page-75-3"></span>  ---

**Figure 9.3: LinIf to COM I-PDU reception**

76 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

 -

 -

--

<span id="page-75-2"></span> -

**Figure 9.2: FrIf to COM I-PDU reception**

Following [Figure](#page-75-3) [9.3](#page-75-3) shows reception of I-PDU from the LinIf module to the COM mod-

«module» PduR

const PduInfoType\*)

PduR\_<User:Lo>RxIndication(PduIdType,

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

AUTOSAR CP R20-11

«module» FrIf

«module» LinIf

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduLengthType\*)

<span id="page-76-0"></span>**9.1.4 CanTp module reception of I-PDU**

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType,

const PduInfoType\*, PduLengthType\*)

«module» Dcm

copy data()

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType,

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType,

const PduInfoType\*, PduLengthType\*)

const PduInfoType\*, PduLengthType\*)

copy data()

copy data()

Following [Figure](#page-76-1) [9.4](#page-76-1) shows reception of I-PDU from the CanTp module to the DCM

«module» PduR

<span id="page-76-1"></span>**Figure 9.4: CanTp to Dcm TP PDU reception**

77 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

module. The reception is made using the transport protocol APIs.

AUTOSAR CP R20-11

«module» CanTp

<span id="page-77-0"></span>**9.2 I-PDU transmission**

module.

«module» Com

interface module or a transport protocol module.

<span id="page-77-1"></span>**9.2.1 CanIf module transmission of I-PDU**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

The transmission of an I-PDU transmitted from the COM module to a communication

Following [Figure](#page-77-2) [9.5](#page-77-2) shows transmission of I-PDU from the COM module to the CanIf

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:lo>TxConfirmation(PduIdType, Std\_ReturnType)

«module» PduR

-

<span id="page-77-2"></span>-

 

 

**Figure 9.5: Com to CanIf I-PDU transmission**

78 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

AUTOSAR CP R20-11

«module» CanIf

copy data()

<span id="page-78-0"></span>**9.2.2 FrIf module transmission of I-PDU**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType,

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

-

-

 

<span id="page-78-1"></span> --

 --

**Figure 9.6: Com to FrIf I-PDU transmission**

79 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType\*)

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

module using trigger transmit.

copy buffer()

PduInfoType\*)

«module» Com

Following [Figure](#page-78-1) [9.6](#page-78-1) shows transmission of I-PDU from the COM module to the FrIf

«module» PduR

AUTOSAR CP R20-11

«module» FrIf

> -

 

set flag()

«module» LinIf

<span id="page-79-0"></span>**9.2.3 LinIf module transmission of I-PDU**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

copy buffer()

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

-

-

 - -

<span id="page-79-1"></span>-

 -

 --

 --

 -

**Figure 9.7: Com to LinIf I-PDU transmission (LIN sporadic frame)**

80 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>TriggerTransmit(Std\_ReturnType,

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduIdType, PduInfoType\*)

LIN sporadic frame.

«module» Com

Following [Figure](#page-79-1) [9.7](#page-79-1) shows transmission of I-PDU from the COM module to the LinIf module using transmit and later trigger transmit functions. In this case the I-PDU is a

> «module» PduR

AUTOSAR CP R20-11

- 

set flag()

 

«module» LinIf

PduR\_<User:Lo>TriggerTransmit(PduIdType,

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*)

Following [Figure](#page-80-0) [9.8](#page-80-0) shows transmission of I-PDU from the COM module to the Lin If module using trigger transmit. In this case the I-PDU is all other types except LIN

> «module» PduR

-

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

copy buffer()

 - -

<span id="page-80-0"></span>

-

 

 -

-

--

  -

**Figure 9.8: Com to LinIf I-PDU transmission (LIN sporadic non-frame)**

81 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

sporadic frame.

«module» Com

AUTOSAR CP R20-11

 ---

 

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

<span id="page-81-0"></span>**9.2.4 CanTp module transmission of I-PDU**

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_TpTxConfirmation(PduIdType, Std\_ReturnType)

module using the transport protocol API.

copy data()

copy data()

«module» Dcm

Following [Figure](#page-81-1) [9.9](#page-81-1) shows transmission of I-PDU from the DCM module to the CanTp

<span id="page-81-1"></span>**Figure 9.9: Dcm to CanTp PDU transmission**

82 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

«module» PduR

AUTOSAR CP R20-11

«module» CanTp

«module» LinIf

-

-

-

 -

 -

 -

 -

 !"# !"#

 

<span id="page-82-0"></span>**9.2.5 Multicast transmission of I-PDU on transport protocol modules**

transport protocol API.

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_TpTxConfirmation(PduIdType,

<span id="page-82-1"></span>Std\_ReturnType)

**and LIN**

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

«module» Dcm

«module» PduR

Following [Figure](#page-82-1) [9.10](#page-82-1) shows transmission of I-PDU from the DCM module to the Can Tp, FrTp and LinTp (LinIf includes the transport protocol module) module using the

> «module» CanTp

FrTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.10: Local PDU transmission on transport protocol from Dcm to CAN, FlexRay**

83 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

«module» FrTp: FrTp

<span id="page-83-0"></span>**9.3 Gateway of I-PDU**

<span id="page-83-1"></span>**9.3.1 Gateway between two CanIfs**

-

-

 -

#!-

 

 !!
 "

-

! # -

 

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

-

!!

<span id="page-83-2"></span>-

 

 

**Figure 9.11: Gateway of I-PDU from CAN1 to CAN2**

84 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

(CAN1 and CAN2) using CanIf.

«module» PduR

Following use-cases shows how the PDU Router modules will gateway I-PDUs.

Following [Figure](#page-83-2) [9.11](#page-83-2) shows how an I-PDU is gatewayed between two CAN networks

«module» CanIf

> ---

 

copy data()

 

 

 

<span id="page-84-0"></span>**9.3.2 Gateway from CAN to FlexRay**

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

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

 

!" -

<span id="page-84-1"></span>-

-

> -

**Figure 9.12: Gateway of I-PDU from CAN to FlexRay**

85 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

 

 ## \$ -

 -

 

copy buffer()

 

 - 

Following [Figure](#page-84-1) [9.12](#page-84-1) shows how an I-PDU is gatewayed between CAN and FlexRay,

PduR\_<User:Lo>RxIndication(PduIdType, const PduInfoType\*)

«module» FrIf

AUTOSAR CP R20-11

«module» CanIf

«module» LinIf

<span id="page-85-0"></span>**9.3.3 Gateway from CAN to LIN**

«module» PduR

-

 

alt

[if LIN sporadic frame]

-

[otherwise]

 

  - 

 

Following [Figure](#page-85-1) [9.13](#page-85-1) shows how an I-PDU is gatewayed from CAN to LIN, using trigger

 

-

-

<span id="page-85-1"></span>&

! -

 % 

 
 -

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

#\$

**Figure 9.13: Gateway of I-PDU from CAN to LIN**

86 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

"

«module» CanIf

transmit (LIN sporadic frame and all other LIN frame types).

PduR\_<User:Lo>RxIndication(PduIdType,

buffer IPDU()

copy data()

const PduInfoType\*)

AUTOSAR CP R20-11

flag frame for transmission()

«module» CanIf

> 

> > -

-

copy data()

<span id="page-86-0"></span>**9.3.4 Gateway from CAN to CAN and received by the COM module**

«module» PduR

received locally by the COM module.

Com\_RxIndication(PduIdType, const PduInfoType\*)

«module» Com

-

 

 -

 -

> -


! " #

 - 

Following [Figure](#page-86-1) [9.14](#page-86-1) shows how an I-PDU is gatewayed from CAN1 to CAN2 and also

PduR\_<User:Lo>TxConfirmation(PduIdType,

<span id="page-86-1"></span>**Figure 9.14: Gateway of I-PDU from CAN to CAN and Com**

87 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

CanIf\_Transmit(Std\_ReturnType, PduIdType,

PduR\_<User:Lo>RxIndication(PduIdType,

Std\_ReturnType)

const PduInfoType\*)

const PduInfoType\*)

AUTOSAR CP R20-11

-

- 

 

<span id="page-87-0"></span>**9.3.5 Singlecast-Gateway I-PDU using transport protocol modules**

CAN networks, using transport protocol module.

copy data()

copy data()

«module» PduR

-

 

 -

--

 -

 

 

 

 

 

 

 

 

 

 

 

 -

 

 

 

 

Following [Figure](#page-87-1) [9.15](#page-87-1) shows how an (multi N-PDU) I-PDU is gatewayed between two

PduR\_<User:LoTp>StartOfReception(BufReq\_ReturnType, PduIdType,

const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-87-1"></span>**Figure 9.15: Gateway of I-PDU (multi N-PDU) between two CAN networks**

88 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>RxIndication(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

AUTOSAR CP R20-11

«module» CanTp

<span id="page-88-0"></span>**9.3.6 Multicast-Gateway I-PDU using transport protocol modules**

J1939Tp to two CAN-Networks, using transport protocol module.

The following [Figure](#page-89-0) [9.16](#page-89-0) shows how an (multi N-PDU) I-PDU is gatewayed from

89 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

«module» CanTp

-

 

-

-

 

-

«module» J1939Tp

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_J1939TpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

copy data()

Std\_ReturnType)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_J1939TpRxIndication(PduIdType,

-

PduR\_LinTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_LinTpTxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-89-0"></span>**Figure 9.16: Gateway of I-PDU (multi N-PDU) between J1939Tp and two CanTp** 90 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_LinTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

copy data()

copy data()

copy data()

copy data()

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

 -

«module» Dcm

«module» PduR

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

copy data()

copy data()

AUTOSAR CP R20-11

«module» LinTp

<span id="page-90-0"></span>**9.3.7 Gateway Single-Frame I-PDU from CAN1 to DCM and CAN2**

«module» PduR

transport protocol.

copy data()

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

and cannot be processed by the DCM.

«module» Dcm

The following use-case, [Figure](#page-90-1) [9.17,](#page-90-1) shows an I-PDU (contained in a SF) received from CAN1 transport protocol and gatewayed to DCM (internal) and gatewayed to CAN2

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, PduLengthType\*)

copy data()

copy data()

<span id="page-90-1"></span>**Figure 9.17: Gateway of I-PDU to DCM and CAN**

The I-PDU must be buffered in the PDU Router since the DCM module is not aware of that it will be gatewayed to CAN2. Such gatewaying is controlled by the configuration

91 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduInfoType\*, PduLengthType, PduLengthType\*)

AUTOSAR CP R20-11

«module» CanTp

-

-

 

 -

 

 

-

«module» CanTp

<span id="page-91-0"></span>**9.3.8 Gateway Multi-Frame I-PDU from J1939Tp to DCM, CAN and LIN**

J1939Tp) is performed.

«module» PduR

 

-

 

 -

--

 

 -

> -

 

 

 

 

 !" 

 

 

 

 

 

 

> 

 

 

 

 

 

copy data()

copy data()

 

!"

!"

The following [Figure](#page-91-1) [9.18](#page-91-1) shows how routing of a broadcast TP protocol (e.g. BAM of

PduR\_J1939TpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_J1939TpRxIndication(PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

<span id="page-91-1"></span>PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.18: Routing of Broadcast Tp protocol**

92 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

AUTOSAR CP R20-11

«module» J1939Tp

<span id="page-92-0"></span>**10 Configuration specification**

<span id="page-92-1"></span>**10.1 How to read this chapter**

supported.c*[\(SRS\\_PduR\\_06002,](#page-23-3) [SRS\\_BSW\\_00404\)](#page-21-4)*

Router module, see further section [10.1.1.](#page-92-2)

*[PduR\\_06001,](#page-22-2) [SRS\\_BSW\\_00404\)](#page-21-4)*

*[\(SRS\\_PduR\\_06097,](#page-25-5) [SRS\\_BSW\\_00404\)](#page-21-4)*

PDU Router.

SWS\_BSWGeneral].

<span id="page-92-2"></span>**10.1.1 Variants**

update the ECU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-92-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-93-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2,](#page-16-4)

<span id="page-92-4"></span>**[SWS\_PduR\_00295]** dThe PDU Router module shall support the update of the routing configuration (i.e. the PDU Router routing tables) at post build-time if this variant is

Support of post-build update of the routing table is not always desired. Therefore postbuild update of the routing table is only supported in the variant post-build of the PDU

The post-build comes in two flavors: Selectable and Loadable, there is no restriction

<span id="page-92-5"></span>**[SWS\_PduR\_00296]** dIf the variant post-build is supported, the update of the routing tables shall only be possible when the PDU Router module is uninitialized.c*[\(SRS\\_-](#page-22-2)*

Remark: The process how the update of the routing tables is performed is not restricted. Most likely a reflashing of the memory segment that holds the table will be done by the bootloader - a separate program which may be loaded after a reboot to

<span id="page-92-3"></span>**[SWS\_PduR\_00281]** dThe post-build time configuration of the PDU Router module shall be identifiable by the unique configuration identifier: [PduRConfigurationId](#page-108-0)c

Remark: The unique configuration identifier is not used to select one of multiple postbuild configuration sets of the PDU Router module, but for unique identification of the current PDU Router module post-build configuration, e.g. for Diagnostics or for checking at runtime that the post-build configurations of related communication modules

93 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

on using any of them in the PDU Router module or even a combination of them.

intend to leave Chapter [10.1](#page-92-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-119-0) specifies published information of the module PDU Router.

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRDestPduRRef: EcucReferenceDef

match. The configuration identifier can be read via the API [PduR\\_GetConfigura-](#page-61-6)

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in chapter [7](#page-27-0) and chapter [8.](#page-58-0) An overview of the top-

+reference

<span id="page-93-0"></span>**10.2 Containers and configuration parameters**

level PDU Router configuration container PduR is shown in [Figure](#page-93-1) [10.1.](#page-93-1)

PduRGeneral: EcucParamConfContainerDef

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRTxBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +parameter

PduRConfigurationId: EcucIntegerParamDef

PduRMaxRoutingPathGroupCnt: EcucIntegerParamDef

PduRMaxRoutingPathCnt: EcucIntegerParamDef

**Figure 10.1: PDU Router Configuration Overview - [PduR](#page-94-1)**

94 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

min = 0 max = 65535

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+subContainer

+container

+container

<span id="page-93-1"></span>min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 PduRPduMaxLength: EcucIntegerParamDef

PduRSrcPduRRef: EcucReferenceDef

+reference

+subContainer

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer +destination

min = 1 max = 4294967295

[tionId](#page-61-6) see section [8.3.1.3.](#page-61-1)

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRRoutingPaths: EcucParamConfContainerDef

+container

<span id="page-94-0"></span>**10.2.1 PduR**

**Post-Build Variant**

**Supported Config**

**Included Containers**

**Support**

**Variants**

**Module SWS Item** ECUC\_PduR\_00293

**Module Description** Configuration of the PduR (PDU Router) module.

VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

(upper/CDD/lower/IpduM) that the PDU Router shall

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future configurations may include these modules).

the general configuration parameters of the PDU

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and link-time for variant handling.

[PduRBswModules](#page-95-1) 0..\* Each container describes a specific BSW module

interface to.

[PduRGeneral](#page-103-2) 1 This container is a subcontainer of PduR and specifies

Router.

95 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[PduRRoutingPaths](#page-107-1) 1 Represents one table of routing paths.

<span id="page-94-1"></span>true

**Container Name Multiplicity Scope / Dependency**

**Module Name** PduR

PduRTransmit: EcucBooleanParamDef

PduRRxIndication: EcucBooleanParamDef

PduRStartOfReception: EcucBooleanParamDef PduRCopyRxData: EcucBooleanParamDef

PduRTpTransmit: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-95-1"></span>(upper/CDD/lower/IpduM) that the PDU Router shall interface to.

The reason to have it as own configuration container instead of

**Pre-compile time** X VARIANT-PRE-COMPILE,

implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future configurations may

VARIANT-POST-BUILD

+parameter

PduRCopyTxData: EcucBooleanParamDef

PduRTpTxConfirmation: EcucBooleanParamDef PduRTpRxIndication: EcucBooleanParamDef

Ecu Configuration Description Template

EcucModuleConfigurationValues

ARElement

PduRBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

PduRTxConfirmation: EcucBooleanParamDef

PduRRetransmission: EcucBooleanParamDef

PduRUseTag: EcucBooleanParamDef

PduRCancelTransmit: EcucBooleanParamDef

PduRCommunicationInterface: EcucBooleanParamDef PduRTransportProtocol: EcucBooleanParamDef

PduRUpperModule: EcucBooleanParamDef

PduRTriggertransmit: EcucBooleanParamDef

PduRLowerModule: EcucBooleanParamDef

PduRCancelReceive: EcucBooleanParamDef

**Description** Each container describes a specific BSW module

include these modules).

**Link time** – **Post-build time** –

96 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

false

**Figure 10.2: [PduRBswModules](#page-95-1)**

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

**SWS Item** [ECUC\_PduR\_00295] **Container Name** PduRBswModules

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-95-0"></span>**10.2.2 PduRBswModules**

**Parent Container** [PduR](#page-94-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

+container

**Name** PduRCancelReceive [ECUC\_PduR\_00340]

**Name** PduRCancelTransmit [ECUC\_PduR\_00297]

**Description** Specifies if the Transport protocol module supports the CancelReceive API or not. Value true the API is supported.

**Pre-compile time** X All Variants

**Description** Specifies if the BSW module supports the CancelTransmit API or not.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

<span id="page-96-0"></span>Value true the API is supported.

**Link time** – **Post-build time** –

**Description** Specifies if the BSW module supports the Communication Interface

Protocol APIs (e.g. the COM module).

**Link time** – **Post-build time** –

<span id="page-96-1"></span>APIs or not. Value true the APIs are supported.

**Pre-compile time** X All Variants

97 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

A module can have both Communication Interface APIs and Transport

**Name** PduRCommunicationInterface [ECUC\_PduR\_00298]

**Parent Container** [PduRBswModules](#page-95-1)

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

false

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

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

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** PduRCopyRxData [ECUC\_PduR\_00360]

**Description** Specifies if the Transport protocol module supports the CopyRxData API or not. Value true the API is supported.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Specifies if the Transport protocol module supports the CopyTxData API or not. Value true the API is supported.

**Pre-compile time** X All Variants

**Description** The PduRLowerModule will decide who will call the APIs and who will

**Pre-compile time** X All Variants

98 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** – **Post-build time** –

For example, if the CanIf module is referenced then the PDU Router module will implement the PduR\_CanIfRxIndication API. And the PDUR module will call the CanIf\_Transmit API. Other APIs are of

An upper module can also be an lower module (e.g. the IpduM

**Link time** – **Post-build time** –

**Parent Container** [PduRBswModules](#page-95-1)

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Parent Container** [PduRBswModules](#page-95-1)

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Name** PduRLowerModule [ECUC\_PduR\_00307]

<span id="page-97-0"></span>implement the APIs.

course also covered.

module).

false

**Type** EcucBooleanParamDef

**Type** EcucBooleanParamDef

false

**Name** PduRCopyTxData [ECUC\_PduR\_00362]

**Multiplicity** 1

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

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Scope / Dependency** scope: ECU

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

false

**Name** PduRRxIndication [ECUC\_PduR\_00358]

**Name** PduRRetransmission [ECUC\_PduR\_00332]

**Description** If set to true this means that the destination transport protocol module

destination transport protocol is supporting it.

this module will handle the retransmission.

**Pre-compile time** X All Variants

**Description** Specifies if BSW module supports the RxIndication API or not. Value

**Pre-compile time** X All Variants

99 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

StartOfReception API or not. Value true the API is supported.

**Link time** – **Post-build time** –

true the API is supported.

**Link time** – **Post-build time** –

**Name** PduRStartOfReception [ECUC\_PduR\_00359]

**Description** Specifies if the Transport protocol module supports the

will use the retransmission feature. This parameter might be set to false if the retransmission feature is not used, even though the

This parameter is only valid for transport protocol modules and gateway operations. If transmission from a local upper layer module

**Pre-compile time** X All Variants

**Description** Specifies if the Transport protocol module supports the TpRxIndication API or not. Value true the API is supported.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

true the API is supported.

**Link time** – **Post-build time** –

**Name** PduRTpTxConfirmation [ECUC\_PduR\_00363]

**Description** Specifies if the Transport protocol module supports the

**Description** Specifies if BSW module supports the TP Transmit API or not. Value

**Pre-compile time** X All Variants

100 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

TpTxConfirmation API or not. Value true the API is supported.

**Link time** – **Post-build time** –

**Name** PduRTpRxIndication [ECUC\_PduR\_00364]

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Name** PduRTpTransmit [ECUC\_PduR\_00361]

**Class**

**Pre-compile time** X All Variants

**Description** Specifies if BSW module supports the (IF) Transmit API or not. Value

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

true the API is supported.

**Link time** – **Post-build time** –

**Description** The PDU Router module shall use the API parameters specified for

**Pre-compile time** X All Variants

**Description** Specifies if the BSW module supports the TriggerTransmit API or not.

101 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

Value true means that the BSW module supports the TriggerTransmit interface which a lower layer module can call and also that it can call the TriggerTransmit interface of an upper layer module. Value false means that the BSW module does not support the TriggerTransmit interface which a lower layer module can call and also that it shall not

call the TriggerTransmit interface of an upper layer module.

<span id="page-100-0"></span>transport protocol interface.

**Link time** – **Post-build time** –

**Name** PduRTransportProtocol [ECUC\_PduR\_00312]

**Value Configuration**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: local

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Name** PduRTriggertransmit [ECUC\_PduR\_00313]

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Default Value**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

**Name** PduRTransmit [ECUC\_PduR\_00357]

false

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parent Container** [PduRBswModules](#page-95-1)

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

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

false

**Name** PduRUpperModule [ECUC\_PduR\_00338]

covered.

module).

false

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

<span id="page-101-0"></span>implement the APIs.

false

**Name** PduRTxConfirmation [ECUC\_PduR\_00314]

**Pre-compile time** X All Variants

**Description** Specifies if the BSW module supports the TxConfirmation API or not.

**Pre-compile time** X All Variants

**Description** The PduRUpperModule will decide who will call the APIs and who will

**Pre-compile time** X All Variants

102 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** – **Post-build time** –

For example, if the COM module is referenced then the PDU Router module will implement the PduR\_Transmit API. And the PDUR module will call the Com\_RxIndication API. Other APIs are of course also

An upper module can also be an lower module (e.g. the IpduM

**Link time** – **Post-build time** –

Value true the API is supported.

**Link time** – **Post-build time** –

**Value**

**Class**

**Name** PduRUseTag [ECUC\_PduR\_00319]

following API calls:

**Description** This parameter, if set to true, enables the usage of the tag (<up>) in the

Example: If used by COM and the parameter is enabled the

The background is that upper layer modules differ in usage of this tag

• PduR\_<Up>CancelReceive • PduR\_<Up>CancelTransmit

PduR\_ComCancelTransmit is used.

(e.g. COM is using the tag, DCM is not).

**Pre-compile time** X All Variants

<span id="page-102-0"></span>**Link time** – **Post-build time** –

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter definition template).

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Pre-compile time** X All Variants

103 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

reference selects one of them.

**Link time** – **Post-build time** –

Example, there could be several configurations of LinIf and this

**Parent Container** [PduRBswModules](#page-95-1)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [PduRBswModules](#page-95-1)

false

**Name** PduRBswModuleRef [ECUC\_PduR\_00294]

false

**Multiplicity** 1

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

PduRDevErrorDetect: EcucBooleanParamDef defaultValue = false

PduRVersionInfoApi: EcucBooleanParamDef defaultValue = false

PduRZeroCostOperation: EcucBooleanParamDef PduRMetaDataSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

<span id="page-103-2"></span>**Figure 10.3: [PduRGeneral](#page-103-2)**

**Description** This container is a subcontainer of PduR and specifies the general configuration parameters of the PDU Router.

**Description** Switches the development error detection and notification on or off.

<span id="page-103-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

104 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** – **Post-build time** –

**Name** PduRDevErrorDetect [ECUC\_PduR\_00302]

+parameter

+parameter

+parameter

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRGeneral: EcucParamConfContainerDef

+container

<span id="page-103-0"></span>**10.2.3 PduRGeneral**

**SWS Item** [ECUC\_PduR\_00305]

**Container Name** PduRGeneral

**Parent Container** [PduRGeneral](#page-103-2)

**Type** EcucBooleanParamDef

false

**Parent Container** [PduR](#page-94-1)

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Name** PduRMetaDataSupport [ECUC\_PduR\_00347]

**Description** Enable support for MetaData handling. The MetaData is defined by the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

an input requirement to the configuration generator.

105 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<span id="page-104-0"></span>zero-cost-operation cannot be fulfilled. This parameter shall be seen as

**Link time** – **Post-build time** –

**Description** If set the PduR configuration generator will report an error if

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** PduRVersionInfoApi [ECUC\_PduR\_00316]

**Description** If true the PduR\_GetVersionInfo API is available.

**Name** PduRZeroCostOperation [ECUC\_PduR\_00317]

referenced MetaDataType of the global PDU definitions. This feature

may be used for efficient address based routing and generic CAN-CAN-routing, where the MetaData contains the CAN ID.

**Parent Container** [PduRGeneral](#page-103-2)

**Type** EcucBooleanParamDef

false

false

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [PduRGeneral](#page-103-2)

**Scope / Dependency** scope: local

**Parent Container** [PduRGeneral](#page-103-2)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

PduRRoutingPathGroupId: EcucIntegerParamDef

PduRIsEnabledAtInit: EcucBooleanParamDef

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true lowerMultiplicity = 1 upperMultiplicity = 1

+destination

+reference

+parameter

<span id="page-105-1"></span>switch all routings related to one network, or to one kind of PDUs. PduRRoutingPaths link one source with one destination. Enabling and

disabling of routing path groups is done using the PduR API.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

+parameter

**Pre-compile time** X All Variants

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: [PduRRoutingPathGroup](#page-105-1)**

**Description** This container groups routing paths. By this grouping, it is possible to

**Link time** –

106 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** – **Post-build time** –

+subContainer

+subContainer

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: local

PduRRoutingPaths: EcucParamConfContainerDef

<span id="page-105-0"></span>**10.2.4 PduRRoutingPathGroup**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_PduR\_00308] **Container Name** PduRRoutingPathGroup **Parent Container** [PduRRoutingPaths](#page-107-1)

true

**Class**

**Name** PduRIsEnabledAtInit [ECUC\_PduR\_00329]

**Description** If set to true this routing path group will be enabled after initializing the

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

107 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** – **Post-build time** –

**Name** PduRRoutingPathGroupId [ECUC\_PduR\_00309]

Router module API.

<span id="page-106-0"></span>PDU Router module (i.e. enabled in the PduR\_Init function).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

The identification will be used by the disable/enable API in the PDU

**Parent Container** [PduRRoutingPathGroup](#page-105-1)

**Type** EcucBooleanParamDef

**Parent Container** [PduRRoutingPathGroup](#page-105-1)

**Description** Identification of the routing group.

false

**Scope / Dependency** scope: local

true

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

PduRDefaultValueElement: EcucIntegerParamDef

PduRDefaultValueElementBytePosition: EcucIntegerParamDef

> max = 255 min = 0

min = 0 max = 4294967294

PduRTxBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

+subContainer +destination

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRDestPduRRef: EcucReferenceDef

+reference

+destination

+subContainer

PduRRoutingPaths: EcucParamConfContainerDef

PduRDefaultValue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-107-0"></span>**10.2.5 PduRRoutingPaths**

**Parent Container** [PduR](#page-94-1)

**SWS Item** [ECUC\_PduR\_00310] **Container Name** PduRRoutingPaths

+subContainer

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduRSrcPduRRef: EcucReferenceDef

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

PduRDestTxBufferRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+parameter

+reference

+parameter

PduRTpThreshold: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

PduRQueueDepth: EcucIntegerParamDef min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+reference

PduRDefaultValueElement: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-107-1"></span>**Figure 10.5: [PduRRoutingPath](#page-109-1)**

108 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

+destination

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by

<span id="page-108-0"></span>pre-compile and link-time for variant handling.

identification can be read using the PduR API.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

parameter is needed only in case of post-build loadable

implementation using static memory allocation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

109 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Description** Identification of the configuration of the PduR configuration. This

**Link time** –

**Description** Maximum number of RoutingPaths in all RoutingTables. This

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** PduRMaxRoutingPathCnt [ECUC\_PduR\_00350]

**Description** Represents one table of routing paths.

**Name** PduRConfigurationId [ECUC\_PduR\_00327]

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

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [PduRRoutingPaths](#page-107-1)

**Type** EcucIntegerParamDef

false

false

**Parent Container** [PduRRoutingPaths](#page-107-1)

**Type** EcucIntegerParamDef

true

**Name** PduRMaxRoutingPathGroupCnt [ECUC\_PduR\_00348]

allocation.

false

false

**Container Name Multiplicity Scope / Dependency**

**Description** Maximum number of RoutingPathGroups. This parameter is needed

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

[PduRDestPdu](#page-112-1) 0..\* This container is a subcontainer of PduRRoutingPath

[PduRRoutingPath](#page-109-1) 0..\* This container is a subcontainer of PduRRoutingTable

[PduRRoutingPathGroup](#page-105-1) 0..\* This container groups routing paths. By this grouping, it

[PduRSrcPdu](#page-115-2) 0..\* This container is a subcontainer of PduRRoutingPath

**Description** This container is a subcontainer of PduRRoutingTable and specifies

110 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

[PduRTxBuffer](#page-118-2) 0..\* Specifies a buffer used for gatewaying via

the routing path of a PDU.

only in case of post-build loadable implementation using static memory

and specifies one destination for the PDU to be routed.

is possible to switch all routings related to one network, or to one kind of PDUs. PduRRoutingPaths link one source with one destination. Enabling and disabling of routing path groups is done using the PduR API.

and specifies the source of the PDU to be routed.

<span id="page-109-1"></span>communication interfaces or transport protocols.

and specifies the routing path of a PDU.

**Parent Container** [PduRRoutingPaths](#page-107-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

<span id="page-109-0"></span>**10.2.6 PduRRoutingPath**

**Post-Build Variant**

**Multiplicity**

**SWS Item** [ECUC\_PduR\_00248] **Container Name** PduRRoutingPath **Parent Container** [PduRRoutingPaths](#page-107-1)

true

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-110-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-110-1"></span>**Post-build time** X VARIANT-POST-BUILD

When configured, it enables on-the-fly routing and defines the number of bytes which must have been received before transmission on the

When omitted, direct TP routing is enforced. The PduRouter shall ensure that a buffer is allocated for this routing path which is at least as

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** –

**Description** This parameter defines the queue depth for this routing path.

**Link time** –

**Link time** –

**Name** PduRQueueDepth [ECUC\_PduR\_00356]

**Multiplicity**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 0..1

**Range** 1 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Range** 0 .. 65535

**Parent Container** [PduRRoutingPath](#page-109-1)

**Type** EcucIntegerParamDef

true

true

**Parent Container** [PduRRoutingPath](#page-109-1)

**Type** EcucIntegerParamDef

true

true

**Name** PduRTpThreshold [ECUC\_PduR\_00320]

**Description** This parameter is only relevant for TP routings.

destination bus may start.

large as the threshold.

**Link time** –

111 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-111-0"></span>**Post-build time** X VARIANT-POST-BUILD

communication interface gatewaying, and for transport protocol

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** –

**Link time** –

**Description** Reference to a buffer in the PduR. This buffer is required for

**Link time** –

**Link time** –

112 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Name** PduRRoutingPathGroupRef [ECUC\_PduR\_00352]

**Name** PduRDestPduRRef [ECUC\_PduR\_00354]

**Name** PduRDestTxBufferRef [ECUC\_PduR\_00304]

gatewaying.

**Type** Reference to PduRTxBuffer

true

true

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parent Container** [PduRRoutingPath](#page-109-1)

**Parent Container** [PduRRoutingPath](#page-109-1)

**Type** Reference to PduRDestPdu

true

**Class**

**Description**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant**

**Multiplicity**

**Parent Container** [PduRRoutingPath](#page-109-1)

**Description** Reference to routing paths.

**Type** Reference to PduRRoutingPathGroup

true

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Multiplicity** 0..\*

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Parent Container** [PduRRoutingPath](#page-109-1)

**Type** Reference to PduRSrcPdu

true

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_PduR\_00249]

true

**Container Name** PduRDestPdu **Parent Container** [PduRRoutingPaths](#page-107-1)

true

**Name** PduRSrcPduRRef [ECUC\_PduR\_00353]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

for gateway operation and if at least one PDU specified by PduRDestPdu uses TriggerTransmit Data provision.

<span id="page-112-1"></span>Represented as an array of IntegerParamDef.

**Link time** –

**Link time** –

[PduRDefaultValue](#page-116-1) 0..1 Specifies the default value of the I-PDU. Only required

**Description** This container is a subcontainer of PduRRoutingPath and specifies one destination for the PDU to be routed.

**Link time** –

113 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Value**

**Class**

**Description**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

<span id="page-112-0"></span>**10.2.7 PduRDestPdu**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-113-0"></span>transmit function in the destination module and not buffer the I-PDU

request the I-PDU using the

shall be buffered.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

interface and transport protocol modules for confirmation (PduR\_<Lo>TxConfirmation) and for TriggerTransmit

dependency: In case of PDUR\_TRIGGERTRANSMIT the parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

The PDU Router module shall call the transmit function in the destination module. The destination module will

triggerTransmit function. The I-PDU is

**Name** PduRDestPduDataProvision [ECUC\_PduR\_00289]

<span id="page-113-1"></span>gatewayed I-PDUs.

<span id="page-113-2"></span>PDUR\_TRIGGERTRANS

**Link time** –

**Link time** –

PduRDestTxBufferRef is required.

**Description** PDU identifier assigned by PDU Router. Used by communication

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

114 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

(PduR\_<Lo>TriggerTransmit).

**Link time** – **Post-build time** –

**Name** PduRDestPduHandleId [ECUC\_PduR\_00322]

false

false

**Description** Specifies how data are provided: direct (as part of the Transmit call) or

**Range** PDUR\_DIRECT The PDU Router module shall call the

via the TriggerTransmit callback function. Only required for non-TP

**Parent Container** [PduRDestPdu](#page-112-1)

**Type** EcucEnumerationParamDef

MIT

true

true

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [PduRDestPdu](#page-112-1)

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Range** 0 .. 65535

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X All Variants

modules have confirmed a multicast operation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Destination PDU reference; reference to unique PDU identifier which

calling the related function of the destination module.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Link time** –

115 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

<span id="page-114-0"></span>protocol modules will always call the TxConfirmation function.

If set the destination communication interface module will call the TxConfirmation. However the TxConfirmation may be not called due to error. So the PduR shall not block until the TxConfirmation is called.

One background for this parameter is for the PduR to know when all

<span id="page-114-1"></span>shall be used by the PDU Router instead of the source PDU ID when

**Link time** – **Post-build time** –

**Description** This parameter is only for communication interfaces. Transport

**Name** PduRTransmissionConfirmation [ECUC\_PduR\_00339]

**Value Configuration**

**Scope / Dependency** scope: ECU

**Parent Container** [PduRDestPdu](#page-112-1)

**Type** EcucBooleanParamDef

false

false

**Name** PduRDestPduRef [ECUC\_PduR\_00291]

**Multiplicity** 1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [PduRDestPdu](#page-112-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

true

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Class**

**No Included Containers**

<span id="page-115-0"></span>**10.2.8 PduRSrcPdu**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**SWS Item** [ECUC\_PduR\_00288]

**Description** This container is a subcontainer of PduRRoutingPath and specifies the

<span id="page-115-2"></span><span id="page-115-1"></span>source of the PDU to be routed.

**Description** Minimum amount of buffer space required by receiving transport protocol layer to continue reception.

**Pre-compile time** –

**Link time** – **Post-build time** –

**Pre-compile time** –

**Link time** – **Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

116 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** – **Post-build time** –

**Name** PduRSourcePduHandleId [ECUC\_PduR\_00311]

**Description** PDU identifier assigned by PDU Router.

false

**Name** PduRSourcePduBlockSize [ECUC\_PduR\_00355]

**Container Name** PduRSrcPdu **Parent Container** [PduRRoutingPaths](#page-107-1)

**Parent Container** [PduRSrcPdu](#page-115-2)

**Scope / Dependency** scope: local

**Parent Container** [PduRSrcPdu](#page-115-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

true

true

**Name** PduRSrcPduUpTxConf [ECUC\_PduR\_00351]

**Description** When enabled, the TxConfirmation will be forwarded to the upper layer.

**Link time** –

**Link time** –

**Link time** –

**Description** Specifies the default value of the I-PDU. Only required for gateway

Represented as an array of IntegerParamDef.

117 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

TriggerTransmit Data provision.

**Description** Source PDU reference; reference to unique PDU identifier which shall

be used for the requested PDU Router operation.

Prerequisites: Lower layer and upper layer support TxConfirmation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-1"></span>operation and if at least one PDU specified by PduRDestPdu uses

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [PduRSrcPdu](#page-115-2)

**Scope / Dependency** scope: ECU

**Parent Container** [PduRSrcPdu](#page-115-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_PduR\_00299] **Container Name** PduRDefaultValue **Parent Container** [PduRRoutingPath](#page-109-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-116-0"></span>**10.2.9 PduRDefaultValue**

**Value**

**Class**

**Type** EcucBooleanParamDef

true

true

**Name** PduRSrcPduRef [ECUC\_PduR\_00318]

true

**Multiplicity** 1

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Default Value** true

0..\* Each value element is represented by the element and

<span id="page-117-1"></span>the position in an array.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

one byte long and the number of elements is specified by SduLength. The position of this parameter in the container is specified by the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Each value element is represented by the element and the position in

**Description** The default value consists of a number of elements. Each element is

PduRElementBytePosition parameter.

**Link time** –

**Name** PduRDefaultValueElementBytePosition [ECUC\_PduR\_00292]

**Description** This parameter specifies the byte position of the element within the

118 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

**Link time** –

**Name** PduRDefaultValueElement [ECUC\_PduR\_00290]

**Configuration Parameters**

<span id="page-117-0"></span>**10.2.10 PduRDefaultValueElement**

**SWS Item** [ECUC\_PduR\_00300] **Container Name** PduRDefaultValueElement

**Parent Container** [PduRDefaultValue](#page-116-1)

**Container Name Multiplicity Scope / Dependency**

an array.

true

**Parent Container** [PduRDefaultValueElement](#page-117-1)

**Type** EcucIntegerParamDef

true

**Parent Container** [PduRDefaultValueElement](#page-117-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

default value

**Included Containers**

[PduRDefaultValue](#page-117-1)

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value**

**Multiplicity**

**Multiplicity**

[Element](#page-117-1)

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-118-0"></span>**10.2.11 PduRTxBuffer**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity**

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_PduR\_00336]

**Container Name** PduRTxBuffer **Parent Container** [PduRRoutingPaths](#page-107-1)

**Parent Container** [PduRTxBuffer](#page-118-2)

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

false

true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-118-1"></span>VARIANT-POST-BUILD

**Link time** –

**Description** Specifies a buffer used for gatewaying via communication interfaces or

**Link time** – **Post-build time** –

**Description** Length of the Tx buffer in bytes. This parameter limits the size of

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

possible single frame of the source network.

119 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

dependency: When this buffer is used for TP routing path the PduRPduMaxLength has to be large enough to contain the largest

<span id="page-118-2"></span>transport protocols.

**Name** PduRPduMaxLength [ECUC\_PduR\_00324]

buffered routed PDUs.

false

**Value**

**Class**

<span id="page-119-0"></span>**10.3 Published Information**

module.

usage of buffers.

<span id="page-119-3"></span>**11.2 Generic interfaces concept**

<span id="page-119-1"></span>**11 PDU Router module design notes**

<span id="page-119-2"></span>**11.1 Configuration parameter considerations**

For details refer to the chapter 10.3 "Published Information" in [\[2,](#page-16-4) SWS\_BSWGeneral].

The configuration parameters listed in chapter [10](#page-92-0) contain restrictions for the parameters themselves. But no restrictions are set that affects more than one parameter. The intention of this section is to list some of these to better understand the configuration parameters and also to allow a simpler configuration generator tool for the PDU Router

The buffers needed for gatewaying (communication interface and transport protocol) are specified per destination in the configuration. Since no specific traffic shaping can be specified it is assumed that worst case where all I-PDUs are gatewayed at the same time. It is possible to extend the configuration with parameters that allow more efficient

The provided and used APIs of the PDU Router module are not connected to specific busses. The API names in chapter [8.3.1.3](#page-61-1) have a generic part (<Up>, <Lo>, etc) that

The way to identify the name is using the reference to an ECUC description, see

120 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

will be exchanged with the name of the module using or implementing the API.

[Figure](#page-120-2) [11.1.](#page-120-2) The short-name will be used in the referenced ECUC description.

This chapter collects a set of notes that describes features of this document.

PduRTransmit: EcucBooleanParamDef

PduRRxIndication: EcucBooleanParamDef

PduRStartOfReception: EcucBooleanParamDef PduRCopyRxData: EcucBooleanParamDef

PduRTpTransmit: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

PduRCopyTxData: EcucBooleanParamDef

PduRTpTxConfirmation: EcucBooleanParamDef PduRTpRxIndication: EcucBooleanParamDef

Ecu Configuration Description Template

EcucModuleConfigurationValues

ARElement

PduRBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

PduRTxConfirmation: EcucBooleanParamDef

PduRRetransmission: EcucBooleanParamDef

PduRUseTag: EcucBooleanParamDef

PduRCancelTransmit: EcucBooleanParamDef

PduRCommunicationInterface: EcucBooleanParamDef PduRTransportProtocol: EcucBooleanParamDef

PduRUpperModule: EcucBooleanParamDef

PduRTriggertransmit: EcucBooleanParamDef

PduRLowerModule: EcucBooleanParamDef

<span id="page-120-2"></span>PduRCancelReceive: EcucBooleanParamDef

**Figure 11.1: Generic interface configuration**

The [PduRBswModules](#page-95-1) container contain parameters that describe the supported functionality (if it is communication interface, transport layer, upper layer, lower layer,

<span id="page-120-1"></span>**[SWS\_PduR\_00800]** dIn case the lower layer module supports both TP and IF, the infixes Tp and If shall be added to the function names directly in front of the function, e.g. <Lo>\_[Tp]Transmit, PduR\_<Lo>[If]TxConfirmation.c*[\(SRS\\_-](#page-26-7)*

The connection between the generic interface configuration of a BSW module and the I-PDUs are made using the routing paths and the I-PDU configuration in the ECUC

This chapter shows example structures of routing tables that contain the properties of each I-PDU. It does not specify the internals of the PDU Router but shall rather serve

121 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

*[PduR\\_06117,](#page-26-7) [SRS\\_PduR\\_06121,](#page-26-8) [SRS\\_BSW\\_00310\)](#page-20-1)*

<span id="page-120-0"></span>**11.3 Example structure of Routing tables**

as example for better understanding of APIs and I-PDUs.

The IpduM is not considered by these examples.

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

etc.) of the BSW module.

module.

+container

Note: This chapter is by no means the recommended implementation way. The chapter

<span id="page-121-0"></span>**11.3.1 Single and Multicast transmission via communication interface modules**

focuses more on understandability than optimizing implementation.

PduR\_ComTransmit (PduIdType TxPduId,const PduInfoType\* [PduInfoPtr](#page-63-6))

CanIf\_Transmit

CanIf\_Transmit

ceived from the lower layer communication interfaces:

CanIf\_Transmit

LIN

PduR\_<User:Lo>RxIndication (PduIdType RxPduId const PduInfoType\* PduInfoPtr)

3 CanIf\_Transmit

4 LinIf\_Transmit

additional routing table is used.

1 Com\_RxIndication

2 CanIf\_Transmit

Routing table used by PduR\_ComTransmit for I-PDUs transmitted by Com:

id TargetFctPtr TargetPduId Description

0 CanIf\_Tansmit 0 Transmission on CanIf 1 FrIf\_Transmit 0 Transmission on FrIf 2 CanIf\_Tansmit 1 Transmission on CanIf

> 0 2

> 2 3

The first three entries represent normal PDU transmit operations from Com via CanIf or FrIf respectively, the remaining two entries are related to multicast I-PDU transmit operations from Com module to two different CAN busses and Com module to LinIf and CanIf. For the latter an internal PDU Router function (MultiIf\_Transmit) and an

The destination module will confirm the transmission of the I-PDU using the configured

Routing table used by PduR\_<User:Lo>RxIndication for receiving I-PDUs re-

0 Com\_RxIndication 0 Routed to Com module

0 1

1 2

122 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

I-PDU id, and it might not be the same as in the <User:Lo>\_Transmit call.

<span id="page-121-1"></span>**11.3.2 Reception and gatewaying via communication interface modules**

id TargetFctPtr1 TargetPduId Description

AUTOSAR CP R20-11

Multicast using CanIf on two

Multicast using CanIf and LinIf. Note that for LinIf this is a sporadic frame (will later be a TriggerTransmit call).

Routed to Com and gatewayed to CanIf

Gatewayed to CanIf and to LinIf. In the LinIf case the LinIf will later call Trigger Transmit. The PDU Router ill not call LinIf\_Transmit

CAN busses

<span id="page-122-0"></span>**11.4 Configuration generator**

possible:

considered:

ECUC.

• Gateway

c*[\(SRS\\_PduR\\_06020\)](#page-23-2)*

• Transport protocol

• FIFO queue handling

• Communication interfaces

how the generator may handle the routing paths.

<span id="page-122-1"></span>**11.4.1 CanIf and Com routing path example**

warded by the Com module is handled.

produce .c and .h files containing the configuration.

The PDU Router configuration generator will take the ECU configuration description XML file containing the PDU Router configuration as input. And the generator will

One aim of the configuration generator is to allow the generator to produce an efficient PDU Router module implementation. Since the PDU Router module is a central module it is important that the final executable including configuration be as efficient as

<span id="page-122-2"></span>**[SWS\_PduR\_00764]** dThe PDU Router module generator shall be able to optimize away features based on if they are used or not. At least following features shall be

One part of the job made by the generator is to lookup all routing paths and produces the correct look-up tables and the correct APIs to be used. Here are some examples

This is an example that shows how an I-PDU received by the CanIf module and for-

In [Figure](#page-123-0) [11.2](#page-123-0) the configuration of CanIf, Com and PDU Router is shown. The PDU Router has a routing path with a source I-PDU [PduRSrcPduRef](#page-116-2) and destination I-PDU [PduRDestPduRef](#page-114-1). When following the I-PDU [PduRSrcPduRef](#page-116-2) it is found that the CanIf PduIdRef is pointing at the same I-PDU in the ECUC. The [PduRDestPduRef](#page-114-1) is followed and it is found that Com PduIdRef is pointing at the same I-PDU in the

123 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

PduRSrcPduRef: EcucReferenceDef

PduRSourcePduHandleId: EcucIntegerParamDef

+parameter

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

min = 0 max = 65535 symbolicNameValue = true

CanIfRxPduId: EcucIntegerParamDef symbolicNameValue = true upperMultiplicity = 1 lowerMultiplicity = 1 min = 0 max = 4294967295 CanIfRxPduRef: EcucReferenceDef

+reference

+reference

ComIPduHandleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 symbolicNameValue = true

> ComPduIdRef: EcucReferenceDef

> > PduRSrcPduRRef: EcucReferenceDef

PduRDestPduRRef: EcucReferenceDef

+destination

+parameter

+reference

min = 0 max = 65535

+destination

+reference

+parameter

+reference

+reference

+destination

Pdu: EcucParamConfContainerDef

<span id="page-123-0"></span>**Figure 11.2: PDU Router, CanIf and Com configuration example**

The CanIfCanRxPduId reveals the I-PDU ID for the source I-PDU and the ComIPdu

The shortname of the CanIf module and the Com module (and that the I-PDU is transported on a communication interface module) will generate the routing table and APIs

124 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

HandleId reveals the I-PDU ID for the destination I-PDU.

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = \*

to be used:

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

CanIfInitCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

ComConfig: EcucParamConfContainerDef

+container

+subContainer

+subContainer

+subContainer

+subContainer

PduRRoutingPaths: EcucParamConfContainerDef

PduR\_<User:Lo>RxIndication (PduIdType RxPduId const PduInfoType\* PduInfoPtr)

#define PduR\_CanIfRxIndication Com\_RxIndication

PduR\_CanIf.h

considered.

crossed.

constraints if needed.

Type\* [PduInfoPtr\)](#page-66-4);

erated code (if source code is used):

<span id="page-124-0"></span>**11.5 Post-build considerations**

<span id="page-124-1"></span>**A Not applicable requirements**

*[PduR\\_06077,](#page-25-11) [SRS\\_PduR\\_06064,](#page-25-12) [SRS\\_PduR\\_06089\)](#page-25-13)*

id Source TargetPduId Destination 12 PduR\_CanIfRxIndication 13 Com\_RxIndication

void PduR\_CanIfRxIndication(PduIdType [RxPduId](#page-65-3) const PduInfo

If [PduRZeroCostOperation](#page-104-0) is enabled and the CanIf module only forwards (through PDU Router module) to the Com module, the PduR generator may optimize the gen-

This section describes some important behavior when using the post-build variant of the PDU Router. It contains no requirements, just important issues that need to be

NVRAM and RAM memory size can potentially grow if a new post-build configuration is downloaded into the ECU. Estimation at design time must be done to allow such grow so other areas are not overwritten (in case of RAM) or memory borders are not

It is not possible to configure restrictions/locations/etc of memory in the PduR module configuration since this is implementation specific and relitevly difficult to implement (pre-compile and link-time does not really need this). It is recommended for implementations of PduR module generators to extend the configuration with specific memory

<span id="page-124-2"></span>**[SWS\_PduR\_00777]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00170,](#page-20-5) [SRS\\_BSW\\_00375,](#page-21-9) [SRS\\_BSW\\_00416,](#page-22-10) [SRS\\_BSW\\_00437,](#page-22-11) [SRS\\_BSW\\_00168,](#page-20-6) [SRS\\_BSW\\_00425,](#page-22-12) [SRS\\_BSW\\_00432,](#page-22-13) [SRS\\_BSW\\_00336,](#page-21-10) [SRS\\_-](#page-22-14) [BSW\\_00417,](#page-22-14) [SRS\\_BSW\\_00386,](#page-21-11) [SRS\\_BSW\\_00161,](#page-20-7) [SRS\\_BSW\\_00162,](#page-20-8) [SRS\\_-](#page-20-9) [BSW\\_00005,](#page-20-9) [SRS\\_BSW\\_00164,](#page-20-10) [SRS\\_BSW\\_00343,](#page-21-12) [SRS\\_BSW\\_00160,](#page-20-11) [SRS\\_-](#page-22-15) [BSW\\_00413,](#page-22-15) [SRS\\_BSW\\_00335,](#page-21-6) [SRS\\_BSW\\_00447,](#page-22-16) [SRS\\_BSW\\_00353,](#page-21-13) [SRS\\_-](#page-21-14) [BSW\\_00361,](#page-21-14) [SRS\\_BSW\\_00439,](#page-22-17) [SRS\\_BSW\\_00449,](#page-22-18) [SRS\\_BSW\\_00357,](#page-21-15) [SRS\\_-](#page-20-12) [BSW\\_00172,](#page-20-12) [SRS\\_BSW\\_00341,](#page-21-16) [SRS\\_BSW\\_00334,](#page-21-17) [SRS\\_PduR\\_06055,](#page-25-6) [SRS\\_-](#page-25-7) [PduR\\_06056,](#page-25-7) [SRS\\_PduR\\_06061,](#page-25-8) [SRS\\_PduR\\_06098,](#page-25-9) [SRS\\_PduR\\_06099,](#page-25-10) [SRS\\_-](#page-25-11)*

125 of 125 Document ID 35: AUTOSAR\_SWS\_PDURouter