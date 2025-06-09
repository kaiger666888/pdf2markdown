• Added Extended Production Errors to

• Removed dependency of the addressing

• Clarification of PduR result value in case

indicate timeouts and errors

format for shared PDUs/SDUs

of transmit error

• Clarifications

• Clarifications

• Clarifications

published

Half-duplex

5

1 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

• Minor corrections

• Improve Error handling

• Improve Error sections

• Added configuration diagrams

• Removed some limitations for

• Changed Document Status from Final to

**Document Title** Specification of CAN Transport Layer

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 14

• Clarification of metadata provision

• Harmonized API functions description

• Introduction of reliable TxConfirmation

• Clarification of addressing in Upper

• Parallel handling of CAN 2.0 and

• Extend data length for CAN-FD

• Rollout of Runtime errors

CAN-FD clarification

Layers using MetaData

• File structure correction

• FC\_OVFL clarification

Incorporation

• Minor corrections

Data rate

• Clarifications

prototype.

• DET Renaming and Extension

• Revised padding behaviour.

• Revised CanTp\_RxIndication()

• Extended parameter CanTpTc for

• Replace NTFRSLT\_OK\NTFRSLT\_

• Handling of unexpected arrival of N-PDU

<other> E\_OK\E\_NOT\_OK

• Removed chapter(s) on change

receive cancellation.

table clarification

• Editorial changes

documentation

5

2 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

• Introduced support for CAN Flexible

• Clarified relation between CanTpMain FunctionPeriod and other timers.

• Minor corrections

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Error handling has been improved

• PostBuild concept has been refined

• CanTp does not report production errors

• Introduction of HDV support

anymore

concept

description;

handling

duplex support

parameters

• New buffering concept

• Legal disclaimer revised

DLC (CanTp220)

CanTp\_00248)

5

3 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

• API services correction;

• Clarifications of buffer handling

• Metamodel structure changed

• Harmonization with the new buffer

• Change the BlockSize to be statically configurable instead a maximum value

• Corrections and improvement in errors

• Clarifications in relation with buffer

• Added Mixed Addressing Mode

• CanTp supports Full Duplex Mode

• Added possibility to change CanTp

• Addition of transmit cancellation feature

• Restriction on mapping of N-Pdu (SWS\_

• Document meta information extended

• Small layout adaptations made

• DataLength check only for too small

• Updated table in Ch. 6 for half and full

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

2009-12-18 4.0.1

2007-12-21 3.0.1

• "Advice for users" revised

management: list of

upper layer

ReportError

• Initial Release

4 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

behavior in case of error

• "Revision Information" added

• Clarification and correction of error

production\development error and

• Addition of SWS\_CanTp\_00166 and SWS\_CanTp\_00167 to avoid blocking situation in case of no buffer provided by

• 1 parameter added for the call of Det\_

• Addition of CanTpNSa container in

• Document structure adapted to common

• Remove of CanTpRxWftMax of container CanTpTxNSdu

• Add header files inclusions

configuration chapter

• Legal disclaimer revised

Release 2.0 SWS Template.

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2007-07-24 2.1.16

2007-01-24 2.1.15

2006-11-28 2.1

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-11-0) 12

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-20-0) 21

[7 Functional specification](#page-22-0) 23

6 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[7.1 Services provided to upper layer](#page-22-1) . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Initialization and shutdown](#page-22-2) . . . . . . . . . . . . . . . . . . . 23 [7.1.2 Transmit request](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.3 Transmit cancellation](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [7.2 Services provided to the lower layer](#page-25-0) . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 Transmit confirmation](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Reception indication](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 Internal behavior](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.1 N-SDU Reception](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.3.2 N-SDU Transmission](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3 Buffer strategy](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3.4 Protocol parameter setting services](#page-36-0) . . . . . . . . . . . . . . 37 [7.3.5 Tx and Rx data flow](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . 37 [7.3.6 Relationship between CAN NSduId and CAN LSduId](#page-37-0) . . . . 38 [7.3.7 Concurrent connection](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability in automotive domain](#page-15-2) . . . . . . . . . . . . . . . . . . . . . 16

[5.1 AUTOSAR architecture basic concepts](#page-16-1) . . . . . . . . . . . . . . . . . . 17 [5.1.1 CAN Transport Layer connection\(s\)](#page-16-2) . . . . . . . . . . . . . . 17 [5.1.2 CAN Transport Layer interactions](#page-16-3) . . . . . . . . . . . . . . . 17 [5.1.3 Processing mode](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.4 Data consistency](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.5 Static configuration](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . 18 [5.1.6 PDU Router services](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.7 CAN Interface services](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [5.2 File structure](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.1 Code file structure](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.2 Header file structure](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.3 Version check](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [5.2.4 Design Rules](#page-19-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[7.3.8 N-PDU padding](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.3.9 Handling of unexpected N-PDU arrival](#page-42-0) . . . . . . . . . . . . . 43 [7.4 Error Classification](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.1 Development Errors](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.2 Runtime Errors](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.3 Transient Faults](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.4 Production Errors](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.4.5 Extended Production Errors](#page-45-1) . . . . . . . . . . . . . . . . . . . 46

[8 API specification](#page-49-0) 50

[9 Sequence diagrams](#page-62-0) 63

7 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[9.1 SF N-SDU received and no buffer available.](#page-62-1) . . . . . . . . . . . . . . . 63 [9.1.1 Assumptions](#page-62-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.2 Sequence diagram](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . 63 [9.1.3 Transition description](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . 64 [9.2 Successful SF N-PDU reception](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . 64 [9.2.1 Assumptions](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.2.2 Sequence diagram](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . 65 [9.2.3 Transition description](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . 66 [9.3 Transmit request of SF N-SDU](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . 66 [9.3.1 Assumptions](#page-65-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.3.2 Sequence diagram](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.3.3 Transition description](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68 [9.4 Transmit request of larger N-SDU](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [9.4.1 Assumptions](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [9.4.2 Sequence diagram](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . 70 [9.4.3 Transition description](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . 71

[8.1 Imported types](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.2 Type definitions](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.2.1 CanTp\\_ConfigType](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3 Function definitions](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.1 CanTp\\_Init](#page-50-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.2 CanTp\\_ GetVersionInfo](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [8.3.3 CanTp\\_Shutdown](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.4 CanTp\\_Transmit](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.5 CanTp\\_CancelTransmit](#page-54-0) . . . . . . . . . . . . . . . . . . . . . 55 [8.3.6 CanTp\\_CancelReceive](#page-55-0) . . . . . . . . . . . . . . . . . . . . . 56 [8.3.7 CanTp\\_ChangeParameter](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [8.3.8 CanTp\\_ReadParameter](#page-57-0) . . . . . . . . . . . . . . . . . . . . . 58 [8.3.9 Main Function](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.4 Callback notifications](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [8.4.1 CanTp\\_RxIndication](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.4.2 CanTp\\_TxConfirmation](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [8.5 Expected interfaces](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.5.1 Mandatory Interfaces](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . 61 [8.5.2 Optional Interfaces](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62

[9.5 Large N-SDU Reception](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.5.1 Assumptions](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [9.5.2 Sequence diagram](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . . 73 [9.5.3 Transition description](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . 74

[10 Configuration specification](#page-75-0) 76

[A Not applicable requirements](#page-106-0) 107

[B Change history of AUTOSAR traceable items](#page-107-0) 108

8 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[lease R23-11](#page-107-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108 [B.1.1 Added Specification Items in R23-11](#page-107-2) . . . . . . . . . . . . . . 108 [B.1.2 Changed Specification Items in R23-11](#page-107-3) . . . . . . . . . . . . 108 [B.1.3 Deleted Specification Items in R23-11](#page-107-4) . . . . . . . . . . . . . 108

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-107-1)

[10.1 How to read this chapter](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.2 Containers and configuration parameters](#page-75-2) . . . . . . . . . . . . . . . . . 76 [10.2.1 CanTp](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.2.2 CanTpConfig](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [10.2.3 CanTpGeneral](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.2.4 CanTpDemEventParameterRefs](#page-81-0) . . . . . . . . . . . . . . . . 82 [10.2.5 CanTpChannel](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [10.2.6 CanTpRxNSdu](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2.7 CanTpTxFcNPdu](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.2.8 CanTpRxNPdu](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.9 CanTpTxNSdu](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [10.2.10 CanTpTxNPdu](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [10.2.11 CanTpRxFcNPdu](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2.12 CanTpNTa](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.13 CanTpNSa](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.2.14 CanTpNAe](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.3 Published Information](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106

<span id="page-8-0"></span>**1 Introduction and functional overview**

Basic Software module CAN Transport Layer (CanTp).

when there is no rate conversion.

PduR.

This specification defines the functionality, API and the configuration of the AUTOSAR

CanTp is the module between the PDU Router and the CAN Interface module (see Figure [1.1\)](#page-9-0). The main purpose of the CAN TP module is to segment and reassemble

The PDU Router deploys AUTOSAR COM and DCM I-PDUs onto different communication protocols. The routing through a network system type (e.g. CAN, LIN and Flex Ray) depends on the I-PDU identifier. The PDU Router also determines if a transport protocol has to be used or not. Lastly, this module carries out gateway functionality,

CAN Interface (CanIf) provides equal mechanisms to access a CAN bus channel regardless of its location (µC internal/external). From the location of CAN controllers (on chip / onboard), it extracts the ECU hardware layout and the number of CAN drivers. Because CanTp only handles transport protocol frames (i.e. SF, FF, CF and FC PDUs), depending on the N-PDU ID, the CAN Interface has to forward an I-PDU to CanTp or

9 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

CAN I-PDUs longer than 8 bytes or longer than 64 bytes in case of CAN FD.

<span id="page-9-0"></span>**Figure 1.1: AUTOSAR Communication Stack**

10 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

According to AUTOSAR basic software architecture, CanTp provides services for:

• Segmentation of data in transmit direction

• Reassembling of data in receive direction

• Detection of errors in segmentation sessions

• Control of data flow

• Transmit cancellation

• Receive cancellation

It is an AUTOSAR decision to base basic software module specifications on existing standards, thus this AUTOSAR CAN Transport Layer specification is based on the international standard ISO 15765, which is the most used standard in the automotive

ISO 15765 (containing four sections) describes two applicable CAN Transport Layer specifications: ISO 15765-2 for OEM enhanced diagnostics [\[1\]](#page-14-3) and ISO 15765-4 for OBD diagnostics [\[2\]](#page-14-4). Concerning the transport layer, ISO 15765-4 (the section of ISO 15765 which also covers the data link layer and physical layer) is in accordance with ISO 15765-2 with some restrictions/additions. In order that there is no incompatibility problem between ISO 15765-2 and ISO 15765-4, differences will be solved by the CAN

Although CAN transport protocol is mainly used for vehicle diagnostic systems, it has also been developed to deal with requirements from other CAN based systems requir-

11 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

domain.

Transport Layer configuration.

ing a transport layer protocol.

<span id="page-11-0"></span>**2 Acronyms and Abbreviations**

The prefix notation used in this document, is as follows:

Interface module point of view.

coming from the PDU Router.

related CAN N-SDU.

I-PDU This is the PDU of the AUTOSAR COM module.

properties.

routing properties.

I- Relative to AUTOSAR COM **I**nteraction Layer

*Prefix: Description:*

*Acronym: Description:*

<span id="page-11-1"></span>*Abbreviation: Description:* BS Block Size

Can CAN Driver module

CAN CF CAN Consecutive Frame N-PDU CAN FC CAN Flow Control N-PDU

CAN N-SDU Info Structure

The glossary below includes acronyms and abbreviations relevant to the CAN Trans-

L- Relative to the CAN Interface module which is equivalent to the **L**ogical Link Control (the upper part of the Data Link Layer - the lower part is called Media Access Control)

All acronyms and abbreviations, which are specific to the CAN Transport Layer and are therefore not contained in the AUTOSAR glossary, are described in the following:

CAN L-SDU This is the SDU of the CAN Interface module. It is similar to CAN N-PDU but from the CAN

CAN LSduId to refer to a CAN L-SDU Info Structure.

NSduId to refer to a CAN N-SDU Info Structure.

<span id="page-11-2"></span>PduInfoType This type refers to a structure used to store basic information to process the

corresponding length (in bytes).

CAN LSduId This is the unique identifier of a SDU within the CAN Interface. It is used for referencing L-SDU's

CAN N-PDU This is the PDU of the CAN Transport Layer. It contains a unique identifier, data length and data (protocol control information plus the whole N-SDU or a part of it). CAN N-SDU This is the SDU of the CAN Transport Layer. In the AUTOSAR architecture, it is a set of data

CAN NSduId Unique SDU identifier within the CAN Transport Layer. It is used to reference N-SDU's routing

PDU In layered systems, it refers to a data unit that is specified in the protocol of a given layer. This

SDU In layered systems, this refers to a set of data that is sent by a user of the services of a given

5

12 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

contains user data of that layer (SDU) plus possible protocol control information.

Consequently, in order to interact with the CAN Interface through its API, an upper layer uses

This is a CAN Transport Layer internal constant structure that contains specific CAN Transport Layer information to process transmission, reception, segmentation and reassembly of the

Consequently, to interact with the CAN Transport Layer via its API, an upper layer uses CAN

Furthermore, the PDU of layer X is the SDU of its lower layer X-1 (i.e. (X)-PDU = (X-1)-SDU).

transmission\reception of a PDU (or a SDU), namely a pointer to its payload in RAM and the

layer, and is transmitted to a peer service user, whilst remaining semantically unchanged.

N- Relative to the CAN Transport Layer which is equivalent to the OSI **N**etwork Layer.

port Layer module that are not included in the [\[3,](#page-14-5) AUTOSAR glossary].

4

*Abbreviation: Description:*

CanIf CAN Interface CanTp CAN Transport Layer CanTrcv CAN Transceiver module

<span id="page-12-1"></span>CF See "CAN CF"

FC See "CAN FC" FF See "CAN FF"

CAN FF CAN First Frame N-PDU CAN SF CAN Single Frame N-PDU

Com AUTOSAR COM module

DEM Diagnostic Event Manager DET Default Error Tracer

FIM Function Inhibition Manager

Dcm Diagnostic Communication Manager module

MetaDataItem A single item of [MetaData](#page-12-0) of defined type and size

<span id="page-12-20"></span><span id="page-12-3"></span>N\_AI Network Address Information (see ISO 15765-2). N\_AE Network Address Extension (see ISO 15765-2 [\[1\]](#page-14-3)).

<span id="page-12-17"></span>N\_Data Data information of the transport layer

OBD On-Board Diagnostic

<span id="page-12-7"></span>CAN FD CAN flexible data rate CAN\_DL CAN frame data length

PduR PDU Router

<span id="page-12-18"></span>FS Flow Status

<span id="page-12-8"></span><span id="page-12-4"></span>N\_PCI Protocol Control Information of the transport layer N\_SA Network Source Address (see ISO 15765-2 [\[1\]](#page-14-3)).

<span id="page-12-19"></span>N\_TAtype Network Target Address type (see ISO 15765-2 [\[1\]](#page-14-3)).

<span id="page-12-15"></span>SN Sequence Number (see ISO 15765-2 [\[1\]](#page-14-3)).

<span id="page-12-21"></span><span id="page-12-6"></span>TX\_DL Transmit data link layer data length RX\_DL Received data link layer data length SF\_DL SingleFrame data length in bytes

[\[1\]](#page-14-3)).

Mtype Message Type (possible value: diagnostics, remote diagnostics)

<span id="page-12-13"></span>DLC Data Length Code (part of CAN PDU that describes the SDU length)

<span id="page-12-0"></span>MetaData Meta data transferred alongside a PDU, consisting of a set of meta data items

<span id="page-12-14"></span><span id="page-12-11"></span><span id="page-12-9"></span>N\_Br Time until transmission of the next flow control N-PDU (see ISO 15765-2 [\[1\]](#page-14-3)). N\_Bs Time until reception of the next flow control N-PDU (see ISO 15765-2 [\[1\]](#page-14-3)). N\_Cr Time until reception of the next consecutive frame N-PDU (see ISO 15765-2 [\[1\]](#page-14-3)). N\_Cs Time until transmission of the next consecutive frame N-PDU (see ISO 15765-2 [\[1\]](#page-14-3)).

function) in case of ExtendedAddressing.

<span id="page-12-10"></span><span id="page-12-5"></span>N\_Ar Time for transmission of the CAN frame (any N-PDU) on the receiver side (see ISO 15765-2 [\[1\]](#page-14-3)). N\_As Time for transmission of the CAN frame (any N-PDU) on the sender side (see ISO 15765-2 [\[1\]](#page-14-3)).

<span id="page-12-2"></span>N\_TA Network Target Address (see ISO 15765-2 [\[1\]](#page-14-3)). It might already contain the N\_TAtype(physical/

<span id="page-12-16"></span>STmin The minimum time the sender is to wait between transmission of two [CF](#page-12-1)s (see ISO 15765-2 [\[1\]](#page-14-3)).

<span id="page-12-12"></span>WFTmax Upper limit to the number of FC.WAIT a receiver is allowed to send in a row (see ISO 15765-2

13 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The following table contains some of the concepts, which are useful in this work:

*Definitions: Description:*

part of the DEM.

the value functional.

Control"

a time.

N\_PCI and

value physical.

ByIdentifier"

unavailable for other connections.

time.

Diagnostic Event Manager

format

Extended addressing

Function Inhibition Manager

Mixed addressing

Normal addressing

format

format

Default Error Tracer The Default Error Tracer is merely a support to SW development and integration and is not

implemented by the developer according to his specific needs.

Functional addressing In the transport layer, functional addressing refers to N-SDU, of which parameter N\_TAtype

addressing will only be supported for Single Frame communication.

Multiple connection The CAN Transport Layer should manage several transport protocol communication sessions at

Physical addressing In the transport layer, physical addressing refers to N-SDU, of which parameter N\_TAtype (which

Single connection The CAN Transport Layer will only manage one transport protocol communication session at a

Connection channel The CAN Transport Layer is handling resources used by multiple connections in order to save

**Table 2.1: Concepts of CAN Transport Layer**

14 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

Connection A transport protocol session, either is a transmission or a reception session on a N-SDU.

external tester to one or more ECUs (1 to n communication).

remaining bytes of the CAN frame data field.

N\_Data are filed in the CAN frame data field.

supported for all types of network layer messages.

contained in the production code. The API is defined, but the functionality can be chosen and

A unique CAN identifier is assigned to each combination of N\_SA and Mtype. A unique address is filed to each combination of N\_TA and N\_TAtype in the first data byte of the CAN frame data field. N\_PCI and N\_Data are filed in the remaining bytes of the CAN frame data field.

The Function Inhibition Manager (FIM) stands for the evaluation and assignment of events to the required actions for Software Components (e.g. inhibition of specific "monitoring functions"). The DEM informs and updates the Function Inhibition Manager (FIM) upon changes of the event status in order to stop or release functional entities according to assigned dependencies. An interface to the functional entities is defined and supported by the Mode Manager. The FIM is not

(which is an extension to the N\_TA parameter [\[1\]](#page-14-3) used to encode the communication model) has

This means the N-SDU is used in 1 to n communications. Thus with the CAN protocol, functional

In terms of application, functional addressing is used by the external (or internal) tester if it does not know the physical address of an ECU that should respond to a service request or if the functionality of the ECU is implemented as a distributed server over several ECUs. When functional addressing is used, the communication is a communication broadcast from the

Use cases are (for example) broadcasting messages, such as "ECUReset" or "Communication

A unique CAN identifier is assigned to each combination of N\_SA, N\_TA, N\_TAtype. N\_AE is placed in the first data byte of the CAN frame data field. N\_PCI and N\_Data are placed in the

A unique CAN identifier is assigned to each combination of N\_SA, N\_TA, N\_TAtype and Mtype.

is an extension of the N\_TA parameter [\[1\]](#page-14-3) used to encode the communication model) has the

In terms of application, physical addressing is used by the external (or internal) tester if it knows the physical address of an ECU that should respond to a service request. When physical addressing is used, a point to point communication takes place (1 to 1 communication).

Use cases are (for example) messages, such as "ReadDataByIdentifier" or "InputOutputControl

RAM. When a connection becames active, the channel that is used by this connection will be

This means the N-SDU is used in 1 to 1 communication, thus physical addressing will be

OBD communication will always be performed as part of functional addressing.

The Diagnostic Event Manager is a standard AUTOSAR module which is available in the

production code and whose functionality is specified in the AUTOSAR project.

<span id="page-14-0"></span>**3 Related documentation**

related systems (Release 2005 01-04)

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-14-6"></span>[4] General Specification of Basic Software Modules

<span id="page-14-9"></span>[7] General Requirements on Basic Software Modules

<span id="page-14-11"></span>[9] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

AUTOSAR provides a General Specification on Basic Software modules (see [\[4\]](#page-14-6)), which is also valid for CAN Transport Layer. Thus, the specification SWS BSW General [\[4\]](#page-14-6) shall be considered as additional and required specification for CAN Transport

15 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

AUTOSAR\_FO\_TR\_Glossary

<span id="page-14-7"></span>[5] Specification of PDU Router

<span id="page-14-8"></span>[6] Specification of CAN Interface

AUTOSAR\_CP\_SRS\_CAN

<span id="page-14-2"></span>**3.2 Related specification**

Layer.

<span id="page-14-10"></span>[8] Requirements on CAN

layer services

<span id="page-14-5"></span>[3] Glossary

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-3"></span>[1] Road vehicles – Diagnostics on Controller Area Networks (CAN) – Part2:Network

<span id="page-14-4"></span>[2] Diagnostics on controller area network (CAN) – Part 4:Requirements for emission-

<span id="page-15-0"></span>**4 Constraints and assumptions**

<span id="page-15-2"></span>**4.2 Applicability in automotive domain**

tion system is connected to the appropriate ECU.

The AUTOSAR architecture defines communication system specific transport layers (CanTp, LinTp including LinIf, FlexRayTp). Thus the CAN Transport Layer only covers

The CAN Transport Layer has an interface to a single underlying CAN Interface Layer

According to the AUTOSAR release plan, this CAN Transport Layer specification has

The CAN Transport Layer can be used for all domains whenever the CAN communica-

16 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

• CAN Transport Layer runs only in an event triggered mode

<span id="page-15-1"></span>**4.1 Limitations**

the following restriction:

CAN transport protocol specifics.

and a single upper PDU Router module.

<span id="page-16-0"></span>**5 Dependencies to other modules**

<span id="page-16-1"></span>**5.1 AUTOSAR architecture basic concepts**

<span id="page-16-2"></span>**5.1.1 CAN Transport Layer connection(s)**

(i.e. multiple segmentation sessions in parallel).

<span id="page-16-3"></span>**5.1.2 CAN Transport Layer interactions**

attributes that are useful for implementation.

simultaneous access.

defined.

This section sets out relations between the CanTp and other AUTOSAR basic software modules. It contains short descriptions of some AUTOSAR basic concepts, configuration information and services, which are required by the CanTp from other modules.

In the AUTOSAR architecture final release, transport protocol facilities will be used to transport both diagnostic (e.g. OBD and UDS protocols) and AUTOSAR COM I-PDUs. Therefore, the CanTp module is able to deal with multiple connections simultaneously

The maximum number of simultaneous connections is statically configured. This configuration has an important impact on complexity and resource consumption (CPU, ROM and RAM) of the code generated, because resources (e.g. Rx and Tx state machines, variables used to work on N-PCI data and so on) have to be reserved for each

To allow the user to choose which I-PDUs could be received (or sent) simultaneously, each N-SDU identifier will be internally routed through a configured CanTp "connection channel". Since a "connection channel" is not accessible externally, all necessary information (see Chapter [10.2\)](#page-75-2) to transfer an N-SDU will be linked to the N-SDU identifier

Depending on the Meta Data configuration, an N-SDU acts either as a specific connection with defined N\_AI, or as a generic connection, where the N\_TA, N\_SA, and N\_ AE vary at runtime, while N\_TAtype, MType, and the addressing format are statically

The figure below shows the interactions between CanTp, PduR and CanIf modules.

The CanTp's upper interface offers the PduR module global access, to transmit and receive data. This access is achieved by CAN N-SDU identifier (CAN NSduId). CAN NSduId refers to a constant data structure which consists of attributes describing CAN N-SDU. Each CAN N-SDU specific data structure may contain attributes such as: type of N-SDU (Tx or Rx), its addressing format, L-SDU identifier of this message or other

17 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

(e.g. "connection channel" number, timeouts, addressing format, and so on).

**Figure 5.1: CAN Transport Layer interactions**

The AUTOSAR communication stack supports both polling and event triggering mode. Therefore, each communication layer can receive information from its lower layer and

In the case of the CAN Transport Layer, only the event triggering mode is supported.

To optimize the communication stack, AUTOSAR limits the CAN Transport Layer buffering capacity. Therefore, the CanTp copies N-SDU payload directly from the upper layer (DCM, COM or PDU Router - in the case of 1:1 TP routing) to the CAN driver and viceversa. Thus to guarantee data consistency, the upper layer will observe the following

• At transmission time, the N-SDU data payload will remain unchanged, from trans-

• At reception time, the N-SDU data access will be locked, from start of reception

At runtime the CAN Transport module must have all information required to manage transport connection. Therefore, the following properties should be statically config-

18 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

propagate information to its upper layer by different mechanisms.

mit request until transmit confirmation has been received

until the reception indication has been received.

<span id="page-17-0"></span>**5.1.3 Processing mode**

<span id="page-17-1"></span>**5.1.4 Data consistency**

<span id="page-17-2"></span>**5.1.5 Static configuration**

• Number of CAN N-SDU

rules:

ured:

• Unique identifier of each CAN N-SDU

**–** Normal: none

N-SDUs with [MetaData](#page-12-0).

the CAN FC N-PDU

post-build (See Chapter [10\)](#page-75-0).

<span id="page-18-0"></span>**5.1.6 PDU Router services**

indicate reception of a message:

• PduR\_CanTpRxIndication

• PduR\_CanTpCopyRxData

• PduR\_CanTpCopyTxData

tion [\[5\]](#page-14-7).

• PduR\_CanTpTxConfirmation

• PduR\_CanTpStartOfReception

**–** Extended: [N\\_TA](#page-12-2)

**–** Mixed 11 bit: [N\\_AE](#page-12-3)

**–** Normal fixed: [N\\_TA](#page-12-2), [N\\_SA](#page-12-4)

dressing format the [N\\_AE](#page-12-3) value.

• Classic CAN frames and CAN FD frames

**–** Mixed 29 bit: [N\\_TA](#page-12-2), [N\\_SA](#page-12-4), [N\\_AE](#page-12-3)

• Communication direction of each CAN N-SDU (Tx or Rx)

• Addressing format of each connection (normal, extended, mixed 11bit, normal fixed, or mixed 29 bit) and, depending on the addressing format, additionally:

The static addressing information may be omitted for generic connections that use

• Addressing format of each connection (normal, extended or mixed) and, in the case of extended addressing format, the [N\\_TA](#page-12-2) value or in case of mixed ad-

• Associated CAN L-SDU identifier of each CAN N-SDU identifier and if necessary (multiple frame segmentation session) the CAN L-SDU identifier used to transmit

The configuration of the CAN Transport Layer can be performed during compilation or

The CAN Transport Layer uses callback functions of the PDU Router to copy transmit data and to confirm transmission, to initiate reception, copy received data and to

For more information about these functions, refer to the PDU Router module specifica-

19 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The CAN Transport Layer uses the following services of the CAN Interface to transmit

For more information about this function, refer to the CAN Interface module specifica-

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral.

AUTOSAR specifies that an ECU can be created from modules provided as object

The decision to provide a module as object code or source code is based on a compromise between IP protection, test coverage, code efficiency and configurability at system generation time. Thus depending on the configurability requirements of the OEM, suppliers may deliver the CanTp module as object code, generated code or

**[SWS\_CanTp\_00267]** dVersion number macros can be used for checking and reading out the software version of a software module, during compile-time and run-time.c*()*

20 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

For details refer to the chapters 7.1.4, 7.1.8, 7.1.9 in SWS\_BSWGeneral.

<span id="page-19-0"></span>**5.1.7 CAN Interface services**

• CanIf\_Transmit

<span id="page-19-1"></span>**5.2 File structure**

<span id="page-19-2"></span>**5.2.1 Code file structure**

<span id="page-19-3"></span>**5.2.2 Header file structure**

source code.

<span id="page-19-4"></span>**5.2.3 Version check**

<span id="page-19-5"></span>**5.2.4 Design Rules**

code, source code (generated or not) and even mixed.

CAN N-PDUs:

tion [\[6\]](#page-14-8).

<span id="page-20-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[7\]](#page-14-9) and [\[8\]](#page-14-10) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_CanTp\\_00208\]](#page-50-4)

[\[SWS\\_CanTp\\_00146\]](#page-75-4)

[\[SWS\\_CanTp\\_00147\]](#page-75-5)

[\[SWS\\_CanTp\\_00010\]](#page-23-0)

[\[SWS\\_CanTp\\_00008\]](#page-43-2)

[\[SWS\\_CanTp\\_00002\]](#page-49-2)

[\[SWS\\_CanTp\\_00208\]](#page-50-4)

[\[SWS\\_CanTp\\_00164\]](#page-58-3)

[\[SWS\\_CanTp\\_00161\]](#page-51-1)

[\[SWS\\_CanTp\\_00208\]](#page-50-4)

[\[SWS\\_CanTp\\_00164\]](#page-58-3)

[\[SWS\\_CanTp\\_00035\]](#page-37-1)

[\[SWS\\_CanTp\\_00035\]](#page-37-1)

[\[SWS\\_CanTp\\_00033\]](#page-22-3) [\[SWS\\_CanTp\\_00350\]](#page-26-2)

[\[SWS\\_CanTp\\_00096\]](#page-39-0) [\[SWS\\_CanTp\\_00120\]](#page-39-1) [\[SWS\\_CanTp\\_00121\]](#page-39-2) [\[SWS\\_CanTp\\_00122\]](#page-39-3) [\[SWS\\_CanTp\\_00123\]](#page-39-4) [\[SWS\\_CanTp\\_00124\]](#page-39-5)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

configuration structure as single

functions shall not be allowed to enter

shall be based on ISO 15765-2 and

shall be statically configurable to support either single or multiple connections in an optimizing way

identify each N-SDU with a unique

5

21 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

15765-4 specifications

<span id="page-20-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-20-14"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-20-15"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-20-2"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-20-6"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-20-7"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-20-13"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-20-11"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-20-10"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-20-1"></span>**[SRS\_Can\_01065]** The AUTOSAR CAN Transport Layer

<span id="page-20-5"></span>**[SRS\_Can\_01066]** The AUTOSAR CAN Transport Layer

identifier.

<span id="page-20-4"></span>**[SRS\_Can\_01069]** CAN address information and N-SDU identifier mapping

<span id="page-20-3"></span>**[SRS\_Can\_01068]** The CAN Transport Layer shall

<span id="page-20-12"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-20-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

configuration

plausibility checks

[\[SWS\\_CanTp\\_00035\]](#page-37-1) [\[SWS\\_CanTp\\_00231\]](#page-53-0)

[\[SWS\\_CanTp\\_00116\]](#page-40-1) [\[SWS\\_CanTp\\_00344\]](#page-40-2) [\[SWS\\_CanTp\\_00345\]](#page-40-3) [\[SWS\\_CanTp\\_00346\]](#page-40-4) [\[SWS\\_CanTp\\_00348\]](#page-41-0) [\[SWS\\_CanTp\\_00351\]](#page-41-1)

[\[SWS\\_CanTp\\_00231\]](#page-53-0) [\[SWS\\_CanTp\\_00232\]](#page-53-1)

[\[SWS\\_CanTp\\_00030\]](#page-23-1) [\[SWS\\_CanTp\\_00170\]](#page-23-2)

[\[SWS\\_CanTp\\_00232\]](#page-53-1)

[\[SWS\\_CanTp\\_00031\]](#page-23-3)

[\[SWS\\_CanTp\\_00035\]](#page-37-1)

[\[SWS\\_CanTp\\_00086\]](#page-31-0)

[\[SWS\\_CanTp\\_00354\]](#page-53-2)

4

**Requirement Description Satisfied by**

identify each N-PDU (also called L-SDU) with a unique identifier

statically configured to pad unused

shall be statically configured

implement an interface for

shall not be operational before initializing the module

shall support the ISO 15765-2

compliant with the CAN Interface

<span id="page-21-7"></span><span id="page-21-6"></span>**[SRS\_Can\_01082]** Error handling [\[SWS\\_CanTp\\_00057\]](#page-42-1) **[SRS\_Can\_01086]** Data padding value of unused bytes [\[SWS\\_CanTp\\_00059\]](#page-40-5)

> shall support classic CAN and CAN FD communication as specified by

> > **Table 6.1: RequirementsTracing**

22 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

addressing formats

module notifications

<span id="page-21-3"></span>**[SRS\_Can\_01071]** The CAN Transport Layer shall

<span id="page-21-5"></span>**[SRS\_Can\_01073]** The CAN Transport Layer shall be

<span id="page-21-8"></span>**[SRS\_Can\_01074]** The Transport connection properties

<span id="page-21-0"></span>**[SRS\_Can\_01075]** The CAN Transport Layer shall

bytes of PDU

initialization

<span id="page-21-1"></span>**[SRS\_Can\_01076]** The CAN Transport Layer services

<span id="page-21-4"></span>**[SRS\_Can\_01078]** The AUTOSAR CAN Transport Layer

<span id="page-21-2"></span>**[SRS\_Can\_01079]** The CAN Transport Layer shall be

<span id="page-21-9"></span>**[SRS\_Can\_01163]** The AUTOSAR CAN Transport Layer

ISO 15765-2

<span id="page-22-0"></span>**7 Functional specification**

CAN Transport Layer.

single CAN frame.

specification [\[1\]](#page-14-3).

categories:

and CANTP\_ON.c*()*

power up.c*()*

Configuration specification, for details.

• Initialization and shutdown

<span id="page-22-2"></span>**7.1.1 Initialization and shutdown**

• Communication services

<span id="page-22-1"></span>**7.1 Services provided to upper layer**

This section provides a description of the CAN Transport Layer functionality. It explains the services provided to the upper and lower layers and the internal behavior of the

The CanTp module offers services for segmentation, transmission with flow control, and reassembly of messages. Its main purpose is to transmit and receive messages that may or may not fit into a single CAN frame. Messages that do not fit into a single CAN frame are segmented into multiple parts, such that each can be transmitted in a

While reading this document, it is necessary to bear in mind, that this module will follow the recommendations ISO 15765-2 (OEM enhanced diagnostics [\[1\]](#page-14-3)) and should

<span id="page-22-3"></span>**[SWS\_CanTp\_00033]** dIf a recommendation of ISO 15765-2 is not explicitly excluded in the SWS, the CanTp module shall follow this recommendation.c*[\(SRS\\_Can\\_01065\)](#page-20-1)*

For further descriptions of SF, FF, CF and FC frames, network layer timing parameters, and further functionalities of CAN Transport Layer please refer to the ISO 15765-2

ISO 15765-4 is a particular case of ISO-15765-2. Therefore, the CAN Transport Layer will be configurable in order to be able to adapt the module to all ISO 15765-4 use cases (e.g. specific timing, padding configuration, addressing mode). See chapter [10,](#page-75-0)

The service interface of the CanTp module can be divided into the following main

**[SWS\_CanTp\_00027]** dThe CanTp module shall have two internal states, CANTP\_OFF

<span id="page-22-4"></span>**[SWS\_CanTp\_00168]** dThe CanTp module shall be in the CANTP\_OFF state after

23 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The following paragraphs describe the functionality of each services category.

be able to fulfill ISO 15765-4 (Requirements for emissions-related systems [\[2\]](#page-14-4)).

**[SWS\_CanTp\_00169]** dIn the state CANTP\_OFF, the CanTp shall allow an update of

<span id="page-23-2"></span>**[SWS\_CanTp\_00170]** dThe CanTp module shall change to the internal state CANTP\_ON when the CanTp has been successfully initialized with [CanTp\\_Init\(\)](#page-50-5).c

**[SWS\_CanTp\_00238]** dThe CanTp module shall perform segmentation and reassem-

<span id="page-23-1"></span>**[SWS\_CanTp\_00030]** dThe function [CanTp\\_Init](#page-50-5) shall initialize all global variables of the module and sets all transport protocol connections in a sub-state of CANTP\_ON, in which neither segmented transmission nor segmented reception are in progress (Rx thread in state CANTP\_RX\_WAIT and Tx thread in state CANTP\_TX\_WAIT).c*[\(SRS\\_-](#page-21-0)*

<span id="page-23-3"></span>**[SWS\_CanTp\_00031]** dIf development error detection for the CanTp module is enabled the CanTp module shall raise an error ([CANTP\\_E\\_UNINIT](#page-44-2)) when the PDU Router or CAN Interface tries to use any function (except [CanTp\\_GetVersionInfo](#page-51-2))

**[SWS\_CanTp\_00111]** dIf called when the CanTp module is in the global state CANTP\_ON, the function [CanTp\\_Init](#page-50-5) shall return the module to state Idle (state =

**[SWS\_CanTp\_00273]** dThe CanTp module shall loose all current connections if

<span id="page-23-0"></span>**[SWS\_CanTp\_00010]** dThe function [CanTp\\_Shutdown](#page-52-2) shall stop the CanTp module

24 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[CanTp\\_Init](#page-50-5) is called when CanTp module is in the global state CANTP\_ON.c*()*

before the function [CanTp\\_Init](#page-50-5) has been called.c*[\(SRS\\_Can\\_01076\)](#page-21-1)*

CANTP\_ON, but neither transmission nor reception are in progress).c*()*

The following figure summarizes all of the above requirements:

bly tasks only when the CanTp is in the CANTP\_ON state.c*()*

the postbuild configuration.c*()*

properly.c*[\(SRS\\_BSW\\_00336\)](#page-20-2)*

*[\(SRS\\_Can\\_01075\)](#page-21-0)*

*[Can\\_01075\)](#page-21-0)*

**Figure 7.1: CAN Transport Layer life cycle**

The transmit operation, [CanTp\\_Transmit\(\)](#page-52-3), will allow upper layers to ask for data transfer using CAN transport protocol facilities (segmentation, extended addressing

**[SWS\_CanTp\_00176]** dThe function [CanTp\\_Transmit\(\)](#page-52-3) shall be asynchronous.c*()*

**[SWS\_CanTp\_00177]** dAfter the transmit request was accepted, the CanTp module shall notify its upper layer if the N-SDU transfer is fully processed (successfully or

The transmit cancellation feature allows the upper layer to cancel a transmission in

25 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-24-0"></span>**7.1.2 Transmit request**

<span id="page-24-1"></span>**7.1.3 Transmit cancellation**

format and so on).

not).c*()*

progress.

**Use case:** Cancel a diagnostic transmission due to the reception of another diagnostic

**[SWS\_CanTp\_00242]** dThis feature shall be (de)activated by static configuration (pa-

**[SWS\_CanTp\_00274]** dTransmit Cancellation is triggered by the call of [CanTp\\_Can-](#page-54-1)

**[SWS\_CanTp\_00243]** dAfter the call of the service [CanTp\\_CancelTransmit\(\)](#page-54-1), the

**Note:** The Api PduR\_CanTpTxConfirmation() shall be called after a transmit can-

Note that if a transfer is in progress, that will generate a time-out error on the receiver

According to the AUTOSAR specification of the communication stack, the CAN Transport Layer provides the following two callback functions to the Can interface: [CanTp\\_-](#page-59-1)

The CanIf module shall call the transmit confirmation function to notify the CAN Transport Layer that a CAN frame transmission, requested by the CanTp, has been performed successfully or not. The L-PDU identifier is associated with the call in order to

**[SWS\_CanTp\_00075]** dWhen the transmit confirmation is not received after a maximum time (equal to [N\\_As](#page-12-5)), the CanTp module shall abort the corresponding session. The N-PDU remains unavailable to other concurrent sessions until the TxConfirma-

**[SWS\_CanTp\_00076]** dFor confirmation calls, the CanTp module shall provide the

**[SWS\_CanTp\_00355]** dCanTp shall abort the corrensponding session, when

The CanIf module shall call the reception indication function to notify the CanTp module that a new CAN N-PDU frame (i.e. a transport protocol frame) has been received.

26 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[CanTp\\_TxConfirmation\(\)](#page-59-1) is called with the result E\_NOT\_OK.c*()*

protocol with higher priority.

transfer on this connection shall be aborted.c*()*

<span id="page-25-0"></span>**7.2 Services provided to the lower layer**

[TxConfirmation\(\)](#page-59-1) and [CanTp\\_RxIndication\(\)](#page-58-4).

<span id="page-25-1"></span>**7.2.1 Transmit confirmation**

identify the corresponding transmission.

tion is received, successful or not.c*()*

<span id="page-25-2"></span>**7.2.2 Reception indication**

function [CanTp\\_TxConfirmation\(\)](#page-59-1).c*()*

cellation with value E\_NOT\_OK. (see also [\[SWS\\_CanTp\\_00255\]](#page-54-2))

rameter [CanTpTc](#page-98-0)).c*()*

[celTransmit\(\)](#page-54-1).c*()*

side.

The reception indication can be performed in ISR context according to CanIf configu-

**[SWS\_CanTp\_00078]** dFor reception indication, the CanTp module shall provide

The internal operation of the CAN Transport Layer provides basic mechanisms in order to perform the main purpose of this module, which is to transfer messages in a single

The entire behavior of the CAN Transport Layer will be event triggered, so that CanTp can processes transfer of N-SDU (respectively L-SDU) coming from the PDU Router

**[SWS\_CanTp\_00079]** dWhen receiving an SF or an FF N-PDU, the CanTp module shall notify the upper layer (PDU Router) about this reception using the

**[SWS\_CanTp\_00329]** dCanTp shall provide the content of the FF/SF to PduR using

<span id="page-26-2"></span>**[SWS\_CanTp\_00350]** dThe received data link layer data length ([RX\\_DL](#page-12-6)) shall be derived from the first received payload length of the CAN frame/PDU ([CAN\\_DL](#page-12-7)) as follows:

• For [CAN\\_DL](#page-12-7) values less than or equal to eight bytes the [RX\\_DL](#page-12-6) value shall be

• For [CAN\\_DL](#page-12-7) values greater than eight bytes the [RX\\_DL](#page-12-6) value equals the [CAN\\_DL](#page-12-7)

27 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Note:** The upper layer will reserve and lock a buffer for reception of the N-SDU.

the parameter TpSduInfoPtr of PduR\_CanTpStartOfReception().c*()*

ration.

[CanTp\\_RxIndication\(\)](#page-58-4).c*()*

<span id="page-26-0"></span>**7.3 Internal behavior**

CAN frame or in multiple CAN frames.

(respectively CAN Interface) directly.

PduR\_CanTpStartOfReception function.c*()*

<span id="page-26-1"></span>**7.3.1 N-SDU Reception**

eight.

value.

c*[\(SRS\\_Can\\_01065\)](#page-20-1)*

**Note:** ISO frame overview table:

**Figure 7.2: Summary of [N\\_PCI](#page-12-8) bytes**

**[SWS\_CanTp\_00330]** dWhen [CanTp\\_RxIndication](#page-58-4) is called for a SF or FF N-PDU with [MetaData](#page-12-0) (indicating a generic connection), the CanTp module shall store the addressing information contained in the [MetaData](#page-12-0) of the PDU and use this information for the initiation of the connection to the upper layer, for transmission of FC N-PDUs and for identification of CF N-PDUs. The addressing information in the [MetaData](#page-12-0)

**[SWS\_CanTp\_00331]** dWhen calling PduR\_CanTpStartOfReception() for a generic connection (N-SDU with [MetaData](#page-12-0)), the CanTp module shall forward the extracted addressing information via the [MetaData](#page-12-0) of the N-SDU. The addressing

28 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

depends on the addressing format:

• Normal: none

• Extended: [N\\_TA](#page-12-2)

• Mixed 11 bit: [N\\_AE](#page-12-3)

• Normal fixed: [N\\_SA](#page-12-4), [N\\_TA](#page-12-2)

• Mixed 29 bit: [N\\_SA](#page-12-4), [N\\_TA](#page-12-2), [N\\_AE](#page-12-3)

c*()*

c*()*

• Normal, Extended, Mixed 11 bit: none

• Normal fixed, Mixed 29 bit: [N\\_SA](#page-12-4), [N\\_TA](#page-12-2)

information in the [MetaData](#page-12-0) depends on the addressing format:

**[SWS\_CanTp\_00332]** dWhen calling CanIf\_Transmit() for an FC on a generic connection (N-PDU with [MetaData](#page-12-0)), the CanTp module shall provide the stored addressing information via the [MetaData](#page-12-0) of the N-PDU. The addressing information in the

**[SWS\_CanTp\_00333]** dWhen [CanTp\\_RxIndication](#page-58-4) is called for a CF on a generic connection (N-PDU with [MetaData](#page-12-0)), the CanTp module shall check the addressing information contained in the [MetaData](#page-12-0) of the N-PDU against the stored values from

**[SWS\_CanTp\_00166]** dAt the reception of a FF or last CF of a block, the CanTp module shall start a time-out [N\\_Br](#page-12-9) before calling PduR\_CanTpStartOfReception or

**[SWS\_CanTp\_00080]** dThe available Rx buffer size is reported to the CanTp in the output pointer parameter of the PduR\_CanTpStartOfReception() service. The avail-

**Note:** If the upper layer cannot make a buffer available because of an error (e.g. in the gateway case it may indicate that the transport session to the destination network has been broken) or a resource limitation (e.g. N-SDU length exceeds the maximum buffer size of the upper layer), the PduR\_CanTpStartOfReception() function re-

**[SWS\_CanTp\_00081]** dAfter the reception of a First Frame or Single Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_E\_NOT\_OK to the Can Tp module, the CanTp module shall abort the reception of this N-SDU. No Flow Control

**[SWS\_CanTp\_00318]** dAfter the reception of a First Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_E\_OVFL to the CanTp module, the CanTp module shall send a Flow Control N-PDU with overflow status (FC(OVFLW)

**[SWS\_CanTp\_00353]** dAfter the reception of a Single Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_E\_OVFL to the CanTp module,

**[SWS\_CanTp\_00339]** dAfter the reception of a First Frame or Single Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_OK with a smaller available buffer size than needed for the already received data, the CanTp module shall abort the reception of the N-SDU and call PduR\_CanTpRxIndication() with the re-

**[SWS\_CanTp\_00082]** dAfter the reception of a First Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_OK with a smaller available

29 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

will be sent and PduR\_CanTpRxIndication() will not be called in this case.c*()*

able Rx buffer can be smaller than the expected N-SDU data length.c*()*

• Normal fixed, Mixed 29 bit: [N\\_SA](#page-12-4) (saved [N\\_TA](#page-12-2)), [N\\_TA](#page-12-2) (saved [N\\_SA](#page-12-4))

[MetaData](#page-12-0) depends on the addressing format:

• Normal, Extended, Mixed 11 bit: none

turns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL.

the CanTp module shall abort the N-SDU reception.c*()*

) and abort the N-SDU reception.c*()*

sult E\_NOT\_OK.c*()*

c*()*

the FF.c*()*

PduR\_CanTpCopyRxData.c*()*

buffer size than needed for the next block, the CanTp module shall start the timer

**[SWS\_CanTp\_00325]** dIf the function PduR\_CanTpCopyRxData() called after reception of the last Consecutive Frame of a block returns BUFREQ\_OK, but the remaining buffer is not sufficient for the reception of the next block, the CanTp module shall start

<span id="page-29-0"></span>**[SWS\_CanTp\_00222]** dWhile the timer [N\\_Br](#page-12-9) is active, the CanTp module shall call the service PduR\_CanTpCopyRxData() with a data length 0 (zero) and NULL\_PTR as

**Note:** ISO 15765-2 specification defines the following performance requirement: ([N\\_-](#page-12-9)

**[SWS\_CanTp\_00341]** dIf the [N\\_Br](#page-12-9) timer expires and the available buffer size is still not big enough, the CanTp module shall send a new FC(WAIT) to suspend the N-

**[SWS\_CanTp\_00223]** dThe CanTp module shall send a maximum of [WFTmax](#page-12-12) consecutive FC(WAIT) N-PDU. If this number is reached, the CanTp module shall abort the reception of this N-SDU (the receiver did not send any FC N-PDU, so the [N\\_Bs](#page-12-11) timer expires on the sender side and then the transmission is aborted) and a receiving

**[SWS\_CanTp\_00311]** dIn case of [N\\_Ar](#page-12-10) timeout occurrence (no confirmation from CAN driver for any of the FC frame sent) the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication function

**[SWS\_CanTp\_00224]** dWhen the Rx buffer is large enough for the next block (directly after the First Frame or the last Consecutive Frame of a block, or after repeated calls to PduR\_CanTpCopyRxData() according to [\[SWS\\_CanTp\\_00222\]](#page-29-0)), the CanTp module shall send a Flow Control N-PDU with ClearToSend status (FC(CTS)) and shall then

**[SWS\_CanTp\_00269]** dAfter reception of each Consecutive Frame the CanTp module shall call the PduR\_CanTpCopyRxData() function with a PduInfo pointer containing

The output pointer parameter provides CanTp with available Rx buffer size after data

**[SWS\_CanTp\_00312]** dThe CanTp module shall start a time-out [N\\_Cr](#page-12-14) at each indication of CF reception (except the last one in a block) and at each confirmation of a FC transmission that initiate a CF transmission on the sender side (FC with FS=CTS).c*()*

30 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

data buffer during each processing of the MainFunction.c*()*

PduR\_CanTpRxIndication() with the result E\_NOT\_OK.c*()*

expect the reception of Consecutive Frame N-PDUs.c*()*

- 6 or 7 bytes or less in case of the last CF for CAN 2.0 frames

- [DLC](#page-12-13)-1 or [DLC](#page-12-13)-2 bytes for CAN FD frames (see [\[SWS\\_CanTp\\_00351\]](#page-41-1)).

[N\\_Br](#page-12-9).c*()*

the timer [N\\_Br](#page-12-9).c*()*

[Br](#page-12-9) + [N\\_Ar](#page-12-10)) < 0.9 \* [N\\_Bs](#page-12-11) timeout.

indication with E\_NOT\_OK occurs.c*()*

data buffer and data length:

**Note:** For details refer to Figure [7.3.](#page-33-0)

have been copied.c*()*

SDU reception and reload the [N\\_Br](#page-12-9) timer.c*()*

**[SWS\_CanTp\_00313]** dIn case of [N\\_Cr](#page-12-14) timeout occurrence the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication function

**[SWS\_CanTp\_00271]** dIf the PduR\_CanTpCopyRxData() returns BUFREQ\_E\_NOT\_OK after reception of a Consecutive Frame in a block the Can Tp shall abort the reception of N-SDU and notify the PduR module by calling the

**[SWS\_CanTp\_00314]** dThe CanTp shall check the correctness of each [SN](#page-12-15) received during a segmented reception. In case of wrong [SN](#page-12-15) received the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication function

**[SWS\_CanTp\_00084]** dWhen the transport reception session is completed (successfully or not) the CanTp module shall call the upper layer notification service

**[SWS\_CanTp\_00277]** dWith regard to FF N-PDU reception, the content of the Flow Control N-PDU depends on the PduR\_CanTpStartOfReception() service result.c*()*

**[SWS\_CanTp\_00064]** dFurthermore, it should be noted that when receiving a FF N-PDU, the Flow Control shall only be sent after having the result of the

**[SWS\_CanTp\_00278]** dIt is important to note that FC N-PDU will only be sent after

**[SWS\_CanTp\_00067]** dThe CanTp shall use the same value for the [BS](#page-11-1) and [STmin](#page-12-16) parameters on each FC sent during a segmented reception. Different values of these

**[SWS\_CanTp\_00342]** dCanTp shall terminate the current reception connection when

As described in chapter [7.1.2,](#page-24-0) the upper layer asks for the transmission of a N-SDU by calling [CanTp\\_Transmit\(\)](#page-52-3). The parameters of [CanTp\\_Transmit\(\)](#page-52-3) describe the

**[SWS\_CanTp\_00225]** dFor specific connections that do not use [MetaData](#page-12-0), the function [CanTp\\_Transmit](#page-52-3) shall only use the full SduLength information and shall not use the available N-SDU data buffer in order to prepare Single Frame or First Frame

**[SWS\_CanTp\_00334]** dWhen [CanTp\\_Transmit](#page-52-3) is called for an N-SDU with [Meta-](#page-12-0)[Data](#page-12-0), the CanTp module shall store the addressing information contained in the [MetaData](#page-12-0) of the N-SDU and use this information for transmission of SF, FF, and

31 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

every block, composed of a number [BS](#page-11-1) (Block Size) of consecutive frames.c*()*

PduR\_CanTpRxIndication() with the result E\_NOT\_OK.c*()*

PduR\_CanTpRxIndication() with the result E\_NOT\_OK.c*()*

PduR\_CanTpRxIndication() with the result E\_NOT\_OK.c*()*

PduR\_CanTpRxIndication().c*()*

<span id="page-30-0"></span>**7.3.2 N-SDU Transmission**

PCI.c*()*

PduR\_CanTpStartOfReception() service.c*()*

parameters can be used on different N-SDUs reception.c*()*

CAN NSduId and the full Tx N-SDU length to be sent .

CanIf\_Transmit() returns E\_NOT\_OK when transmitting an FC.c*()*

CF N-PDUs and for identification of FC N-PDUs. The addressing information in the

**[SWS\_CanTp\_00335]** dWhen calling CanIf\_Transmit() for an SF, FF, or CF of a generic connection (N-PDU with [MetaData](#page-12-0)), the CanTp module shall provide the stored addressing information via [MetaData](#page-12-0) of the N-PDU. The addressing informa-

**[SWS\_CanTp\_00336]** dWhen [CanTp\\_RxIndication](#page-58-4) is called for an FC on a generic connection (N-PDU with [MetaData](#page-12-0)), the CanTp module shall check the addressing

**[SWS\_CanTp\_00167]** dAfter a transmission request from upper layer, the CanTp module shall start time-out [N\\_Cs](#page-12-17) before the call of PduR\_CanTpCopyTxData. If no data is available before the timer elapsed, the CanTp module shall abort the communication.c

<span id="page-31-0"></span>**[SWS\_CanTp\_00086]** dThe CanTp module shall call the PduR\_CanTpCopyTxData service for each segment that is sent (SF, FF and CF). The upper layer copy the trans-

**[SWS\_CanTp\_00272]** dThe API PduR\_CanTpCopyTxData() contains a parameter used for the recovery mechanism - 'retry'. Because ISO 15765-2 does not support such a mechanism, the CAN Transport Layer does not implement any kind of recovery.

If the upper layer cannot make Tx data available because of an error (e.g. in gateway case it may indicate that the transport session from the source network was termi-

**[SWS\_CanTp\_00087]** dIf PduR\_CanTpCopyTxData() returns BUFREQ\_E\_NOT\_OK, the CanTp module shall abort the transmit request and notify the upper layer of this failure by calling the callback function PduR\_CanTpTxConfirmation() with the re-

32 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

nated), the PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_NOT\_OK.

information contained in the [MetaData](#page-12-0) against the stored values.c*()*

mit data on the [PduInfoType](#page-11-2) structure.c*[\(SRS\\_Can\\_01079\)](#page-21-2)*

Thus, the parameter is always set to NULL pointer.c*()*

[MetaData](#page-12-0) depends on the addressing format:

• Normal: none

c*()*

c*()*

*()*

sult E\_NOT\_OK.c*()*

• Extended: [N\\_TA](#page-12-2)

• Mixed 11 bit: [N\\_AE](#page-12-3)

• Normal fixed: [N\\_SA](#page-12-4), [N\\_TA](#page-12-2)

• Mixed 29 bit: [N\\_SA](#page-12-4), [N\\_TA](#page-12-2), [N\\_AE](#page-12-3).

tion in the [MetaData](#page-12-0) depends on the addressing format:

• Normal, Extended, Mixed 11 bit: none

• Normal fixed, Mixed 29 bit: [N\\_SA](#page-12-4), [N\\_TA](#page-12-2).

**Note:** If upper layer temporarily has no Tx buffer available, the

**[SWS\_CanTp\_00184]** dIf the PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_BUSY, the CanTp module shall later (implementation specific) retry

**Note:** If no data is available before the expiration of the [N\\_Cs](#page-12-17) timer (ISO 15765-2 specification defines the following performance requirement: ([N\\_Cs](#page-12-17) + [N\\_As](#page-12-5)) < 0.9[\\*](#page-12-14)

**[SWS\_CanTp\_00280]** dIf data is not available within [N\\_Cs](#page-12-17) timeout the CanTp module shall notify the upper layer of this failure by calling the callback function

**[SWS\_CanTp\_00089]** dWhen Tx data is available, the CanTp module shall resume

**[SWS\_CanTp\_00310]** dIn case of [N\\_As](#page-12-5) timeout occurrence (no confirmation from CAN driver) the CanTp module shall notify the upper layer by calling the callback func-

**[SWS\_CanTp\_00309]** dIf a FC frame is received with the [FS](#page-12-18) set to OVFLW the Can Tp module shall abort the transmit request and notify the upper layer by calling the callback function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00317]** dIf a FC frame is received with an invalid [FS](#page-12-18) the CanTp module shall abort the transmission of this message and notify the upper layer by calling the callback function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00315]** dThe CanTp module shall start a timeout observation for [N\\_Bs](#page-12-11) time at confirmation of the FF transmission, last CF of a block transmission and at each

**[SWS\_CanTp\_00316]** dIn case of [N\\_Bs](#page-12-11) timeout occurrence the CanTp module shall abort transmission of this message and notify the upper layer by calling the callback

**[SWS\_CanTp\_00090]** dWhen the transport transmission session is successfully completed, the CanTp module shall call a notification service of the upper layer,

**[SWS\_CanTp\_00343]** dCanTp shall terminate the current transmission connection when CanIf\_Transmit() returns E\_NOT\_OK when transmitting an SF, FF, of CF.c

Because CanTp has no buffering capability, the N-SDU payload, which is to be transmitted, is not copied internally and the N-PDU received is not reassembled internally.

33 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_BUSY.

PduR\_CanTpTxConfirmation with the result E\_NOT\_OK.c*()*

tion PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

indication of FC with FS=WT (i.e. time until reception of the next FC).c*()*

function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

PduR\_CanTpTxConfirmation(), with the result E\_OK.c*()*

[N\\_Cr](#page-12-14) timeout), the CanTp module shall abort this transmission session.

to copy the data.c*()*

*()*

<span id="page-32-0"></span>**7.3.3 Buffer strategy**

the transmission of the N-SDU.c*()*

The CAN Transport Layer works directly on the memory area of the upper layers (e.g. PduR, DCM, or COM). To access these memory areas, the CAN Transport Layer uses

Thus, to guarantee data consistency, the upper layer should lock this memory area

When a transmit buffer is locked, the upper layer must not write data inside the buffer

When a receiving buffer is locked the CAN Transport Layer does not guarantee data consistency of the buffer. The upper layer should neither read nor write data in the

<span id="page-33-0"></span>**Figure 7.3: Tx and Rx Buffer locking**

It is assumed that upper layer module has locked the buffer when it returns a status BUFREQ\_OK to a PduR\_CanTpStartOfReception() call or when [CanTp\\_Transmit](#page-52-3) [\(\)](#page-52-3) returns E\_OK and shall keep the buffer locked until a confirmation or indication ( PduR\_CanTpTxConfirmation() or PduR\_CanTpRxIndication() call) occurs.

The following figure provides an example, to summarize the process of sending a

34 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

frame, with a length of 50 bytes utilizing CAN 2.0 frames.

the PduR\_CanTpCopyTxData() or PduR\_CanTpCopyRxData() functions.

until an indication occurs.

area.

buffer area.

**Figure 7.4: Example of transmit process**

2: The CanTp asks the PduR for the payload data; the CanTp send the First Frame;

3: The CanTp send the rest of payload data as sequences of Consecutive Frames; 6

The next figure is an example of an N-SDU receiving 49 bytes; the upper layer reports

35 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

1: The PduR asks for the transmission of 50 data bytes;

4: The CanTp confirms transmission of the payload data.

25 bytes as available Rx buffer.

or 7 payload data bytes are copied by the upper layer on each CF;

**Figure 7.5: Example of receiving process**

1: The CanIf notifies a new reception with [CanTp\\_RxIndication\(\)](#page-58-4). The CanTp

2: The PduR returns an available buffer size of 25 bytes, CanTp sends a FlowControl

3: The CanTp provides the data of each received frame to the PduR and monitors the remaining buffer size. After the second consecutive frame, the remaining buffer size is

4: The CanTp asks the PduR for the remaining buffer size by calling PduR\_CanTpCopyRxData() with 0 as data length and NULL\_PTR as data, and sends a FlowControl Wait to the originator. This is done until sufficient buffer for the next block

5: When the buffer size is finally sufficient for the next block, the CanTp will send a FlowControl CTS to the originator and continues the reception of the next Consecutive

36 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

forwards this notification to the PduR;

not enough for the next block (two Consecutive Frames);

CTS to the originator;

is available;

Frames block;

6: After copying the last consecutive frame of the block, the remaining buffer is too low for the next block, so CanTp again sends wait frames and monitors the remaining

7: When the buffer for the last block is available, CanTp will continue the reception;

8: The CanTp informs the PduR of the end of reception by a call to

**[SWS\_CanTp\_00091]** dThe CanTp module shall support optional primitives (proposed in ISO 15765-2 specification) for the dynamic setting of some transport protocol internal

The [BS](#page-11-1) value is only a maximum value. For reasons of buffer length, the CAN Transport Layer can adapt the [BS](#page-11-1) value within the limit of the configured maximum value.c*()*

The following figures show examples of an un-segmented message transmission and

**Figure 7.6: Example of single part message**

37 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

buffer size;

PduR\_CanTpRxIndication().

<span id="page-36-1"></span>**7.3.5 Tx and Rx data flow**

a segmented one.

<span id="page-36-0"></span>**7.3.4 Protocol parameter setting services**

parameters ([STmin](#page-12-16) and [BS](#page-11-1)) by application.

**Figure 7.7: Example of multiple parts message**

Flow control is used to adjust the sender to the capabilities of the receiver. The main usage of this transport protocol is peer-to-peer communication (i.e. 1 to 1 communica-

**[SWS\_CanTp\_00092]** dThe CanTp module shall provide 1 to n communication (i.e. functional addressing [\[1\]](#page-14-3)), in the form of functionality to SF N-PDUs (and only SF N-

The configuration tool shall check whether it is only SF N-PDUs that have been config-

**[SWS\_CanTp\_00093]** dIf a multiple segmented session occurs (on both receiver and sender side) with a handle whose communication type is functional, the CanTp module shall reject the request and report the runtime error code [CANTP\\_E\\_INVALID\\_TATYPE](#page-44-3)

This chapter describes the connection that exists between CAN NSduId and CAN LSdu Id, in order to make transmission and reception of transport protocol data units possi-

<span id="page-37-1"></span>**[SWS\_CanTp\_00035]** dA CAN NSduId shall only be linked to one CAN LSduId that is used to transmit SF, FF, FC and CF frames.c*[\(SRS\\_Can\\_01068,](#page-20-3) [SRS\\_Can\\_01069,](#page-20-4)*

**[SWS\_CanTp\_00281]** dHowever, if the message is configured to use an extended or a mixed addressing format, the CanTp module must fill the first byte of each transmitted segment (SF, FF and CF) with the [N\\_TA](#page-12-2) (in case of extended addressing) or [N\\_AE](#page-12-3) (in

38 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

tion - physical addressing [\[1\]](#page-14-3)).

to the Default Error Tracer.c*()*

*[SRS\\_Can\\_01071,](#page-21-3) [SRS\\_Can\\_01078\)](#page-21-4)*

ured with a functional addressing property.

<span id="page-37-0"></span>**7.3.6 Relationship between CAN NSduId and CAN LSduId**

SDU).c*()*

ble.

case of mixed addressing) value. Therefore a CAN NSduId may also be related to a

**[SWS\_CanTp\_00282]** dFC protocol data units give receivers the possibility of controlling senders' data flow by authorizing or delaying transmission of subsequent CF

**[SWS\_CanTp\_00283]** dFor extended addressing format, the first data byte of the FC also contains the [N\\_TA](#page-12-2) value or a unique combination of [N\\_TA](#page-12-2) and [N\\_TAtype](#page-12-19) value. For mixed addressing format, the first data byte of the FC contains the [N\\_AE](#page-12-3) value.c*()*

**[SWS\_CanTp\_00094]** dThus the CAN LSduId of a FC frame combined with its [N\\_TA](#page-12-2)

**[SWS\_CanTp\_00284]** dIn the reception direction, the first data byte value of each (SF, FF or CF) transport protocol data unit will be used to determine the relevant N-SDU.c*()*

**[SWS\_CanTp\_00095]** dTherefore, in extended addressing N-PDU reception, the Can Tp module shall extract the [N\\_TA](#page-12-2) value to establish the related N-SDU. The same process shall be applied for mixed addressing mode in relation with [N\\_AE](#page-12-3) value.c*()*

**Figure 7.8: Possible links between NSduId and LSduId**

The CAN Transport Layer is able to manage several connections simultaneously (e.g.

39 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

a UDS and an OBD request can be received at the same time).

value (e.g. the [N\\_AI](#page-12-20)) or with [N\\_AE](#page-12-3) value shall only identify one CAN NSduId.c*()*

The following figure summarizes these discussions.

<span id="page-38-0"></span>**7.3.7 Concurrent connection**

[N\\_TA](#page-12-2) or [N\\_AE](#page-12-3) value.c*()*

N-PDUs.c*()*

<span id="page-39-0"></span>**[SWS\_CanTp\_00096]** dThe CanTp module shall support several connections simulta-

<span id="page-39-1"></span>**[SWS\_CanTp\_00120]** dIt shall be possible to configure concurrent connections in the

**[SWS\_CanTp\_00285]** dThe connection channels are only destined for CAN TP inter-

**[SWS\_CanTp\_00286]** dAll the necessary information (Channel number, Timing pa-

<span id="page-39-2"></span>**[SWS\_CanTp\_00121]** dEach N-SDU is statically linked to one connection channel. This connection channel represents an internal path, for the transmission or receiving of the N-SDU. A connection channel is attached to one or more N-SDU.c*[\(SRS\\_Can\\_-](#page-20-5)*

<span id="page-39-3"></span>**[SWS\_CanTp\_00122]** dEach connection channel is independent of the other connection channels. This means that a connection channel uses its own resources, such as

**[SWS\_CanTp\_00190]** dThe CanTp module shall route the N-SDU through the cor-

**[SWS\_CanTp\_00287]** dThe CanTp module shall not accept the receiving or the transmission of N-SDU with the same identifier in parallel, because otherwise the received frames cannot be assigned to the correct connection. When only specific connections (without [MetaData](#page-12-0)) are used, this requirement is enforced by the configuration, be-

If a user wants to dedicate a specific connection channel to only one N-SDU, they should assign this connection channel to one N-SDU only during the configuration

**[SWS\_CanTp\_00288]** dIf a connection channel is assigned to multiple N-SDUs, then resources are shared between different N-SDUs, and the CAN Transport Layer will reject transmission or abort receiving, if no free connection channels are available.c*()*

**[SWS\_CanTp\_00289]** dThe number of connection channels is not directly configurable. It will be determined by the configuration tools during the configuration process,

<span id="page-39-4"></span>**[SWS\_CanTp\_00123]** dIf the configured transmit connection channel is in use (state CANTP\_TX\_PROCESSING), the CanTp module shall reject new transmission requests linked to this channel. To reject a transmission, CanTp returns E\_NOT\_OK when the upper layer asks for a transmission with the [CanTp\\_Transmit\(\)](#page-52-3) function.c*[\(SRS\\_-](#page-20-5)*

<span id="page-39-5"></span>**[SWS\_CanTp\_00124]** dWhen an SF or FF N-PDU without [MetaData](#page-12-0) is received, and the corresponding connection channel is currently receiving the same connection (state CANTP\_RX\_PROCESSING, same [N\\_AI](#page-12-20)), the CanTp module shall abort the reception in

40 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

progress and shall process the received frame as the start of a new reception.

rameter . . . ) is configured inside the CAN Transport Layer module.c*()*

internal buffer, timer, or state machine.c*[\(SRS\\_Can\\_01066\)](#page-20-5)*

cause each N-SDU is linked to only one connection channel.c*()*

by analyzing the N-SDU/Channel routing table.c*()*

rectly configured connection channel.c*()*

neously.c*[\(SRS\\_Can\\_01066\)](#page-20-5)*

*[01066\)](#page-20-5)*

process.

*[Can\\_01066\)](#page-20-5)*

CanTp module.c*[\(SRS\\_Can\\_01066\)](#page-20-5)*

nal use, so they are not accessible externally.c*()*

When an SF or FF N-PDU without [MetaData](#page-12-0) is received for another connection (different [N\\_AI](#page-12-20)) on an active connection channel, the SF or FF shall be ignored.c*[\(SRS\\_-](#page-20-5)*

**[SWS\_CanTp\_00337]** dWhen an SF or FF N-PDU with [MetaData](#page-12-0) (indicating a generic connection) is received, and the corresponding connection channel is currently

**[SWS\_CanTp\_00248]** dWhen a Tx N-PDU is used by two or more different connections on different channels, access to this N-PDU shall be serialized by using the Tx-Confirmation. An Rx N-PDU can only be used on two or more different connection channels if extended or mixed addressing is used in relation with this N-PDU or when

**Note:** CAN FD and CAN frames will be mapped to different PDUs by CanIf depending on the frame format (CAN FD or CAN 2.0). Therefore, it is possible to distinguish

To guarantee complete compatibility with all upper layer requirements concerning the frame data length (e.g. OBD requires data length to always be set to 8 bytes, however UDS does not), the padding activation is configurable at pre-compile time per N-SDU by using either [CanTpRxPaddingActivation](#page-90-0) for a Rx N-SDU or [CanTpTxPaddin-](#page-99-0)

<span id="page-40-1"></span>**[SWS\_CanTp\_00116]** dIn both padding and no padding modes, the CanTp module

<span id="page-40-5"></span>**[SWS\_CanTp\_00059]** dThe value used for padding bytes is configurable via configuration parameter CANTP\_PADDING\_BYTE (see [CanTpPaddingByte](#page-79-0)).c*[\(SRS\\_Can\\_-](#page-21-6)*

<span id="page-40-2"></span>**[SWS\_CanTp\_00344]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and [CanTpRxPaddingActivation](#page-90-0) is equal to CANTP\_ON, then CanTp shall only accept SF Rx N-PDUs or last CF Rx N-PDUs, belonging to that N-SDU, with a length of eight bytes (i.e. PduInfoPtr.SduLength

<span id="page-40-3"></span>**[SWS\_CanTp\_00345]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and [CanTpRxPaddingActivation](#page-90-0) is equal to CANTP\_ON, then CanTp receives by means of [CanTp\\_RxIndication\(\)](#page-58-4) call an SF Rx N-PDU belonging to that N-SDU, with a length smaller than eight bytes (i.e. PduInfoPtr.SduLength < 8), CanTp shall reject the reception. The runtime error code [CANTP\\_E\\_PADDING](#page-44-4) shall be reported to the Default Error Tracer.c*[\(SRS\\_Can\\_01073\)](#page-21-5)*

<span id="page-40-4"></span>**[SWS\_CanTp\_00346]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and [CanTpRxPaddingActivation](#page-90-0) is equal to CANTP\_ON, and CanTp receives by means of [CanTp\\_RxIndication\(\)](#page-58-4) call

41 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

shall only transfer used data bytes to the upper layer.c*[\(SRS\\_Can\\_01073\)](#page-21-5)*

it has [MetaData](#page-12-0) (and thus belongs to a generic connection).c*()*

between CAN FD and classic CAN communication.

*[Can\\_01066\)](#page-20-5)*

<span id="page-40-0"></span>**7.3.8 N-PDU padding**

*[01086\)](#page-21-6)*

[gActivation](#page-99-0) for a Tx N-SDU.

= 8).c*[\(SRS\\_Can\\_01073\)](#page-21-5)*

receiving, the SF or FF shall be ignored.c*()*

a last CF Rx N-PDU belonging to that N-SDU, with a length smaller than eight bytes (i.e. PduInfoPtr. SduLength != 8), CanTp shall abort the ongoing reception by calling PduR\_CanTpRxIndication() with the result E\_NOT\_OK. The runtime error code [CANTP\\_E\\_PADDING](#page-44-4) shall be reported to the Default Error Tracer.c*[\(SRS\\_Can\\_01073\)](#page-21-5)*

**[SWS\_CanTp\_00347]** dIf [CanTpRxPaddingActivation](#page-90-0) is equal to CANTP\_ON for an Rx N-SDU, the CanTp module shall transmit FC N-PDUs with a length of eight bytes. Unused bytes in N-PDU shall be updated with CANTP\_PADDING\_BYTE (see

<span id="page-41-0"></span>**[SWS\_CanTp\_00348]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Tx N-SDU and if [CanTpTxPaddingActivation](#page-99-0) is equal to CANTP\_ON, CanTp shall transmit by means of CanIf\_Transmit() call, SF Tx N-PDU or last CF Tx N-PDU that belongs to that Tx N-SDU with the length of eight bytes(i.e. PduInfoPtr.SduLength = 8). Unused bytes in N-PDU shall be updated with

**[SWS\_CanTp\_00349]** dIf [CanTpTxPaddingActivation](#page-99-0) is equal to CANTP\_ON for a Tx N-SDU, and if a FC N-PDU is received for that Tx N-SDU on a ongoing transmission, by means of [CanTp\\_RxIndication\(\)](#page-58-4) call, and the length of this FC is smaller than eight bytes (i.e. PduInfoPtr.SduLength <8) the CanTp module shall abort the transmission session by calling PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK. The runtime error code [CANTP\\_E\\_PADDING](#page-44-4) shall be reported to the De-

<span id="page-41-1"></span>**[SWS\_CanTp\_00351]** dIf the data length which shall be transmitted via CanIf\_Transmit() does not match possible DLC values (0..8, 12, 16, 20, 24, 32, 48, or 64), CanTp shall use the next higher valid DLC for transmission with initialization of unused bytes to the value of CANTP\_PADDING\_BYTE (see [CanTpPaddingByte](#page-79-0)).c

**Rationale:** The ISO 11898-1:2015 [\[9\]](#page-14-11) DLC values from 9 to 15 are assigned to nonlinear discrete values for CAN frame payload length up to 64 byte. To prevent the transmission of uninitialized data the padding of CAN frame data is mandatory for DLC values greater than eight when the length of the N\_PDU size to be transmitted is not equal to one of the discrete length values defined in the [\[9\]](#page-14-11) DLC table. For [DLC](#page-12-13) values

42 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

from 9 to 15 only the mandatory padding should be used.

The following picture represents an ISO frame:

CANTP\_PADDING\_BYTE (see [CanTpPaddingByte](#page-79-0)).c*[\(SRS\\_Can\\_01073\)](#page-21-5)*

[CanTpPaddingByte](#page-79-0)).c*()*

fault Error Tracer.c*()*

*[\(SRS\\_Can\\_01073\)](#page-21-5)*

**Figure 7.9: ISO frame construction**

The behavior of the CAN Transport Layer on unexpected N-PDU arrival is greatly de-

<span id="page-42-1"></span>**[SWS\_CanTp\_00057]** dIf unexpected frames are received, the CanTp module shall behave according to the table below. This table specifies the N-PDU handling consid-

It must be understood, that the received N-PDU contains the same address information ([N\\_AI](#page-12-20)) as the reception or transmission, which may be in progress at the time the N\_

**status SF N-PDU FF N-PDU CF N-PDU FC N-PDU Unknown**

it.

5

43 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

If a reception is in progress process it according to the cell below, otherwise ignore

If awaited, process the FC N-PDU, otherwise ignore

it.

pendent on the communication direction type of the processing N-SDU.

ering the current CanTp internal status (CanTp status).c*[\(SRS\\_Can\\_01082\)](#page-21-7)*

If a reception is in progress process it according to the cell below, otherwise process the FF N-PDU as the start of a new reception

**CanTp Reception of**

If a reception is in progress process it according to the cell below, otherwise process the SF N-PDU as the start of a new reception

<span id="page-42-0"></span>**7.3.9 Handling of unexpected N-PDU arrival**

PDU is received.

Segmented Transmit in progress

AUTOSAR CP R23-11

**N-PDU**

Ignore

If a transmission is in progress process it according to the cell above, otherwise ignore

Ignore Ignore Ignore

it.

4

**Table 1: Handling of N-PDU arrivals**

This section describes how the CanTp module has to manage the several error classes

<span id="page-43-2"></span>**[SWS\_CanTp\_00008]** dOn errors and exceptions, the CanTp module shall not modify its current module state (see Figure 3: CAN Transport Layer life cycle) but shall simply

**[SWS\_CanTp\_00291]** dIn case of production error, the Diagnostic Event Manager module (via the Function Inhibition Manager) will perform the appropriate action (e.g.

**[SWS\_CanTp\_00293] Definiton of development errors in module CanTp** d

<span id="page-43-3"></span>Idle = CANTP\_ON.CANTP\_RX\_WAIT and CANTP\_ON.CANTP\_TX\_WAIT

*Type of error Related error code Error value*

<span id="page-43-5"></span><span id="page-43-4"></span>5

44 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

CANTP\_E\_PARAM\_CONFIG 0x01

CANTP\_E\_PARAM\_ID 0x02

Process the CF N-PDU in the on-going reception and perform the required checks (e.g. SN in right order)

**CanTp Reception of**

that may occur during the life cycle of this basic software.

report the error event.c*[\(SRS\\_BSW\\_00339\)](#page-20-6)*

status modification of the calling module).c*()*

Terminate the current reception, report an indication, with parameter Result set to E\_NOT\_OK, to the upper layer, and process the FF N-PDU as the start of a new reception

Process the FF N-PDU as the start of a new reception

Terminate the current reception, report an indication, with parameter Result set to E\_NOT\_OK, to the upper layer, and process the SF N-PDU as the start of a new reception

N-PDU as the start of a new reception

Idle<sup>1</sup> Process the SF

<span id="page-43-0"></span>**7.4 Error Classification**

<span id="page-43-1"></span>**7.4.1 Development Errors**

value.

1

API service called with wrong parameter(s): When CanTp\_ChangeParameter is called with invalid

API service called with wrong parameter(s): When CanTp\_ChangeParameter or CanTp\_Read Parameter is called with invalid parameter ID.

Segmented Receive in progress

[1](#page-43-3)

AUTOSAR CP R23-11

Ignore

<span id="page-44-8"></span>CANTP\_E\_INIT\_FAILED 0x04

<span id="page-44-2"></span>CANTP\_E\_UNINIT 0x20

<span id="page-44-9"></span>CANTP\_E\_INVALID\_TX\_ID 0x30

<span id="page-44-11"></span>CANTP\_E\_INVALID\_RX\_ID 0x40

<span id="page-44-4"></span>CANTP\_E\_PADDING 0x70

<span id="page-44-3"></span>CANTP\_E\_INVALID\_TATYPE 0x90

<span id="page-44-10"></span>CANTP\_E\_OPER\_NOT\_SUPPORTED 0xA0

<span id="page-44-7"></span>CANTP\_E\_COM 0xB0

<span id="page-44-5"></span>CANTP\_E\_RX\_COM 0xC0

<span id="page-44-6"></span>CANTP\_E\_TX\_COM 0xD0

4 *Type of error Related error code Error value* API service called with a NULL pointer. CANTP\_E\_PARAM\_POINTER 0x03

**[SWS\_CanTp\_00352] Definiton of runtime errors in module CanTp** d

*Type of error Related error code Error value*

**[SWS\_CanTp\_00229]** dIf the task was aborted due to As, Bs, Cs, Ar, Br, Cr timeout, the CanTp module shall raise the development error [CANTP\\_E\\_RX\\_COM](#page-44-5) (in case of a reception operation) or [CANTP\\_E\\_TX\\_COM](#page-44-6) (in case of a transmission operation). If the task was aborted due to any other protocol error, the CanTp module shall raise the

45 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

runtime error code [CANTP\\_E\\_COM](#page-44-7) to the Default Error Tracer.c*()*

Module initialization has failed, e.g. CanTp\_Init() called with an invalid pointer in postbuild.

API service used without module initialization : On any API call except CanTp\_Init(), CanTp\_Get VersionInfo() and CanTp\_MainFunction() if CanTp

Invalid Transmit PDU identifier (e.g. a service is called with an inexistent Tx PDU identifier)

Invalid Receive PDU identifier (e.g. a service is called with an inexistent Rx PDU identifier)

PDU received with a length smaller than 8 bytes.

CanTp\_Transmit() is called for a configured Tx I-Pdu with functional addressing and the length parameter indicates, that the message can not be

Requested operation is not supported - a cancel transmission/reception request for an N-SDU that it is not on transmission/reception process

Event reported in case of a protocol timeout error

Event reported in case of a protocol timeout error

Event reported in case of an implementation specific error other than a protocol timeout error

during a reception or a transmission

<span id="page-44-1"></span>**7.4.3 Transient Faults**

There are no transient faults.

is in state CANTP\_OFF

<span id="page-44-0"></span>**7.4.2 Runtime Errors**

(i.e. PduInfoPtr.SduLength < 8)

sent with a SF

during reception

c*()*

during transmission

c*()*

<span id="page-45-0"></span>**7.4.4 Production Errors**

<span id="page-45-4"></span>**[SWS\_CanTp\_00361]** d

*Secondary Parameters:*

*Secondary Parameters:*

c*()*

c*()*

There are no production errors.

<span id="page-45-1"></span>**7.4.5 Extended Production Errors**

*Short Description:* A [N\\_As](#page-12-5) timeout is detected

*Short Description:* A [N\\_Ar](#page-12-10) timeout is detected

*Detection Criteria:* Fail [N\\_Ar](#page-12-10) timer expired

active: None

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Detection Criteria:* Fail [N\\_As](#page-12-5) timer expired

active: None

*Error Name:* CANTP\_E\_CANTPNAR\_TIMEOUT\_OCCURRED

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

<span id="page-45-5"></span>**[SWS\_CanTp\_00362]** d

*Error Name:* CANTP\_E\_CANTPNAS\_TIMEOUT\_OCCURRED

<span id="page-45-2"></span>[CANTP\\_E\\_CANTPNAS\\_TIMEOUT\\_OCCURRED](#page-45-2) Extended Production Error to DEM when a [N\\_As](#page-12-5) timeout is detected.

<span id="page-45-3"></span>[CANTP\\_E\\_CANTPNAR\\_TIMEOUT\\_OCCURRED](#page-45-3) Extended Production Error to DEM when a [N\\_Ar](#page-12-10) timeout is detected.

The condition under which the FAIL and/or PASS detection is

Pass [CanTp\\_Init](#page-50-5) function call

46 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The condition under which the FAIL and/or PASS detection is

Pass [CanTp\\_Init](#page-50-5) function call

<span id="page-46-3"></span>**[SWS\_CanTp\_00363]** d

*Secondary Parameters:*

*Secondary Parameters:*

*Secondary Parameters:*

c*()*

c*()*

*Error Name:* CANTP\_E\_CANTPNBS\_TIMEOUT\_OCCURRED

<span id="page-46-0"></span>[CANTP\\_E\\_CANTPNBS\\_TIMEOUT\\_OCCURRED](#page-46-0) Extended Production Error to DEM when a [N\\_Bs](#page-12-11) timeout is detected.

<span id="page-46-1"></span>[CANTP\\_E\\_CANTPNBR\\_TIMEOUT\\_OCCURRED](#page-46-1) Extended Production Error to DEM when a [N\\_Br](#page-12-9) timeout is detected.

<span id="page-46-2"></span>[CANTP\\_E\\_CANTPNCS\\_TIMEOUT\\_OCCURRED](#page-46-2) Extended Production Error to DEM when a [N\\_Cs](#page-12-17) timeout is detected.

The condition under which the FAIL and/or PASS detection is

Pass [CanTp\\_Init](#page-50-5) function call

47 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The condition under which the FAIL and/or PASS detection is

Pass [CanTp\\_Init](#page-50-5) function call

The condition under which the FAIL and/or PASS detection is

Pass [CanTp\\_Init](#page-50-5) function call

*Short Description:* A [N\\_Bs](#page-12-11) timeout is detected

*Short Description:* A [N\\_Br](#page-12-9) timeout is detected

*Short Description:* A [N\\_Cs](#page-12-17) timeout is detected

*Detection Criteria:* Fail [N\\_Cs](#page-12-17) timer expired

active: None

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Detection Criteria:* Fail [N\\_Br](#page-12-9) timer expired

active: None

*Error Name:* CANTP\_E\_CANTPNCS\_TIMEOUT\_OCCURRED

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

<span id="page-46-5"></span>**[SWS\_CanTp\_00365]** d

*Detection Criteria:* Fail [N\\_Bs](#page-12-11) timer expired

active: None

*Error Name:* CANTP\_E\_CANTPNBR\_TIMEOUT\_OCCURRED

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

<span id="page-46-4"></span>**[SWS\_CanTp\_00364]** d

c*()*

<span id="page-47-3"></span>**[SWS\_CanTp\_00366]** d

*Secondary Parameters:*

*Secondary Parameters:*

c*()*

c*()*

*Error Name:* CANTP\_E\_CANTPNCR\_TIMEOUT\_OCCURRED

<span id="page-47-0"></span>[CANTP\\_E\\_CANTPNCR\\_TIMEOUT\\_OCCURRED](#page-47-0) Extended Production Error to DEM when a [N\\_Cr](#page-12-14) timeout is detected.

The condition under which the FAIL and/or PASS detection is

<span id="page-47-1"></span>[CANTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RECEIVED](#page-47-1) Extended Production Error to DEM when swapped Consecutive

The condition under which the FAIL and/or PASS detection is

<span id="page-47-2"></span>[CANTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DETECTED](#page-47-2) Extended Production Error to DEM when missing Consecutive

Pass [CanTp\\_Init](#page-50-5) function call

*Error Name:* CANTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED

*Short Description:* A [N\\_Cr](#page-12-14) timeout is detected

*Detection Criteria:* Fail [N\\_Cr](#page-12-14) timer expired

active: None

*Short Description:* A swapped Consecutive Frame is received

active: None

*Short Description:* Missing Consecutive Frame is detected

Frames are detected. *Detection Criteria:* Fail Missing Consecutive Frame is detected

Frames are received.

*Detection Criteria:* Fail Swapped Consecutive Frames are received

Pass [CanTp\\_Init](#page-50-5) function call

*Error Name:* CANTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED

Pass [CanTp\\_Init](#page-50-5) function call 5

48 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Long Description:* CanTp shall report a

*Time Required:* Not applicable

*Long Description:* CanTp shall report a

*Monitor Frequency:* on event

<span id="page-47-5"></span>**[SWS\_CanTp\_00368]** d

*Monitor Frequency:* on event

<span id="page-47-4"></span>**[SWS\_CanTp\_00367]** d

<span id="page-48-0"></span>4

*Long Description:* CanTp shall report a [CANTP\\_E\\_FC\\_OVERFLOW\\_RECEIVED](#page-48-0)

Pass [CanTp\\_Init](#page-50-5) function call

*Long Description:* CanTp shall report a [CANTP\\_E\\_FC\\_OVERFLOW\\_TRANSMITTED](#page-48-1)

Pass [CanTp\\_Init](#page-50-5) function call

49 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

status Overflow is transmitted. *Detection Criteria:* Fail Flow Control with status Overflow is transmitted

status Overflow is received. *Detection Criteria:* Fail Flow Control with status Overflow is received

active: None

*Error Name:* CANTP\_E\_FC\_OVERFLOW\_RECEIVED *Short Description:* Flow Control with status Overflow is received

active: None

*Error Name:* CANTP\_E\_FC\_OVERFLOW\_TRANSMITTED *Short Description:* Flow Control with status Overflow is transmitted

active: None

*Time Required:* Not applicable

*Time Required:* Not applicable

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Monitor Frequency:* on event

<span id="page-48-3"></span>**[SWS\_CanTp\_00370]** d

*Monitor Frequency:* on event

<span id="page-48-2"></span>**[SWS\_CanTp\_00369]** d

The condition under which the FAIL and/or PASS detection is

Extended Production Error to DEM when Flow Control with

The condition under which the FAIL and/or PASS detection is

<span id="page-48-1"></span>Extended Production Error to DEM when Flow Control with

The condition under which the FAIL and/or PASS detection is

*Secondary Parameters:*

*Secondary Parameters:*

*Secondary Parameters:*

c*()*

c*()*

c*()*

<span id="page-49-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

**[SWS\_CanTp\_00209] Definition of imported datatypes of module CanTp** d

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

These AUTOSAR standard types will be used without any type redefinition.

Type, where <TypeName> is the name of this type adhering to the rules:

• First letter of each word upper case, consecutive letters lower case.

communicate with the Pdu-Router and with the CAN Interface Layer.

c*()* In order to receive a consistent API for the AUTOSAR communication stack, basic types have been defined. These types are used by the CAN Transport Layer to

For more information, these basic types are presented in depth in the AUTOSAR COM

<span id="page-49-2"></span>**[SWS\_CanTp\_00002]** dIf, for implementation reasons, some additional types have to be defined, the CanTp module shall label these types as follows: CanTp\_<TypeName>

**[SWS\_CanTp\_00296]** dThe CanTp module shall ensure that implementation-specific types are not "visible" outside of CanTp. Otherwise, the complete architecture would

50 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-49-1"></span>**8.1 Imported types**

ComStack\_Types

stack API specification.

• No underscore usage

c*[\(SRS\\_BSW\\_00353\)](#page-20-7)*

be corrupted.c*()*

<span id="page-50-0"></span>**8.2 Type definitions**

<span id="page-50-1"></span>**8.2.1 CanTp\_ConfigType**

*Kind* Structure

*Available via* CanTp.h

eters.

<span id="page-50-6"></span>*Name* CanTp\_ConfigType

<span id="page-50-2"></span>**8.3 Function definitions**

*Service Name* CanTp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTp.h

[\[SWS\\_CanTp\\_00030\]](#page-23-1)).

*Syntax* void CanTp\_Init (

)

*Description* This function initializes the CanTp module.

<span id="page-50-3"></span>**8.3.1 CanTp\_Init**

**[SWS\_CanTp\_00340] Definition of datatype CanTp\_ConfigType** d

c*()* Implementation specific data structure type for the post-build configuration param-

*Description* Data structure type for the post-build configuration parameters.

This is a list of functions provided for upper layer modules

<span id="page-50-4"></span>**[SWS\_CanTp\_00208] Definition of API function CanTp\_Init** d

<span id="page-50-5"></span>[const CanTp\\_ConfigType\\*](#page-50-6) CfgPtr

*Parameters (in)* CfgPtr Pointer to the CanTp post-build configuration data.

not yet configured and therefore cannot perform any communication task.

c*[\(SRS\\_BSW\\_00101,](#page-20-8) [SRS\\_BSW\\_00358,](#page-20-9) [SRS\\_BSW\\_00414\)](#page-20-10)* After power up, CanTp is in a state called CANTP\_OFF (see [\[SWS\\_CanTp\\_00168\]](#page-22-4)). In this state, the CanTp is

The function [CanTp\\_Init](#page-50-5) initializes all global variables of the CAN Transport Layer with the given configuration set and set it in the idle state (state = CANTP\_ON but neither transmission nor reception are in progress) (see [\[SWS\\_CanTp\\_00170\]](#page-23-2) and

51 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

The function [CanTp\\_Init](#page-50-5) has no return value because configuration data errors should be detected during configuration time (e.g. by the configuration tools). Furthermore, if a hardware error occurs, it will be reported via the error manager modules.

**[SWS\_CanTp\_00199]** dThe CanTp module's environment shall call [CanTp\\_Init](#page-50-5) be-

Parameter checking for the initialization function is specified within BSW General [\[4\]](#page-14-6).

<span id="page-51-1"></span>**[SWS\_CanTp\_00161]** dA static status variable, denoting whether a BSW module is initialized, should be initialized with value 0 before any APIs of the BSW module are

The initialization function of the BSW modules will set the static status variable to a

This variable is used to check if the module has been initialized before calling an API.c

**[SWS\_CanTp\_00210] Definition of API function CanTp\_GetVersionInfo** d

<span id="page-51-2"></span>Std\_VersionInfoType\* versioninfo

*Description* This function returns the version information of the CanTp module.

*Parameters (out)* versioninfo Indicator as to where to store the version information of this module.

**[SWS\_CanTp\_00319]** dIf development error detection is enabled the function [CanTp\\_GetVersionInfo](#page-51-2) shall raise [CANTP\\_E\\_PARAM\\_POINTER](#page-44-8) error if the argu-

52 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

fore using the CanTp module for further processing.c*()*

called.

value not equal to 0.

*[\(SRS\\_BSW\\_00406\)](#page-20-11)*

<span id="page-51-0"></span>**8.3.2 CanTp\_ GetVersionInfo**

*Service ID [hex]* 0x07

*Return value* None

c*()*

*Available via* CanTp.h

ment is a NULL pointer.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* CanTp\_GetVersionInfo

*Syntax* void CanTp\_GetVersionInfo (

)

<span id="page-52-0"></span>**8.3.3 CanTp\_Shutdown**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTp.h

CANTP\_OFF state.c*()*

<span id="page-52-1"></span>**8.3.4 CanTp\_Transmit**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

c*()*

*Sync/Async* Synchronous

*Service Name* CanTp\_Transmit

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanTp\_Shutdown

*Syntax* void CanTp\_Shutdown (

<span id="page-52-2"></span>void )

*Description* This function is called to shutdown the CanTp module.

about the pending frame transmission or reception.c*()*

*Syntax* Std\_ReturnType CanTp\_Transmit (

)

*Description* Requests transmission of a PDU.

**[SWS\_CanTp\_00212] Definition of API function CanTp\_Transmit** d

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

53 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-52-3"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

**[SWS\_CanTp\_00211] Definition of API function CanTp\_Shutdown** d

**[SWS\_CanTp\_00202]** dThe function [CanTp\\_Shutdown](#page-52-2) shall close all pending transport protocol connections, free all resources and set the CanTp module into the

**[SWS\_CanTp\_00200]** dThe function [CanTp\\_Shutdown](#page-52-2) shall not raise a notification

<span id="page-52-5"></span><span id="page-52-4"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-53-0"></span>**[SWS\_CanTp\_00231]** dIf data does fit into the associated N-PDU, the function [CanTp\\_Transmit\(\)](#page-52-3) shall send a SF N-PDU.c*[\(SRS\\_Can\\_01071,](#page-21-3) [SRS\\_Can\\_01074\)](#page-21-8)*

<span id="page-53-1"></span>**[SWS\_CanTp\_00232]** dIf data does not fit into the associated N-PDU, the function [CanTp\\_Transmit\(\)](#page-52-3) shall initiate a multiple frame transmission session.c*[\(SRS\\_-](#page-21-3)*

<span id="page-53-2"></span>**[SWS\_CanTp\_00354]** dThe maximum Tx length of the N-PDU shall be derived from the PduLength configuration parameter of EcuC. This parameter is equivalent to [TX\\_DL](#page-12-21)

**[SWS\_CanTp\_00204]** dThe CanTp module shall notify the upper layer by calling the PduR\_CanTpTxConfirmation callback when the transmit request has been com-

**[SWS\_CanTp\_00205]** dThe CanTp module shall abort the transmit request and call the PduR\_CanTpTxConfirmation callback function with E\_NOT\_OK result value if

**[SWS\_CanTp\_00206]** dThe function [CanTp\\_Transmit](#page-52-3) shall reject a request if the [CanTp\\_Transmit](#page-52-3) service is called for a N-SDU identifier which is being used in a

**[SWS\_CanTp\_00298]** dCanTp has limited buffering capability, and hence the N-SDU payload to be transmitted is not copied internally. The CAN Transport Layer obtains the data directly from the upper layer via the PduR\_CanTpCopyTxData service.c*()*

Thus, to guarantee the data consistency, the upper layer (e.g. DCM, PduRouter or AUTOSAR COM) must lock this memory area until the confirmation notification occurs.

**[SWS\_CanTp\_00299]** dWhen the upper layer calls this function for an N-SDU without [MetaData](#page-12-0), only the data length information of the structure indicated by [PduInfoPtr](#page-52-4) has to be used. Its value indicates the payload length of the N-SDU, which is to be

For an N-SDU with [MetaData](#page-12-0), besides the length information also the MetaData provided via the PduInfoPtr is relevant. To obtain actual Tx data, the CAN Transport Layer

**[SWS\_CanTp\_00321]** dIf development error detection is enabled the function [CanTp\\_Transmit](#page-52-3) shall raise [CANTP\\_E\\_PARAM\\_POINTER](#page-44-8) error if the argument

**[SWS\_CanTp\_00356]** dIf development error detection is enabled the function [CanTp\\_Transmit](#page-52-3) shall check the validity of function parameter [TxPduId](#page-52-5). If its value is invalid, the [CanTp\\_Transmit](#page-52-3) function shall raise the development error [CANTP\\_-](#page-44-9)

54 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

an error occurred (over flow, [N\\_As](#page-12-5) timeout, [N\\_Bs](#page-12-11) timeout and so on).c*()*

currently running CAN Transport Layer session.c*()*

shall call the PduR\_CanTpCopyTxData service.c*()*

[PduInfoPtr](#page-52-4) is a NULL pointer.c*()*

[E\\_INVALID\\_TX\\_ID](#page-44-9).c*()*

*[Can\\_01071,](#page-21-3) [SRS\\_Can\\_01074\)](#page-21-8)*

pleted.c*()*

transmitted.

of ISO 15765-2.c*[\(SRS\\_Can\\_01163\)](#page-21-9)*

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-54-0"></span>**8.3.5 CanTp\_CancelTransmit**

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

error [CANTP\\_E\\_INVALID\\_TX\\_ID](#page-44-9).

return E\_NOT\_OK.c*()*

if the service returns E\_OK.c*()*

tion result E\_NOT\_OK.c*()*

*Sync/Async* Synchronous

*Service Name* CanTp\_CancelTransmit

<span id="page-54-3"></span><span id="page-54-1"></span>)

module.

transmission by calling [CanTp\\_Transmit](#page-52-3) service.

*Syntax* Std\_ReturnType CanTp\_CancelTransmit ( PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

**[SWS\_CanTp\_00246] Definition of API function CanTp\_CancelTransmit** d

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

c*()* This service cancels the transmission of an N-SDU that has already requested for

**[SWS\_CanTp\_00254]** dIf development error detection is enabled the function [CanTp\\_CancelTransmit](#page-54-1) shall check the validity of function parameter [TxPduId](#page-54-3). If its value is invalid, the [CanTp\\_CancelTransmit](#page-54-1) function shall raise the development

If the parameter value indicates a cancel transmission request for an N-SDU that it is not on transmission process the CanTp module shall report a runtime error code [CANTP\\_E\\_OPER\\_NOT\\_SUPPORTED](#page-44-10) to the Default Error Tracer and the service shall

**[SWS\_CanTp\_00256]** dThe CanTp shall abort the transmission of the current N-SDU

<span id="page-54-2"></span>**[SWS\_CanTp\_00255]** dIf the [CanTp\\_CancelTransmit](#page-54-1) service has been successfully executed the CanTp shall call the PduR\_CanTpTxConfirmation with notifica-

55 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-55-0"></span>**8.3.6 CanTp\_CancelReceive**

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanTp\_CancelReceive

<span id="page-55-2"></span><span id="page-55-1"></span>)

module.

anymore with the given N-SDU identifier.

error [CANTP\\_E\\_INVALID\\_RX\\_ID](#page-44-11).

the service returns E\_OK.c*()*

E\_NOT\_OK.c*()*

E\_NOT\_OK.c*()*

*Syntax* Std\_ReturnType CanTp\_CancelReceive ( PduIdType RxPduId

**[SWS\_CanTp\_00257] Definition of API function CanTp\_CancelReceive** d

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

c*()* The service [CanTp\\_CancelReceive](#page-55-1) cancels the reception of an N-SDU initiated by the reception of a First Frame and consequently calls of PduR\_StartOfReception. When the function returns, no reception is in progress

**[SWS\_CanTp\_00260]** dIf development error detection is enabled the function [CanTp\\_CancelReceive](#page-55-1) shall check the validity of function parameter [RxPduId](#page-55-2). If its value is invalid, the [CanTp\\_CancelReceive](#page-55-1) function shall raise the development

If the parameter value indicates a cancel reception request for an N-SDU that it is not on reception process the CanTp module shall report the runtime error code [CANTP\\_-](#page-44-10) [E\\_OPER\\_NOT\\_SUPPORTED](#page-44-10) to the Default Error Tracer and the service shall return

**[SWS\_CanTp\_00261]** dThe CanTp shall abort the reception of the current N-SDU if

**[SWS\_CanTp\_00262]** dThe CanTp shall reject the request for receive cancellation in case of a Single Frame reception or if the CanTp is in the process of receiving the last Consecutive Frame of the N-SDU (i.e. the service is called after N-Cr timeout is started for the last Consecutive Frame). In this case the CanTp shall return E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00263]** dIf the [CanTp\\_CancelReceive](#page-55-1) service has been successfully executed the CanTp shall call the PduR\_CanTpRxIndication with notification result

56 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

<span id="page-56-0"></span>**8.3.7 CanTp\_ChangeParameter**

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

*Parameters (in)*

is set to TRUE).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanTp\_ChangeParameter

)

*Syntax* Std\_ReturnType CanTp\_ChangeParameter ( PduIdType id,

uint16 value

<span id="page-56-1"></span>TPParameterType parameter,

**[SWS\_CanTp\_00302] Definition of API function CanTp\_ChangeParameter** d

<span id="page-56-4"></span>id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

<span id="page-56-2"></span>parameter ID of the parameter that shall be changed.

<span id="page-56-3"></span>value The new value of the parameter.

c*()* The service [CanTp\\_ChangeParameter](#page-56-1) is used to change the value of the recep-

Implementation of this service depends on the configuration parameter [CanT](#page-78-0)[pChangeParameterApi](#page-78-0) (i.e. the service shall be implemented when the parameter

**[SWS\_CanTp\_00303]** dA parameter change is only possible if the related N-SDU is not in the process of reception - i.e. a change of parameter value it is not possible after

**[SWS\_CanTp\_00304]** dIf the change of a parameter is requested for an N-SDU that is on reception process the service [CanTp\\_ChangeParameter](#page-56-1) immediately returns

**[SWS\_CanTp\_00338]** dWhen [CanTp\\_ChangeParameter](#page-56-1) is called for an N-SDU with [MetaData](#page-12-0) (indicating a generic connection), the change shall be applied to all generic

**[SWS\_CanTp\_00305]** dIf development error detection is enabled, the function [CanTp\\_ChangeParameter](#page-56-1) shall check the validity of function parameters ([parame](#page-56-2)[ter](#page-56-2) and [value](#page-56-3)). If the [parameter](#page-56-2) parameter is invalid, the [CanTp\\_ChangeParam](#page-56-1)[eter](#page-56-1) function shall raise the development error [CANTP\\_E\\_PARAM\\_ID](#page-43-4). If the [value](#page-56-3) parameter is invalid, the [CanTp\\_ChangeParameter](#page-56-1) function shall raise the develop-

**[SWS\_CanTp\_00357]** dIf development error detection is enabled the function [CanTp\\_ChangeParameter](#page-56-1) shall check the validity of function parameter [id](#page-56-4). If its

57 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

reception of FF until indication for last CF reception of the related N-SDU.c*()*

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

tion parameter [BS](#page-11-1) and [STmin](#page-12-16) associated to each received N-SDU.

E\_NOT\_OK and no parameter value is changedc*()*

ment error [CANTP\\_E\\_PARAM\\_CONFIG](#page-43-5).c*()*

connections, so that it is used for all following receptions.c*()*

value is invalid, the [CanTp\\_ChangeParameter](#page-56-1) function shall raise the development

<span id="page-57-3"></span>id Identifier of the received N-SDU on which the reception parameter are read.

STmin).

*Parameters (out)* value Pointer where the parameter value will be provided.

*Description* This service is used to read the current value of reception parameters BS and STmin for a

c*()* Implementation of this service depends on the configuration parameter [CanT](#page-78-0)[pChangeParameterApi](#page-78-0) (i.e. the service shall be implemented when the parameter

**[SWS\_CanTp\_00324]** dIf development error detection is enabled the function [CanTp\\_ReadParameter](#page-57-1) shall check the validity of function parameter [parameter](#page-57-2). If its value is invalid, the [CanTp\\_ReadParameter](#page-57-1) function shall raise the development

**[SWS\_CanTp\_00358]** dIf development error detection is enabled the function [CanTp\\_ReadParameter](#page-57-1) shall check the validity of function parameter [id](#page-57-3). If its value is invalid, the [CanTp\\_ReadParameter](#page-57-1) function shall raise the development error

58 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-57-2"></span>parameter Specify the parameter to which the value has to be read (BS or

E\_NOT\_OK: request is not accepted.

**[SWS\_CanTp\_00323] Definition of API function CanTp\_ReadParameter** d

<span id="page-57-1"></span>TPParameterType parameter,

error [CANTP\\_E\\_INVALID\\_RX\\_ID](#page-44-11).c*()*

*Service Name* CanTp\_ReadParameter

)

*Syntax* Std\_ReturnType CanTp\_ReadParameter ( PduIdType id,

uint16\* value

*Return value* Std\_ReturnType E\_OK: request is accepted.

specified N-SDU.

<span id="page-57-0"></span>**8.3.8 CanTp\_ReadParameter**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* CanTp.h

error [CANTP\\_E\\_PARAM\\_ID](#page-43-4).c*()*

[CANTP\\_E\\_INVALID\\_RX\\_ID](#page-44-11).c*()*

*Parameters (in)*

is set to TRUE).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_CanTp\_00213] Definition of scheduled function CanTp\_MainFunction** d

<span id="page-58-3"></span>**[SWS\_CanTp\_00164]** dThe main function for scheduling the CAN TP (Entry point for

The main function will be called by the Schedule Manager or by the Free Running Timer module according of the call period needed. [CanTp\\_MainFunction](#page-58-5) is involved

**[SWS\_CanTp\_00300]** dThe function [CanTp\\_MainFunction](#page-58-5) is affected by configura-

<span id="page-58-0"></span>**8.3.9 Main Function**

*Service ID [hex]* 0x06

c*()*

scheduling)

*Available via* SchM\_CanTp.h

<span id="page-58-1"></span>**8.4 Callback notifications**

<span id="page-58-2"></span>**8.4.1 CanTp\_RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service Name* CanTp\_RxIndication

*Syntax* void CanTp\_RxIndication (

)

<span id="page-58-5"></span>*Service Name* CanTp\_MainFunction

*Syntax* void CanTp\_MainFunction ( void )

*Description* The main function for scheduling the CAN TP.

in handling of CAN TP timeouts [N\\_As](#page-12-5), [N\\_Bs](#page-12-11), [N\\_Cs](#page-12-17), [N\\_Ar](#page-12-10), [N\\_Br](#page-12-9),

The following is a list of functions provided for lower layer modules.

<span id="page-58-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

**[SWS\_CanTp\_00214] Definition of callback function CanTp\_RxIndication** d

<span id="page-58-7"></span><span id="page-58-6"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

5

59 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

to a buffer (SduDataPtr) containing the PDU, and the MetaData

[N\\_Cr](#page-12-14) and [STmin](#page-12-16).c*[\(SRS\\_BSW\\_00424,](#page-20-12) [SRS\\_BSW\\_00373\)](#page-20-13)*

tion parameter [CanTpMainFunctionPeriod](#page-76-1).c*()*

4

c*()* The CanIf module shall call this function after a successful reception of a Rx CAN

The data will be copied by the CanTp via the PDU structure PduInfoType. In this case the L-PDU buffers are not global and are therefore distributed in the corresponding

Note that [PduInfoPtr](#page-58-6) contains also the [MetaData](#page-12-0) in case of dynamic Rx N-PDUs.

**[SWS\_CanTp\_00235]** dThe function [CanTp\\_RxIndication](#page-58-4) shall be callable in inter-

**[SWS\_CanTp\_00322]** dIf development error detection is enabled the function [CanTp\\_RxIndication](#page-58-4) shall raise [CANTP\\_E\\_PARAM\\_POINTER](#page-44-8) error if the argument

**[SWS\_CanTp\_00359]** dIf development error detection is enabled the function [CanTp\\_RxIndication](#page-58-4) shall check the validity of function parameter [RxPduId](#page-58-7). If its value is invalid, the [CanTp\\_RxIndication](#page-58-4) function shall raise the development

**[SWS\_CanTp\_00215] Definition of callback function CanTp\_TxConfirmation** d

<span id="page-59-2"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

c*()* The CanIf module shall call the function [CanTp\\_TxConfirmation](#page-59-1) after the TP related CAN Frame (SF, FF, CF, FC) has been transmitted through the CAN network.

60 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

rupt context (it could be called from the CAN receive interrupt).c*()*

*Description* Indication of a received PDU from a lower layer communication interface module.

*Parameters (out)* None *Return value* None

*Available via* CanTp.h

CAN Transport Layer.

[PduInfoPtr](#page-58-6) is a NULL pointer.c*()*

error [CANTP\\_E\\_INVALID\\_RX\\_ID](#page-44-11).c*()*

*Service Name* CanTp\_TxConfirmation

*Syntax* void CanTp\_TxConfirmation (

)

<span id="page-59-1"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-59-0"></span>**8.4.2 CanTp\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTp.h

*Sync/Async* Synchronous

L-PDU.

been configured then this callout shall be called.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

availableDataPtr.

was successful or not.

Length equal to 0.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

**[SWS\_CanTp\_00236]** dThe function [CanTp\\_TxConfirmation](#page-59-1) shall be callable in

**[SWS\_CanTp\_00360]** dIf development error detection is enabled the function [CanTp\\_TxConfirmation](#page-59-1) shall check the validity of function parameter [TxPduId](#page-59-2). If its value is invalid, the [CanTp\\_TxConfirmation](#page-59-1) function shall raise the development

This chapter defines all interfaces, which are required, in order to fulfill the core func-

**[SWS\_CanTp\_00216] Definition of mandatory interfaces in module CanTp** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_CanTpCopyRxData PduR\_CanTp.h This function is called to provide the received data of

PduR\_CanTpCopyTxData PduR\_CanTp.h This function is called to acquire the transmit data of

PduR\_CanTpRxIndication PduR\_CanTp.h Called after an I-PDU has been received via the TP

PduR\_CanTpStartOfReception PduR\_CanTp.h This function is called at the start of receiving an

PduR\_CanTpTxConfirmation PduR\_CanTp.h This function is called after the I-PDU has been

61 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

interrupt context (it could be called from the CAN transmit interrupt).c*()*

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

error [CANTP\\_E\\_INVALID\\_TX\\_ID](#page-44-9).c*()*

<span id="page-60-0"></span>**8.5 Expected interfaces**

<span id="page-60-1"></span>**8.5.1 Mandatory Interfaces**

tionality of the module.

c*()*

This chapter defines the interface, which is required, in order to fulfill the optional func-

62 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**[SWS\_CanTp\_00217] Definition of optional interfaces in module CanTp** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-61-0"></span>**8.5.2 Optional Interfaces**

tionality of the module.

c*()*

<span id="page-62-0"></span>**9 Sequence diagrams**

• All input parameters are OK;

possibilities.

- -

\$ --

<span id="page-62-2"></span>**9.1.1 Assumptions**

<span id="page-62-3"></span>**9.1.2 Sequence diagram**

-

.)%/0&/&(&(1 " &%-

" #
 '-

operation should be as short as possible.

The goal of this chapter is to make it easier to understand the CAN Transport Layer by describing most of the more frequent and complicated use cases. Thus, the following diagram sequences are not exhaustive and do not reflect all the specified API

:CanTp

<span id="page-62-1"></span>**9.1 SF N-SDU received and no buffer available.**

• The N-SDU data length fits into the associated N-PDU;

• Upper layer can not make an Rx buffer available.

«interface» «module»

PduR\_CanTpStartOfReception(PduIdType, PduLengthType, PduLengthType\*)

-  
-

-

 

-

-

-

 -

# -

-

\$ 

**Figure 9.1: SF N-SDU received and no buffer available**

Note: This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered during such reception, more modules are involved. Since this reception can be triggered in the context of CAN ISR, the CAN\_Tp

63 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

  -

 + -

 ! -

# "

%&'
(%-

' -

 

- , -

+- -

-

 -

CanTp\_RxIndication(PduIdType, const PduInfoType\*)

"- % -

&%-

 -

 

 -" #

')& \* -

" -

AUTOSAR CP R23-11

«module» CanIf

\$ 

" \* 

#! %

 

 #

-

\$ 

 

<span id="page-63-0"></span>**9.1.3 Transition description**

1 CanTp\_RxIndication (

Transition Name Description

RxPduId, PduInfoPtr

)

id, info,

)

• The N-SDU data length fits into the associated N-PDU;

TpSduLength, bufferSizePtr

3 BUFREQ\_E\_NOT\_OK The upper layer cannot make any

64 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

2 PduR\_CanTpStartOfReception(

<span id="page-63-1"></span>**9.2 Successful SF N-PDU reception**

• The SF N-PDU is successfully received.

• All input parameters are OK;

<span id="page-63-2"></span>**9.2.1 Assumptions**

AUTOSAR CP R23-11

When the lower layer receives a frame (here a single frame), it notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of L-PDU that has been received, and PduInfoPtr indicates the L-PDU payload and the L-PDU data length.

The CAN Transport Layer performs an ID translation and extracts the useful data length from the N-PDU payload. It then asks its upper layer to make a buffer available for this incoming data with a PduR\_CanTpStartOfReception

TpSduLength is set to SF\_DL (extracted from the N-PCI field). It indicates the overall amount of bytes to

buffer available, so the BUFREQ\_E\_ NOT\_OK value is returned. The CanTp ends the CanTp\_Rx Indication function without copying any

callback.

be received.

data.

**Figure 9.2: Successful SF N-PDU reception**

Note: This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered during such reception, more modules are involved. Since this reception can be triggered in the context of CAN ISR, the CAN\_Tp

65 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

operation should be as short as possible.

<span id="page-64-0"></span>**9.2.2 Sequence diagram**

<span id="page-65-0"></span>**9.2.3 Transition description**

1 CanTp\_RxIndication (

Transition Name Description

RxPduId, PduInfoPtr

)

id, info,

)

id, info,

)

id, result )

• The N-SDU data length fits into the associated N-PDU;

• The transmission is successfully processed.

bufferSizePtr

TpSduLength, bufferSizePtr

3 BUFREQ\_OK Upper layer allocates and locks the

6 CanTp ends the CanTp\_RxIndication

66 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

2 PduR\_CanTpStartOfReception(

4 PduR\_CanTpCopyRxData(

5 PduR\_CanTpRxIndication (

<span id="page-65-1"></span>**9.3 Transmit request of SF N-SDU**

• All input parameters are OK;

<span id="page-65-2"></span>**9.3.1 Assumptions**

AUTOSAR CP R23-11

When the lower layer receives a frame (here a single frame), it notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of the L-PDU that has been received, and PduInfoPtr indicates the L-PDU payload and the L-PDU data length.

The CAN Transport Layer performs an ID translation and extracts the useful data length from the N-PDU payload. It then asks its upper layer to make a buffer available for this incoming data with a PduR\_CanTpStartOfReception

TpSduLength is set to SF\_DL (extracted from the N-PCI field). It indicates the overall amount of bytes to

required Rx buffer. Then returns

The upper layer copies the received N-PDU payload into the buffer.

When the copy is complete, an Rx indication is sent to the upper layer. The result is set to E\_OK.

callback.

be received.

BUFREQ\_OK.

function.

**Figure 9.3: Transmit request of SF N-SDU**

67 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-66-0"></span>**9.3.2 Sequence diagram**

<span id="page-67-0"></span>**9.3.3 Transition description**

1 CanTp\_Transmit(

3 PduR\_CanTpCopyTxdata (

5 CanIf\_Transmit(

id, info, retry,

)

)

TxPduId, PduInfoPtr

availableDataPtr

Transition Name Description

TxPduId, PduInfoPtr

)

AUTOSAR CP R23-11

The PDU Router needs to transmit an I-PDU that requires transport protocol functionality and whose data can be refers to with the data structure information PduInfoPtr (see definition

of type: Std\_PduInfoType). So the PduR translates the I-PDU identifier to find which transport layer to use (CanTp, LinTp or FrTp), and what the associate N-SDU identifier is (identifier translation). Then PduR calls the CanTp's primitive CanTp\_Transmit. This function shall perform these

- Validates input parameters and

- Searches out the useful information to process the transmit request in the configuration set of this CanTp entity (e.g. SF/FF/CF N-PDU identifier, FC N-PDU identifier, N\_TA value, and so

- Launches an internal transmit task with parameters: TxPduId and PduInfo

Note: only the length information within the PduInfoPtr structure shall be analyzed. The pointer to the payload

to the upper layer that the transmit

The PduR\_CanTpCopyTxData is called to copy segment data.

The CanTp performs a translation of the TxPduId. In case of extended addressing format, it concatenates the N-SDU payload with the N\_TA value, to perform a transmit request on the Can

The upper layer locks the required Tx

data shall be discarded.

request is accepted.

following steps:

on)

Ptr.

buffer.

BUFREQ\_OK.

If module.

transmit request.

2 E\_OK The value E\_OK is returned to indicate

4 BUFREQ\_OK Upper layer copy data, then returns

6 E\_OK The CanIf module can process the

5

68 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

resource availability

4

Transition Name Description

TxPduId, result )

• The N-SDU data length does not fit into the associated N-PDU;

69 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

id, result )

7 CanTp\_TxConfirmation(

8 PduR\_CanTpTxConfirmation (

<span id="page-68-0"></span>**9.4 Transmit request of larger N-SDU**

• The transmission is successfully processed.

• All input parameters are OK;

<span id="page-68-1"></span>**9.4.1 Assumptions**

AUTOSAR CP R23-11

The N-PDU is successfully transmitted.

Notifies the PDU Router that the N-SDU has been successfully transmitted. Consequently, the PduInfo Type structure has to be unlocked.

Result is set to E\_OK.

**Figure 9.4: Transmit request of larger N-SDU**

70 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-69-0"></span>**9.4.2 Sequence diagram**

<span id="page-70-0"></span>**9.4.3 Transition description**

1 CanTp\_Transmit (

3 PduR\_CanTpCopyTxData (

4 CanIf\_Transmit (

id, info, retry,

)

)

TxPduId, PduInfoPtr

availableDataPtr

Transition Name Description

TxPduId, PduInfoPtr

)

AUTOSAR CP R23-11

The PDU Router needs to transmit an I-PDU that requires transport protocol functionality and whose data refers to with the data structure information Pdu InfoPtr (see definition of type: PduInfo

So the PduR translates the I-PDU identifier to find which transport layer to use (CanTp, LinTp or FrTp), and what the associate N-SDU identifier is (identifier translation). Then PduR calls the CanTp's primitive CanTp\_Transmit. This function shall perform these

- Validates input parameters and

- Searches out the useful information to process the transmit request in the configuration set of this CanTp entity (e.g. SF/FF/CF N-PDU identifier, FC N-PDU identifier, N\_TA value, and so

- Launches an internal transmit task with parameters: TxPduId and PduInfo

Note: only the length information within the PduInfoPtr structure shall be analyzed. The pointer to the payload

Upon successful return of the call, the upper layer locks the required Tx

required Tx buffer. Then returns E\_OK.

Within the task, CanTp calls the CAN Interface by using CanIf\_Transmit, where TxPduId identifies the L-SDU (a translation has to be preformed between the N-SDU Id used by CanTp and the L-SDU Id used by CAN Interface), and PduInfoPtr indicator

data and their length.

The PduR\_CanTpCopyTxData is called. The upper layer copies segment data into the destination buffer.

data shall be discarded.

Type).

following steps:

on)

Ptr.

buffer.

2 E\_OK The upper layer allocates and locks the

5

71 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

resource availability

CAN Interface (CanTp\_Tx

Confirmation)

data to be sent.

been completed or not.

4

Transition Name Description

TxPduId, result )

availableDataPtr

• The N-SDU data length does not fit into the associated N-PDU;

72 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

id, info, retry,

)

id, result )

5 CanTp\_TxConfirmation(

6 PduR\_CanTpCopyTxData (

7 PduR\_CanTpTxConfirmation (

<span id="page-71-0"></span>**9.5 Large N-SDU Reception**

• All input parameters are OK;

• Reception is successfully processed.

<span id="page-71-1"></span>**9.5.1 Assumptions**

AUTOSAR CP R23-11

CanTp awaits a confirmation from the

For each consecutive frame CanTp asks the PDU Router to provide new

When all data have been sent, or when an error occurs, CanTp notifies PDU Router with PduR\_CanTpTx Confirmation. Id identify the N-SDU which transmission is confirmed, and result indicates if transmission has

**Figure 9.5: Large N-SDU Reception**

73 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-72-0"></span>**9.5.2 Sequence diagram**

When the CAN Interface receives a frame (here a first frame), it notifies CanTp by means of a CanTp\_Rx Indication callback. RxPduId represents the ID of L-PDU that has been received and PduInfoPtr indicates payload and L-SDU datalength to the

CanTp ask PDU Router to make a buffer available for incoming data with PduR\_CanTpStartOfReception

prepare FC parameters.

ToSend. (see step 8.)

to copy the data.

upper layer.

callback.

Three cases can apply : - Normal Case: the received consecutive frame is not the last one. CanTp forwards received data to the

FC with a Flow Status set to Continue

When the CAN Interface receives a frame (here a consecutive frame), CAN Interface notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of the CAN frame that has been received and PduInfoPtr indicates payload to the L-SDU.

number and if correct, it asks the PduR

- Last CF Received: this consecutive frame is the last (Total length information was, as parameter, in the first frame). CanTp shall notify PDU Router with PduR\_CanTpRxIndication

L-SDU.

callback.

Note : This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered in such reception, more modules are involved. Since this reception can be triggered in the context of a CAN ISR, the CAN Tp

Transition Name Description

RxPduId, PduInfoPtr

)

id, info,

)

TpSduLength, bufferSizePtr

RxPduId, PduInfoPtr

)

id, info,

) Or

id, result )

bufferSizePtr

3 Check connection acceptance and

6 CanTp shall verify the sequence

PduR\_CanTpRxIndication (

5

74 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

4 CanTp activates a task for sending an

2 PduR\_CanTpStartOfReception(

operation should be as short as possible.

1 CanTp\_RxIndication (

5 CanTp\_RxIndication (

7 PduR\_CanTpCopyRxData(

<span id="page-73-0"></span>**9.5.3 Transition description**

Interface.

4

75 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

8 When flow control needs to be sent,

Transition Name Description

AUTOSAR CP R23-11

the CanTp cyclical task should call the CAN Interface by using CanIf\_Transmit and wait confirmation from the CAN

Flow control can be either ContinueTo Send or Wait, depending on the available buffer in the upper layer.

<span id="page-75-0"></span>**10 Configuration specification**

CAN Transport Layer.

*[\(SRS\\_BSW\\_00159\)](#page-20-14)*

SWS\_BSWGeneral.

<span id="page-75-3"></span>**10.2.1 CanTp**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-75-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-75-2) specifies the structure (containers) and the parameters of the module

<span id="page-75-4"></span>**[SWS\_CanTp\_00146]** dThe listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool should extract all information to configure the CAN Transport Protocol.c

<span id="page-75-5"></span>**[SWS\_CanTp\_00147]** dThe consistency of the configuration must be checked by the

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-75-7"></span>**[SWS\_CanTp\_00328]** dThe same NPdu may be referenced by more than one NSdu (RxNSdu or TxNSdu, via CanTpRxNPdu, CanTpTxFcNPdu, CanTpTxNPdu or CanTp

76 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

configuration tool at configuration time.c*[\(SRS\\_BSW\\_00167\)](#page-20-15)*

<span id="page-75-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapters [7](#page-22-0) and [8.](#page-49-0)

**SWS Item [ECUC\_CanTp\_00306]**

<span id="page-75-6"></span>**Module Name** CanTp

**Post-Build Variant Support** true

RxFcNPdu) independent of the used addressing format.c*()*

**Description** Configuration of the CanTp (CAN Transport Protocol) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

<span id="page-75-1"></span>**10.1 How to read this chapter**

Chapter [10.3](#page-105-1) specifies published information of the module CAN Transport Layer.

intend to leave Chapter [10.1](#page-75-1) in the specification to guarantee comprehension.

containers of the AUTOSAR CanTp module.

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

can be extended by vendor-specific error references.

**Included Containers**

<span id="page-76-0"></span>**10.2.2 CanTpConfig**

**Configuration Parameters**

**SWS Item [ECUC\_CanTp\_00290]**

**SWS Item [ECUC\_CanTp\_00240] Parameter Name** CanTpMainFunctionPeriod

**Container Name** CanTpConfig **Parent Container** [CanTp](#page-75-6)

**Parent Container** [CanTpConfig](#page-76-2)

**Container Name Multiplicity Scope / Dependency**

[CanTpConfig](#page-76-2) 1 This container contains the configuration parameters and sub

[CanTpDemEventParameterRefs](#page-81-1) 0..1 Container for the references to DemEventParameter elements

[CanTpGeneral](#page-77-1) 1 This container contains the general configuration parameters of

**Figure 10.1: Configuration overview**

**Description** This container contains the configuration parameters and sub containers of the

**Description** Allow to configure the time for the MainFunction (as float in seconds). The CanTpMain

<span id="page-76-1"></span>5

77 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

FunctionPeriod should be assigned a value which is optimal regarding all of the timers configured for CanTp in TX and RX data transfer i.e. the differences from the configured timing should be as small as possible. Please note: This period shall be the same as call cycle time of the periodic task were CanTp Main function is called.

<span id="page-76-2"></span>AUTOSAR CanTp module.

the CanTp module.

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Maximum number of channels. This parameter is needed only in case of post-build

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-77-1"></span>**Post-build time** –

[CanTpChannel](#page-86-1) 1..\* This container contains the configuration parameters of the Can Tp channel.

**Description** This container contains the general configuration parameters of the CanTp module.

78 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

loadable implementation using static memory allocation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanTpConfig](#page-76-2)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00278]**

**Container Name** CanTpGeneral **Parent Container** [CanTp](#page-75-6)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

<span id="page-77-0"></span>**10.2.3 CanTpGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_CanTp\_00304] Parameter Name** CanTpMaxChannelCnt

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Type** EcucFloatParamDef

**SWS Item [ECUC\_CanTp\_00299] Parameter Name** CanTpChangeParameterApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTp\_00239] Parameter Name** CanTpDevErrorDetect **Parent Container** [CanTpGeneral](#page-77-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTp\_00302] Parameter Name** CanTpDynIdSupport **Parent Container** [CanTpGeneral](#page-77-1)

**Type** EcucBooleanParamDef

<span id="page-78-0"></span>this Module.

**Description** This parameter, if set to true, enables the CanTp\_ChangeParameterRequest Api for

**Link time** –

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

79 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Description** Enable support for dynamic ID handling via N-PDU MetaData.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X All Variants

**Parent Container** [CanTpGeneral](#page-77-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00305]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTp\_00303]**

**Type** EcucBooleanParamDef

**Parameter Name** CanTpGenericConnectionSupport

**Parent Container** [CanTpGeneral](#page-77-1)

**Multiplicity** 0..1

**Default value** true

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-77-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00298] Parameter Name** CanTpPaddingByte **Parent Container** [CanTpGeneral](#page-77-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** CanTpFlexibleDataRateSupport

**Description** Enable support for CAN FD frames.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Enable support for the handling of generic connections using N-SDUs with MetaData.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

80 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

Requires CanTpDynIdSupport.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Used for the initialization of unused bytes with a certain value

<span id="page-79-0"></span>dependency: Requires CanTpDynIdSupport.

**SWS Item [ECUC\_CanTp\_00300] Parameter Name** CanTpReadParameterApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTp\_00283] Parameter Name** CanTpVersionInfoApi **Parent Container** [CanTpGeneral](#page-77-1)

**Type** EcucBooleanParamDef

parameter.

**Description** This parameter, if set to true, enables the CanTp\_ReadParameterApi for this module.

**Link time** –

**Post-build time** –

**Description** The function CanTp\_GetVersionInfo is configurable (On/Off) by this configuration

**Link time** –

**Post-build time** –

81 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** [CanTpGeneral](#page-77-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Figure 10.2: CanTpGeneral configuration overview**

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

5

82 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-81-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

Dem\_SetEventStatus in case CANTP\_E\_CANTPNAR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

<span id="page-81-0"></span>**10.2.4 CanTpDemEventParameterRefs**

**SWS Item [ECUC\_CanTp\_00307]**

**SWS Item [ECUC\_CanTp\_00309]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Parameter Name** CANTP\_E\_CANTPNAR\_TIMEOUT\_OCCURRED

symbolic value.

**Parent Container** [CanTp](#page-75-6)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** CanTpDemEventParameterRefs

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

83 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Dem\_SetEventStatus in case CANTP\_E\_CANTPNAS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

Dem\_SetEventStatus in case CANTP\_E\_CANTPNBR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** CANTP\_E\_CANTPNAS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** CANTP\_E\_CANTPNBR\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00311]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00308]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00310]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**SWS Item [ECUC\_CanTp\_00312]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00313]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Parameter Name** CANTP\_E\_CANTPNBS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** CANTP\_E\_CANTPNCR\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** CANTP\_E\_CANTPNCS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

5

84 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Dem\_SetEventStatus in case CANTP\_E\_CANTPNBS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

Dem\_SetEventStatus in case CANTP\_E\_CANTPNCR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

Dem\_SetEventStatus in case CANTP\_E\_CANTPNCS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

Parameter's DemEventId symbolic value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

85 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Parameter Name** CANTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00316]**

**Parameter Name** CANTP\_E\_FC\_OVERFLOW\_RECEIVED

value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00315]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Dem\_SetEventStatus in case CANTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_ DETECTED error occurs. The EventId is taken from the referenced DemEvent

Dem\_SetEventStatus in case CANTP\_E\_FC\_OVERFLOW\_RECEIVED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic

**SWS Item [ECUC\_CanTp\_00317]**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_CanTp\_00314]**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [CanTpDemEventParameterRefs](#page-81-1)

**Parameter Name** CANTP\_E\_FC\_OVERFLOW\_TRANSMITTED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** A Reference to DemEventParameter element which shall be invoked using the API

Parameter's DemEventId symbolic value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

86 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Parameter Name** CANTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED

**Type** Symbolic name reference to DemEventParameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Dem\_SetEventStatus in case CANTP\_E\_FC\_OVERFLOW\_TRANSMITTED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

Dem\_SetEventStatus in case CANTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_ RECEIVED error occurs. The EventId is taken from the referenced DemEvent

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+destination

+destination

+destination

+destination

+destination

+destination

<span id="page-86-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

+destination

(from Dem)

N-SDU that the CanTp module receives via the CanTpChannel. This N-SDU produces meta data items of type SOURCE\_ ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_

N-SDU that the CanTp module transmits via the CanTpChannel. This N-SDU consumes meta data items of type SOURCE\_ ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_

CanTpDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

<span id="page-86-0"></span>**10.2.5 CanTpChannel**

**SWS Item [ECUC\_CanTp\_00288]**

**Container Name Multiplicity Scope / Dependency**

**Container Name** CanTpChannel **Parent Container** [CanTpConfig](#page-76-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

CANTP\_E\_CANTPNAS\_TIMEOUT\_OCCURRED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CANTP\_E\_CANTPNAR\_TIMEOUT\_OCCURRED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CANTP\_E\_CANTPNBS\_TIMEOUT\_OCCURRED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CANTP\_E\_CANTPNBR\_TIMEOUT\_OCCURRED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CANTP\_E\_CANTPNCS\_TIMEOUT\_OCCURRED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CANTP\_E\_CANTPNCR\_TIMEOUT\_OCCURRED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CANTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CANTP\_E\_FC\_OVERFLOW\_RECEIVED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true CANTP\_E\_FC\_OVERFLOW\_TRANSMITTED: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

**Figure 10.3: CanTpDemEventParameterRefs configuration overview**

**Description** This container contains the configuration parameters of the CanTp channel.

**Link time** –

[CanTpRxNSdu](#page-87-1) 0..\* The following parameters needs to be configured for each CAN

[CanTpTxNSdu](#page-96-1) 0..\* The following parameters needs to be configured for each CAN

87 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

EXTENSION\_8.

EXTENSION\_8.

CANTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED: EcucReferenceDef

+reference +destination

**Figure 10.4: CanTpChannel configuration overview**

**Description** The following parameters needs to be configured for each CAN N-SDU that the CanTp

**Link time** –

**Description** Sets the number of N-PDUs the CanTp receiver allows the sender to send, before

5

88 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-87-1"></span>module receives via the CanTpChannel. This N-SDU produces meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

waiting for an authorization to continue transmission of the following N-PDUs.For

further details on this parameter value see ISO 15765-2 specification.

<span id="page-87-0"></span>**10.2.6 CanTpRxNSdu**

**SWS Item [ECUC\_CanTp\_00137]**

**SWS Item [ECUC\_CanTp\_00276]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTpBs **Parent Container** [CanTpRxNSdu](#page-87-1)

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true

**Container Name** CanTpRxNSdu **Parent Container** [CanTpChannel](#page-86-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

4

**Description** Value in seconds of the N\_Ar timeout. N\_Ar is the time for transmission of a CAN frame

(any N\_PDU) on the receiver side.

**Link time** –

**Link time** –

**Description** Value in seconds of the performance requirement for (N\_Br + N\_Ar). N\_Br is the

**Link time** –

5

89 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Link time** –

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

elapsed time between the receiving indication of a FF or CF or the transmit

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

confirmation of a FC, until the transmit request of the next FC.

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTpNar **Parent Container** [CanTpRxNSdu](#page-87-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTpNbr **Parent Container** [CanTpRxNSdu](#page-87-1)

**Multiplicity** 0..1

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTpNcr **Parent Container** [CanTpRxNSdu](#page-87-1)

**SWS Item [ECUC\_CanTp\_00279]**

**SWS Item [ECUC\_CanTp\_00245]**

**Type** EcucFloatParamDef

**SWS Item [ECUC\_CanTp\_00277]**

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4 **Description** Value in seconds of the N\_Cr timeout. N\_Cr is the time until reception of the next

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Definition of Enumeration values: CanTpStandard to use normal addressing format. CanTpExtended to use extended addressing format. CanTpMixed to use mixed 11 bit addressing format. CanTpNormalFixed to use normal fixed addressing format. CanTp

Consecutive Frame N\_PDU.

**Link time** –

**Link time** –

**Description** Declares which communication addressing mode is supported for this RxNSdu.

Mixed29Bit to use mixed 29 bit addressing format.

CANTP\_EXTENDED Extended addressing format CANTP\_MIXED Mixed 11 bit addressing format CANTP\_MIXED29BIT Mixed 29 bit addressing format CANTP\_NORMALFIXED Normal fixed addressing format

CANTP\_STANDARD Normal addressing format

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Unique identifier user by the upper layer to call CanTp\_CancelReceive, CanTp\_ ChangeParameter and CanTp\_ReadParameter.

5

90 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class Pre-compile time** X All Variants

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu](#page-87-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00301] Parameter Name** CanTpRxNSduId **Parent Container** [CanTpRxNSdu](#page-87-1)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_CanTp\_00281] Parameter Name** CanTpRxAddressingFormat

**Type** EcucEnumerationParamDef

**Type** EcucFloatParamDef

<span id="page-90-0"></span>4

**Link time** – **Post-build time** –

**Description** Defines if the received frame uses padding or not. This parameter is restricted to 8

length is always >= 8 bytes in case of CAN 2.0)

CANTP\_ON Padding is used

**Link time** –

CanTpOn: The N-PDU received uses padding for SF, FC and the last CF. (N-PDU

CanTpOff: The N-PDU received does not use padding for SF, FC and the last CF. (N-PDU length is dynamic - any valid DLC value). Note: The mandatory mapping to the next higher valid DLC value for N-PDUs with a length > 8 bytes is not affected by this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CANTP\_PHYSICAL Physical request type

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

91 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

Definition of enumeration values:

withAuto = true

bytes N-PDUs.

parameter.

**Range** CANTP\_OFF Padding is not used

**Description** Declares the communication type of this Rx N-SDU.

**Range** CANTP\_FUNCTIONAL Functional request type

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu](#page-87-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00251] Parameter Name** CanTpRxWftMax **Parent Container** [CanTpRxNSdu](#page-87-1)

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00250] Parameter Name** CanTpRxTaType **Parent Container** [CanTpRxNSdu](#page-87-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00249] Parameter Name** CanTpRxPaddingActivation

**Type** EcucEnumerationParamDef

4 **Description** This parameter indicates how many Flow Control wait N-PDUs can be consecutively

protocol data unit.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** CanTpSTmin **Parent Container** [CanTpRxNSdu](#page-87-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**SWS Item [ECUC\_CanTp\_00241] Parameter Name** CanTpRxNSduRef **Parent Container** [CanTpRxNSdu](#page-87-1)

**Type** Reference to Pdu

**Description** Reference to a Pdu in the COM-Stack.

**SWS Item [ECUC\_CanTp\_00252]**

**Type** EcucFloatParamDef

**Type** EcucIntegerParamDef

could be waiting continuously.

**Link time** –

**Link time** –

**Description** Sets the duration of the minimum time the CanTp sender shall wait between the transmissions of two CF N-PDUs.

**Link time** –

**Link time** –

5

92 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

transmitted by the receiver. It is local to the node and is not transmitted inside the FC

CanTpRxWftMax is used to avoid sender nodes being potentially hooked-up in case of a temporarily reception inability on the part of the receiver nodes, whereby the sender

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

For further details on this parameter value see ISO 15765-2 specification.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_ MIXED29BIT. When DynIdSupport is enabled and Generic ConnectionSupport is not enabled, this container is also required

PDU. This N-PDU consumes a meta data item of type CAN\_

PDU. This N-PDU produces a meta data item of type CAN\_

for each TxNSdu with AddressingFormat CANTP\_ NORMALFIXED or CANTP\_MIXED29BIT.

TaType CANTP\_PHYSICAL and CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each TxNSdu with Addressing Format CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_

4

**Link time** –

[CanTpNAe](#page-105-2) 0..1 This container is required for each RxNSdu and TxNSdu with

[CanTpNTa](#page-103-1) 0..1 This container is required for each RxNSdu and TxNSdu with

[CanTpRxNPdu](#page-95-1) 1 Used for grouping of the ID of a PDU and the Reference to a

ID\_32. [CanTpTxFcNPdu](#page-94-1) 0..1 Used for grouping of the ID of a PDU and the Reference to a

ID\_32.

93 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[CanTpNSa](#page-104-1) 0..1 This container is required for each RxNSdu and TxNSdu with Rx

MIXED29BIT.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CanTpRxNPduId: EcucIntegerParamDef

CanTpTxFcNPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

CanTpTxFcNPduConfirmationPduId: EcucIntegerParamDef

> min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+subContainer

+reference

+parameter

CanTpNAe: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanTpRxNPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

CANTP\_OFF: EcucEnumerationLiteralDef

CANTP\_EXTENDED: EcucEnumerationLiteralDef

CANTP\_MIXED: EcucEnumerationLiteralDef

CANTP\_PHYSICAL: EcucEnumerationLiteralDef

+destination

CanTpRxNSduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

CANTP\_FUNCTIONAL: EcucEnumerationLiteralDef

CANTP\_STANDARD: EcucEnumerationLiteralDef

CANTP\_NORMALFIXED: EcucEnumerationLiteralDef

CANTP\_MIXED29BIT: EcucEnumerationLiteralDef

CANTP\_ON: EcucEnumerationLiteralDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

CanTpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CanTpChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> CanTpRxPaddingActivation: EcucEnumerationParamDef

**Figure 10.5: CanTpRxNSdu configuration overview (part 1)**

94 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

+parameter

CanTpRxTaType: EcucEnumerationParamDef

+reference

CanTpNTa: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+parameter

+parameter

CanTpNSa: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

CanTpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +reference

CanTpRxNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

CanTpRxAddressingFormat: EcucEnumerationParamDef

AUTOSAR CP R23-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

+destination

+destination

CanTpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

CanTpChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTpBs: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 255

CanTpSTmin: EcucFloatParamDef

CanTpRxWftMax: EcucIntegerParamDef

CanTpNar: EcucFloatParamDef

CanTpNbr: EcucFloatParamDef

CanTpRxNSduId: EcucIntegerParamDef +parameter

<span id="page-94-1"></span>+parameter

**Figure 10.6: CanTpRxNSdu configuration overview (part 2)**

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU produces a meta data item of type CAN\_ID\_32.

95 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1 CanTpNcr: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true

**SWS Item [ECUC\_CanTp\_00259] Container Name** CanTpTxFcNPdu **Parent Container** [CanTpRxNSdu](#page-87-1)

<span id="page-94-0"></span>**10.2.7 CanTpTxFcNPdu**

**Configuration Parameters**

**SWS Item [ECUC\_CanTp\_00287]**

**Parent Container** [CanTpTxFcNPdu](#page-94-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

<span id="page-95-0"></span>**10.2.8 CanTpRxNPdu**

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00260] Parameter Name** CanTpTxFcNPduRef **Parent Container** [CanTpTxFcNPdu](#page-94-1)

**Type** Reference to Pdu

**SWS Item [ECUC\_CanTp\_00256]**

**SWS Item [ECUC\_CanTp\_00258] Parameter Name** CanTpRxNPduId **Parent Container** [CanTpRxNPdu](#page-95-1)

**Container Name** CanTpRxNPdu **Parent Container** [CanTpRxNSdu](#page-87-1)

**Description** Reference to a Pdu in the COM-Stack.

**Parameter Name** CanTpTxFcNPduConfirmationPduId

to the CanIf module.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU consumes a meta data item of type CAN\_ID\_32.

<span id="page-95-1"></span>5

96 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Description** Handle Id to be used by the CanIf to confirm the transmission of the CanTpTxFcNPdu

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-96-1"></span>module transmits via the CanTpChannel. This N-SDU consumes meta data items of

type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Each RxNsdu identifier is linked to only one SF/FF/CF N-PDU identifier. Nevertheless, in the case of extended or mixed addressing format, the same N-PDU identifier can be used for several N-SDU identifiers. The distinction is made by the N\_TA or N\_AE value

**Description** The N-PDU identifier attached to the RxNsdu is identified by CanTpRxNSduId.

(first data byte of SF or FF frames).

**Link time** –

**Post-build time** –

**Link time** –

**Description** The following parameters needs to be configured for each CAN N-SDU that the CanTp

97 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Link time** –

EXTENSION\_8.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

<span id="page-96-0"></span>**10.2.9 CanTpTxNSdu**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00257] Parameter Name** CanTpRxNPduRef **Parent Container** [CanTpRxNPdu](#page-95-1)

**Type** Reference to Pdu

**SWS Item [ECUC\_CanTp\_00138]**

**Container Name** CanTpTxNSdu **Parent Container** [CanTpChannel](#page-86-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Description** Reference to a Pdu in the COM-Stack.

**SWS Item [ECUC\_CanTp\_00263]**

**Type** EcucFloatParamDef

**Description** Value in second of the N\_As timeout. N\_As is the time for transmission of a CAN frame (any N\_PDU) on the part of the sender.

**Link time** –

**Description** Value in seconds of the N\_Bs timeout. N\_Bs is the time of transmission until reception

of the next Flow Control N\_PDU.

**Link time** –

**Link time** –

**Description** Value in seconds of the performance requirements relating to N\_Cs. CanTpNcs is the

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

98 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

Frame N\_PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

time in which CanTp is allowed to request from PduR the Tx data of a Consecutive

**Parameter Name** CanTpNas **Parent Container** [CanTpTxNSdu](#page-96-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTpNbs **Parent Container** [CanTpTxNSdu](#page-96-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTpNcs **Parent Container** [CanTpTxNSdu](#page-96-1)

**Multiplicity** 0..1

**Range** ]0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_CanTp\_00265]**

**Type** EcucFloatParamDef

**SWS Item [ECUC\_CanTp\_00264]**

**Type** EcucFloatParamDef

4

**Link time** –

**Link time** –

**Post-build time** –

**Description** Declares which communication addressing format is supported for this TxNSdu.

Mixed29Bit to use mixed 29 bit addressing format.

CANTP\_EXTENDED Extended addressing format CANTP\_MIXED Mixed 11 bit addressing format CANTP\_MIXED29BIT Mixed 29 bit addressing format CANTP\_NORMALFIXED Normal fixed addressing format

CANTP\_STANDARD Normal addressing format

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Unique identifier to a structure that contains all useful information to process the

5

99 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

transmission of a TxNsdu.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CanTpTc **Parent Container** [CanTpTxNSdu](#page-96-1)

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-96-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00268] Parameter Name** CanTpTxNSduId **Parent Container** [CanTpTxNSdu](#page-96-1)

**Value Configuration Class**

**Range**

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00282]**

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_CanTp\_00262] Parameter Name** CanTpTxAddressingFormat

**Type** EcucEnumerationParamDef

**Description** Switch for enabling Transmit Cancellation.

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-98-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

Definition of Enumeration values: CanTpStandard to use normal addressing format. CanTpExtended to use extended addressing format. CanTpMixed to use mixed 11 bit addressing format. CanTpNormalFixed to use normal fixed addressing format. CanTp

4

**Link time** –

**Post-build time** –

**Description** Defines if the transmit frame use padding or not. This parameter is restricted to 8 byte

CANTP\_ON Padding is used

CanTpOn The transmit N-PDU uses padding for SF, FC and the last CF. (N-PDU length

CanTpOff The transmit N-PDU does not use padding for SF, CF and the last CF. (N-PDU length is dynamic - any valid DLC value). Note: The mandatory mapping to the next higher valid DLC value for N-PDUs with a length > 8 bytes is not affected by this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CANTP\_PHYSICAL Physical request type

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

100 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

Enumeration values: CanTpPhysical. Used for 1:1 communication. CanTpFunctional.

Definition of Enumeration values:

is always 8 bytes in case of CAN 2.0)

**Link time** –

<span id="page-99-0"></span>withAuto = true

N-PDUs.

parameter.

**Description** Declares the communication type of this TxNsdu.

Used for 1:n communication.

**Range** CANTP\_FUNCTIONAL Functional request type

**Range** CANTP\_OFF Padding is not used

**Pre-compile time** X All Variants

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-96-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00270] Parameter Name** CanTpTxTaType **Parent Container** [CanTpTxNSdu](#page-96-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_CanTp\_00269] Parameter Name** CanTpTxPaddingActivation

**Type** EcucEnumerationParamDef

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_ MIXED29BIT. When DynIdSupport is enabled and Generic ConnectionSupport is not enabled, this container is also required

PDU. This N-PDU consumes a meta data item of type CAN\_

PDU. This N-PDU produces a meta data item of type CAN\_

for each TxNSdu with AddressingFormat CANTP\_ NORMALFIXED or CANTP\_MIXED29BIT.

TaType CANTP\_PHYSICAL and CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each TxNSdu with Addressing Format CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_

**Link time** –

[CanTpNAe](#page-105-2) 0..1 This container is required for each RxNSdu and TxNSdu with

[CanTpNTa](#page-103-1) 0..1 This container is required for each RxNSdu and TxNSdu with

[CanTpRxFcNPdu](#page-102-1) 0..1 Used for grouping of the ID of a PDU and the Reference to a

ID\_32. [CanTpTxNPdu](#page-101-1) 1 Used for grouping of the ID of a PDU and the Reference to a

ID\_32.

101 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

[CanTpNSa](#page-104-1) 0..1 This container is required for each RxNSdu and TxNSdu with Rx

MIXED29BIT.

**SWS Item [ECUC\_CanTp\_00261] Parameter Name** CanTpTxNSduRef **Parent Container** [CanTpTxNSdu](#page-96-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Description** Reference to a Pdu in the COM-Stack.

**Container Name Multiplicity Scope / Dependency**

<span id="page-101-1"></span>**Figure 10.7: CanTpTxNSdu configuration overview**

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU produces a meta data item of type CAN\_ID\_32.

102 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-101-0"></span>**10.2.10 CanTpTxNPdu**

**Configuration Parameters**

**SWS Item [ECUC\_CanTp\_00274]**

**Container Name** CanTpTxNPdu **Parent Container** [CanTpTxNSdu](#page-96-1)

**SWS Item [ECUC\_CanTp\_00286]**

**Parent Container** [CanTpTxNPdu](#page-101-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00275] Parameter Name** CanTpTxNPduRef **Parent Container** [CanTpTxNPdu](#page-101-1)

**Type** Reference to Pdu

**SWS Item [ECUC\_CanTp\_00271] Container Name** CanTpRxFcNPdu **Parent Container** [CanTpTxNSdu](#page-96-1)

**SWS Item [ECUC\_CanTp\_00273] Parameter Name** CanTpRxFcNPduId **Parent Container** [CanTpRxFcNPdu](#page-102-1)

**Description** Reference to a Pdu in the COM-Stack.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-102-0"></span>**10.2.11 CanTpRxFcNPdu**

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Parameter Name** CanTpTxNPduConfirmationPduId

the CanIf module.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU consumes a meta data item of type CAN\_ID\_32.

<span id="page-102-1"></span>5

103 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Description** Handle Id to be used by the CanIf to confirm the transmission of the CanTpTxNPdu to

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4 **Description** N-PDU identifier attached to the FC N-PDU of this TxNsdu identified by CanTpTxNSdu

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-103-1"></span>CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_ MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each TxNSdu with AddressingFormat

Each TxNsdu identifier is linked to one Rx FC N-PDU identifier only. However, in the case of extended addressing format, the same FC N-PDU identifier can be used for several N-SDU identifiers. The distinction is made by means of the N\_TA value (first

Id.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

<span id="page-103-0"></span>**10.2.12 CanTpNTa**

**Configuration Parameters**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00272] Parameter Name** CanTpRxFcNPduRef **Parent Container** [CanTpRxFcNPdu](#page-102-1)

**Type** Reference to Pdu

**SWS Item [ECUC\_CanTp\_00139]**

**Parent Container** [CanTpRxNSdu,](#page-87-1) [CanTpTxNSdu](#page-96-1)

**Container Name** CanTpNTa

**Description** Reference to a Pdu in the COM-Stack.

data byte of FC frames).

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Description** This container is required for each RxNSdu and TxNSdu with AddressingFormat

CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

104 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**SWS Item [ECUC\_CanTp\_00255]**

**Type** EcucIntegerParamDef

**Description** This parameter contains the transport protocol target address value.

**Link time** –

**Post-build time** –

**Description** This container is required for each RxNSdu and TxNSdu with RxTaType CANTP\_

**Description** This parameter contains the transport protocol source address value.

**Link time** –

**Post-build time** –

105 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Pre-compile time** X All Variants

<span id="page-104-1"></span>PHYSICAL and CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

**Pre-compile time** X All Variants

**Parameter Name** CanTpNTa **Parent Container** [CanTpNTa](#page-103-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-104-0"></span>**10.2.13 CanTpNSa**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_CanTp\_00253]**

**SWS Item [ECUC\_CanTp\_00254]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTpNSa **Parent Container** [CanTpNSa](#page-104-1)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu,](#page-87-1) [CanTpTxNSdu](#page-96-1)

**Container Name** CanTpNSa

<span id="page-105-0"></span>**10.2.14 CanTpNAe**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_CanTp\_00284]**

**SWS Item [ECUC\_CanTp\_00285]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTpRxNSdu,](#page-87-1) [CanTpTxNSdu](#page-96-1)

**Description** This container is required for each RxNSdu and TxNSdu with AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

**Description** This parameter contains the transport protocol address extension value.

**Link time** –

**Post-build time** –

**Figure 10.8: CanTpNTa, CanTpNSa and CanTpNAe configuration overview**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

106 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

**Pre-compile time** X All Variants

<span id="page-105-2"></span>**Container Name** CanTpNAe

**Parameter Name** CanTpNAe **Parent Container** [CanTpNAe](#page-105-2)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-105-1"></span>**10.3 Published Information**

<span id="page-106-0"></span>**A Not applicable requirements**

*BSW\_00334)*

**[SWS\_CanTp\_NA\_00327]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_- BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_- BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_- BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_- BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_- BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_- BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00378, SRS\_- BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_-*

107 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer

<span id="page-107-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

[\[SWS\\_CanTp\\_00328\]](#page-75-7)

none

**AUTOSAR Release R23-11**

<span id="page-107-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-107-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-107-4"></span>**B.1.3 Deleted Specification Items in R23-11**

[CanTp\\_00368\]](#page-47-5) [\[SWS\\_CanTp\\_00369\]](#page-48-2) [\[SWS\\_CanTp\\_00370\]](#page-48-3)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-107-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_CanTp\\_00361\]](#page-45-4) [\[SWS\\_CanTp\\_00362\]](#page-45-5) [\[SWS\\_CanTp\\_00363\]](#page-46-3) [\[SWS\\_CanTp\\_-](#page-46-4) [00364\]](#page-46-4) [\[SWS\\_CanTp\\_00365\]](#page-46-5) [\[SWS\\_CanTp\\_00366\]](#page-47-3) [\[SWS\\_CanTp\\_00367\]](#page-47-4) [\[SWS\\_-](#page-47-5)

108 of 108 Document ID 14: AUTOSAR\_CP\_SWS\_CANTransportLayer