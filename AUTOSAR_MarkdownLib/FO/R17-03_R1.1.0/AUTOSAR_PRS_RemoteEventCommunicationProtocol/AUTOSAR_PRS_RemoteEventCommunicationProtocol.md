Protocol Specification

• Editorial changes

• Initial release

**Document Title** Remote Event Communication

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 812

**Document Status** Final

**Part of Standard Release** 1.1.0

2017-03-31 1.1.0

2016-11-30 1.0.0

1 of 73

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 73

writing from the publisher.

[1 Introduction and overview](#page-5-0) 6

[1.1 Protocol purpose and objectives](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . 10 [1.2 Applicability of the Protocol](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2.1 Constraints and Assumptions](#page-9-2) . . . . . . . . . . . . . . . . . . 10 [1.2.2 Limitations](#page-9-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.2.2.1 Applicability to car domains](#page-10-0) . . . . . . . . . . . . . . 11 [1.2.2.2 Applicability to emission–related environments \(OBD\)](#page-10-1) 11

[1.3 Dependencies](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.3.1 Dependencies to other protocol layers](#page-10-3) . . . . . . . . . . . . . 11 [1.3.2 Dependencies to other standards and norms](#page-10-4) . . . . . . . . . 11 [1.3.3 Dependencies to the Application Layer](#page-10-5) . . . . . . . . . . . . 11

[2 Use Cases](#page-12-0) 13

[2.1 Status Messages](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.1 UC\\_000: Processing Heartbeat \(Keep–Alive\) Status](#page-13-1) . . . . . 14 [2.1.2 UC\\_001: Processing DTC Status](#page-14-0) . . . . . . . . . . . . . . . 15 [2.1.3 UC\\_002: Processing Monitor Disabled Status](#page-15-0) . . . . . . . . 16 [2.1.4 UC\\_003: Processing IUMPR Fault Detect Status](#page-16-0) . . . . . . . 17 [2.1.5 UC\\_004: Processing DTR Data Status](#page-17-0) . . . . . . . . . . . . 18 [2.1.6 UC\\_005: Processing Vehicle Information Status](#page-18-0) . . . . . . . 19 [2.1.7 UC\\_006: Processing Mode \\$4 Return Value Status](#page-19-0) . . . . . 20 [2.1.8 UC\\_007: Processing Version Numbers Status](#page-20-0) . . . . . . . . 21 [2.2 Management Messages](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.2.1 UC\\_008: Processing Mode \\$4 Notification Management](#page-21-1)

[2.2.2 UC\\_009: Processing Synchronization–All Management](#page-22-0)

[3 Requirements traceability](#page-23-0) 24

[4 Acronyms, abbreviations and definitions](#page-28-0) 29

[5 Protocol Specification](#page-32-0) 33

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

[5.1 Message formats](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [5.1.1 Common Message fields](#page-32-2) . . . . . . . . . . . . . . . . . . . . 33 [5.1.1.1 Message Type \(MSG\\_TYPE\) field format](#page-32-3) . . . . . . 33 [5.1.1.2 Client Identifier \(CLIENT\\_ID\) field format](#page-32-4) . . . . . . . 33 [5.1.1.3 Reserved field format](#page-33-0) . . . . . . . . . . . . . . . . . 34 [5.1.1.4 Message counter field format](#page-33-1) . . . . . . . . . . . . . 34 [5.1.2 Heartbeat Status Message format](#page-33-2) . . . . . . . . . . . . . . . 34 [5.1.3 DTC Status Message format](#page-35-0) . . . . . . . . . . . . . . . . . . 36

[4.1 Acronyms and abbreviations](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.2 Acronyms used in Protocol fields](#page-28-2) . . . . . . . . . . . . . . . . . . . . . 29 [4.3 Terms and Definitions](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[Command](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[Command](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

**Table of Contents**

3 of 73

[TUS\\_X\) field format](#page-36-0) . . . . . . . . . . . . . . . . . . 37

[STATUS\\_X\) field format](#page-38-0) . . . . . . . . . . . . . . . . 39

[STATUS\\_X\) field format](#page-40-0) . . . . . . . . . . . . . . . . 41

[TUS\\_X\) field format](#page-42-0) . . . . . . . . . . . . . . . . . . 43

[5.1.3.1 Diagnostic Status Information \(STATUS\\_1 – STA-](#page-36-0)

[5.1.4 Monitor Disabled Status Message format](#page-37-0) . . . . . . . . . . . 38 [5.1.4.1 Monitor Disabled Status Information \(STATUS\\_1 –](#page-38-0)

[5.1.5 IUMPR Fault Detected Status Message format](#page-39-0) . . . . . . . . 40 [5.1.5.1 Fault Detected Status Information \(STATUS\\_1 –](#page-40-0)

[5.1.6 DTR Data Status Message format](#page-41-0) . . . . . . . . . . . . . . . 42 [5.1.6.1 DTR Data Status Information \(STATUS\\_1 – STA-](#page-42-0)

[5.1.7 Vehicle Information Values Status Message format](#page-43-0) . . . . . . 44 [5.1.7.1 Calibration identifier \(CAL\\_ID\) field format](#page-44-0) . . . . . . 45 [5.1.7.2 Calibration verification number \(CVN\) field format](#page-44-1) . . 45 [5.1.8 Mode \\$4 Return Value Status Message](#page-45-0) . . . . . . . . . . . . 46 [5.1.8.1 Mode \\$4 Return Value \(MODE4\\_RET\) field format](#page-45-1) . 46 [5.1.9 Version Numbers Status Message format](#page-46-0) . . . . . . . . . . . 47 [5.1.9.1 Version Numbers \(VERSION\) field format](#page-47-0) . . . . . . 48 [5.1.10 Mode \\$04 Notification Management Message format](#page-48-0) . . . . 49 [5.1.11 Diagnostic Synchronize–All Management Message format](#page-50-0) . 51 [5.2 Communication matrix](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [5.3 Communication Specification](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [5.3.1 Fire & Forget Communication](#page-53-1) . . . . . . . . . . . . . . . . . . 54 [5.4 Endian Specification](#page-53-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [5.5 Message Fields Handling](#page-53-3) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [5.5.1 Message counter field](#page-53-4) . . . . . . . . . . . . . . . . . . . . . . 54 [5.6 Error Handling](#page-53-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [5.7 Data Types](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [5.7.1 Type Client Identifier \(TYP\\_CLID\)](#page-54-1) . . . . . . . . . . . . . . . 55 [5.7.2 Type Reserved structure \(STRCT\\_RESVD\)](#page-54-2) . . . . . . . . . . 55 [5.7.3 Type Message Counter \(TYP\\_MSGCTR\)](#page-54-3) . . . . . . . . . . . 55 [5.7.4 Type DTC Index Identifier \(TYP\\_DTC\\_INDEX\\_ID\)](#page-54-4) . . . . . . 55 [5.7.5 Type Mode \\$4 Return Value \(TYP\\_MODE4\\_RET\)](#page-54-5) . . . . . . 55 [5.7.6 Diagnostic\\_Status\\_Information \(DSI\) structures](#page-55-0) . . . . . . . 56 [5.7.6.1 Type DTC Status structure \(STRCT\\_DTC\\_STAT\)](#page-55-1) . . 56

[5.7.6.2 Type Monitor Disabled Status structure](#page-56-0)

[5.7.6.3 Type IUMPR Fault Detected Status structure](#page-57-0)

[5.7.6.4 Type DTR Monitoring Data Status structure](#page-58-0)

[5.7.6.6 Type Version Numbers Status structure](#page-60-0)

[5.8 Type Definitions](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [5.8.1 Type Message Type \(TYP\\_MSTP\)](#page-61-1) . . . . . . . . . . . . . . . 62

— AUTOSAR CONFIDENTIAL —

4 of 73

[5.7.6.5 Vehicle Information \(CAL–ID/CVN\) Types](#page-59-0) . . . . . . 60

[\(STRCT\\_MON\\_DIS\\_STAT\)](#page-56-0) . . . . . . . . . . . . . . 57

[\(STRCT\\_FLT\\_DET\\_STAT\)](#page-57-0) . . . . . . . . . . . . . . . 58

[\(STRCT\\_DTR\\_DATA\\_STAT\)](#page-58-0) . . . . . . . . . . . . . . 59

[\(STRCT\\_VERS\\_STAT\)](#page-60-0) . . . . . . . . . . . . . . . . . 61

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

[5.9 Sequence diagrams](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [5.9.1 Process Synchronization Commands after Initialization](#page-62-1) . . . 63 [5.9.1.1 D–OBD Scenario](#page-62-2) . . . . . . . . . . . . . . . . . . . . 63 [5.9.1.2 Thin–Client Scenario](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [5.9.2 Process Mode \\$04 Notification Commands](#page-64-0) . . . . . . . . . . 65

[6 Configuration specification](#page-65-0) 66

[7 Protocol usage and guidelines](#page-70-0) 71

[8 Related documentation](#page-71-0) 72

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

5 of 73

[7.1 How–to and guidance for implementors](#page-70-1) . . . . . . . . . . . . . . . . . . 71 [7.2 Implementation examples for use cases](#page-70-2) . . . . . . . . . . . . . . . . . 71

[8.1 Input documents](#page-71-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.2 Related standards and norms](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . . 73 [8.3 Related specification](#page-72-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 73

[6.1 Status Messages](#page-65-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [6.1.1 Heartbeat Status Message](#page-65-2) . . . . . . . . . . . . . . . . . . . 66 [6.1.2 Diagnostic Status Messages](#page-65-3) . . . . . . . . . . . . . . . . . . 66 [6.1.3 Vehicle Information Values Status Message](#page-66-0) . . . . . . . . . . 67 [6.1.4 Mode \\$4 Return Status Message](#page-66-1) . . . . . . . . . . . . . . . 67 [6.1.5 Version Numbers Status Messages](#page-66-2) . . . . . . . . . . . . . . 67 [6.2 Management Messages](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [6.2.1 Mode \\$4 Notification Management Message](#page-67-1) . . . . . . . . . 68 [6.2.2 Synchronize–All Management Message](#page-67-2) . . . . . . . . . . . . 68 [6.3 Configuration Parameters](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . . . 69 [6.3.1 Heartbeat Interval Time](#page-68-1) . . . . . . . . . . . . . . . . . . . . . 69 [6.3.2 Synchronize–All Message Return Time](#page-68-2) . . . . . . . . . . . . 69 [6.4 Published Information](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

Scan Tool

Gateway

Master or Primary

(OBD-compliant error

Management commands

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

administration) Secondary ECU

Management commands

<span id="page-5-1"></span>**Figure 1.1: Distributed OBD Overview**

The RECM environment, composed of RecM Bus Protocol compatible modules, supports the implementation of a "remote Diagnostic Event Status storage capability" (see

— AUTOSAR CONFIDENTIAL —

Report diagnostic status

(- Determine diagnostic status - Store & forward received status)

Extended Dependent Secondary ECU (- Determine diagnostic status - non-AUTOSAR)

Report diagnostic status

This RecM Bus Protocol specification specifies the format, message sequences and semantics of the AUTOSAR Bus Protocol "Remote Event Communication Manager"

The protocol is employed for the sending and reception of OBD–relevant Diagnostic status information and RecM Bus Protocol management commands over a communication network by a RecM Bus Protocol compatible module. The specified messages are those exchanged between a RecM Bus Protocol compatible module and the un-

The RecM Bus Protocol targets distributed architectures where a standardized method to transmit the status of OBD diagnostics from one ECU to another ECU over a bus system is required because of limitations in the external tool (Scantool) used to extract the diagnostic information from the system (see Figure [1.1](#page-5-1) for a distributed OBD

<span id="page-5-0"></span>**1 Introduction and overview**

derlying communication structure.

system overview).

6 of 73

(RecM).

Figure [1.1\)](#page-5-1). This functionality will allow the transfer of OBD diagnostic information from a local ECU to a remote ECU over a bus and storage of that data into NvRam by the Diagnostic Management module of the remote ECU. This will thus enable the extending of the Diagnostic Monitor interface across ECU boundaries (Inter–ECU communication). The RecM Bus Protocol compatible modules handle the communication part of

There are two main functions implemented by the RecM Bus Protocol compatible modules. The first is the handling of the diagnostic events; i.e. the forwarding of diagnostic event status information and vehicle information generated in a source ECU (normally a dependent secondary) to a destination ECU (normally a primary) which is accessible by an OBD Scantool. This defined as the upstream direction since the direction of data

The second functionality is the remote diagnostic management of the dependent secondary from the destination ECU, i.e. the forwarding of erase and synchronization commands from the primary to the secondaries. This is a separate channel and is defined as the downstream direction since the communication is from the destination

1. The term "RecM Bus Protocol compatible module" refers to a module that is capable of implementing the inter–ECU RecM Bus Protocol compatible commu-

2. The terms "Source" or "Src" refer to the ECU that is the source of the diagnostic

3. The terms "Destination" or "Des" refer to the ECU that is the destination storage location for the diagnostic status information. The diagnostic status is adminis-

The RecM Bus Protocol compatible modules serve either one or two functional roles.

• Source Role - This section contains the sub–modules necessary to transfer local DTC status data to the RecM Destination role section in a remote ECU to which it is attached. This section typically receives the status data from a Diagnostic Management module which, in turn, has received the status from a diagnostic status source. The Source role section of the RecM Bus Protocol compatible module is found in a Secondary ECU which is attached to a Primary ECU (as seen from an OBD architecture point of view). The Source role section of the RecM Bus Protocol compatible module is also found in an Extended Dependent Secondary which is attached to a Secondary ECU (as seen from an OBD architecture point

• Destination Role - This section contains the sub–modules necessary to receive DTC status data from a RecM Source role section in an attached ECU (Sec-

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

— AUTOSAR CONFIDENTIAL —

status information. The diagnostic status is generated in this ECU.

a "remote fault–error manager".

to the event source.

of view).

7 of 73

Notes:

transfer is from event source to destination.

nication specified by this document.

RecM Bus Protocol compatible module sections:

Each role provides distinct functionality:

trated in an OBD–compliant manner in this ECU.

ondary or Extended Dependent Secondary). This section typically forwards the status data to a Diagnostic Management module for management and memory storage. The Destination section of the RecM Bus Protocol compatible module is normally found in a Primary ECU which has one or more attached Secondary ECUs. It is also employed, in addition to a Source section, in a Secondary ECU

which has one or more attached Extended Dependent Secondary ECUs.

Figure [1.2.](#page-8-0)

Extended Dependent

Secondary

8 of 73

Notes:

A RecM Bus Protocol compatible module can have one or both of the above functional sections implemented, depending upon the ECU OBD type: Primary, Secondary or Extended Dependent Secondary. See RecM Bus Protocol Communication Overview,

1. Master ECU: On the level of the RecM Bus Protocol, the Master ECU is consid-

2. In the OBD architecture, the various OBD ECU types are defined as having the OBD–related connection attributes shown in Table [1.1](#page-7-0) below. For the purposes of the RecM Bus Protocol, the type of OBD ECU defines the possible roles that

ered to be equivalent to the Primary ECUs.

an ECU can have, as follows in Table [1.1](#page-7-0) below:

<span id="page-7-0"></span>**ECU Type: Connection Attributes: Roles:**

Secondary Attached to Primary - Source role

Primary (incl. Master) Destination Role only

**Table 1.1: ECU Attributes**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

AUTOSAR FO Release 1.1.0

- Additional Destination role (if an Ext. Dep. Sec. is

attached)

Attached to Secondary Source role only

<span id="page-8-0"></span>**Figure 1.2: RecM Bus Protocol Communication Overview**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

9 of 73

The RecM Bus Protocol is used to communicate diagnostic status and vehicle information from a diagnostic state determination module in a (local source) ECU to a diag-

The RecM bus protocol is also used to communicate RecM bus protocol management commands from a diagnostic administration module in a (remote destination) ECU to

The Recm bus protocol covers both of the two defined RecM environment scenarios: Distributed OBD and Thin–Client. The Distributed OBD scenario covers the interaction between a Primary ECU and its attached Secondary ECUs. The Thin–Client scenario covers the interaction between a Secondary ECU and its attached Dependant Secondary ECUs. The RecM Bus Protocol Communication Overview, Figure [1.2,](#page-8-0) shows a general overview of the communication elements and paths in a system with both

The RecM Bus Protocol specifies the message interface between a RecM Bus Protocol

It is intended to use the RecM Bus Protocol for the communication between the RecM Bus Protocol compatible Source role section in one "source" ECU and the RecM Bus

The RECM Bus Protocol does not specify the underlying communication stack with

The corresponding requirements specification to this document is missing in this re-

The introduction of a corresponding SRS Remote Event Communication is planned for

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Protocol compatible Destination role section in another "destination" ECU.

<span id="page-9-0"></span>**1.1 Protocol purpose and objectives**

scenarios implemented.

<span id="page-9-3"></span>**1.2.2 Limitations**

10 of 73

<span id="page-9-1"></span>**1.2 Applicability of the Protocol**

<span id="page-9-2"></span>**1.2.1 Constraints and Assumptions**

the next Foundation release R1.1.0.

The RECM Bus Protocol is network–independent.

which a RecM Bus Protocol compatible module communicates.

lease even though the specification contains traceability information.

nostic administration module in another (remote destination) ECU.

compatible module and the underlying communication structure.

a diagnostic state determination module in another (local source) ECU.

<span id="page-10-0"></span>**1.2.2.1 Applicability to car domains**

<span id="page-10-3"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-10-5"></span>**1.3.3 Dependencies to the Application Layer**

<span id="page-10-4"></span>**1.3.2 Dependencies to other standards and norms**

<span id="page-10-2"></span>**1.3 Dependencies**

compatible module.

"classic" AUTOSAR environment.

None

N/A

11 of 73

No restrictions. The RecM Bus Protocol can be used for all car domains.

This RecM Bus Protocol is intended to facilitate/support the fulfillment of the the

The Source role of the RecM Bus Protocol compatible module in a Secondary ECU provides the Vehicle Information (CAL–ID & CVN) interface to a CAL–ID & CVN "generator" SWC to use for reporting CAL–ID & CVN values to the RecM Bus Protocol

The diagram, Figure [1.3:](#page-11-0) RecM and Generator SW–C, illustrates this interaction in a

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

emission–related requirements on distributed OBD systems given by legislator.

<span id="page-10-1"></span>**1.2.2.2 Applicability to emission–related environments (OBD)**

<span id="page-11-0"></span>**Figure 1.3: Cal–ID/CVN Generator SW–C and RecM Bus Protocol compatible module**

The Destination role of the RecM Bus Protocol compatible module in a Primary ECU requires a Vehicle Information (CAL–ID & CVN) interface to a CAL–ID & CVN "handler"

The diagram, Figure [1.4:](#page-11-1) RecM and Handler SW–C, illustrates this interaction in a

<span id="page-11-1"></span>**Figure 1.4: RecM Bus Protocol compatible module and Cal–ID/CVN Handler SW–C inter-**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

SWC to use for reporting CAL–ID & CVN values to this "handler" SWC.

**interaction**

**action**

12 of 73

"classic" AUTOSAR environment..

Des: RPCM receives Heartbeat msg from Source ECU

RPCM initiates synchronization

DTC status saved to memory

Mon. Dis. status saved to memory

Flt. Det. status saved to memory

DTR Data status saved to memory

RPCM forwards Veh. Info to SWC

RPCM forwards Clr. DTC ret for processing

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Des: RPCM receives DTR Data msg

Src: RPCM receives Ret msg

Src: RPCM receives Version msg RPCM verifies version

Command RPCM forwards notification for processing

**Table 2.1: RecM Protocol Use Cases**

— AUTOSAR CONFIDENTIAL —

Des: RPCM receives DTC msg

This chapter describes the use cases which can be realized in an environment whereby an ECU implements the RecM Bus Protocol. The Use Cases are described in Ta-

> Heartbeat RecM Protocol Compatible Module (RPCM) (Keep–Alive) sends Heartbeat msg to Destination ECU

<span id="page-12-0"></span>**2 Use Cases**

<span id="page-12-1"></span>**ID: Name: Description:**

UC\_000 Processing Src: Heartbeat timer timeout

UC\_001 Processing Src: DTC status forwarded to RecM–BPCM DTC Status RPCM sends DTC msg

UC\_002 Processing Src: Monitor Disabled report forwarded to RPCM Monitor RPCM sends Mon. Dis. msg Disabled Status Des: RPCM receives Mon. Dis. msg

UC\_003 Processing Src: Fault Detection report forwarded to RPCM IUMPR RPCM sends Flt. Det. msg Fault Detected Status Des: RPCM receives Flt. Det. msg

UC\_004 Processing Src: DTR Data status forwarded to RecM–BPCM DTR Data Status RPCM sends DTR Data msg

UC\_005 Processing Src: SWC forwards Veh. Info to RPCM Vehicle RPCM sends Veh. Info msg Information Status Des: RPCM receives Veh. Info msg

UC\_006 Processing Mode \$4 Des: Mode \$4 ret forwarded to RPCM Return Value Status RPCM sends Ret msg

UC\_007 Processing Des: RPCM sends version after initialization Versions Status RPCM sends Version msg

UC\_008 Processing Mode \$4 Des: Mode \$4 command forwarded to RPCM Notification RPCM sends notification msg Management Src: RPCM receives notification msg

UC\_009 Processing Des: RPCM requires for (re)synchronization Synchronization–All RPCM sends Sync–All msg Management Src: RPCM receives Sync–All msg Command RPCM processes Sync command

ble [2.1.](#page-12-1)

13 of 73

Comm. stack

RecM Bus Protocolcompatible module

Destination Section (in Primary or Secondary (Thin-client scenario))

Status messages are all messages that originate from a RecM Bus Protocol compatible module's Source Section in one ECU and which are sent to the RecM Bus Protocol

**Bus**

B

The "RecM Bus Protocol"-compatible module in the Source Section ECU sends a Heartbeat message over the bus via the communication stack interface when the maximum allowable time interval

The "RecM Bus Protocol"-compatible module on the Destination Section receives the Heartbeat Message from the communication stack and processes it. This includes resetting the message

**Figure 2.1: UseCase 000: Processing Heartbeat (Keep–Alive)**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

compatible module's Destination Section in another ECU.

<span id="page-13-1"></span>**2.1.1 UC\_000: Processing Heartbeat (Keep–Alive) Status**

Source Section (in Secondary or Ext. Dep. Sec.)

> RecM Bus Protocolcompatible module

> > Comm. stack

between sent messages has been exceeded.

A

MSG\_TYP = RECM\_MSG\_STAT\_HTBT

A

B

14 of 73

timeout timer.

<span id="page-13-0"></span>**2.1 Status Messages**

**Bus**

A Diagnostic Monitor sends diagnostis status information to the Diagnostic Management module.

The Diagnostic Management module processes the diagnostic status information and stores the resulting status data. For OBD-relevant DTCs, the Diagnostic Management module informs the

The "RecM Bus Protocol"-compatible module buffers the changed diagnostic information and sends

Diagnostic Status messages are received over the bus from the communication stack interface and decoded by the "RecM Bus Protocol"-compatible module. The source ECU is either a Secondary (D-

The "RecM Bus Protocol"-compatible module sends the received DTC status to the Diagnostic

**Figure 2.2: UseCase 001: Processing DTC Status**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

"RecM Bus Protocol"-compatible module whenever the status data has changed.

it via the communication stack interface over the bus when a trigger condition is met.

OBD scenario) or Extended Dependent Secondary (Thin-client scenario)

Management module which then processes the received status data.

Diag. Mgmt.

<span id="page-14-0"></span>**2.1.2 UC\_001: Processing DTC Status**

Diagnostic Status Report

Confirm status

Transfer relevant DTC Statuses

MSG\_TYP = RECM\_MSG\_STAT\_DTC

RecM Bus Protocolcompatible module

C

Diagnostic monitor

Source Section (in Secondary or Ext. Dep. Sec.) Destination Section (in Primary

Comm. stack

Diagnostic monitor

Diag. Mgmt.

Status Data

B

A

A

B

C

D

E

15 of 73

AUTOSAR FO Release 1.1.0

RecM Bus Protocolcompatible module

Comm. stack

D

From Source Section in Secondary ECU or Extended Dependent Secondary ECU (Thin-client scenario)

E

or Secondary (Thin-client scenario))

Transfer DTC Status

D

or Secondary (Thin-client scenario))

Monitor Disabled Notification

**Bus**

Diag. Mgmt.

<span id="page-15-0"></span>**2.1.3 UC\_002: Processing Monitor Disabled Status**

Monitor Disabled Status Report

A

Monitor Disabled Notification

MSG\_TYP = RECM\_MSG\_STAT\_MON\_DIS

Diag. Mgmt.

Diagnostic monitor

> RecM Bus Protocolcompatible module

> > B

Diagnostic monitor

Source Section (in Secondary or Ext. Dep. Sec.) Destination Section (in Primary

Comm. stack

Monitor interface.

A

B

C

D

16 of 73

The Diagnostic Management module notifies the "RecM Bus Protocol"-compatible module whenever it has received a Monitor Disabled Status report (SetEventDisabled) from a Diagnostic

Monitor Disabled Status messages are received over the bus from the communication stack

Diagnostic Management module which then processes the received Monitor status data.

communication stack interface over the bus when a trigger condition is met.

interface and decoded by the "RecM Bus Protocol"-compatible module.

"RecM Bus Protocol"-compatible module buffers the Monitor Disabled Status and sends it via the

The "RecM Bus Protocol"-compatible module sends the received Monitor Disabled indication to the

**Figure 2.3: UseCase 002: Processing Monitor Disabled Status**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

AUTOSAR FO Release 1.1.0

RecM Bus Protocolcompatible module

Comm. Stack

C

**Bus**

Diagnostic Monitor reports Fault Detection Possible, individual denominator or locked Status to the

The "RecM Bus Protocol"-compatible buffers the changed status information and sends it via the

Fault Detection Possible Status messages are received over the bus from the communication stack

The "RecM Bus Protocol"-compatible module informs the Diagnostic Management module that a monitor reported that a Fault Detected indication (numerator, denominator or locked) has been received. The Diagnostic Management module subsequent increments the numerator or

**Figure 2.4: UseCase 003: Processing IUMPR Fault Detect Status**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

The Diagnostic Management module notifies the "RecM Bus Protocol"-compatible module whenever it has received a Fault Detection report (numerator, denominator or locked) from a

communication stack interface over the bus when a trigger condition is met.

interface and decoded by the "RecM Bus Protocol"-compatible module.

denominator of the respective In–Use–Monitor Performance Ratio.

Diag. Mgmt.

<span id="page-16-0"></span>**2.1.4 UC\_003: Processing IUMPR Fault Detect Status**

RecM Bus Protocolcompatible module

Diagnostic monitor

Source Section (in Secondary or Ext. Dep. Sec.) Destination Section (in Primary

C

report IUMPR Fault Detect report

Comm. stack

Diagnostic monitor

A

Diag. Mgmt. IUMPR Fault Detect status report

B

Diagnostic Management module.

MSG\_TYP = RECM\_MSG\_STAT\_FLT\_DET

Diagnostic Monitor.

A

B

C

D

E

17 of 73

AUTOSAR FO Release 1.1.0

RecM Bus Protocolcompatible module

E

or Secondary (Thin-client scenario))

IUMPR Fault Detect

Comm. stack

D

**Bus**

A Diagnostic Monitor sends "diagnostic test result" data status information to the Diagnostic

The Diagnostic Management module processes the DTR Data status information and stores the resulting status data. For OBD-relevant DTCs, the Diagnostic Management module informs the

The "RecM Bus Protocol"-compatible module buffers the changed DTR Data information and sends

Diagnostic Status messages are received over the bus from the communication stack interface and decoded by the "RecM Bus Protocol"-compatible module. The source ECU is either a Secondary (D-

The "RecM Bus Protocol"-compatible module sends the received DTR Data status to the Diagnostic

**Figure 2.5: UseCase 004: Processing DTR Data Status**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

"RecM Bus Protocol"-compatible module whenever the status data has changed.

OBD scenario) or Extended Dependent Secondary (Thin-client scenario)

Management module which then processes the received status data.

it via the communication stack interface over the bus when a trigger condition is met.

Diag. Mgmt.

<span id="page-17-0"></span>**2.1.5 UC\_004: Processing DTR Data Status**

RecM Bus Protocolcompatible module

C

Diagnostic monitor

Source Section (in Secondary or Ext. Dep. Sec.) Destination Section (in Primary

Comm. stack

Diagnostic monitor

> Diagnostic Test Result (DTR) Data Report

Transfer relevant DTR Data values

MSG\_TYP = RECM\_MSG\_STAT\_DTR\_DATA

Management module.

Diag. Mgmt.

Status Data

B

A

A

B

C

D

E

18 of 73

AUTOSAR FO Release 1.1.0

RecM Bus Protocolcompatible module

Comm. stack

D

From Source Section in Secondary ECU or Extended Dependent Secondary ECU (Thin-client scenario)

E

or Secondary (Thin-client scenario))

Transfer DTR Data Values

Comm. stack

RecM Bus Protocolcompatible module

Vehicle Info "handler" App.

Destination Section (in Primary or Secondary (Thin-client scenario))

<span id="page-18-0"></span>**2.1.6 UC\_005: Processing Vehicle Information Status**

Source Section (in Secondary or Ext. Dep. Sec.)

> RecM Bus Protocolcompatible module

Vehicle Info "generator" App.

Comm. stack

the "RecM Bus Protocol"-compatible module.

B

MSG\_TYP = RECM\_MSG\_STAT\_CALID\_CVN

A

via the communicaion stack interface over the bus.

A

B

C

19 of 73

vehicle information.

**Bus**

C

A CAL–ID/CVN "generator" application in the Source Section ECU sends the Vehicle Information to

The "RecM Bus Protocol"-compatible module stores the CALID/CVN Values in a buffer and sends it

The "RecM Bus Protocol"-compatible module on the Destination Section receives the CALID/CVN Values via the communication stack interface and forwards it to the application that handles the

**Figure 2.6: UseCase 005: Processing Vehicle Information Status**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

D

**Bus**

E

Diag. Mgmt.

After the Diagnostic Management module has processed the Mode \$4 indication, it informs the

The "RecM Bus Protocol"-compatible module sends the Diagnostic Management module return

The "RecM Bus Protocol"-compatible module on the Destination side receives one return code from

The "RecM Bus Protocol"-compatible module combines all received return codes and forwards the

The Diagnostic Management module combines the return value received from the "RecM Bus Protocol"-compatible module with its own internal return value to form a combined return value.

**Figure 2.7: UseCase 006: Processing Mode \$4 Return Value**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-19-0"></span>**2.1.7 UC\_006: Processing Mode \$4 Return Value Status**

RecM Bus Protocolcompatible module

B

Mode \$4 Return value Mode \$4 Return Value

Source Section (in Secondary) Destination Section (in Primary)

Comm. stack

"RecM Bus Protocol"-compatible module of the result via a return value.

code via the communication stack interface over the bus.

combined result to the Diagnostic Management module.

each attached Secondary ECU.

A

MSG\_TYP = RECM\_MSG\_STAT\_MODE4\_RET

Diag. Mgmt.

A

B

C

D

E

20 of 73

AUTOSAR FO Release 1.1.0

RecM Bus Protocolcompatible module

Comm. stack

C

Destination Section (in Primary or Secondary (Thin-client scenario))

Comm. stack

RecM Bus Protocolcompatible module <sup>C</sup>

<span id="page-20-0"></span>**2.1.8 UC\_007: Processing Version Numbers Status**

Source Section (in Secondary or Ext. Dep Sec.)

> RecM Bus Protocolcompatible module

> > Comm. stack

A

MSG\_TYP = RECM\_MSG\_STAT\_LIST\_VER

A

B

C

21 of 73

list.

then be ignored.

**Bus**

B

The "RecM Bus Protocol"-compatible module in the Source Section ECU sends the Master List Version via the communication stack interface over the bus after initialization is completed.

The "RecM Bus Protocol"-compatible module on the Destination Section receives the Master Lists Version via the communication stack interface and compares this version number with its internal

If the version is incompatible, an error is generated. All communication from the sender ECU will

**Figure 2.8: UseCase 007: Processing Version Numbers**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Management messages are all messages that originate in the RecM Bus Protocol compatible module's Destination Section in one ECU and which are sent to the RecM

**Bus**

The Diagnostic Management module forwards the OBD Mode \$4 command received from the

Mode \$4 indication Mode \$4 indication

Source Section (in Secondary) Destination Section (in Primary)

The "RecM Bus Protocol"-compatible moduel sends the Mode \$4 Received Notification to all

The "RecM Bus Protocol"-compatible module in the Secondary receives the Mode \$4 Received Notification via the communication stack interface and informs the Diagnostic Management

**Figure 2.9: UseCase 008: Processing Mode \$4 Notification Management Command**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

attached Secondary ECUs via the communication stack iterface over the bus.

Diag. Mgmt.

MSG\_TYP = RECM\_MSG\_MGMT\_MODE4\_NOT

A

<span id="page-21-1"></span>**2.2.1 UC\_008: Processing Mode \$4 Notification Management Command**

Bus Protocol compatible module's Source Section in another ECU.

Comm. stack

RecM Bus Protocolcompatible module

C

D

Diag. Mgmt.

Scantool to the "RecM Bus Protocol"-compatible module.

The Diagnostic Management module clears all OBD-relevant DTCs. D

A

B

C

22 of 73

module.

<span id="page-21-0"></span>**2.2 Management Messages**

AUTOSAR FO Release 1.1.0

RecM Bus Protocolcompatible module

Comm. stack

B

Diag. Mgmt.

A

DTC Setting status

**Bus**

<span id="page-22-0"></span>**2.2.2 UC\_009: Processing Synchronization–All Management Command**

Source Section (in Secondary or Ext. Dep. Sec.) Destination Section (in Primary

Whenever the Destination Section Diagnostic Management module informs the "RecM Bus Protocol"-compatible module that the current "DTC Setting" is set to START, a Synchronization 'all' message is sent to all attached Secondary ECUs. In addition, when the "RecM Bus Protocol" compatible module detects a communication error (such as a message not received timeout) associated with a particular Secondary, a Synch. 'all' message is sent to that Secondary ECU.

The "RecM Bus Protocol"-compatible Source Section module receives the Sync message from the bus via the communicatio stack interface. The "RecM Bus Protocol"-compatible module sends all stored current diagnostic statuses (DTC, Monitor Disabled & IUMPR Fault Detected statuses) to the

The "RecM Bus Protocol"-compatible Source Section module notifies the Diagnostic Management

The "RecM Bus Protocol"-compatible Source Section module starts sending the required status

**Figure 2.10: UseCase 009: Processing Synchronization–All Management Command**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

The Destination Section "RecM Bus Protocol"-compatible module sends a Synch-All synchronization message via the communication stack interface over the bus to the Source Section "RecM Bus

Destination Section and/or notifies the Dem to send all current statuses.

module to start transferring the latest status information.

messages after receiving the updated status data.

RecM Bus Protocolcompatible module

Comm. stack

C

Start sending statuses

Protocol"-compatible module.

A

Diag. Mgmt.

D

C

D

E

23 of 73

B

AUTOSAR FO Release 1.1.0

Comm. stack

RecM Bus Protocolcompatible module

MSG\_TYP = RECM\_MSG\_MGMT\_SYNC\_ ALL

B

or Secondary (Thin-client scenario))

[\[PRS\\_RECM\\_00002\]](#page-32-6) [\[PRS\\_RECM\\_00003\]](#page-32-7) [\[PRS\\_RECM\\_00004\]](#page-33-3) [\[PRS\\_RECM\\_00005\]](#page-33-4) [\[PRS\\_RECM\\_00006\]](#page-33-5) [\[PRS\\_RECM\\_00015\]](#page-33-6) [\[PRS\\_RECM\\_00016\]](#page-34-0) [\[PRS\\_RECM\\_00018\]](#page-35-1) [\[PRS\\_RECM\\_00019\]](#page-35-2) [\[PRS\\_RECM\\_00020\]](#page-36-1) [\[PRS\\_RECM\\_00022\]](#page-37-1) [\[PRS\\_RECM\\_00023\]](#page-38-1) [\[PRS\\_RECM\\_00024\]](#page-38-2) [\[PRS\\_RECM\\_00026\]](#page-39-1) [\[PRS\\_RECM\\_00027\]](#page-40-1) [\[PRS\\_RECM\\_00028\]](#page-40-2) [\[PRS\\_RECM\\_00030\]](#page-43-1) [\[PRS\\_RECM\\_00031\]](#page-44-2) [\[PRS\\_RECM\\_00035\]](#page-45-2) [\[PRS\\_RECM\\_00036\]](#page-45-3) [\[PRS\\_RECM\\_00039\]](#page-47-1) [\[PRS\\_RECM\\_00040\]](#page-47-2) [\[PRS\\_RECM\\_00043\]](#page-49-0) [\[PRS\\_RECM\\_00044\]](#page-49-1) [\[PRS\\_RECM\\_00045\]](#page-49-2) [\[PRS\\_RECM\\_00047\]](#page-50-1) [\[PRS\\_RECM\\_00048\]](#page-50-2) [\[PRS\\_RECM\\_00049\]](#page-50-3) [\[PRS\\_RECM\\_00051\]](#page-53-6) [\[PRS\\_RECM\\_00052\]](#page-44-3) [\[PRS\\_RECM\\_00053\]](#page-44-4) [\[PRS\\_RECM\\_00058\]](#page-54-6) [\[PRS\\_RECM\\_00059\]](#page-54-7) [\[PRS\\_RECM\\_00060\]](#page-54-8) [\[PRS\\_RECM\\_00063\]](#page-55-2) [\[PRS\\_RECM\\_00065\]](#page-57-1) [\[PRS\\_RECM\\_00067\]](#page-57-2) [\[PRS\\_RECM\\_00068\]](#page-59-1) [\[PRS\\_RECM\\_00069\]](#page-60-1) [\[PRS\\_RECM\\_00070\]](#page-60-2) [\[PRS\\_RECM\\_00071\]](#page-60-3) [\[PRS\\_RECM\\_00072\]](#page-60-4) [\[PRS\\_RECM\\_00073\]](#page-60-5) [\[PRS\\_RECM\\_00075\]](#page-61-2) [\[PRS\\_RECM\\_00076\]](#page-60-6) [\[PRS\\_RECM\\_00078\]](#page-56-1) [\[PRS\\_RECM\\_00080\]](#page-53-7)

The following table references the SRS requirements which are fulfilled by this docu-

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-23-0"></span>**3 Requirements traceability**

**Requirement Description Satisfied by**

<span id="page-23-1"></span>**[SRS\_RECM\_00001]** No description [\[PRS\\_RECM\\_00001\]](#page-32-5)

ment.

24 of 73

[\[PRS\\_RECM\\_00084\]](#page-58-1) [\[PRS\\_RECM\\_00085\]](#page-58-2) [\[PRS\\_RECM\\_00086\]](#page-58-3) [\[PRS\\_RECM\\_00087\]](#page-58-4) [\[PRS\\_RECM\\_00088\]](#page-58-5) [\[PRS\\_RECM\\_00089\]](#page-59-2) [\[PRS\\_RECM\\_00090\]](#page-59-3) [\[PRS\\_RECM\\_00091\]](#page-59-4) [\[PRS\\_RECM\\_00092\]](#page-59-5) [\[PRS\\_RECM\\_00094\]](#page-41-1) [\[PRS\\_RECM\\_00095\]](#page-42-1) [\[PRS\\_RECM\\_00096\]](#page-42-2) [\[PRS\\_RECM\\_00098\]](#page-60-7) [\[PRS\\_RECM\\_00099\]](#page-61-3) [\[PRS\\_RECM\\_00100\]](#page-61-4) [\[PRS\\_RECM\\_00101\]](#page-56-2) [\[PRS\\_RECM\\_00102\]](#page-57-3) [\[PRS\\_RECM\\_00103\]](#page-57-4) [\[PRS\\_RECM\\_00104\]](#page-58-6) [\[PRS\\_RECM\\_00105\]](#page-56-3)

[\[PRS\\_RECM\\_00079\]](#page-68-4) [\[PRS\\_RECM\\_00080\]](#page-53-7)

[\[PRS\\_RECM\\_00002\]](#page-32-6) [\[PRS\\_RECM\\_00003\]](#page-32-7) [\[PRS\\_RECM\\_00004\]](#page-33-3) [\[PRS\\_RECM\\_00005\]](#page-33-4) [\[PRS\\_RECM\\_00006\]](#page-33-5) [\[PRS\\_RECM\\_00009\]](#page-33-7) [\[PRS\\_RECM\\_00010\]](#page-33-8) [\[PRS\\_RECM\\_00011\]](#page-53-8) [\[PRS\\_RECM\\_00012\]](#page-53-9) [\[PRS\\_RECM\\_00013\]](#page-53-10) [\[PRS\\_RECM\\_00014\]](#page-33-9) [\[PRS\\_RECM\\_00017\]](#page-35-3) [\[PRS\\_RECM\\_00021\]](#page-37-2) [\[PRS\\_RECM\\_00025\]](#page-39-2) [\[PRS\\_RECM\\_00029\]](#page-43-2) [\[PRS\\_RECM\\_00032\]](#page-44-5) [\[PRS\\_RECM\\_00034\]](#page-45-4) [\[PRS\\_RECM\\_00037\]](#page-45-5) [\[PRS\\_RECM\\_00038\]](#page-46-1) [\[PRS\\_RECM\\_00041\]](#page-47-3) [\[PRS\\_RECM\\_00042\]](#page-48-1) [\[PRS\\_RECM\\_00046\]](#page-50-4) [\[PRS\\_RECM\\_00051\]](#page-53-6)

<span id="page-24-1"></span>**[SRS\_RECM\_00004]** No description [\[PRS\\_RECM\\_00050\]](#page-68-3)

<span id="page-24-2"></span><span id="page-24-0"></span>**[SRS\_RECM\_00007]** No description [\[PRS\\_RECM\\_00060\]](#page-54-8) **[SRS\_RECM\_00008]** No description [\[PRS\\_RECM\\_00001\]](#page-32-5)

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

25 of 73

[\[PRS\\_RECM\\_00056\]](#page-54-9) [\[PRS\\_RECM\\_00057\]](#page-54-10) [\[PRS\\_RECM\\_00061\]](#page-54-11) [\[PRS\\_RECM\\_00062\]](#page-54-12) [\[PRS\\_RECM\\_00066\]](#page-57-5) [\[PRS\\_RECM\\_00074\]](#page-61-5) [\[PRS\\_RECM\\_00077\]](#page-56-4) [\[PRS\\_RECM\\_00081\]](#page-51-0) [\[PRS\\_RECM\\_00082\]](#page-51-1) [\[PRS\\_RECM\\_00083\]](#page-52-1) [\[PRS\\_RECM\\_00093\]](#page-41-2)

[\[PRS\\_RECM\\_00018\]](#page-35-1) [\[PRS\\_RECM\\_00019\]](#page-35-2) [\[PRS\\_RECM\\_00020\]](#page-36-1)

[\[PRS\\_RECM\\_00079\]](#page-68-4)

[\[PRS\\_RECM\\_00047\]](#page-50-1) [\[PRS\\_RECM\\_00048\]](#page-50-2) [\[PRS\\_RECM\\_00049\]](#page-50-3)

[\[PRS\\_RECM\\_00018\]](#page-35-1) [\[PRS\\_RECM\\_00019\]](#page-35-2) [\[PRS\\_RECM\\_00020\]](#page-36-1)

[\[PRS\\_RECM\\_00010\]](#page-33-8) [\[PRS\\_RECM\\_00011\]](#page-53-8) [\[PRS\\_RECM\\_00012\]](#page-53-9) [\[PRS\\_RECM\\_00013\]](#page-53-10) [\[PRS\\_RECM\\_00020\]](#page-36-1) [\[PRS\\_RECM\\_00042\]](#page-48-1) [\[PRS\\_RECM\\_00046\]](#page-50-4) [\[PRS\\_RECM\\_00047\]](#page-50-1) [\[PRS\\_RECM\\_00048\]](#page-50-2) [\[PRS\\_RECM\\_00056\]](#page-54-9) [\[PRS\\_RECM\\_00057\]](#page-54-10) [\[PRS\\_RECM\\_00061\]](#page-54-11) [\[PRS\\_RECM\\_00062\]](#page-54-12) [\[PRS\\_RECM\\_00066\]](#page-57-5) [\[PRS\\_RECM\\_00074\]](#page-61-5) [\[PRS\\_RECM\\_00077\]](#page-56-4) [\[PRS\\_RECM\\_00081\]](#page-51-0) [\[PRS\\_RECM\\_00082\]](#page-51-1) [\[PRS\\_RECM\\_00083\]](#page-52-1)

[\[PRS\\_RECM\\_00083\]](#page-52-1)

[\[PRS\\_RECM\\_00015\]](#page-33-6) [\[PRS\\_RECM\\_00016\]](#page-34-0) [\[PRS\\_RECM\\_00050\]](#page-68-3)

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-25-2"></span>**[SRS\_RECM\_00012]** No description [\[PRS\\_RECM\\_00017\]](#page-35-3)

<span id="page-25-6"></span>**[SRS\_RECM\_00013]** No description [\[PRS\\_RECM\\_00050\]](#page-68-3)

<span id="page-25-4"></span>**[SRS\_RECM\_00019]** No description [\[PRS\\_RECM\\_00046\]](#page-50-4)

<span id="page-25-3"></span>**[SRS\_RECM\_00023]** No description [\[PRS\\_RECM\\_00017\]](#page-35-3)

<span id="page-25-0"></span>**[SRS\_RECM\_00026]** No description [\[PRS\\_RECM\\_00009\]](#page-33-7)

<span id="page-25-5"></span>**[SRS\_RECM\_00027]** No description [\[PRS\\_RECM\\_00081\]](#page-51-0)

<span id="page-25-1"></span>**[SRS\_RECM\_00031]** No description [\[PRS\\_RECM\\_00014\]](#page-33-9)

— AUTOSAR CONFIDENTIAL —

26 of 73

[\[PRS\\_RECM\\_00022\]](#page-37-1) [\[PRS\\_RECM\\_00026\]](#page-39-1) [\[PRS\\_RECM\\_00030\]](#page-43-1) [\[PRS\\_RECM\\_00035\]](#page-45-2) [\[PRS\\_RECM\\_00039\]](#page-47-1) [\[PRS\\_RECM\\_00044\]](#page-49-1) [\[PRS\\_RECM\\_00048\]](#page-50-2) [\[PRS\\_RECM\\_00053\]](#page-44-4) [\[PRS\\_RECM\\_00094\]](#page-41-1)

[\[PRS\\_RECM\\_00022\]](#page-37-1) [\[PRS\\_RECM\\_00026\]](#page-39-1) [\[PRS\\_RECM\\_00030\]](#page-43-1) [\[PRS\\_RECM\\_00035\]](#page-45-2) [\[PRS\\_RECM\\_00039\]](#page-47-1) [\[PRS\\_RECM\\_00044\]](#page-49-1) [\[PRS\\_RECM\\_00048\]](#page-50-2) [\[PRS\\_RECM\\_00053\]](#page-44-4) [\[PRS\\_RECM\\_00094\]](#page-41-1)

[\[PRS\\_RECM\\_00015\]](#page-33-6) [\[PRS\\_RECM\\_00016\]](#page-34-0) [\[PRS\\_RECM\\_00050\]](#page-68-3) [\[PRS\\_RECM\\_00082\]](#page-51-1)

[\[PRS\\_RECM\\_00024\]](#page-38-2) [\[PRS\\_RECM\\_00028\]](#page-40-2) [\[PRS\\_RECM\\_00041\]](#page-47-3) [\[PRS\\_RECM\\_00053\]](#page-44-4) [\[PRS\\_RECM\\_00096\]](#page-42-2)

[\[PRS\\_RECM\\_00043\]](#page-49-0) [\[PRS\\_RECM\\_00044\]](#page-49-1) [\[PRS\\_RECM\\_00045\]](#page-49-2)

[\[PRS\\_RECM\\_00012\]](#page-53-9) [\[PRS\\_RECM\\_00014\]](#page-33-9)

[\[PRS\\_RECM\\_00013\]](#page-53-10)

[\[PRS\\_RECM\\_00024\]](#page-38-2) [\[PRS\\_RECM\\_00028\]](#page-40-2) [\[PRS\\_RECM\\_00032\]](#page-44-5) [\[PRS\\_RECM\\_00037\]](#page-45-5) [\[PRS\\_RECM\\_00041\]](#page-47-3) [\[PRS\\_RECM\\_00096\]](#page-42-2)

[\[PRS\\_RECM\\_00049\]](#page-50-3)

[\[PRS\\_RECM\\_00044\]](#page-49-1) [\[PRS\\_RECM\\_00047\]](#page-50-1)

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-26-3"></span>**[SRS\_RECM\_00036]** No description [\[PRS\\_RECM\\_00018\]](#page-35-1)

<span id="page-26-4"></span>**[SRS\_RECM\_00037]** No description [\[PRS\\_RECM\\_00018\]](#page-35-1)

<span id="page-26-2"></span>**[SRS\_RECM\_00038]** No description [\[PRS\\_RECM\\_00014\]](#page-33-9)

<span id="page-26-5"></span>**[SRS\_RECM\_00039]** No description [\[PRS\\_RECM\\_00020\]](#page-36-1)

<span id="page-26-7"></span>**[SRS\_RECM\_00044]** No description [\[PRS\\_RECM\\_00042\]](#page-48-1)

<span id="page-26-0"></span>**[SRS\_RECM\_00045]** No description [\[PRS\\_RECM\\_00009\]](#page-33-7)

<span id="page-26-11"></span><span id="page-26-1"></span>**[SRS\_RECM\_00046]** No description [\[PRS\\_RECM\\_00010\]](#page-33-8) **[SRS\_RECM\_00047]** No description [\[PRS\\_RECM\\_00011\]](#page-53-8)

<span id="page-26-9"></span><span id="page-26-6"></span>**[SRS\_RECM\_00049]** No description [\[PRS\\_RECM\\_00046\]](#page-50-4) **[SRS\_RECM\_00050]** No description [\[PRS\\_RECM\\_00020\]](#page-36-1)

<span id="page-26-10"></span>**[SRS\_RECM\_00051]** No description [\[PRS\\_RECM\\_00048\]](#page-50-2)

<span id="page-26-8"></span>**[SRS\_RECM\_00052]** No description [\[PRS\\_RECM\\_00043\]](#page-49-0)

— AUTOSAR CONFIDENTIAL —

27 of 73

[\[PRS\\_RECM\\_00035\]](#page-45-2) [\[PRS\\_RECM\\_00036\]](#page-45-3) [\[PRS\\_RECM\\_00037\]](#page-45-5)

[\[PRS\\_RECM\\_00022\]](#page-37-1) [\[PRS\\_RECM\\_00023\]](#page-38-1) [\[PRS\\_RECM\\_00024\]](#page-38-2)

[\[PRS\\_RECM\\_00026\]](#page-39-1) [\[PRS\\_RECM\\_00027\]](#page-40-1) [\[PRS\\_RECM\\_00028\]](#page-40-2)

[\[PRS\\_RECM\\_00030\]](#page-43-1) [\[PRS\\_RECM\\_00031\]](#page-44-2) [\[PRS\\_RECM\\_00032\]](#page-44-5) [\[PRS\\_RECM\\_00038\]](#page-46-1) [\[PRS\\_RECM\\_00039\]](#page-47-1) [\[PRS\\_RECM\\_00040\]](#page-47-2) [\[PRS\\_RECM\\_00041\]](#page-47-3) [\[PRS\\_RECM\\_00052\]](#page-44-3) [\[PRS\\_RECM\\_00053\]](#page-44-4)

[\[PRS\\_RECM\\_00094\]](#page-41-1) [\[PRS\\_RECM\\_00095\]](#page-42-1) [\[PRS\\_RECM\\_00096\]](#page-42-2)

<span id="page-27-4"></span>**[SRS\_RECM\_00065]** No description [\[PRS\\_RECM\\_00034\]](#page-45-4)

<span id="page-27-6"></span><span id="page-27-5"></span><span id="page-27-0"></span>**[SRS\_RECM\_00067]** No description [\[PRS\\_RECM\\_00050\]](#page-68-3) **[SRS\_RECM\_00068]** No description [\[PRS\\_RECM\\_00011\]](#page-53-8) **[SRS\_RECM\_00074]** No description [\[PRS\\_RECM\\_00021\]](#page-37-2)

<span id="page-27-1"></span>**[SRS\_RECM\_00075]** No description [\[PRS\\_RECM\\_00025\]](#page-39-2)

<span id="page-27-3"></span>**[SRS\_RECM\_00076]** No description [\[PRS\\_RECM\\_00029\]](#page-43-2)

<span id="page-27-2"></span>**[SRS\_RECM\_00079]** No description [\[PRS\\_RECM\\_00093\]](#page-41-2)

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

28 of 73

<span id="page-28-0"></span>**4 Acronyms, abbreviations and definitions**

the [\[1,](#page-71-2) AUTOSAR glossary].

<span id="page-28-1"></span>**4.1 Acronyms and abbreviations**

**Abbreviation Description** BSW Basic Software CAL-ID Calibration ID

Sec Secondary ECU

DTC ID [DTC](#page-28-3) identifier

I–PDU–ID [PDU](#page-28-4) Identifier

HW Hardware

msg message

<span id="page-28-6"></span><span id="page-28-5"></span>CAN Controller Area Network CVN Calibration Verification Number Dem Diagnostic Event Manager

<span id="page-28-3"></span>DTC Diagnostic Trouble Code

DTR Diagnostic Test Result ECU Electronic Control Unit

ID Identification/Identifier

LIN Local Interconnect Network

NRC Negative Response Code

OSI Open Systems Interconnection

RecM Remote Event Communication Manager

Module

RAM Random Access Memory

RTE Runtime Environment

SW-C Software Component TP Transport Protocol

<span id="page-28-2"></span>**4.2 Acronyms used in Protocol fields**

SW Software

29 of 73

NVRAM Non volatile RAM OBD On–Board–Diagnostics

OS Operating System

<span id="page-28-4"></span>PDU Protocol Data Unit

I–PDU Interaction Layer Protocol Data Unit

ISO International Standardization Organization

IUMPR In Use Monitoring Performance Ratio (OBD Term)

MIL Malfunction Indicator Light (SAE J1979) or Lamp (SAE J1939)

OEM Original Equipment Manufacturer (Automotive Manufacturer)

RecM Remote Event Communication Manager – Protocol Compatible

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

PID Parameter Identification (SAE J1587 or SAE J1979)

There are acronyms and abbreviations relevant to this document that are included in

**Protocol Field Acronyms Description**

CALID\_CVN\_STAT Calid/CVN Status structure type [CAL-ID](#page-28-5) Calibration Identifier field CLIENT\_ID Client ECU identifier field COMMAND Synchronization command field [CVN](#page-28-6) Calibration Verification Number field

DTC\_CLR\_RET Clear–DTC return value field DTC\_STAT DTC Status structure type

DTR\_DATA\_STAT DTR Data Values structure type

FORMAT Status Field format field INDEX\_ Index identifier field

MSG\_CNT Message counter field MSG\_TYPE Message type field RESERVED Reserved field STATUS\_ Status field

<span id="page-29-0"></span>**4.3 Terms and Definitions**

Diagnostic Monitor

Diagnostic Index Identifier

Diagnostic trouble code

<span id="page-29-1"></span>Dependent Secondary ECU

Denominator

Destination

30 of 73

Destination Section

Diagnostic Management module

**Term Description**

FLT\_DET\_STAT IUMPR Fault Detect Status structure type

MON\_DIS\_STAT Monitor Disabled Status structure type

Calibration ID (Cal–Id) Vehicle–specific Calibration Identifier: returned during a

Calibration Verification Number (CVN) Vehicle–specific Calibration Verification Number: returned

Diagnostic Monitor Interface A diagnostic monitor interface is the interface between a diag-

Protocol"–compatible module.

codes' to the RecM module.

— AUTOSAR CONFIDENTIAL —

or a Primary ECU.

function" can be used.

Service \$09 – Request Vehicle Information request.

nostic monitor and a Diagnostic Management module.

during a Service \$09 – Request Vehicle Information request.

A diagnostic monitor is a routine entity determining the proper functionality of a component. Alternatively the term "diagnostic

An identifier value used to identify a particular OBD DTC in a status or management message. The Diagnostic Index Identifier value used for a DTC is obtained from the respective Master List.

A module capable of managing diagnostic information received from a Diagnostic Monitor and interacting with a "RecM Bus

A 'Diagnostic trouble code' defines a unique identifier (shown to the diagnostic tester) mapped to a 'Diagnostic event' of the Dem module. The Dem provides the status of 'Diagnostic trouble

The denominator of a specific monitor m (Denominator) is a counter indicating the number of vehicle driving events, taking

Dependent / Secondary ECUs and Dependent / Secondary (or dep. / sec. or Secondary) ECUs are always related to a Master

The Destination refers to the ECU that is the destination storage location for the diagnostic status information. The diagnostic status is administrated in an OBD–compliant manner in this ECU.

The Destination section of a RecM module is the remote section where the statuses are stored. It is located in a Primary ECU (RecMRole parameter of RecmRoleConfig container = Primary)

or a Secondary ECU (RecMRole = SecondaryDualRole).

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

into account conditions specific to that specific monitor.

A dynamic length I–PDU is an I–PDU containing a dynamic length signal. It length varies depending on the length of the included dynamic length signal. Dynamic length I–PDUs will be

Extended Dependent Secondary ECUs (or Ext. Dep. Sec.) ECUs are always related to a Dependent Secondary ECU.

The general denominator is a counter indicating the number of times a vehicle has been operated, taking into account general

Interaction Layer Protocol Data Unit. An I–PDU carries signals. An I–PDU consists of data (buffer), length and I–PDU ID. The PDU router will mainly route I–PDUs (exception is routing–on–

Modules below the PDU Router. This layer may include CAN, LIN, FlexRay, Ethernet communication interface modules and the respective TP modules. Modules used are configured in the con-

As a primary ECU a Master ECU stores "it's own" and "reported errors" of related dep. / sec ECUs in it's [event memory](#page-30-0). Beside this a Master has to fulfill special Master tasks as MIL Master or

A double–entry list with each entry containing an UDS DTC value and its corresponding universal Diagnostic Index Identifier value. Universal in this case meaning that the DTC value represented

A double–entry list with each entry containing an UDS DTC value for an IUMPR–related diagnostic and its corresponding universal Diagnostic Index Identifier value. Universal in this case meaning that the DTC value represented by the Diagnostic Index Identifier

A double–entry list with each entry containing an UDS DTC value for a Monitor Disabled related diagnostic and its corresponding universal Diagnostic Index Identifier value. Universal in this case meaning that the DTC value represented by the Diagnostic Index

*message* is replaced by *signal* but with the same meaning.

nation) which is incremented after each message is sent.

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

by the Diagnostic Index Identifier is known system–wide.

the OBD system is: IUPRm = Numeratorm / Denominatorm

ule after start–up. This value is used until it is overwritten.

Dynamic Length Signal A dynamic length signal is a signal whose length can vary at run–

<span id="page-30-0"></span>Event memory An event memory (e.g. Primary memory) consists of several event memory entries.

Fire & forget Messages whereby there is no response message after a request

In-Use performance ratio The in-use performance ratio (IUPR) of a specific monitor m of

Init Value I–PDUs and signals are set to the Initial Value by the RECM mod-

Inter–ECU–communication Communication between two or more ECU; for example via a CAN or FlexRay network

is known system–wide.

Identifier is known system–wide. Message OSEK–COM always uses the synonym *message*. In AUTOSAR,

Message counter Counter attached to each status message (from Source to Desti-

Mode \$4 OBD Mode \$4 notification from Scantool indicates that every

— AUTOSAR CONFIDENTIAL —

OBD–relevant DTC should be cleared.

the–fly) It is defined in [\[2,](#page-71-3) OSEK COM].

provision of "general nominator" information.

transmitted via TP.

time.

is sent.

conditions.

figuration.

Dynamic Length I–PDU

General Denominator

Lower Layer Modules (Lo)

ondary ECU

I–PDU

<span id="page-30-1"></span>Master ECU

Master Index List

Master IUMPR List

31 of 73

Master Monitor Disabled List

<span id="page-30-2"></span>Extended Dependent Sec-

The numerator of a specific monitor m (Numeratorm) is a counter indicating the number of times a vehicle has been operated such that all monitoring conditions necessary for that specific monitor

An 'Operating cycle' is the base of the event qualifying and also Dem scheduling (e.g. ignition key off-on cycles, driving cycles,

On-Board Diagnostics, or OBD is a generic term referring to a vehicle's self-diagnostic and reporting capability. OBD systems give the vehicle owner or a repair technician access to state of

• [Extended Dependent Secondary ECU](#page-30-2) (several per

The PDU Router is a module transferring I–PDUs from one module to another module. The PDU Router can be utilized for gate-

The readiness refers to the tested bits TestNotCompletedSince-LastClear (bit 4) and TestNotCompleteThisOperationCycle (bit 6)

A module capable of encoding and sending RecM Bus Protocol messages to a communication stack and/or capable of receiving and decoding RecM Bus Protocol messages from a communica-

tus information. The diagnostic status is generated in this ECU.

which the statuses originate. It is located in a Secondary ECU.

nostic Communication Manager (DCM) and RECM.

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

to detect a malfunction have been encountered.

health information for various vehicle sub-systems.

• [Master ECU](#page-30-1) (one per vehicle)

vehicle)

<span id="page-31-0"></span>Primary ECU A primary ECU stores "it's own" and "reported errors" of related

of the UDS DTC Status Byte.

Scantool An external tool used to obtain the various OBD diagnostic status

Signal A signal in the RECM module's context is equal to a message in OSEK COM, see [\[2,](#page-71-3) OSEK COM] Source Source refers to the ECU that is the source of the diagnostic sta-

Source Section The Source section of a RecM module is the local section in

Upper Layer Modules (Up) Modules above the PDU Router. This layer includes COM, Diag-

— AUTOSAR CONFIDENTIAL —

tion stack.

<span id="page-31-1"></span>Secondary ECU(s) see [Dependent Secondary ECU](#page-29-1)

dep. / sec ECUs in it's [event memory](#page-30-0)

data available in a master or primary ECU

• [Primary ECU](#page-31-0) (several per vehicle) • [Secondary ECU](#page-31-1) (several per vehicle)

way operations and for internal routing purposes.

"In a vehicle there can be 4 different types of OBD ECUs:

etc.)

Numerator

OBD

OBD ECUs

PDU Router

Readiness

32 of 73

compatible module

"RecM Bus Protocol"–

Operating cycle

<span id="page-32-0"></span>**5 Protocol Specification**

This chapter specifies all of the message formats of the RecM Bus Protocol.

Header Payload Tail

that, after a request is sent, there is no response message.

Unless otherwise specified, all messages are of the "fire and forget" type; meaning

For both the Status and Management messages, the same basic RecM Bus Protocol message format is used. It consists of the Header segment, the Payload segment and

**Table 5.1: RecM Messsage Structure**

The Header of all Status messages contains three fields: a Message Type, a Client

The Header of all Management messages contains two fields: a Message Type and a

The Tail of both the Status and Management messages contains a common Message

Note: The structures used in all of the messages are defined in the Data Types section

<span id="page-32-5"></span>**[PRS\_RECM\_00001]** d The Message Type (MSG\_TYPE) shall be of type TYP\_MSTP.

**[PRS\_RECM\_00002]** d The Message Type (MSG\_TYPE) shall be one of the listed messages defined of type in Table [Table](#page-61-6) [5.23.](#page-61-6) c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

The Client Identifier (CLIENT\_ID) is a Secondary ECU identifier which is obtained from

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-32-1"></span>**5.1 Message formats**

Identifier and a Reserved field.

<span id="page-32-2"></span>**5.1.1 Common Message fields**

<span id="page-32-3"></span>**5.1.1.1 Message Type (MSG\_TYPE) field format**

<span id="page-32-6"></span>See Section [5.8.1](#page-61-1) for the definition of the type TYP\_MSTP.

See Section [5.8.1](#page-61-1) for the definitions of the message types.

<span id="page-32-4"></span>**5.1.1.2 Client Identifier (CLIENT\_ID) field format**

<span id="page-32-7"></span>the Diagnostic Management module.

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00008\)](#page-24-0)*

the Tail segment.

Reserved field.

Counter field.

(See Section [5.7\)](#page-54-0).

*[SRS\\_RECM\\_00008\)](#page-24-0)*

33 of 73

**[PRS\_RECM\_00003]** d The Client Identifier (CLIENT\_ID) field shall be of type

**[PRS\_RECM\_00004]** d The Client Identifier (CLIENT\_ID) field shall contain the local ECU identifier obtained from the Diagnostic Management module. c

**[PRS\_RECM\_00005]** d The Client Identifier (CLIENT\_ID) field shall only be employed in messages originating in a Source role section. c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

<span id="page-33-5"></span>**[PRS\_RECM\_00006]** d The Reserved (RESERVED) field shall consist of the

<span id="page-33-7"></span>**[PRS\_RECM\_00009]** d The Message Counter (MSG\_CTR) field shall contain the message counter number. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0)*

**[PRS\_RECM\_00010]** d The Message Counter (MSG\_CTR) field shall be of the TYP\_MSGCTR type. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0)*

The Heartbeat Status Message is sent when the Heartbeat Interval Time, defined by the RecMTriggerTimeout parameter, has been exceeded; i.e. no message has been sent over the bus within this configurable time interval. See Heartbeat Interval Time

**[PRS\_RECM\_00014]** d The Heartbeat Status Message format (Heartbeat\_Status\_Array) shall be used for the transmission of the heartbeat message over the bus from a source ECU to the destination ECU. c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

STRCT\_RESVD structure. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00008\)](#page-24-0)*

See Section [5.7.2](#page-54-2) for the definition of the STRCT\_RESVD structure.

See Section [5.7.3](#page-54-3) for the definition of the TYP\_MSGCTR type.

(See Use Case UC\_000: Processing Heartbeat (Keep–Alive) Status)

<span id="page-33-6"></span>*[SRS\\_RECM\\_00031,](#page-25-1) [SRS\\_RECM\\_00038,](#page-26-2) [SRS\\_RECM\\_00045\)](#page-26-0)*

TYP\_CLID. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00008\)](#page-24-0)*

<span id="page-33-4"></span>*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00008\)](#page-24-0)*

*[SRS\\_RECM\\_00008\)](#page-24-0)*

<span id="page-33-8"></span>*[SRS\\_RECM\\_00045\)](#page-26-0)*

*[SRS\\_RECM\\_00046\)](#page-26-1)*

34 of 73

<span id="page-33-0"></span>**5.1.1.3 Reserved field format**

<span id="page-33-1"></span>**5.1.1.4 Message counter field format**

<span id="page-33-2"></span>**5.1.2 Heartbeat Status Message format**

<span id="page-33-9"></span>parameter definition: Configuration Section [6.3.1](#page-68-1)

<span id="page-33-3"></span>See Section [5.7.1](#page-54-1) for the definition of the type TYP\_CLID.

**[PRS\_RECM\_00015]** d The Heartbeat Status Message format is defined by the Heartbeat\_Status\_Array (HSA) I–PDU structure. The Heartbeat\_Status\_Array Structure

<span id="page-34-0"></span>**[PRS\_RECM\_00016]** d The Message Type (MSG\_TYPE) for the Heartbeat Status Message shall be RECM\_MSG\_STAT\_HTBT. c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

The Heartbeat\_Status\_Array I–PDU structure is shown in Figure [5.1](#page-34-1) and in Table [5.2](#page-35-4)

shall consist of the following fields in the following order:

• Bytes 2–4: RESERVED: Reserved for future use

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00031,](#page-25-1) [SRS\\_RECM\\_00038\)](#page-26-2)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

• Byte 5: MSG\_CTR: Message counter

*[SRS\\_RECM\\_00031,](#page-25-1) [SRS\\_RECM\\_00038\)](#page-26-2)*

**CLIE NT \_ID MSG\_ TYPE**

<span id="page-34-1"></span>**CLIE NT \_ID**

**CLIE NT RESE RV**

**ED RESE RV MSG**

**\_CTR**

**Figure 5.1: Heartbeat Status Message Structure**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Source Section

ECU

below:

35 of 73

AUTOSAR FO Release 1.1.0

Destination

Section ECU

TYP\_MSTP 0

**Field: Contents: Type: Byte #:**

CLIENT\_ID Client ECU identifier TYP\_CLID 1

MSG\_CTR Message Counter TYP\_MSGCTR 5

RESERVED Reserved STRCT\_RESVD 2-4

**Table 5.2: Heartbeat\_Status\_Array Structure**

**[PRS\_RECM\_00017]** d The DTC Status Message format (DTC\_Status\_Array) shall be used for the transmission of the diagnostic DTC status data over the bus from a source ECU to the destination ECU. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00012,](#page-25-2)*

**[PRS\_RECM\_00018]** d The DTC Status Message format is defined by the DTC\_Status\_Array (DSA) I–PDU structure. The Diagnostic\_Status\_Array Structure

• Bytes 5–(4+(NUM\_ELEM \*sizeof(STATUS element))): STATUS\_1 – STATUS\_X

• Byte 5+(NUM\_ELEM \*sizeof(STATUS element)): MSG\_CTR: Message counter

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00012,](#page-25-2) [SRS\\_RECM\\_00023,](#page-25-3)*

<span id="page-35-2"></span>**[PRS\_RECM\_00019]** d The Message Type (MSG\_TYPE) for the DTC Status Message shall be RECM\_MSG\_STAT\_DTC. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00012,](#page-25-2)*

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

(where NUM\_ELEM equals the number of status structures in the STATUS pay-

RECM\_MSG\_STAT\_HTBT

MSG\_TYPE Message type =

<span id="page-35-0"></span>**5.1.3 DTC Status Message format**

<span id="page-35-1"></span>*[SRS\\_RECM\\_00023\)](#page-25-3)*

<span id="page-35-3"></span>(See Use Case UC\_001: Processing DTC Status)

shall consist of the following fields in the following order:

• Bytes 2–4: RESERVED: Reserved for future use

(If NUM\_ELEM = 0, then there is no STATUS field.)

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

(where X = NUM\_ELEM value)

*[SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037\)](#page-26-4)*

: Status Fields

load field)

*[SRS\\_RECM\\_00023\)](#page-25-3)*

36 of 73

<span id="page-35-4"></span>Header

Tail

<span id="page-36-0"></span>**5.1.3.1 Diagnostic Status Information (STATUS\_1 – STATUS\_X) field format**

<span id="page-36-1"></span>mation elements with a size equal to the NUM\_ELEM value.

the STRCT\_DTC\_STAT data type structure.

in Table [5.3](#page-37-3) below:

37 of 73

Source Section ECU

> **NUM\_EL EM MSG\_ TYPE**

**NUM\_EL EM CLIE NT \_ID**

**NUM\_EL EM RESE RVEDSTAT US \_1**

<span id="page-36-2"></span>**STAT US \_2**

**Figure 5.2: DTC Status Message Structure**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

**STAT US \_X**

**NUM\_EL EM MSG \_CTR**

This variable–length field contains a one–dimensional array of Diagnostic Status Infor-

**[PRS\_RECM\_00020]** d Each element of the status element array is of structure STRCT\_DTC\_STAT type and contains an identifier and the associated status field. The identifier and status field data are in the format defined by the structure STRCT\_DTC\_STAT type. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00012,](#page-25-2) [SRS\\_RECM\\_00023,](#page-25-3) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00039,](#page-26-5) [SRS\\_RECM\\_00050\)](#page-26-6)*

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The DTC\_Status\_Array Structure (DSA) consists of the fields shown in Figure [5.2](#page-36-2) and

AUTOSAR FO Release 1.1.0

Destination Section ECU

"

"

"

**Field: Contents: Type: Byte(s) #:**

STATUS\_1 Status Element #1 STRCT\_DTC\_STAT 5–(5+ (sizeof

MSG\_CTR Message Counter TYP\_MSGCTR 5+(NUM\_ELEM

**Table 5.3: DTC\_Status\_Array Structure**

<span id="page-37-2"></span>**[PRS\_RECM\_00021]** d The Monitor Disabled Status Message format (Monitor\_Disabled\_Status\_Array) shall be used for the transmission of the Monitor Disabled status data over the bus from a source ECU to the destination ECU. c

**[PRS\_RECM\_00022]** d The Monitor Disabled Status Message format is defined by the Monitor\_Disabled\_Status\_Array (MDSA) I–PDU structure. The Monitor\_Disabled\_Status\_Array Structure shall consist of the following fields in the following

• Bytes 5–(4+(NUM\_ELEM \*sizeof(STATUS element))): STATUS\_1 – STATUS\_X

• Byte 5+(NUM\_ELEM \*sizeof(STATUS element)): MSG\_CTR: Message counter

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4

STATUS\_X Status Element #X "

<span id="page-37-0"></span>**5.1.4 Monitor Disabled Status Message format**

<span id="page-37-1"></span>*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00074\)](#page-27-0)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

(where X = NUM\_ELEM value)

: Status Fields

• Bytes 2–4: RESERVED: Reserved for future use

(If NUM\_ELEM = 0, then there is no STATUS field.)

(See Use Case UC\_002: Processing Monitor Disabled Status)

<span id="page-37-3"></span>Header

Payload

Tail

order:

38 of 73

.

.

.

AUTOSAR FO Release 1.1.0

(STATUS struct))

5+((NUM\_ELEM-

\*sizeof(STATUS))– 4+((NUM\_ELEM-

\*sizeof(STATUS))+ (sizeof(STATUS))

\*sizeof(STATUS))

1)

1)

(where NUM\_ELEM equals the number of status structures in the STATUS pay-

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

<span id="page-38-1"></span>**[PRS\_RECM\_00023]** d The Message Type (MSG\_TYPE) for the DTC Status Message shall be RECM\_MSG\_STAT\_MON\_DIS. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00074\)](#page-27-0)*

<span id="page-38-0"></span>**5.1.4.1 Monitor Disabled Status Information (STATUS\_1 – STATUS\_X) field for-**

This variable–length field contains a one–dimensional array of Diagnostic Status Infor-

**[PRS\_RECM\_00024]** d Each element of the status element array is of structure STRCT\_MON\_DIS\_STAT type and contains an identifier and the associated status field. The identifier and status field data are in the format defined by the structure STRCT\_MON\_DIS\_STAT type. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00039,](#page-26-5)*

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The Monitor\_Disabled\_Status\_Array Structure (MDSA) has the same field structure as in Figure [5.2](#page-36-2) with the only difference being that the STATUS elements are of a different

The Monitor\_Disabled\_Status\_Array Structure (DSA) shall consist of the following

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-38-2"></span>mation elements with a size equal to the NUM\_ELEM value.

*[SRS\\_RECM\\_00050,](#page-26-6) [SRS\\_RECM\\_00074\)](#page-27-0)*

fields shown in Table [5.4](#page-39-3) below:

the STRCT\_MON\_DIS\_STAT data type structure.

load field)

*[SRS\\_RECM\\_00074\)](#page-27-0)*

**mat**

type.

39 of 73

**Field: Contents: Type: Byte(s) #:**

\_STAT

MSG\_CTR Message Counter TYP\_MSGCTR 7+(NUM\_ELEM

**Table 5.4: Monitor\_Disabled\_Status\_Array Structure**

<span id="page-39-2"></span>**[PRS\_RECM\_00025]** d The IUMPR Fault Detected Status Message format (DTC\_Status\_Array) shall be used for the transmission of the IUMPR Fault Detected status data over the bus from a source ECU to the destination ECU. c

**[PRS\_RECM\_00026]** d The IUMPR Fault Detected Status Message format is defined by the Fault\_Detect\_Status\_Array (FDSA) I–PDU structure. The Fault\_Detect\_Status\_Array Structure shall consist of the following fields in the following

• Bytes 5–(4+(NUM\_ELEM \*sizeof(STATUS element))): STATUS\_1 – STATUS\_X

• Byte 5+(NUM\_ELEM \*sizeof(STATUS element)): MSG\_CTR: Message counter

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

"

"

"

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4

STATUS\_1 Status Element #1 STRCT\_MON\_DIS

STATUS\_X Status Element #X "

<span id="page-39-0"></span>**5.1.5 IUMPR Fault Detected Status Message format**

<span id="page-39-1"></span>*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00075\)](#page-27-1)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

(where X = NUM\_ELEM value)

: Status Fields

• Bytes 2–4: RESERVED: Reserved for future use

(If NUM\_ELEM = 0, then there is no STATUS field.)

(See Use Case UC\_003: Processing IUMPR Fault Detected Status)

<span id="page-39-3"></span>Header

Payload

Tail

order:

40 of 73

.

.

.

AUTOSAR FO Release 1.1.0

7–(6+ (sizeof (STATUS struct))

7+((NUM\_ELEM-

\*sizeof(STATUS))– 6+((NUM\_ELEM-

\*sizeof(STATUS)) +(sizeof(STATUS))

\*sizeof(STATUS))

1)

1)

(where NUM\_ELEM equals the number of status structures in the STATUS pay-

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

<span id="page-40-1"></span>**[PRS\_RECM\_00027]** d The Message Type (MSG\_TYPE) for the DTC Status Message shall be RECM\_MSG\_STAT\_FLT\_DET. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00075\)](#page-27-1)*

<span id="page-40-0"></span>**5.1.5.1 Fault Detected Status Information (STATUS\_1 – STATUS\_X) field format**

This variable–length field contains a one–dimensional array of Fault Detected Status

<span id="page-40-2"></span>**[PRS\_RECM\_00028]** d Each element of the status element array is of structure STRCT\_FLT\_DET\_STAT type and contains an identifier and the associated status field. The identifier and status field data are in the format defined by the structure STRCT\_FLT\_DET\_STAT type. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00039,](#page-26-5)*

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The Fault\_Detected\_Status\_Array Structure (FDSA) has the same field structure as in Figure [5.2](#page-36-2) with the only difference being that the STATUS elements are of a different

The Fault\_Detected\_Status\_Array Structure (FDSA) shall consist of the following fields

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Information elements with a size equal to the NUM\_ELEM value.

*[SRS\\_RECM\\_00050,](#page-26-6) [SRS\\_RECM\\_00075\)](#page-27-1)*

the STRCT\_FLT\_DET\_STAT data type structure.

load field)

*[SRS\\_RECM\\_00075\)](#page-27-1)*

type.

41 of 73

shown in Table [5.5](#page-41-3) below:

**Field: Contents: Type: Byte(s) #:**

\_STAT

MSG\_CTR Message Counter TYP\_MSGCTR 7+(NUM\_ELEM

**Table 5.5: IUMPR Fault\_Detected\_Status\_Array Structure**

<span id="page-41-2"></span>**[PRS\_RECM\_00093]** d The DTR Data Status Message format (DTR\_Data\_Status\_Array) shall be used for the transmission of the Diagnostic Test Report (DTR) status data over the bus from a source ECU to the destination ECU.

<span id="page-41-1"></span>**[PRS\_RECM\_00094]** d The DTR Data Status Message format is defined by the DTR\_Data\_Status\_Array (DDSA) I–PDU structure. The DTR\_Data\_Status\_Array

• Bytes 5–(4+(NUM\_ELEM \*sizeof(STATUS element))): STATUS\_1 – STATUS\_X

• Byte 5+(NUM\_ELEM \*sizeof(STATUS element)): MSG\_CTR: Message counter

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

"

"

"

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4

STATUS\_1 Status Element #1 STRCT\_FLT\_DET

STATUS\_X Status Element #X "

<span id="page-41-0"></span>**5.1.6 DTR Data Status Message format**

c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00079\)](#page-27-2)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

(where X = NUM\_ELEM value)

: Status Fields

42 of 73

(See Use Case UC\_004: Processing DTR Data Status)

Structure shall consist of the following fields in the following order:

• Bytes 2–4: RESERVED: Reserved for future use

(If NUM\_ELEM = 0, then there is no STATUS field.)

<span id="page-41-3"></span>Header

Payload

Tail

.

.

.

AUTOSAR FO Release 1.1.0

7–(6+ (sizeof (STATUS struct))

7+((NUM\_ELEM-

\*sizeof(STATUS))– 6+((NUM\_ELEM-

\*sizeof(STATUS)) +(sizeof(STATUS))

\*sizeof(STATUS))

1)

1)

(where NUM\_ELEM equals the number of status structures in the STATUS pay-

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

<span id="page-42-1"></span>**[PRS\_RECM\_00095]** d The Message Type (MSG\_TYPE) for the DTR Data Status Message shall be RECM\_MSG\_STAT\_DTR\_DATA. c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

<span id="page-42-0"></span>**5.1.6.1 DTR Data Status Information (STATUS\_1 – STATUS\_X) field format**

<span id="page-42-2"></span>mation elements with a size equal to the NUM\_ELEM value.

*[SRS\\_RECM\\_00050,](#page-26-6) [SRS\\_RECM\\_00079\)](#page-27-2)*

ure [5.3](#page-42-3) and in Table [5.6](#page-43-3) below:

Source Section ECU

> **NUM\_EL EM MSG\_ TYPE**

43 of 73

**NUM\_EL EM CLIE NT \_ID**

<span id="page-42-3"></span>**NUM\_EL EM RESE RVEDSTAT US \_1**

**STAT US \_2**

**Figure 5.3: DTR Data Status Message Structure**

— AUTOSAR CONFIDENTIAL —

**STAT US \_X**

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

**NUM\_EL EM MSG \_CTR**

the STRCT\_DTR\_DATA\_STAT data type structure.

This variable–length field contains a one–dimensional array of DTR Data Status Infor-

**[PRS\_RECM\_00096]** d Each element of the status element array is of structure STRCT\_DTR\_DATA\_STAT type and contains an identifier and the associated status field. The identifier and status field data are in the format defined by the structure STRCT\_DTR\_DATA\_STAT type. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00039,](#page-26-5)*

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The DTR\_Data\_Status\_Array Structure (DDSA) consists of the fields shown in Fig-

load field)

*[SRS\\_RECM\\_00079\)](#page-27-2)*

*[SRS\\_RECM\\_00079\)](#page-27-2)*

AUTOSAR FO Release 1.1.0

Destination Section ECU

"

"

"

**Field: Contents: Type: Byte(s) #:**

STATUS\_1 Status Element #1 STRCT\_DTC\_STAT 5–(5+ (sizeof

MSG\_CTR Message Counter TYP\_MSGCTR 5+(NUM\_ELEM

**Table 5.6: DTR\_Data\_Status\_Array Structure**

<span id="page-43-2"></span>**[PRS\_RECM\_00029]** d The Vehicle Information Values Status Message format (Vehicle\_Information\_Status\_Array) shall be used for the transmission of the Vehicle Information Values status data over the bus from a source ECU to the destination ECU. c

**[PRS\_RECM\_00030]** d The Vehicle Information Values Status Message format is defined by the Vehicle\_Information\_Status\_Array (VISA) I–PDU structure. The Vehicle\_Information\_Status\_Array Structure shall consist of the following fields in the fol-

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4

STATUS\_X Status Element #X "

<span id="page-43-0"></span>**5.1.7 Vehicle Information Values Status Message format**

<span id="page-43-1"></span>*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00076\)](#page-27-3)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

• Bytes 2–4: RESERVED: Reserved for future use

• Bytes 21–24: CVN: Calibration Verification Number

• Bytes 5–20: CAL\_ID: Calibration Identifier

• Byte 25: MSG\_CTR: Message counter

(See Use Case UC\_005: Processing Vehicle Information Status)

<span id="page-43-3"></span>Header

Payload

Tail

lowing order:

44 of 73

.

.

.

AUTOSAR FO Release 1.1.0

(STATUS struct))

5+((NUM\_ELEM-

\*sizeof(STATUS))– 4+((NUM\_ELEM-

\*sizeof(STATUS)) +(sizeof(STATUS))

\*sizeof(STATUS))

1)

1)

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

**[PRS\_RECM\_00031]** d The Message Type (MSG\_TYPE) for the DTC Status Message shall be RECM\_MSG\_STAT\_CALID\_CVN. c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

<span id="page-44-5"></span>**[PRS\_RECM\_00032]** d The Calibration identifier (CAL\_ID) field is of structure STRCT\_CALID type. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00050,](#page-26-6)*

**[PRS\_RECM\_00052]** d Each byte of the structure STRCT\_CALID shall be set to the default value of 0x00 if the Calibration Identifier is not yet known by the Source role RecM Bus Protocol-compatible module. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00076\)](#page-27-3)*

<span id="page-44-4"></span>**[PRS\_RECM\_00053]** d Each byte of the structure STRCT\_CVN shall be set to the default value of 0x00 if the Calibration Verification Number is not yet known by the Source role RecM Bus Protocol-compatible module. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4) [SRS\\_RECM\\_00039,](#page-26-5) [SRS\\_RECM\\_00076\)](#page-27-3)*

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The Vehicle\_Information\_Status\_Array Structure (DSA) consists of the fields shown in

**NUM\_EL EM MSG \_CTR**

**Figure 5.4: Vehicle Information Values Status Message Structure**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Destination Section ECU

<span id="page-44-2"></span>*[SRS\\_RECM\\_00076\)](#page-27-3)*

*[SRS\\_RECM\\_00076\)](#page-27-3)*

<span id="page-44-3"></span>*[SRS\\_RECM\\_00076\)](#page-27-3)*

<span id="page-44-0"></span>**5.1.7.1 Calibration identifier (CAL\_ID) field format**

<span id="page-44-1"></span>**5.1.7.2 Calibration verification number (CVN) field format**

the STRCT\_CALID and STRCT\_CVN data type structures.

Figure [5.4](#page-44-6) and in Table [5.7](#page-45-6) below:

**NUM\_EL EM MSG\_ TYPE**

<span id="page-44-6"></span>**NUM\_EL EM CLIE NT\_ID**

**NUM\_EL EM RESE RV**

**ED CALI D CVN**

Source Section ECU

45 of 73

**Field: Contents: Type: Byte(s) #:**

Number STRCT\_CVN 21–24

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4 CAL\_ID Calibration Identifier STRCT\_CALID 5–20

MSG\_CTR Message Counter TYP\_MSGCTR 25

<span id="page-45-4"></span>(See Use Case UC\_006: Processing Mode \$4 Return Value Status)

**Table 5.7: Vehicle\_Information\_Status\_Array Structure**

**[PRS\_RECM\_00034]** d The Mode \$4 Return Value Status Message format (Mode4\_Return\_Status\_Array) shall be used for the transmission of the Mode \$4 Return Value over the bus from a source ECU to the destination ECU. c

<span id="page-45-2"></span>**[PRS\_RECM\_00035]** d The Mode \$4 Return Value Status Message format is defined by the Mode4\_Return\_Status\_Array (MRSA) I–PDU structure. The Mode4\_Return\_Status\_Array Structure shall consist of the following fields in the fol-

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

**[PRS\_RECM\_00036]** d The Message Type (MSG\_TYPE) for the DTC Status Message shall be RECM\_MSG\_STAT\_MODE4\_RET. c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

<span id="page-45-5"></span>**[PRS\_RECM\_00037]** d The Mode \$4 Return Value (MODE4\_RET) field format is defined by the structure TYP\_MODE4\_RET type. c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

CVN Calibration Verification

<span id="page-45-0"></span>**5.1.8 Mode \$4 Return Value Status Message**

*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00065\)](#page-27-4)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

• Byte 6: MSG\_CTR: Message counter

*[SRS\\_RECM\\_00050,](#page-26-6) [SRS\\_RECM\\_00065\)](#page-27-4)*

• Bytes 2–4: RESERVED: Reserved for future use

• Byte 5: MODE4\_RET: Mode \$4 Return Value

<span id="page-45-1"></span>**5.1.8.1 Mode \$4 Return Value (MODE4\_RET) field format**

<span id="page-45-6"></span>Header

Payload

Tail

lowing order:

<span id="page-45-3"></span>*[SRS\\_RECM\\_00065\)](#page-27-4)*

*[SRS\\_RECM\\_00065\)](#page-27-4)*

46 of 73

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The Mode4\_Return\_Status\_Array (MRSA) consists of the fields shown in Figure [5.5](#page-46-2)

the TYP\_MODE4\_RET data type.

Source Section

ECU

**NUM\_EL EM MSG\_ TYPE**

<span id="page-46-3"></span>Header

Payload

Tail

47 of 73

**CLIE NT \_ID**

<span id="page-46-0"></span>**5.1.9 Version Numbers Status Message format**

(See Use Case UC\_007: Processing Versions Status)

<span id="page-46-1"></span>transmitted using the Version Numbers Status Message format.

<span id="page-46-2"></span>**RESE RV ED**

**MODE4\_ RET**

**MSG \_CTR**

**Figure 5.5: Mode \$4 Return Value Status Message Structure**

**Field: Contents: Type: Byte(s) #:**

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4

MODE4\_RET Mode \$4 Return value TYP\_MODE4\_RET 5

MSG\_CTR Message Counter TYP\_MSGCTR 6

**Table 5.8: Mode \$4 Return Value Status Array Structure**

The Master List and RecM Bus Protocol-compatible module Version numbers can be

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

and in Table [5.8](#page-46-3) below:

AUTOSAR FO Release 1.1.0

Destination

Section ECU

**[PRS\_RECM\_00038]** d The Version Numbers Status Message format (Version\_Numbers\_Status\_Array) shall be used for the transmission of various version numbers over the bus from a source ECU to the destination ECU. c

<span id="page-47-1"></span>**[PRS\_RECM\_00039]** d The Version Numbers Status Message format is defined by the Version\_Numbers\_Status\_Array (VNSA) I–PDU structure. The Version\_Numbers\_Status\_Array Structure shall consist of the following fields in the fol-

• Bytes 7–(6+(NUM\_ELEM \*sizeof(VERSION element))): VERSION\_1 – VER-

• Byte 7+(NUM\_ELEM \*sizeof(VERSION element)): MSG\_CTR: Message counter

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

**[PRS\_RECM\_00040]** d The Message Type (MSG\_TYPE) for the DTC Status Message shall be RECM\_MSG\_STAT\_VERS. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00076\)](#page-27-3)*

This variable–length field contains a one–dimensional array of Version Numbers Status

**[PRS\_RECM\_00041]** d Each element of the status element array is of structure STRCT\_VERS\_STAT type and contains an version identifier and the associated version number field. The identifier and version number field data are in the format defined by the structure STRCT\_VERS\_STAT type. c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

See Section [5.7.6](#page-55-0) Diagnostic\_Status\_Information (DSI) structures for the definition of

The Version\_Numbers\_Status\_Array Structure (VNSA) consists of the fields shown in

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00076\)](#page-27-3)*

• Byte 0: MSG\_TYPE: Message type

• Byte 1: CLIENT\_ID: Client identifier

SION\_X (where X = NUM\_ELEM value)

<span id="page-47-0"></span>**5.1.9.1 Version Numbers (VERSION) field format**

the STRCT\_VERS\_STAT data type structure.

Figure [5.6](#page-48-2) and in Table [5.9](#page-48-3) below:

48 of 73

<span id="page-47-3"></span>Information elements with a size equal to the NUM\_ELEM value.

*[SRS\\_RECM\\_00039,](#page-26-5) [SRS\\_RECM\\_00050,](#page-26-6) [SRS\\_RECM\\_00076\)](#page-27-3)*

• Bytes 2–4: RESERVED: Reserved for future use

(If NUM\_ELEM = 0, then there is no VERSION field.)

• Bytes 5–6: NUM\_ELEM: Number of elements in Versions field

lowing order:

: Version Fields

<span id="page-47-2"></span>*[SRS\\_RECM\\_00076\)](#page-27-3)*

**EM MSG \_CTR**

"

"

"

Source Section ECU

> **NUM\_EL EM MSG\_ TYPE**

> > .

.

.

<span id="page-48-3"></span>Header

Payload

Tail

49 of 73

**NUM\_EL EM CLIE NT\_ID**

**NUM\_EL EM RESE RV**

<span id="page-48-2"></span>**ED VERS\_1 VERS\_2 VERS\_X NUM\_EL**

**Figure 5.6: Version Numbers Status Message Structure**

**Field: Contents: Type: Byte(s) #:**

MSG\_CTR Message Counter TYP\_MSGCTR 7+(NUM\_ELEM

**Table 5.9: Version\_Numbers\_Status\_Array Structure**

(See Use Case UC\_008: Processing Mode \$4 Notification Management Command)

<span id="page-48-1"></span>**[PRS\_RECM\_00042]** d The Mode \$04 Notification Management Message format (Mode4\_Not\_Management\_Array) shall be used for the transmission of manage-

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

MSG\_TYPE Message type TYP\_MSTP 0 CLIENT\_ID Client ECU identifier TYP\_CLID 1

RESERVED Reserved STRCT\_RESVD 2-4

VERSION\_X Versions Element #X "

<span id="page-48-0"></span>**5.1.10 Mode \$04 Notification Management Message format**

AUTOSAR FO Release 1.1.0

Destination Section ECU

> (6+ (sizeof (VERSIONS struct))

7+((NUM\_ELEM-

\*sizeof(VERS.))– 6+((NUM\_ELEM-

\*sizeof(VERS.)) +(sizeof(VERS.))

\*sizeof(VERS.))

1)

1)

ment command messages over the bus from a destination ECU to a source ECU. c

**[PRS\_RECM\_00043]** d The Mode \$04 Notification Management format is defined by the Mode4\_Not\_Management\_Array (MNMA) structure. c*[\(SRS\\_RECM\\_00001,](#page-23-1)*

**[PRS\_RECM\_00044]** d The Mode4\_Not\_Management\_Array structure shall consist of

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4)*

**[PRS\_RECM\_00045]** d The Message Type (MSG\_TYPE) for the Mode \$04 Notification Management Message shall be RECM\_MSG\_MGMT\_MODE4\_NOT. c

The structure of the Mode4\_\_Not\_Management\_Array I–PDU is shown in the Ta-

The Mode4\_Not\_Management\_Command\_Array I–PDU structure is shown in Fig-

<span id="page-49-0"></span>*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00044\)](#page-26-7)*

<span id="page-49-1"></span>*[SRS\\_RECM\\_00044,](#page-26-7) [SRS\\_RECM\\_00052\)](#page-26-8)*

the following fields in the following order:

<span id="page-49-2"></span>*[SRS\\_RECM\\_00044,](#page-26-7) [SRS\\_RECM\\_00052\)](#page-26-8)*

*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00044\)](#page-26-7)*

ble [5.10](#page-50-5) below:

50 of 73

ure [5.7](#page-49-3) and Table [5.10](#page-50-5) below:

Destination

Section ECU

**NUM\_EL EM MSG\_ TYPE**

**NUM\_EL EM RESE RV**

**EDNUM\_EL EM MSG \_CTR**

**Figure 5.7: Mode \$4 Notification Management Message Structure**

— AUTOSAR CONFIDENTIAL —

<span id="page-49-3"></span>Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

• Byte 0: MSG\_TYPE: Message type

• Byte 4: MSG\_CNT: Message counter

• Bytes 1-3: RESERVED: Reserved for future use

AUTOSAR FO Release 1.1.0

Source Section

ECU

**Field: Contents: Type: Byte(s) #:**

**Table 5.10: Mode4\_Management\_Command\_Array Structure**

(See Use Case UC\_009: Processing Diagnostic Synchronize–All Management Com-

<span id="page-50-4"></span>**[PRS\_RECM\_00046]** d The Diagnostic Synchronize–All Management Message format (Diagnostic\_Synchronize\_All\_Management\_Array) shall be used for the transmission of the diagnostic synchronize 'all' diagnostics command over the bus from the destination ECU to a source ECU. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00019,](#page-25-4)*

**[PRS\_RECM\_00047]** d The Diagnostic Synchronize–All Management Message format is defined by the Diagnostic\_Synchronize\_All\_Management\_Array (DSAMA) structure. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00019,](#page-25-4) [SRS\\_RECM\\_00026,](#page-25-0)*

**[PRS\_RECM\_00048]** d The Diagnostic\_Synchronize\_All\_Management\_Array Struc-

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00019,](#page-25-4) [SRS\\_RECM\\_00026,](#page-25-0)*

**[PRS\_RECM\_00049]** d The Message Type (MSG\_TYPE) for the Diagnostic Synchronize–All Management Message shall be RECM\_MSG\_MGMT\_SYNC\_ALL. c

The Diagnostic\_Synchronize\_All\_Management\_Array I–PDU structure is shown in Fig-

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

MSG\_TYPE Message type TYP\_MSTP 0

MSG\_CTR Message Counter TYP\_MSGCTR 4

<span id="page-50-0"></span>**5.1.11 Diagnostic Synchronize–All Management Message format**

<span id="page-50-1"></span>*[SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00049\)](#page-26-9)*

• Byte 0: MSG\_TYPE: Message type

• Byte 4: MSG\_CNT: Message counter

ture shall consist of the following fields in the following order:

<span id="page-50-3"></span>*[SRS\\_RECM\\_00036,](#page-26-3) [SRS\\_RECM\\_00037,](#page-26-4) [SRS\\_RECM\\_00051\)](#page-26-10)*

*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00019,](#page-25-4) [SRS\\_RECM\\_00051\)](#page-26-10)*

• Bytes 1-3: RESERVED: Reserved for future use

RESERVED Reserved STRCT\_RESVD 1–3

<span id="page-50-5"></span>Header

Tail

mand)

<span id="page-50-2"></span>*[SRS\\_RECM\\_00052\)](#page-26-8)*

ure [5.8](#page-51-2) and Table [5.11.](#page-51-3)

51 of 73

 Source Section ECU

**Figure 5.8: Diagnostic Synchronize–All Management Message Structure**

**Table 5.11: Diagnostic\_Synchronize–All\_Management\_Array I–PDU Structure**

<span id="page-51-0"></span>**[PRS\_RECM\_00081]** d Upon reception of a Diagnostic Synchronize–All Management Message, the Source Role ECU shall send the following list of messages to the Destination Role ECU from which the message was received within the time interval speci-

**Field: Contents: Type: Byte #:**

MSG\_TYPE Message type TYP\_MSTP 0

MSG\_CTR Message Counter TYP\_MSGCTR 4

fied by the Sync–All Message Return Time parameter (SyncAllReturnTime).

4. Monitor Disabled Status message (RECM\_MSG\_STAT\_MON\_DIS)

c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00027\)](#page-25-5)*

5. IUMPR Fault Detected Status message (RECM\_MSG\_STAT\_FLT\_DET)

ECU shall send the Diagnostic Synchronize–All Management Message again.

2. Cal–ID & CVN Values status message (RECM\_MSG\_STAT\_CALID\_CVN)

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

1. Version numbers status message (RECM\_MSG\_STAT\_VERS)

<span id="page-51-1"></span>**[PRS\_RECM\_00082]** d If the Destination Role ECU has not received every one of the following messages from the Source Role ECU within the time interval specified by the Sync–All Message Return Time parameter (SyncAllReturnTime), the Destination Role

2. Cal–ID & CVN Values status message (RECM\_MSG\_STAT\_CALID\_CVN)

1. Version numbers status message (RECM\_MSG\_STAT\_VERS)

3. DTC Status message (RECM\_MSG\_STAT\_DTC)

RESERVED Reserved STRCT\_RESVD 1–3

Destination Section ECU

<span id="page-51-3"></span>Header

Tail

52 of 73

<span id="page-51-2"></span>**NUM\_EL EM MSG\_ TYPE**

**NUM\_EL EM RESE RVEDNUM\_EL EM MSG \_CTR**

3. DTC Status message (RECM\_MSG\_STAT\_DTC)

Destination Role ECU.

below:

D–OBD

Thin-Client

53 of 73

<span id="page-52-0"></span>**5.2 Communication matrix**

4. Monitor Disabled Status message (RECM\_MSG\_STAT\_MON\_DIS)

c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00038\)](#page-26-2)*

ECU. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00027\)](#page-25-5)*

<span id="page-52-2"></span>**Scenario: Type: Sender: Receiver: Message Type:**

Status Secondary Primary

Mgmt. Primary Secondary

Mgmt. Secondary Ext.

Dep. Sec. Secondary

Dep. Sec.

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

**Table 5.12: Communication Matrix**

— AUTOSAR CONFIDENTIAL —

Status Ext.

5. IUMPR Fault Detected Status message (RECM\_MSG\_STAT\_FLT\_DET)

<span id="page-52-1"></span>**[PRS\_RECM\_00083]** d If there are OBD–relevant Monitor Disabled diagnostics present in a Source Role ECU, then no Monitor Disabled Status message shall be sent by the Source Role ECU after the reception of a Diagnostic Synchronize–All Management Message and no Monitor Disabled Status message shall be expected by the

If there are OBD–relevant IUMPR Fault Detected diagnostics present in a Source Role ECU, then no IUMPR Fault Detected Status message shall be sent by the Source Role ECU after the reception of a Diagnostic Synchronize–All Management Message and no IUMPR Fault Detected Status message shall be expected by the Destination Role

The communication matrix between the OBD–relevant ECUs is shown in Table [5.12](#page-52-2)

AUTOSAR FO Release 1.1.0

RECM\_MSG\_STAT\_HTBT RECM\_MSG\_STAT\_DTC

RECM\_MSG\_STAT\_VERS

RECM\_MSG\_STAT\_HTBT RECM\_MSG\_STAT\_DTC

RECM\_MSG\_STAT\_VERS

RECM\_MSG\_MGMT\_MODE4\_NOT

RECM\_MSG\_MGMT\_SYNC\_ALL

RECM\_MSG\_STAT\_MON\_DIS RECM\_MSG\_STAT\_FLT\_DET RECM\_MSG\_STAT\_CALID\_CVN

RECM\_MSG\_MGMT\_SYNC\_ALL

RECM\_MSG\_STAT\_MON\_DIS RECM\_MSG\_STAT\_FLT\_DET RECM\_MSG\_STAT\_DTR\_DATA RECM\_MSG\_STAT\_CALID\_CVN RECM\_MSG\_STAT\_MODE4\_RET

Messages that have requests without a corresponding response message are called

**[PRS\_RECM\_00051]** d Unless otherwise specifically noted, all RecM Bus Protocol messages shall be of the "fire & forget" type. The implementation is basically the same

Error handling and return codes are implemented by an application and/or module in

<span id="page-53-7"></span>**[PRS\_RECM\_00080]** d All message fields shall be encoded in big endian format. c

<span id="page-53-8"></span>**[PRS\_RECM\_00011]** d The Message Counter is incremented after every Diagnostic Status message sent by the RecM Bus Protocol-compatible module. c *[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00047,](#page-26-11) [SRS\\_RECM\\_00068\)](#page-27-5)*

<span id="page-53-9"></span>**[PRS\_RECM\_00012]** d After initialization of the RecM Bus Protocol-compatible module, the Message Counter (MSG\_CNT) shall be set to '0'. c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

**[PRS\_RECM\_00013]** d If the Message Counter reaches 255, the counter shall wrap around and start with the value '0' at the next Diagnostic Status message to be trans-

The error handling is done in the communication layers below the RecM Bus Protocol

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

mitted. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00047\)](#page-26-11)*

an upper layer above the RecM Bus Protocol compatible module when needed.

as for Request/Response communication with the following differences:

• There is no response message (i.e., no handshaking).

<span id="page-53-0"></span>**5.3 Communication Specification**

c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00008\)](#page-24-0)*

*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00004\)](#page-24-1)*

<span id="page-53-3"></span>**5.5 Message Fields Handling**

<span id="page-53-10"></span>*[SRS\\_RECM\\_00026,](#page-25-0) [SRS\\_RECM\\_00045\)](#page-26-0)*

<span id="page-53-4"></span>**5.5.1 Message counter field**

<span id="page-53-5"></span>**5.6 Error Handling**

compatible module.

54 of 73

<span id="page-53-2"></span>**5.4 Endian Specification**

"Fire & forget" messages do not return an error.

<span id="page-53-1"></span>**5.3.1 Fire & Forget Communication**

<span id="page-53-6"></span>"fire & forget".

The Client Identifier type is used in the Client identifier (CLIENT\_ID) field which indi-

**[PRS\_RECM\_00056]** d The size of the Client Identifier (TYP\_CLID) field shall be 1

<span id="page-54-6"></span>**[PRS\_RECM\_00058]** d Type STRCT\_RESVD shall consist of a one–dimensional array

<span id="page-54-7"></span>**[PRS\_RECM\_00059]** d The size of the STRCT\_RESVD array shall be equal to 3 bytes.

<span id="page-54-8"></span>**[PRS\_RECM\_00060]** d Each element of the Type STRCT\_RESERVED array shall be

The Message Counter is incremented with every Diagnostic Status message sent by the RecM Bus Protocol-compatible module. With the Message Counter, lost messages

<span id="page-54-11"></span>**[PRS\_RECM\_00061]** d The size of the Message counter (MSG\_CNT) field is an un-

The DTC Index Identifier type is used in many of the Diagnostic\_Status\_Information

<span id="page-54-10"></span>**[PRS\_RECM\_00057]** d The size of the DTC Index Identifier (TYP\_DTC\_INDEX\_ID) field shall be a 16–bit unsigned integer (uint16). c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

The Mode \$4 Return Value type is used in the Mode \$4 Return Value (MODE4\_RET) field which is used to store the return value resulting from a Mode \$4 Notification man-

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

signed 8–bit (0–255) integer. c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026\)](#page-25-0)*

<span id="page-54-4"></span>**5.7.4 Type DTC Index Identifier (TYP\_DTC\_INDEX\_ID)**

(DSI) structures as an identifier for the respective status.

<span id="page-54-5"></span>**5.7.5 Type Mode \$4 Return Value (TYP\_MODE4\_RET)**

set to the default value of 0xAA. c*[\(SRS\\_RECM\\_00001,](#page-23-1) [SRS\\_RECM\\_00007\)](#page-24-2)*

byte unsigned integer (uint8). c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026\)](#page-25-0)*

<span id="page-54-0"></span>**5.7 Data Types**

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

can be recognized.

*[SRS\\_RECM\\_00026\)](#page-25-0)*

<span id="page-54-12"></span>agement message.

55 of 73

<span id="page-54-1"></span>**5.7.1 Type Client Identifier (TYP\_CLID)**

<span id="page-54-9"></span>cates the number of the sending Source ECU.

<span id="page-54-2"></span>**5.7.2 Type Reserved structure (STRCT\_RESVD)**

<span id="page-54-3"></span>**5.7.3 Type Message Counter (TYP\_MSGCTR)**

of data type unsigned integer (UINT). c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**[PRS\_RECM\_00062]** d The size of the Mode \$4 Return Value (TYP\_MODE4\_RET) field shall be 1 byte unsigned integer (uint8). c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

The various Diagnostic\_Status\_Information (DSI) structures are shown in the following

TYP\_DTC\_INDEX\_ID DTC Index Identifier

TYP\_DTC\_INDEX\_ID DTC Index Identifier

TYP\_DTC\_INDEX\_ID DTC Index Identifier

TYP\_DTC\_INDEX\_ID DTC Index Identifier

Version Type Identifier

2. See the Types Definition section of the [\[3,](#page-71-4) Specification of Diagnostic Event Manager] (AUTOSAR\_SWS\_DiagnosticEventManager) for the definition of the

<span id="page-55-2"></span>**[PRS\_RECM\_00063]** d The DTC Status type (STRCT\_DTC\_STAT) is defined in [Ta-](#page-56-5)

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

(uint16)

1. Each DSI structure consists of a status identifier and a status field.

<span id="page-55-1"></span>**5.7.6.1 Type DTC Status structure (STRCT\_DTC\_STAT)**

(Index from Master Index List)

none –CAL–ID

**DSI Structure Type: Status Identifier: Status Field:**

<span id="page-55-0"></span>**5.7.6 Diagnostic\_Status\_Information (DSI) structures**

*[SRS\\_RECM\\_00026\)](#page-25-0)*

table:

DTC Status

(STRCT\_DTC\_STAT)

Monitor Disabled Status (STRCT\_MON\_DIS\_STAT) IUMPR Fault Detected Status (STRCT\_FLT\_DET\_STAT)

(STRCT\_DTR\_DATA\_STAT)

(STRCT\_CALID\_CVN\_STAT)

(STRCT\_LST\_VER\_STAT)

Dem\_UdsStatusByte Type.

[ble](#page-56-5) [5.13](#page-56-5) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

DTR Data Status

Vehicle Info Values

Versions

Notes:

56 of 73

AUTOSAR FO Release 1.1.0

Dem\_UdsStatusByte

See Note 2 below

(8 bits)

uint8

uint8

(1 bit used)

(3 bits used)

–TestResult (4 x uint8) –LowerLimit (4 x uint8) –UpperLimit (4 x uint8) –DtrCtrlType (1 x uint8)

(16 x uint8) –CVN (4 x uint8)

uint16

Version number

Dem\_UdsStatusByte (defined in SWS DEM spec., [\[3,](#page-71-4) Specifica-

<span id="page-56-5"></span>**Byte: Type: Field:**

**Byte: Type: Field:**

2 Status

0 – 1 Identifier DTC Index Identifier (TYP\_DTC\_INDEX\_ID)

(See Note 2 above)

0 – 1 Identifier DTC Index Identifier (TYP\_DTC\_INDEX\_ID) (Index from Master List)

**5.7.6.2.1 Type Monitor Disabled Status (TYP\_MON\_DIS\_STAT)**

abled Status (TYP\_MON\_DIS\_STAT) type shall be defined as below:

<span id="page-56-6"></span>is defined in [Table](#page-56-6) [5.14](#page-56-6) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

2 Status TYP\_MON\_DIS\_STAT

<span id="page-56-1"></span>*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026\)](#page-25-0)*

• Bits 1–7 RESERVED: set to 0x00

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-56-2"></span>57 of 73

(Index from Master Index List)

tion of Diagnostic Event Manager])

<span id="page-56-0"></span>**5.7.6.2 Type Monitor Disabled Status structure (STRCT\_MON\_DIS\_STAT)**

**Table 5.13: DTC Status type (STRCT\_DTC\_STAT)**

<span id="page-56-3"></span>**[PRS\_RECM\_00105]** d The Monitor Disabled Status type (STRCT\_MON\_DIS\_STAT)

**Table 5.14: DTC Status type (STRCT\_DTC\_STAT)**

The Monitor Disabled Status type is used in the Monitor Disabled Status structure

<span id="page-56-4"></span>**[PRS\_RECM\_00077]** d The size of the Monitor Disabled Status (TYP\_MON\_DIS\_STAT) type shall be a 1 byte unsigned integer (uint8). c

**[PRS\_RECM\_00078]** d The bit encoding for the various status bits in the Monitor Dis-

• Bit 0 DIS: Monitor disabled status (0=not disabled,1=disabled)

Tabl[eTable](#page-56-7) [5.15](#page-56-7) illustrates the bit placement in the Monitor Disabled Status byte.

<span id="page-56-7"></span>**Monitor Disabled Status (TYP\_MON\_DIS\_STAT) Bit: 7 6 5 4 3 2 1 0 Short Name:** RESERVED DIS

**Table 5.15: Monitor Disabled Status Encoding**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

(STRCT\_MON\_DIS\_STAT) and represents the current Monitor Disabled status.

**[PRS\_RECM\_00101]** d If the DIS bit (bit '0') is not set, it shall be interpreted as meaning "not disabled". If the DIS bit is set, it shall be interpreted as meaning "disabled". c

<span id="page-57-0"></span>**5.7.6.3 Type IUMPR Fault Detected Status structure (STRCT\_FLT\_DET\_STAT)**

<span id="page-57-1"></span>**[PRS\_RECM\_00065]** d The IUMPR Fault Detect Status type (STRCT\_FLT\_DET\_STAT) is defined in [Table](#page-57-6) [5.16](#page-57-6) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**Table 5.16: IUMPR Fault Detect Status type (STRCT\_FLT\_DET\_STAT)**

The Fault Detected Status type is used in the IUMPR Fault Detected Status structure

**[PRS\_RECM\_00066]** d The size of the Fault Detected Status (TYP\_FLT\_DET\_STAT) type shall be a 1 byte unsigned integer (uint8). c*[\(SRS\\_RECM\\_00008,](#page-24-0)*

<span id="page-57-2"></span>**[PRS\_RECM\_00067]** d The bit encoding for the various status bits in the Fault Detected

• Bit 0 NUM: Numerator reported status (0=not reported,1=reported)

• Bit 1 DEN: Denominator reported status (0=not reported,1=reported)

<span id="page-57-7"></span>**Fault Detected Status (TYP\_FLT\_DET\_STAT) Bit: 7 6 5 4 3 2 1 0 Short Name:** RESERVED LCKD DEN NUM

**Table 5.17: Fault Detected Status Encoding**

<span id="page-57-3"></span>**[PRS\_RECM\_00102]** d If the NUM bit (bit '0') is not set, it shall be interpreted as meaning "not reported". If the NUM bit is set, it shall be interpreted as meaning "reported".

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

• Bit 2 LCKD: Locked status (0=not locked,1=locked)

Table [Table](#page-57-7) [5.17](#page-57-7) illustrates the bit placement in the Fault Detected Status byte.

<span id="page-57-5"></span>(STRCT\_FLT\_DET\_STAT) and represents the current Fault Detected status.

0 – 1 Identifier DTC Index Identifier (TYP\_DTC\_INDEX\_ID)

**5.7.6.3.1 Type Fault Detected Status (TYP\_FLT\_DET\_STAT)**

Status (TYP\_FLT\_DET\_STAT) type shall be defined as below:

• Bits 3–7 RESERVED: set to 0x00

(Index from Master Index List)

*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

*[SRS\\_RECM\\_00026\)](#page-25-0)*

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-57-4"></span>c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

58 of 73

<span id="page-57-6"></span>**Byte: Type: Field:**

2 Status TYP\_FLT\_DET\_STAT

**[PRS\_RECM\_00103]** d If the DIS bit (bit '0') is not set, it shall be interpreted as meaning "not reported". If the DIS bit is set, it shall be interpreted as meaning "reported". c

**[PRS\_RECM\_00104]** d If the LCKD bit (bit '2') is not set, it shall be interpreted as meaning "not locked". If the LCKD bit is set, it shall be interpreted as meaning "locked".

<span id="page-58-0"></span>**5.7.6.4 Type DTR Monitoring Data Status structure (STRCT\_DTR\_DATA\_STAT)**

<span id="page-58-1"></span>**[PRS\_RECM\_00084]** d The DTR Data Status type (STRCT\_DTR\_DATA\_STAT) is de-

**Table 5.18: DTR Data Status type (STRCT\_DTR\_DATA\_STAT)**

<span id="page-58-2"></span>**[PRS\_RECM\_00085]** d Type STRCT\_TEST\_RESULT shall consist of a one– dimensional array of data type unsigned integer (UINT) containing a Test Result value.

<span id="page-58-3"></span>**[PRS\_RECM\_00086]** d The size of the Type STRCT\_TEST\_RESULT array shall be

<span id="page-58-4"></span>**[PRS\_RECM\_00087]** d Type STRCT\_LOWER\_LIMIT shall consist of a one– dimensional array of data type unsigned integer (UINT) containing a Lower Limit value.

<span id="page-58-5"></span>**[PRS\_RECM\_00088]** d The size of the Type STRCT\_LOWER\_LIMIT array shall be

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

0 – 1 Identifier DTC Index Identifier (TYP\_DTC\_INDEX\_ID)

**5.7.6.4.2 Type Test Result Value structure (STRCT\_TEST\_RESULT)**

**5.7.6.4.3 Type Lower Limit Value structure (STRCT\_LOWER\_LIMIT)**

(Index from Master Index List)

<span id="page-58-6"></span>*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-58-7"></span>fined in [Table](#page-58-7) [5.18](#page-58-7) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

2 – 5 Status STRCT\_TEST\_RESULT 6 – 9 Status STRCT\_LOWER\_LIMIT 10 – 13 Status STRCT\_UPPER\_LIMIT 14 Status TYP\_DTR\_CTRL\_TYPE

**Byte: Type: Field:**

**5.7.6.4.1 DTR Data Status Data Types**

equal to 4 bytes. c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

equal to 4 bytes. c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

59 of 73

**5.7.6.4.3.1 Type Upper Limit Value structure (STRCT\_UPPER\_LIMIT)**

**5.7.6.4.3.2 Type DTR Control Type Value (TYP\_DTR\_CTRL\_TYPE)**

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

equal to 4 bytes. c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

range of values in the following table:

DEM\_DTR\_CTL\_INVISIBLE 0x04

<span id="page-59-6"></span>**Byte: Type: Field:**

0 – 15 Status STRCT\_CALID 16 – 19 Status STRCT\_CVN

c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

60 of 73

unsigned integer (uint8). c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**DTR Control Type: Value: Description:**

<span id="page-59-0"></span>**5.7.6.5 Vehicle Information (CAL–ID/CVN) Types**

<span id="page-59-2"></span>**[PRS\_RECM\_00089]** d Type STRCT\_UPPER\_LIMIT shall consist of a one– dimensional array of data type unsigned integer (UINT) containing a Upper Limit value.

<span id="page-59-3"></span>**[PRS\_RECM\_00090]** d The size of the Type STRCT\_UPPER\_LIMIT array shall be

<span id="page-59-4"></span>**[PRS\_RECM\_00091]** d The size of the TYP\_DTR\_CTRL\_TYPE type shall be a 1 byte

<span id="page-59-5"></span>**[PRS\_RECM\_00092]** d The Type TYP\_DTR\_CTRL\_TYPE shall contain one of the

DEM\_DTR\_CTL\_NO\_MIN 0x02 Values are reported, but minimum limit is not available (not

DEM\_DTR\_CTL\_RESET 0x03 Values are all ignored. External representation will be all

**Table 5.19: DTR Control Type**

**5.7.6.5.1 Type CAL–ID/CVN Values structure (STRCT\_CALID\_CVN\_STAT)**

<span id="page-59-1"></span>**[PRS\_RECM\_00068]** d The CAL–ID/CVN Values Status type (STRCT\_CALID\_CVN\_STAT) is defined in [Table](#page-59-6) [5.20](#page-59-6) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**Table 5.20: CAL–ID/CVN Values Status type (STRCT\_CALID\_CVN\_STAT)**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

valid); upper limit value is ignored.

valid); lower limit value is ignored.

view (tester) as if not integrated.

zeros as initialized (e.g. after fault clear)

Values are all ignored. This DTR is treated for the external

DEM\_DTR\_CTL\_NORMAL 0x00 Values are reported and regarded as valid test result. DEM\_DTR\_CTL\_NO\_MAX 0x01 Values are reported, but maximum limit is not available (not

**5.7.6.5.2 CAL–ID/CVN Values Data Types**

<span id="page-60-2"></span>*[SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-60-4"></span>*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-60-7"></span>ing sent.

61 of 73

bytes. c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

bytes. c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**5.7.6.5.2.1 Type Calibration–Identifier (STRCT\_CALID)**

**5.7.6.5.2.2 Type Calibration Verification Number (STRCT\_CVN)**

<span id="page-60-1"></span>**[PRS\_RECM\_00069]** d Type STRCT\_CALID shall consist of a one–dimensional array of data type unsigned integer (UINT) containing a Calibration Identification number. c*[\(](#page-23-1)*

**[PRS\_RECM\_00070]** d The size of the Type STRCT\_CALID array shall be equal to 16

<span id="page-60-3"></span>**[PRS\_RECM\_00071]** d Type STRCT\_CVN shall consist of a one–dimensional array of data type unsigned integer (UINT) containing a Calibration Verification Number. c

**[PRS\_RECM\_00072]** d The size of the Type STRCT\_CVN array shall be equal to 4

<span id="page-60-5"></span>**[PRS\_RECM\_00073]** d The Version Numbers Status type (STRCT\_VERS\_STAT) is

**Table 5.21: Version Numbers Status type (STRCT\_VERS\_STAT)**

The Version Number Types (TYP\_VERSION\_TYPE) used in the Type Version Numbers Status structure (STRCT\_VERS\_STAT) indicates the type of Version Number be-

**[PRS\_RECM\_00098]** d The size of the Version Number Types (TYP\_VERSION\_TYPE)

<span id="page-60-6"></span>**[PRS\_RECM\_00076]** d The Version Number Types (TYP\_VERSION\_TYPE) used in the Type Version Numbers Status structure (STRCT\_VERS\_STAT) shall be defined as

**Version Type (TYP\_VERSION\_TYPE)**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-60-0"></span>**5.7.6.6 Type Version Numbers Status structure (STRCT\_VERS\_STAT)**

(TYP\_VERSION\_TYPE)

2 – 3 Status Version Number (STRCT\_VERS\_NUM)

<span id="page-60-8"></span>defined in [Table](#page-60-8) [5.21](#page-60-8) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

0 – 1 Identifier Version Number type

**5.7.6.6.1 Type Version Type (TYP\_VERSION\_TYPE)**

field is 1 byte (uint8). c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-60-9"></span>in Tabl[eTable](#page-60-9) [5.22](#page-60-9) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**Byte: Type: Field:**

**Short name: Version Type: Value:** TYP\_VERS\_MASTER\_LIST Master List Version 0x0 TYP\_VERS\_RECM\_MODULE RecM Bus Protocol-compatible module version 0x1

**Table 5.22: Version Number Types definition**

<span id="page-61-3"></span>**[PRS\_RECM\_00099]** d Type STRCT\_VERS\_NUM shall consist of a one–dimensional array of data type unsigned integer (UINT) containing a Version Number. c

**[PRS\_RECM\_00100]** d The size of the Type STRCT\_VERS\_NUM array shall be equal

The Message Type type is used in the Message Type field which indicates the type of

**[PRS\_RECM\_00074]** d The size of the Message Type (TYP\_MSTP) field is 1 byte

**[PRS\_RECM\_00075]** d The Message Types (MSG\_TYPE) used for the various mes-

<span id="page-61-6"></span>**Message Type (TYP\_MSTP) Short name: Message Type: Value:** RECM\_MSG\_STAT\_HTBT Heartbeat Status message 0x0 RECM\_MSG\_STAT\_DTC DTC Status message 0x1 RECM\_MSG\_STAT\_MON\_DIS Monitor Disabled Status message 0x2 RECM\_MSG\_STAT\_FLT\_DET IUMPR Fault Detect Status message 0x3 RECM\_MSG\_STAT\_DTR\_DATA DTR Data status message 0x4 RECM\_MSG\_STAT\_CALID\_CVN Cal–ID & CVN Values status message 0x5 RECM\_MSG\_STAT\_MODE4\_RET Mode \$4 return value status message 0x6 RECM\_MSG\_STAT\_VERS Version numbers status message 0x7 RECM\_MSG\_MGMT\_MODE4\_NOT Mode \$4 command management message 0x8 RECM\_MSG\_MGMT\_SYNC\_ALL Synchronize All Diagnostics mgmt. message 0x9

**Table 5.23: Message Type Parameters definition**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

sages shall be defined as in Table [Table](#page-61-6) [5.23](#page-61-6) below: c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

**5.7.6.6.2 Type Version Number (STRCT\_VERS\_NUM)**

<span id="page-61-4"></span>*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

to 2 bytes. c*[\(SRS\\_RECM\\_00001\)](#page-23-1)*

<span id="page-61-1"></span>**5.8.1 Type Message Type (TYP\_MSTP)**

<span id="page-61-2"></span>(uint8). c*[\(SRS\\_RECM\\_00008,](#page-24-0) [SRS\\_RECM\\_00026\)](#page-25-0)*

<span id="page-61-0"></span>**5.8 Type Definitions**

<span id="page-61-5"></span>message being sent.

62 of 73

**alt**

**Comm. Stack**

module:

Error

Heartbeat

Received Message

Recm Protocol compatible

Initialization completed

RECM\_MSG\_STAT\_DTC

RECM\_MSG\_MGMT\_SYNC\_ALL

RECM\_MSG\_STAT\_VERS

RECM\_MSG\_STAT\_MON\_DIS

RECM\_MSG\_STAT\_FLT\_DET RECM\_MSG\_STAT\_CALID\_CVN

<span id="page-62-0"></span>**5.9 Sequence diagrams**

RECM\_MSG\_MGMT\_SYNC\_ALL

RECM\_MSG\_STAT\_VERS

RECM\_MSG\_STAT\_DTC

RECM\_MSG\_STAT\_MON\_DIS

RECM\_MSG\_STAT\_FLT\_DET RECM\_MSG\_STAT\_CALID\_CVN

63 of 73

<span id="page-62-2"></span>**5.9.1.1 D–OBD Scenario**

**RecM (Source)**

<span id="page-62-1"></span>**5.9.1 Process Synchronization Commands after Initialization**

**Comm. Stack**

SECONDARY PRIMARY

BUS

**Figure 5.9: Sequence diagram of Process Synchronize All Commands (D–OBD Scenario)**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

AUTOSAR FO Release 1.1.0

**RecM (Destination)**

Timeout Send Sync

Send Sync All Msg

Send Sync All Msg

All Msg

**alt**

**Comm. Stack**

module:

Error

Heartbeat

Received Message

Recm Protocol compatible

Initialization completed

RECM\_MSG\_STAT\_DTC

RECM\_MSG\_MGMT\_SYNC\_ALL

RECM\_MSG\_STAT\_VERS

RECM\_MSG\_STAT\_MON\_DIS

RECM\_MSG\_STAT\_FLT\_DET RECM\_MSG\_STAT\_CALID\_CVN

<span id="page-63-0"></span>**5.9.1.2 Thin–Client Scenario**

RECM\_MSG\_MGMT\_SYNC\_ALL

RECM\_MSG\_STAT\_VERS

RECM\_MSG\_STAT\_DTC

RECM\_MSG\_STAT\_MON\_DIS

RECM\_MSG\_STAT\_FLT\_DET RECM\_MSG\_STAT\_CALID\_CVN

**nario)**

64 of 73

**RecM (Source)**

EXTENDED DEPENDENT SECONDARY SECONDARY

**Comm. Stack**

BUS

**Figure 5.10: Sequence diagram of Process Synchronize All Commands (Thin–Client Sce-**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

AUTOSAR FO Release 1.1.0

**RecM (Destination)**

Timeout Send Sync

Send Sync All Msg

Send Sync All Msg

All Msg

Receive Mode \$4 notification

RECM\_MSG\_MGMT\_MODE4\_NOT

RECM\_MSG\_STAT\_MODE4\_RET

<span id="page-64-0"></span>**5.9.2 Process Mode \$04 Notification Commands**

**Comm. Stack**

RECM\_MSG\_MGMT\_MODE\$\_NOT

Process Mode \$4 notification

RECM\_MSG\_STAT\_MODE4\_RET

**RecM (Source)**

65 of 73

SECONDARY PRIMARY

**Comm. Stack**

BUS

**Figure 5.11: Sequence diagram of Process Mode \$04 Notification**

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

AUTOSAR FO Release 1.1.0

**RecM (Destination)**

> Process Mode \$4 Return Value

Send Mode \$4 notification

<span id="page-65-0"></span>**6 Configuration specification**

**Long name: Short name: Description:**

**Long name: Short name: Description:**

Client Identifier CLIENT\_ID Client ECU identifier RESERVED RESERVED Reserved for future use

> STATUS\_1– STATUS\_X

Client Identifier CLIENT\_ID Client ECU identifier

RESERVED RESERVED Reserved for future use

<span id="page-65-1"></span>**6.1 Status Messages**

<span id="page-65-4"></span>shown in Table [6.1.](#page-65-4)

Message Counter

Header

Tail

Header

Payload

Tail

66 of 73

<span id="page-65-2"></span>**6.1.1 Heartbeat Status Message**

<span id="page-65-3"></span>**6.1.2 Diagnostic Status Messages**

<span id="page-65-5"></span>message format shown in Table [6.2.](#page-65-5)

Status Field #1 – Status Field X

Message Counter

This chapter summarizes all of parameters that the RecM bus protocol uses.

The Heartbeat Status Message format (Heartbeat\_Status\_Array) message format is

Message Type MSG\_TYPE Message type = RECM\_MSG\_STAT\_HTBT

MSG\_CTR Message counter field

**Table 6.1: Heartbeat\_Status\_Array structure parameters**

The DTC Status (DTC\_Status\_Array), Monitor Disabled Status (Monitor\_Disabled\_Status\_Array), IUMPR Fault Detected Status (DTC\_Status\_Array) and DTR Data Status (DTR\_Data\_Status\_Array) messages all share the same

Message Type MSG\_TYPE Message type = RECM\_MSG\_STAT\_DTC

MSG\_CTR Message counter field

**Table 6.2: Diagnostic Status Array structure parameters**

— AUTOSAR CONFIDENTIAL —

or RECM\_MSG\_STAT\_MON\_DIS or RECM\_MSG\_STAT\_FLT\_DET

dependent upon message type)

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

Status Element Field (status structures are

RECM\_MSG\_STAT\_CALID\_CVN

RECM\_MSG\_STAT\_MODE4\_RET

TYP\_MODE4\_RET Return code resulting from Mode \$4 notification

<span id="page-66-0"></span>**6.1.3 Vehicle Information Values Status Message**

**Long name: Short name: Description:** Message Type MSG\_TYPE Message type =

Client Identifier CLIENT\_ID Client ECU identifier

**Long name: Short name: Description:** Message Type MSG\_TYPE Message type =

Client Identifier CLIENT\_ID Client ECU identifier

RESERVED RESERVED Reserved for future use

RESERVED RESERVED Reserved for future use CAL–ID Value STRCT\_CALID Calibration Identifier value

CVN Value STRCT\_CVN Calibration Verification Number value

MSG\_CTR Message counter field

The Mode \$4 Return Status Message format (Mode4\_Return\_Status\_Array) message

MSG\_CTR Message counter field

**Table 6.4: Mode4\_Return\_Status\_Array structure parameters**

The Version Numbers Status (Version\_Numbers\_Status\_Array) message format is

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

**Table 6.3: Vehicle\_Information\_Status\_Array structure parameters**

<span id="page-66-3"></span>format is shown in Table [6.3.](#page-66-3)

Header

Payload

Tail

Header

Payload

Tail

Message Counter

<span id="page-66-1"></span>**6.1.4 Mode \$4 Return Status Message**

<span id="page-66-2"></span>**6.1.5 Version Numbers Status Messages**

<span id="page-66-4"></span>format is shown in Table [6.4.](#page-66-4)

Mode \$4 return

Value

Message Counter

shown in Table [6.5.](#page-67-3)

67 of 73

The Vehicle Information Values Status (Vehicle\_Information\_Status\_Array) message

Versions Element Field (STRCT\_VERS\_STAT)

**Long name: Short name: Description:**

<span id="page-67-3"></span>Header

Payload

Tail

Header

Tail

Header

Tail

68 of 73

Message Counter

Message Counter

X

Message Counter

Versions Field #1 – Versions Field

<span id="page-67-0"></span>**6.2 Management Messages**

<span id="page-67-4"></span>format is shown in Table [6.6.](#page-67-4)

<span id="page-67-1"></span>**6.2.1 Mode \$4 Notification Management Message**

**Long name: Short name: Description:** Message Type MSG\_TYPE Message type =

<span id="page-67-2"></span>**6.2.2 Synchronize–All Management Message**

RESERVED RESERVED Reserved for future use

<span id="page-67-5"></span>tic\_Synchronize\_All\_Management\_Array) is shown in Table [6.7.](#page-67-5)

RESERVED RESERVED Reserved for future use

**Long name: Short name: Description:** Message Type MSG\_TYPE Message type =

Client Identifier CLIENT\_ID Client ECU identifier

VERSIONS\_1– VERSIONS\_X

RESERVED RESERVED Reserved for future use

Message Type MSG\_TYPE Message type = RECM\_MSG\_STAT\_VERS

MSG\_CTR Message counter field

**Table 6.5: Version\_Numbers\_Status\_Array structure parameters**

The Mode \$4 Notification Management (Mode4\_Not\_Management\_Array) message

MSG\_CTR Message counter field

**Table 6.6: Mode4\_Not\_Management\_Array structure parameters**

The Diagnostic Synchronize–All Management Message format (Diagnos-

MSG\_CTR Message counter field

**Table 6.7: Diagnostic\_Synchronize\_All\_Management\_Array structure parameters**

— AUTOSAR CONFIDENTIAL —

RECM\_MSG\_MGMT\_MODE4\_NOT

RECM\_MSG\_MGMT\_SYNC\_ALL

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-68-3"></span>**[PRS\_RECM\_00050]** d The Heartbeat Interval Time parameter, RecMTriggerTimeout, shall define the maximum allowable time interval, in milliseconds, between two messages sent on the network by a Source Role ECU. This parameter shall be configurable. c*[\(SRS\\_RECM\\_00004,](#page-24-1) [SRS\\_RECM\\_00013,](#page-25-6) [SRS\\_RECM\\_00031,](#page-25-1)*

<span id="page-68-4"></span>**[PRS\_RECM\_00079]** d The Sync–All Message Return Time parameter, SyncAllReturnTime, shall define the maximum time interval, in milliseconds, within which a Source Role ECU shall send all required messages in answer to a Synchronize–All management message. This parameter shall be configurable. c*[\(SRS\\_RECM\\_00004,](#page-24-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-68-0"></span>**6.3 Configuration Parameters**

*[SRS\\_RECM\\_00038,](#page-26-2) [SRS\\_RECM\\_00067\)](#page-27-6)*

<span id="page-68-2"></span>**6.3.2 Synchronize–All Message Return Time**

<span id="page-68-1"></span>**6.3.1 Heartbeat Interval Time**

*[SRS\\_RECM\\_00013\)](#page-25-6)*

69 of 73

<span id="page-69-0"></span>**6.4 Published Information**

None

70 of 73

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-70-0"></span>**7 Protocol usage and guidelines**

<span id="page-70-1"></span>**7.1 How–to and guidance for implementors**

TP interface to the RECM Bus Protocol compatible module.

<span id="page-70-2"></span>**7.2 Implementation examples for use cases**

pletely with this specification.

pendent Secondary ECU.

71 of 73

PduR module to be forwarded to the local Diagnostic Source ECU.

In an AUTOSAR implementation, all network-specific functionality (the specifics of networks like CAN, LIN, FlexRay or Ethernet) is handled outside of the RecM Bus Protocol. In a "classic" AUTOSAR ECU, the RecM Bus Protocol communication would be between a RecM Bus Protocol compatible module and the TP Interface of the PduR module. The PDU Router (PduR) module provides a network–independent upper–level

The RecM Bus Protocol compatible module in the local Diagnostic Source ECU sends RecM Bus Protocol diagnostic status messages to the PduR module to be forwarded to the remote Destination ECU. The RecM Bus Protocol compatible module in the remote Destination ECU sends RecM Bus Protocol diagnostic management messages to the

Although, this specification is intended to specify the RecM Bus Protocol communication between two AUTOSAR ECUs, the actual implementation in an ECU is, of course, not required to be realized with AUTOSAR modules. The Extended Dependent Secondary implementations will, in all probability, be mostly non-AUTOSAR modules. The only constraint is that ECUs that employ this bus protocol specification comply com-

Although some of the modules shown in the figures, diagrams and sequence diagrams are AUTOSAR classic platform modules, they can be interpreted to represent generic diagnostic management functionality (i.e.: SWC & Application –> generation; DEM –> processing; RecM & DCM –> communication, etc. of diagnostic status information).

In the Thin–client scenario, the Destination role section of the RecM Bus Protocol compatible module in a Secondary ECU receives RecM Bus Protocol diagnostic status messages from the PduR module which were received from a remote Extended De-

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

<span id="page-71-0"></span>**8 Related documentation**

<span id="page-71-1"></span>**8.1 Input documents**

AUTOSAR\_TR\_Glossary

<http://portal.osek-vdx.org/files/pdf/specs/>

<span id="page-71-4"></span>[3] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol

**Bibliography**

<span id="page-71-3"></span>[2] Communication

osekcom303.pdf

<span id="page-71-2"></span>[1] Glossary

72 of 73

<span id="page-72-0"></span>**8.2 Related standards and norms**

<span id="page-72-1"></span>**8.3 Related specification**

Not applicable.

Not applicable.

73 of 73

— AUTOSAR CONFIDENTIAL —

Document ID 812: AUTOSAR\_PRS\_RemoteEventCommunicationProtocol