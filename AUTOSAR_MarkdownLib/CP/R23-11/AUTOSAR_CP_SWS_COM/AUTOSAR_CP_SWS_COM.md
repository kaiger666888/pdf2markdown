• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Added support for independent

• minor corrections / clarifications /

• minor corrections / clarifications /

• MetaData handling above RTE

• BSW Multicore Distribution as draft

• minor corrections / clarifications /

• Changed Document Status from Final to

• Removed I-PDU counter and I-PDU

development of CP Software Clusters

• BSW Multicore Distribution (CONC\_643)

• Removed obsolete elements

editorial changes

editorial changes

editorial changes

editorial changes

(CONC\_650)

(CONC\_643)

published

5

1 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

editorial changes

replication

**Document Title** Specification of Communication

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 15

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

AUTOSAR Release 3 style

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• updated TX-confirmation handling

• revised Signal Based Gateway

• Com-Stack API harmonization

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• added support for Sender/ Receiver

• Several correction, clarifications and

• Removed TP-restriction for dynamic

• Added parameter to globally enable or disable the cancellation support

harmonization with the other COM Stack

• Many bug fixes, clarifications and

• Removed chapter(s) on change

• No major functional changes or

• updated to support CAN FD

Serialization

• minor corrections

editioral changes

improvements

length I-PDUs

modules

5

2 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

• Editorial changes

documentation

• reverted I-PDU group control APIs to

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Reworked according to the new SWS

• added support for postbuild loadable

• harmonization of COM-Stack APIs

• many corrections and clarifications

• Several minor changes and bugfixes

• Clarification and minor extensions of transmission mode usage and activation

• Clarification and extension of transfer

• Added retry mechanism for failed

• corrections / clarifications / editorial changes; For details please refer to the

• Added support for large data types

• Added support for communication

• Revised mode management interface

based on SWS improvement, validation

• Removed Figure 19, which was included

• Many clarifications and corrections

and conformance test activities

• Legal disclaimer revised

• Legal disclaimer revised

transmission requests

ChangeDocumentation

BSW General

configuration

properties

protection

twice

5

3 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

(TP-APIs & callouts)

4

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

• Removal of Internal Communication

• Revision of AUTOSAR COM MODULE

• Revision of Signal Gateway configuration

• Enhanced maximal I-PDU length for

• Harmonization of callback-interface to

• Document meta information extended

• Clarifications of requirements throughout

• Document structure adapted to common

• Major updates in configuration, error handling, filtering, transmission mode switches, callouts, updatebits, deadline

• Clarifications and bug fixes

• Small layout adaptations made

the whole document. Chapter 11 contains a detailed list of the made modifications. No new major features

were added since release 2.0.

• "Advice for users" revised

• Legal disclaimer revised

• "Revision Information" added

Release 2.0 SWS Template.

• Integration of signal gateway

monitoring and initialization

4

feature

FlexRay

RTE

configuration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

Administration

Administration • Initial release

4 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-10-0) 11

[2 Acronyms, Abbreviations, and Definitions](#page-11-0) 12

[3 Related documentation](#page-13-0) 14

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-18-0) 19

[7 Functional specification](#page-24-0) 25

[7.1 Introduction](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2 General Functionality](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 AUTOSAR COM basis](#page-24-3) . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.2 Signal Values](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.3 Endianness Conversion and Sign Extension](#page-26-0) . . . . . . . . . 27 [7.2.4 Filtering](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.5 Signal Gateway](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3 Normal Operation](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.1 Start-Up Behavior](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.1.1 Preconditions](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.1.2 Initialization](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . 32 [7.3.1.3 Initialization of Not Used Areas of an I-PDU](#page-31-4) . . . . . 32 [7.3.1.4 Initialization of Signals and Update-Bits](#page-32-0) . . . . . . . 33 [7.3.1.5 Initialization of I-PDU Groups](#page-32-1) . . . . . . . . . . . . . 33 [7.3.2 De-Initialization](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3.3 Communication Modes](#page-32-3) . . . . . . . . . . . . . . . . . . . . . 33 [7.3.3.1 Transfer Properties and I-PDU Transmission Mode](#page-33-0) . 34

[7.3.3.2 Selection of the Transmission Mode for one specific](#page-35-0)

6 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[7.3.3.3 Signal Flow and Transmission Mode Selection](#page-37-0) . . . . 38 [7.3.3.4 Replication of Signal Transmission Requests](#page-39-0) . . . . 40 [7.3.3.5 Retry Failed Transmission Requests](#page-40-0) . . . . . . . . . 41

[I-PDU](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[2.1 Acronyms and Abbreviations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2 Definitions](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents & related standards and norms](#page-13-1) . . . . . . . . . . . . 14 [3.2 Related specification](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16

[5.1 PDU Router](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 Com Users](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2.1 Runtime Environment \(RTE\)](#page-17-1) . . . . . . . . . . . . . . . . . . 18 [5.2.2 SwCluC](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

**Contents**

[7.3.4 Signal Invalidation](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.3.4.1 Transmission of an Invalidated Signal](#page-41-1) . . . . . . . . . 42 [7.3.4.2 Reception of an Invalidated Signal](#page-41-2) . . . . . . . . . . 42 [7.3.5 Handling of I-PDUs](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . 43 [7.3.5.1 I-PDU Group Definitions](#page-42-1) . . . . . . . . . . . . . . . . 43 [7.3.5.2 Starting of I-PDU Groups](#page-43-0) . . . . . . . . . . . . . . . 44 [7.3.5.3 Stopping of I-PDU Groups](#page-45-0) . . . . . . . . . . . . . . . 46 [7.3.5.4 Signal Indication \(Unpacking of I-PDUs\)](#page-46-0) . . . . . . . 47 [7.3.5.5 Minimum Delay Timer \(MDT\)](#page-48-0) . . . . . . . . . . . . . 49 [7.3.6 Deadline Monitoring](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . 50 [7.3.6.1 Reception Deadline Monitoring](#page-49-1) . . . . . . . . . . . . 50 [7.3.6.2 Transmission Deadline Monitoring](#page-52-0) . . . . . . . . . . 53 [7.3.7 Notification handling](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [7.4 Signal Groups - Complex Data Types](#page-54-1) . . . . . . . . . . . . . . . . . . . 55 [7.4.1 Initialization](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.4.2 Transmission](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.4.3 Reception](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.4.4 Notifications](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [7.4.5 Attributes of a Signal Group](#page-56-2) . . . . . . . . . . . . . . . . . . . 57 [7.4.6 UINT8-array based access to signal groups](#page-57-0) . . . . . . . . . . 58 [7.4.6.1 Basic functionality](#page-58-0) . . . . . . . . . . . . . . . . . . . 59 [7.4.6.2 Initialization](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [7.4.6.3 Transmission](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . 60 [7.4.6.4 Reception](#page-59-2) . . . . . . . . . . . . . . . . . . . . . . . . 60

[7.5 Large Data Types](#page-59-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [7.5.1 Transmission of Large Signals / I-PDUs](#page-60-0) . . . . . . . . . . . . 61 [7.5.2 Reception of Large Signals / I-PDUs](#page-61-0) . . . . . . . . . . . . . . 62 [7.6 Dynamic Length Signals](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [7.6.1 Transmission of Dynamic Length Signals / I-PDUs](#page-62-0) . . . . . . 63 [7.6.2 Reception of Dynamic Length Signals / I-PDUs](#page-63-0) . . . . . . . . 64 [7.7 MetaData Handling](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [7.8 Interface between AUTOSAR COM Module and the PDU Router](#page-63-2) . . . 64 [7.9 Update-Bits](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [7.9.1 Sender Side](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [7.9.2 Receiver Side](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.10 Signal Gateway](#page-66-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 67 [7.10.1 Dealing with Signals](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [7.10.2 Dealing with Group Signals](#page-67-1) . . . . . . . . . . . . . . . . . . . 68 [7.10.3 Routing of Out-Timed Signals and Signal Groups](#page-68-0) . . . . . . 69 [7.10.4 Handling of Update-Bits](#page-68-1) . . . . . . . . . . . . . . . . . . . . . 69 [7.10.5 Decoupling Signal Gateway](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [7.11 Error Classification](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.11.1 Development Errors](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . . 71 [7.11.2 Runtime Errors](#page-70-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.11.3 Transient Faults](#page-70-3) . . . . . . . . . . . . . . . . . . . . . . . . . 71 [7.11.4 Production Errors](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72

7 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[7.11.5 Extended Production Errors](#page-71-1) . . . . . . . . . . . . . . . . . . . 72 [7.12 AUTOSAR COM Module's Interaction Model](#page-71-2) . . . . . . . . . . . . . . . 72 [7.13 Multicore Distribution](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75 [7.14 Software Cluster Connection Layer \(SwCluC\)](#page-75-0) . . . . . . . . . . . . . . 76 [7.15 Security Events](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[8 API specification](#page-78-0) 79

8 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[8.1 Imported types](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2 Type definitions](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2.1 Com\\_StatusType](#page-78-3) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.2.2 Com\\_SignalIdType](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.2.3 Com\\_SignalGroupIdType](#page-79-1) . . . . . . . . . . . . . . . . . . . . 80 [8.2.4 Com\\_IpduGroupIdType](#page-79-2) . . . . . . . . . . . . . . . . . . . . . 80 [8.2.5 Com\\_ConfigType](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3 Function definitions](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.1 Return Codes](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.3.2 Start-Up and Control Services](#page-81-0) . . . . . . . . . . . . . . . . . 82 [8.3.2.1 Com\\_Init](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.3.2.2 Com\\_DeInit](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [8.3.2.3 Com\\_IpduGroupStart](#page-82-1) . . . . . . . . . . . . . . . . . 83 [8.3.2.4 Com\\_IpduGroupStop](#page-83-0) . . . . . . . . . . . . . . . . . . 84 [8.3.2.5 Com\\_EnableReceptionDM](#page-83-1) . . . . . . . . . . . . . . . 84 [8.3.2.6 Com\\_DisableReceptionDM](#page-84-0) . . . . . . . . . . . . . . 85 [8.3.2.7 Com\\_GetStatus](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [8.3.2.8 Com\\_GetVersionInfo](#page-85-0) . . . . . . . . . . . . . . . . . . 86 [8.3.3 Communication Services](#page-85-1) . . . . . . . . . . . . . . . . . . . . 86 [8.3.3.1 Com\\_SendSignal](#page-85-2) . . . . . . . . . . . . . . . . . . . . 86 [8.3.3.2 Com\\_SendDynSignal](#page-86-0) . . . . . . . . . . . . . . . . . 87 [8.3.3.3 Com\\_ReceiveSignal](#page-87-0) . . . . . . . . . . . . . . . . . . 88 [8.3.3.4 Com\\_ReceiveDynSignal](#page-88-0) . . . . . . . . . . . . . . . . 89 [8.3.3.5 Com\\_SendSignalGroup](#page-88-1) . . . . . . . . . . . . . . . . 89 [8.3.3.6 Com\\_ReceiveSignalGroup](#page-89-0) . . . . . . . . . . . . . . . 90 [8.3.3.7 Com\\_SendSignalGroupArray](#page-90-0) . . . . . . . . . . . . . 91 [8.3.3.8 Com\\_ReceiveSignalGroupArray](#page-91-0) . . . . . . . . . . . 92 [8.3.3.9 Com\\_ReceiveSignalWithMetaData](#page-92-0) . . . . . . . . . . 93 [8.3.3.10 Com\\_ReceiveDynSignalWithMetaData](#page-92-1) . . . . . . . . 93 [8.3.3.11 Com\\_ReceiveSignalGroupWithMetaData](#page-93-0) . . . . . . 94 [8.3.3.12 Com\\_ReceiveSignalGroupArrayWithMetaData](#page-94-0) . . . 95 [8.3.3.13 Com\\_SendSignalWithMetaData](#page-94-1) . . . . . . . . . . . . 95 [8.3.3.14 Com\\_SendDynSignalWithMetaData](#page-95-0) . . . . . . . . . 96 [8.3.3.15 Com\\_SendSignalGroupWithMetaData](#page-96-0) . . . . . . . . 97 [8.3.3.16 Com\\_SendSignalGroupArrayWithMetaData](#page-96-1) . . . . . 97 [8.3.3.17 Com\\_InvalidateSignal](#page-97-0) . . . . . . . . . . . . . . . . . 98 [8.3.3.18 Com\\_InvalidateSignalGroup](#page-98-0) . . . . . . . . . . . . . . 99 [8.3.3.19 Com\\_TriggerIPDUSend](#page-98-1) . . . . . . . . . . . . . . . . 99 [8.3.3.20 Com\\_TriggerIPDUSendWithMetaData](#page-99-0) . . . . . . . . 100

[8.3.3.21 Com\\_SwitchIpduTxMode](#page-100-0) . . . . . . . . . . . . . . . 101

[8.4 Callback Functions and Notifications](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [8.4.1 Com\\_TriggerTransmit](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . 102 [8.4.2 Com\\_RxIndication](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.4.3 Com\\_TpRxIndication](#page-103-0) . . . . . . . . . . . . . . . . . . . . . . 104 [8.4.4 Com\\_TxConfirmation](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . 105 [8.4.5 Com\\_TpTxConfirmation](#page-104-1) . . . . . . . . . . . . . . . . . . . . . 105 [8.4.6 Com\\_StartOfReception](#page-105-0) . . . . . . . . . . . . . . . . . . . . . 106 [8.4.7 Com\\_CopyRxData](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107 [8.4.8 Com\\_CopyTxData](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . 108 [8.5 Scheduled functions](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [8.5.1 Com\\_MainFunctionRx](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . 109 [8.5.2 Com\\_MainFunctionTx](#page-108-2) . . . . . . . . . . . . . . . . . . . . . . 109 [8.5.3 Com\\_MainFunctionRouteSignals](#page-109-0) . . . . . . . . . . . . . . . . 110 [8.6 Expected interfaces](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.1 Mandatory interfaces](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.2 Optional interfaces](#page-110-2) . . . . . . . . . . . . . . . . . . . . . . . . 111 [8.6.3 Configurable interfaces](#page-111-0) . . . . . . . . . . . . . . . . . . . . . 112 [8.6.3.1 Callback / Notification Functions](#page-111-1) . . . . . . . . . . . 112 [8.6.3.2 I-PDU Callout Functions](#page-115-0) . . . . . . . . . . . . . . . . 116

[9 Sequence diagrams](#page-118-0) 119

[9.2 Confirmation Handling between the PDU Router, the AUTOSAR COM](#page-119-0)

[9.3 Indication Handling between the PDU Router, the AUTOSAR COM](#page-120-0)

[10 Configuration specification](#page-121-0) 122

9 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[10.1 How to read this chapter](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [10.2 Containers and configuration parameters](#page-121-2) . . . . . . . . . . . . . . . . . 122 [10.2.1 Configuration of the AUTOSAR COM Module](#page-121-3) . . . . . . . . . 122 [10.2.2 Com](#page-123-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.3 ComGeneral](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.4 ComConfig](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [10.2.5 ComMainFunctionRx](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . 130 [10.2.6 ComMainFunctionTx](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . 131 [10.2.7 ComMainFunctionRouteSignals](#page-132-0) . . . . . . . . . . . . . . . . 133 [10.2.8 ComFilter](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [10.2.9 ComIPdu](#page-138-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 139 [10.2.10 ComTxIPdu](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.2.11 ComMetaDataDefaultItem](#page-146-0) . . . . . . . . . . . . . . . . . . . 147 [10.2.12 ComIPduGroup](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . 149 [10.2.13 ComSignal](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.14 ComSignalGroup](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . 161 [10.2.15 ComGroupSignal](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . 167 [10.2.16 ComTxMode](#page-172-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 173

[9.1 Interface between the AUTOSAR COM Module and the PDU Router](#page-118-1) . 119

[Module and the RTE](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120

[Module and the RTE](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121

[10.2.17 ComTxModeTrue](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . 176 [10.2.18 ComTxModeFalse](#page-175-1) . . . . . . . . . . . . . . . . . . . . . . . . 176 [10.2.19 ComGwMapping](#page-176-0) . . . . . . . . . . . . . . . . . . . . . . . . . 177 [10.2.20 ComGwSource](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 178 [10.2.21 ComGwSourceDescription](#page-177-1) . . . . . . . . . . . . . . . . . . . 178 [10.2.22 ComGwDestination](#page-181-0) . . . . . . . . . . . . . . . . . . . . . . . 182 [10.2.23 ComGwDestinationDescription](#page-181-1) . . . . . . . . . . . . . . . . . 182 [10.2.24 ComGwSignal](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 185 [10.2.25 ComUserModule](#page-185-0) . . . . . . . . . . . . . . . . . . . . . . . . . 186 [10.2.26 ComUserUriDefSet](#page-185-1) . . . . . . . . . . . . . . . . . . . . . . . 186 [10.2.27 ComUserModuleCnf](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . 187 [10.2.28 ComUserSignal](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . 188 [10.2.29 ComUserSignalGroup](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . 189 [10.2.30 ComUserCallback](#page-190-0) . . . . . . . . . . . . . . . . . . . . . . . . 191 [10.3 Configuration Rules](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [10.3.1 General Rules](#page-191-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 192 [10.3.2 Signal Configuration](#page-192-0) . . . . . . . . . . . . . . . . . . . . . . . 193 [10.3.3 Signal Group Configuration](#page-193-0) . . . . . . . . . . . . . . . . . . . 194 [10.3.4 Transmission Mode Configuration](#page-194-0) . . . . . . . . . . . . . . . 195 [10.3.5 Signal Gateway Configuration](#page-194-1) . . . . . . . . . . . . . . . . . 195 [10.3.6 Filter Configuration](#page-194-2) . . . . . . . . . . . . . . . . . . . . . . . 195 [10.3.7 Post Build Configuration](#page-194-3) . . . . . . . . . . . . . . . . . . . . . 195 [10.3.8 Dynamic Length I-PDU Configuration](#page-195-0) . . . . . . . . . . . . . 196 [10.3.9 Meta Data Configuration](#page-195-1) . . . . . . . . . . . . . . . . . . . . 196 [10.3.10 I-PDU Group Configuration](#page-195-2) . . . . . . . . . . . . . . . . . . . 196 [10.3.11 Configuration of Com Users](#page-195-3) . . . . . . . . . . . . . . . . . . 196 [10.3.11.1 ECUC Partition Specific Com User](#page-197-0) . . . . . . . . . . 198 [10.3.11.2 ECUC Partition Unspecific Com User](#page-197-1) . . . . . . . . . 198 [10.3.11.3 Relation to SwCluC Com Proxy](#page-198-0) . . . . . . . . . . . . 199

[10.4 Published Information](#page-198-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 199

[B.1 Use Case 1](#page-200-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 201 [B.2 Use Case 2](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 202 [B.3 Use Case 3](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 203 [B.4 Use Case 4](#page-203-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 204 [B.5 Use Case 5](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 206 [B.6 Use Case 6](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 207 [B.7 Use Case 7](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208

[A Not applicable requirements](#page-199-0) 200

[B Appendix](#page-200-0) 201

10 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-10-0"></span>**1 Introduction and functional overview**

tween its users (e.g. RTE, SwCluC) and the PDU Router, see [\[2\]](#page-13-3).

• Packing of AUTOSAR signals to I-PDUs to be transmitted

COM module are described in this document.

ter [7.2.5.](#page-30-0)

Main Features:

RTE, SwCluC)

• Replications of send requests

This specification is the AUTOSAR COM module Software Specification. It is based on the AUTOSAR COM SRS [\[1\]](#page-13-2). It specifies how the requirements of the AUTOSAR COM SRS shall be realized. That means that the functionality and the API of the AUTOSAR

Within the AUTOSAR Layered Architecture the AUTOSAR COM module is placed be-

The AUTOSAR COM module is derived from [\[3\]](#page-13-4). For details, see Chapter [7.2.1.](#page-24-3) The AUTOSAR COM module provides signal gateway functionality. For details, see Chap-

• Provision of signal oriented data interface for the users (e.g. RTE, SwCluC)

• Routing of signals from received I-PDUs into I-PDUs to become transmitted

• Communication transmission control (start / stop of I-PDU groups)

• Guarantee of minimum distances between transmit I-PDUs

• Monitoring of receive signals (signals timeout)

• Provision of init values and update indications

• Support of large and dynamic length data types

• Support of two different transmission modes per I-PDU

• Filter mechanisms for incoming signals

• Different notification mechanisms

• Byte order conversion

• Signal based gateway

• Sign extension

• Unpacking of received I-PDUs and provision of received signals to the users (e.g.

• Routing of signal groups from received I-PDUs into I-PDUs to become transmitted

11 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-11-0"></span>**2 Acronyms, Abbreviations, and Definitions**

DM Deadline Monitoring, for details see Chapter [7.3.6](#page-49-0)

The glossary below includes acronyms and abbreviations relevant to the COM module

AUTOSAR COM The AUTOSAR COM module is derived from [\[3\]](#page-13-4). For details, see Chapter [7.2.1.](#page-24-3)

I-PDU Interaction Layer Protocol Data Unit. An I-PDU carries signals, it is defined in [\[3\]](#page-13-4).

MDT A detailed description of the Minimum Delay Timer (MDT) can be found in [\[3\]](#page-13-4). See also Chapter [7.3.5.5.](#page-48-0) PDU Router The PDU Router is a module transferring I-PDUs from one module to another

**Table 2.1: Acronyms used in the scope of this Document**

12 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

equivalent to the Communication Hardware Abstraction and Microcontroller

module. The PDU Router can be utilized for gateway operations and for internal

L-PDU Data Link Layer Protocol Data Unit. In AUTOSAR, the Data Link Layer is

Abstraction Layer.

routing purposes. SDU Service Data Unit. For a description see [\[2\]](#page-13-3) Chapter 4.

TMC Transmission Mode Condition, see Chapter [7.3.3.2](#page-35-0) TMS Transmission Mode Selector, see Chapter [7.3.3.2](#page-35-0)

<span id="page-11-1"></span>**2.1 Acronyms and Abbreviations**

**Acronym Description**

TM Transmission Mode

that are not included in the [\[4,](#page-13-5) AUTOSAR glossary].

<span id="page-12-0"></span>**2.2 Definitions**

**Term Description**

Confirmation With a Confirmation, the PDU Router reports that a request by the AUTOSAR

Data Invalid Value Value sent by the AUTOSAR COM module to indicate that the sender side

Dynamic Length I-PDU A dynamic length I-PDU is an I-PDU containing a dynamic length signal. It length

acknowledge that something has been received.

start-up. This value is used until it is overwritten.

Indication An Indication is asynchronous information from PDU Router to COM, e.g. to

Init Value I-PDUs and signals are set to the Init Value by the AUTOSAR COM module after

I-PDU group An I-PDU Group is an arbitrary collection of I-PDUs of the same direction (i.e. send or receive) in the COM module. Inter-ECU -communication Communication between two or more ECUs for example via a CAN network. Intra-ECU -communication Communication between Software components that reside on the same ECU. Large Signal A large signal is a signal that is too large to fit into a single L-PDU of the underlying communication protocol. Large I-PDU Large I-PDUs are I-Signal-I-PDUs which do not fit into a single L-PDU of the

Message [\[3\]](#page-13-4) uses always the synonym *message*. In AUTOSAR, *message* is replaced by *signal* but with the same meaning. Metadata For some I-PDUs, e.g. J1939 I-PDUs, the payload is extended with additional

Notification Information by the AUTOSAR COM module to its users (e.g. RTE, SwCluC), e.g. when new data is available, an error occurred.

Signal A signal in the AUTOSAR COM module's context is equal to a message in [\[3\]](#page-13-4);

Signal group In AUTOSAR, so called complex data types are used. Inside a complex data

Update-bit A mechanism supported by the AUTOSAR COM module with that the receiver of

**Table 2.2: Terms used in the scope of this Document**

13 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

see also [\[1\]](#page-13-2).

See also [\[1\]](#page-13-2).

metadata containing for example the CAN-ID.

Dynamic Length Signal A dynamic length signal is a signal which length can vary at run-time.

Group signal A group signal is a signal that is contained in a signal group.

COM module has been completed successfully. It is a reaction to a request of

COM. E.g. when a PDU has been successfully transmitted.

AUTOSAR Software Component is not able to provide a valid value.

varies depending on the length of the included dynamic length signal.

underlying communication protocol. Large I-PDUs will be handled like other

Please note that large I-PDUs can also be handled in a more efficient way by LargeDataCOM if they contain just one signal, or if the signals can be (de-)serialized by the RTE. But if the signals have to be treated separately or

type, there are one or more data elements (primitive data types), like in a C struct. The data consistency of such complex data types must be ensured. The user (e.g. RTE or SwCluC) decomposes the complex data type in single signals and sends them to the AUTOSAR COM module. As these signals altogether need to be treated consistently, they are called *signal group*.

a signal / signal group could identify whether the sender has updated the data in

this signal / signal group before sending. See Chapter [7.9.](#page-64-0)

I-PDUs by COM, but are transmitted / received via the TP API.

have to be routed, the large I-PDUs have to be handled by COM.

<span id="page-13-0"></span>**3 Related documentation**

<span id="page-13-2"></span>[1] Requirements on Communication AUTOSAR\_CP\_SRS\_COM

<span id="page-13-3"></span>[2] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-13-7"></span>[6] Specification of PDU Router

<span id="page-13-8"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-13-11"></span>[10] Requirements on Gateway

<span id="page-13-12"></span>[11] System Template

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_CANTransportLayer

AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

tions – Part 6:OSEK/VDX Implementation Language (OIL)

<span id="page-13-15"></span>[14] Specification of FlexRay ISO Transport Layer

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_SRS\_Gateway

[13] Specification of CAN Transport Layer

<span id="page-13-16"></span>[15] Specification of Standard Types

<span id="page-13-18"></span>[17] Generic Structure Template

<span id="page-13-5"></span>[4] Glossary

<span id="page-13-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-13-4"></span>[3] ISO 17356-4:Road vehicles – Open interface for embedded automotive applica-

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

tions – Part 4:OSEK/VDX Communication (COM)

<span id="page-13-6"></span>[5] General Specification of Basic Software Modules

<span id="page-13-9"></span>[8] Specification of Software Cluster Connection module AUTOSAR\_CP\_SWS\_SoftwareClusterConnection

<span id="page-13-10"></span>[9] General Requirements on Basic Software Modules

<span id="page-13-14"></span><span id="page-13-13"></span>[12] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

<span id="page-13-17"></span>[16] ISO 17356-6:Road vehicles – Open interface for embedded automotive applica-

14 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-14-1"></span>[18] Specification of ECU Configuration

<span id="page-14-0"></span>**3.2 Related specification**

quired specification for COM.

General], which is also valid for COM.

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-13-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

15 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-15-0"></span>**4 Constraints and assumptions**

<span id="page-15-2"></span>**4.2 Applicability to car domains**

The AUTOSAR COM module is based on [\[3\]](#page-13-4). Nevertheless not all features of [\[3\]](#page-13-4) are included and some features are different. See [\[SWS\\_Com\\_00013\]](#page-24-4) for a list of not

16 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-15-1"></span>**4.1 Limitations**

included features.

No restrictions.

<span id="page-16-0"></span>**5 Dependencies to other modules**

«module» Com

«optional»

«use»

«realize»

<span id="page-16-2"></span>«module» PduR

PduR\_Com

«mandatory»

«realize»

Com\_Cbk

«realize»

«use optionally»

**Figure 5.1: AUTOSAR COM module's context view**

The AUTOSAR COM module uses the union of both sets of PDU Router's upper layer module APIs. That is the APIs for upper layer modules that uses TP and the APIs for upper layer modules that do not use TP. This is necessary since the AUTOSAR COM module transports I-PDUs either unfragmented via simple L-PDUs or fragmented via

The following summarizes the functionality of the AUTOSAR COM module needs from

• Sending interface for outgoing I-PDUs including the confirmation if an I-PDU has

• Trigger interface to enable the PDU Router to cause a transmission from the

17 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

«use»

«realize»

«use»

«realize»

Com\_Types Rte\_Cbk

«module» Rte

stack, see Figure [5.1.](#page-16-2)

«module» SwCluC ComProxy Low

> «module» Det

<span id="page-16-1"></span>**5.1 PDU Router**

the underlying layer PDU Router:

• Indication of incoming I-PDUs

AUTOSAR COM module

been sent by the communication controller

• Buffer handling for TP communication

TP.

Det\_ReportError

«realize»

SwCluC\_Com\_Cbk

«use»

«optional»

This chapter lists all the features from other modules that are used by the AUTOSAR COM module and functionalities that are provided by the AUTOSAR COM module to other modules. For the placement of the AUTOSAR COM module in the communication

> «module» ComM

> > Com\_Init

AUTOSAR CP R23-11

«module» BswM

Chapter [7.5](#page-59-3) and Chapter [9.1](#page-118-1) include a detailed description of the interfaces to the PDU

The RTE uses the capabilities of the AUTOSAR COM module to send and receive signals. In AUTOSAR, the RTE is the higher layer above the AUTOSAR COM module.

SwCluC establishes inter-Software Cluster connection for exchanging (both providing and consuming) signals and signal groups. The Com users in Application Software Clusters can access the signals and signal groups via the SwCluC Com High Proxy. In the Host Software Cluster the SwCluC Com Low Proxy has the interface to the COM

Hence, the SwCluC Com Low Proxy provides callbacks for Signal- and Signal Group reception and transmission. It can also invoke the COM APIS for Signal reception and transmission. The existence of the SwCluC callbacks is configuration dependent. For

18 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Router. For further information, see [\[6\]](#page-13-7).

<span id="page-17-1"></span>**5.2.1 Runtime Environment (RTE)**

For further information, see [\[7\]](#page-13-8).

further information, see [\[8\]](#page-13-9).

<span id="page-17-0"></span>**5.2 Com Users**

<span id="page-17-2"></span>**5.2.2 SwCluC**

module.

<span id="page-18-0"></span>**6 Requirements Tracing**

<span id="page-18-12"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-18-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

<span id="page-18-19"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-18-3"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-18-11"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-18-10"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-18-8"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-18-6"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-18-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-18-17"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

<span id="page-18-14"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-18-13"></span>**[SRS\_BSW\_00384]** The Basic Software Module

possible

<span id="page-18-18"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-18-7"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

they require

have parameters

information

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

<span id="page-18-16"></span><span id="page-18-5"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Com\\_00321\]](#page-80-3) **[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Com\\_00442\]](#page-110-3)

strictly separate error and status

<span id="page-18-4"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Com\\_00819\]](#page-78-5)

<span id="page-18-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Com\\_91014\]](#page-70-4)

constants shall be placed and organized in a standard type header

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

Modules shall not return specific development error codes via the API

specifications shall specify at least in the description which other modules

5

19 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-18-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Com\\_00442\]](#page-110-3)

a module specific types

version and identification information

Modules shall provide configuration rules and constraints to enable

linked to [\[SWS\\_Com\\_NA\\_00999\]](#page-199-1).

The following tables reference the requirements specified in [\[9\]](#page-13-10), [\[1\]](#page-13-2), and [\[10\]](#page-13-11) and links to the fulfillment of these. Requirements that are not fulfilled by this document are

[\[SWS\\_Com\\_00426\]](#page-85-3)

[\[SWS\\_Com\\_00850\]](#page-59-4)

[\[SWS\\_Com\\_00497\]](#page-143-0)

[\[SWS\\_Com\\_00609\]](#page-78-4)

[\[SWS\\_Com\\_00194\]](#page-84-2)

[\[SWS\\_Com\\_00432\]](#page-81-2)

[\[SWS\\_Com\\_00865\]](#page-80-4)

[\[SWS\\_Com\\_00432\]](#page-81-2)

[\[SWS\\_Com\\_00442\]](#page-110-3)

[\[SWS\\_Com\\_00865\]](#page-80-4)

[\[SWS\\_Com\\_00015\]](#page-31-5) [\[SWS\\_Com\\_00059\]](#page-65-1) [\[SWS\\_Com\\_00098\]](#page-32-4) [\[SWS\\_Com\\_00117\]](#page-32-5) [\[SWS\\_Com\\_00128\]](#page-31-6) [\[SWS\\_Com\\_00217\]](#page-31-7) [\[SWS\\_Com\\_00432\]](#page-81-2) [\[SWS\\_Com\\_00484\]](#page-55-2)

[\[SWS\\_Com\\_00129\]](#page-82-2) [\[SWS\\_Com\\_00130\]](#page-82-3)

[\[SWS\\_Com\\_91016\]](#page-111-2) [\[SWS\\_Com\\_91017\]](#page-112-0) [\[SWS\\_Com\\_91018\]](#page-112-1) [\[SWS\\_Com\\_91019\]](#page-113-0) [\[SWS\\_Com\\_91020\]](#page-113-1) [\[SWS\\_Com\\_91021\]](#page-114-0)

[\[SWS\\_Com\\_91016\]](#page-111-2) [\[SWS\\_Com\\_91017\]](#page-112-0) [\[SWS\\_Com\\_91018\]](#page-112-1) [\[SWS\\_Com\\_91019\]](#page-113-0) [\[SWS\\_Com\\_91020\]](#page-113-1) [\[SWS\\_Com\\_91021\]](#page-114-0)

[\[SWS\\_Com\\_00669\]](#page-110-4) [\[SWS\\_Com\\_00670\]](#page-110-5)

[\[SWS\\_Com\\_00432\]](#page-81-2) [\[SWS\\_Com\\_00825\]](#page-80-5)

[\[SWS\\_Com\\_00432\]](#page-81-2) [\[SWS\\_Com\\_91014\]](#page-70-4)

[\[SWS\\_Com\\_00359\]](#page-69-1) [\[SWS\\_Com\\_00398\]](#page-108-3) [\[SWS\\_Com\\_00399\]](#page-108-4) [\[SWS\\_Com\\_00400\]](#page-109-1) [\[SWS\\_Com\\_00664\]](#page-108-5) [\[SWS\\_Com\\_00665\]](#page-109-2)

[\[SWS\\_Com\\_00359\]](#page-69-1) [\[SWS\\_Com\\_00398\]](#page-108-3) [\[SWS\\_Com\\_00399\]](#page-108-4) [\[SWS\\_Com\\_00400\]](#page-109-1)

[\[SWS\\_Com\\_00820\]](#page-79-3) [\[SWS\\_Com\\_00821\]](#page-79-4) [\[SWS\\_Com\\_00822\]](#page-79-5) [\[SWS\\_Com\\_00825\]](#page-80-5)

[\[SWS\\_Com\\_00853\]](#page-90-1) [\[SWS\\_Com\\_00856\]](#page-91-1)

[\[SWS\\_Com\\_00224\]](#page-51-0) [\[SWS\\_Com\\_00225\]](#page-52-1) [\[SWS\\_Com\\_00486\]](#page-51-1) [\[SWS\\_Com\\_00534\]](#page-51-2) [\[SWS\\_Com\\_00772\]](#page-49-2) [\[SWS\\_Com\\_91003\]](#page-84-3)

[\[SWS\\_Com\\_00114\]](#page-43-1) [\[SWS\\_Com\\_00115\]](#page-45-1) [\[SWS\\_Com\\_00222\]](#page-44-0) [\[SWS\\_Com\\_00223\]](#page-44-1) [\[SWS\\_Com\\_00228\]](#page-44-2) [\[SWS\\_Com\\_00229\]](#page-44-3) [\[SWS\\_Com\\_00334\]](#page-45-2) [\[SWS\\_Com\\_00444\]](#page-32-6) [\[SWS\\_Com\\_00479\]](#page-46-1) [\[SWS\\_Com\\_00684\]](#page-45-3) [\[SWS\\_Com\\_00685\]](#page-45-4) [\[SWS\\_Com\\_00713\]](#page-45-5) [\[SWS\\_Com\\_00714\]](#page-46-2) [\[SWS\\_Com\\_00733\]](#page-44-4) [\[SWS\\_Com\\_00771\]](#page-43-2) [\[SWS\\_Com\\_00777\]](#page-45-6) [\[SWS\\_Com\\_00782\]](#page-106-1) [\[SWS\\_Com\\_00783\]](#page-108-6) [\[SWS\\_Com\\_00787\]](#page-43-3) [\[SWS\\_Com\\_00800\]](#page-45-7) [\[SWS\\_Com\\_00822\]](#page-79-5) [\[SWS\\_Com\\_00840\]](#page-43-4) [\[SWS\\_Com\\_00871\]](#page-195-4) [\[SWS\\_Com\\_00877\]](#page-44-5) [\[SWS\\_Com\\_91001\]](#page-82-4) [\[SWS\\_Com\\_91002\]](#page-83-3)

[\[SWS\\_Com\\_00055\]](#page-65-2) [\[SWS\\_Com\\_00059\]](#page-65-1) [\[SWS\\_Com\\_00061\]](#page-65-3) [\[SWS\\_Com\\_00062\]](#page-65-4) [\[SWS\\_Com\\_00067\]](#page-66-2) [\[SWS\\_Com\\_00117\]](#page-32-5) [\[SWS\\_Com\\_00310\]](#page-193-1) [\[SWS\\_Com\\_00324\]](#page-66-3) [\[SWS\\_Com\\_00577\]](#page-65-5) [\[SWS\\_Com\\_00578\]](#page-65-6) [\[SWS\\_Com\\_00702\]](#page-68-2) [\[SWS\\_Com\\_00703\]](#page-68-3) [\[SWS\\_Com\\_00704\]](#page-69-3) [\[SWS\\_Com\\_00705\]](#page-69-4) [\[SWS\\_Com\\_00706\]](#page-69-5) [\[SWS\\_Com\\_00801\]](#page-65-7)

[\[SWS\\_Com\\_00432\]](#page-81-2)

[\[SWS\\_Com\\_00426\]](#page-85-3)

[\[SWS\\_Com\\_00666\]](#page-109-3)

[\[SWS\\_Com\\_00466\]](#page-69-2)

[\[SWS\\_Com\\_00865\]](#page-80-4)

[\[SWS\\_Com\\_91004\]](#page-83-2)

[\[SWS\\_Com\\_00802\]](#page-66-4)

5

20 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

4

**Requirement Description Satisfied by**

post-build configuration

function to read out the version information of a dedicated module

configuration structure as single

template shall provide means to model the defined trigger conditions

processing functions for read/receive and write/transmit data path

<span id="page-19-6"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Com\\_91015\]](#page-70-5)

shall support multiple configuration

support starting and stopping multiple I-PDU groups during runtime

support to detect if a received signal or signal group was updated by the

support enabling and disabling reception deadline monitoring of

of schedulable objects

<span id="page-19-8"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-19-9"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-19-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-19-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-19-4"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-19-7"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-19-11"></span>**[SRS\_Com\_00177]** AUTOSAR COM and LargeDataCOM

stages

<span id="page-19-2"></span>**[SRS\_Com\_00192]** The AUTOSAR COM module shall

<span id="page-19-1"></span>**[SRS\_Com\_00218]** The AUTOSAR COM module shall

<span id="page-19-0"></span>**[SRS\_Com\_02030]** The AUTOSAR COM module shall

sender

I-PDU groups

<span id="page-19-3"></span>**[SRS\_BSW\_00425]** The BSW module description

implementation

[\[SWS\\_Com\\_00010\]](#page-24-5) [\[SWS\\_Com\\_00011\]](#page-24-6) [\[SWS\\_Com\\_00012\]](#page-24-7) [\[SWS\\_Com\\_00013\]](#page-24-4) [\[SWS\\_Com\\_00132\]](#page-29-0) [\[SWS\\_Com\\_00138\]](#page-64-1) [\[SWS\\_Com\\_00197\]](#page-85-4) [\[SWS\\_Com\\_00198\]](#page-87-1) [\[SWS\\_Com\\_00231\]](#page-29-1) [\[SWS\\_Com\\_00273\]](#page-29-2) [\[SWS\\_Com\\_00302\]](#page-29-3) [\[SWS\\_Com\\_00303\]](#page-29-4) [\[SWS\\_Com\\_00304\]](#page-53-0) [\[SWS\\_Com\\_00325\]](#page-28-0) [\[SWS\\_Com\\_00346\]](#page-116-0) [\[SWS\\_Com\\_00348\]](#page-98-2) [\[SWS\\_Com\\_00380\]](#page-28-1) [\[SWS\\_Com\\_00381\]](#page-116-1) [\[SWS\\_Com\\_00388\]](#page-99-1) [\[SWS\\_Com\\_00395\]](#page-116-2) [\[SWS\\_Com\\_00396\]](#page-71-3) [\[SWS\\_Com\\_00439\]](#page-28-2) [\[SWS\\_Com\\_00445\]](#page-52-2) [\[SWS\\_Com\\_00469\]](#page-49-3) [\[SWS\\_Com\\_00471\]](#page-48-1) [\[SWS\\_Com\\_00481\]](#page-52-3) [\[SWS\\_Com\\_00492\]](#page-99-2) [\[SWS\\_Com\\_00603\]](#page-29-5) [\[SWS\\_Com\\_00604\]](#page-29-6) [\[SWS\\_Com\\_00624\]](#page-86-1) [\[SWS\\_Com\\_00625\]](#page-86-2) [\[SWS\\_Com\\_00631\]](#page-87-2) [\[SWS\\_Com\\_00694\]](#page-27-1) [\[SWS\\_Com\\_00695\]](#page-27-2) [\[SWS\\_Com\\_00696\]](#page-53-1) [\[SWS\\_Com\\_00697\]](#page-53-2) [\[SWS\\_Com\\_00698\]](#page-48-2) [\[SWS\\_Com\\_00700\]](#page-115-1) [\[SWS\\_Com\\_00719\]](#page-116-3) [\[SWS\\_Com\\_00762\]](#page-33-1) [\[SWS\\_Com\\_00764\]](#page-29-7) [\[SWS\\_Com\\_00766\]](#page-116-4) [\[SWS\\_Com\\_00773\]](#page-40-1) [\[SWS\\_Com\\_00774\]](#page-40-2) [\[SWS\\_Com\\_00775\]](#page-40-3) [\[SWS\\_Com\\_00776\]](#page-40-4) [\[SWS\\_Com\\_00789\]](#page-48-3) [\[SWS\\_Com\\_00793\]](#page-30-1) [\[SWS\\_Com\\_00812\]](#page-49-4) [\[SWS\\_Com\\_00816\]](#page-116-5) [\[SWS\\_Com\\_00820\]](#page-79-3) [\[SWS\\_Com\\_00828\]](#page-48-4) [\[SWS\\_Com\\_00835\]](#page-53-3) [\[SWS\\_Com\\_00836\]](#page-29-8) [\[SWS\\_Com\\_00858\]](#page-99-3) [\[SWS\\_Com\\_00861\]](#page-99-4) [\[SWS\\_Com\\_00862\]](#page-100-1) [\[SWS\\_Com\\_00866\]](#page-29-9) [\[SWS\\_Com\\_00867\]](#page-99-5) [\[SWS\\_Com\\_00868\]](#page-100-2) [\[SWS\\_Com\\_00878\]](#page-52-4) [\[SWS\\_Com\\_00879\]](#page-52-5)

[\[SWS\\_Com\\_00880\]](#page-53-4)

[\[SWS\\_Com\\_00006\]](#page-121-4)

[\[SWS\\_Com\\_00882\]](#page-61-2)

[\[SWS\\_Com\\_00015\]](#page-31-5)

[\[SWS\\_Com\\_00123\]](#page-102-1)

[\[SWS\\_Com\\_00124\]](#page-104-2)

[\[SWS\\_Com\\_00884\]](#page-102-5)

[\[SWS\\_Com\\_00050\]](#page-55-3) [\[SWS\\_Com\\_00051\]](#page-56-3) [\[SWS\\_Com\\_00200\]](#page-88-2) [\[SWS\\_Com\\_00201\]](#page-89-1) [\[SWS\\_Com\\_00461\]](#page-90-2) [\[SWS\\_Com\\_00513\]](#page-50-0) [\[SWS\\_Com\\_00635\]](#page-89-2) [\[SWS\\_Com\\_00637\]](#page-89-3) [\[SWS\\_Com\\_00638\]](#page-89-4) [\[SWS\\_Com\\_00639\]](#page-90-3) [\[SWS\\_Com\\_00676\]](#page-35-1) [\[SWS\\_Com\\_00677\]](#page-35-2) [\[SWS\\_Com\\_00678\]](#page-36-0) [\[SWS\\_Com\\_00679\]](#page-36-1) [\[SWS\\_Com\\_00821\]](#page-79-4) [\[SWS\\_Com\\_00851\]](#page-90-4) [\[SWS\\_Com\\_00852\]](#page-90-5) [\[SWS\\_Com\\_00854\]](#page-91-2) [\[SWS\\_Com\\_00855\]](#page-91-3) [\[SWS\\_Com\\_00857\]](#page-91-4)

[\[SWS\\_Com\\_00001\]](#page-101-2) [\[SWS\\_Com\\_00475\]](#page-102-2) [\[SWS\\_Com\\_00647\]](#page-102-3) [\[SWS\\_Com\\_00869\]](#page-102-4)

4

**Requirement Description Satisfied by**

based on the functionality and APIs

<span id="page-20-0"></span>**[SRS\_Com\_02037]** AUTOSAR COM module shall be

of ISO-17356-4

<span id="page-20-6"></span>**[SRS\_Com\_02040]** AUTOSAR COM and LargeDataCOM

<span id="page-20-2"></span>**[SRS\_Com\_02041]** The AUTOSAR module shall handle

set of data

<span id="page-20-1"></span>**[SRS\_Com\_02042]** The AUTOSAR COM module shall fill

<span id="page-20-4"></span>**[SRS\_Com\_02043]** AUTOSAR COM and LargeDataCOM

function

<span id="page-20-5"></span>**[SRS\_Com\_02044]** AUTOSAR COM and LargeDataCOM

function

<span id="page-20-3"></span>**[SRS\_Com\_02045]** AUTOSAR COM and LargeDataCOM

shall be configured by using XML as

complex data types as a consistent

unused areas/ bits within an I-PDU

shall provide a receive indication

shall provide a transmit confirmation

shall provide a function to request the transmit buffer data for lower layer

5

21 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

with a configurable value

triggered transmission

configuration language

[\[SWS\\_Com\\_00300\]](#page-47-0) [\[SWS\\_Com\\_00301\]](#page-47-1) [\[SWS\\_Com\\_00574\]](#page-47-2) [\[SWS\\_Com\\_00575\]](#page-47-3) [\[SWS\\_Com\\_00794\]](#page-47-4) [\[SWS\\_Com\\_00870\]](#page-47-5)

[\[SWS\\_Com\\_00117\]](#page-32-5) [\[SWS\\_Com\\_00290\]](#page-50-1) [\[SWS\\_Com\\_00291\]](#page-50-2) [\[SWS\\_Com\\_00292\]](#page-50-3) [\[SWS\\_Com\\_00715\]](#page-51-3) [\[SWS\\_Com\\_00716\]](#page-51-4)

[\[SWS\\_Com\\_00102\]](#page-192-1) [\[SWS\\_Com\\_00105\]](#page-193-2) [\[SWS\\_Com\\_00310\]](#page-193-1) [\[SWS\\_Com\\_00365\]](#page-193-3) [\[SWS\\_Com\\_00373\]](#page-194-4) [\[SWS\\_Com\\_00384\]](#page-194-5) [\[SWS\\_Com\\_00401\]](#page-191-2) [\[SWS\\_Com\\_00402\]](#page-192-2) [\[SWS\\_Com\\_00443\]](#page-193-4) [\[SWS\\_Com\\_00465\]](#page-194-6) [\[SWS\\_Com\\_00535\]](#page-194-7) [\[SWS\\_Com\\_00553\]](#page-193-5) [\[SWS\\_Com\\_00732\]](#page-192-3) [\[SWS\\_Com\\_00785\]](#page-193-6)

[\[SWS\\_Com\\_00099\]](#page-41-3) [\[SWS\\_Com\\_00203\]](#page-97-1) [\[SWS\\_Com\\_00557\]](#page-98-3) [\[SWS\\_Com\\_00642\]](#page-97-2) [\[SWS\\_Com\\_00643\]](#page-97-3) [\[SWS\\_Com\\_00645\]](#page-98-4)

[\[SWS\\_Com\\_00007\]](#page-26-1) [\[SWS\\_Com\\_00221\]](#page-27-3) [\[SWS\\_Com\\_00352\]](#page-27-4) [\[SWS\\_Com\\_00472\]](#page-26-2) [\[SWS\\_Com\\_00580\]](#page-27-5) [\[SWS\\_Com\\_00674\]](#page-26-3) [\[SWS\\_Com\\_00675\]](#page-26-4) [\[SWS\\_Com\\_00810\]](#page-26-5)

[\[SWS\\_Com\\_00680\]](#page-41-4) [\[SWS\\_Com\\_00681\]](#page-41-5) [\[SWS\\_Com\\_00682\]](#page-41-6) [\[SWS\\_Com\\_00717\]](#page-42-2) [\[SWS\\_Com\\_00718\]](#page-42-3) [\[SWS\\_Com\\_00859\]](#page-193-8) [\[SWS\\_Com\\_00860\]](#page-194-8) [\[SWS\\_Com\\_91021\]](#page-114-0)

[\[SWS\\_Com\\_00032\]](#page-36-2) [\[SWS\\_Com\\_00238\]](#page-36-3) [\[SWS\\_Com\\_00239\]](#page-36-4) [\[SWS\\_Com\\_00244\]](#page-36-5) [\[SWS\\_Com\\_00495\]](#page-36-6) [\[SWS\\_Com\\_00582\]](#page-37-1) [\[SWS\\_Com\\_00784\]](#page-100-3) [\[SWS\\_Com\\_00799\]](#page-36-7)

[\[SWS\\_Com\\_00135\]](#page-33-2) [\[SWS\\_Com\\_00305\]](#page-39-2) [\[SWS\\_Com\\_00308\]](#page-54-3) [\[SWS\\_Com\\_00330\]](#page-33-3) [\[SWS\\_Com\\_00392\]](#page-40-5) [\[SWS\\_Com\\_00467\]](#page-39-3) [\[SWS\\_Com\\_00478\]](#page-37-2) [\[SWS\\_Com\\_00494\]](#page-39-4) [\[SWS\\_Com\\_00602\]](#page-28-3) [\[SWS\\_Com\\_00734\]](#page-33-4) [\[SWS\\_Com\\_00739\]](#page-54-4) [\[SWS\\_Com\\_00741\]](#page-34-0) [\[SWS\\_Com\\_00742\]](#page-34-1) [\[SWS\\_Com\\_00743\]](#page-35-3) [\[SWS\\_Com\\_00767\]](#page-33-5) [\[SWS\\_Com\\_00768\]](#page-33-6) [\[SWS\\_Com\\_00769\]](#page-34-2) [\[SWS\\_Com\\_00770\]](#page-35-4)

[\[SWS\\_Com\\_00032\]](#page-36-2) [\[SWS\\_Com\\_00245\]](#page-36-8) [\[SWS\\_Com\\_00605\]](#page-36-9) [\[SWS\\_Com\\_00677\]](#page-35-2) [\[SWS\\_Com\\_00678\]](#page-36-0) [\[SWS\\_Com\\_00679\]](#page-36-1) [\[SWS\\_Com\\_00763\]](#page-36-10) [\[SWS\\_Com\\_00799\]](#page-36-7)

[\[SWS\\_Com\\_00008\]](#page-27-6) [\[SWS\\_Com\\_00352\]](#page-27-4) [\[SWS\\_Com\\_00579\]](#page-27-7) [\[SWS\\_Com\\_00723\]](#page-27-8)

[\[SWS\\_Com\\_00470\]](#page-50-4) [\[SWS\\_Com\\_00500\]](#page-50-5) [\[SWS\\_Com\\_00681\]](#page-41-5) [\[SWS\\_Com\\_00683\]](#page-42-4) [\[SWS\\_Com\\_00859\]](#page-193-8) [\[SWS\\_Com\\_00860\]](#page-194-8)

[\[SWS\\_Com\\_00883\]](#page-54-2)

[\[SWS\\_Com\\_00790\]](#page-193-7)

[\[SWS\\_Com\\_00279\]](#page-39-1)

[\[SWS\\_Com\\_00881\]](#page-101-3)

[\[SWS\\_Com\\_00813\]](#page-36-11)

[\[SWS\\_Com\\_00829\]](#page-27-9)

4

**Requirement Description Satisfied by**

support immediate and deferred signal based notification to its users (e.g. RTE, SwCluCComProxy)

support deadline monitoring for updated signals/signal groups on

shall define rules for checking the consistency of configuration data

support invalidation of signals at

support endianness conversion

receiving invalidated data

of a new send request

support defining two different transmission modes for each I-PDU

support an optional notification when

cancel outstanding repetitions in case

support multiple transmission modes

support a configurable signal data based selection mechanism of the two transmission modes

support an optional substitution of received invalidated data

5

22 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

support sign-extension

<span id="page-21-10"></span>**[SRS\_Com\_02046]** The AUTOSAR COM module shall

<span id="page-21-3"></span>**[SRS\_Com\_02058]** The AUTOSAR COM module shall

receiver side

<span id="page-21-11"></span>**[SRS\_Com\_02067]** AUTOSAR COM and LargeDataCOM

<span id="page-21-7"></span>**[SRS\_Com\_02077]** The AUTOSAR COM module shall

<span id="page-21-0"></span>**[SRS\_Com\_02078]** The AUTOSAR COM module shall

<span id="page-21-8"></span>**[SRS\_Com\_02079]** The AUTOSAR COM module shall

<span id="page-21-6"></span>**[SRS\_Com\_02080]** The AUTOSAR COM module shall

<span id="page-21-5"></span>**[SRS\_Com\_02082]** The AUTOSAR COM module shall

<span id="page-21-2"></span>**[SRS\_Com\_02083]** The AUTOSAR COM module shall

<span id="page-21-4"></span>**[SRS\_Com\_02084]** The AUTOSAR COM module shall

<span id="page-21-1"></span>**[SRS\_Com\_02086]** The AUTOSAR COM module shall

<span id="page-21-9"></span>**[SRS\_Com\_02087]** The AUTOSAR COM module shall

sender side

[\[SWS\\_Com\\_00470\]](#page-50-4) [\[SWS\\_Com\\_00875\]](#page-50-6)

[\[SWS\\_Com\\_00290\]](#page-50-1) [\[SWS\\_Com\\_00291\]](#page-50-2) [\[SWS\\_Com\\_00292\]](#page-50-3) [\[SWS\\_Com\\_00333\]](#page-49-5) [\[SWS\\_Com\\_00738\]](#page-51-6) [\[SWS\\_Com\\_00744\]](#page-71-4)

[\[SWS\\_Com\\_00754\]](#page-193-9) [\[SWS\\_Com\\_00755\]](#page-193-10)

[\[SWS\\_Com\\_00690\]](#page-88-3) [\[SWS\\_Com\\_00711\]](#page-88-4) [\[SWS\\_Com\\_00712\]](#page-88-5) [\[SWS\\_Com\\_00724\]](#page-88-6)

[\[SWS\\_Com\\_00755\]](#page-193-10) [\[SWS\\_Com\\_00757\]](#page-62-1) [\[SWS\\_Com\\_00758\]](#page-63-3) [\[SWS\\_Com\\_00832\]](#page-62-2)

[\[SWS\\_Com\\_00675\]](#page-26-4) [\[SWS\\_Com\\_00753\]](#page-62-3)

[\[SWS\\_Com\\_00627\]](#page-86-3) [\[SWS\\_Com\\_00628\]](#page-86-4) [\[SWS\\_Com\\_00629\]](#page-86-5) [\[SWS\\_Com\\_00630\]](#page-87-3) [\[SWS\\_Com\\_00650\]](#page-103-1) [\[SWS\\_Com\\_00654\]](#page-105-1) [\[SWS\\_Com\\_00655\]](#page-105-2) [\[SWS\\_Com\\_00657\]](#page-105-3) [\[SWS\\_Com\\_00662\]](#page-60-1) [\[SWS\\_Com\\_00690\]](#page-88-3) [\[SWS\\_Com\\_00691\]](#page-105-4) [\[SWS\\_Com\\_00692\]](#page-106-2) [\[SWS\\_Com\\_00693\]](#page-107-1) [\[SWS\\_Com\\_00720\]](#page-117-0) [\[SWS\\_Com\\_00721\]](#page-105-5) [\[SWS\\_Com\\_00725\]](#page-104-3) [\[SWS\\_Com\\_00818\]](#page-106-3) [\[SWS\\_Com\\_00838\]](#page-61-3) [\[SWS\\_Com\\_00839\]](#page-117-1) [\[SWS\\_Com\\_00863\]](#page-60-2)

[\[SWS\\_Com\\_00759\]](#page-64-2) [\[SWS\\_Com\\_00760\]](#page-64-3)

[\[SWS\\_Com\\_00841\]](#page-57-1) [\[SWS\\_Com\\_00842\]](#page-57-2) [\[SWS\\_Com\\_00843\]](#page-57-3) [\[SWS\\_Com\\_00844\]](#page-58-1) [\[SWS\\_Com\\_00845\]](#page-59-5) [\[SWS\\_Com\\_00846\]](#page-59-6) [\[SWS\\_Com\\_00847\]](#page-59-7) [\[SWS\\_Com\\_00848\]](#page-58-2) [\[SWS\\_Com\\_00849\]](#page-59-8) [\[SWS\\_Com\\_00850\]](#page-59-4) [\[SWS\\_Com\\_00851\]](#page-90-4) [\[SWS\\_Com\\_00852\]](#page-90-5) [\[SWS\\_Com\\_00854\]](#page-91-2) [\[SWS\\_Com\\_00855\]](#page-91-3)

[\[SWS\\_Com\\_00892\]](#page-196-0) [\[SWS\\_Com\\_91016\]](#page-111-2) [\[SWS\\_Com\\_91017\]](#page-112-0) [\[SWS\\_Com\\_91018\]](#page-112-1) [\[SWS\\_Com\\_91019\]](#page-113-0) [\[SWS\\_Com\\_91020\]](#page-113-1)

[\[SWS\\_Com\\_00357\]](#page-67-2) [\[SWS\\_Com\\_00361\]](#page-67-3)

[\[SWS\\_Com\\_00377\]](#page-66-5) [\[SWS\\_Com\\_00539\]](#page-70-6) [\[SWS\\_Com\\_00598\]](#page-194-9) [\[SWS\\_Com\\_00872\]](#page-67-4)

[\[SWS\\_Com\\_00876\]](#page-51-5)

[\[SWS\\_Com\\_00756\]](#page-193-11)

[\[SWS\\_Com\\_00754\]](#page-193-9)

[\[SWS\\_Com\\_00874\]](#page-106-4)

[\[SWS\\_Com\\_00756\]](#page-193-11)

[\[SWS\\_Com\\_00753\]](#page-62-3)

[\[SWS\\_Com\\_00708\]](#page-53-5)

[\[SWS\\_Com\\_91021\]](#page-114-0)

[\[SWS\\_Com\\_00373\]](#page-194-4)

[\[SWS\\_Com\\_00873\]](#page-67-5)

4

**Requirement Description Satisfied by**

handle signal timeouts

support substituting the last received value by the init value in case of a

provide two configurable options to

shall not support splitting of large signals into different I-PDUs

support at most one dynamic length

shall use the TP to fragment and reassemble large signals

not support fragmentation towards its users(RTE, SwCluCComProxy)

shall support dynamical signals with

distinct normal and large signals via

cancel transmission requests in case

uint8-array based API for signal

a static maximum length

of expired transmissions

shall support independent

development of CP Software Clusters

shall be updateable at post-build time

mechanism to route individual signals between I-PDUs in a 1:n fashion

5

23 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-22-2"></span>**[SRS\_Com\_02088]** The AUTOSAR COM module shall

<span id="page-22-1"></span>**[SRS\_Com\_02089]** The AUTOSAR COM module shall

<span id="page-22-13"></span>**[SRS\_Com\_02091]** AUTOSAR COM and LargeDataCOM

<span id="page-22-11"></span>**[SRS\_Com\_02092]** The AUTOSAR COM module shall

<span id="page-22-7"></span>**[SRS\_Com\_02093]** Dynamic length signal must be

<span id="page-22-0"></span>**[SRS\_Com\_02094]** Dynamic length signals must be of type UINT8n

<span id="page-22-8"></span>**[SRS\_Com\_02096]** The AUTOSAR COM module shall

<span id="page-22-14"></span>**[SRS\_Com\_02097]** AUTOSAR COM and LargeDataCOM

<span id="page-22-6"></span>**[SRS\_Com\_02098]** The AUTOSAR COM module shall

<span id="page-22-3"></span>**[SRS\_Com\_02107]** The AUTOSAR COM module shall

<span id="page-22-4"></span>**[SRS\_Com\_02112]** AUTOSAR COM shall provide a

groups

<span id="page-22-12"></span>**[SRS\_Com\_02114]** AUTOSAR COM and LargeDataCOM

<span id="page-22-10"></span>**[SRS\_GTW\_06002]** The Routing Configuration

<span id="page-22-9"></span>**[SRS\_GTW\_06055]** The signal gateway shall provide a

its configuration

<span id="page-22-5"></span>**[SRS\_Com\_02095]** AUTOSAR COM and LargeDataCOM

signal per I-PDU

placed last in I-PDU

signal timeout

[\[SWS\\_Com\\_00735\]](#page-68-5) [\[SWS\\_Com\\_00833\]](#page-68-6)

[\[SWS\\_Com\\_00377\]](#page-66-5) [\[SWS\\_Com\\_00701\]](#page-68-8) [\[SWS\\_Com\\_00872\]](#page-67-4) [\[SWS\\_Com\\_00873\]](#page-67-5)

[\[SWS\\_Com\\_00362\]](#page-68-7)

[\[SWS\\_Com\\_00370\]](#page-31-8)

[\[SWS\\_Com\\_00442\]](#page-110-3)

[\[SWS\\_Com\\_00442\]](#page-110-3)

4

**Table 6.1: RequirementsTracing**

24 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-23-3"></span>**[SRS\_GTW\_06056]** Signal Groups shall be routed [\[SWS\\_Com\\_00361\]](#page-67-3) [\[SWS\\_Com\\_00383\]](#page-68-4)

<span id="page-23-2"></span>**[SRS\_GTW\_06061]** Routers shall map only signals [\[SWS\\_Com\\_00360\]](#page-67-6) [\[SWS\\_Com\\_00361\]](#page-67-3)

**Requirement Description Satisfied by**

to zero size and zero resource usage when signal routing is not required

signal shall be ignored by the Signal

handled with signal routing

handled with signal group routing

<span id="page-23-0"></span>**[SRS\_GTW\_06064]** The signal gateway shall be scalable

<span id="page-23-1"></span>**[SRS\_GTW\_06089]** The timeout of a deadline monitored

Gateway

<span id="page-23-4"></span>**[SRS\_GTW\_06098]** Signal Gateway Error shall be

<span id="page-23-5"></span>**[SRS\_GTW\_06099]** Signal Gateway Error shall be

<span id="page-24-0"></span>**7 Functional specification**

The ISO 17356-4:2005 Road vehicles – Open interface for embedded automotive applications – Part 4: OSEK / VDX Communication (COM) is the functional basis of the

<span id="page-24-5"></span>**[SWS\_Com\_00010]** dThe AUTOSAR COM module shall implement all the functionality and all the APIs of [\[3\]](#page-13-4) except the features and APIs mentioned in [\[SWS\\_Com\\_00013\]](#page-24-4).c

<span id="page-24-6"></span>**[SWS\_Com\_00011]** dIf this AUTOSAR COM specification defines functionality in a different way compared to definitions in [\[3\]](#page-13-4), the AUTOSAR COM module shall implement the functionality defined in this AUTOSAR COM specification.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-24-7"></span>**[SWS\_Com\_00012]** dThe AUTOSAR COM module shall in addition implement all those features, that are defined in this AUTOSAR COM specification and that are not

<span id="page-24-4"></span>**[SWS\_Com\_00013]** dThe AUTOSAR COM module may implement the following features of [\[3\]](#page-13-4). If they are implemented in a specific AUTOSAR COM module, the configuration shall disable them by default. This also applies for all other additional features

not required, done by the RTE, see [\[7\]](#page-13-8) none

not required, done by the RTE, see [\[7\]](#page-13-8) none

not required, done by the RTE, see [\[7\]](#page-13-8) none

not required, ensured by RTE, see [\[7\]](#page-13-8) SendMessage

SendZeroMessage

AUTOSAR COM module. In this document, it is referenced as [\[3\]](#page-13-4).

a specific implementation may provide.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

**Feature in [\[3\]](#page-13-4) Rationale Related API in [\[3\]](#page-13-4)**

Queued messages not required, done by the RTE, see [\[7\]](#page-13-8) GetMessageStatus

functionality is partly covered by [Com\\_TriggerTransmit](#page-101-4)

5

25 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

without them

Zero size messages it is possible to set up communication

<span id="page-24-2"></span>**7.2 General Functionality**

<span id="page-24-3"></span>**7.2.1 AUTOSAR COM basis**

part of [\[3\]](#page-13-4).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

Mapping of a received network message (within an I-PDU) to more than one message data objects (1:n

Mapping of an internal message to more than one message data objects

Mapping an only locally send message to both an external send message object and an internal receive message object (1:n splitting mechanism)

M:1 sending; mapping of messages from multiple senders to one and the

splitting mechanism)

(1:n splitting mechanism)

same message object

<span id="page-24-1"></span>**7.1 Introduction**

*[\(SRS\\_Com\\_02037\)](#page-20-0)*

none

StartCOM, StopCOM,

StartPeriodic, StopPeriodic

See Chapter [8.3.](#page-80-1)

Out

none

none

COMErrorHook

COMCallback

phase, which is sent by the AUTOSAR COM module respectively, received by AUTOSAR COM module.

COMErrorGetServiceId

COMError\_Name1\_Name2 macros

StartCOMExtensions, InitMessage

4

not required, done by the RTE, see [\[7\]](#page-13-8) none

**Feature in [\[3\]](#page-13-4) Rationale Related API in [\[3\]](#page-13-4)**

AUTOSAR COM module.

Application modes not needed GetComApplicationMode

• [Com\\_IpduGroupStart](#page-82-6) • [Com\\_IpduGroupStop](#page-83-4)

reentrant. See Chapter [8.3.](#page-80-1)

still used in the selection of the transmission mode but there is no

Only I-PDU callouts with a defined AUTOSAR interface are supported by the AUTOSAR COM module. This is to

an own interface for error reporting instead of using error hooks

function of the AUTOSAR COM module will be explicitly defined within the AUTOSAR COM module's

Internal communication not required, ensured by RTE, see [\[7\]](#page-13-8) SendMessage, ReceiveMessage

**Table 7.1: Excluded features of [\[3\]](#page-13-4) in the AUTOSAR COM module**

The signals sent by the AUTOSAR COM module respectively received by the AU-

<value> This is the normal case: A valid value after initialization

**Table 7.2: Possible signal values**

26 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

avoid proprietary solutions.

Interface to indirect NM not needed I\_MessageTransfer, I\_MessageTime

• [Com\\_Init](#page-81-3) • [Com\\_DeInit](#page-82-5)

group mechanism

signal filtering

specification.

TOSAR COM module could have the values defined in Table [7.2.](#page-25-1)

init value See Chapter [7.3.1.4](#page-32-0) for details. data invalid value See Chapter [7.3.4](#page-41-0) for details.

<span id="page-25-1"></span>**Signal value Remark**

Overlapping messages in an I-PDU no use case, dangerous concept none

Usage of OIL OIL is not used to configure the

Start and stop of periodic messages no use case, is realized by I-PDU

Reentrancy Not all of the AUTOSAR API calls are

Sender side filtering no use case, the filter conditions are

Error hook routine The AUTOSAR COM module defines

Interface for callback routines The signatures for the used callback

Start-up behavior replaced by

Notification mechanisms TASK, FLAG

Network-order message callout CPU-order message callout

<span id="page-25-0"></span>**7.2.2 Signal Values**

and EVENT

<span id="page-26-0"></span>**7.2.3 Endianness Conversion and Sign Extension**

types:

• boolean

• uint8

• uint16

• uint32

• uint64

• sint8

• sint16

• sint32

• sint64

• uint8[n]

• float32

• float64

*[\(SRS\\_Com\\_02078,](#page-21-0) [SRS\\_Com\\_02094\)](#page-22-0)*

[\[SWS\\_Com\\_00675\]](#page-26-4)).c*[\(SRS\\_Com\\_02078\)](#page-21-0)*

OPAQUE.c*[\(SRS\\_Com\\_02078\)](#page-21-0)*

[SignalEndianness](#page-153-0)).

[ComSignalEndianness](#page-153-0).

<span id="page-26-4"></span>**[SWS\_Com\_00675]** dThe AUTOSAR COM module shall support the following data

The type uint8[n] is mapped to either [ComSignalType](#page-155-0) UINT8\_N or UINT8\_DYN.c

<span id="page-26-1"></span>**[SWS\_Com\_00007]** dThe AUTOSAR COM module shall support endianness conversion for all supported signed and unsigned integer data types (see

<span id="page-26-5"></span>**[SWS\_Com\_00810]** dThe AUTOSAR COM module shall treat non-integer data types (e.g. uint8[n] or float32) either like integer data types of the matching size or leave their contents uninterpreted in case their [ComSignalEndianness](#page-153-0) is configured to

<span id="page-26-2"></span>**[SWS\_Com\_00472]** dThe AUTOSAR COM module shall interpret opaque data as

For opaque data endianness, conversion has to be configured to OPAQUE (see [Com-](#page-153-0)

<span id="page-26-3"></span>**[SWS\_Com\_00674]** dThe AUTOSAR COM module shall extend the endianness con-

Chapter 2.4 of [\[3\]](#page-13-4) defines the endianness conversion for unsigned data types. The associated configurations can be found in Chapter [10.](#page-121-0) See also [ComSignalType](#page-155-0) and

27 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

uint8[n] and shall always map it to an n-bytes sized signal.c*[\(SRS\\_Com\\_02078\)](#page-21-0)*

version defined in Chapter 2.4 of [\[3\]](#page-13-4) to signed data types.c*[\(SRS\\_Com\\_02078\)](#page-21-0)*

<span id="page-27-9"></span>**[SWS\_Com\_00829]** dThe AUTOSAR COM module shall extend the endianness conversion defined in Chapter 2.4 of [\[3\]](#page-13-4) to signals of signal groups.c*[\(SRS\\_Com\\_02086\)](#page-21-1)*

AUTOSAR COM handles signals and group signals equally with respect to endianness

<span id="page-27-6"></span>**[SWS\_Com\_00008]** dThe AUTOSAR COM module shall extend received data to the size of the [ComSignalType](#page-155-0) of the receive signal (sign extension).c*[\(SRS\\_Com\\_02086\)](#page-21-1)*

The platform specific representation of signed data has to be taken into account. Neg-

Example: A 10-Bit signed signal is received and copied by [Com\\_ReceiveSignal](#page-87-4) to a 16-Bit signed integer variable. If (-3)decimal is received, the received 10-Bit signal has a value of 1111111101b. While copying it to the 16-Bit integer variable the value will be

<span id="page-27-8"></span>**[SWS\_Com\_00723]** dThe AUTOSAR COM module shall extend the init value ([Com-](#page-154-0)[SignalInitValue](#page-154-0)) of a signal to the size of its [ComSignalType](#page-155-0).c*[\(SRS\\_Com\\_-](#page-21-1)*

Note that the AUTOSAR COM module will not need to perform sign extensions on sender side as it is guaranteed that the values to be transmitted will always be sign-

<span id="page-27-7"></span>**[SWS\_Com\_00579]** dThe AUTOSAR COM module shall not support sign extension

<span id="page-27-3"></span>**[SWS\_Com\_00221]** dThe AUTOSAR COM module shall perform endianness conver-

<span id="page-27-4"></span>**[SWS\_Com\_00352]** dThe AUTOSAR COM module shall perform sign extensions and endianness conversion before performing filtering and notification detection on receiver

<span id="page-27-5"></span>**[SWS\_Com\_00580]** dBeside endianness conversion, the AUTOSAR COM module shall not support further conversions for signals with [ComSignalType](#page-155-0) FLOAT32 or FLOAT64. That is endianness conversion shall be supported but complex conversion or normalizations of fractions, exponents, signs or bias values shall not be supported.c

<span id="page-27-1"></span>**[SWS\_Com\_00694]** dThe AUTOSAR COM module shall evaluate each filtering condi-

<span id="page-27-2"></span>**[SWS\_Com\_00695]** dThe AUTOSAR COM module shall filter out signals only at re-

28 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ative values of signed data will be mapped correctly.

extended to 1111111111111101b.

extended. See also [\[SWS\\_Com\\_00785\]](#page-193-6).

For an overview, see Chapter [7.12.](#page-71-2)

*[\(SRS\\_Com\\_02078\)](#page-21-0)*

<span id="page-27-0"></span>**7.2.4 Filtering**

side.c*[\(SRS\\_Com\\_02078,](#page-21-0) [SRS\\_Com\\_02086\)](#page-21-1)*

tion to either true or false.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

ceiver side.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

for float32 and float64 data types.c*[\(SRS\\_Com\\_02086\)](#page-21-1)*

sion before the I-PDU callout on sender side.c*[\(SRS\\_Com\\_02078\)](#page-21-0)*

conversion.

*[02086\)](#page-21-1)*

<span id="page-28-3"></span>**[SWS\_Com\_00602]** dThe AUTOSAR COM module shall use filtering mechanisms on sender side for Transmission Mode Conditions (TMC) but it shall not filter out signals

The AUTOSAR COM module only provides the following [ComFilterAlgorithm](#page-134-1) of

To reduce complexity the AUTOSAR COM module does not support all filters defined in [\[3\]](#page-13-4). The not supported filters are either obsolete or special cases of other filters. For example, the filter NEW\_IS\_DIFFERENT is a special case of MASKED\_NEW\_

<span id="page-28-0"></span>**[SWS\_Com\_00325]** dThe AUTOSAR COM module shall support all filter mechanisms listed in [ComFilterAlgorithm](#page-134-1), considering the exceptions defined in

<span id="page-28-1"></span>**[SWS\_Com\_00380]** dFor signals with [ComSignalType](#page-155-0) FLOAT32, FLOAT64, UINT8\_ N or UINT8\_DYN, the AUTOSAR COM module shall only support [ComFilterAlgo-](#page-134-1)

<span id="page-28-2"></span>**[SWS\_Com\_00439]** dFor signals with [ComSignalType](#page-155-0) configured to BOOLEAN, the AUTOSAR COM module shall only support [ComFilterAlgorithm](#page-134-1) configured to:

29 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[rithm](#page-134-1) configured to ALWAYS, NEVER or ONE\_EVERY\_N.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

[\[SWS\\_Com\\_00380\]](#page-28-1) and [\[SWS\\_Com\\_00439\]](#page-28-2).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

For Transmission Mode Selection (TMS) see Chapters [7.3.3.2](#page-35-0) and [7.3.3.3.](#page-37-0)

on sender side.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

DIFFERS\_MASKED\_OLD with a fully set mask.

that which are defined in [\[3\]](#page-13-4):

• NEW\_IS\_WITHIN

• ONE\_EVERY\_N

• ALWAYS

• NEVER

• ONE\_EVERY\_N

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

• NEW\_IS\_OUTSIDE

• ALWAYS

• NEVER

<span id="page-29-7"></span>**[SWS\_Com\_00764]** dFor signals and group signals with [ComBitSize](#page-150-1) configured to 0, the AUTOSAR COM module shall not support the filter algorithm MASKED\_NEW\_

<span id="page-29-9"></span>**[SWS\_Com\_00866]** dIn case the configured filter condition is MASKED\_NEW\_DIF-FERS\_X, MASKED\_NEW\_EQUALS\_X, NEW\_IS\_OUTSIDE or NEW\_IS\_WITHIN, the AUTOSAR COM module shall calculate the reception filter by using only the least sig-

<span id="page-29-2"></span>**[SWS\_Com\_00273]** dIf the AUTOSAR COM module filters out a signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall discard that signal and shall not process it. See also [\[SWS\\_Com\\_00303\]](#page-29-4).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-29-8"></span>**[SWS\_Com\_00836]** dIf the AUTOSAR COM module filters out a group signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall

<span id="page-29-0"></span>**[SWS\_Com\_00132]** dThe AUTOSAR COM module shall support the filtering mechanisms as defined in [ComFilterAlgorithm](#page-134-1) also for signed data types.c*[\(SRS\\_Com\\_-](#page-20-0)*

In the case a filter is evaluated before a send-API has written the corresponding signal, there needs to be a way to determine the filter state of this signal. Some of the filters require a new\_value to evaluate the filter. However, this is only available after the signal has been updated using a send-API. Therefore, it is necessary to define the value used

<span id="page-29-5"></span>**[SWS\_Com\_00603]** dThe AUTOSAR COM module shall set the old\_value of the filtering mechanisms for each signal to the [ComSignalInitValue](#page-154-0) during start-up. See

<span id="page-29-6"></span>**[SWS\_Com\_00604]** dUntil the application has not updated the new\_value of the filtering mechanisms for a signal, the AUTOSAR COM module shall use the [ComSig-](#page-154-0)

The next two requirements clarify the definitions of [\[3\]](#page-13-4) according to the update of the

<span id="page-29-3"></span>**[SWS\_Com\_00302]** dIf the AUTOSAR COM module evaluates a filter for a signal to true, (value is not filtered out) then the AUTOSAR COM module shall place the value

<span id="page-29-4"></span>**[SWS\_Com\_00303]** dWhen a value is being filtered, if the filter does not allow the passage of the value (i.e. the filter evaluates to false) then the AUTOSAR COM module

<span id="page-29-1"></span>**[SWS\_Com\_00231]** dIn the case of [ComFilterAlgorithm](#page-134-1) is configured to ONE\_

30 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

shall not place that value into old\_value (as defined in [\[3\]](#page-13-4)).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

• set OCCURRENCE to zero when OCCURRENCE == PERIOD

• set FILTER to true, when OCCURRENCE == OFFSET

discard the whole signal group and shall not process it.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

by the filter for new\_value in the period before the first send takes place.

[nalInitValue](#page-154-0) as the new\_value for that signal.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

of that signal into old\_value (as defined in [\[3\]](#page-13-4)).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

EVERY\_N, the AUTOSAR COM module shall

nificant [ComBitSize](#page-150-1) bits of the filter parameters.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

DIFFERS\_MASKED\_OLD.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*[02037\)](#page-20-0)*

also [\[3\]](#page-13-4).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

old\_value of filters.

• increment OCCURRENCE after filter processing

For definition of OCCURRENCE, FILTER, OFFSET and PERIOD see [\[3\]](#page-13-4).

then more than one signal must pass through the filter before it returns true.

This definition exists to clarify the description of the ONE\_EVERY\_N filter in [\[3\]](#page-13-4).

The associated configuration items can be found in Chapter [10,](#page-121-0) see [ComFilter](#page-134-2).

true, the OCCURRENCE is also set to zero, see [\[SWS\\_Com\\_00787\]](#page-43-3).

Configuring [ComFilterAlgorithm](#page-134-1) to ONE\_EVERY\_N for a signal has the effect that the signal is passed by the filter (i.e. the filter returns true) once every PERIOD calls of the filter. If the OFFSET parameter is zero then the first time the filter is used the signal is allowed to pass (i.e. filter returns true). If the OFFSET is greater than zero

In case the I-PDU is started by [Com\\_IpduGroupStart](#page-82-6) with parameter initialize set to

<span id="page-30-1"></span>**[SWS\_Com\_00793]** dFor a signal with a configured reception filter MASKED\_NEW\_ DIFFERS\_MASKED\_OLD, the AUTOSAR COM module shall treat the first value received for this signal after a reception deadline monitoring timeout occurred for this signal the same way as if the value has passed the filter criteria.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

Hence, the AUTOSAR COM module will let pass any value for the filter MASKED\_ NEW\_DIFFERS\_MASKED\_OLD after an RX deadline timeout for the associated I-

The AUTOSAR COM module provides an integrated Signal Gateway for forwarding

The routing relations are be statically configured via the [ComGwMapping](#page-176-1) configuration

As shown in Figure [7.3](#page-73-0) and Figure [7.4,](#page-74-1) the integrated Signal Gateway acts as a receiver for all signals or group signals which are configured as a source for gatewayed signals.

After the Signal Gateway received signal or group signals for routing, it acts immediately as a sender for these signals or group signals respectively. This is shown in Figure [7.2](#page-72-0) and Figure [7.4.](#page-74-1) The signal processing does not differ if the integrated Signal Gateway forwards a signal / group signal or if a Software Component sends it.

Since the gateway relations are statically configured, an optimized Signal Gateway might skip some processing stages for concrete configurations. For example, the endianness conversion is not necessary in certain cases. Of course, such optimizations should not lead to any different logical behavior or different representations on the target bus. Optimizations may only be introduced to increase the Signal Gateway's

31 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

PDU.

container.

performance.

<span id="page-30-0"></span>**7.2.5 Signal Gateway**

signals and group signals in a 1:n manner.

As shown in Figure [7.3](#page-73-0) a received signal or group signal might be received on the local

Figure [7.2](#page-72-0) and Figure [7.3](#page-73-0) show shadow buffers only for group signals that are received by the RTE. The integrated Signal Gateway has of course to ensure to handle group signals consistently but there is no predetermined way in which this must be imple-

<span id="page-31-8"></span>**[SWS\_Com\_00370]** dThe Signal Gateway of the AUTOSAR COM module shall scale

<span id="page-31-7"></span>**[SWS\_Com\_00217]** dThe AUTOSAR COM module shall initialize each I-PDU during execution of [Com\\_Init](#page-81-3), firstly byte wise with the [ComTxIPduUnusedAreasDefault](#page-146-1) value and then bit wise according to initial values ([ComSignalInitValue](#page-154-0)) of the contained signals and the update-bits (see [\[SWS\\_Com\\_00117\]](#page-32-5)).c*[\(SRS\\_BSW\\_00101\)](#page-18-1)*

The C initialization code, also known as start-up code, initializes global and static variables with the initial values. It must be executed before any call of an AUTOSAR COM

<span id="page-31-6"></span>**[SWS\_Com\_00128]** dThe AUTOSAR COM module's initialization function [Com\\_Init](#page-81-3) shall initialize all internal data that is not yet initialized by the start-up code e.g. C-

This initialization chapter is not complete. Details about initialization of some AU-TOSAR COM module's features are described within the different feature chapters.

<span id="page-31-5"></span>**[SWS\_Com\_00015]** dThe AUTOSAR COM module shall fill not used areas within an I-PDU with a value determined by configuration parameter [ComTxIPduUnusedAr-](#page-146-1)

32 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

down to no size if no signal routing functionality is needed.c*[\(SRS\\_GTW\\_06064\)](#page-23-0)*

This chapter describes the actions that will be performed during [Com\\_Init](#page-81-3).

ECU and be a source for a gateway action at the same time.

mented.

<span id="page-31-0"></span>**7.3 Normal Operation**

<span id="page-31-1"></span>**7.3.1 Start-Up Behavior**

<span id="page-31-2"></span>**7.3.1.1 Preconditions**

module's service.

<span id="page-31-3"></span>**7.3.1.2 Initialization**

structs.c*[\(SRS\\_BSW\\_00101\)](#page-18-1)*

<span id="page-31-4"></span>**7.3.1.3 Initialization of Not Used Areas of an I-PDU**

[easDefault](#page-146-1) e.g. 0xFF.c*[\(SRS\\_BSW\\_00101,](#page-18-1) [SRS\\_Com\\_02042\)](#page-20-1)*

<span id="page-32-0"></span>**7.3.1.4 Initialization of Signals and Update-Bits**

in the related I-PDU; see [\[SWS\\_Com\\_00217\]](#page-31-7).

<span id="page-32-1"></span>**7.3.1.5 Initialization of I-PDU Groups**

are stopped, see also [\[SWS\\_Com\\_00129\]](#page-82-2).

The replication of signals is defined in Chapter [7.3.3.4.](#page-39-0)

<span id="page-32-3"></span>**7.3.3 Communication Modes**

are shown in Chapter [B.](#page-200-0)

*[SRS\\_Com\\_02058\)](#page-21-3)*

<span id="page-32-2"></span>**7.3.2 De-Initialization**

parameter [ComSignalInitValue](#page-154-0).c*[\(SRS\\_BSW\\_00101\)](#page-18-1)*

[validValue](#page-153-1). These can be different for each signal.

<span id="page-32-4"></span>**[SWS\_Com\_00098]** dThe AUTOSAR COM module shall initialize each signal of n-bit sized signal type on sender and receiver side with the lower n-bits of its configuration

The configured [ComSignalInitValue](#page-154-0) is also used for the initialization of the signal

The [ComSignalInitValue](#page-154-0) of a signal can be identical to its [ComSignalDataIn-](#page-153-1)

<span id="page-32-5"></span>**[SWS\_Com\_00117]** dThe AUTOSAR COM module shall clear all update-bits during initialization. See also [\[SWS\\_Com\\_00059\]](#page-65-1).c*[\(SRS\\_BSW\\_00101,](#page-18-1) [SRS\\_Com\\_02030,](#page-19-0)*

<span id="page-32-6"></span>**[SWS\_Com\_00444]** dBy default, all I-PDU groups shall be in the state stopped and they shall not be started automatically by a call to [Com\\_Init](#page-81-3).c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

The AUTOSAR COM module provides the API function [Com\\_DeInit](#page-82-5) for deinitialization of the COM layer. This means, after de-initialization of the layer, no communication via the AUTOSAR COM module is possible and all started I-PDU groups

This chapter defines the signal flow in the AUTOSAR COM module. It further defines the different transmission modes provided by the AUTOSAR COM module. Chapter [7.3.3.2](#page-35-0) defines a mechanism to switch between two transmission modes for one I-PDU.

Exemplary communication use cases that the AUTOSAR COM module can deal with

33 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-33-0"></span>**7.3.3.1 Transfer Properties and I-PDU Transmission Mode**

are to be completed with the definitions in Chapter 2.3.3 of [\[3\]](#page-13-4).

The AUTOSAR COM module supports several transfer properties for signals and several transmission modes for I-PDUs. The definitions in this chapters are based on and

<span id="page-33-3"></span>**[SWS\_Com\_00330]** dAt any send request of a signal with [ComTransferProperty](#page-157-0) TRIGGERED assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-173-0) plus one transmissions of the assigned

<span id="page-33-5"></span>**[SWS\_Com\_00767]** dAt any send request of a signal with [ComTransferProperty](#page-157-0) TRIGGERED\_WITHOUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU.c*[\(SRS\\_-](#page-21-2)*

<span id="page-33-4"></span>**[SWS\_Com\_00734]** dAt a send request of a signal with [ComTransferProperty](#page-157-0) TRIGGERED\_ON\_CHANGE assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-173-0) plus one transmissions of the assigned I-PDU, if the new sent signal differs to the locally stored (last sent or init)

<span id="page-33-6"></span>**[SWS\_Com\_00768]** dAt a send request of a signal with [ComTransferProperty](#page-157-0) TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if the new sent signal differs to the locally stored (last sent or init) in length or

<span id="page-33-1"></span>**[SWS\_Com\_00762]** dThe AUTOSAR COM module shall not support the transfer properties TRIGGERED\_ON\_CHANGE and TRIGGERED\_ON\_CHANGE\_WITH-OUT\_REPETITION for signals and group signals with [ComBitSize](#page-150-1) configured to 0.c

The support of the transfer properties TRIGGERED\_ON\_CHANGE and TRIGGERED\_ ON\_CHANGE\_WITHOUT\_REPETITION is not restricted to certain signal types. Hence, they are supported for all possible signal types. This includes even the byte

The details of the transmission replication mechanism are specified in Chapter [7.3.3.4.](#page-39-0)

<span id="page-33-2"></span>**[SWS\_Com\_00135]** dThe AUTOSAR COM module shall not initiate transmissions for

34 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

I-PDUs that have the [ComTxModeMode](#page-172-1) NONE.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

**7.3.3.1.1 Signals**

I-PDU.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

in length or value.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

value.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

array types, e.g. UINT8\_N.

*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*[Com\\_02083\)](#page-21-2)*

It is possible to request I-PDUs with [ComTxModeMode](#page-172-1) NONE via [Com\\_Trigger-](#page-101-4)

A pending signal associated with an I-PDU is transmitted if the I-PDU's transmission is triggered for any reason. For example, if a signal with [ComTransferProperty](#page-157-0) TRIG-GERED within the same I-PDU is sent or the I-PDU sending is scheduled because of

The bus-timing of I-PDUs can be controlled by send requests of the users (e.g. RTE, SwCluC) in combination with the transmission mode and the transfer property as described above. Additionally, the PDU Router, especially in case of FlexRay and LIN, can control it with the service [Com\\_TriggerTransmit](#page-101-4). In the latter case, the PDU

The function [Com\\_TriggerTransmit](#page-101-4) can be called for any I-PDU regardless of its transmission mode. This allows LIN and FlexRay to use all the available transmission modes, particularly for sporadic communication. The NM also uses this mechanism to

In AUTOSAR COM also signal groups and group signals may have a transfer property, defining in combination with the transmission mode, if the I-PDU is sent out in case of

<span id="page-34-0"></span>**[SWS\_Com\_00741]** dAt any send request of a signal group with [ComTransferProp](#page-163-0)[erty](#page-163-0) TRIGGERED assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-173-0) plus one transmissions of the as-

<span id="page-34-2"></span>**[SWS\_Com\_00769]** dAt any send request of a signal group with [ComTransferProp](#page-163-0)[erty](#page-163-0) TRIGGERED\_WITHOUT\_REPETITION assigned to an I-PDU with [ComTx-](#page-172-1)[ModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall initiate one transmission of the assigned I-PDU within the next main function at the latest.c*[\(SRS\\_Com\\_-](#page-21-2)*

<span id="page-34-1"></span>**[SWS\_Com\_00742]** dRegarding signal groups with [ComTransferProperty](#page-163-0) TRIG-GERED\_ON\_CHANGE which do not contain any signals that have an own [ComTrans-](#page-170-0)

At any send request of such a signal group assigned to an I-PDU with [ComTxMode-](#page-172-1)[Mode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-173-0) plus one transmissions of the assigned I-PDU, if at least one new sent group signal differs to the

35 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

locally stored (last sent or init) in length or value.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

Router requests I-PDUs to be sent from the AUTOSAR COM module.

an update of a signal group or group signal, respectively.

[Transmit](#page-101-4).

send user data.

*[02083\)](#page-21-2)*

<span id="page-34-3"></span>**7.3.3.1.2 Signal Groups**

signed I-PDU.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

[ferProperty](#page-170-0) configured:

[ComTxModeMode](#page-172-1) PERIODIC or MIXED.

<span id="page-35-3"></span>**[SWS\_Com\_00743]** dRegarding signal groups with [ComTransferProperty](#page-163-0) TRIG-GERED\_ON\_CHANGE which contain any signals that have an own [ComTransfer-](#page-170-0)

At any send request of such a signal group assigned to an I-PDU with [ComTxMode-](#page-172-1)[Mode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-173-0) plus one transmissions of the assigned I-PDU, if at least one new sent group signal configured with [ComTransferProperty](#page-170-0) TRIGGERED\_ON\_CHANGE differs to the locally

<span id="page-35-4"></span>**[SWS\_Com\_00770]** dAt a send request of a signal group with [ComTransferProp](#page-163-0)[erty](#page-163-0) TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if at least one new sent group signal differs to the locally stored (last

I-PDUs carry signals. Because an I-PDU can contain more than one signal, in the following, a method is defined to derive the I-PDU's transmission mode from the state

The AUTOSAR COM module allows configuring statically two different transmission modes for each I-PDU (see [\[SWS\\_Com\\_00032\]](#page-36-2)). The transmission mode of an I-PDU that is valid at a specific point in time is selected using only the values of the signals

The signals of one I-PDU that contribute to the selection of one of the two transmission modes as well as the conditions used for the selection of the transmission mode are

For the selection of the transmission mode, the AUTOSAR COM module treats group

<span id="page-35-1"></span>**[SWS\_Com\_00676]** dFor the evaluation of a TMS, the AUTOSAR COM module shall take all those (group) signals into account whose configuration include a configured [ComFilter](#page-134-2) container. See included containers of [ComSignal](#page-150-2) and [ComGroupSig-](#page-166-1)

If a signal of an I-PDU with [ComIPduDirection](#page-139-0) configured to SEND has a configuration container [ComFilter](#page-134-2) included, the signal is named to contribute to the TMS of this I-PDU. If the configuration container for that signal has no assigned configuration

<span id="page-35-2"></span>**[SWS\_Com\_00677]** dIf no signal within an I-PDU contributes to the calculation of the TMS, then the AUTOSAR COM module shall evaluate the TMS of this I-PDU as true.c

36 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

stored (last sent or init) in length or value.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

<span id="page-35-0"></span>**7.3.3.2 Selection of the Transmission Mode for one specific I-PDU**

sent or init) in length or value.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

of the signals that are contained in one specific I-PDU.

configured statically, see [\[SWS\\_Com\\_00676\]](#page-35-1).

container [ComFilter](#page-134-2), then it does not contribute to a TMS.

that are mapped to this I-PDU.

signals like normal signals.

[nal](#page-166-1).c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

*[\(SRS\\_Com\\_02084,](#page-21-4) [SRS\\_Com\\_02041\)](#page-20-2)*

[Property](#page-170-0) configured:

<span id="page-36-0"></span>**[SWS\_Com\_00678]** dIf the AUTOSAR COM module evaluates the TMC of a contributing signal as true, then the AUTOSAR COM module shall evaluate the TMS as true.c

<span id="page-36-1"></span>**[SWS\_Com\_00679]** dIf the AUTOSAR COM module evaluates no TMC of a contributing signal as true, then the AUTOSAR COM module shall evaluate the TMS as false.c

<span id="page-36-9"></span>**[SWS\_Com\_00605]** dThe AUTOSAR COM module shall define a Transmission Mode

<span id="page-36-8"></span>**[SWS\_Com\_00245]** dThe AUTOSAR COM module shall re-calculate the TMS for an I-PDU, after a contained signal was updated by a call to [Com\\_SendSignal](#page-85-5) or [Com\\_-](#page-88-7)

<span id="page-36-10"></span>**[SWS\_Com\_00763]** dFor the calculation of the transmission mode with the configured condition MASKED\_NEW\_DIFFERS\_MASKED\_OLD, the AUTOSAR COM mod-

<span id="page-36-11"></span>**[SWS\_Com\_00813]** dFor the calculation of the transmission mode with a configured condition MASKED\_NEW\_DIFFERS\_X, MASKED\_NEW\_EQUALS\_X, NEW\_IS\_ OUTSIDE or NEW\_IS\_WITHIN, the AUTOSAR COM module shall use all bits of the

Note that a signal with [ComFilterAlgorithm](#page-134-1) configured to ALWAYS, will always set the TMS of the respective I-PDU to true. Therefore, care must be taken when defining

<span id="page-36-2"></span>**[SWS\_Com\_00032]** dIf the TMS of an I-PDU evaluates to true, then the AUTOSAR COM module shall use the [ComTxModeMode](#page-172-1) defined in configuration container

<span id="page-36-7"></span>**[SWS\_Com\_00799]** dIf the TMS for an I-PDU evaluates to false, then the AUTOSAR COM module shall use the [ComTxModeMode](#page-172-1) defined in configuration container

<span id="page-36-3"></span>**[SWS\_Com\_00238]** dIn each of the two TMS states, the rules for combination of transfer properties of signals and transmission modes of I-PDUs shall apply as defined in

<span id="page-36-4"></span>**[SWS\_Com\_00239]** dWhen the TMS state of an I-PDU changes, the AUTOSAR COM module shall use the now valid transmission mode immediately (within the next main function at the latest). That means, first the AUTOSAR COM module shall perform the mode change and after that, the AUTOSAR COM module shall execute any resulting

<span id="page-36-5"></span>**[SWS\_Com\_00244]** dIf a change of the TMS causes a change of the transmission mode for an I-PDU, then the AUTOSAR COM module shall restart the timer for the cycle time of the transmission mode PERIODIC and MIXED.c*[\(SRS\\_Com\\_02082\)](#page-21-5)*

<span id="page-36-6"></span>**[SWS\_Com\_00495]** dWhen a call to [Com\\_SendSignal](#page-85-5) or [Com\\_SendSignalGroup](#page-88-7) results into a change of the transmission mode of a started I-PDU to the transmis-

37 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComTxModeTrue](#page-175-2) for that I-PDU.c*[\(SRS\\_Com\\_02082,](#page-21-5) [SRS\\_Com\\_02084\)](#page-21-4)*

[ComTxModeFalse](#page-175-3) for that I-PDU.c*[\(SRS\\_Com\\_02082,](#page-21-5) [SRS\\_Com\\_02084\)](#page-21-4)*

calls to PduR\_ComTransmit caused by mode change.c*[\(SRS\\_Com\\_02082\)](#page-21-5)*

Selector, for each I-PDU. See definition of TMS above.c*[\(SRS\\_Com\\_02084\)](#page-21-4)*

ule shall use the least significant [ComBitSize](#page-150-1) bits only.c*[\(SRS\\_Com\\_02084\)](#page-21-4)*

*[\(SRS\\_Com\\_02084,](#page-21-4) [SRS\\_Com\\_02041\)](#page-20-2)*

*[\(SRS\\_Com\\_02084,](#page-21-4) [SRS\\_Com\\_02041\)](#page-20-2)*

[SendSignalGroup](#page-88-7).c*[\(SRS\\_Com\\_02084\)](#page-21-4)*

configured [ComSignalType](#page-155-0).c*[\(SRS\\_Com\\_02084\)](#page-21-4)*

the signals that contribute to the TMS.

Chapter 2.3 of [\[3\]](#page-13-4).c*[\(SRS\\_Com\\_02082\)](#page-21-5)*

sion mode PERIODIC or MIXED, then the AUTOSAR COM module shall start the new transmission cycle with a call to PduR\_ComTransmit within the next main function at the latest. The transmission shall be initiated regardless of the transfer property of the signal or signal group that caused the transmission mode switch. The minimum delay

See also Figure [7.3](#page-73-0) The AUTOSAR COM module's interaction model for reception.

The [ComTxModeTimeOffset](#page-174-0) is not respected. It is only respected by explicit I-PDU transmission mode switches, for example by [Com\\_IpduGroupStart](#page-82-6) or [Com\\_-](#page-100-4)

<span id="page-37-1"></span>**[SWS\_Com\_00582]** dIf a change of the TMS causes a change to the transmission mode DIRECT, an immediate (within the next main function at the latest unless shifted due to the MDT) direct / n-times transmission to the underlying layer shall be initiated.c

The above requirement clarifies the behavior in case the TMS-switch to [ComTxMode-](#page-172-1)[Mode](#page-172-1) DIRECT was triggered by a signal with [ComTransferProperty](#page-157-0) PENDING.

If the [ComTxModeMode](#page-172-1) of an I-PDU is configured to NONE no transmission will be initiated by AUTOSAR COM. This can be used to prevent transmitting an I-PDU, for

<span id="page-37-2"></span>**[SWS\_Com\_00478]** dThe AUTOSAR COM module shall send out an I-PDU at most

After a send request from the user (e.g. RTE or SwCluC) for a specific signal, the signal is written to the appropriate I-PDU buffer as defined by configuration, and the selection of the transmission mode of the I-PDUs is done according to Chapter [7.3.3.2.](#page-35-0)

38 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Figure [7.1](#page-38-0) shows the signal flow (Conditions are the same as Filters in [\[3\]](#page-13-4)):

once within one call of [Com\\_MainFunctionTx](#page-108-7).c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

<span id="page-37-0"></span>**7.3.3.3 Signal Flow and Transmission Mode Selection**

time shall still be respected.c*[\(SRS\\_Com\\_02082\)](#page-21-5)*

example in case the TMS evaluates to false.

[SwitchIpduTxMode](#page-100-4).

*[\(SRS\\_Com\\_02082\)](#page-21-5)*

<span id="page-38-0"></span>**Figure 7.1: Logical signal flow in the AUTOSAR COM module shown for two signals**

39 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**(Signal1 and Signal2) that are mapped to one I-PDU (IPDUk)**

<span id="page-39-0"></span>**7.3.3.4 Replication of Signal Transmission Requests**

parameter [ComTxModeNumberOfRepetitions](#page-173-0).

main function at the latest.c*[\(SRS\\_Com\\_02080\)](#page-21-6)*

mations for this send-request are received.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

mation.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

transmission mode of [\[3\]](#page-13-4).

See also Use case [B.4.](#page-203-0)

request can safely be ignored.

transmission.

The number of repetitions of transmission requests in the [ComTxModeMode](#page-172-1) DIRECT or MIXED for a send request by the user (e.g. RTE or SwCluC) is defined by configuration

<span id="page-39-3"></span>**[SWS\_Com\_00467]** dIf [ComRetryFailedTransmitRequests](#page-126-0) is not set to true and an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED and [ComTxModeNumberOfRep](#page-173-0)[etitions](#page-173-0) set to 0 is triggered for sending, the AUTOSAR COM module shall invoke PduR\_ComTransmit for this I-PDU just once, independently of the result of the confir-

Configuring [ComTxModeNumberOfRepetitions](#page-173-0) to 0 imitates the original direct

<span id="page-39-1"></span>**[SWS\_Com\_00279]** dIf a new send request is received from the user (e.g. RTE or SwCluC) while sending n transmissions belonging together (e.g. after the 3rd of 5 repetitions, see [\[SWS\\_Com\\_00305\]](#page-39-2)) the AUTOSAR COM module shall cancel the outstanding transmission repetitions and start processing the new request within the next

<span id="page-39-2"></span>**[SWS\_Com\_00305]** dIn case of sending an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED and [ComTxModeNumberOfRepetitions](#page-173-0) greater than 0, the AUTOSAR COM module shall call PduR\_ComTransmit periodically, with period [ComTxModeRepeti](#page-173-1)[tionPeriod](#page-173-1) until [ComTxModeNumberOfRepetitions](#page-173-0) plus one successful confir-

[\[SWS\\_Com\\_00305\]](#page-39-2) assumes that CAN does not have a queue for these I-PDUs. There is a race condition in the interaction between the CAN driver, interface and hardware that may cause an extra transmission to occur in certain unlikely circumstances.

If the underlying layer returns E\_NOT\_OK while an N-Times transmission is in progress, this error notification will be ignored, unless [ComRetryFailedTransmitRequests](#page-126-0) is set to true (see also [\[SWS\\_Com\\_00773\]](#page-40-1)). As [\[SWS\\_Com\\_00305\]](#page-39-2) specifies, only confirmed transmissions are counted for the N-Times transmission, erroneous send

If the N-Times transmission is requested in transmission mode MIXED after a cyclic transmission of the MIXED transmission mode with a pending confirmation, the confirmation of the cyclic transmission will be assigned to the N-Times transmission. In this case, only n-1 transmissions of the new value of the N-Times request are observed. The transmission deadline monitoring timer will then be reset earliest after the N-Times request is completed. This must be respected when configuring the transmission deadline monitoring timer in conjunction with the MIXED transmission mode and N-Times

<span id="page-39-4"></span>**[SWS\_Com\_00494]** dIf within the transmission mode MIXED an N-Times transmission request overlaps with the cyclic part of the mixed transmission the cyclic transmission

40 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

shall be counted as the corresponding transmission of the N-Times transmission re-

<span id="page-40-5"></span>**[SWS\_Com\_00392]** dIf a transmission deadline monitoring timeout occurs before the N-Times transmission is complete, then the AUTOSAR COM module shall not initiate

The minimum delay time will always be taken into account as defined in Chapter 2.3.4

To avoid bursts in start-up a time offset can be configured per I-PDU. See [ComTxMod-](#page-174-0)

The time between two repetitions is configured by configuration parameter [ComTxMod-](#page-173-1)

If the transmission mode change leads to the start of the MIXED transmission mode by sending a triggered signal and [ComTxModeNumberOfRepetitions](#page-173-0) is configured greater than or equal to 1, then there will be at least [ComTxModeNumberOfRepe](#page-173-0)[titions](#page-173-0) plus one transmission requests to the PDU Router at the beginning of the

<span id="page-40-1"></span>**[SWS\_Com\_00773]** dIf [ComRetryFailedTransmitRequests](#page-126-0) is set to true, the return value of PduR\_ComTransmit shall be evaluated. If the return value of PduR\_ ComTransmit is not equal to E\_OK, the AUTOSAR COM Module shall invoke PduR\_ ComTransmit for the not sent I-PDU again within the next [Com\\_MainFunctionTx](#page-108-7).c

[\[SWS\\_Com\\_00773\]](#page-40-1) may lead to multiple retries for the same failed transmission request. [\[SWS\\_Com\\_00773\]](#page-40-1) is not affected by transmission mode changes. [\[SWS\\_Com\\_00773\]](#page-40-1) has no influence on a potential repetition period. Any repetitions

<span id="page-40-2"></span>**[SWS\_Com\_00774]** dThe AUTOSAR COM module shall start the transmission deadline monitoring independently of possible retries. Subsequent retries shall not affect

<span id="page-40-3"></span>**[SWS\_Com\_00775]** dIf [ComRetryFailedTransmitRequests](#page-126-0) is set to true and a transmission deadline monitoring timeout occurs for an I-PDU, the AUTOSAR COM module shall expire any pending transmission request for this I-PDU.c*[\(SRS\\_Com\\_-](#page-20-0)*

<span id="page-40-4"></span>**[SWS\_Com\_00776]** dThe cycle timer for a cyclic transmission shall always start with

41 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

further transmissions for this N-Times transmission.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

MIXED transmission mode. See also [\[SWS\\_Com\\_00305\]](#page-39-2).

If the I-PDU is updated in between, the new data will be sent.

transmission deadline monitoring.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

the first transmit attempt.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-40-0"></span>**7.3.3.5 Retry Failed Transmission Requests**

will occur as if no retry had taken place.

quest.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

[eTimeOffset](#page-174-0) for details.

[eRepetitionPeriod](#page-173-1).

*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*[02037\)](#page-20-0)*

of [\[3\]](#page-13-4).

The AUTOSAR COM module provides the possibility for the sender to indicate that it is not able to provide a valid value for a corresponding signal, for example in case a sensor is faulty. The AUTOSAR COM module allows defining a [ComSignalDataIn-](#page-153-1)

<span id="page-41-3"></span>**[SWS\_Com\_00099]** dBy a call to [Com\\_InvalidateSignal](#page-97-4), the AUTOSAR COM module shall perform internally a [Com\\_SendSignal](#page-85-5) with the configured [ComSignal-](#page-153-1)

The [ComTransferProperty](#page-157-0) and the transmission mode determine the transmission of the [ComSignalDataInvalidValue](#page-153-1) on the bus. The internally performed [Com\\_-](#page-85-5) [SendSignal](#page-85-5) with the data invalid value leads to data invalid value to be used as

The VFB defines only one attribute for a complex data type. Therefore, the best mapping of an invalidated complex data type to an invalidated signal group is to invalidate all group signals of a signal group. Therefore, the user (e.g. RTE or SwCluC) can also request to invalidate the complete signal group by a call to [Com\\_InvalidateSig-](#page-98-5)

<span id="page-41-4"></span>**[SWS\_Com\_00680]** dIf the configured [ComSignalDataInvalidValue](#page-153-1) is received for a signal and the [ComDataInvalidAction](#page-151-0) is configured to NOTIFY for this signal, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) via the configured [<ComUser\\_CbkInv>](#page-114-1) function. In this case, no other signal processing like filtering

The reception deadline monitoring timer is also restarted in case of receiving an invalid

<span id="page-41-5"></span>**[SWS\_Com\_00681]** dIf the configured [ComSignalDataInvalidValue](#page-153-1) is received for a signal and the [ComDataInvalidAction](#page-151-0) is configured to REPLACE for this signal, the AUTOSAR COM module shall replace the signal's value by its configured [ComSignalInitValue](#page-154-0). After the replacement, the normal signal processing like filtering and notification shall take place as if the [ComSignalInitValue](#page-154-0) would have been received instead of the [ComSignalDataInvalidValue](#page-153-1).c*[\(SRS\\_Com\\_02079,](#page-21-8)*

<span id="page-41-6"></span>**[SWS\_Com\_00682]** dIf the configured [ComSignalDataInvalidValue](#page-167-0) is received for at least one group signal of a signal group and the [ComDataInvalidAction](#page-160-1) is

42 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-41-0"></span>**7.3.4 Signal Invalidation**

[validValue](#page-153-1) during configuration.

current value for filters and TMS.

[nalGroup](#page-98-5).

*[SRS\\_Com\\_02087\)](#page-21-9)*

<span id="page-41-1"></span>**7.3.4.1 Transmission of an Invalidated Signal**

The data invalid values are configured per [ComGroupSignal](#page-166-1).

or the normal signal indication shall take place.c*[\(SRS\\_Com\\_02079\)](#page-21-8)*

[DataInvalidValue](#page-153-1).c*[\(SRS\\_Com\\_02077\)](#page-21-7)*

<span id="page-41-2"></span>**7.3.4.2 Reception of an Invalidated Signal**

signal or signal group, see [\[SWS\\_Com\\_00738\]](#page-51-6).

configured to NOTIFY for this signal group, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) via the configured [<ComUser\\_CbkInv>](#page-114-1) function. In this case, no other signal group / group signal processing like the normal indication shall

<span id="page-42-4"></span>**[SWS\_Com\_00683]** dIf the configured [ComSignalDataInvalidValue](#page-167-0) is received for at least one group signal of a signal group and the [ComDataInvalidAction](#page-160-1) is configured to REPLACE for this signal group, the AUTOSAR COM module shall replace all group signals of this signal group by their configured [ComSignalInitValue](#page-168-0) values. After the replacement, the normal signal group / group signal processing like reception notification shall take place as if the [ComSignalInitValue](#page-168-0) would have

<span id="page-42-2"></span>**[SWS\_Com\_00717]** dIf the configured [ComSignalDataInvalidValue](#page-153-1) is received for a signal and its [ComDataInvalidAction](#page-151-0) is configured to NOTIFY, the AUTOSAR COM module shall not store the received [ComSignalDataInvalidValue](#page-153-1) into the

The next call to [Com\\_ReceiveSignal](#page-87-4) will return the last valid received signal or the

<span id="page-42-3"></span>**[SWS\_Com\_00718]** dIf the configured [ComSignalDataInvalidValue](#page-167-0) is received for at least one group signal of a signal group and its [ComDataInvalidAction](#page-160-1) is configured to NOTIFY, the AUTOSAR COM module shall not store any of the received

The next call to [Com\\_ReceiveSignalGroup](#page-89-5) will copy the last valid received group signals or the [ComSignalInitValue](#page-168-0) in case the signal group was not received yet

2. An I-PDU is active (started) if it belongs to a started I-PDU group (see [\[SWS\\_Com\\_00771\]](#page-43-2)) or it does not belong to any I-PDU group and it was started

4. I-PDU groups may contain only I-PDUs of the same direction (i.e. send or re-

Rules 1 and 3 are supported by the COM configuration. The maximum number of

43 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

3. The maximum number of I-PDU groups is pre-compile configurable.

supported I-PDU groups can be configured via [ComSupportedIPduGroups](#page-127-0).

[ComSignalInitValue](#page-154-0) in case no signal was received yet respectively.

take place.c*[\(SRS\\_Com\\_02079\)](#page-21-8)*

signal object.c*[\(SRS\\_Com\\_02079\)](#page-21-8)*

respectively into the shadow buffer.

<span id="page-42-1"></span>**7.3.5.1 I-PDU Group Definitions**

For an I-PDU group the following rules apply:

1. An I-PDU can belong to any I-PDU group.

implicitly (see [\[SWS\\_Com\\_00840\]](#page-43-4)).

ceive), see [\[SWS\\_Com\\_00871\]](#page-195-4).

<span id="page-42-0"></span>**7.3.5 Handling of I-PDUs**

been received for all group signals.c*[\(SRS\\_Com\\_02087\)](#page-21-9)*

group signals into the signal objects.c*[\(SRS\\_Com\\_02079\)](#page-21-8)*

<span id="page-43-2"></span>**[SWS\_Com\_00771]** dAn I-PDU is active (started) if at least one I-PDU group is active

For the AUTOSAR COM module, the nesting of I-PDU groups is purely conceptual and must be resolved by an appropriate configuration and / or usage of the AUTOSAR

For example, if an I-PDU "BUS1 RX Function1" belongs to I-PDU group "BUS1 RX" and I-PDU group "BUS1 RX" is included in I-PDU group "BUS1" then I-PDU "BUS1 RX Function1" must also be included in I-PDU group "BUS1". Such dependencies need to

Once again, the COM module does not know or handle any grouping of I-PDUs. Any I-PDU grouping must be handled either via configuration or by the calling module.

Further, it is expected that the complete state handling of I-PDU groups is done outside of the AUTOSAR COM module, e.g. within the Basic Software Mode Manager. In case of a state change, the module managing the I-PDU group states consistently starts or stops the I-PDU groups via [Com\\_IpduGroupStart](#page-82-6) and [Com\\_IpduGroupStop](#page-83-4).

The state of I-PDUs that are not assigned to any I-PDU group cannot be changed,

<span id="page-43-4"></span>**[SWS\_Com\_00840]** dIf an I-PDU is not assigned to any I-PDU group, the AUTOSAR COM shall start this I-PDU within [Com\\_Init](#page-81-3) as if it would be started by [Com\\_Ip-](#page-82-6)

Since the AUTOSAR COM never stops such an I-PDU implicitely and it is not assigned

By default all I-PDU groups are stopped, see [\[SWS\\_Com\\_00444\]](#page-32-6). A call to [Com\\_-](#page-82-6)

<span id="page-43-1"></span>**[SWS\_Com\_00114]** dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6), the AUTOSAR COM module shall permit to transmit / receive its signals and signal groups.c*[\(SRS\\_-](#page-19-1)*

<span id="page-43-3"></span>**[SWS\_Com\_00787]** dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6), the AUTOSAR

1. [ComMinimumDelayTime](#page-145-1) of I-PDUs in transmission mode DIRECT or MIXED

44 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

2. restart all reception deadline monitoring timers for all signals with a non-zero

[duGroupStart](#page-82-6) with parameter Initialize set to true.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

[IpduGroupStart](#page-82-6) starts an I-PDU group if it was previously stopped.

COM module shall always initialize the following attributes of this I-PDU:

to any I-PDU group, such an I-PDU can never be stopped.

(started) it belongs to.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

be resolved at configuration time.

therefore they are started implicitly:

<span id="page-43-0"></span>**7.3.5.2 Starting of I-PDU Groups**

configured [ComFirstTimeout](#page-151-1)

See also Chapter [7.3.5.2.](#page-43-0)

*[Com\\_00218\)](#page-19-1)*

See also Table [7.4.](#page-46-3)

COM module.

3. cancel all transmission deadline monitoring timers and use [ComFirstTimeout](#page-151-1) (if configured) as value when a transmission timer is started the first time after

5. reset OCCURRENCE of filters with [ComFilterAlgorithm](#page-134-1) ONE\_EVERY\_N

<span id="page-44-0"></span>**[SWS\_Com\_00222]** dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6) with parameter Initialize set to true, the AUTOSAR COM module shall additionally to

3. old\_value of the filtering mechanisms for each signal to the [ComSignalInit-](#page-154-0)

4. [ComTxModeTimePeriod](#page-174-1) and [ComTxModeTimeOffset](#page-174-0) of I-PDUs in PERIODIC

<span id="page-44-1"></span>**[SWS\_Com\_00223]** dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6), the AUTOSAR COM module shall determine its transmission mode according to its current data con-

<span id="page-44-2"></span>**[SWS\_Com\_00228]** dIn some cases, an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6) before all its contained signals have been written. In this case, the AUTOSAR COM module shall use the [ComSignalInitValue](#page-154-0) for the missing signal data.c*[\(SRS\\_-](#page-19-1)*

<span id="page-44-3"></span>**[SWS\_Com\_00229]** dWhen an I-PDU is started and one or more signals in that I-PDU have already been written via one of the send APIs by the upper layer, the AUTOSAR COM module shall use the most recently obtained values to determine the TMS of the

<span id="page-44-4"></span>**[SWS\_Com\_00733]** dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6) and the I-PDU contains signals that have deadline monitoring configured [ComFirstTimeout](#page-151-1), [Com-](#page-156-0)[Timeout](#page-156-0), the AUTOSAR COM module shall start the deadline monitoring for these signals independently of the value of the initialize parameter.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

Note, in case an I-PDU is started by [Com\\_IpduGroupStart](#page-82-6) and the parameter initialize is set to false, the internal buffers are not changed and the I-PDU contains the last the last set or init values. Particulary, if the I-PDU is started for the first time and

<span id="page-44-5"></span>**[SWS\_Com\_00877]** dIf an I-PDU is not part of any I-PDU Group, it is started during the initialization of COM. Its starting transmission mode shall be evaluated according to the [ComSignalInitValue](#page-154-0) of the signals contributing to its TMS.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

45 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

initilaize is set to false, the COM operates on the init-values set by [Com\\_Init](#page-81-3).

[\[SWS\\_Com\\_00787\]](#page-43-3) initialize the following attributes of this I-PDU:

1. the data of the I-PDU as defined in [\[SWS\\_Com\\_00217\]](#page-31-7)

2. the shadow buffers of included signal groups

or MIXED transmission mode

the I-PDU activation

c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

[Value](#page-154-0)

c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

*[Com\\_00218\)](#page-19-1)*

tent.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

I-PDU.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

4. all included update-bits shall be cleared

For this case, the evaluation can already be done at configuration time, since the sig-

A call to [Com\\_IpduGroupStop](#page-83-4) stops an I-PDU group, if it was previously started.

In order to disable the transmission of an I-PDU, all I-PDU groups containing this I-PDU needs to be stopped. Hence, to implement listen-only-mode, all I-PDU groups containing transmission I-PDUs needs to be stopped. Receiving of I-PDUs may also

<span id="page-45-2"></span>**[SWS\_Com\_00334]** dBy a call to the functions: [Com\\_SendSignal](#page-85-5), [Com\\_SendSig](#page-88-7)[nalGroup](#page-88-7), or [Com\\_InvalidateSignal](#page-97-4), the AUTOSAR COM module shall update

If a signal written to a stopped I-PDU would trigger the transmission of this I-PDU if it were not stopped, then this trigger is not stored. After re-starting the corresponding I-PDU group, such an old trigger does not lead to an immediate transmission of the

<span id="page-45-6"></span>**[SWS\_Com\_00777]** dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-83-4), the AUTOSAR COM module shall cancel any outstanding transmission requests for this I-PDU. This includes cancelling any potential retries with respect to [ComRetryFailedTrans-](#page-126-0)

<span id="page-45-1"></span>**[SWS\_Com\_00115]** dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-83-4), the AUTOSAR COM module shall cancel the deadline monitoring for all pending confirmations.c

<span id="page-45-7"></span>**[SWS\_Com\_00800]** dThe AUTOSAR COM module shall ignore any transmit confirma-

The AUTOSAR COM module cannot prohibit the invocation of the [Com\\_Trigger-](#page-101-4)[Transmit](#page-101-4) function. However, in case of a stopped I-PDU, the function [Com\\_Trig-](#page-101-4)

<span id="page-45-3"></span>**[SWS\_Com\_00684]** dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-83-4), the AUTOSAR

<span id="page-45-5"></span>**[SWS\_Com\_00713]** dIf a large I-PDU is stopped by [Com\\_IpduGroupStop](#page-83-4), the AU-TOSAR COM module shall stop the reception process and ignore the partly received

<span id="page-45-4"></span>**[SWS\_Com\_00685]** dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-83-4), the AUTOSAR

46 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the values of its internal buffers even for stopped I-PDUs.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

nals cannot be written before the initialization of COM.

<span id="page-45-0"></span>**7.3.5.3 Stopping of I-PDU Groups**

[mitRequests](#page-126-0).c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

tions for a stopped I-PDU.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

[gerTransmit](#page-101-4) returns E\_NOT\_OK. See [\[SWS\\_Com\\_00884\]](#page-102-5).

COM module shall disable its reception processing.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

COM module shall cancel its deadline monitoring.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

be stopped.

I-PDU.

See also Table [7.3.](#page-46-4)

*[\(SRS\\_Com\\_00218\)](#page-19-1)*

I-PDU.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

<span id="page-46-1"></span>**[SWS\_Com\_00479]** dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-83-4), the AUTOSAR COM module shall immediately invoke the configured [<ComUser\\_CbkTxErr>,](#page-112-2) for outstanding not confirmed transmitted signals / signal groups of the stopped I-PDU.c

<span id="page-46-2"></span>**[SWS\_Com\_00714]** dIf a large I-PDU is stopped while its transmission is already in progress, the AUTOSAR COM module shall stop the transmission process immedi-

• Disable sending

cancelled

**Table 7.3: Behavior of stopped I-PDUs**

**For periodic (TX)** Do not send any more

• Disable TX deadline monitoring • Ignore [Com\\_TxConfirmation](#page-104-4) • On a call of [Com\\_SendSignal](#page-85-5),

are still up-dated but the return code

COM\_SERVICE\_NOT\_AVAILABLE is returned • Outstanding transmission request (e.g. N-Times) will be

• Normal reaction on [Com\\_InvalidateSignal](#page-97-4), [Com\\_SendSignal](#page-85-5), and [Com\\_SendSignalGroup](#page-88-7) • No transmission timeout notification until next send • Normal reaction on [Com\\_TxConfirmation](#page-104-4) /

• Normal reaction on [Com\\_TriggerTransmit](#page-101-4)

[Com\\_TpTxConfirmation](#page-104-5)

**For periodic (TX)**

Start at 0

**Table 7.4: Behavior of started I-PDUs**

In order to support both interrupt-driven and polled systems, it can be configured when the signal indication takes place. There are two configurable signal indication modes

47 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

IMMEDIATE and DEFERRED configurable via [ComIPduSignalProcessing](#page-140-0).

• Return code E\_NOT\_OK on [Com\\_TriggerTransmit](#page-101-4)

[Com\\_SendSignalGroup](#page-88-7), [Com\\_InvalidateSignal](#page-97-4) the values in the AUTOSAR COM module's internal buffers

Table [7.3](#page-46-4) gives an overview of the behavior of stopped I-PDUs:

**Receiver side (RX) Transmitter side (TX)**

Table [7.4](#page-46-3) gives an overview of the behavior of started I-PDUs:

**Receiver side (RX) Transmitter side (TX)**

<span id="page-46-0"></span>**7.3.5.4 Signal Indication (Unpacking of I-PDUs)**

*[\(SRS\\_Com\\_00218\)](#page-19-1)*

ately.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

<span id="page-46-4"></span>**Behavior of stopped I-PDUs**

<span id="page-46-3"></span>**Behavior of started I-PDUs**

[Com\\_TpRxIndication](#page-103-2)

[Com\\_ReceiveSignalGroup](#page-89-5)

• Reinitialize timeouts if Initialize==true [\(](#page-151-1) [ComFirstTimeout](#page-151-1), [ComTimeout](#page-156-0)) • Normal reaction on [Com\\_RxIndication](#page-102-6) /

• Normal reaction on [Com\\_ReceiveSignal](#page-87-4), and

data

• Disable RX deadline monitoring

SwCluC), no storing of the I-PDU

• No action on a [Com\\_RxIndication](#page-102-6) to users (e.g. RTE,

• Return code COM\_SERVICE\_NOT\_AVAILABLE on [Com\\_ReceiveSignal](#page-87-4) and [Com\\_ReceiveSignalGroup](#page-89-5) and the last known value (or init value) is given back as

<span id="page-47-0"></span>**[SWS\_Com\_00300]** dIf [ComIPduSignalProcessing](#page-140-0) for an I-PDU is configured to IMMEDIATE, the AUTOSAR COM module shall invoke the configured [<ComUser\\_-](#page-113-2) [CbkRxAck>](#page-113-2) for the included signals and signal groups within the [Com\\_RxIndication](#page-102-6),

<span id="page-47-1"></span>**[SWS\_Com\_00301]** dIf [ComIPduSignalProcessing](#page-140-0) for an I-PDU is configured to DEFERRED, the AUTOSAR COM module shall first copy the relevant data (e.g. configured [ComSignal](#page-150-2)) of the received I-PDU within the [Com\\_RxIndication](#page-102-6) function or the related TP reception functions respectively from the PduR into COM. Then the AUTOSAR COM module shall invoke the configured [<ComUser\\_CbkRxAck>](#page-113-2) for the included signals and signal groups asynchronously during the next call to [Com\\_Main-](#page-108-8)

For signals with dynamic length, the AUTOSAR COM has to consider the configured

If in DEFERRED mode a call to [Com\\_ReceiveSignal](#page-87-4) is made before the deferred

A sequence chart with both indication options can be found in Chapter [9.3.](#page-120-0) The con-

<span id="page-47-2"></span>**[SWS\_Com\_00574]** dWhen unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and unpack and notify only

<span id="page-47-5"></span>**[SWS\_Com\_00870]** dIn case of receiving a smaller I-PDU than the length derived via the parameter [ComPduIdRef](#page-143-1), signals with size 0 shall be received if and only if their configured position is less or equal to the received size of the partially received I-PDU.c

<span id="page-47-4"></span>**[SWS\_Com\_00794]** dIn case of receiving of a smaller I-PDU than expected results into receiving a signal without its configured update-bit, the AUTOSAR COM module shall treat this signal as if its update bit was set and interpret such a signal as updated.c

If the received I-PDU length is smaller than the configured / expected I-PDU length, it needs to be prevented that signals are updated partially. On the other hand all com-

<span id="page-47-3"></span>**[SWS\_Com\_00575]** dWhen unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and in case a signal group is received only partially, such a signal group and all included group signals shall not be

The above requirement prevents inconsistently received signal groups and therefore

The AUTOSAR COM module does not copy or handle additional received data for not

48 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configured signals in case the received data length is greater than expected.

pletely received signals should be received and notified to the upper layer.

unpacked or notified via [<ComUser\\_CbkRxAck>.](#page-113-2)c*[\(SRS\\_Com\\_02046\)](#page-21-10)*

inconsistently received complex data types.

or [Com\\_TpRxIndication](#page-103-2) function respectively.c*[\(SRS\\_Com\\_02046\)](#page-21-10)*

length according to [ComSignalLength](#page-154-1) for the buffer allocation.

unpacking takes place, the previous not updated values are returned.

figuration of these modes is defined in [ComIPduSignalProcessing](#page-140-0).

completely received signals via [<ComUser\\_CbkRxAck>.](#page-113-2)c*[\(SRS\\_Com\\_02046\)](#page-21-10)*

[FunctionRx](#page-108-8).c*[\(SRS\\_Com\\_02046\)](#page-21-10)*

*[\(SRS\\_Com\\_02046\)](#page-21-10)*

*[\(SRS\\_Com\\_02046\)](#page-21-10)*

The AUTOSAR COM module only needs to copy and handle received data that is occupied by configured signals with respect to the expected length (expected length is the length of all configured dynamic or static signals including the gaps between the signals). Received data which exceeds the expected length does not need to be

The AUTOSAR COM module inherits the minimum delay timer mechanism as defined

When an I-PDU is started, the MDT is re-initialized. Therefore, the MDT can be violated

The behavior of the transmission deadline monitoring timer is not affected by any trans-

<span id="page-48-1"></span>**[SWS\_Com\_00471]** dNo minimum delay time monitoring shall take place, if [ComMin-](#page-145-1)

<span id="page-48-3"></span>**[SWS\_Com\_00789]** dIf [ComEnableMDTForCyclicTransmission](#page-125-0) is configured to

• repeated transmissions for I-PDUs in case [ComTxModeNumberOfRepetitions](#page-173-0)

In case the minimum delay timer is currently not started, there is no way for the minimum delay timer to expire. Thus, optimized implementations might for example omit monitoring the minimum delay time for periodic I-PDUs completely in case [Com-](#page-125-0)[EnableMDTForCyclicTransmission](#page-125-0) is configured to false, since the minimum de-

<span id="page-48-2"></span>**[SWS\_Com\_00698]** dIf [ComMinimumDelayTime](#page-145-1) of an I-PDU is configured greater than 0 and [ComRetryFailedTransmitRequests](#page-126-0) is set to false, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission

<span id="page-48-4"></span>**[SWS\_Com\_00828]** dIf [ComMinimumDelayTime](#page-145-1) of an I-PDU is configured greater than 0 and [ComRetryFailedTransmitRequests](#page-126-0) is set to true, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of that I-PDU to the PDU Router via PduR\_ComTransmit only in case PduR\_ComTransmit

49 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

of that I-PDU to the PDU Router via PduR\_ComTransmit.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

false, the minimum delay timer shall not be (re)started in the following cases:

copied.

> 0

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

lay timer never gets started.

returns E\_OK.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-48-0"></span>**7.3.5.5 Minimum Delay Timer (MDT)**

by stopping and starting I-PDUs rapidly.

[\[3\]](#page-13-4). This mechanism is clarified and detailed in this chapter.

mission delay caused by the minimum delay time supervision.

• I-PDUs with [ComTxModeMode](#page-172-1) PERIODIC

[imumDelayTime](#page-145-1) is omitted or configured to 0.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

• the cyclic part of I-PDUs with [ComTxModeMode](#page-172-1) MIXED

<span id="page-49-3"></span>**[SWS\_Com\_00469]** dIf [ComMinimumDelayTime](#page-145-1) of an I-PDU is configured greater than 0, the AUTOSAR COM module shall (re-)load an already running and not yet elapsed minimum delay time counter of that I-PDU with [ComMinimumDelayTime](#page-145-1) on

The running minimum delay timer is reloaded upon the reception of a successful TXconfirmation of that I-PDU, unless the transmission was already delayed longer than [ComMinimumDelayTime](#page-145-1) at the reception of the confirmation. In normal case, there will be no further transmission of that I-PDU by the AUTOSAR COM module unless the loaded and started minimum delay has expired. See also Figures 2-4, 2-5 and 2-7 in [\[3\]](#page-13-4). However, some exception exists: According to [\[SWS\\_Com\\_00475\]](#page-102-2) [Com\\_-](#page-101-4) [TriggerTransmit](#page-101-4) does not interfere with the minimum delay timer. Further, the minimum delay timer is reset if the transmission deadline monitoring timer expires; see Chapter 2.3.4 of [\[3\]](#page-13-4). In addition, starting an I-PDU group resets the minimum delay

<span id="page-49-4"></span>**[SWS\_Com\_00812]** dIf the minimum delay timer of an I-PDU is reset because the transmission deadline monitoring timer expires and a postponed request for this I-PDU exists, the AUTOSAR COM module shall immediately transmit this I-PDU.c*[\(SRS\\_-](#page-20-0)*

In the context of deadline monitoring for a signal group, it is handled like a signal. The deadline monitoring parameters [ComFirstTimeout](#page-151-1) and [ComTimeout](#page-156-0) can be defined

The corresponding timeout notification callback functions can be defined in parameter

<span id="page-49-5"></span>**[SWS\_Com\_00333]** dIf the configuration parameter [ComTimeout](#page-156-0) for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor this signal or signal group. It also shall ignore the [ComFirstTimeout](#page-151-1).c*[\(SRS\\_Com\\_-](#page-22-1)*

The reception deadline monitoring can be enabled and disabled by the control of I-PDU

<span id="page-49-2"></span>**[SWS\_Com\_00772]** dThe reception deadline monitoring of an I-PDU is enabled if and only if it is contained in an I-PDU group that has reception deadline monitoring enabled. Otherwise, the reception deadline monitoring of the I-PDU is disabled.c*[\(SRS\\_Com\\_-](#page-19-2)*

50 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

a successful transmit confirmation.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

time timer of the included I-PDUs.

<span id="page-49-0"></span>**7.3.6 Deadline Monitoring**

Deadline monitoring for signals is defined in [\[3\]](#page-13-4).

in the configuration container [ComUserCallback](#page-190-1).

<span id="page-49-1"></span>**7.3.6.1 Reception Deadline Monitoring**

groups analogous to Chapter [7.3.5.1.](#page-42-1)

in the configuration container [ComSignal](#page-150-2) or [ComSignalGroup](#page-160-2).

*[Com\\_02037\)](#page-20-0)*

*[02089\)](#page-22-1)*

*[00192\)](#page-19-2)*

<span id="page-50-3"></span>**[SWS\_Com\_00292]** dIn the case where reception deadline monitoring is configured for signals with update-bits, the AUTOSAR COM module shall perform a separate reception deadline monitoring for each signal / signal group with an update-bit. For

<span id="page-50-1"></span>**[SWS\_Com\_00290]** dThe AUTOSAR COM module shall perform an I-PDU based reception deadline monitoring for signals without an update-bit.c*[\(SRS\\_Com\\_02089,](#page-22-1)*

<span id="page-50-2"></span>**[SWS\_Com\_00291]** dFor all signals and signal groups without update-bits within the same I-PDU, the AUTOSAR COM module shall perform the reception deadline monitoring of the I-PDU using the smallest configured non-zero timeout parameter ([Com-](#page-151-1)[FirstTimeout](#page-151-1), [ComTimeout](#page-156-0)) of all these signals and signal groups which do not

If all signals within an I-PDU with configured reception deadline monitoring have also an update-bit configured, no reception deadline monitoring on I-PDU base needs to be

In case of an Rx-timeout, the [ComRxDataTimeoutAction](#page-152-0) parameter determines whether the AUTOSAR COM module replaces the signal / signal group value with the

<span id="page-50-4"></span>**[SWS\_Com\_00470]** dIf [ComRxDataTimeoutAction](#page-152-0) is set to REPLACE, the AU-TOSAR COM module shall replace the signal's value by its [ComSignalInitValue](#page-154-0) when the reception deadline monitoring timer of a signal expires.c*[\(SRS\\_Com\\_02087,](#page-21-9)*

In case the [ComSignalInitValue](#page-154-0) replaces the last received value, the last received value is overwritten and gets lost. Therefore, the AUTOSAR COM module returns the

<span id="page-50-6"></span>**[SWS\_Com\_00875]** dIf [ComRxDataTimeoutAction](#page-152-0) is set to SUBSTITUTE, the AU-TOSAR COM module shall replace the signal's value by its [ComTimeoutSubstitu](#page-156-1)[tionValue](#page-156-1) when the reception deadline monitoring timer of a signal expires.c*[\(SRS\\_-](#page-22-2)*

<span id="page-50-5"></span>**[SWS\_Com\_00500]** dIf the reception deadline monitoring timer of a signal or signal group expires and the configuration parameter [ComRxDataTimeoutAction](#page-152-0) for this signal or signal group is either omitted or configured to NONE, the AUTOSAR COM module shall not replace the signal or the signals of the signal groups respectively.c

<span id="page-50-0"></span>**[SWS\_Com\_00513]** dIf [ComRxDataTimeoutAction](#page-162-0) is set to REPLACE, the AU-TOSAR COM module shall replace the values of all included group signals by their [ComSignalInitValue](#page-168-0), when the reception deadline monitoring timer of a signal

The Rx-timeout-indication can be combined and configured separately from [ComRx-](#page-162-0)

51 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configuration, see [ComTimeout](#page-156-0).c*[\(SRS\\_Com\\_02089,](#page-22-1) [SRS\\_Com\\_02058\)](#page-21-3)*

have an update-bit configured.c*[\(SRS\\_Com\\_02089,](#page-22-1) [SRS\\_Com\\_02058\)](#page-21-3)*

initial value or substitute value or maintains the last received value.

[ComSignalInitValue](#page-154-0) for this signal until a new value is received.

*[SRS\\_Com\\_02058\)](#page-21-3)*

performed.

*[SRS\\_Com\\_02088\)](#page-22-2)*

*[Com\\_02088\)](#page-22-2)*

*[\(SRS\\_Com\\_02087\)](#page-21-9)*

[DataTimeoutAction](#page-162-0).

group expires.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

<span id="page-51-5"></span>**[SWS\_Com\_00876]** dIf [ComRxDataTimeoutAction](#page-162-0) is set to SUBSTITUTE, the AU-TOSAR COM module shall replace the values of all included group signals by their [ComTimeoutSubstitutionValue](#page-170-1), when the reception deadline monitoring timer of

<span id="page-51-3"></span>**[SWS\_Com\_00715]** dWhen a (large) I-PDU with a configured reception deadline monitoring is received successfully, the AUTOSAR COM module shall reset the reception deadline monitoring timer for this (large) I-PDU at invocation of the function [Com\\_-](#page-102-6)

<span id="page-51-4"></span>**[SWS\_Com\_00716]** dIf the configuration parameter [ComFirstTimeout](#page-151-1) for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor the reception of this signal or signal group respectively from the start of the

<span id="page-51-6"></span>**[SWS\_Com\_00738]** dThe I-PDU based reception deadline monitoring mechanism

**[SWS\_Com\_00889]** dIf reception deadline monitoring timer expires, AUTOSAR Com

AUTOSAR COM follows the approach in Chapter 2.5.1 of [\[3\]](#page-13-4), i.e. reception deadline monitoring timer is restarted. This also means that timeout notification is periodically

When reception deadline monitoring of an I-PDU is disabled and the timer expires, no

<span id="page-51-0"></span>**[SWS\_Com\_00224]** dIf the reception deadline monitoring of an I-PDU is enabled by [Com\\_EnableReceptionDM](#page-83-5), the AUTOSAR COM module shall set the reception deadline monitoring timer for the included signals and signal groups to the configured

<span id="page-51-1"></span>**[SWS\_Com\_00486]** dThe AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to enabled by [Com\\_EnableReceptionDM](#page-83-5), in case the reception deadline monitoring is already enabled for this I-PDU.c*[\(SRS\\_-](#page-19-2)*

Enabling reception deadline monitoring implies that timeout notifications of deadline monitoring expiry are notified to the users (e.g. RTE, SwCluC) for signals or signal

<span id="page-51-2"></span>**[SWS\_Com\_00534]** dIf [Com\\_EnableReceptionDM](#page-83-5) or [Com\\_DisableReceptionDM](#page-84-4) is invoked on an I-PDU group containing Tx-I-PDUs, then the AUTOSAR COM module

52 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Disabling reception deadline monitoring does not stop the reception of an I-PDU.

[RxIndication](#page-102-6) or [Com\\_TpRxIndication](#page-103-2) respectively.c*[\(SRS\\_Com\\_02058\)](#page-21-3)*

corresponding I-PDU until the first reception.c*[\(SRS\\_Com\\_02058\)](#page-21-3)*

shall not take the values of the signals into account.c*[\(SRS\\_Com\\_02089\)](#page-22-1)*

a signal group expires.c*[\(SRS\\_Com\\_02088\)](#page-22-2)*

reported if reception fails for a longer period.

[ComFirstTimeout](#page-151-1) value.c*[\(SRS\\_Com\\_00192\)](#page-19-2)*

groups with a configured [<ComUser\\_CbkRxTOut>.](#page-113-3)

shall silently ignore this request.c*[\(SRS\\_Com\\_00192\)](#page-19-2)*

**7.3.6.1.1 En-/Disable Reception Deadline Monitoring**

error indication will be given to the users (e.g. RTE, SwCluC).

module shall restart it.c*()*

*[Com\\_00192\)](#page-19-2)*

<span id="page-52-1"></span>**[SWS\_Com\_00225]** dThe AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to disabled by [Com\\_DisableReceptionDM](#page-84-4), in case the reception deadline monitoring is already disabled for this I-PDU.c*[\(SRS\\_-](#page-19-2)*

The general idea of the AUTOSAR COM transmission deadline monitoring is to supervise the lower layers and the bus but not the COM module itself. Hence, the transmission monitoring timer is generally started, when the COM module sends an I-PDU to the lower layer. This is independent of a transmission mode, a transfer property or update-bits. In generally the transmission monitoring timer is not re-started or reset if

<span id="page-52-3"></span>**[SWS\_Com\_00481]** dThe AUTOSAR COM module shall perform the transmission deadline monitoring (if configured) for all signals and signal groups independently from the transfer property and independently from the transmission modes of the I-PDU the

The AUTOSAR COM module makes no distinction between signals with [ComTrans](#page-157-0)[ferProperty](#page-157-0) PENDING or TRIGGERED with respect to transmission deadline mon-

<span id="page-52-2"></span>**[SWS\_Com\_00445]** dIf different [ComTimeout](#page-156-0) parameters of the associated signals / signal groups of an I-PDU are configured, the AUTOSAR COM module shall use the smallest value as timeout parameter for the transmission deadline monitoring of the

Transmission deadline monitoring should only be configured in the AUTOSAR COM module for busses that support the generation of transmit confirmations. Otherwise,

<span id="page-52-4"></span>**[SWS\_Com\_00878]** dThe AUTOSAR COM shall start a configured transmission deadline monitoring timer of a signal (group) if it is sent (within an I-PDU) to the lower layer,

[\[SWS\\_Com\\_00878\]](#page-52-4) does not consider a potential return code, thus the timer is started

If the timer is already running a new send request does not reset or restart a running timer, but the currently outstanding send request is monitored further on. Unless otherwise specified, the timer is started regardless of the trigger that lead to a potential I-PDU send request. Such triggers are for example a cyclic send request of a signal, a Transmission Mode Switch, or an explicit I-PDU sent request via [Com\\_TriggerIP-](#page-98-6)

<span id="page-52-5"></span>**[SWS\_Com\_00879]** dThe transmission deadline monitoring timer shall be started with the configured [ComFirstTimeout](#page-151-1) value if the timer is started for the first time after a

53 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the transmission deadline monitoring would always notify a transmission error.

*[Com\\_00192\)](#page-19-2)*

it is currently running.

I-PDU.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

itoring.

[DUSend](#page-98-6).

<span id="page-52-0"></span>**7.3.6.2 Transmission Deadline Monitoring**

signal / signal group belongs to.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

unless the timer is already running.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

even if the sent request fails immediately.

(re-)start of the transmission deadline monitoring service for this I-PDU, otherwise the

<span id="page-53-4"></span>**[SWS\_Com\_00880]** dWhen the AUTOSAR COM receives a transmit confirmation for an I-PDU, it shall cancel all running transmission deadline monitoring timers for all

<span id="page-53-1"></span>**[SWS\_Com\_00696]** dIn case transmission deadline monitoring is configured for an I-PDU with transmission mode NONE only, the AUTOSAR COM module shall start the transmission deadline monitoring timer for this I-PDU upon the start of the I-PDU group

<span id="page-53-3"></span>**[SWS\_Com\_00835]** dIn case transmission deadline monitoring is configured for an I-PDU with transmission mode NONE and another transmission mode, the transmission deadline monitoring shall be disabled whenever the transmission mode NONE is

<span id="page-53-2"></span>**[SWS\_Com\_00697]** dIn case transmission deadline monitoring is configured for an I-PDU with transmission mode NONE only, the AUTOSAR COM module shall reset the transmission deadline monitoring timer for this I-PDU when a successful transmit

In case of a signal group, it is only possible to configure transmission deadline monitoring for the whole signal group and not for group signals, see [ComSignalGroup](#page-160-2) and

<span id="page-53-5"></span>**[SWS\_Com\_00708]** dIn case the transmission deadline monitoring timer expires for an I-PDU with [ComIPduCancellationSupport](#page-139-1) configured to true, the AUTOSAR COM module shall invoke PduR\_ComCancelTransmit for that I-PDU.c*[\(SRS\\_Com\\_02107\)](#page-22-3)*

The invocation of PduR\_ComCancelTransmit is done in addition to the normal timeout

<span id="page-53-0"></span>**[SWS\_Com\_00304]** dWhen a transmission deadline monitoring timer elapses, that is there was no successful transmit confirmation for an I-PDU in time, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) by invoking all configured [<ComUser\\_CbkTxTOut>](#page-112-3) for contained signals or signal groups. Besides, transmission

If the transmission deadline monitoring timer runs out, there will be a timeout notification regardless of the reason. For example, the notification will even take place, if the

AUTOSAR COM follows the approach in Chapter 2.5.2 of [\[3\]](#page-13-4), i.e. transmission deadline monitoring timer is not restarted. This also means that timeout notification is reported

54 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The AUTOSAR COM ignores the return code of PduR\_ComCancelTransmit.

deadline monitoring timer shall not be restarted.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

timer shall be started with [ComTimeout](#page-156-0) value.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

contained signals and signal groups.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

to which the I-PDU belongs to.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

confirmation is received.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

handling of Com, which notifies the SW-C, if configured.

transmission was filtered out by an I-PDU callout.

only once if the transmission fails.

active.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

[ComGroupSignal](#page-166-1).

**7.3.6.2.1 Transmission Deadline Monitoring with N-Times Transmission Mode**

As defined in [\[3\]](#page-13-4) the monitoring timer has to be started upon completion of a call to [Com\\_SendSignal](#page-85-5) or [Com\\_SendSignalGroup](#page-88-7) respectively if transmission deadline monitoring is configured for the corresponding signal or signal group respectively.

For the transmission mode DIRECT and MIXED, it should be ensured that all [ComTx-](#page-173-0)[ModeNumberOfRepetitions](#page-173-0) requests could be made within the configured period

As defined in [\[3\]](#page-13-4), if the monitoring timer expires the users (e.g. RTE, SwCluC) are

<span id="page-54-3"></span>**[SWS\_Com\_00308]** dFor an I-PDU with [ComTxModeMode](#page-172-1) DIRECT and [ComTxMod](#page-173-0)[eNumberOfRepetitions](#page-173-0) > 0, the AUTOSAR COM module shall cancel the transmission deadline monitoring timer after [ComTxModeNumberOfRepetitions](#page-173-0) plus one

If the timer is cancelled after [ComTxModeNumberOfRepetitions](#page-173-0) plus one confirmations, the transmission was successful and then the transmission confirmation is sent

<span id="page-54-4"></span>**[SWS\_Com\_00739]** dFor an I-PDU with [ComTxModeMode](#page-172-1) DIRECT and [ComTxMod](#page-173-0)[eNumberOfRepetitions](#page-173-0) > 0, the AUTOSAR COM module shall reset an already running transmission deadline monitoring timer in case another send request for this

The AUTOSAR COM inherits the notification classes 1, 2, 3 and 4 of [\[3\]](#page-13-4). The notifications are configurable via [ComUserCallback](#page-190-1) and the definitions of the callbacks are

<span id="page-54-2"></span>**[SWS\_Com\_00883]** dFor each [<ComUser\\_CbkTxAck>](#page-111-3) / [<ComUser\\_CbkRxAck>](#page-113-2) that is configured for a signal or signal group, the AUTOSAR COM shall indicate each successful transmission / reception via the configured notifications.c*[\(SRS\\_Com\\_02046\)](#page-21-10)*

For example, for periodic transmissions each successful periodic transmission is notified. Note that for n-times transmission multiple transmissions on the bus are neces-

To support the AUTOSAR concept of complex data types the AUTOSAR COM module provides signal groups. The AUTOSAR COM module transmits and receives signal groups consistently to provide the necessary consistency for complex data types.

55 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

sary before it is considered as successful, see also [\[SWS\\_Com\\_00305\]](#page-39-2).

<span id="page-54-1"></span>**7.4 Signal Groups - Complex Data Types**

notified with the configured notification mechanism about that failure.

successfully received transmit confirmations.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

to the users (e.g. RTE, SwCluC). See also [\[SWS\\_Com\\_00305\]](#page-39-2).

I-PDU is initiated.c*[\(SRS\\_Com\\_02083\)](#page-21-2)*

<span id="page-54-0"></span>**7.3.7 Notification handling**

given in Chapter [8.6.3.1.](#page-111-1)

(see Chapter [7.3.3.4\)](#page-39-0).

Signal groups can be configured statically. For each signal group a symbolic name can

The AUTOSAR COM module achieves the consistency of a signal group by means of a shadow buffer mechanism, i.e. the user (e.g. RTE or SwCluC) accesses the group signals in the shadow buffer. If the shadow buffer needs to be synchronized with the I-PDU, the users can trigger this explicitly with [Com\\_SendSignalGroup](#page-88-7) or

An alternative approach to signal group consistency is to enable the signal group array APIs [Com\\_SendSignalGroupArray](#page-90-6) and [Com\\_ReceiveSignalGroupArray](#page-91-5). The

<span id="page-55-2"></span>**[SWS\_Com\_00484]** dBy a call to [Com\\_Init](#page-81-3), the AUTOSAR COM module shall initial-

Since it is not suspected that a well-formed SWC tries to read a group signal before a call to [Com\\_ReceiveSignalGroup](#page-89-5), [\[SWS\\_Com\\_00484\]](#page-55-2) applies to the sender side

If [Com\\_SendSignal](#page-85-5) or [Com\\_InvalidateSignal](#page-97-4) is called for a signal that belongs to a signal group, then the AUTOSAR COM will only update the shadow buffer of this signal group. There is no need for any further I-PDU processing like TMS evaluation,

<span id="page-55-3"></span>**[SWS\_Com\_00050]** dIf [Com\\_SendSignalGroup](#page-88-7) is called for the signal group, the AUTOSAR COM module shall copy the shadow buffer atomically to the I-PDU buffer.c

56 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

[Com\\_ReceiveSignalGroup](#page-89-5). The synchronization is performed atomically.

ize the shadow buffer of a signal group on sender-side.c*[\(SRS\\_BSW\\_00101\)](#page-18-1)*

be configured. See [ComSignalGroup](#page-160-2) for the configuration details.

deviations of this approach are described in Chapter [7.4.6.](#page-57-0)

<span id="page-55-0"></span>**7.4.1 Initialization**

<span id="page-55-1"></span>**7.4.2 Transmission**

*[\(SRS\\_Com\\_02041\)](#page-20-2)*

unless the I-PDU contents changed.

/\* copy a to shadow buffer \*/

[Com\\_SendSignal](#page-85-5) (signal\_a, &a);

/\* copy b to shadow buffer \*/

[Com\\_SendSignal](#page-85-5) (signal\_b, &b);

[Com\\_SendSignalGroup](#page-88-7) (group\_x);

/\* copy shadow buffer to I-PDU \*/

only.

A group signal can be received from the shadow buffer by calling the function [Com\\_-](#page-87-4) [ReceiveSignal](#page-87-4) after the signal group data has been copied to the shadow buffer by

<span id="page-56-3"></span>**[SWS\_Com\_00051]** dIf [Com\\_ReceiveSignalGroup](#page-89-5) is called for a signal group, the AUTOSAR COM module shall copy the data atomically from the I-PDU buffer to the

Table [7.5](#page-56-4) shows that all notification functions are only configurable for signal groups but not for individual group signals. Chapter [7.3](#page-31-0) defines the functional logic of the notification methods for signals and signal groups. The prototypes for the configurable

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

<span id="page-56-0"></span>**7.4.3 Reception**

[Com\\_ReceiveSignalGroup](#page-89-5).

shadow buffer.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

/\* copy I-PDU to shadow buffer \*/

[Com\\_ReceiveSignalGroup](#page-89-5) (group\_x);

[Com\\_ReceiveSignal](#page-87-4) (signal\_a, &a);

[Com\\_ReceiveSignal](#page-87-4) (signal\_b, &b);

notification functions are defined in Chapter [8.6.3.1.](#page-111-1)

Table [7.5](#page-56-4) gives an overview of the attributes of a signal group:

Signal Notification (sender side) No Yes Signal Notification (receiver side) No Yes Error Notification (sender side) No Yes Timeout Notification (sender side) No Yes Timeout Notification (receiver side) No Yes Invalid Notification (receiver side) No Yes

<span id="page-56-4"></span>**Attribute Per group signal Per signal group**

Update-bit No Yes, associated on the whole group

Data access (receiver side) Yes Yes, see [\[SWS\\_Com\\_00201\]](#page-89-1)

5

57 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

(see Chapter [7.9\]](#page-64-0))

/\* copy a from shadow buffer \*/

/\* copy b from shadow buffer \*/

<span id="page-56-2"></span>**7.4.5 Attributes of a Signal Group**

<span id="page-56-1"></span>**7.4.4 Notifications**

[\[SWS\\_Com\\_00557\]](#page-98-3)

No

4

Data access (sender side) Yes Yes, see [\[SWS\\_Com\\_00200\]](#page-88-2),

selection definition. (see Chapter

**Table 7.5: Attributes of signal groups**

An alternative approach to signal group consistency is to enable the signal group array APIs [Com\\_SendSignalGroupArray](#page-90-6) and [Com\\_ReceiveSignalGroupArray](#page-91-5) via the COM configuration parameter [ComSignalGroupArrayAccess](#page-162-1). The serialization of the composite data is then done outside of the COM module but resulting in

In this approach, no shadow buffer is used. The serialized data is directly provided to

<span id="page-57-1"></span>**[SWS\_Com\_00841]** dThe UINT8-array based access to signal groups shall only be

• signal groups, where the underlying byte array does not contain any other signals,

<span id="page-57-2"></span>**[SWS\_Com\_00842]** dIn case a signal group has [ComSignalGroupArrayAccess](#page-162-1) defined, no shadow buffer shall be allocated for that signal group.c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

<span id="page-57-3"></span>**[SWS\_Com\_00843]** dIn case a signal group has [ComSignalGroupArrayAccess](#page-162-1) de-

• [Com\\_SendSignal](#page-85-5) and [Com\\_ReceiveSignal](#page-87-4) for any of the group signals of

• [Com\\_SendSignalGroup](#page-88-7) and [Com\\_ReceiveSignalGroup](#page-89-5) for that signal

58 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

fined, the call to the following APIs is not supported for that signal group:

the same layout as COM would use to place the group signals in the I-PDU.

the COM module as a uint8-array representation of the signal group.

• signal groups, which are mapped byte aligned to the I-PDU

• uses only fix sized data types for the composite data

**Attribute Per group signal Per signal group**

Data Filtering (receiver side) Yes, see Chapter [7.2.4](#page-27-0) No Data Filtering (sender side) No No

[7.3.3.2\)](#page-35-0)

TMS on sender side Each signal, according to TMS

<span id="page-57-0"></span>**7.4.6 UINT8-array based access to signal groups**

used if the following preconditions apply:

but may contain gaps.

that signal group

group

c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

The above requirement defines that certain APIs are not supported for signal groups with array access. That is, these APIs must not be called for signal groups with array

Since the signal group is provided in the uint8-array representation, reception filtering and transmission mode selection needs to cope with this data representation when

In order to ease the filter evaluation only a subset of the filters from [\[SWS\\_Com\\_00602\]](#page-28-3)

For signal group array access the following two filters are excluded from reception

<span id="page-58-2"></span>**[SWS\_Com\_00848]** dThe signal group array processing functions [Com\\_SendSig](#page-90-6)[nalGroupArray](#page-90-6) and [Com\\_ReceiveSignalGroupArray](#page-91-5) shall support the following

In case the AUTOSAR Transformer approach is used the serialization and further data processing is already done in the transformer chain. Since the transformer chain already deals with a uint8-array representation of the communication data, the uint8 array based access to signal groups allows to use the already serialized data and to

The AUTOSAR System Template [\[11\]](#page-13-12) defines which signal group shall be handled in the uint8-array based approach. If the System Template enables the uint8-array based approach the Ecu configuration parameter [ComSignalGroupArrayAccess](#page-162-1) is set to

<span id="page-58-1"></span>**[SWS\_Com\_00844]** dThe start position of the uint8-array representation of the communication data shall be the byte offset of the group signal in this signal group with the

59 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

place it into the I-PDU without the need for COM to serialize the data again.

access. If they are called illegally, the behavior is undefined.

filters for reception filtering and Transmission Mode Selection:

evaluating the group signals.

• NEW\_IS\_WITHIN

• ALWAYS

• NEVER

• ONE\_EVERY\_N

<span id="page-58-0"></span>**7.4.6.1 Basic functionality**

c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

true.

• NEW\_IS\_OUTSIDE

filtering and Transmission Mode Selection:

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

smallest [ComBitPosition](#page-166-2).c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

is supported.

<span id="page-59-5"></span>**[SWS\_Com\_00845]** dThe end position of the uint8-array representation of the communication data shall be the byte offset of the last byte occupied by the group signal in

<span id="page-59-4"></span>**[SWS\_Com\_00850]** dBy a call to [Com\\_Init](#page-81-3), the AUTOSAR COM module shall initialize the respective I-PDU buffer section of a signal group, that has [ComSignal-](#page-162-1)[GroupArrayAccess](#page-162-1) configured true, based on the [ComSignalInitValue](#page-168-0) of all in-

<span id="page-59-6"></span>**[SWS\_Com\_00846]** dWhen [Com\\_SendSignalGroupArray](#page-90-6) is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data into the I-PDU based on the start position defined in [\[SWS\\_Com\\_00844\]](#page-58-1) and the size defined in [\[SWS\\_Com\\_00845\]](#page-59-5).c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

<span id="page-59-7"></span>**[SWS\_Com\_00847]** dThe AUTOSAR COM module shall handle a call of [Com\\_-](#page-90-6) [SendSignalGroupArray](#page-90-6) equally to [Com\\_SendSignalGroup](#page-88-7) with respect to trans-

<span id="page-59-8"></span>**[SWS\_Com\_00849]** dWhen [Com\\_ReceiveSignalGroupArray](#page-91-5) is called a data pointer to the uint8-array representation of the signal group is provided. The AU-TOSAR COM module shall copy the data to the data pointer position of the I-PDU based on the start position defined in [\[SWS\\_Com\\_00844\]](#page-58-1) and the size defined in

A large signal is a signal that is too large to fit into a single L-PDU of the underlying communication protocol. For example, a large signal on CAN would exceed 8 bytes or 64 bytes for CAN FD [\[12\]](#page-13-13). For FlexRay the situation is more complex, since one frame can contain several I-PDUs. Hence, a signal may be a large signal for FlexRay even if

Large signals in AUTOSAR require configuring a large I-PDU that will be transmitted via the transport protocol of the underlying bus. It is not imperative that a large I-PDU

60 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

this signal group with the highest [ComBitPosition](#page-166-2).c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

cluded group signals.c*[\(SRS\\_Com\\_02112,](#page-22-4) [SRS\\_BSW\\_00101\)](#page-18-1)*

fer properties and I-PDU transmission mode.c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

See Chapters [7.3.3.1.2,](#page-34-3) [7.3.3.2,](#page-35-0) [7.3.3.3.](#page-37-0)

[\[SWS\\_Com\\_00845\]](#page-59-5).c*[\(SRS\\_Com\\_02112\)](#page-22-4)*

it does not exceed the size of a FlexRay frame.

contains one or more large signals.

<span id="page-59-3"></span>**7.5 Large Data Types**

<span id="page-59-0"></span>**7.4.6.2 Initialization**

<span id="page-59-1"></span>**7.4.6.3 Transmission**

<span id="page-59-2"></span>**7.4.6.4 Reception**

Using this concept the I-PDU length and hence the signal size will is limited according

UINT8\_N is the only signal type that supports signals of a static size larger than 8

Since the AUTOSAR COM module is not aware of the underlying bus properties, it has to be configured if an I-PDU can be transmitted within a single L-PDU, e.g. one CAN

The AUTOSAR COM module is not able to prevent or to detect if too large I-PDUs are sent to a specific bus transport protocol, because the AUTOSAR COM module uses the bus-independent PDU Router interface. However, the AUTOSAR COM module allows that the maximum length of the N-SDU of the underlying TPs can be used and therefore the AUTOSAR COM module does not introduce any additional length restrictions.

The AUTOSAR COM module sends large I-PDUs via the generic PduR APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module -

PDU Router interface see Chapter [7.8.](#page-63-2) According to [\[6\]](#page-13-7) the call-sequence is:

• one or more callbacks to [Com\\_CopyTxData](#page-107-2): for copying the data

• callback to [Com\\_TpTxConfirmation](#page-104-5): for confirming the transmission

<span id="page-60-1"></span>**[SWS\_Com\_00662]** dAfter successful initiation of a transmission of a large I-PDU via PduR\_ComTransmit, the AUTOSAR COM module shall not modify the data of its internal transmit buffer of this I-PDU unless the AUTOSAR COM module is notified about either the successful transmission or an error indicating that the transmission was

The I-PDUs within the AUTOSAR COM module are statically configured. Therefore, the complete memory of the I-PDU, even for very large I-PDUs, will be allocated. This approach was taken in order to reduce the complexity of the large data type handling.

If the utilized transportation protocol is also used for diagnosis, or other services, it must support multiple users. This is at least supported by CAN TP [\[13\]](#page-13-14) and FlexRay

<span id="page-60-2"></span>**[SWS\_Com\_00863]** dIn case a large I-PDU is currently transmitted and the same I-PDU is triggered for transmission again, the AUTOSAR COM shall skip the additionally send request and report the runtime error [COM\\_E\\_SKIPPED\\_TRANSMISSION](#page-70-7).c*[\(SRS\\_-](#page-22-5)*

This could for example happen in case a large I-PDU is sent out periodically and the

61 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

to the bus-specific transport protocol, see [ComSignalLength](#page-154-1).

frame, or if it needs to be transmitted via TP, see also [ComIPduType](#page-141-0).

bytes. For dynamic length signals see Chapter [7.6.](#page-61-1)

<span id="page-60-0"></span>**7.5.1 Transmission of Large Signals / I-PDUs**

aborted.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

transmission is delayed over the next cycle.

TP [\[14\]](#page-13-15).

*[Com\\_02095\)](#page-22-5)*

• PduR\_ComTransmit: for initiating the send request

<span id="page-61-0"></span>**7.5.2 Reception of Large Signals / I-PDUs**

reception process

*[\(SRS\\_Com\\_02041\)](#page-20-2)*

(e.g. buffering).

and signal groups.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

be needed in certain scenarios, for example:

• receiving a signal with an unset update-bit

• providing the last value in case the RX-filter is not passed

ment) is defined and the invalid value is received

This does not mean it is necessary to implement a queue.

namic length signal has to be transmitted in a dynamic length I-PDU.

<span id="page-61-1"></span>**7.6 Dynamic Length Signals**

The AUTOSAR COM module receives large I-PDUs via the generic PDU Router's APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module - PDU Router interface see Chapter [7.8.](#page-63-2) According to [\[6\]](#page-13-7) the call-sequence is:

• one or more callbacks to [Com\\_CopyRxData](#page-106-5): copying the receive data to the

• call to [Com\\_TpRxIndication](#page-103-2): indicating the correct, or incorrect, end of the

<span id="page-61-3"></span>**[SWS\_Com\_00838]** dIn case [Com\\_TpRxIndication](#page-103-2) is called with value E\_NOT\_- OK for the parameter result, the AUTOSAR COM module shall treat all signals of the received large I-PDU exactly like invalidated signals. That is, the AUTOSAR COM module shall execute all configured [ComDataInvalidAction](#page-151-0) for all included signals

When receiving large I-PDUs the internal I-PDU buffer is overwritten gradually. Thus, unless the old signal is not stored somewhere else (for example in a shadow buffer of a signal group), the COM module runs the risk to lose signal data information that might

• providing the last value in case there is only an invalid notification (but no replace-

<span id="page-61-2"></span>**[SWS\_Com\_00882]** dIf the AUTOSAR COM module receives signals via large I-PDUs and these signals have features configured that need to keep the old value in certain cases, the AUTOSAR COM module shall correctly provide the old value for signals received via a large I-PDU in the same way as for signals received via normal I-PDUs.c

It is open to the implementation to find efficient means for providing the old values and to derive from the configuration, which signals or I-PDUs need an additional handling

A dynamic length signal is a signal which length can vary at run-time. The maximal length of a dynamic length signal needs to be specified at configuration time. A dy-

62 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

• call to [Com\\_StartOfReception](#page-105-6): for initiating the RX request

AUTOSAR COM module's internal receive buffer

<span id="page-62-3"></span>**[SWS\_Com\_00753]** dFor dynamic length signals, the AUTOSAR COM module shall only support the [ComSignalType](#page-155-0) UINT8\_DYN.c*[\(SRS\\_Com\\_02094,](#page-22-0) [SRS\\_Com\\_-](#page-22-6)*

Restricting the type to a UINT8-array type also restricts the placement of the dynamic

All other signals, potentially including large signals, must be packed in front of the dynamic length signal (see [\[SWS\\_Com\\_00754\]](#page-193-9), [\[SWS\\_Com\\_00755\]](#page-193-10) and [\[SWS\\_Com\\_00756\]](#page-193-11)). Therefore, it is not required to encode the length of the dynamic length signal within the I-PDU. On receiver side, the length of the dynamic length signal

It is allowed to configure an update-bit for a dynamic length signal. In this case, the update-bit must be located in front of the dynamic length signal, see also

There is no restriction in the AUTOSAR COM module preventing the usage of signal

Dynamic length signals are not restricted to be sent via transport protocol. However, the maximum length of the I-PDU containing the dynamic length signal must respect

In case of I-PDUs with dynamic length signals that shall be sent via CAN FD [\[12\]](#page-13-13) it is recommended to use the Multi PDU Mapping feature of the IpduM. This avoids misinterpretation of the received length due to the discrete data lengths of CAN FD

For sending a dynamic length signal, the user (e.g. RTE or SwCluC) needs to specify the actual length at the send call. The corresponding API is [Com\\_SendDynSignal](#page-86-6).

<span id="page-62-1"></span>**[SWS\_Com\_00757]** dAt a call to [Com\\_SendDynSignal](#page-86-6), the AUTOSAR COM module shall set the length of the corresponding dynamic length I-PDU to the smallest length that includes the dynamic length signal. The length of the dynamic signal shall be equal to the value of input parameter "Length" passed in the API [Com\\_SendDynSignal](#page-86-6).c

The AUTOSAR COM module is able to send dynamic length I-PDUs via normal or large I-PDUs. In any case, it needs to pass the length of the dynamic I-PDU to the

<span id="page-62-2"></span>**[SWS\_Com\_00832]** dWhen the AUTOSAR COM module invokes PduR\_ComTransmit for a dynamic length I-PDU, the SduLength of the PduInfoType shall be set according the last update (or init value if not yet sent) of the included dynamic length signal.c

63 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*[02098\)](#page-22-6)*

length signal to byte boundaries.

[\[SWS\\_Com\\_00755\]](#page-193-10).

frames.

*[\(SRS\\_Com\\_02093\)](#page-22-7)*

*[\(SRS\\_Com\\_02093\)](#page-22-7)*

lower layers.

the bus-specifc restrictions.

can be calculated from the length of the received I-PDU.

groups in combination with large or dynamic length signals.

<span id="page-62-0"></span>**7.6.1 Transmission of Dynamic Length Signals / I-PDUs**

<span id="page-63-0"></span>**7.6.2 Reception of Dynamic Length Signals / I-PDUs**

formed about the actual size.

<span id="page-63-1"></span>**7.7 MetaData Handling**

[nalGroupArrayWithMetaData](#page-94-3).

defined above.

by this call.c*()*

For receiving a dynamic length signal, the users (e.g. RTE, SwCluC) need to be in-

<span id="page-63-3"></span>**[SWS\_Com\_00758]** dAt reception of a dynamic length I-PDU, the AUTOSAR COM

[Com\\_ReceiveDynSignal](#page-88-8) returns the length of a dynamic length signal, calculated as

COM supports MetaData in PDUs received from and transmitted to PduR, and in Signals exchanged with the user (e.g. RTE or SwCluC). One possibility to use MetaData during transmission is to use [Com\\_TriggerIPDUSendWithMetaData](#page-99-6) to trigger transmission of an I-PDU with a defined set of MetaData. The other is to use the APIs [Com\\_SendSignalWithMetaData](#page-94-2), [Com\\_SendDynSignalWith-](#page-95-1)[MetaData](#page-95-1), [Com\\_SendSignalGroupWithMetaData](#page-96-2), [Com\\_SendSignalGroupAr](#page-96-3)[rayWithMetaData](#page-96-3) to provide MetaData for the next transmission of the I-PDU containing the signal. Received MetaData will be stored alongside the I-PDU and can be accessed using [Com\\_ReceiveDynSignalWithMetaData](#page-92-2), [Com\\_ReceiveSignal-](#page-92-3)[WithMetaData](#page-92-3), [Com\\_ReceiveSignalGroupWithMetaData](#page-93-1), [Com\\_ReceiveSig-](#page-94-3)

**[SWS\_Com\_00887]** dIf MetaData is configured for a transmitted I-PDU, the I-PDU shall be transmitted with the MetaData last provided by the user (e.g. RTE or SwClu C), or, if no MetaData has been provided by the user, with the configured default values specified by [ComMetaDataDefaultItem](#page-146-2) containers. MetaData provided by [Com\\_-](#page-99-6) [TriggerIPDUSendWithMetaData](#page-99-6) shall just be used for the transmission triggered

**[SWS\_Com\_00888]** dIf MetaData is configured for a received I-PDU, received Meta

<span id="page-63-2"></span>**7.8 Interface between AUTOSAR COM Module and the PDU Router**

[\[3\]](#page-13-4) leaves the interface between COM and the lower layers undefined. In AUTOSAR, the only lower layer that the AUTOSAR COM module interfaces to is the PDU Router.

The AUTOSAR COM module uses the PDU Router in two different modes, depending on the type of the I-PDU it will be transported with the bus-specific transport protocol

64 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Data shall be stored for access by the user (e.g. RTE or SwCluC).c*()*

module shall calculate the length of the contained dynamic length signal, by:

<dynamic signal length in bytes> = <received I-PDU length in bytes>

- <[ComBitPosition](#page-150-3) of dynamic length signal> / 8c*[\(SRS\\_Com\\_02093\)](#page-22-7)*

or without. If an I-PDU is supposed to be sent via TP, is configured per configuration

<span id="page-64-1"></span>**[SWS\_Com\_00138]** dThe AUTOSAR COM module shall send out I-PDUs by a calling

<span id="page-64-2"></span>**[SWS\_Com\_00759]** dIf the AUTOSAR COM module sends out an I-PDU with [ComIP](#page-141-0)[duType](#page-141-0) configured to NORMAL, the AUTOSAR COM module shall expect to be called by the PDU Router using Com's interfaces for modules that do not use TP.c*[\(SRS\\_-](#page-22-8)*

<span id="page-64-3"></span>**[SWS\_Com\_00760]** dIf the AUTOSAR COM module sends out an I-PDU with [ComIP](#page-141-0)[duType](#page-141-0) configured to TP, the AUTOSAR COM module shall expect to be called by the PDU Router using Com's interfaces for modules that use TP.c*[\(SRS\\_Com\\_02096\)](#page-22-8)*

The interaction diagram in Chapter [9.1](#page-118-1) shows the interaction between the PDU Router

Table [7.6](#page-64-4) gives an overview, which API between the AUTOSAR COM module and the PDU Router is used for a concrete I-PDU with respect to the configured value of

**Table 7.6: API to PDU Router with respect to ComIPduType**

To enable the receiver of a signal / signal group to identify whether the sender has updated the data in this signal / signal group before sending, the AUTOSAR COM

The update-bits indicate whether the user (e.g. RTE or SwCluC) on sender-side has updated a signal value, before the I-PDU, containing that signal, was transmitted to the

65 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

parameter [ComIPduType](#page-141-0).

*[Com\\_02096\)](#page-22-8)*

the PduR\_ComTransmit function.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

module and the AUTOSAR COM module for normal I-PDUs.

PduR\_ComTransmit X X [Com\\_TxConfirmation](#page-104-4) X - [Com\\_RxIndication](#page-102-6) X - [Com\\_TriggerTransmit](#page-101-4) X - [Com\\_TpTxConfirmation](#page-104-5) - X [Com\\_TpRxIndication](#page-103-2) - X [Com\\_StartOfReception](#page-105-6) - X [Com\\_CopyRxData](#page-106-5) - X [Com\\_CopyTxData](#page-107-2) - X

[ComIPduType](#page-141-0). The API description itself is specified in Chapter [7.13.](#page-74-0)

<span id="page-64-4"></span>**API normal I-PDUs TP I-PDUs**

See column normal I-PDUs in Table [7.6.](#page-64-4)

See column TP I-PDUs in Table [7.6.](#page-64-4)

<span id="page-64-0"></span>**7.9 Update-Bits**

PDU Router.

module supports update-bits.

Update-bits are not allowed if transmission mode DIRECT is used with [ComTxMode-](#page-173-0)

By configuration on sender- and on receiver-side, it is possible to add separately for

The position of the update-bit is configurable by configuration parameter [ComUp](#page-157-1)[dateBitPosition](#page-157-1). [ComUpdateBitPosition](#page-157-1) is included within the configuration container [ComSignal](#page-150-2). Hence, it is ensured that the signal / signal group and the

<span id="page-65-2"></span>**[SWS\_Com\_00055]** dThe AUTOSAR COM module shall handle the update-bit only

The update-bits are not directly visible or accessible by AUTOSAR Software Compo-

<span id="page-65-1"></span>**[SWS\_Com\_00059]** dThe AUTOSAR COM module shall interpret the update-bit as follows: 0 indicates "cleared / data has not been updated", 1 indicates "set / data has

<span id="page-65-3"></span>**[SWS\_Com\_00061]** dIf the user (e.g. RTE or SwCluC) updates the value of a signal by calling [Com\\_SendSignal](#page-85-5), the AUTOSAR COM module shall set the update-bit of

<span id="page-65-7"></span>**[SWS\_Com\_00801]** dIf the user (e.g. RTE or SwCluC) updates a signal group by calling [Com\\_SendSignalGroup](#page-88-7), the AUTOSAR COM module shall set the update-bit

<span id="page-65-4"></span>**[SWS\_Com\_00062]** dIf the parameter [ComTxIPduClearUpdateBit](#page-145-2) of an I-PDU is configured to Transmit, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTrans-

<span id="page-65-5"></span>**[SWS\_Com\_00577]** dIf the parameter [ComTxIPduClearUpdateBit](#page-145-2) of an I-PDU is configured to Confirmation, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTransmit, PduR\_ComTransmit returned E\_OK and the I-PDU was successfully confirmed.c

<span id="page-65-6"></span>**[SWS\_Com\_00578]** dIf the parameter [ComTxIPduClearUpdateBit](#page-145-2) of an I-PDU is configured to TriggerTransmit, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after the contents of this I-PDU was success-

66 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[NumberOfRepetitions](#page-173-0) greater or equal 1 (see [\[SWS\\_Com\\_00310\]](#page-193-1)).

corresponding update-bit are always part of the same I-PDU.

been updated".c*[\(SRS\\_BSW\\_00101,](#page-18-1) [SRS\\_Com\\_02030\)](#page-19-0)*

The initialization of update-bits is defined by [\[SWS\\_Com\\_00117\]](#page-32-5).

mit and PduR\_ComTransmit returned E\_OK.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

fully requested by [Com\\_TriggerTransmit](#page-101-4).c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

nents.

<span id="page-65-0"></span>**7.9.1 Sender Side**

*[\(SRS\\_Com\\_02030\)](#page-19-0)*

this signal.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

of this signal group.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

each signal and / or separately for each signal group at most one update-bit.

internally and not as part of the signal or signal group.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

<span id="page-66-3"></span>**[SWS\_Com\_00324]** dIf a signal or signal group with an attached update bit is received, the AUTOSAR COM module shall only process this signal, i.e. filter, notification, signal based gateway, byte swapping, if the signal's update bit is set.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

<span id="page-66-4"></span>**[SWS\_Com\_00802]** dIf a signal or signal group with an attached update bit is received and the update-bit is not set, the AUTOSAR COM module shall discard this signal.c

If the signal has not been updated, the signal will not be routed via the signal gateway.

If the user (e.g. RTE or SwCluC) reads a signal with an associated cleared update-bit,

<span id="page-66-2"></span>**[SWS\_Com\_00067]** dThe AUTOSAR COM module shall interpret a signal / signal group as updated if the signal has an update-bit attached, and the value of the update-

For the behavior of reception deadline monitoring on signals with update-bits, see

The signal gateway is an integrated part of the AUTOSAR COM module. Any external

The AUTOSAR COM module's signal gateway works with signals and signal groups.

The AUTOSAR COM module's signal gateway supports only static routing for the [ComGwMapping](#page-176-1) configuration container. It is only possible to configure routes inde-

The destination of a signal or group signal can be configured either per [ComGwDes](#page-181-2)[tinationDescription](#page-181-2) container or via [ComGwSignal](#page-184-1) reference. The transmission mode will be selected based on the TMCs of other associated signals of the I-PDU. In case no signal contributes to the TMS calculation, the transmission mode [ComTxMod-](#page-175-2)

<span id="page-66-5"></span>**[SWS\_Com\_00377]** dThe AUTOSAR COM module's signal gateway shall copy the value of routed signals / group signals to the signals / group signals for transmission according to configuration, see [ComGwMapping](#page-176-1).c*[\(SRS\\_GTW\\_06055,](#page-22-9) [SRS\\_GTW\\_-](#page-23-1)*

The [ComGwMapping](#page-176-1) configuration allows to configure routing a signal / group signal from one source signal / group signal to zero (no signal gateway functionality) or more

67 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

modules, except the cyclic task call, cannot access the signal gateway.

pendently of the contents of the routed signals and group signals.

<span id="page-66-0"></span>**7.9.2 Receiver Side**

*[\(SRS\\_Com\\_02030\)](#page-19-0)*

Chapter [7.3.6.1.](#page-49-1)

*[06089\)](#page-23-1)*

destinations (1:n).

It will only be discarded.

bit is set.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

<span id="page-66-1"></span>**7.10 Signal Gateway**

[eTrue](#page-175-2) [\[SWS\\_Com\\_00677\]](#page-35-2) will be used.

the init value or the last received value is returned.

The AUTOSAR COM module's signal gateway does not support to process signals or

<span id="page-67-4"></span>**[SWS\_Com\_00872]** dThe Signal Gateway shall support the following I-PDU / signal-

<span id="page-67-5"></span>**[SWS\_Com\_00873]** dThe Signal Gateway shall support the following I-PDU / signal-

<span id="page-67-2"></span>**[SWS\_Com\_00357]** dThe AUTOSAR COM module shall forward signals to be routed from received I-PDUs to transmit I-PDUs. For configuration, see configuration con-

Stopping the receive I-PDU after the signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted unless it is

<span id="page-67-6"></span>**[SWS\_Com\_00360]** dIf the endianness of a received signal to be routed differs from the endianness of a related destination signal, the AUTOSAR COM module shall convert its endianness to the endianness of the destination signal.c*[\(SRS\\_GTW\\_06061\)](#page-23-2)*

<span id="page-67-3"></span>**[SWS\_Com\_00361]** dThe AUTOSAR COM module shall forward routed group signals from received I-PDUs to transmit I-PDUs. See also configuration container [ComG-](#page-176-1)

68 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[wMapping](#page-176-1).c*[\(SRS\\_GTW\\_06002,](#page-22-10) [SRS\\_GTW\\_06056,](#page-23-3) [SRS\\_GTW\\_06061\)](#page-23-2)*

group signals that are contained within a large I-PDU, see [\[SWS\\_Com\\_00598\]](#page-194-9).

1. reset reception deadline monitoring timer for I-PDU based monitoring

processing stages on the receiver side:

c*[\(SRS\\_GTW\\_06055,](#page-22-9) [SRS\\_GTW\\_06089\)](#page-23-1)*

processing stages on the sender side:

4. endianness conversion and sign extension

2. endianness conversion and sign extension

3. I-PDU transmission mode selection

c*[\(SRS\\_GTW\\_06055,](#page-22-9) [SRS\\_GTW\\_06089\)](#page-23-1)*

tainer [ComGwMapping](#page-176-1).c*[\(SRS\\_GTW\\_06002\)](#page-22-10)*

<span id="page-67-1"></span>**7.10.2 Dealing with Group Signals**

2. I-PDU callout

3. check of update-bits

1. set of update-bits

4. I-PDU callout

See also Figure [7.4.](#page-74-1)

stopped as well.

<span id="page-67-0"></span>**7.10.1 Dealing with Signals**

Stopping the receive I-PDU after the group signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted unless

<span id="page-68-4"></span>**[SWS\_Com\_00383]** dThe AUTOSAR COM module shall route all group signals belonging to the same signal group in a consistent manner. Therefore, the AUTOSAR COM module shall transfer the data of a signal group as one consistent (sub-)set of

<span id="page-68-5"></span>**[SWS\_Com\_00735]** dThe AUTOSAR COM module shall support routing consistently a subset of group signals of a source signal group into a reduced target signal group.c

<span id="page-68-6"></span>**[SWS\_Com\_00833]** dThe AUTOSAR COM module shall support routing of individual group signals of a source signal group to a individual target signals (which are not part

<span id="page-68-7"></span>**[SWS\_Com\_00362]** dIf the endianness of a received group signal to be routed differs from the endianness of a related destination (group) signal, the AUTOSAR COM module shall convert its endianness to the endianness of the destination (group) signal.c

<span id="page-68-8"></span>**[SWS\_Com\_00701]** dThe AUTOSAR COM module's signal gateway shall route signal and group signals even if any configured reception deadline monitoring timeout

In case of a not in time received signal or group signal the AUTOSAR COM module's

The routing relations for signal groups are solely defined on the group signals. However, with respect to the update-bit the integrated signal gateway has to respect the update-bits of the enclosing signal groups. Hence, when update-bits of signal groups are referenced within this chapter the signal groups that include the configured group

<span id="page-68-2"></span>**[SWS\_Com\_00702]** dIf both, the received signal / signal group and the destination signal / signal group have an update-bit ([ComUpdateBitPosition](#page-157-1)) configured and the update-bit of the received signal / signal group is set, the AUTOSAR COM module shall route the signal / signal group with the set update-bit and clear the update-bit of

<span id="page-68-3"></span>**[SWS\_Com\_00703]** dIf the received signal / signal group and the destination signal / signal group have an update-bit ([ComUpdateBitPosition](#page-157-1)) configured, and the

69 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the destination signal / signal group after it was sent.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

data during a routing operation.c*[\(SRS\\_GTW\\_06056\)](#page-23-3)*

<span id="page-68-0"></span>**7.10.3 Routing of Out-Timed Signals and Signal Groups**

signal gateway will route these signal or group signal anyway.

it is stopped as well.

*[\(SRS\\_GTW\\_06056\)](#page-23-3)*

*[\(SRS\\_GTW\\_06061\)](#page-23-2)*

expired.c*[\(SRS\\_GTW\\_06089\)](#page-23-1)*

<span id="page-68-1"></span>**7.10.4 Handling of Update-Bits**

signals are meant.

of signal group).c*[\(SRS\\_GTW\\_06056\)](#page-23-3)*

update-bit of the received signal / signal group is not set, the AUTOSAR COM module

<span id="page-69-3"></span>**[SWS\_Com\_00704]** dIf the received signal / signal group has an update-bit ([ComUp](#page-157-1)[dateBitPosition](#page-157-1)) configured, but the destination signal has no update-bit configured, and the update-bit is set, the AUTOSAR COM module shall route this signal /

<span id="page-69-4"></span>**[SWS\_Com\_00705]** dIf the received signal / signal group has an update-bit ([ComUp](#page-157-1)[dateBitPosition](#page-157-1)) configured, but the destination signal has no update-bit configured, and the update-bit is not set, the AUTOSAR COM module shall not route this

<span id="page-69-5"></span>**[SWS\_Com\_00706]** dIf the received signal / signal group has no update-bit ([ComUp](#page-157-1)[dateBitPosition](#page-157-1)) configured and the destination signal / signal group has an update-bit configured, the AUTOSAR COM module shall set the update-bit of the destination signal when a new signal / signal group was received and clear it after sending

To protect interrupt routines used for I-PDU reception from incalculable and perhaps expensive time usage, it is necessary to decouple the AUTOSAR COM module's signal

<span id="page-69-1"></span>**[SWS\_Com\_00359]** dThe AUTOSAR COM module shall execute all functions of its signal gateway during the function call [Com\\_MainFunctionRouteSignals](#page-109-4). During this function call, the AUTOSAR COM module's signal gateway shall check received routed signals and group signals and copy them from the related receive I-PDUs to the

<span id="page-69-2"></span>**[SWS\_Com\_00466]** dWithin [Com\\_MainFunctionRouteSignals](#page-109-4), the AUTOSAR COM module shall evaluate the transfer properties and transmission modes and per-

In the case, that a target I-PDU contains gated signals with [ComTransferProperty](#page-157-0) TRIGGERED that are newly received, the sending may be performed in either [Com\\_-](#page-108-7)

70 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

shall not route this signal / signal group.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

signal group without the update-bit.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

of the destination signal / signal group.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

related transmit I-PDUs.c*[\(SRS\\_BSW\\_00425,](#page-19-3) [SRS\\_BSW\\_00432\)](#page-19-4)*

1. copy all gated signals from the source to the target I-PDUs

[MainFunctionTx](#page-108-7) or [Com\\_MainFunctionRouteSignals](#page-109-4).

form its routing actions in the following sequence:

2. evaluate the TMC of all gated signals

3. evaluate the TMS for the target I-PDUs

signal / signal group.c*[\(SRS\\_Com\\_02030\)](#page-19-0)*

<span id="page-69-0"></span>**7.10.5 Decoupling Signal Gateway**

gateway from interrupt routines.

c*[\(SRS\\_BSW\\_00432\)](#page-19-4)*

See also Figure [7.1.](#page-38-0)

<span id="page-70-6"></span>**[SWS\_Com\_00539]** dThe AUTOSAR COM module shall sent out an I-PDU at most once while one call to [Com\\_MainFunctionRouteSignals](#page-109-4).c*[\(SRS\\_GTW\\_06055\)](#page-22-9)*

Section "Error Handling" of the document [\[5\]](#page-13-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-70-4"></span>**[SWS\_Com\_91014] Definiton of development errors in module Com** d

*Type of error Related error code Error value* API service called with wrong parameter COM\_E\_PARAM 0x01

NULL pointer checking COM\_E\_PARAM\_POINTER 0x03 Invalid configuration set selection COM\_E\_INIT\_FAILED 0x04

*Type of error Related error code Error value* Transmission request was skipped COM\_E\_SKIPPED\_TRANSMISSION 0x05

71 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-70-5"></span>**[SWS\_Com\_91015] Definiton of runtime errors in module Com** d

<span id="page-70-7"></span>COM\_E\_UNINIT 0x02

<span id="page-70-0"></span>**7.11 Error Classification**

the respective subsections below.

Error code if any API service (except Com\_Get Status, Com\_GetVersionInfo, Com\_MainFunction Rx, Com\_MainFunctionTx and Com\_Main FunctionRouteSignals) is called before the AUTOSAR COM module was initialized with Com\_

c*[\(SRS\\_BSW\\_00337,](#page-18-2) [SRS\\_BSW\\_00414\)](#page-19-5)*

Init or after a call to Com\_DeInit

<span id="page-70-2"></span>**7.11.2 Runtime Errors**

c*[\(SRS\\_BSW\\_00452\)](#page-19-6)*

<span id="page-70-3"></span>**7.11.3 Transient Faults**

There are no transient faults.

<span id="page-70-1"></span>**7.11.1 Development Errors**

BSW modules.

<span id="page-71-0"></span>**7.11.4 Production Errors**

There are no production errors.

ing steps in the following order:

3. endianness conversion and sign extension

2. check update-bits

4. data invalidation

5. reception filtering

7. notification

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-71-1"></span>**7.11.5 Extended Production Errors**

There are no extended production errors.

<span id="page-71-2"></span>**7.12 AUTOSAR COM Module's Interaction Model**

configuration what parts are present / used in a concrete implementation.

1. reset reception deadline monitoring timer for I-PDU based monitoring

6. reset reception deadline monitoring timer for signal based monitoring

the configured [<ComUser\\_CbkRxTOut>.](#page-113-3)c*[\(SRS\\_Com\\_02089\)](#page-22-1)*

<span id="page-71-4"></span>**[SWS\_Com\_00744]** dIn case both [ComRxDataTimeoutAction](#page-152-0) and [<ComUser\\_-](#page-113-3) [CbkRxTOut>](#page-113-3) is configured for a [ComSignal](#page-150-2) or a [ComSignalGroup](#page-160-2), the AUTOSAR COM module shall first call the configured [ComRxDataTimeoutAction](#page-152-0) and then call

72 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

This chapter corresponds to the chapter Functional Model of Interaction Layer of [\[3\]](#page-13-4). The following figures illustrate the behavior of the Interaction layer for external reception and external transmission. The complete functionality is shown but it depends on the

<span id="page-71-3"></span>**[SWS\_Com\_00396]** dA received signal or signal group can be configured for various processing steps. The AUTOSAR COM module shall execute the configured process-

<span id="page-72-0"></span>**Figure 7.2: The AUTOSAR COM module's interaction model for transmission**

73 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-73-0"></span>**Figure 7.3: The AUTOSAR COM module's interaction model for reception**

74 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-74-1"></span>**Figure 7.4: The AUTOSAR COM module's interaction model for integrated Signal Gate-**

The endianness conversion and sign extension on receiver side are needed to feed the TMS with a correct data format. This endianness conversion is only necessary if the endianness of the Rx-bus differs from the endianness of the CPU. The endianness conversion on the sender side is only necessary if the endianness of the Rx-bus differs

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a per-network-type basis, i.e., the Flex Ray, CAN, and Ethernet part of the Com-Stack shall be locatable onto different distinct

In order to support such a flexible allocation with reducing the amount of cross-partition communication (and thus (potentially blocking) synchronization) the main threads of execution in the Com module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception

75 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**way**

from the endianness of the Tx-bus.

<span id="page-74-0"></span>**7.13 Multicore Distribution**

partitions (cores).

/ transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi-partition capable communication and synchronization primitives. The only exception in the Com module is the signal

In order to manage different timing requirements each MainFunction defines its time

**[SWS\_Com\_00885]** dComIPdus shall be processed within the MainFunction, which is

**[SWS\_Com\_00886]** dIf [ComPreparationNotification](#page-131-0) is configured, the respective [Com\\_CbkTxPrep](#page-114-2) shall be called within MainFunctionTx before I-PDU processing

**[SWS\_Com\_00890]** d[Com\\_MainFunctionRouteSignals](#page-109-4) shall only handle ComIPdus and their gateway signals routings which reference to the [Com\\_MainFunction-](#page-109-4)

SwCluC groups the AUTOSAR embedded software into cluster (SWCL). It describes Host- and Application Cluster. Per machine, there is one Host-Cluster which contains most of or even all the BSW modules. The Application Software Cluster contains mostly

From within a Software Cluster, the COM APIs are not accessed directly. Instead, accesses are done via a Proxy module ("Low Proxy"). For COM this means that it can

76 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

gateway which needs special consideration.

referenced via [ComIPduMainFunctionRef](#page-141-1).c*()*

[RouteSignals](#page-109-4) via ComMainFunctionRouteSignalsRef.c*()*

<span id="page-75-0"></span>**7.14 Software Cluster Connection Layer (SwCluC)**

base individually.

is started.c*()*

application SW-C.

have more than one upper layer users:

• The SwCluC Low Proxy

• User defined

• The RTE (of the Host Software Cluster)

**Figure 7.5**

For the callback-interface, COM can serve an arbitrary number of users, which each

There is a Low proxy on every ECUC partition, where COM services are used by the Application Software Component. Proxies and COM only interact in the same partition scope. Any partition crossing of a signal or signal group has to be done within the the

77 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

define their individual set of callback functions.

SWC or within the Low Proxy.

**Figure 7.6**

78 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-77-0"></span>**7.15 Security Events**

The module does not report security events.

<span id="page-78-0"></span>**8 API specification**

In this chapter, all types included from the following files are listed:

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-78-4"></span>**[SWS\_Com\_00609] Definition of imported datatypes of module Com** d

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h CbkHandleIdType (draft)

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

<span id="page-78-8"></span><span id="page-78-6"></span>COM\_INIT – The AUTOSAR COM module is initialized and

<span id="page-78-7"></span>COM\_UNINIT 0x00 The AUTOSAR COM module is not initialized

79 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

usable.

or not usable. This shall be the default value after reset. This status shall have the value 0.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-78-5"></span>**[SWS\_Com\_00819] Definition of datatype Com\_StatusType** d

*Description* This is a status value returned by the API service Com\_GetStatus().

<span id="page-78-1"></span>**8.1 Imported types**

ComStack\_Types

c*[\(SRS\\_BSW\\_00301\)](#page-18-3)*

<span id="page-78-2"></span>**8.2 Type definitions**

<span id="page-78-3"></span>**8.2.1 Com\_StatusType**

*Available via* Com.h

c*[\(SRS\\_BSW\\_00335\)](#page-18-4)*

*Range*

*Name* Com\_StatusType *Kind* Enumeration

<span id="page-79-0"></span>**8.2.2 Com\_SignalIdType**

*Kind* Type *Derived from* uint16

*Available via* Com.h

*Kind* Type *Derived from* uint16

*Available via* Com.h

*Kind* Type *Derived from* uint16

*Available via* Com.h

<span id="page-79-7"></span>*Name* Com\_SignalIdType

c*[\(SRS\\_Com\\_02037,](#page-20-0) [SRS\\_BSW\\_00441\)](#page-19-7)*

<span id="page-79-1"></span>**8.2.3 Com\_SignalGroupIdType**

<span id="page-79-8"></span>*Name* Com\_SignalGroupIdType

c*[\(SRS\\_Com\\_02041,](#page-20-2) [SRS\\_BSW\\_00441\)](#page-19-7)*

<span id="page-79-2"></span>**8.2.4 Com\_IpduGroupIdType**

*Name* Com\_IpduGroupIdType

c*[\(SRS\\_Com\\_00218,](#page-19-1) [SRS\\_BSW\\_00441\)](#page-19-7)*

<span id="page-79-3"></span>**[SWS\_Com\_00820] Definition of datatype Com\_SignalIdType** d

*Description* The AUTOSAR COM module's signal object identifier.

*Description* The AUTOSAR COM module's signal group object identifier.

*Description* The AUTOSAR COM I-PDU module's group object identifier.

*Range* 0..<SignalIdmax> – Zero-based integer number

<span id="page-79-4"></span>**[SWS\_Com\_00821] Definition of datatype Com\_SignalGroupIdType** d

<span id="page-79-5"></span>**[SWS\_Com\_00822] Definition of datatype Com\_IpduGroupIdType** d

*Range* 0..<IpduGroupId-max> – Zero-based integer number;

80 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Range* 0..<SignalGroupIdmax> – Zero-based integer number

AUTOSAR CP R23-11

<span id="page-79-6"></span>where IpduGroupId-max < Com SupportedIPduGroups

<span id="page-80-0"></span>**8.2.5 Com\_ConfigType**

*Kind* Structure

*Available via* Com.h

*Elements*

*Name* Com\_ConfigType

c*[\(SRS\\_BSW\\_00404,](#page-19-8) [SRS\\_BSW\\_00441\)](#page-19-7)*

uint8 value mapped according to Table [8.1.](#page-80-6)

is stopped

<span id="page-80-1"></span>**8.3 Function definitions**

reentrant.c*[\(SRS\\_BSW\\_00312\)](#page-18-5)*

I-PDU groups.

<span id="page-80-2"></span>**8.3.1 Return Codes**

<span id="page-80-4"></span>**[SWS\_Com\_00865]** d

COM\_SERVICE\_ NOT\_AVAILABLE

<span id="page-80-5"></span>**[SWS\_Com\_00825] Definition of datatype Com\_ConfigType** d

*Comment* The content of the initialization data structure is implementation

specific

<span id="page-80-3"></span>**[SWS\_Com\_00321]** dNon-reentrant functions do not have to check if they are called

Most of the COM functions are non-reentrant with respect to a concrete object. E.g. [Com\\_SendSignal](#page-85-5) is not reentrant for the same signal, but reentrant for different signals. Hence, if there are multiple callers of the AUTOSAR COM module they need to be synchronized on a system level, for example by using disjoint sets of signals and

The AUTOSAR COM module does not define a special COM return type. The API services return errors either by using the Std\_ReturnType as defined in [\[15\]](#page-13-16) or via a

<span id="page-80-6"></span>**Name Description Type Value Defined in** E\_OK the service has been accepted #define 0x00 StandardTypes.h E\_NOT\_OK invocation of service failed #define 0x01 StandardTypes.h

5

81 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

#define 0x80 Com.h

Return codes of the AUTOSAR COM module are defined in Table [8.1.](#page-80-6)

the service is currently not available e.g. the corresponding I-PDU group

*Description* This is the type of the data structure containing the initialization data for COM.

<span id="page-80-7"></span>implementation specific *Type* –

#define 0x81 Com.h

4

**Table 8.1: Mapping of AUTOSAR COM module's return codes**

c*[\(SRS\\_BSW\\_00348,](#page-18-6) [SRS\\_BSW\\_00377,](#page-18-7) [SRS\\_BSW\\_00441\)](#page-19-7)* Mapping of AUTOSAR

**Name Description Type Value Defined in**

COM\_BUSY Successful execution of this function

is locked.

<span id="page-81-0"></span>**8.3.2 Start-Up and Control Services**

COM module's return codes

*Service Name* Com\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

[Init](#page-81-3) is made.

*[SRS\\_BSW\\_00358,](#page-18-9) [SRS\\_BSW\\_00414\)](#page-19-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Com\_Init (

)

is still disabled.

of the system that [Com\\_Init](#page-81-3) is not called in such a way.

<span id="page-81-1"></span>**8.3.2.1 Com\_Init**

is currently not possible, because a resource is currently in use. For example, the buffer of a large I-PDU

COM\_BUSY might, but must not, be returned whenever a signal of a large I-PDU is accessed.

<span id="page-81-2"></span>**[SWS\_Com\_00432] Definition of API function Com\_Init** d

<span id="page-81-3"></span>[const Com\\_ConfigType\\*](#page-80-7) config

*Parameters (in)* config Pointer to the AUTOSAR COM module's configuration data.

*Description* This service initializes internal and external interfaces and variables of the AUTOSAR COM

c*[\(SRS\\_BSW\\_00344,](#page-18-8) [SRS\\_BSW\\_00404,](#page-19-8) [SRS\\_BSW\\_00405,](#page-19-9) [SRS\\_BSW\\_00101,](#page-18-1)*

The behavior of the AUTOSAR COM module is unspecified until a correct call to [Com\\_-](#page-81-3)

Caveats of [Com\\_Init](#page-81-3): It is not foreseen that [Com\\_Init](#page-81-3) pre-empts any other AU-TOSAR COM module's function. The AUTOSAR COM module can relies on the rest

82 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

module layer for the further processing. After calling this function the inter-ECU communication

In configurations, in which Com is assigned to more than one partition (i.e. Com\_Main Functions are mapped to partitions), Com may provide one init function per partition.

<span id="page-82-0"></span>**8.3.2.2 Com\_DeInit**

*Service Name* Com\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-82-1"></span>**8.3.2.3 Com\_IpduGroupStart**

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Service Name* Com\_IpduGroupStart

*Syntax* void Com\_IpduGroupStart (

)

c*[\(SRS\\_BSW\\_00336\)](#page-18-10)*

*Syntax* void Com\_DeInit (

<span id="page-82-5"></span>void )

all started I-PDU groups.c*[\(SRS\\_BSW\\_00336\)](#page-18-10)*

of the system that [Com\\_DeInit](#page-82-5) is not called in such a way.

boolean initialize

*Parameters (in)* IpduGroupId Id of I-PDU group to be started

<span id="page-82-4"></span>**[SWS\_Com\_91001] Definition of API function Com\_IpduGroupStart** d

<span id="page-82-6"></span>[Com\\_IpduGroupIdType](#page-79-6) IpduGroupId,

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

group

5

83 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-82-3"></span>**[SWS\_Com\_00130] Definition of API function Com\_DeInit** d

*Description* This service stops the inter-ECU communication. All started I-PDU groups are stopped and

<span id="page-82-2"></span>**[SWS\_Com\_00129]** dThe AUTOSAR COM module's function [Com\\_DeInit](#page-82-5) shall stop

Caveats of [Com\\_DeInit](#page-82-5): It is not foreseen that [Com\\_DeInit](#page-82-5) pre-empts any AU-TOSAR COM module's function. The AUTOSAR COM module can relies on the rest

AUTOSAR COM module is put into an not initialized state.

have to be started again, if needed, after Com\_Init is called. By a call to Com\_DeInit the

initialize flag to request initialization of the data in the I-PDUs of this I-PDU

4 *Description* Starts a preconfigured I-PDU group. For example, cyclic I-PDUs will be sent out cyclically after

<span id="page-83-3"></span>**[SWS\_Com\_91002] Definition of API function Com\_IpduGroupStop** d

<span id="page-83-4"></span>[Com\\_IpduGroupIdType](#page-79-6) IpduGroupId

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

*Description* Stops a preconfigured I-PDU group. For example, cyclic I-PDUs will be stopped after the call of

<span id="page-83-2"></span>**[SWS\_Com\_91004] Definition of API function Com\_EnableReceptionDM** d

<span id="page-83-5"></span>[Com\\_IpduGroupIdType](#page-79-6) IpduGroupId

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group. *Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be enabled.

*Description* Enables the reception deadline monitoring for the I-PDUs within the given I-PDU group.

84 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (in)* IpduGroupId Id of I-PDU group to be stopped

Com\_IpduGroupStop().

to be (re-)initialized.

*Available via* Com.h

<span id="page-83-0"></span>**8.3.2.4 Com\_IpduGroupStop**

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

*Sync/Async* Synchronous

<span id="page-83-1"></span>**8.3.2.5 Com\_EnableReceptionDM**

*Service Name* Com\_EnableReceptionDM

)

*Syntax* void Com\_EnableReceptionDM (

c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

*Sync/Async* Synchronous

*Service Name* Com\_IpduGroupStop

*Syntax* void Com\_IpduGroupStop (

)

c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter objects and shadow buffers of signal groups have

c*[\(SRS\\_Com\\_00192\)](#page-19-2)*

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-84-1"></span>**8.3.2.7 Com\_GetStatus**

*Service ID [hex]* 0x07

*Available via* Com.h

c*[\(SRS\\_BSW\\_00331\)](#page-18-11)*

*Service Name* Com\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Syntax* [Com\\_StatusType](#page-78-6) Com\_GetStatus ( void )

*Description* Returns the status of the AUTOSAR COM module.

c*[\(SRS\\_Com\\_00192\)](#page-19-2)*

*Sync/Async* Synchronous

<span id="page-84-0"></span>**8.3.2.6 Com\_DisableReceptionDM**

*Service Name* Com\_DisableReceptionDM

)

*Syntax* void Com\_DisableReceptionDM (

<span id="page-84-3"></span>**[SWS\_Com\_91003] Definition of API function Com\_DisableReceptionDM** d

<span id="page-84-4"></span>[Com\\_IpduGroupIdType](#page-79-6) IpduGroupId

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group. *Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be disabled.

<span id="page-84-2"></span>**[SWS\_Com\_00194] Definition of API function Com\_GetStatus** d

*Description* Disables the reception deadline monitoring for the I-PDUs within the given I-PDU group.

*Return value* [Com\\_StatusType](#page-78-6) [COM\\_UNINIT](#page-78-7): the AUTOSAR COM module is not initialized and not usable

85 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[COM\\_INIT](#page-78-8): the AUTOSAR COM module is initialized and usable

<span id="page-85-0"></span>**8.3.2.8 Com\_GetVersionInfo**

*Service ID [hex]* 0x09

*Return value* None

*Available via* Com.h

[Info](#page-85-6) see [ComVersionInfoApi](#page-127-1).

<span id="page-85-1"></span>**8.3.3 Communication Services**

*Service Name* Com\_SendSignal

*Syntax* uint8 Com\_SendSignal (

)

<span id="page-85-2"></span>**8.3.3.1 Com\_SendSignal**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Com\_GetVersionInfo

*Syntax* void Com\_GetVersionInfo (

*Description* Returns the version information of this module.

)

<span id="page-85-3"></span>**[SWS\_Com\_00426] Definition of API function Com\_GetVersionInfo** d

<span id="page-85-6"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00407,](#page-19-10) [SRS\\_BSW\\_00003\)](#page-18-12)* For configuration of [Com\\_GetVersion-](#page-85-6)

<span id="page-85-8"></span><span id="page-85-7"></span>SignalDataPtr Reference to the signal data to be transmitted.

was stopped

handling *Description* The service Com\_SendSignal updates the signal object identified by SignalId with the signal

86 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-85-4"></span>**[SWS\_Com\_00197] Definition of API function Com\_SendSignal** d

<span id="page-85-5"></span>[Com\\_SignalIdType](#page-79-7) SignalId, const void\* SignalDataPtr

*Parameters (in)* SignalId Id of signal to be sent.

*Return value* uint8 E\_OK: service has been accepted

referenced by the SignalDataPtr parameter.

<span id="page-86-1"></span>**[SWS\_Com\_00624]** dThe service [Com\\_SendSignal](#page-85-5) shall update the signal object identified by [SignalId](#page-85-7) with the signal referenced by the [SignalDataPtr](#page-85-8) parame-

<span id="page-86-2"></span>**[SWS\_Com\_00625]** dIf the updated signal has the [ComTransferProperty](#page-157-0) TRIG-GERED and it is assigned to an I-PDU with [ComTxModeMode](#page-172-1) DIRECT or MIXED, then [Com\\_SendSignal](#page-85-5) shall perform an immediate transmission (within the next main function at the latest) of that I-PDU, unless the sending is delayed or prevented by other

A related mechanism is for example the minimum delay timer (ComMinimumDelay-

<span id="page-86-3"></span>**[SWS\_Com\_00627] Definition of API function Com\_SendDynSignal** d

<span id="page-86-7"></span>SignalId Id of signal to be sent.

<span id="page-86-8"></span>SignalDataPtr Reference to the signal data to be transmitted.

was stopped

*Description* The service Com\_SendDynSignal updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

<span id="page-86-4"></span>**[SWS\_Com\_00628]** dThe service [Com\\_SendDynSignal](#page-86-6) shall update the signal object identified by [SignalId](#page-86-7) with the signal referenced by the [SignalDataPtr](#page-86-8) param-

<span id="page-86-5"></span>**[SWS\_Com\_00629]** dIf the updated signal (see [\[SWS\\_Com\\_00628\]](#page-86-4)) has the [Com-](#page-157-0)[TransferProperty](#page-157-0) TRIGGERED, then the function [Com\\_SendDynSignal](#page-86-6) shall perform an immediate transmission (within the next main function at the latest) of the

87 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

E\_NOT\_OK: in case the Length is greater than the configured

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

ComSignalLength of this sent signal

COM\_BUSY: in case the TP-Buffer is locked

Length Length of the dynamic length signal

<span id="page-86-6"></span>[Com\\_SignalIdType](#page-79-7) SignalId, const void\* SignalDataPtr,

*Return value* uint8 E\_OK: service has been accepted

uint16 Length

ter.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

Time).

COM mechanisms.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-86-0"></span>**8.3.3.2 Com\_SendDynSignal**

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

eter.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* Com\_SendDynSignal

*Syntax* uint8 Com\_SendDynSignal (

)

I-PDU associated with the signal except when the signal is packed into an I-PDU with

<span id="page-87-3"></span>**[SWS\_Com\_00630]** dIf the updated signal (see [\[SWS\\_Com\\_00628\]](#page-86-4)) has the [Com-](#page-157-0)[TransferProperty](#page-157-0) PENDING, then the function [Com\\_SendDynSignal](#page-86-6) shall not perform a transmission of the I-PDU associated with the signal.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

There is no restriction regarding the minimal length of a dynamic length signal. Hence,

*Parameters (out)* SignalDataPtr Reference to the location where the received signal data shall be stored

was stopped

handling *Description* Com\_ReceiveSignal copies the data of the signal identified by SignalId to the location specified

<span id="page-87-2"></span>**[SWS\_Com\_00631]** dThe service [Com\\_ReceiveSignal](#page-87-4) shall copy the data of the signal object identified by [SignalId](#page-87-5) to the position referenced by [SignalDataPtr](#page-87-6).c

Caveats of [Com\\_ReceiveSignal](#page-87-4): The AUTOSAR COM module relies on the fact the [SignalDataPtr](#page-87-6) is properly aligned with respect to the data type of the signal with the

88 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

given [SignalId](#page-87-5). The caller of [Com\\_ReceiveSignal](#page-87-4) has to ensure this.

<span id="page-87-6"></span>COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-87-1"></span>**[SWS\_Com\_00198] Definition of API function Com\_ReceiveSignal** d

<span id="page-87-4"></span>[Com\\_SignalIdType](#page-79-7) SignalId, void\* SignalDataPtr

*Parameters (in)* SignalId Id of signal to be received.

by SignalDataPtr.

*Return value* uint8 E\_OK: service has been accepted

PERIODIC transmission mode.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

it is allowed that a dynamic length signal has zero length.

<span id="page-87-0"></span>**8.3.3.3 Com\_ReceiveSignal**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Com\_ReceiveSignal

*Syntax* uint8 Com\_ReceiveSignal (

<span id="page-87-5"></span>)

<span id="page-88-0"></span>**8.3.3.4 Com\_ReceiveDynSignal**

*Service Name* Com\_ReceiveDynSignal

*Service ID [hex]* 0x22

*Available via* Com.h

[aPtr](#page-88-10).c*[\(SRS\\_Com\\_02092\)](#page-22-11)*

<span id="page-88-1"></span>**8.3.3.5 Com\_SendSignalGroup**

*Service Name* Com\_SendSignalGroup

*Syntax* uint8 Com\_SendSignalGroup (

)

c*[\(SRS\\_Com\\_02092,](#page-22-11) [SRS\\_Com\\_02095\)](#page-22-5)*

[nalId](#page-88-9) in parameter Length.c*[\(SRS\\_Com\\_02092\)](#page-22-11)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_ReceiveDynSignal (

<span id="page-88-9"></span>)

<span id="page-88-3"></span>**[SWS\_Com\_00690] Definition of API function Com\_ReceiveDynSignal** d

*Parameters (inout)* Length in: maximum length that could be received out: length of the

*Description* Com\_ReceiveDynSignal copies the data of the signal identified by SignalId to the location

<span id="page-88-4"></span>**[SWS\_Com\_00711]** dThe service [Com\\_ReceiveDynSignal](#page-88-8) shall copy the data of the signal object identified by [SignalId](#page-88-9) to the position referenced by [SignalDat-](#page-88-10)

<span id="page-88-5"></span>**[SWS\_Com\_00712]** dThe service [Com\\_ReceiveDynSignal](#page-88-8) shall return the calculated length (see [\[SWS\\_Com\\_00758\]](#page-63-3)) of the dynamic length signal identified by [Sig-](#page-88-9)

<span id="page-88-6"></span>**[SWS\_Com\_00724]** dIn case, the Length (as in-parameter) is smaller than the received length of the dynamic length signal, [Com\\_ReceiveDynSignal](#page-88-8) shall not copy any data

to the position referenced by [SignalDataPtr](#page-88-10).c*[\(SRS\\_Com\\_02092\)](#page-22-11)*

<span id="page-88-2"></span>**[SWS\_Com\_00200] Definition of API function Com\_SendSignalGroup** d

[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId

<span id="page-88-7"></span>5

89 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (out)* SignalDataPtr reference to the location where the received signal data shall be stored

was stopped

<span id="page-88-10"></span>dynamic length signal

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

the received length of the dynamic length signal

COM\_BUSY: in case the TP-Buffer is locked

specified by SignalDataPtr and stores the length of the dynamical length signal at the position

<span id="page-88-8"></span>[Com\\_SignalIdType](#page-79-7) SignalId, void\* SignalDataPtr, uint16\* Length

*Parameters (in)* SignalId Id of signal to be received.

*Return value* uint8 E\_OK: service has been accepted

given by the Length parameter.

<span id="page-89-6"></span>COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

4

was stopped

handling *Description* The service Com\_SendSignalGroup copies the content of the associated shadow buffer to the

<span id="page-89-2"></span>**[SWS\_Com\_00635]** dThe service [Com\\_SendSignalGroup](#page-88-7) shall copy the content of the shadow buffer referenced by parameter [SignalGroupId](#page-89-6) to the associated I-

<span id="page-89-3"></span>**[SWS\_Com\_00637]** dConfiguration of [Com\\_SendSignalGroup](#page-88-7): A signal group must be configured before this call. See [ComSignalGroup](#page-160-2) for details.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

<span id="page-89-1"></span>**[SWS\_Com\_00201] Definition of API function Com\_ReceiveSignalGroup** d

<span id="page-89-5"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId

was stopped

handling *Description* The service Com\_ReceiveSignalGroup copies the received signal group from the I-PDU to the

<span id="page-89-4"></span>**[SWS\_Com\_00638]** dThe service [Com\\_ReceiveSignalGroup](#page-89-5) shall copy the re-

90 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ceived signal group from the I-PDU to the shadow buffer.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

*Parameters (in)* SignalGroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

*Parameters (in)* SignalGroupId Id of signal group to be sent.

associated I-PDU.

*Return value* uint8 E\_OK: service has been accepted

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

PDU.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-89-0"></span>**8.3.3.6 Com\_ReceiveSignalGroup**

*Service Name* Com\_ReceiveSignalGroup

)

*Syntax* uint8 Com\_ReceiveSignalGroup (

shadow buffer.

c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

After this call, the group signals could be copied from the shadow buffer to the users

<span id="page-90-3"></span>**[SWS\_Com\_00639]** dConfiguration of [Com\\_ReceiveSignalGroup](#page-89-5): A signal group must be configured before this call. See [ComSignalGroup](#page-160-2) for details.c*[\(SRS\\_Com\\_-](#page-20-2)*

<span id="page-90-2"></span>**[SWS\_Com\_00461]** dThe AUTOSAR COM module shall always copy the last known data, or the [ComSignalInitValue](#page-168-0) if not yet written, of the I-PDU to the shadow buffer by a call to [Com\\_ReceiveSignalGroup](#page-89-5) even if the I-PDU is stopped and

<span id="page-90-4"></span>**[SWS\_Com\_00851] Definition of API function Com\_SendSignalGroupArray** d

<span id="page-90-6"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId, const uint8\* SignalGroupArrayPtr

SignalGroupArrayPtr Reference to the signal group array.

was stopped

Ptr to the associated I-PDU. The provided data shall correspond to the array representation of

handling *Description* The service Com\_SendSignalGroupArray copies the content of the provided SignalGroupArray

<span id="page-90-5"></span>**[SWS\_Com\_00852]** dThe service [Com\\_SendSignalGroupArray](#page-90-6) shall copy the content designated by the [SignalGroupArrayPtr](#page-90-7) to the associated I-PDU.c*[\(SRS\\_-](#page-22-4)*

<span id="page-90-1"></span>**[SWS\_Com\_00853]** dThe [Com\\_SendSignalGroupArray](#page-90-6) API shall only be available when the configuration switch [ComEnableSignalGroupArrayApi](#page-126-1) is enabled.c

91 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-90-7"></span>COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

COM\_SERVICE\_NOT\_AVAILABLE is returned.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

(e.g. RTE, SwCluC) by calling [Com\\_ReceiveSignal](#page-87-4).

<span id="page-90-0"></span>**8.3.3.7 Com\_SendSignalGroupArray**

*Service Name* Com\_SendSignalGroupArray

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*[\(SRS\\_Com\\_00177\)](#page-19-11)*

c*[\(SRS\\_Com\\_02112,](#page-22-4) [SRS\\_Com\\_02041\)](#page-20-2)*

*[Com\\_02112,](#page-22-4) [SRS\\_Com\\_02041\)](#page-20-2)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_SendSignalGroupArray (

*Parameters (in)* SignalGroupId Id of signal group to be sent.

*Return value* uint8 E\_OK: service has been accepted

the signal group.

*[02041\)](#page-20-2)*

<span id="page-91-0"></span>**8.3.3.8 Com\_ReceiveSignalGroupArray**

*Service Name* Com\_ReceiveSignalGroupArray

)

*Service ID [hex]* 0x24

*Parameters (inout)* None

*Available via* Com.h

*[\(SRS\\_Com\\_00177\)](#page-19-11)*

c*[\(SRS\\_Com\\_02112,](#page-22-4) [SRS\\_Com\\_02041\)](#page-20-2)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_ReceiveSignalGroupArray (

<span id="page-91-2"></span>**[SWS\_Com\_00854] Definition of API function Com\_ReceiveSignalGroupArray** d

*Parameters (out)* SignalGroupArrayPtr reference to the location where the received signal group array

<span id="page-91-6"></span>shall be stored

was stopped

representation from the PDU to the location designated by SignalGroupAr-rayPtr.

handling

<span id="page-91-3"></span>**[SWS\_Com\_00855]** dThe service [Com\\_ReceiveSignalGroupArray](#page-91-5) shall copy the array representation of the received signal group from the I-PDU to the location desig-

<span id="page-91-1"></span>**[SWS\_Com\_00856]** dThe [Com\\_ReceiveSignalGroupArray](#page-91-5) API shall only be available when the configuration switch [ComEnableSignalGroupArrayApi](#page-126-1) is enabled.c

<span id="page-91-4"></span>**[SWS\_Com\_00857]** dThe AUTOSAR COM module shall always copy the last known data, or the [ComSignalInitValue](#page-168-0) if not yet written, of the I-PDU to the [Signal-](#page-91-6)[GroupArrayPtr](#page-91-6) by a call to [Com\\_ReceiveSignalGroupArray](#page-91-5) even if the I-PDU is stopped and COM\_SERVICE\_NOT\_AVAILABLE is returned.c*[\(SRS\\_Com\\_02041\)](#page-20-2)*

92 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Description* The service Com\_ReceiveSignalGroupArray copies the received signal group array

nated by [SignalGroupArrayPtr](#page-91-6).c*[\(SRS\\_Com\\_02112,](#page-22-4) [SRS\\_Com\\_02041\)](#page-20-2)*

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-91-5"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId,

uint8\* SignalGroupArrayPtr

*Parameters (in)* SignalGroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

<span id="page-92-0"></span>**8.3.3.9 Com\_ReceiveSignalWithMetaData**

*Service Name* Com\_ReceiveSignalWithMetaData

)

*Return value* uint8 –

*Service ID [hex]* 0x49

*Parameters (inout)* None

*Available via* Com.h

*Service ID [hex]* 0x4a

*Parameters (inout)* None

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (out)*

c*()*

**Data** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_ReceiveSignalWithMetaData (

*Parameters (in)* SignalId Id of signal to be received.

the MetaDataPtr parameter.

<span id="page-92-1"></span>**8.3.3.10 Com\_ReceiveDynSignalWithMetaData**

*Service Name* Com\_ReceiveDynSignalWithMetaData

)

*Syntax* uint8 Com\_ReceiveDynSignalWithMetaData (

*Parameters (in)* SignalId Id of signal to be received.

Length –

<span id="page-92-2"></span>[Com\\_SignalIdType](#page-79-7) SignalId, void\* SignalDataPtr, uint16\* Length, uint8\* MetaDataPtr

<span id="page-92-3"></span>[Com\\_SignalIdType](#page-79-7) SignalId, void\* SignalDataPtr, uint8\* MetaDataPtr

d

**[SWS\_Com\_91005] Definition of API function Com\_ReceiveSignalWithMetaData**

stored

MetaDataPtr Pointer to the meta data of the signal

*Description* Com\_ReceiveSignalWithMetaData copies the data of the signal identified by SignalId to the

**[SWS\_Com\_91006] Definition of API function Com\_ReceiveDynSignalWithMeta**

stored

MetaDataPtr Pointer to the meta data of the signal 5

93 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

SignalDataPtr Reference to the location where the received signal data shall be

location specified by SignalDataPtr. The received meta data is stored at the position given by

SignalDataPtr reference to the location where the received signal data shall be

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

the received length of the dynamic length signal

COM\_BUSY: in case the TP-Buffer is locked

location specified by SignalDataPtr and stores the length of the dynamical length signal at the position given by the Length parameter. The received meta data is stored at the position given

4

*Description* Com\_ReceiveDynSignalWithMetaData copies the data of the signal identified by SignalId to the

**[SWS\_Com\_91007] Definition of API function Com\_ReceiveSignalGroupWith**

was stopped

I-PDU to the shadow buffer. The received meta data is stored at the position given by the Meta

handling *Description* The service Com\_ReceiveSignalGroupWithMetaData copies the received signal group from the

94 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-93-1"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId,

was stopped

*Return value* uint8 E\_OK: service has been accepted

by the MetaDataPtr parameter.

<span id="page-93-0"></span>**8.3.3.11 Com\_ReceiveSignalGroupWithMetaData**

*Service Name* Com\_ReceiveSignalGroupWithMetaData

)

*Syntax* uint8 Com\_ReceiveSignalGroupWithMetaData (

uint8\* MetaDataPtr

*Parameters (in)* SignalGroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

DataPtr parameter.

*Parameters (out)* MetaDataPtr Pointer to the meta data of the signal group

*Available via* Com.h

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* Com.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

**MetaData** d

<span id="page-94-0"></span>**8.3.3.12 Com\_ReceiveSignalGroupArrayWithMetaData**

*Syntax* void Com\_ReceiveSignalGroupArrayWithMetaData (

uint8\* MetaDataPtr

*Parameters (in)* SignalGroupId Id of signal group to be received.

uint8\* SignalGroupArrayPtr,

*Service Name* Com\_ReceiveSignalGroupArrayWithMetaData

)

<span id="page-94-1"></span>**8.3.3.13 Com\_SendSignalWithMetaData**

*Service Name* Com\_SendSignalWithMetaData

)

*Syntax* uint8 Com\_SendSignalWithMetaData (

<span id="page-94-2"></span>[Com\\_SignalIdType](#page-79-7) SignalId, const void\* SignalDataPtr, const uint8\* MetaDataPtr

*Return value* uint8 E\_OK: service has been accepted

SignalId Id of signal to be sent.

SignalDataPtr Reference to the signal data to be transmitted.

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

MetaDataPtr Pointer to the meta data of the signal

was stopped

handling 5

95 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**WithMetaData** d

*Service ID [hex]* 0x4c

*Parameters (inout)* None

*Return value* None

*Available via* Com.h

*Service ID [hex]* 0x4d

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_Com\_91008] Definition of API function Com\_ReceiveSignalGroupArray**

SignalGroupArrayPtr reference to the location where the received signal group array

array representation from the PDU to the location designated by SignalGroupAr-rayPtr. The

received meta data is stored at the position given by the MetaDataPtr parameter.

shall be stored

MetaDataPtr Pointer to the meta data of the signal group.

*Description* The service Com\_ReceiveSignalGroupArrayWithMetaData copies the received signal group

**[SWS\_Com\_91009] Definition of API function Com\_SendSignalWithMetaData** d

<span id="page-94-3"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId,

4 *Description* The service Com\_SendSignalWithMetaData updates the signal object identified by SignalId

**[SWS\_Com\_91010] Definition of API function Com\_SendDynSignalWithMetaData**

MetaDataPtr parameter.

<span id="page-95-0"></span>**8.3.3.14 Com\_SendDynSignalWithMetaData**

*Service Name* Com\_SendDynSignalWithMetaData

)

*Syntax* uint8 Com\_SendDynSignalWithMetaData (

uint16 Length,

<span id="page-95-1"></span>[Com\\_SignalIdType](#page-79-7) SignalId, const void\* SignalDataPtr,

const uint8\* MetaDataPtr

*Return value* uint8 E\_OK: service has been accepted

MetaDataPtr parameter.

SignalId Id of signal to be sent.

SignalDataPtr Reference to the signal data to be transmitted.

E\_NOT\_OK: in case the Length is greater than the configured

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

ComSignalLength of this sent signal

with the signal referenced by the SignalDataPtr parameter. The meta data is provided via the

COM\_BUSY: in case the TP-Buffer is locked

Length Length of the dynamic length signal

MetaDataPtr Pointer to the meta data of the signal

was stopped

*Description* The service Com\_SendDynSignalWithMetaData updates the signal object identified by SignalId

96 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Available via* Com.h

*Service ID [hex]* 0x4e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

c*()*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

c*()*

d

with the signal referenced by the SignalDataPtr parameter. The meta data is provided via the

<span id="page-96-0"></span>**8.3.3.15 Com\_SendSignalGroupWithMetaData**

*Service Name* Com\_SendSignalGroupWithMetaData

)

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_SendSignalGroupWithMetaData (

*Parameters (in)* SignalGroupId Id of signal group to be sent.

*Return value* uint8 E\_OK: service has been accepted

<span id="page-96-1"></span>**8.3.3.16 Com\_SendSignalGroupArrayWithMetaData**

*Syntax* uint8 Com\_SendSignalGroupArrayWithMetaData (

const uint8\* MetaDataPtr

*Service Name* Com\_SendSignalGroupArrayWithMetaData

)

const uint8\* MetaDataPtr

**Data** d

c*()*

**MetaData** d

*Parameters (in)*

**[SWS\_Com\_91011] Definition of API function Com\_SendSignalGroupWithMeta**

MetaDataPtr Pointer to the meta data of the signal group

was stopped

buffer to the associated I-PDU. The meta data is provided via the MetaDataPtr parameter.

handling *Description* The service Com\_SendSignalGroupWithMetaData copies the content of the associated shadow

**[SWS\_Com\_91012] Definition of API function Com\_SendSignalGroupArrayWith**

<span id="page-96-3"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId, const uint8\* SignalGroupArrayPtr,

SignalGroupId Id of signal group to be sent. SignalGroupArrayPtr Reference to the signal group array.

MetaDataPtr Pointer to the meta data of the signal group.

5

97 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-96-2"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId,

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for the

COM\_BUSY: in case the TP-Buffer is locked

4

was stopped

given signalId

*Description* The service Com\_InvalidateSignal invalidates the signal with the given SignalId by setting its

See Chapter [7.3.4](#page-41-0) for further information about the signal invalidation mechanism.

<span id="page-97-2"></span>**[SWS\_Com\_00642]** dAfter invaliding the signal data, the function [Com\\_Invali](#page-97-4)[dateSignal](#page-97-4) shall perform a call of [Com\\_SendSignal](#page-85-5) internally, for details see

<span id="page-97-3"></span>**[SWS\_Com\_00643]** d[Com\\_InvalidateSignal](#page-97-4) shall return COM\_SERVICE\_NOT\_AVAILABLE in case no [ComSignalDataInvalidValue](#page-153-1)

98 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

is configured for the signal with the given [SignalId](#page-97-5).c*[\(SRS\\_Com\\_02077\)](#page-21-7)*

value to its configured ComSignalDataInvalidValue.

SignalGroupArrayPtr to the associated I-PDU. The provided data shall correspond to the array representation of the signal group. The meta data is provided via the MetaDataPtr parameter.

handling *Description* The service Com\_SendSignalGroupArrayWithMetaData copies the content of the provided

*Return value* uint8 E\_OK: service has been accepted

<span id="page-97-1"></span>**[SWS\_Com\_00203] Definition of API function Com\_InvalidateSignal** d

<span id="page-97-4"></span>[Com\\_SignalIdType](#page-79-7) SignalId

*Parameters (in)* SignalId Id of signal to be invalidated.

*Return value* uint8 E\_OK: service has been accepted

*Available via* Com.h

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

[\[SWS\\_Com\\_00099\]](#page-41-3).c*[\(SRS\\_Com\\_02077\)](#page-21-7)*

c*[\(SRS\\_Com\\_02077\)](#page-21-7)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-97-0"></span>**8.3.3.17 Com\_InvalidateSignal**

*Service Name* Com\_InvalidateSignal

*Syntax* uint8 Com\_InvalidateSignal (

<span id="page-97-5"></span>)

c*()*

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for any of

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

COM\_BUSY: in case the TP-Buffer is locked

the given SignalGroupId by setting their values to their configured ComSignalDataInvalidValues.

<span id="page-98-0"></span>**8.3.3.18 Com\_InvalidateSignalGroup**

*Service Name* Com\_InvalidateSignalGroup

)

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02077\)](#page-21-7)*

*[\(SRS\\_Com\\_02077\)](#page-21-7)*

<span id="page-98-1"></span>**8.3.3.19 Com\_TriggerIPDUSend**

*Service Name* Com\_TriggerIPDUSend

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-98-6"></span>)

*Syntax* Std\_ReturnType Com\_TriggerIPDUSend ( PduIdType PduId

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_InvalidateSignalGroup (

<span id="page-98-3"></span>**[SWS\_Com\_00557] Definition of API function Com\_InvalidateSignalGroup** d

<span id="page-98-5"></span>[Com\\_SignalGroupIdType](#page-79-8) SignalGroupId

the group signals

*Description* The service Com\_InvalidateSignalGroup invalidates all group signals of the signal group with

For further information about the signal invalidation mechanism, see Chapter [7.3.4.](#page-41-0)

<span id="page-98-2"></span>**[SWS\_Com\_00348] Definition of API function Com\_TriggerIPDUSend** d

*Parameters (in)* PduId The I-PDU-ID of the I-PDU that shall be triggered for sending

triggered *Description* By a call to Com\_TriggerIPDUSend the I-PDU with the given ID is triggered for transmission.

99 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Return value* Std\_ReturnType E\_OK: I-PDU was triggered for transmission

<span id="page-98-4"></span>**[SWS\_Com\_00645]** dAfter invaliding the signal group data, the function [Com\\_In](#page-98-5)[validateSignalGroup](#page-98-5) shall perform a call of [Com\\_SendSignalGroup](#page-88-7) internally.c

*Parameters (in)* SignalGroupId Id of signal group to be invalidated.

*Return value* uint8 E\_OK: service has been accepted

<span id="page-99-4"></span>**[SWS\_Com\_00861]** dBy a call to [Com\\_TriggerIPDUSend](#page-98-6), the AUTOSAR COM shall trigger the I-PDU with the given ID for transmission only if the I-PDU is started.c*[\(SRS\\_-](#page-20-0)*

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. For stopped I-PDUs no triggers are stored for a later execution after a potential (re-) starting

<span id="page-99-1"></span>**[SWS\_Com\_00388]** dWhen an I-PDU is transmitted because of the function [Com\\_-](#page-98-6) [TriggerIPDUSend](#page-98-6) or [Com\\_TriggerIPDUSendWithMetaData](#page-99-6), the AUTOSAR COM module shall only take the minimum delay time into account. That is the AU-TOSAR COM module shall postpone transmissions if necessary and reset the minimum delay timer in case of transmissions. The AUTOSAR COM module shall not take into account all other transmission mode related parameters like [ComTxMode-](#page-173-0)

<span id="page-99-2"></span>**[SWS\_Com\_00492]** dIf an I-PDU triggered by [Com\\_TriggerIPDUSend](#page-98-6) or [Com\\_-](#page-99-6) [TriggerIPDUSendWithMetaData](#page-99-6) has a configured [ComIPduCallout](#page-138-1), then the function [Com\\_TriggerIPDUSend](#page-98-6) or [Com\\_TriggerIPDUSendWithMetaData](#page-99-6)

If within the [Com\\_TriggerIPDUSend](#page-98-6) function, another call to [Com\\_TriggerIP-](#page-98-6)[DUSend](#page-98-6) is invoked the application programmer must take care to not create infinite recursions. Both, direct recursions by invoking [Com\\_TriggerIPDUSend](#page-98-6) with the same ComPduId again and indirect recursions with longer recursion paths are theoretically

The previous paragraph is also true for [Com\\_TriggerIPDUSendWithMetaData](#page-99-6) as

<span id="page-99-5"></span>**[SWS\_Com\_00867]** dIn case a large I-PDU is triggered for transmission by [Com\\_-](#page-98-6) [TriggerIPDUSend](#page-98-6) and the buffer of the large I-PDU is currently locked, the AU-TOSAR COM shall store the transmit request and transmit the I-PDU when the buffer

<span id="page-99-3"></span>**[SWS\_Com\_00858] Definition of API function Com\_TriggerIPDUSendWithMeta**

<span id="page-99-6"></span>5

100 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*[Com\\_02037\)](#page-20-0)*

of the I-PDU.

possible.

**Data** d

[NumberOfRepetitions](#page-173-0).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

is available again.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-99-0"></span>**8.3.3.20 Com\_TriggerIPDUSendWithMetaData**

*Service Name* Com\_TriggerIPDUSendWithMetaData

)

*Service ID [hex]* 0x28

*Sync/Async* Synchronous

repectively shall also call this I-PDU-Callout.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

well as for combinations of these two I-PDU triggering functions.

*Syntax* Std\_ReturnType Com\_TriggerIPDUSendWithMetaData ( PduIdType PduId, const uint8\* MetaData

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

<span id="page-100-5"></span>4

triggered *Description* By a call to Com\_TriggerIPDUSendWithMetaData the AUTOSAR COM module updates its

<span id="page-100-1"></span>**[SWS\_Com\_00862]** dBy a call to [Com\\_TriggerIPDUSendWithMetaData](#page-99-6), the AU-TOSAR COM shall trigger the I-PDU with the given ID for transmission only if the I-PDU

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. There is no mechanism in COM to store the triggering and to execute it after a potential

<span id="page-100-2"></span>**[SWS\_Com\_00868]** dIn case a large I-PDU is triggered for transmission by [Com\\_-](#page-99-6) [TriggerIPDUSendWithMetaData](#page-99-6) and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the transmit request with the given [MetaData](#page-100-5)

and transmit the I-PDU when the buffer is available again.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-100-3"></span>**[SWS\_Com\_00784] Definition of API function Com\_SwitchIpduTxMode** d

*Parameters (in)* PduId Id of the I-PDU of which the transmission mode shall be changed. Mode the transmission mode that shall be set.

5

101 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured MetaDataType of this I-PDU. Then

*Parameters (in)* PduId The I-PDU-ID of the I-PDU that shall be triggered for sending MetaData Pointer to the meta data of the signal

*Return value* Std\_ReturnType E\_OK: I-PDU was triggered for transmission

the I-PDU is triggered for transmission.

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

is started.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

<span id="page-100-0"></span>**8.3.3.21 Com\_SwitchIpduTxMode**

*Service Name* Com\_SwitchIpduTxMode

*Syntax* void Com\_SwitchIpduTxMode (

)

<span id="page-100-4"></span>PduIdType PduId, boolean Mode

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

(re-)starting of the I-PDU.

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

4 *Description* The service Com\_SwitchIpduTxMode sets the transmission mode of the I-PDU referenced by

<span id="page-101-3"></span>**[SWS\_Com\_00881]** dWhen the transmission mode of an I-PDU is explicitly set by [Com\\_SwitchIpduTxMode](#page-100-4), the AUTOSAR COM shall defer the cyclic transmissions

By mixing the signal based TMS and explicit TMS by [Com\\_SwitchIpduTxMode](#page-100-4) for the same I-PDU, it must be noted that the signal base TMS might switch back the manual set mode during a call to [Com\\_SendSignal](#page-85-5) or [Com\\_SendSignalGroup](#page-88-7) for this I-PDU. Therefore, mixing explicit and manual TMS for one I-PDU must be carefully

The new transmission mode is immediately effective (within the next main function at the latest), however, ongoing TP transmission will be finished. In this case if the new transmission mode would necessitate a new transmission then [COM\\_E\\_SKIPPED\\_-](#page-70-7)

[TRANSMISSION](#page-70-7) runtime error will be reported (see [\[SWS\\_Com\\_00863\]](#page-60-2)).

<span id="page-101-2"></span>**[SWS\_Com\_00001] Definition of callback function Com\_TriggerTransmit** d

<span id="page-101-0"></span>**8.4 Callback Functions and Notifications**

*Syntax* Std\_ReturnType Com\_TriggerTransmit (

<span id="page-101-4"></span>PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

102 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

data in SduLength.

number of copied bytes.

<span id="page-101-5"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

for this I-PDU, the call will have no effect.

of this I-PDU by [ComTxModeTimeOffset](#page-174-0).c*[\(SRS\\_Com\\_02082\)](#page-21-5)*

*Available via* Com.h

c*[\(SRS\\_Com\\_02082\)](#page-21-5)*

designed, if used at all.

<span id="page-101-1"></span>**8.4.1 Com\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* Com\_TriggerTransmit

)

PduId to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

<span id="page-102-3"></span>**[SWS\_Com\_00647]** dWithin the function [Com\\_TriggerTransmit](#page-101-4), the AUTOSAR COM module shall copy the contents of its I-PDU transmit buffer to the L-PDU buffer given by [PduInfoPtr](#page-101-5)->SduDataPtr and update [PduInfoPtr](#page-101-5)->SduLength with

<span id="page-102-4"></span>**[SWS\_Com\_00869]** dIn case the given [PduInfoPtr](#page-101-5)->SduLength is smaller than the actual PDU-length, [Com\\_TriggerTransmit](#page-101-4) shall not copy any data and return E\_-

<span id="page-102-5"></span>**[SWS\_Com\_00884]** d[Com\\_TriggerTransmit](#page-101-4) shall not copy any data and return

<span id="page-102-2"></span>**[SWS\_Com\_00475]** d[Com\\_TriggerTransmit](#page-101-4) is not interfered by the I-PDU minimum delay time and shall not reset the minimum delay timer, see [ComMinimumDe-](#page-145-1)

The function [Com\\_TriggerTransmit](#page-101-4) behaves independent of the configured trans-

Use case: This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or a received LIN header. The FlexRay Interface for requesting PDUs to be sent in static

Once the PDU Router has successfully sent the I-PDU, the PDU Router will call [Com\\_-](#page-104-4)

Caveats of [Com\\_TriggerTransmit](#page-101-4): This function might be called in interrupt context.

5

103 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-102-1"></span>**[SWS\_Com\_00123] Definition of callback function Com\_RxIndication** d

const PduInfoType\* PduInfoPtr

<span id="page-102-6"></span>PduIdType RxPduId,

part (synchronous to the FlexRay global time) also uses this function.

length of the copied data accordingly.c*[\(SRS\\_Com\\_02045\)](#page-20-3)*

E\_NOT\_OK if the I-PDU is stopped.c*[\(SRS\\_Com\\_02045\)](#page-20-3)*

*Available via* Com.h

NOT\_OK.c*[\(SRS\\_Com\\_02045\)](#page-20-3)*

[layTime](#page-145-1).c*[\(SRS\\_Com\\_02045\)](#page-20-3)*

mission mode.

[TxConfirmation](#page-104-4).

<span id="page-102-0"></span>**8.4.2 Com\_RxIndication**

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

*Service Name* Com\_RxIndication

*Syntax* void Com\_RxIndication (

)

c*[\(SRS\\_Com\\_02045\)](#page-20-3)*

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

4

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

Caveats of [Com\\_TpRxIndication](#page-103-2): This function might be called in interrupt context.

104 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from a lower layer communication interface module.

Caveats of [Com\\_RxIndication](#page-102-6): This function might be called in interrupt context.

<span id="page-103-1"></span>**[SWS\_Com\_00650] Definition of callback function Com\_TpRxIndication** d

*Parameters (in)* RxPduId ID of the received PDU.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-103-0"></span>**8.4.3 Com\_TpRxIndication**

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Com\_TpRxIndication

*Syntax* void Com\_TpRxIndication (

)

<span id="page-103-2"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

c*[\(SRS\\_Com\\_02043\)](#page-20-4)*

<span id="page-104-0"></span>**8.4.4 Com\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

e.g. from transmit interrupt.

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-104-1"></span>**8.4.5 Com\_TpTxConfirmation**

*Service Name* Com\_TpTxConfirmation

*Syntax* void Com\_TpTxConfirmation (

)

<span id="page-104-5"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

c*[\(SRS\\_Com\\_02044\)](#page-20-5)*

*Sync/Async* Synchronous

*Service Name* Com\_TxConfirmation

*Syntax* void Com\_TxConfirmation (

)

<span id="page-104-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

<span id="page-104-2"></span>**[SWS\_Com\_00124] Definition of callback function Com\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

105 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

whether the transmission was successful or not.

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

Caveats of [Com\\_TxConfirmation](#page-104-4): This function might be called in interrupt context,

<span id="page-104-3"></span>**[SWS\_Com\_00725] Definition of callback function Com\_TpTxConfirmation** d

<span id="page-105-0"></span>**8.4.6 Com\_StartOfReception**

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Com\_StartOfReception

)

*Syntax* BufReq\_ReturnType Com\_StartOfReception ( PduIdType id,

Length equal to 0.

shall return BUFREQ\_E\_OVFL.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

position given by [bufferSizePtr](#page-105-9).c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

case [id](#page-105-7) refers to a stopped I-PDU.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

<span id="page-105-6"></span>const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

<span id="page-105-4"></span>**[SWS\_Com\_00691] Definition of callback function Com\_StartOfReception** d

<span id="page-105-7"></span>id Identification of the I-PDU.

<span id="page-105-9"></span><span id="page-105-8"></span>TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

<span id="page-105-1"></span>**[SWS\_Com\_00654]** dIf [id](#page-105-7) corresponds to a large I-PDU and [TpSduLength](#page-105-8) is greater than the configured length of this I-PDU then the function [Com\\_StartOfReception](#page-105-6)

<span id="page-105-2"></span>**[SWS\_Com\_00655]** dIf [id](#page-105-7) corresponds to a dynamic length I-PDU and [TpSduLength](#page-105-8) is greater than the configured maximum length of this I-PDU then the function [Com\\_-](#page-105-6)

<span id="page-105-3"></span>**[SWS\_Com\_00657]** dIf the internal AUTOSAR COM module's buffer is currently not locked and the parameter [TpSduLength](#page-105-8) does not exceed the (maximum) expected length, the function [Com\\_StartOfReception](#page-105-6) shall write the complete size of the AUTOSAR COM module's internal I-PDU buffer of the I-PDU with handle [id](#page-105-7) to the

<span id="page-105-5"></span>**[SWS\_Com\_00721]** d[Com\\_StartOfReception](#page-105-6) shall return BUFREQ\_E\_NOT\_OK, in

106 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[StartOfReception](#page-105-6) shall return BUFREQ\_E\_OVFL.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

<span id="page-106-3"></span>**[SWS\_Com\_00818]** dIn case [Com\\_StartOfReception](#page-105-6) returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the AUTOSAR COM module shall not expect a call to [Com\\_-](#page-103-2) [TpRxIndication](#page-103-2) and hence shall not lock its internal buffer.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

<span id="page-106-4"></span>**[SWS\_Com\_00874]** dIn case [Com\\_StartOfReception](#page-105-6) is called with [TpSduLength](#page-105-8) equal to 0, the AUTOSAR COM module shall return the configured (maximum) length

<span id="page-106-6"></span>info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

of this I-PDU via the [bufferSizePtr](#page-105-9).c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Syntax* BufReq\_ReturnType Com\_CopyRxData ( PduIdType id,

<span id="page-106-0"></span>**8.4.7 Com\_CopyRxData**

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Com\_CopyRxData

)

Therefore, data consistency must be ensured.

A [TpSduLength](#page-105-8) equal to 0 indicates an unknown message length.

<span id="page-106-5"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

Caveats of [Com\\_CopyRxData](#page-106-5): This function might be called in interrupt context.

<span id="page-106-1"></span>**[SWS\_Com\_00782]** d[Com\\_CopyRxData](#page-106-5) shall copy no data and return BUFREQ\_E\_-

107 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

NOT\_OK in case the given [id](#page-106-6) refers to a stopped I-PDU.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

<span id="page-106-2"></span>**[SWS\_Com\_00692] Definition of callback function Com\_CopyRxData** d

<span id="page-107-0"></span>**8.4.8 Com\_CopyTxData**

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Available via* Com.h

c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Com\_CopyTxData

)

*Syntax* BufReq\_ReturnType Com\_CopyTxData ( PduIdType id,

<span id="page-107-1"></span>**[SWS\_Com\_00693] Definition of callback function Com\_CopyTxData** d

<span id="page-107-3"></span>id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

Caveats of [Com\\_CopyTxData](#page-107-2): This function might be called in interrupt context.

108 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

<span id="page-107-2"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

<span id="page-108-6"></span>**[SWS\_Com\_00783]** d[Com\\_CopyTxData](#page-107-2) shall copy no data and return BUFREQ\_E\_-

NOT\_OK in case the given [id](#page-107-3) refers to a stopped I-PDU.c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

<span id="page-108-3"></span>**[SWS\_Com\_00398] Definition of API function Com\_MainFunctionRx** d

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

configuration container in the ECU configuration.

Configuration of [Com\\_MainFunctionRx](#page-108-8): see [ComMainFunctionRx](#page-129-1).

<span id="page-108-4"></span>**[SWS\_Com\_00399] Definition of API function Com\_MainFunctionTx** d

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

<span id="page-108-7"></span>5

109 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Description* This function performs the processing of the AUTOSAR COM module's receive processing that

<span id="page-108-5"></span>**[SWS\_Com\_00664]** dA call to [Com\\_MainFunctionRx](#page-108-8) shall simply return if the AU-TOSAR COM module was not previously initialized with a call to [Com\\_Init](#page-81-3).c*[\(SRS\\_-](#page-19-3)*

<span id="page-108-8"></span>are not directly handled within the COM's functions invoked by the PDU-R, for example Com\_

Per configured ComMainFunctionRx instance one Com\_MainFunctionRx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the ComMainFunctionRx

<span id="page-108-0"></span>**8.5 Scheduled functions**

<span id="page-108-1"></span>**8.5.1 Com\_MainFunctionRx**

*Service ID [hex]* 0x18

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* SchM\_Com.h

<span id="page-108-2"></span>**8.5.2 Com\_MainFunctionTx**

*Service ID [hex]* 0x19

*Sync/Async* Synchronous

*Service Name* Com\_MainFunctionTx

*Syntax* void Com\_MainFunctionTx ( void )

*[BSW\\_00425\)](#page-19-3)*

c*[\(SRS\\_BSW\\_00425,](#page-19-3) [SRS\\_BSW\\_00432\)](#page-19-4)*

*Service Name* Com\_MainFunctionRx

*Syntax* void Com\_MainFunctionRx ( void )

RxIndication.

4

*Description* This function performs the processing of the AUTOSAR COM module's transmission activities

<span id="page-109-2"></span>**[SWS\_Com\_00665]** dA call to [Com\\_MainFunctionTx](#page-108-7) shall simply return if the AU-TOSAR COM module was not previously initialized with a call to [Com\\_Init](#page-81-3).c*[\(SRS\\_-](#page-19-3)*

<span id="page-109-1"></span>**[SWS\_Com\_00400] Definition of API function Com\_MainFunctionRouteSignals** d

*Description* Calls the signal gateway part of the AUTOSAR COM module to forward received signals to be

<span id="page-109-3"></span>**[SWS\_Com\_00666]** dA call to [Com\\_MainFunctionRouteSignals](#page-109-4) shall simply return if the AUTOSAR COM module was not previously initialized with a call to [Com\\_-](#page-81-3)

110 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Per configured ComMainFunctionRouteSignals instance one Com\_MainFunctionRoute Signals\_<shortName> shall be implemented. Hereby <shortName> is the short name of the

ComMainFunctionRouteSignals configuration container in the ECU configuration.

C), for example Com\_SendSignal.

configuration container in the ECU configuration.

Configuration of [Com\\_MainFunctionTx](#page-108-7): see [ComMainFunctionTx](#page-130-1).

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

that are not directly handled within the COM's function invoked by the users (e.g. RTE, SwClu

Per configured ComMainFunctionTx instance one Com\_MainFunctionTx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the ComMainFunctionTx

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* SchM\_Com.h

*[BSW\\_00425\)](#page-19-3)*

c*[\(SRS\\_BSW\\_00425,](#page-19-3) [SRS\\_BSW\\_00432\)](#page-19-4)*

<span id="page-109-0"></span>**8.5.3 Com\_MainFunctionRouteSignals**

*Service Name* Com\_MainFunctionRouteSignals

<span id="page-109-4"></span>routed.

Caveats of [Com\\_MainFunctionRouteSignals](#page-109-4):

c*[\(SRS\\_BSW\\_00425,](#page-19-3) [SRS\\_BSW\\_00432\)](#page-19-4)*

*Service ID [hex]* 0x1a

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* SchM\_Com.h

[Init](#page-81-3).c*[\(SRS\\_BSW\\_00425\)](#page-19-3)*

*Syntax* void Com\_MainFunctionRouteSignals ( void )

• The time between two consecutive calls (perhaps the related task/thread cycle)

• The insertion of this call is necessary for decoupling receive interrupts and signal

• Normally a cyclic task / thread to call this function is configured. The cycle of this

This chapter defines all interfaces, which are required to fulfill the core functionality of

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-110-4"></span>**[SWS\_Com\_00669] Definition of mandatory interfaces in module Com** d

PduR\_ComTransmit PduR\_Com.h Requests transmission of a PDU.

<span id="page-110-5"></span>**[SWS\_Com\_00670] Definition of optional interfaces in module Com** d

Det\_ReportError Det.h Service to report development errors.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_ComCancelTransmit PduR\_Com.h Requests cancellation of an ongoing transmission of

The associated configuration parameter for API function Det\_ReportError is [ComCon-](#page-125-1)

<span id="page-110-3"></span>**[SWS\_Com\_00442]** dWhen a development error is detected, the function

111 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

been configured then this callout shall be called.

a PDU in a lower layer communication module.

task / thread directly affects the latency of the signal gateway.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

Det\_ReportError of the Default Error Tracer shall be called with:

• 50 as the AUTOSAR COM's ModuleId

affects directly the signal gateway latency.

gateway tasks.

<span id="page-110-0"></span>**8.6 Expected interfaces**

<span id="page-110-1"></span>**8.6.1 Mandatory interfaces**

the module.

the module.

c*[\(SRS\\_BSW\\_00384\)](#page-18-13)*

c*[\(SRS\\_BSW\\_00384\)](#page-18-13)*

[figurationUseDet](#page-125-1).

<span id="page-110-2"></span>**8.6.2 Optional interfaces**

• the service ID of the AUTOSAR COM module's API in which the error was de-

c*[\(SRS\\_BSW\\_00369,](#page-18-14) [SRS\\_BSW\\_00385,](#page-18-15) [SRS\\_BSW\\_00327,](#page-18-16) [SRS\\_GTW\\_06098,](#page-23-4)*

The API function PduR\_ComCancelTransmit must be included if at least one I-PDU

Caveats of configurable interfaces: A callback routine runs either on interrupt level or on task level. Thus, the OS restrictions of usage of system functions for interrupt

Callbacks are configured per Com user. It is possible that one Com user has a specific type of callback whereas another Com user does not have it. Examples of Com users

<span id="page-111-2"></span>**[SWS\_Com\_91016]**{DRAFT} **Definition of configurable interface <ComUser\_Cbk**

CbkHandleIdType ComUserCbkHandleId

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, which

*Description* This callback represents notification class 2 of [17]. It is called immediately after successful

[<ComUser\\_CbkTxAck>](#page-111-3) is called on sender side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkTAck or

112 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

transmission of the I-PDU containing the message.

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

SwCluC\_ComProxy\_COMCbkTAck respectively.

c*[\(SRS\\_BSW\\_00359,](#page-18-17) [SRS\\_BSW\\_00360,](#page-18-18) [SRS\\_Com\\_02114\)](#page-22-12)*

<span id="page-111-3"></span>transmission is acknowledged

• 0 as InstanceId

tected as ApiId

See also Chapter [7.11.1](#page-70-1) for error IDs.

<span id="page-111-0"></span>**8.6.3 Configurable interfaces**

<span id="page-111-1"></span>**8.6.3.1 Callback / Notification Functions**

service routines as well as for tasks apply.

are the RTE and the SwCluC Com Proxy.

*Service Name* <ComUser\_CbkTxAck> (draft) *Syntax* void <ComUser\_CbkTxAck> (

)

*Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

has configured [ComIPduCancellationSupport](#page-139-1) to true.

• the error ID

*[SRS\\_GTW\\_06099\)](#page-23-5)*

**TxAck>** d

The callback function type (COM\_TX\_ACK) and name must be configured in [Co-](#page-190-1)

<span id="page-112-0"></span>**[SWS\_Com\_91017]**{DRAFT} **Definition of configurable interface <ComUser\_Cbk**

CbkHandleIdType ComUserCbkHandleId

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, which

*Description* This callback corresponds to notification class 4 of [17]. It is called in case the transmission is not possible because the corresponding I-PDU group is stopped.

[<ComUser\\_CbkTxErr>](#page-112-2) is called on sender side only. This callback function corre-

The callback function type (COM\_TX\_ERR) and name must be configured in [Co-](#page-190-1)

<span id="page-112-1"></span>**[SWS\_Com\_91018]**{DRAFT} **Definition of configurable interface <ComUser\_Cbk**

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, for which

*Description* This callback corresponds to notification class 4 of [17]. It is called immediately after a message

113 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

transmission error has been detected by the deadline monitoring mechanism.

<span id="page-112-3"></span>a transmission deadline violation has occurred.

sponds to Rte\_COMCbkTErr or SwCluC\_ComProxy\_COMCbkTErr respectively.

CbkHandleIdType ComUserCbkHandleId

<span id="page-112-2"></span>could not be transmitted.

[mUserCallback](#page-190-1).

*Service Name* <ComUser\_CbkTxErr> (draft) *Syntax* void <ComUser\_CbkTxErr> (

)

*Service Name* <ComUser\_CbkTxTOut> (draft) *Syntax* void <ComUser\_CbkTxTOut> (

)

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

c*[\(SRS\\_BSW\\_00359,](#page-18-17) [SRS\\_BSW\\_00360,](#page-18-18) [SRS\\_Com\\_02114\)](#page-22-12)*

*Reentrancy* Non Reentrant don't care

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

c*[\(SRS\\_BSW\\_00359,](#page-18-17) [SRS\\_BSW\\_00360,](#page-18-18) [SRS\\_Com\\_02114\)](#page-22-12)*

*Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[mUserCallback](#page-190-1).

**TxTOut>** d

**TxErr>** d

[<ComUser\\_CbkTxTOut>](#page-112-3) is called on sender side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkTxTOut or

The callback function type (COM\_TX\_TOUT) and name must be configured in [Co-](#page-190-1)

<span id="page-113-0"></span>**[SWS\_Com\_91019]**{DRAFT} **Definition of configurable interface <ComUser\_Cbk**

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, which has been received.

*Description* This callback represents notification class 1 of [17]. It is called immediately after the message

[<ComUser\\_CbkRxAck>](#page-113-2) is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbk or

The callback function type (COM\_RX\_ACK) and name must be configured in [Co-](#page-190-1)

<span id="page-113-1"></span>**[SWS\_Com\_91020]**{DRAFT} **Definition of configurable interface <ComUser\_Cbk**

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, for which

5

114 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-113-3"></span>a reception deadline violation has occurred.

CbkHandleIdType ComUserCbkHandleId

has been stored in the receiving message object.

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

c*[\(SRS\\_BSW\\_00359,](#page-18-17) [SRS\\_BSW\\_00360,](#page-18-18) [SRS\\_Com\\_02114\)](#page-22-12)*

<span id="page-113-2"></span>CbkHandleIdType ComUserCbkHandleId

SwCluC\_ComProxy\_COMCbkTxTOut.

*Service Name* <ComUser\_CbkRxAck> (draft) *Syntax* void <ComUser\_CbkRxAck> (

)

*Reentrancy* Non Reentrant don't care

*Sync/Async* Synchronous

SwCluC\_ComProxy\_COMCbk.

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service Name* <ComUser\_CbkRxTOut> (draft) *Syntax* void <ComUser\_CbkRxTOut> (

)

*Reentrancy* Non Reentrant don't care

[mUserCallback](#page-190-1).

**RxTOut>** d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[mUserCallback](#page-190-1).

**RxAck>** d

4 *Description* This callback corresponds to notification class 3 of [17]. It is called immediately after a message reception error has been detected by the deadline monitoring mechanism.

[<ComUser\\_CbkRxTOut>](#page-113-3) is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkRxTOut or

The callback function name and type (COM\_RX\_TOUT) must be configured in [Co-](#page-190-1)

<span id="page-114-0"></span>**[SWS\_Com\_91021]**{DRAFT} **Definition of configurable interface <ComUser\_Cbk**

<span id="page-114-1"></span>CbkHandleIdType ComUserCbkHandleId

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the invalid signal/signal group.

*Description* This callback function corresponds to SWS\_Com\_00680. It is called after reception of an

c*[\(SRS\\_BSW\\_00359,](#page-18-17) [SRS\\_BSW\\_00360,](#page-18-18) [SRS\\_Com\\_02079,](#page-21-8) [SRS\\_Com\\_02114\)](#page-22-12)*

**[SWS\_Com\_91013] Definition of configurable interface Com\_CbkTxPrep** d

[<ComUser\\_CbkInv>](#page-114-1) is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkInv or

The callback function type (COM\_RX\_INV) name must be configured in [ComUser-](#page-190-1)

5

115 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

invalid signal or signal group respectively.

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

SwCluC\_ComProxy\_COMCbkRxTOut.

*Service Name* <ComUser\_CbkInv> (draft) *Syntax* void <ComUser\_CbkInv> (

*Reentrancy* Non Reentrant don't care

*Sync/Async* Synchronous

SwCluC\_ComProxy\_COMCbkInv.

*Service Name* Com\_CbkTxPrep

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Com\_CbkTxPrep (

<span id="page-114-2"></span>void )

[Callback](#page-190-1).

*Parameters (inout)* None *Parameters (out)* None *Return value* None

)

[mUserCallback](#page-190-1).

**Inv>** d

c*[\(SRS\\_BSW\\_00359,](#page-18-17) [SRS\\_BSW\\_00360,](#page-18-18) [SRS\\_Com\\_02114\)](#page-22-12)*

4

*Description* This callback function indicates that the signals/signal groups of a dedicated Com\_Main FunctionTx instance will now be prepared for transmission.

[Com\\_CbkTxPrep](#page-114-2) is called on sender side only. It can be configured per [Com\\_MainFunctionTx](#page-108-7) instance. This callback function corresponds to

As stated in [\[SWS\\_Com\\_00013\]](#page-24-4) Network-order message callout and CPU-order message callout are not supported by the AUTOSAR COM module. The only callout method supported by the AUTOSAR COM module therefore is the I-PDU callout. The AUTOSAR COM module supports I-PDU callouts on sender and on receiver side.

As specified in [\[3\]](#page-13-4), if the I-PDU callout returns false the I-PDU will not be processed

*Description* The I-PDU callout on receiver side can be configured to implement user-defined receive filtering

116 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

PduInfoPtr Contains the length (SduLength) of the received I-PDU and a

pointer to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

<span id="page-115-1"></span>**[SWS\_Com\_00700] Definition of configurable interface Com\_RxIpduCallout** d

*Available via* Configuration parameter ComUserHeaderInclude

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

Rte\_COMCbkTAck\_<mn>.

<span id="page-115-0"></span>**8.6.3.2 I-PDU Callout Functions**

*Service Name* Com\_RxIpduCallout

*Service ID [hex]* 0x2A *Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (inout)* None *Parameters (out)* None

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Syntax* boolean Com\_RxIpduCallout (

)

<span id="page-115-2"></span>PduIdType PduId,

*Parameters (in)* PduId ID of the received I-PDU.

mechanisms. *Available via* Configuration parameter ComUserCbkHeaderFile

*Return value* boolean true: I-PDU will be processed normal

The callout function name must be configured by [ComIPduCallout](#page-138-1).

const PduInfoType\* PduInfoPtr

c*()*

any further.

<span id="page-116-5"></span>**[SWS\_Com\_00816]** dThe AUTOSAR COM module shall forward all data of the received I-PDU (i.e. the complete I-PDU as provided by the PduR) in the [Com\\_RxIpdu-](#page-115-2)

<span id="page-116-0"></span>**[SWS\_Com\_00346] Definition of configurable interface Com\_TxIpduCallout** d

*Parameters (inout)* PduInfoPtr Contains the length (SduLength) of the transmitted I-PDU and a

*Description* The I-PDU callout on sender side can be configured for example to implement user-defined

The callout function name must be configured either by [ComIPduCallout](#page-138-1) or by

The AUTOSAR COM module implements no means to detect or prevent possible recursions that may occur when I-PDUs are triggered by actions within an I-PDU callout. It is solely in the responsibility of the implementer of an I-PDU callout and the system

<span id="page-116-1"></span>**[SWS\_Com\_00381]** dThe AUTOSAR COM module shall not support that other AUTOSAR COM module's APIs than [Com\\_TriggerIPDUSend](#page-98-6), [Com\\_TriggerIP-](#page-99-6)[DUSendWithMetaData](#page-99-6), [Com\\_SendSignal](#page-85-5) and [Com\\_SendSignalGroup](#page-88-7) can be

<span id="page-116-4"></span>**[SWS\_Com\_00766]** dIn case [ComIPduTriggerTransmitCallout](#page-140-1) is configured for an I-PDU and the I-PDU is started, the AUTOSAR COM module shall invoke this I-PDU callout within every execution of [Com\\_TriggerTransmit](#page-101-4) for this I-PDU.c*[\(SRS\\_-](#page-20-0)*

<span id="page-116-2"></span>**[SWS\_Com\_00395]** dWhen [Com\\_TriggerTransmit](#page-101-4) is called, the AUTOSAR COM module shall ignore the return value from the [ComIPduTriggerTransmitCallout](#page-140-1).c

<span id="page-116-3"></span>**[SWS\_Com\_00719]** dIn case a [ComIPduCallout](#page-138-1) is configured for an I-PDU with [ComIPduDirection](#page-139-0) configured to SEND, the AUTOSAR COM module shall invoke this I-PDU callout directly before the I-PDU is transmitted via PduR\_ComTransmit.c

117 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

integrator that unwanted or endless chains of I-PDU callouts are avoided.

pointer to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

transmission filtering or user-defined pre-transmission-processing of the outgoing I-PDU.

[Callout](#page-115-2).c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Service ID [hex]* 0x29

*Parameters (out)* None

c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*[Com\\_02037\)](#page-20-0)*

*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Sync/Async* Synchronous *Reentrancy* don't care

*Service Name* Com\_TxIpduCallout

*Syntax* boolean Com\_TxIpduCallout (

)

[ComIPduTriggerTransmitCallout](#page-140-1).

PduIdType PduId, PduInfoType\* PduInfoPtr

*Parameters (in)* PduId ID of the transmitted I-PDU.

*Available via* Configuration parameter ComUserCbkHeaderFile

called out of an I-PDU callout.c*[\(SRS\\_Com\\_02037\)](#page-20-0)*

*Return value* boolean true: I-PDU will be processed normal

For TP I-PDUs, the I-PDU callout functions are handled similar to the I-PDU callout functions of normal I-PDUs and are supported both on transmitter and receiver side. Note that for example the requirement [\[SWS\\_Com\\_00719\]](#page-116-3) does not consider the con-

<span id="page-117-0"></span>**[SWS\_Com\_00720]** dWhen a large I-PDU is received successfully via the TP interface, the I-PDU callout shall take place within the invocation of [Com\\_TpRxIndication](#page-103-2).c

<span id="page-117-1"></span>**[SWS\_Com\_00839]** dWhen the I-PDU callout in context of [Com\\_TpRxIndication](#page-103-2) returns false, the I-PDU shall be considered as incorrectly received and therefore all included signals shall be treated exactly like invalidated signals. That is, the AUTOSAR COM module shall execute all configured [ComDataInvalidAction](#page-151-0) for all included

118 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

figured [ComIPduType](#page-141-0).

*[\(SRS\\_Com\\_02095\)](#page-22-5)*

signals and signal groups.c*[\(SRS\\_Com\\_02095\)](#page-22-5)*

«module» PduR

> internal processing()

internal processing()

<span id="page-118-0"></span>**9 Sequence diagrams**

«module» Com

seq Reception CAN, LIN, FlexRay

seq Transmission LIN, FlexRay

seq Transmission CAN

Std\_ReturnType

Internal processing()

Internal processing()

Internal processing()

Std\_ReturnType

Internal processing()

**Router**

and the PDU Router.

A sequence diagram of the underlying communication stack can be found in [\[3\]](#page-13-4).

<span id="page-118-1"></span>**9.1 Interface between the AUTOSAR COM Module and the PDU**

The following chart shows the communication between the AUTOSAR COM module

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.1: Interactions between the AUTOSAR COM module and the PDU Router**

119 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

E\_OK()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

E\_OK()

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

Com\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-119-0"></span>**9.2 Confirmation Handling between the PDU Router, the AU-**

The following chart shows the confirmation handling with respect to the two different

«module» Com

> set flag ()

check flag()

**Figure 9.2: Confirmation handling between the PDU Router, the AUTOSAR COM module**

120 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**TOSAR COM Module and the RTE**

IPDU-processing modes. (See also Chapter [7.3.5.4.](#page-46-0))

<ComUser\_CbkTAck>(CbkHandleIdType)

<ComUser\_CbkTAck>(CbkHandleIdType)

«module» ComUser

alt Unpacking [Unpack.Immediate]

[Unpack.Deferred]

alt check flag [flag set]

[flag not set]

**and the RTE**

internal processing()

internal processing()

internal processing()

internal processing()

<ComUser\_CbkRxAck> (CbkHandleIdType)

<ComUser\_CbkTAck>(CbkHandleIdType)

AUTOSAR CP R23-11

«module» PduR

<span id="page-120-0"></span>**9.3 Indication Handling between the PDU Router, the AUTOSAR**

The following chart shows the indication handling with respect to the two different un-

«module» Com

set flag, copy data

Com\_RxIndication(PduIdType, PduInfoType\*)

Com\_RxIndication(PduIdType, PduInfoType\*)

()

**Figure 9.3: Indication handling between the PDU Router, the AUTOSAR COM module**

121 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

check flag ()

**COM Module and the RTE**

packing modes. (See also Chapter [7.3.5.4.](#page-46-0))

internal processing()

internal processing()

«module» ComUser

alt Unpacking [Unpack.Immediate]

[Unpack.Deferred]

alt check flag [flag set]

internal processing()

internal processing()

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

[flag not set]

**and the RTE**

AUTOSAR CP R23-11

«module» PduR

<span id="page-121-0"></span>**10 Configuration specification**

<span id="page-121-1"></span>**10.1 How to read this chapter**

SWS BSW General].

COM.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-121-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-121-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5,](#page-13-6)

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-121-4"></span>**[SWS\_Com\_00006]** dThe configuration parameters are based on [\[16\]](#page-13-17). All parameters

For an overview of the AUTOSAR COM module's configuration, see Figure [10.1.](#page-122-0)

122 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

intend to leave Chapter [10.1](#page-121-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-198-1) specifies published information of the module COM.

<span id="page-121-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-24-0) and Chapter [8.](#page-78-0)

shall be stored in an XML format.c*[\(SRS\\_Com\\_02040\)](#page-20-6)*

<span id="page-121-3"></span>**10.2.1 Configuration of the AUTOSAR COM Module**

+container

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef

+container

+destination

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

ComDataMemSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMaxIPduCnt: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComTxMode: EcucParamConfContainerDef

+subContainer

+subContainer

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComGwSignalRef: EcucChoiceReferenceDef

+reference

+destination

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+destination

+subContainer

+subContainer

ComGwIPduRef: EcucReferenceDef

+reference

+reference

AUTOSAR CP R23-11

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ComGwDestinationDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

ComGwMapping: EcucParamConfContainerDef

+subContainer

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwSource: EcucChoiceContainerDef

+choice

+subContainer

ComGwSourceDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

<span id="page-122-0"></span>**Figure 10.1: The AUTOSAR COM module's Configuration Overview**

123 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+container

Com: EcucModuleDef

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComGwMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

containers of the AUTOSAR COM module.

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMainFunctionRouteSignals: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**SWS Item [ECUC\_Com\_00540]**

**Description** Configuration of the AUTOSAR COM module.

**Container Name Multiplicity Scope / Dependency**

**Module Name** Com

**Post-Build Variant Support** true

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-123-1"></span>**Figure 10.2: Com**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[ComConfig](#page-128-1) 1 This container contains the configuration parameters and sub

[ComGeneral](#page-124-1) 1 Contains the general configuration parameters of the AUTOSAR COM module.

124 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+subContainer

+subContainer

upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-123-0"></span>**10.2.2 Com**

**Included Containers**

ComConfig: EcucParamConfContainerDef AUTOSAR CP R23-11

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComConfigurationUseDet: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = true ComRetryFailedTransmitRequests:

+parameter

+parameter

+parameter

+parameter

ComEnableSignalGroupArrayApi: maxLength = 32

ComVersionInfoApi: EcucBooleanParamDef defaultValue = false

ComUserCbkHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

<span id="page-124-0"></span>**10.2.3 ComGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_00541]**

**SWS Item [ECUC\_Com\_10000] Parameter Name** ComCancellationSupport

**Type** EcucBooleanParamDef

**Container Name** ComGeneral **Parent Container** [Com](#page-123-1)

**Parent Container** [ComGeneral](#page-124-1)

**Multiplicity** 0..1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false ComSupportedIPduGroups: EcucIntegerParamDef min = 0 max = 65535

> EcucBooleanParamDef defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

ComMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

**Description** Contains the general configuration parameters of the module.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-124-1"></span>**Figure 10.3: ComGeneral**

**Description** This parameter enables/disables the cancellation feature: true: enabled false: disabled

5

125 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComCancellationSupport: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 0 upperMultiplicity = 1

ComEnableMDTForCyclicTransmission: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

4

**Description** The error hook shall contain code to call the Det. If this parameter is configured COM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Enables globally for the whole Com module the minimum delay time monitoring for

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

126 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

repeated transmissions).

<span id="page-125-1"></span>DEV\_ERROR\_DETECT shall be set to ON as output of the configuration tool. (as input

<span id="page-125-0"></span>cyclic and repeated transmissions (ComTxModeMode=PERIODIC or ComTxMode Mode=MIXED for the cyclic transmissions, ComTxModeNumberOfRepetitions > 0 for

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

for the source code).

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-124-1)

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-124-1)

**Multiplicity** 0..1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00788]**

**Type** EcucBooleanParamDef

**Parameter Name** ComEnableMDTForCyclicTransmission

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00141] Parameter Name** ComConfigurationUseDet

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Com\_10002]**

**Type** EcucBooleanParamDef

**Parent Container** [ComGeneral](#page-124-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-124-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-124-1)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Com\_00780]**

**Type** EcucBooleanParamDef

**Parameter Name** ComRetryFailedTransmitRequests

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_10004] Parameter Name** ComMetaDataSupport

**Type** EcucBooleanParamDef

**Parameter Name** ComEnableSignalGroupArrayApi

**Description** Activate/Deactivate the signal group array access APIs (Com\_SendSignalGroupArray,

true: signal group array access APIs activated false: signal group array access APIs deactivated

**Link time** –

**Post-build time** –

**Description** This parameter enables/disables the support of meta-data feature including the API

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-126-0"></span>**Post-build time** –

**Description** If this Parameter is set to true, retry of failed transmission requests is enabled. If this Parameter is not present, the default value is assumed.

**Link time** –

**Post-build time** –

5

127 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Value Configuration Class Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Com\_TriggerIPDUSendWithMetaData. true: enabled false: disabled

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-126-1"></span>Com\_ReceiveSignalGroupArray).

<span id="page-127-0"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-127-1"></span>True: version information API activated False: version information API deactivated

**Link time** –

**Post-build time** –

**Description** Defines the header files for callback functions which shall be included by the COM

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Activate/Deactivate the version information API (Com\_GetVersionInfo).

5

128 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Link time** – **Post-build time** –

**Description** Defines the maximum number of supported I-PDU groups.

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-124-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-124-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_Com\_00438] Parameter Name** ComVersionInfoApi **Parent Container** [ComGeneral](#page-124-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_10001] Parameter Name** ComUserCbkHeaderFile

**Type** EcucStringParamDef

module.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00710] Parameter Name** ComSupportedIPduGroups

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**Description** This container contains the configuration parameters and sub containers of the

**Description** Size of internal Com data in units of bytes (static memory allocation) - memory required

**Post-build time** –

**Post-build time** –

**Description** Maximum number of IPdus. This parameter is needed only in case of post-build

loadable implementation using static memory allocation.

5

129 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

by post-build configuration must be smaller than this constant. This parameter is needed only in case of post-build loadable implementation using static memory

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-128-1"></span>AUTOSAR COM module.

allocation.

**Value Configuration Class**

**No Included Containers**

<span id="page-128-0"></span>**10.2.4 ComConfig**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00337]**

**SWS Item [ECUC\_Com\_00783] Parameter Name** ComDataMemSize **Parent Container** [ComConfig](#page-128-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Container Name** ComConfig **Parent Container** [Com](#page-123-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Com\_00782] Parameter Name** ComMaxIPduCnt **Parent Container** [ComConfig](#page-128-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X All Variants

VARIANT-POST-BUILD

VARIANT-POST-BUILD

included no IPDUs are defined. In this case no communication

included then no IPDU group is defined. In this case no communication via the AUTOSAR COM module is possible.

via the AUTOSAR COM module is possible.

4

**Post-build time** –

**Post-build time** –

[ComGwMapping](#page-176-1) 0..\* Each instance of this container defines one mapping of the

[ComIPdu](#page-138-2) 0..\* See ECUC\_Com\_00340, if there is no ComIpdu container

[ComIPduGroup](#page-148-1) 0..\* See ECUC\_Com\_00341, if there is no ComIPduGroup container

[ComMainFunctionRouteSignals](#page-132-1) 0..\* Each element of this container defines one instance of Com\_

[ComMainFunctionRx](#page-129-1) 0..\* Each element of this container defines one instance of Com\_

[ComMainFunctionTx](#page-130-1) 0..\* Each element of this container defines one instance of Com\_

[ComSignal](#page-150-2) 0..\* See ECUC\_Com\_00344, if there is no ComSignal container

[ComUserModule](#page-185-2) 0..\* Contains the configuration parameters of the Com user modules.

[ComSignalGroup](#page-160-2) 0..\* See ECUC\_Com\_00345, if there is no ComSignalGroup

**Description** Each element of this container defines one instance of Com\_MainFunctionRx.

**Link time** –

**Post-build time** –

5

130 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-129-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

integrated Signal Gateway.

MainFunctionRouteSignals.

included no single signals are defined.

container included no signal groups are defined.

MainFunctionRx.

MainFunctionTx.

**Tags:** atp.Status=draft

**Range** 0 .. 18446744073709551615

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-129-0"></span>**10.2.5 ComMainFunctionRx**

**Parent Container** [ComConfig](#page-128-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Com\_10011] Container Name** ComMainFunctionRx

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

4

**Description** The period between successive calls to according instance of Com\_MainFunctionRx in

scheduled according to the value configured here.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

handling is implementation specific.

**Link time** –

**Post-build time** –

**Description** Reference to EcucPartition, where the according Com\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-130-1"></span>5

131 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

assigned to.

seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing

The COM module (generator) may rely on the fact that Com\_MainFunctionRx is

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-130-0"></span>**10.2.6 ComMainFunctionTx**

**Parent Container** [ComConfig](#page-128-1)

**SWS Item [ECUC\_Com\_10014] Container Name** ComMainFunctionTx

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Com\_10017] Parameter Name** ComMainRxPartitionRef **Parent Container** [ComMainFunctionRx](#page-129-1)

**Type** Reference to EcucPartition

**SWS Item [ECUC\_Com\_10018] Parameter Name** ComMainRxTimeBase **Parent Container** [ComMainFunctionRx](#page-129-1)

**Type** EcucFloatParamDef

4

**Description** The period between successive calls to according instance of Com\_MainFunctionTx in

scheduled according to the value configured here.

**Pre-compile time** X All Variants

If this parameter is omitted no notification shall take place.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing

The COM module (generator) may rely on the fact that Com\_MainFunctionTx is

<span id="page-131-0"></span>dedicated Com\_MainFunctionTx instance will now be prepared for transmission.

**Pre-compile time** X All Variants

**Description** Each element of this container defines one instance of Com\_MainFunctionTx.

**Link time** –

**Post-build time** –

handling is implementation specific.

**Link time** –

**Post-build time** –

**Description** This callback function indicates that the signals/signal groups to be sent via a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

132 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_Com\_10010] Parameter Name** ComMainTxTimeBase **Parent Container** [ComMainFunctionTx](#page-130-1)

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Com\_10020] Parameter Name** ComPreparationNotification **Parent Container** [ComMainFunctionTx](#page-130-1)

**Type** EcucFunctionNameDef

**Configuration Parameters**

**SWS Item [ECUC\_Com\_10019] Parameter Name** ComMainTxPartitionRef **Parent Container** [ComMainFunctionTx](#page-130-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-132-0"></span>**10.2.7 ComMainFunctionRouteSignals**

**SWS Item [ECUC\_Com\_10013]**

**SWS Item [ECUC\_Com\_10016]**

**Type** EcucFloatParamDef

**Parameter Name** ComMainRouteSignalsTimeBase **Parent Container** [ComMainFunctionRouteSignals](#page-132-1)

**Parent Container** [ComConfig](#page-128-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** –

**Configuration Parameters**

**Container Name** ComMainFunctionRouteSignals

<span id="page-132-1"></span>Signals.

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Description** Reference to EcucPartition, where the according Com\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Each element of this container defines one instance of Com\_MainFunctionRoute

**Link time** –

**Post-build time** –

**Description** The period between successive calls to according instance of Com\_MainFunction

**Pre-compile time** X All Variants

module's internal timing handling is implementation specific.

Signals is scheduled according to the value configured here.

5

133 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

RouteSignals in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM

The COM module (generator) may rely on the fact that Com\_MainFunctionRoute

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

assigned to.

4

**Link time** –

**Post-build time** –

**Description** Reference to EcucPartition, where the according Com\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

134 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_10015]**

**Type** Reference to EcucPartition

**Parameter Name** ComMainRouteSignalsPartitionRef **Parent Container** [ComMainFunctionRouteSignals](#page-132-1)

assigned to.

**Value Configuration Class**

ONE\_EVERY\_N: EcucEnumerationLiteralDef

NEW\_IS\_WITHIN: EcucEnumerationLiteralDef NEW\_IS\_OUTSIDE: EcucEnumerationLiteralDef

ComFilterPeriod: EcucIntegerParamDef min = 2 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

Note: On sender side the container is used to specify the transmission mode

+literal

+literal

+literal

ComFilter: EcucParamConfContainerDef

ComFilterOffset: EcucIntegerParamDef min = 0 max = 4294967294 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComFilterMin: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComFilterAlgorithm: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 1

**Figure 10.4: ComFilter**

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

**Description** The range of values is specified in the [17] specification, chapter 2.2.2, Reception

<span id="page-134-1"></span>5

135 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+parameter

MASKED\_NEW\_DIFFERS\_MASKED\_OLD: EcucEnumerationLiteralDef

ComFilterMask: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ALWAYS: EcucEnumerationLiteralDef

ComFilterMax: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

**Parent Container** [ComGroupSignal,](#page-166-1) [ComGwDestinationDescription,](#page-181-2) [ComSignal](#page-150-2)

<span id="page-134-2"></span>Filters.

conditions.

Filtering.

+literal

+literal

+literal

upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComFilterX: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

NEVER: EcucEnumerationLiteralDef MASKED\_NEW\_EQUALS\_X: EcucEnumerationLiteralDef MASKED\_NEW\_DIFFERS\_X: EcucEnumerationLiteralDef

**SWS Item [ECUC\_Com\_00339]**

**SWS Item [ECUC\_Com\_00146] Parameter Name** ComFilterAlgorithm

**Container Name** ComFilter

**Parent Container** [ComFilter](#page-134-2)

<span id="page-134-0"></span>**10.2.8 ComFilter**

**Configuration Parameters**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

ALWAYS –

MASKED\_NEW\_DIFFERS\_X – MASKED\_NEW\_EQUALS\_X – NEVER – NEW\_IS\_OUTSIDE – NEW\_IS\_WITHIN –

ONE\_EVERY\_N –

**Post-build time** –

**Post-build time** –

**Post-build time** –

of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

5

136 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

MASKED\_NEW\_DIFFERS\_

MASKED\_OLD

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** –

**SWS Item [ECUC\_Com\_00317] Parameter Name** ComFilterMax **Parent Container** [ComFilter](#page-134-2)

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00235] Parameter Name** ComFilterMask **Parent Container** [ComFilter](#page-134-2)

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Post-build time** –

**Post-build time** –

<span id="page-136-0"></span>of Reception Filtering.

Range = 0..(ComFilterPeriod-1)

**Post-build time** –

5

137 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComFilterMin **Parent Container** [ComFilter](#page-134-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_Com\_00313] Parameter Name** ComFilterOffset **Parent Container** [ComFilter](#page-134-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00318]**

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This parameter defines the period of the ComFilterAlgorithm ONE\_EVERY\_N.

<span id="page-137-0"></span>dependency: ECUC\_Com\_00312

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComFilterX **Parent Container** [ComFilter](#page-134-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Com\_00147]**

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00312] Parameter Name** ComFilterPeriod **Parent Container** [ComFilter](#page-134-2)

**Type** EcucIntegerParamDef **Range** 2 .. 4294967295

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

**Post-build time** –

**Post-build time** –

138 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

of Reception Filtering.

ComIPduSignalGroupRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-138-0"></span>**10.2.9 ComIPdu**

ComConfig: EcucParamConfContainerDef

> ComIPduGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

**SWS Item [ECUC\_Com\_00340]**

**SWS Item [ECUC\_Com\_00387] Parameter Name** ComIPduCallout **Parent Container** [ComIPdu](#page-138-2)

**Type** EcucFunctionNameDef

**Container Name** ComIPdu **Parent Container** [ComConfig](#page-128-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+subContainer

ComIPduSignalRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+reference

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+reference

**Figure 10.5: ComIPdu**

**Description** Contains the configuration parameters of the AUTOSAR COM module's I-PDUs.

**Description** This parameter defines the existence and the name of a callout function for the

5

139 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the corresponding I-PDU.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-138-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-138-1"></span>corresponding I-PDU. If this parameter is omitted no I-PDU callout shall take place for

AUTOSAR CP R23-11

+destination

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines for I-PDUs with ComIPduType NORMAL: If the underlying IF-modul supports

and TX cancellation of ongoing requests.

**Link time** –

**Link time** –

**Description** The direction defines if this I-PDU, and therefore the contributing signals and signal

groups, shall be sent or received.

SEND –

**Post-build time** –

140 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ECUC\_Com\_00496

Defines for I-PDUs with ComIPduType TP: If the underlying TP-module supports RX

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: If configured to Sent also a ComTxIpdu container shall be included, see

VARIANT-POST-BUILD

dependency: This parameter shall not be set to true if ComCancellationSupport is set

<span id="page-139-1"></span>cancellation of transmit requests.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00493] Parameter Name** ComIPduDirection

**Type** EcucEnumerationParamDef

**Range** RECEIVE –

<span id="page-139-0"></span>to false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00709] Parameter Name** ComIPduCancellationSupport

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Com\_00175] Parameter Name** ComIPduHandleId

**Description** The numerical value used as the ID of this I-PDU. The ComIPduHandleId is required by

Callout and/or ComIPduTriggerTransmitCallout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

withAuto = true

**Description** For the definition of the two modes Immediate and Deferred.

the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_Trigger Transmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_Copy TxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions of I-PDUs, as well as the PduId passed to the Tx-I-PDU-callout configured with ComIPdu

DEFERRED signal indication / confirmations are deferred for

Confirmation

IMMEDIATE the signal indications / confirmations are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** If there is a trigger transmit callout defined for this I-PDU this parameter contains the

<span id="page-140-1"></span>5

141 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

name of the callout function.

<span id="page-140-0"></span>example to a cyclic task

performed in Com\_RxIndication/ Com\_Tx

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..1

**SWS Item [ECUC\_Com\_00765]**

**Parameter Name** ComIPduTriggerTransmitCallout

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00119] Parameter Name** ComIPduSignalProcessing

**Type** EcucEnumerationParamDef

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

TP sent or received via TP

<span id="page-141-0"></span>large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-141-1"></span>5

142 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines if this I-PDU is a normal I-PDU that can be sent unfragmented or if this is a

**Range** NORMAL sent or received via normal L-PDU

**Description** Reference to the I-PDU groups this I-PDU belongs to.

**Type** EcucFunctionNameDef

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-138-2)

**SWS Item [ECUC\_Com\_10012] Parameter Name** ComIPduMainFunctionRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00206] Parameter Name** ComIPduGroupRef

**Type** Reference to [ComIPduGroup](#page-148-1)

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00761] Parameter Name** ComIPduType **Parent Container** [ComIPdu](#page-138-2)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4 **Description** Reference to the Com\_MainFunctionRx/Com\_MainFunctionTx this I-PDU belongs to.

**Type** Choice reference to [ [ComMainFunctionRx,](#page-129-1) [ComMainFunctionTx](#page-130-1) ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** References to all signal groups contained in this I-Pdu

**Description** References to all signals contained in this I-PDU.

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00518] Parameter Name** ComIPduSignalRef

**Type** Reference to [ComSignal](#page-150-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00519] Parameter Name** ComIPduSignalGroupRef

**Type** Reference to [ComSignalGroup](#page-160-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

Mandatory, if multiple main functions of the relevant type are defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

143 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**SWS Item [ECUC\_Com\_10021]**

**Parent Container** [ComIPdu](#page-138-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

**Post-Build Variant Value** false

**SWS Item [ECUC\_Com\_00711] Parameter Name** ComPduIdRef **Parent Container** [ComIPdu](#page-138-2)

**Type** Reference to Pdu

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComMainFunctionRouteSignalsRef

activities.

**Type** Reference to [ComMainFunctionRouteSignals](#page-132-1)

<span id="page-143-1"></span>COM-Stack.

**Container Name Multiplicity Scope / Dependency**

[tion](#page-139-0) is configured to SEND.c*[\(SRS\\_BSW\\_00167\)](#page-18-19)*

**Description** Reference to ComMainFunctionRouteSignals which performs signal gateway related

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Post-build time** –

[ComTxIPdu](#page-145-3) 0..1 This container must be included if COM\_IPDU\_DIRECTION is

<span id="page-143-0"></span>**[SWS\_Com\_00497]** dA [ComTxIPdu](#page-145-3) container must be included if [ComIPduDirec-](#page-139-0)

144 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configured to SEND.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

ComTxMode: EcucParamConfContainerDef

Confirmation: EcucEnumerationLiteralDef

Transmit: EcucEnumerationLiteralDef

TriggerTransmit: EcucEnumerationLiteralDef

+literal

+literal

+literal

+parameter

+reference

+subContainer

+subContainer

ComMetaDataDefaultValue: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

ComMetaDataItemRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

MetaDataItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* requiresIndex = true

+destination

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComTxIPduUnusedAreasDefault: EcucIntegerParamDef

> ComMinimumDelayTime: EcucFloatParamDef

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxIPduClearUpdateBit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+parameter

+subContainer

+subContainer

+parameter

+parameter

ComMetaDataDefaultItem: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComIPduCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

**Figure 10.6: ComTxIPdu**

145 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

max = 255 min = 0

min = 0 max = 3600 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-145-0"></span>**10.2.10 ComTxIPdu**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_00496]**

**SWS Item [ECUC\_Com\_00181] Parameter Name** ComMinimumDelayTime

**Type** EcucFloatParamDef

**Description** This container contains additional transmission related configuration parameters of the

**Description** Defines the Minimum Delay Time (MDT) between successive transmissions of this

<span id="page-145-1"></span>I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are requested using the Com\_Trigger

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Confirmation The update-bits are cleared when the

Transmit The update-bits are cleared directly after the

TriggerTransmit The update-bits are cleared after the I-PDU was

<span id="page-145-2"></span>transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will be cleared with respect to the confirmation behaviour of SWS\_Com\_00305.

invocation of PduR\_ComTransmit.

fetched via Com\_TriggerTransmit.

**Description** Defines when the update-bits of signals or signal groups, contained in this I-PDU, will

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

146 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-145-3"></span>AUTOSAR COM module's I-PDUs.

Transmit API.

be cleared.

**Container Name** ComTxIPdu **Parent Container** [ComIPdu](#page-138-2)

**Parent Container** [ComTxIPdu](#page-145-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-145-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Range**

**SWS Item [ECUC\_Com\_00576] Parameter Name** ComTxIPduClearUpdateBit

**Type** EcucEnumerationParamDef

4

**Description** The AUTOSAR COM module fills not used areas of an I-PDU with this byte pattern.

**Post-build time** –

[ComMetaDataDefaultItem](#page-146-2) 0..\* Defines a default value for a meta data item. Used for sending

[ComTxModeFalse](#page-175-3) 0..1 The referenced transmission mode object that is used when the

[ComTxModeTrue](#page-175-2) 0..1 The referenced transmission mode object that is used when the

**Description** Defines a default value for a meta data item. Used for sending an I-PDU with meta data

<span id="page-146-2"></span>5

147 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

referenced global PDU.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-145-3)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-146-0"></span>**10.2.11 ComMetaDataDefaultItem**

**Parent Container** [ComTxIPdu](#page-145-3)

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_Com\_10022] Container Name** ComMetaDataDefaultItem

**SWS Item [ECUC\_Com\_00017]**

**Type** EcucIntegerParamDef

**Parameter Name** ComTxIPduUnusedAreasDefault

**Container Name Multiplicity Scope / Dependency**

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-146-1"></span>This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any init-values or update-bits were set.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

the referenced global PDU.

transmission mode None.

VARIANT-POST-BUILD

an I-PDU with meta data when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a MetaDataItem of

filtering state for this I-PDU evaluates to false. The default is

filtering state for this I-PDU evaluates to true.

when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a MetaDataItem of the

4

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_10024] Parameter Name** ComMetaDataItemRef **Parent Container** [ComMetaDataDefaultItem](#page-146-2)

**Type** Reference to MetaDataItem

**Value Configuration Class**

**SWS Item [ECUC\_Com\_10023] Parameter Name** ComMetaDataDefaultValue **Parent Container** [ComMetaDataDefaultItem](#page-146-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Default value for MetaDataItem of the global PDU.

**Description** Reference to a MetaDataItem of the global PDU.

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ComIPduGroupHandleId: EcucIntegerParamDef

ComIPduGroupGroupRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+destination

**Figure 10.7: ComIPduGroup**

148 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+reference

+parameter

<span id="page-148-0"></span>**10.2.12 ComIPduGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_00341] Container Name** ComIPduGroup **Parent Container** [ComConfig](#page-128-1)

**SWS Item [ECUC\_Com\_00184] Parameter Name** ComIPduGroupHandleId

**Parent Container** [ComIPduGroup](#page-148-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_00185] Parameter Name** ComIPduGroupGroupRef

**Type** Reference to [ComIPduGroup](#page-148-1)

**Parent Container** [ComIPduGroup](#page-148-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Description** Contains the configuration parameters of the AUTOSAR COM module's I-PDU groups.

**Description** The numerical value used as the ID of this I-PDU Group . The ComIPduGroupHandleId is required by the API calls to start and stop I-PDU Groups.

**Pre-compile time** X All Variants

omitted this I-PDU group does not belong to another I-PDU group.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

149 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Range: 0 .. (ComSupportedIPduGroups-1)

**Link time** –

**Post-build time** –

**Description** References to all I-PDU groups that includes this I-PDU group. If this reference is

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-148-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComSignalType: EcucEnumerationParamDef

> > ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

+parameter

+parameter

+parameter

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0

upperMultiplicity = 1 NOTIFY:

**Figure 10.8: ComSignal**

150 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+literal

+literal

ComSignalEndianness: EcucEnumerationParamDef

ComTransferProperty: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R23-11

BOOLEAN: EcucEnumerationLiteralDef

UINT16: EcucEnumerationLiteralDef

SINT8: EcucEnumerationLiteralDef

UINT8: EcucEnumerationLiteralDef

UINT32: EcucEnumerationLiteralDef

SUBSTITUTE: EcucEnumerationLiteralDef

SINT16: EcucEnumerationLiteralDef

SINT32: EcucEnumerationLiteralDef

+literal

+literal

+literal

UINT8\_DYN: EcucEnumerationLiteralDef

FLOAT64: EcucEnumerationLiteralDef

SINT64: EcucEnumerationLiteralDef

FLOAT32: EcucEnumerationLiteralDef

> NONE: EcucEnumerationLiteralDef

REPLACE: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

REPLACE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

UINT8\_N: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

UINT64: EcucEnumerationLiteralDef

BIG\_ENDIAN: EcucEnumerationLiteralDef

LITTLE\_ENDIAN: EcucEnumerationLiteralDef

OPAQUE: EcucEnumerationLiteralDef

TRIGGERED: EcucEnumerationLiteralDef

PENDING: EcucEnumerationLiteralDef

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

<span id="page-150-0"></span>**10.2.13 ComSignal**

**SWS Item [ECUC\_Com\_00344]**

**SWS Item [ECUC\_Com\_00259] Parameter Name** ComBitPosition **Parent Container** [ComSignal](#page-150-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

order

**Description** Contains the configuration parameters of the AUTOSAR COM module's signals.

**Description** Starting position within the I-PDU. This parameter refers to the position in the I-PDU

**Description** Size in bits, for integer signal types. For ComSignalType UINT8\_N and UINT8\_DYN the

151 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-150-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-150-1"></span>size shall be configured by ComSignalLength. For ComSignalTypes FLOAT32 and FLOAT64 the size is already defined by the signal type and therefore may be omitted.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-150-3"></span>and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte

**Container Name** ComSignal **Parent Container** [ComConfig](#page-128-1)

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComBitSize **Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Range** 0 .. 64 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00158]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_Com\_00314] Parameter Name** ComDataInvalidAction

**Type** EcucEnumerationParamDef

**Range** NOTIFY –

**Description** This parameter defines the action performed upon reception of an invalid signal.

**Post-build time** –

**Post-build time** –

**Description** Defines the length of the first deadline monitoring timeout period in seconds. This

<span id="page-151-0"></span>Relating to signal groups the action in case if one of the included signals is an invalid signal. If Replace is used the ComSignalInitValue will be used for the replacement.

REPLACE Literal for DataInvalidAction

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-151-1"></span>timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods is configured by ECUC\_Com\_00263.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

or Com\_SignalGroupIdType parameter respectively.

5

152 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**SWS Item [ECUC\_Com\_00165] Parameter Name** ComHandleId **Parent Container** [ComSignal](#page-150-2)

**Description** The numerical value used as the ID.

**SWS Item [ECUC\_Com\_00183] Parameter Name** ComFirstTimeout **Parent Container** [ComSignal](#page-150-2)

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

respective PDU but there will not be any update of the value through the users (e.g. RTE, SwCluC). Thus the Com implementation does not need to expect any API calls

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

NONE no replacement shall take place

REPLACE signals shall be replaced by their ComSignalInit Value

SUBSTITUTE signals shall be replaced by their ComTimeout SubstitutionValue

VARIANT-POST-BUILD

<span id="page-152-0"></span>VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines that the respective signal's initial value shall be put into the

**Post-build time** –

**Post-build time** –

monitoring timer.

**Description** This parameter defines the action performed upon expiration of the reception deadline

5

153 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

withAuto = true

for this signal (group).

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Range**

**SWS Item [ECUC\_Com\_00412] Parameter Name** ComRxDataTimeoutAction

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00811] Parameter Name** ComInitialValueOnly

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

VARIANT-POST-BUILD

<span id="page-153-1"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

string "" shall be interpreted as 0-sized dynamic signal.

**Post-build time** –

**Post-build time** –

<span id="page-153-0"></span>5

154 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the same as ComSignalLength.

**Description** Defines the endianness of the signal's network representation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: In case of UINT8\_N the length of ComSignalDataInvalidValue has to be

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 1

**SWS Item [ECUC\_Com\_00157] Parameter Name** ComSignalEndianness

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Type** EcucStringParamDef

**SWS Item [ECUC\_Com\_00391] Parameter Name** ComSignalDataInvalidValue

**Description** Defines the data invalid value of the signal.

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-154-0"></span>ComSignalLength with all bytes set to 0x00. In case of UINT8\_DYN the initial size shall

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

BIG\_ENDIAN – LITTLE\_ENDIAN –

OPAQUE –

**Description** Initial value for this signal. In case of UINT8\_N the default value is a string of length

string "" shall be interpreted as 0-sized dynamic signal.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-154-1"></span>5

155 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

dependency: In case of UINT8\_N the length of ComSignalInitValue has to be the same

**Range**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00437] Parameter Name** ComSignalLength **Parent Container** [ComSignal](#page-150-2)

as ComSignalLength.

**Value Configuration Class**

**Type** EcucStringParamDef

**SWS Item [ECUC\_Com\_00170] Parameter Name** ComSignalInitValue

be 0.

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4 **Description** Description: For ComSignalType UINT8\_N this parameter specifies the length n in

all other types this parameter shall be ignored.

LIN, 64 bytes for CAN FD and 254 for FlexRay.

**Post-build time** –

**Post-build time** –

**Description** The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned can

reserved appropriate storage in AUTOSAR COM.

BOOLEAN – FLOAT32 – FLOAT64 – SINT16 – SINT32 – SINT64 – SINT8 – UINT16 – UINT32 – UINT64 – UINT8 – UINT8\_DYN –

UINT8\_N –

**Post-build time** –

156 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00127] Parameter Name** ComSignalType **Parent Container** [ComSignal](#page-150-2)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in bytes. For

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-155-0"></span>be found by examining the value of this attribute. This type could also be used to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**SWS Item [ECUC\_Com\_00263]**

**Type** EcucFloatParamDef

**Description** Defines the length of the deadline monitoring timeout period in seconds. The period for

**Description** The signal substitution value will be used in case of a timeout and ComRxDataTimeout

ComSignalLength with all bytes set to 0x00. In case ofUINT8\_DYN the initial size shall be 0.

the AUTOSAR EcuC specification.

interpreted as 0-sized dynamic signal.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

157 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-156-0"></span>the first timeout period can be configured separately by ECUC\_Com\_00183.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-156-1"></span>Action is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

defined in the chapter Float Type in the AUTOSAR EcuC specification.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

the chapter Boolean Type in the AUTOSAR EcuC specification.

**Parameter Name** ComTimeout **Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Type** EcucStringParamDef

**SWS Item [ECUC\_Com\_10006]**

**Parameter Name** ComTimeoutSubstitutionValue

<span id="page-157-0"></span>4

**Description** Defines if a write access to this signal can trigger the transmission of the corresponding

corresponding I-PDU.

TRIGGERED\_ON\_CHANGE\_ WITHOUT\_REPETITION

TRIGGERED\_WITHOUT\_

REPETITION

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**SWS Item [ECUC\_Com\_00257] Parameter Name** ComUpdateBitPosition

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

for TP.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00232] Parameter Name** ComTransferProperty

**Type** EcucEnumerationParamDef

**Post-build time** X VARIANT-POST-BUILD

I-PDU. If the I-PDU is triggered, depends also on the transmission mode of the

PENDING A write access to this signal never triggers the

TRIGGERED Depending on the transmission mode, a write

TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a write

repetition.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-157-1"></span>update-bit. This setting must be consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then there is no

5

158 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

transmission of the corresponding I-PDU.

sent or initial value) in length or value.

of the corresponding I-PDU.

value) in length or value.

access to this signal can trigger the transmission

access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

4

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

[ComFilter](#page-134-2) 0..1 This container contains the configuration parameters of the

159 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-158-0"></span>(System Template) which this ComSignal (or ComGroupSignal) represents.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AUTOSAR COM module's Filters.

transmission mode conditions.

Note: On sender side the container is used to specify the

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComSignal](#page-150-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_Com\_00002]**

**Parameter Name** ComSystemTemplateSystemSignalRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

ComFirstTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComSystemTemplateSignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

TRIGGERED: EcucEnumerationLiteralDef

+parameter

+parameter

+subContainer

+parameter

+parameter

+literal

upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComUpdateBitPosition: EcucIntegerParamDef

+parameter

+parameter

+parameter

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTransferProperty: EcucEnumerationParamDef

+literal

+literal

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

**Figure 10.9: ComSignalGroup**

160 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+literal

ComHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

System Template

+literal +literal

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

Identifiable

PENDING: EcucEnumerationLiteralDef

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

REPLACE: EcucEnumerationLiteralDef

NONE: EcucEnumerationLiteralDef

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

REPLACE: EcucEnumerationLiteralDef

+literal

NOTIFY: EcucEnumerationLiteralDef

ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

ComSignalGroupArrayAccess: EcucBooleanParamDef lowerMultiplicity = 0

upperMultiplicity = 1 ComInitialValueOnly:

+parameter

+parameter

+literal

+literal

ComTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

<span id="page-160-0"></span>**10.2.14 ComSignalGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** [0 .. 3600]

**SWS Item [ECUC\_Com\_00183] Parameter Name** ComFirstTimeout **Parent Container** [ComSignalGroup](#page-160-2)

**Type** EcucFloatParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_00345] Container Name** ComSignalGroup **Parent Container** [ComConfig](#page-128-1)

**SWS Item [ECUC\_Com\_00314] Parameter Name** ComDataInvalidAction **Parent Container** [ComSignalGroup](#page-160-2)

**Type** EcucEnumerationParamDef

**Range** NOTIFY –

**Description** Contains the configuration parameters of the AUTOSAR COM module's signal groups.

**Description** This parameter defines the action performed upon reception of an invalid signal.

**Post-build time** –

**Post-build time** –

**Description** Defines the length of the first deadline monitoring timeout period in seconds. This

<span id="page-160-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

REPLACE Literal for DataInvalidAction

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods is configured by ECUC\_Com\_00263.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

161 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-160-1"></span>Relating to signal groups the action in case if one of the included signals is an invalid signal. If Replace is used the ComSignalInitValue will be used for the replacement.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

or Com\_SignalGroupIdType parameter respectively.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines that the respective signal's initial value shall be put into the

**Post-build time** –

**Post-build time** –

162 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

withAuto = true

for this signal (group).

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00811] Parameter Name** ComInitialValueOnly **Parent Container** [ComSignalGroup](#page-160-2)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Com\_00165] Parameter Name** ComHandleId **Parent Container** [ComSignalGroup](#page-160-2)

**Description** The numerical value used as the ID.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType

respective PDU but there will not be any update of the value through the users (e.g. RTE, SwCluC). Thus the Com implementation does not need to expect any API calls

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_Com\_00412] Parameter Name** ComRxDataTimeoutAction

**Type** EcucEnumerationParamDef

**Description** This parameter defines the action performed upon expiration of the reception deadline

**Post-build time** –

**Post-build time** –

**Description** Defines whether the uint8-array based access shall be used for this ComSignalGroup.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines the length of the deadline monitoring timeout period in seconds. The period for

5

163 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the first timeout period can be configured separately by ECUC\_Com\_00183.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

NONE no replacement shall take place

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

REPLACE signals shall be replaced by their ComSignalInit Value

SUBSTITUTE signals shall be replaced by their ComTimeout SubstitutionValue

VARIANT-POST-BUILD

<span id="page-162-1"></span>VARIANT-POST-BUILD

<span id="page-162-0"></span>monitoring timer.

**Parent Container** [ComSignalGroup](#page-160-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_10003] Parameter Name** ComSignalGroupArrayAccess

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Com\_00263]**

**Type** EcucFloatParamDef

**Parameter Name** ComTimeout **Parent Container** [ComSignalGroup](#page-160-2)

**Multiplicity** 0..1

**Parent Container** [ComSignalGroup](#page-160-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

4

**Description** Defines if a write access to this signal can trigger the transmission of the corresponding

corresponding I-PDU.

TRIGGERED\_ON\_CHANGE\_ WITHOUT\_REPETITION

TRIGGERED\_WITHOUT\_

REPETITION

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-163-0"></span>I-PDU. If the I-PDU is triggered, depends also on the transmission mode of the

PENDING A write access to this signal never triggers the

TRIGGERED Depending on the transmission mode, a write

TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a write

repetition.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

164 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

transmission of the corresponding I-PDU.

sent or initial value) in length or value.

of the corresponding I-PDU.

value) in length or value.

access to this signal can trigger the transmission

access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00232] Parameter Name** ComTransferProperty **Parent Container** [ComSignalGroup](#page-160-2)

**Type** EcucEnumerationParamDef

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00257] Parameter Name** ComUpdateBitPosition **Parent Container** [ComSignalGroup](#page-160-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00001]**

**Parent Container** [ComSignalGroup](#page-160-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** ComSystemTemplateSignalGroupRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

for TP.

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then there is no

update-bit. This setting must be consistently on sender and on receiver side.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

signals. I.e. signals that are included within a signal group.

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignalGroup

[ComGroupSignal](#page-166-1) 0..\* This container contains the configuration parameters of group

165 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-164-0"></span>(SystemTemplate) which this ComSignalGroup represents.

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

System Template

ComSignalType: EcucEnumerationParamDef

+parameter

+parameter

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+subContainer

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

Identifiable

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

**Figure 10.10: ComGroupSignal**

166 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComSignalEndianness: EcucEnumerationParamDef

ComTransferProperty: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

ComTimeoutSubstitutionValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

ComHandleId: EcucIntegerParamDef

+parameter

+parameter

ComSignalDataInvalidValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

AUTOSAR CP R23-11

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-166-0"></span>**10.2.15 ComGroupSignal**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComBitSize **Parent Container** [ComGroupSignal](#page-166-1)

**Multiplicity** 0..1

**Range** 0 .. 64 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00158]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_00520] Container Name** ComGroupSignal **Parent Container** [ComSignalGroup](#page-160-2)

**SWS Item [ECUC\_Com\_00259] Parameter Name** ComBitPosition **Parent Container** [ComGroupSignal](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

order

**Description** This container contains the configuration parameters of group signals. I.e. signals that

**Description** Starting position within the I-PDU. This parameter refers to the position in the I-PDU

**Description** Size in bits, for integer signal types. For ComSignalType UINT8\_N and UINT8\_DYN the

167 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

size shall be configured by ComSignalLength. For ComSignalTypes FLOAT32 and FLOAT64 the size is already defined by the signal type and therefore may be omitted.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-166-2"></span>and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte

<span id="page-166-1"></span>are included within a signal group.

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

or Com\_SignalGroupIdType parameter respectively.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

string "" shall be interpreted as 0-sized dynamic signal.

**Post-build time** –

**Post-build time** –

5

168 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-167-0"></span>withAuto = true

**Description** Defines the data invalid value of the signal.

**SWS Item [ECUC\_Com\_00165] Parameter Name** ComHandleId **Parent Container** [ComGroupSignal](#page-166-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_00391] Parameter Name** ComSignalDataInvalidValue

**Parent Container** [ComGroupSignal](#page-166-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucStringParamDef

**Description** The numerical value used as the ID.

4

the same as ComSignalLength.

**Description** Defines the endianness of the signal's network representation.

BIG\_ENDIAN – LITTLE\_ENDIAN –

OPAQUE –

**Description** Initial value for this signal. In case of UINT8\_N the default value is a string of length

string "" shall be interpreted as 0-sized dynamic signal.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

169 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

dependency: In case of UINT8\_N the length of ComSignalDataInvalidValue has to be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-168-0"></span>ComSignalLength with all bytes set to 0x00. In case of UINT8\_DYN the initial size shall

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00170] Parameter Name** ComSignalInitValue **Parent Container** [ComGroupSignal](#page-166-1)

be 0.

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00157] Parameter Name** ComSignalEndianness **Parent Container** [ComGroupSignal](#page-166-1)

**Type** EcucEnumerationParamDef

4

**Description** Description: For ComSignalType UINT8\_N this parameter specifies the length n in

all other types this parameter shall be ignored.

LIN, 64 bytes for CAN FD and 254 for FlexRay.

**Post-build time** –

**Post-build time** –

**Description** The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned can

reserved appropriate storage in AUTOSAR COM.

BOOLEAN – FLOAT32 – FLOAT64 – SINT16 – SINT32 – SINT64 – SINT8 – UINT16 – UINT32 – UINT64 –

UINT8 –

5

170 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

as ComSignalLength.

dependency: In case of UINT8\_N the length of ComSignalInitValue has to be the same

bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in bytes. For

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

be found by examining the value of this attribute. This type could also be used to

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_Com\_00127] Parameter Name** ComSignalType **Parent Container** [ComGroupSignal](#page-166-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00437] Parameter Name** ComSignalLength **Parent Container** [ComGroupSignal](#page-166-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-170-1"></span>VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Action is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

defined in the chapter Float Type in the AUTOSAR EcuC specification.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-170-0"></span>CHANGE transfer property of the signal group. If at least one group signal of a signal group has the "ComTransferProperty" configured all other group signals of that signal

**Description** Optionally defines whether this group signal shall contribute to the TRIGGERED\_ON\_

group shall have the attribute configured as well. 5

171 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the chapter Boolean Type in the AUTOSAR EcuC specification.

UINT8\_DYN – UINT8\_N –

**Post-build time** –

**Description** The signal substitution value will be used in case of a timeout and ComRxDataTimeout

ComSignalLength with all bytes set to 0x00. In case ofUINT8\_DYN the initial size shall be 0.

the AUTOSAR EcuC specification.

interpreted as 0-sized dynamic signal.

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_10006]**

**Parent Container** [ComGroupSignal](#page-166-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00560] Parameter Name** ComTransferProperty **Parent Container** [ComGroupSignal](#page-166-1)

**Value Configuration Class**

**Type** EcucStringParamDef

**Parameter Name** ComTimeoutSubstitutionValue

**Value Configuration Class**

not be considered in the evaluation of the signal

be considered in the evaluation of the signal

groups ComTransferProperty.

groups ComTransferProperty.

4

PENDING A change of the value of this group signal shall

TRIGGERED\_ON\_CHANGE A change of the value of this group signal shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

(System Template) which this ComSignal (or ComGroupSignal) represents.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AUTOSAR COM module's filters. Note: On sender side the container is used to specify the transmission mode conditions.

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

[ComFilter](#page-134-2) 0..1 This container contains the configuration parameters of the

172 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00002]**

**Parent Container** [ComGroupSignal](#page-166-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**Parameter Name** ComSystemTemplateSystemSignalRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Type** EcucEnumerationParamDef

ComTxModeRepetitionPeriod: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

ComTxMode: EcucParamConfContainerDef

ComTxIPdu: EcucParamConfContainerDef

ComTxModeNumberOfRepetitions: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 255 min = 0

+parameter

+subContainer

+subContainer

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxModeTimeOffset: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

upperMultiplicity = 1 lowerMultiplicity = 0

MIXED: EcucEnumerationLiteralDef

**Figure 10.11: ComTxMode**

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

**Description** The available transmission modes described in [18] shall be extended by the additional

5

173 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The transmission mode None shall not have any further sub-attributes in the ComTx

NONE: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-172-2"></span>transmission modes.

<span id="page-172-1"></span>mode None.

Mode object.

ComTxModeTimePeriod: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 3600 min = 0

+parameter

DIRECT: EcucEnumerationLiteralDef

<span id="page-172-0"></span>**10.2.16 ComTxMode**

**Configuration Parameters**

**Multiplicity** 1

PERIODIC: EcucEnumerationLiteralDef

**SWS Item [ECUC\_Com\_00351]**

**SWS Item [ECUC\_Com\_00137] Parameter Name** ComTxModeMode **Parent Container** [ComTxMode](#page-172-2)

**Type** EcucEnumerationParamDef

**Parent Container** [ComTxModeFalse,](#page-175-3) [ComTxModeTrue](#page-175-2)

**Container Name** ComTxMode

+literal

ComTxModeMode: EcucEnumerationParamDef

+parameter

+literal

4

NONE Literal for TxMode

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-173-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-173-1"></span>ModeNumberOfRepetitions is configured greater than or equal to 1 and ComTxMode Mode is configured to DIRECT or MIXED. In case of the mixed transmission mode only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

174 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

DIRECT – MIXED –

PERIODIC –

**Description** Defines the number of repetitions for the transmission mode DIRECT and the event driven part of transmission mode MIXED.

**Description** Defines the repetition period in seconds of the multiple transmissions in case ComTx

the event driven part is affected.

**Range**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComTxMode](#page-172-2)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComTxMode](#page-172-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**SWS Item [ECUC\_Com\_00282] Parameter Name** ComTxModeRepetitionPeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Com\_00281]**

**Type** EcucIntegerParamDef

**Parameter Name** ComTxModeNumberOfRepetitions

**Value Configuration Class**

<span id="page-174-0"></span>4

**Description** Defines the period in seconds between the start of the I-PDU by Com\_IpduGroupStart

and the first transmission request in case ComTxModeMode is configured to PERIODIC or MIXED. In case of the mixed transmission mode only the periodic part is

In case ComTxModeTimeOffset is omitted or configured to 0, the first periodic transmission shall be transmitted within the next invocation of Com\_MainFunctionTx.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-174-1"></span>ComTxModeMode is configured to PERIODIC or MIXED. In case of the mixed

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

175 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Description** Defines the repetition period in seconds of the periodic transmission requests in case

transmission mode only the periodic part is affected.

**Scope / Dependency** scope: local

**Parent Container** [ComTxMode](#page-172-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parent Container** [ComTxMode](#page-172-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00178] Parameter Name** ComTxModeTimePeriod

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Com\_00180] Parameter Name** ComTxModeTimeOffset

**Type** EcucFloatParamDef

affected.

<span id="page-175-0"></span>**10.2.17 ComTxModeTrue**

<span id="page-175-1"></span>**10.2.18 ComTxModeFalse**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Com\_00454] Container Name** ComTxModeFalse **Parent Container** [ComTxIPdu](#page-145-3)

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Com\_00455] Container Name** ComTxModeTrue **Parent Container** [ComTxIPdu](#page-145-3)

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

[ComTxMode](#page-172-2) 1 This container contains the configuration parameters of the

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

[ComTxMode](#page-172-2) 1 This container contains the configuration parameters of the

176 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-175-3"></span>transmission modes in the case the ComFilter evaluates to false.

<span id="page-175-2"></span>transmission modes in the case the ComFilter evaluates to true.

AUTOSAR COM module's transmission modes.

AUTOSAR COM module's transmission modes.

+subContainer

ComGwMapping: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwSource: EcucChoiceContainerDef

+choice

+subContainer

+reference

+parameter

<span id="page-176-1"></span>**Figure 10.12: ComGwMapping**

**Description** Each instance of this container defines one mapping of the integrated Signal Gateway. 5

177 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+parameter

+parameter

ComConfig: EcucParamConfContainerDef

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

ComGwSignalRef: EcucChoiceReferenceDef

+choice

ComGwSourceDescription: EcucParamConfContainerDef

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

upperMultiplicity = 1 lowerMultiplicity = 0

+destination

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalType: EcucEnumerationParamDef

+parameter

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-176-0"></span>**10.2.19 ComGwMapping**

**SWS Item [ECUC\_Com\_00544] Container Name** ComGwMapping **Parent Container** [ComConfig](#page-128-1)

+parameter

AUTOSAR CP R23-11

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

ComGwIPduRef: EcucReferenceDef

+reference

ComTransferProperty: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

ComGwDestinationDescription: EcucParamConfContainerDef

+choice

+reference

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

+subContainer

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+choice

ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

ComSignalEndianness: EcucEnumerationParamDef

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

routing destination either by reference to an already configured COM signal / group signal or by a destination description

signal either by reference to an already configured COM signal /

respectively with a reference to a ComSignal or a ComGroup

gateway source without the configuration of a complete COM signal. This allows adding / changing gateway relations post

<span id="page-177-3"></span>build without the configuration of new signals.

without the configuration of a complete COM signal. This allows adding / changing

gateway relations post build without the configuration of new signals.

group signal or by a source description container.

<span id="page-177-2"></span>reference to an already configured COM signal / group signal or by a source

4

[ComGwDestination](#page-181-3) 1..\* Each instance of this choice container allows to define one

**Description** This choice container allows the definition of the gateway source signal either by

[ComGwSignal](#page-184-1) 0..1 This container allows specifying a gateway source or destination

**Description** Description of a gateway source. This container allows defining a gateway source

178 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Signal. [ComGwSourceDescription](#page-177-3) 0..1 Description of a gateway source. This container allows defining a

description container.

**Container Name Multiplicity Scope / Dependency**

container. [ComGwSource](#page-177-2) 1 This choice container allows the definition of the gateway source

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

<span id="page-177-0"></span>**10.2.20 ComGwSource**

**Container Choices**

**SWS Item [ECUC\_Com\_00545] Choice Container Name** ComGwSource **Parent Container** [ComGwMapping](#page-176-1)

<span id="page-177-1"></span>**10.2.21 ComGwSourceDescription**

**Parent Container** [ComGwSource](#page-177-2)

**Configuration Parameters**

**SWS Item [ECUC\_Com\_00548] Container Name** ComGwSourceDescription

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Com\_00259] Parameter Name** ComBitPosition

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComBitSize

**Multiplicity** 0..1

**Range** 0 .. 64 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Range**

**SWS Item [ECUC\_Com\_00157] Parameter Name** ComSignalEndianness **Parent Container** [ComGwSourceDescription](#page-177-3)

**Type** EcucEnumerationParamDef

**Description** Defines the endianness of the signal's network representation.

BIG\_ENDIAN – LITTLE\_ENDIAN –

OPAQUE –

5

179 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00158]**

**Type** EcucIntegerParamDef

**Parent Container** [ComGwSourceDescription](#page-177-3)

**Value Configuration Class**

**Parent Container** [ComGwSourceDescription](#page-177-3)

order

**Description** Starting position within the I-PDU. This parameter refers to the position in the I-PDU

**Description** Size in bits, for integer signal types. For ComSignalType UINT8\_N and UINT8\_DYN the

and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

size shall be configured by ComSignalLength. For ComSignalTypes FLOAT32 and FLOAT64 the size is already defined by the signal type and therefore may be omitted.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Description: For ComSignalType UINT8\_N this parameter specifies the length n in

all other types this parameter shall be ignored.

LIN, 64 bytes for CAN FD and 254 for FlexRay.

**Post-build time** –

**Post-build time** –

**Description** The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned can

reserved appropriate storage in AUTOSAR COM.

BOOLEAN – FLOAT32 – FLOAT64 – SINT16 – SINT32 – SINT64 – SINT8 – UINT16 – UINT32 – UINT64 –

UINT8 –

5

180 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_Com\_00127] Parameter Name** ComSignalType

**Parent Container** [ComGwSourceDescription](#page-177-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_00437] Parameter Name** ComSignalLength

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [ComGwSourceDescription](#page-177-3)

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in bytes. For

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

be found by examining the value of this attribute. This type could also be used to

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

update-bit. This setting must be consistently on sender and on receiver side.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295

UINT8\_DYN – UINT8\_N –

**Post-build time** –

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then there is no

**Description** Reference to an I-PDU of a Signal Gateway source or destination description.

181 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**SWS Item [ECUC\_Com\_00550] Parameter Name** ComGwIPduRef

**Parent Container** [ComGwSourceDescription](#page-177-3)

**Type** Reference to [ComIPdu](#page-138-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00257] Parameter Name** ComUpdateBitPosition **Parent Container** [ComGwSourceDescription](#page-177-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

for TP.

**Value Configuration Class**

<span id="page-181-0"></span>**10.2.22 ComGwDestination**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Container Choices**

**SWS Item [ECUC\_Com\_00546] Choice Container Name** ComGwDestination **Parent Container** [ComGwMapping](#page-176-1)

<span id="page-181-1"></span>**10.2.23 ComGwDestinationDescription**

**SWS Item [ECUC\_Com\_00549]**

**Parent Container** [ComGwDestination](#page-181-3)

**SWS Item [ECUC\_Com\_00259] Parameter Name** ComBitPosition

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [ComGwDestinationDescription](#page-181-2)

order

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Container Name** ComGwDestinationDescription

**Description** Each instance of this choice container allows to define one routing destination either by

[ComGwDestinationDescription](#page-181-2) 0..1 Description of a gateway destination. This container allows

**Description** Description of a gateway destination. This container allows defining a gateway

**Description** Starting position within the I-PDU. This parameter refers to the position in the I-PDU

5

182 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComGwSignal](#page-184-1) 0..1 This container allows specifying a gateway source or destination

<span id="page-181-2"></span>Signal.

description container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-181-3"></span>reference to an already configured COM signal / group signal or by a destination

defining a gateway destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

respectively with a reference to a ComSignal or a ComGroup

destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**Description** Defines the endianness of the signal's network representation.

BIG\_ENDIAN – LITTLE\_ENDIAN –

OPAQUE –

**Description** Initial value for this signal. In case of UINT8\_N the default value is a string of length

string "" shall be interpreted as 0-sized dynamic signal.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

183 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

dependency: In case of UINT8\_N the length of ComSignalInitValue has to be the same

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ComSignalLength with all bytes set to 0x00. In case of UINT8\_DYN the initial size shall

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

as ComSignalLength.

**Value Configuration Class**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Com\_00170] Parameter Name** ComSignalInitValue

**Parent Container** [ComGwDestinationDescription](#page-181-2)

be 0.

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Com\_00157] Parameter Name** ComSignalEndianness **Parent Container** [ComGwDestinationDescription](#page-181-2)

**Type** EcucEnumerationParamDef

transmission of the corresponding I-PDU.

sent or initial value) in length or value.

of the corresponding I-PDU.

value) in length or value.

access to this signal can trigger the transmission

access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

**SWS Item [ECUC\_Com\_00232] Parameter Name** ComTransferProperty

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Com\_00257] Parameter Name** ComUpdateBitPosition

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [ComGwDestinationDescription](#page-181-2)

for TP.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parent Container** [ComGwDestinationDescription](#page-181-2)

**Type** EcucEnumerationParamDef

**Description** Defines if a write access to this signal can trigger the transmission of the corresponding

corresponding I-PDU.

TRIGGERED\_ON\_CHANGE\_ WITHOUT\_REPETITION

TRIGGERED\_WITHOUT\_

REPETITION

I-PDU. If the I-PDU is triggered, depends also on the transmission mode of the

PENDING A write access to this signal never triggers the

TRIGGERED Depending on the transmission mode, a write

TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a write

repetition.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

update-bit. This setting must be consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then there is no

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

184 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

4

**Description** Reference to an I-PDU of a Signal Gateway source or destination description.

[ComFilter](#page-134-2) 0..1 This container contains the configuration parameters of the

**Description** This container allows specifying a gateway source or destination respectively with a reference to a ComSignal or a ComGroupSignal.

**Description** Reference to an object of a gateway relation. Either to a ComSignal or a ComGroup

5

185 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Link time** X VARIANT-LINK-TIME

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

**Included Containers**

<span id="page-184-0"></span>**10.2.24 ComGwSignal**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**SWS Item [ECUC\_Com\_00550] Parameter Name** ComGwIPduRef

**Type** Reference to [ComIPdu](#page-138-2)

**SWS Item [ECUC\_Com\_00551] Container Name** ComGwSignal

**SWS Item [ECUC\_Com\_00547] Parameter Name** ComGwSignalRef **Parent Container** [ComGwSignal](#page-184-1)

**Parent Container** [ComGwDestination,](#page-181-3) [ComGwSource](#page-177-2)

Signal.

**Type** Choice reference to [ [ComGroupSignal,](#page-166-1) [ComSignal](#page-150-2) ]

**Parent Container** [ComGwDestinationDescription](#page-181-2)

**Container Name Multiplicity Scope / Dependency**

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

AUTOSAR COM module's Filters.

<span id="page-184-1"></span>transmission mode conditions.

Note: On sender side the container is used to specify the

4

<span id="page-185-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Contains the configuration parameters of the Com user modules. **Tags:** atp.Status=draft

**Link time** –

<span id="page-185-4"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Scope / Dependency**

**No Included Containers**

<span id="page-185-0"></span>**10.2.25 ComUserModule**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-185-1"></span>**10.2.26 ComUserUriDefSet**

**Included EcucDestinationUriDefs**

**SWS Item [ECUC\_Com\_10039] EcucDestinationUriDefSet Name** ComUserUriDefSet

**Name Description**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Com\_10031] Container Name** ComUserModule **Parent Container** [ComConfig](#page-128-1)

**SWS Item [ECUC\_Com\_10029] Parameter Name** ComUserModuleCnfRef **Parent Container** [ComUserModule](#page-185-2)

**Description** Reference to the Com user module configuration.

**Type** Reference to destinationUri [ComUserUriDefSet/](#page-185-3)[ComUser](#page-186-1)

**Description** Defines the set of DestinationUriDefs for the Com module.

<span id="page-185-3"></span>settings.

[ComUser](#page-186-1) Defines the configuration container content of the Com user modules relevant

186 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Com\_10040]**

**Destination Uri Definition Set** [ComUserUriDefSet](#page-185-3)

**destinationUriNestingContract** vertexOfTargetContainer

**Description** Defines the configuration container content of the Com user modules relevant

[ComUserModuleCnf](#page-186-2) 0..1 Contains the configuration parameters of the Com user module.

<span id="page-186-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-186-1"></span>settings.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** RteComUser, SwCluCComProxyBaseSocket

**Description** Contains the configuration parameters of the Com user module.

configured callbacks.

**Link time** –

**Post-build time** –

**Description** Defines the header file where the Com user provides the function declarations for

**Link time** –

**Post-build time** –

187 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**EcucDestinationUriDef Name** ComUser

<span id="page-186-0"></span>**10.2.27 ComUserModuleCnf**

**Destination Uri Definition** [ComUser](#page-186-1)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_10030] Container Name** ComUserModuleCnf

**SWS Item [ECUC\_Com\_10032] Parameter Name** ComUserHeaderInclude **Parent Container** [ComUserModuleCnf](#page-186-2)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Containers**

user module. Please note that it is valid to define ComUser

Com user module. Please note that it is valid to define ComUser

Signal without any callback function.

<span id="page-187-1"></span>note that it is valid to define ComUserSignal without any callback function.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-187-2"></span>This ID identifies signals and signal groups in the COM callbacks using ComUserCbk

SignalGroup without any callback function.

**Included Containers**

<span id="page-187-0"></span>**10.2.28 ComUserSignal**

**Post-Build Variant Multiplicity** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_10035] Parameter Name** ComUserCallbackRef **Parent Container** [ComUserSignal](#page-187-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_10028] Container Name** ComUserSignal **Parent Container** [ComUserModuleCnf](#page-186-2)

**SWS Item [ECUC\_Com\_10033] Parameter Name** ComUserCbkHandleId **Parent Container** [ComUserSignal](#page-187-1)

**Container Name Multiplicity Scope / Dependency**

[ComUserCallback](#page-190-1) 0..\* This container defines a Com callback function for signals and

[ComUserSignal](#page-187-1) 0..\* Contains the configuration parameters of a signal inside a Com

[ComUserSignalGroup](#page-188-1) 0..\* Contains the configuration parameters of a signal group inside a

**Description** Contains the configuration parameters of a signal inside a Com user module. Please

**Link time** –

**Description** The numerical value used as the Com user callback handle Id.

HandleId parameter respectively.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

188 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

signal groups.

4

**Link time** –

**Post-build time** –

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

**Link time** –

**Link time** –

**Description** Contains the configuration parameters of a signal group inside a Com user module.

189 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

<span id="page-188-2"></span>(System Template) which this ComUserSignal (or ComUserGroupSignal) represents.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-188-1"></span>Please note that it is valid to define ComUserSignalGroup without any callback function.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Reference(s) to all callback(s) of this signal or signal group.

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_10025]**

**Parent Container** [ComUserSignal](#page-187-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-188-0"></span>**10.2.29 ComUserSignalGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Com\_10027] Container Name** ComUserSignalGroup **Parent Container** [ComUserModuleCnf](#page-186-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** ComUserSystemTemplateSystemSignalRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to [ComUserCallback](#page-190-1)

This ID identifies signals and signal groups in the COM callbacks using ComUserCbk

**SWS Item [ECUC\_Com\_10033] Parameter Name** ComUserCbkHandleId **Parent Container** [ComUserSignalGroup](#page-188-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_Com\_10026]**

**Parent Container** [ComUserSignalGroup](#page-188-1)

**Parameter Name** ComUserSystemTemplateSignalGroupRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Com\_10035] Parameter Name** ComUserCallbackRef **Parent Container** [ComUserSignalGroup](#page-188-1)

**Type** Reference to [ComUserCallback](#page-190-1)

**Description** The numerical value used as the Com user callback handle Id.

HandleId parameter respectively.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignalGroup

<span id="page-189-0"></span>5

190 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

(SystemTemplate) which this ComUserSignalGroup represents.

**Description** Reference(s) to all callback(s) of this signal or signal group.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

4

**Link time** –

**Description** This container defines a Com callback function for signals and signal groups.

<span id="page-190-2"></span>**Post-build time** –

**Post-build time** –

**Post-build time** –

5

191 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Com\_10038] Container Name** ComUserCallback **Parent Container** [ComUserModuleCnf](#page-186-2)

**SWS Item [ECUC\_Com\_10036] Parameter Name** ComUserCallbackName **Parent Container** [ComUserCallback](#page-190-1)

**Type** EcucFunctionNameDef

**Description** The name of the callback function to be called.

<span id="page-190-0"></span>**10.2.30 ComUserCallback**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**SWS Item [ECUC\_Com\_10034] Parameter Name** ComUserCallbackType **Parent Container** [ComUserCallback](#page-190-1)

**Description** The type of the Com callback

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-190-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

immediately after the message has been stored in the receiving message object. This type of callback represents a ComNotification.

reception of an invalid signal or signal group respectively. This type of callback represents a

immediately after a message reception error has been detected by the deadline monitoring mechanism. This type of callback represents a

immediately after successful transmission of the I-PDU containing the message. This type of callback represents a ComNotification.

the transmission is not possible because the corresponding I-PDU group is stopped. This type of callback represents a ComErrorNotification.

immediately after a message transmission error has been detected by the deadline monitoring mechanism. This type of callback represents a

4

**Range**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-191-0"></span>**10.3 Configuration Rules**

• shortName of a [ComSignal](#page-150-2)

• shortName of a [ComIPdu](#page-138-2)

• shortName of a [ComSignalGroup](#page-160-2)

• shortName of a [ComGroupSignal](#page-166-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-191-1"></span>**10.3.1 General Rules**

same value:

COM\_RX\_ACK Com\_CbkRxAck callback which is called

COM\_RX\_INV Com\_CbkInv callback which is called after

COM\_RX\_TOUT Com\_CbkRxTOut callback which is called

COM\_TX\_ACK Com\_CbkTxAck callback which is called

COM\_TX\_ERR Com\_CbkTxErr callback which is called in case

COM\_TX\_TOUT Com\_CbkTxTOut callback which is called

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Post-build time** –

**Post-build time** –

<span id="page-191-2"></span>**[SWS\_Com\_00401]** dIt is illegal for any two of the following parameters to have the

192 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComInvalidNotification.

ComTimeoutNotification.

ComTimeoutNotification.

• shortName of a [ComIPduGroup](#page-148-1)

• Com\_<shortName of a [ComSignal](#page-150-2)>

• Com\_<shortName of a [ComIPdu](#page-138-2)>

lated according to C's identifier rules:

• shortName of a [ComSignal](#page-150-2)

• shortName of a [ComIPdu](#page-138-2)

• [ComUserCallbackName](#page-190-2)

<span id="page-192-0"></span>**10.3.2 Signal Configuration**

each other.c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

in case receiving an I-PDU partially.

• shortName of a [ComSignalGroup](#page-160-2)

• shortName of a [ComGroupSignal](#page-166-1)

• shortName of a [ComIPduGroup](#page-148-1)

• Com\_<shortName of a [ComSignalGroup](#page-160-2)>

• Com\_<shortName of a [ComGroupSignal](#page-166-1)>

• Com\_<shortName of a [ComIPduGroup](#page-148-1)>

<span id="page-192-3"></span>**[SWS\_Com\_00732]** dIt is illegal for any of the [ComUserCallbackName](#page-190-2) parameters in all [ComUserCallback](#page-190-1) containers to have the same value as any of the following

<span id="page-192-2"></span>**[SWS\_Com\_00402]** dIt is illegal for any of the following parameters not to be formu-

More than one signal can be packed into an I-PDU as long as the following packing

<span id="page-192-1"></span>**[SWS\_Com\_00102]** d[ComSignal](#page-150-2) / [ComGroupSignal](#page-166-1) are not allowed to overlap

It is explicitly allowed that a [ComSignal](#page-150-2) / [ComGroupSignal](#page-166-1) may have the size 0, see

A signal of size 0 never overlaps other signals. Therefore, it can be configured to an arbitrary position within the I-PDU. The position of a zero sized signal is only relevant

193 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

rules are fulfilled:

[ComBitSize](#page-150-1).

five parameters

<span id="page-193-2"></span>**[SWS\_Com\_00105]** d[ComSignal](#page-150-2) / [ComGroupSignal](#page-166-1) of [ComSignalType](#page-155-0) UINT8\_N and UINT8\_DYN shall be byte aligned ([ComBitPosition](#page-150-3) is a multiple of 8).c*[\(SRS\\_-](#page-21-11)*

<span id="page-193-4"></span>**[SWS\_Com\_00443]** dA [ComSignal](#page-150-2) / [ComGroupSignal](#page-166-1) of type uint8[n] shall always be mapped to an n-bytes sized [ComSignal](#page-150-2) / [ComGroupSignal](#page-166-1).c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

<span id="page-193-5"></span>**[SWS\_Com\_00553]** dA [ComSignal](#page-150-2) / [ComGroupSignal](#page-166-1) of type uint8[n] shall be con-

<span id="page-193-9"></span>**[SWS\_Com\_00754]** dA dynamic length I-PDU shall contain at most one dynamic

<span id="page-193-10"></span>**[SWS\_Com\_00755]** dThe dynamic length signal shall be placed last in a dynamic

<span id="page-193-11"></span>**[SWS\_Com\_00756]** dThe [ComSignalLength](#page-154-1) parameter shall be configured to the maximum size / length for dynamic length signals.c*[\(SRS\\_Com\\_02091,](#page-22-13) [SRS\\_Com\\_-](#page-22-14)*

<span id="page-193-1"></span>**[SWS\_Com\_00310]** dFor I-PDUs with transmission mode DIRECT or MIXED with [ComTxModeNumberOfRepetitions](#page-173-0) greater or equal 1 no update-bit ([ComUp](#page-157-1)[dateBitPosition](#page-157-1)) shall be configured.c*[\(SRS\\_Com\\_02067,](#page-21-11) [SRS\\_Com\\_02030\)](#page-19-0)*

<span id="page-193-6"></span>**[SWS\_Com\_00785]** dThe [ComBitSize](#page-150-1) of a (group) signal shall not extend past the

For example, the [ComBitSize](#page-150-1) of a signal with [ComSignalType](#page-155-0) UINT8 shall not ex-

<span id="page-193-7"></span>**[SWS\_Com\_00790]** dThe configured string of [ComSignalInitValue](#page-154-0) / [ComSignal-](#page-153-1)[DataInvalidValue](#page-153-1) shall be interpreted according to the definitions of [\[17\]](#page-13-18) for the

<span id="page-193-8"></span>**[SWS\_Com\_00859]** dIn case a [ComSignalDataInvalidValue](#page-153-1) is configured for a [ComSignal](#page-150-2) that is included in a [ComIPdu](#page-138-2) with [ComIPduDirection](#page-139-0) RECEIVE, the [ComDataInvalidAction](#page-151-0) shall also be configured for this [ComSignal](#page-150-2).c*[\(SRS\\_-](#page-21-8)*

<span id="page-193-3"></span>**[SWS\_Com\_00365]** dIt shall not be allowed to configure signal groups for routing with data type differences between receive and transmit signal group. A sub-setting of signal groups (as defined in [\[SWS\\_Com\\_00735\]](#page-68-5)) shall be supported.c*[\(SRS\\_Com\\_-](#page-21-11)*

How the signals of signal groups are placed within an I-PDU is not restricted. It is allowed to define interlaced signal groups, or to place other signals within the holes of

194 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

figured to have OPAQUE endianness.c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

length signal.c*[\(SRS\\_Com\\_02091,](#page-22-13) [SRS\\_Com\\_02092\)](#page-22-11)*

length I-PDU.c*[\(SRS\\_Com\\_02091,](#page-22-13) [SRS\\_Com\\_02093\)](#page-22-7)*

size of its configured [ComSignalType](#page-155-0).c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

boolean and all numerical types.c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

*[Com\\_02079,](#page-21-8) [SRS\\_Com\\_02087\)](#page-21-9)*

<span id="page-193-0"></span>**10.3.3 Signal Group Configuration**

*[Com\\_02067\)](#page-21-11)*

*[02097\)](#page-22-14)*

ceed 8 bits.

*[02067\)](#page-21-11)*

a signal group.

<span id="page-194-8"></span>**[SWS\_Com\_00860]** dIn case a [ComSignalDataInvalidValue](#page-167-0) is configured for at least one [ComGroupSignal](#page-166-1) of a [ComSignalGroup](#page-160-2) that is included in a [ComIPdu](#page-138-2) with [ComIPduDirection](#page-139-0) RECEIVE, the [ComDataInvalidAction](#page-160-1) shall also be

<span id="page-194-6"></span>**[SWS\_Com\_00465]** dEvery [ComTxModeTrue](#page-175-2) or [ComTxModeFalse](#page-175-3) that is a potential result of the configured / calculated TMS must be configured. Within the [ComTxIPdu](#page-145-3), at least one of the containers [ComTxModeTrue](#page-175-2) or [ComTxModeFalse](#page-175-3) has to be in-

<span id="page-194-5"></span>**[SWS\_Com\_00384]** dThe [ComBitSize](#page-150-1) of a received and to be routed [ComSignal](#page-150-2)

<span id="page-194-9"></span>**[SWS\_Com\_00598]** dA signal or signal group contained in an I-PDU with [ComIPdu-](#page-141-0)[Type](#page-141-0) configured as TP shall not be configured as source or destination within the

Additionally to reception deadline monitoring of a [ComSignal](#page-150-2), to be routed by the Signal Gateway, it is possible to configure update-bits via [ComUpdateBitPosition](#page-157-1), for the transmit signal. In this case, the receiving node can detect if the sender has really updated the signal or it is just repeated by the Signal Gateway. If this is necessary

<span id="page-194-7"></span>**[SWS\_Com\_00535]** dFor the [ComFilterAlgorithm](#page-134-1) ONE\_EVERY\_N, the [ComFil](#page-136-0)[terOffset](#page-136-0) shall be configured to a value lesser than [ComFilterPeriod](#page-137-0).c*[\(SRS\\_-](#page-21-11)*

<span id="page-194-4"></span>**[SWS\_Com\_00373]** dThe post-build time configuration part (post-compile and postlink time) can only be updated when it is not in use.c*[\(SRS\\_Com\\_02067,](#page-21-11) [SRS\\_GTW\\_-](#page-22-10)*

195 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComGwMapping](#page-176-1) configuration container.c*[\(SRS\\_GTW\\_06055\)](#page-22-9)*

configured for this [ComSignalGroup](#page-160-2).c*[\(SRS\\_Com\\_02079,](#page-21-8) [SRS\\_Com\\_02087\)](#page-21-9)*

<span id="page-194-0"></span>**10.3.4 Transmission Mode Configuration**

<span id="page-194-1"></span>**10.3.5 Signal Gateway Configuration**

shall not differ.c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

cluded.c*[\(SRS\\_Com\\_02067\)](#page-21-11)*

depends on the use-case.

*[Com\\_02067\)](#page-21-11)*

*[06002\)](#page-22-10)*

<span id="page-194-2"></span>**10.3.6 Filter Configuration**

<span id="page-194-3"></span>**10.3.7 Post Build Configuration**

<span id="page-195-0"></span>**10.3.8 Dynamic Length I-PDU Configuration**

<span id="page-195-1"></span>**10.3.9 Meta Data Configuration**

<span id="page-195-2"></span>**10.3.10 I-PDU Group Configuration**

<span id="page-195-3"></span>**10.3.11 Configuration of Com Users**

the same [ComIPduDirection](#page-139-0).c*[\(SRS\\_Com\\_00218\)](#page-19-1)*

Reference) to generically link Com to its users in the model.

and signal group callbacks (compare to chapter [8.4\)](#page-101-0) it provides.

cluding its sub-containers) as part of its configuration.

part of the Com modules configuration values.

PDU.c*()*

[rection](#page-139-0).

Since the FlexRay Interface only supports even values for the I-PDU length, it is not recommended to configure dynamic length I-PDU to be sent via FrIf. Instead, the FlexRay TP module should be used to transport dynamic length I-PDUs via FlexRay.

**[SWS\_Com\_00891]** dThe number of [ComMetaDataDefaultItem](#page-146-2) containers of a [ComTxIPdu](#page-145-3) shall match the globally configured number of MetaDataItems of this I-

<span id="page-195-4"></span>**[SWS\_Com\_00871]** dAll I-PDUs that are contained within one I-PDU group shall have

Since the nesting of I-PDU groups is only conceptual (see Chapter [7.3.5.1\)](#page-42-1), the above requirements restricts also all nested I-PDU groups to have the same [ComIPduDi-](#page-139-0)

To support Com's most prominent users, the RTE and the SwCluC Com Proxy but also additional users, not known yet, Com uses Uri References (see [\[18\]](#page-14-1), section Uri

To ensure, that a Com user's configuration is compatible to the Com and vice versa, the required parameters and containers are defined by the [ComUserUriDefSet](#page-185-3).

For a Com user this means, that it must have a [ComUserModuleCnf](#page-186-2) container (in-

Each Com user gets registered once with a [ComUserModuleCnfRef](#page-185-4) reference being

The [ComUserModuleCnf](#page-186-2) container holds the configuration of the signals and signal groups, which are produced- and consumed by the Com user as well as the signal-

Those signal and signal group callbacks are generic for each Com user and the signal / signal group for which the notification applies gets differentiated by the Com user

196 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

callback handle Id value defined by the parameter [ComUserCbkHandleId](#page-187-2).

With this means each user can be notified on a set of signal and signal groups with user specific handle id values. Those handle id values can be directly used to index Com user specific data structures in its implementation when the notification occurs.

Please note that for the RX case the Com module can notify multiple Com users for

The matching between [ComUserSignal](#page-187-1) / [ComUserSignalGroup](#page-188-1) containers and the related [ComSignal](#page-150-2) / [ComSignalGroup](#page-160-2) containers is done indirectly via the matching

[ComUserSystemTemplateSystemSignalRef](#page-188-2) <-> [ComSystemTemplateSystemSig-](#page-158-0)

This way of configuration avoids circular dependencies between a Com configuration and a Com user configuration. Both sides can independently derive their configurations

Please note that RTE already uses a similar approach based on [ComSystemTem](#page-158-0)[plateSystemSignalRef](#page-158-0) / [ComSystemTemplateSignalGroupRef](#page-164-0) to identify the according [ComSignal](#page-150-2) / [ComSignalGroup](#page-160-2) container for dataElements implementing

A Com user may span over one or multiple ECUC partitions. How this is achieved by the Com user is implementation specific. There are two different architecture patterns, which the Com user can implement. It is Com user dependent, which one is suited

Even if the concept of Com user provides a lot of flexibility to support access by multiple

In general, multiple writers can cause race conditions if the writers are not coordinated. In addition, the required sequence of [Com\\_SendSignal](#page-85-5) (of group signals) and [Com\\_-](#page-88-7) [SendSignalGroup](#page-88-7) calls cause the risk of data inconsistency in case of preemption

Since such a coordination is hardly to achieve in different Software Clusters, the fol-

<span id="page-196-0"></span>**[SWS\_Com\_00892] DRAFT** dSent signals or signal groups shall be owned by a single Software Cluster only and consequently either by Com users of RTE, or SwCluC, or

Nevertheless, reading a signal or signal group by several Com Users in the same or

197 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

users including their notifications some limitations need to be considered.

[ComUserSystemTemplateSignalGroupRef](#page-189-0) <-> [ComSystemTemplateSignal-](#page-164-0)

the same signal or signal group.

pointing to the identical ISignalToIPduMapping.

via upstream template information.

better to the Com user's requirements.

inter ECU communication.

by multiple writers

lowing restriction apply:

one CDD.c*[\(SRS\\_Com\\_02114\)](#page-22-12)*

different Software Clusters is possible.

pair of:

[nalRef](#page-158-0)

[GroupRef](#page-164-0)

<span id="page-197-0"></span>**10.3.11.1 ECUC Partition Specific Com User**

"callback function -> partition" lookup table.

<span id="page-197-1"></span>**10.3.11.2 ECUC Partition Unspecific Com User**

that gets called in the context of multiple partitions.

**Com instances**

**Com instances**

**Figure 10.13: Partition specific Com users and their interaction with partition specific**

In this architecture pattern, the Com user module provides dedicated instances for every configured partition, on which Com API or Callback invocation shall take place. As precondition, the Com must provide multiple main functions, that are bound to the relevant partitions. The Com user's callbacks get called in the context of only one partition. Identification of the current partition context hence can be done with a simple

**Figure 10.14: A partition unspecific Com user and its interaction with partition specific**

In this architecture pattern, the com user is partition unspecific and needs to provide a reentrant implementation of its callbacks for different signals and signal groups on different ECUC partitions. The Com user needs to provide one common set of callbacks,

198 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-198-0"></span>**10.3.11.3 Relation to SwCluC Com Proxy**

This requires the following preconditions to be fulfilled:

and signal group callbacks.

system design

A Com user has one or several SwCluCComBaseSockets [\[8\]](#page-13-9). A Base Socket is required for each partition, in which the Com user either requires access to the Com APIs for [ComSignal](#page-150-2) / [ComSignalGroup](#page-160-2) transmission / reception or provides signal-

A Base Socket binds the Com callbacks- and a set of Com signals / Com signal groups of the Com in the Host Software Cluster to a EcucPartition. This means, that the Com in the Host Software Cluster invokes the callbacks in the context of this EcucPartition

• The Com IPdus that contain the Com signals / Com signal groups of a Base Socket shall be assigned to a Com main function on the same EcucPartition as configured for the Base Socket. Details on the EcucPartition mapping in Com is

• The system shall provide the required ECUC partitions in the Application and the Host Software Cluster. This is a requirement which must be considered during

**–** The Com user is partition unspecifc and provide a common instance, which

**–** The Com user is partition specific and provides dedicated instances for the

For details refer to the chapter 10.3 "Published Information" in [\[5,](#page-13-6) SWS BSW General].

199 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

and provides the Com signals / Com signal groups only in this EcucPartition.

described in [ComIPduMainFunctionRef](#page-141-1), Chapter [7.13](#page-74-0)

• The Com user shall be either of the following variants:

APIs can be called on multiple partitions

configured EcuCPartitions

<span id="page-198-1"></span>**10.4 Published Information**

<span id="page-199-0"></span>**A Not applicable requirements**

*BSW\_00334)*

<span id="page-199-1"></span>**[SWS\_Com\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_- BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_- BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_- BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_- BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_- BSW\_00307, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_- BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_- BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00009, SRS\_- BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_-*

200 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

This appendix contains use cases with different transmission modes and the necessary configuration for these. Table [B.1](#page-200-2) and Figures [B.1,](#page-200-3) [B.2,](#page-200-4) [B.3](#page-200-5) show the notation of the

tr minimum SW reaction time of COM-Layer due to internal main cycle time

x stands for an arbitrary value/ value range,

a <> b, range a is disjoint from range b. dt minimum delay time: minimum distance between two requests to PDU Router without TMS switch without switching of the TMS (see Chapter [7.3.3.2\)](#page-35-0) from true to false or vice

with TMS switch with switching of the TMS (see Chapter [7.3.3.2\)](#page-35-0) from true to false or vice versa

**Table B.1: Legend for use case diagrams.**

<span id="page-200-3"></span>**Figure B.1: Request from RTE to the COM-Layer**

<span id="page-200-4"></span>**Figure B.2: Request from COM-Layer to PDU Router**

<span id="page-200-5"></span>**Figure B.3: Potential but skipped request from COM-Layer to PDU Router (e.g. because**

Use case 1 shows an I-PDU that is sent out cyclically with a cycle time tc. This I-PDU consists of signals that all have the [ComTransferProperty](#page-157-0) PENDING. It is

201 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configured that the transmission takes place when the TMS evaluates to true.

**of a new send request by the RTE or delayed due to minimum delay time)**

a...w for specific values / value ranges, defined by the user, with

(from TM 1 to TM 2); one TM is named before the "+" and one behind in the

<span id="page-200-0"></span>**B Appendix**

use case diagrams.

<span id="page-200-1"></span>**B.1 Use Case 1**

<span id="page-200-2"></span>**Notation Description** tc, tc1, tc2 cycle times

V Value:

t<sup>d</sup> cycle time of N-Times sent signals

versa

description

(TRIGGERED has no influence)

**Figure B.4: Use case 1, TM periodic (without TMS switch)**

**Table B.2: Relevant I-PDU transmission configuration for use case 1**

Because of the configuration of the parameter [ComFilterAlgorithm](#page-134-1) ALWAYS of the [ComFilter](#page-134-2), there is no need to configure a transmission mode for the case that the

It does not make any difference in the behavior whether the [ComFilterAlgorithm](#page-134-1) parameter of the [ComFilter](#page-134-2) is set for all the signals within the I-PDU to ALWAYS or if the [ComFilter](#page-134-2) is not defined (does not contribute to the evaluation of the TMS).

Use case 2 shows an I-PDU which is sent out three times whenever a value is given by the upper ([Com\\_SendSignal](#page-85-5) or [Com\\_SendSignalGroup](#page-88-7)). The time between two transmissions is td. This I-PDU consists of signals, which all have the [ComTransfer-](#page-157-0)[Property](#page-157-0). It is configured that the transmission takes place when the TMS evaluates

202 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComTransferProperty](#page-157-0) PENDING or TRIGGERED

[ComFilterAlgorithm](#page-134-1) ALWAYS [ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) PERIODIC

[ComMinimumDelayTime](#page-145-1) 0 or omitted

[ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) t<sup>c</sup>

TMS evaluates to false.

<span id="page-201-0"></span>**B.2 Use Case 2**

to true.

**Figure B.5: Use case 2, TM DIRECT (N-Times) here n = 2 (without TMS switch)**

**Table B.3: Relevant I-PDU transmission configuration for use case 2**

If there is a new send request by the RTE before the ongoing repetition cycle is completed, the new repetition cycle is started and the rest of the last one is discarded.

Use case 3 shows an I-PDU which is sent out cyclically with a cycle time tc1 if value v = a (TMS evaluates to true) and with a cycle time tc2 if value v = b (TMS evaluates to false). The I-PDU consists of signals, which all have the [ComTransferProperty](#page-157-0)

**Figure B.6: Use case 3, TM periodic + periodic (with TMS switch)**

203 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComEnableMDTForCyclicTransmission](#page-125-0) true

<span id="page-202-0"></span>**B.3 Use Case 3**

PENDING.

[ComTransferProperty](#page-157-0) TRIGGERED [ComFilterAlgorithm](#page-134-1) ALWAYS [ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) DIRECT [ComTxModeTrue](#page-175-2) / [ComTxModeNumberOfRepetitions](#page-173-0) 2 [ComTxModeTrue](#page-175-2) / [ComTxModeRepetitionPeriod](#page-173-1) t<sup>d</sup> [ComMinimumDelayTime](#page-145-1) dt

(TRIGGERED has no influence)

value b to false

[ComEnableMDTForCyclicTransmission](#page-125-0) true

[ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) PERIODIC [ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) tc1

true.

used for this use-case:

• NEW\_IS\_WITHIN

<span id="page-203-0"></span>**B.4 Use Case 4**

TRIGGERED.

• NEW\_IS\_OUTSIDE

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

[ComTxModeFalse](#page-175-3) / [ComTxModeMode](#page-172-1) PERIODIC [ComTxModeFalse](#page-175-3) / [ComTxModeTimePeriod](#page-174-1) tc2 [ComMinimumDelayTime](#page-145-1) dt

[ComTransferProperty](#page-157-0) PENDING or TRIGGERED

[ComFilterAlgorithm](#page-134-1) any filter mapping value a to true and

**Table B.4: Relevant I-PDU transmission configuration for use case 3**

The TMS switch caused by the new value v = b, starts a new cycle within the next main function and the new value is sent out. Nevertheless, the minimum delay time dt has to be taken into account, since [ComEnableMDTForCyclicTransmission](#page-125-0) is set to

For the parameter [ComFilterAlgorithm](#page-134-1), the following filters defined in [\[3\]](#page-13-4) can be

Use case 4 shows an I-PDU which is sent out cyclically with a cycle time t<sup>c</sup> if value v = a (TMS evaluates to true) and if value v = b (TMS evaluates to false) it is sent out three times whenever the value is given by the RTE. The time between two transmissions is td. The I-PDU consists of signals that all have the [ComTransferProperty](#page-157-0)

204 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Figure B.7: Use case 4 scenario a, TM periodic + DIRECT/N-Times, here n = 2 (with TMS**

**Figure B.8: Use case 4 scenario b, TM periodic + DIRECT/N-Times, here n = 2 (with TMS**

[ComFilterAlgorithm](#page-134-1) any filter mapping value a to true and

**Table B.5: Relevant I-PDU transmission configuration for use case 4**

After the switch from [ComTxModeMode](#page-172-1) DIRECT to PERIODIC the cycle is started within the next main function and the new value a is sent out with respect to [Com-](#page-145-1)

205 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

value b to false

[ComEnableMDTForCyclicTransmission](#page-125-0) true

[ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) PERIODIC

[ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) t<sup>c</sup> [ComTxModeFalse](#page-175-3) / [ComTxModeMode](#page-172-1) DIRECT [ComTxModeFalse](#page-175-3) / [ComTxModeNumberOfRepetitions](#page-173-0) 2 [ComTxModeFalse](#page-175-3) / [ComTxModeTimePeriod](#page-174-1) t<sup>d</sup> [ComMinimumDelayTime](#page-145-1) dt

[ComTransferProperty](#page-157-0) TRIGGERED

**switch)**

**switch)**

[MinimumDelayTime](#page-145-1) dt.

Use case 5 shows an I-PDU which is sent out cyclically with a cycle time t<sup>c</sup> and if the value (the same or a new one) is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU

**Figure B.9: Use case 5 scenario a, TM MIXED, here n = 2 (without TMS switch)**

**Figure B.10: Use case 5 scenario b, TM MIXED, here n = 2 (without TMS switch)**

**Table B.6: Relevant I-PDU transmission configuration for use case 5**

If the next transmission caused by the periodic part of the [ComTxModeMode](#page-172-1) MIXED should take place within the timeout dt ([ComMinimumDelayTime](#page-145-1)) after a transmission of the DIRECT (N-Times) part, this sent out is delayed until the minimum delay time is

206 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComEnableMDTForCyclicTransmission](#page-125-0) true

[ComTransferProperty](#page-157-0) TRIGGERED [ComFilterAlgorithm](#page-134-1) ALWAYS [ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) MIXED [ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) t<sup>c</sup> [ComTxModeTrue](#page-175-2) / [ComTxModeNumberOfRepetitions](#page-173-0) 2 [ComTxModeTrue](#page-175-2) / [ComTxModeRepetitionPeriod](#page-173-1) t<sup>d</sup> [ComMinimumDelayTime](#page-145-1) dt

consists of signals that all have the [ComTransferProperty](#page-157-0) TRIGGERED.

<span id="page-205-0"></span>**B.5 Use Case 5**

elapsed. However, after that the next period of the periodic part is shortened so that there is only an intermediate phase shift of the periodic part but no continuous one.

Use case 6 shows an I-PDU which is sent out cyclically with a cycle time tc2 if value v = b (TMS evaluates to false). If value v = a (TMS evaluates to true) it is sent out cyclically with a cycle time tc1 and whenever the value v = a is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU consists of signals that all have the [ComTransferProperty](#page-157-0)

**Figure B.11: Use Case 6, TM MIXED, here n= 2 + periodic (with TMS switch)**

[ComFilterAlgorithm](#page-134-1) any filter mapping value a to true and

**Table B.7: Relevant I-PDU transmission configuration for use case 6**

A usage of this in practice is for example the signal of the button that controls the window-lift motor. If the button is not pressed, there is a long cycle time tc1 with this information. If it is pressed this information is distributed with a short cycle time tc2. If the button is released again, starting with the next main function this information is

207 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

distributed three times with t<sup>d</sup> and after that, again the long cycle time is used.

value b to false

[ComEnableMDTForCyclicTransmission](#page-125-0) true

[ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) MIXED [ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) tc1 [ComTxModeTrue](#page-175-2) / [ComTxModeNumberOfRepetitions](#page-173-0) 2 [ComTxModeTrue](#page-175-2) / [ComTxModeRepetitionPeriod](#page-173-1) t<sup>d</sup>

[ComTxModeFalse](#page-175-3) / [ComTxModeMode](#page-172-1) PERIODIC [ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) tc2 [ComMinimumDelayTime](#page-145-1) dt

[ComTransferProperty](#page-157-0) TRIGGERED

<span id="page-206-0"></span>**B.6 Use Case 6**

TRIGGERED.

Use case 7 is similar to use case 5 but with [ComEnableMDTForCyclicTransmis-](#page-125-0)

**Figure B.12: Use case 7 scenario a, TM MIXED, here n = 1 (without TMS switch)**

**Figure B.13: Use case 7 scenario b, TM MIXED, here n = 1 (without TMS switch)**

**Figure B.14: Use case 7 scenario c, TM MIXED, here n = 1 (without TMS switch)**

208 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[sion](#page-125-0) disabled and [ComTxModeNumberOfRepetitions](#page-173-0) set to one.

<span id="page-207-0"></span>**B.7 Use Case 7**

[ComEnableMDTForCyclicTransmission](#page-125-0) false

timespan dt as shown in the scenarios b and c.

[ComTransferProperty](#page-157-0) TRIGGERED [ComFilterAlgorithm](#page-134-1) ALWAYS [ComIPduDirection](#page-139-0) SEND [ComTxModeTrue](#page-175-2) / [ComTxModeMode](#page-172-1) MIXED [ComTxModeTrue](#page-175-2) / [ComTxModeTimePeriod](#page-174-1) t<sup>c</sup> [ComTxModeTrue](#page-175-2) / [ComTxModeNumberOfRepetitions](#page-173-0) 1 [ComTxModeTrue](#page-175-2) / [ComTxModeRepetitionPeriod](#page-173-1) t<sup>d</sup> [ComMinimumDelayTime](#page-145-1) dt

**Table B.8: Relevant I-PDU transmission configuration for use case 7**

In contrary to use case 5, here the minimum delay timer is neither started for the periodic transmissions of the cyclic part nor for the repeated transmissions of the direct part of the MIXED mode. This can result in two consecutive transmissions within the

209 of 209 Document ID 15: AUTOSAR\_CP\_SWS\_COM