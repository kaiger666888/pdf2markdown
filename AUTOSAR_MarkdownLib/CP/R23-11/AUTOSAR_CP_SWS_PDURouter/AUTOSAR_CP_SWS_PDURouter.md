• Sequence diagram chapters for TP Gatewaying have been improved

• Introduced production error for buffer

• Added support for Data Distribution

• Added multicast (1:n) support from a transport protocol module to local upper

• Added fan-in (n:1) support for multiple communication interface modules to a

• Cleaned up chapter 7 and clarified

• Same PduRRoutingPath may be

PduRRoutingPathGroups

• Inter-Partition Gateway Routing

Relations are described in more detail 5

• Clarification for fan-in support

local upper layer module

buffering concept

assigned to multiple

• Editorial changes

overflow handling

Service (DDS)

• Editorial changes

layer modules

**Document Title** Specification of PDU Router

**Document Change History**

5

1 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 35

4 • Clarification and clean up of Multicast

• Description of and requirements related to PduRRoutingPathGroup has been

• CancelTransmit for gateways has

• Structure of "Error Section" has been

• "Draft" tags have been removed from Multicore Distribution spec. items

• Change [\[SWS\\_PduR\\_00783\]](#page-46-0) to process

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

2 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

3 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

4 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

5 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

6 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

7 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

8 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-12-0) 13

[2 Acronyms and abbreviations](#page-17-0) 18

[3 Related documentation](#page-19-0) 20

[4 Constraints and assumptions](#page-20-0) 21

[5 Dependencies to other modules](#page-22-0) 23

[6 Requirements Tracing](#page-24-0) 25

[7 Functional Specification](#page-29-0) 30

[7.1 I-PDU handling](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.1.1 Buffering concept](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.1.1.1 Type of buffers](#page-32-1) . . . . . . . . . . . . . . . . . . . . . 33 [7.1.1.2 Buffering strategies](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [7.1.1.3 Buffer sharing](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.2 I-PDU Reception to upper layer module\(s\)](#page-33-2) . . . . . . . . . . 34 [7.1.2.1 Communication Interface](#page-34-0) . . . . . . . . . . . . . . . 35 [7.1.2.2 Transport Protocol](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [7.1.3 I-PDU Transmission from upper layer module\(s\)](#page-37-0) . . . . . . . 38 [7.1.3.1 Multicast](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.1.3.2 Communication Interface](#page-38-0) . . . . . . . . . . . . . . . 39 [7.1.3.3 Transport Protocol](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [7.1.4 I-PDU Gatewaying](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.1.4.1 Communication interface](#page-43-0) . . . . . . . . . . . . . . . 44 [7.1.4.2 Transport Protocol](#page-46-1) . . . . . . . . . . . . . . . . . . . 47 [7.1.4.3 Forwarding to upper layers](#page-49-0) . . . . . . . . . . . . . . . 50 [7.1.4.4 Error handling](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . 51

[7.2 Cancel transmission](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [7.3 Cancel reception](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.4 Zero Cost Operation](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55

9 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[5.1 File structure](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.1.1 Code file structure](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [5.1.2 Header file structure](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [5.2 Version check](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents & related standards and norms](#page-19-1) . . . . . . . . . . . . 20 [3.2 Related specification](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[4.1 Limitations](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [4.1.1 Limitations on supported functionality](#page-20-2) . . . . . . . . . . . . . 21 [4.2 Applicability to car domains](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22

[1.1 AUTOSAR architecture](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [1.2 PDU Router module function overview](#page-13-0) . . . . . . . . . . . . . . . . . . 14 [1.3 I-PDU handling](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Contents**

[7.5 State Management](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.6 Routing path groups](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.6.1 PduRRoutingPathGroup definitions](#page-56-1) . . . . . . . . . . . . . . 57 [7.6.2 Initialization of PduRRoutingPathGroups](#page-56-2) . . . . . . . . . . . 57 [7.6.3 Switching of PduRRoutingPathGroups](#page-56-3) . . . . . . . . . . . . . 57 [7.7 Complex Driver Interaction](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . 59 [7.8 Error classification](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.8.1 Development Errors](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . 60 [7.8.2 Runtime Errors](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.8.3 Transient Faults](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.8.4 Production Errors](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.8.5 Extended Production Errors](#page-60-1) . . . . . . . . . . . . . . . . . . . 61 [7.9 API parameter checking](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.10 Multicore Distribution](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [7.10.1 Intra-partition Routing Path](#page-61-0) . . . . . . . . . . . . . . . . . . . 62 [7.10.2 Inter-partition Routing Path](#page-61-1) . . . . . . . . . . . . . . . . . . . 62 [7.10.2.1 Upper layer module interaction](#page-62-0) . . . . . . . . . . . . 63

[7.10.2.2 Lower layer Communication Interface module inter-](#page-62-1)

[8 API specification](#page-66-0) 67

[8.1 Imported types](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.2 Type definitions](#page-66-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [8.2.1 PduR\\_PBConfigType](#page-66-3) . . . . . . . . . . . . . . . . . . . . . . 67 [8.2.2 PduR\\_PBConfigIdType](#page-67-0) . . . . . . . . . . . . . . . . . . . . . 68 [8.2.3 PduR\\_RoutingPathGroupIdType](#page-67-1) . . . . . . . . . . . . . . . . 68 [8.2.4 PduR\\_StateType](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3 Function definitions](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.1 General functions provided by the PDU Router](#page-68-2) . . . . . . . . 69 [8.3.1.1 PduR\\_Init](#page-68-3) . . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.1.2 PduR\\_GetVersionInfo](#page-69-0) . . . . . . . . . . . . . . . . . 70 [8.3.1.3 PduR\\_GetConfigurationId](#page-69-1) . . . . . . . . . . . . . . . 70 [8.3.1.4 PduR\\_EnableRouting](#page-70-0) . . . . . . . . . . . . . . . . . 71 [8.3.1.5 PduR\\_DisableRouting](#page-70-1) . . . . . . . . . . . . . . . . . 71

[8.3.2 Configurable interfaces definitions for interaction with upper](#page-71-0)

[8.3.3 Configurable interfaces definitions for lower layer communi-](#page-73-0)

10 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[layer module](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72

[cation interface module interaction](#page-73-0) . . . . . . . . . . . . . . . 74

[8.3.2.1 PduR\\_<User:Up>Transmit](#page-71-1) . . . . . . . . . . . . . . . 72 [8.3.2.2 PduR\\_<User:Up>CancelTransmit](#page-72-0) . . . . . . . . . . . 73 [8.3.2.3 PduR\\_<User:Up>CancelReceive](#page-72-1) . . . . . . . . . . . 73

[8.3.3.1 PduR\\_<User:Lo>RxIndication](#page-73-1) . . . . . . . . . . . . . 74 [8.3.3.2 PduR\\_<User:Lo>TxConfirmation](#page-74-0) . . . . . . . . . . . 75

[7.10.2.3 Lower layer Transport Protocol module interaction](#page-63-0) . 64 [7.10.2.4 Communication Interface Gatewaying](#page-64-0) . . . . . . . . 65 [7.10.2.5 Transport Protocol Gatewaying](#page-65-0) . . . . . . . . . . . . 66

[action](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[8.3.3.3 PduR\\_<User:Lo>TriggerTransmit](#page-74-1) . . . . . . . . . . . 75

[8.3.4.1 PduR\\_<User:LoTp>CopyRxData](#page-75-1) . . . . . . . . . . . 76 [8.3.4.2 PduR\\_<User:LoTp>RxIndication](#page-76-0) . . . . . . . . . . . 77 [8.3.4.3 PduR\\_<User:LoTp>StartOfReception](#page-76-1) . . . . . . . . 77 [8.3.4.4 PduR\\_<User:LoTp>CopyTxData](#page-77-0) . . . . . . . . . . . 78 [8.3.4.5 PduR\\_<User:LoTp>TxConfirmation](#page-78-0) . . . . . . . . . 79

[protocol module interaction](#page-75-0) . . . . . . . . . . . . . . . . . . . 76

[8.3.4 Configurable interfaces definitions for lower layer transport](#page-75-0)

[8.4 Scheduled functions](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.5 Expected Interfaces](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.5.1 Mandatory Interfaces](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . 80 [8.5.2 Optional Interfaces](#page-79-3) . . . . . . . . . . . . . . . . . . . . . . . . 80

[9 Sequence diagrams](#page-81-0) 82

[9.1 I-PDU Reception](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [9.1.1 CanIf module I-PDU reception](#page-81-2) . . . . . . . . . . . . . . . . . 82 [9.1.2 FrIf module I-PDU reception](#page-82-0) . . . . . . . . . . . . . . . . . . 83 [9.1.3 LinIf module I-PDU reception](#page-82-1) . . . . . . . . . . . . . . . . . . 83 [9.1.4 CanTp module I-PDU reception](#page-82-2) . . . . . . . . . . . . . . . . 83 [9.2 I-PDU transmission](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [9.2.1 CanIf module I-PDU transmission](#page-84-1) . . . . . . . . . . . . . . . 85 [9.2.2 FrIf module I-PDU transmission](#page-85-0) . . . . . . . . . . . . . . . . 86 [9.2.3 LinIf module I-PDU transmission](#page-86-0) . . . . . . . . . . . . . . . . 87 [9.2.4 CanTp module I-PDU transmission](#page-88-0) . . . . . . . . . . . . . . 89 [9.2.5 Multicast I-PDU transmission on Transport Protocol modules](#page-89-0) 90 [9.3 Gateway of I-PDU](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [9.3.1 Gateway between two CanIfs](#page-90-1) . . . . . . . . . . . . . . . . . . 91 [9.3.2 Gateway from CAN to FlexRay](#page-91-0) . . . . . . . . . . . . . . . . . 92 [9.3.3 Gateway from CAN to LIN](#page-92-0) . . . . . . . . . . . . . . . . . . . . 93 [9.3.4 Gateway from CAN to CAN and received by the COM module](#page-93-0) 94 [9.3.5 Singlecast Gateway TP I-PDU](#page-94-0) . . . . . . . . . . . . . . . . . 95 [9.3.6 Multicast Gateway TP I-PDU with Forwarding to Upper Layer](#page-95-0) 96

[9.3.7 Gateway Single Frame TP I-PDU with Forwarding to Upper](#page-96-0)

[10 Configuration specification](#page-98-0) 99

11 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[10.1 How to read this chapter](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [10.1.1 Variants](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99 [10.2 Containers and configuration parameters](#page-99-0) . . . . . . . . . . . . . . . . . 100 [10.2.1 PduR](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.2.2 PduRDemEventParameterRefs](#page-101-1) . . . . . . . . . . . . . . . . . 102 [10.2.3 PduRBswModules](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.4 PduRGeneral](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [10.2.5 PduRRoutingPathGroup](#page-111-0) . . . . . . . . . . . . . . . . . . . . . 112 [10.2.6 PduRRoutingPaths](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.7 PduRRoutingPath](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . 116

[9.3.8 Gateway Broadcast Announce Message of J1939Tp](#page-97-0) . . . . . 98

[Layer](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97

[10.2.8 PduRDestPdu](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 119 [10.2.9 PduRSrcPdu](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2.10 PduRDefaultValue](#page-121-0) . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2.11 PduRDefaultValueElement](#page-122-0) . . . . . . . . . . . . . . . . . . . 123 [10.2.12 PduRBuffer](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.3 Published Information](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 124

[11 PDU Router module design notes](#page-124-0) 125

[11.1 Configuration parameter considerations](#page-124-1) . . . . . . . . . . . . . . . . . 125 [11.2 Generic interfaces concept](#page-124-2) . . . . . . . . . . . . . . . . . . . . . . . . . 125 [11.3 Example structure of Routing tables](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [11.3.1 Single and Multicast transmission via communication inter-](#page-125-1)

[11.3.2 Reception and gatewaying via communication interface mod-](#page-125-2)

[11.4 Configuration generator](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [11.4.1 CanIf and Com routing path example](#page-126-1) . . . . . . . . . . . . . 127 [11.5 Post-build considerations](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 129

[A Not applicable requirements](#page-129-0) 130

[B Change history of AUTOSAR traceable items](#page-130-0) 131

[lease R22-11](#page-130-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [B.1.1 Added Specification Items in R22-11](#page-130-2) . . . . . . . . . . . . . . 131 [B.1.2 Changed Specification Items in R22-11](#page-130-3) . . . . . . . . . . . . 131 [B.1.3 Deleted Specification Items in R22-11](#page-131-0) . . . . . . . . . . . . . 132 [B.1.4 Added Constraints in R22-11](#page-131-1) . . . . . . . . . . . . . . . . . . 132 [B.1.5 Changed Constraints in R22-11](#page-131-2) . . . . . . . . . . . . . . . . 132 [B.1.6 Deleted Constraints in R22-11](#page-131-3) . . . . . . . . . . . . . . . . . 132

[lease R23-11](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133 [B.2.1 Added Specification Items in R23-11](#page-132-1) . . . . . . . . . . . . . . 133 [B.2.2 Changed Specification Items in R23-11](#page-132-2) . . . . . . . . . . . . 133 [B.2.3 Deleted Specification Items in R23-11](#page-132-3) . . . . . . . . . . . . . 133 [B.2.4 Added Constraints in R23-11](#page-132-4) . . . . . . . . . . . . . . . . . . 133 [B.2.5 Changed Constraints in R23-11](#page-132-5) . . . . . . . . . . . . . . . . 133 [B.2.6 Deleted Constraints in R23-11](#page-132-6) . . . . . . . . . . . . . . . . . 133

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-130-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-132-0)

12 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[face modules](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 126

[ules](#page-125-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 126

<span id="page-12-0"></span>**1 Introduction and functional overview**

tocol Data Units) using the following module types:

module and lower layer communication interface module).

(CDDs) as upper or lower layer modules of the PDU Router.

• I-PDU Multiplexer and Communication Interface modules.

of upper and lower layer pairs is listed below:

PDU Multiplexer,

<span id="page-12-1"></span>**1.1 AUTOSAR architecture**

(PduR) module.

FrNm;

This specification describes the functionality and APIs of the AUTOSAR PDU Router

The PDU Router module provides services for routing I-PDUs (Interaction Layer Pro-

• Communication interface modules, that use the <Provider:Up> or <Provider:Lo> APIs, e.g. Com, IPduM, LinIf, CanIf, CanNm, FrIf and

• Transport Protocol modules, that use the <Provider:UpTp> or <Provider:Lo

Tp> APIs, e.g. J1939Tp, LinTp (part of LinIf), CanTp, FrTp, Com, Dcm.

I-PDU is routed dynamically during run-time, e.g. dependent on its payload.

The routing of I-PDUs is performed based on statically defined I-PDU identifiers. No

The location of related modules can be "upper" (e.g. Dlt, Dcm, Com, IpduM) and/or "lower" (CanIf, FrIf, LinTp, IpduM, CanNm, FrNm). Note that the IpduM is listed as an upper and a lower module because it has two different roles (lower: communication between Com module and IpduM module, upper: communication between IpduM

The PDU Router module is based on a generic approach of interfaced modules. The module that is interfaced is configured in the PDU Router module configuration. The listed modules in parenthesis in the previous paragraph are just examples, and not an exhaustive list. The PDU Router can be easily configured to support other upper and lower layer modules. This approach also allows to integrate Complex Device Drivers

The list of users of the PDU Router module is not fixed. The most common combination

• Diagnostic Communication Manager (Dcm) and Transport Protocol modules,

The PDU Router module is a central module in the AUTOSAR communication structure [\[1\]](#page-19-3). [Figure](#page-13-1) [1.1](#page-13-1) gives an overview of the AUTOSAR communication structure.

13 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• Com and Communication Interface modules, Transport Protocol modules or I-

<span id="page-13-1"></span>**Figure 1.1: CommunicationStructure**

The PDU Router module is part of the AUTOSAR Basic SW, and is mandatory instan-

14 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-13-0"></span>**1.2 PDU Router module function overview**

The detailed PDU Router module structure is shown in [Figure](#page-14-1) [1.2.](#page-14-1)

tiated in every AUTOSAR ECU.

<span id="page-14-1"></span>**Figure 1.2: Detailed PDU Router Structure showing FlexRAy, CAN and LIN**

• The **PDU Router routing paths**: static routing paths describing the routing attributes for each I-PDU to be routed. The routing paths can be (if supported) updated post-build loadable in the programming state of the ECU or selected when initializing the PDU Router by post-build selectable (see section [10.1.1\)](#page-98-2).

• The **PDU Router Engine**: the actual code performing routing actions according to the PDU Router routing paths. The PDU Router Engine has to deal with:

I-PDUs are identified by static I-PDU IDs. The PDU Router module determines the destination of an I-PDU by using the I-PDU ID in a static configuration table. I-PDUs are used for the data exchange of the modules directly above the PDU Router module, e.g. the Com module and Dcm module. The routing operation of the PDU Router module does not modify the I-PDU, it simply forwards the I-PDU to the destination module. In case of TP gatewaying, forwarding the I-PDU to the destinaiton(s) may

15 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**–** Translating the source I-PDU ID to the destination I-PDU ID (e.g. PduR\_Com Transmit to CanIf\_Transmit, PduR\_CanIfTxConfirmation to Com\_

**–** Routing the I-PDU from source(s) to destination(s),

start before the full I-PDU is received ("**on-the-fly gatewaying**").

The PDU Router module mainly consists of two parts:

TxConfirmation).

<span id="page-14-0"></span>**1.3 I-PDU handling**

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

16 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

17 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

<span id="page-17-0"></span>**2 Acronyms and abbreviations**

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

18 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

19 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Abbreviation: Description:

<LoTp> Lower layer Transport Protocol module.

<module> Any type of module <...>.

<span id="page-19-0"></span>**3 Related documentation**

<span id="page-19-3"></span>[1] Layered Software Architecture

<span id="page-19-5"></span>[3] Requirements on Gateway

<span id="page-19-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-19-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_IPDUMultiplexer

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-19-9"></span>[7] Specification of Communication Stack Types

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on Basic Software modules [\[2\]](#page-19-4), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

20 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SRS\_Gateway

<span id="page-19-6"></span>[4] Specification of I-PDU Multiplexer

<span id="page-19-7"></span>[5] List of Basic Software Modules

<span id="page-19-10"></span>[8] Guide to BSW Distribution

<span id="page-19-2"></span>**3.2 Related specification**

quired specification for PDU Router.

also valid for PDU Router.

<span id="page-19-8"></span>[6] Specification of ECU Configuration

<span id="page-20-0"></span>**4 Constraints and assumptions**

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

21 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

If the I-PDU fan-out is performed by the PDU Router, this has further consequences

the upper layer module is not aware how many destinations there are:

the last TxConfirmation from destination lower layer.

layer only if all destination lower layers return E\_OK.

all the I-PDUs were transmitted successfully or not).

• Starting and stopping of I-PDU groups affects all destinations.

least one destination lower layer reports E\_OK.

<span id="page-20-1"></span>**4.1 Limitations**

vice versa,

The PDU Router module does not:

• change or modify the I-PDU,

layer module, e.g. the Com module).

<span id="page-20-2"></span>**4.1.1 Limitations on supported functionality**

for the Com as upper layer module:

• Update bits will not work.

Note that above limitations are not set as requirements since they do not concern functionality provided by the PduR module. But implication of the use of the PduR

If the I-PDU fan-in is performed by the PDU Router, update bits and I-PDU sequence

The PDU Router module has not been specified to work with MOST communication network. Thus the applicability to multimedia and telematic car domains may be limited.

22 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The PDU Router is used in all ECUs where communication is necessary.

module will affect these functionalities.

counter will not work with Com module.

<span id="page-21-0"></span>**4.2 Applicability to car domains**

<span id="page-22-0"></span>**5 Dependencies to other modules**

Communication Interface modules:

Transport Protocol Modules:

Transmit)

Transmit)

ceive)

modules:

<span id="page-22-1"></span>**5.1 File structure**

<span id="page-22-2"></span>**5.1.1 Code file structure**

mit)

The PDU Router module depends on the APIs and capabilities of the used communication hardware abstraction layer modules and the used communication service layer

• <Lo>\_Transmit (e.g. CanIf\_Transmit, FrIf\_Transmit, LinIf\_Trans-

• <LoTp>\_Transmit (e.g. CanTp\_Transmit, FrTp\_Transmit, LinTp\_

• <LoTp>\_CancelTransmit (e.g. CanTp\_CancelTransmit, FrTp\_Cancel

• <LoTp>\_CancelReceive (e.g. CanTp\_CancelReceive, FrTp\_CancelRe-

Upper layer modules which process I-PDUs originating from Communication Interface

For details refer to the Chapter 5.1.6 "Code file structure" in [\[2,](#page-19-4) SWS\_BSWGeneral].

23 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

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

<span id="page-23-4"></span>**[SWS\_PduR\_00216]** dThe PDU Router module shall provide the functions used by the

Example: If CanIf, CanTp and FrIf are used then the PDU Router module shall provide

<span id="page-23-3"></span>**[SWS\_PduR\_00802]** dThe PduR implementation shall include Det.h.c*[\(SRS\\_BSW\\_-](#page-24-1)*

<span id="page-23-2"></span>**[SWS\_PduR\_00762]** dAll PDU Router header files shall contain a software and speci-

This structure allows the separation between platform, compiler and implementation specific definitions and declarations from general definitions as well as the separation

For details refer to the chapter 5.1.8 "Version Check" in [\[2,](#page-19-4) SWS\_BSWGeneral].

24 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

allow integration to other modules the following structure is needed.

different modules in separate header files.c*[\(SRS\\_BSW\\_00415\)](#page-25-0)*

PduR\_CanIf.h, PduR\_CanTp.h and PduR\_FrIf.h.

fication version number.c*[\(SRS\\_BSW\\_00003\)](#page-24-2)*

of source code and configuration.

<span id="page-23-1"></span>**5.2 Version check**

<span id="page-23-0"></span>**5.1.2 Header file structure**

*[00350\)](#page-24-1)*

<span id="page-24-0"></span>**6 Requirements Tracing**

<span id="page-24-2"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-24-13"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-24-7"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-24-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-24-1"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-24-14"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-24-8"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-24-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-24-3"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

they require

post-build configuration

<span id="page-24-15"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-24-9"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

The following table reference the requirements specified in [\[2\]](#page-19-4) and [\[3\]](#page-19-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_PduR\\_00762\]](#page-23-2)

[\[SWS\\_PduR\\_00334\]](#page-68-4)

[\[SWS\\_PduR\\_00333\]](#page-66-4)

[\[SWS\\_PduR\\_00802\]](#page-23-3)

[\[SWS\\_PduR\\_00334\]](#page-68-4)

[\[SWS\\_PduR\\_00743\]](#page-66-5)

[\[SWS\\_PduR\\_00743\]](#page-66-5)

[\[SWS\\_PduR\\_00771\]](#page-67-3)

[\[SWS\\_PduR\\_00743\]](#page-66-5) [\[SWS\\_PduR\\_00771\]](#page-67-3)

[\[SWS\\_PduR\\_00341\]](#page-69-3) [\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00375\]](#page-76-2) [\[SWS\\_PduR\\_00381\]](#page-78-1) [\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00504\]](#page-58-1) [\[SWS\\_PduR\\_00507\]](#page-76-3) [\[SWS\\_PduR\\_00512\]](#page-75-2) [\[SWS\\_PduR\\_00518\]](#page-77-1) [\[SWS\\_PduR\\_00615\]](#page-70-2) [\[SWS\\_PduR\\_00617\]](#page-70-3) [\[SWS\\_PduR\\_00767\]](#page-72-2) [\[SWS\\_PduR\\_00769\]](#page-72-3) [\[SWS\\_PduR\\_00800\]](#page-124-3)

[\[SWS\\_PduR\\_00100\]](#page-59-4) [\[SWS\\_PduR\\_00221\]](#page-60-4) [\[SWS\\_PduR\\_00647\]](#page-70-4) [\[SWS\\_PduR\\_00648\]](#page-70-5) [\[SWS\\_PduR\\_00649\]](#page-71-3) [\[SWS\\_PduR\\_00716\]](#page-71-4)

[\[SWS\\_PduR\\_00424\]](#page-80-0) [\[SWS\\_PduR\\_91001\]](#page-79-4)

[\[SWS\\_PduR\\_00241\]](#page-67-4) [\[SWS\\_PduR\\_00281\]](#page-98-3) [\[SWS\\_PduR\\_00295\]](#page-98-4) [\[SWS\\_PduR\\_00296\]](#page-98-5)

[\[SWS\\_PduR\\_00119\]](#page-55-0) [\[SWS\\_PduR\\_00308\]](#page-55-1) [\[SWS\\_PduR\\_00324\]](#page-55-2) [\[SWS\\_PduR\\_00325\]](#page-55-3) [\[SWS\\_PduR\\_00326\]](#page-55-4) [\[SWS\\_PduR\\_00328\]](#page-55-5) [\[SWS\\_PduR\\_00330\]](#page-55-6) [\[SWS\\_PduR\\_00644\]](#page-54-2) [\[SWS\\_PduR\\_00645\]](#page-55-7) [\[SWS\\_PduR\\_00742\]](#page-68-5)

requirement this means that this requirement is not fulfilled by this document.

<span id="page-24-10"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_PduR\\_00654\]](#page-67-2) [\[SWS\\_PduR\\_00742\]](#page-68-5)

<span id="page-24-4"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_PduR\\_00334\]](#page-68-4) [\[SWS\\_PduR\\_00338\]](#page-69-2)

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

Modules shall check passed API

<span id="page-24-12"></span><span id="page-24-5"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_PduR\\_00742\]](#page-68-5) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_PduR\\_00100\]](#page-59-4)

> Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

5

25 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

parameters for validity

development errors.

version and identification information

4

[\[SWS\\_PduR\\_00338\]](#page-69-2)

[\[SWS\\_PduR\\_00338\]](#page-69-2)

[\[SWS\\_PduR\\_00334\]](#page-68-4)

[\[SWS\\_PduR\\_00216\]](#page-23-4)

[\[SWS\\_PduR\\_00841\]](#page-61-2)

[\[SWS\\_PduR\\_00295\]](#page-98-4)

[\[SWS\\_PduR\\_00766\]](#page-31-2)

[\[SWS\\_PduR\\_00764\]](#page-126-2)

[\[SWS\\_PduR\\_00241\]](#page-67-4) [\[SWS\\_PduR\\_00743\]](#page-66-5)

[\[SWS\\_PduR\\_00296\]](#page-98-5) [\[SWS\\_PduR\\_00308\]](#page-55-1) [\[SWS\\_PduR\\_00328\]](#page-55-5) [\[SWS\\_PduR\\_00330\]](#page-55-6)

[\[SWS\\_PduR\\_00161\]](#page-31-0) [\[SWS\\_PduR\\_00162\]](#page-31-1)

[\[SWS\\_PduR\\_00164\]](#page-34-1) [\[SWS\\_PduR\\_00255\]](#page-51-0) [\[SWS\\_PduR\\_00256\]](#page-51-1) [\[SWS\\_PduR\\_00307\]](#page-33-3) [\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00430\]](#page-39-1) [\[SWS\\_PduR\\_00436\]](#page-43-1) [\[SWS\\_PduR\\_00437\]](#page-43-2) [\[SWS\\_PduR\\_00621\]](#page-34-2) [\[SWS\\_PduR\\_00626\]](#page-39-2) [\[SWS\\_PduR\\_00627\]](#page-39-3) [\[SWS\\_PduR\\_00629\]](#page-37-2) [\[SWS\\_PduR\\_00638\]](#page-43-3) [\[SWS\\_PduR\\_00640\]](#page-45-0) [\[SWS\\_PduR\\_00665\]](#page-45-1) [\[SWS\\_PduR\\_00666\]](#page-45-2) [\[SWS\\_PduR\\_00667\]](#page-45-3) [\[SWS\\_PduR\\_00669\]](#page-51-2) [\[SWS\\_PduR\\_00670\]](#page-51-3) [\[SWS\\_PduR\\_00744\]](#page-34-3) [\[SWS\\_PduR\\_00745\]](#page-39-4) [\[SWS\\_PduR\\_00746\]](#page-44-0) [\[SWS\\_PduR\\_00783\]](#page-46-0) [\[SWS\\_PduR\\_00784\]](#page-44-1) [\[SWS\\_PduR\\_00785\]](#page-33-4) [\[SWS\\_PduR\\_00786\]](#page-45-4) [\[SWS\\_PduR\\_00787\]](#page-33-5) [\[SWS\\_PduR\\_00788\]](#page-50-1) [\[SWS\\_PduR\\_00793\]](#page-44-2) [\[SWS\\_PduR\\_00807\]](#page-50-2) [\[SWS\\_PduR\\_00808\]](#page-49-1)

[\[SWS\\_PduR\\_00287\]](#page-54-3) [\[SWS\\_PduR\\_00619\]](#page-54-4)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

<span id="page-25-5"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_PduR\\_00100\]](#page-59-4)

execute a service offered by a BSW module in different partitions

<span id="page-25-7"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_PduR\\_00841\]](#page-61-2)

reconfigured while the configuration table to be reconfigured is not in use

shall be updateable at post-build time

shall be defined for gateways

with transparency between layers

shall be scalable to zero in case no

5

26 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-25-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-25-11"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-25-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

the API

<span id="page-25-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-25-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-25-6"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently

<span id="page-25-12"></span>**[SRS\_GTW\_06002]** The Routing Configuration

<span id="page-25-1"></span>**[SRS\_GTW\_06003]** Static Routing Configuration

<span id="page-25-2"></span>**[SRS\_GTW\_06012]** PDU router shall route non-TP PDUs

<span id="page-25-3"></span>**[SRS\_GTW\_06020]** The PDU Router resource usage

PDU gateway

<span id="page-25-4"></span>**[SRS\_GTW\_06001]** Gateway shall be only be

implementation

[\[SWS\\_PduR\\_00299\]](#page-40-0) [\[SWS\\_PduR\\_00301\]](#page-40-1) [\[SWS\\_PduR\\_00317\]](#page-49-2) [\[SWS\\_PduR\\_00375\]](#page-76-2) [\[SWS\\_PduR\\_00381\]](#page-78-1) [\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00428\]](#page-35-1) [\[SWS\\_PduR\\_00429\]](#page-36-0) [\[SWS\\_PduR\\_00507\]](#page-76-3) [\[SWS\\_PduR\\_00512\]](#page-75-2) [\[SWS\\_PduR\\_00518\]](#page-77-1) [\[SWS\\_PduR\\_00549\]](#page-35-2) [\[SWS\\_PduR\\_00551\]](#page-48-0) [\[SWS\\_PduR\\_00625\]](#page-39-5) [\[SWS\\_PduR\\_00629\]](#page-37-2) [\[SWS\\_PduR\\_00634\]](#page-40-2) [\[SWS\\_PduR\\_00637\]](#page-48-1) [\[SWS\\_PduR\\_00638\]](#page-43-3) [\[SWS\\_PduR\\_00673\]](#page-35-3) [\[SWS\\_PduR\\_00687\]](#page-51-4) [\[SWS\\_PduR\\_00689\]](#page-52-1) [\[SWS\\_PduR\\_00696\]](#page-48-2) [\[SWS\\_PduR\\_00697\]](#page-48-3) [\[SWS\\_PduR\\_00705\]](#page-48-4) [\[SWS\\_PduR\\_00707\]](#page-49-3) [\[SWS\\_PduR\\_00708\]](#page-49-4) [\[SWS\\_PduR\\_00727\]](#page-54-5) [\[SWS\\_PduR\\_00740\]](#page-48-5) [\[SWS\\_PduR\\_00767\]](#page-72-2) [\[SWS\\_PduR\\_00789\]](#page-50-3) [\[SWS\\_PduR\\_00790\]](#page-50-4) [\[SWS\\_PduR\\_00791\]](#page-50-5) [\[SWS\\_PduR\\_00792\]](#page-50-6) [\[SWS\\_PduR\\_00794\]](#page-47-0) [\[SWS\\_PduR\\_00797\]](#page-32-2) [\[SWS\\_PduR\\_00798\]](#page-32-3) [\[SWS\\_PduR\\_00799\]](#page-51-5) [\[SWS\\_PduR\\_00808\]](#page-49-1) [\[SWS\\_PduR\\_00813\]](#page-48-6) [\[SWS\\_PduR\\_00814\]](#page-49-5) [\[SWS\\_PduR\\_00815\]](#page-49-6) [\[SWS\\_PduR\\_00911\]](#page-50-7) [\[SWS\\_PduR\\_00912\]](#page-36-1) [\[SWS\\_PduR\\_00913\]](#page-36-2) [\[SWS\\_PduR\\_00914\]](#page-36-3) [\[SWS\\_PduR\\_00915\]](#page-36-4) [\[SWS\\_PduR\\_00916\]](#page-36-5) [\[SWS\\_PduR\\_00917\]](#page-36-6)

[\[SWS\\_PduR\\_00551\]](#page-48-0) [\[SWS\\_PduR\\_00631\]](#page-41-0) [\[SWS\\_PduR\\_00632\]](#page-41-1) [\[SWS\\_PduR\\_00633\]](#page-38-1) [\[SWS\\_PduR\\_00701\]](#page-53-1) [\[SWS\\_PduR\\_00717\]](#page-57-0) [\[SWS\\_PduR\\_00724\]](#page-53-2) [\[SWS\\_PduR\\_00765\]](#page-41-2) [\[SWS\\_PduR\\_00789\]](#page-50-3) [\[SWS\\_PduR\\_00790\]](#page-50-4) [\[SWS\\_PduR\\_00791\]](#page-50-5) [\[SWS\\_PduR\\_00792\]](#page-50-6) [\[SWS\\_PduR\\_00812\]](#page-41-3) [\[SWS\\_PduR\\_00911\]](#page-50-7) [\[SWS\\_PduR\\_00912\]](#page-36-1) [\[SWS\\_PduR\\_00913\]](#page-36-2) [\[SWS\\_PduR\\_00914\]](#page-36-3) [\[SWS\\_PduR\\_00915\]](#page-36-4)

[\[SWS\\_PduR\\_00164\]](#page-34-1) [\[SWS\\_PduR\\_00436\]](#page-43-1) [\[SWS\\_PduR\\_00633\]](#page-38-1) [\[SWS\\_PduR\\_00701\]](#page-53-1) [\[SWS\\_PduR\\_00717\]](#page-57-0) [\[SWS\\_PduR\\_00723\]](#page-53-3)

[\[SWS\\_PduR\\_00255\]](#page-51-0) [\[SWS\\_PduR\\_00303\]](#page-44-3) [\[SWS\\_PduR\\_00306\]](#page-44-4) [\[SWS\\_PduR\\_00307\]](#page-33-3) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00430\]](#page-39-1) [\[SWS\\_PduR\\_00640\]](#page-45-0) [\[SWS\\_PduR\\_00662\]](#page-45-5) [\[SWS\\_PduR\\_00663\]](#page-57-1) [\[SWS\\_PduR\\_00665\]](#page-45-1) [\[SWS\\_PduR\\_00666\]](#page-45-2) [\[SWS\\_PduR\\_00667\]](#page-45-3) [\[SWS\\_PduR\\_00669\]](#page-51-2) [\[SWS\\_PduR\\_00670\]](#page-51-3) [\[SWS\\_PduR\\_00746\]](#page-44-0) [\[SWS\\_PduR\\_00783\]](#page-46-0) [\[SWS\\_PduR\\_00784\]](#page-44-1) [\[SWS\\_PduR\\_00785\]](#page-33-4) [\[SWS\\_PduR\\_00786\]](#page-45-4) [\[SWS\\_PduR\\_00787\]](#page-33-5) [\[SWS\\_PduR\\_00793\]](#page-44-2) [\[SWS\\_PduR\\_00809\]](#page-46-2)

[\[SWS\\_PduR\\_00280\]](#page-69-4) [\[SWS\\_PduR\\_00281\]](#page-98-3) [\[SWS\\_PduR\\_00341\]](#page-69-3) [\[SWS\\_PduR\\_00771\]](#page-67-3)

[\[SWS\\_PduR\\_00207\]](#page-36-7) [\[SWS\\_PduR\\_00432\]](#page-40-3) [\[SWS\\_PduR\\_00623\]](#page-35-4) [\[SWS\\_PduR\\_00626\]](#page-39-2) [\[SWS\\_PduR\\_00661\]](#page-39-6) [\[SWS\\_PduR\\_00676\]](#page-40-4) [\[SWS\\_PduR\\_00700\]](#page-53-4) [\[SWS\\_PduR\\_00701\]](#page-53-1)

[\[SWS\\_PduR\\_00810\]](#page-57-2)

[\[SWS\\_PduR\\_00160\]](#page-30-1)

[\[SWS\\_PduR\\_00221\]](#page-60-4)

4

**Requirement Description Satisfied by**

<span id="page-26-1"></span>**[SRS\_GTW\_06026]** Data buffers for TP shall be provided on request

<span id="page-26-5"></span>**[SRS\_GTW\_06029]** The PDU Router shall be able to

<span id="page-26-3"></span>**[SRS\_GTW\_06030]** Routing of non-TP PDUs to more

<span id="page-26-2"></span>**[SRS\_GTW\_06032]** The non-TP transmit buffering

<span id="page-26-0"></span>**[SRS\_GTW\_06049]** PDU buffer content shall be

read this data

for unknown PDU-ID

<span id="page-26-7"></span>**[SRS\_GTW\_06097]** A Routing Configuration shall

<span id="page-26-6"></span>**[SRS\_GTW\_06103]** PDU Router error shall be provided

<span id="page-26-4"></span>**[SRS\_GTW\_06104]** PDU Router error shall be provided

the PDU Router

support routing of TP PDUs independent from the source to more

than one destination independent from the source shall be supported by

strategy shall be configured for each PDU to be routed by the PDU Router

consistent during the time needed to

be identified by an unique ID number

for local reception or transmission

5

27 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

than one destinations

[\[SWS\\_PduR\\_00256\]](#page-51-1) [\[SWS\\_PduR\\_00640\]](#page-45-0) [\[SWS\\_PduR\\_00662\]](#page-45-5) [\[SWS\\_PduR\\_00687\]](#page-51-4) [\[SWS\\_PduR\\_00689\]](#page-52-1) [\[SWS\\_PduR\\_00705\]](#page-48-4) [\[SWS\\_PduR\\_00732\]](#page-54-6) [\[SWS\\_PduR\\_00788\]](#page-50-1) [\[SWS\\_PduR\\_00790\]](#page-50-4) [\[SWS\\_PduR\\_00791\]](#page-50-5) [\[SWS\\_PduR\\_00792\]](#page-50-6) [\[SWS\\_PduR\\_00799\]](#page-51-5) [\[SWS\\_PduR\\_00807\]](#page-50-2) [\[SWS\\_PduR\\_00815\]](#page-49-6) [\[SWS\\_PduR\\_00912\]](#page-36-1) [\[SWS\\_PduR\\_00913\]](#page-36-2) [\[SWS\\_PduR\\_00914\]](#page-36-3) [\[SWS\\_PduR\\_00915\]](#page-36-4)

[\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00767\]](#page-72-2)

[\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00767\]](#page-72-2)

[\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00767\]](#page-72-2) [\[SWS\\_PduR\\_00769\]](#page-72-3)

[\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00800\]](#page-124-3)

[\[SWS\\_PduR\\_00615\]](#page-70-2) [\[SWS\\_PduR\\_00617\]](#page-70-3) [\[SWS\\_PduR\\_00647\]](#page-70-4) [\[SWS\\_PduR\\_00648\]](#page-70-5) [\[SWS\\_PduR\\_00649\]](#page-71-3) [\[SWS\\_PduR\\_00654\]](#page-67-2) [\[SWS\\_PduR\\_00663\]](#page-57-1) [\[SWS\\_PduR\\_00709\]](#page-68-6) [\[SWS\\_PduR\\_00710\]](#page-52-2) [\[SWS\\_PduR\\_00715\]](#page-57-3) [\[SWS\\_PduR\\_00716\]](#page-71-4) [\[SWS\\_PduR\\_00717\]](#page-57-0) [\[SWS\\_PduR\\_00726\]](#page-53-5) [\[SWS\\_PduR\\_00810\]](#page-57-2) [\[SWS\\_PduR\\_00891\]](#page-56-4) [\[SWS\\_PduR\\_00892\]](#page-56-5) [\[SWS\\_PduR\\_00894\]](#page-56-6) [\[SWS\\_PduR\\_00895\]](#page-56-7) [\[SWS\\_PduR\\_00896\]](#page-71-5) [\[SWS\\_PduR\\_00897\]](#page-56-8) [\[SWS\\_PduR\\_00898\]](#page-57-4) [\[SWS\\_PduR\\_00899\]](#page-70-6)

[\[SWS\\_PduR\\_00375\]](#page-76-2) [\[SWS\\_PduR\\_00381\]](#page-78-1) [\[SWS\\_PduR\\_00507\]](#page-76-3) [\[SWS\\_PduR\\_00512\]](#page-75-2) [\[SWS\\_PduR\\_00518\]](#page-77-1) [\[SWS\\_PduR\\_00800\]](#page-124-3)

[\[SWS\\_PduR\\_00700\]](#page-53-4) [\[SWS\\_PduR\\_00701\]](#page-53-1) [\[SWS\\_PduR\\_00710\]](#page-52-2) [\[SWS\\_PduR\\_00721\]](#page-52-3) [\[SWS\\_PduR\\_00722\]](#page-53-6) [\[SWS\\_PduR\\_00723\]](#page-53-3) [\[SWS\\_PduR\\_00724\]](#page-53-2) [\[SWS\\_PduR\\_00726\]](#page-53-5) [\[SWS\\_PduR\\_00727\]](#page-54-5) [\[SWS\\_PduR\\_00732\]](#page-54-6) [\[SWS\\_PduR\\_00736\]](#page-54-7) [\[SWS\\_PduR\\_00769\]](#page-72-3)

[\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2)

[\[SWS\\_PduR\\_00369\]](#page-74-3)

[\[SWS\\_PduR\\_00670\]](#page-51-3)

[\[SWS\\_PduR\\_00769\]](#page-72-3)

[\[SWS\\_PduR\\_00769\]](#page-72-3)

4

**Requirement Description Satisfied by**

<span id="page-27-0"></span>**[SRS\_GTW\_06105]** PDU Router error shall be provided in gateway case

<span id="page-27-2"></span>**[SRS\_GTW\_06106]** PDU Router error shall be provided

<span id="page-27-5"></span>**[SRS\_GTW\_06114]** The PDU Router provides an

<span id="page-27-6"></span>**[SRS\_GTW\_06115]** The PDU Router provides an

<span id="page-27-7"></span>**[SRS\_GTW\_06116]** The PDU Router provides an

<span id="page-27-8"></span>**[SRS\_GTW\_06117]** The PDU Router provides an

functionality

<span id="page-27-4"></span>**[SRS\_GTW\_06120]** A predefined set of PDUs shall be

<span id="page-27-10"></span>**[SRS\_GTW\_06121]** J1939 TP as an alternative to CAN

<span id="page-27-3"></span>**[SRS\_GTW\_06122]** The PDU Router shall provide a

<span id="page-27-9"></span>**[SRS\_GTW\_06123]** The PDU Router shall provide an

transmission

networking

for FIFO handling

interface (API) for usage by COM, to use the PDU Router functionality

interface (API) for usage by DCM, to use the PDU Router functionality

interface (API) for usage by IpduM, to use the PDU Router functionality

interface (API) for usage by bus interfaces, to use the PDU Router

<span id="page-27-1"></span>**[SRS\_GTW\_06119]** Confirmation in case of multicast [\[SWS\\_PduR\\_00589\]](#page-38-2)

enabled and disabled if required

TP (ISO 15765-2) shall be supported

method that enables COM layer to request cancellation of I-PDU

interface (API) for usage by bus network management, to use the PDU Router functionality for partial

5

28 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[\[SWS\\_PduR\\_00317\]](#page-49-2) [\[SWS\\_PduR\\_00551\]](#page-48-0) [\[SWS\\_PduR\\_00637\]](#page-48-1) [\[SWS\\_PduR\\_00663\]](#page-57-1) [\[SWS\\_PduR\\_00687\]](#page-51-4) [\[SWS\\_PduR\\_00689\]](#page-52-1) [\[SWS\\_PduR\\_00696\]](#page-48-2) [\[SWS\\_PduR\\_00697\]](#page-48-3) [\[SWS\\_PduR\\_00705\]](#page-48-4) [\[SWS\\_PduR\\_00707\]](#page-49-3) [\[SWS\\_PduR\\_00708\]](#page-49-4) [\[SWS\\_PduR\\_00740\]](#page-48-5) [\[SWS\\_PduR\\_00794\]](#page-47-0) [\[SWS\\_PduR\\_00797\]](#page-32-2) [\[SWS\\_PduR\\_00798\]](#page-32-3) [\[SWS\\_PduR\\_00799\]](#page-51-5) [\[SWS\\_PduR\\_00808\]](#page-49-1) [\[SWS\\_PduR\\_00810\]](#page-57-2) [\[SWS\\_PduR\\_00811\]](#page-49-7) [\[SWS\\_PduR\\_00813\]](#page-48-6) [\[SWS\\_PduR\\_00814\]](#page-49-5) [\[SWS\\_PduR\\_00815\]](#page-49-6)

[\[SWS\\_PduR\\_00218\]](#page-37-3) [\[SWS\\_PduR\\_00589\]](#page-38-2) [\[SWS\\_PduR\\_00701\]](#page-53-1) [\[SWS\\_PduR\\_00765\]](#page-41-2) [\[SWS\\_PduR\\_00912\]](#page-36-1) [\[SWS\\_PduR\\_00913\]](#page-36-2) [\[SWS\\_PduR\\_00914\]](#page-36-3) [\[SWS\\_PduR\\_00915\]](#page-36-4)

[\[SWS\\_PduR\\_00901\]](#page-34-4) [\[SWS\\_PduR\\_00902\]](#page-34-5)

[\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00767\]](#page-72-2) [\[SWS\\_PduR\\_00769\]](#page-72-3)

[\[SWS\\_PduR\\_CONSTR\\_00920\]](#page-32-4)

4

**Table 6.1: RequirementsTracing**

29 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Requirement Description Satisfied by**

shall be configured for each PDU to be routed by the PDU Router

shall behave such that the source module does not need to know that there is more than one destination

than one source to one destination using a FIFO shall be supported by

interface (API) for usage by Dds, to use the PDU Router functionality

<span id="page-28-1"></span>**[SRS\_GTW\_06124]** The TP transmit buffering strategy

<span id="page-28-3"></span>**[SRS\_GTW\_06125]** Multicast implementation in PduR

<span id="page-28-2"></span>**[SRS\_GTW\_06126]** Routing of non-TP PDUs from more

<span id="page-28-0"></span>**[SRS\_GTW\_06130]** The PDU Router provides an

module configured

the PDU Router

<span id="page-29-0"></span>**7 Functional Specification**

(upper layer modules), see [Figure](#page-13-1) [1.1.](#page-13-1)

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

Default Error Tracer module.c*()*

The PDU Router module is an I-PDU transfer unit placed above Communication Interface and Transport Protocol modules (lower layer modules) and below Com and Dcm

Beside the PDU Router module there is the I-PDU Multiplexer (IpduM) module [\[4\]](#page-19-6) that provides support for multiplexed I-PDUs. The IpduM has to be considered as an upper layer module when it calls the PDU Router module to Transmit multiplexed I-PDUs or when it is called by the PDU Router module for the RxIndication or TxConfirmation of multiplexed I-PDUs or to provide data via TriggerTransmit. In case the IpduM calls the PDU Router module to forward a TxConfirmation or an RxIndication to an upper layer (e.g. Com) or when it is called by the PDU Router module to update an I-PDU belonging to a multiplexed I-PDU it has to be considered as lower

From the ECU point of view, the PDU Router module can perform three different

**–** receive I-PDUs from one lower layer module and forward them to one or

**–** receive I-PDUs from multiple lower layer modules and forward them to one

1. receive I-PDUs from a Communication Interface module and transmit the I-PDUs immediately via the same or other Communication Interface mod-

2. receive I-PDUs from a Transport Protocol module and transmit the I-PDUs

3. receive I-PDUs from multiple lower layer Communication Interface/Transport Protocol modules and transmit the I-PDU to one lower layer communication

The combination of PDU Reception and PDU Gateway is allowed. Example: The Com module is receiving an I-PDU in the same time that it is gatewayed to another lower layer module. However the combination of PDU Reception and fan-in PDU Gatewaying

<span id="page-29-1"></span>**[SWS\_PduR\_00824]** dWhen the PduR reports a development, runtime, or transient error, it shall use the moduleId of the caller module as instanceId when calling the

30 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• **PDU Transmission from local module(s)**: transmit I-PDUs to one or more lower

For example: When an error is detected during the PduR\_FrIfRxIndication, Det\_ReportError(51 (Module id of PduR), 61 (ModuleId (used as InstanceId) of

Note: The standardized module ID is found in the List of Basic Software Modules document [\[5\]](#page-19-7). The parameter [PduRBswModuleRef](#page-108-0) identifies the module used. With this information the moduleId can be retrieved in the BswModuleDescription.module

<span id="page-30-1"></span>**[SWS\_PduR\_00160]** dThe PDU Router module shall transfer an I-PDU without modification in a consistent manner from the source module to the destination module(s).c

An I-PDU is identified by the I-PDU ID and/or the symbolic name (i.e. the Symbolic NameValue of the container of the I-PDU [\[6,](#page-19-8) Specification of ECU Configuration]). For post-build the I-PDU ID is required because the I-PDU must be identified after the PDU Router module is compiled. If the PDU Router module is pre-compile (i.e. in source code) the symbolic names may be used, see [\[6,](#page-19-8) Specification of ECU Configu-

Each BSW module that handles I-PDUs and provides an API for I-PDUs must contain a list of I-PDU IDs [\[6\]](#page-19-8). This means that each called module will have a look-up table

Example: The Com module calls PduR\_ComTransmit (here the PDU Router module configuration contains the I-PDU ID), the PDU Router module will call CanIf\_Transmit (here the CanIf module configuration contains the I-PDU ID), the CanIf will call PduR\_CanIfTxConfirmation (here the PDU Router module configuration contains the I-PDU ID), and PDU Router module will call Com\_TxConfirmation (here the Com module configuration contains the I-PDU ID). The example is illustrated in the following

31 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

FrIf), 0x42, [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-59-5)) shall be called.

Id.

ration].

<span id="page-30-0"></span>**7.1 I-PDU handling**

*[\(SRS\\_GTW\\_06049\)](#page-26-0)*

identifying the I-PDU.

[Figure](#page-31-3) [7.1](#page-31-3) (only I-PDU ID is shown as parameter):

<span id="page-31-3"></span>**Figure 7.1: I-PDU ID Example**

<span id="page-31-0"></span>**[SWS\_PduR\_00161]** dThe PDU Router module shall identify a routing path uniquely by the combination of source module I-PDU ID (located in the PDU Router configuration) and destination I-PDU IDs (located in the called destination module configurations).c

<span id="page-31-2"></span>**[SWS\_PduR\_00766]** dThe PDU Router module shall convert the I-PDU ID to the destination module(s) for both Transmit path and TxConfirmation/RxIndication

Example: The Com module transmits an I-PDU to CanIf and LinIf. The PduR\_Com Transmit is called. The PDU Router module will convert the source I-PDU ID (PDU Router module configuration) to one I-PDU ID for LinIf (LinIf module configuration) and one I-PDU ID for CanIf (CanIf module configuration). The PduInfoType value received from the Com module is copied to the CanIf and LinIf modules without

Example: The LinIf will call PduR\_LinIfTxConfirmation with an I-PDU ID and, dependent on the success of the transmission, with a [result](#page-74-4) E\_OK (successful transmission) or E\_NOT\_OK (not successful transmission). Then the PDU Router module will convert this I-PDU ID and forward the call to Com using Com\_TxConfirmation

<span id="page-31-1"></span>**[SWS\_PduR\_00162]** dThe PDU Router module shall only route I-PDUs according to

**[SWS\_PduR\_00828]** dPduR generator (validation) shall deny configurations where I-

32 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

with the converted I-PDU ID and the received [result](#page-74-4).

the routing paths given in the configuration.c*[\(SRS\\_GTW\\_06003\)](#page-25-1)*

PDUs with different MetaDataTypes are connected by a routing path.c*()*

*[\(SRS\\_GTW\\_06003\)](#page-25-1)*

change.

path.c*[\(SRS\\_GTW\\_06003\)](#page-25-1)*

<span id="page-32-4"></span>**[SWS\_PduR\_CONSTR\_00920]**{DRAFT} dThe PDU Router shall reject the configuration if an I-PDU owned by the Dds module is routed to/from a module that is not SoAd

PduR shall be able to buffer I-PDUs. A routing path is expected to buffer I-PDUs when its related [PduRQueueDepth](#page-115-2) is set. As of today, I-PDU buffering is applicable only for gatewayed I-PDUs and for fan-in reception from multiple comunication interface

In the following chapter the term "FIFO" or "FIFO queue" is used as a synomym for the I-PDU buffer of the PduR. The following subsections explains the type of buffers, their

Buffers can be defined by [PduRBuffer](#page-123-2) container. There are two types of buffers from routhing paths' assingment point of view. [PduRBuffer](#page-123-2) which are not referred by any [PduRRoutingPath](#page-115-1) are called global buffers, while the ones which are referred by at least one [PduRRoutingPath](#page-115-1) are the dedicated buffers. Global buffers can be occupied by any [PduRRoutingPath](#page-115-1)s, while dedicated buffers can be occupied only by the [PduRRoutingPath](#page-115-1)s by which they are referred to via [PduRDestBufferRef](#page-116-0).

The main reason for having dedicated buffers is that functional diagnostic requests and especially OBD request have a very high priority and must not be delayed by buffer

<span id="page-32-2"></span>**[SWS\_PduR\_00797]** dWhen an I-PDU needs to get buffered, and the required size is not larger than the configured [PduRPduMaxLength](#page-123-3) of at least one of the free dedicated buffers ([PduRBuffer](#page-123-2) referenced by [PduRDestBufferRef](#page-116-0)), the PduR shall use that dedicated buffer with respect to [PduRQueueDepth](#page-115-2).c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_-](#page-28-1)*

<span id="page-32-3"></span>**[SWS\_PduR\_00798]** dWhen an I-PDU needs to get buffered, and the required size is larger than the configured [PduRPduMaxLength](#page-123-3) of all free dedicated buffers ([PduR-](#page-123-2)[Buffer](#page-123-2) referenced by [PduRDestBufferRef](#page-116-0)), the PduR shall dynamically allocate a suitably sized global buffer ([PduRBuffer](#page-123-2) not referenced by any [PduRDestBuffer-](#page-116-0)[Ref](#page-116-0)s) with respect of [PduRQueueDepth](#page-115-2).c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

33 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

modules to a local module. Buffering is mandatory in the following cases:

• IF gateway destinations having trigger transmit data provision,

or LdCom (see [PduRRoutingPath](#page-115-1))c*[\(SRS\\_GTW\\_06130\)](#page-28-0)*

configuration possibilities and relation to routhing paths.

allocation strategies that occur because of the lack of memory.

<span id="page-32-0"></span>**7.1.1 Buffering concept**

• TP gateways.

<span id="page-32-1"></span>**7.1.1.1 Type of buffers**

*[GTW\\_06124\)](#page-28-1)*

<span id="page-33-0"></span>**7.1.1.2 Buffering strategies**

protect those concurrent calls.

*[SRS\\_GTW\\_06032\)](#page-26-2)*

<span id="page-33-1"></span>**7.1.1.3 Buffer sharing**

*[06032\)](#page-26-2)*

number of I-PDUs a routing path can buffer.

latest entry.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

can be occupied by only one [PduRRoutingPath](#page-115-1).

<span id="page-33-2"></span>**7.1.2 I-PDU Reception to upper layer module(s)**

The type of buffering strategy is deteremined by the value of [PduRQueueDepth](#page-115-2) configuration parameter. This parameter specifies the maximum number of [PduRBuffer](#page-123-2)s a routing path can occupy simoultanously: [PduRBuffer](#page-123-2)s can be taken from the dedicated buffers and form the global buffers (for buffer types see [7.1.1.1](#page-32-1) Section). Since a [PduRBuffer](#page-123-2) can hold zero or one I-PDU, [PduRQueueDepth](#page-115-2) implicitly specifies the

If the value of [PduRQueueDepth](#page-115-2) is greater than 1, FIFO queue buffering is available. The FIFO has states, and these states may change when various PduR APIs are being called from different contexes. E.g., a [PduR\\_<SrcLo>RxIndication](#page-73-3) call could be interrupted by a [PduR\\_<DstLo>TxConfirmation](#page-74-5) call. Thus, there is a need to

<span id="page-33-4"></span>**[SWS\_PduR\_00785]** dIf [PduRQueueDepth](#page-115-2) is configured to a value greater than 1, the I-PDU buffer shall have a first in - first out (FIFO) behavior.c*[\(SRS\\_GTW\\_06012,](#page-25-2)*

<span id="page-33-5"></span>**[SWS\_PduR\_00787]** dIn case of FIFO buffering, when a new I-PDU needs to get buffered, and the FIFO queue is not empty then the new I-PDU shall be copied as

<span id="page-33-3"></span>**[SWS\_PduR\_00307]** dIn case of multicast routing the [PduRQueueDepth](#page-115-2) and the [PduRDestBufferRef](#page-116-0) can be individually configured. This means buffers of multicast destinations are independent from each other.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_-](#page-26-2)*

On configuration level, it is possible for a [PduRBuffer](#page-123-2) to be referred by multiple [PduRDestBufferRef](#page-116-0)s. Such [PduRBuffer](#page-123-2) can be occupied by any of the referrer [PduRRoutingPath](#page-115-1)s as dedicated buffer, but during runtime, at a specific moment, it

The receive operation of the PDU Router module is always finalized by an RxIndication ([PduR\\_<User:Lo>RxIndication](#page-73-3) or [PduR\\_<User:LoTp>RxIndication](#page-76-4)) from a lower layer module (Communication Interface or Transport Protocol module). The RxIndication function is originated from the lower layer either in the context of a cyclic function after polling a communication driver or in the context of an interrupt.

34 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-34-0"></span>**7.1.2.1 Communication Interface**

modules configured by the routing path.

module.c*[\(SRS\\_GTW\\_06012\)](#page-25-2)*

*[\(SRS\\_GTW\\_06126\)](#page-28-2)*

ule.c*()*

that are longer/shorter than configured.

upper layer module.c*[\(SRS\\_GTW\\_06126\)](#page-28-2)*

layer module(s).c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06030\)](#page-26-3)*

Example: An I-PDU is received on CanIf and forwarded to Com.

The source Communication Interface module indicates a received I-PDU by calling [PduR\\_<User:Lo>RxIndication](#page-73-3). The I-PDU may have multiple local destination

<span id="page-34-1"></span>**[SWS\_PduR\_00164]** dThe PDU Router module shall provide 1:n routing for an I-PDU received from a Communication Interface module and routed to one or more upper

Note: An I-PDU may be received by one or more upper layer modules in the same time

<span id="page-34-2"></span>**[SWS\_PduR\_00621]** dWhen the [PduR\\_<User:Lo>RxIndication](#page-73-3) is called the PDU Router module shall call <Up>\_RxIndication for each destination upper layer

<span id="page-34-3"></span>**[SWS\_PduR\_00744]** dIf an I-PDU received by a local module is directly forwarded, the

Since the PDU Router module will not buffer this I-PDU it does not have to reject I-PDU

<span id="page-34-4"></span>**[SWS\_PduR\_00901]** dThe PDU Router module shall provide n:1 routing for I-PDUs received from multiple communication interface modules to one upper layer module.c

<span id="page-34-5"></span>**[SWS\_PduR\_00902]** dThe PDU Router module shall optionally support a reception FIFO in case of n:1 routing from multiple communication interface modules to one

Note: If the user cannot rule out the possibility of concurrent requests for an n:1 routing

**[SWS\_PduR\_00903]** dIf [PduR\\_<User:Lo>RxIndication](#page-73-3) is called for a n:1 routing point without a FIFO configured and the <Up>\_RxIndication call of the most recent request has not returned, the PDU Router shall return immediately without calling <Up>\_RxIndication and report [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-59-5) to the DET mod-

**[SWS\_PduR\_00904]** dIf [PduR\\_<User:Lo>RxIndication](#page-73-3) is called for a n:1 routing point with a FIFO configured and the <Up>\_RxIndication call of the most recent

**[SWS\_PduR\_00905]** dAfter <DstUp>\_RxIndication, called with an I-PDU from the FIFO buffer returns, the I-PDU shall be removed from the FIFO and the next FIFO entry

35 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

as gatewayed to one or more Communication Interface destinations, see [7.1.4.](#page-42-0)

PDU Router shall not check the length of the I-PDU.c*[\(SRS\\_GTW\\_06012\)](#page-25-2)*

point, a FIFO is required to serialize the concurrent reception requests.

request has not returned, the PDU Router shall buffer the I-PDU.c*()*

shall be provided to the upper layer, if available.c*()*

<span id="page-35-0"></span>**7.1.2.2 Transport Protocol**

**module**

tination module.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

and routed to the Dcm module.

layer modules.

Cluster).

upper layer module configured per routing path.

The standard use case for reception of I-PDU through Transport Protocol is only one

In case of multiple Software Clusters, this I-PDU may also be received by several upper

Example: A functional addressed request is received from the CanTp module (residing in the Host Software Cluster) and routed to two Dcm module instances (residingin different Application Software Clusters on the same partition as the Host Software

In case source and destination reside on different partitions the inter-partition routing

**7.1.2.2.1 1:1 routing for an I-PDU received from a source transport protocol**

In case of a Transport Protocol module the PDU Router module is first notified with a start of reception notification when receiving a first frame (FF) or Single Frame (SF). This call is be forwarded to the related upper layer module by calling <Up>\_StartOf Reception. The payload of each segment (N-PDU) is to be copied in the upper layer destination module within the subsequent <Up>\_CopyRxData calls. After reception of the last N-PDU the Transport Protocol module will indicate the PDU Router module that the complete I-PDU has been received and the PDU Router module will forward this indication to the related upper layer module by calling <Up>\_TpRxIndication.

<span id="page-35-3"></span>**[SWS\_PduR\_00673]** dThe PDU Router module shall provide 1:1 routing for an I-PDU received from a source Transport Protocol module and routed to one upper layer des-

Example: A functional addressed request (in a SF) is received from the CanTp module

<span id="page-35-2"></span>**[SWS\_PduR\_00549]** dWhen a source Transport Protocol module indicates the start of a reception of a PDU that has only upper layer destination using [PduR\\_<User:LoTp>](#page-76-5) [StartOfReception](#page-76-5), the PDU Router module shall forward the request to the upper layer destination module by calling <Up>\_StartOfReception.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

<span id="page-35-4"></span>**[SWS\_PduR\_00623]** dThe PDU Router shall forward the return value of the <Up>\_ StartOfReception to the source Transport Protocol module.c*[\(SRS\\_GTW\\_06104\)](#page-26-4)*

<span id="page-35-1"></span>**[SWS\_PduR\_00428]** dWhen a source Transport Protocol module requests the PDU Router module to copy the received data using [PduR\\_<User:LoTp>CopyRx-](#page-75-3)[Data](#page-75-3), the PDU Router module shall forward the request to the upper layer destination

36 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

module by calling <Up>\_CopyRxData.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

principles described in section [7.10](#page-60-3) need to be taken in account.

<span id="page-36-0"></span>**[SWS\_PduR\_00429]** dWhen a source Transport Protocol module calls [PduR\\_-](#page-76-4) [<User:LoTp>RxIndication](#page-76-4) indicating reception of the complete I-PDU, the PDU Router module shall forward the indication to the upper layer destination mod-

<span id="page-36-7"></span>**[SWS\_PduR\_00207]** dIf the source Transport Protocol module reports an error using [PduR\\_<User:LoTp>RxIndication](#page-76-4), the PDU Router module shall not perform any error handling other than forwarding the RxIndication to the upper layer module.c

**7.1.2.2.2 1:n forwarding for an I-PDU received from a source transport protocol**

<span id="page-36-5"></span>**[SWS\_PduR\_00916]**{DRAFT} dThe PDU Router module shall provide 1:n forwarding for an IPDU received from a source Transport Protocol module and routed to several

If the I-PDU is received by more than one local upper layer modules, the forwarding to these upper layers is handled similar to direct Transport Protocol gatewaying. The PduR buffers 1:n forwarding PDUs in dedicated buffers ([PduRBuffer](#page-123-2)s) configured via [PduRDestBufferRef](#page-116-0) and informs the upper layers in the context of RxIndication.

<span id="page-36-6"></span>**[SWS\_PduR\_00917]**{DRAFT} dWhen a successful RxIndication is received by PduR from the lower layer, the module shall initiate a reception session for each configured upper layer destination: <UpTp>\_StartOfReception, <UpTp>\_CopyRxData,

<span id="page-36-1"></span>**[SWS\_PduR\_00912]**{DRAFT} dIn case of several local destinations, the PduR shall perform the error handling individually for each destination.c*[\(SRS\\_GTW\\_06026,](#page-26-1)*

The other destinations should not be affected by the error of one destination upper

<span id="page-36-2"></span>**[SWS\_PduR\_00913]**{DRAFT} dWhen an error is returned by <Provider:UpTp>\_StartOfReception for a multicast with several local destinations, the PduR shall stop the respective upper layer reception without further interaction with the upper layer.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_-](#page-27-0)*

<span id="page-36-3"></span>**[SWS\_PduR\_00914]**{DRAFT} dWhen <Provider:UpTp>StartOfReception returns BUFREQ\_OK, but the available buffer is too small to receive the whole message, the PduR shall call <Provider:UpTp>\_TpRxIndication with result = E\_NOT\_ OK for the respective upper layer module.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06029,](#page-26-5)*

<span id="page-36-4"></span>**[SWS\_PduR\_00915]**{DRAFT} dWhen <Provider:UpTp>\_CopyRxData returns an error, the PduR shall call <Provider:UpTp>\_TpRxIndication with result =

37 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

and <UpTp>\_RxIndication will be called in this order.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

ule by calling <Up>\_TpRxIndication.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

upper layer destination modules.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

*[SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06105,](#page-27-0) [SRS\\_GTW\\_06125\)](#page-28-3)*

*[\(SRS\\_GTW\\_06104\)](#page-26-4)*

layer module.

*[06105,](#page-27-0) [SRS\\_GTW\\_06125\)](#page-28-3)*

*[SRS\\_GTW\\_06105,](#page-27-0) [SRS\\_GTW\\_06125\)](#page-28-3)*

**module**

E\_NOT\_OK for the respective upper layer module.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_-](#page-26-5)*

The PduR is able to handle unknown length I-PDUs (i.e. streaming type of data) using

**[SWS\_PduR\_00821]** dIn a local receive situation, when [PduR\\_<User:LoTp>](#page-76-5) [StartOfReception](#page-76-5) is called with [TpSduLength](#page-76-6)=0, PduR shall call <Up>\_Start

The transmit operations of the lower layer destination modules are always asynchronous. This means that a transmission service request returns immediately after the I-PDU has been passed by the PDU Router module to the lower layer destination(s). If the PDU Router module is notified by lower layer destination modules via [PduR\\_<User:Lo>TxConfirmation](#page-74-5) (Communication Interface) or [PduR\\_<User:-](#page-78-2) [LoTp>TxConfirmation](#page-78-2) (Transport Protocol) after successful or failed transmission of the I-PDU, the PDU Router module will forward this confirmation to the upper layer module via <Up>\_TxConfirmation (Communication Interface) or <Up>\_TpTxCon-

The transmit operation of the PDU Router module is triggered by a PDU Transmit request from an upper layer source module and the PDU Router forwards the request

<span id="page-37-2"></span>**[SWS\_PduR\_00629]** dThe I-PDU shall not be buffered in the PDU Router module in case of PDU transmission from an upper layer source module.c*[\(SRS\\_GTW\\_06012,](#page-25-2)*

The multicast feature is separated to an own section since there are issues using this

<span id="page-37-3"></span>**[SWS\_PduR\_00218]** dIf the provided I-PDU ID represents a group of PDUs (multicast transmit request) and at least one of the forwarded transmit requests returns successfully, the function [PduR\\_<User:Up>Transmit](#page-71-6) shall return E\_OK.c*[\(SRS\\_GTW\\_-](#page-28-3)*

38 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Further requirements that are directly handled by the PDU Router module:

the TP API. The definition of unknown length is indicated by [TpSduLength](#page-76-6)=0.

*[06029,](#page-26-5) [SRS\\_GTW\\_06105,](#page-27-0) [SRS\\_GTW\\_06125\)](#page-28-3)*

OfReception with [TpSduLength](#page-76-6)=0.c*()*

firmation (Transport Protocol).

feature as described in Section [4.1.1.](#page-20-2)

to lower layer destination(s).

*[SRS\\_GTW\\_06026\)](#page-26-1)*

<span id="page-37-1"></span>**7.1.3.1 Multicast**

*[06125\)](#page-28-3)*

**7.1.2.2.3 Handling I-PDUs with unknown length**

<span id="page-37-0"></span>**7.1.3 I-PDU Transmission from upper layer module(s)**

Note that Communication Interfaces returning with E\_OK will transmit their data either

The other Transport Protocol modules may return E\_NOT\_OK, and therefore these modules will not call the [PduR\\_<User:LoTp>CopyTxData](#page-77-2). Since the upper layer source module has been informed that at least one transmission was successful, at least one Transport Protocol module will call [PduR\\_<User:LoTp>CopyTxData](#page-77-2).

<span id="page-38-1"></span>**[SWS\_PduR\_00633]** dIf there are more than one lower layer destination modules in a transmission request (1:n, n>1), all of these modules must either be Communication Interface modules or Transport Protocol modules. Not a mix of them.c*[\(SRS\\_GTW\\_-](#page-26-5)*

Example: Above requirement means basically that the Com module cannot request a transmission to CanTp and CanIf modules at the same time via PduR\_ComTransmit.

<span id="page-38-2"></span>**[SWS\_PduR\_00589]** dIn case of a multicast (1:n, n>1) Communication Interface transmission, the PDU Router shall call the transmit confirmation API of the upper layer module when the last transmit confirmation from a Communication Interface module which supports transmit confirmation has been received.c*[\(SRS\\_GTW\\_06125,](#page-28-3) [SRS\\_-](#page-27-1)*

Note: The above requirement even works if not all destinations provide TxConfirma-

Implementation note: When the source module requests a transmission and the PduR will make a multicast (1:n, n>1), all the I-PDUs in the request and the multicast will have different I-PDU IDs. Therefore the PduR must remember the I-PDU ID from the

There are three ways that I-PDUs can be transmitted on Communication Interface:

1. **Direct data provision** - where the upper layer module is calling the [PduR\\_-](#page-71-6) [<User:Up>Transmit](#page-71-6) function, the PDU Router module forwards the call to <Lo>\_Transmit and the data is copied by the lower Communication Interface

2. **Direct data provision** - where the lower Communication Interface module requests transmission of an I-PDU by using the [PduR\\_<User:Lo>Trigger-](#page-74-6)[Transmit](#page-74-6), and PDU Router module forwards the call to <Up>\_TriggerTransmit and the data is copied to the destination's buffer by the upper layer module.

3. Where the upper layer module calls the [PduR\\_<User:Up>Transmit](#page-71-6) function, the PDU Router module forwards the call to <Lo>\_Transmit and the data is not copied by the lower module (Communication Interface module). The data will later be requested by the lower layer using [PduR\\_<User:Lo>TriggerTrans-](#page-74-6)

39 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

transmission request so the transmission can be confirmed correctly.

directly or via trigger transmit.

*[06029,](#page-26-5) [SRS\\_GTW\\_06030\)](#page-26-3)*

<span id="page-38-0"></span>**7.1.3.2 Communication Interface**

module in the call.

[mit](#page-74-6).

*[GTW\\_06119\)](#page-27-1)*

tions.

The confirmation of the transmission of the I-PDU is the same for the **direct** and **trigger**

<span id="page-39-3"></span>**[SWS\_PduR\_00627]** dWhen the Communication Interface module calls [PduR\\_-](#page-74-5) [<User:Lo>TxConfirmation](#page-74-5) the PDU Router shall call <Up>\_TxConfirmation in the upper layer module and forward the transmission [result](#page-74-4) from the lower to the

<span id="page-39-4"></span>**[SWS\_PduR\_00745]** dIf the I-PDU is transmitted by an upper layer module the PDU Router module shall not check the length of the I-PDU.c*[\(SRS\\_GTW\\_06012\)](#page-25-2)*

<span id="page-39-5"></span>**[SWS\_PduR\_00625]** dWhen upper layer source module calls [PduR\\_<User:Up>](#page-71-6) [Transmit](#page-71-6) the PDU Router shall call <Lo>\_Transmit for each Communication In-

<span id="page-39-2"></span>**[SWS\_PduR\_00626]** dIf singlecast (1:1) the return value of the <Lo>\_Transmit call shall be forwarded to the upper layer source module.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_-](#page-26-4)*

The upper layer module must be informed whether it has to reset the update-bits.

<span id="page-39-1"></span>**[SWS\_PduR\_00430]** dThe PDU Router module shall forward a [PduR\\_<User:Lo>](#page-74-6) [TriggerTransmit](#page-74-6) request by the Communication Interface lower layer module to the upper layer module by calling <Up>\_TriggerTransmit.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_-](#page-26-2)*

<span id="page-39-6"></span>**[SWS\_PduR\_00661]** dThe PDU Router module shall copy the return value from the

For errors occurred using singlecast or multicast over Communication Interface modules, no specific error handling is done. Errors in return values are forwarded to the

Transmitting I-PDU using Transport Protocol has two flavors, singlecast and multicast. A singlecast (1:1) transmission consists of one upper layer source module and one lower layer Transport Protocol destination module. A multicast (1:n, n>1) transmission consists of more than one lower layer Transport Protocol destination module. The PDU Router module will not check if the transmission request contains a single N-PDU

40 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<Up>\_TriggerTransmit to the lower layer module.c*[\(SRS\\_GTW\\_06104\)](#page-26-4)*

**transmit data provision**:

*[GTW\\_06104\)](#page-26-4)*

*[GTW\\_06032\)](#page-26-2)*

**7.1.3.2.2 Error handling**

upper layer source module.

<span id="page-39-0"></span>**7.1.3.3 Transport Protocol**

(SF) or multiple N-PDU (FF, CF, . . . ).

upper layer module.c*[\(SRS\\_GTW\\_06012\)](#page-25-2)*

terface destination module.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

**7.1.3.2.1 Trigger transmit data provision**

Initiation of transmission of I-PDU is made by a [PduR\\_<User:Up>Transmit](#page-71-6) request by an upper layer source module. The PduR will forward the request to one or more lower layer Transport Protocol destination modules using <Lo>\_Transmit according to the routing paths. Note that the <Lo>\_Transmit may or may not contain data.

The destination module(s) will request data by calling the [PduR\\_<User:LoTp>Copy-](#page-77-2)[TxData](#page-77-2). Retransmission (if supported by the Transport Protocol) of data is made by the RetryInfoType parameter. Finalizing the transmission the destination module(s) calls the [PduR\\_<User:LoTp>TxConfirmation](#page-78-2), which is forwarded to the up-

<span id="page-40-2"></span>**[SWS\_PduR\_00634]** dWhen an upper layer module calls the [PduR\\_<User:Up>](#page-71-6) [Transmit](#page-71-6) the PDU Router module shall call <LoTp>\_Transmit for each Transport

<span id="page-40-0"></span>**[SWS\_PduR\_00299]** dWhen a Transport Protocol destination module calls [PduR\\_-](#page-77-2) [<User:LoTp>CopyTxData](#page-77-2) the PDU Router module shall call <Up>\_CopyTxData in

<span id="page-40-4"></span>**[SWS\_PduR\_00676]** dThe return value from the <Up>\_CopyTxData shall be forwarded to the calling lower layer Transport Protocol destination module.c*[\(SRS\\_GTW\\_-](#page-26-4)*

<span id="page-40-1"></span>**[SWS\_PduR\_00301]** dIn case of singlecast the PDU Router module shall forward the confirmation [PduR\\_<User:LoTp>TxConfirmation](#page-78-2) from the lower layer Transport Protocol destination module to upper layer source module using <Up>\_TpTxConfir-

<span id="page-40-3"></span>**[SWS\_PduR\_00432]** dIn case of singlecast and after calling <Lo>\_Transmit then the PDU Router module shall return with the same return value to the calling [PduR\\_-](#page-71-6)

This subsection contains specific requirements for the multicast transmission of I-PDU

Since the 1:n, n>1 routing is made in the PDU Router module the PDU Router module must request the same data several times from the upper layer source module. Also

As the upper layer shall copy the same data several times, the PDU Router will use the RetryInfoPtr [\[7\]](#page-19-9) in order to query the same data several times. The RetryInfo

Therefore the transport protocol destinations do not set the TpDataState to TP\_

41 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the confirmation of the multicast must be handled specifically.

Ptr contains a state type called TpDataState .

[<User:Up>Transmit](#page-71-6) from upper layer source module.c*[\(SRS\\_GTW\\_06104\)](#page-26-4)*

The multicast TP transmission is described in chapter [7.1.3.3.1.](#page-40-5)

Protocol destination module.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

the upper layer source module.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

per layer source module.

mation.c*[\(SRS\\_GTW\\_06026\)](#page-26-1)*

<span id="page-40-5"></span>**7.1.3.3.1 Multicast transmission**

using Transport Protocol modules.

DATARETRY.

*[06104\)](#page-26-4)*

**[SWS\_PduR\_00871]** dWhen [PduR\\_<User:LoTp>CopyTxData](#page-77-2) is called with a Tp DataState set to TP\_DATARETRY for a multicast TP transmission type routing path,

The multicast transmission of N-PDUs is performed in a lock-step mode, where the slowest destination dictates the rate of transmission. The use-case behind the multicast multiframe transmission is the broadcast of J1939Tp BAM messages (messages like DM1 or CommandedAddress have more than 8 Bytes and need to be broadcast to

**[SWS\_PduR\_00872]** dWhen [PduR\\_<User:LoTp>CopyTxData](#page-77-2)is called for a multicast TP transmission session for a destination which previously had already fetched more data than the upper layer buffer's read index currently points to, PduR shall re-

Implementation hint: In this case for each destination PduR must remember how many

<span id="page-41-0"></span>**[SWS\_PduR\_00631]** dFor a new multicast TP transmission session, the request of [PduR\\_<User:LoTp>CopyTxData](#page-77-2) of the first destination shall be forwarded with Tp

<span id="page-41-1"></span>**[SWS\_PduR\_00632]** dFor all subsequential calls of [PduR\\_<User:LoTp>CopyTx-](#page-77-2)[Data](#page-77-2) for the same multicast TP transmission session, PduR shall overwrite TpData State to TP\_DATARETRY and adjust Tx TpData Cnt to request data to be transmitted from the upper layer source buffer from the previous transmission point related

Note: Tx TpData Cnt is an "Offset from the current position." see Specification of

<span id="page-41-3"></span>**[SWS\_PduR\_00812]** dAfter all Transport Protocols have received their data the PDU Router module may confirm the data to the upper layer module.c*[\(SRS\\_GTW\\_-](#page-26-5)*

<span id="page-41-2"></span>**[SWS\_PduR\_00765]** dIn case of multicast transmission, the PDU Router module shall call the upper layer module using <Up>\_TpTxConfirmation after receiving the last [PduR\\_<User:LoTp>TxConfirmation](#page-78-2) from the lower layer Transport Protocol modules. The [result](#page-78-3) parameter shall be E\_OK if at least one [PduR\\_<User:LoTp>Tx-](#page-78-2)

The PDU Router module will not take specific actions on errors occurred, the errors will be forwarded to the upper layer source module via return value. Appropriate error

42 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[Confirmation](#page-78-2) reported E\_OK.c*[\(SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06125\)](#page-28-3)*

handling is in the responsibility of the upper layer module.

bytes have been transmitted so far and also shall keep tracking.

DataState set to TP\_CONFPENDING.c*[\(SRS\\_GTW\\_06029\)](#page-26-5)*

PduR shall return E\_NOT\_OK.c*()*

several destinations).

turn BUFREQ\_E\_BUSY.c*()*

to that destination.c*[\(SRS\\_GTW\\_06029\)](#page-26-5)*

Communication Stack Types [\[7\]](#page-19-9).

**7.1.3.3.2 Error handling**

*[06029\)](#page-26-5)*

**7.1.3.3.3 Handling I-PDUs with unknown length**

tination TP modules.c*()*

<span id="page-42-0"></span>**7.1.4 I-PDU Gatewaying**

The PduR is able to handlle unknown length I-PDUs (i.e. streaming type of data) using

**[SWS\_PduR\_00822]** dIn a local transmit situation, when [PduR\\_<User:Up>Trans](#page-71-6)[mit](#page-71-6) is called with PduInfoType.SduLength=0 and I-PDU is routed to a TP-module, the PduR shall call <LoTp>\_Transmit with PduInfoType.SduLength=0 to all des-

The PDU Router module supports gatewaying of I-PDUs from source bus(es) to destination bus(es), in the following manner: 1:1, 1:n, n:1, but not n:m. In addition, it is possible to forward gatewayed I-PDUs to upper layer modules. Moreover, multiple sources can be configured and enabled at the same time with one destination set, to realize a fan-in gateway. The difference from a transmission and reception from/to a local module is that the PDU Router module must be a receiver and transmitter at the

The gateway requirements are deliberately separated to allow an efficient implementation of the PDU Router module in case gatewaying is not needed. In case the PDU Router module allows gatewaying of I-PDUs, these requirements are seen as

• I-PDUs may be gatewayed from one or multiple sources of Communication Interface modules to one (1:1 or n:1) destination. Or from a single source of a Communication Interface module to multiple destinations of Communication In-

**–** PDU Router module may set the type of buffering for each destination inde-

**–** An I-PDU may be received by destinations of upper layer module(s) at the same time as gatewayed to n destinations of Communication Interface.

**–** Both Single Frames and Multi Frames can be gatewayed to more than one destination of TP module(s) and in the meantime forwarded to one or more

**–** Multi Frames may be gatewayed "**on-the-fly gatewaying**" to one destination, meaning that complete I-PDU does not need to be received before

43 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• I-PDUs transported using TP may be gatewayed from a single or multiple sources to one destination of TP module, or from a single source to more destinations of

same time, and in some cases also provides buffering for the I-PDUs.

Following list gives an overview of the features of the I-PDU gateway:

pendently (i.e., FIFO if more than one I-PDU).

destinations of local module(s) (e.g., Dcm).

starting transmission on the destination TP module

additional and not replacing previous requirements.

terface module(s) (1:n I-PDU gateway).

TP module(s), with the following scope:

the TP API. The definition of unknown length is indicated by [TpSduLength](#page-76-6)=0.

**–** TP gateway I-PDUs must be buffered, and the buffer depth must be fonfig-

urable. Last is best behaviour of Single Frames are not appicable.

This means the PDU Router module shall forward an I-PDU received from one lower layer module (source network) to lower layer modules (destination networks) identified

Note that in this section "Src" and "Dst" are used for the configurable APIs. This is

<span id="page-43-3"></span>**[SWS\_PduR\_00638]** dAn I-PDU may only be gatewayed either between Communication Interface modules or between Transport Protocol modules, not a mix of them.c

**[SWS\_PduR\_00825]** dIt shall be possible in a gatewaying situation, to gateway I-PDUs

**[SWS\_PduR\_00826]** dIf using n:1 gatewaying the PduR shall ensure that the se-

**[SWS\_PduR\_00829]** dIn a gateway situation, Meta Data is contained and buffering is

An I-PDU can be configured to be received on one Communication Interface module and gatewayed to n destinations of Communication Interface modules including local module(s), i.e. 1:n gatewaying; or received on one or more communication interface modules, and be gatewayed to one lower layer communication interface module (i.e n:1 gatewaying). Parallel source requests shall be serialized using a FIFO: all I-PDUs shall be put into the same common FIFO in an ordered way. For gatewaying it is also possible to configure a buffer for each lower layer Communication Interface destination

General requirements applicable for Communication Interface type gateways are listed

<span id="page-43-1"></span>**[SWS\_PduR\_00436]** dThe PDU Router module shall support routing of I-PDUs between a source Communication Interface module and one or more destinations of Communication Interface destination module(s) (1:n gatewaying).c*[\(SRS\\_GTW\\_06012,](#page-25-2)*

<span id="page-43-2"></span>**[SWS\_PduR\_00437]** dThe PDU Router module shall support routing of I-PDUs between Communication Interface modules with immediate transmission (without rate

44 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

just to be clear which call belongs to the source module and destination module.

Example: An I-PDU received from FrIf may not be gatewayed to CanTp.

Note: Combined forwarding and gatewaying in n:1 fashion is not supported.

needed, the PduR shall in addition to the I-PDU also buffer the Meta Data.c*()*

quence of incoming I-PDUs is preserved on the destination.c*()*

by the provided I-PDU ID.

in a n:1 fashion.c*()*

*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06026\)](#page-26-1)*

<span id="page-43-0"></span>**7.1.4.1 Communication interface**

of module (not local module however).

generation by PDU Router).c*[\(SRS\\_GTW\\_06012\)](#page-25-2)*

below:

*[SRS\\_GTW\\_06030\)](#page-26-3)*

Routing of I-PDUs between Communication Interface modules with different period or rate (rate conversion) is not supported, this can be done via the Com module using

There are two flavors of gatewaying an I-PDU depending on the the Communication

<span id="page-44-3"></span>• **[SWS\_PduR\_00303]** d**Direct data provision**: The [PduRDestPduDataProvi](#page-118-1)[sion](#page-118-1) of the destination I-PDU is configured to [PDUR\\_DIRECT](#page-118-2). When <DstLo>\_ Transmit is called the <DstLo> module copies the data and the PDU Router

<span id="page-44-4"></span>• **[SWS\_PduR\_00306]** d**Trigger transmit data provision**: The [PduRDestPdu-](#page-118-1)[DataProvision](#page-118-1) of the destination I-PDU is configured to [PDUR\\_TRIGGER-](#page-118-3)[TRANSMIT](#page-118-3). When <DstLo>\_Transmit is called the <DstLo> module does not copy the data and the PDU Router module shall buffer the I-PDU and wait for the PduR\_<DstLo>TriggerTransmit call from the <DstLo> module.c*[\(SRS\\_-](#page-26-2)*

Please note that, for Communication Interface gateway destinations having [PDUR\\_-](#page-118-2) [DIRECT](#page-118-2) type [PduRDestPduDataProvision](#page-118-1), buffering is not mandatory. See [7.1.1.2](#page-33-0)

It is possible that an I-PDU that will be gatewayed will have different lengths. Therefore:

<span id="page-44-0"></span>**[SWS\_PduR\_00746]** dIn case the I-PDU is buffered in the PDU Router module: The PDU Router module shall copy the data of the I-PDU up to smallest of the following

• the configured length of the destination I-PDU. In this case the rest of the received

Note: [\[SWS\\_PduR\\_00746\]](#page-44-0) gives the possibility to avoid buffer over run when [PduR\\_](#page-74-6) [<DstLo>TriggerTransmit](#page-74-6) is called. The dedicated buffer length can not be greater

<span id="page-44-1"></span>**[SWS\_PduR\_00784]** dIf **direct data provision** is used with a FIFO: when the I-PDU is transmitted from the PduR buffer to the destination module, the PduR shall pass the number of bytes which was copied to the buffer as SduLength.c*[\(SRS\\_GTW\\_06012,](#page-25-2)*

<span id="page-44-2"></span>**[SWS\_PduR\_00793]** dIf **direct data provision** is used with a FIFO: the PduR shall enqueue new data in the FIFO when PduR\_<SrcLo>RxIndication is called and

45 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

• the received data length (PduLength of received I-PDU)

signal gateway. In this case the I-PDU has to be routed to the Com module.

Interface destination module. The used flavor is controlled by the configuration:

does not buffer the transmitted I-PDU any longer.c*[\(SRS\\_GTW\\_06032\)](#page-26-2)*

*[GTW\\_06032\)](#page-26-2)*

Section.

values:

**7.1.4.1.1 Buffered gatewaying**

I-PDU shall be dropped.

c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

than the length of the destination I-PDU.

*[SRS\\_GTW\\_06032\)](#page-26-2)*

the last transmission of the same PDU has not yet been confirmed via PduR\_<Dst

<span id="page-45-1"></span>**[SWS\_PduR\_00665]** dIf **direct data provision** is used with a FIFO: when PduR\_<Src Lo>RxIndication is called and the FIFO queue is empty and no confirmation is outstanding for the same PDU, <DstLo>\_Transmit shall be called directly. The FIFO

<span id="page-45-3"></span>**[SWS\_PduR\_00667]** dIf **direct data provision** is used with a FIFO: when PduR\_<Dst Lo>TxConfirmation is called and the FIFO queue is not empty <DstLo>\_Transmit shall be called with the oldest I-PDU of the FIFO. The transmitted I-PDU shall be

<span id="page-45-4"></span>**[SWS\_PduR\_00786]** dIf **trigger transmit data provision** is used with a FIFO: when PduR\_<SrcLo>RxIndication is called and the FIFO queue is empty the received I-PDU shall be enqueued into the FIFO and <DstLo>\_Transmit shall be called.c

<span id="page-45-5"></span>**[SWS\_PduR\_00662]** dIf **trigger transmit data provision** is used with a FIFO: when the destination comunication interface module is requesting the I-PDU buffer using [PduR\\_<DstLo>TriggerTransmit](#page-74-6) and the FIFO is empty the return value E\_NOT\_

Note that for a gateway of an I-PDU the [PduR\\_<DstLo>TxConfirmation](#page-74-5) is not in-

<span id="page-45-0"></span>**[SWS\_PduR\_00640]** dIf the Communication Interface destination module confirms the transmission of the I-PDU (successful or failed) using [PduR\\_<DstLo>TxConfir](#page-74-5)[mation](#page-74-5) and destination is not a **direct data provision** PDU with FIFO buffer, the PDU Router module shall not do anything.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032,](#page-26-2)*

<span id="page-45-6"></span>**[SWS\_PduR\_00819]** dIf **trigger transmit data provision** is used with a FIFO: when [PduR\\_<DstLo>TriggerTransmit](#page-74-6) is called to copy an I-PDU from the PduR buffer to the destination module, the PduR shall check the lower layer's buffer size provided as SduLength. In case the buffer is too small for the stored PDU data, the PduR shall

Note: Not processing the TriggerTransmit call as defined in [\[SWS\\_PduR\\_00819\]](#page-45-6)

<span id="page-45-2"></span>**[SWS\_PduR\_00666]** dIf **trigger transmit data provision** is used with a FIFO: when [PduR\\_<DstLo>TriggerTransmit](#page-74-6) is called and will return E\_OK according to [\[SWS\\_PduR\\_00819\]](#page-45-6), the oldest FIFO entry shall be copied and then removed. If afterwards the FIFO queue is not empty <DstLo>\_Transmit shall be called with the

Note: In case of the destination module is FrIf the FrIfCounterLimit of the PDU needs to be configured > 1 because the new transmit will be called before the counter is decremented. For LinIf there is no such a constraint, however FIFO queue routing to

46 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

return E\_NOT\_OK and not process the TriggerTransmit call any further.c*()*

does mean that the PDU shall not be removed from the PduR buffer.

oldest I-PDU of the FIFO.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

Lo>TxConfirmation.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

stays empty.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

*[SRS\\_GTW\\_06105\)](#page-27-0)*

sporadic frames is not supported.

removed afterwards.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

OK shall be used.c*[\(SRS\\_GTW\\_06032,](#page-26-2) [SRS\\_GTW\\_06105\)](#page-27-0)*

teresting (except for FIFO of a **direct data provision** I-PDU).

<span id="page-46-2"></span>**[SWS\_PduR\_00809]** dIf **trigger transmit data provision** is used with **last-is-best buffering** ([PduRQueueDepth](#page-115-2) set to 1): the PDU Router shall buffer the latest I-PDU.c

The reason why it must be stored for **trigger transmit data provision** is that the Communication Interface destination may transmit the I-PDU according to a schedule. Then the Communication Interface will call the [PduR\\_<DstLo>TriggerTransmit](#page-74-6) without

Immediate gatewaying means that an I-PDU must be gatewayed without any buffering mechanism of PduR. This can be realized only by Communication Interface gateways

It is possible that an I-PDU that will be gatewayed will have different lengths. Therefore:

<span id="page-46-0"></span>**[SWS\_PduR\_00783]** dIn case the I-PDU is gatewayed without buffering in the PDU Router, the PDU Router shall forward the length of the I-PDU up to the small-

• or the configured data length of the destination I-PDU (PduLength of [PduR-](#page-118-4)

An I-PDU can be configured to be received on one transport protocol module and gatewayed to n lower layer transport protocol modules, i.e. 1:n gatewaying; or received on one or n transport protocol module, and gatewayed to one lower layer transport protocol module fan-in (i.e n:1) gatewaying. Parallel source requests shall be serialized using a FIFO: all I-PDUs shall be put into the same common FIFO in an ordered way.

Gatewaying transport protocol I-PDUs can be performed either in a direct way as a complete I-PDU (complete set of N-PDUs building up the I-PDU is received before transmitted) or in a routing on-the-fly way as fragmented I-PDUs where a configured

On-the-fly routing will only work for the first SDU if n:1 gatewaying is configured. However, if routing on-the-fly is combined with fan-in gatewaying and there are parallel gatewaying requests from multiple sources on run-time, then only the first one can be on-the-fly gatewayed, while the other ones will be direct gatewayed after the gateway-

47 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

number of bytes ([PduRTpThreshold](#page-116-1)) are received before transmission.

• either the received data length (PduLength of received I-PDU)

*[\(SRS\\_GTW\\_06032\)](#page-26-2)*

a preceding <DstLo>\_Transmit call.

having destination direct data provision type.

c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

ing of the previous source is finished.

**7.1.4.1.2 Immediate gatewaying**

est of the following values:

<span id="page-46-1"></span>**7.1.4.2 Transport Protocol**

[DestPdu](#page-118-4)

In general the PDU Router will gateway the payload only, and will not be aware of Transport Protocol details such as SF, FF, CF, PCI etc. But the PduR shall also support gatewaying of I-PDUs with MetaData, configured using the MetaDataType of the global PDU. This type of I-PDUs requires no special treatment during interface routing or forwarding, but for TP routing, the additional information has to be forwarded separately. The following requirement is relevant both for direct gatewaying and **on-the-fly**

<span id="page-47-0"></span>**[SWS\_PduR\_00794]** dThe MetaData of I-PDUs provided by PduR\_<SrcLoTp>StartOfReception shall be stored and provided with the

On a Transport Protocol module an I-PDU can be transported in multiple N-PDUs (FF and CFs) or in a single N-PDU (SF). One use-case is that an I-PDU transported in multiple N-PDUs is not multicast (i.e., physical addressing) and in single N-PDU may be multicast (i.e. functional addressing). Another use-case is multicast of a Multi Frame

For example: A SF received on CAN and shall be transmitted on two LIN busses. The received SF can carry up to data 6 bytes but a SF on LIN only up to data 5 bytes. Therefore the SF on CAN is limited to data 5 bytes if gatewayed to the two LIN busses.

Note that an I-PDU transported over Transport Protocol modules may also be gatewayed frame by frame directly through the Communication Interfaces (i.e. by gatewaying the N-PDUs directly). This requires no special treatment here of the PDU Router module and can be handled by gatewaying through Communication Interface modules, see Section [7.1.4.1.](#page-43-0) However, this requires that the source and destination busses

**[SWS\_PduR\_00830]** dWhen PduR\_<SrcLoTp>StartOfReception the PduR shall allocate enough buffers ([\[SWS\\_PduR\\_00797\]](#page-32-2), [\[SWS\\_PduR\\_00798\]](#page-32-3)) from [PduR-](#page-123-2)

**[SWS\_PduR\_00831]** dThe PduR shall start transmission on destination Transport Protocol when either [PduRTpThreshold](#page-116-1) or complete (PduR\_<DstLoTp>RxIndica-

**[SWS\_PduR\_00832]** dIf another PduR\_<SrcLoTp>StartOfReception for same routing path(s) is called, then PduR shall enqueue the I-PDU instance into the FIFO.c

**[SWS\_PduR\_00833]** dWhen PduR\_<DstLoTp>TxConfirmation is received from Transport Protocol destination module, the PduR shall start transmission of next I-PDU

**[SWS\_PduR\_00835]** dIf FIFO queue is already containing at least one entry the received message shall be stored in the FIFO, and <DstLoTp>\_Transmit shall be called as soon as this FIFO queue entry is due for transmission (i.e. when this mes-

48 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

I-PDU to <DstLoTp>\_Transmit.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

message to a local receiver and to multiple gateway destinations.

have exactly same packing of N-PDUs (e.g. from CAN to CAN).

[Buffer](#page-123-2) (for each destination).c*()*

tion is called) I-PDU is received.c*()*

if FIFO is not empty.c*()*

sage is first on the FIFO).c*()*

*()*

**gatewaying**:

Note: The effect of **on-the-fly gatewaying** using FIFO is that it will be a faster way to gateway the TP messages. Obviously if the FIFO is not empty then the message must

<span id="page-48-2"></span>**[SWS\_PduR\_00696]** dIf PduR\_<DstLoTp>CopyTxData is called and state is TP\_ DATACONF then the PDU Router may free the already copied data.c*[\(SRS\\_GTW\\_-](#page-26-1)*

<span id="page-48-1"></span>**[SWS\_PduR\_00637]** dWhen the PDU Router module receives the [PduR\\_<DstLoTp>](#page-78-2) [TxConfirmation](#page-78-2), the PDU Router shall free the I-PDU buffer for this destination.c

<span id="page-48-5"></span>**[SWS\_PduR\_00740]** dIf the Transport Protocol module calls [PduR\\_<DstLoTp>Copy-](#page-77-2)[TxData](#page-77-2) or [PduR\\_<SrcLoTp>CopyRxData](#page-75-3) with zero length (PduInfoType.Sdu Length = 0) the PDU Router module shall return the size of the currently available buffer or the currently available data respectively.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_-](#page-28-1)*

**[SWS\_PduR\_00818]** dFor TP gateway scenario, the [availableDataPtr](#page-78-4) of the [PduR\\_<DstLoTp>CopyTxData](#page-77-2) shall indicate the remaining number of bytes that are

<span id="page-48-0"></span>**[SWS\_PduR\_00551]** dThe <DstLoTp>\_Transmit shall be called on each destination of transport protocol module(s) within the [PduR\\_<SrcLoTp>RxIndication](#page-76-4), if

<span id="page-48-3"></span>**[SWS\_PduR\_00697]** dFor Single Frame transmission, if [PduR\\_<DstLoTp>CopyTx-](#page-77-2)[Data](#page-77-2) is called with TpDataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. If not enough data is avilalble, the PDU Router shall return BUFREQ\_E\_BUSY

<span id="page-48-4"></span>**[SWS\_PduR\_00705]** dFor Single Frame transmission, if [PduR\\_<DstLoTp>CopyTx-](#page-77-2)[Data](#page-77-2) is called with TpDataState TP\_DATARETRY, the PDU Router shall set back the current position by Tx TpData Cnt bytes and copy SduLength bytes of data. If the PDU Router cannot set back the position as requested, it shall return BUFREQ\_E\_ NOT\_OK without changing the current position or copying any data. If, after resetting the current position, not enough data is available for copying, the PDU Router shall return BUFREQ\_E\_BUSY without copying any data.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124,](#page-28-1)*

<span id="page-48-6"></span>**[SWS\_PduR\_00813]** dFor Multi Frame transmission, if [PduR\\_<DstLoTp>CopyTx-](#page-77-2)[Data](#page-77-2) is called with TpDataState TP\_CONFPENDING or TP\_DATACONF or when the RetryInfoType pointer is NULL, the PDU Router shall copy SduLength bytes of data. Only the call from the last destination module shall increase the buffer position.c

49 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[result](#page-76-7) is E\_OK.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06124\)](#page-28-1)*

without copying any data.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

be stored and not to be forwarded to the desintation TP.

*[06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

*[06124\)](#page-28-1)*

*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

available in the PduR's (gateway) TP buffer.c*()*

**7.1.4.2.1 Direct gatewaying**

*[SRS\\_GTW\\_06105\)](#page-27-0)*

*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

<span id="page-49-5"></span>**[SWS\_PduR\_00814]** dIf not enough data is availalble or not all other destination Transport Protocoll modules have called [PduR\\_<DstLoTp>CopyTxData](#page-77-2) for the previous frame, the PDU Router shall return BUFREQ\_E\_BUSY without copying any data.c

<span id="page-49-6"></span>**[SWS\_PduR\_00815]** dFor Multi Frame transmission, if [PduR\\_<DstLoTp>CopyTx-](#page-77-2)[Data](#page-77-2) is called with TpDataState TP\_DATARETRY, the PDU Router shall return BUFREQ\_E\_NOT\_OK without copying any data.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_-](#page-28-1)*

In **on-the-fly gatewaying** the PDU Router module will start transmission to the Transport Protocol destination module when a specific threshold (configured by

<span id="page-49-4"></span>**[SWS\_PduR\_00708]** dUsing **on-the-fly gatewaying** only one destination of transport

<span id="page-49-2"></span>**[SWS\_PduR\_00317]** dThe PDU Router module shall start the TP transmission on the destination by calling <DstLoTp>\_Transmit as soon as the [PduRTpThreshold](#page-116-1) has been reached for the specific destination.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

<span id="page-49-7"></span>**[SWS\_PduR\_00811]** dIf a TP transmission is started via [PduR\\_<SrcLoTp>StartOf](#page-76-5) [Reception](#page-76-5), the PDU Router module shall directly call <DstLoTp>\_Transmit if

<span id="page-49-1"></span>**[SWS\_PduR\_00808]** dThe PDU Router module shall start the TP transmission on the destination by calling <DstLoTp>\_Transmit if [result](#page-76-7) value is E\_OK in the [PduR\\_](#page-76-4) [<SrcLoTp>RxIndication](#page-76-4) even if the [PduRTpThreshold](#page-116-1) was not reached.c*[\(SRS\\_-](#page-25-2)*

If **on-the-fly gatewaying** is used the PDU Router shall not support retransmission of

<span id="page-49-3"></span>**[SWS\_PduR\_00707]** dIf [PduR\\_<DstLoTp>CopyTxData](#page-77-2) is called with TpDataState TP\_DATACONF or if the RetryInfoType pointer is NULL, the PDU Router shall copy

**[SWS\_PduR\_00823]** dIn a gateway situation and [PduR\\_<SrcLo>StartOfRecep](#page-76-5)[tion](#page-76-5) is called with [TpSduLength](#page-76-6)=0 only **on-the-fly gatewaying** is supported.c*()*

If the I-PDU is gatewayed (direct Transport Protocol gateway) to one or more destinations of transport protocol module(s), this I-PDU may be also received by a local

50 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

protocol module is allowed.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

SduLength bytes of data.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

*[06124,](#page-28-1) [SRS\\_GTW\\_06105\)](#page-27-0)*

**7.1.4.2.2 On-the-fly gatewaying**

[PduRTpThreshold](#page-116-1)) is reached.

already transmitted data:

<span id="page-49-0"></span>**7.1.4.3 Forwarding to upper layers**

[PduRTpThreshold](#page-116-1) = 0.c*[\(SRS\\_GTW\\_06124\)](#page-28-1)*

*[GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124\)](#page-28-1)*

upper layer module. However combined forwarding and gatewaying in n:1 fashion is

In case of multiple Software Clusters, this I-PDU may also be received by several upper layer modules. As the relevance of such scenario is limited to functional addressing of multiple Dcm instances in a clusters software architecture, the constraint to support it for direct gatewaying only, does not pose a problem because only I-PDUs of limited

Implementations may choose to report (via DET) whenever the upper layer reception was not successful. The gatewaying to lower layers should not be aborted in this case.

<span id="page-50-3"></span>**[SWS\_PduR\_00789]** dIn case of gatewaying, when a successful RxIndication is received by PduR from the lower layer, the module shall initiate a reception session for a configured upper layer destination: <UpTp>\_StartOfReception, <UpTp>\_CopyRx Data, and <UpTp>\_RxIndication will be called in this order.c*[\(SRS\\_GTW\\_06026,](#page-26-1)*

<span id="page-50-7"></span>**[SWS\_PduR\_00911]**{DRAFT} dIn case of forwarding to multiple upper layers, the module shall initiate a reception session for each configured upper layer destination.c

<span id="page-50-4"></span>**[SWS\_PduR\_00790]** dWhen an error is returned by <UpTp>\_StartOfReception for a multicast TP gatewaying with configured local destination, the PduR shall stop the upper layer reception without further interaction with the upper layer.c*[\(SRS\\_GTW\\_-](#page-26-1)*

<span id="page-50-5"></span>**[SWS\_PduR\_00791]** dWhen <UpTp>\_StartOfReception returns BUFREQ\_OK, but the available buffer is too small to receive the whole message, the PduR shall call <Up Tp>\_RxIndication with result = E\_NOT\_OK.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_-](#page-26-5)*

<span id="page-50-6"></span>**[SWS\_PduR\_00792]** dWhen <UpTp>\_CopyRxData returns an error, the PduR shall call <UpTp>\_RxIndication with result = E\_NOT\_OK.c*[\(SRS\\_GTW\\_06026,](#page-26-1)*

<span id="page-50-1"></span>**[SWS\_PduR\_00788]** dIf <DstLo/DstLoTp>\_Transmit(), called with an I-PDU from the FIFO buffer, returns E\_NOT\_OK the I-PDU shall be removed from the FIFO and the next FIFO entry shall be transmitted, if available.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_-](#page-27-0)*

<span id="page-50-2"></span>**[SWS\_PduR\_00807]** dWhen <DstLo/DstLoTp>\_Transmit() returns E\_NOT\_OK for a routing path using a FIFO, the PDU Router shall report [PDUR\\_E\\_PDU\\_IN-](#page-59-5)

51 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[STANCES\\_LOST](#page-59-5) to the DET module.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06105\)](#page-27-0)*

The reception to the upper layers of direct gatewaying is specified below:

not supported.

size can be expected.

*[SRS\\_GTW\\_06029\)](#page-26-5)*

*[06029,](#page-26-5) [SRS\\_GTW\\_06105\)](#page-27-0)*

<span id="page-50-0"></span>**7.1.4.4 Error handling**

*[GTW\\_06105\)](#page-27-0)*

*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06029\)](#page-26-5)*

*[SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06105\)](#page-27-0)*

*[06026,](#page-26-1) [SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06105\)](#page-27-0)*

**7.1.4.4.1 Communication interface**

a "**last-is-best buffering**" behaviour.

*[GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

**7.1.4.4.2 Transport protocol**

*[06124,](#page-28-1) [SRS\\_GTW\\_06105\)](#page-27-0)*

ules handles the communication errors properly.

*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124,](#page-28-1) [SRS\\_GTW\\_06105\)](#page-27-0)*

*[SRS\\_GTW\\_06106\)](#page-27-2)*

Transmit.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06105\)](#page-27-0)*

The PDU Router module shall not perform any error handling for an I-PDU instance if an interface module rejects a transmit request which belongs to a gateway operation.

<span id="page-51-1"></span>**[SWS\_PduR\_00256]** dThe PDU Router module shall not retry transmission if the Communication Interface destination module returns E\_NOT\_OK after calling <DstLo>\_

Here the destination returned E\_NOT\_OK for some reason, will also report this error.

<span id="page-51-0"></span>**[SWS\_PduR\_00255]** dIf the FIFO is full and a new PduR\_<SrcLo>RxIndication is

Note: That means in case of [PduRQueueDepth](#page-115-2) is configured to 1 and the [PduR-](#page-118-1)[DestPduDataProvision](#page-118-1) is configured to [PDUR\\_TRIGGERTRANSMIT](#page-118-3) the new I-Pdu will be always copied within the next PduR\_<SrcLo>TriggerTransmit call. That is

<span id="page-51-2"></span>**[SWS\_PduR\_00669]** dIf the FIFO is flushed the new I-PDU delivered by the PduR\_<SrcLo>RxIndication shall be handled as if the FIFO is empty.c*[\(SRS\\_-](#page-25-2)*

<span id="page-51-3"></span>**[SWS\_PduR\_00670]** dIf the FIFO is flushed the PDU Router shall report [PDUR\\_E\\_-](#page-59-5) [PDU\\_INSTANCES\\_LOST](#page-59-5) to the DET module.c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032,](#page-26-2)*

**[SWS\_PduR\_00806]** dIn case of gatewaying between IFs, when one destination fails

Error handling for I-PDUs gatewayed using Transport Protocol modules is simple: the PDU Router module will not do anything and rely on that the Transport Protocol mod-

<span id="page-51-5"></span>**[SWS\_PduR\_00799]** dIf no buffer could be allocated during the call of [PduR\\_<Sr](#page-76-5)[cLoTp>StartOfReception](#page-76-5) for the reception of a gatewayed TP PDU, the PduR shall immediately stop further processing of this I-PDU and return BUFREQ\_E\_OVFL.c

<span id="page-51-4"></span>**[SWS\_PduR\_00687]** dIf [PduR\\_<SrcLoTp>CopyRxData](#page-75-3) is called and the provided data cannot be stored in the buffer, then BUFREQ\_E\_NOT\_OK shall be returned and the execution of the I-PDU gateway shall be stopped.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_-](#page-28-1)*

52 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

The PDU Router module cannot do anything else than discarding the I-PDU.

called, the FIFO shall be flushedc*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032\)](#page-26-2)*

The new I-PDU that causes the FIFO flush will be served and not discarded.

(Transmit returns E\_NOT\_OK), the other destinations shall continue.c*()*

<span id="page-52-1"></span>**[SWS\_PduR\_00689]** dIf the [result](#page-76-7) value is not E\_OK in the [PduR\\_<SrcLoTp>Rx](#page-76-4) [Indication](#page-76-4), the PDU Router shall immediately stop further processing of the I-PDU.c

Note: The PDU Router shall not expect a [PduR\\_<SrcLoTp>RxIndication](#page-76-4) after [PduR\\_<SrcLo>StartOfReception](#page-76-5) failed. The PDU Router shall not expect a

**[SWS\_PduR\_00803]** dIn case of gatewaying between TPs, when one destination fails (Transmit returns E\_NOT\_OK or TpTxConfirmation is called with an error), the other

**[SWS\_PduR\_00804]** dIn case of gatewaying between TPs, when all destinations fail, the reception side shall be stopped by returning BUFREQ\_E\_NOT\_OK for the current

An upper layer module may request cancellation of an I-PDU (transported by Communication Interface module or Transport Protocol module). The PDU Router module will forward the request to either one destination module (singlecast) or multiple destination

The PduR\_<Up>CancelTransmit is used to cancel Communication Interface I-PDU

The cancel transmission is optional and enabled in the configuration per module, see

In case of forwarding, an upper layer module requests cancellation of an I-PDU, and the PDU Router will forward the request to one or more destination modules according

In case of gatewaying, PDU Router can optionally cancel the transmission when a connection is stopped based on e.g. after a negative return value or a negative

Note: This may happen e.g. during TP **on-the-fly gatewaying** or disabling a routing

<span id="page-52-2"></span>**[SWS\_PduR\_00710]** dIf the routing path for the requested I-PDU is disabled, then PduR\_<Up>CancelTransmit shall return E\_NOT\_OK directly without any further ac-

Following requirements describes the behavior in the PDU Router module when the

53 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<SrcLoTp>RxIndication from the source side of the routing path.

and to cancel Transport Protocol I-PDUs in the case of forwarding.

*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06124,](#page-28-1) [SRS\\_GTW\\_06105\)](#page-27-0)*

destinations shall continue.c*()*

<span id="page-52-0"></span>**7.2 Cancel transmission**

modules (multicast).

to the routing path.

path group.

call of CopyRxData or StartOfReception.c*()*

[PduRCancelTransmit](#page-103-1) configuration parameter.

tion.c*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_GTW\\_06120\)](#page-27-4)*

<span id="page-52-3"></span>**[SWS\_PduR\_00721]** dCommunication Interface module

PduR\_<Up>CancelTransmit is called:

[PduR\\_<DstLoTp>TxConfirmation](#page-78-2) after <LoTp>\_Transmit failed.

PduR\_<Up>CancelTransmit and single destination: The PDU Router module shall call the <Lo>\_CancelTransmit for the destination module of the I-PDU.c*[\(SRS\\_-](#page-27-3)*

PduR\_<Up>CancelTransmit and multiple destinations: The PDU Router module shall call the <Lo>\_CancelTransmit for each destination module of the I-PDU.c

PduR\_<Up>CancelTransmit and single destination: The PDU Router module shall call the <LoTp>\_CancelTransmit for the destination module of the I-PDU.c*[\(SRS\\_-](#page-27-3)*

PduR\_<Up>CancelTransmit and multiple destinations: The PDU Router module shall call the <LoTp>\_CancelTransmit for each destination module of the I-PDU.c

Following requirements describes the behavior in the PDU Router module when the return value of <Lo>\_CancelTransmit or <LoTp>\_CancelTransmit is received:

<span id="page-53-4"></span>**[SWS\_PduR\_00700]** dFor a single destination, the PDU Router module shall return the same return value to the calling upper layer module.c*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_-](#page-26-4)*

<span id="page-53-1"></span>**[SWS\_PduR\_00701]** dFor multiple destinations, E\_OK shall be returned to the calling upper layer if all destination modules return E\_OK. Otherwise, E\_NOT\_OK shall be returned.c*[\(SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06030,](#page-26-3) [SRS\\_GTW\\_06125,](#page-28-3) [SRS\\_GTW\\_-](#page-27-3)*

An upper layer module may request cancellation of an I-PDU transported on Transport Protocol module(s). The PDU Router module will get a request through the PduR\_<Up>CancelReceive. The confirmation of the cancellation request is made through the return value of <LoTp>\_CancelReceive that is forwarded to the upper

<span id="page-53-5"></span>**[SWS\_PduR\_00726]** dIf the routing path for the requested I-PDUs is disabled, then PduR\_<Up>CancelReceive shall return E\_NOT\_OK directly without any further ac-

The flow of the I-PDU id on the receiving side is from lower to upper layer modules. Here the flow is from upper to lower modules, since the id belongs to an already (par-

54 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

layer module as return value of PduR\_<Up>CancelReceive.

tially) received I-PDU for which the reception shall be canceled.

tion.c*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_GTW\\_06120\)](#page-27-4)*

<span id="page-53-3"></span>**[SWS\_PduR\_00723]** dCommunication Interface module

*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_GTW\\_06030\)](#page-26-3)*

*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_GTW\\_06029\)](#page-26-5)*

<span id="page-53-6"></span>**[SWS\_PduR\_00722]** dTransport Protocol module

<span id="page-53-2"></span>**[SWS\_PduR\_00724]** dTransport Protocol module

*[GTW\\_06122\)](#page-27-3)*

*[GTW\\_06122\)](#page-27-3)*

*[GTW\\_06104\)](#page-26-4)*

*[06122,](#page-27-3) [SRS\\_GTW\\_06104\)](#page-26-4)*

<span id="page-53-0"></span>**7.3 Cancel reception**

<span id="page-54-7"></span>**[SWS\_PduR\_00736]** dThe I-PDU id provided in the call is Rx I-PDU ID and therefore the PDU Router module shall be able to identify this I-PDU correctly.c*[\(SRS\\_GTW\\_-](#page-27-3)*

<span id="page-54-5"></span>**[SWS\_PduR\_00727]** dWhen the PduR\_<Up>CancelReceive is called the PDU Router module shall call the <LoTp>\_CancelReceive for the Transport Protocol destination module of the I-PDU.c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06122\)](#page-27-3)*

<span id="page-54-6"></span>**[SWS\_PduR\_00732]** dThe return value of the <LoTp>\_CancelReceive shall be for-

In case of gatewaying, PDU Router can optionally cancel the reception when a connection is stopped, e.g. after a negative return value or a negative PduR\_<DstLoTp>Tx

Note: This may happen e.g. during TP **on-the-fly gatewaying** or disabling a routing

Zero cost operation is an optimization that may be done where source and destination modules are single and in source code (one of the modules must be in source code otherwise the PDU Router must create glue-code for the function call). For example an ECU with a Com module and a single CAN bus, the PduR\_ComTransmit may directly call the CanIf\_Transmit without any logic inside the PduR Module. The PDU Router

This optimization is only possible where routing paths are of configuration class Pre-

<span id="page-54-3"></span>**[SWS\_PduR\_00287]** dIf [PduRZeroCostOperation](#page-110-0) is set to true and all routing paths are of configuration class Pre-Compile; modules directly above or below the PDU Router may directly call each other without using PduR module functions.c*[\(SRS\\_-](#page-25-3)*

<span id="page-54-4"></span>**[SWS\_PduR\_00619]** dIf [PduRZeroCostOperation](#page-110-0) is set to true and at least one routing path is not of configuration class Pre-Compile; the PDU Router module con-

<span id="page-54-2"></span>**[SWS\_PduR\_00644]** dOnly one instance of the state machine shall exist in the

55 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

figuration generator shall report an error.c*[\(SRS\\_GTW\\_06020\)](#page-25-3)*

The state machine of the PDU Router module is depicted in [Figure](#page-55-8) [7.2.](#page-55-8)

warded to the upper layer module.c*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_GTW\\_06105\)](#page-27-0)*

Confirmation from the destination of the routing path.

*[06122\)](#page-27-3)*

path group.

Compile.

*[GTW\\_06020\)](#page-25-3)*

<span id="page-54-0"></span>**7.4 Zero Cost Operation**

becomes a macro layer.

<span id="page-54-1"></span>**7.5 State Management**

PDU Router module.c*[\(SRS\\_BSW\\_00406\)](#page-24-3)*

<span id="page-55-2"></span>**[SWS\_PduR\_00324]** dThe PDU Router module shall consist of two states, [PDUR\\_-](#page-68-7) [UNINIT](#page-68-7) and [PDUR\\_ONLINE](#page-68-8) as defined in [PduR\\_StateType](#page-68-9)c*[\(SRS\\_BSW\\_00406\)](#page-24-3)*

<span id="page-55-3"></span>**[SWS\_PduR\_00325]** dThe PDU Router module shall be in the state [PDUR\\_UNINIT](#page-68-7) after power up the PDU Router module (i.e. before calling the [PduR\\_Init](#page-68-10) function).c

<span id="page-55-4"></span>**[SWS\_PduR\_00326]** dThe PDU Router module shall change to the state [PDUR\\_ON-](#page-68-8)[LINE](#page-68-8) when the PDU Router has successfully been initialized via the function [PduR\\_-](#page-68-10)

<span id="page-55-8"></span>**Figure 7.2: PDU Router states**

<span id="page-55-5"></span>**[SWS\_PduR\_00328]** dThe PDU Router module shall perform routing of PDUs according to the PDU Router routing tables only when it is in the online state [PDUR\\_ONLINE](#page-68-8)c

<span id="page-55-6"></span>**[SWS\_PduR\_00330]** dThe PDU Router module shall perform no routing when it is in

<span id="page-55-7"></span>**[SWS\_PduR\_00645]** dThe PDU Router module shall release all buffers in the [PduR\\_-](#page-68-10)

<span id="page-55-1"></span>**[SWS\_PduR\_00308]** dThe function [PduR\\_Init](#page-68-10) shall initialize all configured default

<span id="page-55-0"></span>**[SWS\_PduR\_00119]** dIf the PDU Router module has not been initialized (state [PDUR\\_UNINIT](#page-68-7) all functions except [PduR\\_Init](#page-68-10) and [PduR\\_GetVersionInfo](#page-69-5) shall report the error [PDUR\\_E\\_UNINIT](#page-59-6) via the DET when called, when [PduRDevErrorDe-](#page-109-1)

56 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the uninitialized state [PDUR\\_UNINIT](#page-68-7)c*[\(SRS\\_BSW\\_00406,](#page-24-3) [SRS\\_GTW\\_06001\)](#page-25-4)*

value to the PDU transmit buffers.c*[\(SRS\\_BSW\\_00406,](#page-24-3) [SRS\\_GTW\\_06001\)](#page-25-4)*

*[\(SRS\\_BSW\\_00406\)](#page-24-3)*

[Init](#page-68-10)c*[\(SRS\\_BSW\\_00406\)](#page-24-3)*

*[\(SRS\\_BSW\\_00406,](#page-24-3) [SRS\\_GTW\\_06001\)](#page-25-4)*

[Init](#page-68-10) function.c*[\(SRS\\_BSW\\_00406\)](#page-24-3)*

[tect](#page-109-1) is enabled.c*[\(SRS\\_BSW\\_00406\)](#page-24-3)*

<span id="page-56-0"></span>**7.6 Routing path groups**

lowing conditions:

all

c*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

certain network or a certain kind of PDUs.

<span id="page-56-1"></span>**7.6.1 PduRRoutingPathGroup definitions**

For a [PduRRoutingPathGroup](#page-111-1) the following rules apply:

<span id="page-56-2"></span>**7.6.2 Initialization of PduRRoutingPathGroups**

<span id="page-56-3"></span>**7.6.3 Switching of PduRRoutingPathGroups**

[\[SWS\\_PduR\\_00892\]](#page-56-5).c*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

[PathGroup](#page-111-1)s it references are disabled.c*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

[tInit](#page-111-2) is set to FALSE shall be disabled.c*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

A routing path group is a group of routing paths that can be disabled and enabled during runtime. This allows for enabling/disabling a set of routing paths related to a

Enabling and disabling of routing path groups is typically used by the BswM module.

1. A [PduRRoutingPath](#page-115-1) can belong to any [PduRRoutingPathGroup](#page-111-1).

• if at least one [PduRRoutingPathGroup](#page-111-1) is enabled it refers to

2. A [PduRRoutingPath](#page-115-1) shall be enabled, if it belong to a enabled [PduRRout](#page-111-1)[ingPathGroup](#page-111-1) (see [\[SWS\\_PduR\\_00891\]](#page-56-4)). If a [PduRRoutingPath](#page-115-1), does not belong to any [PduRRoutingPath](#page-115-1), the [PduRRoutingPath](#page-115-1) is always enabled.

<span id="page-56-4"></span>**[SWS\_PduR\_00891]** dA [PduRRoutingPath](#page-115-1) shall be enabled under either of the fol-

• if the [PduRRoutingPath](#page-115-1) does not reference any [PduRRoutingPathGroup](#page-111-1) at

<span id="page-56-5"></span>**[SWS\_PduR\_00892]** dA [PduRRoutingPath](#page-115-1) shall be disabled, if all [PduRRouting-](#page-111-1)

<span id="page-56-6"></span>**[SWS\_PduR\_00894]** dAll [PduRRoutingPathGroup](#page-111-1)s where [PduRIsEnabledA](#page-111-2)[tInit](#page-111-2) is set to TRUE shall be enabled after initialization of the PDU Router module.c

<span id="page-56-7"></span>**[SWS\_PduR\_00895]** dAll [PduRRoutingPathGroup](#page-111-1)s where [PduRIsEnabledA-](#page-111-2)

<span id="page-56-8"></span>**[SWS\_PduR\_00897]** dIf a [PduRRoutingPathGroup](#page-111-1) is disabled by [PduR\\_Dis](#page-70-7)[ableRouting](#page-70-7), the PDU Router module shall re-evaluate all [PduRRouting-](#page-115-1)[Path](#page-115-1)s which are referencing the affected [PduRRoutingPathGroup](#page-111-1) according to

57 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-57-4"></span>**[SWS\_PduR\_00898]** dIf a [PduRRoutingPathGroup](#page-111-1) is enabled by [PduR\\_En](#page-70-8)[ableRouting](#page-70-8), the PDU Router module shall re-evaluate all [PduRRouting-](#page-115-1)[Path](#page-115-1)s which are referencing the affected [PduRRoutingPathGroup](#page-111-1) according to

<span id="page-57-0"></span>**[SWS\_PduR\_00717]** dIf the I-PDU ID associated with a disabled routing path is used in any API, then E\_NOT\_OK (if possible) shall be returned with no further action.c*[\(SRS\\_-](#page-27-4)*

<span id="page-57-3"></span>**[SWS\_PduR\_00715]** dEnabling of I-PDU routing path groups shall be immediatec

Example: A subsequent call to PduR\_<Up>Transmit shall serve this I-PDU directly.

**[SWS\_PduR\_00805]** dIf a routing path group is disabled (by the call [PduR\\_Dis](#page-70-7)[ableRouting](#page-70-7)) the PduR shall directly return for following functions for this routing

If the function has a Std\_ReturnType, it shall return E\_NOT\_OK. If function has a Buf

<span id="page-57-2"></span>**[SWS\_PduR\_00810]** dWhen a routing path associated with a single buffer [PduRQueueDepth](#page-115-2) == 1) is stopped, the according buffer shall be set to the default value if [PduR\\_DisableRouting](#page-70-7) is called with [initialize](#page-70-9) set to true, otherwise the current value shall be retained.c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_GTW\\_06032,](#page-26-2) [SRS\\_GTW\\_-](#page-28-1)*

<span id="page-57-1"></span>**[SWS\_PduR\_00663]** dWhen a routing path associated with a FIFO [PduRQueueDepth](#page-115-2) > 1) is stopped, the according FIFO shall be flushed, and the PduR shall report [PDUR\\_E\\_PDU\\_INSTANCES\\_LOST](#page-59-5) to the DET if DET reporting is enabled.c*[\(SRS\\_-](#page-27-4)*

Example: If a gateway operation is made and the PDU Router module has buffered an I-PDU and is waiting for the destination communication module to call trigger transmit, the buffer is cleared and the buffer not available is returned to the destination Commu-

58 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[\[SWS\\_PduR\\_00891\]](#page-56-4).c*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

• [PduR\\_<User:Up>Transmit](#page-71-6),

• [PduR\\_<User:Lo>RxIndication](#page-73-3),

• [PduR\\_<User:LoTp>CopyRxData](#page-75-3),

• [PduR\\_<User:LoTp>CopyTxData](#page-77-2).

• [PduR\\_<User:Lo>TriggerTransmit](#page-74-6),

• [PduR\\_<User:LoTp>StartOfReception](#page-76-5),

Req\_ReturnType, it shall return BUFREQ\_E\_NOT\_OK.c*()*

*[GTW\\_06120,](#page-27-4) [SRS\\_GTW\\_06032,](#page-26-2) [SRS\\_GTW\\_06124\)](#page-28-1)*

Note: This does not affect [PduR\\_<User:LoTp>RxIndication](#page-76-4)

*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

path group:

*[06124\)](#page-28-1)*

nication Interface.

*[GTW\\_06120,](#page-27-4) [SRS\\_GTW\\_06029,](#page-26-5) [SRS\\_GTW\\_06030\)](#page-26-3)*

<span id="page-58-0"></span>**7.7 Complex Driver Interaction**

[PduRBswModules](#page-103-2) configuration.

[\[SWS\\_PduR\\_00504\]](#page-58-1).

Transmit, see Section [8.3.3.](#page-73-0)

target function of the CDD.

sible as upper or lower layer modules for the PduR.

invokes the corresponding target function of the CDD.

Besides the AUTOSAR Com and Dcm modules, Complex Drivers (CDD) are also pos-

Whether a CDD is an upper layer or a lower layer module for the PduR is configurable via the [PduRUpperModule](#page-108-1) or [PduRLowerModule](#page-104-0) configuration parameters of the

A CDD can require both a Communication Interface API or a Transport Protocol API, depending on the configuration parameters [PduRCommunicationInterface](#page-103-3) and [PduRTransportProtocol](#page-107-0) of the [PduRBswModules](#page-103-2) configuration. The API functions provided by the PduR for the CDD interaction contain the CDD's service prefix as specified by the apiServicePrefix configuration parameter, see

The PduR provides the unique transmit function PduR\_<Cdd>Transmit for each upper layer CDD. When a callout function of the PduR is invoked from a lower layer module for a PDU that is transmitted or received by an upper layer CDD, the PduR

For a lower layer CDD that requires a Communication Interface API, the PduR provides a unique set of Communication Interface API functions PduR\_<Cdd>RxIndication and - if configured - PduR\_<Cdd>TxConfirmation and PduR\_<Cdd>Trigger

For a lower layer CDD that requires a Transport Protocol API, the PduR provides a unique set of Transport Protocol API functions PduR\_<Cdd>CopyRxData, PduR\_<Cdd>CopyTxData, PduR\_<Cdd>RxIndication, PduR\_<Cdd>StartOf

When an API function of the PduR is invoked from an upper layer module for a PDU that is transmitted or received by a lower layer CDD, the PduR invokes the corresponding

To determine if a PDU is transmitted or received by a CDD, the PduR has to examine

referenced by an upper layer CDD, the PDU is transmitted by the CDD.

also referenced by an upper layer CDD, the PDU is received by the CDD.

referenced by a lower layer CDD, the PDU is received from the CDD.

• If the source PDU of a routing path references a PDU in the PDU list that is also

• If the destination PDU of a routing path references a PDU in the PDU list that is

• If the source PDU of a routing path references a PDU in the PDU list that is also

• If the destination PDU of a routing path references a PDU in the PDU list that is also referenced by a lower layer CDD, the PDU is transmitted via the CDD.

<span id="page-58-1"></span>**[SWS\_PduR\_00504]** dThe PduR shall use the apiServicePrefix attribute of the CDD's vendor specific module definition (EcucModuleDef element) to replace the

59 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Reception and PduR\_<Cdd>TxConfirmation, see Section [8.3.4.](#page-75-0)

the origin of the references to the PDU list in the EcuC module:

<Lo>, <Up>, and <LoTp> tags of the GenericComServices APIs. The CDD's vendor specific module definition can be indirectly accessed via the configuration parameter [PduRBswModuleRef](#page-108-0) which references the top-level element of the concrete configuration of the CDD (i.e., EcucModuleConfigurationValues element) which references the CDD's vendor specific module definition (EcucModuleDef element).c

For details refer to the Chapter 7.2 "Error classification" in [\[2,](#page-19-4) SWS BSW General].

<span id="page-59-4"></span>**[SWS\_PduR\_00100] Definiton of development errors in module PduR** d

Invalid PDU identifier PDUR\_E\_PDU\_ID\_INVALID 0x02

Null pointer has been passed as an argument PDUR\_E\_PARAM\_POINTER 0x09

<span id="page-59-9"></span>**[SWS\_PDUR\_00816] Definiton of runtime errors in module PduR** d

*Type of error Related error code Error value*

60 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

c*[\(SRS\\_BSW\\_00337,](#page-24-5) [SRS\\_BSW\\_00323,](#page-24-6) [SRS\\_BSW\\_00452\)](#page-25-5)*

*Type of error Related error code Error value* Invalid configuration pointer PDUR\_E\_INIT\_FAILED 0x00

<span id="page-59-6"></span>PDUR\_E\_UNINIT 0x01

<span id="page-59-8"></span><span id="page-59-7"></span>PDUR\_E\_ROUTING\_PATH\_GROUP\_ID\_INVALID 0x08

PDUR\_E\_TP\_GW\_TX\_REQ\_REJECTED 0x03

<span id="page-59-5"></span>PDUR\_E\_PDU\_INSTANCES\_LOST 0x0a

*[\(SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-59-0"></span>**7.8 Error classification**

<span id="page-59-1"></span>**7.8.1 Development Errors**

API service (except PduR\_GetVersionInfo) used without module initialization or PduR\_Init called in

If the routing table is invalid that is given to the PduR\_EnableRouting or PduR\_DisableRouting

TP module rejected a transmit request for a valid PDU identifier in case of gateway operation

Loss of a PDU instance (buffer overrun in gateway

any state other than PDUR\_UNINIT

<span id="page-59-2"></span>**7.8.2 Runtime Errors**

<span id="page-59-3"></span>**7.8.3 Transient Faults**

There are no transient faults.

functions

operation)

c*()*

Note that the PduR does not report production errors.

<span id="page-60-0"></span>**7.8.4 Production Errors**

<span id="page-60-1"></span>**7.8.5 Extended Production Errors**

<span id="page-60-2"></span>**7.9 API parameter checking**

*[GTW\\_06103,](#page-26-6) [SRS\\_BSW\\_00323\)](#page-24-6)*

<span id="page-60-3"></span>**7.10 Multicore Distribution**

multicast use cases.

stances.c*()*

ModuleRef.c*()*

There are no extended production errors.

*Error Name:* PDUR\_E\_ROUTING\_PATH\_BUFFER\_OVERFLOW

**Short Descrtiption:** PDU Router shall report a **PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW** Production

**Secondary Parameters:** The condition under which the FAIL and/or PASS detection is active: **None**

**Time Required:** Not applicable. (there is no timeout monitoring in the PDU Router) **Monitor Frequency:** Upon a PduR API related to the [PduRRoutingPath](#page-115-1) is called.

**Detection Criteria: FAIL** - Every PduRTxBuffer becomes occupied **PASS** - At least one PduRTxBuffer available

<span id="page-60-4"></span>**[SWS\_PduR\_00221]** dIf development error detection is enabled, a PDU identifier is not within the specified range, and the PDU identifier is configured to be used by the PDU Router module, the PDU Router module shall report the error [PDUR\\_E\\_PDU\\_-](#page-59-7) [ID\\_INVALID](#page-59-7) to the DET module, when [PduRDevErrorDetect](#page-109-1) is enabled.c*[\(SRS\\_-](#page-26-6)*

The PduR module is distributed over all partitions and acts as a central inter-partition dispatcher for any inter-partition (inter-core) routing path(s), mainly for gateway and

For further explanations about the distribution principles, please see chapter "Com-

**[SWS\_PduR\_00836]** dThe PDU Router module configuration generator shall examine the partition assignment of each source/destination I-PDU of all routing path in-

**[SWS\_PduR\_00837]** dThe PDU Router module configuration generator shall take over the dedicated partition reference if an EcucPduDedicatedPartition container is available for the respective module, referred by EcucPduDedicatedPartitionBsw

61 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Stack Distribution" within the [\[8,](#page-19-10) Guide to BSW Distribution].

Error to **Dem** when there is a change in the overall [PduRBuffer](#page-123-2) occupancy.

<span id="page-60-5"></span>**[SWS\_PduR\_00921]** d

c*()*

**[SWS\_PduR\_00838]** dIn case no module individual dedicated partition reference (EcucPduDedicatedPartition) is available for the respective module, the PDU Router module configuration generator shall take over the default partition refer-

**[SWS\_PduR\_00839]** dThe PDU Router module configuration generator shall process a routing path as intra-partition communication, if both connected I-PDUs (source and

**[SWS\_PduR\_00840]** dThe PDU Router module configuration generator shall process a routing path as inter-partition communication, if the connected source and target

<span id="page-61-2"></span>**[SWS\_PduR\_00841]** dIn configurations, in which upper and/or lower layers reside in different partitions, PduR may provide one init function per ECUC partition.c*[\(SRS\\_-](#page-25-6)*

**[SWS\_PduR\_CONSTR\_00861]** dThe PDU Router shall only accept PduRRoutingPath Groups, which contain [PduRRoutingPaths](#page-113-1) having all destination I-PDUs assigned to

The intra-partition communication behavior should not be altered, even though there

**[SWS\_PduR\_CONSTR\_00842]** dFor routing paths with TriggerTransmit Transmission from an upper layer module the PDU Router shall accept intra-partition routings only.c

This chapter describes, how the PduR shall handle inter-partition routing paths. This means a destination PDU is mapped to a different ECUC partition than the correspond-

PduR shall perform the actual cross-partition communication with respect to data and

Note: The [\[8,](#page-19-10) Guide to BSW Distribution] describes the ways how to solve a context switch in a multicore environment within its chapter "BSW Distribution in Multi-Core

62 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

are upper and/or lower layers, which reside in different partitions.

ence of the I-PDU.c*()*

the same partition.c*()*

*()*

ing source Pdu.

call context.

Systems".

target) are assigned to the same partition.c*()*

I-PDU are assigned to different partitions.c*()*

*[BSW\\_00459,](#page-25-6) [SRS\\_BSW\\_00460\)](#page-25-7)*

<span id="page-61-0"></span>**7.10.1 Intra-partition Routing Path**

<span id="page-61-1"></span>**7.10.2 Inter-partition Routing Path**

<span id="page-62-0"></span>**7.10.2.1 Upper layer module interaction**

titionRef of the [PduRDestPduRef](#page-119-0)).c*()*

transmit cancellation or not.c*()*

of the [PduRDestPduRef](#page-119-0)).c*()*

reception cancellation or not.c*()*

request or not.c*()*

**[SWS\_PduR\_00843]** dFor inter-partition routing paths, the return value of the function [PduR\\_<User:Up>Transmit](#page-71-6) shall reflect if the PduR itself has accepted the transmit

**[SWS\_PduR\_00844]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-71-6) [<User:Up>Transmit](#page-71-6) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Lo>\_Transmit in the call context of [PduR\\_<User:Up>Transmit](#page-71-6). PduR shall call <Provider:Lo>\_Transmit in the ECUC partition context of the <Provider:Lo> module (in fact of the ECUC partition defined via the EcucPduDefaultPartitionRef or the EcucPduDedicatedPar-

**[SWS\_PduR\_00845]** dFor inter-partition routing paths, the return value of the function [PduR\\_<User:Up>CancelTransmit](#page-72-4) shall reflect if the PduR itself has accepted the

**[SWS\_PduR\_00846]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-72-4) [<User:Up>CancelTransmit](#page-72-4) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Lo/LoTp>\_CancelTransmit in the call context of [PduR\\_<User:Up>CancelTransmit](#page-72-4). PduR shall call <Provider:Lo/LoTp>\_CancelTransmit in the ECUC partition context of the <Provider:Lo/LoTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPduDedicatedPartitionRef

**[SWS\_PduR\_00847]** dFor inter-partition routing paths, the return value of the function [PduR\\_<User:Up>CancelReceive](#page-72-5) shall reflect if the PduR itself has accepted the

**[SWS\_PduR\_00848]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-72-5) [<User:Up>CancelReceive](#page-72-5) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:LoTp>\_CancelReceive in the call context of [PduR\\_<User:Up>CancelReceive](#page-72-5). PduR shall call<Provider:Lo Tp>\_CancelReceive in the ECUC partition context of the <Provider:LoTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [PduRSrcPduRef](#page-121-1)).c*()*

**[SWS\_PduR\_00849]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-73-3) [<User:Lo>RxIndication](#page-73-3) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Up>\_RxIndication in the call context of [PduR\\_<User:Lo>RxIndication](#page-73-3). PduR shall call <Provider:Up>\_Rx Indication in the ECUC partition context of the <Provider:Up> module (in fact of

63 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-62-1"></span>**7.10.2.2 Lower layer Communication Interface module interaction**

the ECUC partition context defined via the EcucPduDefaultPartitionRef or the

**[SWS\_PduR\_00850]** dFor inter-partition routing paths, the call to the function [PduR\\_<User:Lo>TxConfirmation](#page-74-5) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:Up>\_TxConfirmation in the call context of [PduR\\_<User:Lo>TxConfirmation](#page-74-5). PduR shall call <Provider:Up>\_TxConfirmation in the ECUC partition context of the <Provider:Up> module (in fact of the ECUC partition context defined via the Ecuc PduDefaultPartitionRef or the EcucPduDedicatedPartitionRef of the

**[SWS\_PduR\_00851]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-75-3) [<User:LoTp>CopyRxData](#page-75-3) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_CopyRxData in the call context of [PduR\\_<User:LoTp>CopyRxData](#page-75-3). PduR shall call <Provider:UpTp>\_ CopyRxData in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or

**[SWS\_PduR\_00852]** dFor inter-partition routing paths, the return value of the function [PduR\\_<User:LoTp>CopyRxData](#page-75-3) shall reflect the status of the PduR but not of

**[SWS\_PduR\_00853]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-76-4) [<User:LoTp>RxIndication](#page-76-4) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_RxIndication in the call context of [PduR\\_<User:LoTp>RxIndication](#page-76-4). PduR shall call <Provider:Up Tp>\_RxIndication in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartition

**[SWS\_PduR\_00854]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-76-5) [<User:LoTp>StartOfReception](#page-76-5) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_StartOfReception in the call context of [PduR\\_<User:LoTp>StartOfReception](#page-76-5). PduR shall call <Provider:UpTp>\_StartOfReception in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPduDedicatedPartitionRef

**[SWS\_PduR\_00855]** dFor inter-partition routing paths, the return value of the function PduR\_<User:LoTp>StartOfReception shall reflect the status of the PduR but not

64 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Ref or the EcucPduDedicatedPartitionRef of the [PduRDestPduRef](#page-119-0)).c*()*

EcucPduDedicatedPartitionRef of the [PduRSrcPduRef](#page-121-1)).c*()*

<span id="page-63-0"></span>**7.10.2.3 Lower layer Transport Protocol module interaction**

the EcucPduDedicatedPartitionRef of the [PduRDestPduRef](#page-119-0)).c*()*

[PduRSrcPduRef](#page-121-1)).c*()*

Provider:UpTp.c*()*

of the [PduRDestPduRef](#page-119-0)).c*()*

of Provider:UpTp.c*()*

**[SWS\_PduR\_00856]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-77-2) [<User:LoTp>CopyTxData](#page-77-2) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_CopyTxData in the call context of [PduR\\_<User:LoTp>CopyTxData](#page-77-2). PduR shall call <Provider:UpTp>\_ CopyTxData in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or

**[SWS\_PduR\_00857]** dFor inter-partition routing paths, the return value of the function [PduR\\_<User:LoTp>CopyTxData](#page-77-2) shall reflect the status of the PduR but not of

**[SWS\_PduR\_00858]** dFor inter-partition routing paths, the call to the function [PduR\\_-](#page-78-2) [<User:LoTp>TxConfirmation](#page-78-2) shall only execute code that is assigned to the same ECUC partition. PduR shall not call the <Provider:UpTp>\_TxConfirmation in the call context of [PduR\\_<User:LoTp>TxConfirmation](#page-78-2). PduR shall call <Provider:UpTp>\_TxConfirmation in the ECUC partition context of the <Provider:UpTp> module (in fact of the ECUC partition context defined via the Ecuc PduDefaultPartitionRef or the EcucPduDedicatedPartitionRef of the

**[SWS\_PduR\_00859]** dFor inter-partition Transport Protocol module interactions, PduR shall be the relay between <User:Lo/UpTp> and <Provider:Lo/UpTp> routing

Note: The reception behavior on the source bus depends on the PduR's configuration

**[SWS\_PduR\_00860]** dPduR shall treat inter-partition Transport Protocol module inter-

Note: Configurations, in which upper and/or lower Transport Protocol layers reside in different partitions will have an effect on the timing (latency) and potentially the behavior on the bus (late abort of Rx transmission in case the <User:Lo/UpTp> was not ready to receive). If this cannot be tolerated, all participating modules have to be mapped to

**[SWS\_PduR\_00881]** dFor inter-partition routing paths, the call to the following func-

65 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

tions shall only execute code that is assigned to the same ECUC partition:

the EcucPduDedicatedPartitionRef of the [PduRSrcPduRef](#page-121-1)).c*()*

paths and decouple the call context by intermediate buffering.c*()*

([PduRTpThreshold](#page-116-1)/[PduRSourcePduBlockSize](#page-120-1)).

<span id="page-64-0"></span>**7.10.2.4 Communication Interface Gatewaying**

• [PduR\\_<SrcLo>RxIndication,](#page-73-3)

• [PduR\\_<DstLo>TriggerTransmit,](#page-74-6)

• [PduR\\_<DstLo>TxConfirmation.](#page-74-5)

Provider:UpTp.c*()*

[PduRSrcPduRef](#page-121-1)).c*()*

actions as gateway routings.c*()*

the same partition.

PduR shall not call the <DstLo>\_Transmit in the call context of [PduR\\_<SrcLo>](#page-73-3) [RxIndication.](#page-73-3) PduR shall call <DstLo>\_Transmit in the ECUC partition context of the <DstLo> module (in fact of the ECUC partition context defined via the EcucPdu DefaultPartitionRef or the EcucPduDedicatedPartitionRef of the [PduR-](#page-119-0)

**[SWS\_PduR\_00882]** dFor inter-partition routing paths, the call to the following func-

PduR shall not call the <DstLoTp>\_Transmit in the call context of [PduR\\_<SrcLoTp>](#page-76-5) [CopyRxData,](#page-76-5) [PduR\\_<DstLoTp>TxConfirmation.](#page-78-2) PduR shall call <DstLoTp>\_Transmit in the ECUC partition context of the <DstLoTp> module (in fact of the ECUC partition context defined via the EcucPduDefaultPartitionRef or the EcucPdu

**[SWS\_PduR\_00883]** dFor inter-partition routing paths, PduR shall allow concurrent

tions shall only execute code that is assigned to the same ECUC partition:

[DestPduRef](#page-119-0)).c*()*

c*()*

<span id="page-65-0"></span>**7.10.2.5 Transport Protocol Gatewaying**

• [PduR\\_<SrcLoTp>StartOfReception,](#page-76-5)

• [PduR\\_<SrcLoTp>CopyRxData,](#page-75-3)

• [PduR\\_<DstLoTp>CopyTxData,](#page-77-2)

• [PduR\\_<SrcLoTp>RxIndication,](#page-76-4)

• [PduR\\_<DstLoTp>TxConfirmation.](#page-78-2)

DedicatedPartitionRef of the [PduRDestPduRef](#page-119-0)).c*()*

invocations of the following API-pairs from different ECUC partitions

• [PduR\\_<SrcLoTp>CopyRxData](#page-75-3) **and** [PduR\\_<DstLoTp>CopyTxData,](#page-77-2)

• [PduR\\_<SrcLoTp>RxIndication](#page-76-4) **and** [PduR\\_<DstLoTp>CopyTxData,](#page-77-2)

• [PduR\\_<SrcLoTp>CopyRxData](#page-75-3) **and** [PduR\\_<DstLoTp>TxConfirmation,](#page-78-2)

• [PduR\\_<SrcLoTp>RxIndication](#page-76-4) **and** [PduR\\_<DstLoTp>TxConfirmation.](#page-78-2)

66 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-66-0"></span>**8 API specification**

<span id="page-66-1"></span>**8.1 Imported types**

ComStack\_Types

c*[\(SRS\\_BSW\\_00301\)](#page-24-7)*

<span id="page-66-2"></span>**8.2 Type definitions**

<span id="page-66-3"></span>**8.2.1 PduR\_PBConfigType**

affecting other modules/applications.

*Name* PduR\_PBConfigType

*Kind* Structure *Elements* –

The following paragraphs specify the API of the PDU Router module.

In this chapter all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

The post-build-time configuration fulfills two functionalities:

ration may be reprogrammed after compile-time

*Type* –

and one is selected at init of the PDU Router module

<span id="page-66-5"></span>**[SWS\_PduR\_00743] Definition of datatype PduR\_PBConfigType** d

<span id="page-66-4"></span>**[SWS\_PduR\_00333] Definition of imported datatypes of module PduR** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

• Post-build selectable, where more than one configuration is located in the ECU,

• Post-build loadable, where one configuration is located in the ECU. This configu-

Basically there is no restriction to mix both selectable and loadable. Typically the postbuild loadable is located in its own flash sector where it can be reprogrammed without

<span id="page-66-6"></span>5

67 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

4

c*[\(SRS\\_BSW\\_00400,](#page-24-8) [SRS\\_BSW\\_00438,](#page-25-8) [SRS\\_BSW\\_00404,](#page-24-9) [SRS\\_BSW\\_00305\)](#page-24-10)*

<span id="page-67-4"></span>**[SWS\_PduR\_00241]** dThe type [PduR\\_PBConfigType](#page-66-6) is an external data structure containing post-build-time configuration data of the PDU Router module which shall be implemented in PduR\_PBcfg.c.c*[\(SRS\\_BSW\\_00438,](#page-25-8) [SRS\\_BSW\\_00404\)](#page-24-9)* (see Chapter

*Description* Identification of the post-build configuration currently used for routing I-PDUs. An ECU may contain several configurations (post-build selectable), each have unique Id.

The routing path group ID is used for identifying a specific group of routing paths. Since a [PduRRoutingPath](#page-115-1) links one source I-PDU and one destination I-PDU, it is possible

68 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-67-2"></span>**[SWS\_PduR\_00654] Definition of datatype PduR\_RoutingPathGroupIdType** d

*Comment* implementation specific *Description* Data structure containing post-build-time configuration data of the PDU Router.

This type is returned by the [PduR\\_GetConfigurationId](#page-69-6) API.

c*[\(SRS\\_BSW\\_00405,](#page-24-11) [SRS\\_BSW\\_00305,](#page-24-10) [SRS\\_GTW\\_06097\)](#page-26-7)*

to enable/disable routing per network or per PDU kind.

<span id="page-67-3"></span>**[SWS\_PduR\_00771] Definition of datatype PduR\_PBConfigIdType** d

*Available via* PduR.h

[subsection](#page-22-2) [5.1.1](#page-22-2) and [section](#page-99-0) [10.2\)](#page-99-0).

<span id="page-67-0"></span>**8.2.2 PduR\_PBConfigIdType**

<span id="page-67-5"></span>*Name* PduR\_PBConfigIdType

<span id="page-67-1"></span>**8.2.3 PduR\_RoutingPathGroupIdType**

<span id="page-67-6"></span>*Name* PduR\_RoutingPathGroupIdType

*Description* Identification of a Routing Table

c*[\(SRS\\_BSW\\_00305,](#page-24-10) [SRS\\_GTW\\_06120\)](#page-27-4)*

*Kind* Type *Derived from* uint16

*Available via* PduR.h

*Kind* Type *Derived from* uint16

*Available via* PduR.h

<span id="page-68-0"></span>**8.2.4 PduR\_StateType**

*Available via* PduR.h

<span id="page-68-3"></span>**8.3.1.1 PduR\_Init**

*Name* PduR\_StateType *Kind* Enumeration

*Description* States of the PDU Router

<span id="page-68-1"></span>**8.3 Function definitions**

*Service Name* PduR\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0xf0

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

*Syntax* void PduR\_Init (

)

*Description* Initializes the PDU Router

<span id="page-68-5"></span>**[SWS\_PduR\_00742] Definition of datatype PduR\_StateType** d

c*[\(SRS\\_BSW\\_00305,](#page-24-10) [SRS\\_BSW\\_00335,](#page-24-12) [SRS\\_BSW\\_00406\)](#page-24-3)*

<span id="page-68-2"></span>**8.3.1 General functions provided by the PDU Router**

<span id="page-68-4"></span>**[SWS\_PduR\_00334] Definition of API function PduR\_Init** d

*Parameters (in)* ConfigPtr Pointer to post build configuration

<span id="page-68-10"></span>[const PduR\\_PBConfigType\\*](#page-66-6) ConfigPtr

c*[\(SRS\\_BSW\\_00101,](#page-24-13) [SRS\\_BSW\\_00358,](#page-24-14) [SRS\\_BSW\\_00414,](#page-25-9) [SRS\\_BSW\\_00310\)](#page-24-4)*

important that the PDU Router module is initialized before interfaced modules.

cording enable at start configuration parameter.c*[\(SRS\\_GTW\\_06120\)](#page-27-4)*

Integration note: To avoid problems calling the PDU Router module uninitialized it is

<span id="page-68-6"></span>**[SWS\_PduR\_00709]** dAfter initialization all I-PDU routing groups shall be enabled ac-

69 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Note: NULL pointer checking is specified within document [\[2,](#page-19-4) SWS BSW General].

*Range* PDUR\_UNINIT – PDU Router not initialised

<span id="page-68-9"></span><span id="page-68-8"></span><span id="page-68-7"></span>PDUR\_ONLINE – PDU Router initialized successfully

<span id="page-69-0"></span>**8.3.1.2 PduR\_GetVersionInfo**

*Service ID [hex]* 0xf1

*Return value* None

*Available via* PduR.h

*Service ID [hex]* 0xf2

*Available via* PduR.h

*[GTW\\_06097\)](#page-26-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-69-1"></span>**8.3.1.3 PduR\_GetConfigurationId**

*Service Name* PduR\_GetConfigurationId

c*[\(SRS\\_GTW\\_06097,](#page-26-7) [SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-69-6"></span>void )

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* PduR\_GetVersionInfo

*Syntax* void PduR\_GetVersionInfo (

*Description* Returns the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-25-10) [SRS\\_BSW\\_00411,](#page-25-11) [SRS\\_BSW\\_00310\)](#page-24-4)*

*Syntax* [PduR\\_PBConfigIdType](#page-67-5) PduR\_GetConfigurationId (

*Return value* [PduR\\_PBConfigIdType](#page-67-5) Identifier of the post-build time configuration

*Description* Returns the unique identifier of the post-build time configuration of the PDU Router

<span id="page-69-4"></span>**[SWS\_PduR\_00280]** dThe function [PduR\\_GetConfigurationId](#page-69-6) shall return the unique identifier of the post-build time configuration of the PDU Router module.c*[\(SRS\\_-](#page-26-7)*

70 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

)

<span id="page-69-2"></span>**[SWS\_PduR\_00338] Definition of API function PduR\_GetVersionInfo** d

<span id="page-69-5"></span>Std\_VersionInfoType\* versionInfo

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

<span id="page-69-3"></span>**[SWS\_PduR\_00341] Definition of API function PduR\_GetConfigurationId** d

<span id="page-70-0"></span>**8.3.1.4 PduR\_EnableRouting**

*Service ID [hex]* 0xf3

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR.h

<span id="page-70-1"></span>**8.3.1.5 PduR\_DisableRouting**

*Service ID [hex]* 0xf4

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* PduR\_DisableRouting

*Syntax* void PduR\_DisableRouting (

)

*[GTW\\_06120\)](#page-27-4)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* PduR\_EnableRouting

*Syntax* void PduR\_EnableRouting (

)

*Description* Enables a routing path group.

c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-70-2"></span>**[SWS\_PduR\_00615] Definition of API function PduR\_EnableRouting** d

<span id="page-70-8"></span>[PduR\\_RoutingPathGroupIdType](#page-67-6) id

*Parameters (in)* id Identification of the routing path group. Routing path groups are

<span id="page-70-4"></span>**[SWS\_PduR\_00647]** dIf the routing path group id does not exist, then the PDU Router

<span id="page-70-5"></span>**[SWS\_PduR\_00648]** dIf the routing path group id does not exist and the [PduRDev-](#page-109-1)[ErrorDetect](#page-109-1) is enabled, the PDU Router module shall report [PDUR\\_E\\_ROUTING\\_-](#page-59-8)

<span id="page-70-6"></span>**[SWS\_PduR\_00899]** dIf the routing path group exists and the routing path group is already enabled, then the PDU Router module shall return with no action.c*[\(SRS\\_-](#page-27-4)*

> id Identification of the routing path group. Routing path groups are defined in the PDU router configuration.

<span id="page-70-9"></span>initialize true: initialize single buffers to the default value false: retain current value of single buffers

5

71 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

module shall return with no action.c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_BSW\\_00323\)](#page-24-6)*

<span id="page-70-3"></span>**[SWS\_PduR\_00617] Definition of API function PduR\_DisableRouting** d

<span id="page-70-7"></span>[PduR\\_RoutingPathGroupIdType](#page-67-6) id,

boolean initialize

[PATH\\_GROUP\\_ID\\_INVALID](#page-59-8).c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_BSW\\_00323\)](#page-24-6)*

defined in the PDU router configuration.

4

<span id="page-71-4"></span>**[SWS\_PduR\_00716]** dIf the routing path group id does not exist, then the PDU Router

<span id="page-71-3"></span>**[SWS\_PduR\_00649]** dIf the routing path table id does not exist and the [PduRDev-](#page-109-1)[ErrorDetect](#page-109-1) is enabled, the PDU Router module shall report [PDUR\\_E\\_ROUTING\\_-](#page-59-8)

<span id="page-71-5"></span>**[SWS\_PduR\_00896]** dIf the routing path group exists and the routing path group is already disabled, then the PDU Router module shall return with no action.c*[\(SRS\\_-](#page-27-4)*

<span id="page-71-0"></span>**8.3.2 Configurable interfaces definitions for interaction with upper layer mod-**

Since the API description now has a generic approach, the serviceIds of the upper layer API functions are generic as well. To differentiate between several upper layers, the PduR uses the moduleIds of the upper layer modules as the instanceId

<span id="page-71-2"></span>**[SWS\_PduR\_00406] Definition of API function PduR\_<User:Up>Transmit** d

<span id="page-71-7"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-71-6"></span>const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

72 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

module shall return with no action.c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_BSW\\_00323\)](#page-24-6)*

[PATH\\_GROUP\\_ID\\_INVALID](#page-59-8).c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_BSW\\_00323\)](#page-24-6)*

argument in the Det call originated from APIs listed in this section.

*Syntax* Std\_ReturnType PduR\_<User:Up>Transmit ( PduIdType TxPduId,

*Parameters (out)* None *Return value* None

*Available via* PduR.h

*[GTW\\_06120\)](#page-27-4)*

**ule**

*Description* Disables a routing path group.

c*[\(SRS\\_GTW\\_06120,](#page-27-4) [SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-71-1"></span>**8.3.2.1 PduR\_<User:Up>Transmit**

*Service Name* PduR\_<User:Up>Transmit

)

*Description* Requests transmission of a PDU.

*Available via* PduR\_<module>.h

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06114,](#page-27-5) [SRS\\_GTW\\_06115,](#page-27-6)*

<span id="page-72-3"></span>**[SWS\_PduR\_00769] Definition of API function PduR\_<User:Up>CancelTransmit**

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

c*[\(SRS\\_GTW\\_06122,](#page-27-3) [SRS\\_GTW\\_06114,](#page-27-5) [SRS\\_GTW\\_06115,](#page-27-6) [SRS\\_GTW\\_06116,](#page-27-7)*

<span id="page-72-2"></span>**[SWS\_PduR\_00767] Definition of API function PduR\_<User:Up>CancelReceive** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

5

73 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

E\_NOT\_OK: Cancellation was rejected by the destination module.

E\_NOT\_OK: Cancellation was rejected by the destination module.

*[SRS\\_GTW\\_06116,](#page-27-7) [SRS\\_GTW\\_06130,](#page-28-0) [SRS\\_BSW\\_00310\)](#page-24-4)*

*Syntax* Std\_ReturnType PduR\_<User:Up>CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

<span id="page-72-0"></span>**8.3.2.2 PduR\_<User:Up>CancelTransmit**

*Service Name* PduR\_<User:Up>CancelTransmit

<span id="page-72-4"></span>)

module.

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Available via* PduR\_<module>.h

*[SRS\\_GTW\\_06130,](#page-28-0) [SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-72-1"></span>**8.3.2.3 PduR\_<User:Up>CancelReceive**

*Service Name* PduR\_<User:Up>CancelReceive

<span id="page-72-5"></span>)

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType PduR\_<User:Up>CancelReceive ( PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

d

4 *Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06114,](#page-27-5) [SRS\\_GTW\\_06115,](#page-27-6) [SRS\\_GTW\\_06116,](#page-27-7)*

<span id="page-73-0"></span>**8.3.3 Configurable interfaces definitions for lower layer communication inter-**

Since the API description now has a generic approach, the serviceIds of the lower layer API functions are generic as well. To differentiate between several lower layers, the PduR uses the moduleIds of the lower layer modules as the instanceId

<span id="page-73-2"></span>**[SWS\_PduR\_00362] Definition of callback function PduR\_<User:Lo>RxIndica-**

<span id="page-73-5"></span><span id="page-73-4"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

argument in the Det call originated from APIs listed in this section.

module.

*Available via* PduR\_<module>.h

*[SRS\\_GTW\\_06130,](#page-28-0) [SRS\\_BSW\\_00310\)](#page-24-4)*

**face module interaction**

<span id="page-73-1"></span>**8.3.3.1 PduR\_<User:Lo>RxIndication**

*Service Name* PduR\_<User:Lo>RxIndication

)

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* PduR\_<module>.h

*[SRS\\_GTW\\_06130,](#page-28-0) [SRS\\_BSW\\_00310\)](#page-24-4)*

*Sync/Async* Synchronous

*Syntax* void PduR\_<User:Lo>RxIndication (

<span id="page-73-3"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06116,](#page-27-7) [SRS\\_GTW\\_06117,](#page-27-8) [SRS\\_GTW\\_06123,](#page-27-9)*

74 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**tion** d

<span id="page-74-0"></span>**8.3.3.2 PduR\_<User:Lo>TxConfirmation**

*Service Name* PduR\_<User:Lo>TxConfirmation

)

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**Transmit** d

*Sync/Async* Synchronous

*Available via* PduR\_<module>.h

*[SRS\\_GTW\\_06130,](#page-28-0) [SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-74-1"></span>**8.3.3.3 PduR\_<User:Lo>TriggerTransmit**

*Service Name* PduR\_<User:Lo>TriggerTransmit

<span id="page-74-6"></span>)

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

*Syntax* void PduR\_<User:Lo>TxConfirmation (

<span id="page-74-5"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Syntax* Std\_ReturnType PduR\_<User:Lo>TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

75 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

data in SduLength.

number of copied bytes.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

**tion** d

<span id="page-74-2"></span>**[SWS\_PduR\_00365] Definition of callback function PduR\_<User:Lo>TxConfirma-**

<span id="page-74-4"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06116,](#page-27-7) [SRS\\_GTW\\_06117,](#page-27-8) [SRS\\_GTW\\_06123,](#page-27-9)*

<span id="page-74-3"></span>**[SWS\_PduR\_00369] Definition of callback function PduR\_<User:Lo>Trigger**

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

c*[\(SRS\\_GTW\\_06012,](#page-25-2) [SRS\\_GTW\\_06032,](#page-26-2) [SRS\\_GTW\\_06116,](#page-27-7) [SRS\\_GTW\\_06117,](#page-27-8)*

<span id="page-75-0"></span>**8.3.4 Configurable interfaces definitions for lower layer transport protocol mod-**

Since the API description now has a generic approach, the serviceIds of the lower layer transport protocol API functions are generic as well. To differentiate between several lower layers, the PduR uses the moduleIds of the lower layer modules as the

<span id="page-75-2"></span>**[SWS\_PduR\_00512] Definition of callback function PduR\_<User:LoTp>CopyRx**

info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

instanceId argument in the Det call originated from APIs listed in this section.

*Available via* PduR\_<module>.h

**ule interaction**

**Data** d

<span id="page-75-1"></span>**8.3.4.1 PduR\_<User:LoTp>CopyRxData**

*Service Name* PduR\_<User:LoTp>CopyRxData

)

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* PduR\_<module>.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType PduR\_<User:LoTp>CopyRxData ( PduIdType id,

> <span id="page-75-3"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06121,](#page-27-10) [SRS\\_BSW\\_00310\)](#page-24-4)*

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

76 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

*[SRS\\_GTW\\_06123,](#page-27-9) [SRS\\_GTW\\_06130,](#page-28-0) [SRS\\_BSW\\_00310\)](#page-24-4)*

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

<span id="page-76-0"></span>**8.3.4.2 PduR\_<User:LoTp>RxIndication**

*Service Name* PduR\_<User:LoTp>RxIndication

)

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**Reception** d

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* PduR\_<module>.h

*Syntax* void PduR\_<User:LoTp>RxIndication ( PduIdType id,

<span id="page-76-4"></span>Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

*Syntax* BufReq\_ReturnType PduR\_<User:LoTp>StartOfReception (

id Identification of the I-PDU.

<span id="page-76-6"></span>TpSduLength Total length of the N-SDU to be received.

5

77 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

info Pointer to a PduInfoType structure containing the payload data

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06121,](#page-27-10) [SRS\\_BSW\\_00310\)](#page-24-4)*

<span id="page-76-1"></span>**8.3.4.3 PduR\_<User:LoTp>StartOfReception**

*Service Name* PduR\_<User:LoTp>StartOfReception

)

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-76-5"></span>PduIdType id,

**tion** d

<span id="page-76-2"></span>**[SWS\_PduR\_00375] Definition of callback function PduR\_<User:LoTp>RxIndica-**

<span id="page-76-7"></span>result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

<span id="page-76-3"></span>**[SWS\_PduR\_00507] Definition of callback function PduR\_<User:LoTp>StartOf**

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

4 *Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-77-1"></span>**[SWS\_PduR\_00518] Definition of callback function PduR\_<User:LoTp>CopyTx**

Length equal to 0.

c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06121,](#page-27-10) [SRS\\_BSW\\_00310\)](#page-24-4)*

*Syntax* BufReq\_ReturnType PduR\_<User:LoTp>CopyTxData ( PduIdType id,

> <span id="page-77-2"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

*Available via* PduR\_<module>.h

**Data** d

<span id="page-77-0"></span>**8.3.4.4 PduR\_<User:LoTp>CopyTxData**

*Service Name* PduR\_<User:LoTp>CopyTxData

)

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

protocol module.

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

78 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

aborted. bufferSizePtr remains unchanged.

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

<span id="page-78-1"></span>**[SWS\_PduR\_00381] Definition of callback function PduR\_<User:LoTp>TxConfir-**

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06121,](#page-27-10) [SRS\\_BSW\\_00310\)](#page-24-4)*

*Parameters (inout)* None

*Available via* PduR\_<module>.h

**mation** d

<span id="page-78-0"></span>**8.3.4.5 PduR\_<User:LoTp>TxConfirmation**

*Service Name* PduR\_<User:LoTp>TxConfirmation

)

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void PduR\_<User:LoTp>TxConfirmation ( PduIdType id,

<span id="page-78-2"></span>Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

<span id="page-78-3"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

5

79 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

<span id="page-78-4"></span>upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

As any PDU Router operation is triggered by an adjacent communication module the

The PDU router module is modeled as a generic module that can interface to different upper and lower modules. The approach taken to model this generic approach is to have a virtual module called GenericComServices. This virtual module contains a set of APIs that the PDU router will call in upper layer or lower layer modules. These APIs are generic in the way that they contain a tag <Lo>, <Up> and <LoTp> that is replaced with the interfaced module. The tag is set by the configuration in the [PduRBswModules](#page-103-2) container using the [PduRBswModuleRef](#page-108-0) reference parameter.

The PDU Router does not require mandatory interfaces. The required API functions

<span id="page-79-4"></span>**[SWS\_PduR\_91001] Definition of mandatory interfaces in module PduR** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all interfaces which are required to fulfill an optional functionality

80 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

been configured then this callout shall be called.

*API Function Header File Description*

whether the transmission was successful or not.

c*[\(SRS\\_GTW\\_06026,](#page-26-1) [SRS\\_GTW\\_06121,](#page-27-10) [SRS\\_BSW\\_00310\)](#page-24-4)*

In this chapter all interfaces required from other modules are listed.

PDU Router does not require scheduled functions.

*Return value* None

*Available via* PduR\_<module>.h

<span id="page-79-0"></span>**8.4 Scheduled functions**

<span id="page-79-1"></span>**8.5 Expected Interfaces**

<span id="page-79-2"></span>**8.5.1 Mandatory Interfaces**

depend on the configuration.

c*[\(SRS\\_BSW\\_00384\)](#page-24-15)*

of the module.

<span id="page-79-3"></span>**8.5.2 Optional Interfaces**

a PDU in a lower layer communication module.

PDU in a lower layer transport protocol module.

a PDU in a lower layer communication module.

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

API, the result indicates whether the transmission

transmitted on its network, the result indicates whether the transmission was successful or not.

communication interface module.

changing PduInfoPtr.

transmit a PDU.

availableDataPtr.

Length equal to 0.

was successful or not.

<span id="page-80-0"></span>**[SWS\_PduR\_00424] Definition of optional interfaces in module PduR** d

<Provider:Lo>\_Transmit – Requests transmission of a PDU.

<Provider:LoTp>\_Transmit – Requests transmission of a PDU.

<Provider:Lo>\_CancelTransmit – Requests cancellation of an ongoing transmission of

<Provider:LoTp>\_CancelReceive – Requests cancellation of an ongoing reception of a

<Provider:LoTp>\_CancelTransmit – Requests cancellation of an ongoing transmission of

<Provider:Up>\_RxIndication – Indication of a received PDU from a lower layer

<Provider:Up>\_TriggerTransmit – Within this API, the upper layer module (called

<Provider:Up>\_TxConfirmation – The lower layer communication interface module

<Provider:UpTp>\_CopyRxData – This function is called to provide the received data of

<Provider:UpTp>\_CopyTxData – This function is called to acquire the transmit data of

<Provider:UpTp>\_StartOfReception – This function is called at the start of receiving an

<Provider:UpTp>\_TpRxIndication – Called after an I-PDU has been received via the TP

81 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<Provider:UpTp>\_TpTxConfirmation – This function is called after the I-PDU has been

Det\_ReportError Det.h Service to report development errors.

c*[\(SRS\\_BSW\\_00384\)](#page-24-15)*

*API Function Header File Description*

«module» CanIf

<span id="page-81-0"></span>**9 Sequence diagrams**

layer module of the PDU Router.

<span id="page-81-1"></span>**9.1 I-PDU Reception**

module.

The goal of this chapter is to make the understanding of the PDU Router easier. For this purpose sequence diagrams which show different communication scenarios are used. Please consider that the sequence diagrams are not exhaustive and are only used to support the functional specification (Chapter [7\)](#page-29-0) and API specification (Chapter [8\)](#page-66-0).

Focus of the sequence diagrams is the PDU Router and therefore interactions between

Note: The sequence diagrams of the I-PDU Multiplexer are shown in [\[4\]](#page-19-6). Depending on the interaction scenario the IpduM has to be considered as an upper layer or a lower

Note: The diagrams in this chapter are to show specific use-cases. They are not

The reception of an I-PDU received from a Communication Interface module or from

Note that the PDU Router is not the only customer for the Communication Interface modules and I-PDUs. Other modules such as NM and TP modules receive PDUs

Following [Figure](#page-81-3) [9.1](#page-81-3) shows reception of I-PDU from the CanIf module to the COM

«module» PduR

--

<span id="page-81-3"></span> -

 -

  ---

**Figure 9.1: CanIf to COM I-PDU reception**

82 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

other modules (e.g. between an interface and its driver) are not shown.

requirements for an implementation of the PDU Router module.

Transport Protocol module and forwarded to the COM module.

directly from the Communication Interface modules.

<span id="page-81-2"></span>**9.1.1 CanIf module I-PDU reception**

copy buffer()

Com\_RxIndication(PduIdType, const PduInfoType\*)

«module» Com

«module» FrIf

> «module» LinIf

<span id="page-82-0"></span>**9.1.2 FrIf module I-PDU reception**

«module» Com

ule.

ule.

Following [Figure](#page-82-3) [9.2](#page-82-3) shows reception of I-PDU from the FrIf module to the COM mod-

«module» PduR

--

--

module. The reception is made using the Transport Protocol APIs.

Com\_RxIndication(PduIdType, const PduInfoType\*)

copy buffer()

<span id="page-82-2"></span>**9.1.4 CanTp module I-PDU reception**

<span id="page-82-4"></span> -

 -

  ---

**Figure 9.3: LinIf to COM I-PDU reception**

Following [Figure](#page-83-0) [9.4](#page-83-0) shows reception of I-PDU from the CanTp module to the DCM

83 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

Com\_RxIndication(PduIdType, const PduInfoType\*)

copy buffer()

<span id="page-82-1"></span>**9.1.3 LinIf module I-PDU reception**

«module» Com

<span id="page-82-3"></span> -

 -

  ---

**Figure 9.2: FrIf to COM I-PDU reception**

Following [Figure](#page-82-4) [9.3](#page-82-4) shows reception of I-PDU from the LinIf module to the COM mod-

«module» PduR

const PduInfoType\*)

PduR\_<User:Lo>RxIndication(PduIdType,

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType,

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduLengthType\*)

«module» PduR

<span id="page-83-0"></span>**Figure 9.4: CanTp to Dcm TP PDU reception**

84 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

«module» Dcm

copy data()

copy data()

copy data()

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

AUTOSAR CP R23-11

«module» CanTp

«module» CanIf

copy data()

<span id="page-84-0"></span>**9.2 I-PDU transmission**

module.

«module» Com

Interface module or a Transport Protocol module.

<span id="page-84-1"></span>**9.2.1 CanIf module I-PDU transmission**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

The transmission of an I-PDU transmitted from the COM module to a Communication

Following [Figure](#page-84-2) [9.5](#page-84-2) shows transmission of I-PDU from the COM module to the CanIf

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:lo>TxConfirmation(PduIdType, Std\_ReturnType)

 

**Figure 9.5: Com to CanIf I-PDU transmission**

85 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

«module» PduR

-

<span id="page-84-2"></span>-

<span id="page-85-0"></span>**9.2.2 FrIf module I-PDU transmission**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

-

-

 

<span id="page-85-1"></span> --

 --

**Figure 9.6: Com to FrIf I-PDU transmission**

86 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType\*)

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

module using trigger transmit.

copy buffer()

PduInfoType\*)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType,

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

«module» Com

Following [Figure](#page-85-1) [9.6](#page-85-1) shows transmission of I-PDU from the COM module to the FrIf

«module» PduR

AUTOSAR CP R23-11

«module» FrIf

> -

 

set flag()

«module» LinIf

<span id="page-86-0"></span>**9.2.3 LinIf module I-PDU transmission**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

copy buffer()

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

LIN sporadic frame.

«module» Com

Following [Figure](#page-86-1) [9.7](#page-86-1) shows transmission of I-PDU from the COM module to the LinIf module using transmit and later trigger transmit functions. In this case the I-PDU is a

> «module» PduR

-

-

 - -

<span id="page-86-1"></span>-

 -

 --

 -

**Figure 9.7: Com to LinIf I-PDU transmission (LIN sporadic frame)**

87 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 --

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>TriggerTransmit(Std\_ReturnType,

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduIdType, PduInfoType\*)

AUTOSAR CP R23-11

- 

set flag()

 

«module» LinIf

PduR\_<User:Lo>TriggerTransmit(PduIdType,

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*)

Following [Figure](#page-87-0) [9.8](#page-87-0) shows transmission of I-PDU from the COM module to the LinIf module using trigger transmit. In this case the I-PDU is all other types except LIN

> «module» PduR

-

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

copy buffer()

 - -

<span id="page-87-0"></span>

-

 

 -

 -

**Figure 9.8: Com to LinIf I-PDU transmission (LIN sporadic non-frame)**

88 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

--

  -

sporadic frame.

«module» Com

AUTOSAR CP R23-11

 ---

 

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

<span id="page-88-0"></span>**9.2.4 CanTp module I-PDU transmission**

Dcm\_TpTxConfirmation(PduIdType, Std\_ReturnType)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

copy data()

copy data()

module using the Transport Protocol API.

«module» Dcm

Following [Figure](#page-88-1) [9.9](#page-88-1) shows transmission of I-PDU from the DCM module to the CanTp

<span id="page-88-1"></span>**Figure 9.9: Dcm to CanTp PDU transmission**

89 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

«module» PduR

AUTOSAR CP R23-11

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

 

<span id="page-89-0"></span>**9.2.5 Multicast I-PDU transmission on Transport Protocol modules**

«module» PduR

the Transport Protocol API.

PduR\_<User:Up>Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_TpTxConfirmation(PduIdType,

<span id="page-89-1"></span>Std\_ReturnType)

**and LIN**

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

Dcm\_CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

«module» Dcm

Following [Figure](#page-89-1) [9.10](#page-89-1) shows transmission of I-PDU from the DCM module to the CanTp, FrTp and LinTp (LinIf includes the Transport Protocol module) module using

> «module» CanTp

FrTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType,

const PduInfoType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.10: Local PDU transmission on Transport Protocol from Dcm to CAN, FlexRay**

90 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

«module» FrTp

<span id="page-90-0"></span>**9.3 Gateway of I-PDU**

<span id="page-90-1"></span>**9.3.1 Gateway between two CanIfs**

-

-

#!-

 

 !!
 "  -

CanIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_<User:Lo>RxIndication(PduIdType,

const PduInfoType\*)

<span id="page-90-2"></span> -!!

! # -

 

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

-

 

**Figure 9.11: Gateway of I-PDU from CAN1 to CAN2**

91 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

-

(CAN1 and CAN2) using CanIf.

«module» PduR

Following use-cases shows how the PDU Router modules will gateway I-PDUs.

Following [Figure](#page-90-2) [9.11](#page-90-2) shows how an I-PDU is gatewayed between two CAN networks

«module» CanIf

> ---

 

copy data()

 

 

<span id="page-91-0"></span>**9.3.2 Gateway from CAN to FlexRay**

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

<span id="page-91-1"></span>-

 - -

 -

**Figure 9.12: Gateway of I-PDU from CAN to FlexRay**

92 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

 ## \$ -

 

copy buffer()

 

 - 

Following [Figure](#page-91-1) [9.12](#page-91-1) shows how an I-PDU is gatewayed between CAN and FlexRay,

PduR\_<User:Lo>RxIndication(PduIdType, const PduInfoType\*)

«module» FrIf

AUTOSAR CP R23-11

«module» CanIf

«module» LinIf

<span id="page-92-0"></span>**9.3.3 Gateway from CAN to LIN**

«module» PduR

-

 

alt

[if LIN sporadic frame]

-

[otherwise]

 

  - 

 

Following [Figure](#page-92-1) [9.13](#page-92-1) shows how an I-PDU is gatewayed from CAN to LIN, using trigger

 

-

-

<span id="page-92-1"></span>&

! -

 % 

 
 -

PduR\_<User:Lo>TxConfirmation(PduIdType, Std\_ReturnType)

PduR\_<User:Lo>Triggertransmit(PduIdType, PduInfoType \*)

LinIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

#\$

**Figure 9.13: Gateway of I-PDU from CAN to LIN**

93 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

 

"

«module» CanIf

transmit (LIN sporadic frame and all other LIN frame types).

PduR\_<User:Lo>RxIndication(PduIdType,

buffer IPDU()

copy data()

const PduInfoType\*)

AUTOSAR CP R23-11

flag frame for transmission()

«module» CanIf

> 

> > -

-

copy data()

<span id="page-93-0"></span>**9.3.4 Gateway from CAN to CAN and received by the COM module**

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

Following [Figure](#page-93-1) [9.14](#page-93-1) shows how an I-PDU is gatewayed from CAN1 to CAN2 and also

PduR\_<User:Lo>TxConfirmation(PduIdType,

<span id="page-93-1"></span>**Figure 9.14: Gateway of I-PDU from CAN to CAN and Com**

94 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

CanIf\_Transmit(Std\_ReturnType, PduIdType,

PduR\_<User:Lo>RxIndication(PduIdType,

Std\_ReturnType)

const PduInfoType\*)

const PduInfoType\*)

AUTOSAR CP R23-11

-

- 

 

<span id="page-94-0"></span>**9.3.5 Singlecast Gateway TP I-PDU**

«module» PduR

-

 

 -

--

 -

 

 

 

 

 

 

 

 

 

 

 

 -

 

 

 

 

Fly Gatewayed between two CAN networks.

copy data()

copy data()

Following [Figure](#page-94-1) [9.15](#page-94-1) shows how a Transport Protocol (multi N-PDU) I-PDU is On-The-

PduR\_<User:LoTp>StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

<span id="page-94-1"></span>PduR\_<User:LoTp>TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.15: TP PDU On-The-Fly Gatewaying**

95 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>RxIndication(PduIdType, Std\_ReturnType)

PduR\_<User:LoTp>CopyTxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_<User:LoTp>CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

AUTOSAR CP R23-11

«module» CanTp

<span id="page-95-0"></span>**9.3.6 Multicast Gateway TP I-PDU with Forwarding to Upper Layer**

ticast Gatewaying from J1939Tp to CAN and LIN with forwarding to DCM.

«module» PduR

«module» Dcm

copy data()

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

The following [Figure](#page-95-1) [9.16](#page-95-1) shows a Transport Protocol (multi N-PDU) I-PDU Direct Mul-

PduR\_J1939TpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

copy data()

PduR\_J1939TpRxIndication(PduIdType, Std\_ReturnType)

«module» J1939Tp

-

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_LinTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_LinTpTxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-95-1"></span>**Figure 9.16: TP PDU Direct Multicast Gatewaying with Forwarding to Upper Layer**

96 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_LinTpCopyTxData(BufReq\_ReturnType, PduIdType, const

LinTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

copy data()

copy data()

copy data()

copy data()

 -

«module» CanTp

> -

 -

 

 

-

 -

AUTOSAR CP R23-11

«module» LinTp

<span id="page-96-0"></span>**9.3.7 Gateway Single Frame TP I-PDU with Forwarding to Upper Layer**

«module» PduR

Gatewaying from CAN1 to CAN2 with forwarding to DCM.

«module» Dcm

copy data()

Dcm\_TpRxIndication(PduIdType, Std\_ReturnType)

and cannot be processed by the DCM.

Dcm\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

Dcm\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

The following [Figure](#page-96-1) [9.17](#page-96-1) shows a Transport Protocol I-PDU (contained in a SF) Direct

copy data()

copy data()

<span id="page-96-1"></span>**Figure 9.17: TP PDU Direct Gatewaying with Forwarding to Upper Layer**

The I-PDU must be buffered in the PDU Router since the DCM module is not aware of that it will be Gatewayed to CAN2. Such gatewaying is controlled by the configuration

97 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

PduInfoType\*, PduLengthType\*)

PduInfoType\*, PduLengthType, PduLengthType\*)

AUTOSAR CP R23-11

«module» CanTp

> -

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyRxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpRxIndication(PduIdType, Std\_ReturnType)

PduR\_CanTpStartOfReception(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

-

 -

 

-

 

«module» CanTp

<span id="page-97-0"></span>**9.3.8 Gateway Broadcast Announce Message of J1939Tp**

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

The following [Figure](#page-97-1) [9.18](#page-97-1) shows how routing of a broadcast TP protocol (e.g. BAM of

PduR\_J1939TpStartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType, PduLengthType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-97-1"></span>PduR\_CanTpTxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.18: Routing of Broadcast Tp protocol**

98 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

CanTp\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduR\_CanTpCopyTxData(BufReq\_ReturnType, PduIdType, const

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduR\_J1939TpCopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduR\_J1939TpRxIndication(PduIdType, const PduInfoType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

PduInfoType\*, RetryInfoType\*, PduLengthType\*)

AUTOSAR CP R23-11

«module» J1939Tp

<span id="page-98-0"></span>**10 Configuration specification**

<span id="page-98-1"></span>**10.1 How to read this chapter**

supported.c*[\(SRS\\_GTW\\_06002,](#page-25-12) [SRS\\_BSW\\_00404\)](#page-24-9)*

Router module, see further section [10.1.1.](#page-98-2)

*[GTW\\_06001,](#page-25-4) [SRS\\_BSW\\_00404\)](#page-24-9)*

*[\(SRS\\_GTW\\_06097,](#page-26-7) [SRS\\_BSW\\_00404\)](#page-24-9)*

PDU Router.

SWS\_BSWGeneral].

<span id="page-98-2"></span>**10.1.1 Variants**

update the ECU.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-98-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-99-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2,](#page-19-4)

<span id="page-98-4"></span>**[SWS\_PduR\_00295]** dThe PDU Router module shall support the update of the routing configuration (i.e. the PDU Router routing tables) at post build-time if this variant is

Support of post-build update of the routing table is not always desired. Therefore postbuild update of the routing table is only supported in the variant post-build of the PDU

The post-build comes in two flavors: Selectable and Loadable, there is no restriction

<span id="page-98-5"></span>**[SWS\_PduR\_00296]** dIf the variant post-build is supported, the update of the routing tables shall only be possible when the PDU Router module is uninitialized.c*[\(SRS\\_-](#page-25-4)*

Remark: The process how the update of the routing tables is performed is not restricted. Most likely a reflashing of the memory segment that holds the table will be done by the bootloader - a separate program which may be loaded after a reboot to

<span id="page-98-3"></span>**[SWS\_PduR\_00281]** dThe post-build time configuration of the PDU Router module shall be identifiable by the unique configuration identifier: [PduRConfigurationId](#page-114-0)c

Remark: The unique configuration identifier is not used to select one of multiple postbuild configuration sets of the PDU Router module, but for unique identification of the current PDU Router module post-build configuration, e.g. for Diagnostics or for checking at runtime that the post-build configurations of related communication modules

99 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

on using any of them in the PDU Router module or even a combination of them.

intend to leave Chapter [10.1](#page-98-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-123-1) specifies published information of the module PDU Router.

match. The configuration identifier can be read via the API [PduR\\_GetConfigura-](#page-69-6)

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in chapter [7](#page-29-0) and chapter [8.](#page-66-0) An overview of the top-

100 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-99-0"></span>**10.2 Containers and configuration parameters**

level PDU Router configuration container PduR is shown in [Figure](#page-100-0) [10.1.](#page-100-0)

[tionId](#page-69-6) see section [8.3.1.3.](#page-69-1)

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW: EcucReferenceDef

+reference

+subContainer

+destination

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRRoutingPaths: EcucParamConfContainerDef

+container

PduRGeneral: EcucParamConfContainerDef

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

PduRBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> PduRConfigurationId: EcucIntegerParamDef

PduRMaxRoutingPathGroupCnt: EcucIntegerParamDef

PduRMaxRoutingPathCnt: EcucIntegerParamDef

**Figure 10.1: PDU Router Configuration Overview - [PduR](#page-101-2)**

101 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

min = 0 max = 65535

+subContainer

+subContainer

+parameter

+parameter

+parameter

+container

+subContainer

+container

+container

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-100-0"></span>min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 PduRPduMaxLength: EcucIntegerParamDef

PduRSrcPduRRef: EcucReferenceDef

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+reference

+subContainer

+parameter

min = 1 max = 4294967295 AUTOSAR CP R23-11

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+destination

PduRDestPduRRef: EcucReferenceDef

<span id="page-101-0"></span>**10.2.1 PduR**

**Included Containers**

**SWS Item [ECUC\_PduR\_00293]**

**Description** Configuration of the PduR (PDU Router) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[PduRBswModules](#page-103-2) 0..\* Each container describes a specific BSW module (upper/CDD/

[PduRDemEventParameterRefs](#page-101-3) 0..1 Container for the references to DemEventParameter elements

[PduRGeneral](#page-109-2) 1 This container is a subcontainer of PduR and specifies the

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Link time** –

**Post-build time** –

102 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

[PduRRoutingPaths](#page-113-1) 1 Represents one table of routing paths.

<span id="page-101-2"></span>lower/IpduM) that the PDU Router shall interface to.

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future configurations may include these modules).

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and link-time for variant handling.

can be extended by vendor-specific error references.

general configuration parameters of the PDU Router.

<span id="page-101-3"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Container Name Multiplicity Scope / Dependency**

**Module Name** PduR

**Post-Build Variant Support** true

<span id="page-101-1"></span>**10.2.2 PduRDemEventParameterRefs**

**SWS Item [ECUC\_PduR\_00365]**

**Parent Container** [PduR](#page-101-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** PduRDemEventParameterRefs

PduRTransmit: EcucBooleanParamDef

PduRRxIndication: EcucBooleanParamDef

PduRStartOfReception: EcucBooleanParamDef PduRCopyRxData: EcucBooleanParamDef

PduRTpTransmit: EcucBooleanParamDef

PduRCopyTxData: EcucBooleanParamDef

PduRTpTxConfirmation: EcucBooleanParamDef PduRTpRxIndication: EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00366]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRBswModules: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

**Parent Container** [PduRDemEventParameterRefs](#page-101-3)

**Parameter Name** PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

PduRTxConfirmation: EcucBooleanParamDef

PduRRetransmission: EcucBooleanParamDef

PduRCancelReceive: EcucBooleanParamDef

PduRCancelTransmit: EcucBooleanParamDef

PduRCommunicationInterface: EcucBooleanParamDef PduRTransportProtocol: EcucBooleanParamDef

PduRUpperModule: EcucBooleanParamDef

PduRTriggertransmit: EcucBooleanParamDef

<span id="page-102-0"></span>PduRLowerModule: EcucBooleanParamDef

**Figure 10.2: [PduRBswModules](#page-103-2)**

103 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

lowerMultiplicity = 1 upperMultiplicity = 1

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

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Ecu Configuration Description Template

EcucModuleConfigurationValues

ARElement

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

PduRBswModuleRef: EcucForeignReferenceDef destinationType = ECUC-MODULE-CONFIGURATION-VALUES

Dem\_SetEventStatus in case PDUR\_ROUTING\_PATH\_BUFFER\_OVERFLOW error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

VARIANT-POST-BUILD

<span id="page-103-0"></span>**10.2.3 PduRBswModules**

**Parent Container** [PduR](#page-101-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_PduR\_00295] Container Name** PduRBswModules

**SWS Item [ECUC\_PduR\_00340] Parameter Name** PduRCancelReceive **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00297] Parameter Name** PduRCancelTransmit **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00298] Parameter Name** PduRCommunicationInterface

**Parent Container** [PduRBswModules](#page-103-2)

**Description** Each container describes a specific BSW module (upper/CDD/lower/IpduM) that the

configurations may include these modules).

**Link time** –

**Post-build time** –

**Description** Specifies if the Transport protocol module supports the CancelReceive API or not.

**Link time** –

**Post-build time** –

**Description** Specifies if the BSW module supports the CancelTransmit API or not. Value true the

**Link time** –

**Post-build time** –

<span id="page-103-3"></span>5

104 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-103-1"></span>API is supported.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Value true the API is supported.

The reason to have it as own configuration container instead of implication of the routing path is to be able to configure CDDs properly and to force module's to be used in a post-build situation even though no routing is made to/from this module (future

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-103-2"></span>PDU Router shall interface to.

4 **Description** Specifies if the BSW module supports the Communication Interface APIs or not. Value

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Specifies if the Transport protocol module supports the CopyRxData API or not. Value

**Link time** –

**Post-build time** –

**Description** Specifies if the Transport protocol module supports the CopyTxData API or not. Value

**Link time** –

**Post-build time** –

<span id="page-104-0"></span>5

105 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

A module can have both Communication Interface APIs and Transport Protocol APIs

true the APIs are supported.

(e.g. the COM module).

true the API is supported.

true the API is supported.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00360] Parameter Name** PduRCopyRxData **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00362] Parameter Name** PduRCopyTxData **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00307] Parameter Name** PduRLowerModule **Parent Container** [PduRBswModules](#page-103-2)

4 **Description** The PduRLowerModule will decide who will call the APIs and who will implement the

Transmit API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** If set to true this means that the destination transport protocol module will use the

**Link time** –

**Post-build time** –

**Description** Specifies if BSW module supports the RxIndication API or not. Value true the API is

**Link time** –

**Post-build time** –

106 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

retransmission.

supported.

For example, if the CanIf module is referenced then the PDU Router module will implement the PduR\_CanIfRxIndication API. And the PDUR module will call the CanIf\_

retransmission feature. This parameter might be set to false if the retransmission feature is not used, even though the destination transport protocol is supporting it. This parameter is only valid for transport protocol modules and gateway operations. If

transmission from a local upper layer module this module will handle the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

An upper module can also be an lower module (e.g. the IpduM module).

APIs.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00332] Parameter Name** PduRRetransmission **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00358] Parameter Name** PduRRxIndication **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00359] Parameter Name** PduRStartOfReception **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00364] Parameter Name** PduRTpRxIndication **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00361] Parameter Name** PduRTpTransmit **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00363] Parameter Name** PduRTpTxConfirmation **Parent Container** [PduRBswModules](#page-103-2)

supported.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** Specifies if the Transport protocol module supports the StartOfReception API or not.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Value true the API is supported.

**Link time** –

**Post-build time** –

**Description** Specifies if the Transport protocol module supports the TpRxIndication API or not.

**Link time** –

**Post-build time** –

**Description** Specifies if BSW module supports the TP Transmit API or not. Value true the API is

**Link time** –

**Post-build time** –

**Description** Specifies if the Transport protocol module supports the TpTxConfirmation API or not.

5

107 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Value true the API is supported.

Value true the API is supported.

4

**Link time** –

**Post-build time** –

**Description** Specifies if BSW module supports the (IF) Transmit API or not. Value true the API is

**Link time** –

**Post-build time** –

**Description** The PDU Router module shall use the API parameters specified for transport protocol

**Link time** –

**Post-build time** –

**Description** Specifies if the BSW module supports the TriggerTransmit API or not. Value true

Transmit interface of an upper layer module.

5

108 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

means that the BSW module supports the TriggerTransmit interface which a lower layer module can call and also that it can call the TriggerTransmit interface of an upper layer module. Value false means that the BSW module does not support the TriggerTransmit interface which a lower layer module can call and also that it shall not call the Trigger

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00357]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00312] Parameter Name** PduRTransportProtocol **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00313] Parameter Name** PduRTriggertransmit **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

supported.

<span id="page-107-0"></span>interface.

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** PduRTransmit **Parent Container** [PduRBswModules](#page-103-2)

**Scope / Dependency** scope: ECU

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** Specifies if the BSW module supports the TxConfirmation API or not. Value true the

**Link time** –

**Post-build time** –

**Description** The PduRUpperModule will decide who will call the APIs and who will implement the

Indication API. Other APIs are of course also covered.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This is a reference to one BSW module's configuration (i.e. not the ECUC parameter

<span id="page-108-0"></span>definition template).

**Value Configuration Class Pre-compile time** X All Variants

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** –

5

109 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

of them.

For example, if the COM module is referenced then the PDU Router module will implement the PduR\_Transmit API. And the PDUR module will call the Com\_Rx

Example, there could be several configurations of LinIf and this reference selects one

An upper module can also be an lower module (e.g. the IpduM module).

API is supported.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_PduR\_00314] Parameter Name** PduRTxConfirmation **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00338] Parameter Name** PduRUpperModule **Parent Container** [PduRBswModules](#page-103-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00294] Parameter Name** PduRBswModuleRef **Parent Container** [PduRBswModules](#page-103-2)

<span id="page-108-1"></span>APIs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

4

+parameter

+parameter

**Figure 10.3: [PduRGeneral](#page-109-2)**

**Description** This container is a subcontainer of PduR and specifies the general configuration

<span id="page-109-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

110 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Pre-compile time** X All Variants

<span id="page-109-2"></span>parameters of the PDU Router.

**Description** Switches the development error detection and notification on or off.

+parameter

+parameter

PduRDevErrorDetect: EcucBooleanParamDef defaultValue = false

PduRVersionInfoApi: EcucBooleanParamDef defaultValue = false

PduRZeroCostOperation: EcucBooleanParamDef PduRMetaDataSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

**Post-build time** –

PduR: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

PduRGeneral: EcucParamConfContainerDef

+container

**Scope / Dependency** scope: local

**No Included Containers**

<span id="page-109-0"></span>**10.2.4 PduRGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_PduR\_00305]**

**SWS Item [ECUC\_PduR\_00302] Parameter Name** PduRDevErrorDetect **Parent Container** [PduRGeneral](#page-109-2)

**Type** EcucBooleanParamDef

**Container Name** PduRGeneral **Parent Container** [PduR](#page-101-2)

4

**Description** Enable support for MetaData handling. The MetaData is defined by the referenced

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

111 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Description** If set the PduR configuration generator will report an error if zero-cost-operation cannot

**Pre-compile time** X All Variants

<span id="page-110-0"></span>be fulfilled. This parameter shall be seen as an input requirement to the configuration

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

MetaDataType of the global PDU definitions. This feature may be used for efficient address based routing and generic CAN-CAN-routing, where the MetaData contains

**Scope / Dependency** scope: local

**Parent Container** [PduRGeneral](#page-109-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [PduRGeneral](#page-109-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_PduR\_00316] Parameter Name** PduRVersionInfoApi **Parent Container** [PduRGeneral](#page-109-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_PduR\_00317] Parameter Name** PduRZeroCostOperation

**Type** EcucBooleanParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_PduR\_00347] Parameter Name** PduRMetaDataSupport

**Type** EcucBooleanParamDef

the CAN ID.

**Description** If true the PduR\_GetVersionInfo API is available.

generator.

PduRRoutingPathGroupId: EcucIntegerParamDef

PduRIsEnabledAtInit: EcucBooleanParamDef

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+destination

+parameter

<span id="page-111-1"></span>routings related to one network, or to one kind of PDUs. PduRRoutingPaths link one source with one destination. Enabling and disabling of routing path groups is done

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-111-2"></span>**Post-build time** X VARIANT-POST-BUILD

+parameter

+reference

4

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: [PduRRoutingPathGroup](#page-111-1)**

**Description** This container groups routing paths. By this grouping, it is possible to switch all

**Link time** –

**Description** If set to true this routing path group will be enabled after initializing the PDU Router module (i.e. enabled in the PduR\_Init function).

5

112 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

using the PduR API.

**Scope / Dependency** scope: local

PduRRoutingPaths: EcucParamConfContainerDef

<span id="page-111-0"></span>**10.2.5 PduRRoutingPathGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_PduR\_00308] Container Name** PduRRoutingPathGroup **Parent Container** [PduRRoutingPaths](#page-113-1)

**SWS Item [ECUC\_PduR\_00329] Parameter Name** PduRIsEnabledAtInit **Parent Container** [PduRRoutingPathGroup](#page-111-1)

**Type** EcucBooleanParamDef

**No Included Containers**

4

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

The identification will be used by the disable/enable API in the PDU Router module API.

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

113 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

withAuto = true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_PduR\_00309] Parameter Name** PduRRoutingPathGroupId **Parent Container** [PduRRoutingPathGroup](#page-111-1)

**Description** Identification of the routing group.

PduRDefaultValueElement: EcucIntegerParamDef

PduRDefaultValueElementBytePosition: EcucIntegerParamDef

+subContainer

max = 255 min = 0

min = 0 max = 4294967294

PduRRoutingPathGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+parameter

PduRBuffer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

PduRDestPduRRef: EcucReferenceDef

+reference

+destination

+subContainer

PduRRoutingPaths: EcucParamConfContainerDef

PduRDefaultValue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-113-0"></span>**10.2.6 PduRRoutingPaths**

**Parent Container** [PduR](#page-101-2)

**SWS Item [ECUC\_PduR\_00310] Container Name** PduRRoutingPaths

+subContainer

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

+reference

PduRSrcPduRRef: EcucReferenceDef

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+reference

+parameter

+parameter

PduRDestBufferRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination +reference

PduRTpThreshold: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

PduRQueueDepth: EcucIntegerParamDef min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

> PduRDefaultValueElement: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

**Figure 10.5: [PduRRoutingPath](#page-115-1)**

<span id="page-113-1"></span>5

114 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

+destination

4

**Description** Identification of the configuration of the PduR configuration. This identification can be

**Link time** –

**Description** Maximum number of RoutingPaths in all RoutingTables. This parameter is needed only

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

post-build loadable implementation using static memory allocation.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Maximum number of RoutingPathGroups. This parameter is needed only in case of

5

115 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-114-0"></span>read using the PduR API.

This routing table allows multiple configurations that can be used to create several routing tables in the same configuration. This is mainly used for post-build (e.g. post-build selectable) but can be used by pre-compile and link-time for variant handling.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

in case of post-build loadable implementation using static memory allocation.

**Description** Represents one table of routing paths.

**SWS Item [ECUC\_PduR\_00327] Parameter Name** PduRConfigurationId **Parent Container** [PduRRoutingPaths](#page-113-1)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_PduR\_00348]**

**Parent Container** [PduRRoutingPaths](#page-113-1)

**Type** EcucIntegerParamDef

**Parameter Name** PduRMaxRoutingPathGroupCnt

**SWS Item [ECUC\_PduR\_00350] Parameter Name** PduRMaxRoutingPathCnt **Parent Container** [PduRRoutingPaths](#page-113-1)

**Type** EcucIntegerParamDef

interfaces or transport protocols, transport protocol 1:n receiving, or for fan-in reception routing for communication interface

possible to switch all routings related to one network, or to one kind of PDUs. PduRRoutingPaths link one source with one destination. Enabling and disabling of routing path groups is

specifies one destination for the PDU to be routed.

specifies the source of the PDU to be routed.

specifies the routing path of a PDU.

done using the PduR API.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[PduRBuffer](#page-123-2) 0..\* Specifies a buffer used for gatewaying via communication

[PduRDestPdu](#page-118-4) 0..\* This container is a subcontainer of PduRRoutingPath and

[PduRRoutingPath](#page-115-1) 0..\* This container is a subcontainer of PduRRoutingTable and

[PduRRoutingPathGroup](#page-111-1) 0..\* This container groups routing paths. By this grouping, it is

[PduRSrcPdu](#page-120-2) 0..\* This container is a subcontainer of PduRRoutingPath and

**Description** This container is a subcontainer of PduRRoutingTable and specifies the routing path of

<span id="page-115-2"></span>5

116 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Link time** –

**Description** This parameter defines the queue depth for this routing path.

modules.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-115-0"></span>**10.2.7 PduRRoutingPath**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_PduR\_00248] Container Name** PduRRoutingPath **Parent Container** [PduRRoutingPaths](#page-113-1)

**SWS Item [ECUC\_PduR\_00356] Parameter Name** PduRQueueDepth **Parent Container** [PduRRoutingPath](#page-115-1)

<span id="page-115-1"></span>a PDU.

**Container Name Multiplicity Scope / Dependency**

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

4

**Link time** –

**Link time** –

**Link time** –

**Link time** –

**Description** Reference to a buffer in the PduR. This buffer is required for communication interface

5

117 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

communication interface modules.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-1"></span>When configured, it enables on-the-fly routing and defines the number of bytes which must have been received before transmission on the destination bus may start. When omitted, direct TP routing is enforced. The PduRouter shall ensure that a buffer

is allocated for this routing path which is at least as large as the threshold.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-116-0"></span>gatewaying, and for transport protocol gatewaying or for fan-in reception routing for

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_PduR\_00304] Parameter Name** PduRDestBufferRef **Parent Container** [PduRRoutingPath](#page-115-1)

**Type** Reference to [PduRBuffer](#page-123-2)

**SWS Item [ECUC\_PduR\_00320] Parameter Name** PduRTpThreshold **Parent Container** [PduRRoutingPath](#page-115-1)

**Type** EcucIntegerParamDef

**Description** This parameter is only relevant for TP routings.

**Type** EcucIntegerParamDef

4

**Link time** –

**Link time** –

**Link time** –

**Link time** –

[PduRDefaultValue](#page-121-2) 0..1 Specifies the default value of the I-PDU. Only required for

118 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Value Configuration Class**

**Scope / Dependency** scope: local

**Description** – **Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Description** – **Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_PduR\_00353] Parameter Name** PduRSrcPduRRef **Parent Container** [PduRRoutingPath](#page-115-1)

**Type** Reference to [PduRSrcPdu](#page-120-2)

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**SWS Item [ECUC\_PduR\_00354] Parameter Name** PduRDestPduRRef **Parent Container** [PduRRoutingPath](#page-115-1)

**Type** Reference to [PduRDestPdu](#page-118-4)

**SWS Item [ECUC\_PduR\_00352] Parameter Name** PduRRoutingPathGroupRef

**Description** Reference to routing paths.

**Type** Reference to [PduRRoutingPathGroup](#page-111-1)

**Parent Container** [PduRRoutingPath](#page-115-1)

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

gateway operation and if at least one PDU specified by Pdu

RDestPdu uses TriggerTransmit Data provision. Represented as an array of IntegerParamDef.

<span id="page-118-0"></span>**10.2.8 PduRDestPdu**

**SWS Item [ECUC\_PduR\_00249]**

**SWS Item [ECUC\_PduR\_00289] Parameter Name** PduRDestPduDataProvision

**Type** EcucEnumerationParamDef

**Parent Container** [PduRDestPdu](#page-118-4)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [PduRDestPdu](#page-118-4)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**Range** 0 .. 65535

**SWS Item [ECUC\_PduR\_00322] Parameter Name** PduRDestPduHandleId

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** This container is a subcontainer of PduRRoutingPath and specifies one destination for

**Description** Specifies how data are provided: direct (as part of the Transmit call) or via the Trigger

**Link time** –

**Link time** –

**Description** PDU identifier assigned by PDU Router. Used by communication interface and

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

TriggerTransmit (PduR\_<Lo>TriggerTransmit).

5

119 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Ref is required.

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Transmit callback function. Only required for non-TP gatewayed I-PDUs.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-118-2"></span>PDUR\_DIRECT The PDU Router module shall call the transmit

<span id="page-118-3"></span>the I-PDU

PDUR\_TRIGGERTRANSMIT The PDU Router module shall call the transmit

be buffered.

dependency: In case of PDUR\_TRIGGERTRANSMIT the parameter PduRDestBuffer

transport protocol modules for confirmation (PduR\_<Lo>TxConfirmation) and for

<span id="page-118-1"></span>function in the destination module and not buffer

function in the destination module. The destination module will request the I-PDU using the triggerTransmit function. The I-PDU is shall

<span id="page-118-4"></span>the PDU to be routed.

**Container Name** PduRDestPdu **Parent Container** [PduRRoutingPaths](#page-113-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter is only for communication interfaces. Transport protocol modules will always call the TxConfirmation function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

block until the TxConfirmation is called.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Destination PDU reference; reference to unique PDU identifier which shall be used by

**Link time** –

120 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

destination module.

confirmed a multicast operation.

If set the destination communication interface module will call the TxConfirmation. However the TxConfirmation may be not called due to error. So the PduR shall not

One background for this parameter is for the PduR to know when all modules have

<span id="page-119-0"></span>the PDU Router instead of the source PDU ID when calling the related function of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [PduRDestPdu](#page-118-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_PduR\_00291] Parameter Name** PduRDestPduRef **Parent Container** [PduRDestPdu](#page-118-4)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_PduR\_00339]**

**Type** EcucBooleanParamDef

**Parameter Name** PduRTransmissionConfirmation

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-120-0"></span>**10.2.9 PduRSrcPdu**

**Configuration Parameters**

**SWS Item [ECUC\_PduR\_00288]**

**SWS Item [ECUC\_PduR\_00355] Parameter Name** PduRSourcePduBlockSize

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

**Description** This container is a subcontainer of PduRRoutingPath and specifies the source of the

**Description** Minimum amount of buffer space required by receiving transport protocol layer to

**Pre-compile time** – **Link time** –

**Post-build time** – **Pre-compile time** – **Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** When enabled, the TxConfirmation will be forwarded to the upper layer. Prerequisites: Lower layer and upper layer support TxConfirmation. 5

121 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

withAuto = true

**Pre-compile time** X All Variants

<span id="page-120-2"></span>PDU to be routed.

<span id="page-120-1"></span>continue reception.

**Container Name** PduRSrcPdu **Parent Container** [PduRRoutingPaths](#page-113-1)

**Parent Container** [PduRSrcPdu](#page-120-2)

**Scope / Dependency** scope: local

**Parent Container** [PduRSrcPdu](#page-120-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [PduRSrcPdu](#page-120-2)

**SWS Item [ECUC\_PduR\_00351] Parameter Name** PduRSrcPduUpTxConf

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_PduR\_00311] Parameter Name** PduRSourcePduHandleId

**Description** PDU identifier assigned by PDU Router.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Link time** –

**Description** Source PDU reference; reference to unique PDU identifier which shall be used for the

<span id="page-121-1"></span>requested PDU Router operation.

**Link time** –

**Description** Specifies the default value of the I-PDU. Only required for gateway operation and if at

Represented as an array of IntegerParamDef.

[PduRDefaultValueElement](#page-122-1) 0..\* Each value element is represented by the element and the

122 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

position in an array.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-121-2"></span>least one PDU specified by PduRDestPdu uses TriggerTransmit Data provision.

**Multiplicity** 1

**Default value** true **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-121-0"></span>**10.2.10 PduRDefaultValue**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_PduR\_00318] Parameter Name** PduRSrcPduRef **Parent Container** [PduRSrcPdu](#page-120-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item [ECUC\_PduR\_00299] Container Name** PduRDefaultValue **Parent Container** [PduRRoutingPath](#page-115-1)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

<span id="page-122-0"></span>**10.2.11 PduRDefaultValueElement**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_PduR\_00292]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Parent Container** [PduRDefaultValueElement](#page-122-1)

**Parameter Name** PduRDefaultValueElementBytePosition

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_PduR\_00300] Container Name** PduRDefaultValueElement **Parent Container** [PduRDefaultValue](#page-121-2)

**SWS Item [ECUC\_PduR\_00290] Parameter Name** PduRDefaultValueElement **Parent Container** [PduRDefaultValueElement](#page-122-1)

**Type** EcucIntegerParamDef

**Description** Each value element is represented by the element and the position in an array.

**Link time** –

**Description** The default value consists of a number of elements. Each element is one byte long and

**Link time** –

**Description** This parameter specifies the byte position of the element within the default value

**Link time** –

123 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-122-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

the container is specified by the PduRElementBytePosition parameter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

the number of elements is specified by SduLength. The position of this parameter in

VARIANT-POST-BUILD

<span id="page-123-0"></span>**10.2.12 PduRBuffer**

**SWS Item [ECUC\_PduR\_00336]**

**SWS Item [ECUC\_PduR\_00324] Parameter Name** PduRPduMaxLength

**Type** EcucIntegerParamDef **Range** 1 .. 4294967295

<span id="page-123-3"></span>PDUs.

**Parent Container** [PduRBuffer](#page-123-2)

**Scope / Dependency** scope: local

<span id="page-123-1"></span>**10.3 Published Information**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Description** Specifies a buffer used for gatewaying via communication interfaces or transport

communication interface modules.

**Link time** –

**Post-build time** –

**Description** Length of the PDU buffer in bytes. This parameter limits the size of buffered routed

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in [\[2,](#page-19-4) SWS\_BSWGeneral].

124 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

the source network.

**Pre-compile time** X All Variants

dependency: When this buffer is used for TP routing path or 1:n reception the Pdu RPduMaxLength has to be large enough to contain the largest possible single frame of

<span id="page-123-2"></span>protocols, transport protocol 1:n receiving, or for fan-in reception routing for

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Container Name** PduRBuffer **Parent Container** [PduRRoutingPaths](#page-113-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

<span id="page-124-0"></span>**11 PDU Router module design notes**

<span id="page-124-1"></span>**11.1 Configuration parameter considerations**

module.

usage of buffers.

etc.) of the BSW module.

module.

<span id="page-124-2"></span>**11.2 Generic interfaces concept**

*[06117,](#page-27-8) [SRS\\_GTW\\_06121,](#page-27-10) [SRS\\_BSW\\_00310\)](#page-24-4)*

This chapter collects a set of notes that describes features of this document.

The configuration parameters listed in chapter [10](#page-98-0) contain restrictions for the parameters themselves. But no restrictions are set that affects more than one parameter. The intention of this section is to list some of these to better understand the configuration parameters and also to allow a simpler configuration generator tool for the PDU Router

The buffers needed for gatewaying (communication interface and transport protocol) are specified per destination in the configuration. Since no specific traffic shaping can be specified it is assumed that worst case where all I-PDUs are gatewayed at the same time. It is possible to extend the configuration with parameters that allow more efficient

The provided and used APIs of the PDU Router module are not connected to specific busses. The API names in chapter [8.3.1.3](#page-69-1) have a generic part (<Up>, <Lo>, etc) that

The way to identify the name is using the reference to an ECUC description, see

The [PduRBswModules](#page-103-2) container contain parameters that describe the supported functionality (if it is communication interface, transport layer, upper layer, lower layer,

<span id="page-124-3"></span>**[SWS\_PduR\_00800]** dIn case the lower layer module supports both TP and IF, the infixes Tp and If shall be added to the function names directly in front of the function, e.g. <Lo>\_[Tp]Transmit, PduR\_<Lo>[If]TxConfirmation.c*[\(SRS\\_GTW\\_-](#page-27-8)*

The connection between the generic interface configuration of a BSW module and the I-PDUs are made using the routing paths and the I-PDU configuration in the ECUC

125 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

will be exchanged with the name of the module using or implementing the API.

[Figure](#page-102-0) [10.2.](#page-102-0) The short-name will be used in the referenced ECUC description.

<span id="page-125-0"></span>**11.3 Example structure of Routing tables**

as example for better understanding of APIs and I-PDUs.

focuses more on understandability than optimizing implementation.

Routing table used by PduR\_ComTransmit for I-PDUs transmitted by Com:

id TargetFctPtr TargetPduId Description

0 CanIf\_Tansmit 0 Transmission on CanIf 1 FrIf\_Transmit 0 Transmission on FrIf 2 CanIf\_Tansmit 1 Transmission on CanIf

> 0 2

> 2 3

The first three entries represent normal PDU transmit operations from Com via CanIf or FrIf respectively, the remaining two entries are related to multicast I-PDU transmit operations from Com module to two different CAN busses and Com module to LinIf and CanIf. For the latter an internal PDU Router function (MultiIf\_Transmit) and an

The destination module will confirm the transmission of the I-PDU using the configured

Routing table used by [PduR\\_<User:Lo>RxIndication](#page-73-3) for receiving I-PDUs re-

0 Com\_RxIndication 0 Routed to Com module 5

126 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

I-PDU id, and it might not be the same as in the <User:Lo>\_Transmit call.

<span id="page-125-2"></span>**11.3.2 Reception and gatewaying via communication interface modules**

id TargetFctPtr1 TargetPduId Description

The IpduM is not considered by these examples.

PduR\_ComTransmit (PduIdType TxPduId,const PduInfoType\* [PduInfoPtr](#page-71-7))

CanIf\_Transmit

CanIf\_Transmit

ceived from the lower layer communication interfaces:

[PduR\\_<User:Lo>RxIndication](#page-73-3) (PduIdType [RxPduId](#page-73-4) const PduInfoType\* [PduInfoPtr](#page-73-5))

3 CanIf\_Transmit

4 LinIf\_Transmit

additional routing table is used.

This chapter shows example structures of routing tables that contain the properties of each I-PDU. It does not specify the internals of the PDU Router but shall rather serve

Note: This chapter is by no means the recommended implementation way. The chapter

<span id="page-125-1"></span>**11.3.1 Single and Multicast transmission via communication interface modules**

AUTOSAR CP R23-11

Multicast using CanIf on two

Multicast using CanIf and LinIf. Note that for LinIf this is a sporadic frame (will later be a TriggerTransmit call).

CAN busses

Routed to Com and gatewayed to CanIf

4

0 1

1 2

The PDU Router configuration generator will take the ECU configuration description XML file containing the PDU Router configuration as input. And the generator will

One aim of the configuration generator is to allow the generator to produce an efficient PDU Router module implementation. Since the PDU Router module is a central module it is important that the final executable including configuration be as efficient as

<span id="page-126-2"></span>**[SWS\_PduR\_00764]** dThe PDU Router module generator shall be able to optimize away features based on if they are used or not. At least following features shall be

One part of the job made by the generator is to lookup all routing paths and produces the correct look-up tables and the correct APIs to be used. Here are some examples

This is an example that shows how an I-PDU received by the CanIf module and for-

In [Figure](#page-127-0) [11.1](#page-127-0) the configuration of CanIf, Com and PDU Router is shown. The PDU Router has a routing path with a source I-PDU [PduRSrcPduRef](#page-121-1) and destination I-PDU [PduRDestPduRef](#page-119-0). When following the I-PDU [PduRSrcPduRef](#page-121-1) it is found that the CanIf PduIdRef is pointing at the same I-PDU in the ECUC. The [PduRDestPduRef](#page-119-0)

127 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

1 Com\_RxIndication

<span id="page-126-0"></span>**11.4 Configuration generator**

possible:

considered:

• Gateway

c*[\(SRS\\_GTW\\_06020\)](#page-25-3)*

• Transport protocol

• FIFO queue handling

• Communication interfaces

how the generator may handle the routing paths.

<span id="page-126-1"></span>**11.4.1 CanIf and Com routing path example**

warded by the Com module is handled.

2 CanIf\_Transmit

CanIf\_Transmit

produce .c and .h files containing the configuration.

LIN

AUTOSAR CP R23-11

Gatewayed to CanIf and to LinIf. In the LinIf case the LinIf will later call Trigger Transmit. The PDU Router ill not call LinIf\_Transmit

PduRSrcPduRef: EcucReferenceDef

PduRSourcePduHandleId: EcucIntegerParamDef

+parameter

PduRRoutingPathGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

CanIfRxPduId: EcucIntegerParamDef

+destination

+reference

+reference

min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true CanIfRxPduRef: EcucReferenceDef

+reference

+destination

+parameter

PduRSrcPduRRef: EcucReferenceDef

PduRDestPduRRef: EcucReferenceDef

+reference

+reference

+destination

+destination

is followed and it is found that Com PduIdRef is pointing at the same I-PDU in the

PduRDestPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

HandleId reveals the I-PDU ID for the destination I-PDU.

[PduR\\_<User:Lo>RxIndication](#page-73-3) (PduIdType [RxPduId](#page-73-4) const PduInfoType\* [PduInfoPtr](#page-73-5))

id Source TargetPduId Destination 12 PduR\_CanIfRxIndication 13 Com\_RxIndication

PduRRoutingPath: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

PduRSrcPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Pdu: EcucParamConfContainerDef

<span id="page-127-0"></span>**Figure 11.1: PDU Router, CanIf and Com configuration example**

The CanIfCanRxPduId reveals the I-PDU ID for the source I-PDU and the ComIPdu

The shortname of the CanIf module and the Com module (and that the I-PDU is transported on a communication interface module) will generate the routing table and APIs

128 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

CanIfRxPduCfg: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ECUC.

PduRRoutingPaths: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

to be used:

PduR\_CanIf.h

CanIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

CanIfInitCfg: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

void PduR\_CanIfRxIndication(PduIdType [RxPduId](#page-73-4) const PduInfo

#define PduR\_CanIfRxIndication Com\_RxIndication

If [PduRZeroCostOperation](#page-110-0) is enabled and the CanIf module only forwards (through PDU Router module) to the Com module, the PduR generator may optimize the gen-

This section describes some important behavior when using the post-build variant of the PDU Router. It contains no requirements, just important issues that need to be

NVRAM and RAM memory size can potentially grow if a new post-build configuration is downloaded into the ECU. Estimation at design time must be done to allow such grow so other areas are not overwritten (in case of RAM) or memory borders are not

It is not possible to configure restrictions/locations/etc of memory in the PduR module configuration since this is implementation specific and relitevly difficult to implement (pre-compile and link-time does not really need this). It is recommended for implementations of PduR module generators to extend the configuration with specific memory

129 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

Type\* [PduInfoPtr\)](#page-73-5);

considered.

crossed.

constraints if needed.

erated code (if source code is used):

<span id="page-128-0"></span>**11.5 Post-build considerations**

<span id="page-129-0"></span>**A Not applicable requirements**

*GTW\_06064, SRS\_GTW\_06089)*

<span id="page-129-1"></span>**[SWS\_PduR\_NA\_00777]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00425, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_- BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_- BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_- BSW\_00413, [SRS\\_BSW\\_00335,](#page-24-12) SRS\_BSW\_00447, SRS\_BSW\_00353, SRS\_- BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00357, SRS\_BSW\_00172, SRS\_- BSW\_00341, SRS\_BSW\_00334, SRS\_GTW\_06055, SRS\_GTW\_06056, SRS\_- GTW\_06061, SRS\_GTW\_06098, SRS\_GTW\_06099, SRS\_GTW\_06077, SRS\_-*

130 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-130-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R22-11**

<span id="page-130-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-130-3"></span>**B.1.2 Changed Specification Items in R22-11**

**Number Heading**

**Number Heading**

[\[SWS\\_PDUR\\_00816\]](#page-59-9) [\[SWS\\_PduR\\_00100\]](#page-59-4) [\[SWS\\_PduR\\_00333\]](#page-66-4) [\[SWS\\_PduR\\_00334\]](#page-68-4) [\[SWS\\_PduR\\_00338\]](#page-69-2) [\[SWS\\_PduR\\_00341\]](#page-69-3) [\[SWS\\_PduR\\_00362\]](#page-73-2) [\[SWS\\_PduR\\_00365\]](#page-74-2) [\[SWS\\_PduR\\_00369\]](#page-74-3) [\[SWS\\_PduR\\_00375\]](#page-76-2) [\[SWS\\_PduR\\_00381\]](#page-78-1) [\[SWS\\_PduR\\_00406\]](#page-71-2) [\[SWS\\_PduR\\_00424\]](#page-80-0) [\[SWS\\_PduR\\_00507\]](#page-76-3) [\[SWS\\_PduR\\_00512\]](#page-75-2)

[\[SWS\\_PduR\\_00921\]](#page-60-5)

[\[SWS\\_PduR\\_-](#page-32-4) [CONSTR\\_00920\]](#page-32-4) [\[SWS\\_PduR\\_NA\\_-](#page-129-1)

[00777\]](#page-129-1)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-130-1"></span>**B.1 Traceable item history of this document according to**

**Table B.1: Added Specification Items in R22-11**

5

131 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

4

**Table B.2: Changed Specification Items in R22-11**

**Table B.3: Deleted Specification Items in R22-11**

132 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**Number Heading**

<span id="page-131-0"></span>**B.1.3 Deleted Specification Items in R22-11**

**Number Heading**

<span id="page-131-1"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-131-2"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-131-3"></span>**B.1.6 Deleted Constraints in R22-11**

[SWS\_PduR\_00777] [SWS\_PduR\_00827]

none

none

none

[\[SWS\\_PduR\\_00518\]](#page-77-1) [\[SWS\\_PduR\\_00615\]](#page-70-2) [\[SWS\\_PduR\\_00617\]](#page-70-3) [\[SWS\\_PduR\\_00654\]](#page-67-2) [\[SWS\\_PduR\\_00742\]](#page-68-5) [\[SWS\\_PduR\\_00743\]](#page-66-5) [\[SWS\\_PduR\\_00767\]](#page-72-2) [\[SWS\\_PduR\\_00769\]](#page-72-3) [\[SWS\\_PduR\\_00771\]](#page-67-3) [\[SWS\\_PduR\\_00824\]](#page-29-1) [\[SWS\\_PduR\\_91001\]](#page-79-4)

<span id="page-132-0"></span>**B.2 Traceable item history of this document according to**

**Table B.4: Changed Specification Items in R23-11**

133 of 133 Document ID 35: AUTOSAR\_CP\_SWS\_PDURouter

**AUTOSAR Release R23-11**

<span id="page-132-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-132-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-132-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-132-4"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-132-5"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-132-6"></span>**B.2.6 Deleted Constraints in R23-11**

[\[SWS\\_PduR\\_91001\]](#page-79-4) Definition of mandatory interfaces in module PduR

**Number Heading**

[\[SWS\\_PduR\\_00913\]](#page-36-2) [\[SWS\\_PduR\\_00914\]](#page-36-3) [\[SWS\\_PduR\\_00915\]](#page-36-4)

none

none

none

none

none