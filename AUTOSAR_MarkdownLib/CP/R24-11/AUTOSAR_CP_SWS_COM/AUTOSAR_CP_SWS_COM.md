<span id="page-0-0"></span>**Document Title** Specification of Communication

**Document Change History**

5

1 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

• Security event handling

editorial changes

editorial changes

editorial changes

editorial changes

editorial changes

replication

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Minor corrections / clarifications /

• Added support for independent

• minor corrections / clarifications /

• minor corrections / clarifications /

• Removed I-PDU counter and I-PDU

development of CP Software Clusters

• BSW Multicore Distribution (CONC\_643)

• Removed obsolete elements

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

AUTOSAR Release Management

**Document Identification No** 15

• MetaData handling above RTE

• BSW Multicore Distribution as draft

• minor corrections / clarifications /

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

• No major functional changes or

• updated to support CAN FD

Serialization

• minor corrections

editioral changes

improvements

5

2 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

• reverted I-PDU group control APIs to

• Changed Document Status from Final to

(CONC\_650)

(CONC\_643)

published

editorial changes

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

• Removed TP-restriction for dynamic

• Added parameter to globally enable or disable the cancellation support

harmonization with the other COM Stack

• Many bug fixes, clarifications and

• Removed chapter(s) on change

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

• Many clarifications and corrections

and conformance test activities

• Legal disclaimer revised

transmission requests

ChangeDocumentation

(TP-APIs and callouts)

length I-PDUs

modules

• Editorial changes

documentation

BSW General

configuration

properties

protection

4

AUTOSAR Release Management

Administration

Administration

Administration

Administration

5

3 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

• Legal disclaimer revised

• Removed Figure 19, which was included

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

twice

feature

FlexRay

RTE

configuration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

4 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms, Abbreviations, and Definitions](#page-12-0) 13

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-16-0) 17

[5 Dependencies to other modules](#page-17-0) 18

[6 Requirements Tracing](#page-19-0) 20

[7 Functional specification](#page-25-0) 26

[7.1 Introduction](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2 General Functionality](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.1 AUTOSAR COM basis](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . 26 [7.2.2 Signal Values](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2.3 Endianness Conversion and Sign Extension](#page-27-1) . . . . . . . . . 28 [7.2.4 Filtering](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.2.5 Signal Gateway](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [7.3 Normal Operation](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.3.1 Start-Up Behavior](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.3.1.1 Preconditions](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . 36 [7.3.1.2 Initialization](#page-35-3) . . . . . . . . . . . . . . . . . . . . . . . 36 [7.3.1.3 Initialization of Not Used Areas of an I-PDU](#page-35-4) . . . . . 36 [7.3.1.4 Initialization of Signals and Update-Bits](#page-36-0) . . . . . . . 37 [7.3.1.5 Initialization of I-PDU Groups](#page-36-1) . . . . . . . . . . . . . 37 [7.3.2 De-Initialization](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.3.3 Communication Modes](#page-36-3) . . . . . . . . . . . . . . . . . . . . . 37 [7.3.3.1 Transfer Properties and I-PDU Transmission Mode](#page-37-0) . 38

[7.3.3.2 Selection of the Transmission Mode for one specific](#page-40-0)

6 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[7.3.3.3 Signal Flow and Transmission Mode Selection](#page-43-0) . . . . 44 [7.3.3.4 Replication of Signal Transmission Requests](#page-45-0) . . . . 46 [7.3.3.5 Retry Failed Transmission Requests](#page-46-0) . . . . . . . . . 47

[I-PDU](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[2.1 Acronyms and Abbreviations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2 Definitions](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[4.1 Limitations](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2 Applicability to car domains](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17

[5.1 PDU Router](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.2 Com Users](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.2.1 Runtime Environment \(RTE\)](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [5.2.2 SwCluC](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

**Contents**

[7.3.4 Signal Invalidation](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.3.4.1 Transmission of an Invalidated Signal](#page-48-0) . . . . . . . . . 49 [7.3.4.2 Reception of an Invalidated Signal](#page-48-1) . . . . . . . . . . 49 [7.3.5 Handling of I-PDUs](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [7.3.5.1 I-PDU Group Definitions](#page-50-1) . . . . . . . . . . . . . . . . 51 [7.3.5.2 Starting of I-PDU Groups](#page-51-0) . . . . . . . . . . . . . . . 52 [7.3.5.3 Stopping of I-PDU Groups](#page-53-0) . . . . . . . . . . . . . . . 54 [7.3.5.4 Signal Indication \(Unpacking of I-PDUs\)](#page-55-0) . . . . . . . 56 [7.3.5.5 Minimum Delay Timer \(MDT\)](#page-57-0) . . . . . . . . . . . . . 58 [7.3.6 Deadline Monitoring](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . 60 [7.3.6.1 Reception Deadline Monitoring](#page-59-1) . . . . . . . . . . . . 60 [7.3.6.2 Transmission Deadline Monitoring](#page-63-0) . . . . . . . . . . 64 [7.3.7 Notification handling](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [7.4 Signal Groups - Complex Data Types](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [7.4.1 Initialization](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.4.2 Transmission](#page-67-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [7.4.3 Reception](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 69 [7.4.4 Notifications](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [7.4.5 Attributes of a Signal Group](#page-69-1) . . . . . . . . . . . . . . . . . . . 70 [7.4.6 UINT8-array based access to signal groups](#page-69-2) . . . . . . . . . . 70 [7.4.6.1 Basic functionality](#page-71-0) . . . . . . . . . . . . . . . . . . . 72 [7.4.6.2 Initialization](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [7.4.6.3 Transmission](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . 73 [7.4.6.4 Reception](#page-72-2) . . . . . . . . . . . . . . . . . . . . . . . . 73

[7.5 Large Data Types](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [7.5.1 Transmission of Large Signals / I-PDUs](#page-73-1) . . . . . . . . . . . . 74 [7.5.2 Reception of Large Signals / I-PDUs](#page-74-0) . . . . . . . . . . . . . . 75 [7.6 Dynamic Length Signals](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [7.6.1 Transmission of Dynamic Length Signals / I-PDUs](#page-76-0) . . . . . . 77 [7.6.2 Reception of Dynamic Length Signals / I-PDUs](#page-76-1) . . . . . . . . 77 [7.7 MetaData Handling](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [7.8 Interface between AUTOSAR COM Module and the PDU Router](#page-77-1) . . . 78 [7.9 Update-Bits](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.1 Sender Side](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [7.9.2 Receiver Side](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.10 Signal Gateway](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.10.1 Dealing with Signals](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . 83 [7.10.2 Dealing with Group Signals](#page-83-0) . . . . . . . . . . . . . . . . . . . 84 [7.10.3 Routing of Out-Timed Signals and Signal Groups](#page-84-0) . . . . . . 85 [7.10.4 Handling of Update-Bits](#page-84-1) . . . . . . . . . . . . . . . . . . . . . 85 [7.10.5 Decoupling Signal Gateway](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [7.11 Error Classification](#page-86-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [7.11.1 Development Errors](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [7.11.2 Runtime Errors](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.11.3 Production Errors](#page-87-2) . . . . . . . . . . . . . . . . . . . . . . . . 88 [7.11.4 Extended Production Errors](#page-87-3) . . . . . . . . . . . . . . . . . . . 88

7 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[7.12 AUTOSAR COM Module's Interaction Model](#page-88-0) . . . . . . . . . . . . . . . 89 [7.13 Multicore Distribution](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [7.14 Software Cluster Connection Layer \(SwCluC\)](#page-92-0) . . . . . . . . . . . . . . 93 [7.15 Security Events](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95

[8 API specification](#page-96-0) 97

[8.1 Imported types](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2 Type definitions](#page-96-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.1 Com\\_StatusType](#page-96-3) . . . . . . . . . . . . . . . . . . . . . . . . . 97 [8.2.2 Com\\_SignalIdType](#page-97-0) . . . . . . . . . . . . . . . . . . . . . . . . 98 [8.2.3 Com\\_SignalGroupIdType](#page-97-1) . . . . . . . . . . . . . . . . . . . . 98 [8.2.4 Com\\_IpduGroupIdType](#page-98-0) . . . . . . . . . . . . . . . . . . . . . 99 [8.2.5 Com\\_ConfigType](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.3 Function definitions](#page-98-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 99

[8.3.1 Return Codes](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.3.2 Start-Up and Control Services](#page-100-0) . . . . . . . . . . . . . . . . . 101 [8.3.2.1 Com\\_Init](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.3.2.2 Com\\_DeInit](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . 102 [8.3.2.3 Com\\_IpduGroupStart](#page-102-0) . . . . . . . . . . . . . . . . . 103 [8.3.2.4 Com\\_IpduGroupStop](#page-102-1) . . . . . . . . . . . . . . . . . . 103 [8.3.2.5 Com\\_EnableReceptionDM](#page-103-0) . . . . . . . . . . . . . . . 104 [8.3.2.6 Com\\_DisableReceptionDM](#page-103-1) . . . . . . . . . . . . . . 104 [8.3.2.7 Com\\_GetStatus](#page-104-0) . . . . . . . . . . . . . . . . . . . . . 105 [8.3.2.8 Com\\_GetVersionInfo](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [8.3.3 Communication Services](#page-105-1) . . . . . . . . . . . . . . . . . . . . 106 [8.3.3.1 Com\\_SendSignal](#page-105-2) . . . . . . . . . . . . . . . . . . . . 106 [8.3.3.2 Com\\_SendDynSignal](#page-106-0) . . . . . . . . . . . . . . . . . 107 [8.3.3.3 Com\\_ReceiveSignal](#page-108-0) . . . . . . . . . . . . . . . . . . 109 [8.3.3.4 Com\\_ReceiveDynSignal](#page-109-0) . . . . . . . . . . . . . . . . 110 [8.3.3.5 Com\\_SendSignalGroup](#page-110-0) . . . . . . . . . . . . . . . . 111 [8.3.3.6 Com\\_ReceiveSignalGroup](#page-111-0) . . . . . . . . . . . . . . . 112 [8.3.3.7 Com\\_SendSignalGroupArray](#page-112-0) . . . . . . . . . . . . . 113 [8.3.3.8 Com\\_ReceiveSignalGroupArray](#page-113-0) . . . . . . . . . . . 114 [8.3.3.9 Com\\_ReceiveSignalWithMetaData](#page-114-0) . . . . . . . . . . 115 [8.3.3.10 Com\\_ReceiveDynSignalWithMetaData](#page-114-1) . . . . . . . . 115 [8.3.3.11 Com\\_ReceiveSignalGroupWithMetaData](#page-115-0) . . . . . . 116 [8.3.3.12 Com\\_ReceiveSignalGroupArrayWithMetaData](#page-116-0) . . . 117 [8.3.3.13 Com\\_SendSignalWithMetaData](#page-116-1) . . . . . . . . . . . . 117 [8.3.3.14 Com\\_SendDynSignalWithMetaData](#page-117-0) . . . . . . . . . 118 [8.3.3.15 Com\\_SendSignalGroupWithMetaData](#page-118-0) . . . . . . . . 119 [8.3.3.16 Com\\_SendSignalGroupArrayWithMetaData](#page-119-0) . . . . . 120 [8.3.3.17 Com\\_InvalidateSignal](#page-119-1) . . . . . . . . . . . . . . . . . 120 [8.3.3.18 Com\\_InvalidateSignalGroup](#page-120-0) . . . . . . . . . . . . . . 121 [8.3.3.19 Com\\_TriggerIPDUSend](#page-121-0) . . . . . . . . . . . . . . . . 122 [8.3.3.20 Com\\_TriggerIPDUSendWithMetaData](#page-123-0) . . . . . . . . 124 [8.3.3.21 Com\\_SwitchIpduTxMode](#page-124-0) . . . . . . . . . . . . . . . 125

8 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[8.4 Callback Functions and Notifications](#page-125-0) . . . . . . . . . . . . . . . . . . . 126 [8.4.1 Com\\_TriggerTransmit](#page-125-1) . . . . . . . . . . . . . . . . . . . . . . 126 [8.4.2 Com\\_RxIndication](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . 127 [8.4.3 Com\\_TpRxIndication](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . 128 [8.4.4 Com\\_TxConfirmation](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . 129 [8.4.5 Com\\_TpTxConfirmation](#page-128-1) . . . . . . . . . . . . . . . . . . . . . 129 [8.4.6 Com\\_StartOfReception](#page-129-0) . . . . . . . . . . . . . . . . . . . . . 130 [8.4.7 Com\\_CopyRxData](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . . . 132 [8.4.8 Com\\_CopyTxData](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . . . 133 [8.5 Scheduled functions](#page-133-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 134 [8.5.1 Com\\_MainFunctionRx](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . 134 [8.5.2 Com\\_MainFunctionTx](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . 135 [8.5.3 Com\\_MainFunctionRouteSignals](#page-135-0) . . . . . . . . . . . . . . . . 136 [8.6 Expected interfaces](#page-135-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 136 [8.6.1 Mandatory interfaces](#page-135-2) . . . . . . . . . . . . . . . . . . . . . . 136 [8.6.2 Optional interfaces](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . . . 137 [8.6.3 Configurable interfaces](#page-137-0) . . . . . . . . . . . . . . . . . . . . . 138 [8.6.3.1 Callback / Notification Functions](#page-137-1) . . . . . . . . . . . 138 [8.6.3.2 I-PDU Callout Functions](#page-141-0) . . . . . . . . . . . . . . . . 142

[9 Sequence diagrams](#page-145-0) 146

[9.2 Confirmation Handling between the PDU Router, the AUTOSAR COM](#page-146-0)

[9.3 Indication Handling between the PDU Router, the AUTOSAR COM](#page-147-0)

[10 Configuration specification](#page-148-0) 149

9 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[10.1 How to read this chapter](#page-148-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 149 [10.2 Containers and configuration parameters](#page-148-2) . . . . . . . . . . . . . . . . . 149 [10.2.1 Configuration of the AUTOSAR COM Module](#page-148-3) . . . . . . . . . 149 [10.2.2 Com](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.3 ComGeneral](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 152 [10.2.4 ComSecurityEventRefs](#page-157-0) . . . . . . . . . . . . . . . . . . . . . 158 [10.2.5 ComConfig](#page-158-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 159 [10.2.6 ComMainFunctionRx](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.7 ComMainFunctionTx](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . 162 [10.2.8 ComMainFunctionRouteSignals](#page-163-0) . . . . . . . . . . . . . . . . 164 [10.2.9 ComFilter](#page-165-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 166 [10.2.10 ComIPdu](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.2.11 ComTxIPdu](#page-178-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 179 [10.2.12 ComMetaDataDefaultItem](#page-181-0) . . . . . . . . . . . . . . . . . . . 182 [10.2.13 ComIPduGroup](#page-182-0) . . . . . . . . . . . . . . . . . . . . . . . . . 183 [10.2.14 ComSignal](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [10.2.15 ComSignalGroup](#page-191-0) . . . . . . . . . . . . . . . . . . . . . . . . 192 [10.2.16 ComGroupSignal](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . . . 195 [10.2.17 ComTxMode](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 202

[9.1 Interface between the AUTOSAR COM Module and the PDU Router](#page-145-1) . 146

[Module and the RTE](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 147

[Module and the RTE](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148

[10.2.18 ComTxModeTrue](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . 206 [10.2.19 ComTxModeFalse](#page-205-1) . . . . . . . . . . . . . . . . . . . . . . . . 206 [10.2.20 ComGwMapping](#page-206-0) . . . . . . . . . . . . . . . . . . . . . . . . . 207 [10.2.21 ComGwSource](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [10.2.22 ComGwSourceDescription](#page-208-0) . . . . . . . . . . . . . . . . . . . 209 [10.2.23 ComGwDestination](#page-209-0) . . . . . . . . . . . . . . . . . . . . . . . 210 [10.2.24 ComGwDestinationDescription](#page-209-1) . . . . . . . . . . . . . . . . . 210 [10.2.25 ComGwSignal](#page-212-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 213 [10.2.26 ComUserModule](#page-213-0) . . . . . . . . . . . . . . . . . . . . . . . . . 214 [10.2.27 ComUserUriDefSet](#page-214-0) . . . . . . . . . . . . . . . . . . . . . . . 215 [10.2.28 ComUserModuleCnf](#page-214-1) . . . . . . . . . . . . . . . . . . . . . . . 215 [10.2.29 ComUserSignal](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . . . . 217 [10.2.30 ComUserSignalGroup](#page-217-0) . . . . . . . . . . . . . . . . . . . . . . 218 [10.2.31 ComUserCallback](#page-219-0) . . . . . . . . . . . . . . . . . . . . . . . . 220 [10.3 Configuration Rules](#page-221-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [10.3.1 General Rules](#page-221-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 222 [10.3.2 Signal Configuration](#page-222-0) . . . . . . . . . . . . . . . . . . . . . . . 223 [10.3.3 Signal Group Configuration](#page-224-0) . . . . . . . . . . . . . . . . . . . 225 [10.3.4 Transmission Mode Configuration](#page-224-1) . . . . . . . . . . . . . . . 225 [10.3.5 Signal Gateway Configuration](#page-224-2) . . . . . . . . . . . . . . . . . 225 [10.3.6 Filter Configuration](#page-225-0) . . . . . . . . . . . . . . . . . . . . . . . 226 [10.3.7 Post Build Configuration](#page-225-1) . . . . . . . . . . . . . . . . . . . . . 226 [10.3.8 Dynamic Length I-PDU Configuration](#page-225-2) . . . . . . . . . . . . . 226 [10.3.9 Meta Data Configuration](#page-226-0) . . . . . . . . . . . . . . . . . . . . 227 [10.3.10 I-PDU Group Configuration](#page-226-1) . . . . . . . . . . . . . . . . . . . 227 [10.3.11 Configuration of Com Users](#page-226-2) . . . . . . . . . . . . . . . . . . 227 [10.3.11.1 ECUC Partition Specific Com User](#page-228-0) . . . . . . . . . . 229 [10.3.11.2 ECUC Partition Unspecific Com User](#page-228-1) . . . . . . . . . 229 [10.3.11.3 Relation to SwCluC Com Proxy](#page-229-0) . . . . . . . . . . . . 230

[10.4 Published Information](#page-229-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 230

[B.1 Use Case 1](#page-231-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 232 [B.2 Use Case 2](#page-232-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 233 [B.3 Use Case 3](#page-233-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 234 [B.4 Use Case 4](#page-234-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 235 [B.5 Use Case 5](#page-236-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 237 [B.6 Use Case 6](#page-237-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 238 [B.7 Use Case 7](#page-238-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 239

[A Not applicable requirements](#page-230-0) 231

[B Appendix](#page-231-0) 232

[C Change history of AUTOSAR traceable items](#page-240-0) 241

10 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[lease R24-11](#page-240-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 241 [C.1.1 Added Specification Items in R24-11](#page-240-2) . . . . . . . . . . . . . . 241 [C.1.2 Changed Specification Items in R24-11](#page-240-3) . . . . . . . . . . . . 241

[C.1 Traceable item history of this document according to AUTOSAR Re-](#page-240-1)

[C.1.3 Deleted Specification Items in R24-11](#page-241-0) . . . . . . . . . . . . . 242

11 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-11-0"></span>**1 Introduction and functional overview**

tween its users (e.g. RTE, SwCluC) and the PDU Router, see [\[2\]](#page-14-3).

• Packing of AUTOSAR signals to I-PDUs to be transmitted

COM module are described in this document.

ter [7.2.5.](#page-34-0)

Main Features:

RTE, SwCluC)

• Replications of send requests

This specification is the AUTOSAR COM module Software Specification. It is based on the AUTOSAR COM SRS [\[1\]](#page-14-2). It specifies how the requirements of the AUTOSAR COM SRS shall be realized. That means that the functionality and the API of the AUTOSAR

Within the AUTOSAR Layered Architecture the AUTOSAR COM module is placed be-

The AUTOSAR COM module is derived from [\[3\]](#page-14-4). For details, see Chapter [7.2.1.](#page-25-3) The AUTOSAR COM module provides signal gateway functionality. For details, see Chap-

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

12 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-12-0"></span>**2 Acronyms, Abbreviations, and Definitions**

DM Deadline Monitoring, for details see Chapter [7.3.6](#page-59-0)

The glossary below includes acronyms and abbreviations relevant to the COM module

AUTOSAR COM The AUTOSAR COM module is derived from [\[3\]](#page-14-4). For details, see Chapter [7.2.1.](#page-25-3)

I-PDU Interaction Layer Protocol Data Unit. An I-PDU carries signals, it is defined in [\[3\]](#page-14-4).

MDT A detailed description of the Minimum Delay Timer (MDT) can be found in [\[3\]](#page-14-4). See also Chapter [7.3.5.5.](#page-57-0) PDU Router The PDU Router is a module transferring I-PDUs from one module to another

**Table 2.1: Acronyms used in the scope of this Document**

13 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

equivalent to the Communication Hardware Abstraction and Microcontroller

module. The PDU Router can be utilized for gateway operations and for internal

L-PDU Data Link Layer Protocol Data Unit. In AUTOSAR, the Data Link Layer is

Abstraction Layer.

routing purposes. SDU Service Data Unit. For a description see [\[2\]](#page-14-3) Chapter 4.

TMC Transmission Mode Condition, see Chapter [7.3.3.2](#page-40-0) TMS Transmission Mode Selector, see Chapter [7.3.3.2](#page-40-0)

<span id="page-12-1"></span>**2.1 Acronyms and Abbreviations**

**Acronym Description**

TM Transmission Mode

that are not included in the [\[4,](#page-14-5) AUTOSAR glossary].

<span id="page-13-0"></span>**2.2 Definitions**

**Term Description**

Confirmation With a Confirmation, the PDU Router reports that a request by the AUTOSAR

Data Invalid Value Value sent by the AUTOSAR COM module to indicate that the sender side

Dynamic Length I-PDU A dynamic length I-PDU is an I-PDU containing a dynamic length signal. It length

acknowledge that something has been received.

start-up. This value is used until it is overwritten.

Indication An Indication is asynchronous information from PDU Router to COM, e.g. to

Init Value I-PDUs and signals are set to the Init Value by the AUTOSAR COM module after

I-PDU group An I-PDU Group is an arbitrary collection of I-PDUs of the same direction (i.e. send or receive) in the COM module. Inter-ECU -communication Communication between two or more ECUs for example via a CAN network. Intra-ECU -communication Communication between Software components that reside on the same ECU. Large Signal A large signal is a signal that is too large to fit into a single L-PDU of the underlying communication protocol. Large I-PDU Large I-PDUs are I-Signal-I-PDUs which do not fit into a single L-PDU of the

Message [\[3\]](#page-14-4) uses always the synonym *message*. In AUTOSAR, *message* is replaced by *signal* but with the same meaning. Metadata For some I-PDUs, e.g. J1939 I-PDUs, the payload is extended with additional

Notification Information by the AUTOSAR COM module to its users (e.g. RTE, SwCluC), e.g. when new data is available, an error occurred.

Signal A signal in the AUTOSAR COM module's context is equal to a message in [\[3\]](#page-14-4);

Signal group In AUTOSAR, so called complex data types are used. Inside a complex data

Update-bit A mechanism supported by the AUTOSAR COM module with that the receiver of

**Table 2.2: Terms used in the scope of this Document**

14 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

see also [\[1\]](#page-14-2).

See also [\[1\]](#page-14-2).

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

this signal / signal group before sending. See Chapter [7.9.](#page-79-0)

I-PDUs by COM, but are transmitted / received via the TP API.

have to be routed, the large I-PDUs have to be handled by COM.

<span id="page-14-0"></span>**3 Related documentation**

<span id="page-14-2"></span>[1] Requirements on Communication AUTOSAR\_CP\_RS\_COM

<span id="page-14-3"></span>[2] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

<span id="page-14-7"></span>[6] Specification of PDU Router

<span id="page-14-8"></span>[7] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-14-11"></span>[10] Requirements on Gateway

<span id="page-14-12"></span>[11] System Template

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_TPS\_SystemTemplate

AUTOSAR\_CP\_SWS\_CANTransportLayer

AUTOSAR\_CP\_SWS\_FlexRayISOTransportLayer

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

tions – Part 6: OSEK/VDX Implementation Language (OIL)

<span id="page-14-15"></span>[14] Specification of FlexRay ISO Transport Layer

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_RS\_Gateway

[13] Specification of CAN Transport Layer

<span id="page-14-16"></span>[15] Specification of Standard Types

<span id="page-14-18"></span>[17] Generic Structure Template

<span id="page-14-5"></span>[4] Glossary

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-4"></span>[3] ISO 17356-4: Road vehicles – Open interface for embedded automotive applica-

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

tions – Part 4: OSEK/VDX Communication (COM)

<span id="page-14-6"></span>[5] General Specification of Basic Software Modules

<span id="page-14-9"></span>[8] Specification of Software Cluster Connection module AUTOSAR\_CP\_SWS\_SoftwareClusterConnection

<span id="page-14-10"></span>[9] General Requirements on Basic Software Modules

<span id="page-14-14"></span><span id="page-14-13"></span>[12] ISO 11898-1:2015 – Road vehicles – Controller area network (CAN)

<span id="page-14-17"></span>[16] ISO 17356-6: Road vehicles – Open interface for embedded automotive applica-

15 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-15-1"></span>[18] Specification of ECU Configuration

<span id="page-15-0"></span>**3.2 Related specification**

quired specification for COM.

General], which is also valid for COM.

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-14-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

16 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-16-0"></span>**4 Constraints and assumptions**

<span id="page-16-2"></span>**4.2 Applicability to car domains**

The AUTOSAR COM module is based on [\[3\]](#page-14-4). Nevertheless not all features of [\[3\]](#page-14-4) are included and some features are different. See [\[SWS\\_Com\\_00013\]](#page-25-4) for a list of not

17 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-16-1"></span>**4.1 Limitations**

included features.

No restrictions.

<span id="page-17-0"></span>**5 Dependencies to other modules**

«module» Com

«optional»

«use»

<span id="page-17-2"></span>«module» PduR

«realize» «use optionally»

PduR\_Com

«mandatory»

Com\_Cbk

**Figure 5.1: AUTOSAR COM module's context view**

The AUTOSAR COM module uses the union of both sets of PDU Router's upper layer module APIs. That is the APIs for upper layer modules that uses TP and the APIs for upper layer modules that do not use TP. This is necessary since the AUTOSAR COM module transports I-PDUs either unfragmented via simple L-PDUs or fragmented via

The following summarizes the functionality of the AUTOSAR COM module needs from

• Sending interface for outgoing I-PDUs including the confirmation if an I-PDU has

• Trigger interface to enable the PDU Router to cause a transmission from the

18 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

«realize»

Com\_Types Rte\_Cbk

«realize» «use»

«realize»

«use»

«realize»

«module» Rte

stack, see Figure [5.1.](#page-17-2)

«module» SwCluC ComProxy Low

> «module» Det

<span id="page-17-1"></span>**5.1 PDU Router**

the underlying layer PDU Router:

• Indication of incoming I-PDUs

AUTOSAR COM module

been sent by the communication controller

• Buffer handling for TP communication

TP.

Det\_ReportError

«optional»

«use»

«realize»

SwCluC\_Com\_Cbk

This chapter lists all the features from other modules that are used by the AUTOSAR COM module and functionalities that are provided by the AUTOSAR COM module to other modules. For the placement of the AUTOSAR COM module in the communication

> «module» ComM

> > Com\_Init

AUTOSAR CP R24-11

«module» BswM

Chapter [7.5](#page-73-0) and Chapter [9.1](#page-145-1) include a detailed description of the interfaces to the PDU

The RTE uses the capabilities of the AUTOSAR COM module to send and receive signals. In AUTOSAR, the RTE is the higher layer above the AUTOSAR COM module.

SwCluC establishes inter-Software Cluster connection for exchanging (both providing and consuming) signals and signal groups. The Com users in Application Software Clusters can access the signals and signal groups via the SwCluC Com High Proxy. In the Host Software Cluster the SwCluC Com Low Proxy has the interface to the COM

Hence, the SwCluC Com Low Proxy provides callbacks for Signal- and Signal Group reception and transmission. It can also invoke the COM APIs for Signal reception and transmission. The existence of the SwCluC callbacks is configuration dependent. For

19 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Router. For further information, see [\[6\]](#page-14-7).

<span id="page-18-1"></span>**5.2.1 Runtime Environment (RTE)**

For further information, see [\[7\]](#page-14-8).

further information, see [\[8\]](#page-14-9).

<span id="page-18-0"></span>**5.2 Com Users**

<span id="page-18-2"></span>**5.2.2 SwCluC**

module.

[\[SWS\\_Com\\_00902\]](#page-95-0) [\[SWS\\_Com\\_00903\]](#page-95-1)

[\[SWS\\_Com\\_00015\]](#page-35-5) [\[SWS\\_Com\\_00059\]](#page-79-2) [\[SWS\\_Com\\_00098\]](#page-36-4) [\[SWS\\_Com\\_00117\]](#page-36-5) [\[SWS\\_Com\\_00128\]](#page-35-6) [\[SWS\\_Com\\_00217\]](#page-35-7) [\[SWS\\_Com\\_00432\]](#page-100-2) [\[SWS\\_Com\\_00484\]](#page-67-3)

[\[SWS\\_Com\\_00129\]](#page-101-1) [\[SWS\\_Com\\_00130\]](#page-101-2)

[\[SWS\\_Com\\_91013\]](#page-141-1) [\[SWS\\_Com\\_91016\]](#page-137-2) [\[SWS\\_Com\\_91017\]](#page-138-0) [\[SWS\\_Com\\_91018\]](#page-138-1) [\[SWS\\_Com\\_91019\]](#page-139-0) [\[SWS\\_Com\\_91020\]](#page-140-0)

[\[SWS\\_Com\\_91013\]](#page-141-1) [\[SWS\\_Com\\_91016\]](#page-137-2) [\[SWS\\_Com\\_91017\]](#page-138-0) [\[SWS\\_Com\\_91018\]](#page-138-1) [\[SWS\\_Com\\_91019\]](#page-139-0) [\[SWS\\_Com\\_91020\]](#page-140-0)

[\[SWS\\_Com\\_00426\]](#page-105-3)

[\[SWS\\_Com\\_00850\]](#page-72-3)

[\[SWS\\_Com\\_00497\]](#page-177-0)

[\[SWS\\_Com\\_00609\]](#page-96-4)

[\[SWS\\_Com\\_00194\]](#page-104-1)

[\[SWS\\_Com\\_00432\]](#page-100-2)

[\[SWS\\_Com\\_00865\]](#page-99-1)

[\[SWS\\_Com\\_00432\]](#page-100-2)

[\[SWS\\_Com\\_91021\]](#page-140-1)

[\[SWS\\_Com\\_91021\]](#page-140-1)

[\[SWS\\_Com\\_00442\]](#page-136-1)

[\[SWS\\_Com\\_00865\]](#page-99-1)

5

20 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-19-0"></span>**6 Requirements Tracing**

<span id="page-19-13"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-19-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

<span id="page-19-18"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-19-4"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-19-12"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-19-11"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-19-9"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-19-7"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-19-10"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-19-16"></span>**[SRS\_BSW\_00359]** Callback Function Return Types for AUTOSAR BSW

<span id="page-19-17"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-19-8"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-19-14"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

have parameters

information

**Requirement Description Satisfied by**

version and identification information

Modules shall provide configuration rules and constraints to enable

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

<span id="page-19-15"></span><span id="page-19-6"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Com\\_00321\]](#page-98-3) **[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Com\\_00442\]](#page-136-1)

strictly separate error and status

<span id="page-19-5"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_Com\\_00819\]](#page-96-5)

<span id="page-19-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Com\\_91014\]](#page-87-4)

constants shall be placed and organized in a standard type header

implemented by AUTOSAR Basic Software Modules shall be void

callback functions are allowed to

Modules shall not return specific development error codes via the API

a module specific types

linked to [\[SWS\\_Com\\_NA\\_00999\]](#page-230-1).

The following tables reference the requirements specified in [\[9\]](#page-14-10), [\[1\]](#page-14-2), and [\[10\]](#page-14-11) and links to the fulfillment of these. Requirements that are not fulfilled by this document are

<span id="page-19-3"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_Com\\_00900\]](#page-94-1) [\[SWS\\_Com\\_00901\]](#page-94-2)

[\[SWS\\_Com\\_00669\]](#page-136-2) [\[SWS\\_Com\\_00670\]](#page-136-3)

[\[SWS\\_Com\\_00432\]](#page-100-2) [\[SWS\\_Com\\_00825\]](#page-98-4)

[\[SWS\\_Com\\_00432\]](#page-100-2) [\[SWS\\_Com\\_91014\]](#page-87-4)

[\[SWS\\_Com\\_00359\]](#page-85-1) [\[SWS\\_Com\\_00398\]](#page-133-2) [\[SWS\\_Com\\_00399\]](#page-134-1) [\[SWS\\_Com\\_00400\]](#page-135-3) [\[SWS\\_Com\\_00664\]](#page-134-2) [\[SWS\\_Com\\_00665\]](#page-134-3)

[\[SWS\\_Com\\_00359\]](#page-85-1) [\[SWS\\_Com\\_00398\]](#page-133-2) [\[SWS\\_Com\\_00399\]](#page-134-1) [\[SWS\\_Com\\_00400\]](#page-135-3) [\[SWS\\_Com\\_00466\]](#page-85-2) [\[SWS\\_Com\\_00885\]](#page-92-1) [\[SWS\\_Com\\_00886\]](#page-92-2) [\[SWS\\_Com\\_00890\]](#page-92-3)

[\[SWS\\_Com\\_00820\]](#page-97-2) [\[SWS\\_Com\\_00821\]](#page-97-3) [\[SWS\\_Com\\_00822\]](#page-98-5) [\[SWS\\_Com\\_00825\]](#page-98-4)

[\[SWS\\_Com\\_00853\]](#page-112-1) [\[SWS\\_Com\\_00856\]](#page-113-1)

[\[SWS\\_Com\\_00224\]](#page-62-0) [\[SWS\\_Com\\_00225\]](#page-63-1) [\[SWS\\_Com\\_00486\]](#page-62-1) [\[SWS\\_Com\\_00534\]](#page-62-2) [\[SWS\\_Com\\_00772\]](#page-59-2) [\[SWS\\_Com\\_91003\]](#page-103-2)

[\[SWS\\_Com\\_00114\]](#page-51-1) [\[SWS\\_Com\\_00115\]](#page-54-0) [\[SWS\\_Com\\_00222\]](#page-52-0) [\[SWS\\_Com\\_00223\]](#page-52-1) [\[SWS\\_Com\\_00228\]](#page-52-2) [\[SWS\\_Com\\_00229\]](#page-52-3) [\[SWS\\_Com\\_00334\]](#page-53-1) [\[SWS\\_Com\\_00444\]](#page-36-6) [\[SWS\\_Com\\_00479\]](#page-54-1) [\[SWS\\_Com\\_00684\]](#page-54-2) [\[SWS\\_Com\\_00685\]](#page-54-3) [\[SWS\\_Com\\_00713\]](#page-54-4) [\[SWS\\_Com\\_00714\]](#page-54-5) [\[SWS\\_Com\\_00733\]](#page-52-4) [\[SWS\\_Com\\_00771\]](#page-50-2) [\[SWS\\_Com\\_00777\]](#page-53-2) [\[SWS\\_Com\\_00782\]](#page-132-1) [\[SWS\\_Com\\_00783\]](#page-133-3) [\[SWS\\_Com\\_00787\]](#page-51-2) [\[SWS\\_Com\\_00800\]](#page-54-6) [\[SWS\\_Com\\_00822\]](#page-98-5) [\[SWS\\_Com\\_00840\]](#page-51-3) [\[SWS\\_Com\\_00871\]](#page-226-3) [\[SWS\\_Com\\_00877\]](#page-53-3) [\[SWS\\_Com\\_91001\]](#page-102-2) [\[SWS\\_Com\\_91002\]](#page-102-3)

[\[SWS\\_Com\\_00055\]](#page-79-3) [\[SWS\\_Com\\_00059\]](#page-79-2) [\[SWS\\_Com\\_00061\]](#page-79-4) [\[SWS\\_Com\\_00062\]](#page-80-1) [\[SWS\\_Com\\_00067\]](#page-81-1) [\[SWS\\_Com\\_00117\]](#page-36-5) [\[SWS\\_Com\\_00310\]](#page-223-0) [\[SWS\\_Com\\_00324\]](#page-80-2) [\[SWS\\_Com\\_00577\]](#page-80-3) [\[SWS\\_Com\\_00578\]](#page-80-4) [\[SWS\\_Com\\_00702\]](#page-84-2) [\[SWS\\_Com\\_00703\]](#page-84-3) [\[SWS\\_Com\\_00704\]](#page-85-3) [\[SWS\\_Com\\_00705\]](#page-85-4) [\[SWS\\_Com\\_00706\]](#page-85-5) [\[SWS\\_Com\\_00801\]](#page-80-5)

[\[SWS\\_Com\\_00432\]](#page-100-2)

[\[SWS\\_Com\\_00426\]](#page-105-3)

[\[SWS\\_Com\\_00666\]](#page-135-4)

[\[SWS\\_Com\\_00865\]](#page-99-1)

[\[SWS\\_Com\\_91004\]](#page-103-3)

[\[SWS\\_Com\\_00802\]](#page-80-6)

5

21 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

4

**Requirement Description Satisfied by**

post-build configuration

specifications shall specify at least in the description which other modules

<span id="page-20-13"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Com\\_00442\]](#page-136-1)

function to read out the version information of a dedicated module

configuration structure as single

template shall provide means to model the defined trigger conditions

processing functions for read/receive and write/transmit data path

<span id="page-20-6"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Com\\_91015\]](#page-87-5)

shall support multiple configuration

support starting and stopping multiple I-PDU groups during runtime

support to detect if a received signal or signal group was updated by the

support enabling and disabling reception deadline monitoring of

of schedulable objects

<span id="page-20-12"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-20-8"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

they require

<span id="page-20-9"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-20-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-20-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-20-4"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-20-7"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-20-11"></span>**[SRS\_Com\_00177]** AUTOSAR COM and LargeDataCOM

stages

<span id="page-20-2"></span>**[SRS\_Com\_00192]** The AUTOSAR COM module shall

<span id="page-20-1"></span>**[SRS\_Com\_00218]** The AUTOSAR COM module shall

<span id="page-20-0"></span>**[SRS\_Com\_02030]** The AUTOSAR COM module shall

sender

I-PDU groups

<span id="page-20-3"></span>**[SRS\_BSW\_00425]** The BSW module description

implementation

[\[SWS\\_Com\\_00010\]](#page-25-5) [\[SWS\\_Com\\_00011\]](#page-25-6) [\[SWS\\_Com\\_00012\]](#page-25-7) [\[SWS\\_Com\\_00013\]](#page-25-4) [\[SWS\\_Com\\_00132\]](#page-32-0) [\[SWS\\_Com\\_00138\]](#page-78-0) [\[SWS\\_Com\\_00197\]](#page-105-4) [\[SWS\\_Com\\_00198\]](#page-108-1) [\[SWS\\_Com\\_00231\]](#page-33-0) [\[SWS\\_Com\\_00273\]](#page-32-1) [\[SWS\\_Com\\_00302\]](#page-33-1) [\[SWS\\_Com\\_00303\]](#page-33-2) [\[SWS\\_Com\\_00304\]](#page-65-0) [\[SWS\\_Com\\_00325\]](#page-31-0) [\[SWS\\_Com\\_00346\]](#page-142-0) [\[SWS\\_Com\\_00348\]](#page-121-1) [\[SWS\\_Com\\_00380\]](#page-31-1) [\[SWS\\_Com\\_00381\]](#page-143-0) [\[SWS\\_Com\\_00388\]](#page-122-0) [\[SWS\\_Com\\_00395\]](#page-143-1) [\[SWS\\_Com\\_00396\]](#page-88-1) [\[SWS\\_Com\\_00439\]](#page-31-2) [\[SWS\\_Com\\_00445\]](#page-63-2) [\[SWS\\_Com\\_00469\]](#page-58-0) [\[SWS\\_Com\\_00471\]](#page-57-1) [\[SWS\\_Com\\_00481\]](#page-63-3) [\[SWS\\_Com\\_00492\]](#page-122-1) [\[SWS\\_Com\\_00603\]](#page-32-2) [\[SWS\\_Com\\_00604\]](#page-32-3) [\[SWS\\_Com\\_00624\]](#page-106-1) [\[SWS\\_Com\\_00625\]](#page-106-2) [\[SWS\\_Com\\_00631\]](#page-108-2) [\[SWS\\_Com\\_00694\]](#page-30-1) [\[SWS\\_Com\\_00695\]](#page-30-2) [\[SWS\\_Com\\_00696\]](#page-64-0) [\[SWS\\_Com\\_00697\]](#page-65-1) [\[SWS\\_Com\\_00698\]](#page-58-1) [\[SWS\\_Com\\_00700\]](#page-142-1) [\[SWS\\_Com\\_00719\]](#page-144-0) [\[SWS\\_Com\\_00762\]](#page-38-0) [\[SWS\\_Com\\_00764\]](#page-31-3) [\[SWS\\_Com\\_00766\]](#page-143-2) [\[SWS\\_Com\\_00773\]](#page-46-1) [\[SWS\\_Com\\_00774\]](#page-47-1) [\[SWS\\_Com\\_00775\]](#page-47-2) [\[SWS\\_Com\\_00776\]](#page-47-3) [\[SWS\\_Com\\_00789\]](#page-57-2) [\[SWS\\_Com\\_00793\]](#page-33-3) [\[SWS\\_Com\\_00812\]](#page-59-3) [\[SWS\\_Com\\_00816\]](#page-142-2) [\[SWS\\_Com\\_00820\]](#page-97-2) [\[SWS\\_Com\\_00828\]](#page-58-2) [\[SWS\\_Com\\_00835\]](#page-64-1) [\[SWS\\_Com\\_00836\]](#page-32-4) [\[SWS\\_Com\\_00858\]](#page-123-1) [\[SWS\\_Com\\_00861\]](#page-122-2) [\[SWS\\_Com\\_00862\]](#page-123-2) [\[SWS\\_Com\\_00866\]](#page-31-4) [\[SWS\\_Com\\_00867\]](#page-122-3) [\[SWS\\_Com\\_00868\]](#page-123-3) [\[SWS\\_Com\\_00878\]](#page-64-2) [\[SWS\\_Com\\_00879\]](#page-64-3) [\[SWS\\_Com\\_00880\]](#page-64-4) [\[SWS\\_Com\\_91005\]](#page-114-2)

[\[SWS\\_Com\\_91009\]](#page-116-2)

[\[SWS\\_Com\\_00006\]](#page-148-4)

[\[SWS\\_Com\\_91012\]](#page-119-2)

[\[SWS\\_Com\\_00015\]](#page-35-5)

[\[SWS\\_Com\\_00123\]](#page-126-1)

[\[SWS\\_Com\\_00124\]](#page-128-2)

[\[SWS\\_Com\\_00050\]](#page-68-1) [\[SWS\\_Com\\_00051\]](#page-68-2) [\[SWS\\_Com\\_00200\]](#page-110-1) [\[SWS\\_Com\\_00201\]](#page-111-1) [\[SWS\\_Com\\_00461\]](#page-111-2) [\[SWS\\_Com\\_00513\]](#page-61-0) [\[SWS\\_Com\\_00635\]](#page-110-2) [\[SWS\\_Com\\_00637\]](#page-110-3) [\[SWS\\_Com\\_00638\]](#page-111-3) [\[SWS\\_Com\\_00639\]](#page-111-4) [\[SWS\\_Com\\_00676\]](#page-40-1) [\[SWS\\_Com\\_00677\]](#page-40-2) [\[SWS\\_Com\\_00678\]](#page-41-0) [\[SWS\\_Com\\_00679\]](#page-41-1) [\[SWS\\_Com\\_00821\]](#page-97-3) [\[SWS\\_Com\\_00851\]](#page-112-2) [\[SWS\\_Com\\_00852\]](#page-112-3) [\[SWS\\_Com\\_00854\]](#page-113-2) [\[SWS\\_Com\\_00855\]](#page-113-3) [\[SWS\\_Com\\_00857\]](#page-113-4) [\[SWS\\_Com\\_00882\]](#page-75-1) [\[SWS\\_Com\\_91007\]](#page-115-1) [\[SWS\\_Com\\_91008\]](#page-116-3) [\[SWS\\_Com\\_91011\]](#page-118-1)

4

**Requirement Description Satisfied by**

based on the functionality and APIs

<span id="page-21-0"></span>**[SRS\_Com\_02037]** AUTOSAR COM module shall be

of ISO-17356-4

<span id="page-21-5"></span>**[SRS\_Com\_02040]** AUTOSAR COM and LargeDataCOM

<span id="page-21-2"></span>**[SRS\_Com\_02041]** The AUTOSAR module shall handle

set of data

<span id="page-21-1"></span>**[SRS\_Com\_02042]** The AUTOSAR COM module shall fill

<span id="page-21-3"></span>**[SRS\_Com\_02043]** AUTOSAR COM and LargeDataCOM

function

<span id="page-21-4"></span>**[SRS\_Com\_02044]** AUTOSAR COM and LargeDataCOM

function

shall be configured by using XML as

complex data types as a consistent

unused areas/ bits within an I-PDU

shall provide a receive indication

shall provide a transmit confirmation

5

22 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

with a configurable value

configuration language

[\[SWS\\_Com\\_00001\]](#page-125-2) [\[SWS\\_Com\\_00475\]](#page-126-2) [\[SWS\\_Com\\_00647\]](#page-125-3) [\[SWS\\_Com\\_00869\]](#page-125-4)

[\[SWS\\_Com\\_00300\]](#page-55-1) [\[SWS\\_Com\\_00301\]](#page-56-0) [\[SWS\\_Com\\_00574\]](#page-56-1) [\[SWS\\_Com\\_00575\]](#page-57-3) [\[SWS\\_Com\\_00794\]](#page-56-2) [\[SWS\\_Com\\_00870\]](#page-56-3)

[\[SWS\\_Com\\_00117\]](#page-36-5) [\[SWS\\_Com\\_00290\]](#page-60-0) [\[SWS\\_Com\\_00291\]](#page-60-1) [\[SWS\\_Com\\_00292\]](#page-59-4) [\[SWS\\_Com\\_00715\]](#page-61-1) [\[SWS\\_Com\\_00716\]](#page-61-2)

[\[SWS\\_Com\\_00102\]](#page-222-1) [\[SWS\\_Com\\_00105\]](#page-222-2) [\[SWS\\_Com\\_00310\]](#page-223-0) [\[SWS\\_Com\\_00365\]](#page-224-3) [\[SWS\\_Com\\_00373\]](#page-225-3) [\[SWS\\_Com\\_00384\]](#page-224-4) [\[SWS\\_Com\\_00401\]](#page-221-2) [\[SWS\\_Com\\_00402\]](#page-221-3) [\[SWS\\_Com\\_00443\]](#page-222-3) [\[SWS\\_Com\\_00465\]](#page-224-5) [\[SWS\\_Com\\_00535\]](#page-225-4) [\[SWS\\_Com\\_00553\]](#page-222-4) [\[SWS\\_Com\\_00732\]](#page-221-4) [\[SWS\\_Com\\_00785\]](#page-223-1) [\[SWS\\_Com\\_00790\]](#page-223-2) [\[SWS\\_Com\\_00891\]](#page-226-4)

[\[SWS\\_Com\\_00099\]](#page-48-2) [\[SWS\\_Com\\_00203\]](#page-119-3) [\[SWS\\_Com\\_00557\]](#page-120-1) [\[SWS\\_Com\\_00642\]](#page-120-2) [\[SWS\\_Com\\_00643\]](#page-120-3) [\[SWS\\_Com\\_00645\]](#page-121-2)

[\[SWS\\_Com\\_00007\]](#page-27-2) [\[SWS\\_Com\\_00221\]](#page-29-0) [\[SWS\\_Com\\_00352\]](#page-29-1) [\[SWS\\_Com\\_00472\]](#page-28-0) [\[SWS\\_Com\\_00580\]](#page-29-2) [\[SWS\\_Com\\_00674\]](#page-28-1) [\[SWS\\_Com\\_00675\]](#page-27-3) [\[SWS\\_Com\\_00810\]](#page-28-2)

[\[SWS\\_Com\\_00680\]](#page-48-3) [\[SWS\\_Com\\_00681\]](#page-48-4) [\[SWS\\_Com\\_00682\]](#page-49-0) [\[SWS\\_Com\\_00717\]](#page-49-1) [\[SWS\\_Com\\_00718\]](#page-49-2) [\[SWS\\_Com\\_00859\]](#page-223-3) [\[SWS\\_Com\\_00860\]](#page-224-6) [\[SWS\\_Com\\_91021\]](#page-140-1)

[\[SWS\\_Com\\_00032\]](#page-42-0) [\[SWS\\_Com\\_00238\]](#page-42-1) [\[SWS\\_Com\\_00239\]](#page-42-2) [\[SWS\\_Com\\_00244\]](#page-42-3) [\[SWS\\_Com\\_00495\]](#page-42-4) [\[SWS\\_Com\\_00582\]](#page-43-1) [\[SWS\\_Com\\_00784\]](#page-124-1) [\[SWS\\_Com\\_00799\]](#page-42-5)

[\[SWS\\_Com\\_00135\]](#page-38-1) [\[SWS\\_Com\\_00305\]](#page-45-2) [\[SWS\\_Com\\_00308\]](#page-66-2) [\[SWS\\_Com\\_00330\]](#page-37-1) [\[SWS\\_Com\\_00392\]](#page-46-2) [\[SWS\\_Com\\_00467\]](#page-45-3) [\[SWS\\_Com\\_00478\]](#page-43-2) [\[SWS\\_Com\\_00494\]](#page-46-3) [\[SWS\\_Com\\_00602\]](#page-30-3) [\[SWS\\_Com\\_00734\]](#page-37-2) [\[SWS\\_Com\\_00739\]](#page-66-3) [\[SWS\\_Com\\_00741\]](#page-39-0) [\[SWS\\_Com\\_00742\]](#page-39-1) [\[SWS\\_Com\\_00743\]](#page-39-2) [\[SWS\\_Com\\_00767\]](#page-37-3) [\[SWS\\_Com\\_00768\]](#page-38-2) [\[SWS\\_Com\\_00769\]](#page-39-3) [\[SWS\\_Com\\_00770\]](#page-40-3)

[\[SWS\\_Com\\_00032\]](#page-42-0) [\[SWS\\_Com\\_00245\]](#page-41-2) [\[SWS\\_Com\\_00605\]](#page-41-3) [\[SWS\\_Com\\_00677\]](#page-40-2) [\[SWS\\_Com\\_00678\]](#page-41-0) [\[SWS\\_Com\\_00679\]](#page-41-1) [\[SWS\\_Com\\_00763\]](#page-41-4) [\[SWS\\_Com\\_00799\]](#page-42-5)

[\[SWS\\_Com\\_00008\]](#page-28-3) [\[SWS\\_Com\\_00352\]](#page-29-1) [\[SWS\\_Com\\_00579\]](#page-29-3) [\[SWS\\_Com\\_00723\]](#page-29-4)

[\[SWS\\_Com\\_00884\]](#page-126-3)

[\[SWS\\_Com\\_00883\]](#page-66-1)

[\[SWS\\_Com\\_00889\]](#page-62-3)

[\[SWS\\_Com\\_00279\]](#page-45-1)

[\[SWS\\_Com\\_00881\]](#page-124-2)

[\[SWS\\_Com\\_00813\]](#page-41-5)

[\[SWS\\_Com\\_00829\]](#page-28-4)

5

23 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

4

**Requirement Description Satisfied by**

triggered transmission

shall provide a function to request the transmit buffer data for lower layer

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

support sign-extension

<span id="page-22-10"></span>**[SRS\_Com\_02045]** AUTOSAR COM and LargeDataCOM

<span id="page-22-9"></span>**[SRS\_Com\_02046]** The AUTOSAR COM module shall

<span id="page-22-3"></span>**[SRS\_Com\_02058]** The AUTOSAR COM module shall

receiver side

<span id="page-22-11"></span>**[SRS\_Com\_02067]** AUTOSAR COM and LargeDataCOM

<span id="page-22-7"></span>**[SRS\_Com\_02077]** The AUTOSAR COM module shall

<span id="page-22-0"></span>**[SRS\_Com\_02078]** The AUTOSAR COM module shall

<span id="page-22-8"></span>**[SRS\_Com\_02079]** The AUTOSAR COM module shall

<span id="page-22-6"></span>**[SRS\_Com\_02080]** The AUTOSAR COM module shall

<span id="page-22-5"></span>**[SRS\_Com\_02082]** The AUTOSAR COM module shall

<span id="page-22-2"></span>**[SRS\_Com\_02083]** The AUTOSAR COM module shall

<span id="page-22-4"></span>**[SRS\_Com\_02084]** The AUTOSAR COM module shall

<span id="page-22-1"></span>**[SRS\_Com\_02086]** The AUTOSAR COM module shall

sender side

[\[SWS\\_Com\\_00470\]](#page-60-2) [\[SWS\\_Com\\_00500\]](#page-60-3) [\[SWS\\_Com\\_00681\]](#page-48-4) [\[SWS\\_Com\\_00683\]](#page-49-3) [\[SWS\\_Com\\_00859\]](#page-223-3) [\[SWS\\_Com\\_00860\]](#page-224-6)

[\[SWS\\_Com\\_00470\]](#page-60-2) [\[SWS\\_Com\\_00875\]](#page-60-4)

[\[SWS\\_Com\\_00290\]](#page-60-0) [\[SWS\\_Com\\_00291\]](#page-60-1) [\[SWS\\_Com\\_00292\]](#page-59-4) [\[SWS\\_Com\\_00333\]](#page-59-5) [\[SWS\\_Com\\_00738\]](#page-61-4) [\[SWS\\_Com\\_00744\]](#page-88-2)

[\[SWS\\_Com\\_00754\]](#page-222-5) [\[SWS\\_Com\\_00755\]](#page-223-4)

[\[SWS\\_Com\\_00690\]](#page-109-1) [\[SWS\\_Com\\_00711\]](#page-109-2) [\[SWS\\_Com\\_00712\]](#page-109-3) [\[SWS\\_Com\\_00724\]](#page-110-4) [\[SWS\\_Com\\_00754\]](#page-222-5) [\[SWS\\_Com\\_91006\]](#page-114-3)

[\[SWS\\_Com\\_00755\]](#page-223-4) [\[SWS\\_Com\\_00757\]](#page-76-2) [\[SWS\\_Com\\_00758\]](#page-76-3) [\[SWS\\_Com\\_00832\]](#page-76-4)

[\[SWS\\_Com\\_00675\]](#page-27-3) [\[SWS\\_Com\\_00753\]](#page-75-2)

[\[SWS\\_Com\\_00627\]](#page-106-3) [\[SWS\\_Com\\_00628\]](#page-107-0) [\[SWS\\_Com\\_00629\]](#page-107-1) [\[SWS\\_Com\\_00630\]](#page-107-2) [\[SWS\\_Com\\_00650\]](#page-127-1) [\[SWS\\_Com\\_00654\]](#page-130-0) [\[SWS\\_Com\\_00655\]](#page-130-1) [\[SWS\\_Com\\_00657\]](#page-130-2) [\[SWS\\_Com\\_00662\]](#page-73-2) [\[SWS\\_Com\\_00690\]](#page-109-1) [\[SWS\\_Com\\_00691\]](#page-129-1) [\[SWS\\_Com\\_00692\]](#page-131-1) [\[SWS\\_Com\\_00693\]](#page-132-2) [\[SWS\\_Com\\_00720\]](#page-144-1) [\[SWS\\_Com\\_00721\]](#page-130-3) [\[SWS\\_Com\\_00725\]](#page-128-3) [\[SWS\\_Com\\_00818\]](#page-130-4) [\[SWS\\_Com\\_00838\]](#page-74-1) [\[SWS\\_Com\\_00839\]](#page-144-2) [\[SWS\\_Com\\_00863\]](#page-74-2) [\[SWS\\_Com\\_00874\]](#page-131-2) [\[SWS\\_Com\\_91006\]](#page-114-3)

[\[SWS\\_Com\\_00759\]](#page-78-1) [\[SWS\\_Com\\_00760\]](#page-78-2)

[\[SWS\\_Com\\_00841\]](#page-70-0) [\[SWS\\_Com\\_00842\]](#page-70-1) [\[SWS\\_Com\\_00843\]](#page-70-2) [\[SWS\\_Com\\_00844\]](#page-71-1) [\[SWS\\_Com\\_00845\]](#page-71-2) [\[SWS\\_Com\\_00846\]](#page-72-4) [\[SWS\\_Com\\_00847\]](#page-72-5) [\[SWS\\_Com\\_00848\]](#page-71-3) [\[SWS\\_Com\\_00849\]](#page-72-6) [\[SWS\\_Com\\_00850\]](#page-72-3) [\[SWS\\_Com\\_00851\]](#page-112-2) [\[SWS\\_Com\\_00852\]](#page-112-3) [\[SWS\\_Com\\_00854\]](#page-113-2) [\[SWS\\_Com\\_00855\]](#page-113-3) [\[SWS\\_Com\\_91008\]](#page-116-3) [\[SWS\\_Com\\_91012\]](#page-119-2)

[\[SWS\\_Com\\_00892\]](#page-227-0) [\[SWS\\_Com\\_91013\]](#page-141-1) [\[SWS\\_Com\\_91016\]](#page-137-2) [\[SWS\\_Com\\_91017\]](#page-138-0) [\[SWS\\_Com\\_91018\]](#page-138-1) [\[SWS\\_Com\\_91019\]](#page-139-0) [\[SWS\\_Com\\_91020\]](#page-140-0) [\[SWS\\_Com\\_91021\]](#page-140-1)

[\[SWS\\_Com\\_00876\]](#page-61-3)

[\[SWS\\_Com\\_00756\]](#page-223-5)

[\[SWS\\_Com\\_91010\]](#page-117-1)

[\[SWS\\_Com\\_00756\]](#page-223-5)

[\[SWS\\_Com\\_00753\]](#page-75-2)

[\[SWS\\_Com\\_00708\]](#page-65-2)

4

**Requirement Description Satisfied by**

support an optional substitution of received invalidated data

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

5

24 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-23-1"></span>**[SRS\_Com\_02087]** The AUTOSAR COM module shall

<span id="page-23-3"></span>**[SRS\_Com\_02088]** The AUTOSAR COM module shall

<span id="page-23-2"></span>**[SRS\_Com\_02089]** The AUTOSAR COM module shall

<span id="page-23-12"></span>**[SRS\_Com\_02091]** AUTOSAR COM and LargeDataCOM

<span id="page-23-10"></span>**[SRS\_Com\_02092]** The AUTOSAR COM module shall

<span id="page-23-8"></span>**[SRS\_Com\_02093]** Dynamic length signal must be

<span id="page-23-0"></span>**[SRS\_Com\_02094]** Dynamic length signals must be of type UINT8n

<span id="page-23-9"></span>**[SRS\_Com\_02096]** The AUTOSAR COM module shall

<span id="page-23-13"></span>**[SRS\_Com\_02097]** AUTOSAR COM and LargeDataCOM

<span id="page-23-7"></span>**[SRS\_Com\_02098]** The AUTOSAR COM module shall

<span id="page-23-4"></span>**[SRS\_Com\_02107]** The AUTOSAR COM module shall

<span id="page-23-5"></span>**[SRS\_Com\_02112]** AUTOSAR COM shall provide a

groups

<span id="page-23-11"></span>**[SRS\_Com\_02114]** AUTOSAR COM and LargeDataCOM

its configuration

<span id="page-23-6"></span>**[SRS\_Com\_02095]** AUTOSAR COM and LargeDataCOM

signal per I-PDU

placed last in I-PDU

signal timeout

handle signal timeouts

[\[SWS\\_Com\\_00357\]](#page-82-1) [\[SWS\\_Com\\_00361\]](#page-83-1)

[\[SWS\\_Com\\_00377\]](#page-81-2) [\[SWS\\_Com\\_00539\]](#page-86-1) [\[SWS\\_Com\\_00598\]](#page-225-5) [\[SWS\\_Com\\_00872\]](#page-82-2)

[\[SWS\\_Com\\_00735\]](#page-83-3) [\[SWS\\_Com\\_00833\]](#page-83-4)

[\[SWS\\_Com\\_00377\]](#page-81-2) [\[SWS\\_Com\\_00701\]](#page-84-5) [\[SWS\\_Com\\_00872\]](#page-82-2) [\[SWS\\_Com\\_00873\]](#page-82-3)

[\[SWS\\_Com\\_00373\]](#page-225-3)

[\[SWS\\_Com\\_00873\]](#page-82-3)

[\[SWS\\_Com\\_00362\]](#page-84-4)

[\[SWS\\_Com\\_00370\]](#page-34-1)

[\[SWS\\_Com\\_00442\]](#page-136-1)

[\[SWS\\_Com\\_00442\]](#page-136-1)

4

**Table 6.1: Requirements Tracing**

25 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Requirement Description Satisfied by**

shall be updateable at post-build time

mechanism to route individual signals between I-PDUs in a 1:n fashion

to zero size and zero resource usage when signal routing is not required

signal shall be ignored by the Signal

handled with signal routing

handled with signal group routing

<span id="page-24-5"></span>**[SRS\_GTW\_06056]** Signal Groups shall be routed [\[SWS\\_Com\\_00361\]](#page-83-1) [\[SWS\\_Com\\_00383\]](#page-83-2)

<span id="page-24-4"></span>**[SRS\_GTW\_06061]** Routers shall map only signals [\[SWS\\_Com\\_00360\]](#page-83-5) [\[SWS\\_Com\\_00361\]](#page-83-1)

<span id="page-24-3"></span>**[SRS\_GTW\_06002]** The Routing Configuration

<span id="page-24-1"></span>**[SRS\_GTW\_06055]** The signal gateway shall provide a

<span id="page-24-0"></span>**[SRS\_GTW\_06064]** The signal gateway shall be scalable

<span id="page-24-2"></span>**[SRS\_GTW\_06089]** The timeout of a deadline monitored

Gateway

<span id="page-24-6"></span>**[SRS\_GTW\_06098]** Signal Gateway Error shall be

<span id="page-24-7"></span>**[SRS\_GTW\_06099]** Signal Gateway Error shall be

<span id="page-25-0"></span>**7 Functional specification**

The ISO 17356-4:2005 Road vehicles – Open interface for embedded automotive applications – Part 4: OSEK / VDX Communication (COM) is the functional basis of the

dThe AUTOSAR COM module shall implement all the functionality and all the APIs of

dIf this AUTOSAR COM specification defines functionality in a different way compared to definitions in [\[3\]](#page-14-4), the AUTOSAR COM module shall implement the functionality de-

dThe AUTOSAR COM module shall in addition implement all those features, that are

dThe AUTOSAR COM module may implement the following features of [\[3\]](#page-14-4). If they are implemented in a specific AUTOSAR COM module, the configuration shall disable them by default. This also applies for all other additional features a specific implementation

not required, done by the RTE, see [\[7\]](#page-14-8) none

5

26 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

defined in this AUTOSAR COM specification and that are not part of [\[3\]](#page-14-4).c

**Feature in [\[3\]](#page-14-4) Rationale Related API in [\[3\]](#page-14-4)**

AUTOSAR COM module. In this document, it is referenced as [\[3\]](#page-14-4).

[\[3\]](#page-14-4) except the features and APIs mentioned in [\[SWS\\_Com\\_00013\]](#page-25-4).c

<span id="page-25-2"></span>**7.2 General Functionality**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

fined in this AUTOSAR COM specification.c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

<span id="page-25-3"></span>**7.2.1 AUTOSAR COM basis**

<span id="page-25-1"></span>**7.1 Introduction**

<span id="page-25-5"></span>**[SWS\_Com\_00010]**

<span id="page-25-6"></span>**[SWS\_Com\_00011]**

<span id="page-25-7"></span>**[SWS\_Com\_00012]**

<span id="page-25-4"></span>**[SWS\_Com\_00013]**

Mapping of a received network message (within an I-PDU) to more than one message data objects (1:n

may provide.c

splitting mechanism)

SendZeroMessage

StartCOM, StopCOM,

StartPeriodic, StopPeriodic

See Chapter [8.3.](#page-98-2)

Out

none

none

COMErrorHook

COMCallback

COMErrorGetServiceId

COMError\_Name1\_Name2 macros

StartCOMExtensions, InitMessage

none

4

not required, done by the RTE, see [\[7\]](#page-14-8) none

not required, done by the RTE, see [\[7\]](#page-14-8) none

not required, done by the RTE, see [\[7\]](#page-14-8) none

not required, ensured by RTE, see [\[7\]](#page-14-8) SendMessage

**Feature in [\[3\]](#page-14-4) Rationale Related API in [\[3\]](#page-14-4)**

Queued messages not required, done by the RTE, see [\[7\]](#page-14-8) GetMessageStatus

functionality is partly covered by [Com\\_TriggerTransmit](#page-125-5)

AUTOSAR COM module.

Application modes not needed GetComApplicationMode

• [Com\\_IpduGroupStart](#page-102-4) • [Com\\_IpduGroupStop](#page-102-5)

reentrant. See Chapter [8.3.](#page-98-2)

still used in the selection of the transmission mode but there is no

Only I-PDU callouts with a defined AUTOSAR interface are supported by the AUTOSAR COM module. This is to

an own interface for error reporting instead of using error hooks

function of the AUTOSAR COM module will be explicitly defined within the AUTOSAR COM module's

Internal communication not required, ensured by RTE, see [\[7\]](#page-14-8) SendMessage, ReceiveMessage

**Table 7.1: Excluded features of [\[3\]](#page-14-4) in the AUTOSAR COM module**

27 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

avoid proprietary solutions.

Interface to indirect NM not needed I\_MessageTransfer, I\_MessageTime

• [Com\\_Init](#page-100-3) • [Com\\_DeInit](#page-101-3)

group mechanism

signal filtering

specification.

without them

Overlapping messages in an I-PDU no use case, dangerous concept none

Zero size messages it is possible to set up communication

Usage of OIL OIL is not used to configure the

Start and stop of periodic messages no use case, is realized by I-PDU

Reentrancy Not all of the AUTOSAR API calls are

Sender side filtering no use case, the filter conditions are

Error hook routine The AUTOSAR COM module defines

Interface for callback routines The signatures for the used callback

Start-up behavior replaced by

Mapping of an internal message to more than one message data objects

Mapping an only locally send message to both an external send message object and an internal receive message object (1:n splitting mechanism)

M:1 sending; mapping of messages from multiple senders to one and the

Notification mechanisms TASK, FLAG

Network-order message callout CPU-order message callout

(1:n splitting mechanism)

same message object

and EVENT

phase, which is sent by the AUTOSAR COM module respectively, received by AUTOSAR COM module.

The signals sent by the AUTOSAR COM module respectively received by the AU-

<value> This is the normal case: A valid value after initialization

The type uint8[n] is mapped to either [ComSignalType](#page-189-0) UINT8\_N or UINT8\_DYN.c

dThe AUTOSAR COM module shall support endianness conversion for all supported

28 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

signed and unsigned integer data types (see [\[SWS\\_Com\\_00675\]](#page-27-3)).c

**Table 7.2: Possible signal values**

TOSAR COM module could have the values defined in Table [7.2.](#page-0-0)

init value See Chapter [7.3.1.4](#page-36-0) for details. data invalid value See Chapter [7.3.4](#page-47-0) for details.

**Signal value Remark**

<span id="page-27-1"></span>**7.2.3 Endianness Conversion and Sign Extension**

*Upstream requirements:* [SRS\\_Com\\_02078,](#page-22-0) [SRS\\_Com\\_02094](#page-23-0)

dThe AUTOSAR COM module shall support the following data types:

<span id="page-27-0"></span>**7.2.2 Signal Values**

<span id="page-27-3"></span>**[SWS\_Com\_00675]**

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

<span id="page-27-2"></span>**[SWS\_Com\_00007]**

*Upstream requirements:* [SRS\\_Com\\_02078](#page-22-0)

<span id="page-28-2"></span>**[SWS\_Com\_00810]**

<span id="page-28-0"></span>**[SWS\_Com\_00472]**

[SignalEndianness](#page-189-1)).

<span id="page-28-1"></span>**[SWS\_Com\_00674]**

[ComSignalEndianness](#page-189-1).

<span id="page-28-4"></span>**[SWS\_Com\_00829]**

<span id="page-28-3"></span>**[SWS\_Com\_00008]**

conversion.

*Upstream requirements:* [SRS\\_Com\\_02078](#page-22-0)

*Upstream requirements:* [SRS\\_Com\\_02078](#page-22-0)

*Upstream requirements:* [SRS\\_Com\\_02078](#page-22-0)

Chapter 2.4 of [\[3\]](#page-14-4) to signed data types.c

*Upstream requirements:* [SRS\\_Com\\_02086](#page-22-1)

*Upstream requirements:* [SRS\\_Com\\_02086](#page-22-1)

[SignalType](#page-189-0) of the receive signal (sign extension).c

ative values of signed data will be mapped correctly.

Chapter 2.4 of [\[3\]](#page-14-4) to signals of signal groups.c

map it to an n-bytes sized signal.c

dThe AUTOSAR COM module shall treat non-integer data types (e.g. uint8[n] or float32) either like integer data types of the matching size or leave their contents unin-

dThe AUTOSAR COM module shall interpret opaque data as uint8[n] and shall always

For opaque data endianness, conversion has to be configured to OPAQUE (see [Com-](#page-189-1)

dThe AUTOSAR COM module shall extend the endianness conversion defined in

Chapter 2.4 of [\[3\]](#page-14-4) defines the endianness conversion for unsigned data types. The associated configurations can be found in Chapter [10.](#page-148-0) See also [ComSignalType](#page-189-0) and

dThe AUTOSAR COM module shall extend the endianness conversion defined in

AUTOSAR COM handles signals and group signals equally with respect to endianness

dThe AUTOSAR COM module shall extend received data to the size of the [Com-](#page-189-0)

The platform specific representation of signed data has to be taken into account. Neg-

Example: A 10-Bit signed signal is received and copied by [Com\\_ReceiveSignal](#page-108-3) to a 16-Bit signed integer variable. If (-3)decimal is received, the received 10-Bit signal has a

29 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

terpreted in case their [ComSignalEndianness](#page-189-1) is configured to OPAQUE.c

value of 1111111101b. While copying it to the 16-Bit integer variable the value will be

dThe AUTOSAR COM module shall extend the init value ([ComSignalInitValue](#page-189-2)) of

Note that the AUTOSAR COM module will not need to perform sign extensions on sender side as it is guaranteed that the values to be transmitted will always be sign-

dThe AUTOSAR COM module shall not support sign extension for float32 and float64

dThe AUTOSAR COM module shall perform endianness conversion before the I-PDU

dThe AUTOSAR COM module shall perform sign extensions and endianness conver-

dBeside endianness conversion, the AUTOSAR COM module shall not support further conversions for signals with [ComSignalType](#page-189-0) FLOAT32 or FLOAT64. That is endianness conversion shall be supported but complex conversion or normalizations of

30 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

sion before performing filtering and notification detection on receiver side.c

fractions, exponents, signs or bias values shall not be supported.c

extended to 1111111111111101b.

*Upstream requirements:* [SRS\\_Com\\_02086](#page-22-1)

extended. See also [\[SWS\\_Com\\_00785\]](#page-223-1).

*Upstream requirements:* [SRS\\_Com\\_02086](#page-22-1)

*Upstream requirements:* [SRS\\_Com\\_02078](#page-22-0)

For an overview, see Chapter [7.12.](#page-88-0)

*Upstream requirements:* [SRS\\_Com\\_02078](#page-22-0)

*Upstream requirements:* [SRS\\_Com\\_02078,](#page-22-0) [SRS\\_Com\\_02086](#page-22-1)

a signal to the size of its [ComSignalType](#page-189-0).c

<span id="page-29-4"></span>**[SWS\_Com\_00723]**

<span id="page-29-3"></span>**[SWS\_Com\_00579]**

<span id="page-29-0"></span>**[SWS\_Com\_00221]**

callout on sender side.c

<span id="page-29-1"></span>**[SWS\_Com\_00352]**

<span id="page-29-2"></span>**[SWS\_Com\_00580]**

data types.c

<span id="page-30-0"></span>**7.2.4 Filtering**

false.c

<span id="page-30-1"></span>**[SWS\_Com\_00694]**

<span id="page-30-2"></span>**[SWS\_Com\_00695]**

<span id="page-30-3"></span>**[SWS\_Com\_00602]**

that which are defined in [\[3\]](#page-14-4):

• NEW\_IS\_WITHIN

• ONE\_EVERY\_N

• NEW\_IS\_OUTSIDE

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

DIFFERS\_MASKED\_OLD with a fully set mask.

• ALWAYS

• NEVER

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

dThe AUTOSAR COM module shall evaluate each filtering condition to either true or

dThe AUTOSAR COM module shall use filtering mechanisms on sender side for Trans-

The AUTOSAR COM module only provides the following [ComFilterAlgorithm](#page-166-0) of

To reduce complexity the AUTOSAR COM module does not support all filters defined in [\[3\]](#page-14-4). The not supported filters are either obsolete or special cases of other filters. For example, the filter NEW\_IS\_DIFFERENT is a special case of MASKED\_NEW\_

31 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

mission Mode Conditions (TMC) but it shall not filter out signals on sender side.c

For Transmission Mode Selection (TMS) see Chapters [7.3.3.2](#page-40-0) and [7.3.3.3.](#page-43-0)

dThe AUTOSAR COM module shall filter out signals only at receiver side.c

<span id="page-31-0"></span>**[SWS\_Com\_00325]**

[\[SWS\\_Com\\_00439\]](#page-31-2).c

<span id="page-31-1"></span>**[SWS\_Com\_00380]**

<span id="page-31-2"></span>**[SWS\_Com\_00439]**

• ALWAYS

• NEVER

c

OLD.c

• ONE\_EVERY\_N

<span id="page-31-3"></span>**[SWS\_Com\_00764]**

<span id="page-31-4"></span>**[SWS\_Com\_00866]**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

ALWAYS, NEVER or ONE\_EVERY\_N.c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

[Size](#page-186-1) bits of the filter parameters.c

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

dThe AUTOSAR COM module shall support all filter mechanisms listed in [Com-](#page-166-0)[FilterAlgorithm](#page-166-0), considering the exceptions defined in [\[SWS\\_Com\\_00380\]](#page-31-1) and

dFor signals with [ComSignalType](#page-189-0) FLOAT32, FLOAT64, UINT8\_N or UINT8\_DYN, the AUTOSAR COM module shall only support [ComFilterAlgorithm](#page-166-0) configured to

dFor signals with [ComSignalType](#page-189-0) configured to BOOLEAN, the AUTOSAR COM

dFor signals and group signals with [ComBitSize](#page-186-1) configured to 0, the AUTOSAR COM module shall not support the filter algorithm MASKED\_NEW\_DIFFERS\_MASKED\_

dIn case the configured filter condition is MASKED\_NEW\_DIFFERS\_X, MASKED\_ NEW\_EQUALS\_X, NEW\_IS\_OUTSIDE or NEW\_IS\_WITHIN, the AUTOSAR COM module shall calculate the reception filter by using only the least significant [ComBit-](#page-186-1)

32 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

module shall only support [ComFilterAlgorithm](#page-166-0) configured to:

<span id="page-32-1"></span>**[SWS\_Com\_00273]**

<span id="page-32-4"></span>**[SWS\_Com\_00836]**

<span id="page-32-0"></span>**[SWS\_Com\_00132]**

<span id="page-32-2"></span>**[SWS\_Com\_00603]**

<span id="page-32-3"></span>**[SWS\_Com\_00604]**

value for that signal.c

old\_value of filters.

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

process it. See also [\[SWS\\_Com\\_00303\]](#page-33-2).c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

[ComFilterAlgorithm](#page-166-0) also for signed data types.c

group and shall not process it.c

dIf the AUTOSAR COM module filters out a signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall discard that signal and shall not

dIf the AUTOSAR COM module filters out a group signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall discard the whole signal

dThe AUTOSAR COM module shall support the filtering mechanisms as defined in

In the case a filter is evaluated before a send-API has written the corresponding signal, there needs to be a way to determine the filter state of this signal. Some of the filters require a new\_value to evaluate the filter. However, this is only available after the signal has been updated using a send-API. Therefore, it is necessary to define the value used

dThe AUTOSAR COM module shall set the old\_value of the filtering mechanisms for

dUntil the application has not updated the new\_value of the filtering mechanisms for a signal, the AUTOSAR COM module shall use the [ComSignalInitValue](#page-189-2) as the new\_

The next two requirements clarify the definitions of [\[3\]](#page-14-4) according to the update of the

33 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

by the filter for new\_value in the period before the first send takes place.

each signal to the [ComSignalInitValue](#page-189-2) during start-up. See also [\[3\]](#page-14-4).c

<span id="page-33-1"></span>**[SWS\_Com\_00302]**

<span id="page-33-2"></span>**[SWS\_Com\_00303]**

<span id="page-33-0"></span>**[SWS\_Com\_00231]**

<span id="page-33-3"></span>**[SWS\_Com\_00793]**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

value has passed the filter criteria.c

c

TOSAR COM module shall

old\_value (as defined in [\[3\]](#page-14-4)).c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

into old\_value (as defined in [\[3\]](#page-14-4)).c

dIf the AUTOSAR COM module evaluates a filter for a signal to true, (value is not filtered out) then the AUTOSAR COM module shall place the value of that signal into

dWhen a value is being filtered, if the filter does not allow the passage of the value (i.e. the filter evaluates to false) then the AUTOSAR COM module shall not place that value

dIn the case of [ComFilterAlgorithm](#page-166-0) is configured to ONE\_EVERY\_N, the AU-

Configuring [ComFilterAlgorithm](#page-166-0) to ONE\_EVERY\_N for a signal has the effect that the signal is passed by the filter (i.e. the filter returns true) once every PERIOD calls of the filter. If the OFFSET parameter is zero then the first time the filter is used the signal is allowed to pass (i.e. filter returns true). If the OFFSET is greater than zero

In case the I-PDU is started by [Com\\_IpduGroupStart](#page-102-4) with parameter initialize set to

dFor a signal with a configured reception filter MASKED\_NEW\_DIFFERS\_MASKED\_ OLD, the AUTOSAR COM module shall treat the first value received for this signal after a reception deadline monitoring timeout occurred for this signal the same way as if the

34 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

• set OCCURRENCE to zero when OCCURRENCE == PERIOD

For definition of OCCURRENCE, FILTER, OFFSET and PERIOD see [\[3\]](#page-14-4).

then more than one signal must pass through the filter before it returns true.

This definition exists to clarify the description of the ONE\_EVERY\_N filter in [\[3\]](#page-14-4).

The associated configuration items can be found in Chapter [10,](#page-148-0) see [ComFilter](#page-165-1).

true, the OCCURRENCE is also set to zero, see [\[SWS\\_Com\\_00787\]](#page-51-2).

• set FILTER to true, when OCCURRENCE == OFFSET

• increment OCCURRENCE after filter processing

Hence, the AUTOSAR COM module will let pass any value for the filter MASKED\_ NEW\_DIFFERS\_MASKED\_OLD after an RX deadline timeout for the associated I-

The AUTOSAR COM module provides an integrated Signal Gateway for forwarding

The routing relations are be statically configured via the [ComGwMapping](#page-207-1) configuration

As shown in Figure [7.3](#page-90-0) and Figure [7.4,](#page-91-1) the integrated Signal Gateway acts as a receiver for all signals or group signals which are configured as a source for gatewayed signals.

After the Signal Gateway received signal or group signals for routing, it acts immediately as a sender for these signals or group signals respectively. This is shown in Figure [7.2](#page-89-0) and Figure [7.4.](#page-91-1) The signal processing does not differ if the integrated Signal Gateway forwards a signal / group signal or if a Software Component sends it.

Since the gateway relations are statically configured, an optimized Signal Gateway might skip some processing stages for concrete configurations. For example, the endianness conversion is not necessary in certain cases. Of course, such optimizations should not lead to any different logical behavior or different representations on the target bus. Optimizations may only be introduced to increase the Signal Gateway's

As shown in Figure [7.3](#page-90-0) a received signal or group signal might be received on the local

Figure [7.2](#page-89-0) and Figure [7.3](#page-90-0) show shadow buffers only for group signals that are received by the RTE. The integrated Signal Gateway has of course to ensure to handle group signals consistently but there is no predetermined way in which this must be imple-

dThe Signal Gateway of the AUTOSAR COM module shall scale down to no size if no

35 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ECU and be a source for a gateway action at the same time.

PDU.

container.

performance.

mented.

<span id="page-34-1"></span>**[SWS\_Com\_00370]**

*Upstream requirements:* [SRS\\_GTW\\_06064](#page-24-0)

signal routing functionality is needed.c

<span id="page-34-0"></span>**7.2.5 Signal Gateway**

signals and group signals in a 1:n manner.

<span id="page-35-0"></span>**7.3 Normal Operation**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-1)

the update-bits (see [\[SWS\\_Com\\_00117\]](#page-36-5)).c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-1)

This chapter describes the actions that will be performed during [Com\\_Init](#page-100-3).

dThe AUTOSAR COM module shall initialize each I-PDU during execution of [Com\\_-](#page-100-3) [Init](#page-100-3), firstly byte wise with the [ComTxIPduUnusedAreasDefault](#page-180-0) value and then bit wise according to initial values ([ComSignalInitValue](#page-189-2)) of the contained signals and

The C initialization code, also known as start-up code, initializes global and static variables with the initial values. It must be executed before any call of an AUTOSAR COM

dThe AUTOSAR COM module's initialization function [Com\\_Init](#page-100-3) shall initialize all in-

This initialization chapter is not complete. Details about initialization of some AU-TOSAR COM module's features are described within the different feature chapters.

dThe AUTOSAR COM module shall fill not used areas within an I-PDU with a value determined by configuration parameter [ComTxIPduUnusedAreasDefault](#page-180-0) e.g. 0xFF.c

36 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ternal data that is not yet initialized by the start-up code e.g. C-structs.c

<span id="page-35-4"></span>**7.3.1.3 Initialization of Not Used Areas of an I-PDU**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-19-1) [SRS\\_Com\\_02042](#page-21-1)

<span id="page-35-1"></span>**7.3.1 Start-Up Behavior**

<span id="page-35-7"></span>**[SWS\_Com\_00217]**

<span id="page-35-2"></span>**7.3.1.1 Preconditions**

module's service.

<span id="page-35-3"></span>**7.3.1.2 Initialization**

<span id="page-35-6"></span>**[SWS\_Com\_00128]**

<span id="page-35-5"></span>**[SWS\_Com\_00015]**

<span id="page-36-0"></span>**7.3.1.4 Initialization of Signals and Update-Bits**

dThe AUTOSAR COM module shall initialize each signal of n-bit sized signal type on sender and receiver side with the lower n-bits of its configuration parameter [ComSig-](#page-189-2)

The configured [ComSignalInitValue](#page-189-2) is also used for the initialization of the signal

The [ComSignalInitValue](#page-189-2) of a signal can be identical to its [ComSignalDataIn-](#page-189-3)

dThe AUTOSAR COM module shall clear all update-bits during initialization. See also

dBy default, all I-PDU groups shall be in the state stopped and they shall not be started

The AUTOSAR COM module provides the API function [Com\\_DeInit](#page-101-3) for deinitialization of the COM layer. This means, after de-initialization of the layer, no communication via the AUTOSAR COM module is possible and all started I-PDU groups

This chapter defines the signal flow in the AUTOSAR COM module. It further defines [t](#page-40-0)he different transmission modes provided by the AUTOSAR COM module. Chapter

37 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-19-1) [SRS\\_Com\\_02030,](#page-20-0) [SRS\\_Com\\_02058](#page-22-3)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-1)

in the related I-PDU; see [\[SWS\\_Com\\_00217\]](#page-35-7).

<span id="page-36-1"></span>**7.3.1.5 Initialization of I-PDU Groups**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

automatically by a call to [Com\\_Init](#page-100-3).c

are stopped, see also [\[SWS\\_Com\\_00129\]](#page-101-1).

<span id="page-36-3"></span>**7.3.3 Communication Modes**

[validValue](#page-189-3). These can be different for each signal.

<span id="page-36-4"></span>**[SWS\_Com\_00098]**

[nalInitValue](#page-189-2).c

<span id="page-36-5"></span>**[SWS\_Com\_00117]**

[\[SWS\\_Com\\_00059\]](#page-79-2).c

<span id="page-36-6"></span>**[SWS\_Com\_00444]**

<span id="page-36-2"></span>**7.3.2 De-Initialization**

[7.3.3.2](#page-40-0) defines a mechanism to switch between two transmission modes for one I-PDU.

Exemplary communication use cases that the AUTOSAR COM module can deal with

The AUTOSAR COM module supports several transfer properties for signals and several transmission modes for I-PDUs. The definitions in this chapters are based on and

dAt any send request of a signal with [ComTransferProperty](#page-189-4) TRIGGERED assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNum-](#page-203-0)

dAt any send request of a signal with [ComTransferProperty](#page-189-4) TRIGGERED\_WITH-OUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the

dAt a send request of a signal with [ComTransferProperty](#page-189-4) TRIGGERED\_ON\_ CHANGE assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, the AU-TOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-203-0) plus one transmissions of the assigned I-PDU, if the new sent signal differs to the locally stored (last sent or init) in length or

38 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The replication of signals is defined in Chapter [7.3.3.4.](#page-45-0)

<span id="page-37-0"></span>**7.3.3.1 Transfer Properties and I-PDU Transmission Mode**

are to be completed with the definitions in Chapter 2.3.3 of [\[3\]](#page-14-4).

[berOfRepetitions](#page-203-0) plus one transmissions of the assigned I-PDU.c

are shown in Chapter [B.](#page-231-0)

**7.3.3.1.1 Signals**

<span id="page-37-1"></span>**[SWS\_Com\_00330]**

<span id="page-37-3"></span>**[SWS\_Com\_00767]**

<span id="page-37-2"></span>**[SWS\_Com\_00734]**

value.c

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

latest) initiate one transmission of the assigned I-PDU.c

<span id="page-38-2"></span>**[SWS\_Com\_00768]**

<span id="page-38-0"></span>**[SWS\_Com\_00762]**

array types, e.g. UINT8\_N.

[ComTxModeMode](#page-202-0) NONE.c

<span id="page-38-1"></span>**[SWS\_Com\_00135]**

[Transmit](#page-125-5).

send user data.

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

[ComTxModeMode](#page-202-0) PERIODIC or MIXED.

and group signals with [ComBitSize](#page-186-1) configured to 0.c

dAt a send request of a signal with [ComTransferProperty](#page-189-4) TRIGGERED\_ON\_ CHANGE\_WITHOUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-202-0) DI-RECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if the new sent

dThe AUTOSAR COM module shall not support the transfer properties TRIGGERED\_ ON\_CHANGE and TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION for signals

The support of the transfer properties TRIGGERED\_ON\_CHANGE and TRIGGERED\_ ON\_CHANGE\_WITHOUT\_REPETITION is not restricted to certain signal types. Hence, they are supported for all possible signal types. This includes even the byte

The details of the transmission replication mechanism are specified in Chapter [7.3.3.4.](#page-45-0)

dThe AUTOSAR COM module shall not initiate transmissions for I-PDUs that have the

It is possible to request I-PDUs with [ComTxModeMode](#page-202-0) NONE via [Com\\_Trigger-](#page-125-5)

A pending signal associated with an I-PDU is transmitted if the I-PDU's transmission is triggered for any reason. For example, if a signal with [ComTransferProperty](#page-189-4) TRIG-GERED within the same I-PDU is sent or the I-PDU sending is scheduled because of

The bus-timing of I-PDUs can be controlled by send requests of the users (e.g. RTE, SwCluC) in combination with the transmission mode and the transfer property as described above. Additionally, the PDU Router, especially in case of FlexRay and LIN, can control it with the service [Com\\_TriggerTransmit](#page-125-5). In the latter case, the PDU

The function [Com\\_TriggerTransmit](#page-125-5) can be called for any I-PDU regardless of its transmission mode. This allows LIN and FlexRay to use all the available transmission modes, particularly for sporadic communication. The NM also uses this mechanism to

39 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Router requests I-PDUs to be sent from the AUTOSAR COM module.

signal differs to the locally stored (last sent or init) in length or value.c

In AUTOSAR COM also signal groups and group signals may have a transfer property, defining in combination with the transmission mode, if the I-PDU is sent out in case of

dAt any send request of a signal group with [ComTransferProperty](#page-192-0) TRIGGERED assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTx-](#page-203-0)

dAt any send request of a signal group with [ComTransferProperty](#page-192-0) TRIGGERED\_ WITHOUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall initiate one transmission of the assigned

dRegarding signal groups with [ComTransferProperty](#page-192-0) TRIGGERED\_ON\_CHANGE which do not contain any signals that have an own [ComTransferProperty](#page-200-0) config-

At any send request of such a signal group assigned to an I-PDU with [ComTxMode-](#page-202-0)[Mode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-203-0) plus one transmissions of the assigned I-PDU, if at least one new sent group signal differs to the

dRegarding signal groups with [ComTransferProperty](#page-192-0) TRIGGERED\_ON\_CHANGE which contain any signals that have an own [ComTransferProperty](#page-200-0) configured:

At any send request of such a signal group assigned to an I-PDU with [ComTxMode-](#page-202-0)[Mode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate [ComTxModeNumberOfRepetitions](#page-203-0) plus one transmissions of the assigned I-PDU, if at least one new sent group signal configured with [ComTransferProperty](#page-200-0) TRIGGERED\_ON\_CHANGE differs to the locally

40 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ModeNumberOfRepetitions](#page-203-0) plus one transmissions of the assigned I-PDU.c

an update of a signal group or group signal, respectively.

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

I-PDU within the next main function at the latest.c

locally stored (last sent or init) in length or value.c

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

stored (last sent or init) in length or value.c

<span id="page-39-4"></span>**7.3.3.1.2 Signal Groups**

<span id="page-39-0"></span>**[SWS\_Com\_00741]**

<span id="page-39-3"></span>**[SWS\_Com\_00769]**

<span id="page-39-1"></span>**[SWS\_Com\_00742]**

<span id="page-39-2"></span>**[SWS\_Com\_00743]**

ured:

<span id="page-40-3"></span>**[SWS\_Com\_00770]**

value.c

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

dAt a send request of a signal group with [ComTransferProperty](#page-192-0) TRIGGERED\_ ON\_CHANGE\_WITHOUT\_REPETITION assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if at least one new sent group signal differs to the locally stored (last sent or init) in length or

I-PDUs carry signals. Because an I-PDU can contain more than one signal, in the following, a method is defined to derive the I-PDU's transmission mode from the state

The AUTOSAR COM module allows configuring statically two different transmission modes for each I-PDU (see [\[SWS\\_Com\\_00032\]](#page-42-0)). The transmission mode of an I-PDU that is valid at a specific point in time is selected using only the values of the signals

The signals of one I-PDU that contribute to the selection of one of the two transmission modes as well as the conditions used for the selection of the transmission mode are

For the selection of the transmission mode, the AUTOSAR COM module treats group

dFor the evaluation of a TMS, the AUTOSAR COM module shall take all those (group) signals into account whose configuration include a configured [ComFilter](#page-165-1) container.

If a signal of an I-PDU with [ComIPduDirection](#page-172-0) configured to SEND has a configuration container [ComFilter](#page-165-1) included, the signal is named to contribute to the TMS of this I-PDU. If the configuration container for that signal has no assigned configuration

dIf no signal within an I-PDU contributes to the calculation of the TMS, then the AU-

41 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

See included containers of [ComSignal](#page-186-2) and [ComGroupSignal](#page-194-1).c

container [ComFilter](#page-165-1), then it does not contribute to a TMS.

*Upstream requirements:* [SRS\\_Com\\_02084,](#page-22-4) [SRS\\_Com\\_02041](#page-21-2)

TOSAR COM module shall evaluate the TMS of this I-PDU as true.c

<span id="page-40-0"></span>**7.3.3.2 Selection of the Transmission Mode for one specific I-PDU**

of the signals that are contained in one specific I-PDU.

configured statically, see [\[SWS\\_Com\\_00676\]](#page-40-1).

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

that are mapped to this I-PDU.

signals like normal signals.

<span id="page-40-1"></span>**[SWS\_Com\_00676]**

<span id="page-40-2"></span>**[SWS\_Com\_00677]**

<span id="page-41-0"></span>**[SWS\_Com\_00678]**

<span id="page-41-1"></span>**[SWS\_Com\_00679]**

<span id="page-41-3"></span>**[SWS\_Com\_00605]**

<span id="page-41-2"></span>**[SWS\_Com\_00245]**

<span id="page-41-4"></span>**[SWS\_Com\_00763]**

<span id="page-41-5"></span>**[SWS\_Com\_00813]**

[Group](#page-110-5).c

[Type](#page-189-0).c

*Upstream requirements:* [SRS\\_Com\\_02084](#page-22-4)

*Upstream requirements:* [SRS\\_Com\\_02084](#page-22-4)

*Upstream requirements:* [SRS\\_Com\\_02084](#page-22-4)

*Upstream requirements:* [SRS\\_Com\\_02084](#page-22-4)

the signals that contribute to the TMS.

nificant [ComBitSize](#page-186-1) bits only.c

I-PDU. See definition of TMS above.c

*Upstream requirements:* [SRS\\_Com\\_02084,](#page-22-4) [SRS\\_Com\\_02041](#page-21-2)

*Upstream requirements:* [SRS\\_Com\\_02084,](#page-22-4) [SRS\\_Com\\_02041](#page-21-2)

the AUTOSAR COM module shall evaluate the TMS as false.c

then the AUTOSAR COM module shall evaluate the TMS as true.c

dIf the AUTOSAR COM module evaluates the TMC of a contributing signal as true,

dIf the AUTOSAR COM module evaluates no TMC of a contributing signal as true, then

dThe AUTOSAR COM module shall define a Transmission Mode Selector, for each

dThe AUTOSAR COM module shall re-calculate the TMS for an I-PDU, after a contained signal was updated by a call to [Com\\_SendSignal](#page-105-5) or [Com\\_SendSignal-](#page-110-5)

dFor the calculation of the transmission mode with the configured condition MASKED\_ NEW\_DIFFERS\_MASKED\_OLD, the AUTOSAR COM module shall use the least sig-

dFor the calculation of the transmission mode with a configured condition MASKED\_ NEW\_DIFFERS\_X, MASKED\_NEW\_EQUALS\_X, NEW\_IS\_OUTSIDE or NEW\_IS\_ WITHIN, the AUTOSAR COM module shall use all bits of the configured [ComSignal-](#page-189-0)

Note that a signal with [ComFilterAlgorithm](#page-166-0) configured to ALWAYS, will always set the TMS of the respective I-PDU to true. Therefore, care must be taken when defining

42 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-42-0"></span>**[SWS\_Com\_00032]**

<span id="page-42-5"></span>**[SWS\_Com\_00799]**

<span id="page-42-1"></span>**[SWS\_Com\_00238]**

<span id="page-42-2"></span>**[SWS\_Com\_00239]**

<span id="page-42-3"></span>**[SWS\_Com\_00244]**

<span id="page-42-4"></span>**[SWS\_Com\_00495]**

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

Transmit caused by mode change.c

mode PERIODIC and MIXED.c

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

caused the transmission mode switch.c

I-PDU.c

PDU.c

[\[3\]](#page-14-4).c

*Upstream requirements:* [SRS\\_Com\\_02082,](#page-22-5) [SRS\\_Com\\_02084](#page-22-4)

*Upstream requirements:* [SRS\\_Com\\_02082,](#page-22-5) [SRS\\_Com\\_02084](#page-22-4)

dIf the TMS of an I-PDU evaluates to true, then the AUTOSAR COM module shall use the [ComTxModeMode](#page-202-0) defined in configuration container [ComTxModeTrue](#page-205-2) for that

dIf the TMS for an I-PDU evaluates to false, then the AUTOSAR COM module shall use the [ComTxModeMode](#page-202-0) defined in configuration container [ComTxModeFalse](#page-205-3) for that I-

dIn each of the two TMS states, the rules for combination of transfer properties of signals and transmission modes of I-PDUs shall apply as defined in Chapter 2.3 of

dWhen the TMS state of an I-PDU changes, the AUTOSAR COM module shall use the now valid transmission mode immediately (within the next main function at the latest). That means, first the AUTOSAR COM module shall perform the mode change and after that, the AUTOSAR COM module shall execute any resulting calls to PduR\_Com

dIf a change of the TMS causes a change of the transmission mode for an I-PDU, then the AUTOSAR COM module shall restart the timer for the cycle time of the transmission

dWhen a call to [Com\\_SendSignal](#page-105-5) or [Com\\_SendSignalGroup](#page-110-5) results into a change of the transmission mode of a started I-PDU to the transmission mode PERIODIC or MIXED, then the AUTOSAR COM module shall start the first transmission immediately with respect to the minimum delay time, i.e. it shall call PduR\_ComTransmit within the next main function at the latest where minimum delay time elapsed. The transmission shall be initiated regardless of the transfer property of the signal or signal group that

43 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The [ComTxModeTimeOffset](#page-204-0) is not respected. It is only respected by explicit I-PDU transmission mode switches, for example by [Com\\_IpduGroupStart](#page-102-4) or [Com\\_-](#page-124-3)

dIf a change of the TMS causes a change to the transmission mode DIRECT, an immediate (within the next main function at the latest unless shifted due to the MDT) direct /

The above requirement clarifies the behavior in case the TMS-switch to [ComTxMode-](#page-202-0)[Mode](#page-202-0) DIRECT was triggered by a signal with [ComTransferProperty](#page-189-4) PENDING.

If the [ComTxModeMode](#page-202-0) of an I-PDU is configured to NONE no transmission will be initiated by AUTOSAR COM. This can be used to prevent transmitting an I-PDU, for

dThe AUTOSAR COM module shall send out an I-PDU at most once within one call of

After a send request from the user (e.g. RTE or SwCluC) for a specific signal, the signal is written to the appropriate I-PDU buffer as defined by configuration, and the selection of the transmission mode of the I-PDUs is done according to Chapter [7.3.3.2.](#page-40-0)

44 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Figure [7.1](#page-44-0) shows the signal flow (Conditions are the same as Filters in [\[3\]](#page-14-4)):

See also Figure [B.6.](#page-233-1)

[SwitchIpduTxMode](#page-124-3).

<span id="page-43-1"></span>**[SWS\_Com\_00582]**

<span id="page-43-2"></span>**[SWS\_Com\_00478]**

[Com\\_MainFunctionTx](#page-134-4).c

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

example in case the TMS evaluates to false.

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

n-times transmission to the underlying layer shall be initiated.c

<span id="page-43-0"></span>**7.3.3.3 Signal Flow and Transmission Mode Selection**

<span id="page-44-0"></span>**Figure 7.1: Logical signal flow in the AUTOSAR COM module shown for two signals**

45 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**(Signal1 and Signal2) that are mapped to one I-PDU (IPDUk)**

<span id="page-45-0"></span>**7.3.3.4 Replication of Signal Transmission Requests**

parameter [ComTxModeNumberOfRepetitions](#page-203-0).

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02080](#page-22-6)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

<span id="page-45-3"></span>**[SWS\_Com\_00467]**

transmission mode of [\[3\]](#page-14-4).

<span id="page-45-1"></span>**[SWS\_Com\_00279]**

at the latest.c

See also Use case [B.4.](#page-234-0)

<span id="page-45-2"></span>**[SWS\_Com\_00305]**

request are received.c

request can safely be ignored.

The number of repetitions of transmission requests in the [ComTxModeMode](#page-202-0) DIRECT or MIXED for a send request by the user (e.g. RTE or SwCluC) is defined by configuration

dIf [ComRetryFailedTransmitRequests](#page-155-0) is not set to true and an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED and [ComTxModeNumberOfRepetitions](#page-203-0) set to 0 is triggered for sending, the AUTOSAR COM module shall invoke PduR\_Com Transmit for this I-PDU just once, independently of the result of the confirmation.c

Configuring [ComTxModeNumberOfRepetitions](#page-203-0) to 0 imitates the original direct

dIf a new send request is received from the user (e.g. RTE or SwCluC) while sending n transmissions belonging together (e.g. after the 3rd of 5 repetitions, see [\[SWS\\_Com\\_00305\]](#page-45-2)) the AUTOSAR COM module shall cancel the outstanding transmission repetitions and start processing the new request within the next main function

dIn case of sending an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED and [ComTx-](#page-203-0)[ModeNumberOfRepetitions](#page-203-0) greater than 0, the AUTOSAR COM module shall call PduR\_ComTransmit periodically, with period [ComTxModeRepetitionPeriod](#page-203-1) until [ComTxModeNumberOfRepetitions](#page-203-0) plus one successful confirmations for this send-

[\[SWS\\_Com\\_00305\]](#page-45-2) assumes that CAN does not have a queue for these I-PDUs. There is a race condition in the interaction between the CAN driver, interface and hardware that may cause an extra transmission to occur in certain unlikely circumstances.

If the underlying layer returns E\_NOT\_OK while an N-Times transmission is in progress, this error notification will be ignored, unless [ComRetryFailedTransmitRequests](#page-155-0) is set to true (see also [\[SWS\\_Com\\_00773\]](#page-46-1)). As [\[SWS\\_Com\\_00305\]](#page-45-2) specifies, only confirmed transmissions are counted for the N-Times transmission, erroneous send

46 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

If the N-Times transmission is requested in transmission mode MIXED after a cyclic transmission of the MIXED transmission mode with a pending confirmation, the confirmation of the cyclic transmission will be assigned to the N-Times transmission. In this case, only n-1 transmissions of the new value of the N-Times request are observed. The transmission deadline monitoring timer will then be reset earliest after the N-Times request is completed. This must be respected when configuring the transmission deadline monitoring timer in conjunction with the MIXED transmission mode and N-Times

dIf within the transmission mode MIXED an N-Times transmission request overlaps with the cyclic part of the mixed transmission the cyclic transmission shall be counted

dIf a transmission deadline monitoring timeout occurs before the N-Times transmission is complete, then the AUTOSAR COM module shall not initiate further transmissions

The minimum delay time will always be taken into account as defined in Chapter 2.3.4

To avoid bursts in start-up a time offset can be configured per I-PDU. See [ComTxMod-](#page-204-0)

The time between two repetitions is configured by configuration parameter [ComTxMod-](#page-203-1)

If the transmission mode change leads to the start of the MIXED transmission mode by sending a triggered signal and [ComTxModeNumberOfRepetitions](#page-203-0) is configured greater than or equal to 1, then there will be at least [ComTxModeNumberOfRepe](#page-203-0)[titions](#page-203-0) plus one transmission requests to the PDU Router at the beginning of the

dIf [ComRetryFailedTransmitRequests](#page-155-0) is set to true, the return value of PduR\_ ComTransmit shall be evaluated. If the return value of PduR\_ComTransmit is not equal

47 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

MIXED transmission mode. See also [\[SWS\\_Com\\_00305\]](#page-45-2).

<span id="page-46-0"></span>**7.3.3.5 Retry Failed Transmission Requests**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

as the corresponding transmission of the N-Times transmission request.c

transmission.

<span id="page-46-3"></span>**[SWS\_Com\_00494]**

<span id="page-46-2"></span>**[SWS\_Com\_00392]**

of [\[3\]](#page-14-4).

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

for this N-Times transmission.c

[eTimeOffset](#page-204-0) for details.

[eRepetitionPeriod](#page-203-1).

<span id="page-46-1"></span>**[SWS\_Com\_00773]**

to E\_OK, the AUTOSAR COM Module shall invoke PduR\_ComTransmit for the not sent

[\[SWS\\_Com\\_00773\]](#page-46-1) may lead to multiple retries for the same failed transmission request. [\[SWS\\_Com\\_00773\]](#page-46-1) is not affected by transmission mode changes. [\[SWS\\_Com\\_00773\]](#page-46-1) has no influence on a potential repetition period. Any repetitions

dThe AUTOSAR COM module shall start the transmission deadline monitoring independently of possible retries. Subsequent retries shall not affect transmission deadline

dIf [ComRetryFailedTransmitRequests](#page-155-0) is set to true and a transmission deadline monitoring timeout occurs for an I-PDU, the AUTOSAR COM module shall expire any

dThe cycle timer for a cyclic transmission shall always start with the first transmit at-

The AUTOSAR COM module provides the possibility for the sender to indicate that it is not able to provide a valid value for a corresponding signal, for example in case a sensor is faulty. The AUTOSAR COM module allows defining a [ComSignalDataIn-](#page-189-3)

48 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

I-PDU again within the next [Com\\_MainFunctionTx](#page-134-4).c

will occur as if no retry had taken place.

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

pending transmission request for this I-PDU.c

<span id="page-47-1"></span>**[SWS\_Com\_00774]**

<span id="page-47-2"></span>**[SWS\_Com\_00775]**

<span id="page-47-3"></span>**[SWS\_Com\_00776]**

<span id="page-47-0"></span>**7.3.4 Signal Invalidation**

[validValue](#page-189-3) during configuration.

tempt.c

monitoring.c

If the I-PDU is updated in between, the new data will be sent.

<span id="page-48-0"></span>**7.3.4.1 Transmission of an Invalidated Signal**

The data invalid values are configured per [ComGroupSignal](#page-194-1).

dBy a call to [Com\\_InvalidateSignal](#page-119-4), the AUTOSAR COM module shall perform internally a [Com\\_SendSignal](#page-105-5) with the configured [ComSignalDataInvalidValue](#page-189-3).c

The [ComTransferProperty](#page-189-4) and the transmission mode determine the transmission of the [ComSignalDataInvalidValue](#page-189-3) on the bus. The internally performed [Com\\_-](#page-105-5) [SendSignal](#page-105-5) with the data invalid value leads to data invalid value to be used as

The VFB defines only one attribute for a complex data type. Therefore, the best mapping of an invalidated complex data type to an invalidated signal group is to invalidate all group signals of a signal group. Therefore, the user (e.g. RTE or SwCluC) can also request to invalidate the complete signal group by a call to [Com\\_InvalidateSig-](#page-120-4)

dIf the configured [ComSignalDataInvalidValue](#page-189-3) is received for a signal and the [ComDataInvalidAction](#page-187-0) is configured to NOTIFY for this signal, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) via the configured [<Co](#page-140-2)[mUser\\_CbkInv>](#page-140-2) function. In this case, no other signal processing like filtering or

The reception deadline monitoring timer is also restarted in case of receiving an invalid

dIf the configured [ComSignalDataInvalidValue](#page-189-3) is received for a signal and the [ComDataInvalidAction](#page-187-0) is configured to REPLACE for this signal, the AUTOSAR COM module shall replace the signal's value by its configured [ComSignalInitValue](#page-189-2). After the replacement, the normal signal processing like filtering and notification shall take place as if the [ComSignalInitValue](#page-189-2) would have been received instead of the

49 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Upstream requirements:* [SRS\\_Com\\_02077](#page-22-7)

current value for filters and TMS.

<span id="page-48-1"></span>**7.3.4.2 Reception of an Invalidated Signal**

the normal signal indication shall take place.c

signal or signal group, see [\[SWS\\_Com\\_00738\]](#page-61-4).

[ComSignalDataInvalidValue](#page-189-3).c

*Upstream requirements:* [SRS\\_Com\\_02079,](#page-22-8) [SRS\\_Com\\_02087](#page-23-1)

*Upstream requirements:* [SRS\\_Com\\_02079](#page-22-8)

<span id="page-48-2"></span>**[SWS\_Com\_00099]**

[nalGroup](#page-120-4).

<span id="page-48-3"></span>**[SWS\_Com\_00680]**

<span id="page-48-4"></span>**[SWS\_Com\_00681]**

<span id="page-49-0"></span>**[SWS\_Com\_00682]**

<span id="page-49-3"></span>**[SWS\_Com\_00683]**

<span id="page-49-1"></span>**[SWS\_Com\_00717]**

<span id="page-49-2"></span>**[SWS\_Com\_00718]**

signal objects.c

signals.c

*Upstream requirements:* [SRS\\_Com\\_02079](#page-22-8)

*Upstream requirements:* [SRS\\_Com\\_02087](#page-23-1)

*Upstream requirements:* [SRS\\_Com\\_02079](#page-22-8)

*Upstream requirements:* [SRS\\_Com\\_02079](#page-22-8)

respectively into the shadow buffer.

dIf the configured [ComSignalDataInvalidValue](#page-196-0) is received for at least one group signal of a signal group and the [ComDataInvalidAction](#page-191-1) is configured to NOTIFY for this signal group, the AUTOSAR COM module shall notify the users (e.g. RTE, Sw CluC) via the configured [<ComUser\\_CbkInv>](#page-140-2) function. In this case, no other signal

dIf the configured [ComSignalDataInvalidValue](#page-196-0) is received for at least one group signal of a signal group and the [ComDataInvalidAction](#page-191-1) is configured to REPLACE for this signal group, the AUTOSAR COM module shall replace all group signals of this signal group by their configured [ComSignalInitValue](#page-197-0) values. After the replacement, the normal signal group / group signal processing like reception notification shall take place as if the [ComSignalInitValue](#page-197-0) would have been received for all group

dIf the configured [ComSignalDataInvalidValue](#page-189-3) is received for a signal and its [ComDataInvalidAction](#page-187-0) is configured to NOTIFY, the AUTOSAR COM module shall

The next call to [Com\\_ReceiveSignal](#page-108-3) will return the last valid received signal or the

dIf the configured [ComSignalDataInvalidValue](#page-196-0) is received for at least one group signal of a signal group and its [ComDataInvalidAction](#page-191-1) is configured to NOTIFY, the AUTOSAR COM module shall not store any of the received group signals into the

The next call to [Com\\_ReceiveSignalGroup](#page-111-5) will copy the last valid received group signals or the [ComSignalInitValue](#page-197-0) in case the signal group was not received yet

50 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

not store the received [ComSignalDataInvalidValue](#page-189-3) into the signal object.c

[ComSignalInitValue](#page-189-2) in case no signal was received yet respectively.

group / group signal processing like the normal indication shall take place.c

<span id="page-50-0"></span>**7.3.5 Handling of I-PDUs**

<span id="page-50-2"></span>**[SWS\_Com\_00771]**

to.c

COM module.

<span id="page-50-1"></span>**7.3.5.1 I-PDU Group Definitions**

For an I-PDU group the following rules apply:

1. An I-PDU can belong to any I-PDU group.

implicitly (see [\[SWS\\_Com\\_00840\]](#page-51-3)).

ceive), see [\[SWS\\_Com\\_00871\]](#page-226-3).

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

be resolved at configuration time.

therefore they are started implicitly:

2. An I-PDU is active (started) if it belongs to a started I-PDU group (see [\[SWS\\_Com\\_00771\]](#page-50-2)) or it does not belong to any I-PDU group and it was started

4. I-PDU groups may contain only I-PDUs of the same direction (i.e. send or re-

Rules 1 and 3 are supported by the COM configuration. The maximum number of

dAn I-PDU is active (started) if at least one I-PDU group is active (started) it belongs

For the AUTOSAR COM module, the nesting of I-PDU groups is purely conceptual and must be resolved by an appropriate configuration and / or usage of the AUTOSAR

For example, if an I-PDU "BUS1 RX Function1" belongs to I-PDU group "BUS1 RX" and I-PDU group "BUS1 RX" is included in I-PDU group "BUS1" then I-PDU "BUS1 RX Function1" must also be included in I-PDU group "BUS1". Such dependencies need to

Once again, the COM module does not know or handle any grouping of I-PDUs. Any I-PDU grouping must be handled either via configuration or by the calling module.

Further, it is expected that the complete state handling of I-PDU groups is done outside of the AUTOSAR COM module, e.g. within the Basic Software Mode Manager. In case of a state change, the module managing the I-PDU group states consistently starts or stops the I-PDU groups via [Com\\_IpduGroupStart](#page-102-4) and [Com\\_IpduGroupStop](#page-102-5).

The state of I-PDUs that are not assigned to any I-PDU group cannot be changed,

51 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

3. The maximum number of I-PDU groups is pre-compile configurable.

supported I-PDU groups can be configured via [ComSupportedIPduGroups](#page-155-1).

<span id="page-51-3"></span>**[SWS\_Com\_00840]**

rameter Initialize set to true.c

<span id="page-51-0"></span>**7.3.5.2 Starting of I-PDU Groups**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

configured [ComFirstTimeout](#page-187-1)

4. all included update-bits shall be cleared

the I-PDU activation

c

See also Chapter [7.3.5.2.](#page-51-0)

<span id="page-51-1"></span>**[SWS\_Com\_00114]**

See also Table [7.4.](#page-0-0)

<span id="page-51-2"></span>**[SWS\_Com\_00787]**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

to any I-PDU group, such an I-PDU can never be stopped.

permit to transmit / receive its signals and signal groups.c

always initialize the following attributes of this I-PDU:

dIf an I-PDU is not assigned to any I-PDU group, the AUTOSAR COM shall start this I-PDU within [Com\\_Init](#page-100-3) as if it would be started by [Com\\_IpduGroupStart](#page-102-4) with pa-

Since the AUTOSAR COM never stops such an I-PDU implicitely and it is not assigned

By default all I-PDU groups are stopped, see [\[SWS\\_Com\\_00444\]](#page-36-6). A call to [Com\\_-](#page-102-4)

dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4), the AUTOSAR COM module shall

dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4), the AUTOSAR COM module shall

1. [ComMinimumDelayTime](#page-179-0) of I-PDUs in transmission mode DIRECT or MIXED

2. restart all reception deadline monitoring timers for all signals with a non-zero

3. cancel all transmission deadline monitoring timers and use [ComFirstTimeout](#page-187-1) (if configured) as value when a transmission timer is started the first time after

5. reset OCCURRENCE of filters with [ComFilterAlgorithm](#page-166-0) ONE\_EVERY\_N

52 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[IpduGroupStart](#page-102-4) starts an I-PDU group if it was previously stopped.

<span id="page-52-0"></span>**[SWS\_Com\_00222]**

[Value](#page-189-2)

<span id="page-52-1"></span>**[SWS\_Com\_00223]**

<span id="page-52-2"></span>**[SWS\_Com\_00228]**

<span id="page-52-3"></span>**[SWS\_Com\_00229]**

<span id="page-52-4"></span>**[SWS\_Com\_00733]**

c

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

or MIXED transmission mode

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

dently of the value of the initialize parameter.c

[ComSignalInitValue](#page-189-2) for the missing signal data.c

lowing attributes of this I-PDU:

dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4) with parameter Initialize set to true, the AUTOSAR COM module shall additionally to [\[SWS\\_Com\\_00787\]](#page-51-2) initialize the fol-

3. old\_value of the filtering mechanisms for each signal to the [ComSignalInit-](#page-189-2)

4. [ComTxModeTimePeriod](#page-204-1) and [ComTxModeTimeOffset](#page-204-0) of I-PDUs in PERIODIC

dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4), the AUTOSAR COM module shall

dIn some cases, an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4) before all its contained signals have been written. In this case, the AUTOSAR COM module shall use the

dWhen an I-PDU is started and one or more signals in that I-PDU have already been written via one of the send APIs by the upper layer, the AUTOSAR COM module shall

dIf an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4) and the I-PDU contains signals that have deadline monitoring configured [ComFirstTimeout](#page-187-1), [ComTimeout](#page-189-5), the AU-TOSAR COM module shall start the deadline monitoring for these signals indepen-

Note, in case an I-PDU is started by [Com\\_IpduGroupStart](#page-102-4) and the parameter initialize is set to false, the internal buffers are not changed and the I-PDU contains the

53 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

use the most recently obtained values to determine the TMS of the I-PDU.c

determine its transmission mode according to its current data content.c

1. the data of the I-PDU as defined in [\[SWS\\_Com\\_00217\]](#page-35-7)

2. the shadow buffers of included signal groups

last the last set or init values. Particularly, if the I-PDU is started for the first time and

dIf an I-PDU is not part of any I-PDU Group, it is started during the initialization of COM. Its starting transmission mode shall be evaluated according to the [ComSignalInit-](#page-189-2)

For this case, the evaluation can already be done at configuration time, since the sig-

A call to [Com\\_IpduGroupStop](#page-102-5) stops an I-PDU group, if it was previously started.

In order to disable the transmission of an I-PDU, all I-PDU groups containing this I-PDU needs to be stopped. Hence, to implement listen-only-mode, all I-PDU groups containing transmission I-PDUs needs to be stopped. Receiving of I-PDUs may also

dBy a call to the functions: [Com\\_SendSignal](#page-105-5), [Com\\_SendSignalGroup](#page-110-5), or [Com\\_In](#page-119-4)[validateSignal](#page-119-4), the AUTOSAR COM module shall update the values of its internal

If a signal written to a stopped I-PDU would trigger the transmission of this I-PDU if it were not stopped, then this trigger is not stored. After re-starting the corresponding I-PDU group, such an old trigger does not lead to an immediate transmission of the

dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-102-5), the AUTOSAR COM module shall cancel any outstanding transmission requests for this I-PDU. This includes cancelling

54 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

any potential retries with respect to [ComRetryFailedTransmitRequests](#page-155-0).c

initialize is set to false, the COM operates on the init-values set by [Com\\_Init](#page-100-3).

<span id="page-53-3"></span>**[SWS\_Com\_00877]**

be stopped.

<span id="page-53-1"></span>**[SWS\_Com\_00334]**

See also Table [7.3.](#page-0-0)

<span id="page-53-2"></span>**[SWS\_Com\_00777]**

I-PDU.

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

<span id="page-53-0"></span>**7.3.5.3 Stopping of I-PDU Groups**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

buffers even for stopped I-PDUs.c

[Value](#page-189-2) of the signals contributing to its TMS.c

nals cannot be written before the initialization of COM.

<span id="page-54-0"></span>**[SWS\_Com\_00115]**

<span id="page-54-6"></span>**[SWS\_Com\_00800]**

<span id="page-54-2"></span>**[SWS\_Com\_00684]**

<span id="page-54-4"></span>**[SWS\_Com\_00713]**

<span id="page-54-3"></span>**[SWS\_Com\_00685]**

<span id="page-54-1"></span>**[SWS\_Com\_00479]**

<span id="page-54-5"></span>**[SWS\_Com\_00714]**

I-PDU.c

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

cancel its deadline monitoring.c

disable its reception processing.c

cancel the deadline monitoring for all pending confirmations.c

[gerTransmit](#page-125-5) returns E\_NOT\_OK. See [\[SWS\\_Com\\_00884\]](#page-126-3).

dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-102-5), the AUTOSAR COM module shall

dThe AUTOSAR COM module shall ignore any transmit confirmations for a stopped

The AUTOSAR COM module cannot prohibit the invocation of the [Com\\_Trigger-](#page-125-5)[Transmit](#page-125-5) function. However, in case of a stopped I-PDU, the function [Com\\_Trig-](#page-125-5)

dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-102-5), the AUTOSAR COM module shall

dIf a large I-PDU is stopped by [Com\\_IpduGroupStop](#page-102-5), the AUTOSAR COM module

dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-102-5), the AUTOSAR COM module shall

dIf an I-PDU is stopped by [Com\\_IpduGroupStop](#page-102-5), the AUTOSAR COM module shall immediately invoke the configured [<ComUser\\_CbkTxErr>](#page-138-2), for outstanding not con-

dIf a large I-PDU is stopped while its transmission is already in progress, the AUTOSAR

55 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

shall stop the reception process and ignore the partly received I-PDU.c

firmed transmitted signals / signal groups of the stopped I-PDU.c

COM module shall stop the transmission process immediately.c

[Com\\_SendSignalGroup](#page-110-5), [Com\\_InvalidateSignal](#page-119-4) the values in the AUTOSAR COM module's internal buffers

Table [7.3](#page-0-0) gives an overview of the behavior of stopped I-PDUs:

**Receiver side (RX) Transmitter side (TX)**

Table [7.4](#page-0-0) gives an overview of the behavior of started I-PDUs:

**Receiver side (RX) Transmitter side (TX)**

<span id="page-55-0"></span>**7.3.5.4 Signal Indication (Unpacking of I-PDUs)**

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

[cation](#page-127-2) function respectively.c

• Disable sending

cancelled

**Table 7.3: Behavior of stopped I-PDUs**

**For periodic (TX)** Do not send any more

• Disable TX deadline monitoring • Ignore [Com\\_TxConfirmation](#page-128-4) • On a call of [Com\\_SendSignal](#page-105-5),

are still updated but the return code

COM\_SERVICE\_NOT\_AVAILABLE is returned • Outstanding transmission request (e.g. N-Times) will be

• Normal reaction on [Com\\_InvalidateSignal](#page-119-4), [Com\\_SendSignal](#page-105-5), and [Com\\_SendSignalGroup](#page-110-5) • No transmission timeout notification until next send • Normal reaction on [Com\\_TxConfirmation](#page-128-4) /

• Normal reaction on [Com\\_TriggerTransmit](#page-125-5)

[Com\\_TpTxConfirmation](#page-128-5)

**For periodic (TX)**

Start at 0

**Table 7.4: Behavior of started I-PDUs**

In order to support both interrupt-driven and polled systems, it can be configured when the signal indication takes place. There are two configurable signal indication modes

dIf [ComIPduSignalProcessing](#page-173-0) for an I-PDU is configured to IMMEDIATE, the AU-TOSAR COM module shall invoke the configured [<ComUser\\_CbkRxAck>](#page-139-1) for the included signals and signal groups within the [Com\\_RxIndication](#page-126-4), or [Com\\_TpRxIndi-](#page-127-2)

56 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

IMMEDIATE and DEFERRED configurable via [ComIPduSignalProcessing](#page-173-0).

• Return code E\_NOT\_OK on [Com\\_TriggerTransmit](#page-125-5)

**Behavior of stopped I-PDUs**

**Behavior of started I-PDUs**

[Com\\_TpRxIndication](#page-127-2)

<span id="page-55-1"></span>**[SWS\_Com\_00300]**

[Com\\_ReceiveSignalGroup](#page-111-5)

• Reinitialize timeouts if Initialize==true [\(](#page-187-1) [ComFirstTimeout](#page-187-1), [ComTimeout](#page-189-5)) • Normal reaction on [Com\\_RxIndication](#page-126-4) /

• Normal reaction on [Com\\_ReceiveSignal](#page-108-3), and

data

• Disable RX deadline monitoring

SwCluC), no storing of the I-PDU

• No action on a [Com\\_RxIndication](#page-126-4) to users (e.g. RTE,

• Return code COM\_SERVICE\_NOT\_AVAILABLE on [Com\\_ReceiveSignal](#page-108-3) and [Com\\_ReceiveSignalGroup](#page-111-5) and the last known value (or init value) is given back as

<span id="page-56-0"></span>**[SWS\_Com\_00301]**

<span id="page-56-1"></span>**[SWS\_Com\_00574]**

<span id="page-56-3"></span>**[SWS\_Com\_00870]**

<span id="page-56-2"></span>**[SWS\_Com\_00794]**

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

signals via [<ComUser\\_CbkRxAck>](#page-139-1).c

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

dIf [ComIPduSignalProcessing](#page-173-0) for an I-PDU is configured to DEFERRED, the AU-TOSAR COM module shall first copy the relevant data (e.g. configured [ComSignal](#page-186-2)) of the received I-PDU within the [Com\\_RxIndication](#page-126-4) function or the related TP reception functions respectively from the PduR into COM. Then the AUTOSAR COM module shall invoke the configured [<ComUser\\_CbkRxAck>](#page-139-1) for the included signals and signal

For signals with dynamic length, the AUTOSAR COM has to consider the configured

If in DEFERRED mode a call to [Com\\_ReceiveSignal](#page-108-3) is made before the deferred

A sequence chart with both indication options can be found in Chapter [9.3.](#page-147-0) The con-

dWhen unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and unpack and notify only completely received

dIn case of receiving a smaller I-PDU than the length derived via the parameter [Com-](#page-177-1)[PduIdRef](#page-177-1), signals with size 0 shall be received if and only if their configured position

dIn case of receiving of a smaller I-PDU than expected results into receiving a signal without its configured update-bit, the AUTOSAR COM module shall treat this signal as

If the received I-PDU length is smaller than the configured / expected I-PDU length, it needs to be prevented that signals are updated partially. On the other hand all com-

57 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

pletely received signals should be received and notified to the upper layer.

groups asynchronously during the next call to [Com\\_MainFunctionRx](#page-133-4).c

length according to [ComSignalLength](#page-189-6) for the buffer allocation.

unpacking takes place, the previous not updated values are returned.

figuration of these modes is defined in [ComIPduSignalProcessing](#page-173-0).

is less or equal to the received size of the partially received I-PDU.c

if its update bit was set and interpret such a signal as updated.c

<span id="page-57-3"></span>**[SWS\_Com\_00575]**

[<ComUser\\_CbkRxAck>](#page-139-1).c

copied.

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

inconsistently received complex data types.

<span id="page-57-0"></span>**7.3.5.5 Minimum Delay Timer (MDT)**

by stopping and starting I-PDUs rapidly.

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

<span id="page-57-1"></span>**[SWS\_Com\_00471]**

<span id="page-57-2"></span>**[SWS\_Com\_00789]**

omitted or configured to 0.c

[\[3\]](#page-14-4). This mechanism is clarified and detailed in this chapter.

mission delay caused by the minimum delay time supervision.

delay timer shall not be (re)started in the following cases:

• the cyclic part of I-PDUs with [ComTxModeMode](#page-202-0) MIXED

• I-PDUs with [ComTxModeMode](#page-202-0) PERIODIC

dWhen unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and in case a signal group is received only partially, such a signal group and all included group signals shall not be unpacked or notified via

The above requirement prevents inconsistently received signal groups and therefore

The AUTOSAR COM module does not copy or handle additional received data for not

The AUTOSAR COM module only needs to copy and handle received data that is occupied by configured signals with respect to the expected length (expected length is the length of all configured dynamic or static signals including the gaps between the signals). Received data which exceeds the expected length does not need to be

The AUTOSAR COM module inherits the minimum delay timer mechanism as defined

When an I-PDU is started, the MDT is re-initialized. Therefore, the MDT can be violated

The behavior of the transmission deadline monitoring timer is not affected by any trans-

dNo minimum delay time monitoring shall take place, if [ComMinimumDelayTime](#page-179-0) is

dIf [ComEnableMDTForCyclicTransmission](#page-153-0) is configured to false, the minimum

58 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configured signals in case the received data length is greater than expected.

• repeated transmissions for I-PDUs in case [ComTxModeNumberOfRepetitions](#page-203-0)

In case the minimum delay timer is currently not started, there is no way for the minimum delay timer to expire. Thus, optimized implementations might for example omit monitoring the minimum delay time for periodic I-PDUs completely in case [Com-](#page-153-0)[EnableMDTForCyclicTransmission](#page-153-0) is configured to false, since the minimum de-

dIf [ComMinimumDelayTime](#page-179-0) of an I-PDU is configured greater than 0 and [ComRetry-](#page-155-0)[FailedTransmitRequests](#page-155-0) is set to false, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of that I-PDU to the PDU

dIf [ComMinimumDelayTime](#page-179-0) of an I-PDU is configured greater than 0 and [ComRetry-](#page-155-0)[FailedTransmitRequests](#page-155-0) is set to true, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of that I-PDU to the PDU

dIf [ComMinimumDelayTime](#page-179-0) of an I-PDU is configured greater than 0, the AUTOSAR COM module shall (re-)load an already running and not yet elapsed minimum delay time counter of that I-PDU with [ComMinimumDelayTime](#page-179-0) on a successful transmit

The running minimum delay timer is reloaded upon the reception of a successful TXconfirmation of that I-PDU, unless the transmission was already delayed longer than [ComMinimumDelayTime](#page-179-0) at the reception of the confirmation. In normal case, there will be no further transmission of that I-PDU by the AUTOSAR COM module unless the loaded and started minimum delay has expired. See also Figures 2-4, 2-5 and 2-7 in [\[3\]](#page-14-4). However, some exception exists: According to [\[SWS\\_Com\\_00475\]](#page-126-2) [Com\\_-](#page-125-5) [TriggerTransmit](#page-125-5) does not interfere with the minimum delay timer. Further, the minimum delay timer is reset if the transmission deadline monitoring timer expires; see Chapter 2.3.4 of [\[3\]](#page-14-4). In addition, starting an I-PDU group resets the minimum delay

59 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Router via PduR\_ComTransmit only in case PduR\_ComTransmit returns E\_OK.c

> 0

lay timer never gets started.

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

time timer of the included I-PDUs.

Router via PduR\_ComTransmit.c

<span id="page-58-1"></span>**[SWS\_Com\_00698]**

<span id="page-58-2"></span>**[SWS\_Com\_00828]**

<span id="page-58-0"></span>**[SWS\_Com\_00469]**

confirmation.c

c

<span id="page-59-3"></span>**[SWS\_Com\_00812]**

<span id="page-59-0"></span>**7.3.6 Deadline Monitoring**

<span id="page-59-5"></span>**[SWS\_Com\_00333]**

<span id="page-59-2"></span>**[SWS\_Com\_00772]**

<span id="page-59-4"></span>**[SWS\_Com\_00292]**

[out](#page-189-5).c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

COM module shall immediately transmit this I-PDU.c

Deadline monitoring for signals is defined in [\[3\]](#page-14-4).

in the configuration container [ComUserCallback](#page-219-1).

group. It also shall ignore the [ComFirstTimeout](#page-187-1).c

reception deadline monitoring of the I-PDU is disabled.c

*Upstream requirements:* [SRS\\_Com\\_02089,](#page-23-2) [SRS\\_Com\\_02058](#page-22-3)

*Upstream requirements:* [SRS\\_Com\\_02089](#page-23-2)

<span id="page-59-1"></span>**7.3.6.1 Reception Deadline Monitoring**

groups analogous to Chapter [7.3.5.1.](#page-50-1)

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

in the configuration container [ComSignal](#page-186-2) or [ComSignalGroup](#page-191-2).

dIf the minimum delay timer of an I-PDU is reset because the transmission deadline monitoring timer expires and a postponed request for this I-PDU exists, the AUTOSAR

In the context of deadline monitoring for a signal group, it is handled like a signal. The deadline monitoring parameters [ComFirstTimeout](#page-187-1) and [ComTimeout](#page-189-5) can be defined

The corresponding timeout notification callback functions can be defined in parameter

dIf the configuration parameter [ComTimeout](#page-189-5) for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor this signal or signal

The reception deadline monitoring can be enabled and disabled by the control of I-PDU

dThe reception deadline monitoring of an I-PDU is enabled if and only if it is contained in an I-PDU group that has reception deadline monitoring enabled. Otherwise, the

dIn the case where reception deadline monitoring is configured for signals with updatebits, the AUTOSAR COM module shall perform a separate reception deadline monitoring for each signal / signal group with an update-bit. For configuration, see [ComTime-](#page-189-5)

60 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-60-0"></span>**[SWS\_Com\_00290]**

<span id="page-60-1"></span>**[SWS\_Com\_00291]**

figured.c

performed.

<span id="page-60-2"></span>**[SWS\_Com\_00470]**

<span id="page-60-4"></span>**[SWS\_Com\_00875]**

<span id="page-60-3"></span>**[SWS\_Com\_00500]**

*Upstream requirements:* [SRS\\_Com\\_02089,](#page-23-2) [SRS\\_Com\\_02058](#page-22-3)

*Upstream requirements:* [SRS\\_Com\\_02089,](#page-23-2) [SRS\\_Com\\_02058](#page-22-3)

itoring for signals without an update-bit.c

dThe AUTOSAR COM module shall perform an I-PDU based reception deadline mon-

dFor all signals and signal groups without update-bits within the same I-PDU, the AU-TOSAR COM module shall perform the reception deadline monitoring of the I-PDU using the smallest configured non-zero timeout parameter ([ComFirstTimeout](#page-187-1), [Com-](#page-189-5)[Timeout](#page-189-5)) of all these signals and signal groups which do not have an update-bit con-

If all signals within an I-PDU with configured reception deadline monitoring have also an update-bit configured, no reception deadline monitoring on I-PDU base needs to be

In case of an Rx-timeout, the [ComRxDataTimeoutAction](#page-188-0) parameter determines whether the AUTOSAR COM module replaces the signal / signal group value with the

dIf [ComRxDataTimeoutAction](#page-188-0) is set to REPLACE, the AUTOSAR COM module shall replace the signal's value by its [ComSignalInitValue](#page-189-2) when the reception

In case the [ComSignalInitValue](#page-189-2) replaces the last received value, the last received value is overwritten and gets lost. Therefore, the AUTOSAR COM module returns the

dIf [ComRxDataTimeoutAction](#page-188-0) is set to SUBSTITUTE, the AUTOSAR COM module shall replace the signal's value by its [ComTimeoutSubstitutionValue](#page-189-7) when the

dIf the reception deadline monitoring timer of a signal or signal group expires and the configuration parameter [ComRxDataTimeoutAction](#page-188-0) for this signal or signal group is

61 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

initial value or substitute value or maintains the last received value.

[ComSignalInitValue](#page-189-2) for this signal until a new value is received.

*Upstream requirements:* [SRS\\_Com\\_02087,](#page-23-1) [SRS\\_Com\\_02088](#page-23-3)

reception deadline monitoring timer of a signal expires.c

deadline monitoring timer of a signal expires.c

*Upstream requirements:* [SRS\\_Com\\_02088](#page-23-3)

*Upstream requirements:* [SRS\\_Com\\_02087](#page-23-1)

either omitted or configured to NONE, the AUTOSAR COM module shall not replace

dIf [ComRxDataTimeoutAction](#page-191-3) is set to REPLACE, the AUTOSAR COM module shall replace the values of all included group signals by their [ComSignalInitValue](#page-197-0),

The Rx-timeout-indication can be combined and configured separately from [ComRx-](#page-191-3)

dIf [ComRxDataTimeoutAction](#page-191-3) is set to SUBSTITUTE, the AUTOSAR COM module shall replace the values of all included group signals by their [ComTimeoutSubstitu](#page-199-0)[tionValue](#page-199-0), when the reception deadline monitoring timer of a signal group expires.c

dWhen a (large) I-PDU with a configured reception deadline monitoring is received successfully, the AUTOSAR COM module shall reset the reception deadline monitoring timer for this (large) I-PDU at invocation of the function [Com\\_RxIndication](#page-126-4) or [Com\\_-](#page-127-2)

dIf the configuration parameter [ComFirstTimeout](#page-187-1) for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor the reception of this signal or signal group respectively from the start of the corresponding I-PDU until

dThe I-PDU based reception deadline monitoring mechanism shall not take the values

62 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

when the reception deadline monitoring timer of a signal group expires.c

the signal or the signals of the signal groups respectively.c

<span id="page-61-0"></span>**[SWS\_Com\_00513]**

[DataTimeoutAction](#page-191-3).

<span id="page-61-3"></span>**[SWS\_Com\_00876]**

<span id="page-61-1"></span>**[SWS\_Com\_00715]**

<span id="page-61-2"></span>**[SWS\_Com\_00716]**

the first reception.c

<span id="page-61-4"></span>**[SWS\_Com\_00738]**

of the signals into account.c

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Upstream requirements:* [SRS\\_Com\\_02088](#page-23-3)

*Upstream requirements:* [SRS\\_Com\\_02058](#page-22-3)

*Upstream requirements:* [SRS\\_Com\\_02058](#page-22-3)

*Upstream requirements:* [SRS\\_Com\\_02089](#page-23-2)

[TpRxIndication](#page-127-2) respectively.c

<span id="page-62-3"></span>**[SWS\_Com\_00889]**

<span id="page-62-0"></span>**[SWS\_Com\_00224]**

<span id="page-62-1"></span>**[SWS\_Com\_00486]**

<span id="page-62-2"></span>**[SWS\_Com\_00534]**

nore this request.c

value.c

it.c

*Upstream requirements:* [SRS\\_Com\\_02058](#page-22-3)

reported if reception fails for a longer period.

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

deadline monitoring is already enabled for this I-PDU.c

groups with a configured [<ComUser\\_CbkRxTOut>](#page-140-3).

**7.3.6.1.1 En-/Disable Reception Deadline Monitoring**

error indication will be given to the users (e.g. RTE, SwCluC).

dIf reception deadline monitoring timer expires, AUTOSAR Com module shall restart

AUTOSAR COM follows the approach in Chapter 2.5.1 of [\[3\]](#page-14-4), i.e. reception deadline monitoring timer is restarted. This also means that timeout notification is periodically

When reception deadline monitoring of an I-PDU is disabled and the timer expires, no

dIf the reception deadline monitoring of an I-PDU is enabled by [Com\\_EnableRe](#page-103-4)[ceptionDM](#page-103-4), the AUTOSAR COM module shall set the reception deadline monitoring timer for the included signals and signal groups to the configured [ComFirstTimeout](#page-187-1)

dThe AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to enabled by [Com\\_EnableReceptionDM](#page-103-4), in case the reception

Enabling reception deadline monitoring implies that timeout notifications of deadline monitoring expiry are notified to the users (e.g. RTE, SwCluC) for signals or signal

dIf [Com\\_EnableReceptionDM](#page-103-4) or [Com\\_DisableReceptionDM](#page-103-5) is invoked on an I-PDU group containing Tx-I-PDUs, then the AUTOSAR COM module shall silently ig-

63 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Disabling reception deadline monitoring does not stop the reception of an I-PDU.

<span id="page-63-1"></span>**[SWS\_Com\_00225]**

it is currently running.

<span id="page-63-3"></span>**[SWS\_Com\_00481]**

<span id="page-63-2"></span>**[SWS\_Com\_00445]**

belongs to.c

itoring.

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

deadline monitoring is already disabled for this I-PDU.c

<span id="page-63-0"></span>**7.3.6.2 Transmission Deadline Monitoring**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

dThe AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to disabled by [Com\\_DisableReceptionDM](#page-103-5), in case the reception

The general idea of the AUTOSAR COM transmission deadline monitoring is to supervise the lower layers and the bus but not the COM module itself. Hence, the transmission monitoring timer is generally started, when the COM module sends an I-PDU to the lower layer. This is independent of a transmission mode, a transfer property or update-bits. In generally the transmission monitoring timer is not re-started or reset if

dThe AUTOSAR COM module shall perform the transmission deadline monitoring (if configured) for all signals and signal groups independently from the transfer property and independently from the transmission modes of the I-PDU the signal / signal group

The AUTOSAR COM module makes no distinction between signals with [ComTrans](#page-189-4)[ferProperty](#page-189-4) PENDING or TRIGGERED with respect to transmission deadline mon-

dIf different [ComTimeout](#page-189-5) parameters of the associated signals / signal groups of an I-PDU are configured, the AUTOSAR COM module shall use the smallest value as

Transmission deadline monitoring should only be configured in the AUTOSAR COM module for busses that support the generation of transmit confirmations. Otherwise,

64 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

timeout parameter for the transmission deadline monitoring of the I-PDU.c

the transmission deadline monitoring would always notify a transmission error.

<span id="page-64-2"></span>**[SWS\_Com\_00878]**

already running.c

[DUSend](#page-121-3).

<span id="page-64-3"></span>**[SWS\_Com\_00879]**

<span id="page-64-4"></span>**[SWS\_Com\_00880]**

and signal groups.c

<span id="page-64-0"></span>**[SWS\_Com\_00696]**

<span id="page-64-1"></span>**[SWS\_Com\_00835]**

belongs to.c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

even if the sent request fails immediately.

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

started with [ComTimeout](#page-189-5) value.c

dThe AUTOSAR COM shall start a configured transmission deadline monitoring timer of a signal (group) if it is sent (within an I-PDU) to the lower layer, unless the timer is

[\[SWS\\_Com\\_00878\]](#page-64-2) does not consider a potential return code, thus the timer is started

If the timer is already running a new send request does not reset or restart a running timer, but the currently outstanding send request is monitored further on. Unless otherwise specified, the timer is started regardless of the trigger that lead to a potential I-PDU send request. Such triggers are for example a cyclic send request of a signal, a Transmission Mode Switch, or an explicit I-PDU sent request via [Com\\_TriggerIP-](#page-121-3)

dThe transmission deadline monitoring timer shall be started with the configured [Com-](#page-187-1)[FirstTimeout](#page-187-1) value if the timer is started for the first time after a (re-)start of the transmission deadline monitoring service for this I-PDU, otherwise the timer shall be

dWhen the AUTOSAR COM receives a transmit confirmation for an I-PDU, it shall cancel all running transmission deadline monitoring timers for all contained signals

dIn case transmission deadline monitoring is configured for an I-PDU with transmission mode NONE only, the AUTOSAR COM module shall start the transmission deadline monitoring timer for this I-PDU upon the start of the I-PDU group to which the I-PDU

dIn case transmission deadline monitoring is configured for an I-PDU with transmission mode NONE and another transmission mode, the transmission deadline monitoring

65 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

shall be disabled whenever the transmission mode NONE is active.c

<span id="page-65-1"></span>**[SWS\_Com\_00697]**

[ComGroupSignal](#page-194-1).

<span id="page-65-2"></span>**[SWS\_Com\_00708]**

<span id="page-65-0"></span>**[SWS\_Com\_00304]**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02107](#page-23-4)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

confirmation from lower layers.

only once if the transmission fails.

deadline monitoring timer shall not be restarted.c

transmission was filtered out by an I-PDU callout.

voke PduR\_ComCancelTransmit for that I-PDU.c

handling of Com, which notifies the SW-C, if configured.

dIn case transmission deadline monitoring is configured for an I-PDU with transmission mode NONE only, the AUTOSAR COM module shall reset the transmission deadline monitoring timer for this I-PDU when a successful transmit confirmation is received.c

In case of a signal group, it is only possible to configure transmission deadline monitoring for the whole signal group and not for group signals, see [ComSignalGroup](#page-191-2) and

dIn case the transmission deadline monitoring timer expires for an I-PDU with [ComIP](#page-171-0)[duCancellationSupport](#page-171-0) configured to true, the AUTOSAR COM module shall in-

The invocation of PduR\_ComCancelTransmit is done in addition to the normal timeout

dWhen a transmission deadline monitoring timer elapses, that is there was no successful transmit confirmation (result E\_OK) for an I-PDU in time, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) by invoking all configured [<Co](#page-138-3)[mUser\\_CbkTxTOut>](#page-138-3) for contained signals or signal groups. Besides, transmission

Transmit confirmation with failed result (e.g., E\_NOT\_OK) does not influence the deadline monitoring timer, i.e. upper layer is notified the same way as there would be no

If the transmission deadline monitoring timer runs out, there will be a timeout notification regardless of the reason. For example, the notification will even take place, if the

AUTOSAR COM follows the approach in Chapter 2.5.2 of [\[3\]](#page-14-4), i.e. transmission deadline monitoring timer is not restarted. This also means that timeout notification is reported

66 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The AUTOSAR COM ignores the return code of PduR\_ComCancelTransmit.

**7.3.6.2.1 Transmission Deadline Monitoring with N-Times Transmission Mode**

As defined in [\[3\]](#page-14-4) the monitoring timer has to be started upon completion of a call to [Com\\_SendSignal](#page-105-5) or [Com\\_SendSignalGroup](#page-110-5) respectively if transmission deadline monitoring is configured for the corresponding signal or signal group respectively.

For the transmission mode DIRECT and MIXED, it should be ensured that all [ComTx-](#page-203-0)[ModeNumberOfRepetitions](#page-203-0) requests could be made within the configured period

As defined in [\[3\]](#page-14-4), if the monitoring timer expires the users (e.g. RTE, SwCluC) are

dFor an I-PDU with [ComTxModeMode](#page-202-0) DIRECT and [ComTxModeNumberOfRepeti](#page-203-0)[tions](#page-203-0) > 0, the AUTOSAR COM module shall cancel the transmission deadline monitoring timer after [ComTxModeNumberOfRepetitions](#page-203-0) plus one successfully received

If the timer is cancelled after [ComTxModeNumberOfRepetitions](#page-203-0) plus one confirmations, the transmission was successful and then the transmission confirmation is sent

dFor an I-PDU with [ComTxModeMode](#page-202-0) DIRECT and [ComTxModeNumberOfRepeti](#page-203-0)[tions](#page-203-0) > 0, the AUTOSAR COM module shall reset an already running transmission deadline monitoring timer in case another send request for this I-PDU is initiated.c

The AUTOSAR COM inherits the notification classes 1, 2, 3 and 4 of [\[3\]](#page-14-4). The notifications are configurable via [ComUserCallback](#page-219-1) and the definitions of the callbacks are

dFor each [<ComUser\\_CbkTxAck>](#page-137-3) / [<ComUser\\_CbkRxAck>](#page-139-1) that is configured for a signal or signal group, the AUTOSAR COM shall indicate each successful transmission

67 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

notified with the configured notification mechanism about that failure.

to the users (e.g. RTE, SwCluC). See also [\[SWS\\_Com\\_00305\]](#page-45-2).

(see Chapter [7.3.3.4\)](#page-45-0).

<span id="page-66-2"></span>**[SWS\_Com\_00308]**

transmit confirmations.c

<span id="page-66-3"></span>**[SWS\_Com\_00739]**

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02083](#page-22-2)

*Upstream requirements:* [SRS\\_Com\\_02046](#page-22-9)

/ reception via the configured notifications.c

<span id="page-66-0"></span>**7.3.7 Notification handling**

given in Chapter [8.6.3.1.](#page-137-1)

<span id="page-66-1"></span>**[SWS\_Com\_00883]**

For example, for periodic transmissions each successful periodic transmission is notified. Note that for n-times transmission multiple transmissions on the bus are neces-

To support the AUTOSAR concept of complex data types the AUTOSAR COM module provides signal groups. The AUTOSAR COM module transmits and receives signal groups consistently to provide the necessary consistency for complex data types.

Signal groups can be configured statically. For each signal group a symbolic name can

The AUTOSAR COM module achieves the consistency of a signal group by means of a shadow buffer mechanism, i.e. the user (e.g. RTE or SwCluC) accesses the group signals in the shadow buffer. If the shadow buffer needs to be synchronized with the I-PDU, the users can trigger this explicitly with [Com\\_SendSignalGroup](#page-110-5) or

An alternative approach to signal group consistency is to enable the signal group array APIs [Com\\_SendSignalGroupArray](#page-112-4) and [Com\\_ReceiveSignalGroupArray](#page-113-5). The

dBy a call to [Com\\_Init](#page-100-3), the AUTOSAR COM module shall initialize the shadow buffer

Since it is not suspected that a well-formed SWC tries to read a group signal before a call to [Com\\_ReceiveSignalGroup](#page-111-5), [\[SWS\\_Com\\_00484\]](#page-67-3) applies to the sender side

If [Com\\_SendSignal](#page-105-5) or [Com\\_InvalidateSignal](#page-119-4) is called for a signal that belongs to a signal group, then the AUTOSAR COM will only update the shadow buffer of this signal group. There is no need for any further I-PDU processing like TMS evaluation,

68 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[Com\\_ReceiveSignalGroup](#page-111-5). The synchronization is performed atomically.

sary before it is considered as successful, see also [\[SWS\\_Com\\_00305\]](#page-45-2).

be configured. See [ComSignalGroup](#page-191-2) for the configuration details.

deviations of this approach are described in Chapter [7.4.6.](#page-69-2)

<span id="page-67-1"></span>**7.4.1 Initialization**

<span id="page-67-3"></span>**[SWS\_Com\_00484]**

<span id="page-67-2"></span>**7.4.2 Transmission**

only.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-19-1)

of a signal group on sender-side.c

unless the I-PDU contents changed.

<span id="page-67-0"></span>**7.4 Signal Groups - Complex Data Types**

<span id="page-68-1"></span>**[SWS\_Com\_00050]**

<span id="page-68-0"></span>**7.4.3 Reception**

<span id="page-68-2"></span>**[SWS\_Com\_00051]**

[Com\\_ReceiveSignalGroup](#page-111-5).

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

• /\* copy I-PDU to shadow buffer \*/

• /\* copy a from shadow buffer \*/

• /\* copy b from shadow buffer \*/

• [Com\\_ReceiveSignalGroup](#page-111-5) (group\_x);

• [Com\\_ReceiveSignal](#page-108-3) (signal\_a, &a);

• [Com\\_ReceiveSignal](#page-108-3) (signal\_b, &b);

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

• /\* copy a to shadow buffer \*/

• /\* copy b to shadow buffer \*/

• [Com\\_SendSignal](#page-105-5) (signal\_a, &a);

• [Com\\_SendSignal](#page-105-5) (signal\_b, &b);

• /\* copy shadow buffer to I-PDU \*/

• [Com\\_SendSignalGroup](#page-110-5) (group\_x);

shall copy the shadow buffer atomically to the I-PDU buffer.c

dIf [Com\\_SendSignalGroup](#page-110-5) is called for the signal group, the AUTOSAR COM module

A group signal can be received from the shadow buffer by calling the function [Com\\_-](#page-108-3) [ReceiveSignal](#page-108-3) after the signal group data has been copied to the shadow buffer by

dIf [Com\\_ReceiveSignalGroup](#page-111-5) is called for a signal group, the AUTOSAR COM mod-

69 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ule shall copy the data atomically from the I-PDU buffer to the shadow buffer.c

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

(see Chapter [7.9\]](#page-79-0))

[\[SWS\\_Com\\_00557\]](#page-120-1)

No

Table [7.5](#page-0-0) shows that all notification functions are only configurable for signal groups but not for individual group signals. Chapter [7.3](#page-35-0) defines the functional logic of the notification methods for signals and signal groups. The prototypes for the configurable

<span id="page-69-0"></span>**7.4.4 Notifications**

notification functions are defined in Chapter [8.6.3.1.](#page-137-1)

Table [7.5](#page-0-0) gives an overview of the attributes of a signal group:

Signal Notification (sender side) No Yes Signal Notification (receiver side) No Yes Error Notification (sender side) No Yes Timeout Notification (sender side) No Yes Timeout Notification (receiver side) No Yes Invalid Notification (receiver side) No Yes

Data Filtering (receiver side) Yes, see Chapter [7.2.4](#page-30-0) No Data Filtering (sender side) No No

[7.3.3.2\)](#page-40-0)

TMS on sender side Each signal, according to TMS

<span id="page-69-2"></span>**7.4.6 UINT8-array based access to signal groups**

**Attribute Per group signal Per signal group**

Update-bit No Yes, associated on the whole group

Data access (receiver side) Yes Yes, see [\[SWS\\_Com\\_00201\]](#page-111-1) Data access (sender side) Yes Yes, see [\[SWS\\_Com\\_00200\]](#page-110-1),

selection definition. (see Chapter

**Table 7.5: Attributes of signal groups**

An alternative approach to signal group consistency is to enable the signal group array APIs [Com\\_SendSignalGroupArray](#page-112-4) and [Com\\_ReceiveSignalGroupArray](#page-113-5) via the COM configuration parameter [ComSignalGroupArrayAccess](#page-192-1). The serialization of the composite data is then done outside of the COM module but resulting in

In this approach, no shadow buffer is used. The serialized data is directly provided to

70 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the same layout as COM would use to place the group signals in the I-PDU.

the COM module as a uint8-array representation of the signal group.

<span id="page-69-1"></span>**7.4.5 Attributes of a Signal Group**

<span id="page-70-0"></span>**[SWS\_Com\_00841]**

preconditions apply:

<span id="page-70-1"></span>**[SWS\_Com\_00842]**

<span id="page-70-2"></span>**[SWS\_Com\_00843]**

group

is supported.

c

that signal group

evaluating the group signals.

• NEW\_IS\_WITHIN

• NEW\_IS\_OUTSIDE

filtering and Transmission Mode Selection:

c

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

but may contain gaps.

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

buffer shall be allocated for that signal group.c

following APIs is not supported for that signal group:

access. If they are called illegally, the behavior is undefined.

• uses only fix sized data types for the composite data

• signal groups, which are mapped byte aligned to the I-PDU

dThe UINT8-array based access to signal groups shall only be used if the following

• signal groups, where the underlying byte array does not contain any other signals,

dIn case a signal group has [ComSignalGroupArrayAccess](#page-192-1) defined, no shadow

dIn case a signal group has [ComSignalGroupArrayAccess](#page-192-1) defined, the call to the

• [Com\\_SendSignal](#page-105-5) and [Com\\_ReceiveSignal](#page-108-3) for any of the group signals of

• [Com\\_SendSignalGroup](#page-110-5) and [Com\\_ReceiveSignalGroup](#page-111-5) for that signal

The above requirement defines that certain APIs are not supported for signal groups with array access. That is, these APIs must not be called for signal groups with array

Since the signal group is provided in the uint8-array representation, reception filtering and transmission mode selection needs to cope with this data representation when

In order to ease the filter evaluation only a subset of the filters from [\[SWS\\_Com\\_00602\]](#page-30-3)

For signal group array access the following two filters are excluded from reception

71 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-71-3"></span>**[SWS\_Com\_00848]**

• ALWAYS

• NEVER

c

true.

[sition](#page-194-2).c

<span id="page-71-1"></span>**[SWS\_Com\_00844]**

<span id="page-71-2"></span>**[SWS\_Com\_00845]**

highest [ComBitPosition](#page-194-2).c

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

• ONE\_EVERY\_N

<span id="page-71-0"></span>**7.4.6.1 Basic functionality**

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

tering and Transmission Mode Selection:

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

dThe signal group array processing functions [Com\\_SendSignalGroupArray](#page-112-4) and [Com\\_ReceiveSignalGroupArray](#page-113-5) shall support the following filters for reception fil-

In case the AUTOSAR Transformer approach is used the serialization and further data processing is already done in the transformer chain. Since the transformer chain already deals with a uint8-array representation of the communication data, the uint8 array based access to signal groups allows to use the already serialized data and to

The AUTOSAR System Template [\[11\]](#page-14-12) defines which signal group shall be handled in the uint8-array based approach. If the System Template enables the uint8-array based approach the Ecu configuration parameter [ComSignalGroupArrayAccess](#page-192-1) is set to

dThe start position of the uint8-array representation of the communication data shall be the byte offset of the group signal in this signal group with the smallest [ComBitPo-](#page-194-2)

dThe end position of the uint8-array representation of the communication data shall be the byte offset of the last byte occupied by the group signal in this signal group with the

72 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

place it into the I-PDU without the need for COM to serialize the data again.

<span id="page-72-0"></span>**7.4.6.2 Initialization**

<span id="page-72-3"></span>**[SWS\_Com\_00850]**

<span id="page-72-1"></span>**7.4.6.3 Transmission**

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

the size defined in [\[SWS\\_Com\\_00845\]](#page-71-2).c

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

See Chapters [7.3.3.1.2,](#page-39-4) [7.3.3.2,](#page-40-0) [7.3.3.3.](#page-43-0)

*Upstream requirements:* [SRS\\_Com\\_02112](#page-23-5)

<span id="page-72-4"></span>**[SWS\_Com\_00846]**

<span id="page-72-5"></span>**[SWS\_Com\_00847]**

transmission mode.c

<span id="page-72-2"></span>**7.4.6.4 Reception**

<span id="page-72-6"></span>**[SWS\_Com\_00849]**

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_BSW\\_00101](#page-19-1)

dBy a call to [Com\\_Init](#page-100-3), the AUTOSAR COM module shall initialize the respective I-PDU buffer section of a signal group, that has [ComSignalGroupArrayAccess](#page-192-1) configured true, based on the [ComSignalInitValue](#page-197-0) of all included group signals.c

dWhen [Com\\_SendSignalGroupArray](#page-112-4) is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data into the I-PDU based on the start position defined in [\[SWS\\_Com\\_00844\]](#page-71-1) and

dThe AUTOSAR COM module shall handle a call of [Com\\_SendSignalGroupAr](#page-112-4)[ray](#page-112-4) equally to [Com\\_SendSignalGroup](#page-110-5) with respect to transfer properties and I-PDU

dWhen [Com\\_ReceiveSignalGroupArray](#page-113-5) is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data to the data pointer position of the I-PDU based on the start position defined in

73 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[\[SWS\\_Com\\_00844\]](#page-71-1) and the size defined in [\[SWS\\_Com\\_00845\]](#page-71-2).c

<span id="page-73-0"></span>**7.5 Large Data Types**

it does not exceed the size of a FlexRay frame.

bytes. For dynamic length signals see Chapter [7.6.](#page-75-0)

<span id="page-73-1"></span>**7.5.1 Transmission of Large Signals / I-PDUs**

<span id="page-73-2"></span>**[SWS\_Com\_00662]**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

• PduR\_ComTransmit: for initiating the send request

to the bus-specific transport protocol, see [ComSignalLength](#page-189-6).

frame, or if it needs to be transmitted via TP, see also [ComIPduType](#page-174-0).

contains one or more large signals.

A large signal is a signal that is too large to fit into a single L-PDU of the underlying communication protocol. For example, a large signal on CAN would exceed 8 bytes or 64 bytes for CAN FD [\[12\]](#page-14-13). For FlexRay the situation is more complex, since one frame can contain several I-PDUs. Hence, a signal may be a large signal for FlexRay even if

Large signals in AUTOSAR require configuring a large I-PDU that will be transmitted via the transport protocol of the underlying bus. It is not imperative that a large I-PDU

Using this concept the I-PDU length and hence the signal size will is limited according

UINT8\_N is the only signal type that supports signals of a static size larger than 8

Since the AUTOSAR COM module is not aware of the underlying bus properties, it has to be configured if an I-PDU can be transmitted within a single L-PDU, e.g. one CAN

The AUTOSAR COM module is not able to prevent or to detect if too large I-PDUs are sent to a specific bus transport protocol, because the AUTOSAR COM module uses the bus-independent PDU Router interface. However, the AUTOSAR COM module allows that the maximum length of the N-SDU of the underlying TPs can be used and therefore the AUTOSAR COM module does not introduce any additional length restrictions.

The AUTOSAR COM module sends large I-PDUs via the generic PduR APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module -

PDU Router interface see Chapter [7.8.](#page-77-1) According to [\[6\]](#page-14-7) the call-sequence is:

• one or more callbacks to [Com\\_CopyTxData](#page-132-3): for copying the data

transmission or an error indicating that the transmission was aborted.c

• callback to [Com\\_TpTxConfirmation](#page-128-5): for confirming the transmission

dAfter successful initiation of a transmission of a large I-PDU via PduR\_ComTransmit, the AUTOSAR COM module shall not modify the data of its internal transmit buffer of this I-PDU unless the AUTOSAR COM module is notified about either the successful

74 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

The I-PDUs within the AUTOSAR COM module are statically configured. Therefore, the complete memory of the I-PDU, even for very large I-PDUs, will be allocated. This approach was taken in order to reduce the complexity of the large data type handling.

If the utilized transportation protocol is also used for diagnosis, or other services, it must support multiple users. This is at least supported by CAN TP [\[13\]](#page-14-14) and FlexRay

dIn case a large I-PDU is currently transmitted and the same I-PDU is triggered for transmission again, the AUTOSAR COM shall skip the additionally send request and

This could for example happen in case a large I-PDU is sent out periodically and the

The AUTOSAR COM module receives large I-PDUs via the generic PDU Router's APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module - PDU Router interface see Chapter [7.8.](#page-77-1) According to [\[6\]](#page-14-7) the call-sequence is:

• one or more callbacks to [Com\\_CopyRxData](#page-131-3): copying the receive data to the

• call to [Com\\_TpRxIndication](#page-127-2): indicating the correct, or incorrect end of the

dIn case [Com\\_TpRxIndication](#page-127-2) is called with value E\_NOT\_OK for the parameter result, the AUTOSAR COM module shall treat all signals of the received large I-PDU exactly like invalidated signals. That is, the AUTOSAR COM module shall execute all configured [ComDataInvalidAction](#page-187-0) for all included signals and signal groups.c

When receiving large I-PDUs the internal I-PDU buffer is overwritten gradually. Thus, unless the old signal is not stored somewhere else (for example in a shadow buffer of a signal group), the COM module runs the risk to lose signal data information that might

75 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

• call to [Com\\_StartOfReception](#page-129-2): for initiating the RX request

AUTOSAR COM module's internal receive buffer

TP [\[14\]](#page-14-15).

<span id="page-74-2"></span>**[SWS\_Com\_00863]**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

transmission is delayed over the next cycle.

<span id="page-74-0"></span>**7.5.2 Reception of Large Signals / I-PDUs**

reception process

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

be needed in certain scenarios, for example:

• receiving a signal with an unset update-bit

<span id="page-74-1"></span>**[SWS\_Com\_00838]**

report the runtime error [COM\\_E\\_SKIPPED\\_TRANSMISSION](#page-87-6).c

• providing the last value in case the RX-filter is not passed

ment) is defined and the invalid value is received

This does not mean it is necessary to implement a queue.

*Upstream requirements:* [SRS\\_Com\\_02094,](#page-23-0) [SRS\\_Com\\_02098](#page-23-7)

can be calculated from the length of the received I-PDU.

groups in combination with large or dynamic length signals.

<span id="page-75-1"></span>**[SWS\_Com\_00882]**

(e.g. buffering).

<span id="page-75-2"></span>**[SWS\_Com\_00753]**

[\[SWS\\_Com\\_00755\]](#page-223-4).

[SignalType](#page-189-0) UINT8\_DYN.c

length signal to byte boundaries.

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

<span id="page-75-0"></span>**7.6 Dynamic Length Signals**

• providing the last value in case there is only an invalid notification (but no replace-

dIf the AUTOSAR COM module receives signals via large I-PDUs and these signals have features configured that need to keep the old value in certain cases, the AU-TOSAR COM module shall correctly provide the old value for signals received via a

It is open to the implementation to find efficient means for providing the old values and to derive from the configuration, which signals or I-PDUs need an additional handling

A dynamic length signal is a signal which length can vary at run-time. The maximal length of a dynamic length signal needs to be specified at configuration time. A dy-

dFor dynamic length signals, the AUTOSAR COM module shall only support the [Com-](#page-189-0)

Restricting the type to a UINT8-array type also restricts the placement of the dynamic

All other signals, potentially including large signals, must be packed in front of the dynamic length signal (see [\[SWS\\_Com\\_00754\]](#page-222-5), [\[SWS\\_Com\\_00755\]](#page-223-4) and [\[SWS\\_Com\\_00756\]](#page-223-5)). Therefore, it is not required to encode the length of the dynamic length signal within the I-PDU. On receiver side, the length of the dynamic length signal

It is allowed to configure an update-bit for a dynamic length signal. In this case, the update-bit must be located in front of the dynamic length signal, see also

There is no restriction in the AUTOSAR COM module preventing the usage of signal

76 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

large I-PDU in the same way as for signals received via normal I-PDUs.c

namic length signal has to be transmitted in a dynamic length I-PDU.

Dynamic length signals are not restricted to be sent via transport protocol. However, the maximum length of the I-PDU containing the dynamic length signal must respect

In case of I-PDUs with dynamic length signals that shall be sent via CAN FD [\[12\]](#page-14-13) it is recommended to use the Multi PDU Mapping feature of the IpduM. This avoids misinterpretation of the received length due to the discrete data lengths of CAN FD

For sending a dynamic length signal, the user (e.g. RTE or SwCluC) needs to specify the actual length at the send call. The corresponding API is [Com\\_SendDynSignal](#page-106-4).

dAt a call to [Com\\_SendDynSignal](#page-106-4), the AUTOSAR COM module shall set the length of the corresponding dynamic length I-PDU to the smallest length that includes the dynamic length signal. The length of the dynamic signal shall be equal to the value of

The AUTOSAR COM module is able to send dynamic length I-PDUs via normal or large I-PDUs. In any case, it needs to pass the length of the dynamic I-PDU to the

dWhen the AUTOSAR COM module invokes PduR\_ComTransmit for a dynamic length I-PDU, the SduLength of the PduInfoType shall be set according the last update (or init

For receiving a dynamic length signal, the users (e.g. RTE, SwCluC) need to be in-

dAt reception of a dynamic length I-PDU, the AUTOSAR COM module shall calculate

77 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-76-0"></span>**7.6.1 Transmission of Dynamic Length Signals / I-PDUs**

input parameter "Length" passed in the API [Com\\_SendDynSignal](#page-106-4).c

value if not yet sent) of the included dynamic length signal.c

<span id="page-76-1"></span>**7.6.2 Reception of Dynamic Length Signals / I-PDUs**

the length of the contained dynamic length signal, by:

the bus-specifc restrictions.

<span id="page-76-2"></span>**[SWS\_Com\_00757]**

lower layers.

<span id="page-76-4"></span>**[SWS\_Com\_00832]**

formed about the actual size.

*Upstream requirements:* [SRS\\_Com\\_02093](#page-23-8)

<span id="page-76-3"></span>**[SWS\_Com\_00758]**

*Upstream requirements:* [SRS\\_Com\\_02093](#page-23-8)

*Upstream requirements:* [SRS\\_Com\\_02093](#page-23-8)

frames.

<dynamic signal length in bytes> = <received I-PDU length in bytes>

[Com\\_ReceiveDynSignal](#page-109-4) returns the length of a dynamic length signal, calculated as

COM supports MetaData in PDUs received from and transmitted to PduR, and in Signals exchanged with the user (e.g. RTE or SwCluC). One possibility to use MetaData during transmission is to use [Com\\_TriggerIPDUSendWithMetaData](#page-123-4) to trigger transmission of an I-PDU with a defined set of MetaData. The other is to use the APIs [Com\\_SendSignalWithMetaData](#page-116-4), [Com\\_SendDynSignalWith-](#page-117-2)[MetaData](#page-117-2), [Com\\_SendSignalGroupWithMetaData](#page-118-2), [Com\\_SendSignalGroupAr](#page-119-5)[rayWithMetaData](#page-119-5) to provide MetaData for the next transmission of the I-PDU containing the signal. Received MetaData will be stored alongside the I-PDU and can be accessed using [Com\\_ReceiveDynSignalWithMetaData](#page-114-4), [Com\\_ReceiveSignal-](#page-114-5)[WithMetaData](#page-114-5), [Com\\_ReceiveSignalGroupWithMetaData](#page-115-2), [Com\\_ReceiveSig-](#page-116-5)

**[SWS\_Com\_00887]** dIf MetaData is configured for a transmitted I-PDU, the I-PDU shall be transmitted with the MetaData last provided by the user (e.g. RTE or SwClu C), or, if no MetaData has been provided by the user, with the configured default values specified by [ComMetaDataDefaultItem](#page-181-1) containers. MetaData provided by [Com\\_-](#page-123-4) [TriggerIPDUSendWithMetaData](#page-123-4) shall just be used for the transmission triggered

**[SWS\_Com\_00888]** dIf MetaData is configured for a received I-PDU, received Meta

<span id="page-77-1"></span>**7.8 Interface between AUTOSAR COM Module and the PDU Router**

[\[3\]](#page-14-4) leaves the interface between COM and the lower layers undefined. In AUTOSAR, the only lower layer that the AUTOSAR COM module interfaces to is the PDU Router.

The AUTOSAR COM module uses the PDU Router in two different modes, depending on the type of the I-PDU it will be transported with the bus-specific transport protocol or without. If an I-PDU is supposed to be sent via TP, is configured per configuration

78 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Data shall be stored for access by the user (e.g. RTE or SwCluC).c

- <[ComBitPosition](#page-186-3) of dynamic length signal> / 8c

defined above.

by this call.c

parameter [ComIPduType](#page-174-0).

<span id="page-77-0"></span>**7.7 MetaData Handling**

[nalGroupArrayWithMetaData](#page-116-5).

<span id="page-78-0"></span>**[SWS\_Com\_00138]**

<span id="page-78-1"></span>**[SWS\_Com\_00759]**

<span id="page-78-2"></span>**[SWS\_Com\_00760]**

mit function.c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02096](#page-23-9)

See column normal I-PDUs in Table [7.6.](#page-0-0)

*Upstream requirements:* [SRS\\_Com\\_02096](#page-23-9)

Com's interfaces for modules that use TP.c

See column TP I-PDUs in Table [7.6.](#page-0-0)

using Com's interfaces for modules that do not use TP.c

module and the AUTOSAR COM module for normal I-PDUs.

PduR\_ComTransmit X X [Com\\_TxConfirmation](#page-128-4) X - [Com\\_RxIndication](#page-126-4) X - [Com\\_TriggerTransmit](#page-125-5) X - [Com\\_TpTxConfirmation](#page-128-5) - X [Com\\_TpRxIndication](#page-127-2) - X [Com\\_StartOfReception](#page-129-2) - X [Com\\_CopyRxData](#page-131-3) - X [Com\\_CopyTxData](#page-132-3) - X

[ComIPduType](#page-174-0). The API description itself is specified in Chapter [7.13.](#page-91-0)

**API normal I-PDUs TP I-PDUs**

dThe AUTOSAR COM module shall send out I-PDUs by a calling the PduR\_ComTrans-

dIf the AUTOSAR COM module sends out an I-PDU with [ComIPduType](#page-174-0) configured to NORMAL, the AUTOSAR COM module shall expect to be called by the PDU Router

dIf the AUTOSAR COM module sends out an I-PDU with [ComIPduType](#page-174-0) configured to TP, the AUTOSAR COM module shall expect to be called by the PDU Router using

The interaction diagram in Chapter [9.1](#page-145-1) shows the interaction between the PDU Router

Table [7.6](#page-0-0) gives an overview, which API between the AUTOSAR COM module and the PDU Router is used for a concrete I-PDU with respect to the configured value of

**Table 7.6: API to PDU Router with respect to ComIPduType**

79 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

To enable the receiver of a signal / signal group to identify whether the sender has updated the data in this signal / signal group before sending, the AUTOSAR COM

The update-bits indicate whether the user (e.g. RTE or SwCluC) on sender-side has updated a signal value, before the I-PDU, containing that signal, was transmitted to the

Update-bits are not allowed if transmission mode DIRECT is used with [ComTxMode-](#page-203-0)

By configuration on sender- and on receiver-side, it is possible to add separately for

The position of the update-bit is configurable by configuration parameter [ComUp](#page-189-8)[dateBitPosition](#page-189-8). [ComUpdateBitPosition](#page-189-8) is included within the configuration container [ComSignal](#page-186-2). Hence, it is ensured that the signal / signal group and the

dThe AUTOSAR COM module shall handle the update-bit only internally and not as

The update-bits are not directly visible or accessible by AUTOSAR Software Compo-

dThe AUTOSAR COM module shall interpret the update-bit as follows: 0 indicates "cleared / data has not been updated", 1 indicates "set / data has been updated".c

dIf the user (e.g. RTE or SwCluC) updates the value of a signal by calling [Com\\_-](#page-105-5) [SendSignal](#page-105-5), the AUTOSAR COM module shall set the update-bit of this signal.c

80 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[NumberOfRepetitions](#page-203-0) greater or equal 1 (see [\[SWS\\_Com\\_00310\]](#page-223-0)).

corresponding update-bit are always part of the same I-PDU.

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-19-1) [SRS\\_Com\\_02030](#page-20-0)

The initialization of update-bits is defined by [\[SWS\\_Com\\_00117\]](#page-36-5).

each signal and / or separately for each signal group at most one update-bit.

<span id="page-79-0"></span>**7.9 Update-Bits**

PDU Router.

<span id="page-79-3"></span>**[SWS\_Com\_00055]**

<span id="page-79-2"></span>**[SWS\_Com\_00059]**

<span id="page-79-1"></span>**7.9.1 Sender Side**

<span id="page-79-4"></span>**[SWS\_Com\_00061]**

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

nents.

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

part of the signal or signal group.c

module supports update-bits.

<span id="page-80-5"></span>**[SWS\_Com\_00801]**

<span id="page-80-1"></span>**[SWS\_Com\_00062]**

Transmit returned E\_OK.c

<span id="page-80-3"></span>**[SWS\_Com\_00577]**

<span id="page-80-4"></span>**[SWS\_Com\_00578]**

[Com\\_TriggerTransmit](#page-125-5).c

<span id="page-80-0"></span>**7.9.2 Receiver Side**

<span id="page-80-2"></span>**[SWS\_Com\_00324]**

<span id="page-80-6"></span>**[SWS\_Com\_00802]**

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

swapping, if the signal's update bit is set.c

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

dIf the user (e.g. RTE or SwCluC) updates a signal group by calling [Com\\_SendSig](#page-110-5)[nalGroup](#page-110-5), the AUTOSAR COM module shall set the update-bit of this signal group.c

dIf the parameter [ComTxIPduClearUpdateBit](#page-180-1) of an I-PDU is configured to Transmit, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTransmit and PduR\_Com

dIf the parameter [ComTxIPduClearUpdateBit](#page-180-1) of an I-PDU is configured to Confirmation, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTransmit, PduR\_Com

dIf the parameter [ComTxIPduClearUpdateBit](#page-180-1) of an I-PDU is configured to Trigger Transmit, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after the contents of this I-PDU was successfully requested by

dIf a signal or signal group with an attached update bit is received, the AUTOSAR COM module shall only process this signal, i.e. filter, notification, signal based gateway, byte

dIf a signal or signal group with an attached update bit is received and the update-bit

81 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

is not set, the AUTOSAR COM module shall discard this signal.c

Transmit returned E\_OK and the I-PDU was successfully confirmed.c

If the signal has not been updated, the signal will not be routed via the signal gateway.

If the user (e.g. RTE or SwCluC) reads a signal with an associated cleared update-bit,

dThe AUTOSAR COM module shall interpret a signal / signal group as updated if the

For the behavior of reception deadline monitoring on signals with update-bits, see

The signal gateway is an integrated part of the AUTOSAR COM module. Any external

The AUTOSAR COM module's signal gateway works with signals and signal groups.

The AUTOSAR COM module's signal gateway supports only static routing for the [ComGwMapping](#page-207-1) configuration container. It is only possible to configure routes inde-

The destination of a signal or group signal can be configured either per [ComGwDes](#page-209-2)[tinationDescription](#page-209-2) container or via [ComGwSignal](#page-212-1) reference. The transmission mode will be selected based on the TMCs of other associated signals of the I-PDU. In case no signal contributes to the TMS calculation, the transmission mode [ComTxMod-](#page-205-2)

dThe AUTOSAR COM module's signal gateway shall copy the value of routed signals / group signals to the signals / group signals for transmission according to configuration,

The [ComGwMapping](#page-207-1) configuration allows to configure routing a signal / group signal from one source signal / group signal to zero (no signal gateway functionality) or more

The AUTOSAR COM module's signal gateway does not support to process signals or

82 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

group signals that are contained within a large I-PDU, see [\[SWS\\_Com\\_00598\]](#page-225-5).

signal has an update-bit attached, and the value of the update-bit is set.c

modules, except the cyclic task call, cannot access the signal gateway.

pendently of the contents of the routed signals and group signals.

*Upstream requirements:* [SRS\\_GTW\\_06055,](#page-24-1) [SRS\\_GTW\\_06089](#page-24-2)

It will only be discarded.

<span id="page-81-1"></span>**[SWS\_Com\_00067]**

Chapter [7.3.6.1.](#page-59-1)

<span id="page-81-0"></span>**7.10 Signal Gateway**

the init value or the last received value is returned.

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

[eTrue](#page-205-2) [\[SWS\\_Com\\_00677\]](#page-40-2) will be used.

<span id="page-81-2"></span>**[SWS\_Com\_00377]**

see [ComGwMapping](#page-207-1).c

destinations (1:n).

<span id="page-82-2"></span>**[SWS\_Com\_00872]**

the receiver side:

c

c

2. I-PDU callout

<span id="page-82-3"></span>**[SWS\_Com\_00873]**

1. set of update-bits

4. I-PDU callout

See also Figure [7.4.](#page-91-1)

<span id="page-82-1"></span>**[SWS\_Com\_00357]**

stopped as well.

<span id="page-82-0"></span>**7.10.1 Dealing with Signals**

*Upstream requirements:* [SRS\\_GTW\\_06002](#page-24-3)

the sender side:

3. check of update-bits

*Upstream requirements:* [SRS\\_GTW\\_06055,](#page-24-1) [SRS\\_GTW\\_06089](#page-24-2)

4. endianness conversion and sign extension

2. endianness conversion and sign extension

3. I-PDU transmission mode selection

*Upstream requirements:* [SRS\\_GTW\\_06055,](#page-24-1) [SRS\\_GTW\\_06089](#page-24-2)

dThe Signal Gateway shall support the following I-PDU / signal-processing stages on

dThe Signal Gateway shall support the following I-PDU / signal-processing stages on

dThe AUTOSAR COM module shall forward signals to be routed from received I-PDUs to transmit I-PDUs. For configuration, see configuration container [ComGwMapping](#page-207-1).c

Stopping the receive I-PDU after the signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted unless it is

83 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

1. reset reception deadline monitoring timer for I-PDU based monitoring

<span id="page-83-5"></span>**[SWS\_Com\_00360]**

<span id="page-83-1"></span>**[SWS\_Com\_00361]**

it is stopped as well.

<span id="page-83-2"></span>**[SWS\_Com\_00383]**

<span id="page-83-3"></span>**[SWS\_Com\_00735]**

<span id="page-83-4"></span>**[SWS\_Com\_00833]**

tion.c

*Upstream requirements:* [SRS\\_GTW\\_06061](#page-24-4)

the endianness of the destination signal.c

<span id="page-83-0"></span>**7.10.2 Dealing with Group Signals**

*Upstream requirements:* [SRS\\_GTW\\_06056](#page-24-5)

*Upstream requirements:* [SRS\\_GTW\\_06056](#page-24-5)

*Upstream requirements:* [SRS\\_GTW\\_06056](#page-24-5)

dIf the endianness of a received signal to be routed differs from the endianness of a related destination signal, the AUTOSAR COM module shall convert its endianness to

dThe AUTOSAR COM module shall forward routed group signals from received I-PDUs

Stopping the receive I-PDU after the group signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted unless

dThe AUTOSAR COM module shall route all group signals belonging to the same signal group in a consistent manner. Therefore, the AUTOSAR COM module shall transfer the data of a signal group as one consistent (sub-)set of data during a routing opera-

dThe AUTOSAR COM module shall support routing consistently a subset of group

dThe AUTOSAR COM module shall support routing of individual group signals of a source signal group to a individual target signals (which are not part of signal group).c

84 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

signals of a source signal group into a reduced target signal group.c

*Upstream requirements:* [SRS\\_GTW\\_06002,](#page-24-3) [SRS\\_GTW\\_06056,](#page-24-5) [SRS\\_GTW\\_06061](#page-24-4)

to transmit I-PDUs. See also configuration container [ComGwMapping](#page-207-1).c

<span id="page-84-4"></span>**[SWS\_Com\_00362]**

<span id="page-84-5"></span>**[SWS\_Com\_00701]**

signals are meant.

<span id="page-84-2"></span>**[SWS\_Com\_00702]**

<span id="page-84-3"></span>**[SWS\_Com\_00703]**

/ signal group.c

*Upstream requirements:* [SRS\\_GTW\\_06061](#page-24-4)

*Upstream requirements:* [SRS\\_GTW\\_06089](#page-24-2)

<span id="page-84-1"></span>**7.10.4 Handling of Update-Bits**

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

/ signal group after it was sent.c

dIf the endianness of a received group signal to be routed differs from the endianness of a related destination (group) signal, the AUTOSAR COM module shall convert its

dThe AUTOSAR COM module's signal gateway shall route signal and group signals

In case of a not in time received signal or group signal the AUTOSAR COM module's

The routing relations for signal groups are solely defined on the group signals. However, with respect to the update-bit the integrated signal gateway has to respect the update-bits of the enclosing signal groups. Hence, when update-bits of signal groups are referenced within this chapter the signal groups that include the configured group

dIf both, the received signal / signal group and the destination signal / signal group have an update-bit ([ComUpdateBitPosition](#page-189-8)) configured and the update-bit of the received signal / signal group is set, the AUTOSAR COM module shall route the signal / signal group with the set update-bit and clear the update-bit of the destination signal

dIf the received signal / signal group and the destination signal / signal group have an update-bit ([ComUpdateBitPosition](#page-189-8)) configured, and the update-bit of the received signal / signal group is not set, the AUTOSAR COM module shall not route this signal

85 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

endianness to the endianness of the destination (group) signal.c

<span id="page-84-0"></span>**7.10.3 Routing of Out-Timed Signals and Signal Groups**

signal gateway will route these signal or group signal anyway.

even if any configured reception deadline monitoring timeout expired.c

<span id="page-85-3"></span>**[SWS\_Com\_00704]**

<span id="page-85-4"></span>**[SWS\_Com\_00705]**

<span id="page-85-5"></span>**[SWS\_Com\_00706]**

signal group.c

update-bit.c

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

*Upstream requirements:* [SRS\\_Com\\_02030](#page-20-0)

<span id="page-85-0"></span>**7.10.5 Decoupling Signal Gateway**

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-20-4)

*Upstream requirements:* [SRS\\_BSW\\_00425,](#page-20-3) [SRS\\_BSW\\_00432](#page-20-4)

gateway from interrupt routines.

<span id="page-85-1"></span>**[SWS\_Com\_00359]**

<span id="page-85-2"></span>**[SWS\_Com\_00466]**

the following sequence:

I-PDUs.c

dIf the received signal / signal group has an update-bit ([ComUpdateBitPosition](#page-189-8)) configured, but the destination signal has no update-bit configured, and the update-bit is set, the AUTOSAR COM module shall route this signal / signal group without the

dIf the received signal / signal group has an update-bit ([ComUpdateBitPosition](#page-189-8)) configured, but the destination signal has no update-bit configured, and the update-bit

dIf the received signal / signal group has no update-bit ([ComUpdateBitPosition](#page-189-8)) configured and the destination signal / signal group has an update-bit configured, the AUTOSAR COM module shall set the update-bit of the destination signal when a new signal / signal group was received and clear it after sending of the destination signal /

To protect interrupt routines used for I-PDU reception from incalculable and perhaps expensive time usage, it is necessary to decouple the AUTOSAR COM module's signal

dThe AUTOSAR COM module shall execute all functions of its signal gateway during the function call [Com\\_MainFunctionRouteSignals](#page-135-5). During this function call, the AUTOSAR COM module's signal gateway shall check received routed signals and group signals and copy them from the related receive I-PDUs to the related transmit

dWithin [Com\\_MainFunctionRouteSignals](#page-135-5), the AUTOSAR COM module shall evaluate the transfer properties and transmission modes and perform its routing actions in

86 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

is not set, the AUTOSAR COM module shall not route this signal / signal group.c

1. copy all gated signals from the source to the target I-PDUs

[MainFunctionTx](#page-134-4) or [Com\\_MainFunctionRouteSignals](#page-135-5).

In the case, that a target I-PDU contains gated signals with [ComTransferProperty](#page-189-4) TRIGGERED that are newly received, the sending may be performed in either [Com\\_-](#page-134-4)

dThe AUTOSAR COM module shall sent out an I-PDU at most once while one call to

Section "Error Handling" of the document [\[5\]](#page-14-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

87 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

2. evaluate the TMC of all gated signals

*Upstream requirements:* [SRS\\_GTW\\_06055](#page-24-1)

[Com\\_MainFunctionRouteSignals](#page-135-5).c

<span id="page-86-0"></span>**7.11 Error Classification**

the respective subsections below.

c

See also Figure [7.1.](#page-44-0)

<span id="page-86-1"></span>**[SWS\_Com\_00539]**

BSW modules.

3. evaluate the TMS for the target I-PDUs

<span id="page-87-0"></span>**7.11.1 Development Errors**

Error code if any API service (except Com\_Get Status, Com\_GetVersionInfo, Com\_MainFunction Rx, Com\_MainFunctionTx and Com\_Main FunctionRouteSignals) is called before the AUTOSAR COM module was initialized with Com\_

Init or after a call to Com\_DeInit

<span id="page-87-1"></span>**7.11.2 Runtime Errors**

<span id="page-87-2"></span>**7.11.3 Production Errors**

There are no production errors.

<span id="page-87-3"></span>**7.11.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_BSW\\_00452](#page-20-6)

d

c

d

c

<span id="page-87-4"></span>**[SWS\_Com\_91014] Definiton of development errors in module Com**

*Type of error Related error code Error value* API service called with wrong parameter COM\_E\_PARAM 0x01

NULL pointer checking COM\_E\_PARAM\_POINTER 0x03 Invalid configuration set selection COM\_E\_INIT\_FAILED 0x04

*Type of error Related error code Error value* Transmission request was skipped COM\_E\_SKIPPED\_TRANSMISSION 0x05

88 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-87-5"></span>**[SWS\_Com\_91015] Definiton of runtime errors in module Com**

<span id="page-87-6"></span>COM\_E\_UNINIT 0x02

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-19-2) [SRS\\_BSW\\_00414](#page-20-5)

<span id="page-88-0"></span>**7.12 AUTOSAR COM Module's Interaction Model**

<span id="page-88-1"></span>**[SWS\_Com\_00396]**

2. check update-bits

4. data invalidation

5. reception filtering

7. notification

<span id="page-88-2"></span>**[SWS\_Com\_00744]**

[mUser\\_CbkRxTOut>](#page-140-3).c

*Upstream requirements:* [SRS\\_Com\\_02089](#page-23-2)

order:

c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

3. endianness conversion and sign extension

configuration what parts are present / used in a concrete implementation.

This chapter corresponds to the chapter Functional Model of Interaction Layer of [\[3\]](#page-14-4). The following figures illustrate the behavior of the Interaction layer for external reception and external transmission. The complete functionality is shown but it depends on the

dA received signal or signal group can be configured for various processing steps. The AUTOSAR COM module shall execute the configured processing steps in the following

1. reset reception deadline monitoring timer for I-PDU based monitoring

6. reset reception deadline monitoring timer for signal based monitoring

dIn case both [ComRxDataTimeoutAction](#page-188-0) and [<ComUser\\_CbkRxTOut>](#page-140-3) is configured for a [ComSignal](#page-186-2) or a [ComSignalGroup](#page-191-2), the AUTOSAR COM module shall first call the configured [ComRxDataTimeoutAction](#page-188-0) and then call the configured [<Co-](#page-140-3)

89 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-89-0"></span>**Figure 7.2: The AUTOSAR COM module's interaction model for transmission**

90 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-90-0"></span>**Figure 7.3: The AUTOSAR COM module's interaction model for reception**

91 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-91-1"></span>**Figure 7.4: The AUTOSAR COM module's interaction model for integrated Signal Gate-**

The endianness conversion and sign extension on receiver side are needed to feed the TMS with a correct data format. This endianness conversion is only necessary if the endianness of the Rx-bus differs from the endianness of the CPU. The endianness conversion on the sender side is only necessary if the endianness of the Rx-bus differs

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a per-network-type basis, i.e., the Flex Ray, CAN, and Ethernet part of the Com-Stack shall be locatable onto different distinct

In order to support such a flexible allocation with reducing the amount of cross-partition communication (and thus potentially blocking synchronization) the main threads of execution in the Com module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception /

92 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**way**

from the endianness of the Tx-bus.

<span id="page-91-0"></span>**7.13 Multicore Distribution**

partitions (cores).

transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi-partition capable communication and synchronization primitives. The only exception in the Com module is the signal gateway

In order to manage different timing requirements each MainFunction defines its time

dComIPdus shall be processed within the MainFunction, which is referenced via

dIf [ComPreparationNotification](#page-162-0) is configured, the respective [Com\\_CbkTxPrep](#page-141-2)

d[Com\\_MainFunctionRouteSignals](#page-135-5) shall only handle ComIPdus and their gateway signals routings which reference to the [Com\\_MainFunctionRouteSignals](#page-135-5) via Com

SwCluC groups the AUTOSAR embedded software into cluster (SWCL). It describes Host- and Application Cluster. Per machine, there is one Host-Cluster which contains most of or even all the BSW modules. The Application Software Cluster contains mostly

From within a Software Cluster, the COM APIs are not accessed directly. Instead, accesses are done via a Proxy module ("Low Proxy"). For COM this means that it can

93 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

shall be called within MainFunctionTx before I-PDU processing is started.c

<span id="page-92-0"></span>**7.14 Software Cluster Connection Layer (SwCluC)**

which needs special consideration.

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-20-4)

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-20-4)

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-20-4)

have more than one upper layer users:

• The SwCluC Low Proxy

• User defined

• The RTE (of the Host Software Cluster)

MainFunctionRouteSignalsRef.c

[ComIPduMainFunctionRef](#page-175-0).c

base individually.

<span id="page-92-1"></span>**[SWS\_Com\_00885]**

<span id="page-92-2"></span>**[SWS\_Com\_00886]**

<span id="page-92-3"></span>**[SWS\_Com\_00890]**

application SW-C.

**Figure 7.5**

For the callback-interface, COM can serve an arbitrary number of users, which each

There is a Low proxy on every ECUC partition, where COM services are used by the Application Software Component. Proxies and COM only interact in the same partition scope. Any partition crossing of a signal or signal group has to be done within the the

94 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

define their individual set of callback functions.

SWC or within the Low Proxy.

**Figure 7.6**

*Name Description ID*

dIf security event reporting is enabled by [ComEnableSecurityEventReport](#page-154-0)[ing](#page-154-0), the respective security events shall be reported to the IdsM by invoking

95 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Signal or group signal is received with unexpected value. 89

<span id="page-94-0"></span>**7.15 Security Events**

*Status:* DRAFT

SEV\_COM\_RX\_SIGNAL\_VALUE\_

UNEXPECTED

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-19-3)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-19-3)

IdsM\_SetSecurityEventWithContextData.c

<span id="page-94-1"></span>**[SWS\_Com\_00900] Security events for Com**

<span id="page-94-2"></span>**[SWS\_Com\_00901] Security event reporting**

<span id="page-95-0"></span>**[SWS\_Com\_00902] SEV\_COM\_RX\_SIGNAL\_VALUE\_UNEXPECTED**

the security event [SEV\\_COM\\_RX\\_SIGNAL\\_VALUE\\_UNEXPECTED](#page-157-1).c

*SEV Name SEV\_COM\_RX\_SIGNAL\_VALUE\_UNEXPECTED*

*Context Data Data Type Allowed Values*

*Description* Signal or group signal is received with unexpected value.

dIf [SEV\\_COM\\_RX\\_SIGNAL\\_VALUE\\_UNEXPECTED](#page-157-1) is configured and the AUTOSAR COM module filters out a signal or group signal on receiver side (exception for ONE\_EVERY\_N and NEVER [ComFilterAlgorithm](#page-166-0) types), the module shall report

<span id="page-95-1"></span>**[SWS\_Com\_00903] Security event context data definition: SEV\_COM\_RX\_SIG-**

96 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Upstream requirements:* [RS\\_Ids\\_00810](#page-19-3)

**NAL\_VALUE\_UNEXPECTED** *Status:* DRAFT

*ID* 89

*Context Data Version* 1

ComHandleId uint16

d

c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-19-3)

<span id="page-96-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-19-4)

*Module Header File Imported Type*

In this chapter, all types included from the following files are listed:

<span id="page-96-4"></span>**[SWS\_Com\_00609] Definition of imported datatypes of module Com**

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h CbkHandleIdType (draft)

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_VersionInfoType

<span id="page-96-8"></span><span id="page-96-6"></span>COM\_INIT – The AUTOSAR COM module is initialized and

<span id="page-96-7"></span>COM\_UNINIT 0x00 The AUTOSAR COM module is not initialized

97 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

usable.

or not usable. This shall be the default value after reset. This status shall have the value 0.

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

IdsM IdsM\_Types.h IdsM\_SecurityEventIdType

<span id="page-96-5"></span>**[SWS\_Com\_00819] Definition of datatype Com\_StatusType**

*Description* This is a status value returned by the API service Com\_GetStatus().

Std Std\_Types.h Std\_ReturnType

<span id="page-96-1"></span>**8.1 Imported types**

<span id="page-96-2"></span>**8.2 Type definitions**

<span id="page-96-3"></span>**8.2.1 Com\_StatusType**

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-19-5)

*Name* Com\_StatusType *Kind* Enumeration

*Available via* Com.h

d

c

d

c

*Range*

Comtype

<span id="page-97-0"></span>**8.2.2 Com\_SignalIdType**

<span id="page-97-4"></span>*Name* Com\_SignalIdType

<span id="page-97-1"></span>**8.2.3 Com\_SignalGroupIdType**

<span id="page-97-5"></span>*Name* Com\_SignalGroupIdType

*Kind* Type *Derived from* uint16

*Available via* Com.h

*Kind* Type *Derived from* uint16

*Available via* Com.h

d

c

d

c

<span id="page-97-2"></span>**[SWS\_Com\_00820] Definition of datatype Com\_SignalIdType**

*Range* 0..<SignalIdmax> – Zero-based integer number

<span id="page-97-3"></span>**[SWS\_Com\_00821] Definition of datatype Com\_SignalGroupIdType**

*Range* 0..<SignalGroupIdmax> – Zero-based integer number

98 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Upstream requirements:* [SRS\\_Com\\_02037,](#page-21-0) [SRS\\_BSW\\_00441](#page-20-7)

*Description* The AUTOSAR COM module's signal object identifier.

*Upstream requirements:* [SRS\\_Com\\_02041,](#page-21-2) [SRS\\_BSW\\_00441](#page-20-7)

*Description* The AUTOSAR COM module's signal group object identifier.

<span id="page-98-0"></span>**8.2.4 Com\_IpduGroupIdType**

*Name* Com\_IpduGroupIdType

*Kind* Type *Derived from* uint16

*Available via* Com.h

<span id="page-98-1"></span>**8.2.5 Com\_ConfigType**

*Name* Com\_ConfigType

<span id="page-98-2"></span>**8.3 Function definitions**

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-19-6)

*Kind* Structure

*Available via* Com.h

<span id="page-98-3"></span>**[SWS\_Com\_00321]**

d

c

d

c

*Elements*

<span id="page-98-5"></span>**[SWS\_Com\_00822] Definition of datatype Com\_IpduGroupIdType**

*Range* 0..<IpduGroupId-max> – Zero-based integer number;

*Comment* The content of the initialization data structure is implementation

specific

*Description* This is the type of the data structure containing the initialization data for COM.

dNon-reentrant functions do not have to check if they are called reentrant.c

99 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Upstream requirements:* [SRS\\_Com\\_00218,](#page-20-1) [SRS\\_BSW\\_00441](#page-20-7)

*Description* The AUTOSAR COM I-PDU module's group object identifier.

<span id="page-98-4"></span>**[SWS\_Com\_00825] Definition of datatype Com\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-20-8) [SRS\\_BSW\\_00441](#page-20-7)

<span id="page-98-6"></span>implementation specific *Type* – AUTOSAR CP R24-11

<span id="page-98-7"></span>where IpduGroupId-max < Com SupportedIPduGroups

Most of the COM functions are non-reentrant with respect to a concrete object. E.g. [Com\\_SendSignal](#page-105-5) is not reentrant for the same signal, but reentrant for different signals. Hence, if there are multiple callers of the AUTOSAR COM module they need to be synchronized on a system level, for example by using disjoint sets of signals and

The AUTOSAR COM module does not define a special COM return type. The API services return errors either by using the Std\_ReturnType as defined in [\[15\]](#page-14-16) or via a

<span id="page-99-1"></span>**[SWS\_Com\_00865] Mapping of AUTOSAR COM module's return codes** *Upstream requirements:* [SRS\\_BSW\\_00348,](#page-19-7) [SRS\\_BSW\\_00377,](#page-19-8) [SRS\\_BSW\\_00441](#page-20-7)

**Name Description Type Value Defined in** E\_OK the service has been accepted #define 0x00 StandardTypes.h E\_NOT\_OK invocation of service failed #define 0x01 StandardTypes.h

100 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

#define 0x80 Com.h

#define 0x81 Com.h

uint8 value mapped according to [\[SWS\\_Com\\_00865\]](#page-99-1).

the service is currently not available e.g. the corresponding I-PDU group

is currently not possible, because a resource is currently in use. For example, the buffer of a large I-PDU

COM\_BUSY might, but must not, be returned whenever a signal of a large I-PDU is accessed.

is stopped

is locked.

COM\_BUSY Successful execution of this function

I-PDU groups.

d

c

COM\_SERVICE\_ NOT\_AVAILABLE

<span id="page-99-0"></span>**8.3.1 Return Codes**

<span id="page-100-0"></span>**8.3.2 Start-Up and Control Services**

<span id="page-100-2"></span>**[SWS\_Com\_00432] Definition of API function Com\_Init**

<span id="page-100-3"></span>[const Com\\_ConfigType\\*](#page-98-6) config

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-19-9) [SRS\\_BSW\\_00404,](#page-20-8) [SRS\\_BSW\\_00405,](#page-20-9) [SRS\\_BSW\\_-](#page-19-1) [00101,](#page-19-1) [SRS\\_BSW\\_00358,](#page-19-10) [SRS\\_BSW\\_00414](#page-20-5)

*Parameters (in)* config Pointer to the AUTOSAR COM module's configuration data.

*Description* This service initializes internal and external interfaces and variables of the AUTOSAR COM

are mapped to partitions), Com may provide one init function per partition.

The behavior of the AUTOSAR COM module is unspecified until a correct call to [Com\\_-](#page-100-3)

Caveats of [Com\\_Init](#page-100-3): It is not foreseen that [Com\\_Init](#page-100-3) pre-empts any other AU-TOSAR COM module's function. The AUTOSAR COM module can relies on the rest

101 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

module layer for the further processing. After calling this function the inter-ECU communication

In configurations, in which Com is assigned to more than one partition (i.e. Com\_MainFunctions

<span id="page-100-1"></span>**8.3.2.1 Com\_Init**

*Service Name* Com\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Com\_Init (

)

is still disabled.

of the system that [Com\\_Init](#page-100-3) is not called in such a way.

d

c

[Init](#page-100-3) is made.

<span id="page-101-0"></span>**8.3.2.2 Com\_DeInit**

d

c

groups.c

<span id="page-101-2"></span>**[SWS\_Com\_00130] Definition of API function Com\_DeInit**

*Description* This service stops the inter-ECU communication. All started I-PDU groups are stopped and

dThe AUTOSAR COM module's function [Com\\_DeInit](#page-101-3) shall stop all started I-PDU

Caveats of [Com\\_DeInit](#page-101-3): It is not foreseen that [Com\\_DeInit](#page-101-3) pre-empts any AU-TOSAR COM module's function. The AUTOSAR COM module can relies on the rest

102 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

AUTOSAR COM module is put into an not initialized state.

have to be started again, if needed, after Com\_Init is called. By a call to Com\_DeInit the

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-19-11)

*Syntax* void Com\_DeInit (

<span id="page-101-3"></span>void )

*Service Name* Com\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-19-11)

of the system that [Com\\_DeInit](#page-101-3) is not called in such a way.

<span id="page-101-1"></span>**[SWS\_Com\_00129]**

<span id="page-102-0"></span>**8.3.2.3 Com\_IpduGroupStart**

d

c

d

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Syntax* void Com\_IpduGroupStart (

)

*Service Name* Com\_IpduGroupStart

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-102-1"></span>**8.3.2.4 Com\_IpduGroupStop**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Syntax* void Com\_IpduGroupStop (

)

*Service Name* Com\_IpduGroupStop

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

*Sync/Async* Synchronous

<span id="page-102-2"></span>**[SWS\_Com\_91001] Definition of API function Com\_IpduGroupStart**

<span id="page-102-4"></span>[Com\\_IpduGroupIdType](#page-98-7) IpduGroupId,

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

<span id="page-102-3"></span>**[SWS\_Com\_91002] Definition of API function Com\_IpduGroupStop**

<span id="page-102-5"></span>[Com\\_IpduGroupIdType](#page-98-7) IpduGroupId

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

5

103 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (in)* IpduGroupId Id of I-PDU group to be stopped

group

*Description* Starts a preconfigured I-PDU group. For example, cyclic I-PDUs will be sent out cyclically after

initialize flag to request initialization of the data in the I-PDUs of this I-PDU

the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter objects and shadow buffers of signal groups have

boolean initialize

*Parameters (in)* IpduGroupId Id of I-PDU group to be started

to be (re-)initialized.

4

*Description* Stops a preconfigured I-PDU group. For example, cyclic I-PDUs will be stopped after the call of

<span id="page-103-3"></span>**[SWS\_Com\_91004] Definition of API function Com\_EnableReceptionDM**

<span id="page-103-4"></span>[Com\\_IpduGroupIdType](#page-98-7) IpduGroupId

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group. *Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be enabled.

*Description* Enables the reception deadline monitoring for the I-PDUs within the given I-PDU group.

<span id="page-103-2"></span>**[SWS\_Com\_91003] Definition of API function Com\_DisableReceptionDM**

[Com\\_IpduGroupIdType](#page-98-7) IpduGroupId

<span id="page-103-5"></span>5

104 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Com\_IpduGroupStop().

*Return value* None

*Available via* Com.h

<span id="page-103-0"></span>**8.3.2.5 Com\_EnableReceptionDM**

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

*Service Name* Com\_EnableReceptionDM

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-103-1"></span>**8.3.2.6 Com\_DisableReceptionDM**

*Upstream requirements:* [SRS\\_Com\\_00192](#page-20-2)

*Service Name* Com\_DisableReceptionDM

*Service ID [hex]* 0x05

)

*Syntax* void Com\_DisableReceptionDM (

*Sync/Async* Synchronous

)

*Syntax* void Com\_EnableReceptionDM (

c

d

c

d

4

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group. *Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be disabled.

<span id="page-104-1"></span>**[SWS\_Com\_00194] Definition of API function Com\_GetStatus**

*Description* Disables the reception deadline monitoring for the I-PDUs within the given I-PDU group.

*Return value* [Com\\_StatusType](#page-96-6) [COM\\_UNINIT](#page-96-7): the AUTOSAR COM module is not initialized and not usable

105 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[COM\\_INIT](#page-96-8): the AUTOSAR COM module is initialized and usable

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-104-0"></span>**8.3.2.7 Com\_GetStatus**

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-19-12)

*Syntax* [Com\\_StatusType](#page-96-6) Com\_GetStatus ( void )

*Description* Returns the status of the AUTOSAR COM module.

*Service Name* Com\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service ID [hex]* 0x07

*Available via* Com.h

c

d

c

<span id="page-105-0"></span>**8.3.2.8 Com\_GetVersionInfo**

*Service Name* Com\_GetVersionInfo

*Service ID [hex]* 0x09

*Return value* None

*Available via* Com.h

<span id="page-105-1"></span>**8.3.3 Communication Services**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Syntax* uint8 Com\_SendSignal (

)

*Service Name* Com\_SendSignal

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-105-2"></span>**8.3.3.1 Com\_SendSignal**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Com\_GetVersionInfo (

)

d

c

d

<span id="page-105-3"></span>**[SWS\_Com\_00426] Definition of API function Com\_GetVersionInfo**

<span id="page-105-6"></span>Std\_VersionInfoType\* versioninfo

For configuration of [Com\\_GetVersionInfo](#page-105-6) see [ComVersionInfoApi](#page-156-0).

<span id="page-105-4"></span>**[SWS\_Com\_00197] Definition of API function Com\_SendSignal**

<span id="page-105-5"></span>[Com\\_SignalIdType](#page-97-4) SignalId, const void\* SignalDataPtr

<span id="page-105-8"></span><span id="page-105-7"></span>SignalDataPtr Reference to the signal data to be transmitted.

5

106 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (in)* SignalId Id of signal to be sent.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-20-10) [SRS\\_BSW\\_00003](#page-19-13)

*Description* Returns the version information of this module.

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

4

was stopped

handling *Description* The service Com\_SendSignal updates the signal object identified by SignalId with the signal

dThe service [Com\\_SendSignal](#page-105-5) shall update the signal object identified by [SignalId](#page-105-7)

dIf the updated signal has the [ComTransferProperty](#page-189-4) TRIGGERED and it is assigned to an I-PDU with [ComTxModeMode](#page-202-0) DIRECT or MIXED, then [Com\\_SendSignal](#page-105-5) shall perform an immediate transmission (within the next main function at the latest) of that I-PDU, unless the sending is delayed or prevented by other COM mechanisms.c

A related mechanism is for example the minimum delay timer (ComMinimumDelay-

5

107 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-106-3"></span>**[SWS\_Com\_00627] Definition of API function Com\_SendDynSignal**

<span id="page-106-4"></span>[Com\\_SignalIdType](#page-97-4) SignalId, const void\* SignalDataPtr,

uint32 Length

*Return value* uint8 E\_OK: service has been accepted

with the signal referenced by the [SignalDataPtr](#page-105-8) parameter.c

referenced by the SignalDataPtr parameter.

*Parameters (out)* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

<span id="page-106-0"></span>**8.3.3.2 Com\_SendDynSignal**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Syntax* uint8 Com\_SendDynSignal (

)

*Service Name* Com\_SendDynSignal

*Service ID [hex]* 0x21

*Sync/Async* Asynchronous *Reentrancy* Reentrant

<span id="page-106-1"></span>**[SWS\_Com\_00624]**

<span id="page-106-2"></span>**[SWS\_Com\_00625]**

Time).

d

c

E\_NOT\_OK: in case the Length is greater than the configured

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

ComSignalLength of this sent signal

COM\_BUSY: in case the TP-Buffer is locked

4

Length Length of the dynamic length signal

<span id="page-107-4"></span>SignalDataPtr Reference to the signal data to be transmitted.

was stopped

*Description* The service Com\_SendDynSignal updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

dThe service [Com\\_SendDynSignal](#page-106-4) shall update the signal object identified by [Sig-](#page-107-3)

dIf the updated signal (see [\[SWS\\_Com\\_00628\]](#page-107-0)) has the [ComTransferProperty](#page-189-4) TRIGGERED, then the function [Com\\_SendDynSignal](#page-106-4) shall perform an immediate transmission (within the next main function at the latest) of the I-PDU associated with the signal except when the signal is packed into an I-PDU with PERIODIC transmission

dIf the updated signal (see [\[SWS\\_Com\\_00628\]](#page-107-0)) has the [ComTransferProperty](#page-189-4) PENDING, then the function [Com\\_SendDynSignal](#page-106-4) shall not perform a transmission

There is no restriction regarding the minimal length of a dynamic length signal. Hence,

108 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[nalId](#page-107-3) with the signal referenced by the [SignalDataPtr](#page-107-4) parameter.c

<span id="page-107-3"></span>SignalId Id of signal to be sent.

*Return value* uint8 E\_OK: service has been accepted

*Parameters (in)*

c

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

of the I-PDU associated with the signal.c

it is allowed that a dynamic length signal has zero length.

<span id="page-107-0"></span>**[SWS\_Com\_00628]**

<span id="page-107-1"></span>**[SWS\_Com\_00629]**

<span id="page-107-2"></span>**[SWS\_Com\_00630]**

mode.c

<span id="page-108-5"></span>COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-108-0"></span>**8.3.3.3 Com\_ReceiveSignal**

d

c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Syntax* uint8 Com\_ReceiveSignal (

<span id="page-108-4"></span>)

*Service Name* Com\_ReceiveSignal

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

<span id="page-108-2"></span>**[SWS\_Com\_00631]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-108-1"></span>**[SWS\_Com\_00198] Definition of API function Com\_ReceiveSignal**

<span id="page-108-3"></span>[Com\\_SignalIdType](#page-97-4) SignalId, void\* SignalDataPtr

*Parameters (out)* SignalDataPtr Reference to the location where the received signal data shall be stored

was stopped

handling *Description* Com\_ReceiveSignal copies the data of the signal identified by SignalId to the location specified

dThe service [Com\\_ReceiveSignal](#page-108-3) shall copy the data of the signal object identified

Caveats of [Com\\_ReceiveSignal](#page-108-3): The AUTOSAR COM module relies on the fact the [SignalDataPtr](#page-108-5) is properly aligned with respect to the data type of the signal with the

109 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

given [SignalId](#page-108-4). The caller of [Com\\_ReceiveSignal](#page-108-3) has to ensure this.

*Parameters (in)* SignalId Id of signal to be received.

by SignalDataPtr.

*Return value* uint8 E\_OK: service has been accepted

by [SignalId](#page-108-4) to the position referenced by [SignalDataPtr](#page-108-5).c

<span id="page-109-0"></span>**8.3.3.4 Com\_ReceiveDynSignal**

*Service Name* Com\_ReceiveDynSignal

*Service ID [hex]* 0x22

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02092](#page-23-10)

*Upstream requirements:* [SRS\\_Com\\_02092](#page-23-10)

<span id="page-109-2"></span>**[SWS\_Com\_00711]**

<span id="page-109-3"></span>**[SWS\_Com\_00712]**

eter Length.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_ReceiveDynSignal (

<span id="page-109-5"></span>)

d

c

<span id="page-109-1"></span>**[SWS\_Com\_00690] Definition of API function Com\_ReceiveDynSignal**

<span id="page-109-4"></span>[Com\\_SignalIdType](#page-97-4) SignalId, void\* SignalDataPtr, uint32\* Length

*Parameters (inout)* Length in: maximum length that could be received out: length of the

*Description* Com\_ReceiveDynSignal copies the data of the signal identified by SignalId to the location

dThe service [Com\\_ReceiveDynSignal](#page-109-4) shall copy the data of the signal object iden-

dThe service [Com\\_ReceiveDynSignal](#page-109-4) shall return the calculated length (see [\[SWS\\_Com\\_00758\]](#page-76-3)) of the dynamic length signal identified by [SignalId](#page-109-5) in param-

110 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (out)* SignalDataPtr reference to the location where the received signal data shall be stored

was stopped

<span id="page-109-6"></span>dynamic length signal

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

the received length of the dynamic length signal

COM\_BUSY: in case the TP-Buffer is locked

specified by SignalDataPtr and stores the length of the dynamical length signal at the position

*Upstream requirements:* [SRS\\_Com\\_02092,](#page-23-10) [SRS\\_Com\\_02095](#page-23-6)

*Parameters (in)* SignalId Id of signal to be received.

*Return value* uint8 E\_OK: service has been accepted

given by the Length parameter.

tified by [SignalId](#page-109-5) to the position referenced by [SignalDataPtr](#page-109-6).c

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-110-4"></span>**[SWS\_Com\_00724]**

d

c

*Upstream requirements:* [SRS\\_Com\\_02092](#page-23-10)

referenced by [SignalDataPtr](#page-109-6).c

<span id="page-110-0"></span>**8.3.3.5 Com\_SendSignalGroup**

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Service Name* Com\_SendSignalGroup

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

this call. See [ComSignalGroup](#page-191-2) for details.c

<span id="page-110-2"></span>**[SWS\_Com\_00635]**

<span id="page-110-3"></span>**[SWS\_Com\_00637]**

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_SendSignalGroup (

*Parameters (in)* SignalGroupId Id of signal group to be sent.

associated I-PDU.

*Return value* uint8 E\_OK: service has been accepted

<span id="page-110-6"></span>)

dIn case, the Length (as in-parameter) is smaller than the received length of the dynamic length signal, [Com\\_ReceiveDynSignal](#page-109-4) shall not copy any data to the position

<span id="page-110-1"></span>**[SWS\_Com\_00200] Definition of API function Com\_SendSignalGroup**

<span id="page-110-5"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId

was stopped

handling *Description* The service Com\_SendSignalGroup copies the content of the associated shadow buffer to the

dThe service [Com\\_SendSignalGroup](#page-110-5) shall copy the content of the shadow buffer

dConfiguration of [Com\\_SendSignalGroup](#page-110-5): A signal group must be configured before

111 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

referenced by parameter [SignalGroupId](#page-110-6) to the associated I-PDU.c

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

<span id="page-111-0"></span>**8.3.3.6 Com\_ReceiveSignalGroup**

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Service Name* Com\_ReceiveSignalGroup

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

<span id="page-111-3"></span>**[SWS\_Com\_00638]**

<span id="page-111-4"></span>**[SWS\_Com\_00639]**

<span id="page-111-2"></span>**[SWS\_Com\_00461]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* uint8 Com\_ReceiveSignalGroup (

shadow buffer.

(e.g. RTE, SwCluC) by calling [Com\\_ReceiveSignal](#page-108-3).

before this call. See [ComSignalGroup](#page-191-2) for details.c

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

the I-PDU to the shadow buffer.c

d

c

<span id="page-111-1"></span>**[SWS\_Com\_00201] Definition of API function Com\_ReceiveSignalGroup**

<span id="page-111-5"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId

was stopped

handling *Description* The service Com\_ReceiveSignalGroup copies the received signal group from the I-PDU to the

dThe service [Com\\_ReceiveSignalGroup](#page-111-5) shall copy the received signal group from

After this call, the group signals could be copied from the shadow buffer to the users

dConfiguration of [Com\\_ReceiveSignalGroup](#page-111-5): A signal group must be configured

dThe AUTOSAR COM module shall always copy the last known data, or the [ComSignalInitValue](#page-197-0) if not yet written, of the I-PDU to the shadow buffer

112 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (in)* SignalGroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

by a call to [Com\\_ReceiveSignalGroup](#page-111-5) even if the I-PDU is stopped and

<span id="page-112-2"></span>**[SWS\_Com\_00851] Definition of API function Com\_SendSignalGroupArray**

<span id="page-112-4"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId, const uint8\* SignalGroupArrayPtr

SignalGroupArrayPtr Reference to the signal group array.

was stopped

Ptr to the associated I-PDU. The provided data shall correspond to the array representation of

handling *Description* The service Com\_SendSignalGroupArray copies the content of the provided SignalGroupArray

dThe service [Com\\_SendSignalGroupArray](#page-112-4) shall copy the content designated by

dThe [Com\\_SendSignalGroupArray](#page-112-4) API shall only be available when the configura-

113 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-112-5"></span>COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

COM\_SERVICE\_NOT\_AVAILABLE is returned.c

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_Com\\_02041](#page-21-2)

*Parameters (in)* SignalGroupId Id of signal group to be sent.

*Return value* uint8 E\_OK: service has been accepted

the signal group.

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_Com\\_02041](#page-21-2)

the [SignalGroupArrayPtr](#page-112-5) to the associated I-PDU.c

tion switch [ComEnableSignalGroupArrayApi](#page-154-1) is enabled.c

*Upstream requirements:* [SRS\\_Com\\_00177](#page-20-11)

*Syntax* uint8 Com\_SendSignalGroupArray (

<span id="page-112-0"></span>**8.3.3.7 Com\_SendSignalGroupArray**

*Service Name* Com\_SendSignalGroupArray

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

<span id="page-112-3"></span>**[SWS\_Com\_00852]**

<span id="page-112-1"></span>**[SWS\_Com\_00853]**

*Sync/Async* Asynchronous *Reentrancy* Reentrant

d

c

<span id="page-113-0"></span>**8.3.3.8 Com\_ReceiveSignalGroupArray**

*Service Name* Com\_ReceiveSignalGroupArray

)

*Service ID [hex]* 0x24

*Parameters (inout)* None

*Available via* Com.h

<span id="page-113-3"></span>**[SWS\_Com\_00855]**

[GroupArrayPtr](#page-113-6).c

<span id="page-113-1"></span>**[SWS\_Com\_00856]**

<span id="page-113-4"></span>**[SWS\_Com\_00857]**

*Upstream requirements:* [SRS\\_Com\\_00177](#page-20-11)

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

COM\_SERVICE\_NOT\_AVAILABLE is returned.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_Com\\_02041](#page-21-2)

*Syntax* uint8 Com\_ReceiveSignalGroupArray (

<span id="page-113-2"></span>**[SWS\_Com\_00854] Definition of API function Com\_ReceiveSignalGroupArray**

<span id="page-113-5"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId,

*Parameters (out)* SignalGroupArrayPtr reference to the location where the received signal group array

<span id="page-113-6"></span>shall be stored

was stopped

representation from the PDU to the location designated by SignalGroupAr-rayPtr.

handling

dThe service [Com\\_ReceiveSignalGroupArray](#page-113-5) shall copy the array representation of the received signal group from the I-PDU to the location designated by [Signal-](#page-113-6)

dThe [Com\\_ReceiveSignalGroupArray](#page-113-5) API shall only be available when the config-

dThe AUTOSAR COM module shall always copy the last known data, or the [Com-](#page-197-0)[SignalInitValue](#page-197-0) if not yet written, of the I-PDU to the [SignalGroupArrayPtr](#page-113-6) by a call to [Com\\_ReceiveSignalGroupArray](#page-113-5) even if the I-PDU is stopped and

114 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Description* The service Com\_ReceiveSignalGroupArray copies the received signal group array

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

uint8\* SignalGroupArrayPtr

*Parameters (in)* SignalGroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_Com\\_02041](#page-21-2)

uration switch [ComEnableSignalGroupArrayApi](#page-154-1) is enabled.c

<span id="page-114-0"></span>**8.3.3.9 Com\_ReceiveSignalWithMetaData**

*Service Name* Com\_ReceiveSignalWithMetaData

)

*Return value* uint8 –

*Service ID [hex]* 0x49

*Parameters (inout)* None

*Available via* Com.h

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_ReceiveSignalWithMetaData (

*Parameters (in)* SignalId Id of signal to be received.

the MetaDataPtr parameter.

<span id="page-114-1"></span>**8.3.3.10 Com\_ReceiveDynSignalWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02092,](#page-23-10) [SRS\\_Com\\_02095](#page-23-6)

*Syntax* uint8 Com\_ReceiveDynSignalWithMetaData (

[Com\\_SignalIdType](#page-97-4) SignalId, void\* SignalDataPtr, uint32\* Length, uint8\* MetaDataPtr

*Service Name* Com\_ReceiveDynSignalWithMetaData

)

*Service ID [hex]* 0x4a

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-114-5"></span>[Com\\_SignalIdType](#page-97-4) SignalId, void\* SignalDataPtr, uint8\* MetaDataPtr

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

d

c

**Data**

d

<span id="page-114-2"></span>**[SWS\_Com\_91005] Definition of API function Com\_ReceiveSignalWithMetaData**

stored

MetaDataPtr Pointer to the meta data of the signal

*Description* Com\_ReceiveSignalWithMetaData copies the data of the signal identified by SignalId to the

<span id="page-114-3"></span>**[SWS\_Com\_91006] Definition of API function Com\_ReceiveDynSignalWithMeta**

<span id="page-114-4"></span>5

115 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

SignalDataPtr Reference to the location where the received signal data shall be

location specified by SignalDataPtr. The received meta data is stored at the position given by

4

stored

MetaDataPtr Pointer to the meta data of the signal

was stopped

*Description* Com\_ReceiveDynSignalWithMetaData copies the data of the signal identified by SignalId to the

<span id="page-115-1"></span>**[SWS\_Com\_91007] Definition of API function Com\_ReceiveSignalGroupWith**

<span id="page-115-2"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId,

SignalDataPtr reference to the location where the received signal data shall be

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

the received length of the dynamic length signal

COM\_BUSY: in case the TP-Buffer is locked

location specified by SignalDataPtr and stores the length of the dynamical length signal at the position given by the Length parameter. The received meta data is stored at the position given

*Parameters (in)* SignalId Id of signal to be received.

Length –

*Return value* uint8 E\_OK: service has been accepted

by the MetaDataPtr parameter.

<span id="page-115-0"></span>**8.3.3.11 Com\_ReceiveSignalGroupWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

)

*Service ID [hex]* 0x4b

*Parameters (inout)* None

*Available via* Com.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Com\_ReceiveSignalGroupWithMetaData

*Syntax* uint8 Com\_ReceiveSignalGroupWithMetaData (

uint8\* MetaDataPtr

*Parameters (in)* SignalGroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

DataPtr parameter.

*Parameters (out)* MetaDataPtr Pointer to the meta data of the signal group

was stopped

I-PDU to the shadow buffer. The received meta data is stored at the position given by the Meta

handling *Description* The service Com\_ReceiveSignalGroupWithMetaData copies the received signal group from the

116 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (inout)* None

*Available via* Com.h

*Parameters (out)*

c

d

c

**MetaData**

<span id="page-116-0"></span>**8.3.3.12 Com\_ReceiveSignalGroupArrayWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_Com\\_02041](#page-21-2)

*Service Name* Com\_ReceiveSignalGroupArrayWithMetaData

)

<span id="page-116-1"></span>**8.3.3.13 Com\_SendSignalWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Service Name* Com\_SendSignalWithMetaData

)

*Service ID [hex]* 0x4d

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_SendSignalWithMetaData (

*Parameters (in)* SignalId Id of signal to be sent.

<span id="page-116-4"></span>[Com\\_SignalIdType](#page-97-4) SignalId, const void\* SignalDataPtr, const uint8\* MetaDataPtr

*Service ID [hex]* 0x4c

*Parameters (inout)* None

*Return value* None

*Available via* Com.h

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Com\_ReceiveSignalGroupArrayWithMetaData (

uint8\* MetaDataPtr

*Parameters (in)* SignalGroupId Id of signal group to be received.

uint8\* SignalGroupArrayPtr,

**WithMetaData**

d

c

d

<span id="page-116-3"></span>**[SWS\_Com\_91008] Definition of API function Com\_ReceiveSignalGroupArray**

<span id="page-116-5"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId,

SignalGroupArrayPtr reference to the location where the received signal group array

array representation from the PDU to the location designated by SignalGroupAr-rayPtr. The

received meta data is stored at the position given by the MetaDataPtr parameter.

shall be stored

MetaDataPtr Pointer to the meta data of the signal group.

*Description* The service Com\_ReceiveSignalGroupArrayWithMetaData copies the received signal group

<span id="page-116-2"></span>**[SWS\_Com\_91009] Definition of API function Com\_SendSignalWithMetaData**

5

117 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

4

MetaDataPtr Pointer to the meta data of the signal

was stopped

with the signal referenced by the SignalDataPtr parameter. The meta data is provided via the

handling *Description* The service Com\_SendSignalWithMetaData updates the signal object identified by SignalId

<span id="page-117-1"></span>**[SWS\_Com\_91010] Definition of API function Com\_SendDynSignalWithMetaData**

*Return value* uint8 E\_OK: service has been accepted

MetaDataPtr parameter.

<span id="page-117-0"></span>**8.3.3.14 Com\_SendDynSignalWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Service Name* Com\_SendDynSignalWithMetaData

)

*Service ID [hex]* 0x4e

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_SendDynSignalWithMetaData (

uint32 Length,

<span id="page-117-2"></span>[Com\\_SignalIdType](#page-97-4) SignalId, const void\* SignalDataPtr,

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

5

118 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

c

d

SignalDataPtr Reference to the signal data to be transmitted.

4

<span id="page-118-1"></span>**[SWS\_Com\_91011] Definition of API function Com\_SendSignalGroupWithMeta**

<span id="page-118-2"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId,

MetaDataPtr Pointer to the meta data of the signal group

was stopped

buffer to the associated I-PDU. The meta data is provided via the MetaDataPtr parameter.

handling *Description* The service Com\_SendSignalGroupWithMetaData copies the content of the associated shadow

119 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

*Available via* Com.h

<span id="page-118-0"></span>**8.3.3.15 Com\_SendSignalGroupWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02041](#page-21-2)

*Service Name* Com\_SendSignalGroupWithMetaData

)

*Service ID [hex]* 0x4f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_SendSignalGroupWithMetaData (

*Parameters (in)* SignalGroupId Id of signal group to be sent.

*Return value* uint8 E\_OK: service has been accepted

const uint8\* MetaDataPtr

c

**Data**

d

c

<span id="page-119-0"></span>**8.3.3.16 Com\_SendSignalGroupArrayWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02112,](#page-23-5) [SRS\\_Com\\_02041](#page-21-2)

*Syntax* uint8 Com\_SendSignalGroupArrayWithMetaData (

const uint8\* MetaDataPtr

*Return value* uint8 E\_OK: service has been accepted

<span id="page-119-3"></span>**[SWS\_Com\_00203] Definition of API function Com\_InvalidateSignal**

<span id="page-119-4"></span>[Com\\_SignalIdType](#page-97-4) SignalId

5

120 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Service Name* Com\_SendSignalGroupArrayWithMetaData

)

*Service ID [hex]* 0x50

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

<span id="page-119-1"></span>**8.3.3.17 Com\_InvalidateSignal**

*Upstream requirements:* [SRS\\_Com\\_02077](#page-22-7)

*Service Name* Com\_InvalidateSignal

*Service ID [hex]* 0x10

*Sync/Async* Asynchronous

*Syntax* uint8 Com\_InvalidateSignal (

)

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**MetaData**

d

c

d

<span id="page-119-2"></span>**[SWS\_Com\_91012] Definition of API function Com\_SendSignalGroupArrayWith**

<span id="page-119-5"></span>[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId, const uint8\* SignalGroupArrayPtr,

SignalGroupId Id of signal group to be sent. SignalGroupArrayPtr Reference to the signal group array.

MetaDataPtr Pointer to the meta data of the signal group.

was stopped

SignalGroupArrayPtr to the associated I-PDU. The provided data shall correspond to the array representation of the signal group. The meta data is provided via the MetaDataPtr parameter.

handling *Description* The service Com\_SendSignalGroupArrayWithMetaData copies the content of the provided

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for the

COM\_BUSY: in case the TP-Buffer is locked

<span id="page-120-5"></span>4

given signalId

*Description* The service Com\_InvalidateSignal invalidates the signal with the given SignalId by setting its

See Chapter [7.3.4](#page-47-0) for further information about the signal invalidation mechanism.

dAfter invaliding the signal data, the function [Com\\_InvalidateSignal](#page-119-4) shall perform

d[Com\\_InvalidateSignal](#page-119-4) shall return COM\_SERVICE\_NOT\_AVAILABLE in case no [ComSignalDataInvalidValue](#page-189-3) is configured for the signal with the given [Sig-](#page-120-5)

<span id="page-120-1"></span>**[SWS\_Com\_00557] Definition of API function Com\_InvalidateSignalGroup**

[Com\\_SignalGroupIdType](#page-97-5) SignalGroupId

<span id="page-120-4"></span>5

121 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

a call of [Com\\_SendSignal](#page-105-5) internally, for details see [\[SWS\\_Com\\_00099\]](#page-48-2).c

value to its configured ComSignalDataInvalidValue.

*Parameters (in)* SignalId Id of signal to be invalidated.

*Return value* uint8 E\_OK: service has been accepted

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

<span id="page-120-2"></span>**[SWS\_Com\_00642]**

<span id="page-120-3"></span>**[SWS\_Com\_00643]**

[nalId](#page-120-5).c

d

*Upstream requirements:* [SRS\\_Com\\_02077](#page-22-7)

*Upstream requirements:* [SRS\\_Com\\_02077](#page-22-7)

<span id="page-120-0"></span>**8.3.3.18 Com\_InvalidateSignalGroup**

*Upstream requirements:* [SRS\\_Com\\_02077](#page-22-7)

*Service Name* Com\_InvalidateSignalGroup

)

*Service ID [hex]* 0x1b

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* uint8 Com\_InvalidateSignalGroup (

c

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for any of

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

COM\_BUSY: in case the TP-Buffer is locked

the given SignalGroupId by setting their values to their configured ComSignalDataInvalidValues.

4

*Description* The service Com\_InvalidateSignalGroup invalidates all group signals of the signal group with

For further information about the signal invalidation mechanism, see Chapter [7.3.4.](#page-47-0)

dAfter invaliding the signal group data, the function [Com\\_InvalidateSignalGroup](#page-120-4)

<span id="page-121-1"></span>**[SWS\_Com\_00348] Definition of API function Com\_TriggerIPDUSend**

*Parameters (in)* PduId The I-PDU-ID of the I-PDU that shall be triggered for sending

triggered *Description* By a call to Com\_TriggerIPDUSend the I-PDU with the given ID is triggered for transmission.

122 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Return value* Std\_ReturnType E\_OK: I-PDU was triggered for transmission

the group signals

*Parameters (in)* SignalGroupId Id of signal group to be invalidated.

*Return value* uint8 E\_OK: service has been accepted

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

<span id="page-121-2"></span>**[SWS\_Com\_00645]**

*Upstream requirements:* [SRS\\_Com\\_02077](#page-22-7)

<span id="page-121-0"></span>**8.3.3.19 Com\_TriggerIPDUSend**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Service Name* Com\_TriggerIPDUSend

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-121-3"></span>)

shall perform a call of [Com\\_SendSignalGroup](#page-110-5) internally.c

*Syntax* Std\_ReturnType Com\_TriggerIPDUSend ( PduIdType PduId

c

d

c

<span id="page-122-2"></span>**[SWS\_Com\_00861]**

of the I-PDU.

<span id="page-122-0"></span>**[SWS\_Com\_00388]**

<span id="page-122-1"></span>**[SWS\_Com\_00492]**

this I-PDU-Callout.c

<span id="page-122-3"></span>**[SWS\_Com\_00867]**

possible.

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

with the given ID for transmission only if the I-PDU is started.c

dBy a call to [Com\\_TriggerIPDUSend](#page-121-3), the AUTOSAR COM shall trigger the I-PDU

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. For stopped I-PDUs no triggers are stored for a later execution after a potential (re-) starting

dWhen an I-PDU is transmitted because of the function [Com\\_TriggerIPDUSend](#page-121-3) or [Com\\_TriggerIPDUSendWithMetaData](#page-123-4), the AUTOSAR COM module shall only take the minimum delay time into account. That is the AUTOSAR COM module shall postpone transmissions if necessary and reset the minimum delay timer in case of transmissions. The AUTOSAR COM module shall not take into account all other transmission

dIf an I-PDU triggered by [Com\\_TriggerIPDUSend](#page-121-3) or [Com\\_TriggerIPDUSend-](#page-123-4)[WithMetaData](#page-123-4) has a configured [ComIPduCallout](#page-171-1), then the function [Com\\_Trig](#page-121-3)[gerIPDUSend](#page-121-3) or [Com\\_TriggerIPDUSendWithMetaData](#page-123-4) repectively shall also call

If within the [Com\\_TriggerIPDUSend](#page-121-3) function, another call to [Com\\_TriggerIP-](#page-121-3)[DUSend](#page-121-3) is invoked the application programmer must take care to not create infinite recursions. Both, direct recursions by invoking [Com\\_TriggerIPDUSend](#page-121-3) with the same ComPduId again and indirect recursions with longer recursion paths are theoretically

The previous paragraph is also true for [Com\\_TriggerIPDUSendWithMetaData](#page-123-4) as

dIn case a large I-PDU is triggered for transmission by [Com\\_TriggerIPDUSend](#page-121-3) and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the

123 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

transmit request and transmit the I-PDU when the buffer is available again.c

well as for combinations of these two I-PDU triggering functions.

mode related parameters like [ComTxModeNumberOfRepetitions](#page-203-0).c

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

<span id="page-123-0"></span>**8.3.3.20 Com\_TriggerIPDUSendWithMetaData**

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Service Name* Com\_TriggerIPDUSendWithMetaData

<span id="page-123-5"></span><span id="page-123-4"></span>)

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

when the buffer is available again.c

<span id="page-123-2"></span>**[SWS\_Com\_00862]**

(re-)starting of the I-PDU.

<span id="page-123-3"></span>**[SWS\_Com\_00868]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Com\_TriggerIPDUSendWithMetaData ( PduIdType PduId, const uint8\* MetaData

**Data**

d

c

<span id="page-123-1"></span>**[SWS\_Com\_00858] Definition of API function Com\_TriggerIPDUSendWithMeta**

*Parameters (in)* PduId The I-PDU-ID of the I-PDU that shall be triggered for sending MetaData Pointer to the meta data of the signal

triggered *Description* By a call to Com\_TriggerIPDUSendWithMetaData the AUTOSAR COM module updates its

dBy a call to [Com\\_TriggerIPDUSendWithMetaData](#page-123-4), the AUTOSAR COM shall trig-

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. There is no mechanism in COM to store the triggering and to execute it after a potential

dIn case a large I-PDU is triggered for transmission by [Com\\_TriggerIPDUSend-](#page-123-4)[WithMetaData](#page-123-4) and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the transmit request with the given [MetaData](#page-123-5) and transmit the I-PDU

124 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ger the I-PDU with the given ID for transmission only if the I-PDU is started.c

internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured MetaDataType of this I-PDU. Then

*Return value* Std\_ReturnType E\_OK: I-PDU was triggered for transmission

the I-PDU is triggered for transmission.

<span id="page-124-0"></span>**8.3.3.21 Com\_SwitchIpduTxMode**

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

*Service Name* Com\_SwitchIpduTxMode

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02082](#page-22-5)

<span id="page-124-2"></span>**[SWS\_Com\_00881]**

[ModeTimeOffset](#page-204-0).c

designed, if used at all.

*Sync/Async* Synchronous

*Syntax* void Com\_SwitchIpduTxMode (

)

<span id="page-124-3"></span>PduIdType PduId, boolean Mode

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

for this I-PDU, the call will have no effect.

*Parameters (in)* PduId Id of the I-PDU of which the transmission mode shall be changed. Mode the transmission mode that shall be set.

*Description* The service Com\_SwitchIpduTxMode sets the transmission mode of the I-PDU referenced by

dWhen the transmission mode of an I-PDU is explicitly set by [Com\\_SwitchIpduTx-](#page-124-3)[Mode](#page-124-3), the AUTOSAR COM shall defer the cyclic transmissions of this I-PDU by [ComTx-](#page-204-0)

By mixing the signal based TMS and explicit TMS by [Com\\_SwitchIpduTxMode](#page-124-3) for the same I-PDU, it must be noted that the signal base TMS might switch back the manual set mode during a call to [Com\\_SendSignal](#page-105-5) or [Com\\_SendSignalGroup](#page-110-5) for this I-PDU. Therefore, mixing explicit and manual TMS for one I-PDU must be carefully

The new transmission mode is immediately effective (within the next main function at the latest), however, ongoing TP transmission will be finished. In this case if the new transmission mode would necessitate a new transmission then [COM\\_E\\_SKIPPED\\_-](#page-87-6)

125 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[TRANSMISSION](#page-87-6) runtime error will be reported (see [\[SWS\\_Com\\_00863\]](#page-74-2)).

PduId to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active

d

c

<span id="page-124-1"></span>**[SWS\_Com\_00784] Definition of API function Com\_SwitchIpduTxMode**

<span id="page-125-6"></span>data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-125-0"></span>**8.4 Callback Functions and Notifications**

*Syntax* Std\_ReturnType Com\_TriggerTransmit (

<span id="page-125-5"></span>PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

dWithin the function [Com\\_TriggerTransmit](#page-125-5), the AUTOSAR COM module shall copy the contents of its I-PDU transmit buffer to the L-PDU buffer given by [PduInfoPtr](#page-125-6)- >SduDataPtr and update [PduInfoPtr](#page-125-6)->SduLength with length of the copied data ac-

dIn case the given [PduInfoPtr](#page-125-6)->SduLength is smaller than the actual PDU-length,

126 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[Com\\_TriggerTransmit](#page-125-5) shall not copy any data and return E\_NOT\_OK.c

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-125-2"></span>**[SWS\_Com\_00001] Definition of callback function Com\_TriggerTransmit**

<span id="page-125-1"></span>**8.4.1 Com\_TriggerTransmit**

d

c

*Upstream requirements:* [SRS\\_Com\\_02045](#page-22-10)

)

*Service Name* Com\_TriggerTransmit

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02045](#page-22-10)

*Upstream requirements:* [SRS\\_Com\\_02045](#page-22-10)

<span id="page-125-3"></span>**[SWS\_Com\_00647]**

<span id="page-125-4"></span>**[SWS\_Com\_00869]**

cordingly.c

*Sync/Async* Synchronous

<span id="page-126-3"></span>**[SWS\_Com\_00884]**

<span id="page-126-2"></span>**[SWS\_Com\_00475]**

is stopped.c

mission mode.

[TxConfirmation](#page-128-4).

d

<span id="page-126-0"></span>**8.4.2 Com\_RxIndication**

*Upstream requirements:* [SRS\\_Com\\_02043](#page-21-3)

*Syntax* void Com\_RxIndication (

)

*Service Name* Com\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Upstream requirements:* [SRS\\_Com\\_02045](#page-22-10)

*Upstream requirements:* [SRS\\_Com\\_02045](#page-22-10)

d[Com\\_TriggerTransmit](#page-125-5) shall not copy any data and return E\_NOT\_OK if the I-PDU

d[Com\\_TriggerTransmit](#page-125-5) is not interfered by the I-PDU minimum delay time and shall

The function [Com\\_TriggerTransmit](#page-125-5) behaves independent of the configured trans-

Use case: This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or a received LIN header. The FlexRay Interface for requesting PDUs to be sent in static

Once the PDU Router has successfully sent the I-PDU, the PDU Router will call [Com\\_-](#page-128-4)

Caveats of [Com\\_TriggerTransmit](#page-125-5): This function might be called in interrupt context.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

5

127 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

to a buffer (SduDataPtr) containing the PDU, and the MetaData

not reset the minimum delay timer, see [ComMinimumDelayTime](#page-179-0).c

part (synchronous to the FlexRay global time) also uses this function.

<span id="page-126-1"></span>**[SWS\_Com\_00123] Definition of callback function Com\_RxIndication**

const PduInfoType\* PduInfoPtr

<span id="page-126-4"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

4

Caveats of [Com\\_RxIndication](#page-126-4): This function might be called in interrupt context.

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-127-1"></span>**[SWS\_Com\_00650] Definition of callback function Com\_TpRxIndication**

*Available via* Com.h

<span id="page-127-0"></span>**8.4.3 Com\_TpRxIndication**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Syntax* void Com\_TpRxIndication (

)

<span id="page-127-2"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

transmission was successful or not.

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

Caveats of [Com\\_TpRxIndication](#page-127-2): This function might be called in interrupt context.

128 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Service Name* Com\_TpRxIndication

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

c

d

c

<span id="page-128-0"></span>**8.4.4 Com\_TxConfirmation**

d

c

d

*Upstream requirements:* [SRS\\_Com\\_02044](#page-21-4)

*Syntax* void Com\_TxConfirmation (

)

<span id="page-128-4"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

*Service Name* Com\_TxConfirmation

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

e.g. from transmit interrupt.

<span id="page-128-1"></span>**8.4.5 Com\_TpTxConfirmation**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Service Name* Com\_TpTxConfirmation

*Service ID [hex]* 0x48

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Com\_TpTxConfirmation (

)

<span id="page-128-5"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

*Sync/Async* Synchronous

<span id="page-128-2"></span>**[SWS\_Com\_00124] Definition of callback function Com\_TxConfirmation**

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

Caveats of [Com\\_TxConfirmation](#page-128-4): This function might be called in interrupt context,

<span id="page-128-3"></span>**[SWS\_Com\_00725] Definition of callback function Com\_TpTxConfirmation**

5

129 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

4

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

whether the transmission was successful or not.

<span id="page-129-1"></span>**[SWS\_Com\_00691] Definition of callback function Com\_StartOfReception**

<span id="page-129-3"></span>id Identification of the I-PDU.

<span id="page-129-5"></span><span id="page-129-4"></span>TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

5

130 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

info Pointer to a PduInfoType structure containing the payload data

shall be indicated by bufferSizePtr.

aborted. bufferSizePtr remains unchanged.

(without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this parameter is set to NULL\_PTR.

will be used to compute the Block Size (BS) in the transport

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains unchanged.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Com.h

<span id="page-129-0"></span>**8.4.6 Com\_StartOfReception**

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Service Name* Com\_StartOfReception

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* BufReq\_ReturnType Com\_StartOfReception ( PduIdType id,

> <span id="page-129-2"></span>const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

c

d

the PDU failed.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

4 *Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

dIf [id](#page-129-3) corresponds to a large I-PDU and [TpSduLength](#page-129-4) is greater than the configured length of this I-PDU then the function [Com\\_StartOfReception](#page-129-2) shall return

dIf [id](#page-129-3) corresponds to a dynamic length I-PDU and [TpSduLength](#page-129-4) is greater than the configured maximum length of this I-PDU then the function [Com\\_StartOfReception](#page-129-2)

dIf the internal AUTOSAR COM module's buffer is currently not locked and the parameter [TpSduLength](#page-129-4) does not exceed the (maximum) expected length, the function [Com\\_StartOfReception](#page-129-2) shall write the complete size of the AUTOSAR COM module's internal I-PDU buffer of the I-PDU with handle [id](#page-129-3) to the position given by

d[Com\\_StartOfReception](#page-129-2) shall return BUFREQ\_E\_NOT\_OK, in case [id](#page-129-3) refers to a

dIn case [Com\\_StartOfReception](#page-129-2) returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the AUTOSAR COM module shall not expect a call to [Com\\_-](#page-127-2)

131 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[TpRxIndication](#page-127-2) and hence shall not lock its internal buffer.c

Length equal to 0.

*Available via* Com.h

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

shall return BUFREQ\_E\_OVFL.c

<span id="page-130-0"></span>**[SWS\_Com\_00654]**

BUFREQ\_E\_OVFL.c

<span id="page-130-1"></span>**[SWS\_Com\_00655]**

<span id="page-130-2"></span>**[SWS\_Com\_00657]**

[bufferSizePtr](#page-129-5).c

<span id="page-130-3"></span>**[SWS\_Com\_00721]**

<span id="page-130-4"></span>**[SWS\_Com\_00818]**

stopped I-PDU.c

c

multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

<span id="page-131-2"></span>**[SWS\_Com\_00874]**

the [bufferSizePtr](#page-129-5).c

<span id="page-131-0"></span>**8.4.7 Com\_CopyRxData**

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Available via* Com.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

)

Therefore, data consistency must be ensured.

*Syntax* BufReq\_ReturnType Com\_CopyRxData ( PduIdType id,

*Service Name* Com\_CopyRxData

dIn case [Com\\_StartOfReception](#page-129-2) is called with [TpSduLength](#page-129-4) equal to 0, the AU-TOSAR COM module shall return the configured (maximum) length of this I-PDU via

A [TpSduLength](#page-129-4) equal to 0 indicates an unknown message length.

<span id="page-131-1"></span>**[SWS\_Com\_00692] Definition of callback function Com\_CopyRxData**

<span id="page-131-3"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

Caveats of [Com\\_CopyRxData](#page-131-3): This function might be called in interrupt context.

132 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-131-4"></span>info Provides the source buffer (SduDataPtr) and the number of bytes

layer. Each call to this function provides the next part of the I-PDU data. The size of the

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

<span id="page-132-1"></span>**[SWS\_Com\_00782]**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

)

*Syntax* BufReq\_ReturnType Com\_CopyTxData ( PduIdType id,

*Service Name* Com\_CopyTxData

given [id](#page-131-4) refers to a stopped I-PDU.c

<span id="page-132-0"></span>**8.4.8 Com\_CopyTxData**

*Service ID [hex]* 0x43

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

d[Com\\_CopyRxData](#page-131-3) shall copy no data and return BUFREQ\_E\_NOT\_OK in case the

<span id="page-132-4"></span>id Identification of the transmitted I-PDU.

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

5

133 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

<span id="page-132-2"></span>**[SWS\_Com\_00693] Definition of callback function Com\_CopyTxData**

<span id="page-132-3"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

4

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

Caveats of [Com\\_CopyTxData](#page-132-3): This function might be called in interrupt context.

<span id="page-133-2"></span>**[SWS\_Com\_00398] Definition of scheduled function Com\_MainFunctionRx**

*Description* This function performs the processing of the AUTOSAR COM module's receive processing that

134 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configuration container in the ECU configuration.

<span id="page-133-4"></span>are not directly handled within the COM's functions invoked by the PDU-R, for example Com\_

Per configured ComMainFunctionRx instance one Com\_MainFunctionRx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the ComMainFunctionRx

*Upstream requirements:* [SRS\\_BSW\\_00425,](#page-20-3) [SRS\\_BSW\\_00432](#page-20-4)

d[Com\\_CopyTxData](#page-132-3) shall copy no data and return BUFREQ\_E\_NOT\_OK in case the

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Available via* Com.h

<span id="page-133-3"></span>**[SWS\_Com\_00783]**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

given [id](#page-132-4) refers to a stopped I-PDU.c

<span id="page-133-0"></span>**8.5 Scheduled functions**

<span id="page-133-1"></span>**8.5.1 Com\_MainFunctionRx**

*Service Name* Com\_MainFunctionRx

*Service ID [hex]* 0x18

*Available via* SchM\_Com.h

*Syntax* void Com\_MainFunctionRx ( void )

RxIndication.

c

d

c

<span id="page-134-2"></span>**[SWS\_Com\_00664]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00425](#page-20-3)

<span id="page-134-0"></span>**8.5.2 Com\_MainFunctionTx**

*Service Name* Com\_MainFunctionTx

*Service ID [hex]* 0x19

*Available via* SchM\_Com.h

*Upstream requirements:* [SRS\\_BSW\\_00425](#page-20-3)

was not previously initialized with a call to [Com\\_Init](#page-100-3).c

<span id="page-134-3"></span>**[SWS\_Com\_00665]**

*Syntax* void Com\_MainFunctionTx ( void )

was not previously initialized with a call to [Com\\_Init](#page-100-3).c

*Upstream requirements:* [SRS\\_BSW\\_00425,](#page-20-3) [SRS\\_BSW\\_00432](#page-20-4)

C), for example Com\_SendSignal.

configuration container in the ECU configuration.

Configuration of [Com\\_MainFunctionTx](#page-134-4): see [ComMainFunctionTx](#page-161-1).

Configuration of [Com\\_MainFunctionRx](#page-133-4): see [ComMainFunctionRx](#page-160-0).

<span id="page-134-1"></span>**[SWS\_Com\_00399] Definition of scheduled function Com\_MainFunctionTx**

*Description* This function performs the processing of the AUTOSAR COM module's transmission activities

dA call to [Com\\_MainFunctionTx](#page-134-4) shall simply return if the AUTOSAR COM module

135 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-134-4"></span>that are not directly handled within the COM's function invoked by the users (e.g. RTE, SwClu

Per configured ComMainFunctionTx instance one Com\_MainFunctionTx\_<shortName> shall be implemented. Hereby <shortName> is the short name of the ComMainFunctionTx

dA call to [Com\\_MainFunctionRx](#page-133-4) shall simply return if the AUTOSAR COM module

<span id="page-135-0"></span>**8.5.3 Com\_MainFunctionRouteSignals**

*Service Name* Com\_MainFunctionRouteSignals

<span id="page-135-5"></span>routed.

*Service ID [hex]* 0x1a

<span id="page-135-4"></span>**[SWS\_Com\_00666]**

gateway tasks.

<span id="page-135-1"></span>**8.6 Expected interfaces**

<span id="page-135-2"></span>**8.6.1 Mandatory interfaces**

the module.

*Available via* SchM\_Com.h

*Upstream requirements:* [SRS\\_BSW\\_00425](#page-20-3)

Caveats of [Com\\_MainFunctionRouteSignals](#page-135-5):

affects directly the signal gateway latency.

*Upstream requirements:* [SRS\\_BSW\\_00425,](#page-20-3) [SRS\\_BSW\\_00432](#page-20-4)

*Syntax* void Com\_MainFunctionRouteSignals ( void )

**Signals**

d

c

<span id="page-135-3"></span>**[SWS\_Com\_00400] Definition of scheduled function Com\_MainFunctionRoute**

*Description* Calls the signal gateway part of the AUTOSAR COM module to forward received signals to be

dA call to [Com\\_MainFunctionRouteSignals](#page-135-5) shall simply return if the AUTOSAR

• The time between two consecutive calls (perhaps the related task/thread cycle)

• The insertion of this call is necessary for decoupling receive interrupts and signal

• Normally a cyclic task / thread to call this function is configured. The cycle of this

This chapter defines all interfaces, which are required to fulfill the core functionality of

136 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

COM module was not previously initialized with a call to [Com\\_Init](#page-100-3).c

task / thread directly affects the latency of the signal gateway.

In this chapter all interfaces required from other modules are listed.

Per configured ComMainFunctionRouteSignals instance one Com\_MainFunctionRoute Signals\_<shortName> shall be implemented. Hereby <shortName> is the short name of the

ComMainFunctionRouteSignals configuration container in the ECU configuration.

been configured then this callout shall be called.

security events with context data to the IdsM.

a PDU in a lower layer communication module.

IdsM.h This API is the application interface to report

**Tags:** atp.Status=obsolete

<span id="page-136-2"></span>**[SWS\_Com\_00669] Definition of mandatory interfaces required by module Com**

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-136-3"></span>**[SWS\_Com\_00670] Definition of optional interfaces requested by module Com**

Det\_ReportError Det.h Service to report development errors.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

PduR\_ComCancelTransmit PduR\_Com.h Requests cancellation of an ongoing transmission of

The associated configuration parameter for API function Det\_ReportError is [ComCon-](#page-153-1)

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-19-14) [SRS\\_BSW\\_00385,](#page-20-13) [SRS\\_BSW\\_00327,](#page-19-15) [SRS\\_GTW\\_-](#page-24-6)

dWhen a development error is detected, the function Det\_ReportError of the Default

• the service ID of the AUTOSAR COM module's API in which the error was de-

137 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[06098,](#page-24-6) [SRS\\_GTW\\_06099](#page-24-7)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-20-12)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-20-12)

<span id="page-136-0"></span>**8.6.2 Optional interfaces**

IdsM\_SetSecurityEventWithContext

[figurationUseDet](#page-153-1).

<span id="page-136-1"></span>**[SWS\_Com\_00442]**

Error Tracer shall be called with:

• 0 as InstanceId

tected as ApiId

• 50 as the AUTOSAR COM's ModuleId

*API Function Header File Description*

*API Function Header File Description*

PduR\_ComTransmit PduR\_Com.h Requests transmission of a PDU.

d

c

d

c

the module.

Data (obsolete)

• the error ID

See also Chapter [7.11.1](#page-87-0) for error IDs.

<span id="page-137-0"></span>**8.6.3 Configurable interfaces**

<span id="page-137-1"></span>**8.6.3.1 Callback / Notification Functions**

service routines as well as for tasks apply.

are the RTE and the SwCluC Com Proxy.

*Service Name* <ComUser\_CbkTxAck> (draft) *Syntax* void <ComUser\_CbkTxAck> (

)

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

has configured [ComIPduCancellationSupport](#page-171-0) to true.

The API function PduR\_ComCancelTransmit must be included if at least one I-PDU

Caveats of configurable interfaces: A callback routine runs either on interrupt level or on task level. Thus, the OS restrictions of usage of system functions for interrupt

Callbacks are configured per Com user. It is possible that one Com user has a specific type of callback whereas another Com user does not have it. Examples of Com users

<span id="page-137-2"></span>**[SWS\_Com\_91016] Definition of configurable interface <ComUser\_CbkTxAck>**

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02114](#page-23-11)

CbkHandleIdType ComUserCbkHandleId

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, which

*Description* This callback represents notification class 2 of [17]. It is called immediately after successful

[<ComUser\\_CbkTxAck>](#page-137-3) is called on sender side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkTAck or

138 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

transmission of the I-PDU containing the message.

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

SwCluC\_ComProxy\_COMCbkTAck respectively.

<span id="page-137-3"></span>transmission is acknowledged

c

d

c

The callback function type (COM\_TX\_ACK) and name must be configured in [Co-](#page-219-1)

<span id="page-138-0"></span>**[SWS\_Com\_91017] Definition of configurable interface <ComUser\_CbkTxErr>**

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02114](#page-23-11)

CbkHandleIdType ComUserCbkHandleId

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, which

*Description* This callback corresponds to notification class 4 of [17]. It is called in case the transmission is not possible because the corresponding I-PDU group is stopped.

[<ComUser\\_CbkTxErr>](#page-138-2) is called on sender side only. This callback function corre-

The callback function type (COM\_TX\_ERR) and name must be configured in [Co-](#page-219-1)

<span id="page-138-1"></span>**[SWS\_Com\_91018] Definition of configurable interface <ComUser\_CbkTxTOut>**

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, for which

5

139 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-138-3"></span>a transmission deadline violation has occurred.

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02114](#page-23-11)

CbkHandleIdType ComUserCbkHandleId

sponds to Rte\_COMCbkTErr or SwCluC\_ComProxy\_COMCbkTErr respectively.

<span id="page-138-2"></span>could not be transmitted.

[mUserCallback](#page-219-1).

d

c

d

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[mUserCallback](#page-219-1).

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None

*Service Name* <ComUser\_CbkTxTOut> (draft) *Syntax* void <ComUser\_CbkTxTOut> (

)

*Reentrancy* Non Reentrant don't care

*Service Name* <ComUser\_CbkTxErr> (draft) *Syntax* void <ComUser\_CbkTxErr> (

)

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

4

*Description* This callback corresponds to notification class 4 of [17]. It is called immediately after a message

[<ComUser\\_CbkTxTOut>](#page-138-3) is called on sender side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkTxTOut or

The callback function type (COM\_TX\_TOUT) and name must be configured in [Co-](#page-219-1)

<span id="page-139-0"></span>**[SWS\_Com\_91019] Definition of configurable interface <ComUser\_CbkRxAck>**

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, which has been received.

*Description* This callback represents notification class 1 of [17]. It is called immediately after the message

[<ComUser\\_CbkRxAck>](#page-139-1) is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbk or

The callback function type (COM\_RX\_ACK) and name must be configured in [Co-](#page-219-1)

140 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

has been stored in the receiving message object.

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02114](#page-23-11)

<span id="page-139-1"></span>CbkHandleIdType ComUserCbkHandleId

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

transmission error has been detected by the deadline monitoring mechanism.

*Return value* None

[mUserCallback](#page-219-1).

SwCluC\_ComProxy\_COMCbkTxTOut.

*Service Name* <ComUser\_CbkRxAck> (draft) *Syntax* void <ComUser\_CbkRxAck> (

)

*Reentrancy* Non Reentrant don't care

*Status:* DRAFT

*Sync/Async* Synchronous

SwCluC\_ComProxy\_COMCbk.

[mUserCallback](#page-219-1).

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

d

c

<span id="page-140-0"></span>**[SWS\_Com\_91020] Definition of configurable interface <ComUser\_CbkRxTOut>**

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the signal/signal group, for which

*Description* This callback corresponds to notification class 3 of [17]. It is called immediately after a message reception error has been detected by the deadline monitoring mechanism.

[<ComUser\\_CbkRxTOut>](#page-140-3) is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkRxTOut or

The callback function name and type (COM\_RX\_TOUT) must be configured in [Co-](#page-219-1)

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02079,](#page-22-8) [SRS\\_Com\\_-](#page-23-11)

<span id="page-140-1"></span>**[SWS\_Com\_91021] Definition of configurable interface <ComUser\_CbkInv>**

<span id="page-140-2"></span>CbkHandleIdType ComUserCbkHandleId

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the invalid signal/signal group.

5

141 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-140-3"></span>a reception deadline violation has occurred.

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02114](#page-23-11)

CbkHandleIdType ComUserCbkHandleId

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

[mUserCallback](#page-219-1).

*Service Name* <ComUser\_CbkRxTOut> (draft) *Syntax* void <ComUser\_CbkRxTOut> (

)

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

*Reentrancy* Non Reentrant don't care

SwCluC\_ComProxy\_COMCbkRxTOut.

*Service Name* <ComUser\_CbkInv> (draft) *Syntax* void <ComUser\_CbkInv> (

*Reentrancy* Non Reentrant don't care

)

[02114](#page-23-11)

*Status:* DRAFT

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

d

c

d

4 *Description* This callback function corresponds to SWS\_Com\_00680. It is called after reception of an

[<ComUser\\_CbkInv>](#page-140-2) is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkInv or

The callback function type (COM\_RX\_INV) name must be configured in [ComUser-](#page-219-1)

<span id="page-141-1"></span>**[SWS\_Com\_91013] Definition of configurable interface Com\_CbkTxPrep**

*Description* This callback function indicates that the signals/signal groups of a dedicated Com\_Main FunctionTx instance will now be prepared for transmission.

[Com\\_CbkTxPrep](#page-141-2) is called on sender side only. It can be configured per [Com\\_MainFunctionTx](#page-134-4) instance. This callback function corresponds to

As stated in [\[SWS\\_Com\\_00013\]](#page-25-4) Network-order message callout and CPU-order message callout are not supported by the AUTOSAR COM module. The only callout method supported by the AUTOSAR COM module therefore is the I-PDU callout. The AUTOSAR COM module supports I-PDU callouts on sender and on receiver side.

142 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

*Upstream requirements:* [SRS\\_BSW\\_00359,](#page-19-16) [SRS\\_BSW\\_00360,](#page-19-17) [SRS\\_Com\\_02114](#page-23-11)

invalid signal or signal group respectively.

**Tags:** atp.Status=draft *Available via* Configuration parameter ComUserHeaderInclude

SwCluC\_ComProxy\_COMCbkInv.

*Service Name* Com\_CbkTxPrep

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

Rte\_COMCbkTAck\_<mn>.

<span id="page-141-0"></span>**8.6.3.2 I-PDU Callout Functions**

*Syntax* void Com\_CbkTxPrep (

<span id="page-141-2"></span>void )

*Available via* Configuration parameter ComUserHeaderInclude

c

d

c

[Callback](#page-219-1).

As specified in [\[3\]](#page-14-4), if the I-PDU callout returns false the I-PDU will not be processed

PduInfoPtr Contains the length (SduLength) of the received I-PDU and a

pointer to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

<span id="page-142-1"></span>**[SWS\_Com\_00700] Definition of configurable interface Com\_RxIpduCallout**

any further.

d

c

d

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Syntax* boolean Com\_RxIpduCallout (

)

<span id="page-142-3"></span>PduIdType PduId,

*Parameters (in)* PduId ID of the received I-PDU.

mechanisms. *Available via* Configuration parameter ComUserCbkHeaderFile

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Syntax* boolean Com\_TxIpduCallout (

)

PduIdType PduId, PduInfoType\* PduInfoPtr

*Service Name* Com\_TxIpduCallout

*Service ID [hex]* 0x29

*Return value* boolean true: I-PDU will be processed normal

The callout function name must be configured by [ComIPduCallout](#page-171-1).

complete I-PDU as provided by the PduR) in the [Com\\_RxIpduCallout](#page-142-3).c

*Description* The I-PDU callout on receiver side can be configured to implement user-defined receive filtering

dThe AUTOSAR COM module shall forward all data of the received I-PDU (i.e. the

5

143 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-142-0"></span>**[SWS\_Com\_00346] Definition of configurable interface Com\_TxIpduCallout**

const PduInfoType\* PduInfoPtr

*Service Name* Com\_RxIpduCallout

*Service ID [hex]* 0x2A *Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (inout)* None *Parameters (out)* None

<span id="page-142-2"></span>**[SWS\_Com\_00816]**

4

*Parameters (inout)* PduInfoPtr Contains the length (SduLength) of the transmitted I-PDU and a

*Description* The I-PDU callout on sender side can be configured for example to implement user-defined

The callout function name must be configured either by [ComIPduCallout](#page-171-1) or by

The AUTOSAR COM module implements no means to detect or prevent possible recursions that may occur when I-PDUs are triggered by actions within an I-PDU callout. It is solely in the responsibility of the implementer of an I-PDU callout and the system

dThe AUTOSAR COM module shall not support that other AUTOSAR COM module's APIs than [Com\\_TriggerIPDUSend](#page-121-3), [Com\\_TriggerIPDUSendWithMetaData](#page-123-4), [Com\\_SendSignal](#page-105-5) and [Com\\_SendSignalGroup](#page-110-5) can be called out of an I-PDU call-

dIn case [ComIPduTriggerTransmitCallout](#page-174-1) is configured for an I-PDU and the I-PDU is started, the AUTOSAR COM module shall invoke this I-PDU callout within

dWhen [Com\\_TriggerTransmit](#page-125-5) is called, the AUTOSAR COM module shall ignore

144 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

integrator that unwanted or endless chains of I-PDU callouts are avoided.

pointer to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

transmission filtering or user-defined pre-transmission-processing of the outgoing I-PDU.

*Parameters (in)* PduId ID of the transmitted I-PDU.

*Available via* Configuration parameter ComUserCbkHeaderFile

[ComIPduTriggerTransmitCallout](#page-174-1).

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

every execution of [Com\\_TriggerTransmit](#page-125-5) for this I-PDU.c

the return value from the [ComIPduTriggerTransmitCallout](#page-174-1).c

*Return value* boolean true: I-PDU will be processed normal

*Sync/Async* Synchronous *Reentrancy* don't care

*Parameters (out)* None

<span id="page-143-0"></span>**[SWS\_Com\_00381]**

<span id="page-143-2"></span>**[SWS\_Com\_00766]**

<span id="page-143-1"></span>**[SWS\_Com\_00395]**

c

out.c

<span id="page-144-0"></span>**[SWS\_Com\_00719]**

figured [ComIPduType](#page-174-0).

<span id="page-144-1"></span>**[SWS\_Com\_00720]**

<span id="page-144-2"></span>**[SWS\_Com\_00839]**

groups.c

*Upstream requirements:* [SRS\\_Com\\_02037](#page-21-0)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

*Upstream requirements:* [SRS\\_Com\\_02095](#page-23-6)

dIn case a [ComIPduCallout](#page-171-1) is configured for an I-PDU with [ComIPduDirection](#page-172-0) configured to SEND, the AUTOSAR COM module shall invoke this I-PDU callout di-

For TP I-PDUs, the I-PDU callout functions are handled similar to the I-PDU callout functions of normal I-PDUs and are supported both on transmitter and receiver side. Note that for example the requirement [\[SWS\\_Com\\_00719\]](#page-144-0) does not consider the con-

dWhen a large I-PDU is received successfully via the TP interface, the I-PDU callout

dWhen the I-PDU callout in context of [Com\\_TpRxIndication](#page-127-2) returns false, the I-PDU shall be considered as incorrectly received and therefore all included signals shall be treated exactly like invalidated signals. That is, the AUTOSAR COM module shall execute all configured [ComDataInvalidAction](#page-187-0) for all included signals and signal

145 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

rectly before the I-PDU is transmitted via PduR\_ComTransmit.c

shall take place within the invocation of [Com\\_TpRxIndication](#page-127-2).c

«module» PduR

> internal processing()

internal processing()

<span id="page-145-0"></span>**9 Sequence diagrams**

«module» Com

seq Reception CAN, LIN, FlexRay

Internal processing()

Std\_ReturnType

seq Transmission LIN, FlexRay

seq Transmission CAN

Internal processing()

Internal processing()

Internal processing()

Std\_ReturnType

**Router**

and the PDU Router.

A sequence diagram of the underlying communication stack can be found in [\[3\]](#page-14-4).

<span id="page-145-1"></span>**9.1 Interface between the AUTOSAR COM Module and the PDU**

The following chart shows the communication between the AUTOSAR COM module

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

Com\_RxIndication(PduIdType, const PduInfoType\*)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

E\_OK()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**Figure 9.1: Interactions between the AUTOSAR COM module and the PDU Router**

146 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

E\_OK()

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

<span id="page-146-0"></span>**9.2 Confirmation Handling between the PDU Router, the AU-**

The following chart shows the confirmation handling with respect to the two different

«module» Com

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

check flag()

**Figure 9.2: Confirmation handling between the PDU Router, the AUTOSAR COM module**

147 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

set flag ()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

**TOSAR COM Module and the RTE**

IPDU-processing modes. (See also Chapter [7.3.5.4.](#page-55-0))

<ComUser\_CbkTAck>(CbkHandleIdType)

<ComUser\_CbkTAck>(CbkHandleIdType)

alt Unpacking [Unpack.Immediate]

«module» ComUser

[Unpack.Deferred]

alt check flag [flag set]

internal processing()

internal processing()

<ComUser\_CbkRxAck> (CbkHandleIdType)

<ComUser\_CbkTAck>(CbkHandleIdType)

internal processing()

internal processing()

[flag not set]

**and the RTE**

AUTOSAR CP R24-11

«module» PduR

<span id="page-147-0"></span>**9.3 Indication Handling between the PDU Router, the AUTOSAR**

The following chart shows the indication handling with respect to the two different un-

«module» Com

Com\_RxIndication(PduIdType, PduInfoType\*)

Com\_RxIndication(PduIdType, PduInfoType\*)

check flag ()

()

**Figure 9.3: Indication handling between the PDU Router, the AUTOSAR COM module**

148 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

set flag, copy data

**COM Module and the RTE**

packing modes. (See also Chapter [7.3.5.4.](#page-55-0))

internal processing()

internal processing()

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

alt Unpacking [Unpack.Immediate]

«module» ComUser

[Unpack.Deferred]

alt check flag [flag set]

internal processing()

internal processing()

[flag not set]

**and the RTE**

AUTOSAR CP R24-11

«module» PduR

<span id="page-148-0"></span>**10 Configuration specification**

<span id="page-148-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_Com\\_02040](#page-21-5)

SWS BSW General].

<span id="page-148-4"></span>**[SWS\_Com\_00006]**

XML format.c

COM.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-148-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-148-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[5,](#page-14-6)

The following chapters summarize all configuration parameters. The detailed meanings

dThe configuration parameters are based on [\[16\]](#page-14-17). All parameters shall be stored in an

For an overview of the AUTOSAR COM module's configuration, see Figure [10.1.](#page-149-0)

149 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

intend to leave Chapter [10.1](#page-148-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-229-1) specifies published information of the module COM.

<span id="page-148-2"></span>**10.2 Containers and configuration parameters**

of the parameters are described in Chapter [7](#page-25-0) and Chapter [8.](#page-96-0)

<span id="page-148-3"></span>**10.2.1 Configuration of the AUTOSAR COM Module**

+container

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer +subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComConfig: EcucParamConfContainerDef

+container

+destination

+subContainer +subContainer

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+destination

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComDataMemSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+subContainer

ComMaxIPduCnt: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxMode: EcucParamConfContainerDef

+subContainer

+subContainer

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComGwSignalRef: EcucChoiceReferenceDef

+reference

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+destination

+subContainer

+subContainer

ComGwIPduRef: EcucReferenceDef

+reference

+reference

AUTOSAR CP R24-11

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ComGwDestinationDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

ComGwMapping: EcucParamConfContainerDef

+subContainer

+subContainer

+choice

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = \*

ComGwSource: EcucChoiceContainerDef

+subContainer

+choice

ComGwSourceDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

<span id="page-149-0"></span>**Figure 10.1: The AUTOSAR COM module's Configuration Overview**

150 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+container

Com: EcucModuleDef

+subContainer

+subContainer

+subContainer

**[ECUC\_Com\_00540] Definition of EcucModuleDef Com** d

**Description** Configuration of the AUTOSAR COM module.

**Container Name Multiplicity Scope / Dependency**

+subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

+subContainer

**Figure 10.2: Com**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[ComConfig](#page-158-1) 1 This container contains the configuration parameters and sub

[ComGeneral](#page-151-1) 1 Contains the general configuration parameters of the AUTOSAR COM module.

151 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-150-1"></span>containers of the AUTOSAR COM module.

ComMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMainFunctionRouteSignals: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComGwMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-150-0"></span>**10.2.2 Com**

**Included Containers**

c

**Module Name** Com

**Post-Build Variant Support** true

ComConfig: EcucParamConfContainerDef AUTOSAR CP R24-11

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

<span id="page-151-0"></span>**10.2.3 ComGeneral**

**Configuration Parameters**

**Container Name** ComGeneral **Parent Container** [Com](#page-150-1)

ComSupportedIPduGroups: EcucIntegerParamDef min = 0 max = 65535

> EcucBooleanParamDef defaultValue = false

ComSecurityEventRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComEnableSecurityEventReporting: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-151-1"></span>**Figure 10.3: ComGeneral**

<span id="page-151-2"></span>**[ECUC\_Com\_00541] Definition of EcucParamConfContainerDef ComGeneral** d

152 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Description** Contains the general configuration parameters of the module.

ComMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

ComCancellationSupport: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 0 upperMultiplicity = 1

ComEnableMDTForCyclicTransmission: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

the security events that the COM module shall report to the IdsM in case the corresponding security related event occurs (and if ComEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended

<span id="page-152-0"></span>by vendor-specific security events.

**Included Parameters**

**Included Containers**

c

c

**port** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** ComCancellationSupport

**Type** EcucBooleanParamDef

**Parent Container** [ComGeneral](#page-151-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

[ComCancellationSupport](#page-152-0) 0..1 [\[ECUC\\_Com\\_10000\]](#page-152-1) [ComConfigurationUseDet](#page-153-1) 0..1 [\[ECUC\\_Com\\_00141\]](#page-153-2) [ComEnableMDTForCyclicTransmission](#page-153-0) 0..1 [\[ECUC\\_Com\\_00788\]](#page-153-3) [ComEnableSecurityEventReporting](#page-154-0) 1 [\[ECUC\\_Com\\_10042\]](#page-154-2) [ComEnableSignalGroupArrayApi](#page-154-1) 1 [\[ECUC\\_Com\\_10002\]](#page-154-3) [ComMetaDataSupport](#page-154-4) 0..1 [\[ECUC\\_Com\\_10004\]](#page-154-5) [ComRetryFailedTransmitRequests](#page-155-0) 0..1 [\[ECUC\\_Com\\_00780\]](#page-155-2) [ComSupportedIPduGroups](#page-155-1) 1 [\[ECUC\\_Com\\_00710\]](#page-155-3) [ComUserCbkHeaderFile](#page-156-1) 0..\* [\[ECUC\\_Com\\_10001\]](#page-156-2) [ComVersionInfoApi](#page-156-0) 1 [\[ECUC\\_Com\\_00438\]](#page-156-3)

[ComSecurityEventRefs](#page-157-2) 0..1 Container for the references to IdsMEvent elements representing

<span id="page-152-1"></span>**[ECUC\_Com\_10000] Definition of EcucBooleanParamDef ComCancellationSup-**

**Description** This parameter enables/disables the cancellation feature: true: enabled false: disabled

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

153 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-153-2"></span>**[ECUC\_Com\_00141] Definition of EcucBooleanParamDef ComConfigurationUse**

**Description** The error hook shall contain code to call the Det. If this parameter is configured COM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-153-3"></span>**[ECUC\_Com\_00788] Definition of EcucBooleanParamDef ComEnableMDTFor**

**Description** Enables globally for the whole Com module the minimum delay time monitoring for

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

154 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

repeated transmissions).

<span id="page-153-0"></span>cyclic and repeated transmissions (ComTxModeMode=PERIODIC or ComTxMode Mode=MIXED for the cyclic transmissions, ComTxModeNumberOfRepetitions > 0 for

for the source code).

<span id="page-153-1"></span>DEV\_ERROR\_DETECT shall be set to ON as output of the configuration tool. (as input

**Det** d

c

c

**Parameter Name** ComConfigurationUseDet

**Type** EcucBooleanParamDef

**Parent Container** [ComGeneral](#page-151-1)

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-151-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** true **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComEnableMDTForCyclicTransmission

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**CyclicTransmission** d

<span id="page-154-2"></span>**[ECUC\_Com\_10042] Definition of EcucBooleanParamDef ComEnableSecurity**

**Pre-compile time** X All Variants

**EventReporting** d

**Parameter Name** ComEnableSecurityEventReporting

**Description** Switches the reporting of security events to the IdsM.

<span id="page-154-0"></span>• true: reporting is enabled. • false: reporting is disabled.

**Link time** –

**Post-build time** –

<span id="page-154-3"></span>**[ECUC\_Com\_10002] Definition of EcucBooleanParamDef ComEnableSignal**

**Description** Activate/Deactivate the signal group array access APIs (Com\_SendSignalGroupArray,

true: signal group array access APIs activated false: signal group array access APIs deactivated

**Link time** –

**Post-build time** –

<span id="page-154-5"></span>**[ECUC\_Com\_10004] Definition of EcucBooleanParamDef ComMetaDataSupport**

**Description** This parameter enables/disables the support of meta-data feature including the API

<span id="page-154-4"></span>5

155 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Com\_TriggerIPDUSendWithMetaData. true: enabled false: disabled

**Pre-compile time** X All Variants

<span id="page-154-1"></span>Com\_ReceiveSignalGroupArray).

**Parent Container** [ComGeneral](#page-151-1)

**Type** EcucBooleanParamDef

**Parameter Name** ComEnableSignalGroupArrayApi

**Multiplicity** 1

**Value Configuration Class**

**GroupArrayApi** d

c

c

d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [ComGeneral](#page-151-1)

**Type** EcucBooleanParamDef

**Parameter Name** ComMetaDataSupport

**Parent Container** [ComGeneral](#page-151-1)

**Multiplicity** 0..1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

4

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-155-0"></span>**Post-build time** –

<span id="page-155-2"></span>**[ECUC\_Com\_00780] Definition of EcucBooleanParamDef ComRetryFailedTrans-**

**Description** If this Parameter is set to true, retry of failed transmission requests is enabled. If this Parameter is not present, the default value is assumed.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-155-3"></span>**[ECUC\_Com\_00710] Definition of EcucIntegerParamDef ComSupportedIPdu**

<span id="page-155-1"></span>5

156 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-151-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComGeneral](#page-151-1)

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** –

**Parameter Name** ComSupportedIPduGroups

**Type** EcucIntegerParamDef

**Description** Defines the maximum number of supported I-PDU groups.

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComRetryFailedTransmitRequests

**Multiplicity Configuration Class**

**Value Configuration Class**

**mitRequests** d

c

c

**Groups** d

4

<span id="page-156-2"></span>**[ECUC\_Com\_10001] Definition of EcucStringParamDef ComUserCbkHeaderFile**

**Description** Defines the header files for callback functions which shall be included by the COM

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-156-3"></span>**[ECUC\_Com\_00438] Definition of EcucBooleanParamDef ComVersionInfoApi** d

**Pre-compile time** X All Variants

<span id="page-156-0"></span>True: version information API activated False: version information API deactivated

**Description** Activate/Deactivate the version information API (Com\_GetVersionInfo).

**Link time** –

**Post-build time** –

157 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComUserCbkHeaderFile

**Type** EcucStringParamDef

<span id="page-156-1"></span>module.

**Parent Container** [ComGeneral](#page-151-1)

**Scope / Dependency** scope: local

**Parameter Name** ComVersionInfoApi **Parent Container** [ComGeneral](#page-151-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

d

c

c

<span id="page-157-0"></span>**10.2.4 ComSecurityEventRefs**

**Container Name** ComSecurityEventRefs

**Parent Container** [ComGeneral](#page-151-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**VALUE\_UNEXPECTED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**EventRefs** d

<span id="page-157-4"></span>**[ECUC\_Com\_10041] Definition of EcucParamConfContainerDef ComSecurity**

**Description** Container for the references to IdsMEvent elements representing the security events

**Link time** –

**Post-build time** –

<span id="page-157-3"></span>**[ECUC\_Com\_10043] Definition of EcucReferenceDef SEV\_COM\_RX\_SIGNAL\_**

<span id="page-157-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

158 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

security events.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** SEV\_COM\_RX\_SIGNAL\_VALUE\_UNEXPECTED

**Type** Symbolic name reference to IdsMEvent

**Description** Signal or group signal is received with out of range value.

**Parent Container** [ComSecurityEventRefs](#page-157-2)

[SEV\\_COM\\_RX\\_SIGNAL\\_VALUE\\_UNEXPECTED](#page-157-1) 0..1 [\[ECUC\\_Com\\_10043\]](#page-157-3)

<span id="page-157-2"></span>that the COM module shall report to the IdsM in case the corresponding security related event occurs (and if ComEnableSecurityEventReporting is set to "true"). The standardized security events in this container can be extended by vendor-specific

**[ECUC\_Com\_00337] Definition of EcucParamConfContainerDef ComConfig** d

**Description** This container contains the configuration parameters and sub containers of the

[ComGwMapping](#page-207-1) 0..\* Each instance of this container defines one mapping of the

[ComIPdu](#page-170-1) 0..\* See ECUC\_Com\_00340, if there is no ComIpdu container

[ComIPduGroup](#page-182-1) 0..\* See ECUC\_Com\_00341, if there is no ComIPduGroup container

[ComMainFunctionRouteSignals](#page-163-1) 0..\* Each element of this container defines one instance of Com\_

[ComMainFunctionRx](#page-160-0) 0..\* Each element of this container defines one instance of Com\_

[ComMainFunctionTx](#page-161-1) 0..\* Each element of this container defines one instance of Com\_

[ComSignal](#page-186-2) 0..\* See ECUC\_Com\_00344, if there is no ComSignal container

[ComUserModule](#page-213-1) 0..\* Contains the configuration parameters of the Com user modules.

[ComSignalGroup](#page-191-2) 0..\* See ECUC\_Com\_00345, if there is no ComSignalGroup

<span id="page-158-3"></span>**[ECUC\_Com\_00783] Definition of EcucIntegerParamDef ComDataMemSize** d

**Description** Size of internal Com data in units of bytes (static memory allocation) - memory required

5

159 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

integrated Signal Gateway.

MainFunctionRouteSignals.

included no single signals are defined.

<span id="page-158-2"></span>by post-build configuration must be smaller than this constant. This parameter is needed only in case of post-build loadable implementation using static memory

container included no signal groups are defined.

MainFunctionRx.

MainFunctionTx.

**Tags:** atp.Status=draft

included no IPDUs are defined. In this case no communication

included then no IPDU group is defined. In this case no communication via the AUTOSAR COM module is possible.

via the AUTOSAR COM module is possible.

<span id="page-158-1"></span>AUTOSAR COM module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[ComDataMemSize](#page-158-2) 0..1 [\[ECUC\\_Com\\_00783\]](#page-158-3) [ComMaxIPduCnt](#page-159-1) 0..1 [\[ECUC\\_Com\\_00782\]](#page-159-2)

<span id="page-158-0"></span>**10.2.5 ComConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** ComConfig **Parent Container** [Com](#page-150-1)

**Parameter Name** ComDataMemSize **Parent Container** [ComConfig](#page-158-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

allocation.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-159-2"></span>**[ECUC\_Com\_00782] Definition of EcucIntegerParamDef ComMaxIPduCnt** d

**Description** Maximum number of IPdus. This parameter is needed only in case of post-build

**Post-build time** –

**Post-build time** –

**[ECUC\_Com\_10011] Definition of EcucParamConfContainerDef ComMainFunc-**

160 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-159-1"></span>loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Range** 0 .. 18446744073709551615

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComMaxIPduCnt **Parent Container** [ComConfig](#page-158-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-159-0"></span>**10.2.6 ComMainFunctionRx**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**tionRx** d

**Container Name** ComMainFunctionRx

**Parameter Name** ComMainRxTimeBase **Parent Container** [ComMainFunctionRx](#page-160-0)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComMainRxPartitionRef **Parent Container** [ComMainFunctionRx](#page-160-0)

assigned to.

**Description** Each element of this container defines one instance of Com\_MainFunctionRx.

**Link time** –

**Post-build time** –

<span id="page-160-2"></span>**[ECUC\_Com\_10018] Definition of EcucFloatParamDef ComMainRxTimeBase** d

**Description** The period between successive calls to according instance of Com\_MainFunctionRx in

scheduled according to the value configured here.

**Pre-compile time** X All Variants

handling is implementation specific.

**Link time** –

**Post-build time** –

<span id="page-160-4"></span>**[ECUC\_Com\_10017] Definition of EcucReferenceDef ComMainRxPartitionRef** d

**Description** Reference to EcucPartition, where the according Com\_MainFunction instance is

<span id="page-160-3"></span>5

161 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-160-1"></span>seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing

The COM module (generator) may rely on the fact that Com\_MainFunctionRx is

**Parameter Name Multiplicity ECUC ID**

[ComMainRxTimeBase](#page-160-1) 1 [\[ECUC\\_Com\\_10018\]](#page-160-2) [ComMainRxPartitionRef](#page-160-3) 0..1 [\[ECUC\\_Com\\_10017\]](#page-160-4)

<span id="page-160-0"></span>**Pre-compile time** X All Variants

**Parent Container** [ComConfig](#page-158-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Com\_10014] Definition of EcucParamConfContainerDef ComMainFunc-**

<span id="page-161-1"></span>**Pre-compile time** X All Variants

**Description** Each element of this container defines one instance of Com\_MainFunctionTx.

**Link time** –

**Post-build time** –

162 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Parameter Name Multiplicity ECUC ID**

[ComMainTxTimeBase](#page-162-1) 1 [\[ECUC\\_Com\\_10010\]](#page-162-2) [ComPreparationNotification](#page-162-0) 0..1 [\[ECUC\\_Com\\_10020\]](#page-162-3) [ComMainTxPartitionRef](#page-163-2) 0..1 [\[ECUC\\_Com\\_10019\]](#page-163-3)

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-161-0"></span>**10.2.7 ComMainFunctionTx**

**Container Name** ComMainFunctionTx

**Parent Container** [ComConfig](#page-158-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**tionTx** d

**Type** Reference to EcucPartition

<span id="page-162-2"></span>**[ECUC\_Com\_10010] Definition of EcucFloatParamDef ComMainTxTimeBase** d

**Description** The period between successive calls to according instance of Com\_MainFunctionTx in

scheduled according to the value configured here.

**Pre-compile time** X All Variants

handling is implementation specific.

**Link time** –

**Post-build time** –

**Description** This callback function indicates that the signals/signal groups to be sent via a

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

163 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-162-3"></span>**[ECUC\_Com\_10020] Definition of EcucFunctionNameDef ComPreparationNotifi-**

If this parameter is omitted no notification shall take place.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-162-1"></span>seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing

The COM module (generator) may rely on the fact that Com\_MainFunctionTx is

<span id="page-162-0"></span>dedicated Com\_MainFunctionTx instance will now be prepared for transmission.

**Parameter Name** ComMainTxTimeBase **Parent Container** [ComMainFunctionTx](#page-161-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**cation** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** ComPreparationNotification **Parent Container** [ComMainFunctionTx](#page-161-1)

**Type** EcucFunctionNameDef

<span id="page-163-3"></span>**[ECUC\_Com\_10019] Definition of EcucReferenceDef ComMainTxPartitionRef** d

**Description** Reference to EcucPartition, where the according Com\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Com\_10013] Definition of EcucParamConfContainerDef ComMainFunc-**

**Description** Each element of this container defines one instance of Com\_MainFunctionRoute

**Link time** –

**Post-build time** –

164 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** ComMainTxPartitionRef **Parent Container** [ComMainFunctionTx](#page-161-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComConfig](#page-158-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-163-0"></span>**10.2.8 ComMainFunctionRouteSignals**

**Container Name** ComMainFunctionRouteSignals

<span id="page-163-1"></span>Signals.

**Parameter Name Multiplicity ECUC ID**

[ComMainRouteSignalsTimeBase](#page-164-0) 1 [\[ECUC\\_Com\\_10016\]](#page-164-1) [ComMainRouteSignalsPartitionRef](#page-164-2) 0..1 [\[ECUC\\_Com\\_10015\]](#page-164-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**tionRouteSignals** d

c

<span id="page-163-2"></span>assigned to.

<span id="page-164-1"></span>**[ECUC\_Com\_10016] Definition of EcucFloatParamDef ComMainRouteSignals**

**Description** The period between successive calls to according instance of Com\_MainFunction

module's internal timing handling is implementation specific.

Signals is scheduled according to the value configured here.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-164-3"></span>**[ECUC\_Com\_10015] Definition of EcucReferenceDef ComMainRouteSignalsPar-**

**Description** Reference to EcucPartition, where the according Com\_MainFunction instance is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

165 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-164-0"></span>RouteSignals in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM

The COM module (generator) may rely on the fact that Com\_MainFunctionRoute

**Parameter Name** ComMainRouteSignalsTimeBase **Parent Container** [ComMainFunctionRouteSignals](#page-163-1)

**TimeBase** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**titionRef** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComMainRouteSignalsPartitionRef **Parent Container** [ComMainFunctionRouteSignals](#page-163-1)

**Type** Reference to EcucPartition

<span id="page-164-2"></span>assigned to.

**Type** EcucFloatParamDef

ONE\_EVERY\_N: EcucEnumerationLiteralDef

NEW\_IS\_WITHIN: EcucEnumerationLiteralDef NEW\_IS\_OUTSIDE: EcucEnumerationLiteralDef

ComFilterPeriod: EcucIntegerParamDef min = 2 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

Note: On sender side the container is used to specify the transmission mode

ComFilter: EcucParamConfContainerDef

+parameter +parameter +parameter

ComFilterOffset: EcucIntegerParamDef min = 0 max = 4294967294 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComFilterMin: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

> ComFilterAlgorithm: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 1

**Figure 10.4: ComFilter**

**[ECUC\_Com\_00339] Definition of EcucParamConfContainerDef ComFilter** d

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

166 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwDestinationDescription,](#page-209-2) [ComSignal](#page-186-2)

<span id="page-165-1"></span>Filters.

conditions.

+parameter

MASKED\_NEW\_DIFFERS\_MASKED\_OLD: EcucEnumerationLiteralDef

ComFilterMask: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

ALWAYS: EcucEnumerationLiteralDef

ComFilterMax: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+literal

+literal

+parameter

upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComFilterX: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

> NEVER: EcucEnumerationLiteralDef MASKED\_NEW\_EQUALS\_X: EcucEnumerationLiteralDef MASKED\_NEW\_DIFFERS\_X: EcucEnumerationLiteralDef

<span id="page-165-0"></span>**10.2.9 ComFilter**

**Configuration Parameters**

**Container Name** ComFilter

**Included Parameters**

**No Included Containers**

**Parameter Name** ComFilterAlgorithm

**Type** EcucEnumerationParamDef

<span id="page-166-0"></span>Filtering.

**Parent Container** [ComFilter](#page-165-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComFilterMask **Parent Container** [ComFilter](#page-165-1)

**Value Configuration Class**

c

**rithm** d

**Range**

c

**Parameter Name Multiplicity ECUC ID**

[ComFilterAlgorithm](#page-166-0) 1 [\[ECUC\\_Com\\_00146\]](#page-166-1) [ComFilterMask](#page-166-2) 0..1 [\[ECUC\\_Com\\_00235\]](#page-166-3) [ComFilterMax](#page-167-0) 0..1 [\[ECUC\\_Com\\_00317\]](#page-167-1) [ComFilterMin](#page-167-2) 0..1 [\[ECUC\\_Com\\_00318\]](#page-167-3) [ComFilterOffset](#page-168-0) 0..1 [\[ECUC\\_Com\\_00313\]](#page-168-1) [ComFilterPeriod](#page-169-0) 0..1 [\[ECUC\\_Com\\_00312\]](#page-169-1) [ComFilterX](#page-169-2) 0..1 [\[ECUC\\_Com\\_00147\]](#page-169-3)

<span id="page-166-1"></span>**[ECUC\_Com\_00146] Definition of EcucEnumerationParamDef ComFilterAlgo-**

**Description** The range of values is specified in the [17] specification, chapter 2.2.2, Reception

ALWAYS –

MASKED\_NEW\_DIFFERS\_X – MASKED\_NEW\_EQUALS\_X – NEVER – NEW\_IS\_OUTSIDE – NEW\_IS\_WITHIN –

ONE\_EVERY\_N –

**Post-build time** –

<span id="page-166-3"></span>**[ECUC\_Com\_00235] Definition of EcucIntegerParamDef ComFilterMask** d

of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

<span id="page-166-2"></span>5

167 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

MASKED\_NEW\_DIFFERS\_

MASKED\_OLD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-167-1"></span>**[ECUC\_Com\_00317] Definition of EcucIntegerParamDef ComFilterMax** d

**Post-build time** –

**Post-build time** –

<span id="page-167-3"></span>**[ECUC\_Com\_00318] Definition of EcucIntegerParamDef ComFilterMin** d

of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

<span id="page-167-2"></span>5

168 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-167-0"></span>of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComFilterMax **Parent Container** [ComFilter](#page-165-1)

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComFilterMin **Parent Container** [ComFilter](#page-165-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-168-1"></span>**[ECUC\_Com\_00313] Definition of EcucIntegerParamDef ComFilterOffset** d

<span id="page-168-0"></span>of Reception Filtering.

Range = 0..(ComFilterPeriod-1)

**Post-build time** –

**Post-build time** –

169 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

dependency: ECUC\_Com\_00312

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComFilterOffset **Parent Container** [ComFilter](#page-165-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967294

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

<span id="page-169-1"></span>**[ECUC\_Com\_00312] Definition of EcucIntegerParamDef ComFilterPeriod** d

**Description** This parameter defines the period of the ComFilterAlgorithm ONE\_EVERY\_N.

<span id="page-169-3"></span>**[ECUC\_Com\_00147] Definition of EcucIntegerParamDef ComFilterX** d

<span id="page-169-2"></span>of Reception Filtering.

**Description** The name of this attribute corresponds to the parameter name in the [17] specification

**Post-build time** –

**Post-build time** –

170 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-169-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Parameter Name** ComFilterPeriod **Parent Container** [ComFilter](#page-165-1)

**Type** EcucIntegerParamDef **Range** 2 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComFilterX **Parent Container** [ComFilter](#page-165-1)

**Type** EcucIntegerParamDef **Range** -2147483648 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

ComIPduSignalGroupRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-170-0"></span>**10.2.10 ComIPdu**

**Container Name** ComIPdu **Parent Container** [ComConfig](#page-158-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

ComConfig: EcucParamConfContainerDef

> ComIPduGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

**Figure 10.5: ComIPdu**

**[ECUC\_Com\_00340] Definition of EcucParamConfContainerDef ComIPdu** d

**Description** Contains the configuration parameters of the AUTOSAR COM module's I-PDUs.

**Parameter Name Multiplicity ECUC ID**

[ComIPduCallout](#page-171-1) 0..1 [\[ECUC\\_Com\\_00387\]](#page-171-2) [ComIPduCancellationSupport](#page-171-0) 0..1 [\[ECUC\\_Com\\_00709\]](#page-171-3) [ComIPduDirection](#page-172-0) 1 [\[ECUC\\_Com\\_00493\]](#page-172-1) [ComIPduHandleId](#page-173-1) 0..1 [\[ECUC\\_Com\\_00175\]](#page-173-2) [ComIPduSignalProcessing](#page-173-0) 1 [\[ECUC\\_Com\\_00119\]](#page-173-3) [ComIPduTriggerTransmitCallout](#page-174-1) 0..1 [\[ECUC\\_Com\\_00765\]](#page-174-2) [ComIPduType](#page-174-0) 1 [\[ECUC\\_Com\\_00761\]](#page-174-3) [ComIPduGroupRef](#page-174-4) 0..\* [\[ECUC\\_Com\\_00206\]](#page-174-5) [ComIPduMainFunctionRef](#page-175-0) 0..1 [\[ECUC\\_Com\\_10012\]](#page-175-1)

5

171 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-170-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

+subContainer

+reference

+subContainer

ComIPduSignalRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+reference

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R24-11

+destination

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

4

[ComTxIPdu](#page-179-1) 0..1 This container must be included if COM\_IPDU\_DIRECTION is

<span id="page-171-2"></span>**[ECUC\_Com\_00387] Definition of EcucFunctionNameDef ComIPduCallout** d

**Description** This parameter defines the existence and the name of a callout function for the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-171-3"></span>**[ECUC\_Com\_00709] Definition of EcucBooleanParamDef ComIPduCancellation**

**Description** Defines for I-PDUs with ComIPduType NORMAL: If the underlying IF-modul supports

172 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

and TX cancellation of ongoing requests. 5

<span id="page-171-0"></span>cancellation of transmit requests.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

the corresponding I-PDU.

configured to SEND.

<span id="page-171-1"></span>corresponding I-PDU. If this parameter is omitted no I-PDU callout shall take place for

Defines for I-PDUs with ComIPduType TP: If the underlying TP-module supports RX

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** ComIPduCallout **Parent Container** [ComIPdu](#page-170-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-170-1)

**Parameter Name** ComIPduCancellationSupport

**Value Configuration Class**

[ComIPduSignalGroupRef](#page-175-2) 0..\* [\[ECUC\\_Com\\_00519\]](#page-175-3) [ComIPduSignalRef](#page-176-0) 0..\* [\[ECUC\\_Com\\_00518\]](#page-176-1) [ComMainFunctionRouteSignalsRef](#page-176-2) 0..1 [\[ECUC\\_Com\\_10021\]](#page-176-3) [ComPduIdRef](#page-177-1) 1 [\[ECUC\\_Com\\_00711\]](#page-177-2)

**Included Parameters**

**Included Containers**

c

c

**Support** d

4

**Link time** –

**Link time** –

<span id="page-172-1"></span>**[ECUC\_Com\_00493] Definition of EcucEnumerationParamDef ComIPduDirection**

**Description** The direction defines if this I-PDU, and therefore the contributing signals and signal

<span id="page-172-0"></span>groups, shall be sent or received.

SEND –

**Post-build time** –

173 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ECUC\_Com\_00496

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: If configured to Sent also a ComTxIpdu container shall be included, see

VARIANT-POST-BUILD

dependency: This parameter shall not be set to true if ComCancellationSupport is set

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** ComIPduDirection

**Type** EcucEnumerationParamDef

**Range** RECEIVE –

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

to false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Type** EcucBooleanParamDef

<span id="page-173-2"></span>**[ECUC\_Com\_00175] Definition of EcucIntegerParamDef ComIPduHandleId** d

**Description** The numerical value used as the ID of this I-PDU. The ComIPduHandleId is required by

Callout and/or ComIPduTriggerTransmitCallout.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-173-3"></span>**[ECUC\_Com\_00119] Definition of EcucEnumerationParamDef ComIPduSignal**

DEFERRED signal indication / confirmations are deferred for

Confirmation

IMMEDIATE the signal indications / confirmations are

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

174 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-173-0"></span>example to a cyclic task

performed in Com\_RxIndication/ Com\_Tx

withAuto = true

**Description** For the definition of the two modes Immediate and Deferred.

<span id="page-173-1"></span>the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_Trigger Transmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_Copy TxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions of I-PDUs, as well as the PduId passed to the Tx-I-PDU-callout configured with ComIPdu

**Parameter Name** ComIPduHandleId

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Processing** d

**Range**

c

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** ComIPduSignalProcessing

**Type** EcucEnumerationParamDef

<span id="page-174-2"></span>**[ECUC\_Com\_00765] Definition of EcucFunctionNameDef ComIPduTriggerTrans-**

**Description** If there is a trigger transmit callout defined for this I-PDU this parameter contains the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-174-3"></span>**[ECUC\_Com\_00761] Definition of EcucEnumerationParamDef ComIPduType** d

**Description** Defines if this I-PDU is a normal I-PDU that can be sent unfragmented or if this is a

TP sent or received via TP

**Range** NORMAL sent or received via normal L-PDU

<span id="page-174-5"></span>**[ECUC\_Com\_00206] Definition of EcucReferenceDef ComIPduGroupRef** d

<span id="page-174-4"></span>5

175 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Description** Reference to the I-PDU groups this I-PDU belongs to.

<span id="page-174-0"></span>large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-174-1"></span>name of the callout function.

**mitCallout** d

**Parameter Name** ComIPduTriggerTransmitCallout

**Type** EcucFunctionNameDef

**Parent Container** [ComIPdu](#page-170-1)

**Scope / Dependency** scope: local

**Parameter Name** ComIPduType **Parent Container** [ComIPdu](#page-170-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComIPduGroupRef

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 0..\*

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

4

<span id="page-175-1"></span>**[ECUC\_Com\_10012] Definition of EcucChoiceReferenceDef ComIPduMainFunc-**

**Description** Reference to the Com\_MainFunctionRx/Com\_MainFunctionTx this I-PDU belongs to.

**Type** Choice reference to [ [ComMainFunctionRx,](#page-160-0) [ComMainFunctionTx](#page-161-1) ]

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-175-2"></span>**Post-build time** –

<span id="page-175-3"></span>**[ECUC\_Com\_00519] Definition of EcucReferenceDef ComIPduSignalGroupRef** d

5

176 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-175-0"></span>Mandatory, if multiple main functions of the relevant type are defined.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to [ComIPduGroup](#page-182-1)

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Parameter Name** ComIPduSignalGroupRef

**Type** Reference to [ComSignalGroup](#page-191-2)

**Description** References to all signal groups contained in this I-Pdu

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComIPduMainFunctionRef

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**tionRef** d

4

<span id="page-176-1"></span>**[ECUC\_Com\_00518] Definition of EcucReferenceDef ComIPduSignalRef** d

**Value Configuration Class**

c

c

c

**SignalsRef** d

**Scope / Dependency** scope: local

**Parameter Name** ComIPduSignalRef

**Type** Reference to [ComSignal](#page-186-2)

**Description** References to all signals contained in this I-PDU.

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComIPdu](#page-170-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComMainFunctionRouteSignalsRef

<span id="page-176-2"></span>activities.

**Type** Reference to [ComMainFunctionRouteSignals](#page-163-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-176-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-176-3"></span>**[ECUC\_Com\_10021] Definition of EcucReferenceDef ComMainFunctionRoute**

**Description** Reference to ComMainFunctionRouteSignals which performs signal gateway related

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

177 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

VARIANT-POST-BUILD

<span id="page-177-2"></span>**[ECUC\_Com\_00711] Definition of EcucReferenceDef ComPduIdRef** d

<span id="page-177-1"></span>COM-Stack.

**Description** Reference to the "global" Pdu structure to allow harmonization of handle IDs in the

**Post-build time** –

dA [ComTxIPdu](#page-179-1) container must be included if [ComIPduDirection](#page-172-0) is configured to

178 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** ComPduIdRef **Parent Container** [ComIPdu](#page-170-1)

**Type** Reference to Pdu

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-19-18)

**Multiplicity** 1

**Value Configuration Class**

**Scope / Dependency**

<span id="page-177-0"></span>**[SWS\_Com\_00497]**

c

SEND.c

**Post-Build Variant Value** false

ComTxMode: EcucParamConfContainerDef

+subContainer

+subContainer

+literal

+literal

+parameter

+reference

+literal

Confirmation: EcucEnumerationLiteralDef

Transmit: EcucEnumerationLiteralDef

TriggerTransmit: EcucEnumerationLiteralDef

ComMetaDataDefaultValue: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

ComMetaDataItemRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

MetaDataItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* requiresIndex = true

+destination

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-178-0"></span>**10.2.11 ComTxIPdu**

ComTxIPduUnusedAreasDefault: EcucIntegerParamDef

> ComMinimumDelayTime: EcucFloatParamDef

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxIPduClearUpdateBit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMetaDataDefaultItem: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

ComIPduCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

**Figure 10.6: ComTxIPdu**

**[ECUC\_Com\_00496] Definition of EcucParamConfContainerDef ComTxIPdu** d

179 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

max = 255 min = 0

min = 0 max = 3600 lowerMultiplicity = 0 upperMultiplicity = 1

an I-PDU with meta data when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a MetaDataItem of

filtering state for this I-PDU evaluates to false. The default is

<span id="page-179-0"></span>filtering state for this I-PDU evaluates to true.

I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are requested using the Com\_Trigger

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

180 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Container Name** ComTxIPdu **Parent Container** [ComIPdu](#page-170-1)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Description** This container contains additional transmission related configuration parameters of the

[ComMetaDataDefaultItem](#page-181-1) 0..\* Defines a default value for a meta data item. Used for sending

[ComTxModeFalse](#page-205-3) 0..1 The referenced transmission mode object that is used when the

[ComTxModeTrue](#page-205-2) 0..1 The referenced transmission mode object that is used when the

<span id="page-179-2"></span>**[ECUC\_Com\_00181] Definition of EcucFloatParamDef ComMinimumDelayTime** d

**Description** Defines the Minimum Delay Time (MDT) between successive transmissions of this

the referenced global PDU.

transmission mode None.

<span id="page-179-1"></span>AUTOSAR COM module's I-PDUs.

[ComMinimumDelayTime](#page-179-0) 0..1 [\[ECUC\\_Com\\_00181\]](#page-179-2) [ComTxIPduClearUpdateBit](#page-180-1) 0..1 [\[ECUC\\_Com\\_00576\]](#page-180-2) [ComTxIPduUnusedAreasDefault](#page-180-0) 1 [\[ECUC\\_Com\\_00017\]](#page-180-3)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** ComMinimumDelayTime

**Type** EcucFloatParamDef

Transmit API.

**Parent Container** [ComTxIPdu](#page-179-1)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

<span id="page-180-1"></span>transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will be cleared with respect to the confirmation behaviour of SWS\_Com\_00305.

invocation of PduR\_ComTransmit.

fetched via Com\_TriggerTransmit.

4

<span id="page-180-2"></span>**[ECUC\_Com\_00576] Definition of EcucEnumerationParamDef ComTxIPduClear**

**Description** Defines when the update-bits of signals or signal groups, contained in this I-PDU, will

Confirmation The update-bits are cleared when the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-180-0"></span>This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any init-values or update-bits were set.

<span id="page-180-3"></span>**[ECUC\_Com\_00017] Definition of EcucIntegerParamDef ComTxIPduUnusedAr-**

**Description** The AUTOSAR COM module fills not used areas of an I-PDU with this byte pattern.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

181 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Transmit The update-bits are cleared directly after the

TriggerTransmit The update-bits are cleared after the I-PDU was

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-179-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComTxIPdu](#page-179-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Parameter Name** ComTxIPduUnusedAreasDefault

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComTxIPduClearUpdateBit

**Type** EcucEnumerationParamDef

be cleared.

c

**UpdateBit** d

**Range**

c

**easDefault** d

VARIANT-POST-BUILD

4

**[ECUC\_Com\_10022] Definition of EcucParamConfContainerDef ComMetaData**

**Description** Defines a default value for a meta data item. Used for sending an I-PDU with meta data

<span id="page-181-3"></span>**[ECUC\_Com\_10023] Definition of EcucIntegerParamDef ComMetaDataDefault**

<span id="page-181-2"></span>5

182 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

referenced global PDU.

**Parameter Name Multiplicity ECUC ID**

[ComMetaDataDefaultValue](#page-181-2) 1 [\[ECUC\\_Com\\_10023\]](#page-181-3) [ComMetaDataItemRef](#page-182-2) 1 [\[ECUC\\_Com\\_10024\]](#page-182-3)

<span id="page-181-1"></span>when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a MetaDataItem of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-181-0"></span>**10.2.12 ComMetaDataDefaultItem**

**Parent Container** [ComTxIPdu](#page-179-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

c

**Value** d

**Container Name** ComMetaDataDefaultItem

**Parameter Name** ComMetaDataDefaultValue **Parent Container** [ComMetaDataDefaultItem](#page-181-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Description** Default value for MetaDataItem of the global PDU.

c

**DefaultItem** d

**Link time** X VARIANT-LINK-TIME,

4

<span id="page-182-3"></span>**[ECUC\_Com\_10024] Definition of EcucReferenceDef ComMetaDataItemRef** d

**Value Configuration Class**

c

c

d

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-182-0"></span>**10.2.13 ComIPduGroup**

**Container Name** ComIPduGroup **Parent Container** [ComConfig](#page-158-1)

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** ComMetaDataItemRef **Parent Container** [ComMetaDataDefaultItem](#page-181-1)

**Type** Reference to MetaDataItem

**Description** Reference to a MetaDataItem of the global PDU.

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-182-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

ComIPduGroupHandleId: EcucIntegerParamDef

ComIPduGroupGroupRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+destination

<span id="page-182-1"></span>**Figure 10.7: ComIPduGroup**

**[ECUC\_Com\_00341] Definition of EcucParamConfContainerDef ComIPduGroup**

**Description** Contains the configuration parameters of the AUTOSAR COM module's I-PDU groups. 5

183 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+reference

+parameter

4

<span id="page-183-1"></span>**[ECUC\_Com\_00184] Definition of EcucIntegerParamDef ComIPduGroupHandle**

**Description** The numerical value used as the ID of this I-PDU Group . The ComIPduGroupHandleId is required by the API calls to start and stop I-PDU Groups.

**Pre-compile time** X All Variants

<span id="page-183-0"></span>Range: 0 .. (ComSupportedIPduGroups-1)

**Link time** –

**Post-build time** –

<span id="page-183-3"></span>**[ECUC\_Com\_00185] Definition of EcucReferenceDef ComIPduGroupGroupRef** d

**Description** References to all I-PDU groups that includes this I-PDU group. If this reference is

<span id="page-183-2"></span>5

184 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

omitted this I-PDU group does not belong to another I-PDU group.

withAuto = true

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Parameter Name Multiplicity ECUC ID**

[ComIPduGroupHandleId](#page-183-0) 1 [\[ECUC\\_Com\\_00184\]](#page-183-1) [ComIPduGroupGroupRef](#page-183-2) 0..\* [\[ECUC\\_Com\\_00185\]](#page-183-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** ComIPduGroupHandleId

**Parent Container** [ComIPduGroup](#page-182-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** ComIPduGroupGroupRef

**Type** Reference to [ComIPduGroup](#page-182-1)

**Parent Container** [ComIPduGroup](#page-182-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

c

**Id** d

c

4

185 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComSignalType: EcucEnumerationParamDef

> > ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0

upperMultiplicity = 1 NOTIFY:

**Figure 10.8: ComSignal**

186 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

+literal

+literal

+literal

ComSignalEndianness: EcucEnumerationParamDef

+parameter

+parameter

ComTransferProperty: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter +literal

AUTOSAR CP R24-11

BOOLEAN: EcucEnumerationLiteralDef

UINT16: EcucEnumerationLiteralDef

SINT8: EcucEnumerationLiteralDef

UINT8: EcucEnumerationLiteralDef

UINT32: EcucEnumerationLiteralDef

SUBSTITUTE: EcucEnumerationLiteralDef

SINT16: EcucEnumerationLiteralDef

SINT32: EcucEnumerationLiteralDef

UINT8\_DYN: EcucEnumerationLiteralDef

FLOAT64: EcucEnumerationLiteralDef

SINT64: EcucEnumerationLiteralDef

FLOAT32: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

NONE: EcucEnumerationLiteralDef

REPLACE: EcucEnumerationLiteralDef

+literal

+literal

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

UINT64: EcucEnumerationLiteralDef

BIG\_ENDIAN: EcucEnumerationLiteralDef

LITTLE\_ENDIAN: EcucEnumerationLiteralDef

OPAQUE: EcucEnumerationLiteralDef

TRIGGERED: EcucEnumerationLiteralDef

PENDING: EcucEnumerationLiteralDef

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

<span id="page-186-0"></span>**10.2.14 ComSignal**

**Container Name** ComSignal **Parent Container** [ComConfig](#page-158-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

tainer [ComGroupSignal.](#page-194-1)

[ComGroupSignal.](#page-194-1)

c

**[ECUC\_Com\_00344] Definition of EcucParamConfContainerDef ComSignal** d

**Description** Contains the configuration parameters of the AUTOSAR COM module's signals.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[ComFilter](#page-165-1) 0..1 This container contains the configuration parameters of the

<span id="page-186-3"></span>For parameter table [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComBitPosition,](#page-194-2) see definition below con-

<span id="page-186-1"></span>For parameter table [\[ECUC\\_Com\\_00158\]](#page-195-0) [ComBitSize,](#page-195-2) see definition below container

187 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

AUTOSAR COM module's Filters.

transmission mode conditions.

Note: On sender side the container is used to specify the

[ComBitPosition](#page-186-3) 1 [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComBitSize](#page-186-1) 0..1 [\[ECUC\\_Com\\_00158\]](#page-195-0) [ComDataInvalidAction](#page-187-0) 0..1 [\[ECUC\\_Com\\_00314\]](#page-187-2) [ComFirstTimeout](#page-187-1) 0..1 [\[ECUC\\_Com\\_00183\]](#page-187-3) [ComHandleId](#page-187-4) 0..1 [\[ECUC\\_Com\\_00165\]](#page-195-1) [ComInitialValueOnly](#page-188-1) 0..1 [\[ECUC\\_Com\\_00811\]](#page-188-2) [ComRxDataTimeoutAction](#page-188-0) 0..1 [\[ECUC\\_Com\\_00412\]](#page-188-3) [ComSignalDataInvalidValue](#page-189-3) 0..1 [\[ECUC\\_Com\\_00391\]](#page-196-1) [ComSignalEndianness](#page-189-1) 1 [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalInitValue](#page-189-2) 0..1 [\[ECUC\\_Com\\_00170\]](#page-197-2) [ComSignalLength](#page-189-6) 0..1 [\[ECUC\\_Com\\_00437\]](#page-198-0) [ComSignalType](#page-189-0) 1 [\[ECUC\\_Com\\_00127\]](#page-198-1) [ComTimeout](#page-189-5) 0..1 [\[ECUC\\_Com\\_00263\]](#page-189-9) [ComTimeoutSubstitutionValue](#page-189-7) 0..1 [\[ECUC\\_Com\\_10006\]](#page-199-1) [ComTransferProperty](#page-189-4) 0..1 [\[ECUC\\_Com\\_00232\]](#page-210-0) [ComUpdateBitPosition](#page-189-8) 0..1 [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComSystemTemplateSystemSignalRef](#page-189-10) 0..1 [\[ECUC\\_Com\\_00002\]](#page-200-1)

<span id="page-186-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-187-2"></span>**[ECUC\_Com\_00314] Definition of EcucEnumerationParamDef ComDataInvalid**

**Description** This parameter defines the action performed upon reception of an invalid signal.

**Post-build time** –

**Post-build time** –

<span id="page-187-3"></span>**[ECUC\_Com\_00183] Definition of EcucFloatParamDef ComFirstTimeout** d

**Description** Defines the length of the first deadline monitoring timeout period in seconds. This

<span id="page-187-0"></span>Relating to signal groups the action in case if one of the included signals is an invalid signal. If Replace is used the ComSignalInitValue will be used for the replacement.

REPLACE Literal for DataInvalidAction

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-187-1"></span>timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods is configured by ECUC\_Com\_00263.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-187-4"></span>For parameter table [\[ECUC\\_Com\\_00165\]](#page-195-1) [ComHandleId,](#page-195-3) see definition below con-

188 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Action** d

**Parameter Name** ComDataInvalidAction **Parent Container** [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

**Type** EcucEnumerationParamDef

**Range** NOTIFY –

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComFirstTimeout

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

tainer [ComGroupSignal.](#page-194-1)

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parent Container** [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-188-2"></span>**[ECUC\_Com\_00811] Definition of EcucBooleanParamDef ComInitialValueOnly** d

**Description** This parameter defines that the respective signal's initial value shall be put into the

**Post-build time** –

**Post-build time** –

<span id="page-188-3"></span>**[ECUC\_Com\_00412] Definition of EcucEnumerationParamDef ComRxDataTime-**

**Description** This parameter defines the action performed upon expiration of the reception deadline

**Post-build time** –

**Post-build time** –

189 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

NONE no replacement shall take place

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

REPLACE signals shall be replaced by their ComSignalInit Value

SUBSTITUTE signals shall be replaced by their ComTimeout SubstitutionValue

for this signal (group).

<span id="page-188-1"></span>respective PDU but there will not be any update of the value through the users (e.g. RTE, SwCluC). Thus the Com implementation does not need to expect any API calls

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** ComInitialValueOnly

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** ComRxDataTimeoutAction **Parent Container** [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

**Type** EcucEnumerationParamDef

<span id="page-188-0"></span>monitoring timer.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**outAction** d

**Range**

c

**Parent Container** [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

<span id="page-189-3"></span>For parameter table [\[ECUC\\_Com\\_00391\]](#page-196-1) [ComSignalDataInvalidValue,](#page-196-0) see definition

<span id="page-189-1"></span>For parameter table [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalEndianness,](#page-197-3) see definition below

<span id="page-189-2"></span>For parameter table [\[ECUC\\_Com\\_00170\]](#page-197-2) [ComSignalInitValue,](#page-197-0) see definition below

<span id="page-189-6"></span>For parameter table [\[ECUC\\_Com\\_00437\]](#page-198-0) [ComSignalLength,](#page-198-2) see definition below con-

<span id="page-189-0"></span>For parameter table [\[ECUC\\_Com\\_00127\]](#page-198-1) [ComSignalType,](#page-198-3) see definition below con-

**Description** Defines the length of the deadline monitoring timeout period in seconds. The period for

<span id="page-189-7"></span>For parameter table [\[ECUC\\_Com\\_10006\]](#page-199-1) [ComTimeoutSubstitutionValue,](#page-199-0) see defini-

<span id="page-189-4"></span>For parameter table [\[ECUC\\_Com\\_00232\]](#page-210-0) [ComTransferProperty,](#page-210-1) see definition below

<span id="page-189-8"></span>For parameter table [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComUpdateBitPosition,](#page-211-1) see definition below

<span id="page-189-10"></span>For parameter table [\[ECUC\\_Com\\_00002\]](#page-200-1) [ComSystemTemplateSystemSignalRef,](#page-200-2) see

190 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-189-5"></span>the first timeout period can be configured separately by ECUC\_Com\_00183.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-189-9"></span>**[ECUC\_Com\_00263] Definition of EcucFloatParamDef ComTimeout** d

below container [ComGroupSignal.](#page-194-1)

container [ComGroupSignal.](#page-194-1)

container [ComGroupSignal.](#page-194-1)

tainer [ComGroupSignal.](#page-194-1)

tainer [ComGroupSignal.](#page-194-1)

**Parameter Name** ComTimeout

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

tion below container [ComGroupSignal.](#page-194-1)

container [ComGwDestinationDescription.](#page-209-2)

container [ComGwDestinationDescription.](#page-209-2)

definition below container [ComGroupSignal.](#page-194-1)

**Parent Container** [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

ComFirstTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComSystemTemplateSignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

TRIGGERED: EcucEnumerationLiteralDef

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

+parameter

+parameter

+parameter

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTransferProperty: EcucEnumerationParamDef

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

**Figure 10.9: ComSignalGroup**

191 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComHandleId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+subContainer

System Template

+literal

+literal

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

Identifiable

PENDING: EcucEnumerationLiteralDef

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

REPLACE: EcucEnumerationLiteralDef

NONE: EcucEnumerationLiteralDef

EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

REPLACE: EcucEnumerationLiteralDef

NOTIFY: EcucEnumerationLiteralDef

ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+literal

+literal

+literal +literal

ComSignalGroupArrayAccess: EcucBooleanParamDef lowerMultiplicity = 0

upperMultiplicity = 1 ComInitialValueOnly:

+parameter

+parameter

+literal

+literal

ComTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

<span id="page-191-0"></span>**10.2.15 ComSignalGroup**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

container [ComSignal.](#page-186-2)

tainer [ComGroupSignal.](#page-194-1)

container [ComSignal.](#page-186-2)

below container [ComSignal.](#page-186-2)

tainer [ComSignal.](#page-186-2)

c

**Container Name** ComSignalGroup **Parent Container** [ComConfig](#page-158-1)

**Group** d

**[ECUC\_Com\_00345] Definition of EcucParamConfContainerDef ComSignal**

**Description** Contains the configuration parameters of the AUTOSAR COM module's signal groups.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[ComDataInvalidAction](#page-191-1) 0..1 [\[ECUC\\_Com\\_00314\]](#page-187-2) [ComFirstTimeout](#page-191-4) 0..1 [\[ECUC\\_Com\\_00183\]](#page-187-3) [ComHandleId](#page-191-5) 0..1 [\[ECUC\\_Com\\_00165\]](#page-195-1) [ComInitialValueOnly](#page-191-6) 0..1 [\[ECUC\\_Com\\_00811\]](#page-188-2) [ComRxDataTimeoutAction](#page-191-3) 0..1 [\[ECUC\\_Com\\_00412\]](#page-188-3) [ComSignalGroupArrayAccess](#page-192-1) 0..1 [\[ECUC\\_Com\\_10003\]](#page-192-2) [ComTimeout](#page-192-3) 0..1 [\[ECUC\\_Com\\_00263\]](#page-189-9) [ComTransferProperty](#page-192-0) 0..1 [\[ECUC\\_Com\\_00232\]](#page-210-0) [ComUpdateBitPosition](#page-192-4) 0..1 [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComSystemTemplateSignalGroupRef](#page-192-5) 0..1 [\[ECUC\\_Com\\_00001\]](#page-192-6)

[ComGroupSignal](#page-194-1) 0..\* This container contains the configuration parameters of group

<span id="page-191-1"></span>For parameter table [\[ECUC\\_Com\\_00314\]](#page-187-2) [ComDataInvalidAction,](#page-187-0) see definition below

<span id="page-191-4"></span>For parameter table [\[ECUC\\_Com\\_00183\]](#page-187-3) [ComFirstTimeout,](#page-187-1) see definition below con-

<span id="page-191-5"></span>For parameter table [\[ECUC\\_Com\\_00165\]](#page-195-1) [ComHandleId,](#page-195-3) see definition below con-

<span id="page-191-6"></span>For parameter table [\[ECUC\\_Com\\_00811\]](#page-188-2) [ComInitialValueOnly,](#page-188-1) see definition below

<span id="page-191-3"></span>For parameter table [\[ECUC\\_Com\\_00412\]](#page-188-3) [ComRxDataTimeoutAction,](#page-188-0) see definition

192 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

signals. I.e. signals that are included within a signal group.

<span id="page-191-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-192-2"></span>**[ECUC\_Com\_10003] Definition of EcucBooleanParamDef ComSignalGroupArray**

**Description** Defines whether the uint8-array based access shall be used for this ComSignalGroup.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-192-3"></span>For parameter table [\[ECUC\\_Com\\_00263\]](#page-189-9) [ComTimeout,](#page-189-5) see definition below container

<span id="page-192-0"></span>For parameter table [\[ECUC\\_Com\\_00232\]](#page-210-0) [ComTransferProperty,](#page-210-1) see definition below

<span id="page-192-4"></span>For parameter table [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComUpdateBitPosition,](#page-211-1) see definition below

<span id="page-192-6"></span>**[ECUC\_Com\_00001] Definition of EcucForeignReferenceDef ComSystemTem-**

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignalGroup

5

193 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-192-5"></span>(SystemTemplate) which this ComSignalGroup represents.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-192-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Access** d

**Parameter Name** ComSignalGroupArrayAccess

**Parent Container** [ComSignalGroup](#page-191-2)

**Type** EcucBooleanParamDef

container [ComGwDestinationDescription.](#page-209-2)

container [ComGwDestinationDescription.](#page-209-2)

**Parent Container** [ComSignalGroup](#page-191-2)

**Parameter Name** ComSystemTemplateSignalGroupRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**plateSignalGroupRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

[ComSignal.](#page-186-2)

c

System Template

ComSignalType: EcucEnumerationParamDef

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+subContainer

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

Identifiable

4

ComHandleId: EcucIntegerParamDef

+parameter

+parameter

ComSignalDataInvalidValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

+parameter

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

**Figure 10.10: ComGroupSignal**

194 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComSignalEndianness: EcucEnumerationParamDef

ComTransferProperty: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTimeoutSubstitutionValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

**Scope / Dependency** scope: ECU

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

c

AUTOSAR CP R24-11

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-194-0"></span>**10.2.16 ComGroupSignal**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** ComGroupSignal **Parent Container** [ComSignalGroup](#page-191-2)

**nal** d

**[ECUC\_Com\_00520] Definition of EcucParamConfContainerDef ComGroupSig-**

**Description** This container contains the configuration parameters of group signals. I.e. signals that

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-194-1"></span>are included within a signal group.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-194-2"></span>[Signal](#page-186-2)

order

**Parameter Name** ComBitPosition

**Multiplicity** 1

[ComBitPosition](#page-194-2) 1 [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComBitSize](#page-195-2) 0..1 [\[ECUC\\_Com\\_00158\]](#page-195-0) [ComHandleId](#page-195-3) 0..1 [\[ECUC\\_Com\\_00165\]](#page-195-1) [ComSignalDataInvalidValue](#page-196-0) 0..1 [\[ECUC\\_Com\\_00391\]](#page-196-1) [ComSignalEndianness](#page-197-3) 1 [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalInitValue](#page-197-0) 0..1 [\[ECUC\\_Com\\_00170\]](#page-197-2) [ComSignalLength](#page-198-2) 0..1 [\[ECUC\\_Com\\_00437\]](#page-198-0) [ComSignalType](#page-198-3) 1 [\[ECUC\\_Com\\_00127\]](#page-198-1) [ComTimeoutSubstitutionValue](#page-199-0) 0..1 [\[ECUC\\_Com\\_10006\]](#page-199-1) [ComTransferProperty](#page-200-0) 0..1 [\[ECUC\\_Com\\_00560\]](#page-200-3) [ComSystemTemplateSystemSignalRef](#page-200-2) 0..1 [\[ECUC\\_Com\\_00002\]](#page-200-1)

[ComFilter](#page-165-1) 0..1 This container contains the configuration parameters of the

<span id="page-194-3"></span>**[ECUC\_Com\_00259] Definition of EcucIntegerParamDef ComBitPosition** d

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwDestinationDescription,](#page-209-2) [ComGwSourceDescription,](#page-208-1) [Com](#page-186-2)

**Description** Starting position within the I-PDU. This parameter refers to the position in the I-PDU

5

195 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

AUTOSAR COM module's filters. Note: On sender side the container is used to specify the transmission mode conditions.

and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0 of the first byte like in little endian byte

4

<span id="page-195-0"></span>**[ECUC\_Com\_00158] Definition of EcucIntegerParamDef ComBitSize** d

<span id="page-195-1"></span>**[ECUC\_Com\_00165] Definition of EcucIntegerParamDef ComHandleId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

or Com\_SignalGroupIdType parameter respectively.

5

196 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Parent Container** [ComGroupSignal,](#page-194-1) [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

**Description** The numerical value used as the ID.

**Description** Size in bits, for integer signal types. For ComSignalType UINT8\_N and UINT8\_DYN the

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwSourceDescription,](#page-208-1) [ComSignal](#page-186-2)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-195-2"></span>size shall be configured by ComSignalLength. For ComSignalTypes FLOAT32 and FLOAT64 the size is already defined by the signal type and therefore may be omitted.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-195-3"></span>This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComBitSize

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 64 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComHandleId

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false

**Range** 0 .. 65535

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-196-1"></span>**[ECUC\_Com\_00391] Definition of EcucStringParamDef ComSignalDataInvalid**

string "" shall be interpreted as 0-sized dynamic signal.

**Post-build time** –

**Post-build time** –

197 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

the same as ComSignalLength.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: In case of UINT8\_N the length of ComSignalDataInvalidValue has to be

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-196-0"></span>In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

withAuto = true

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Type** EcucStringParamDef

**Parameter Name** ComSignalDataInvalidValue **Parent Container** [ComGroupSignal,](#page-194-1) [ComSignal](#page-186-2)

**Description** Defines the data invalid value of the signal.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Value** d

<span id="page-197-1"></span>**[ECUC\_Com\_00157] Definition of EcucEnumerationParamDef ComSignalEndi-**

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwDestinationDescription,](#page-209-2) [ComGwSourceDescription,](#page-208-1) [Com](#page-186-2)

BIG\_ENDIAN – LITTLE\_ENDIAN –

OPAQUE –

<span id="page-197-2"></span>**[ECUC\_Com\_00170] Definition of EcucStringParamDef ComSignalInitValue** d

**Description** Initial value for this signal. In case of UINT8\_N the default value is a string of length

string "" shall be interpreted as 0-sized dynamic signal.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

198 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwDestinationDescription,](#page-209-2) [ComSignal](#page-186-2)

be 0.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-197-0"></span>ComSignalLength with all bytes set to 0x00. In case of UINT8\_DYN the initial size shall

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in the AUTOSAR EcuC specification. In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC specification. In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty

**anness** d

**Range**

c

**Parameter Name** ComSignalEndianness

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** 0 **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** ComSignalInitValue

**Value Configuration Class**

<span id="page-197-3"></span>[Signal](#page-186-2)

**Description** Defines the endianness of the signal's network representation.

4

<span id="page-198-0"></span>**[ECUC\_Com\_00437] Definition of EcucIntegerParamDef ComSignalLength** d

**Description** Description: For ComSignalType UINT8\_N this parameter specifies the length n in

all other types this parameter shall be ignored.

LIN, 64 bytes for CAN FD and 254 for FlexRay.

**Post-build time** –

**Post-build time** –

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwSourceDescription,](#page-208-1) [ComSignal](#page-186-2)

<span id="page-198-1"></span>**[ECUC\_Com\_00127] Definition of EcucEnumerationParamDef ComSignalType** d

**Description** The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned can

reserved appropriate storage in AUTOSAR COM.

5

199 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

BOOLEAN – FLOAT32 – FLOAT64 –

SINT16 –

as ComSignalLength.

**Parent Container** [ComGroupSignal,](#page-194-1) [ComGwSourceDescription,](#page-208-1) [ComSignal](#page-186-2)

dependency: In case of UINT8\_N the length of ComSignalInitValue has to be the same

<span id="page-198-2"></span>bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in bytes. For

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-198-3"></span>be found by examining the value of this attribute. This type could also be used to

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parameter Name** ComSignalLength

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** ComSignalType

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

c

VARIANT-POST-BUILD

4

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-199-0"></span>Action is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the chapter Integer Type in

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

defined in the chapter Float Type in the AUTOSAR EcuC specification.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

the chapter Boolean Type in the AUTOSAR EcuC specification.

SINT32 – SINT64 – SINT8 – UINT16 – UINT32 – UINT64 – UINT8 – UINT8\_DYN – UINT8\_N –

**Post-build time** –

<span id="page-199-1"></span>**[ECUC\_Com\_10006] Definition of EcucStringParamDef ComTimeoutSubstitution**

**Description** The signal substitution value will be used in case of a timeout and ComRxDataTimeout

ComSignalLength with all bytes set to 0x00. In case ofUINT8\_DYN the initial size shall be 0.

the AUTOSAR EcuC specification.

interpreted as 0-sized dynamic signal.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

200 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** ComTimeoutSubstitutionValue **Parent Container** [ComGroupSignal,](#page-194-1) [ComSignal](#page-186-2)

**Value Configuration Class**

c

**Value** d

4

<span id="page-200-3"></span>**[ECUC\_Com\_00560] Definition of EcucEnumerationParamDef ComTransferProp-**

**Description** Optionally defines whether this group signal shall contribute to the TRIGGERED\_ON\_

group shall have the attribute configured as well.

**Scope / Dependency** scope: local

**Parameter Name** ComTransferProperty **Parent Container** [ComGroupSignal](#page-194-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComSystemTemplateSystemSignalRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Parent Container** [ComGroupSignal,](#page-194-1) [ComSignal](#page-186-2)

**Multiplicity Configuration Class**

**plateSystemSignalRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Value Configuration Class**

c

**erty** d

**Range**

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

<span id="page-200-0"></span>CHANGE transfer property of the signal group. If at least one group signal of a signal group has the "ComTransferProperty" configured all other group signals of that signal

PENDING A change of the value of this group signal shall

TRIGGERED\_ON\_CHANGE A change of the value of this group signal shall

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

(System Template) which this ComSignal (or ComGroupSignal) represents.

<span id="page-200-1"></span>**[ECUC\_Com\_00002] Definition of EcucForeignReferenceDef ComSystemTem-**

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-200-2"></span>5

201 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

not be considered in the evaluation of the signal

be considered in the evaluation of the signal

groups ComTransferProperty.

groups ComTransferProperty.

4

ComTxMode: EcucParamConfContainerDef

+subContainer +subContainer

+subContainer +subContainer

ComTxIPdu: EcucParamConfContainerDef

ComTxModeNumberOfRepetitions: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 255 min = 0

+parameter

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComTxModeRepetitionPeriod: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

ComTxModeTimeOffset: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

upperMultiplicity = 1 lowerMultiplicity = 0

MIXED: EcucEnumerationLiteralDef

**Figure 10.11: ComTxMode**

**[ECUC\_Com\_00351] Definition of EcucParamConfContainerDef ComTxMode** d

202 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

NONE: EcucEnumerationLiteralDef

+literal

**Value Configuration Class**

c

**Scope / Dependency** scope: ECU

ComTxModeTimePeriod: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 3600 min = 0

+parameter

DIRECT: EcucEnumerationLiteralDef

<span id="page-201-0"></span>**10.2.17 ComTxMode**

PERIODIC: EcucEnumerationLiteralDef

+literal

ComTxModeMode: EcucEnumerationParamDef

+parameter

+literal +literal

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** ComTxMode

**Parameter Name** ComTxModeMode **Parent Container** [ComTxMode](#page-202-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

**Range**

c

**Parent Container** [ComTxModeFalse,](#page-205-3) [ComTxModeTrue](#page-205-2)

<span id="page-202-2"></span>transmission modes.

**Parameter Name Multiplicity ECUC ID**

<span id="page-202-0"></span>mode None.

Mode object.

[ComTxModeMode](#page-202-0) 1 [\[ECUC\\_Com\\_00137\]](#page-202-1) [ComTxModeNumberOfRepetitions](#page-203-0) 0..1 [\[ECUC\\_Com\\_00281\]](#page-203-2) [ComTxModeRepetitionPeriod](#page-203-1) 0..1 [\[ECUC\\_Com\\_00282\]](#page-203-3) [ComTxModeTimeOffset](#page-204-0) 0..1 [\[ECUC\\_Com\\_00180\]](#page-204-2) [ComTxModeTimePeriod](#page-204-1) 0..1 [\[ECUC\\_Com\\_00178\]](#page-204-3)

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

<span id="page-202-1"></span>**[ECUC\_Com\_00137] Definition of EcucEnumerationParamDef ComTxModeMode**

**Description** The available transmission modes described in [18] shall be extended by the additional

NONE Literal for TxMode

203 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

DIRECT – MIXED –

PERIODIC –

The transmission mode None shall not have any further sub-attributes in the ComTx

<span id="page-203-2"></span>**[ECUC\_Com\_00281] Definition of EcucIntegerParamDef ComTxModeNumberOf**

**Description** Defines the number of repetitions for the transmission mode DIRECT and the event driven part of transmission mode MIXED.

> <span id="page-203-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

> **Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-203-1"></span>ModeNumberOfRepetitions is configured greater than or equal to 1 and ComTxMode Mode is configured to DIRECT or MIXED. In case of the mixed transmission mode only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

204 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-203-3"></span>**[ECUC\_Com\_00282] Definition of EcucFloatParamDef ComTxModeRepetitionPe-**

**Description** Defines the repetition period in seconds of the multiple transmissions in case ComTx

the event driven part is affected.

**Parameter Name** ComTxModeNumberOfRepetitions

**Parent Container** [ComTxMode](#page-202-2)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**riod** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [ComTxMode](#page-202-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parameter Name** ComTxModeRepetitionPeriod

**Repetitions** d

<span id="page-204-2"></span>**[ECUC\_Com\_00180] Definition of EcucFloatParamDef ComTxModeTimeOffset** d

**Description** Defines the period in seconds between the start of the I-PDU by Com\_IpduGroupStart

<span id="page-204-0"></span>and the first transmission request in case ComTxModeMode is configured to PERIODIC or MIXED. In case of the mixed transmission mode only the periodic part is

In case ComTxModeTimeOffset is omitted or configured to 0, the first periodic transmission shall be transmitted within the next invocation of Com\_MainFunctionTx.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-204-1"></span>ComTxModeMode is configured to PERIODIC or MIXED. In case of the mixed

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

205 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-204-3"></span>**[ECUC\_Com\_00178] Definition of EcucFloatParamDef ComTxModeTimePeriod** d

**Description** Defines the repetition period in seconds of the periodic transmission requests in case

transmission mode only the periodic part is affected.

**Parameter Name** ComTxModeTimeOffset

**Type** EcucFloatParamDef

affected.

**Parent Container** [ComTxMode](#page-202-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parent Container** [ComTxMode](#page-202-2)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. 3600]

**Scope / Dependency** scope: local

**Parameter Name** ComTxModeTimePeriod

**Type** EcucFloatParamDef

<span id="page-205-0"></span>**10.2.18 ComTxModeTrue**

**Configuration Parameters**

**No Included Parameters**

<span id="page-205-1"></span>**10.2.19 ComTxModeFalse**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Container Name** ComTxModeFalse **Parent Container** [ComTxIPdu](#page-179-1)

**Included Containers**

**Container Name** ComTxModeTrue **Parent Container** [ComTxIPdu](#page-179-1)

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

**True** d

c

**False** d

c

**[ECUC\_Com\_00455] Definition of EcucParamConfContainerDef ComTxMode**

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

[ComTxMode](#page-202-2) 1 This container contains the configuration parameters of the

**[ECUC\_Com\_00454] Definition of EcucParamConfContainerDef ComTxMode**

**Description** This container contains the configuration parameters of the AUTOSAR COM module's

[ComTxMode](#page-202-2) 1 This container contains the configuration parameters of the

206 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-205-3"></span>transmission modes in the case the ComFilter evaluates to false.

<span id="page-205-2"></span>transmission modes in the case the ComFilter evaluates to true.

AUTOSAR COM module's transmission modes.

AUTOSAR COM module's transmission modes.

ComGwMapping: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer +subContainer +subContainer

ComGwSource: EcucChoiceContainerDef

+choice

+subContainer

+reference

ComConfig: EcucParamConfContainerDef

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

ComGwSignalRef: EcucChoiceReferenceDef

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

<span id="page-206-0"></span>**10.2.20 ComGwMapping**

d

+parameter

AUTOSAR CP R24-11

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

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

+subContainer

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+choice +reference

+choice

ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

ComSignalEndianness: EcucEnumerationParamDef

+parameter

+parameter

+parameter

**Figure 10.12: ComGwMapping**

**[ECUC\_Com\_00544] Definition of EcucParamConfContainerDef ComGwMapping**

207 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

**Container Name** ComGwMapping **Parent Container** [ComConfig](#page-158-1)

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

<span id="page-207-0"></span>**10.2.21 ComGwSource**

**No Included Parameters**

**Container Choices**

c

**Choice Container Name** ComGwSource **Parent Container** [ComGwMapping](#page-207-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Description** Each instance of this container defines one mapping of the integrated Signal Gateway.

[ComGwDestination](#page-209-3) 1..\* Each instance of this choice container allows to define one

**[ECUC\_Com\_00545] Definition of EcucChoiceContainerDef ComGwSource** d

**Description** This choice container allows the definition of the gateway source signal either by

[ComGwSignal](#page-212-1) 0..1 This container allows specifying a gateway source or destination

Signal. [ComGwSourceDescription](#page-208-1) 0..1 Description of a gateway source. This container allows defining a

208 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

description container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-207-2"></span>reference to an already configured COM signal / group signal or by a source

container. [ComGwSource](#page-207-2) 1 This choice container allows the definition of the gateway source

<span id="page-207-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

routing destination either by reference to an already configured COM signal / group signal or by a destination description

signal either by reference to an already configured COM signal /

respectively with a reference to a ComSignal or a ComGroup

gateway source without the configuration of a complete COM signal. This allows adding / changing gateway relations post

build without the configuration of new signals.

group signal or by a source description container.

<span id="page-208-0"></span>**10.2.22 ComGwSourceDescription**

**Parent Container** [ComGwSource](#page-207-2)

**Container Name** ComGwSourceDescription

**Description** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

tainer [ComGroupSignal.](#page-194-1)

container [ComGroupSignal.](#page-194-1)

tainer [ComGroupSignal.](#page-194-1)

tainer [ComGroupSignal.](#page-194-1)

container [ComGwDestinationDescription.](#page-209-2)

tainer [ComGwDestinationDescription.](#page-209-2)

[ComGroupSignal.](#page-194-1)

c

**[ECUC\_Com\_00548] Definition of EcucParamConfContainerDef ComGwSource**

**Description** Description of a gateway source. This container allows defining a gateway source

<span id="page-208-2"></span>For parameter table [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComBitPosition,](#page-194-2) see definition below con-

<span id="page-208-3"></span>For parameter table [\[ECUC\\_Com\\_00158\]](#page-195-0) [ComBitSize,](#page-195-2) see definition below container

<span id="page-208-4"></span>For parameter table [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalEndianness,](#page-197-3) see definition below

<span id="page-208-5"></span>For parameter table [\[ECUC\\_Com\\_00437\]](#page-198-0) [ComSignalLength,](#page-198-2) see definition below con-

<span id="page-208-6"></span>For parameter table [\[ECUC\\_Com\\_00127\]](#page-198-1) [ComSignalType,](#page-198-3) see definition below con-

<span id="page-208-7"></span>For parameter table [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComUpdateBitPosition,](#page-211-1) see definition below

<span id="page-208-8"></span>For parameter table [\[ECUC\\_Com\\_00550\]](#page-212-2) [ComGwIPduRef,](#page-212-3) see definition below con-

209 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Parameter Name Multiplicity ECUC ID**

[ComBitPosition](#page-208-2) 1 [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComBitSize](#page-208-3) 0..1 [\[ECUC\\_Com\\_00158\]](#page-195-0) [ComSignalEndianness](#page-208-4) 1 [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalLength](#page-208-5) 0..1 [\[ECUC\\_Com\\_00437\]](#page-198-0) [ComSignalType](#page-208-6) 1 [\[ECUC\\_Com\\_00127\]](#page-198-1) [ComUpdateBitPosition](#page-208-7) 0..1 [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComGwIPduRef](#page-208-8) 1 [\[ECUC\\_Com\\_00550\]](#page-212-2)

<span id="page-208-1"></span>without the configuration of a complete COM signal. This allows adding / changing

gateway relations post build without the configuration of new signals.

<span id="page-209-0"></span>**10.2.23 ComGwDestination**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**No Included Parameters**

**Container Choices**

**tionDescription** d

**Configuration Parameters**

**Choice Container Name** ComGwDestination **Parent Container** [ComGwMapping](#page-207-1)

d

c

**[ECUC\_Com\_00546] Definition of EcucChoiceContainerDef ComGwDestination**

**Description** Each instance of this choice container allows to define one routing destination either by

[ComGwDestinationDescription](#page-209-2) 0..1 Description of a gateway destination. This container allows

[ComGwSignal](#page-212-1) 0..1 This container allows specifying a gateway source or destination

Signal.

**[ECUC\_Com\_00549] Definition of EcucParamConfContainerDef ComGwDestina-**

210 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-209-2"></span>destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

**Description** Description of a gateway destination. This container allows defining a gateway

description container.

**Container Name Multiplicity Scope / Dependency**

<span id="page-209-1"></span>**10.2.24 ComGwDestinationDescription**

**Container Name** ComGwDestinationDescription

**Parent Container** [ComGwDestination](#page-209-3)

<span id="page-209-3"></span>reference to an already configured COM signal / group signal or by a destination

defining a gateway destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

respectively with a reference to a ComSignal or a ComGroup

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Included Parameters**

**Included Containers**

tainer [ComGroupSignal.](#page-194-1)

container [ComGroupSignal.](#page-194-1)

container [ComGroupSignal.](#page-194-1)

**Multiplicity** 0..1

**Parameter Name** ComTransferProperty

**Type** EcucEnumerationParamDef

c

**erty** d

**Range**

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[ComBitPosition](#page-210-2) 1 [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComSignalEndianness](#page-210-3) 1 [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalInitValue](#page-210-4) 0..1 [\[ECUC\\_Com\\_00170\]](#page-197-2) [ComTransferProperty](#page-210-1) 0..1 [\[ECUC\\_Com\\_00232\]](#page-210-0) [ComUpdateBitPosition](#page-211-1) 0..1 [\[ECUC\\_Com\\_00257\]](#page-211-0) [ComGwIPduRef](#page-212-3) 1 [\[ECUC\\_Com\\_00550\]](#page-212-2)

[ComFilter](#page-165-1) 0..1 This container contains the configuration parameters of the

<span id="page-210-2"></span>For parameter table [\[ECUC\\_Com\\_00259\]](#page-194-3) [ComBitPosition,](#page-194-2) see definition below con-

<span id="page-210-3"></span>For parameter table [\[ECUC\\_Com\\_00157\]](#page-197-1) [ComSignalEndianness,](#page-197-3) see definition below

<span id="page-210-4"></span>For parameter table [\[ECUC\\_Com\\_00170\]](#page-197-2) [ComSignalInitValue,](#page-197-0) see definition below

<span id="page-210-0"></span>**[ECUC\_Com\_00232] Definition of EcucEnumerationParamDef ComTransferProp-**

**Description** Defines if a write access to this signal can trigger the transmission of the corresponding

5

211 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-210-1"></span>I-PDU. If the I-PDU is triggered, depends also on the transmission mode of the

PENDING A write access to this signal never triggers the

TRIGGERED Depending on the transmission mode, a write

TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a write

transmission of the corresponding I-PDU.

sent or initial value) in length or value.

of the corresponding I-PDU.

access to this signal can trigger the transmission

access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last

**Parent Container** [ComGwDestinationDescription,](#page-209-2) [ComSignal,](#page-186-2) [ComSignalGroup](#page-191-2)

corresponding I-PDU.

AUTOSAR COM module's Filters.

transmission mode conditions.

Note: On sender side the container is used to specify the

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

value) in length or value.

repetition.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

update-bit. This setting must be consistently on sender and on receiver side.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

212 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

Range: 0..63 for CAN and LIN, 0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295

<span id="page-211-0"></span>**[ECUC\_Com\_00257] Definition of EcucIntegerParamDef ComUpdateBitPosition**

**Parent Container** [ComGwDestinationDescription,](#page-209-2) [ComGwSourceDescription,](#page-208-1) [ComSignal,](#page-186-2) [ComSignal](#page-191-2)

**Description** Bit position of update-bit inside I-PDU. If this attribute is omitted then there is no

4

TRIGGERED\_ON\_CHANGE\_ WITHOUT\_REPETITION

TRIGGERED\_WITHOUT\_

REPETITION

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** ComUpdateBitPosition

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-211-1"></span>[Group](#page-191-2)

for TP.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-212-2"></span>**[ECUC\_Com\_00550] Definition of EcucReferenceDef ComGwIPduRef** d

**Description** Reference to an I-PDU of a Signal Gateway source or destination description.

**[ECUC\_Com\_00551] Definition of EcucParamConfContainerDef ComGwSignal** d

**Description** This container allows specifying a gateway source or destination respectively with a reference to a ComSignal or a ComGroupSignal.

<span id="page-212-5"></span>**[ECUC\_Com\_00547] Definition of EcucChoiceReferenceDef ComGwSignalRef** d

**Description** Reference to an object of a gateway relation. Either to a ComSignal or a ComGroup

5

213 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Link time** X VARIANT-LINK-TIME

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-212-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-212-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [ComGwDestinationDescription,](#page-209-2) [ComGwSourceDescription](#page-208-1)

**Parameter Name** ComGwIPduRef

**Type** Reference to [ComIPdu](#page-170-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-212-0"></span>**10.2.25 ComGwSignal**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** ComGwSignal

**Parameter Name** ComGwSignalRef **Parent Container** [ComGwSignal](#page-212-1)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-212-4"></span>Signal.

**Type** Choice reference to [ [ComGroupSignal,](#page-194-1) [ComSignal](#page-186-2) ]

**Parent Container** [ComGwDestination,](#page-209-3) [ComGwSource](#page-207-2)

**Parameter Name Multiplicity ECUC ID**

[ComGwSignalRef](#page-212-4) 1 [\[ECUC\\_Com\\_00547\]](#page-212-5)

**Scope / Dependency**

c

4

**[ECUC\_Com\_10031] Definition of EcucParamConfContainerDef ComUserModule**

<span id="page-213-1"></span>**Pre-compile time** X All Variants

**Description** Contains the configuration parameters of the Com user modules. **Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

**Description** Reference to the Com user module configuration.

**Type** Reference to destinationUri [ComUserUriDefSet/](#page-214-2)[ComUser](#page-214-3)

[ComUserModuleCnfRef](#page-213-2) 1 [\[ECUC\\_Com\\_10029\]](#page-213-3)

**Link time** –

**Post-build time** –

<span id="page-213-3"></span>**[ECUC\_Com\_10029] Definition of EcucUriReferenceDef ComUserModuleCnfRef**

<span id="page-213-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

214 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Scope / Dependency**

*Status:* DRAFT

<span id="page-213-0"></span>**10.2.26 ComUserModule**

**Container Name** ComUserModule **Parent Container** [ComConfig](#page-158-1)

**Parameter Name** ComUserModuleCnfRef **Parent Container** [ComUserModule](#page-213-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

d

**Post-build time** X VARIANT-POST-BUILD

4

**[ECUC\_Com\_10039] Definition of EcucDestinationUriDefSet ComUserUriDefSet**

[ComUser](#page-214-3) Defines the configuration container content of the Com user modules relevant

**Description** Defines the configuration container content of the Com user modules relevant

[ComUserModuleCnf](#page-215-0) 0..1 Contains the configuration parameters of the Com user module.

**[ECUC\_Com\_10030] Definition of EcucParamConfContainerDef ComUserModule**

215 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**[ECUC\_Com\_10040] Definition of EcucDestinationUriDef ComUser** d

**Description** Defines the set of DestinationUriDefs for the Com module.

<span id="page-214-2"></span>settings.

<span id="page-214-3"></span>settings.

**Container Name Multiplicity Scope / Dependency**

**Scope / Dependency** scope: ECU

<span id="page-214-0"></span>**10.2.27 ComUserUriDefSet**

**Included EcucDestinationUriDefs**

**Configuration Parameters**

**Included Containers**

**EcucDestinationUriDefSet Name** ComUserUriDefSet

**Name Description**

**EcucDestinationUriDef Name** ComUser

<span id="page-214-1"></span>**10.2.28 ComUserModuleCnf**

**Destination Uri Definition Set** [ComUserUriDefSet](#page-214-2)

**destinationUriNestingContract** vertexOfTargetContainer

c

d

c

c

**Cnf** d

VARIANT-POST-BUILD

user module. Please note that it is valid to define ComUser

Com user module. Please note that it is valid to define ComUser

VARIANT-POST-BUILD

Signal without any callback function.

**Pre-compile time** X VARIANT-PRE-COMPILE,

SignalGroup without any callback function.

**Container Name** ComUserModuleCnf

**Destination Uri Definition** [ComUser](#page-214-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

c

**Parent Container** RteComUser, SwCluCComProxyBaseSocket

**Description** Contains the configuration parameters of the Com user module.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** ComUserHeaderInclude **Parent Container** [ComUserModuleCnf](#page-215-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

[ComUserHeaderInclude](#page-215-1) 0..1 [\[ECUC\\_Com\\_10032\]](#page-215-2)

**Link time** –

**Post-build time** –

[ComUserCallback](#page-219-1) 0..\* This container defines a Com callback function for signals and

[ComUserSignal](#page-216-1) 0..\* Contains the configuration parameters of a signal inside a Com

[ComUserSignalGroup](#page-218-0) 0..\* Contains the configuration parameters of a signal group inside a

<span id="page-215-2"></span>**[ECUC\_Com\_10032] Definition of EcucStringParamDef ComUserHeaderInclude**

**Description** Defines the header file where the Com user provides the function declarations for

**Link time** –

**Post-build time** –

216 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-215-1"></span>configured callbacks.

signal groups.

<span id="page-215-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

**[ECUC\_Com\_10028] Definition of EcucParamConfContainerDef ComUserSignal**

**Description** Contains the configuration parameters of a signal inside a Com user module. Please

<span id="page-216-3"></span>**[ECUC\_Com\_10033] Definition of EcucIntegerParamDef ComUserCbkHandleId** d

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[ComUserCbkHandleId](#page-216-2) 0..1 [\[ECUC\\_Com\\_10033\]](#page-216-3) [ComUserCallbackRef](#page-217-1) 0..\* [\[ECUC\\_Com\\_10035\]](#page-217-2) [ComUserSystemTemplateSystemSignalRef](#page-217-3) 0..1 [\[ECUC\\_Com\\_10025\]](#page-217-4)

<span id="page-216-1"></span>note that it is valid to define ComUserSignal without any callback function.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-216-2"></span>This ID identifies signals and signal groups in the COM callbacks using ComUserCbk

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-216-0"></span>**10.2.29 ComUserSignal**

**Container Name** ComUserSignal **Parent Container** [ComUserModuleCnf](#page-215-0)

**Parameter Name** ComUserCbkHandleId

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parent Container** [ComUserSignal,](#page-216-1) [ComUserSignalGroup](#page-218-0)

**Description** The numerical value used as the Com user callback handle Id.

HandleId parameter respectively.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

217 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

d

c

c

<span id="page-217-2"></span>**[ECUC\_Com\_10035] Definition of EcucReferenceDef ComUserCallbackRef** d

**Link time** –

**Post-build time** –

<span id="page-217-4"></span>**[ECUC\_Com\_10025] Definition of EcucForeignReferenceDef ComUserSystem**

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignal

**Link time** –

**Link time** –

**[ECUC\_Com\_10027] Definition of EcucParamConfContainerDef ComUserSignal**

218 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-217-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

<span id="page-217-3"></span>(System Template) which this ComUserSignal (or ComUserGroupSignal) represents.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** ComUserCallbackRef

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [ComUserSignal](#page-216-1)

**TemplateSystemSignalRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-217-0"></span>**10.2.30 ComUserSignalGroup**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Group** d

**Parent Container** [ComUserSignal,](#page-216-1) [ComUserSignalGroup](#page-218-0)

**Parameter Name** ComUserSystemTemplateSystemSignalRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Type** Reference to [ComUserCallback](#page-219-1)

**Description** Reference(s) to all callback(s) of this signal or signal group.

**Container Name** ComUserSignalGroup **Parent Container** [ComUserModuleCnf](#page-215-0)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

container [ComUserSignal.](#page-216-1)

container [ComUserSignal.](#page-216-1)

**TemplateSignalGroupRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parameter Name** ComUserSystemTemplateSignalGroupRef

**Type** Foreign reference to I-SIGNAL-TO-I-PDU-MAPPING

**Parent Container** [ComUserSignalGroup](#page-218-0)

c

**Description** Contains the configuration parameters of a signal group inside a Com user module.

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[ComUserCbkHandleId](#page-218-1) 0..1 [\[ECUC\\_Com\\_10033\]](#page-216-3) [ComUserCallbackRef](#page-218-2) 0..\* [\[ECUC\\_Com\\_10035\]](#page-217-2) [ComUserSystemTemplateSignalGroupRef](#page-218-3) 0..1 [\[ECUC\\_Com\\_10026\]](#page-218-4)

<span id="page-218-1"></span>For parameter table [\[ECUC\\_Com\\_10033\]](#page-216-3) [ComUserCbkHandleId,](#page-216-2) see definition below

<span id="page-218-2"></span>For parameter table [\[ECUC\\_Com\\_10035\]](#page-217-2) [ComUserCallbackRef,](#page-217-1) see definition below

<span id="page-218-4"></span>**[ECUC\_Com\_10026] Definition of EcucForeignReferenceDef ComUserSystem**

**Description** Reference to the ISignalToIPduMapping that contains a reference to the ISignalGroup

**Link time** –

**Link time** –

219 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-218-3"></span>(SystemTemplate) which this ComUserSignalGroup represents.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-218-0"></span>Please note that it is valid to define ComUserSignalGroup without any callback function.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-219-0"></span>**10.2.31 ComUserCallback**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Name** d

**Container Name** ComUserCallback **Parent Container** [ComUserModuleCnf](#page-215-0)

**Parameter Name** ComUserCallbackName **Parent Container** [ComUserCallback](#page-219-1)

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** The name of the callback function to be called.

**back** d

**[ECUC\_Com\_10038] Definition of EcucParamConfContainerDef ComUserCall-**

<span id="page-219-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

<span id="page-219-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-POST-BUILD

**Description** This container defines a Com callback function for signals and signal groups.

**Post-build time** –

<span id="page-219-3"></span>**[ECUC\_Com\_10036] Definition of EcucFunctionNameDef ComUserCallback**

**Post-build time** –

**Post-build time** –

220 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Parameter Name Multiplicity ECUC ID**

[ComUserCallbackName](#page-219-2) 1 [\[ECUC\\_Com\\_10036\]](#page-219-3) [ComUserCallbackType](#page-220-0) 1 [\[ECUC\\_Com\\_10034\]](#page-220-1)

<span id="page-220-0"></span>immediately after the message has been stored in the receiving message object. This type of callback represents a ComNotification.

reception of an invalid signal or signal group respectively. This type of callback represents a

immediately after a message reception error has been detected by the deadline monitoring mechanism. This type of callback represents a

immediately after successful transmission of the I-PDU containing the message. This type of callback represents a ComNotification.

the transmission is not possible because the corresponding I-PDU group is stopped. This type of callback represents a ComErrorNotification.

immediately after a message transmission error has been detected by the deadline monitoring mechanism. This type of callback represents a

<span id="page-220-1"></span>**[ECUC\_Com\_10034] Definition of EcucEnumerationParamDef ComUserCallback**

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

221 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

ComInvalidNotification.

ComTimeoutNotification.

ComTimeoutNotification.

**Type** d

**Range**

**Parameter Name** ComUserCallbackType **Parent Container** [ComUserCallback](#page-219-1)

**Multiplicity** 1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Description** The type of the Com callback

**Type** EcucEnumerationParamDef

<span id="page-221-0"></span>**10.3 Configuration Rules**

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

• shortName of a [ComSignal](#page-186-2)

• shortName of a [ComIPdu](#page-170-1)

• shortName of a [ComSignalGroup](#page-191-2)

• shortName of a [ComGroupSignal](#page-194-1)

• shortName of a [ComIPduGroup](#page-182-1)

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

• Com\_<shortName of a [ComSignal](#page-186-2)>

• Com\_<shortName of a [ComIPdu](#page-170-1)>

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

• shortName of a [ComSignal](#page-186-2)

• shortName of a [ComIPdu](#page-170-1)

• shortName of a [ComSignalGroup](#page-191-2)

• shortName of a [ComGroupSignal](#page-194-1)

• Com\_<shortName of a [ComSignalGroup](#page-191-2)>

• Com\_<shortName of a [ComGroupSignal](#page-194-1)>

• Com\_<shortName of a [ComIPduGroup](#page-182-1)>

dIt is illegal for any two of the following parameters to have the same value:

dIt is illegal for any of the [ComUserCallbackName](#page-219-2) parameters in all [ComUserCall-](#page-219-1)

dIt is illegal for any of the following parameters not to be formulated according to C's

222 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[back](#page-219-1) containers to have the same value as any of the following five parameters

<span id="page-221-1"></span>**10.3.1 General Rules**

<span id="page-221-2"></span>**[SWS\_Com\_00401]**

<span id="page-221-4"></span>**[SWS\_Com\_00732]**

<span id="page-221-3"></span>**[SWS\_Com\_00402]**

identifier rules:

c

c

• shortName of a [ComIPduGroup](#page-182-1)

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

in case receiving an I-PDU partially.

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

n-bytes sized [ComSignal](#page-186-2) / [ComGroupSignal](#page-194-1).c

*Upstream requirements:* [SRS\\_Com\\_02091,](#page-23-12) [SRS\\_Com\\_02092](#page-23-10)

shall be byte aligned ([ComBitPosition](#page-186-3) is a multiple of 8).c

More than one signal can be packed into an I-PDU as long as the following packing

It is explicitly allowed that a [ComSignal](#page-186-2) / [ComGroupSignal](#page-194-1) may have the size 0, see

A signal of size 0 never overlaps other signals. Therefore, it can be configured to an arbitrary position within the I-PDU. The position of a zero sized signal is only relevant

d[ComSignal](#page-186-2) / [ComGroupSignal](#page-194-1) of [ComSignalType](#page-189-0) UINT8\_N and UINT8\_DYN

dA [ComSignal](#page-186-2) / [ComGroupSignal](#page-194-1) of type uint8[n] shall always be mapped to an

dA [ComSignal](#page-186-2) / [ComGroupSignal](#page-194-1) of type uint8[n] shall be configured to have

223 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

dA dynamic length I-PDU shall contain at most one dynamic length signal.c

d[ComSignal](#page-186-2) / [ComGroupSignal](#page-194-1) are not allowed to overlap each other.c

• [ComUserCallbackName](#page-219-2)

<span id="page-222-0"></span>**10.3.2 Signal Configuration**

rules are fulfilled:

[ComBitSize](#page-186-1).

<span id="page-222-2"></span>**[SWS\_Com\_00105]**

<span id="page-222-3"></span>**[SWS\_Com\_00443]**

<span id="page-222-4"></span>**[SWS\_Com\_00553]**

OPAQUE endianness.c

<span id="page-222-5"></span>**[SWS\_Com\_00754]**

<span id="page-222-1"></span>**[SWS\_Com\_00102]**

c

<span id="page-223-4"></span>**[SWS\_Com\_00755]**

<span id="page-223-5"></span>**[SWS\_Com\_00756]**

<span id="page-223-0"></span>**[SWS\_Com\_00310]**

shall be configured.c

<span id="page-223-1"></span>**[SWS\_Com\_00785]**

[ComSignalType](#page-189-0).c

<span id="page-223-2"></span>**[SWS\_Com\_00790]**

<span id="page-223-3"></span>**[SWS\_Com\_00859]**

ceed 8 bits.

types.c

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

*Upstream requirements:* [SRS\\_Com\\_02079,](#page-22-8) [SRS\\_Com\\_02087](#page-23-1)

[dAction](#page-187-0) shall also be configured for this [ComSignal](#page-186-2).c

for dynamic length signals.c

*Upstream requirements:* [SRS\\_Com\\_02091,](#page-23-12) [SRS\\_Com\\_02093](#page-23-8)

*Upstream requirements:* [SRS\\_Com\\_02091,](#page-23-12) [SRS\\_Com\\_02097](#page-23-13)

*Upstream requirements:* [SRS\\_Com\\_02067,](#page-22-11) [SRS\\_Com\\_02030](#page-20-0)

dThe dynamic length signal shall be placed last in a dynamic length I-PDU.c

dThe [ComSignalLength](#page-189-6) parameter shall be configured to the maximum size / length

dFor I-PDUs with transmission mode DIRECT or MIXED with [ComTxModeNum](#page-203-0)[berOfRepetitions](#page-203-0) greater or equal 1 no update-bit ([ComUpdateBitPosition](#page-189-8))

dThe [ComBitSize](#page-186-1) of a (group) signal shall not extend past the size of its configured

For example, the [ComBitSize](#page-186-1) of a signal with [ComSignalType](#page-189-0) UINT8 shall not ex-

dThe configured string of [ComSignalInitValue](#page-189-2) / [ComSignalDataInvalidValue](#page-189-3) shall be interpreted according to the definitions of [\[17\]](#page-14-18) for the boolean and all numerical

dIn case a [ComSignalDataInvalidValue](#page-189-3) is configured for a [ComSignal](#page-186-2) that is included in a [ComIPdu](#page-170-1) with [ComIPduDirection](#page-172-0) RECEIVE, the [ComDataInvali-](#page-187-0)

224 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-224-0"></span>**10.3.3 Signal Group Configuration**

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

in [\[SWS\\_Com\\_00735\]](#page-83-3)) shall be supported.c

<span id="page-224-1"></span>**10.3.4 Transmission Mode Configuration**

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

<span id="page-224-2"></span>**10.3.5 Signal Gateway Configuration**

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

*Upstream requirements:* [SRS\\_Com\\_02079,](#page-22-8) [SRS\\_Com\\_02087](#page-23-1)

dIt shall not be allowed to configure signal groups for routing with data type differences between receive and transmit signal group. A sub-setting of signal groups (as defined

How the signals of signal groups are placed within an I-PDU is not restricted. It is allowed to define interlaced signal groups, or to place other signals within the holes of

dIn case a [ComSignalDataInvalidValue](#page-196-0) is configured for at least one [Com-](#page-194-1)[GroupSignal](#page-194-1) of a [ComSignalGroup](#page-191-2) that is included in a [ComIPdu](#page-170-1) with [ComIP](#page-172-0)[duDirection](#page-172-0) RECEIVE, the [ComDataInvalidAction](#page-191-1) shall also be configured for

dEvery [ComTxModeTrue](#page-205-2) or [ComTxModeFalse](#page-205-3) that is a potential result of the configured / calculated TMS must be configured. Within the [ComTxIPdu](#page-179-1), at least one of the

containers [ComTxModeTrue](#page-205-2) or [ComTxModeFalse](#page-205-3) has to be included.c

dThe [ComBitSize](#page-186-1) of a received and to be routed [ComSignal](#page-186-2) shall not differ.c

225 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-224-3"></span>**[SWS\_Com\_00365]**

a signal group.

<span id="page-224-6"></span>**[SWS\_Com\_00860]**

this [ComSignalGroup](#page-191-2).c

<span id="page-224-5"></span>**[SWS\_Com\_00465]**

<span id="page-224-4"></span>**[SWS\_Com\_00384]**

<span id="page-225-5"></span>**[SWS\_Com\_00598]**

depends on the use-case.

<span id="page-225-4"></span>**[SWS\_Com\_00535]**

<span id="page-225-3"></span>**[SWS\_Com\_00373]**

<span id="page-225-0"></span>**10.3.6 Filter Configuration**

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

<span id="page-225-1"></span>**10.3.7 Post Build Configuration**

updated when it is not in use.c

configured to a value lesser than [ComFilterPeriod](#page-169-0).c

*Upstream requirements:* [SRS\\_Com\\_02067,](#page-22-11) [SRS\\_GTW\\_06002](#page-24-3)

<span id="page-225-2"></span>**10.3.8 Dynamic Length I-PDU Configuration**

tion container.c

*Upstream requirements:* [SRS\\_GTW\\_06055](#page-24-1)

dA signal or signal group contained in an I-PDU with [ComIPduType](#page-174-0) configured as TP shall not be configured as source or destination within the [ComGwMapping](#page-207-1) configura-

Additionally to reception deadline monitoring of a [ComSignal](#page-186-2), to be routed by the Signal Gateway, it is possible to configure update-bits via [ComUpdateBitPosition](#page-189-8), for the transmit signal. In this case, the receiving node can detect if the sender has really updated the signal or it is just repeated by the Signal Gateway. If this is necessary

dFor the [ComFilterAlgorithm](#page-166-0) ONE\_EVERY\_N, the [ComFilterOffset](#page-168-0) shall be

dThe post-build time configuration part (post-compile and post-link time) can only be

Since the FlexRay Interface only supports even values for the I-PDU length, it is not recommended to configure dynamic length I-PDU to be sent via FrIf. Instead, the FlexRay TP module should be used to transport dynamic length I-PDUs via FlexRay.

226 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-226-0"></span>**10.3.9 Meta Data Configuration**

*Upstream requirements:* [SRS\\_Com\\_02067](#page-22-11)

<span id="page-226-1"></span>**10.3.10 I-PDU Group Configuration**

*Upstream requirements:* [SRS\\_Com\\_00218](#page-20-1)

<span id="page-226-2"></span>**10.3.11 Configuration of Com Users**

Reference) to generically link Com to its users in the model.

and signal group callbacks (compare to chapter [8.4\)](#page-125-0) it provides.

cluding its sub-containers) as part of its configuration.

part of the Com modules configuration values.

dThe number of [ComMetaDataDefaultItem](#page-181-1) containers of a [ComTxIPdu](#page-179-1) shall match

dAll I-PDUs that are contained within one I-PDU group shall have the same [ComIP-](#page-172-0)

Since the nesting of I-PDU groups is only conceptual (see Chapter [7.3.5.1\)](#page-50-1), the above requirements restricts also all nested I-PDU groups to have the same [ComIPduDi-](#page-172-0)

To support Com's most prominent users, the RTE and the SwCluC Com Proxy but also additional users, not known yet, Com uses Uri References (see [\[18\]](#page-15-1), section Uri

To ensure, that a Com user's configuration is compatible to the Com and vice versa, the required parameters and containers are defined by the [ComUserUriDefSet](#page-214-2).

For a Com user this means, that it must have a [ComUserModuleCnf](#page-215-0) container (in-

Each Com user gets registered once with a [ComUserModuleCnfRef](#page-213-2) reference being

The [ComUserModuleCnf](#page-215-0) container holds the configuration of the signals and signal groups, which are produced- and consumed by the Com user as well as the signal-

Those signal and signal group callbacks are generic for each Com user and the signal / signal group for which the notification applies gets differentiated by the Com user

227 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

callback handle Id value defined by the parameter [ComUserCbkHandleId](#page-216-2).

the globally configured number of MetaDataItems of this I-PDU.c

<span id="page-226-4"></span>**[SWS\_Com\_00891]**

<span id="page-226-3"></span>**[SWS\_Com\_00871]**

[duDirection](#page-172-0).c

[rection](#page-172-0).

With this means each user can be notified on a set of signal and signal groups with user specific handle id values. Those handle id values can be directly used to index Com user specific data structures in its implementation when the notification occurs.

Please note that for the RX case the Com module can notify multiple Com users for

The matching between [ComUserSignal](#page-216-1) / [ComUserSignalGroup](#page-218-0) containers and the related [ComSignal](#page-186-2) / [ComSignalGroup](#page-191-2) containers is done indirectly via the matching

[ComUserSystemTemplateSystemSignalRef](#page-217-3) <-> [ComSystemTemplateSystem-](#page-189-10)

[ComUserSystemTemplateSignalGroupRef](#page-218-3) <-> [ComSystemTemplateSignal-](#page-192-5)

This way of configuration avoids circular dependencies between a Com configuration and a Com user configuration. Both sides can independently derive their configurations

Please note that RTE already uses a similar approach based on [ComSystemTem](#page-189-10)[plateSystemSignalRef](#page-189-10) / [ComSystemTemplateSignalGroupRef](#page-192-5) to identify the according [ComSignal](#page-186-2) / [ComSignalGroup](#page-191-2) container for dataElements implementing

A Com user may span over one or multiple ECUC partitions. How this is achieved by the Com user is implementation specific. There are two different architecture patterns, which the Com user can implement. It is Com user dependent, which one is suited

Even if the concept of Com user provides a lot of flexibility to support access by multiple

In general, multiple writers can cause race conditions if the writers are not coordinated. In addition, the required sequence of [Com\\_SendSignal](#page-105-5) (of group signals) and [Com\\_-](#page-110-5) [SendSignalGroup](#page-110-5) calls cause the risk of data inconsistency in case of preemption

Since such a coordination is hardly to achieve in different Software Clusters, the fol-

dSent signals or signal groups shall be owned by a single Software Cluster only and

228 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

consequently either by Com users of RTE, or SwCluC, or one CDD.c

users including their notifications some limitations need to be considered.

the same signal or signal group.

pointing to the identical ISignalToIPduMapping.

via upstream template information.

better to the Com user's requirements.

inter ECU communication.

by multiple writers

lowing restriction apply:

<span id="page-227-0"></span>**[SWS\_Com\_00892] DRAFT**

*Upstream requirements:* [SRS\\_Com\\_02114](#page-23-11)

pair of:

[SignalRef](#page-189-10)

[GroupRef](#page-192-5)

Nevertheless, reading a signal or signal group by several Com Users in the same or

**Figure 10.13: Partition specific Com users and their interaction with partition specific**

In this architecture pattern, the Com user module provides dedicated instances for every configured partition, on which Com API or Callback invocation shall take place. As precondition, the Com must provide multiple main functions, that are bound to the relevant partitions. The Com user's callbacks get called in the context of only one partition. Identification of the current partition context hence can be done with a simple

**Figure 10.14: A partition unspecific Com user and its interaction with partition specific**

In this architecture pattern, the com user is partition unspecific and needs to provide a

229 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

different Software Clusters is possible.

**Com instances**

**Com instances**

<span id="page-228-0"></span>**10.3.11.1 ECUC Partition Specific Com User**

"callback function -> partition" lookup table.

<span id="page-228-1"></span>**10.3.11.2 ECUC Partition Unspecific Com User**

reentrant implementation of its callbacks for different signals and signal groups on different ECUC partitions. The Com user needs to provide one common set of callbacks,

A Com user has one or several SwCluCComBaseSockets [\[8\]](#page-14-9). A Base Socket is required for each partition, in which the Com user either requires access to the Com APIs for [ComSignal](#page-186-2) / [ComSignalGroup](#page-191-2) transmission / reception or provides signal-

A Base Socket binds the Com callbacks- and a set of Com signals / Com signal groups of the Com in the Host Software Cluster to a EcucPartition. This means, that the Com in the Host Software Cluster invokes the callbacks in the context of this EcucPartition

• The Com IPdus that contain the Com signals / Com signal groups of a Base Socket shall be assigned to a Com main function on the same EcucPartition as configured for the Base Socket. Details on the EcucPartition mapping in Com is

• The system shall provide the required ECUC partitions in the Application and the Host Software Cluster. This is a requirement which must be considered during

**–** The Com user is partition unspecifc and provide a common instance, which

**–** The Com user is partition specific and provides dedicated instances for the

For details refer to the chapter 10.3 "Published Information" in [\[5,](#page-14-6) SWS BSW General].

230 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

and provides the Com signals / Com signal groups only in this EcucPartition.

described in [ComIPduMainFunctionRef](#page-175-0), Chapter [7.13](#page-91-0)

• The Com user shall be either of the following variants:

APIs can be called on multiple partitions

configured EcuCPartitions

<span id="page-229-1"></span>**10.4 Published Information**

that gets called in the context of multiple partitions.

This requires the following preconditions to be fulfilled:

<span id="page-229-0"></span>**10.3.11.3 Relation to SwCluC Com Proxy**

and signal group callbacks.

system design

<span id="page-230-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_-

231 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00386

00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_- 00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00433,

<span id="page-230-1"></span>**[SWS\_Com\_NA\_00999]**

This appendix contains use cases with different transmission modes and the necessary configuration for these. Table [B.1](#page-0-0) and Figures [B.1,](#page-231-2) [B.2,](#page-231-3) [B.3](#page-231-4) show the notation of the

tr minimum SW reaction time of COM-Layer due to internal main cycle time

x stands for an arbitrary value/ value range,

a <> b, range a is disjoint from range b. dt minimum delay time: minimum distance between two requests to PDU Router without TMS switch without switching of the TMS (see Chapter [7.3.3.2\)](#page-40-0) from true to false or vice

with TMS switch with switching of the TMS (see Chapter [7.3.3.2\)](#page-40-0) from true to false or vice versa

**Table B.1: Legend for use case diagrams.**

<span id="page-231-2"></span>**Figure B.1: Request from RTE to the COM-Layer**

<span id="page-231-3"></span>**Figure B.2: Request from COM-Layer to PDU Router**

<span id="page-231-4"></span>**Figure B.3: Potential but skipped request from COM-Layer to PDU Router (e.g. because**

Use case 1 shows an I-PDU that is sent out cyclically with a cycle time tc. This I-PDU consists of signals that all have the [ComTransferProperty](#page-189-4) PENDING. It is

232 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

configured that the transmission takes place when the TMS evaluates to true.

**of a new send request by the RTE or delayed due to minimum delay time)**

a...w for specific values / value ranges, defined by the user, with

(from TM 1 to TM 2); one TM is named before the "+" and one behind in the

<span id="page-231-0"></span>**B Appendix**

use case diagrams.

<span id="page-231-1"></span>**B.1 Use Case 1**

**Notation Description** tc, tc1, tc2 cycle times

V Value:

t<sup>d</sup> cycle time of N-Times sent signals

versa

description

(TRIGGERED has no influence)

**Figure B.4: Use case 1, TM periodic (without TMS switch)**

**Table B.2: Relevant I-PDU transmission configuration for use case 1**

Because of the configuration of the parameter [ComFilterAlgorithm](#page-166-0) ALWAYS of the [ComFilter](#page-165-1), there is no need to configure a transmission mode for the case that the

It does not make any difference in the behavior whether the [ComFilterAlgorithm](#page-166-0) parameter of the [ComFilter](#page-165-1) is set for all the signals within the I-PDU to ALWAYS or if the [ComFilter](#page-165-1) is not defined (does not contribute to the evaluation of the TMS).

Use case 2 shows an I-PDU which is sent out three times whenever a value is given by the upper ([Com\\_SendSignal](#page-105-5) or [Com\\_SendSignalGroup](#page-110-5)). The time between two transmissions is td. This I-PDU consists of signals, which all have the [ComTransfer-](#page-189-4)[Property](#page-189-4). It is configured that the transmission takes place when the TMS evaluates

233 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComTransferProperty](#page-189-4) PENDING or TRIGGERED

[ComFilterAlgorithm](#page-166-0) ALWAYS [ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) PERIODIC

[ComMinimumDelayTime](#page-179-0) 0 or omitted

[ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) t<sup>c</sup>

TMS evaluates to false.

<span id="page-232-0"></span>**B.2 Use Case 2**

to true.

**Figure B.5: Use case 2, TM DIRECT (N-Times) here n = 2 (without TMS switch)**

**Table B.3: Relevant I-PDU transmission configuration for use case 2**

If there is a new send request by the RTE before the ongoing repetition cycle is completed, the new repetition cycle is started and the rest of the last one is discarded.

Use case 3 shows an I-PDU which is sent out cyclically with a cycle time tc1 if value v = a (TMS evaluates to true) and with a cycle time tc2 if value v = b (TMS evaluates to false). The I-PDU consists of signals, which all have the [ComTransferProperty](#page-189-4)

<span id="page-233-1"></span>**Figure B.6: Use case 3, TM periodic + periodic (with TMS switch)**

234 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComEnableMDTForCyclicTransmission](#page-153-0) true

<span id="page-233-0"></span>**B.3 Use Case 3**

PENDING.

[ComTransferProperty](#page-189-4) TRIGGERED [ComFilterAlgorithm](#page-166-0) ALWAYS [ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) DIRECT [ComTxModeTrue](#page-205-2) / [ComTxModeNumberOfRepetitions](#page-203-0) 2 [ComTxModeTrue](#page-205-2) / [ComTxModeRepetitionPeriod](#page-203-1) t<sup>d</sup> [ComMinimumDelayTime](#page-179-0) dt

(TRIGGERED has no influence)

value b to false

[ComEnableMDTForCyclicTransmission](#page-153-0) true

[ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) PERIODIC [ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) tc1

true.

used for this use-case:

• NEW\_IS\_WITHIN

<span id="page-234-0"></span>**B.4 Use Case 4**

TRIGGERED.

• NEW\_IS\_OUTSIDE

• MASKED\_NEW\_EQUALS\_X

• MASKED\_NEW\_DIFFERS\_X

• MASKED\_NEW\_DIFFERS\_MASKED\_OLD

[ComTxModeFalse](#page-205-3) / [ComTxModeMode](#page-202-0) PERIODIC [ComTxModeFalse](#page-205-3) / [ComTxModeTimePeriod](#page-204-1) tc2 [ComMinimumDelayTime](#page-179-0) dt

[ComTransferProperty](#page-189-4) PENDING or TRIGGERED

[ComFilterAlgorithm](#page-166-0) any filter mapping value a to true and

**Table B.4: Relevant I-PDU transmission configuration for use case 3**

The TMS switch caused by the new value v = b, starts a new cycle within the next main function and the new value is sent out. Nevertheless, the minimum delay time dt has to be taken into account, since [ComEnableMDTForCyclicTransmission](#page-153-0) is set to

For the parameter [ComFilterAlgorithm](#page-166-0), the following filters defined in [\[3\]](#page-14-4) can be

Use case 4 shows an I-PDU which is sent out cyclically with a cycle time t<sup>c</sup> if value v = a (TMS evaluates to true) and if value v = b (TMS evaluates to false) it is sent out three times whenever the value is given by the RTE. The time between two transmissions is td. The I-PDU consists of signals that all have the [ComTransferProperty](#page-189-4)

235 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

**Figure B.7: Use case 4 scenario a, TM periodic + DIRECT/N-Times, here n = 2 (with TMS**

**Figure B.8: Use case 4 scenario b, TM periodic + DIRECT/N-Times, here n = 2 (with TMS**

[ComFilterAlgorithm](#page-166-0) any filter mapping value a to true and

**Table B.5: Relevant I-PDU transmission configuration for use case 4**

After the switch from [ComTxModeMode](#page-202-0) DIRECT to PERIODIC the cycle is started within the next main function and the new value a is sent out with respect to [Com-](#page-179-0)

236 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

value b to false

[ComEnableMDTForCyclicTransmission](#page-153-0) true

[ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) PERIODIC

[ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) t<sup>c</sup> [ComTxModeFalse](#page-205-3) / [ComTxModeMode](#page-202-0) DIRECT [ComTxModeFalse](#page-205-3) / [ComTxModeNumberOfRepetitions](#page-203-0) 2 [ComTxModeFalse](#page-205-3) / [ComTxModeTimePeriod](#page-204-1) t<sup>d</sup> [ComMinimumDelayTime](#page-179-0) dt

[ComTransferProperty](#page-189-4) TRIGGERED

**switch)**

**switch)**

[MinimumDelayTime](#page-179-0) dt.

Use case 5 shows an I-PDU which is sent out cyclically with a cycle time t<sup>c</sup> and if the value (the same or a new one) is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU

**Figure B.9: Use case 5 scenario a, TM MIXED, here n = 2 (without TMS switch)**

**Figure B.10: Use case 5 scenario b, TM MIXED, here n = 2 (without TMS switch)**

**Table B.6: Relevant I-PDU transmission configuration for use case 5**

If the next transmission caused by the periodic part of the [ComTxModeMode](#page-202-0) MIXED should take place within the timeout dt ([ComMinimumDelayTime](#page-179-0)) after a transmission of the DIRECT (N-Times) part, this sent out is delayed until the minimum delay time is

237 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[ComEnableMDTForCyclicTransmission](#page-153-0) true

[ComTransferProperty](#page-189-4) TRIGGERED [ComFilterAlgorithm](#page-166-0) ALWAYS [ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) MIXED [ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) t<sup>c</sup> [ComTxModeTrue](#page-205-2) / [ComTxModeNumberOfRepetitions](#page-203-0) 2 [ComTxModeTrue](#page-205-2) / [ComTxModeRepetitionPeriod](#page-203-1) t<sup>d</sup> [ComMinimumDelayTime](#page-179-0) dt

consists of signals that all have the [ComTransferProperty](#page-189-4) TRIGGERED.

<span id="page-236-0"></span>**B.5 Use Case 5**

elapsed. However, after that the next period of the periodic part is shortened so that there is only an intermediate phase shift of the periodic part but no continuous one.

Use case 6 shows an I-PDU which is sent out cyclically with a cycle time tc2 if value v = b (TMS evaluates to false). If value v = a (TMS evaluates to true) it is sent out cyclically with a cycle time tc1 and whenever the value v = a is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU consists of signals that all have the [ComTransferProperty](#page-189-4)

**Figure B.11: Use Case 6, TM MIXED, here n= 2 + periodic (with TMS switch)**

[ComFilterAlgorithm](#page-166-0) any filter mapping value a to true and

**Table B.7: Relevant I-PDU transmission configuration for use case 6**

A usage of this in practice is for example the signal of the button that controls the window-lift motor. If the button is not pressed, there is a long cycle time tc1 with this information. If it is pressed this information is distributed with a short cycle time tc2. If the button is released again, starting with the next main function this information is

238 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

distributed three times with t<sup>d</sup> and after that, again the long cycle time is used.

value b to false

[ComEnableMDTForCyclicTransmission](#page-153-0) true

[ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) MIXED [ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) tc1 [ComTxModeTrue](#page-205-2) / [ComTxModeNumberOfRepetitions](#page-203-0) 2 [ComTxModeTrue](#page-205-2) / [ComTxModeRepetitionPeriod](#page-203-1) t<sup>d</sup>

[ComTxModeFalse](#page-205-3) / [ComTxModeMode](#page-202-0) PERIODIC [ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) tc2 [ComMinimumDelayTime](#page-179-0) dt

[ComTransferProperty](#page-189-4) TRIGGERED

<span id="page-237-0"></span>**B.6 Use Case 6**

TRIGGERED.

Use case 7 is similar to use case 5 but with [ComEnableMDTForCyclicTransmis-](#page-153-0)

**Figure B.12: Use case 7 scenario a, TM MIXED, here n = 1 (without TMS switch)**

**Figure B.13: Use case 7 scenario b, TM MIXED, here n = 1 (without TMS switch)**

**Figure B.14: Use case 7 scenario c, TM MIXED, here n = 1 (without TMS switch)**

239 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[sion](#page-153-0) disabled and [ComTxModeNumberOfRepetitions](#page-203-0) set to one.

<span id="page-238-0"></span>**B.7 Use Case 7**

[ComEnableMDTForCyclicTransmission](#page-153-0) false

timespan dt as shown in the scenarios b and c.

[ComTransferProperty](#page-189-4) TRIGGERED [ComFilterAlgorithm](#page-166-0) ALWAYS [ComIPduDirection](#page-172-0) SEND [ComTxModeTrue](#page-205-2) / [ComTxModeMode](#page-202-0) MIXED [ComTxModeTrue](#page-205-2) / [ComTxModeTimePeriod](#page-204-1) t<sup>c</sup> [ComTxModeTrue](#page-205-2) / [ComTxModeNumberOfRepetitions](#page-203-0) 1 [ComTxModeTrue](#page-205-2) / [ComTxModeRepetitionPeriod](#page-203-1) t<sup>d</sup> [ComMinimumDelayTime](#page-179-0) dt

**Table B.8: Relevant I-PDU transmission configuration for use case 7**

In contrary to use case 5, here the minimum delay timer is neither started for the periodic transmissions of the cyclic part nor for the repeated transmissions of the direct part of the MIXED mode. This can result in two consecutive transmissions within the

240 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

<span id="page-240-0"></span>**C Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R24-11**

[\[SWS\\_Com\\_00900\]](#page-94-1) Security events for Com [\[SWS\\_Com\\_00901\]](#page-94-2) Security event reporting

**Number Heading**

**Number Heading**

[\[ECUC\\_Com\\_10043\]](#page-157-3)

[\[SWS\\_Com\\_00903\]](#page-95-1)

[\[SWS\\_Com\\_00304\]](#page-65-0) [\[SWS\\_Com\\_00495\]](#page-42-4)

<span id="page-240-2"></span>**C.1.1 Added Specification Items in R24-11**

UNEXPECTED

UNEXPECTED

<span id="page-240-3"></span>**C.1.2 Changed Specification Items in R24-11**

[\[SWS\\_Com\\_00902\]](#page-95-0) SEV\_COM\_RX\_SIGNAL\_VALUE\_UNEXPECTED

[\[ECUC\\_Com\\_00541\]](#page-151-2) Definition of EcucParamConfContainerDef ComGeneral

[\[SWS\\_Com\\_00670\]](#page-136-3) Definition of optional interfaces requested by module Com

[\[SWS\\_Com\\_91006\]](#page-114-3) Definition of API function Com\_ReceiveDynSignalWithMetaData [\[SWS\\_Com\\_91010\]](#page-117-1) Definition of API function Com\_SendDynSignalWithMetaData

**Table C.2: Changed Specification Items in R24-11**

241 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

[\[SWS\\_Com\\_00609\]](#page-96-4) Definition of imported datatypes of module Com [\[SWS\\_Com\\_00627\]](#page-106-3) Definition of API function Com\_SendDynSignal

[\[SWS\\_Com\\_00690\]](#page-109-1) Definition of API function Com\_ReceiveDynSignal

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-240-1"></span>**C.1 Traceable item history of this document according to AU-**

[\[ECUC\\_Com\\_10041\]](#page-157-4) Definition of EcucParamConfContainerDef ComSecurityEventRefs

[\[ECUC\\_Com\\_10042\]](#page-154-2) Definition of EcucBooleanParamDef ComEnableSecurityEventReporting

**Table C.1: Added Specification Items in R24-11**

Definition of EcucReferenceDef SEV\_COM\_RX\_SIGNAL\_VALUE\_

Security event context data definition: SEV\_COM\_RX\_SIGNAL\_VALUE\_

<span id="page-241-0"></span>**C.1.3 Deleted Specification Items in R24-11**

242 of 242 Document ID 15: AUTOSAR\_CP\_SWS\_COM

none