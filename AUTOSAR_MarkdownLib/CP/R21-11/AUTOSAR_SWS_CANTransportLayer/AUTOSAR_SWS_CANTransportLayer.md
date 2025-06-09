**Document Title** Specification of CAN Transport Layer

**Document Change History**

• Improve Error handling

• Improve Error sections

Final to published

• Added configuration diagrams

• Removed some limitations for

• Rollout of Runtime errors

• Harmonized API functions

CAN-FD clarification • Introduction of reliable Tx

Layers using MetaData

• Minor corrections

description

Confirmation

1 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

• Clarification of metadata provision • Extend data length for CAN-FD

• Parallel handling of CAN 2.0 and

• Clarification of addressing in Upper

• Changed Document Status from

• Clarifications

• Clarifications

• Clarifications

Half-duplex • Minor corrections

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 14

• File structure correction • FC\_OVFL clarification

Incorporation

• Minor corrections • Clarifications

Data rate

timers.

prototype.

• DET Renaming and Extension

• Revised padding behaviour. • Clarified relation between CanTp MainFunctionPeriod and other

• Revised CanTp\_RxIndication()

receive cancellation.

• Extended parameter CanTpTc for

• Replace NTFRSLT\_OK\NTFRSLT\_

<other> E\_OK\E\_NOT\_OK • Handling of unexpected arrival of

• Removed chapter(s) on change

• Error handling has been improved • PostBuild concept has been refined

• CanTp does not report production

• Change the BlockSize to be statically configurable instead a maximum

• Corrections and improvement in

• Clarifications in relation with buffer

• Updated table in Ch. 6 for half and

• Metamodel structure changed • Harmonization with the new buffer

N-PDU table clarification

• Introduction of HDV support • Clarifications of buffer handling

• Editorial changes

documentation

errors anymore

errors description; • API services correction;

full duplex support

concept

value

handling

2 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

• Introduced support for CAN Flexible

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2011-04-15 4.0.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

• Added Mixed Addressing Mode • CanTp supports Full Duplex Mode

• Added possibility to change CanTp

• Addition of transmit cancellation

• Restriction on mapping of N-Pdu

• Small layout adaptations made

• Clarification and correction of error

production\development error and

• Addition of SWS\_CanTp\_00166 and SWS\_CanTp\_00167 to avoid

blocking situation in case of no buffer

• DataLength check only for too small

• New buffering concept

• Legal disclaimer revised

DLC (CanTp220)

(SWS\_CanTp\_00248) • Document meta information

• "Advice for users" revised • "Revision Information" added

management: list of

behavior in case of error

provided by upper layer

• Add header files inclusions

configuration chapter • Legal disclaimer revised

Det\_ReportError

Template.

• Initial Release

3 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

• Remove of CanTpRxWftMax of container CanTpTxNSdu

• 1 parameter added for the call of

• Addition of CanTpNSa container in

• Document structure adapted to common Release 2.0 SWS

parameters

feature

extended

2009-12-18 4.0.1

2007-12-21 3.0.1

2007-07-24 2.1.16

2007-01-24 2.1.15

2006-11-28 2.1

2005-05-31 1.0

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-12-0) 13

[4 Constraints and assumptions](#page-13-1) 14

[5 Dependencies to other modules](#page-13-4) 14

[6 Requirements Tracing](#page-17-3) 18

[7 Functional specification](#page-21-0) 22

5 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[7.1 Services provided to upper layer](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [7.1.1 Initialization and shutdown](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.1.2 Transmit request](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.3 Transmit cancellation](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [7.2 Services provided to the lower layer](#page-24-2) . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Transmit confirmation](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2 Reception indication](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3 Internal behavior](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.1 N-SDU Reception](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.3.2 N-SDU Transmission](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3 Buffer strategy](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3.4 Protocol parameter setting services](#page-35-0) . . . . . . . . . . . . . . 36 [7.3.5 Tx and Rx data flow](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.3.6 Relationship between CAN NSduId and CAN LSduId](#page-36-0) . . . . 37 [7.3.7 Concurrent connection](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38

[3.1 Input documents & related standards and norms](#page-12-1) . . . . . . . . . . . . 13 [3.2 Related specification](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[4.1 Limitations](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability in automotive domain](#page-13-3) . . . . . . . . . . . . . . . . . . . . . 14

[5.1 AUTOSAR architecture basic concepts](#page-13-5) . . . . . . . . . . . . . . . . . . 14 [5.1.1 CAN Transport Layer connection\(s\)](#page-13-6) . . . . . . . . . . . . . . 14 [5.1.2 CAN Transport Layer interactions](#page-14-0) . . . . . . . . . . . . . . . 15 [5.1.3 Processing mode](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.4 Data consistency](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.5 Static configuration](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [5.1.6 PDU Router services](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [5.1.7 CAN Interface services](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [5.2 File structure](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.1 Code file structure](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2.2 Header file structure](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2.3 Version check](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2.4 Design Rules](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Table of Contents**

[7.3.8 N-PDU padding](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.3.9 Handling of unexpected N-PDU arrival](#page-41-0) . . . . . . . . . . . . . 42 [7.4 Error Classification](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.4.1 Development Errors](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.4.2 Runtime Errors](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.3 Transient Faults](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.4 Production Errors](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.4.5 Extended Production Errors](#page-44-2) . . . . . . . . . . . . . . . . . . . 45

[8 API specification](#page-44-3) 45

[9 Sequence diagrams](#page-56-1) 57

6 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[9.1 SF N-SDU received and no buffer available.](#page-57-0) . . . . . . . . . . . . . . . 58 [9.1.1 Assumptions](#page-57-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [9.1.2 Sequence diagram](#page-57-2) . . . . . . . . . . . . . . . . . . . . . . . . 58 [9.1.3 Transition description](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . 59 [9.2 Successful SF N-PDU reception](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . 59 [9.2.1 Assumptions](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [9.2.2 Sequence diagram](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . 60 [9.2.3 Transition description](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . 61 [9.3 Transmit request of SF N-SDU](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . 61 [9.3.1 Assumptions](#page-60-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [9.3.2 Sequence diagram](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . 62 [9.3.3 Transition description](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . 62 [9.4 Transmit request of larger N-SDU](#page-63-0) . . . . . . . . . . . . . . . . . . . . . 64 [9.4.1 Assumptions](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.4.2 Sequence diagram](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . 64 [9.4.3 Transition description](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . 65

[8.1 Imported types](#page-44-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.2 Type definitions](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.2.1 CanTp\\_ConfigType](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3 Function definitions](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.1 CanTp\\_Init](#page-45-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.3.2 CanTp\\_ GetVersionInfo](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [8.3.3 CanTp\\_Shutdown](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.4 CanTp\\_Transmit](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.3.5 CanTp\\_CancelTransmit](#page-49-0) . . . . . . . . . . . . . . . . . . . . . 50 [8.3.6 CanTp\\_CancelReceive](#page-50-0) . . . . . . . . . . . . . . . . . . . . . 51 [8.3.7 CanTp\\_ChangeParameter](#page-51-0) . . . . . . . . . . . . . . . . . . . 52 [8.3.8 CanTp\\_ReadParameter](#page-52-0) . . . . . . . . . . . . . . . . . . . . . 53 [8.3.9 Main Function](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.4 Callback notifications](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.4.1 CanTp\\_RxIndication](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.4.2 CanTp\\_TxConfirmation](#page-54-1) . . . . . . . . . . . . . . . . . . . . . 55 [8.5 Expected interfaces](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.5.1 Mandatory Interfaces](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . 56 [8.5.2 Optional Interfaces](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . 57

[9.5 Large N-SDU Reception](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.5.1 Assumptions](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [9.5.2 Sequence diagram](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . 67 [9.5.3 Transition description](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . 68

[10 Configuration specification](#page-68-0) 69

[A Not applicable requirements](#page-95-1) 96

7 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[10.1 How to read this chapter](#page-68-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2 Containers and configuration parameters](#page-68-2) . . . . . . . . . . . . . . . . . 69 [10.2.1 CanTp](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.2 CanTpConfig](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.3 CanTpGeneral](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [10.2.4 CanTpChannel](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2.5 CanTpRxNSdu](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.2.6 CanTpTxFcNPdu](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . 83 [10.2.7 CanTpRxNPdu](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [10.2.8 CanTpTxNSdu](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [10.2.9 CanTpTxNPdu](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.10 CanTpRxFcNPdu](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.11 CanTpNTa](#page-92-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93 [10.2.12 CanTpNSa](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.13 CanTpNAe](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [10.3 Published Information](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96

<span id="page-7-0"></span>**1 Introduction and functional overview**

Basic Software module CAN Transport Layer (CanTp).

when there is no rate conversion.

PduR.

This specification defines the functionality, API and the configuration of the AUTOSAR

CanTp is the module between the PDU Router and the CAN Interface module (see Figure [1.1\)](#page-8-0). The main purpose of the CAN TP module is to segment and reassemble

The PDU Router deploys AUTOSAR COM and DCM I-PDUs onto different communication protocols. The routing through a network system type (e.g. CAN, LIN and Flex Ray) depends on the I-PDU identifier. The PDU Router also determines if a transport protocol has to be used or not. Lastly, this module carries out gateway functionality,

CAN Interface (CanIf) provides equal mechanisms to access a CAN bus channel regardless of its location (µC internal/external). From the location of CAN controllers (on chip / onboard), it extracts the ECU hardware layout and the number of CAN drivers. Because CanTp only handles transport protocol frames (i.e. SF, FF, CF and FC PDUs), depending on the N-PDU ID, the CAN Interface has to forward an I-PDU to CanTp or

8 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

CAN I-PDUs longer than 8 bytes or longer than 64 bytes in case of CAN FD.

<span id="page-8-0"></span>**Figure 1.1: AUTOSAR Communication Stack**

9 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

According to AUTOSAR basic software architecture, CanTp provides services for:

• Segmentation of data in transmit direction

• Reassembling of data in receive direction

• Detection of errors in segmentation sessions

• Control of data flow

• Transmit cancellation

• Receive cancellation

It is an AUTOSAR decision to base basic software module specifications on existing standards, thus this AUTOSAR CAN Transport Layer specification is based on the international standard ISO 15765, which is the most used standard in the automotive

ISO 15765 (containing four sections) describes two applicable CAN Transport Layer specifications: ISO 15765-2 for OEM enhanced diagnostics [\[1\]](#page-12-2) and ISO 15765-4 for OBD diagnostics [\[2\]](#page-12-3). Concerning the transport layer, ISO 15765-4 (the section of ISO 15765 which also covers the data link layer and physical layer) is in accordance with ISO 15765-2 with some restrictions/additions. In order that there is no incompatibility problem between ISO 15765-2 and ISO 15765-4, differences will be solved by the CAN

Although CAN transport protocol is mainly used for vehicle diagnostic systems, it has also been developed to deal with requirements from other CAN based systems requir-

The glossary below includes acronyms and abbreviations relevant to the CAN Trans-

L- Relative to the CAN Interface module which is equivalent to the **L**ogical Link Control (the upper part of the Data Link Layer - the lower part is called Media Access Control)

All acronyms and abbreviations, which are specific to the CAN Transport Layer and are therefore not contained in the AUTOSAR glossary, are described in the following:

CAN L-SDU This is the SDU of the CAN Interface module. It is similar to CAN N-PDU but from the CAN

CAN LSduId to refer to a CAN L-SDU Info Structure.

CAN LSduId This is the unique identifier of a SDU within the CAN Interface. It is used for referencing L-SDU's

CAN N-PDU This is the PDU of the CAN Transport Layer. It contains a unique identifier, data length and data (protocol control information plus the whole N-SDU or a part of it). CAN N-SDU This is the SDU of the CAN Transport Layer. In the AUTOSAR architecture, it is a set of data

5

10 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

Consequently, in order to interact with the CAN Interface through its API, an upper layer uses

This is a CAN Transport Layer internal constant structure that contains specific CAN Transport Layer information to process transmission, reception, segmentation and reassembly of the

N- Relative to the CAN Transport Layer which is equivalent to the OSI **N**etwork Layer.

port Layer module that are not included in the [\[3,](#page-12-4) AUTOSAR glossary].

domain.

Transport Layer configuration.

ing a transport layer protocol.

*Prefix: Description:*

*Acronym: Description:*

CAN N-SDU Info Structure

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

The prefix notation used in this document, is as follows:

Interface module point of view.

coming from the PDU Router.

related CAN N-SDU.

routing properties.

I- Relative to AUTOSAR COM **I**nteraction Layer

4

CAN NSduId Unique SDU identifier within the CAN Transport Layer. It is used to reference N-SDU's routing

PDU In layered systems, it refers to a data unit that is specified in the protocol of a given layer. This

SDU In layered systems, this refers to a set of data that is sent by a user of the services of a given

contains user data of that layer (SDU) plus possible protocol control information.

NSduId to refer to a CAN N-SDU Info Structure.

PduInfoType This type refers to a structure used to store basic information to process the

corresponding length (in bytes).

Consequently, to interact with the CAN Transport Layer via its API, an upper layer uses CAN

Furthermore, the PDU of layer X is the SDU of its lower layer X-1 (i.e. (X)-PDU = (X-1)-SDU).

transmission\reception of a PDU (or a SDU), namely a pointer to its payload in RAM and the

layer, and is transmitted to a peer service user, whilst remaining semantically unchanged.

*Acronym: Description:*

*Abbreviation: Description:* BS Block Size

CanIf CAN Interface CanTp CAN Transport Layer CanTrcv CAN Transceiver module

CF See "CAN CF"

FC See "CAN FC" FF See "CAN FF"

Com AUTOSAR COM module

DEM Diagnostic Event Manager DET Default Error Tracer

FIM Function Inhibition Manager

Dcm Diagnostic Communication Manager module

DLC Data Length Code (part of CAN PDU that describes the SDU length)

Mtype Message Type (possible value: diagnostics, remote diagnostics)

N\_Br Time until transmission of the next flow control N-PDU (see ISO 15765-2 [\[1\]](#page-12-2)). N\_Bs Time until reception of the next flow control N-PDU (see ISO 15765-2 [\[1\]](#page-12-2)). N\_Cr Time until reception of the next consecutive frame N-PDU (see ISO 15765-2 [\[1\]](#page-12-2)). N\_Cs Time until transmission of the next consecutive frame N-PDU (see ISO 15765-2 [\[1\]](#page-12-2)).

function) in case of ExtendedAddressing.

N\_Ar Time for transmission of the CAN frame (any N-PDU) on the receiver side (see ISO 15765-2 [\[1\]](#page-12-2)). N\_As Time for transmission of the CAN frame (any N-PDU) on the sender side (see ISO 15765-2 [\[1\]](#page-12-2)).

N\_TA Network Target Address (see ISO 15765-2 [\[1\]](#page-12-2)). It might already contain the N\_TAtype(physical/

5

11 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

N\_AI Network Address Information (see ISO 15765-2).

N\_Data Data information of the transport layer

N\_PCI Protocol Control Information of the transport layer N\_SA Network Source Address (see ISO 15765-2 [\[1\]](#page-12-2)).

N\_TAtype Network Target Address type (see ISO 15765-2 [\[1\]](#page-12-2)).

Can CAN Driver module

CAN CF CAN Consecutive Frame N-PDU CAN FC CAN Flow Control N-PDU CAN FF CAN First Frame N-PDU CAN SF CAN Single Frame N-PDU

properties.

I-PDU This is the PDU of the AUTOSAR COM module.

4

The following table contains some of the concepts, which are useful in this work:

Default Error Tracer The Default Error Tracer is merely a support to SW development and integration and is not

implemented by the developer according to his specific needs.

Functional addressing In the transport layer, functional addressing refers to N-SDU, of which parameter N\_TAtype

addressing will only be supported for Single Frame communication.

external tester to one or more ECUs (1 to n communication).

remaining bytes of the CAN frame data field.

N\_Data are filed in the CAN frame data field.

contained in the production code. The API is defined, but the functionality can be chosen and

A unique CAN identifier is assigned to each combination of N\_SA and Mtype. A unique address is filed to each combination of N\_TA and N\_TAtype in the first data byte of the CAN frame data field. N\_PCI and N\_Data are filed in the remaining bytes of the CAN frame data field.

The Function Inhibition Manager (FIM) stands for the evaluation and assignment of events to the required actions for Software Components (e.g. inhibition of specific "monitoring functions"). The DEM informs and updates the Function Inhibition Manager (FIM) upon changes of the event status in order to stop or release functional entities according to assigned dependencies. An interface to the functional entities is defined and supported by the Mode Manager. The FIM is not

(which is an extension to the N\_TA parameter [\[1\]](#page-12-2) used to encode the communication model) has

This means the N-SDU is used in 1 to n communications. Thus with the CAN protocol, functional

In terms of application, functional addressing is used by the external (or internal) tester if it does not know the physical address of an ECU that should respond to a service request or if the functionality of the ECU is implemented as a distributed server over several ECUs. When functional addressing is used, the communication is a communication broadcast from the

Use cases are (for example) broadcasting messages, such as "ECUReset" or "Communication

A unique CAN identifier is assigned to each combination of N\_SA, N\_TA, N\_TAtype. N\_AE is placed in the first data byte of the CAN frame data field. N\_PCI and N\_Data are placed in the

The CAN Transport Layer should manage several transport protocol communication sessions at

A unique CAN identifier is assigned to each combination of N\_SA, N\_TA, N\_TAtype and Mtype.

OBD communication will always be performed as part of functional addressing.

5

12 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

The Diagnostic Event Manager is a standard AUTOSAR module which is available in the

production code and whose functionality is specified in the AUTOSAR project.

*Abbreviation: Description:* OBD On-Board Diagnostic PDU Protocol Data Unit PduR PDU Router SDU Service Data Unit FS Flow Status

CAN FD CAN flexible data rate CAN\_DL CAN frame data length

*Definitions: Description:*

Diagnostic Event Manager

format

Extended addressing

Function Inhibition Manager

Mixed addressing

Normal addressing

format

Multiple connection

format

TX\_DL Transmit data link layer data length RX\_DL Received data link layer data length SF\_DL SingleFrame data length in bytes

part of the DEM.

the value functional.

Control"

a time.

N\_PCI and

4

Physical addressing In the transport layer, physical addressing refers to N-SDU, of which parameter N\_TAtype (which

Single connection The CAN Transport Layer will only manage one transport protocol communication session at a

Connection channel The CAN Transport Layer is handling resources used by multiple connections in order to save

**Table 2.1: Concepts of CAN Transport Layer**

<span id="page-12-2"></span>[1] Road vehicles – Diagnostics on Controller Area Networks (CAN) – Part2: Network

<span id="page-12-3"></span>[2] Diagnostics on controller area network (CAN) – Part 4: Requirements for

13 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

Connection A transport protocol session, either is a transmission or a reception session on a N-SDU.

supported for all types of network layer messages.

is an extension of the N\_TA parameter [\[1\]](#page-12-2) used to encode the communication model) has the

In terms of application, physical addressing is used by the external (or internal) tester if it knows the physical address of an ECU that should respond to a service request. When physical addressing is used, a point to point communication takes place (1 to 1 communication).

Use cases are (for example) messages, such as "ReadDataByIdentifier" or "InputOutputControl

RAM. When a connection becames active, the channel that is used by this connection will be

This means the N-SDU is used in 1 to 1 communication, thus physical addressing will be

*Definitions: Description:*

value physical.

ByIdentifier"

unavailable for other connections.

<span id="page-12-1"></span>**3.1 Input documents & related standards and norms**

emission-related systems (Release 2005 01-04)

<span id="page-12-5"></span>[4] General Specification of Basic Software Modules

<span id="page-12-8"></span>[7] General Requirements on Basic Software Modules

time.

<span id="page-12-0"></span>**3 Related documentation**

layer services

AUTOSAR\_TR\_Glossary

<span id="page-12-6"></span>[5] Specification of PDU Router

<span id="page-12-7"></span>[6] Specification of CAN Interface

<span id="page-12-9"></span>[8] Requirements on CAN AUTOSAR\_SRS\_CAN

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SWS\_PDURouter

AUTOSAR\_SWS\_CANInterface

AUTOSAR\_SRS\_BSWGeneral

<span id="page-12-4"></span>[3] Glossary

<span id="page-13-0"></span>**3.2 Related specification**

<span id="page-13-1"></span>**4 Constraints and assumptions**

<span id="page-13-3"></span>**4.2 Applicability in automotive domain**

tion system is connected to the appropriate ECU.

<span id="page-13-4"></span>**5 Dependencies to other modules**

<span id="page-13-5"></span>**5.1 AUTOSAR architecture basic concepts**

<span id="page-13-6"></span>**5.1.1 CAN Transport Layer connection(s)**

Layer.

<span id="page-13-2"></span>**4.1 Limitations**

the following restriction:

CAN transport protocol specifics.

and a single upper PDU Router module.

AUTOSAR provides a General Specification on Basic Software modules (see [\[4\]](#page-12-5)), which is also valid for CAN Transport Layer. Thus, the specification SWS BSW General [\[4\]](#page-12-5) shall be considered as additional and required specification for CAN Transport

The AUTOSAR architecture defines communication system specific transport layers (CanTp, LinTp including LinIf, FlexRayTp). Thus the CAN Transport Layer only covers

The CAN Transport Layer has an interface to a single underlying CAN Interface Layer

According to the AUTOSAR release plan, this CAN Transport Layer specification has

The CAN Transport Layer can be used for all domains whenever the CAN communica-

This section sets out relations between the CanTp and other AUTOSAR basic software modules. It contains short descriptions of some AUTOSAR basic concepts, configuration information and services, which are required by the CanTp from other modules.

In the AUTOSAR architecture final release, transport protocol facilities will be used to transport both diagnostic (e.g. OBD and UDS protocols) and AUTOSAR COM I-PDUs.

14 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

• CAN Transport Layer runs only in an event triggered mode

Therefore, the CanTp module is able to deal with multiple connections simultaneously

The maximum number of simultaneous connections is statically configured. This configuration has an important impact on complexity and resource consumption (CPU, ROM and RAM) of the code generated, because resources (e.g. Rx and Tx state machines, variables used to work on N-PCI data and so on) have to be reserved for each

To allow the user to choose which I-PDUs could be received (or sent) simultaneously, each N-SDU identifier will be internally routed through a configured CanTp "connection channel". Since a "connection channel" is not accessible externally, all necessary information (see Chapter [10.2\)](#page-68-2) to transfer an N-SDU will be linked to the N-SDU identifier

Depending on the Meta Data configuration, an N-SDU acts either as a specific connection with defined N\_AI, or as a generic connection, where the N\_TA, N\_SA, and N\_ AE vary at runtime, while N\_TAtype, MType, and the addressing format are statically

The figure below shows the interactions between CanTp, PduR and CanIf modules.

The CanTp's upper interface offers the PduR module global access, to transmit and receive data. This access is achieved by CAN N-SDU identifier (CAN NSduId). CAN NSduId refers to a constant data structure which consists of attributes describing CAN N-SDU. Each CAN N-SDU specific data structure may contain attributes such as: type of N-SDU (Tx or Rx), its addressing format, L-SDU identifier of this message or other

**Figure 5.1: CAN Transport Layer interactions**

15 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

(e.g. "connection channel" number, timeouts, addressing format, and so on).

(i.e. multiple segmentation sessions in parallel).

<span id="page-14-0"></span>**5.1.2 CAN Transport Layer interactions**

attributes that are useful for implementation.

simultaneous access.

defined.

The AUTOSAR communication stack supports both polling and event triggering mode. Therefore, each communication layer can receive information from its lower layer and

In the case of the CAN Transport Layer, only the event triggering mode is supported.

To optimize the communication stack, AUTOSAR limits the CAN Transport Layer buffering capacity. Therefore, the CanTp copies N-SDU payload directly from the upper layer (DCM, COM or PDU Router - in the case of 1:1 TP routing) to the CAN driver and viceversa. Thus to guarantee data consistency, the upper layer will observe the following

• At transmission time, the N-SDU data payload will remain unchanged, from trans-

• At reception time, the N-SDU data access will be locked, from start of reception

At runtime the CAN Transport module must have all information required to manage transport connection. Therefore, the following properties should be statically config-

• Addressing format of each connection (normal, extended, mixed 11bit, normal fixed, or mixed 29 bit) and, depending on the addressing format, additionally:

The static addressing information may be omitted for generic connections that use

16 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

propagate information to its upper layer by different mechanisms.

mit request until transmit confirmation has been received

• Communication direction of each CAN N-SDU (Tx or Rx)

until the reception indication has been received.

<span id="page-15-0"></span>**5.1.3 Processing mode**

<span id="page-15-1"></span>**5.1.4 Data consistency**

<span id="page-15-2"></span>**5.1.5 Static configuration**

• Number of CAN N-SDU

**–** Normal: none

N-SDUs with MetaData.

**–** Extended: N\_TA

**–** Mixed 11 bit: N\_AE

**–** Normal fixed: N\_TA, N\_SA

**–** Mixed 29 bit: N\_TA, N\_SA, N\_AE

• Unique identifier of each CAN N-SDU

rules:

ured:

• Addressing format of each connection (normal, extended or mixed) and, in the case of extended addressing format, the N\_TA value or in case of mixed ad-

• Associated CAN L-SDU identifier of each CAN N-SDU identifier and if necessary (multiple frame segmentation session) the CAN L-SDU identifier used to transmit

The configuration of the CAN Transport Layer can be performed during compilation or

The CAN Transport Layer uses callback functions of the PDU Router to copy transmit data and to confirm transmission, to initiate reception, copy received data and to

For more information about these functions, refer to the PDU Router module specifica-

The CAN Transport Layer uses the following services of the CAN Interface to transmit

For more information about this function, refer to the CAN Interface module specifica-

For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral.

17 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

dressing format the N\_AE value.

• Classic CAN frames and CAN FD frames

the CAN FC N-PDU

post-build (See Chapter [10\)](#page-68-0).

<span id="page-16-0"></span>**5.1.6 PDU Router services**

indicate reception of a message:

• PduR\_CanTpRxIndication

• PduR\_CanTpCopyRxData

• PduR\_CanTpCopyTxData

<span id="page-16-1"></span>**5.1.7 CAN Interface services**

• CanIf\_Transmit

<span id="page-16-2"></span>**5.2 File structure**

<span id="page-16-3"></span>**5.2.1 Code file structure**

tion [\[5\]](#page-12-6).

tion [\[6\]](#page-12-7).

CAN N-PDUs:

• PduR\_CanTpTxConfirmation

• PduR\_CanTpStartOfReception

AUTOSAR specifies that an ECU can be created from modules provided as object

The decision to provide a module as object code or source code is based on a compromise between IP protection, test coverage, code efficiency and configurability at system generation time. Thus depending on the configurability requirements of the OEM, suppliers may deliver the CanTp module as object code, generated code or

**[SWS\_CanTp\_00267]** dVersion number macros can be used for checking and reading out the software version of a software module, during compile-time and run-time.c*()*

The following tables reference the requirements specified in [\[7\]](#page-12-8) and [\[8\]](#page-12-9) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

18 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00208\]](#page-45-4)

[\[SWS\\_CanTp\\_00146\]](#page-68-3)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

Basic Software shall support a tool based configuration

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

hardware in a separate initialization function

<span id="page-17-7"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-17-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-17-5"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR

<span id="page-17-6"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

For details refer to the chapters 7.1.4, 7.1.8, 7.1.9 in SWS\_BSWGeneral.

<span id="page-17-0"></span>**5.2.2 Header file structure**

source code.

<span id="page-17-1"></span>**5.2.3 Version check**

<span id="page-17-2"></span>**5.2.4 Design Rules**

<span id="page-17-3"></span>**6 Requirements Tracing**

code, source code (generated or not) and even mixed.

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00147\]](#page-68-4)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00010\]](#page-23-0)

[\[SWS\\_CanTp\\_00008\]](#page-42-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

**Requirement Description Satisfied by**

shall provide a hardware

Modules shall provide configuration rules and

by a function defined in a common API in the Basis-SW

constraints to enable plausibility

shall provide information about their dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

routines and functions that are running in interrupt context shall

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

19 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

Modules shall avoid the duplication of code

abstraction layer

<span id="page-18-6"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-18-2"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-18-5"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-18-4"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-18-12"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

convention

<span id="page-18-10"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-18-7"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-18-11"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-18-15"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-18-0"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-18-1"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-18-14"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-18-3"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-18-8"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

code, even mixed

link-time configuration

the meta data

be kept short

<span id="page-18-9"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-18-13"></span>**[SRS\_BSW\_00321]** The version numbers of

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00002\]](#page-44-5)

[\[SWS\\_CanTp\\_00208\]](#page-45-4)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00164\]](#page-53-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00161\]](#page-46-1)

**Requirement Description Satisfied by**

instances of BSW drivers shall

target and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

each AUTOSAR Basic Software

Module shall be named according the defined

report wake-up reasons

specifications shall specify which other configuration files from other modules they use at

least in the description

pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

be loaded after the code

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

20 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-19-12"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

<span id="page-19-0"></span>**[SRS\_BSW\_00353]** All integer type definitions of

header

void

<span id="page-19-1"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-19-13"></span>**[SRS\_BSW\_00361]** All mappings of not standardized

<span id="page-19-3"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

boolean type

<span id="page-19-11"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-19-14"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-19-6"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-19-7"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-19-8"></span>**[SRS\_BSW\_00398]** The link-time configuration is

before linking

<span id="page-19-9"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-19-10"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

<span id="page-19-4"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-19-5"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-19-2"></span>**[SRS\_BSW\_00406]** A static status variable denoting

module is called

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00208\]](#page-45-4)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00164\]](#page-53-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00327\]](#page-95-2)

[\[SWS\\_CanTp\\_00033\]](#page-22-2) [\[SWS\\_CanTp\\_00350\]](#page-26-0)

**Requirement Description Satisfied by**

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

configuration parameter is implemented as "const" it should be placed into a separate c-file

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

<span id="page-20-8"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_CanTp\\_00327\]](#page-95-2)

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

Layer shall be based on ISO 15765-2 and 15765-4

21 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-20-14"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-20-13"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-20-1"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-20-4"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-20-12"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-20-11"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

DEM

<span id="page-20-5"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

enter a wait state

order or sequence

<span id="page-20-2"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-20-6"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-20-7"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-20-9"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

BSW Scheduler

specifications

<span id="page-20-10"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-20-0"></span>**[SRS\_Can\_01065]** The AUTOSAR CAN Transport

<span id="page-20-3"></span>**[SRS\_BSW\_00419]** If a pre-compile time

single parameter

[\[SWS\\_CanTp\\_00096\]](#page-38-0) [\[SWS\\_CanTp\\_00120\]](#page-38-1) [\[SWS\\_CanTp\\_00121\]](#page-38-2) [\[SWS\\_CanTp\\_00122\]](#page-38-3) [\[SWS\\_CanTp\\_00123\]](#page-38-4) [\[SWS\\_CanTp\\_00124\]](#page-38-5)

[\[SWS\\_CanTp\\_00035\]](#page-36-1)

[\[SWS\\_CanTp\\_00035\]](#page-36-1)

[\[SWS\\_CanTp\\_00035\]](#page-36-1) [\[SWS\\_CanTp\\_00231\]](#page-48-0) [\[SWS\\_CanTp\\_00232\]](#page-48-1)

[\[SWS\\_CanTp\\_00116\]](#page-39-1) [\[SWS\\_CanTp\\_00344\]](#page-39-2) [\[SWS\\_CanTp\\_00345\]](#page-39-3) [\[SWS\\_CanTp\\_00346\]](#page-39-4) [\[SWS\\_CanTp\\_00348\]](#page-40-0) [\[SWS\\_CanTp\\_00351\]](#page-40-1)

[\[SWS\\_CanTp\\_00231\]](#page-48-0) [\[SWS\\_CanTp\\_00232\]](#page-48-1)

[\[SWS\\_CanTp\\_00030\]](#page-23-1) [\[SWS\\_CanTp\\_00170\]](#page-22-3)

[\[SWS\\_CanTp\\_00031\]](#page-23-2)

[\[SWS\\_CanTp\\_00035\]](#page-36-1)

[\[SWS\\_CanTp\\_00086\]](#page-30-1)

[\[SWS\\_CanTp\\_00059\]](#page-39-5)

[\[SWS\\_CanTp\\_00354\]](#page-48-2)

**Requirement Description Satisfied by**

Layer shall be statically configurable to support either single or multiple connections in

identify each N-SDU with a

N-SDU identifier mapping

identify each N-PDU (also called L-SDU) with a unique identifier

be statically configured to pad

properties shall be statically

implement an interface for

Layer shall support the ISO 15765-2 addressing formats

be compliant with the CAN Interface module notifications

<span id="page-21-11"></span>**[SRS\_Can\_01082]** Error handling [\[SWS\\_CanTp\\_00057\]](#page-41-1)

Layer shall support classic CAN and CAN FD communication as specified by ISO 15765-2

This section provides a description of the CAN Transport Layer functionality. It explains the services provided to the upper and lower layers and the internal behavior of the

The CanTp module offers services for segmentation, transmission with flow control, and reassembly of messages. Its main purpose is to transmit and receive messages

22 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

services shall not be operational before initializing the module

unused bytes of PDU

an optimizing way

unique identifier.

<span id="page-21-8"></span>**[SRS\_Can\_01066]** The AUTOSAR CAN Transport

<span id="page-21-4"></span>**[SRS\_Can\_01068]** The CAN Transport Layer shall

<span id="page-21-5"></span>**[SRS\_Can\_01069]** CAN address information and

<span id="page-21-6"></span>**[SRS\_Can\_01071]** The CAN Transport Layer shall

<span id="page-21-9"></span>**[SRS\_Can\_01073]** The CAN Transport Layer shall

<span id="page-21-12"></span>**[SRS\_Can\_01074]** The Transport connection

<span id="page-21-2"></span>**[SRS\_Can\_01076]** The CAN Transport Layer

configured

initialization

<span id="page-21-1"></span>**[SRS\_Can\_01075]** The CAN Transport Layer shall

<span id="page-21-7"></span>**[SRS\_Can\_01078]** The AUTOSAR CAN Transport

<span id="page-21-3"></span>**[SRS\_Can\_01079]** The CAN Transport Layer shall

<span id="page-21-10"></span>**[SRS\_Can\_01086]** Data padding value of unused bytes

<span id="page-21-13"></span>**[SRS\_Can\_01163]** The AUTOSAR CAN Transport

<span id="page-21-0"></span>**7 Functional specification**

CAN Transport Layer.

that may or may not fit into a single CAN frame. Messages that do not fit into a single CAN frame are segmented into multiple parts, such that each can be transmitted in a

While reading this document, it is necessary to bear in mind, that this module will follow the recommendations ISO 15765-2 (OEM enhanced diagnostics [\[1\]](#page-12-2)) and should

<span id="page-22-2"></span>**[SWS\_CanTp\_00033]** dIf a recommendation of ISO 15765-2 is not explicitly excluded in the SWS, the CanTp module shall follow this recommendation.c*[\(SRS\\_Can\\_01065\)](#page-20-0)*

For further descriptions of SF, FF, CF and FC frames, network layer timing parameters, and further functionalities of CAN Transport Layer please refer to the ISO 15765-2

ISO 15765-4 is a particular case of ISO-15765-2. Therefore, the CAN Transport Layer will be configurable in order to be able to adapt the module to all ISO 15765-4 use cases (e.g. specific timing, padding configuration, addressing mode). See chapter [10,](#page-68-0)

The service interface of the CanTp module can be divided into the following main

**[SWS\_CanTp\_00027]** dThe CanTp module shall have two internal states, CANTP\_OFF

<span id="page-22-4"></span>**[SWS\_CanTp\_00168]** dThe CanTp module shall be in the CANTP\_OFF state after

**[SWS\_CanTp\_00169]** dIn the state CANTP\_OFF, the CanTp shall allow an update of

<span id="page-22-3"></span>**[SWS\_CanTp\_00170]** dThe CanTp module shall change to the internal state CANTP\_- ON when the CanTp has been successfully initialized with [CanTp\\_Init](#page-45-5)().c*[\(SRS\\_-](#page-21-1)*

**[SWS\_CanTp\_00238]** dThe CanTp module shall perform segmentation and reassem-

23 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

bly tasks only when the CanTp is in the CANTP\_ON state.c*()*

The following paragraphs describe the functionality of each services category.

be able to fulfill ISO 15765-4 (Requirements for emissions-related systems [\[2\]](#page-12-3)).

single CAN frame.

specification [\[1\]](#page-12-2).

categories:

and CANTP\_ON.c*()*

power up.c*()*

*[Can\\_01075\)](#page-21-1)*

Configuration specification, for details.

• Initialization and shutdown

<span id="page-22-1"></span>**7.1.1 Initialization and shutdown**

the postbuild configuration.c*()*

• Communication services

<span id="page-22-0"></span>**7.1 Services provided to upper layer**

<span id="page-23-1"></span>**[SWS\_CanTp\_00030]** dThe function [CanTp\\_Init](#page-45-5) shall initialize all global variables of the module and sets all transport protocol connections in a sub-state of CANTP\_ON, in which neither segmented transmission nor segmented reception are in progress (Rx thread in state CANTP\_RX\_WAIT and Tx thread in state CANTP\_TX\_WAIT).c*[\(SRS\\_-](#page-21-1)*

<span id="page-23-2"></span>**[SWS\_CanTp\_00031]** dIf development error detection for the CanTp module is enabled the CanTp module shall raise an error ([CanTp.CANTP\\_E\\_UNINIT](#page-43-1)) when the PDU Router or CAN Interface tries to use any function (except [CanTp\\_GetVersion-](#page-46-2)

**[SWS\_CanTp\_00111]** dIf called when the CanTp module is in the global state CANTP\_ON, the function [CanTp\\_Init](#page-45-5) shall return the module to state Idle (state =

**[SWS\_CanTp\_00273]** dThe CanTp module shall loose all current connections if

<span id="page-23-0"></span>**[SWS\_CanTp\_00010]** dThe function [CanTp\\_Shutdown](#page-47-2) shall stop the CanTp module

**Figure 7.1: CAN Transport Layer life cycle**

24 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[CanTp\\_Init](#page-45-5) is called when CanTp module is in the global state CANTP\_ON.c*()*

[Info](#page-46-2)) before the function [CanTp\\_Init](#page-45-5) has been called.c*[\(SRS\\_Can\\_01076\)](#page-21-2)*

CANTP\_ON, but neither transmission nor reception are in progress).c*()*

The following figure summarizes all of the above requirements:

*[Can\\_01075\)](#page-21-1)*

properly.c*[\(SRS\\_BSW\\_00336\)](#page-18-0)*

The transmit operation, [CanTp\\_Transmit](#page-48-3)(), will allow upper layers to ask for data transfer using CAN transport protocol facilities (segmentation, extended addressing

**[SWS\_CanTp\_00176]** dThe function [CanTp\\_Transmit](#page-48-3)() shall be asynchronous.c*()*

**[SWS\_CanTp\_00177]** dAfter the transmit request was accepted, the CanTp module shall notify its upper layer if the N-SDU transfer is fully processed (successfully or

The transmit cancellation feature allows the upper layer to cancel a transmission in

**Use case:** Cancel a diagnostic transmission due to the reception of another diagnostic

**[SWS\_CanTp\_00242]** dThis feature shall be (de)activated by static configuration (pa-

**[SWS\_CanTp\_00274]** dTransmit Cancellation is triggered by the call of [CanTp\\_Can-](#page-49-1)

**[SWS\_CanTp\_00243]** dAfter the call of the service [CanTp\\_CancelTransmit](#page-49-1)(), the

**Note:** The Api PduR\_CanTpTxConfirmation() shall be called after a transmit can-

Note that if a transfer is in progress, that will generate a time-out error on the receiver

According to the AUTOSAR specification of the communication stack, the CAN Transport Layer provides the following two callback functions to the Can interface: [CanTp\\_-](#page-55-2)

The CanIf module shall call the transmit confirmation function to notify the CAN Transport Layer that a CAN frame transmission, requested by the CanTp, has been per-

25 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-24-0"></span>**7.1.2 Transmit request**

<span id="page-24-1"></span>**7.1.3 Transmit cancellation**

protocol with higher priority.

transfer on this connection shall be aborted.c*()*

<span id="page-24-2"></span>**7.2 Services provided to the lower layer**

[TxConfirmation](#page-55-2)() and [CanTp\\_RxIndication](#page-54-2)().

<span id="page-24-3"></span>**7.2.1 Transmit confirmation**

cellation with value E\_NOT\_OK. (see also [\[SWS\\_CanTp\\_00255\]](#page-50-1))

rameter [CanTpTc](#page-86-0)).c*()*

[celTransmit](#page-49-1)().c*()*

format and so on).

not).c*()*

progress.

side.

formed successfully or not. The L-PDU identifier is associated with the call in order to

**[SWS\_CanTp\_00075]** dWhen the transmit confirmation is not received after a maximum time (equal to N\_As), the CanTp module shall abort the corresponding session. The N-PDU remains unavailable to other concurrent sessions until the TxConfirma-

**[SWS\_CanTp\_00076]** dFor confirmation calls, the CanTp module shall provide the

**[SWS\_CanTp\_00355]** dCanTp shall abort the corrensponding session, when

The CanIf module shall call the reception indication function to notify the CanTp module that a new CAN N-PDU frame (i.e. a transport protocol frame) has been received.

The reception indication can be performed in ISR context according to CanIf configu-

**[SWS\_CanTp\_00078]** dFor reception indication, the CanTp module shall provide

The internal operation of the CAN Transport Layer provides basic mechanisms in order to perform the main purpose of this module, which is to transfer messages in a single

The entire behavior of the CAN Transport Layer will be event triggered, so that CanTp can processes transfer of N-SDU (respectively L-SDU) coming from the PDU Router

**[SWS\_CanTp\_00079]** dWhen receiving an SF or an FF N-PDU, the CanTp module shall notify the upper layer (PDU Router) about this reception using the PduR\_CanTp-

**[SWS\_CanTp\_00329]** dCanTp shall provide the content of the FF/SF to PduR using

26 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Note:** The upper layer will reserve and lock a buffer for reception of the N-SDU.

the parameter TpSduInfoPtr of PduR\_CanTpStartOfReception().c*()*

[CanTp\\_TxConfirmation](#page-55-2)() is called with the result E\_NOT\_OK.c*()*

identify the corresponding transmission.

tion is received, successful or not.c*()*

function [CanTp\\_TxConfirmation](#page-55-2)().c*()*

<span id="page-25-0"></span>**7.2.2 Reception indication**

[CanTp\\_RxIndication](#page-54-2)().c*()*

<span id="page-25-1"></span>**7.3 Internal behavior**

CAN frame or in multiple CAN frames.

(respectively CAN Interface) directly.

StartOfReception function.c*()*

<span id="page-25-2"></span>**7.3.1 N-SDU Reception**

ration.

<span id="page-26-0"></span>**[SWS\_CanTp\_00350]** dThe received data link layer data length (RX\_DL) shall be derived from the first received payload length of the CAN frame/PDU (CAN\_DL) as follows:

eight.

value.

c*[\(SRS\\_Can\\_01065\)](#page-20-0)*

**Note:** ISO frame overview table:

depends on the addressing format:

c*()*

• Normal, Extended, Mixed 11 bit: none

• Normal fixed, Mixed 29 bit: N\_SA, N\_TA

• For CAN\_DL values less than or equal to eight bytes the RX\_DL value shall be

• For CAN\_DL values greater than eight bytes the RX\_DL value equals the CAN\_DL

**Figure 7.2: Summary of N\_PCI bytes**

**[SWS\_CanTp\_00330]** dWhen [CanTp\\_RxIndication](#page-54-2) is called for a SF or FF N-PDU with MetaData (indicating a generic connection), the CanTp module shall store the addressing information contained in the MetaData of the PDU and use this information for the initiation of the connection to the upper layer, for transmission of FC N-PDUs and for identification of CF N-PDUs. The addressing information in the MetaData

**[SWS\_CanTp\_00331]** dWhen calling PduR\_CanTpStartOfReception() for a generic connection (N-SDU with MetaData), the CanTp module shall forward the

27 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

extracted addressing information via the MetaData of the N-SDU. The addressing

**[SWS\_CanTp\_00332]** dWhen calling CanIf\_Transmit() for an FC on a generic connection (N-PDU with MetaData), the CanTp module shall provide the stored addressing information via the MetaData of the N-PDU. The addressing information in the

**[SWS\_CanTp\_00333]** dWhen [CanTp\\_RxIndication](#page-54-2) is called for a CF on a generic connection (N-PDU with MetaData), the CanTp module shall check the addressing information contained in the MetaData of the N-PDU against the stored values from

**[SWS\_CanTp\_00166]** dAt the reception of a FF or last CF of a block, the CanTp module shall start a time-out N\_Br before calling PduR\_CanTpStartOfReception or

**[SWS\_CanTp\_00080]** dThe available Rx buffer size is reported to the CanTp in the output pointer parameter of the PduR\_CanTpStartOfReception() service. The avail-

**Note:** If the upper layer cannot make a buffer available because of an error (e.g. in the gateway case it may indicate that the transport session to the destination network has been broken) or a resource limitation (e.g. N-SDU length exceeds the maximum buffer size of the upper layer), the PduR\_CanTpStartOfReception() function re-

**[SWS\_CanTp\_00081]** dAfter the reception of a First Frame or Single Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_E\_NOT\_OK to the Can Tp module, the CanTp module shall abort the reception of this N-SDU. No Flow Control

**[SWS\_CanTp\_00318]** dAfter the reception of a First Frame, if the function PduR\_- CanTpStartOfReception() returns BUFREQ\_E\_OVFL to the CanTp module, the Can

28 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

will be sent and PduR\_CanTpRxIndication() will not be called in this case.c*()*

able Rx buffer can be smaller than the expected N-SDU data length.c*()*

• Normal fixed, Mixed 29 bit: N\_SA (saved N\_TA), N\_TA (saved N\_SA)

information in the MetaData depends on the addressing format:

• Normal: none

c*()*

c*()*

the FF.c*()*

PduR\_CanTpCopyRxData.c*()*

• Extended: N\_TA

• Mixed 11 bit: N\_AE

• Normal fixed: N\_SA, N\_TA

• Mixed 29 bit: N\_SA, N\_TA, N\_AE

MetaData depends on the addressing format:

• Normal, Extended, Mixed 11 bit: none

turns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL.

Tp module shall send a Flow Control N-PDU with overflow status (FC(OVFLW)) and

**[SWS\_CanTp\_00353]** dAfter the reception of a Single Frame, if the function PduR\_- CanTpStartOfReception() returns BUFREQ\_E\_OVFL to the CanTp module, the Can

**[SWS\_CanTp\_00339]** dAfter the reception of a First Frame or Single Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_OK with a smaller available buffer size than needed for the already received data, the CanTp module shall abort the reception of the N-SDU and call PduR\_CanTpRxIndication() with the result E\_-

**[SWS\_CanTp\_00082]** dAfter the reception of a First Frame, if the function PduR\_- CanTpStartOfReception() returns BUFREQ\_OK with a smaller available buffer size

**[SWS\_CanTp\_00325]** dIf the function PduR\_CanTpCopyRxData() called after reception of the last Consecutive Frame of a block returns BUFREQ\_OK, but the remaining buffer is not sufficient for the reception of the next block, the CanTp module shall start

<span id="page-28-0"></span>**[SWS\_CanTp\_00222]** dWhile the timer N\_Br is active, the CanTp module shall call the service PduR\_CanTpCopyRxData() with a data length 0 (zero) and NULL\_PTR as

**Note:** ISO 15765-2 specification defines the following performance requirement: (N\_-

**[SWS\_CanTp\_00341]** dIf the N\_Br timer expires and the available buffer size is still not big enough, the CanTp module shall send a new FC(WAIT) to suspend the N-

**[SWS\_CanTp\_00223]** dThe CanTp module shall send a maximum of WFTmax consecutive FC(WAIT) N-PDU. If this number is reached, the CanTp module shall abort the reception of this N-SDU (the receiver did not send any FC N-PDU, so the N\_Bs timer expires on the sender side and then the transmission is aborted) and a receiving

**[SWS\_CanTp\_00311]** dIn case of N\_Ar timeout occurrence (no confirmation from CAN driver for any of the FC frame sent) the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication function PduR\_CanT-

**[SWS\_CanTp\_00224]** dWhen the Rx buffer is large enough for the next block (directly after the First Frame or the last Consecutive Frame of a block, or after repeated calls to PduR\_CanTpCopyRxData() according to [\[SWS\\_CanTp\\_00222\]](#page-28-0)), the CanTp module shall send a Flow Control N-PDU with ClearToSend status (FC(CTS)) and shall then

29 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

data buffer during each processing of the MainFunction.c*()*

than needed for the next block, the CanTp module shall start the timer N\_Br.c*()*

abort the N-SDU reception.c*()*

NOT\_OK.c*()*

the timer N\_Br.c*()*

Br + N\_Ar) < 0.9 \* N\_Bs timeout.

indication with E\_NOT\_OK occurs.c*()*

SDU reception and reload the N\_Br timer.c*()*

pRxIndication() with the result E\_NOT\_OK.c*()*

expect the reception of Consecutive Frame N-PDUs.c*()*

Tp module shall abort the N-SDU reception.c*()*

**[SWS\_CanTp\_00269]** dAfter reception of each Consecutive Frame the CanTp module shall call the PduR\_CanTpCopyRxData() function with a PduInfo pointer containing

The output pointer parameter provides CanTp with available Rx buffer size after data

**[SWS\_CanTp\_00312]** dThe CanTp module shall start a time-out N\_Cr at each indication of CF reception (except the last one in a block) and at each confirmation of a FC transmission that initiate a CF transmission on the sender side (FC with FS=CTS).c*()*

**[SWS\_CanTp\_00313]** dIn case of N\_Cr timeout occurrence the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication function

**[SWS\_CanTp\_00271]** dIf the PduR\_CanTpCopyRxData() returns BUFREQ\_E\_NOT\_- OK after reception of a Consecutive Frame in a block the CanTp shall abort the reception of N-SDU and notify the PduR module by calling the PduR\_CanTpRxIndica-

**[SWS\_CanTp\_00314]** dThe CanTp shall check the correctness of each SN received during a segmented reception. In case of wrong SN received the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication function

**[SWS\_CanTp\_00084]** dWhen the transport reception session is completed (successfully or not) the CanTp module shall call the upper layer notification service PduR\_-

**[SWS\_CanTp\_00277]** dWith regard to FF N-PDU reception, the content of the Flow Control N-PDU depends on the PduR\_CanTpStartOfReception() service result.c*()*

**[SWS\_CanTp\_00064]** dFurthermore, it should be noted that when receiving a FF N-PDU, the Flow Control shall only be sent after having the result of the PduR\_CanTp-

**[SWS\_CanTp\_00278]** dIt is important to note that FC N-PDU will only be sent after

**[SWS\_CanTp\_00067]** dThe CanTp shall use the same value for the BS and STmin parameters on each FC sent during a segmented reception. Different values of these

**[SWS\_CanTp\_00342]** dCanTp shall terminate the current reception connection when

30 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

every block, composed of a number BS (Block Size) of consecutive frames.c*()*

- 6 or 7 bytes or less in case of the last CF for CAN 2.0 frames

PduR\_CanTpRxIndication() with the result E\_NOT\_OK.c*()*

PduR\_CanTpRxIndication() with the result E\_NOT\_OK.c*()*

parameters can be used on different N-SDUs reception.c*()*

CanIf\_Transmit() returns E\_NOT\_OK when transmitting an FC.c*()*

- DLC-1 or DLC-2 bytes for CAN FD frames (see [\[SWS\\_CanTp\\_00351\]](#page-40-1)).

data buffer and data length:

**Note:** For details refer to Figure [7.3.](#page-32-1)

tion() with the result E\_NOT\_OK.c*()*

CanTpRxIndication().c*()*

StartOfReception() service.c*()*

have been copied.c*()*

As described in chapter [7.1.2,](#page-24-0) the upper layer asks for the transmission of a N-SDU by calling [CanTp\\_Transmit](#page-48-3)(). The parameters of [CanTp\\_Transmit](#page-48-3)() describe the

**[SWS\_CanTp\_00225]** dFor specific connections that do not use MetaData, the function [CanTp\\_Transmit](#page-48-3) shall only use the full SduLength information and shall not use the available N-SDU data buffer in order to prepare Single Frame or First Frame

**[SWS\_CanTp\_00334]** dWhen [CanTp\\_Transmit](#page-48-3) is called for an N-SDU with Meta-Data, the CanTp module shall store the addressing information contained in the MetaData of the N-SDU and use this information for transmission of SF, FF, and CF N-PDUs and for identification of FC N-PDUs. The addressing information in the

**[SWS\_CanTp\_00335]** dWhen calling CanIf\_Transmit() for an SF, FF, or CF of a generic connection (N-PDU with MetaData), the CanTp module shall provide the stored addressing information via MetaData of the N-PDU. The addressing informa-

**[SWS\_CanTp\_00336]** dWhen [CanTp\\_RxIndication](#page-54-2) is called for an FC on a generic connection (N-PDU with MetaData), the CanTp module shall check the addressing

**[SWS\_CanTp\_00167]** dAfter a transmission request from upper layer, the CanTp module shall start time-out N\_Cs before the call of PduR\_CanTpCopyTxData. If no data is available before the timer elapsed, the CanTp module shall abort the communication.c

<span id="page-30-1"></span>**[SWS\_CanTp\_00086]** dThe CanTp module shall call the PduR\_CanTpCopyTxData service for each segment that is sent (SF, FF and CF). The upper layer copy the trans-

31 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

information contained in the MetaData against the stored values.c*()*

mit data on the PduInfoType structure.c*[\(SRS\\_Can\\_01079\)](#page-21-3)*

<span id="page-30-0"></span>**7.3.2 N-SDU Transmission**

PCI.c*()*

c*()*

c*()*

*()*

• Normal: none

• Extended: N\_TA

• Mixed 11 bit: N\_AE

• Normal fixed: N\_SA, N\_TA

• Mixed 29 bit: N\_SA, N\_TA, N\_AE.

tion in the MetaData depends on the addressing format:

• Normal, Extended, Mixed 11 bit: none

• Normal fixed, Mixed 29 bit: N\_SA, N\_TA.

CAN NSduId and the full Tx N-SDU length to be sent .

MetaData depends on the addressing format:

**[SWS\_CanTp\_00272]** dThe API PduR\_CanTpCopyTxData() contains a parameter used for the recovery mechanism - 'retry'. Because ISO 15765-2 does not support such a mechanism, the CAN Transport Layer does not implement any kind of recovery.

If the upper layer cannot make Tx data available because of an error (e.g. in gateway case it may indicate that the transport session from the source network was termi-

**[SWS\_CanTp\_00087]** dIf PduR\_CanTpCopyTxData() returns BUFREQ\_E\_NOT\_OK, the CanTp module shall abort the transmit request and notify the upper layer of this failure by calling the callback function PduR\_CanTpTxConfirmation() with the re-

**Note:** If upper layer temporarily has no Tx buffer available, the PduR\_CanTpCopyTx-

**[SWS\_CanTp\_00184]** dIf the PduR\_CanTpCopyTxData() function returns BUFREQ\_- E\_BUSY, the CanTp module shall later (implementation specific) retry to copy the data.c

**Note:** If no data is available before the expiration of the N\_Cs timer (ISO 15765-2 specification defines the following performance requirement: (N\_Cs + N\_As) < 0.9\*

**[SWS\_CanTp\_00280]** dIf data is not available within N\_Cs timeout the CanTp module shall notify the upper layer of this failure by calling the callback function PduR\_CanTp-

**[SWS\_CanTp\_00089]** dWhen Tx data is available, the CanTp module shall resume

**[SWS\_CanTp\_00310]** dIn case of N\_As timeout occurrence (no confirmation from CAN driver) the CanTp module shall notify the upper layer by calling the callback func-

**[SWS\_CanTp\_00309]** dIf a FC frame is received with the FS set to OVFLW the Can Tp module shall abort the transmit request and notify the upper layer by calling the callback function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00317]** dIf a FC frame is received with an invalid FS the CanTp module shall abort the transmission of this message and notify the upper layer by calling the callback function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00315]** dThe CanTp module shall start a timeout observation for N\_Bs time at confirmation of the FF transmission, last CF of a block transmission and at each

**[SWS\_CanTp\_00316]** dIn case of N\_Bs timeout occurrence the CanTp module shall abort transmission of this message and notify the upper layer by calling the callback

32 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

N\_Cr timeout), the CanTp module shall abort this transmission session.

tion PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

indication of FC with FS=WT (i.e. time until reception of the next FC).c*()*

function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.c*()*

nated), the PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_NOT\_OK.

Thus, the parameter is always set to NULL pointer.c*()*

Data() function returns BUFREQ\_E\_BUSY.

TxConfirmation with the result E\_NOT\_OK.c*()*

the transmission of the N-SDU.c*()*

sult E\_NOT\_OK.c*()*

*()*

**[SWS\_CanTp\_00090]** dWhen the transport transmission session is successfully completed, the CanTp module shall call a notification service of the upper layer, PduR\_-

**[SWS\_CanTp\_00343]** dCanTp shall terminate the current transmission connection when CanIf\_Transmit() returns E\_NOT\_OK when transmitting an SF, FF, of CF.c

Because CanTp has no buffering capability, the N-SDU payload, which is to be transmitted, is not copied internally and the N-PDU received is not reassembled internally.

The CAN Transport Layer works directly on the memory area of the upper layers (e.g. PduR, DCM, or COM). To access these memory areas, the CAN Transport Layer uses

Thus, to guarantee data consistency, the upper layer should lock this memory area

When a transmit buffer is locked, the upper layer must not write data inside the buffer

When a receiving buffer is locked the CAN Transport Layer does not guarantee data consistency of the buffer. The upper layer should neither read nor write data in the

<span id="page-32-1"></span>**Figure 7.3: Tx and Rx Buffer locking**

It is assumed that upper layer module has locked the buffer when it returns a status BUFREQ\_OK to a PduR\_CanTpStartOfReception() call or when [CanTp\\_Trans](#page-48-3)[mit](#page-48-3)() returns E\_OK and shall keep the buffer locked until a confirmation or indication ( PduR\_CanTpTxConfirmation() or PduR\_CanTpRxIndication() call) occurs.

The following figure provides an example, to summarize the process of sending a

33 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

frame, with a length of 50 bytes utilizing CAN 2.0 frames.

the PduR\_CanTpCopyTxData() or PduR\_CanTpCopyRxData() functions.

CanTpTxConfirmation(), with the result E\_OK.c*()*

*()*

area.

buffer area.

<span id="page-32-0"></span>**7.3.3 Buffer strategy**

until an indication occurs.

**Figure 7.4: Example of transmit process**

2: The CanTp asks the PduR for the payload data; the CanTp send the First Frame;

3: The CanTp send the rest of payload data as sequences of Consecutive Frames; 6

The next figure is an example of an N-SDU receiving 49 bytes; the upper layer reports

34 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

1: The PduR asks for the transmission of 50 data bytes;

4: The CanTp confirms transmission of the payload data.

25 bytes as available Rx buffer.

or 7 payload data bytes are copied by the upper layer on each CF;

**Figure 7.5: Example of receiving process**

1: The CanIf notifies a new reception with [CanTp\\_RxIndication](#page-54-2)(). The CanTp for-

2: The PduR returns an available buffer size of 25 bytes, CanTp sends a FlowControl

3: The CanTp provides the data of each received frame to the PduR and monitors the remaining buffer size. After the second consecutive frame, the remaining buffer size is

4: The CanTp asks the PduR for the remaining buffer size by calling PduR\_CanTp-CopyRxData() with 0 as data length and NULL\_PTR as data, and sends a FlowControl Wait to the originator. This is done until sufficient buffer for the next block is available;

5: When the buffer size is finally sufficient for the next block, the CanTp will send a FlowControl CTS to the originator and continues the reception of the next Consecutive

35 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

wards this notification to the PduR;

not enough for the next block (two Consecutive Frames);

CTS to the originator;

Frames block;

6: After copying the last consecutive frame of the block, the remaining buffer is too low for the next block, so CanTp again sends wait frames and monitors the remaining

7: When the buffer for the last block is available, CanTp will continue the reception;

8: The CanTp informs the PduR of the end of reception by a call to PduR\_CanT-

**[SWS\_CanTp\_00091]** dThe CanTp module shall support optional primitives (proposed in ISO 15765-2 specification) for the dynamic setting of some transport protocol internal

The BS value is only a maximum value. For reasons of buffer length, the CAN Transport Layer can adapt the BS value within the limit of the configured maximum value.c*()*

The following figures show examples of an un-segmented message transmission and

**Figure 7.6: Example of single part message**

36 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

buffer size;

pRxIndication().

<span id="page-35-0"></span>**7.3.4 Protocol parameter setting services**

parameters (STmin and BS) by application.

<span id="page-35-1"></span>**7.3.5 Tx and Rx data flow**

a segmented one.

**Figure 7.7: Example of multiple parts message**

Flow control is used to adjust the sender to the capabilities of the receiver. The main usage of this transport protocol is peer-to-peer communication (i.e. 1 to 1 communica-

**[SWS\_CanTp\_00092]** dThe CanTp module shall provide 1 to n communication (i.e. functional addressing [\[1\]](#page-12-2)), in the form of functionality to SF N-PDUs (and only SF N-

The configuration tool shall check whether it is only SF N-PDUs that have been config-

**[SWS\_CanTp\_00093]** dIf a multiple segmented session occurs (on both receiver and sender side) with a handle whose communication type is functional, the CanTp module shall reject the request and report the runtime error code [CanTp.CANTP\\_E\\_IN-](#page-43-2)

This chapter describes the connection that exists between CAN NSduId and CAN LSdu Id, in order to make transmission and reception of transport protocol data units possi-

<span id="page-36-1"></span>**[SWS\_CanTp\_00035]** dA CAN NSduId shall only be linked to one CAN LSduId that is used to transmit SF, FF, FC and CF frames.c*[\(SRS\\_Can\\_01068,](#page-21-4) [SRS\\_Can\\_01069,](#page-21-5)*

**[SWS\_CanTp\_00281]** dHowever, if the message is configured to use an extended or a mixed addressing format, the CanTp module must fill the first byte of each transmitted segment (SF, FF and CF) with the N\_TA (in case of extended addressing) or N\_AE (in

37 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

tion - physical addressing [\[1\]](#page-12-2)).

ured with a functional addressing property.

[VALID\\_TATYPE](#page-43-2) to the Default Error Tracer.c*()*

*[SRS\\_Can\\_01071,](#page-21-6) [SRS\\_Can\\_01078\)](#page-21-7)*

<span id="page-36-0"></span>**7.3.6 Relationship between CAN NSduId and CAN LSduId**

SDU).c*()*

ble.

case of mixed addressing) value. Therefore a CAN NSduId may also be related to a

**[SWS\_CanTp\_00282]** dFC protocol data units give receivers the possibility of controlling senders' data flow by authorizing or delaying transmission of subsequent CF

**[SWS\_CanTp\_00283]** dFor extended addressing format, the first data byte of the FC also contains the N\_TA value or a unique combination of N\_TA and N\_TAtype value. For mixed addressing format, the first data byte of the FC contains the N\_AE value.c*()*

**[SWS\_CanTp\_00094]** dThus the CAN LSduId of a FC frame combined with its N\_TA

**[SWS\_CanTp\_00284]** dIn the reception direction, the first data byte value of each (SF, FF or CF) transport protocol data unit will be used to determine the relevant N-SDU.c*()*

**[SWS\_CanTp\_00095]** dTherefore, in extended addressing N-PDU reception, the Can Tp module shall extract the N\_TA value to establish the related N-SDU. The same process shall be applied for mixed addressing mode in relation with N\_AE value.c*()*

**Figure 7.8: Possible links between NSduId and LSduId**

The CAN Transport Layer is able to manage several connections simultaneously (e.g.

38 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

a UDS and an OBD request can be received at the same time).

value (e.g. the N\_AI) or with N\_AE value shall only identify one CAN NSduId.c*()*

The following figure summarizes these discussions.

<span id="page-37-0"></span>**7.3.7 Concurrent connection**

N\_TA or N\_AE value.c*()*

N-PDUs.c*()*

<span id="page-38-0"></span>**[SWS\_CanTp\_00096]** dThe CanTp module shall support several connections simulta-

<span id="page-38-1"></span>**[SWS\_CanTp\_00120]** dIt shall be possible to configure concurrent connections in the

**[SWS\_CanTp\_00285]** dThe connection channels are only destined for CAN TP inter-

**[SWS\_CanTp\_00286]** dAll the necessary information (Channel number, Timing pa-

<span id="page-38-2"></span>**[SWS\_CanTp\_00121]** dEach N-SDU is statically linked to one connection channel. This connection channel represents an internal path, for the transmission or receiving of the N-SDU. A connection channel is attached to one or more N-SDU.c*[\(SRS\\_Can\\_-](#page-21-8)*

<span id="page-38-3"></span>**[SWS\_CanTp\_00122]** dEach connection channel is independent of the other connection channels. This means that a connection channel uses its own resources, such as

**[SWS\_CanTp\_00190]** dThe CanTp module shall route the N-SDU through the cor-

**[SWS\_CanTp\_00287]** dThe CanTp module shall not accept the receiving or the transmission of N-SDU with the same identifier in parallel, because otherwise the received frames cannot be assigned to the correct connection. When only specific connections (without MetaData) are used, this requirement is enforced by the configuration, be-

If a user wants to dedicate a specific connection channel to only one N-SDU, they should assign this connection channel to one N-SDU only during the configuration

**[SWS\_CanTp\_00288]** dIf a connection channel is assigned to multiple N-SDUs, then resources are shared between different N-SDUs, and the CAN Transport Layer will reject transmission or abort receiving, if no free connection channels are available.c*()*

**[SWS\_CanTp\_00289]** dThe number of connection channels is not directly configurable. It will be determined by the configuration tools during the configuration process,

<span id="page-38-4"></span>**[SWS\_CanTp\_00123]** dIf the configured transmit connection channel is in use (state CANTP\_TX\_PROCESSING), the CanTp module shall reject new transmission requests linked to this channel. To reject a transmission, CanTp returns E\_NOT\_OK when the upper layer asks for a transmission with the [CanTp\\_Transmit](#page-48-3)() function.c*[\(SRS\\_Can\\_-](#page-21-8)*

<span id="page-38-5"></span>**[SWS\_CanTp\_00124]** dWhen an SF or FF N-PDU without MetaData is received, and the corresponding connection channel is currently receiving the same connection (state CANTP\_RX\_PROCESSING, same N\_AI), the CanTp module shall abort the reception in

39 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

progress and shall process the received frame as the start of a new reception.

rameter . . . ) is configured inside the CAN Transport Layer module.c*()*

internal buffer, timer, or state machine.c*[\(SRS\\_Can\\_01066\)](#page-21-8)*

cause each N-SDU is linked to only one connection channel.c*()*

by analyzing the N-SDU/Channel routing table.c*()*

rectly configured connection channel.c*()*

neously.c*[\(SRS\\_Can\\_01066\)](#page-21-8)*

*[01066\)](#page-21-8)*

process.

*[01066\)](#page-21-8)*

CanTp module.c*[\(SRS\\_Can\\_01066\)](#page-21-8)*

nal use, so they are not accessible externally.c*()*

When an SF or FF N-PDU without MetaData is received for another connection (different N\_AI) on an active connection channel, the SF or FF shall be ignored.c*[\(SRS\\_-](#page-21-8)*

**[SWS\_CanTp\_00337]** dWhen an SF or FF N-PDU with MetaData (indicating a generic connection) is received, and the corresponding connection channel is currently

**[SWS\_CanTp\_00248]** dWhen a Tx N-PDU is used by two or more different connections on different channels, access to this N-PDU shall be serialized by using the Tx-Confirmation. An Rx N-PDU can only be used on two or more different connection channels if extended or mixed addressing is used in relation with this N-PDU or when

**Note:** CAN FD and CAN frames will be mapped to different PDUs by CanIf depending on the frame format (CAN FD or CAN 2.0). Therefore, it is possible to distinguish

To guarantee complete compatibility with all upper layer requirements concerning the frame data length (e.g. OBD requires data length to always be set to 8 bytes, however UDS does not), the padding activation is configurable at pre-compile time per N-SDU by using either [CanTpRxPaddingActivation](#page-79-0) for a Rx N-SDU or [CanTpTxPaddin-](#page-87-0)

<span id="page-39-1"></span>**[SWS\_CanTp\_00116]** dIn both padding and no padding modes, the CanTp module

<span id="page-39-5"></span>**[SWS\_CanTp\_00059]** dThe value used for padding bytes is configurable via configuration parameter CANTP\_PADDING\_BYTE (see [CanTpPaddingByte](#page-73-0)).c*[\(SRS\\_Can\\_-](#page-21-10)*

<span id="page-39-2"></span>**[SWS\_CanTp\_00344]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and [CanTpRxPaddingActivation](#page-79-0) is equal to CANTP\_ON, then CanTp shall only accept SF Rx N-PDUs or last CF Rx N-PDUs, belonging to that N-SDU, with a length of eight bytes (i.e. PduInfoPtr.SduLength

<span id="page-39-3"></span>**[SWS\_CanTp\_00345]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and [CanTpRxPaddingActivation](#page-79-0) is equal to CANTP\_ON, then CanTp receives by means of [CanTp\\_RxIndication](#page-54-2)() call an SF Rx N-PDU belonging to that N-SDU, with a length smaller than eight bytes (i.e. PduInfoPtr.SduLength < 8), CanTp shall reject the reception. The runtime error code [CanTp.CANTP\\_E\\_PADDING](#page-43-3) shall be reported to the Default Error Tracer.c*[\(SRS\\_-](#page-21-9)*

<span id="page-39-4"></span>**[SWS\_CanTp\_00346]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and [CanTpRxPaddingActivation](#page-79-0) is

40 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

shall only transfer used data bytes to the upper layer.c*[\(SRS\\_Can\\_01073\)](#page-21-9)*

it has MetaData (and thus belongs to a generic connection).c*()*

between CAN FD and classic CAN communication.

*[Can\\_01066\)](#page-21-8)*

<span id="page-39-0"></span>**7.3.8 N-PDU padding**

*[01086\)](#page-21-10)*

*[Can\\_01073\)](#page-21-9)*

[gActivation](#page-87-0) for a Tx N-SDU.

= 8).c*[\(SRS\\_Can\\_01073\)](#page-21-9)*

receiving, the SF or FF shall be ignored.c*()*

equal to CANTP\_ON, and CanTp receives by means of [CanTp\\_RxIndication](#page-54-2)() call a last CF Rx N-PDU belonging to that N-SDU, with a length smaller than eight bytes (i.e. PduInfoPtr. SduLength != 8), CanTp shall abort the ongoing reception by calling PduR\_CanTpRxIndication() with the result E\_NOT\_OK. The runtime error code [CanTp.CANTP\\_E\\_PADDING](#page-43-3) shall be reported to the Default Error Tracer.c*[\(SRS\\_-](#page-21-9)*

**[SWS\_CanTp\_00347]** dIf [CanTpRxPaddingActivation](#page-79-0) is equal to CANTP\_ON for an Rx N-SDU, the CanTp module shall transmit FC N-PDUs with a length of eight bytes. Unused bytes in N-PDU shall be updated with CANTP\_PADDING\_BYTE (see

<span id="page-40-0"></span>**[SWS\_CanTp\_00348]** dIf frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Tx N-SDU and if [CanTpTxPaddingActivation](#page-87-0) is equal to CANTP\_ON, CanTp shall transmit by means of CanIf\_Transmit() call, SF Tx N-PDU or last CF Tx N-PDU that belongs to that Tx N-SDU with the length of eight bytes(i.e. PduInfoPtr.SduLength = 8). Unused bytes in N-PDU shall be updated with

**[SWS\_CanTp\_00349]** dIf [CanTpTxPaddingActivation](#page-87-0) is equal to CANTP\_ON for a Tx N-SDU, and if a FC N-PDU is received for that Tx N-SDU on a ongoing transmission, by means of [CanTp\\_RxIndication](#page-54-2)() call, and the length of this FC is smaller than eight bytes (i.e. PduInfoPtr.SduLength <8) the CanTp module shall abort the transmission session by calling PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK. The runtime error code [CanTp.CANTP\\_E\\_PADDING](#page-43-3) shall be reported to the Default

<span id="page-40-1"></span>**[SWS\_CanTp\_00351]** dIf the data length which shall be transmitted via CanIf\_- Transmit() does not match possible DLC values (0..8, 12, 16, 20, 24, 32, 48, or 64), CanTp shall use the next higher valid DLC for transmission with initialization of unused bytes to the value of CANTP\_PADDING\_BYTE (see [CanTpPaddingByte](#page-73-0)).c

**Rationale:** The ISO 11898-1:2015 DLC values from 9 to 15 are assigned to nonlinear discrete values for CAN frame payload length up to 64 byte. To prevent the transmission of uninitialized data the padding of CAN frame data is mandatory for DLC values greater than eight when the length of the N\_PDU size to be transmitted is not equal to one of the discrete length values defined in the ISO 11898-1:2015 DLC

41 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

table. For DLC values from 9 to 15 only the mandatory padding should be used.

The following picture represents an ISO frame:

CANTP\_PADDING\_BYTE (see [CanTpPaddingByte](#page-73-0)).c*[\(SRS\\_Can\\_01073\)](#page-21-9)*

*[Can\\_01073\)](#page-21-9)*

Error Tracer.c*()*

*[\(SRS\\_Can\\_01073\)](#page-21-9)*

[CanTpPaddingByte](#page-73-0)).c*()*

**Figure 7.9: ISO frame construction**

The behavior of the CAN Transport Layer on unexpected N-PDU arrival is greatly de-

<span id="page-41-1"></span>**[SWS\_CanTp\_00057]** dIf unexpected frames are received, the CanTp module shall behave according to the table below. This table specifies the N-PDU handling consid-

It must be understood, that the received N-PDU contains the same address information (N\_AI) as the reception or transmission, which may be in progress at the time the N\_

**status SF N-PDU FF N-PDU CF N-PDU FC N-PDU Unknown**

it.

5

42 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

If a reception is in progress process it according to the cell below, otherwise ignore

If awaited, process the FC N-PDU, otherwise ignore

it.

pendent on the communication direction type of the processing N-SDU.

ering the current CanTp internal status (CanTp status).c*[\(SRS\\_Can\\_01082\)](#page-21-11)*

If a reception is in progress process it according to the cell below, otherwise process the FF N-PDU as the start of a new reception

**CanTp Reception of**

If a reception is in progress process it according to the cell below, otherwise process the SF N-PDU as the start of a new reception

<span id="page-41-0"></span>**7.3.9 Handling of unexpected N-PDU arrival**

PDU is received.

Segmented Transmit in progress

AUTOSAR CP R21-11

**N-PDU**

Ignore

If a transmission is in progress process it according to the cell above, otherwise ignore

Ignore Ignore Ignore

it.

4

**Table 1: Handling of N-PDU arrivals**

This section describes how the CanTp module has to manage the several error classes

<span id="page-42-2"></span>**[SWS\_CanTp\_00008]** dOn errors and exceptions, the CanTp module shall not modify its current module state (see Figure 3: CAN Transport Layer life cycle) but shall simply

**[SWS\_CanTp\_00291]** dIn case of production error, the Diagnostic Event Manager module (via the Function Inhibition Manager) will perform the appropriate action (e.g.

*Type of error Related error code Error value*

<span id="page-42-5"></span><span id="page-42-4"></span>5

43 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-42-3"></span>Idle = CANTP\_ON.CANTP\_RX\_WAIT and CANTP\_ON.CANTP\_TX\_WAIT

CANTP\_E\_PARAM\_CONFIG 0x01

CANTP\_E\_PARAM\_ID 0x02

Process the CF N-PDU in the on-going reception and perform the required checks (e.g. SN in right order)

**CanTp Reception of**

that may occur during the life cycle of this basic software.

report the error event.c*[\(SRS\\_BSW\\_00339\)](#page-18-1)*

status modification of the calling module).c*()*

Terminate the current reception, report an indication, with parameter Result set to E\_NOT\_OK, to the upper layer, and process the FF N-PDU as the start of a new reception

Process the FF N-PDU as the start of a new reception

Terminate the current reception, report an indication, with parameter Result set to E\_NOT\_OK, to the upper layer, and process the SF N-PDU as the start of a new reception

N-PDU as the start of a new reception

Idle<sup>1</sup> Process the SF

<span id="page-42-0"></span>**7.4 Error Classification**

<span id="page-42-1"></span>**7.4.1 Development Errors**

API service called with wrong parameter(s): When CanTp\_ChangeParameter is called with invalid

API service called with wrong parameter(s): When CanTp\_ChangeParameter or CanTp\_Read Parameter is called with invalid parameter ID.

**[SWS\_CanTp\_00293]** d

value.

1

Segmented Receive in progress

[1](#page-42-3)

AUTOSAR CP R21-11

Ignore

<span id="page-43-7"></span>CANTP\_E\_INIT\_FAILED 0x04

<span id="page-43-1"></span>CANTP\_E\_UNINIT 0x20

<span id="page-43-8"></span>CANTP\_E\_INVALID\_TX\_ID 0x30

<span id="page-43-10"></span>CANTP\_E\_INVALID\_RX\_ID 0x40

<span id="page-43-3"></span>CANTP\_E\_PADDING 0x70

<span id="page-43-2"></span>CANTP\_E\_INVALID\_TATYPE 0x90

<span id="page-43-9"></span>CANTP\_E\_OPER\_NOT\_SUPPORTED 0xA0

<span id="page-43-6"></span>CANTP\_E\_COM 0xB0

<span id="page-43-4"></span>CANTP\_E\_RX\_COM 0xC0

<span id="page-43-5"></span>CANTP\_E\_TX\_COM 0xD0

4 *Type of error Related error code Error value* API service called with a NULL pointer. CANTP\_E\_PARAM\_POINTER 0x03

*Type of error Related error code Error value*

**[SWS\_CanTp\_00229]** dIf the task was aborted due to As, Bs, Cs, Ar, Br, Cr timeout, the CanTp module shall raise the development error [CanTp.CANTP\\_E\\_RX\\_COM](#page-43-4) (in case of a reception operation) or [CanTp.CANTP\\_E\\_TX\\_COM](#page-43-5) (in case of a transmission operation). If the task was aborted due to any other protocol error, the CanTp module shall raise the runtime error code [CanTp.CANTP\\_E\\_COM](#page-43-6) to the Default Error Tracer.c

44 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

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

is in state CANTP\_OFF

<span id="page-43-0"></span>**7.4.2 Runtime Errors**

**[SWS\_CanTp\_00352]** d

(i.e. PduInfoPtr.SduLength < 8)

sent with a SF

during reception

c*()*

*()*

during transmission

c*()*

<span id="page-44-0"></span>**7.4.3 Transient Faults**

There are no transient faults.

<span id="page-44-1"></span>**7.4.4 Production Errors**

There are no production errors.

<span id="page-44-3"></span>**8 API specification**

<span id="page-44-4"></span>**8.1 Imported types**

**[SWS\_CanTp\_00209]** d

stack API specification.

ComStack\_Types

<span id="page-44-2"></span>**7.4.5 Extended Production Errors**

There are no extended production errors.

In this chapter, all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType ComStack\_Types.h TPParameterType

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

These AUTOSAR standard types will be used without any type redefinition.

Type, where <TypeName> is the name of this type adhering to the rules:

communicate with the Pdu-Router and with the CAN Interface Layer.

c*()* In order to receive a consistent API for the AUTOSAR communication stack, basic types have been defined. These types are used by the CAN Transport Layer to

For more information, these basic types are presented in depth in the AUTOSAR COM

<span id="page-44-5"></span>**[SWS\_CanTp\_00002]** dIf, for implementation reasons, some additional types have to be defined, the CanTp module shall label these types as follows: CanTp\_<TypeName>

45 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

• No underscore usage

c*[\(SRS\\_BSW\\_00353\)](#page-19-0)*

<span id="page-45-0"></span>**8.2 Type definitions**

<span id="page-45-1"></span>**8.2.1 CanTp\_ConfigType**

*Name* CanTp\_ConfigType

<span id="page-45-2"></span>**8.3 Function definitions**

<span id="page-45-3"></span>**8.3.1 CanTp\_Init**

<span id="page-45-4"></span>**[SWS\_CanTp\_00208]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Service Name* CanTp\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanTp\_Init **(**

**)**

*Description* Data structure type for the post-build configuration parameters.

This is a list of functions provided for upper layer modules

<span id="page-45-5"></span>const CanTp\_ConfigType**\*** CfgPtr

*Parameters (in)* CfgPtr Pointer to the CanTp post-build configuration data.

5

46 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**[SWS\_CanTp\_00340]** d

*Kind* Structure

*Available via* CanTp.h

eters.

be corrupted.c*()*

• First letter of each word upper case, consecutive letters lower case.

**[SWS\_CanTp\_00296]** dThe CanTp module shall ensure that implementation-specific types are not "visible" outside of CanTp. Otherwise, the complete architecture would

c*()* Implementation specific data structure type for the post-build configuration param-

4

c*[\(SRS\\_BSW\\_00101,](#page-17-4) [SRS\\_BSW\\_00358,](#page-19-1) [SRS\\_BSW\\_00414\)](#page-20-1)* After power up, CanTp is in a state called CANTP\_OFF (see [\[SWS\\_CanTp\\_00168\]](#page-22-4)). In this state, the CanTp is

The function [CanTp\\_Init](#page-45-5) initializes all global variables of the CAN Transport Layer with the given configuration set and set it in the idle state (state = CANTP\_ON but neither transmission nor reception are in progress) (see [\[SWS\\_CanTp\\_00170\]](#page-22-3) and

The function [CanTp\\_Init](#page-45-5) has no return value because configuration data errors should be detected during configuration time (e.g. by the configuration tools). Furthermore, if a hardware error occurs, it will be reported via the error manager modules.

**[SWS\_CanTp\_00199]** dThe CanTp module's environment shall call [CanTp\\_Init](#page-45-5) be-

Parameter checking for the initialization function is specified within BSW General [\[4\]](#page-12-5).

<span id="page-46-1"></span>**[SWS\_CanTp\_00161]** dA static status variable, denoting whether a BSW module is initialized, should be initialized with value 0 before any APIs of the BSW module are

The initialization function of the BSW modules will set the static status variable to a

This variable is used to check if the module has been initialized before calling an API.c

5

47 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-46-2"></span>Std\_VersionInfoType**\*** versioninfo

not yet configured and therefore cannot perform any communication task.

*Return value* None

[\[SWS\\_CanTp\\_00030\]](#page-23-1)).

called.

value not equal to 0.

*[\(SRS\\_BSW\\_00406\)](#page-19-2)*

**[SWS\_CanTp\_00210]** d

*Service ID [hex]* 0x07

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-46-0"></span>**8.3.2 CanTp\_ GetVersionInfo**

*Service Name* CanTp\_GetVersionInfo

*Syntax* void CanTp\_GetVersionInfo **(**

**)**

*Available via* CanTp.h

*Description* This function initializes the CanTp module.

fore using the CanTp module for further processing.c*()*

4 *Parameters (out)* versioninfo Indicator as to where to store the version information of this module.

**[SWS\_CanTp\_00319]** dIf development error detection is enabled the function [CanTp\\_GetVersionInfo](#page-46-2) shall raise [CanTp.CANTP\\_E\\_PARAM\\_POINTER](#page-43-7) error if the

**[SWS\_CanTp\_00202]** dThe function [CanTp\\_Shutdown](#page-47-2) shall close all pending transport protocol connections, free all resources and set the CanTp module into the

**[SWS\_CanTp\_00200]** dThe function [CanTp\\_Shutdown](#page-47-2) shall not raise a notification

48 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

*Description* This function returns the version information of the CanTp module.

*Return value* None

c*()*

c*()*

*Available via* CanTp.h

argument is a NULL pointer.c*()*

*Service Name* CanTp\_Shutdown

*Syntax* void CanTp\_Shutdown **(**

<span id="page-47-2"></span>void **)**

*Description* This function is called to shutdown the CanTp module.

about the pending frame transmission or reception.c*()*

<span id="page-47-0"></span>**8.3.3 CanTp\_Shutdown**

**[SWS\_CanTp\_00211]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTp.h

CANTP\_OFF state.c*()*

<span id="page-47-1"></span>**8.3.4 CanTp\_Transmit**

**[SWS\_CanTp\_00212]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanTp\_Transmit

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

*[01071,](#page-21-6) [SRS\\_Can\\_01074\)](#page-21-12)*

of ISO 15765-2.c*[\(SRS\\_Can\\_01163\)](#page-21-13)*

currently running CAN Transport Layer session.c*()*

c*()*

pleted.c*()*

Chapter 8.1.5).

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType CanTp\_Transmit **(**

**)**

*Description* Requests transmission of a PDU.

<span id="page-48-3"></span>PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType**\*** PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

<span id="page-48-0"></span>**[SWS\_CanTp\_00231]** dIf data does fit into the associated N-PDU, the function [CanTp\\_Transmit](#page-48-3)() shall send a SF N-PDU.c*[\(SRS\\_Can\\_01071,](#page-21-6) [SRS\\_Can\\_01074\)](#page-21-12)*

<span id="page-48-1"></span>**[SWS\_CanTp\_00232]** dIf data does not fit into the associated N-PDU, the function [CanTp\\_Transmit](#page-48-3)() shall initiate a multiple frame transmission session.c*[\(SRS\\_Can\\_-](#page-21-6)*

<span id="page-48-2"></span>**[SWS\_CanTp\_00354]** dThe maximum Tx length of the N-PDU shall be derived from the PduLength configuration parameter of EcuC. This parameter is equivalent to TX\_DL

**[SWS\_CanTp\_00204]** dThe CanTp module shall notify the upper layer by calling the PduR\_CanTpTxConfirmation callback when the transmit request has been com-

**[SWS\_CanTp\_00205]** dThe CanTp module shall abort the transmit request and call the PduR\_CanTpTxConfirmation callback function with the appropriate error result

The error result values are defined according to the ISO 15765 and definition of this type is depicted in the ComStackTypes document (AUTOSAR\_SWS\_ComStackTypes,

**[SWS\_CanTp\_00206]** dThe function [CanTp\\_Transmit](#page-48-3) shall reject a request if the [CanTp\\_Transmit](#page-48-3) service is called for a N-SDU identifier which is being used in a

**[SWS\_CanTp\_00298]** dCanTp has limited buffering capability, and hence the N-SDU payload to be transmitted is not copied internally. The CAN Transport Layer obtains the data directly from the upper layer via the PduR\_CanTpCopyTxData service.c*()*

49 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

value if an error occurred (over flow, N\_As timeout, N\_Bs timeout and so on).c*()*

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

Thus, to guarantee the data consistency, the upper layer (e.g. DCM, PduRouter or AUTOSAR COM) must lock this memory area until the confirmation notification occurs.

**[SWS\_CanTp\_00299]** dWhen the upper layer calls this function for an N-SDU without MetaData, only the data length information of the structure indicated by PduInfoPtr has to be used. Its value indicates the payload length of the N-SDU, which is to be

For an N-SDU with MetaData, besides the length information also the MetaData provided via the PduInfoPtr is relevant. To obtain actual Tx data, the CAN Transport Layer

**[SWS\_CanTp\_00321]** dIf development error detection is enabled the function [CanTp\\_Transmit](#page-48-3) shall raise [CanTp.CANTP\\_E\\_PARAM\\_POINTER](#page-43-7) error if the argu-

**[SWS\_CanTp\_00356]** dIf development error detection is enabled the function [CanTp\\_Transmit](#page-48-3) shall check the validity of function parameter TxPduId. If its value is invalid, the [CanTp\\_Transmit](#page-48-3) function shall raise the development error [CanTp.-](#page-43-8)

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

module. *Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

c*()* This service cancels the transmission of an N-SDU that has already requested for

**[SWS\_CanTp\_00254]** dIf development error detection is enabled the function [CanTp\\_CancelTransmit](#page-49-1) shall check the validity of function parameter TxPduId. If

50 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

E\_NOT\_OK: Cancellation was rejected by the destination

shall call the PduR\_CanTpCopyTxData service.c*()*

ment PduInfoPtr is a NULL pointer.c*()*

[CANTP\\_E\\_INVALID\\_TX\\_ID](#page-43-8).c*()*

<span id="page-49-0"></span>**8.3.5 CanTp\_CancelTransmit**

*Service Name* CanTp\_CancelTransmit

<span id="page-49-1"></span>**)**

module.

transmission by calling [CanTp\\_Transmit](#page-48-3) service.

*Syntax* Std\_ReturnType CanTp\_CancelTransmit **(** PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

**[SWS\_CanTp\_00246]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

*Sync/Async* Synchronous

transmitted.

its value is invalid, the [CanTp\\_CancelTransmit](#page-49-1) function shall raise the development

If the parameter value indicates a cancel transmission request for an N-SDU that it is not on transmission process the CanTp module shall report a runtime error code [CanTp.CANTP\\_E\\_OPER\\_NOT\\_SUPPORTED](#page-43-9) to the Default Error Tracer and the service

**[SWS\_CanTp\_00256]** dThe CanTp shall abort the transmission of the current N-SDU

<span id="page-50-1"></span>**[SWS\_CanTp\_00255]** dIf the [CanTp\\_CancelTransmit](#page-49-1) service has been successfully executed the CanTp shall call the PduR\_CanTpTxConfirmation with notifica-

error [CanTp.CANTP\\_E\\_INVALID\\_TX\\_ID](#page-43-8).

shall return E\_NOT\_OK.c*()*

tion result E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00257]** d

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

N-SDU identifier.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

if the service returns E\_OK.c*()*

<span id="page-50-0"></span>**8.3.6 CanTp\_CancelReceive**

*Service Name* CanTp\_CancelReceive

<span id="page-50-2"></span>**)**

module.

error [CanTp.CANTP\\_E\\_INVALID\\_RX\\_ID](#page-43-10).

*Syntax* Std\_ReturnType CanTp\_CancelReceive **(** PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

module. *Description* Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol

c*()* The service [CanTp\\_CancelReceive](#page-50-2) cancels the reception of an N-SDU initiated by the reception of a First Frame and consequently calls of PduR\_StartOfReception. When the function returns, no reception is in progress anymore with the given

**[SWS\_CanTp\_00260]** dIf development error detection is enabled the function [CanTp\\_CancelReceive](#page-50-2) shall check the validity of function parameter RxPduId. If its value is invalid, the [CanTp\\_CancelReceive](#page-50-2) function shall raise the development

51 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

E\_NOT\_OK: Cancellation was rejected by the destination

If the parameter value indicates a cancel reception request for an N-SDU that it is not on reception process the CanTp module shall report the runtime error code [CanTp.-](#page-43-9) [CANTP\\_E\\_OPER\\_NOT\\_SUPPORTED](#page-43-9) to the Default Error Tracer and the service shall

**[SWS\_CanTp\_00261]** dThe CanTp shall abort the reception of the current N-SDU if

**[SWS\_CanTp\_00262]** dThe CanTp shall reject the request for receive cancellation in case of a Single Frame reception or if the CanTp is in the process of receiving the last Consecutive Frame of the N-SDU (i.e. the service is called after N-Cr timeout is started for the last Consecutive Frame). In this case the CanTp shall return E\_NOT\_OK.c*()*

**[SWS\_CanTp\_00263]** dIf the [CanTp\\_CancelReceive](#page-50-2) service has been successfully executed the CanTp shall call the PduR\_CanTpRxIndication with notification result

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

c*()* The service [CanTp\\_ChangeParameter](#page-51-1) is used to change the value of the recep-

Implementation of this service depends on the configuration parameter [CanT](#page-71-0)[pChangeParameterApi](#page-71-0) (i.e. the service shall be implemented when the parameter

52 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

*Return value* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

tion parameter BS and STmin associated to each received N-SDU.

return E\_NOT\_OK.c*()*

E\_NOT\_OK.c*()*

the service returns E\_OK.c*()*

<span id="page-51-0"></span>**8.3.7 CanTp\_ChangeParameter**

*Service Name* CanTp\_ChangeParameter

**)**

*Syntax* Std\_ReturnType CanTp\_ChangeParameter **(** PduIdType id,

uint16 value

<span id="page-51-1"></span>TPParameterType parameter,

**[SWS\_CanTp\_00302]** d

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* CanTp.h

*Parameters (in)*

is set to TRUE).

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**[SWS\_CanTp\_00303]** dA parameter change is only possible if the related N-SDU is not in the process of reception - i.e. a change of parameter value it is not possible after

**[SWS\_CanTp\_00304]** dIf the change of a parameter is requested for an N-SDU that is on reception process the service [CanTp\\_ChangeParameter](#page-51-1) immediately returns

**[SWS\_CanTp\_00338]** dWhen [CanTp\\_ChangeParameter](#page-51-1) is called for an N-SDU with MetaData (indicating a generic connection), the change shall be applied to all generic

**[SWS\_CanTp\_00305]** dIf development error detection is enabled, the function [CanTp\\_ChangeParameter](#page-51-1) shall check the validity of function parameters (parameter and value). If the parameter parameter is invalid, the [CanTp\\_ChangePa](#page-51-1)[rameter](#page-51-1) function shall raise the development error [CanTp.CANTP\\_E\\_PARAM\\_ID](#page-42-4). If the value parameter is invalid, the [CanTp\\_ChangeParameter](#page-51-1) function shall raise

**[SWS\_CanTp\_00357]** dIf development error detection is enabled the function [CanTp\\_ChangeParameter](#page-51-1) shall check the validity of function parameter id. If its value is invalid, the [CanTp\\_ChangeParameter](#page-51-1) function shall raise the development

> id Identifier of the received N-SDU on which the reception parameter are read.

> > STmin).

*Parameters (out)* value Pointer where the parameter value will be provided.

*Description* This service is used to read the current value of reception parameters BS and STmin for a

53 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

parameter Specify the parameter to which the value has to be read (BS or

E\_NOT\_OK: request is not accepted.

reception of FF until indication for last CF reception of the related N-SDU.c*()*

E\_NOT\_OK and no parameter value is changedc*()*

error [CanTp.CANTP\\_E\\_INVALID\\_RX\\_ID](#page-43-10).c*()*

<span id="page-52-0"></span>**8.3.8 CanTp\_ReadParameter**

*Service Name* CanTp\_ReadParameter

**)**

*Syntax* Std\_ReturnType CanTp\_ReadParameter **(** PduIdType id,

uint16**\*** value

*Return value* Std\_ReturnType E\_OK: request is accepted.

specified N-SDU.

<span id="page-52-1"></span>TPParameterType parameter,

**[SWS\_CanTp\_00323]** d

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* CanTp.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

connections, so that it is used for all following receptions.c*()*

the development error [CanTp.CANTP\\_E\\_PARAM\\_CONFIG](#page-42-5).c*()*

c*()* Implementation of this service depends on the configuration parameter [CanT](#page-71-0)[pChangeParameterApi](#page-71-0) (i.e. the service shall be implemented when the parameter

**[SWS\_CanTp\_00324]** dIf development error detection is enabled the function [CanTp\\_ReadParameter](#page-52-1) shall check the validity of function parameter parameter. If its value is invalid, the [CanTp\\_ReadParameter](#page-52-1) function shall raise the development

**[SWS\_CanTp\_00358]** dIf development error detection is enabled the function [CanTp\\_ReadParameter](#page-52-1) shall check the validity of function parameter id. If its value is invalid, the [CanTp\\_ReadParameter](#page-52-1) function shall raise the development error

<span id="page-53-2"></span>**[SWS\_CanTp\_00164]** dThe main function for scheduling the CAN TP (Entry point for

The main function will be called by the Schedule Manager or by the Free Running Timer module according of the call period needed. [CanTp\\_MainFunction](#page-53-3) is involved

**[SWS\_CanTp\_00300]** dThe function [CanTp\\_MainFunction](#page-53-3) is affected by configura-

54 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

is set to TRUE).

<span id="page-53-0"></span>**8.3.9 Main Function**

**[SWS\_CanTp\_00213]** d

*Service ID [hex]* 0x06

c*()*

scheduling)

*Available via* SchM\_CanTp.h

error [CanTp.CANTP\\_E\\_PARAM\\_ID](#page-42-4).c*()*

[CanTp.CANTP\\_E\\_INVALID\\_RX\\_ID](#page-43-10).c*()*

<span id="page-53-3"></span>*Service Name* CanTp\_MainFunction

*Syntax* void CanTp\_MainFunction **(** void **)**

*Description* The main function for scheduling the CAN TP.

in handling of CAN TP timeouts N\_As, N\_Bs, N\_Cs, N\_Ar, N\_Br,

The following is a list of functions provided for lower layer modules.

N\_Cr and STMmin.c*[\(SRS\\_BSW\\_00424,](#page-20-2) [SRS\\_BSW\\_00373\)](#page-19-3)*

tion parameter [CanTpMainFunctionPeriod](#page-70-1).c*()*

<span id="page-53-1"></span>**8.4 Callback notifications**

<span id="page-54-0"></span>**8.4.1 CanTp\_RxIndication**

*Service Name* CanTp\_RxIndication

*Syntax* void CanTp\_RxIndication **(**

**)**

<span id="page-54-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

rupt context (it could be called from the CAN receive interrupt).c*()*

argument PduInfoPtr is a NULL pointer.c*()*

error [CanTp.CANTP\\_E\\_INVALID\\_RX\\_ID](#page-43-10).c*()*

<span id="page-54-1"></span>**8.4.2 CanTp\_TxConfirmation**

**[SWS\_CanTp\_00215]** d

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType**\*** PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

c*()* The CanIf module shall call this function after a successful reception of a Rx CAN

The data will be copied by the CanTp via the PDU structure PduInfoType. In this case the L-PDU buffers are not global and are therefore distributed in the corresponding

Note that PduInfoPtr contains also the MetaData in case of dynamic Rx N-PDUs.

**[SWS\_CanTp\_00235]** dThe function [CanTp\\_RxIndication](#page-54-2) shall be callable in inter-

**[SWS\_CanTp\_00322]** dIf development error detection is enabled the function [CanTp\\_RxIndication](#page-54-2) shall raise [CanTp.CANTP\\_E\\_PARAM\\_POINTER](#page-43-7) error if the

**[SWS\_CanTp\_00359]** dIf development error detection is enabled the function [CanTp\\_RxIndication](#page-54-2) shall check the validity of function parameter RxPduId. If its value is invalid, the [CanTp\\_RxIndication](#page-54-2) function shall raise the development

55 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

**[SWS\_CanTp\_00214]** d

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTp.h

CAN Transport Layer.

L-PDU.

*Sync/Async* Synchronous

*Service Name* CanTp\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTp.h

*Sync/Async* Synchronous

*Syntax* void CanTp\_TxConfirmation **(**

**)**

error [CanTp.CANTP\\_E\\_INVALID\\_TX\\_ID](#page-43-8).c*()*

<span id="page-55-0"></span>**8.5 Expected interfaces**

<span id="page-55-1"></span>**8.5.1 Mandatory Interfaces**

tionality of the module.

**[SWS\_CanTp\_00216]** d

<span id="page-55-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

c*()* The CanIf module shall call the function [CanTp\\_TxConfirmation](#page-55-2) after the TP related CAN Frame (SF, FF, CF, FC) has been transmitted through the CAN network.

**[SWS\_CanTp\_00236]** dThe function [CanTp\\_TxConfirmation](#page-55-2) shall be callable in

**[SWS\_CanTp\_00360]** dIf development error detection is enabled the function [CanTp\\_TxConfirmation](#page-55-2) shall check the validity of function parameter TxPduId. If its value is invalid, the [CanTp\\_TxConfirmation](#page-55-2) function shall raise the development

This chapter defines all interfaces, which are required, in order to fulfill the core func-

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

5

56 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

been configured then this callout shall be called.

interrupt context (it could be called from the CAN transmit interrupt).c*()*

In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

availableDataPtr.

was successful or not.

Length equal to 0.

4

PduR\_CanTpCopyRxData PduR\_CanTp.h This function is called to provide the received data of

PduR\_CanTpCopyTxData PduR\_CanTp.h This function is called to acquire the transmit data of

PduR\_CanTpRxIndication PduR\_CanTp.h Called after an I-PDU has been received via the TP

PduR\_CanTpStartOfReception PduR\_CanTp.h This function is called at the start of receiving an

PduR\_CanTpTxConfirmation PduR\_CanTp.h This function is called after the I-PDU has been

This chapter defines the interface, which is required, in order to fulfill the optional func-

The goal of this chapter is to make it easier to understand the CAN Transport Layer by describing most of the more frequent and complicated use cases. Thus, the following diagram sequences are not exhaustive and do not reflect all the specified API

57 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

c*()*

c*()*

possibilities.

<span id="page-56-0"></span>**8.5.2 Optional Interfaces**

tionality of the module.

**[SWS\_CanTp\_00217]** d

<span id="page-56-1"></span>**9 Sequence diagrams**

<span id="page-57-0"></span>**9.1 SF N-SDU received and no buffer available.**

• The N-SDU data length fits into the associated N-PDU;

-  
-

-

 

-

" #
 '-

operation should be as short as possible.

.)%/0&/&(&(1 " &%-

- -

-

-

\$ 

**Figure 9.1: SF N-SDU received and no buffer available**

Note: This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered during such reception, more modules are involved. Since this reception can be triggered in the context of CAN ISR, the CAN\_Tp

58 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

  -

 + -

 ! -

# "

%&'
(%-

' -

# -

 

- , -

+- -

 -

CanTp\_RxIndication(PduIdType, const PduInfoType\*)

"- % -

&%-

 -

 

 -" #

')& \* -

" -

:CanTp

• Upper layer can not make an Rx buffer available.

«interface» «module»

PduR\_CanTpStartOfReception(PduIdType, PduLengthType, PduLengthType\*)

<span id="page-57-1"></span>**9.1.1 Assumptions**

<span id="page-57-2"></span>**9.1.2 Sequence diagram**

- --

\$ --

• All input parameters are OK;

AUTOSAR CP R21-11

«module» CanIf

\$ 

" \* 

#! %

 #

 - - 

\$ 

<span id="page-58-0"></span>**9.1.3 Transition description**

1 CanTp\_RxIndication (

Transition Name Description

RxPduId, PduInfoPtr

)

id, info,

)

• The N-SDU data length fits into the associated N-PDU;

TpSduLength, bufferSizePtr

3 BUFREQ\_E\_NOT\_OK The upper layer cannot make any

59 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

2 PduR\_CanTpStartOfReception(

<span id="page-58-1"></span>**9.2 Successful SF N-PDU reception**

• The SF N-PDU is successfully received.

• All input parameters are OK;

<span id="page-58-2"></span>**9.2.1 Assumptions**

AUTOSAR CP R21-11

When the lower layer receives a frame (here a single frame), it notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of L-PDU that has been received, and PduInfoPtr indicates the L-PDU payload and the L-PDU data length.

The CAN Transport Layer performs an ID translation and extracts the useful data length from the N-PDU payload. It then asks its upper layer to make a buffer available for this incoming data with a PduR\_CanTpStartOfReception

TpSduLength is set to SF\_DL (extracted from the N-PCI field). It indicates the overall amount of bytes to

buffer available, so the BUFREQ\_E\_ NOT\_OK value is returned. The CanTp ends the CanTp\_Rx Indication function without copying any

callback.

be received.

data.

**Figure 9.2: Successful SF N-PDU reception**

Note: This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered during such reception, more modules are involved. Since this reception can be triggered in the context of CAN ISR, the CAN\_Tp

60 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

operation should be as short as possible.

<span id="page-59-0"></span>**9.2.2 Sequence diagram**

<span id="page-60-0"></span>**9.2.3 Transition description**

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

61 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

2 PduR\_CanTpStartOfReception(

4 PduR\_CanTpCopyRxData(

5 PduR\_CanTpRxIndication (

<span id="page-60-1"></span>**9.3 Transmit request of SF N-SDU**

• All input parameters are OK;

<span id="page-60-2"></span>**9.3.1 Assumptions**

AUTOSAR CP R21-11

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

5

62 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

Transition Name Description

TxPduId, PduInfoPtr

)

<span id="page-61-0"></span>**9.3.2 Sequence diagram**

<span id="page-61-1"></span>**9.3.3 Transition description**

1 CanTp\_Transmit(

AUTOSAR CP R21-11

The PDU Router needs to transmit an I-PDU that requires transport protocol functionality and whose data can be refers to with the data structure information PduInfoPtr (see definition

of type: Std\_PduInfoType). So the PduR translates the I-PDU identifier to find which transport layer to use (CanTp, LinTp or FrTp), and what the associate N-SDU identifier is (identifier translation). Then PduR calls the CanTp's primitive CanTp\_Transmit. 5

following steps:

on)

Ptr.

buffer.

BUFREQ\_OK.

If module.

transmit request.

resource availability

4

2 E\_OK The value E\_OK is returned to indicate

4 BUFREQ\_OK Upper layer copy data, then returns

6 E\_OK The CanIf module can process the

63 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

Transition Name Description

3 PduR\_CanTpCopyTxdata (

5 CanIf\_Transmit(

7 CanTp\_TxConfirmation(

8 PduR\_CanTpTxConfirmation (

id, info, retry,

)

)

TxPduId, PduInfoPtr

TxPduId, result )

id, result )

availableDataPtr

AUTOSAR CP R21-11

4 This function shall perform these

- Validates input parameters and

- Searches out the useful information to process the transmit request in the configuration set of this CanTp entity (e.g. SF/FF/CF N-PDU identifier, FC N-PDU identifier, N\_TA value, and so

- Launches an internal transmit task with parameters: TxPduId and PduInfo

Note: only the length information within the PduInfoPtr structure shall be analyzed. The pointer to the payload

to the upper layer that the transmit

The PduR\_CanTpCopyTxData is called to copy segment data.

The CanTp performs a translation of the TxPduId. In case of extended addressing format, it concatenates the N-SDU payload with the N\_TA value, to perform a transmit request on the Can

The N-PDU is successfully transmitted.

Notifies the PDU Router that the N-SDU has been successfully transmitted. Consequently, the PduInfo Type structure has to be unlocked.

Result is set to E\_OK.

The upper layer locks the required Tx

data shall be discarded.

request is accepted.

<span id="page-63-0"></span>**9.4 Transmit request of larger N-SDU**

• The transmission is successfully processed.

• The N-SDU data length does not fit into the associated N-PDU;

**Figure 9.4: Transmit request of larger N-SDU**

64 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

• All input parameters are OK;

<span id="page-63-1"></span>**9.4.1 Assumptions**

<span id="page-63-2"></span>**9.4.2 Sequence diagram**

<span id="page-64-0"></span>**9.4.3 Transition description**

1 CanTp\_Transmit (

3 PduR\_CanTpCopyTxData (

4 CanIf\_Transmit (

5 CanTp\_TxConfirmation(

id, info, retry,

)

)

TxPduId, PduInfoPtr

TxPduId, result )

availableDataPtr

Transition Name Description

TxPduId, PduInfoPtr

)

AUTOSAR CP R21-11

The PDU Router needs to transmit an I-PDU that requires transport protocol functionality and whose data refers to with the data structure information Pdu InfoPtr (see definition of type: PduInfo

So the PduR translates the I-PDU identifier to find which transport layer to use (CanTp, LinTp or FrTp), and what the associate N-SDU identifier is (identifier translation). Then PduR calls the CanTp's primitive CanTp\_Transmit. This function shall perform these

- Validates input parameters and

- Searches out the useful information to process the transmit request in the configuration set of this CanTp entity (e.g. SF/FF/CF N-PDU identifier, FC N-PDU identifier, N\_TA value, and so

- Launches an internal transmit task with parameters: TxPduId and PduInfo

Note: only the length information within the PduInfoPtr structure shall be analyzed. The pointer to the payload

Upon successful return of the call, the upper layer locks the required Tx

required Tx buffer. Then returns E\_OK.

Within the task, CanTp calls the CAN Interface by using CanIf\_Transmit, where TxPduId identifies the L-SDU (a translation has to be preformed between the N-SDU Id used by CanTp and the L-SDU Id used by CAN Interface), and PduInfoPtr indicator

CanTp awaits a confirmation from the

data and their length.

Confirmation)

CAN Interface (CanTp\_Tx

The PduR\_CanTpCopyTxData is called. The upper layer copies segment data into the destination buffer.

data shall be discarded.

Type).

following steps:

on)

Ptr.

buffer.

2 E\_OK The upper layer allocates and locks the

5

65 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

resource availability

For each consecutive frame CanTp asks the PDU Router to provide new

When all data have been sent, or when an error occurs, CanTp notifies PDU Router with PduR\_CanTpTx Confirmation. Id identify the N-SDU which transmission is confirmed, and result indicates if transmission has

data to be sent.

been completed or not.

4

Transition Name Description

availableDataPtr

• The N-SDU data length does not fit into the associated N-PDU;

66 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

id, info, retry,

)

id, result )

6 PduR\_CanTpCopyTxData (

7 PduR\_CanTpTxConfirmation (

<span id="page-65-0"></span>**9.5 Large N-SDU Reception**

• All input parameters are OK;

• Reception is successfully processed.

<span id="page-65-1"></span>**9.5.1 Assumptions**

**Figure 9.5: Large N-SDU Reception**

67 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-66-0"></span>**9.5.2 Sequence diagram**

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

68 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

4 CanTp activates a task for sending an

2 PduR\_CanTpStartOfReception(

operation should be as short as possible.

1 CanTp\_RxIndication (

5 CanTp\_RxIndication (

7 PduR\_CanTpCopyRxData(

<span id="page-67-0"></span>**9.5.3 Transition description**

Interface.

4

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-68-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-68-2) specifies the structure (containers) and the parameters of the module

<span id="page-68-3"></span>**[SWS\_CanTp\_00146]** dThe listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool should extract all information to configure the CAN Transport Protocol.c

<span id="page-68-4"></span>**[SWS\_CanTp\_00147]** dThe consistency of the configuration must be checked by the

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_CanTp\_00328]** dThe same NPdu may only be referenced by more than one NSdu (RxNSdu or TxNSdu, via CanTpRxNPdu, CanTpTxFcNPdu, CanTpTxNPdu, or

CanTpRxFcNPdu), when either the NSdu has addressing format extended or mixed

69 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

configuration tool at configuration time.c*[\(SRS\\_BSW\\_00167\)](#page-18-2)*

<span id="page-68-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapters [7](#page-21-0) and [8.](#page-44-3)

(29 or 11 bit), or when the NPdu has MetaData.c*()*

<span id="page-68-1"></span>**10.1 How to read this chapter**

Chapter [10.3](#page-95-0) specifies published information of the module CAN Transport Layer.

intend to leave Chapter [10.1](#page-68-1) in the specification to guarantee comprehension.

8 When flow control needs to be sent,

Transition Name Description

<span id="page-68-0"></span>**10 Configuration specification**

CAN Transport Layer.

*[\(SRS\\_BSW\\_00159\)](#page-17-5)*

SWS\_BSWGeneral.

AUTOSAR CP R21-11

the CanTp cyclical task should call the CAN Interface by using CanIf\_Transmit and wait confirmation from the CAN

Flow control can be either ContinueTo Send or Wait, depending on the available buffer in the upper layer.

and sub containers of the AUTOSAR CanTp module.

<span id="page-69-0"></span>**10.2.1 CanTp**

**Post-Build Variant**

**Supported Config**

**Included Containers**

<span id="page-69-1"></span>**10.2.2 CanTpConfig**

**Configuration Parameters**

**SWS Item** [ECUC\_CanTp\_00290]

**Container Name** CanTpConfig **Parent Container** [CanTp](#page-69-3)

**Support**

**Variants**

**Module SWS Item** ECUC\_CanTp\_00306

<span id="page-69-3"></span>true

**Container Name Multiplicity Scope / Dependency**

**Module Description** Configuration of the CanTp (CAN Transport Protocol) module.

[CanTpConfig](#page-69-2) 1 This container contains the configuration parameters

**Figure 10.1: Configuration overview**

**Description** This container contains the configuration parameters and sub

<span id="page-69-2"></span>containers of the AUTOSAR CanTp module.

70 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[CanTpGeneral](#page-71-1) 1 This container contains the general configuration

VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

parameters of the CanTp module.

**Module Name** CanTp

**Name** CanTpMainFunctionPeriod [ECUC\_CanTp\_00240]

**Description** Allow to configure the time for the MainFunction (as float in seconds).

**Pre-compile time** X All Variants

**Description** Maximum number of channels. This parameter is needed only in case

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

[CanTpChannel](#page-74-1) 1..\* This container contains the configuration parameters of

71 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

the CanTp channel.

**Link time** – **Post-build time** –

**Name** CanTpMaxChannelCnt [ECUC\_CanTp\_00304]

18446744073709551615

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

<span id="page-70-1"></span>The CanTpMainFunctionPeriod should be assigned a value which is optimal regarding all of the timers configured for CanTp in TX and RX data transfer i.e. the differences from the configured timing should be as small as possible. Please note: This period shall be the same as call cycle time of the periodic task were CanTp Main function is called.

of post-build loadable implementation using static memory allocation.

**Parent Container** [CanTpConfig](#page-69-2)

**Type** EcucFloatParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: ECU

**Parent Container** [CanTpConfig](#page-69-2)

**Type** EcucIntegerParamDef

false

false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Range** 0 ..

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

<span id="page-70-0"></span>**10.2.3 CanTpGeneral**

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**SWS Item** [ECUC\_CanTp\_00278]

**Description** This container contains the general configuration parameters of the

CanTp\_ChangeParameterRequest Api for this Module.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Enable support for dynamic ID handling via N-PDU MetaData.

72 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Name** CanTpDynIdSupport [ECUC\_CanTp\_00302]

**Name** CanTpDevErrorDetect [ECUC\_CanTp\_00239]

<span id="page-71-1"></span><span id="page-71-0"></span>CanTp module.

**Description** This parameter, if set to true, enables the

**Name** CanTpChangeParameterApi [ECUC\_CanTp\_00299]

**Container Name** CanTpGeneral

**Parent Container** [CanTpGeneral](#page-71-1)

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-71-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-71-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 0..1

**Default Value** false

**Post-Build Variant**

**Multiplicity**

**Type** EcucBooleanParamDef

false

**Parent Container** [CanTp](#page-69-3)

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-71-1)

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-71-1)

**Type** EcucBooleanParamDef

false

false

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default Value** true

**Multiplicity** 0..1

**Default Value** false

**Scope / Dependency** scope: local

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Value Configuration**

false

**Description** Enable support for CAN FD frames.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Name** CanTpFlexibleDataRateSupport [ECUC\_CanTp\_00305]

**Link time** – **Post-build time** –

**Name** CanTpGenericConnectionSupport [ECUC\_CanTp\_00303]

**Description** Enable support for the handling of generic connections using N-SDUs with MetaData. Requires CanTpDynIdSupport.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Requires CanTpDynIdSupport.

73 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Value**

**Class**

**Class**

**Multiplicity**

**Name** CanTpPaddingByte [ECUC\_CanTp\_00298]

**Description** Used for the initialization of unused bytes with a certain value

**Link time** – **Post-build time** –

**Name** CanTpReadParameterApi [ECUC\_CanTp\_00300]

for this module.

**Name** CanTpVersionInfoApi [ECUC\_CanTp\_00283]

configuration parameter.

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Description** This parameter, if set to true, enables the CanTp\_ReadParameterApi

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The function CanTp\_GetVersionInfo is configurable (On/Off) by this

**Pre-compile time** X All Variants

74 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Parent Container** [CanTpGeneral](#page-71-1)

**Type** EcucIntegerParamDef

<span id="page-73-0"></span>false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-71-1)

**Scope / Dependency** scope: local

**Parent Container** [CanTpGeneral](#page-71-1)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Value**

**Class**

**Default Value** false

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Figure 10.2: CanTpGeneral configuration overview**

**Description** This container contains the configuration parameters of the CanTp

**Link time** –

[CanTpRxNSdu](#page-75-1) 0..\* The following parameters needs to be configured for

75 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

each CAN N-SDU that the CanTp module receives via the CanTpChannel. This N-SDU produces meta data

items of type SOURCE\_ADDRESS\_16,

**No Included Containers**

<span id="page-74-0"></span>**10.2.4 CanTpChannel**

**Post-Build Variant**

**Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_CanTp\_00288]

<span id="page-74-1"></span>channel.

**Container Name Multiplicity Scope / Dependency**

true

**Container Name** CanTpChannel **Parent Container** [CanTpConfig](#page-69-2)

each CAN N-SDU that the CanTp module transmits via the CanTpChannel. This N-SDU consumes meta data

items of type SOURCE\_ADDRESS\_16,

TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

[CanTpTxNSdu](#page-84-1) 0..\* The following parameters needs to be configured for

**Figure 10.3: CanTpChannel configuration overview**

**Description** The following parameters needs to be configured for each CAN N-SDU

76 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Link time** –

<span id="page-75-1"></span>that the CanTp module receives via the CanTpChannel. This N-SDU

produces meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-75-0"></span>**10.2.5 CanTpRxNSdu**

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**SWS Item** [ECUC\_CanTp\_00137]

true

**Container Name** CanTpRxNSdu **Parent Container** [CanTpChannel](#page-74-1)

**Name** CanTpBs [ECUC\_CanTp\_00276]

true

true

**Name** CanTpNar [ECUC\_CanTp\_00277]

true

true

**Description** Sets the number of N-PDUs the CanTp receiver allows the sender to

ISO 15765-2 specification.

**Link time** –

**Link time** –

**Link time** –

**Link time** –

77 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Description** Value in seconds of the N\_Ar timeout. N\_Ar is the time for transmission

of a CAN frame (any N\_PDU) on the receiver side.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

send, before waiting for an authorization to continue transmission of the following N-PDUs.For further details on this parameter value see

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucIntegerParamDef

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

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Name** CanTpNbr [ECUC\_CanTp\_00245]

next FC.

true

**Name** CanTpNcr [ECUC\_CanTp\_00279]

true

true

**Description** Value in seconds of the performance requirement for (N\_Br + N\_Ar).

**Link time** –

**Link time** –

**Link time** –

78 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Description** Value in seconds of the N\_Cr timeout. N\_Cr is the time until reception of the next Consecutive Frame N\_PDU.

N\_Br is the elapsed time between the receiving indication of a FF or CF or the transmit confirmation of a FC, until the transmit request of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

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

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Name** CanTpRxAddressingFormat [ECUC\_CanTp\_00281]

**Range** CANTP\_EXTENDED Extended addressing format

**Link time** – **Post-build time** –

**Description** Declares which communication addressing mode is supported for this

RxNSdu. Definition of Enumeration values: CanTpStandard to use normal addressing format. CanTpExtended to use extended addressing format. CanTpMixed to use mixed 11 bit addressing format. CanTpNormalFixed to use normal fixed addressing format.

CanTpMixed29Bit to use mixed 29 bit addressing format.

CANTP\_MIXED Mixed 11 bit addressing format CANTP\_MIXED29BIT Mixed 29 bit addressing format CANTP\_NORMALFIXED Normal fixed addressing format CANTP\_STANDARD Normal addressing format

**Pre-compile time** X All Variants

**Description** Unique identifier user by the upper layer to call CanTp\_CancelReceive,

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

79 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Link time** – **Post-build time** –

CanTp\_ChangeParameter and CanTp\_ReadParameter.

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucEnumerationParamDef

false

**Name** CanTpRxNSduId [ECUC\_CanTp\_00301]

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Name** CanTpRxPaddingActivation [ECUC\_CanTp\_00249]

**Range** CANTP\_OFF Padding is not used

**Link time** –

<span id="page-79-0"></span>restricted to 8 byte N-PDUs.

Definition of enumeration values:

**Description** Defines if the receive frame uses padding or not. This parameter is

CanTpOn: The N-PDU received uses padding for SF, FC and the last

CanTpOff: The N-PDU received does not use padding for SF, CF and the last CF. (N-PDU length is dynamic - any valid DLC value). Note: The mandatory mapping to the next higher valid DLC value for N-PDUs

CF. (N-PDU length is always >= 8 bytes in case of CAN 2.0)

with a length > 8 bytes is not affected by this parameter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CANTP\_PHYSICAL Physical request type

**Pre-compile time** X All Variants

80 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

CANTP\_ON Padding is used

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Scope / Dependency** scope: local

**Type** EcucEnumerationParamDef

false

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Type** EcucEnumerationParamDef

true

**Name** CanTpRxTaType [ECUC\_CanTp\_00250]

**Description** Declares the communication type of this Rx N-SDU.

**Range** CANTP\_FUNCTIONAL Functional request type

**Link time** – **Post-build time** –

**Name** CanTpRxWftMax [ECUC\_CanTp\_00251]

**Description** This parameter indicates how many Flow Control wait N-PDUs can be

**Link time** –

**Link time** –

**Description** Sets the duration of the minimum time the CanTp sender shall wait

**Link time** –

**Link time** –

81 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

between the transmissions of two CF N-PDUs.

not transmitted inside the FC protocol data unit.

consecutively transmitted by the receiver. It is local to the node and is

CanTpRxWftMax is used to avoid sender nodes being potentially hooked-up in case of a temporarily reception inability on the part of the receiver nodes, whereby the sender could be waiting continuously.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

For further details on this parameter value see ISO 15765-2

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucIntegerParamDef

true

true

**Name** CanTpSTmin [ECUC\_CanTp\_00252]

specification.

true

true

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

with AddressingFormat CANTP\_MIXED or

with RxTaType CANTP\_PHYSICAL and

for each TxNSdu with AddressingFormat

for each RxNSdu with AddressingFormat

When DynIdSupport is enabled and

When DynIdSupport is enabled and

CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required

CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

with AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required

CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

to a PDU. This N-PDU consumes a meta data item of

to a PDU. This N-PDU produces a meta data item of

GenericConnectionSupport is not enabled, this container is also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or

GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or

**Name** CanTpRxNSduRef [ECUC\_CanTp\_00241]

**Link time** –

[CanTpNAe](#page-94-1) 0..1 This container is required for each RxNSdu and TxNSdu

[CanTpNSa](#page-93-1) 0..1 This container is required for each RxNSdu and TxNSdu

CANTP\_MIXED29BIT.

CANTP\_MIXED29BIT.

CANTP\_MIXED29BIT.

[CanTpRxNPdu](#page-83-1) 1 Used for grouping of the ID of a PDU and the Reference

type CAN\_ID\_32. [CanTpTxFcNPdu](#page-82-1) 0..1 Used for grouping of the ID of a PDU and the Reference

type CAN\_ID\_32.

82 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[CanTpNTa](#page-92-1) 0..1 This container is required for each RxNSdu and TxNSdu

**Description** Reference to a Pdu in the COM-Stack.

true

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [CanTpRxNSdu](#page-75-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

**Value**

**Class**

**Figure 10.4: CanTpRxNSdu configuration overview**

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This

83 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-82-1"></span>N-PDU produces a meta data item of type CAN\_ID\_32.

<span id="page-82-0"></span>**10.2.6 CanTpTxFcNPdu**

**Configuration Parameters**

**SWS Item** [ECUC\_CanTp\_00259] **Container Name** CanTpTxFcNPdu **Parent Container** [CanTpRxNSdu](#page-75-1)

**Name** CanTpTxFcNPduConfirmationPduId [ECUC\_CanTp\_00287]

**Link time** – **Post-build time** –

**Link time** –

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This

84 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-83-1"></span>N-PDU consumes a meta data item of type CAN\_ID\_32.

**Name** CanTpTxFcNPduRef [ECUC\_CanTp\_00260]

**Description** Reference to a Pdu in the COM-Stack.

true

**Description** Handle Id to be used by the CanIf to confirm the transmission of the CanTpTxFcNPdu to the CanIf module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanTpTxFcNPdu](#page-82-1)

false

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-83-0"></span>**10.2.7 CanTpRxNPdu**

**Configuration Parameters**

**Value**

**Class**

**Parent Container** [CanTpTxFcNPdu](#page-82-1)

**Type** Reference to Pdu

**SWS Item** [ECUC\_CanTp\_00256]

**Container Name** CanTpRxNPdu **Parent Container** [CanTpRxNSdu](#page-75-1)

**Name** CanTpRxNPduId [ECUC\_CanTp\_00258]

false

**Name** CanTpRxNPduRef [ECUC\_CanTp\_00257]

**Description** Reference to a Pdu in the COM-Stack.

true

CanTpRxNSduId.

**Description** The N-PDU identifier attached to the RxNsdu is identified by

data byte of SF or FF frames).

**Link time** – **Post-build time** –

**Link time** –

**Description** The following parameters needs to be configured for each CAN N-SDU

85 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

Each RxNsdu identifier is linked to only one SF/FF/CF N-PDU identifier. Nevertheless, in the case of extended or mixed addressing format, the same N-PDU identifier can be used for several N-SDU identifiers. The distinction is made by the N\_TA or N\_AE value (first

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-84-1"></span>that the CanTp module transmits via the CanTpChannel. This N-SDU

consumes meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

**Parent Container** [CanTpRxNPdu](#page-83-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanTpRxNPdu](#page-83-1)

**Type** Reference to Pdu

**SWS Item** [ECUC\_CanTp\_00138]

true

**Container Name** CanTpTxNSdu **Parent Container** [CanTpChannel](#page-74-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-84-0"></span>**10.2.8 CanTpTxNSdu**

**Post-Build Variant**

**Multiplicity**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

of a CAN frame (any N\_PDU) on the part of the sender.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** –

**Link time** –

**Link time** –

**Link time** –

86 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Description** Value in seconds of the N\_Bs timeout. N\_Bs is the time of transmission until reception of the next Flow Control N\_PDU.

**Description** Value in second of the N\_As timeout. N\_As is the time for transmission

**Name** CanTpNas [ECUC\_CanTp\_00263]

true

**Name** CanTpNbs [ECUC\_CanTp\_00264]

true

true

**Multiplicity**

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

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Type** EcucFloatParamDef

**Name** CanTpNcs [ECUC\_CanTp\_00265]

true

true

**Name** CanTpTc [ECUC\_CanTp\_00282]

false

**Description** Switch for enabling Transmit Cancellation.

**Description** Value in seconds of the performance requirements relating to N\_Cs.

**Link time** –

**Link time** –

the Tx data of a Consecutive Frame N\_PDU.

CanTpNcs is the time in which CanTp is allowed to request from PduR

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-86-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Description** Declares which communication addressing format is supported for this

87 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

TxNSdu. Definition of Enumeration values: CanTpStandard to use normal addressing format. CanTpExtended to use extended addressing format. CanTpMixed to use mixed 11 bit addressing format. CanTpNormalFixed to use normal fixed addressing format.

CanTpMixed29Bit to use mixed 29 bit addressing format.

CANTP\_MIXED Mixed 11 bit addressing format CANTP\_MIXED29BIT Mixed 29 bit addressing format

**Link time** – **Post-build time** –

**Name** CanTpTxAddressingFormat [ECUC\_CanTp\_00262]

**Range** CANTP\_EXTENDED Extended addressing format

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

CANTP\_NORMALFIXED Normal fixed addressing format CANTP\_STANDARD Normal addressing format

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Unique identifier to a structure that contains all useful information to process the transmission of a TxNsdu.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Defines if the transmit frame use padding or not. This parameter is

CanTpOn The transmit N-PDU uses padding for SF, FC and the last

CanTpOff The transmit N-PDU does not use padding for SF, CF and the last CF. (N-PDU length is dynamic - any valid DLC value). Note: The mandatory mapping to the next higher valid DLC value for N-PDUs

CF. (N-PDU length is always 8 bytes in case of CAN 2.0)

with a length > 8 bytes is not affected by this parameter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CANTP\_ON Padding is used

88 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Name** CanTpTxPaddingActivation [ECUC\_CanTp\_00269]

**Range** CANTP\_OFF Padding is not used

**Link time** –

<span id="page-87-0"></span>restricted to 8 byte N-PDUs.

Definition of Enumeration values:

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Type** EcucEnumerationParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

false

**Name** CanTpTxNSduId [ECUC\_CanTp\_00268]

false

**Value**

**Class**

Enumeration values: CanTpPhysical. Used for 1:1 communication.

CanTpFunctional. Used for 1:n communication.

CANTP\_PHYSICAL Physical request type

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

with AddressingFormat CANTP\_MIXED or

with RxTaType CANTP\_PHYSICAL and

for each TxNSdu with AddressingFormat

When DynIdSupport is enabled and

CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required

CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNSdu](#page-84-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**Included Containers**

**Value**

**Class**

**Type** EcucEnumerationParamDef

false

**Name** CanTpTxNSduRef [ECUC\_CanTp\_00261]

**Description** Reference to a Pdu in the COM-Stack.

true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** CanTpTxTaType [ECUC\_CanTp\_00270]

**Description** Declares the communication type of this TxNsdu.

**Range** CANTP\_FUNCTIONAL Functional request type

**Link time** – **Post-build time** –

**Link time** –

[CanTpNAe](#page-94-1) 0..1 This container is required for each RxNSdu and TxNSdu

[CanTpNSa](#page-93-1) 0..1 This container is required for each RxNSdu and TxNSdu

CANTP\_MIXED29BIT.

CANTP\_MIXED29BIT.

89 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

with AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required

CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

to a PDU. This N-PDU consumes a meta data item of

to a PDU. This N-PDU produces a meta data item of

GenericConnectionSupport is not enabled, this container is also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or

for each RxNSdu with AddressingFormat

When DynIdSupport is enabled and

CANTP\_MIXED29BIT.

[CanTpRxFcNPdu](#page-91-1) 0..1 Used for grouping of the ID of a PDU and the Reference

type CAN\_ID\_32. [CanTpTxNPdu](#page-90-1) 1 Used for grouping of the ID of a PDU and the Reference

type CAN\_ID\_32.

90 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

[CanTpNTa](#page-92-1) 0..1 This container is required for each RxNSdu and TxNSdu

**Figure 10.5: CanTpTxNSdu configuration overview**

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This

91 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-90-1"></span>N-PDU produces a meta data item of type CAN\_ID\_32.

<span id="page-90-0"></span>**10.2.9 CanTpTxNPdu**

**Configuration Parameters**

**SWS Item** [ECUC\_CanTp\_00274]

**Container Name** CanTpTxNPdu **Parent Container** [CanTpTxNSdu](#page-84-1)

**Name** CanTpTxNPduConfirmationPduId [ECUC\_CanTp\_00286]

**Link time** – **Post-build time** –

**Link time** –

**Description** Used for grouping of the ID of a PDU and the Reference to a PDU. This

92 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-91-1"></span>N-PDU consumes a meta data item of type CAN\_ID\_32.

**Description** Handle Id to be used by the CanIf to confirm the transmission of the CanTpTxNPdu to the CanIf module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanTpTxNPdu](#page-90-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanTpTxNPdu](#page-90-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

**No Included Containers**

<span id="page-91-0"></span>**10.2.10 CanTpRxFcNPdu**

**Configuration Parameters**

**SWS Item** [ECUC\_CanTp\_00271] **Container Name** CanTpRxFcNPdu **Parent Container** [CanTpTxNSdu](#page-84-1)

**Value**

**Class**

false

**Name** CanTpTxNPduRef [ECUC\_CanTp\_00275]

**Description** Reference to a Pdu in the COM-Stack.

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Name** CanTpRxFcNPduId [ECUC\_CanTp\_00273]

CanTpTxNSduId.

frames).

false

**Description** N-PDU identifier attached to the FC N-PDU of this TxNsdu identified by

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-92-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Link time** –

93 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Name** CanTpRxFcNPduRef [ECUC\_CanTp\_00272]

**Description** Reference to a Pdu in the COM-Stack.

true

Each TxNsdu identifier is linked to one Rx FC N-PDU identifier only. However, in the case of extended addressing format, the same FC N-PDU identifier can be used for several N-SDU identifiers. The distinction is made by means of the N\_TA value (first data byte of FC

**Parent Container** [CanTpRxFcNPdu](#page-91-1)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency**

<span id="page-92-0"></span>**10.2.11 CanTpNTa**

**No Included Containers**

**Value**

**Class**

**Parent Container** [CanTpRxFcNPdu](#page-91-1)

**Type** Reference to Pdu

**SWS Item** [ECUC\_CanTp\_00139]

**Parent Container** [CanTpRxNSdu,](#page-75-1) [CanTpTxNSdu](#page-84-1)

**Container Name** CanTpNTa

**Description** This container is required for each RxNSdu and TxNSdu with

**Description** This parameter contains the transport protocol target address value.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This container is required for each RxNSdu and TxNSdu with

**Description** This parameter contains the transport protocol source address value.

94 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

<span id="page-93-1"></span>RxTaType CANTP\_PHYSICAL and CanTpAddressingFormat

also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with

CANTP\_EXTENDED. When DynIdSupport is enabled, this container is

AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

**Name** CanTpNTa [ECUC\_CanTp\_00255]

false

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-93-0"></span>**10.2.12 CanTpNSa**

**Configuration Parameters**

**Multiplicity** 1

**Value**

**Class**

**Parent Container** [CanTpNTa](#page-92-1)

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Container Name** CanTpNSa

**Parent Container** [CanTpNSa](#page-93-1)

**Range** 0 .. 255

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_CanTp\_00253]

**Parent Container** [CanTpRxNSdu,](#page-75-1) [CanTpTxNSdu](#page-84-1)

**Name** CanTpNSa [ECUC\_CanTp\_00254]

**Type** EcucIntegerParamDef

AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with

enabled, this container is also required for each TxNSdu with

AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not

AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-94-0"></span>**10.2.13 CanTpNAe**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Container Name** CanTpNAe

**Parent Container** [CanTpNAe](#page-94-1)

**SWS Item** [ECUC\_CanTp\_00284]

**Parent Container** [CanTpRxNSdu,](#page-75-1) [CanTpTxNSdu](#page-84-1)

**Name** CanTpNAe [ECUC\_CanTp\_00285]

value.

false

**Type** EcucIntegerParamDef

false

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This container is required for each RxNSdu and TxNSdu with

**Description** This parameter contains the transport protocol address extension

**Pre-compile time** X All Variants

95 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**Link time** – **Post-build time** –

<span id="page-94-1"></span>AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

**Value**

**Class**

**Figure 10.6: CanTpNTa, CanTpNSa and CanTpNAe configuration overview**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

<span id="page-95-2"></span>**[SWS\_CanTp\_00327]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00344,](#page-18-3) [SRS\\_BSW\\_00404,](#page-19-4) [SRS\\_BSW\\_00405,](#page-19-5) [SRS\\_BSW\\_00170,](#page-18-4) [SRS\\_BSW\\_00419,](#page-20-3) [SRS\\_BSW\\_00383,](#page-19-6) [SRS\\_BSW\\_00397,](#page-19-7) [SRS\\_BSW\\_00398,](#page-19-8) [SRS\\_-](#page-19-9) [BSW\\_00399,](#page-19-9) [SRS\\_BSW\\_00400,](#page-19-10) [SRS\\_BSW\\_00375,](#page-19-11) [SRS\\_BSW\\_00416,](#page-20-4) [SRS\\_-](#page-18-5) [BSW\\_00168,](#page-18-5) [SRS\\_BSW\\_00423,](#page-20-5) [SRS\\_BSW\\_00427,](#page-20-6) [SRS\\_BSW\\_00428,](#page-20-7) [SRS\\_-](#page-20-8) [BSW\\_00429,](#page-20-8) [SRS\\_BSW\\_00432,](#page-20-9) [SRS\\_BSW\\_00433,](#page-20-10) [SRS\\_BSW\\_00422,](#page-20-11) [SRS\\_-](#page-20-12) [BSW\\_00417,](#page-20-12) [SRS\\_BSW\\_00161,](#page-17-6) [SRS\\_BSW\\_00162,](#page-18-6) [SRS\\_BSW\\_00415,](#page-20-13) [SRS\\_-](#page-18-7) [BSW\\_00325,](#page-18-7) [SRS\\_BSW\\_00342,](#page-18-8) [SRS\\_BSW\\_00413,](#page-20-14) [SRS\\_BSW\\_00347,](#page-19-12) [SRS\\_-](#page-18-9) [BSW\\_00307,](#page-18-9) [SRS\\_BSW\\_00314,](#page-18-10) [SRS\\_BSW\\_00361,](#page-19-13) [SRS\\_BSW\\_00328,](#page-18-11) [SRS\\_-](#page-19-14) [BSW\\_00378,](#page-19-14) [SRS\\_BSW\\_00172,](#page-18-12) [SRS\\_BSW\\_00010,](#page-17-7) [SRS\\_BSW\\_00321,](#page-18-13) [SRS\\_-](#page-18-14)*

96 of 96 Document ID 14: AUTOSAR\_SWS\_CANTransportLayer

**No Included Containers**

<span id="page-95-0"></span>**10.3 Published Information**

*[BSW\\_00341,](#page-18-14) [SRS\\_BSW\\_00334\)](#page-18-15)*

<span id="page-95-1"></span>**A Not applicable requirements**