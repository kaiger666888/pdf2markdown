• Replaced upper communications layers

<span id="page-0-0"></span>**Document Title** Specification of FlexRay Interface

**Document Change History**

by LSduR

• No content changes

• No content changes

L-SduLength

• Editorial changes

length LSdus

• Minor corrections

requirements

5

1 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

• Runtime error rollout

published

• Clarification on shortening of

• Added bus mirroring support

• Changed behavior for TxConflict

• UL\_TxConfirmation replaced with UL\_TriggerTransmit in affected

• Clarification on handling of dynamic

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 27

• New feature to get the "TxConflictState"

• Support for GlobalTimeSynchronization

• Added Chapter for Production Errors

• Removed chapter(s) on change

• Traceability requirements added

• Added User-defined communication

• API "FrIf\_GetCycleLength" added

• API "FrIf\_ReadCCConfig" added

• APIs FrIf\_EnableTransceiverWakeup / FrIf\_DisableTransceiverWakeup

• Configuration parameter "FrIfByteOrder"

• Introduce reliable TxConfirmation

• Unused bit handling reworked

• Several bug fixes

• Minor corrections

• Editorial changes

• Minor corrections

• Editorial Changes

• Minor corrections

• Editorial changes

documentation

• Several Bug fixes

• Editorial Changes

operations

removed

added

5

2 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

added

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1

2011-12-22 4.0.3

2010-09-30 3.1.5

• Added support for FlexRay 3.0 hardware

• Added functionalities to get detailed

• Added support for single/key-slot mode

• Added "cancel transmission" support

• Simplification of the FlexRay Interface State Machine due to the introduction of the new AUTOSAR SWS FlexRay State

• Cluster-based APIs were removed due to the introduced AUTOSAR SWS

• The FlexRay Interface does not initialize any other modules any more due to the introduction of the "flat initialization" for AUTOSAR release 3.0Document meta

(CCs and transceivers)

(error) information of the communications bus

• Legal disclaimer revised

• Legal disclaimer revised

• Correction of Figure 5.1

FlexRay State Manager

information extended

• "Advice" for users revised

• Legal disclaimer added

• Release Notes added

• Second Release

• Initial Release

3 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

• Small layout adaptations made

• "Revision Information" added

Manager

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2010-02-02 3.1.4

2008-08-13 3.1.1

2008-02-01 3.0.2

2007-12-21 3.0.1

2007-01-24 2.1.15

2006-05-16 2.0

2005-05-31 1.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-8-0) 9

[2 Acronyms and Abbreviations](#page-10-0) 11

[3 Related documentation](#page-11-0) 12

[4 Constraints and assumptions](#page-12-0) 13

[5 Dependencies to other modules](#page-13-0) 14

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

5 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

[7.1 FlexRay BSW Stack](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Indexing Scheme](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Principle](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Supported Indexed Resources](#page-23-0) . . . . . . . . . . . . . . . . . 24 [7.3 FlexRay Interface State Machine](#page-24-0) . . . . . . . . . . . . . . . . . . . . . 25 [7.3.1 FlexRay Interface Main Function](#page-25-0) . . . . . . . . . . . . . . . . 26 [7.4 Implementation Requirements](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.5 Configuration description](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6 Data Communication via FlexRay](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [7.6.1 PDU Packing, PDU update bits, and Frame Construction Plans](#page-29-1) 30 [7.6.2 Dynamic PDU length](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.6.3 AlwaysTransmit](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.6.4 Realization of the Time-Driven FlexRay Schedule](#page-32-1) . . . . . . 33 [7.6.4.1 FlexRay Job List](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.6.4.2 FlexRay Job List Execution Function](#page-34-0) . . . . . . . . . 35 [7.6.5 Communication Operations](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [7.6.5.1 TransmitWithDecoupledBufferAccess](#page-36-0) . . . . . . . . . 37

[3.1 Input documents & related standards and norms](#page-11-1) . . . . . . . . . . . . 12 [3.2 Related specification](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[4.1 Limitations](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [4.2 Applicability to car domains](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

[5.1 AUTOSAR Operating System](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 All Upper Layer AUTOSAR BSW Modules](#page-13-2) . . . . . . . . . . . . . . . . 14 [5.3 AUTOSAR LSdu-Router](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.4 AUTOSAR FlexRay Network Management](#page-14-0) . . . . . . . . . . . . . . . . 15 [5.5 AUTOSAR FlexRay Transport Protocol](#page-14-1) . . . . . . . . . . . . . . . . . . 15 [5.6 AUTOSAR Bus Mirroring](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.7 AUTOSAR FlexRay Driver](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.8 AUTOSAR FlexRay Transceiver Driver](#page-14-4) . . . . . . . . . . . . . . . . . . 15 [5.9 File Structure](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.9.1 Header File Structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . 16

[1.1 General Hints](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[7.6.5.2 ProvideTxConfirmation](#page-38-0) . . . . . . . . . . . . . . . . . 39 [7.6.5.3 ReceiveAndStore](#page-39-0) . . . . . . . . . . . . . . . . . . . . 40 [7.6.5.4 ProvideRxIndication](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [7.6.5.5 ReceiveAndIndicate](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [7.6.5.6 PREPARE\\_LPDU](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [7.6.5.7 FREE\\_OP\\_A](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [7.6.5.8 FREE\\_OP\\_B](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . 44 [7.6.6 Transmission with Immediate Buffer Access](#page-43-2) . . . . . . . . . . 44 [7.7 Error Classification](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.7.1 Development Errors](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [7.7.2 Runtime Errors](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.7.3 Production Errors](#page-45-2) . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.7.4 Extended Production Errors](#page-50-0) . . . . . . . . . . . . . . . . . . . 51

[8 API specification](#page-51-0) 52

6 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

[8.1 Imported types](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2 Type definitions](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.1 FrIf\\_ConfigType](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.2 FrIf\\_StateType](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.3 FrIf\\_StateTransitionType](#page-52-2) . . . . . . . . . . . . . . . . . . . . . 53 [8.3 Function definitions](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.1 FrIf\\_Init](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.3.2 FrIf\\_ControllerInit](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.3.3 FrIf\\_SetAbsoluteTimer](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.4 FrIf\\_EnableAbsoluteTimerIRQ](#page-56-0) . . . . . . . . . . . . . . . . . 57 [8.3.5 FrIf\\_AckAbsoluteTimerIRQ](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [8.3.6 FrIf\\_StartCommunication](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [8.3.7 FrIf\\_HaltCommunication](#page-59-0) . . . . . . . . . . . . . . . . . . . . . 60 [8.3.8 FrIf\\_AbortCommunication](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [8.3.9 FrIf\\_GetState](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.3.10 FrIf\\_SetState](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3.11 FrIf\\_SetWakeupChannel](#page-63-0) . . . . . . . . . . . . . . . . . . . . 64 [8.3.12 FrIf\\_SendWUP](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.13 FrIf\\_GetPOCStatus](#page-66-0) . . . . . . . . . . . . . . . . . . . . . . . 67 [8.3.14 FrIf\\_GetGlobalTime](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [8.3.15 FrIf\\_AllowColdstart](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [8.3.16 FrIf\\_GetMacroticksPerCycle](#page-69-0) . . . . . . . . . . . . . . . . . . 70 [8.3.17 FrIf\\_GetMacrotickDuration](#page-69-1) . . . . . . . . . . . . . . . . . . . 70 [8.3.18 FrIf\\_Transmit](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 71 [8.3.19 FrIf\\_SetTransceiverMode](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [8.3.20 FrIf\\_GetTransceiverMode](#page-73-0) . . . . . . . . . . . . . . . . . . . . 74 [8.3.21 FrIf\\_GetTransceiverWUReason](#page-75-0) . . . . . . . . . . . . . . . . . 76 [8.3.22 FrIf\\_ClearTransceiverWakeup](#page-76-0) . . . . . . . . . . . . . . . . . . 77 [8.3.23 FrIf\\_CancelAbsoluteTimer](#page-77-0) . . . . . . . . . . . . . . . . . . . 78 [8.3.24 FrIf\\_GetAbsoluteTimerIRQStatus](#page-78-0) . . . . . . . . . . . . . . . 79 [8.3.25 FrIf\\_DisableAbsoluteTimerIRQ](#page-79-0) . . . . . . . . . . . . . . . . . 80

[8.3.26 FrIf\\_GetCycleLength](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . 81 [8.4 Optional Function Definitions](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . 82 [8.4.1 FrIf\\_AllSlots](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [8.4.2 FrIf\\_GetChannelStatus](#page-82-0) . . . . . . . . . . . . . . . . . . . . . 83 [8.4.3 FrIf\\_GetClockCorrection](#page-83-0) . . . . . . . . . . . . . . . . . . . . . 84 [8.4.4 FrIf\\_GetSyncFrameList](#page-84-0) . . . . . . . . . . . . . . . . . . . . . 85 [8.4.5 FrIf\\_GetNumOfStartupFrames](#page-85-0) . . . . . . . . . . . . . . . . . 86 [8.4.6 FrIf\\_GetWakeupRxStatus](#page-86-0) . . . . . . . . . . . . . . . . . . . . 87 [8.4.7 FrIf\\_CancelTransmit](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . 88 [8.4.8 FrIf\\_DisableLPdu](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . . 89 [8.4.9 FrIf\\_GetTransceiverError](#page-89-0) . . . . . . . . . . . . . . . . . . . . 90 [8.4.10 FrIf\\_EnableTransceiverBranch](#page-90-0) . . . . . . . . . . . . . . . . . 91 [8.4.11 FrIf\\_DisableTransceiverBranch](#page-92-0) . . . . . . . . . . . . . . . . . 93 [8.4.12 FrIf\\_ReconfigLPdu](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.4.13 FrIf\\_GetNmVector](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . 96 [8.4.14 FrIf\\_GetVersionInfo](#page-96-0) . . . . . . . . . . . . . . . . . . . . . . . 97 [8.4.15 FrIf\\_ReadCCConfig](#page-96-1) . . . . . . . . . . . . . . . . . . . . . . . 97 [8.4.16 FrIf\\_EnableBusMirroring](#page-97-0) . . . . . . . . . . . . . . . . . . . . 98 [8.5 Interrupt Service Routines](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . . . 99 [8.5.1 FrIf\\_JobListExec\\_<FrIfCluster.ShortName>](#page-98-1) . . . . . . . . . . 99 [8.6 Callback notifications](#page-99-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.6.1 FrIf\\_CheckWakeupByTransceiver](#page-99-1) . . . . . . . . . . . . . . . 100 [8.7 Scheduled functions](#page-100-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.7.1 FrIf\\_MainFunction\\_<FrIfCluster.ShortName>](#page-100-1) . . . . . . . . . 101 [8.8 Expected interfaces](#page-101-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 102 [8.8.1 Mandatory Interfaces](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . 102 [8.8.2 Optional Interfaces](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . 103 [8.8.3 Configurable Interfaces](#page-104-0) . . . . . . . . . . . . . . . . . . . . . 105 [8.8.3.1 <Free\\_Op\\_A>](#page-104-1) . . . . . . . . . . . . . . . . . . . . . . 105 [8.8.3.2 <Free\\_Op\\_B>](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . 106 [8.8.3.3 <UL\\_TxConflictNotification>](#page-105-1) . . . . . . . . . . . . . . 106

[9 Sequence diagrams](#page-106-0) 107

[10 Configuration specification](#page-115-0) 116

7 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

[10.1 How to read this chapter](#page-115-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2 Containers and configuration parameters](#page-115-2) . . . . . . . . . . . . . . . . . 116

[9.1 Data Transmission](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [9.1.1 TransmitWithImmediateBufferAccess](#page-106-2) . . . . . . . . . . . . . 107 [9.1.2 TransmitWithDecoupledBufferAccess](#page-107-0) . . . . . . . . . . . . . 108 [9.1.3 ProvideTxConfirmation](#page-108-0) . . . . . . . . . . . . . . . . . . . . . 109 [9.2 Data Reception](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 110 [9.2.1 ReceiveAndIndicate](#page-109-1) . . . . . . . . . . . . . . . . . . . . . . . 110 [9.2.2 ReceiveAndStore](#page-110-0) . . . . . . . . . . . . . . . . . . . . . . . . 111 [9.2.3 ProvideRxIndication](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . . 112 [9.2.4 Cancel Transmission](#page-112-0) . . . . . . . . . . . . . . . . . . . . . . 113 [9.3 Prepare LPDU](#page-114-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115

[10.2.1 FrIf](#page-115-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.2 FrIfGeneral](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [10.2.3 FrIfCluster](#page-129-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130 [10.2.4 FrIfController](#page-145-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 146 [10.2.5 FrIfTransceiver](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.6 FrIfLPdu](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 151 [10.2.7 FrIfFrameTriggering](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . . 152 [10.2.8 FrIfJobList](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 157 [10.2.9 FrIfJob](#page-159-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 160 [10.2.10 FrIfCommunicationOperation](#page-160-0) . . . . . . . . . . . . . . . . . . 161 [10.2.11 FrIfFrameStructure](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . 164 [10.2.12 FrIfPdusInFrame](#page-164-0) . . . . . . . . . . . . . . . . . . . . . . . . . 165 [10.2.13 FrIfPdu](#page-166-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [10.2.14 FrIfTxPdu](#page-166-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 167 [10.2.15 FrIfRxPdu](#page-170-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 171 [10.2.16 FrIfPduDirection](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.17 FrIfConfig](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.18 FrIfClusterDemEventParameterRefs](#page-172-0) . . . . . . . . . . . . . . 173 [10.2.19 FrIfFrameTriggeringDemEventParameterRefs](#page-176-0) . . . . . . . . . 177 [10.3 Published Information](#page-177-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 178

[A Not applicable requirements](#page-178-0) 179

[B Change history of AUTOSAR traceable items](#page-179-0) 180

[lease R23-11](#page-179-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [B.1.1 Added Specification Items in R23-11](#page-179-2) . . . . . . . . . . . . . . 180 [B.1.2 Changed Specification Items in R23-11](#page-179-3) . . . . . . . . . . . . 180 [B.1.3 Deleted Specification Items in R23-11](#page-179-4) . . . . . . . . . . . . . 180

[lease R24-11](#page-179-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 [B.2.1 Added Specification Items in R24-11](#page-179-6) . . . . . . . . . . . . . . 180 [B.2.2 Changed Specification Items in R24-11](#page-179-7) . . . . . . . . . . . . 180 [B.2.3 Deleted Specification Items in R24-11](#page-180-0) . . . . . . . . . . . . . 181

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-179-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-179-5)

8 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-8-0"></span>**1 Introduction and functional overview**

Basic Software module "FlexRay Interface".

hardware-specific Driver modules.

troller(s) and the FlexRay Transceiver(s).

knowledge of the underlying hardware.

• start/halt/abort communication

• data transmission (sending and reception)

• FlexRay specific functions (e.g. send wake-up pattern)

groups of functions:

• initialization

Interface:

system.

This specification specifies the functionality, API and the configuration of the AUTOSAR

In the AUTOSAR Layered Software Architecture Layered Software Architecture, the FlexRay Interface belongs to the ECU Abstraction Layer, or more precisely, to the Communication Hardware Abstraction. This indicates the main task of the FlexRay

Provide to upper layers an abstract interface to the FlexRay Communication System. At least as far as data transmission (i.e. data sending and reception) is concerned, this interface shall be uniform for all bus systems in Autosar (FlexRay, CAN, LIN). Thus, the upper layer (Communication Services like PDU Router, Transport Protocol, and Network Management and others) may access all underlying bus systems for data transmission in a uniform manner. The configuration of the FlexRay Interface however is bus-specific, since it takes into account the specific features of the communication

The FlexRay Interface does not directly access the FlexRay hardware (FlexRay Communication Controller and FlexRay Transceiver), but by means of one or more

In order to access the FlexRay Communication Controller(s), the FlexRay Interface uses one or multiple FlexRay Driver modules, which abstract the specific features and

Likewise, in order to access the FlexRay Transceiver(s), the FlexRay Interface shall use one or multiple FlexRay Transceiver Driver module(s), which abstract the specific

Therefore, the FlexRay Interface executable code (however, not the configuration used during runtime) shall be completely independent of the FlexRay Communication Con-

Note: The FlexRay Interface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the FlexRay Interface can be carried out without modifying any source code. Thus, the configuration of the FlexRay Interface can be carried out largely without detailed

The FlexRay Interface provides to upper layer AUTOSAR BSW modules the following

9 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

interfaces (CHI) of the respective FlexRay Communication Controller(s).

features and interfaces of the respective FlexRay Transceiver(s)

• set operation mode

• get status information

• various timer functions

In general, the FlexRay Interface has no knowledge of the origin of a PDU passed to it

Therefore, throughout this document, the term "PDU" is being used for PDUs originat-

In addition to the above-mentioned AUTOSAR BSW modules, the FrIf shall, with the functionality described within the specification in hand, also support other non-AUTOSAR upper layer software modules (Complex Drivers), provided that these modules interact with the FrIf in the same manner as the upper layer AUTOSAR BSW

Throughout this document, several scenarios for changing configuration data are men-

face, since the code generation depends on this setting.

• "pre compile time" = carried out before compiling the code of the FlexRay Inter-

• "at system configuration time" = static configuration parameters stored in the Flex Ray Interface; may be defined after compilation of the code of the FlexRay Interface ("link time" or "post build time"), but have to be defined before the first

• "during runtime" = dynamically switching (in POC:normal active state of the Flex Ray CC, if supported) between different configuration parameter sets stored in the static configuration of the FlexRay Interface, or the FlexRay Driver, respec-

Everything not explicitly mentioned in this document, should be considered as

10 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

• AUTOSAR Com (I-PDU) via the PDU-Router, or

• AUTOSAR FlexRay TP (N-PDU), or

• AUTOSAR FlexRay NM

tioned. They are being used as follows:

execution of the FlexRay Interface code.

• AUTOSAR XCP

modules.

tively.

implementation-specific.

<span id="page-9-0"></span>**1.1 General Hints**

in an API service call.

ing from or sent to:

<span id="page-10-0"></span>**2 Acronyms and Abbreviations**

Acronym: Description:

CDD Complex Driver

BSW (AUTOSAR) Basic Software CAS Collision Avoidance Symbol

ISR Interrupt Service Routine

MCG Module Configuration Generator PduR PDU Router (AUTOSAR BSW module)

POC Protocol Operation Control WUDOP Wake-Up During Operation

WUP Wake-Up Pattern WUS Wake-Up Symbol

Abbreviation: Description:

N/A not applicable

i.e. [lat.] id est = [eng.] that is

e.g. [lat.] exempli gratia = [eng.] for example

CC (FlexRay) Communication Controller

CHI Controller Host Interface of a FlexRay CC COM Communication (AUTOSAR BSW module)

ComM Communication Manager (AUTOSAR BSW module) DEM Diagnostic Event Manager (AUTOSAR BSW module) DET Default Error Tracer (AUTOSAR BSW module) FrIf FlexRay Interface (AUTOSAR BSW module)

FrNm FlexRay Network Management (AUTOSAR BSW module) FrTp FlexRay Transport Layer (AUTOSAR BSW module)

LSduR Data link layer service data unit Router (AUTOSAR BSW

System Designer The person responsible for the configuration of all system

11 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

module)

in time.

parameters that do not influence the executable code itself (i.e. the sequence of instructions executed during runtime), but the data used to configure which operations this executable code performs on which data and at which points

The following acronyms and abbreviations are used throughout this document:

<span id="page-11-0"></span>**3 Related documentation**

<span id="page-11-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-5"></span><span id="page-11-4"></span>[2] FlexRay Communications System Protocol Specification V3.0

<span id="page-11-3"></span>[1] General Specification of Basic Software Modules

[3] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-11-8"></span>[6] FlexRay Communications System Protocol Specification V2.1

AUTOSAR provides a General Specification on Basic Software modules [\[1,](#page-11-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

12 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-11-6"></span>[4] Requirements on FlexRay

<http://www.flexray.com/>

<span id="page-11-2"></span>**3.2 Related specification**

General], which is also valid for FrIf.

quired specification for FrIf.

AUTOSAR\_CP\_RS\_FlexRay

<span id="page-11-7"></span>[5] Layered Software Architecture

<span id="page-12-0"></span>**4 Constraints and assumptions**

The FlexRay BSW modules are only able to handle a single thread of execution per Cluster. The execution for a particular Cluster must not be pre-empted by itself for the same Cluster. The same applies to the execution of the FlexRay Job List Execution

It is not possible to transmit signals, PDUs, and/or L-SDUs, which exceed the available buffer size of the used FlexRay CC during normal operation. Longer signals, PDUs,

Note: The FlexRay Interface does not make any PDU payload-dependent routing de-

Note: In order for the AUTOSAR FlexRay BSW (FrIf and FlexRay Driver) modules to be able to control a FlexRay CC, this CC must allow for configuring its transmit/ receive buffers to support the Cycle Counter Filter Criterion / (Support of Slot/Cycle

For 3.0 FlexRay Hardware, the Cycle Counter Filtering shall be possible as described

The FlexRay BSW Stack can be used wherever high data rates and fault tolerant communication (in conjunction with AUTOSAR COM) are required. Of course, it can also be used for less-demanding use cases, i.e. for low data rates or non-fault-tolerant communication. Furthermore, it enables the synchronized operation of several ECUs

13 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

in [\[2,](#page-11-4) FlexRay Communications System Protocol Specification V3.0]

and/or L-SDUs have to be transmitted using the FlexRay Transport Protocol.

For 2.1 FlexRay Hardware, the following Cycle Counter Filtering is possible

<span id="page-12-1"></span>**4.1 Limitations**

Function.

cisions.

Muliplexing)

Cycle Number = (B + n \* 2R)mod64

• Base Cycle B ∈ [0 ... 63]

• Variable n = 0 ... 63

• B < 2R

within a car.

• Cycle Repetition 2R ; R ∈ [0 ... 6]

<span id="page-12-2"></span>**4.2 Applicability to car domains**

with exactly one tuple of values for B and 2R, where:

<span id="page-13-0"></span>**5 Dependencies to other modules**

<span id="page-13-2"></span>**5.2 All Upper Layer AUTOSAR BSW Modules**

dThere is one dedicated FlexRay Job List Execution Function for each FlexRay Clus-

dThe FlexRay Interface module shall execute the Flexray Job List Execution Function.c

Note: It is up to the implementer whether the FlexRay Job List Execution Functions run

dThe calling of the FlexRay Job List Execution Function by the FlexRay Interface module synchronously to the FlexRay Global Time shall ensure that both the indication (to an upper layer BSW module) of received data and the request (to an upper layer BSW

Rationale for [\[SWS\\_FrIf\\_05148\]](#page-13-4): If the respective upper layer BSW module does not operate synchronously to the FlexRay Global Time, these occurrences are asyn-

The FrIf module declares and calls some callback functions of the LSdu-Router in order

14 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

module) for data to be sent occur synchronously to the FlexRay Global Time.c

dThe FlexRay Interface module shall ensure data consistency in its buffers.c

<span id="page-13-1"></span>**5.1 AUTOSAR Operating System**

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-17-0)

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-17-0)

*Upstream requirements:* [SRS\\_Fr\\_05000](#page-17-1)

*Upstream requirements:* [SRS\\_BSW\\_00426](#page-17-2)

<span id="page-13-3"></span>**5.3 AUTOSAR LSdu-Router**

chronous to the code execution of this BSW module.

to confirm transmission and notify reception of L-SDUs.

in a task context or in an ISR.

<span id="page-13-5"></span>**[SWS\_FrIf\_05099]**

<span id="page-13-6"></span>**[SWS\_FrIf\_05100]**

<span id="page-13-7"></span>**[SWS\_FrIf\_05050]**

<span id="page-13-4"></span>**[SWS\_FrIf\_05148]**

ter.c

<span id="page-14-0"></span>**5.4 AUTOSAR FlexRay Network Management**

<span id="page-14-1"></span>**5.5 AUTOSAR FlexRay Transport Protocol**

spective FlexRay Driver with the appropriate parameters.

<span id="page-14-4"></span>**5.8 AUTOSAR FlexRay Transceiver Driver**

<span id="page-14-2"></span>**5.6 AUTOSAR Bus Mirroring**

module to acquire the network state.

<span id="page-14-3"></span>**5.7 AUTOSAR FlexRay Driver**

sarily synchronous to the FlexRay Interface.

of the FlexRay Communication System).

The FrIf module declares and calls some callback functions of the FlexRay Network

The FrIf module declares and calls some callback functions of the FlexRay Transport

The FrIf module calls a callback function of the Bus Mirroring module in order to report received and transmitted frames, which in turn calls some service functions of the FrIf

The FrIf module has a tight relation to the FlexRay Driver since many of the FlexRayrelated services offered by the FrIf module to upper layer BSW modules are actually carried out by the FlexRay Driver BSW module. For those services, the FrIf module mainly performs only an abstraction of the communication hardware specific information (e.g. the topology of the FlexRay Communication System) and then calls the re-

The FlexRay Driver module has to be the only BSW module which has to run neces-

The FrIf module has a tight relation to the FlexRay Transceiver Driver since calls of API services of the FlexRay Transceiver Driver are also routed through the FrIf module in order to abstract the communication hardware specific information (e.g. the topology

15 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Management in order to confirm transmission and notify reception of PDUs.

Protocol in order to confirm transmission and notify reception of PDUs.

<span id="page-15-0"></span>**5.9 File Structure**

Software Modules].

<span id="page-15-4"></span>**[SWS\_FrIf\_05087]**

<span id="page-15-2"></span>**[SWS\_FrIf\_05090]**

<span id="page-15-3"></span>**[SWS\_FrIf\_05095]**

IfBusMirroringSupport).c

<span id="page-15-1"></span>**5.9.1 Header File Structure**

*Upstream requirements:* [SRS\\_BSW\\_00426](#page-17-2)

fication of Basic Software Modules].c

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-16-1)

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-16-1)

Please refer to the chapter "Header file structure" in [\[1,](#page-11-3) General Specification of Basic

dThe FrIf module source code file(s) shall include SchM\_FrIf.h if data consistency mechanisms of the BSW scheduler are required as described in [\[1,](#page-11-3) General Speci-

dThe header file FrIf.h shall contain a software and specification version number.c

dMirror.h contains the declaration of the API service the Bus Mirroring module offers to the FlexRay Interface. This header is only included if Bus Mirroring is enabled (see Fr

16 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

[\[SWS\\_FrIf\\_05090\]](#page-15-2) [\[SWS\\_FrIf\\_05095\]](#page-15-3)

[\[SWS\\_FrIf\\_05003\]](#page-53-2)

[\[SWS\\_FrIf\\_05107\]](#page-22-0)

[\[SWS\\_FrIf\\_05089\]](#page-28-2)

[\[SWS\\_FrIf\\_05089\]](#page-28-2)

[\[SWS\\_FrIf\\_05001\]](#page-51-3)

[\[SWS\\_FrIf\\_05006\]](#page-59-1)

[\[SWS\\_FrIf\\_05078\]](#page-28-3)

[\[SWS\\_FrIf\\_05069\]](#page-28-4)

[\[SWS\\_FrIf\\_05001\]](#page-51-3)

[\[SWS\\_FrIf\\_05001\]](#page-51-3)

[\[SWS\\_FrIf\\_05003\]](#page-53-2)

[\[SWS\\_FrIf\\_05283\]](#page-25-1)

[\[SWS\\_FrIf\\_05036\]](#page-75-1)

5

17 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-16-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

provide a hardware abstraction layer

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

Modules shall use only AUTOSAR data types instead of native C data

<span id="page-16-8"></span>**[SRS\_BSW\_00334]** Machine readable module description [\[SWS\\_FrIf\\_05089\]](#page-28-2)

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

pre-compile configuration

constants shall be placed and organized in a standard type header

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

able to initialize variables and hardware in a separate initialization

<span id="page-16-1"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-16-12"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-2"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-16-6"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-16-11"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

<span id="page-16-14"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

even mixed

<span id="page-16-5"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-16-4"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-16-9"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-16-10"></span>**[SRS\_BSW\_00353]** All integer type definitions of target

header

<span id="page-16-3"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-16-15"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-16-13"></span>**[SRS\_BSW\_00358]** The return type of init() functions

pre-compile-time

<span id="page-16-7"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

not fulfilled by this document.

The following tables reference the requirements specified in [\[3,](#page-11-5) SRS BSW General] and [\[4,](#page-11-6) SRS Flex Ray] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

4

[\[SWS\\_FrIf\\_05001\]](#page-51-3)

[\[SWS\\_FrIf\\_05069\]](#page-28-4)

[\[SWS\\_FrIf\\_05003\]](#page-53-2)

[\[SWS\\_FrIf\\_05002\]](#page-96-2)

[\[SWS\\_FrIf\\_05002\]](#page-96-2)

[\[SWS\\_FrIf\\_05003\]](#page-53-2)

[\[SWS\\_FrIf\\_05119\]](#page-25-2)

[\[SWS\\_FrIf\\_05050\]](#page-13-7)

[\[SWS\\_FrIf\\_05003\]](#page-53-2)

[\[SWS\\_FrIf\\_05005\]](#page-58-1)

[\[SWS\\_FrIf\\_05007\]](#page-60-1)

[\[SWS\\_FrIf\\_05011\]](#page-65-1)

[\[SWS\\_FrIf\\_05014\]](#page-66-1)

[\[SWS\\_FrIf\\_05063\]](#page-36-1)

[\[SWS\\_FrIf\\_05034\]](#page-72-1)

[\[SWS\\_FrIf\\_05061\]](#page-43-3)

[\[SWS\\_FrIf\\_05054\]](#page-29-2)

[\[SWS\\_FrIf\\_05006\]](#page-59-1)

5

18 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

[\[SWS\\_FrIf\\_05004\]](#page-54-1) [\[SWS\\_FrIf\\_05117\]](#page-24-1)

[\[SWS\\_FrIf\\_05087\]](#page-15-4) [\[SWS\\_FrIf\\_05148\]](#page-13-4)

[\[SWS\\_FrIf\\_05099\]](#page-13-5) [\[SWS\\_FrIf\\_05100\]](#page-13-6)

[\[SWS\\_FrIf\\_05053\]](#page-23-1) [\[SWS\\_FrIf\\_05111\]](#page-23-2) [\[SWS\\_FrIf\\_05112\]](#page-23-3) [\[SWS\\_FrIf\\_05113\]](#page-23-4)

**Requirement Description Satisfied by**

post-build configuration

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

consistency of data which is shared

processing functions for read/receive and write/transmit data path

to communicate with at least four Flex Ray CCs via the appropriate FlexRay

<span id="page-17-3"></span>**[SRS\_Fr\_05010]** Each PDU shall have one PDU-ID [\[SWS\\_FrIf\\_05052\]](#page-20-0)

software interface to start-up a

software interface to send a wake-up pattern on a channel or CC

FlexRay communication system

switching from one configuration to another one in Normal Active Mode

Interface shall be done at System

Transceiver shall be set

Configuration Time

be halted when wanted

specific FlexRay CC

be aborted when wanted

between BSW modules

<span id="page-17-10"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

<span id="page-17-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-17-20"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-17-21"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-17-12"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-17-2"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-17-0"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-17-1"></span>**[SRS\_Fr\_05000]** Synchronous SW Modules shall be supported

<span id="page-17-4"></span>**[SRS\_Fr\_05007]** The FlexRay Interface shall be able

Driver(s)

<span id="page-17-14"></span>**[SRS\_Fr\_05015]** The FlexRay Interface shall provide a

<span id="page-17-16"></span>**[SRS\_Fr\_05016]** A FlexRay CC Communication shall

<span id="page-17-17"></span>**[SRS\_Fr\_05018]** The FlexRay Interface shall provide a

<span id="page-17-18"></span>**[SRS\_Fr\_05022]** FlexRay CC POC Status shall be available

<span id="page-17-8"></span>**[SRS\_Fr\_05027]** A PDU shall be transmitted via the

<span id="page-17-5"></span>**[SRS\_Fr\_05031]** A FlexRay CC shall be initialized and configured

<span id="page-17-19"></span>**[SRS\_Fr\_05039]** The Operation Mode of a FlexRay

<span id="page-17-9"></span>**[SRS\_Fr\_05042]** The FlexRay Interface shall allow

<span id="page-17-15"></span>**[SRS\_Fr\_05063]** A FlexRay CC Communication shall

<span id="page-17-7"></span>**[SRS\_Fr\_05056]** Configuration of the FlexRay

<span id="page-17-13"></span>**[SRS\_Fr\_05013]** The local Memory Space shall be initialized

implementation

<span id="page-17-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

4

**Table 6.1: Requirements Tracing**

19 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

[\[SWS\\_FrIf\\_05060\]](#page-21-0)

[\[SWS\\_FrIf\\_05057\]](#page-23-5)

[\[SWS\\_FrIf\\_05056\]](#page-30-0)

[\[SWS\\_FrIf\\_05058\]](#page-36-2)

[\[SWS\\_FrIf\\_05035\]](#page-73-1)

[\[SWS\\_FrIf\\_05036\]](#page-75-1)

[\[SWS\\_FrIf\\_05039\]](#page-76-1)

[\[SWS\\_FrIf\\_05062\]](#page-40-1)

**Requirement Description Satisfied by**

assigned to FlexRay Driver.

to communicate with at least four Flex

PDU transmission buffer queues

FlexRay Transceiver device shall be

Transceiver shall be available

Transceiver shall be cleared if

communication system shall be

<span id="page-18-0"></span>**[SRS\_Fr\_05096]** Communication controllers shall be

<span id="page-18-1"></span>**[SRS\_Fr\_05097]** The FlexRay Interface shall be able

<span id="page-18-2"></span>**[SRS\_Fr\_05126]** PDU Update/Valid Information shall be handled

<span id="page-18-3"></span>**[SRS\_Fr\_05130]** The FlexRay Interface shall support

<span id="page-18-5"></span>**[SRS\_Fr\_05157]** The Operation Mode of a FlexRay

<span id="page-18-6"></span>**[SRS\_Fr\_05158]** The wake-up reason of a specific

<span id="page-18-7"></span>**[SRS\_Fr\_05161]** Pending Wake-up Events of a

<span id="page-18-4"></span>**[SRS\_Fr\_05170]** PDUs received via the FlexRay

available

necessary

retrieved

Ray Drivers

<span id="page-19-0"></span>**7 Functional specification**

As part of the AUTOSAR Layered Software Architecture according to [Figure](#page-19-4) [7.1,](#page-19-4) the FlexRay BSW modules also form a layered software stack. [\[5,](#page-11-7) AU-TOSAR\_EXP\_LayeredSoftwareArchitecture] depicts the basic structure of this FlexRay BSW stack. The FrIf module accesses several CCs using the FlexRay Driver layer, which can be made up of several FlexRay Drivers modules. The FlexRay Transceivers are not shown in this figure; however, the structure that applies to the FlexRay Drivers and the FlexRay CCs analogously applies to the FlexRay Transceiver Drivers and the

<span id="page-19-4"></span>**Figure 7.1: Basic Structure of the FlexRay Bsw Stack**

Most of the FrIf module's API services used for accessing the numerous (hardware and software) resources [1](#page-19-5) map to corresponding API services of the underlying Flex

20 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Ray Driver(s), or FlexRay Transceiver Driver(s), respectively.

<span id="page-19-1"></span>**7.1 FlexRay BSW Stack**

FlexRay Transceivers.

<span id="page-19-2"></span>**7.2 Indexing Scheme**

<span id="page-19-5"></span><sup>1</sup>E.g. timers, configuration data sets, etc.

<span id="page-19-3"></span>**7.2.1 Principle**

In order to select those resources spread over the various entities [2](#page-20-1) accessed via the FrIf module, the FlexRay-related AUTOSAR BSW modules use an indexing scheme

Definition ControllerIndex: The ConctrollerIndex is an abstract, unique, zero-based consecutive index to achieve the abstraction of the FlexRay Communication Con-

Definition ClusterIndex: The ClusterIndex is an abstract, unique, zero-based consecutive index to achieve the abstraction of the FlexRay Clusters, independent of their type,

Definition ChannelIndex: The ChannelIndex has either the value FR\_CHANNEL\_A or FR\_CHANNEL\_B. In combination with the ControlerIndex, the corresponding FlexRay

dThe FrIf module shall achieve the abstraction (of the CCs and Drivers) by providing to the upper layer BSW modules an abstract, unique, zero-based consecutive index for

Rationale: The FrIf module achieves the abstraction (of the CCs and Drivers) by pro-

The FrIf module API service uses the abstract index passed to it by the upper layer

• the function pointer to a corresponding lower layer BSW module's API service from a static configuration data table containing function pointers to all API ser-

• the translated index used in the call to the lower layer BSW module's API service

Since this static configuration data table contains function pointers to the lower layer BSW module's API services, it obviously has to be linked against the linked and located

The FrIf module then calls the corresponding lower layer BSW module's API service

The function descriptions in [Chapter](#page-51-0) [8](#page-51-0) specify the required calls of corresponding lower

<span id="page-20-1"></span><sup>2</sup>FlexRay Drivers, FlexRay Communication Controllers, FlexRay Transceiver Drivers, and FlexRay

21 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

via the function pointer and passes the translated index in the API call.

each sort of resource, independent of their type, location, and access method.c

vices of all lower layer BSW modules called by the FrIf module, and

that is exemplarily described in [Figure](#page-21-1) [7.2](#page-21-1) and [Figure](#page-22-1) [7.3.](#page-22-1)

location, and access method.

*Upstream requirements:* [SRS\\_Fr\\_05010](#page-17-3)

Transceiver is identified.

BSW module to retrieve:

Transceivers

<span id="page-20-0"></span>**[SWS\_FrIf\_05052]**

trollers, independent of their type, location, and access method.

viding these abstract indices to the upper layer BSW modules.

from a static configuration data table.

code of the lower layer BSW modules.

layer BSW module's API services in detail.

<span id="page-21-1"></span>**Figure 7.2: CC Indexing Scheme of the FlexRay Interface**

dIn order to abstract for upper layer BSW modules the various CCs, which the FrIf module controls via the FlexRay Driver modules, the FrIf module offers an abstract, unique, zero-based consecutive index FrIfCtrlIdx as configuration parameter, which maps to a tuple of FlexRay Driver API Service function pointer and CC index Fr\_Ctrl

22 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-21-0"></span>**[SWS\_FrIf\_05060]**

Idx.c

*Upstream requirements:* [SRS\\_Fr\\_05096](#page-18-0)

<span id="page-22-1"></span>**Figure 7.3: Flexray Transceiver Indexing Scheme of the FlexRay Interface**

In order to abstract for upper layer BSW modules the various FlexRay Transceiver modules, which the FrIf module accesses via the FlexRay Transceiver Driver modules, the FrIf module takes advantage of the fact that each FlexRay Transceiver module is

Therefore, the FrIf module abstracts the various FlexRay Transceivers by a combination of the two indices FrIf\_CtrlIdx (Controller Index) and FrIf\_ChnlIdx (Channel Index) and maps this to a tuple of FlexRay Transceiver Driver API Service function pointer and

The function descriptions in [Chapter](#page-51-0) [8](#page-51-0) specify the required mapping of upper layer BSW module's parameters to corresponding lower layer BSW module's API services

dBesides hardware and software resources, the FrIf module also numbers the logical structure elements presented by FlexRay with an abstract, unique, zero-based consec-

The static configuration data of the FrIf module contains a data structure that specifies which FlexRay CC modules and which FlexRay Transceiver modules are connected to which Clusters, or in other words, that maps each value of FrIf\_ClstIdx to (one, or in

23 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

general) a set of values for FrIf\_CtrlIdx and tuples of (FrIfCtrlIIdx, FrIf\_ChnlIdx).c

unambiguously assigned to a specific Channel on a specific FlexRay CC.

FlexRay Transceiver index FrTrcv\_TrcvIdx. (Transceiver Index)

in detail."

utive index.

<span id="page-22-0"></span>**[SWS\_FrIf\_05107]**

*Upstream requirements:* [SRS\\_BSW\\_00162](#page-16-2)

**[SWS\_FrIf\_05110]** dThe FrIf module shall number all PDUs to be transmitted with an

Note:This index is used in the FrIf API service FrIf\_Transmit() and allows the FrIf module to quickly identify (e.g. by a table look-up) the PDU that is passed to it by an upper layer

dIt shall be possible that the FrIf module can be configured to support at least four (possibly different) FlexRay Drivers to access the FlexRay Communication Controllers.c

dIt shall be possible that the FrIf module can be configured using the parameter FRIF\_

dIt shall be possible that the FrIf module can be configured to support one of both or both FlexRay Channels as specified in [\[6,](#page-11-8) FlexRay Communications System Protocol

dIt shall be possible that the FrIf module can be configured using the parameter FRIF\_

dIt shall be possible that the FrIf module can be configured using the parameter FRIF\_

24 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

ABS\_TIMER\_IDX to support at least one absolute timer per FlexRay CCs.c

CTRL\_IDX to support at least four (possibly different) FlexRay CCs.c

abstract, unique, zero-based consecutive index TxPduId.c

BSW module, and to process it accordingly.

<span id="page-23-0"></span>**7.2.2 Supported Indexed Resources**

*Upstream requirements:* [SRS\\_Fr\\_05097](#page-18-1)

*Upstream requirements:* [SRS\\_Fr\\_05007](#page-17-4)

*Upstream requirements:* [SRS\\_Fr\\_05007](#page-17-4)

*Upstream requirements:* [SRS\\_Fr\\_05007](#page-17-4)

*Upstream requirements:* [SRS\\_Fr\\_05007](#page-17-4)

CLST\_IDX to support at least four FlexRay Clusters.c

<span id="page-23-5"></span>**[SWS\_FrIf\_05057]**

<span id="page-23-1"></span>**[SWS\_FrIf\_05053]**

<span id="page-23-2"></span>**[SWS\_FrIf\_05111]**

Specification V2.1].c

<span id="page-23-3"></span>**[SWS\_FrIf\_05112]**

<span id="page-23-4"></span>**[SWS\_FrIf\_05113]**

<span id="page-24-0"></span>**7.3 FlexRay Interface State Machine**

State Description

shall be initialized with state 'FRIF\_STATE\_OFFLINE'.

state of the requested cluster to FRIF\_STATE\_ONLINE.".

to process on and the Transistion name to invoke.c

requested cluster to FRIF\_STATE\_OFFLINE.".

Initial

(1)

<span id="page-24-1"></span>**[SWS\_FrIf\_05117]**

*Upstream requirements:* [SRS\\_Fr\\_05031](#page-17-5)

chinec

**[SWS\_FrIf\_05115]** dIn order to allow to control the communication operations of the FlexRay system, the FrIf module shall implement a behavior, which is defined using a simple state machine (one per FlexRay cluster), called FlexRay Interface State Ma-

FRIF\_STATE\_OFFLINE FRIF\_STATE\_ONLINE (2)

<span id="page-24-2"></span>(3)

**Figure 7.4: FlexRay Interface State Machine**

FRIF\_STATE\_OFFLINE No communication services are executed (see [Section](#page-29-0) [7.6](#page-29-0)

**Table 7.1: FlexRay State Machine Transitions (1)**

dDuring initialization of the FrIf by executing FrIf\_Init() the FrIf\_State for each cluster

The transitions are requested by an API service FrIf\_SetState() which takes the Cluster

**[SWS\_FrIf\_05118]** dIf the FrIf module's environment calls the function FrIf\_SetState with parameter FrIf\_StateTransition = FRIF\_GOTO\_ONLINE and if the current state for the requested cluster is FRIF\_STATE\_OFFLINE, the FrIf module shall take the current

If the FrIf module's environment calls the function FrIf\_SetState with parameter FrIf\_ StateTransition = FRIF\_GOTO\_ OFFLINE and if the current state for the requested cluster is FRIF\_STATE\_ONLINE, the FrIf module shall take the current state of the

25 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FRIF\_STATE\_ONLINE All communication services (reception, transmission,

for details)

details).

transmission confirmation) are executed (see [Section](#page-29-0) [7.6](#page-29-0) for

Description

STATE\_ONLINE

STATE\_OFFLINE

Otherwise, do not perform a state transition.c

(see [Figure](#page-24-2) [7.4\)](#page-24-2)

FRIF\_GOTO\_ONLINE (2) Transition resulting in FrIf\_State FRIF\_

FRIF\_GOTO\_OFFLINE (3) Transition resulting in FrIf\_State FRIF\_

**Table 7.2: FlexRay State Machine Transitions (2)**

<span id="page-25-3"></span>**[SWS\_FrIf\_05501]** dIf the API FrIf\_SetState with parameter FRIF\_STATE\_OFFLINE is called, the FlexRay Interface module shall check the parameter "TxConfCounter" for every PDU. If the value for the corresponding PDU is greater than 0, the FlexRay Interface shall call the upper layer using the API LSduR\_FrIfConfirmation(id, E\_NOT\_

Note: It has to be ensured that the FlexRay Interface does not lose the TxConfCounter values at the point in time the API FrIf\_SetState with parameter FRIF\_STATE\_OF-

The FlexRay Interface Main Function needs to be called cyclically from a task body provided by the BSW Scheduler with a calling period (FRIF\_MAINFUNCTION\_PERIOD) depending on the FlexRay Cycle length and configurable at system configuration time.

Since the Cycle length of each Cluster is independent, the desired calling period of the FlexRay Interface Main Function might differ from Cluster to Cluster, except for

dThe FrIf module shall provide one dedicated FlexRay Interface Main Function for each

dThe API names of the FlexRay Interface Main Functions shall obey the following pat-

26 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

For details see [Figure](#page-24-2) [7.4](#page-24-2) and [Table](#page-0-0) [7.2](#page-0-0)

Transition Name Transitions

<span id="page-25-0"></span>**7.3.1 FlexRay Interface Main Function**

"Transmission with Immediate Buffer Access".

FlexRay Cluster that is controlled by that FrIf module.c

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-17-0)

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-16-3)

OK).c

FLINE is called.

<span id="page-25-2"></span>**[SWS\_FrIf\_05119]**

<span id="page-25-1"></span>**[SWS\_FrIf\_05283]**

tern:

FrIf\_MainFunction\_<FrIfCluster.ShortName> where FrIfCluster.ShortName is the

**[SWS\_FrIf\_15120]** dThe Main Function monitors and controls the continuous execution of the FlexRay Job List Execution Function including the (re)synchronization if the

**[SWS\_FrIf\_01124]** dIf Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), then call Fr\_GetChannelStatus for all controllers of each FlexRay cluster for which mirroring has been activated with a call to FrIf\_EnableBusMirroring(), merge the states reported for the controllers of one cluster with a binary OR, and then call Mirror\_ReportFlexRayChannelStatus() with the cluster, Fr\_ChannelAStatusPtr, and Fr\_Channel BStatusPtr to report the aggregated channel states to the Bus Mirroring module.c

**[SWS\_FrIf\_25120]** dIf one of the optional cluster-specific configuration parameters FRIF\_E\_NIT\_CH\_A, FRIF\_E\_NIT\_CH\_B, FRIF\_E\_SW\_CH\_A, FRIF\_E\_SW\_CH\_B or FRIF\_E\_ACS\_CH\_A, FRIF\_E\_ACS\_CH\_B exists, then call FrIf\_GetChannelStatus for each FlexRay controller of the cluster and report the status to DEM as described be-

**[SWS\_FrIf\_35120]** dIf the optional configuration parameter FRIF\_E\_NIT\_CH\_A exists, then the channel status information shall be reported to DEM as Dem\_Set EventStatus (FRIF\_E\_NIT\_CH\_A, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A NIT status data vSS!SyntaxError, v SS!Bviolation) is set or as Dem\_SetEventStatus (FRIF\_E\_NIT\_CH\_A, DEM\_EVENT\_

**[SWS\_FrIf\_45120]** dIf the optional configuration parameter FRIF\_E\_NIT\_CH\_B exists, then the channel status information shall be reported to DEM as Dem\_Set EventStatus (FRIF\_E\_NIT\_CH\_B, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B NIT status data vSS!SyntaxError, v SS!Bviolation) is set or as Dem\_SetEventStatus (FRIF\_E\_NIT\_CH\_B, DEM\_EVENT\_

**[SWS\_FrIf\_55120]** dIf the optional configuration parameter FRIF\_E\_SW\_CH\_A exists, then the channel status information shall be reported to DEM as Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_A, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A symbol window status data vSS!SyntaxError, v SS!Bviolation, vSS!TxConflict) is set or as Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_A,

**[SWS\_FrIf\_65120]** dIf the optional configuration parameter FRIF\_E\_SW\_CH\_B exists, then the channel status information shall be reported to DEM as Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_B, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error

27 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

DEM\_EVENT\_STATUS\_PREPASSED) when none of these error bits is set.c

current FlexRay Interface State Machine is FRIF\_STATE\_ONLINE.c

STATUS\_PREPASSED) when none of these error bits is set.c

STATUS\_PREPASSED) when none of these error bits is set.c

Short Name of the corresponding FrIfCluster.c

low.c

bits of a single controller (Channel B symbol window status data vSS!SyntaxError, v SS!Bviolation vSS!TxConflict) is set or as Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_B,

**[SWS\_FrIf\_75120]** dIf the optional configuration parameter FRIF\_E\_ACS\_CH\_A exists, then the channel status information shall be reported to DEM as Dem\_SetEvent Status (FRIF\_E\_ACS\_CH\_A , DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A aggregated channel status vSS!SyntaxError, vSS!ContentError, vSS!Bviolation, vSS!TxConflict) is set or as Dem\_SetEventStatus (FRIF\_E\_ACS\_CH\_A, DEM\_EVENT\_STATUS\_PREPASSED) when none of these

**[SWS\_FrIf\_85120]** dIf the optional configuration parameter FRIF\_E\_ACS\_CH\_B exists, then the channel status information shall be reported to DEM as Dem\_SetEvent Status (FRIF\_E\_ACS\_CH\_B, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B aggregated channel status vSS!SyntaxError, vSS!ContentError, vSS!Bviolation, vSS!TxConflict) is set or as Dem\_SetEventStatus (FRIF\_E\_ACS\_CH\_B, DEM\_EVENT\_STATUS\_PREPASSED) when none of these

**[SWS\_FrIf\_95120]** dIf a loss of the JobList's synchronization (see JobListAsyncFlag)

or a miss of execution was detected, the following steps shall be performed:

• If FrIf\_GetGlobalTime() returns E\_NOT\_OK, stop here

greater than the current global time + 'time buffer'.

• If FrIf\_GetGlobalTime() returns E\_OK, continue with step 2

invocation time (now the FlexRay Job List is synchronized again)

2. add some 'time buffer' (i.e. some timespan which takes jitter into account)

3. search the FlexRay Job List for the next job, i.e. that job with an invocation time

4. set the JobListPointer to that job and program the absolute timer with this job's

28 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

1. Get the global time (FrIf\_GetGlobalTime())

5. clear the JobListAsyncFlag

6. Enable the absolute timer interrupt

DEM\_EVENT\_STATUS\_PREPASSED) when none of these error bits is set.c

error bits is set.c

error bits is set.c

c

<span id="page-28-0"></span>**7.4 Implementation Requirements**

figuration data as read-only data structures.c

tion data by the implementation,c

*Upstream requirements:* [SRS\\_BSW\\_00342](#page-16-5)

<span id="page-28-1"></span>**7.5 Configuration description**

configuration parameter values.

<span id="page-28-4"></span>**[SWS\_FrIf\_05069]**

<span id="page-28-3"></span>**[SWS\_FrIf\_05078]**

BitValue.c

<span id="page-28-2"></span>**[SWS\_FrIf\_05089]**

ration.c

nication Controller(s) and the FlexRay Transceiver(s).c

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-17-6) [SRS\\_BSW\\_00345](#page-16-4)

**[SWS\_FrIf\_05096]** dThe FlexRay Interface executable code (however, not the configuration used during runtime) shall be completely independent of the FlexRay Commu-

dThe FrIf module shall support pre-compile time, link-time and post-build-time configu-

**[SWS\_FrIf\_05284]** dThe FrIf module shall implement link-time and post-build-time con-

**[SWS\_FrIf\_05285]** dThe FrIf module shall immediately reference link-time configura-

dThe FrIf module shall implement the API functions specified by the FrIf SWS as real

**[SWS\_FrIf\_05244]** dThe FrIf module shall pad transmitted PDUs that are located on a FrIf L-Sdu where FrIfAllowDynamicLSduLength is set to false, if the size is smaller than the configured size of the PDU. Padding shall be done with the configured FrIfUnused

Note:The rationale of SWS\_FrIf\_05078 is to allow object code module integration.

C code functions and shall not implement the API functions as macros.c

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-16-6) [SRS\\_BSW\\_00170,](#page-16-7) [SRS\\_BSW\\_00334](#page-16-8)

dThe FrIf module shall provide an XML file that contains the data which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain recommended

29 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

The description of the configuration and initialization data itself is not part of this spec-

Each datum that should be transmitted or received has to be scheduled at system

This even holds true for data that - from the application's point of view - are considered

Note: When looking only at specific instances of the AUTOSAR FlexRay software modules running on a specific ECU it is not possible to "anticipate" the exact point in time when a certain FlexRay frame is being sent (or received, respectively) in the Dynamic

dThe FrIf module shall define the resources (e.g. a buffer in the FlexRay Communication Controller or FlexRay Driver) needed for data transmission (or reception, respectively) at system configuration time specifically for data transmission (or reception,

Note: There is no true spontaneous event-driven data communication on FlexRay. Even application data that occur at unpredictable points in time (i.e. "event-driven"), and that should be transmitted via FlexRay, have to be scheduled for transmission at

In accordance with basic AUTOSAR rules, the API services that the FrIf module provides to upper layer BSW modules for data transmission and data reception are PDU-

**[SWS\_FrIf\_05121]** dThe FrIf module shall be capable of packing multiple PDUs into

Rationale for SWS\_FrIf\_05121: Bus-independent AUTOSAR PDUs have a maximal length of 8 bytes, but according to [\[6,](#page-11-8) FlexRay Communications System Protocol Specification V2.1] a FlexRay Frame can contain as many as 254 bytes of payload data.

30 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-29-1"></span>**7.6.1 PDU Packing, PDU update bits, and Frame Construction Plans**

FlexRay in general is a deterministic time-driven communication system.

ification but very implementation specific.c

configuration time.

<span id="page-29-2"></span>**[SWS\_FrIf\_05054]**

respectively).c

based.

system configuration time.

one FlexRay Frame.c

Segment of the FlexRay Cycle.

*Upstream requirements:* [SRS\\_Fr\\_05056](#page-17-7)

event-driven.

<span id="page-29-0"></span>**7.6 Data Communication via FlexRay**

Note: It is also allowed to define PDUs which are larger than 8 bytes. Please be aware

**[SWS\_FrIf\_05122]** dThe FrIf module shall take the information on how to pack PDUs into FlexRay Frames from the so-called Frame Construction Plans. The rules defining how to pack PDUs into FlexRay Frames are defined at system configuration timec

**[SWS\_FrIf\_05123]** dThe Frame Construction Plan shall be stored in the static configuration of the FrIf module (configuration parameter FrIfFrameStructure, see FrIf05370).c

**[SWS\_FrIf\_05124]** dIf multiple PDUs are packed into a single FlexRay Frame and if the FrIf module recognizes the update of at least one of the contained PDUs, then the

Note: As a result, the space associated with PDUs in this FlexRay Frame that have not been updated by the upper layer BSW module will also be transmitted. This does not necessarily mean that the previous values of those PDUs are transmitted. On the contrary, in case the parameter 'FrIfUnusedBitValue' does not exist, arbitrary values for

**[SWS\_FrIf\_05723]** dIn case the parameter 'FrIfUnusedBitValue' exists, all the unused bits within the Frame Construction Plan shall be set to the configured value 'FrIfUnused

**[SWS\_FrIf\_05725]** dThe FlexRayInterface shall ensure that unused spaces within the frame construction plan only contain deterministic values (instead of possible random

For this purpose, the value given by the parameter 'FrIfUnusedBitValue' shall be used

**[SWS\_FrIf\_05125]** dIt shall be possible to configure (configuration parameter FrIfPdu UpdateBitOffset, see FrIf06071) for each PDU a dedicated PDU update bits in the Flex Ray Frame.The FrIf module shall identify the position of the PDU update bits for each PDU using the information stored in configuration parameter FrIfPduUpdateBitOffset.c

dThe receiving FrIf module shall evaluate the PDU Update-bit (if configured) to recog-

Rationale: In order for the receiving FrIf module to be able to determine which of the PDUs in a received FlexRay Frame have actually been updated by the upper layer

31 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

nize the update of the PDU associated with this PDU update bitsc

that PDUs greater than 8 bytes are not bus independent any more!

FrIf module shall transmit this FlexRay Frame.c

BitValue' while assembling the frame on sender side.c

those PDUs will be transmitted.

to fill unused spaces with this value.c

*Upstream requirements:* [SRS\\_Fr\\_05126](#page-18-2)

data).

<span id="page-30-0"></span>**[SWS\_FrIf\_05056]**

BSW module (by a call of FrIf\_Transmit()) on the transmitter side, additional update information, so called PDU update bits within the FlexRay Frame, shall be transmitted

Note: A details description of the update bits handling is described in the Communica-

**[SWS\_FrIf\_05126]** dThis PDU update bits shall be located at an arbitrary bit position

**[SWS\_FrIf\_05127]** dThe configuration of update bits for the PDUs and the definition of the location of the update bits within the FlexRay Frame are performed at system configuration time [Configuration Parameter FrIfPduUpdateBitOffset, see FrIf06071]c

**[SWS\_FrIf\_05128]** dIf no update bit is configured for a specific PDU, the FrIf module shall assume this PDU to be always valid and the FrIf module shall always indicate its

**[SWS\_FrIf\_05758]** dIn case the parameter 'FrIfAllowDynamicLSduLength' exists and is set to TRUE for the associated frame triggering for reception, PDUs in non-received areas (PDU offset > actual L-SDU length) shall not be indicated to upper layer(s).c

**[SWS\_FrIf\_05129]** dIf Transmission with Immediate Buffer Access is used, only one

Note: Therefore, PDU update bits can be omitted for Transmission with Immediate

<span id="page-31-1"></span>**[SWS\_FrIf\_05093]** dIn case the parameter 'FrIfAllowDynamicLSduLength' (see Fr If06049) is set to true for the associated frame triggering, the FrIf module passes the actual used L-PDU length to the driver (Fr\_TransmitTxLPdu()), taking into account the

If FrIfImmediate equals TRUE, the actual length of the respective PDU shall be as

If FrIfImmediate equals FALSE, the actual length of the respective PDU shall be as

32 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

tion Operation, [Section](#page-32-0) [7.6.3](#page-32-0) "TransmitWithDecoupledBufferAccess"

in the Frame Construction Plan that is not occupied by any PDU.c

reception to the upper layer BSW module on the receiver side.c

PDU is allowed per FlexRay Frame (L-SDU).c

Buffer Access.

<span id="page-31-0"></span>**7.6.2 Dynamic PDU length**

following parameters for each PDU:

passed via FrIf\_Transmit().

- the position of the PDU within the L-PDU

passed via LSduR\_FrIfTriggerTransmit().c

- the position of the update-bit information (if configured)

to the receiving FrIf module.

Note: If FrIfAllowDynamicLSduLength is set to false, the FrIf module just passes the length information according to the frame construction plan to the FlexRay driver.

**[SWS\_FrIf\_05094]** dThe FrIf shall only indicate PDUs in received areas (PDU offset

Note: According to [\[6,](#page-11-8) FlexRay Communications System Protocol Specification V2.1], a FlexRay CC might only support the so-called "continuous transmission mode" where a message is transmitted continuously until the host explicitly invalidates the transmit buffer. If such a FlexRay CC is being used for transmission, and the receiving Fr If should still be able to determine which of the PDUs in a received FlexRay Frame have actually been updated by an upper layer BSW module on the transmitter side, a special mechanism is needed in the transmitting FrIf, called AlwaysTransmit (configuration parameter FrIfAlwaysTransmit, see ECUC\_FrIf\_06050). If AlwaysTransmit is enabled for an L-PDU that is transmitted using the Communication Operation DE-COUPLED\_TRANSMISSION, the FlexRay Driver's API service Fr\_TransmitTxLPdu() is always called for this L-PDU, independent from any PDUs in this L-PDU having been updated by an upper layer BSW module. This enables resetting the PDU update bits in the FlexRay CC's transmit buffer, even if none of the PDUs in the FlexRay Frame have actually been updated by an upper layer BSW module, and thus ensures the correct

• in general, the transmit mode of a FlexRay CC can be configured ("continuous

the FrIf module can be tailored to exhibit exactly the behavior required by a certain use

however, it is the responsibility of the System Designer to select the correct configuration of all these parameters. An incorrect configuration will lead to undesired results.

According to [\[6,](#page-11-8) FlexRay Communications System Protocol Specification V2.1], a Flex Ray CC is not required to provide mechanisms in hardware to ensure asynchronous access to its transmit and receive buffers e.g. by providing shadow buffers that may be

33 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

accessed asynchronously by the AUTOSAR FlexRay software modules.

interpretation of the received Frame contents by the receiving FrIf.

• update bits can be configured independently per PDU,

<span id="page-32-1"></span>**7.6.4 Realization of the Time-Driven FlexRay Schedule**

• AlwaysTransmit can be configured independently per L-PDU, and

mode" / "single shot mode"), and

<= actual L-PDU length) to upper layer(s).c

<span id="page-32-0"></span>**7.6.3 AlwaysTransmit**

Note: Since:

case,

**[SWS\_FrIf\_05130]** dThe FrIf module shall call all functions accessing the transmit and receive buffers (i.e. performing data transmission or reception, respectively) syn-

Rationale for SWS\_FrIf\_05130: The access of FrIf module functions to transmit and receive buffers only at well-defined points in time [3](#page-33-1) avoids concurrent access to the

Note: In order to provide this necessary synchronicity, the FrIf module defines for each

The Cluster's FlexRay Job List is executed by its Job List Execution Function (see [Section](#page-98-1) [8.5.1\)](#page-98-1) using an absolute timer [Configuration Parameter FrIfAbsTimerRef, see

**[SWS\_FrIf\_05131]** dDefinition: A FlexRay Job List is a list of (maybe different) Com-

Each Communication Job [Configuration Parameter FrIfJob, see FrIf05368] contains

**–** FlexRay Communication Cycle [Configuration Parameter FrIfCycle, see Fr

**–** Macrotick Offset within the Communication Cycle [Configuration Parameter

• A list of Communication Operations [Configuration Parameter FrIfCommunication Operation, see FrIf05369] sorted according to a configurable Communication operation index [Configuration Parameter FrIfCommunicationOperationIdx, see Fr If06068]. The sorting order defines the order of execution of the Communication

**[SWS\_FrIf\_05133]** dThe FrIf module shall call the respective Cluster's FlexRay Job List Execution Function to execute each FlexRay Communication Job at the execution

**[SWS\_FrIf\_05134]** dThe FrIf module shall process the actions determined by the Com-

34 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

munication Operations assigned to each FlexRay Communication Job

munication Jobs sorted according to their respective execution start time.

Cluster a FlexRay Job List [Configuration Parameter FrIfJobList, see FrIf05367].

chronously (i.e. synchronized to the FlexRay Global Time)c

FrIf06063] of a FlexRay CC connected to the respective Cluster.

buffers by the hardware and the software.

<span id="page-33-0"></span>**7.6.4.1 FlexRay Job List**

the following properties:

c

3

<span id="page-33-1"></span>In FlexRay Global Time

• Job start time by means of

FrIfMacrotick, see FrIf06065].

start time assigned to that Communication Jobc

Operations within a FlexRay Communication Job.

If06064]

Each Communication Operation (see FrIf05369) contains the following properties:

FrIf06067], which specifies the actual action to perform

the Communication Operations.

**–** TX\_CONFIRMATION

**–** RX\_INDICATION

**–** PREPARE\_LPDU

Lists' communication operations

Name of the corresponding FrIfCluster.c

passed to the AUTOSAR FlexRay Driver when processing LPdus.

obey the following pattern:

defined points in time).c

[4](#page-34-1) .

c

**–** RECEIVE\_AND\_STORE

**–** RECEIVE\_AND\_INDICATE

<span id="page-34-0"></span>**7.6.4.2 FlexRay Job List Execution Function**

**–** DECOUPLED\_TRANSMISSION

• Communication Operation Index [Configuration Parameter FrIfCommunication OperationIdx, see ECUC\_FrIf\_06068], which determines the execution order of

• Communication Action [Configuration Parameter FrIfCommunicationAction, see

• A reference to a frame triggering (L-PDU) which is associated with the Communication Action to perform [Configuration parameter FrIfLPduIdx, see FrIf06058]

Since the Communication Schedule of each FlexRay Cluster is independent, there is one dedicated FlexRay Job List and one dedicated FlexRay Job List Execution Func-

The Copy Operation into/from the FlexRay CCs are scheduled within the FlexRay Job

**[SWS\_FrIf\_05136]** dThe API names of the FlexRay Job List Execution Functions shall

FrIf\_JobListExec\_<FrIfCluster.ShortName> where FrIfCluster.ShortName is the Short

**[SWS\_FrIf\_05137]** dThe FlexRay Job List Execution Function shall execute the Cluster's FlexRay Job List Jobs synchronously to the Cluster's global time (i.e. at well-

<span id="page-34-1"></span><sup>4</sup> The LPDU is identified by a LPdu Index, which has a 1:1 association to a frame triggering for historical reasons. To obtain compatibility this configuration structure is not changed here. The L-PDU index is identified with a zero-based and dense index, which shall be used as the parameter Fr\_LPduIdx

35 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

tion for each FlexRay Cluster that is controlled by the FlexRay Interface.

**[SWS\_FrIf\_05138]** dUpon invocation, the FlexRay Job List Execution Function shall

1. Retrieve the FlexRay Global Time from the FlexRay CC providing the Cluster's

2. If the FlexRay Global Time cannot be retrieved or the global time delay compared to the jobs start time is larger than a maximum delay [Configuration Parameter Fr IfMaxIsrDelay, see FrIf06004], the execution of the FlexRay Job List is considered to be asynchronous to the FlexRay Global Time and thus the following actions are

• Either set a flag (JobListAsyncFlag) indicating that the execution of the Flex Ray Job List of this Cluster is asynchronous or directly resynchronize the

• If the JobListAsyncFlag was set, call the Runtime error FRIF\_E\_JLE\_SYNC

Otherwise, the FlexRay Job List Execution Function continues with step 3.

3. Retrieve the ordered list of Communication Operations of the current Job pointed

4. Forward the current job-pointer to the next job-list entry. If the job-pointer was pointed at the end of the job-list, wrap around and set it to the first job-list entry.

5. Retrieve the execution start time of the job marked by the job-pointer and set the absolute timer to this job's start time in order to invoke the FlexRay Job List

Note: In order to keep the runtime of the JLEF short, it is acceptable to implement the described functionality of the JLEF into a separate, high priority task which has to be

This chapter describes each Communication Operation that is executed within the Job

36 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Joblist as described in SWS\_FrIf\_95120

• Terminate the execution of this FlexRay Job.

6. Execute the retrieved Communication Operations.

• Disable absolute Timer Interrupt

to by the current job-pointer.

Execution Function again.

activeded immediately in the JLEF.

<span id="page-35-0"></span>**7.6.5 Communication Operations**

List Execution Function.

c

perform the following steps:

performed:

absolute timer interrupt.

<span id="page-36-0"></span>**7.6.5.1 TransmitWithDecoupledBufferAccess**

dThe FrIf module shall be capable of Transmit Request queuing by using the TrigTx

dIf the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation DECOUPLED\_TRANSMISSION, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution Function shall

<span id="page-36-3"></span>**[SWS\_FrIf\_05287]** dFor a Communication Operation DECOUPLED\_TRANSMISSION

1. Iterate over all PDUs contained in the FrIfFrameStructure (see FrIf05370) of the

(a) Check whether TrigTxCounter is > 0 or FrIfNoneMode == true for the PDU. If not, clear the update-bit for this PDU [Configuration Parameter FrIfPdu UpdateBitOffset, see FrIf06071] and proceed with the next PDU, otherwise

i. Decrement TrigTxCounter only if TrigTxCounter > 0. If the value of Trig

ii. Call the upper layer's function LSduR\_FrIfTriggerTransmit() with the associated PDUId (defined by the upper layer) and pass a pointer to a temporary buffer within the FrIf that assembles the L-SDU. The pointer shall consider the byte offset [Configuration Parameter FrIfPduOffset, see FrIf06070]] of the PDU within the frame. If LSduR\_FrIfTriggerTransmit() returns E\_NOT\_OK, the TrigTxCounter value has to be rolled back

iii. Remember that a transmission for this PDU is pending if a transmission confirmation is needed for this PDU [Configuration Parameter Fr IfConfirm, see FrIf06075] increment TxConfCounter, where the maximum value is limited by static configuration [Configuration Parameter FrIf CounterLimit, see FrIf06076]. If the FrIfCounterLimit has been reached,

the FrIfCounterLimit value is kept and not incremented any more.

37 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

associated frame triggering of this Communication Operation and

Note: Only the amount of transmit requests are stored, not the data itself.

the Job List Execution Function shall perform the following steps

TxCounter = 0, do not decrement.

continue with the following steps:

to the previous value.

*Upstream requirements:* [SRS\\_Fr\\_05130](#page-18-3)

*Upstream requirements:* [SRS\\_Fr\\_05027](#page-17-8)

ignore this Communication Operation.c

<span id="page-36-2"></span>**[SWS\_FrIf\_05058]**

<span id="page-36-1"></span>**[SWS\_FrIf\_05063]**

Counter.c

iv. Set the update-bit if configured for this PDU [Configuration Parameter Fr IfPduUpdateBitOffset, see FrIf06071]. In case the API LSduR\_FrIfTriggerTransmit() does not return E\_OK, or the API FrIf\_CancelTransmit ()for the corresponding PDU has been called, reset the update-bit to

2. If at least one PDU was requested for transmission or for at least one PDU FrIf NoneMode == true and LSduR\_FrIfTriggerTransmit() returned E\_OK or the frame is configured to be always transmitted [Configuration Parameter FrIfAlwaysTransmit == true] then the FlexRay Driver's API service Fr\_TransmitTxLPdu() is called:

(a) Fr\_CtrlIdx is derived according to the indexing scheme described in chapter

(b) Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter

(c) FrIfLPduIdx, see FrIf06058] associated with the Communication Operation

(e) d. Fr\_LSduLength is set to the L-SDU length [Configuration Parameter FrIf

(f) Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus

been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx and Fr\_ TransmitTxLPdu() returned E\_OK (indicating that the transmission succeeded), call Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx, , "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" constructed

4. In case the Driver's API Fr\_TransmitTxLPdu() returned E\_NOT\_OK (indicating that the transmission failed) changes on TrigTxCounter and TxConfCounter must be rolled back (see 4. and 5.) for each PDU contained in the FlexRay L-SDU.

Note: All described actions in SWS\_FrIf\_05287 are depicted in detail in the sequence

<span id="page-37-0"></span>**[SWS\_FrIf\_05435]** dIf FrIfAllowDynamicLSduLength exists and is set to TRUE for the associated frame triggering, the actual L-SDU length, that is passed to the driver by calling Fr\_TransmitTxLPdu(), shall be determined (i.e. shortened as much as possible) by taking only those PDUs into account, which have been indicated via LSduR\_

38 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the

(d) Fr\_LSduPtr is set to the temporary FrIf L-SDU assembling buffer.

3. If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has

from Fr\_LSduPtr and Fr\_LSduLength, and "txConflict" set to false.

"not updated".

LSduLength, see FrIf06054]

FrIfTriggerTransmit() and consider the following points:

of indexing.

NULL\_PTR.

c

chart in [Section](#page-107-0) [9.1.2.](#page-107-0)

• the position of the respective PDU within the L-SDU

shortening the L-SDU to be passed to the driver.

shall ignore this Communication Operation.c

List Execution Function shall perform the following steps:

for a PDU is 0 proceed with the next PDU, otherwise

<span id="page-38-0"></span>**7.6.5.2 ProvideTxConfirmation**

occurrence of a Tx conflict.

of indexing

eration.

NULL\_PTR.

mit()

all configured update bits.c

c

• the actual length of the respective PDU as passed via LSduR\_FrIfTriggerTrans-

**[SWS\_FrIf\_05436]** dA shortened L-Sdu (see [SWS\_FrIf\_05435]) shall always contain

Note: [SWS\_FrIf\_05435] and [SWS\_FrIf\_05436] ensure that on one hand all the needed information for disassembling the L-SDU is available on receiver side (PDU(s) itself and the corresponding update-bit(s) if configured), and on the other hand that the payload can be reduced as much as possible by taking the position of all the required data for disassembling contained in the frame construction plan into account when

This Communication Operation provides a Tx confirmation and optionally checks the

**[SWS\_FrIf\_05064]** dIf the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation TX\_CONFIRMATION, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution Function

<span id="page-38-1"></span>**[SWS\_FrIf\_05288]** d"For a Communication Operation TX\_CONFIRMATION the Job

• Fr\_CtrlIdx is derived according to the indexing scheme described in chapter

• Fr\_LPduIdx is set to the configured L-PDU buffer index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the Communication Op-

• Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the

2. If the transmission was performed (output parameter \*Fr\_TxLPduStatusPtr is set to FR\_TRANSMITTED) then iterate over all PDUs contained in the FrIfFrame Structure (see FrIf05370) of the associated frame triggering. If TxConfCounter

39 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

1. Call the FlexRay Driver's API function Fr\_CheckTxLPduStatus():

• If FrIfConfirm == true, call the upper layer's function LSduR\_FrIfTxConfirma-

• If FrIfConfirm == true, call the upper layer's function <UL\_TxConfirmation(E\_

NOT\_OK)> with the asociated PDUId (defined by the upper layer).

4. If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx and the API Fr\_CheckTxLpduStatus() returns "FR\_TRANSMITTED\_CONFLICT", call Mirror\_ ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx, "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" set to the NULL\_PTR, and

If the API Fr\_CheckTxLpduStatus() returns "FR\_TRANSMITTED\_CONFLICT" and the <UL\_TxConflictNotification> is configured via FrIfTxConflictNotificationName (ECUC\_

**[SWS\_FrIf\_05289]** dIf the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation RECEIVE\_AND\_STORE, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution Func-

**[SWS\_FrIf\_05290]** dFor a Communication Operation RECEIVE\_AND\_STORE the Job

(a) Fr\_CtrlIdx is derived according to the indexing scheme described in chapter

(b) Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the Communication Operation.

40 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

tion(E\_OK) with the asociated PDUId (defined by the upper layer).

3. If the transmission was performed but a TxConflict occurred (output parameter \*Fr\_TxLPduStatusPtr is set to FR\_TRANSMITTED\_CONFLICT) then iterate over all PDUs contained in the FrIfFrameStructure (see FrIf05370) of the associated frame triggering. If TxConfCounter for a PDU is 0 proceed with the next PDU,

• If FrIfConfirm == true , decrement TxConfCounter.

• If FrIfConfirm == true , decrement TxConfCounter.

otherwise

"txConflict" set to true.

<span id="page-39-0"></span>**7.6.5.3 ReceiveAndStore**

of indexing.

FrIf\_06122), call this function for the same LPduIdx.c

tion shall ignore this Communication Operation.c

List Execution Function shall perform the following steps:

(c) Fr\_LSduPtr is set to a temporary buffer.

1. Call the FlexRay Driver's API function Fr\_ReceiveRxLPdu():

(d) Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the

2. If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx and an L-PDU was received (Output parameter \*Fr\_LPduStatusPtr != FR\_NOT\_RECEIVED), call Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx, "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" constructed

3. If a L-PDU was received (Output parameter \*Fr\_LPduStatusPtr != FR\_NOT\_ RECEIVED) iterate over all PDUs contained in the FrIfFrameStructure (see Fr

(a) If an update bit was configured for the PDU [Configuration Parameter FrIf PduUpdateBitOffset, see FrIf06071] and the update bit for the PDU is not

(b) Copy the PDU Payload from the temporary buffer considering the PDU offset within the L-SDU [Configuration Parameter FrIfPduOffset, see FrIf06070]

4. if \*Fr\_LPduStatusPtr == FR\_RECEIVED\_MORE\_DATA\_AVAILABLE restart at

dIf the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation RX\_INDICATION, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution Function shall ignore this

<span id="page-40-2"></span>**[SWS\_FrIf\_05291]** dFor a Communication Operation RX\_INDICATION the Job List

1. Iterate over all PDU-related static buffers of PDUs contained in the FrIfFrame

41 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Structure (see FrIf05370) of the associated frame triggering

number 1 again. Otherwise the communication operation has finished.

from Fr\_LSduPtr and Fr\_LSduLengthPtr, and "txConflict" set to false.

If05370) of the associated frame triggering and:

into a FrIf PDU-related static buffer.

(c) Store the actual received PDU length

set, continue with the next PDU. Otherwise,

(d) Mark the PDU-related static buffer as up-to-date.

NULL\_PTR.

<span id="page-40-0"></span>**7.6.5.4 ProvideRxIndication**

Communication Operation.c

*Upstream requirements:* [SRS\\_Fr\\_05170](#page-18-4)

Execution Function shall perform the following steps:

<span id="page-40-1"></span>**[SWS\_FrIf\_05062]**

c

2. If the PDU-related static buffer is marked as outdated, continue with the next

**[SWS\_FrIf\_05292]** dIf the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation RECEIVE\_AND\_INDICATE, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution

<span id="page-41-1"></span>**[SWS\_FrIf\_05293]** dFor a Communication Operation RECEIVE\_AND\_INDICATE the

(a) Fr\_CtrlIdx is derived according to the indexing scheme described in chapter

(b) Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the Communication Operation.

(d) Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the

(b) If \*Fr\_LPduStatusPtr != FR\_NOT\_RECEIVED then continue at 3)c), other-

(c) If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has

42 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx, call

Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx, "slotId",

(a) Call the upper layer's function LSduR\_FrIfRxIndication() with the PDU Id the receiving module expects and PduInfoPtr which contains the received data

PDU. Otherwise if the buffer is marked up-to-date,

(b) Mark the PDU-related static buffer as outdated.

address and received data length.

Function shall ignore this Communication Operation.c

1. Calculate values for input parameters:

Job List Execution Function shall perform the following steps:

(c) Fr\_LSduPtr is set to a temporary buffer.

3. As long as ComOpLoopCounter < FrIfRxComOpMaxLoop do

wise the communication operation has finished.

(a) Call Fr\_ReceiveRxLPdu with the parameters calculated in 1)

<span id="page-41-0"></span>**7.6.5.5 ReceiveAndIndicate**

of indexing.

NULL\_PTR.

2. Initialize ComOpLoopCounter to 0.

c

"cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" con-

from Fr\_LSduPtr and Fr\_LSduLengthPtr, and "txConflict" set to false.

(d) For each Pdu contained in the FrIfFrameStructure (see FrIf05370) of the

-If an update bit was configured for the PDU [Configuration Parameter FrIf PduUpdateBitOffset, see FrIf06071] and the update bit for the PDU is not

-Call the upper layer's function LSduR\_FrIfRxIndication() with the PDU Id the receiving module expects and a pointer to the Pdu-Info structure containing the Pdu length and a reference to the temporary buffer considering the PDU offset within the L-SDU [Configuration Parameter FrIfPduOffset,

(e) if \*Fr\_LPduStatusPtr == FR\_RECEIVED\_MORE\_DATA\_AVAILABLE then increment ComOpLoopCounter and restart at 3)a), otherwise the commu-

The Communication Operation PREPARE\_LPDU enables hardware optimization

1. Call the FlexRay Driver's API function Fr\_PrepareLPdu():

**[SWS\_FrIf\_05294]** dThe Communication Operation PREPARE\_LPDU performs the

43 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

• Fr\_CtrlIdx is derived according to the indexing scheme described in chapter

• Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the Communication Operation.

structed

<span id="page-42-0"></span>**7.6.5.6 PREPARE\_LPDU**

of indexing.

following steps:

c

c

Otherwise, continue at 3)d).

associated frame triggering do

see FrIf06070]] as parameters.

nication operation has finished.

purposes (hardware buffer re-configuration)

set, continue with the next PDU. Otherwise

<span id="page-43-3"></span>**[SWS\_FrIf\_05061]**

<span id="page-43-0"></span>**7.6.5.7 FREE\_OP\_A**

<span id="page-43-1"></span>**7.6.5.8 FREE\_OP\_B**

layer BSW module.c

uration apply:

L-PDU.

*Upstream requirements:* [SRS\\_Fr\\_05042](#page-17-9)

dThe Communication Operation PREPARE\_LPDU enables hardware optimization purposes. Its purpose is to enable certain FlexRay CC hardware resources (e.g. a CC's message buffer) to be prepared (configured) for the transmission/reception of a certain

This Communication Operation enables the FlexRay Driver to optimize the usage of hardware resources if available at appropriate point of times. However, it is the responsibility of the FlexRay Driver to decide and validate ressource allocation optimizations based on the PREPARE\_LPDU Communication Operations. Practically the usage of this Communication Operation will introduce some runtime-overhead even if the Flex

User-defined communication operation in order to support hardware specific or additional communication controller features to increase performance. Use cases are

User-defined communication operation in order to support hardware specific or additional communication controller features to increase performance. Use cases are

**[SWS\_FrIf\_15295]** dThe FlexRay Job List Execution Function does not initiate transmission with immediate buffer access. Instead, the actions described here are carried out in the context of the FrIf\_Transmit() API service, which in turn is called by an upper

**[SWS\_FrIf\_05295]** dThe FlexRay Interface shall perform a PDU transmission with immediate buffer access (see 9.1), only if the following restriction regarding static config-

• The PDU must be the only PDU in a FlexRay Frame (L-SDU). It is not packed into a FlexRay Frame together with other PDUs (i.e., the mapping between this PDU

44 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Ray Driver does not use the opportunity for reconfiguration.c

communication controllers with serial connection or DMA-transfers.

communication controllers with serial connection or DMA-transfers.

<span id="page-43-2"></span>**7.6.6 Transmission with Immediate Buffer Access**

and the respective L-SDU is a 1:1 association).

• The PDU must be located at the beginning of the L-SDU.

FrIf\_Transmit() API service Driver's API function Fr\_TransmitTxLPdu():

LPduIdx, see FrIf06058] associated with the TxPduId.

respective PDU shall be as passed via FrIf\_Transmit().

as parameter to FrIf\_Transmit.

current counter value of TxConfCounter.c

<span id="page-44-0"></span>**7.7 Error Classification**

the respective subsections below.

BSW modules.

**[SWS\_FrIf\_05296]** dIf an upper layer module calls FrIf\_Transmit() with TxPduId being configured for an immediate PDU, the AUTOSAR module FlexRay Interface shall perform the following steps for an immediate PDU transmission within the context of the

• Fr\_CtrlIdx is derived according to the indexing scheme described in chapter of

• Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIf

• Fr\_LSduPtr is set to the Pdu Payload pointer contained in the PduInfoPtr passed

• If the parameter FrIfAllowDynamicLSduLength=TRUE, the actual length of the

• Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the NULL\_PTR.

In case the Driver's API Fr\_TransmitTxLPdu() returned E\_OK (indicating that the transmission request succeeded) the TxConfCounter is incremented for the respective PDU. The maximum value of TxConfCounter is limited by static configuration [Configuration Parameter FrIfCounterLimit, see FrIf06076]). If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx, call Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_ CtrlIdx, , "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" con-

In case the Driver's API Fr\_TransmitTxLPdu() returned E\_NOT\_OK do not modify the

Section "Error Handling" of the document [\[1\]](#page-11-3) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

45 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

structed from Fr\_LSduPtr and Fr\_LSduLength, and "txConflict" set to false.

• There is no update-bit for immediate PDUs configured.

c

indexing.

<span id="page-45-0"></span>**7.7.1 Development Errors**

c

c

<span id="page-45-1"></span>**7.7.2 Runtime Errors**

<span id="page-45-2"></span>**7.7.3 Production Errors**

Ray Global Time

Job List Execution lost synchronization to the Flex

**[SWS\_FrIf\_05145] Definiton of development errors in module FrIf** d

**[SWS\_FrIf\_05432] Definiton of runtime errors in module FrIf** d

<span id="page-45-3"></span>**[SWS\_FrIf\_05320] Definition of Production Errors** d

Type or error Related error code Value [hex] error detection in NIT on channel A FRIF\_E\_NIT\_CH\_A Assigned by DEM error detection in NIT on channel B FRIF\_E\_NIT\_CH\_B Assigned by DEM error detection in SW on channel A FRIF\_E\_SW\_CH\_A Assigned by DEM

*Type of error Related error code Error value*

<span id="page-45-4"></span>**[SWS\_FrIf\_05146]** dFor "Definition of Production Errors" see [\[SWS\\_FrIf\\_05320\]](#page-45-3)c

5

46 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FRIF\_E\_JLE\_SYNC 0x01

*Type of error Related error code Error value* Invalid pointer FRIF\_E\_PARAM\_POINTER 0x01 Invalid Controller index FRIF\_E\_INV\_CTRL\_IDX 0x02 Invalid Cluster index FRIF\_E\_INV\_CLST\_IDX 0x03 Invalid Channel index FRIF\_E\_INV\_CHNL\_IDX 0x04 Invalid timer index FRIF\_E\_INV\_TIMER\_IDX 0x05 Invalid FrIf\_TxPdu Index FRIF\_E\_INV\_TXPDUID 0x06 Invalid LPdu Index FRIF\_E\_INV\_LPDU\_IDX 0x07 FrIf not initialized FRIF\_E\_UNINIT 0x08 Invalid state requested FRIF\_E\_INV\_FRIF\_STATE 0x0A Invalid Frame ID FRIF\_E\_INV\_FRAME\_ID 0x0B Initialization failed FRIF\_E\_INIT\_FAILED 0x0C Invalid Pdu length FRIF\_E\_INV\_PDULENGTH 0x0D

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_NIT\_CH\_A, DEM\_ EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A NIT status data v SS!SyntaxError, vSS!Bviolation) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_NIT\_CH\_A, DEM\_ EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel A NIT status data v SS!SyntaxError, vSS!Bviolation) is set

(SWS\_FrIf\_35120)

(SWS\_FrIf\_35120)

4

<span id="page-46-2"></span>**[SWS\_FrIf\_05426]** dFor "Error Detection in NIT channel A" see [\[SWS\\_FrIf\\_05321\]](#page-46-0)c

Long Description: This production error shall be issued when an error in NIT on channel A was

<span id="page-46-3"></span>**[SWS\_FrIf\_05427]** dFor "Error Detection in NIT channel B" see [\[SWS\\_FrIf\\_05322\]](#page-46-1)c

Long Description: This production error shall be issued when an error in NIT on channel B was

5

47 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Fail The channel status information shall be

Pass The channel status information shall be

Type or error Related error code Value [hex] error detection in SW on channel B FRIF\_E\_SW\_CH\_B Assigned by DEM error detection in ACS on channel A FRIF\_E\_ACS\_CH\_A Assigned by DEM error detection in ACS on channel B FRIF\_E\_ACS\_CH\_B Assigned by DEM

<span id="page-46-0"></span>**[SWS\_FrIf\_05321] Error Detection in NIT channel A** d

Short Description: Error detection in NIT on channel A

<span id="page-46-1"></span>**[SWS\_FrIf\_05322] Error Detection in NIT channel B** d

Short Description: Error detection in NIT on channel B

detected

Error Name: FRIF\_E\_NIT\_CH\_B

Recommended DTC: N/A

detected

Error Name: FRIF\_E\_NIT\_CH\_A

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous MIL illumination: N/A

Detection Criteria:

c

c

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_NIT\_CH\_B, DEM\_ EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B NIT status data v SS!SyntaxError, vSS!Bviolation) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_NIT\_CH\_B, DEM\_ EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel B NIT status data v SS!SyntaxError, vSS!Bviolation) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_SW\_CH\_A, DEM\_ EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A symbol window status data vSS!SyntaxError, v SS!Bviolation, vSS!TxConflict) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_SW\_CH\_A, DEM\_ EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel A symbol window status data vSS!SyntaxError, v SS!Bviolation, vSS!TxConflict) is set

(SWS\_FrIf\_55120)

(SWS\_FrIf\_55120)

(SWS\_FrIf\_45120)

(SWS\_FrIf\_45120)

Fail The channel status information shall be

Pass The channel status information shall be

Fail The channel status information shall be

Pass The channel status information shall be

4

<span id="page-47-1"></span>**[SWS\_FrIf\_05428]** dFor "Error detection in SW on channel A" see [\[SWS\\_FrIf\\_05323\]](#page-47-0)c

Long Description: This production error shall be issued when an error in SW on channel A was

48 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-47-0"></span>**[SWS\_FrIf\_05323] Error detection in SW on channel A** d

detected.

Short Description: Error detection in SW on channel A

Error Name: FRIF\_E\_SW\_CH\_A

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous MIL illumination: N/A

Detection Criteria:

Detection Criteria:

c

c

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous MIL illumination: N/A

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_SW\_CH\_B, DEM\_ EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B symbol window status data vSS!SyntaxError, v SS!Bviolation, vSS!TxConflict) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_SW\_CH\_B, DEM\_ EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel B symbol window status data vSS!SyntaxError, v SS!Bviolation, vSS!TxConflict) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_ACS\_CH\_A , DEM\_ EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A aggregated channel status vSS!SyntaxError, v SS!ContentError, vSS!Bviolation, v SS!TxConflict) is set (SWS\_Fr

If\_75120)

(SWS\_FrIf\_65120)

(SWS\_FrIf\_65120)

<span id="page-48-2"></span>**[SWS\_FrIf\_05429]** dFor "Error detection in SW on channel B" see [\[SWS\\_FrIf\\_05324\]](#page-48-0)c

Long Description: This production error shall be issued when an error in SW on channel B was

<span id="page-48-3"></span>**[SWS\_FrIf\_05431]** dFor "Error detection in ACS on channel A" see [\[SWS\\_FrIf\\_05325\]](#page-48-1)c

Long Description: This production error shall be issued when an error in ACS on channel A was

Detection Criteria: Fail The channel status information shall be

5

49 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-48-1"></span>**[SWS\_FrIf\_05325] Error detection in ACS on channel A** d

detected

Short Description: Error detection in ACS on channel A

Error Name: FRIF\_E\_ACS\_CH\_A

Recommended DTC: N/A

Fail The channel status information shall be

Pass The channel status information shall be

<span id="page-48-0"></span>**[SWS\_FrIf\_05324] Error detection in SW on channel B** d

detected.

Short Description: Error detection in SW on channel B

Error Name: FRIF\_E\_SW\_CH\_B

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous MIL illumination: N/A

Detection Criteria:

c

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_ACS\_CH\_A , DEM\_ EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel A aggregated channel status vSS!SyntaxError, v SS!ContentError, vSS!Bviolation, v SS!TxConflict) is set (SWS\_Fr

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_SW\_CH\_B, DEM\_ EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B symbol window status data vSS!SyntaxError, v SS!Bviolation, vSS!TxConflict) is set

reported to DEM as Dem\_SetEvent Status (FRIF\_E\_ACS\_CH\_B , DEM\_ EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel B aggregated channel status vSS!SyntaxError, v SS!ContentError, vSS!Bviolation, v SS!TxConflict) is set (SWS\_Fr

(SWS\_FrIf\_85120)

If\_85120)

Pass The channel status information shall be

Fail The channel status information shall be

Pass The channel status information shall be

If\_75120)

4

<span id="page-49-1"></span>**[SWS\_FrIf\_05430]** dFor "Error detection in ACS on channel B" see [\[SWS\\_FrIf\\_05326\]](#page-49-0)c

Long Description: This production error shall be issued when an error in ACS on channel B was

50 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-49-0"></span>**[SWS\_FrIf\_05326] Error detection in ACS on channel B** d

detected

Short Description: Error detection in ACS on channel B

Error Name: FRIF\_E\_ACS\_CH\_B

Recommended DTC: N/A

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous MIL illumination: N/A

Detection Criteria:

Secondary Parameters: N/A Time Required: N/A Monitor Frequency continuous MIL illumination: N/A

c

c

<span id="page-50-0"></span>**7.7.4 Extended Production Errors**

There are no extended production errors.

51 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-51-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

[00378](#page-17-10)

*Module Header File Imported Type*

Dem Rte\_Dem\_Type.h Dem\_EventIdType

FrTrcv Fr\_GeneralTypes.h FrTrcv\_TrcvModeType

Std Std\_Types.h Std\_ReturnType

<span id="page-51-3"></span>**[SWS\_FrIf\_05001] Definition of imported datatypes of module FrIf**

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventStatusType Fr\_GeneralTypes.h Fr\_ChannelType Fr\_GeneralTypes.h Fr\_ErrorModeType Fr\_GeneralTypes.h Fr\_POCStateType Fr\_GeneralTypes.h Fr\_POCStatusType Fr\_GeneralTypes.h Fr\_RxLPduStatusType Fr\_GeneralTypes.h Fr\_SlotAssignmentType Fr\_GeneralTypes.h Fr\_SlotModeType Fr\_GeneralTypes.h Fr\_StartupStateType Fr\_GeneralTypes.h Fr\_TxLPduStatusType

Fr\_GeneralTypes.h Fr\_WakeupStatusType

Std\_Types.h Std\_VersionInfoType

This chapter lists the data types that the FlexRay Interface defines.

Fr\_GeneralTypes.h FrTrcv\_TrcvWUReasonType

52 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Upstream requirements:* [SRS\\_BSW\\_00348,](#page-16-9) [SRS\\_BSW\\_00353,](#page-16-10) [SRS\\_BSW\\_00304,](#page-16-11) [SRS\\_BSW\\_-](#page-17-10)

<span id="page-51-1"></span>**8.1 Imported types**

d

Comtype

Fr

c

<span id="page-51-2"></span>**8.2 Type definitions**

communication, the FlexRay cluster is not

the FlexRay cluster is synchronized.

synchronized.

<span id="page-52-0"></span>**8.2.1 FrIf\_ConfigType**

*Available via* FrIf.h

<span id="page-52-1"></span>**8.2.2 FrIf\_StateType**

*Available via* FrIf.h

<span id="page-52-2"></span>**8.2.3 FrIf\_StateTransitionType**

*Name* FrIf\_StateTransitionType

*Kind* Enumeration

*Name* FrIf\_StateType *Kind* Enumeration

*Elements*

c

*Range*

c

*Range*

*Name* FrIf\_ConfigType *Kind* Structure

**[SWS\_FrIf\_05301] Definition of datatype FrIf\_ConfigType** d

<span id="page-52-3"></span>Implementation specific *Type* –

*Comment* –

pointers of this type are allowed.

**[SWS\_FrIf\_05755] Definition of datatype FrIf\_StateType** d

*Description* Variables of this type are used to represent the FrIf\_State of a FlexRay CC.

**[SWS\_FrIf\_05303] Definition of datatype FrIf\_StateTransitionType** d

*Description* Variables of this type are used to represent the FrIf\_State of a FlexRay CC.

5

53 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Description* This type contains the implementation-specific post build time configuration structure. Only

<span id="page-52-4"></span>FRIF\_STATE\_OFFLINE – The FlexRay CC is not ready for

FRIF\_STATE\_ONLINE – The FlexRay CC is ready for communication,

<span id="page-52-5"></span>FRIF\_GOTO\_OFFLINE – Literal for requesting transition into FRIF\_

FRIF\_GOTO\_ONLINE – Literal for requesting transition into FRIF\_

STATE\_OFFLINE

STATE\_ONLINE state.

4

This is a list of API services (functions) the FrIf module provides to upper layer BSW

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-17-11) [SRS\\_BSW\\_00101,](#page-16-12) [SRS\\_BSW\\_00358,](#page-16-13) [SRS\\_BSW\\_-](#page-17-12)

[const FrIf\\_ConfigType\\*](#page-52-3) FrIf\_ConfigPtr

*Parameters (in)* FrIf\_ConfigPtr Base pointer to the configuration structure of the FlexRay

Interface.

The AUTOSAR ECU StateManager calls this FlexRay Interface API service with the address of the static configuration structure of the FrIf module in parameter FrIf\_Config

54 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**[SWS\_FrIf\_05156]** dThe function FrIf\_Init shall carry out the following actions:

*Available via* FrIf.h

<span id="page-53-0"></span>**8.3 Function definitions**

<span id="page-53-2"></span>**[SWS\_FrIf\_05003] Definition of API function FrIf\_Init**

[00414,](#page-17-12) [SRS\\_Fr\\_05013](#page-17-13)

c

d

c

Note:

Ptr.

modules.

<span id="page-53-1"></span>**8.3.1 FrIf\_Init**

*Service Name* FrIf\_Init

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrIf\_Init (

)

*Return value* void – *Description* Initializes the FlexRay Interface.

1. Configure the FlexRay Interface module: initialize the local memory space used to store the PDU data and the PDU properties and state variables and the Flex

2. The initialization of the memory space has to make sure that the PDU-related

Ray Interface State Machine.

*Upstream requirements:* [SRS\\_Fr\\_05031](#page-17-5)

)

*Description* Initialized a FlexRay CC.

*Service Name* FrIf\_ControllerInit

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

function Fr\_ControllerInit() by:

*Sync/Async* Synchronous

<span id="page-54-0"></span>**8.3.2 FrIf\_ControllerInit**

c

d

c

static buffer status is set to "outdated"

<span id="page-54-1"></span>**[SWS\_FrIf\_05004] Definition of API function FrIf\_ControllerInit**

*Syntax* Std\_ReturnType FrIf\_ControllerInit (

IDX to the Det\_ReportError service of the DET module.c

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05158]** dIf parameter FrIf\_CtrlIdx of FrIf\_ControllerInit has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_ControllerInit shall report development error code FRIF\_E\_INV\_CTRL\_

**[SWS\_FrIf\_05159]** dThe function FrIf\_ControllerInit shall wrap the FlexRay Driver API

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

55 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

2. Calling Fr\_ControllerInit() of the determined FlexRay Driver module with the pa-

**[SWS\_FrIf\_05160]** dCaveats of FrIf\_ControllerInit: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

**[SWS\_FrIf\_05021] Definition of API function FrIf\_SetAbsoluteTimer** d

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

*Description* Wraps the FlexRay Driver API function Fr\_SetAbsoluteTimer().

INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

FrIf\_CtrlIdx Index of the FlexRay CC to address. FrIf\_AbsTimerIdx Index of the absolute timer to address. FrIf\_Cycle FlexRay Cycle number to be set.

FrIf\_Offset Number of Macroticks to be set.

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05234]** dIf parameter FrIf\_CtrlIdx of FrIf\_SetAbsoluteTimer has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetAbsoluteTimer shall report development error code FRIF\_E\_

**[SWS\_FrIf\_05235]** dThe function FrIf\_SetAbsoluteTimer shall wrap This API service of the FlexRay Interface wraps the FlexRay Driver API function Fr\_SetAbsoluteTimer()

56 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Syntax* Std\_ReturnType FrIf\_SetAbsoluteTimer ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx, uint8 FrIf\_Cycle, uint16 FrIf\_Offset

rameters determined as described above.

c

[\[SWS\\_FrIf\\_05003\]](#page-53-2)c

<span id="page-55-0"></span>**8.3.3 FrIf\_SetAbsoluteTimer**

*Service ID [hex]* 0x19

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

*Parameters (in)*

c

by:

*Sync/Async* Synchronous

*Service Name* FrIf\_SetAbsoluteTimer

)

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

6. Calling Fr\_SetAbsoluteTimer() of the determined FlexRay Driver module with the

**[SWS\_FrIf\_05236]** dCaveats of FrIf\_SetAbsoluteTimer: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

**[SWS\_FrIf\_05025] Definition of API function FrIf\_EnableAbsoluteTimerIRQ** d

FrIf\_AbsTimerIdx Index of the absolute timer to address.

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05246]** dIf parameter FrIf\_CtrlIdx of FrIf\_EnableAbsoluteTimerIRQ has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect

57 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

2. Setting parameters

4. Fr\_Cycle to FrIf\_Cycle

5. Fr\_Offset to FrIf\_Offset

<span id="page-56-0"></span>**8.3.4 FrIf\_EnableAbsoluteTimerIRQ**

*Service Name* FrIf\_EnableAbsoluteTimerIRQ

)

*Service ID [hex]* 0x1d

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrIf\_EnableAbsoluteTimerIRQ ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_EnableAbsoluteTimerIRQ().

[\[SWS\\_FrIf\\_05003\]](#page-53-2).c

c

3. Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

parameters determined as described above.

equals ON), the function FrIf\_EnableAbsoluteTimerIRQ shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05247]** dThe function FrIf\_EnableAbsoluteTimerIRQ shall wrap the Flex

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

3. Calling Fr\_EnableAbsoluteTimerIRQ() of the determined FlexRay Driver module

**[SWS\_FrIf\_05248]** dCaveats of FrIf\_EnableAbsoluteTimerIRQ: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

**[SWS\_FrIf\_05029] Definition of API function FrIf\_AckAbsoluteTimerIRQ** d

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_AbsTimerIdx Index of the absolute timer to address.

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

58 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_AckAbsoluteTimerIRQ()

Ray Driver API function Fr\_EnableAbsoluteTimerIRQ() by:

(a) Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

with the parameters determined as described above.

2. Setting parameters

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-57-0"></span>**8.3.5 FrIf\_AckAbsoluteTimerIRQ**

*Service Name* FrIf\_AckAbsoluteTimerIRQ

)

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrIf\_AckAbsoluteTimerIRQ ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

c

**[SWS\_FrIf\_05258]** dIf parameter FrIf\_CtrlIdx of FrIf\_AckAbsoluteTimerIRQ has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_AckAbsoluteTimerIRQ shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05259]** dThe function FrIf\_AckAbsoluteTimerIRQ shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

3. Calling Fr\_AckAbsoluteTimerIRQ() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05260]** dCaveats of FrIf\_AckAbsoluteTimerIRQ: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

<span id="page-58-1"></span>**[SWS\_FrIf\_05005] Definition of API function FrIf\_StartCommunication**

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

5

59 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

Driver API function Fr\_AckAbsoluteTimerIRQ() by:

(a) Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

the parameters determined as described above.

*Syntax* Std\_ReturnType FrIf\_StartCommunication ( uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

2. Setting parameters

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-58-0"></span>**8.3.6 FrIf\_StartCommunication**

*Upstream requirements:* [SRS\\_Fr\\_05015](#page-17-14)

*Service Name* FrIf\_StartCommunication

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

)

c

d

4

**[SWS\_FrIf\_05161]** dIf parameter FrIf\_CtrlIdx of FrIf\_StartCommunication has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_StartCommunication shall report development error code

**[SWS\_FrIf\_05162]** dThe function FrIf\_StartCommunication shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

2. Calling Fr\_StartCommunication() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05163]** dCaveats of FrIf\_StartCommunication: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called,

<span id="page-59-1"></span>**[SWS\_FrIf\_05006] Definition of API function FrIf\_HaltCommunication**

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

5

60 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

*Description* Wraps the FlexRay Driver API function Fr\_StartCommunication().

Driver API function Fr\_StartCommunication() by:

the parameters determined as described above.

*Upstream requirements:* [SRS\\_BSW\\_00336,](#page-16-14) [SRS\\_Fr\\_05063](#page-17-15)

*Syntax* Std\_ReturnType FrIf\_HaltCommunication ( uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Available via* FrIf.h

see [\[SWS\\_FrIf\\_05003\]](#page-53-2)c

<span id="page-59-0"></span>**8.3.7 FrIf\_HaltCommunication**

*Service Name* FrIf\_HaltCommunication

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous

)

c

c

d

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

4 *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05164]** dIf parameter FrIf\_CtrlIdx of FrIf\_HaltCommunication has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_HaltCommunication shall report development error code FRIF\_

**[SWS\_FrIf\_05165]** dThe function FrIf\_HaltCommunication shall wrap the FlexRay

• Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

• Calling Fr\_HaltCommunication() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05166]** dCaveats of FrIf\_HaltCommunication: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called,

<span id="page-60-1"></span>**[SWS\_FrIf\_05007] Definition of API function FrIf\_AbortCommunication**

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx 5

61 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Description* Wraps the FlexRay Driver API function Fr\_HaltCommunication().

E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

Driver API function Fr\_HaltCommunication() by:

the parameters determined as described above.

*Available via* FrIf.h

see [\[SWS\\_FrIf\\_05003\]](#page-53-2)c

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

<span id="page-60-0"></span>**8.3.8 FrIf\_AbortCommunication**

*Upstream requirements:* [SRS\\_Fr\\_05016](#page-17-16)

*Service Name* FrIf\_AbortCommunication

)

*Syntax* Std\_ReturnType FrIf\_AbortCommunication ( uint8 FrIf\_CtrlIdx

c

c

d

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

4

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05167]** dIf parameter FrIf\_CtrlIdx of FrIf\_AbortCommunication has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_AbortCommunication shall report development error code

**[SWS\_FrIf\_05168]** dThe function FrIf\_AbortCommunication shall wrap the FlexRay

• Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

• Calling Fr\_AbortCommunication() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05169]** dCaveats of FrIf\_AbortCommunication: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

development mode.

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_AbortCommunication().

Driver API function Fr\_AbortCommunication() by:

the parameters determined as described above.

**[SWS\_FrIf\_05170] Definition of API function FrIf\_GetState** d

uint8 FrIf\_ClstIdx,

[FrIf\\_StateType\\*](#page-52-4) FrIf\_StatePtr

5

62 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Syntax* Std\_ReturnType FrIf\_GetState (

)

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2)c

*Service Name* FrIf\_GetState

*Sync/Async* Synchronous

*Service ID [hex]* 0x07

<span id="page-61-0"></span>**8.3.9 FrIf\_GetState**

c

c

4

*Parameters (out)* FrIf\_StatePtr Pointer to a memory location where the retrieved FrIfState will be stored *Return value* Std\_ReturnType E\_OK: Function was successfully executed. State transition

**[SWS\_FrIf\_05171]** dIf parameter FrIf\_ClstIdx of FrIf\_GetState has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetState shall report development error code FRIF\_E\_INV\_CLST\_IDX to the

**[SWS\_FrIf\_05172]** dIf parameter FrIf\_StatePtr of FrIf\_GetState equals NULL\_PTR and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetState shall report development error code FRIF\_E\_PARAM\_POINTER to

**[SWS\_FrIf\_05173]** dCaveats of FrIf\_GetState: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

[FrIf\\_StateTransitionType](#page-52-5) FrIf\_StateTransition

FrIf\_StateTransition Requested FrIf state transition.

5

63 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

request was accepted.

E\_NOT\_OK: Function execution failed due to detected errors.

State transition request was not accepted.

*Parameters (in)* FrIf\_ClstIdx Index of the cluster addressed.

*Reentrancy* Reentrant

*Description* Get current FrIf state.

Det\_ReportError service of the DET module.c

the Det\_ReportError service of the DET module.c

*Syntax* Std\_ReturnType FrIf\_SetState (

)

**[SWS\_FrIf\_05174] Definition of API function FrIf\_SetState** d

uint8 FrIf\_ClstIdx,

*Parameters (in)* FrIf\_ClstIdx Index of the cluster addressed.

*Parameters (inout)* None

*Available via* FrIf.h

[\[SWS\\_FrIf\\_05003\]](#page-53-2)c

<span id="page-62-0"></span>**8.3.10 FrIf\_SetState**

*Service Name* FrIf\_SetState

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x08

*Parameters (inout)* None

c

E\_NOT\_OK: Function execution failed due to detected errors.

State transition request was not accepted.

4

**[SWS\_FrIf\_05175]** dIf parameter FrIf\_ClstIdx of FrIf\_SetState has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetState shall report development error code FRIF\_E\_INV\_CLST\_IDX to the

**[SWS\_FrIf\_05037]** dIf parameter FrIf\_StateTransition of FrIf\_SetState has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetState shall report development error code FRIF\_E\_INV\_

**[SWS\_FrIf\_05176]** dCaveats of FrIf\_SetState: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

**[SWS\_FrIf\_05010] Definition of callback function FrIf\_SetWakeupChannel** d

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

5

64 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

controller FrIf\_CtrlIdx.

Fr\_ChannelType FrIf\_ChnlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

FRIF\_STATE to the Det\_ReportError service of the DET module.c

request was accepted.

*Return value* Std\_ReturnType E\_OK: Function was successfully executed. State transition

*Parameters (out)* None

*Available via* FrIf.h

[\[SWS\\_FrIf\\_05003\]](#page-53-2)c

<span id="page-63-0"></span>**8.3.11 FrIf\_SetWakeupChannel**

*Service Name* FrIf\_SetWakeupChannel

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType FrIf\_SetWakeupChannel ( uint8 FrIf\_CtrlIdx,

c

*Description* Requests FrIf state machine transition.

Det\_ReportError service of the DET module.c

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

4 *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05500]** dIf parameter FrIf\_CtrlIdx of FrIf\_SetWakeupChannel has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetWakeupChannel shall report development error code FRIF\_

**[SWS\_FrIf\_05177]** dIf parameter FrIf\_ChnlIdx of FrIf\_SetWakeupChannel has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetWakeupChannel shall report development error code

**[SWS\_FrIf\_05178]** dThe function FrIf\_SetWakeupChannel shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

3. Calling Fr\_SetWakeupChannel() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05179]** dCaveats of FrIf\_SetWakeupChannel: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called,

65 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

*Description* Wraps the FlexRay Driver API function Fr\_SetWakeupChannel(). The enum value "FR\_

CHANNEL\_AB" shall not be used.

E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

Driver API function Fr\_SetWakeupChannel() by:

2. Setting parameters Fr\_ChnlIdx to FrIf\_ChnlIdx

the parameters determined as described above.

*Available via* FrIf.h

c

c

see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

development mode.

<span id="page-65-0"></span>**8.3.12 FrIf\_SendWUP**

d

c

c

*Upstream requirements:* [SRS\\_Fr\\_05018](#page-17-17)

*Syntax* Std\_ReturnType FrIf\_SendWUP (

)

*Service Name* FrIf\_SendWUP

*Sync/Async* Asynchronous

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

function Fr\_SendWUP() by:

[\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-65-1"></span>**[SWS\_FrIf\_05011] Definition of API function FrIf\_SendWUP**

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_SendWUP().

to the Det\_ReportError service of the DET module.c

eters determined as described above.

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05180]** dIf parameter FrIf\_CtrlIdx of FrIf\_SendWUP has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SendWUP shall report development error code FRIF\_E\_INV\_CTRL\_IDX

**[SWS\_FrIf\_05181]** dThe function FrIf\_SendWUP shall wrap the FlexRay Driver API

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

2. Calling Fr\_SendWUP() of the determined FlexRay Driver module with the param-

**[SWS\_FrIf\_05182]** dCaveats of FrIf\_SendWUP: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

66 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

<span id="page-66-0"></span>**8.3.13 FrIf\_GetPOCStatus**

d

c

c

[\[SWS\\_FrIf\\_05003\]](#page-53-2).c

*Upstream requirements:* [SRS\\_Fr\\_05022](#page-17-18)

*Service Name* FrIf\_GetPOCStatus

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* FrIf.h

API function Fr\_GetPOCStatus() by:

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType FrIf\_GetPOCStatus (

uint8 FrIf\_CtrlIdx,

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_GetPOCStatus().

INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

2. Setting parameters Fr\_POCStatusPtr to FrIf\_POCStatusPtr

parameters determined as described above.

Fr\_POCStatusType\* FrIf\_POCStatusPtr

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Parameters (out)* FrIf\_POCStatusPtr Pointer to a memory location where output value will be stored. *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05190]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetPOCStatus has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetPOCStatus shall report development error code FRIF\_E\_

**[SWS\_FrIf\_05192]** dThe function FrIf\_GetPOCStatus shall wrap the FlexRay Driver

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

3. Calling Fr\_GetPOCStatus() of the determined FlexRay Driver module with the

**[SWS\_FrIf\_05193]** dCaveats of FrIf\_GetPOCStatus: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

67 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

<span id="page-66-1"></span>**[SWS\_FrIf\_05014] Definition of API function FrIf\_GetPOCStatus**

<span id="page-67-0"></span>**8.3.14 FrIf\_GetGlobalTime**

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Available via* FrIf.h

API function Fr\_GetGlobalTime() by:

3. Fr\_CylcePtr to FrIf\_CyclePtr

Fr\_MacroTickPtr to FrIf\_MacroTickPtr

parameters determined as described above.

2. Setting parameters

c

c

*Sync/Async* Synchronous

*Service Name* FrIf\_GetGlobalTime

)

**[SWS\_FrIf\_05015] Definition of API function FrIf\_GetGlobalTime** d

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Parameters (out)* FrIf\_CyclePtr Pointer to a memory location where output value will be stored.

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05194]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetGlobalTime has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetGlobalTime shall report development error code FRIF\_E\_

**[SWS\_FrIf\_05195]** dThe function FrIf\_GetGlobalTime shall wrap the FlexRay Driver

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

4. Calling Fr\_GetGlobalTime() of the determined FlexRay Driver module with the

68 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_MacroTickPtr Pointer to a memory location where output value will be stored.

development mode.

Important Note: FrIf\_GetGlobalTime may be called within an exclusive area.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Syntax* Std\_ReturnType FrIf\_GetGlobalTime (

uint8 FrIf\_CtrlIdx, uint8\* FrIf\_CyclePtr, uint16\* FrIf\_MacroTickPtr

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_GetGlobalTime().

INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05196]** dCaveats of FrIf\_GetGlobalTime: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

**[SWS\_FrIf\_05017] Definition of API function FrIf\_AllowColdstart** d

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05200]** dIf parameter FrIf\_CtrlIdx of FrIf\_AllowColdstart has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_AllowColdstart shall report development error code FRIF\_E\_

**[SWS\_FrIf\_05201]** dThe function FrIf\_AllowColdstart shall wrap the FlexRay Driver

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

2. Calling Fr\_AllowColdstart() of the determined FlexRay Driver module with the

**[SWS\_FrIf\_05202]** dCaveats: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

69 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Syntax* Std\_ReturnType FrIf\_AllowColdstart (

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_AllowColdstart().

INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

parameters determined as described above.

[\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-68-0"></span>**8.3.15 FrIf\_AllowColdstart**

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

API function Fr\_AllowColdstart() by:

c

c

*Sync/Async* Asynchronous

*Service Name* FrIf\_AllowColdstart

)

<span id="page-69-0"></span>**8.3.16 FrIf\_GetMacroticksPerCycle**

*Service Name* FrIf\_GetMacroticksPerCycle

)

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-69-1"></span>**8.3.17 FrIf\_GetMacrotickDuration**

*Service Name* FrIf\_GetMacrotickDuration

*Service ID [hex]* 0x31

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* uint16 FrIf\_GetMacrotickDuration (

uint8 FrIf\_CtrlIdx

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* uint16 FrIf\_GetMacroticksPerCycle (

*Description* Retrieves the amount of Macroticks per Cycle

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* uint16 Number of Macroticks per Cycle

**[SWS\_FrIf\_05018] Definition of API function FrIf\_GetMacroticksPerCycle** d

**[SWS\_FrIf\_05203]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetMacroticksPerCycle has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetMacroticksPerCycle shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.

This API service of the FlexRay Interface retrieves the number of Macroticks per Flex Ray Cycle of the FlexRay Cluster with index FrIf\_CtrlIdx out of the static configuration.c

**[SWS\_FrIf\_05204]** dCaveats of FrIf\_GetMacroticksPerCycle: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

**[SWS\_FrIf\_05019] Definition of API function FrIf\_GetMacrotickDuration** d

5

70 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

4

**[SWS\_FrIf\_05191]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetMacrotickDuration: has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetMacrotickDuration: shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.

This API service of the FlexRay Interface retrieves duration of one Macrotick in nanoseconds of the FlexRay Cluster with index FrIf\_CtrlIdx out of the static configu-

**[SWS\_FrIf\_05754]** dCaveats of FrIf\_GetMacrotickDuration: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* uint16 Duration of one Macrotick in ns

**[SWS\_FrIf\_05033] Definition of API function FrIf\_Transmit** d

PduIdType TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

71 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Syntax* Std\_ReturnType FrIf\_Transmit (

)

*Description* Requests transmission of a PDU.

*Description* Retrieves the Duration of a Macrotick in ns

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2)c

*Service Name* FrIf\_Transmit

*Sync/Async* Synchronous

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

c

<span id="page-70-0"></span>**8.3.18 FrIf\_Transmit**

c

ration.c

) This decoupling mechanism

FrIf\_Transmit() shall return E\_NOT\_OK in case the FrIf's state is FRIF\_STATE\_OF-

**[SWS\_FrIf\_05205]** dIf parameter TxPduId of FrIf\_Transmit has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_Transmit shall report development error code FRIF\_E\_INV\_TXPDUID to the

<span id="page-71-1"></span>**[SWS\_FrIf\_05207]** dIf the parameter FrIfAllowedDynamicSduLength is set to false and/or if the parameter FrIfImmediate is set to true for the passed TxPduId, the passed SduDataPtr in parameter PduInfoPtr of FrIf\_Transmit shall be checked for NULL\_PTR in case development error detection is enabled (i.e. FrIfDevErrorDetect equals ON). If in this case the passed SduDataPtr equals NULL\_PTR, the function FrIf\_Transmit shall report the development error code FRIF\_E\_PARAM\_POINTER to the Det\_ReportError

In case of decoupled transmission the PDU with index TxPduId is not yet passed to the underlying FlexRay Driver module for transmission. FrIf only remembers the

between the call of FrIf\_Transmit() and the execution of the FrIfCommunicationAction

munication System and thus may call FrIf\_Transmit() at any point in time.

at (from the BSW's point of view) any arbitrary point in time.

• The upper layer BSW module may operate asynchronously to the FlexRay Com-

• The upper layer BSW module must permanently buffer the PDU's payload date and must be able to handle a call of its LSduR\_FrIfTriggerTransmit() API service

**[SWS\_FrIf\_05208]** dIn case of immediate transmission the function FrIf\_Transmit shall pass the PDU (single PDU, no Update bit) to the underlying FlexRay Driver module

<span id="page-71-2"></span>**[SWS\_FrIf\_05757]** d"If parameter TxPduId is configured for an immediate PDU, and if configuration parameter FrIfAllowDynamicLSduLength is set to FALSE, the provided length in PduInfoPtr shall be compared with the static configured length (see

If the length information does not match, FrIf\_Transmit() shall return E\_NOT\_OK and shall not perform the immediate PDU transmission. If development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_Transmit() shall report

72 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**[SWS\_FrIf\_05318]** d

service of the DET module.

immediately for transmission.c

[\[ECUC\\_FrIf\\_06054\]](#page-154-0)).

Det\_ReportError service of the DET module.c

PDU's transmission request (increment TrigTxCounter [5](#page-71-0)

(see [\[ECUC\\_FrIf\\_06067\]](#page-161-0)) has some implications:

<span id="page-71-0"></span><sup>5</sup>Limited by static configuration see [FrIfCounterLimit](#page-167-0)

FLINE.c

c

development error code FRIF\_E\_INV\_PDULENGTH to the Det\_ReportError service of

**[SWS\_FrIf\_05209]** dCaveats of FrIf\_Transmit: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

<span id="page-72-1"></span>**[SWS\_FrIf\_05034] Definition of API function FrIf\_SetTransceiverMode**

Fr\_ChannelType FrIf\_ChnlIdx, FrTrcv\_TrcvModeType FrIf\_TrcvMode

FrIf\_CtrlIdx Index of the FlexRay CC to address.

FrIf\_TrcvMode Transceiver mode to be set.

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Transceiver Driver's API service

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_SetTransceiverMode(). The enum

**[SWS\_FrIf\_05210]** dIf parameter FrIf\_CtrlIdx of FrIf\_SetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetTransceiverMode shall report development error code

**[SWS\_FrIf\_05211]** dIf parameter FrIf\_ChnlIdx of FrIf\_SetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect

73 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

value "FR\_CHANNEL\_AB" shall not be used.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

service has returned E\_NOT\_OK.

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

controller FrIf\_CtrlIdx.

has returned E\_OK.

the DET module.c

[\[SWS\\_FrIf\\_05003\]](#page-53-2)c

d

c

<span id="page-72-0"></span>**8.3.19 FrIf\_SetTransceiverMode**

*Upstream requirements:* [SRS\\_Fr\\_05039](#page-17-19)

*Service Name* FrIf\_SetTransceiverMode

*Service ID [hex]* 0x13

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType FrIf\_SetTransceiverMode ( uint8 FrIf\_CtrlIdx,

equals ON), the function FrIf\_SetTransceiverMode shall report development error code

**[SWS\_FrIf\_05212]** dThe function FrIf\_SetTransceiverMode shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

3. Calling FrTrcv\_SetTransceiverMode() of the determined FlexRay Driver module

**[SWS\_FrIf\_05213]** dCaveats of FrIf\_SetTransceiverMode: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called,

<span id="page-73-1"></span>**[SWS\_FrIf\_05035] Definition of API function FrIf\_GetTransceiverMode**

Fr\_ChannelType FrIf\_ChnlIdx,

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

FrTrcv\_TrcvModeType\* FrIf\_TrcvModePtr

*Parameters (out)* FrIf\_TrcvModePtr Pointer to a memory location where output value will be stored. 5

74 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

controller FrIf\_CtrlIdx.

FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

Transceiver Driver API function FrTrcv\_SetTransceiverMode() by:

with the parameters determined as described above.

• FrTrcv\_TrcvMode to FrIf\_TrcvMode

2. Setting parameters

see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-73-0"></span>**8.3.20 FrIf\_GetTransceiverMode**

*Upstream requirements:* [SRS\\_Fr\\_05157](#page-18-5)

*Service Name* FrIf\_GetTransceiverMode

)

*Syntax* Std\_ReturnType FrIf\_GetTransceiverMode ( uint8 FrIf\_CtrlIdx,

c

d

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

4 *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Transceiver Driver's API service

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiverMode(). The enum

**[SWS\_FrIf\_05214]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverMode shall report development error code

**[SWS\_FrIf\_05215]** dIf parameter FrIf\_ChnlIdx of FrIf\_GetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverMode shall report development error code

**[SWS\_FrIf\_05216]** dThe function FrIf\_GetTransceiverMode shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

3. Calling FrTrcv\_GetTransceiverMode() of the determined FlexRay Driver module

**[SWS\_FrIf\_05217]** dCaveats of FrIf\_GetTransceiverMode: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

75 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

Transceiver Driver API function FrTrcv\_GetTransceiverMode() by:

• FrTrcv\_TrcvModePtr to FrIf\_TrcvModePtr

with the parameters determined as described above.

value "FR\_CHANNEL\_AB" shall not be used.

*Available via* FrIf.h

2. Setting parameters

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

c

c

has returned E\_OK.

service has returned E\_NOT\_OK.

<span id="page-75-0"></span>**8.3.21 FrIf\_GetTransceiverWUReason**

*Service Name* FrIf\_GetTransceiverWUReason

)

*Service ID [hex]* 0x15

*Parameters (inout)* None

*Available via* FrIf.h

2. Setting parameters

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

*Upstream requirements:* [SRS\\_BSW\\_00375,](#page-16-15) [SRS\\_Fr\\_05158](#page-18-6)

*Syntax* Std\_ReturnType FrIf\_GetTransceiverWUReason ( uint8 FrIf\_CtrlIdx,

Fr\_ChannelType FrIf\_ChnlIdx,

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

<span id="page-75-1"></span>**[SWS\_FrIf\_05036] Definition of API function FrIf\_GetTransceiverWUReason**

FrTrcv\_TrcvWUReasonType\* FrIf\_TrcvWUReasonPtr

*Parameters (out)* FrIf\_TrcvWUReasonPtr Pointer to a memory location where output value will be stored. *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Transceiver Driver's API service

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiverWUReason(). The

**[SWS\_FrIf\_05218]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetTransceiverWUReason has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverWUReason shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05219]** dIf parameter FrIf\_ChnlIdx of FrIf\_GetTransceiverWUReason has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverWUReason shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05220]** dThe function FrIf\_GetTransceiverWUReason shall wrap the Flex

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

76 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Ray Transceiver Driver API function FrTrcv\_GetTransceiverWUReason() by:

• FrTrcv\_TrcvWUReasonPtr to FrIf\_WUReasonPtr

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

enum value "FR\_CHANNEL\_AB" shall not be used.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

service has returned E\_NOT\_OK.

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

controller FrIf\_CtrlIdx.

has returned E\_OK.

3. Calling FrTrcv\_GetTransceiverWUReason() of the determined FlexRay Driver

**[SWS\_FrIf\_05221]** dCaveats of FrIf\_GetTransceiverWUReason: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

<span id="page-76-1"></span>**[SWS\_FrIf\_05039] Definition of API function FrIf\_ClearTransceiverWakeup**

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

service has returned E\_NOT\_OK.

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

controller FrIf\_CtrlIdx.

has returned E\_OK.

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Transceiver Driver's API service

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_ClearTransceiverWakeup(). The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05230]** dIf parameter FrIf\_CtrlIdx of FrIf\_ClearTransceiverWakeup has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_ClearTransceiverWakeup shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05231]** dIf parameter FrIf\_ChnlIdx of FrIf\_ClearTransceiverWakeup has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect

77 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

module with the parameters determined as described above.

c

d

c

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-76-0"></span>**8.3.22 FrIf\_ClearTransceiverWakeup**

*Upstream requirements:* [SRS\\_Fr\\_05161](#page-18-7)

*Service Name* FrIf\_ClearTransceiverWakeup

)

*Service ID [hex]* 0x18

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType FrIf\_ClearTransceiverWakeup ( uint8 FrIf\_CtrlIdx,

Fr\_ChannelType FrIf\_ChnlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

equals ON), the function FrIf\_ClearTransceiverWakeup shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05232]** dThe function FrIf\_ClearTransceiverWakeup shall wrap the Flex

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

2. Calling FrTrcv\_ClearTransceiverWakeup() of the determined FlexRay Driver mod-

**[SWS\_FrIf\_05233]** dCaveats of FrIf\_ClearTransceiverWakeup: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

**[SWS\_FrIf\_05023] Definition of API function FrIf\_CancelAbsoluteTimer** d

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_AbsTimerIdx Index of the absolute timer to address.

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05240]** dIf parameter FrIf\_CtrlIdx of FrIf\_CancelAbsoluteTimer has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect

78 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_CancelAbsoluteTimer() .

Ray Transceiver Driver API function FrTrcv\_ClearTransceiverWakeup() by:

ule with the parameters determined as described above.

c

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-77-0"></span>**8.3.23 FrIf\_CancelAbsoluteTimer**

*Service Name* FrIf\_CancelAbsoluteTimer

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous

)

*Syntax* Std\_ReturnType FrIf\_CancelAbsoluteTimer ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

equals ON), the function FrIf\_CancelAbsoluteTimer shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05241]** dThe function FrIf\_CancelAbsoluteTimer shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

3. Calling Fr\_CancleAbsoluteTimer() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05242]** dCaveats of FrIf\_CancelAbsoluteTimer: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

**[SWS\_FrIf\_05027] Definition of API function FrIf\_GetAbsoluteTimerIRQStatus** d

FrIf\_AbsTimerIdx Index of the absolute timer to address.

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Parameters (out)* FrIf\_IRQStatusPtr Pointer to a memory location where output value will be stored. *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

79 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Driver API function Fr\_CancelAbsoluteTimer() by:

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-78-0"></span>**8.3.24 FrIf\_GetAbsoluteTimerIRQStatus**

*Service Name* FrIf\_GetAbsoluteTimerIRQStatus

)

*Service ID [hex]* 0x1f

*Parameters (inout)* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous

c

2. Setting parameters Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

*Syntax* Std\_ReturnType FrIf\_GetAbsoluteTimerIRQStatus ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx, boolean\* FrIf\_IRQStatusPtr

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

*Description* Wraps the FlexRay Driver API function Fr\_GetAbsoluteTimerIRQStatus()

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

the parameters determined as described above.

**[SWS\_FrIf\_05252]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetAbsoluteTimerIRQStatus has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetAbsoluteTimerIRQStatus shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET mod-

**[SWS\_FrIf\_05253]** dThe function FrIf\_GetAbsoluteTimerIRQStatus shall wrap the Flex

1. Translating (based on static FrIf module configuration) the FlexRay CC index Fr If\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific CC index Fr\_CtrlIdx).

3. Calling Fr\_GetAbsoluteTimerIRQStatus() of the determined FlexRay Driver mod-

**[SWS\_FrIf\_05254]** dCaveats of FrIf\_GetAbsoluteTimerIRQStatus: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

**[SWS\_FrIf\_05031] Definition of API function FrIf\_DisableAbsoluteTimerIRQ** d

FrIf\_AbsTimerIdx Index of the absolute timer to address.

5

80 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Ray Driver API function Fr\_GetAbsoluteTimerIRQStatus() by:

• Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

• Fr\_IRQStatusPtr to FrIf\_IRQStatusPtr

ule with the parameters determined as described above.

*Syntax* Std\_ReturnType FrIf\_DisableAbsoluteTimerIRQ ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

ule.c

c

2. Setting parameters

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-79-0"></span>**8.3.25 FrIf\_DisableAbsoluteTimerIRQ**

*Service Name* FrIf\_DisableAbsoluteTimerIRQ

)

*Service ID [hex]* 0x23

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

4 *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05264]** dIf parameter FrIf\_CtrlIdx of FrIf\_DisableAbsoluteTimerIRQ has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_DisableAbsoluteTimerIRQ shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05266]** dCaveats of FrIf\_DisableAbsoluteTimerIRQ: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

*Description* Wraps the FlexRay Driver API function Fr\_DisableAbsoluteTimerIRQ().

**[SWS\_FrIf\_05239] Definition of API function FrIf\_GetCycleLength** d

*Reentrancy* Non Reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

for the FlexRay controller with index FrIf\_CtrlIdx.

INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

*Description* This API returns the configured time of the configuration parameter "GdCycle" in nanoseconds

**[SWS\_FrIf\_05237]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetCycleLength has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetCycleLength shall report development error code FRIF\_E\_

81 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* uint32 Time in unit of nanoseconds

uint8 FrIf\_CtrlIdx

*Available via* FrIf.h

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-80-0"></span>**8.3.26 FrIf\_GetCycleLength**

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous

*Service Name* FrIf\_GetCycleLength

*Syntax* uint32 FrIf\_GetCycleLength (

)

c

development mode.

**[SWS\_FrIf\_05238]** dCaveats of FrIf\_GetCycleLength: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

[\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-81-1"></span>**8.4.1 FrIf\_AllSlots**

*Service Name* FrIf\_AllSlots

*Sync/Async* Synchronous *Reentrancy* non reentrant

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

CTRL\_IDX and return E\_NOT\_OK.c

c

<span id="page-81-0"></span>**8.4 Optional Function Definitions**

*Syntax* Std\_ReturnType FrIf\_AllSlots (

)

**[SWS\_FrIf\_05020] Definition of API function FrIf\_AllSlots** d

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

**[SWS\_FrIf\_05412]** dThe function FrIf\_AllSlots shall be pre compile time

configurable ON/OFF by the configuration parameter FrIfAllSlotsSupport

(derived from configuration parameter FrIfAllSlotsSupport, see ECUC\_FrIf\_06108)c

**[SWS\_FrIf\_05706]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_AllSlots is called before the FrIf was initialized successfully, the function Fr If\_AllSlots shall raise the development error FRIF\_E\_UNINIT and return E\_NOT\_OK.c

**[SWS\_FrIf\_05707]** dIf development error detection for the Fr module is enabled: the function FrIf\_AllSlots shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_Ctrl Idx is invalid, the function FrIf\_AllSlots shall raise the development error FRIF\_E\_INV\_

82 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Description* Wraps the FlexRay Driver API function Fr\_AllSlots

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

development mode.

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

<span id="page-82-0"></span>**8.4.2 FrIf\_GetChannelStatus**

*Service ID [hex]* 0x26

*Parameters (inout)* None

*Available via* FrIf.h

E\_UNINIT and return E\_NOT\_OK.c

error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

*Parameters (out)*

FrIf\_06105)c

c

*Sync/Async* Synchronous

*Service Name* FrIf\_GetChannelStatus

)

*Reentrancy* Non Reentrant for the same device

information.

**[SWS\_FrIf\_05030] Definition of API function FrIf\_GetChannelStatus** d

uint16\* FrIf\_ChannelAStatusPtr, uint16\* FrIf\_ChannelBStatusPtr

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

stored.

stored. *Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

*Description* Wraps the FlexRay Driver API function Fr\_GetChannelStatus() and gets the channel status

**[SWS\_FrIf\_05413]** dThe function FrIf\_GetChannelStatus shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetGetChannelStatusSupport

(derived from configuration parameter FrIfGetGetChannelStatusSupport, see ECUC\_

**[SWS\_FrIf\_05708]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_GetChannelStatus is called before the FrIf module was initialized successfully, the function FrIf\_GetChannelStatus shall raise the development error FRIF\_

**[SWS\_FrIf\_05709]** dIf development error detection for the FrIf module is enabled: the function FrIf\_GetChannelStatus shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetChannelStatus shall raise the development

83 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_ChannelAStatusPtr Address where the bitcoded channel A status information shall be

FrIf\_ChannelBStatusPtr Address where the bitcoded channel B status information shall be

*Syntax* Std\_ReturnType FrIf\_GetChannelStatus ( uint8 FrIf\_CtrlIdx,

<span id="page-83-0"></span>**8.4.3 FrIf\_GetClockCorrection**

*Service Name* FrIf\_GetClockCorrection

*Service ID [hex]* 0x29

*Parameters (inout)* None

*Available via* FrIf.h

ECUC\_FrIf\_06106)c

UNINIT and return E\_NOT\_OK.c

c

*Sync/Async* Synchronous

)

*Reentrancy* Non Reentrant for the same device

correction values.

**[SWS\_FrIf\_05071] Definition of API function FrIf\_GetClockCorrection** d

sint16\* FrIf\_RateCorrectionPtr, sint32\* FrIf\_OffsetCorrectionPtr

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

*Parameters (out)* FrIf\_RateCorrectionPtr Address where the current rate correction value shall be stored.

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

**[SWS\_FrIf\_05414]** dThe function FrIf\_GetClockCorrection shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetClockCorrectionSupport

**[SWS\_FrIf\_05711]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_GetClockCorrection is called before the FrIf was initialized successfully, the function FrIf\_GetClockCorrection shall raise the development error FRIF\_E\_

**[SWS\_FrIf\_05712]** dIf development error detection for the FrIf module is enabled: the function FrIf\_GetClockCorrection shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetClockCorrection shall raise the develop-

84 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

(derived from configuration parameter FrIfGetClockCorrectionSupport, see

ment error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

*Description* Wraps the FlexRay Driver API function Fr\_GetClockCorrection () and gets the current clock

FrIf\_OffsetCorrectionPtr Address where the current offset correction value shall be stored.

*Syntax* Std\_ReturnType FrIf\_GetClockCorrection ( uint8 FrIf\_CtrlIdx,

<span id="page-84-0"></span>**8.4.4 FrIf\_GetSyncFrameList**

*Service Name* FrIf\_GetSyncFrameList

)

*Reentrancy* Non Reentrant for the same device

*Service ID [hex]* 0x2a

*Parameters (inout)* None

*Available via* FrIf.h

ECUC\_FrIf\_06107)c

c

*Parameters (out)*

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType FrIf\_GetSyncFrameList ( uint8 FrIf\_CtrlIdx, uint8 FrIf\_ListSize,

**[SWS\_FrIf\_05072] Definition of API function FrIf\_GetSyncFrameList** d

uint16\* FrIf\_ChannelAEvenListPtr, uint16\* FrIf\_ChannelBEvenListPtr, uint16\* FrIf\_ChannelAOddListPtr, uint16\* FrIf\_ChannelBOddListPtr

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

FrIf\_ListSize Size of the arrays passed via parameters: FrIf\_ChannelAEvenList

FrIf\_ChannelAEvenListPtr Address the list of syncframes on channel A within the even

syncframe has been seen. FrIf\_ChannelBEvenListPtr Address the list of syncframes on channel B within the even

syncframe has been seen. FrIf\_ChannelAOddListPtr Address the list of syncframes on channel A within the odd

syncframe has been seen.

syncframe has been seen.

received or transmitted on channel A and channel B via the even and odd communication cycle.

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

**[SWS\_FrIf\_05415]** dThe function FrIf\_GetSyncFrameList shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetSyncFrameListSupport

85 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

(derived from configuration parameter FrIfGetSyncFrameListSupport, see

*Description* Wraps the FlexRay Driver API function Fr\_GetSyncFrameList and gets a list of syncframes

FrIf\_ChannelBOddListPtr Address the list of syncframes on channel B within the odd

Ptr FrIf\_ChannelBEvenListPtr FrIf\_ChannelAOddListPtr FrIf\_ ChannelBOddListPtr. The service must ensure to not write more entries into those arrays than granted by this parameter.

communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

**[SWS\_FrIf\_05715]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_GetSyncFrameList is called before the Fr was initialized successfully, the function FrIf\_GetSyncFrameList shall raise the development error FRIF\_E\_UNINIT

**[SWS\_FrIf\_05716]** dIf development error detection for the FrIf module is enabled: the function FrIf\_GetSyncFrameList shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetSyncFrameList shall raise the development

**[SWS\_FrIf\_05073] Definition of API function FrIf\_GetNumOfStartupFrames** d

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

**[SWS\_FrIf\_05416]** dThe function FrIf\_GetNumOfStartupFrames shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetNumOfStartup FramesSupport (derived from configuration parameter FrIfGetNumOfStartupFrames

**[SWS\_FrIf\_05721]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_GetNumOfStartupFrames is called before the FrIf was initialized successfully, the function FrIf\_GetNumOfStartupFrames shall raise the development error

86 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Description* Wraps the FlexRay Driver API function Fr\_GetNumOfStartupFrames and gets a list of the

Address where the number of startup frames seen within the last

even/odd cycle pair shall be stored.

current number of startup frames seen on the cluster. See variable vStartupPairs of [12] for

uint8\* FrIf\_NumOfStartupFramesPtr

error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

*Syntax* Std\_ReturnType FrIf\_GetNumOfStartupFrames ( uint8 FrIf\_CtrlIdx,

<span id="page-85-0"></span>**8.4.5 FrIf\_GetNumOfStartupFrames**

*Service Name* FrIf\_GetNumOfStartupFrames

)

*Reentrancy* Non Reentrant for the same device

FramesPtr

details.

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous

*Parameters (out)* FrIf\_NumOfStartup

Support, see ECUC\_FrIf\_06104)c

FRIF\_E\_UNINIT and return E\_NOT\_OK.c

and return E\_NOT\_OK.c

**[SWS\_FrIf\_05722]** dIf development error detection for the FrIf module is enabled: the function FrIf\_GetNumOfStartupFrames shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetNumOfStartupFrames shall raise the

development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

**[SWS\_FrIf\_05102] Definition of API function FrIf\_GetWakeupRxStatus** d

uint8\* FrIf\_WakeupRxStatusPtr

information from the FlexRay controller.

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Parameters (out)* FrIf\_WakeupRxStatusPtr Address where bitcoded wakeup reception status shall be stored.

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors. *Description* Wraps the FlexRay Driver API function Fr\_GetWakeupRxStatus and gets the wakeup received

**[SWS\_FrIf\_05417]** dThe function FrIf\_GetWakeupRxStatus shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetWakeupRxStatusSupport (derived from configuration parameter FrIfGetWakeupRxStatusSupport, see ECUC\_Fr

**[SWS\_FrIf\_05700]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_GetWakeupRxStatus is called before the Fr was initialized successfully, the function FrIf\_GetWakeupRxStatus shall raise the development error FRIF\_E\_

**[SWS\_FrIf\_05701]** dIf development error detection for the FrIf module is enabled: the function FrIf\_GetWakeupRxStatus shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetWakeupRxStatus shall raise the

87 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

Bit 0: Wakeup received on channel A indicator Bit 1: Wakeup

received on channel B indicator Bit 2-7: Unused

<span id="page-86-0"></span>**8.4.6 FrIf\_GetWakeupRxStatus**

*Service ID [hex]* 0x2b

*Parameters (inout)* None

*Available via* FrIf.h

UNINIT and return E\_NOT\_OK.c

c

If\_06111)c

*Sync/Async* Synchronous

*Service Name* FrIf\_GetWakeupRxStatus

)

*Reentrancy* Non Reentrant for the same device

*Syntax* Std\_ReturnType FrIf\_GetWakeupRxStatus ( uint8 FrIf\_CtrlIdx,

E\_NOT\_OK: Cancellation was rejected by the destination module.

<span id="page-87-0"></span>**8.4.7 FrIf\_CancelTransmit**

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

and return E\_NOT\_OK.c

of indexing.

c

*Sync/Async* Synchronous

*Service Name* FrIf\_CancelTransmit

)

module.

FRIF\_E\_INV\_TXPDUID and return E\_NOT\_OK.c

**[SWS\_FrIf\_05070] Definition of API function FrIf\_CancelTransmit** d

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identification of the PDU to be cancelled.

*Return value* Std\_ReturnType E\_OK: Cancellation was executed successfully by the destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer communication

**[SWS\_FrIf\_05713]** dThe function FrIf\_CancelTransmit shall be pre compile time configurable ON/OFF by the configuration parameter FrIfCancelTransmitSupport (derived from configuration parameter FrIfCancelTransmitSupport, see ECUC\_FrIf\_00002)c

**[SWS\_FrIf\_05703]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_CancelTransmit is called before the FrIf was initialized successfully, the function FrIf\_CancelTransmit shall raise the development error FRIF\_E\_UNINIT

**[SWS\_FrIf\_05704]** dIf development error detection for the FrIf module is enabled: the function FrIf\_CancelTransmit shall check the parameter TxPduId for being valid. If Tx PduId is invalid, the function FrIf\_CancelTransmit shall raise the development error

<span id="page-87-1"></span>**[SWS\_FrIf\_05705]** dFor Transmit Cancellation, the following steps are performed:

2. If TxConfCounter > 0 for this PDU, contine with step 3). Else, stop here.

(a) Fr\_CtrlIdx is derived according to the indexing scheme described in chapter

88 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

1. Decrement TrigTxCounter for the IPDU that shall be canceled.

3. Call FlexRay Driver's API function Fr\_CancelTxLPdu():

*Syntax* Std\_ReturnType FrIf\_CancelTransmit ( PduIdType TxPduId

(b) Fr\_LPduIdx is set to the configured L-PDU buffer index [Configuration Parameter FrIfLPduIdx, see [\[ECUC\\_FrIf\\_06058\]](#page-150-1)] associated with the Commu-

4. Increment TrigTxCounter (limited by FrIfCounterLimit) for all other I-PDUs within

5. Decrement TxConfCounter for all other I-PDUs within that L-PDU that have a Tx

6. Decrement the TxConfCounter for the IPDU that has been initiated by the Cancel

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

*Description* Wraps the FlexRay Driver Function Fr\_DisableLPdu. It disables the hardware resource of an

**[SWS\_FrIf\_05418]** dThe function FrIf\_DisableLPdu shall be pre compile time configurable ON/OFF by the configuration parameter FrIfDisableLPduSupport (derived from

**[SWS\_FrIf\_05717]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_DisableLPdu is called before the FrIf was initialized successfully, the function FrIf\_DisableLPdu shall raise the development error FRIF\_E\_UNINIT and return E\_

89 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

configuration parameter FrIfDisableLPduSupport, see ECUC\_FrIf\_06110)c

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame

E\_NOT\_OK: API call aborted due to errors.

nication Operation.

ConfCounter > 0.

Transmit API call.

<span id="page-88-0"></span>**8.4.8 FrIf\_DisableLPdu**

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

*Sync/Async* Synchronous

*Service Name* FrIf\_DisableLPdu

c

c

NOT\_OK.c

that L-PDU that have a TxConfCounter > 0.

**[SWS\_FrIf\_05710] Definition of API function FrIf\_DisableLPdu** d

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

LPdu for transmission/reception.

*Syntax* Std\_ReturnType FrIf\_DisableLPdu (

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_FrIf\_05714]** dIf development error detection for the FrIf module is enabled: the function FrIf\_DisableLPdu shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_ CtrlIdx is invalid, the function FrIf\_DisableLPdu shall raise the development error FRIF\_

**[SWS\_FrIf\_05032] Definition of API function FrIf\_GetTransceiverError** d

Fr\_ChannelType FrIf\_ChnlIdx, uint8 FrIf\_BranchIdx, uint32\* FrIf\_BusErrorState

*Reentrancy* Function is non reentrant for the same channel of the same controller.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Parameters (out)* FrIf\_BusErrorState Address where the transceiver error state is stored.

value "FR\_CHANNEL\_AB" shall not be used.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiverError. The enum

**[SWS\_FrIf\_05419]** dThe function FrIf\_GetTransceiverError shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetTransceiverErrorSupport (derived from configuration parameter FrIfGetTransceiverErrorSupport, see ECUC\_Fr

**[SWS\_FrIf\_05718]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_GetTransceiverError is called before the FrIf was initialized successfully, the function FrIf\_GetTransceiverError shall raise the development error FRIF\_E\_

**[SWS\_FrIf\_05719]** dIf development error detection for the FrIf module is enabled: the function FrIf\_GetTransceiverError shall check the parameter FrIf\_CtrlIdx for being valid.

90 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_CtrlIdx Index of the FlexRay CC to address.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

transceiver to which the API call has to be applied.

E\_NOT\_OK: API call aborted due to errors

FrIf\_BranchIdx This zero based index identifies the branch of the (active star)

controller FrIf\_CtrlIdx.

*Syntax* Std\_ReturnType FrIf\_GetTransceiverError ( uint8 FrIf\_CtrlIdx,

E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

<span id="page-89-0"></span>**8.4.9 FrIf\_GetTransceiverError**

*Service Name* FrIf\_GetTransceiverError

)

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* FrIf.h

UNINIT and return E\_NOT\_OK.c

*Parameters (in)*

c

If\_06101)c

*Sync/Async* Synchronous

If FrIf\_CtrlIdx is invalid, the function FrIf\_GetTransceiverError shall raise the develop-

**[SWS\_FrIf\_05720]** dIf parameter FrIf\_ChnlIdx of FrIf\_GetTransceiverError has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverError shall report development error code

**[SWS\_FrIf\_05728]** dThe function FrIf\_GetTransceiverError shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

3. Calling FrTrcv\_GetTransceiverError of the determined FlexRay Transceiver mod-

**[SWS\_FrIf\_05085] Definition of API function FrIf\_EnableTransceiverBranch** d

FrIf\_CtrlIdx Index of the FlexRay CC to address.

5

91 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

transceiver to which the API call has to be applied.

FrIf\_BranchIdx This zero based index identifies the branch of the (active star)

controller FrIf\_CtrlIdx.

FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

ment error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK.c

Transceiver Driver API function FrTrcv\_GetTransceiverError by:

• FrTrcv\_BusErrorState to FrIf\_BusErrorState

*Syntax* Std\_ReturnType FrIf\_EnableTransceiverBranch ( uint8 FrIf\_CtrlIdx,

uint8 FrIf\_BranchIdx

Fr\_ChannelType FrIf\_ChnlIdx,

ule with the parameters determined as described above.

• FrTrcv\_BranchIdx to FrIf\_BranchIdx

<span id="page-90-0"></span>**8.4.10 FrIf\_EnableTransceiverBranch**

*Service Name* FrIf\_EnableTransceiverBranch

)

*Service ID [hex]* 0x36

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

2. Setting parameters

c

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

4 *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Transceiver Driver's API service

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_EnableTransceiverBranch. The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05420]** dThe function FrIf\_EnableTransceiverBranch shall be pre compile time configurable ON/OFF by the configuration parameter FrIfEnableTransceiver BranchSupport (derived from configuration parameter FrIfEnableTransceiverBranch

**[SWS\_FrIf\_05302]** dIf parameter FrIf\_CtrlIdx of FrIf\_EnableTransceiverBranch has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_EnableTransceiverBranch shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05304]** dIf parameter FrIf\_ChnlIdx of FrIf\_EnableTransceiverBranch has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_EnableTransceiverBranch shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05306]** dThe function FrIf\_EnableTransceiverBranch shall wrap the Flex

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

3. Calling FrTrcv\_EnableTransceiverBranch of the determined FlexRay Driver mod-

**[SWS\_FrIf\_05307]** dIf development error detection for the FrIf module is enabled: if the function FrIf\_EnableTransceiverBranch is called before the Fr was initialized successfully, the function FrIf\_EnableTransceiverBranch shall raise the development error

92 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

Ray Transceiver Driver API function FrIf\_EnableTransceiverBranch by:

2. Setting parameter: FrTrcv\_BranchIdx to FrIf\_BranchIdx

FRIF\_E\_UNINIT and return E\_NOT\_OK.c

ule with the parameters determined as described above.

*Available via* FrIf.h

Support, see ECUC\_FrIf\_06103)c

c

c

has returned E\_OK.

service has returned E\_NOT\_OK.

<span id="page-92-0"></span>**8.4.11 FrIf\_DisableTransceiverBranch**

*Service Name* FrIf\_DisableTransceiverBranch

)

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrIf.h

Support, see ECUC\_FrIf\_06102)c

Support, see ECUC\_FrIf\_06102)c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_FrIf\_05028] Definition of API function FrIf\_DisableTransceiverBranch** d

FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* Std\_ReturnType E\_OK: The call of the FlexRay Transceiver Driver's API service

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_DisableTransceiverBranch. The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05421]** dThe function FrIf\_DisableTransceiverBranch shall be pre compile time configurable ON/OFF by the configuration parameter FrIfDisableTransceiver BranchSupport (derived from configuration parameter FrIfDisableTransceiverBranch

**[SWS\_FrIf\_05425]** dThe function FrIf\_DisableTransceiverBranch shall be pre compile time configurable ON/OFF by the configuration parameter FrIfDisableTransceiver BranchSupport (derived from configuration parameter FrIfDisableTransceiverBranch

**[SWS\_FrIf\_05756]** dIf parameter FrIf\_CtrlIdx of FrIf\_DisableTransceiverBranch has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_DisableTransceiverBranch shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05243]** dIf parameter FrIf\_ChnlIdx of FrIf\_DisableTransceiverBranch has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_DisableTransceiverBranch shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

93 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

transceiver to which the API call has to be applied.

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

FrIf\_BranchIdx This zero based index identifies the branch of the (active star)

service has returned E\_NOT\_OK.

controller FrIf\_CtrlIdx.

has returned E\_OK.

*Syntax* Std\_ReturnType FrIf\_DisableTransceiverBranch ( uint8 FrIf\_CtrlIdx,

uint8 FrIf\_BranchIdx

Fr\_ChannelType FrIf\_ChnlIdx,

**[SWS\_FrIf\_05305]** dThe function FrIf\_DisableTransceiverBranch shall wrap the Flex

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

3. Calling FrTrcv\_DisableTransceiverBranch() of the determined FlexRay Driver

**[SWS\_FrIf\_05308]** dCaveats of FrIf\_DisableTransceiverBranch: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx)

Ray Transceiver Driver API function FrIf\_DisableTransceiverBranch by:

module with the parameters determined as described above.

**[SWS\_FrIf\_05048] Definition of API function FrIf\_ReconfigLPdu** d

Fr\_ChannelType FrIf\_ChnlIdx, uint8 FrIf\_CycleRepetition, uint8 FrIf\_CycleOffset, uint8 FrIf\_PayloadLength, uint16 FrIf\_HeaderCRC

FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver. FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame. FrIf\_FrameId FlexRay Frame ID the FrIf\_LPdu shall be configured to. FrIf\_ChnlIdx FlexRay Channel the FrIf\_LPdu shall be configured to. FrIf\_CycleRepetition Cycle Repetition part of the cycle filter mechanism FrIf\_LPdu shall be configured to.

FrIf\_CycleOffset Cycle Offset part of the cycle filter mechanism FrIf\_LPdu shall be

FrIf\_PayloadLength Payloadlength in units of bytes the FrIf\_LPduIdx shall be

configured to.

configured to.

5

94 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_HeaderCRC Header CRC the FrIf\_LPdu shall be configured to.

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx, uint16 FrIf\_FrameId,

2. Setting parameter: FrTrcv\_BranchIdx to FrIf\_BranchIdx

c

called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-93-0"></span>**8.4.12 FrIf\_ReconfigLPdu**

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* FrIf\_ReconfigLPdu

)

*Syntax* Std\_ReturnType FrIf\_ReconfigLPdu (

4

*Description* Calls the FlexRay Driver's API Fr\_ReconfigLPdu. The enum value "FR\_CHANNEL\_AB" shall

**[SWS\_FrIf\_05422]** dThe function FrIf\_ReconfigLPdu shall be pre compile time configurable ON/OFF by the configuration parameter FrIfReconfigLPduSupport (derived from

**[SWS\_FrIf\_05309]** dIf parameter FrIf\_CtrlIdx of FrIf\_ReconfigLPdu has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_ReconfigLPdu shall report development error code FRIF\_E\_INV\_CTRL\_

**[SWS\_FrIf\_05310]** dIf parameter FrIf\_ChnlIdx of FrIf\_ReconfigLPdu has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_ReconfigLPdu shall report development error code FRIF\_E\_

**[SWS\_FrIf\_05311]** dIf parameter FrIf\_LPduIdx of FrIf\_ReconfigLPdu has an invalid value (i.e. outside of LPdu range or if FrIfReconfigurable of this LPdu is not set to TRUE) and development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the FrIf\_ReconfigLPdu shall report development error code FRIF\_E\_INV\_LPDU\_

**[SWS\_FrIf\_05312]** dIf parameter FrIf\_FrameId of FrIf\_ReconfigLPdu has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the FrIf\_ReconfigLPdu shall report development error code FRIF\_E\_INV\_

95 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

configuration parameter FrIfReconfigLPduSupport, see ECUC\_FrIf\_06109)c

E\_NOT\_OK: API call aborted due to errors.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

not be used.

IDX to the Det\_ReportError service of the DET module.c

IDX to the Det\_ReportError service of the DET module.c

FRAME\_ID to the Det\_ReportError service of the DET module.c

INV\_CHNL\_IDX to the Det\_ReportError service of the DET module.c

*Parameters (out)* None

*Available via* FrIf.h

c

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

<span id="page-95-0"></span>**8.4.13 FrIf\_GetNmVector**

*Service ID [hex]* 0x0f

*Parameters (inout)* None

*Available via* FrIf.h

GetNmVector function.c

[\[SWS\\_FrIf\\_05003\]](#page-53-2)c

c

*Sync/Async* Synchronous

*Service Name* FrIf\_GetNmVector

*Syntax* Std\_ReturnType FrIf\_GetNmVector (

)

*Description* Derives the FlexRay NM Vector.

**[SWS\_FrIf\_05016] Definition of API function FrIf\_GetNmVector** d

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of FrIf\_CtrlIdx

*Parameters (out)* FrIf\_NmVectorPtr Pointer to a memory location where output value will be stored. *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

<span id="page-95-1"></span>**[SWS\_FrIf\_05423]** dThe function FrIf\_GetNmVector shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetNmVectorSupport (derived from

**[SWS\_FrIf\_05197]** dIf parameter FrIf\_CtrlIdx of FrIf\_GetNmVector has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetNmVector shall report development error code FRIF\_E\_INV\_CTRL\_

**[SWS\_FrIf\_05198]** dThe function FrIf\_GetNmVector wraps the FlexRay Driver API Fr\_

**[SWS\_FrIf\_05199]** dCaveats of FrIf\_GetNmVector: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be called, see

96 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

configuration parameter FrIfGetNmVectorSupport, see [\[ECUC\\_FrIf\\_06114\]](#page-123-0))c

IDX to the Det\_ReportError service of the DET module.c

development mode.

uint8 FrIf\_CtrlIdx, uint8\* FrIf\_NmVectorPtr

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

<span id="page-96-0"></span>**8.4.14 FrIf\_GetVersionInfo**

*Service Name* FrIf\_GetVersionInfo

*Service ID [hex]* 0x01

*Available via* FrIf.h

<span id="page-96-1"></span>**8.4.15 FrIf\_ReadCCConfig**

*Service ID [hex]* 0x3b

*Service Name* FrIf\_ReadCCConfig

)

*Syntax* Std\_ReturnType FrIf\_ReadCCConfig (

uint8 FrIf\_CtrlIdx, uint8 FrIf\_ConfigParamIdx, uint32\* FrIf\_ConfigParamValuePtr

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void FrIf\_GetVersionInfo (

)

*Return value* void –

*Description* Returns the version information of this module.

uration parameter FrIfVersionInfoApi, see ECUC\_FrIf\_06083)c

**[SWS\_FrIf\_05313] Definition of API function FrIf\_ReadCCConfig** d

d

c

<span id="page-96-2"></span>**[SWS\_FrIf\_05002] Definition of API function FrIf\_GetVersionInfo**

Std\_VersionInfoType\* FrIf\_VersionInfoPtr

*Parameters (out)* FrIf\_VersionInfoPtr Pointer to a memory location where the FlexRay Interface version

**[SWS\_FrIf\_05424]** dThe function FrIf\_GetVersionInfo shall be pre compile time configurable ON/OFF by the configuration parameter FrIfVersionInfoApi (derived from config-

**[SWS\_FrIf\_05151]** dIf parameter FrIf\_VersionInfoPtr of FrIf\_GetVersionInfo equals NULL\_PTR and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetVersionInfo shall report development error code FRIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module.c

5

97 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

information shall be stored.

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-17-20) [SRS\\_BSW\\_00411](#page-17-21)

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

4

*Parameters (out)* FrIf\_ConfigParamValuePtr Pointer to a memory location where output value will be stored. *Return value* Std\_ReturnType E\_OK: The call of the FlexRay Driver's API service has returned E\_OK.

**[SWS\_FrIf\_05314]** dThe function FrIf\_ReadCCConfig wraps the FlexRay Driver API

**[SWS\_FrIf\_05315]** dIf parameter FrIf\_CtrlIdx of FrIf\_ReadCCConfig has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_ReadCCConfig shall report development error code FRIF\_E\_

FrIf\_ConfigParamIdx Index of the configuration parameter to read.

development mode.

*Reentrancy* Non Reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* Wraps the FlexRay Driver API function Fr\_ReadCCConfig().

INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.c

**[SWS\_FrIf\_05726] Definition of API function FrIf\_EnableBusMirroring** d

boolean FrIf\_MirroringActive

*Parameters (in)* FrIf\_ClstIdx Index of the FlexRay cluster to address.

FrIf\_MirroringActive TRUE: Mirror\_ReportFlexRayFrame will be called for each frame

FlexRay CC.

5

98 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

received or transmitted on the addressed FlexRay CC. FALSE: Mirror\_ReportFlexRayFrame will not be called for the addressed

*Syntax* Std\_ReturnType FrIf\_EnableBusMirroring ( uint8 FrIf\_ClstIdx,

*Sync/Async* Synchronous

*Parameters (inout)* None

*Available via* FrIf.h

Fr\_ReadCCConfig function.c

<span id="page-97-0"></span>**8.4.16 FrIf\_EnableBusMirroring**

*Service Name* FrIf\_EnableBusMirroring

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

c

E\_NOT\_OK: Wrong FrIf\_CtrlIdx, or mirroring is globally disabled

4

*Description* Enables or disables mirroring for all FlexRay controllers connected to the addressed FlexRay

**[SWS\_FrIf\_05727]** dThe function FrIf\_EnableBusMirroring shall be pre compile time configurable ON/OFF by the configuration parameter FrIfBusMirroringSupport (see

**[SWS\_FrIf\_05040] Definition of API function FrIf\_JobListExec\_<FrIfCluster.Short**

(see FrIfBusMirroringSupport).

*Return value* Std\_ReturnType E\_OK: Mirroring mode was changed.

cluster.

<span id="page-98-0"></span>**8.5 Interrupt Service Routines**

<span id="page-98-1"></span>**8.5.1 FrIf\_JobListExec\_<FrIfCluster.ShortName>**

*Service Name* FrIf\_JobListExec\_<FrIfCluster.ShortName>

void )

*Syntax* void FrIf\_JobListExec\_<FrIfCluster.ShortName> (

*Description* Processes the FlexRay Job List of the FlexRay Cluster with index ClstIdx.

ist once per FlexRay Cluster of a FlexRay Interface module.c

For a detailed description of this API service, please refer to chapter [Section](#page-34-0) [7.6.4.2.](#page-34-0)

**[SWS\_FrIf\_05270]** dThe function FrIf\_JobListExec\_<FrIfCluster.ShortName> shall ex-

99 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Available via* FrIf.h

ECUC\_FrIf\_06124).c

*Service ID [hex]* 0x32

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrIf.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

**Name>** d

c

Note:

c

**[SWS\_FrIf\_05271]** dThe function name of each instance of FrIf\_JobListExec\_<FrIf Cluster.ShortName> shall contain the short name of the respective FlexRay Cluster

For each FlexRay Cluster (identified by index ClstIdx), the respective API service FrIf\_ JobListExec\_<FrIfCluster.ShortName> must be registered in the AUTOSAR OS as the ISR of an absolute timer of a FlexRay CC connected to the FlexRay Cluster with index

Note: If the CC guarantees asynchronous buffer access, the execution of FrIf\_JobList

**[SWS\_FrIf\_05272]** dCaveats of FrIf\_JobListExec\_<FrIfCluster.ShortName>: The Flex Ray Interface module has to be initialized with a call of FrIf\_Init() before this API service

**[SWS\_FrIf\_05041] Definition of API function FrIf\_CheckWakeupByTransceiver** d

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_CheckWakeupByTransceiver(). The

100 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

enum value "FR\_CHANNEL\_AB" shall not be used.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

controller FrIf\_CtrlIdx.

ClstIdx, if the CC does not guarantee asynchronous buffer access.c

Exec<FrIfCluster.ShortName> can run in a regular OS task.

This is a list of functions provided for other modules.

<span id="page-99-1"></span>**8.6.1 FrIf\_CheckWakeupByTransceiver**

*Service Name* FrIf\_CheckWakeupByTransceiver

)

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrIf.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void FrIf\_CheckWakeupByTransceiver (

uint8 FrIf\_CtrlIdx,

Fr\_ChannelType FrIf\_ChnlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

may be called, see [\[SWS\\_FrIf\\_05003\]](#page-53-2).c

<span id="page-99-0"></span>**8.6 Callback notifications**

(FrIfCluster).

**[SWS\_FrIf\_05274]** dIf parameter FrIf\_CtrlIdx of FrIf\_CheckWakeupByTransceiver has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_CheckWakeupByTransceiver shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET mod-

**[SWS\_FrIf\_05275]** dIf parameter FrIf\_ChnlIdx of FrIf\_CheckWakeupByTransceiver has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_CheckWakeupByTransceiver shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET mod-

**[SWS\_FrIf\_05276]** dThe function FrIf\_CheckWakeupByTransceiver shall wrap the Flex

1. Translating (based on static FrIf module configuration) the tuple (FlexRay CC index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

2. Calling FrTrcv\_CheckWakeupByTransceiver() of the determined FlexRay Driver

**[SWS\_FrIf\_05277]** dCaveats of FrIf\_CheckWakeupByTransceiver: The FlexRay Interface module has to be initialized with a call of FrIf\_Init() before this API service may be

**[SWS\_FrIf\_05042] Definition of scheduled function FrIf\_MainFunction\_<FrIfClus-**

101 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

*Description* This function will be called cyclically by a task body provided by the BSW Scheduler.

Ray Transceiver Driver API function FrTrcv\_CheckWakeupByTransceiver() by:

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

module with the parameters determined as described above.

ule.c

ule.c

c

c

called, see SWS\_FrIf\_05003.c

<span id="page-100-0"></span>**8.7 Scheduled functions**

**ter.ShortName>** d

*Service ID [hex]* 0x27

*Available via* SchM\_FrIf.h

<span id="page-100-1"></span>**8.7.1 FrIf\_MainFunction\_<FrIfCluster.ShortName>**

*Service Name* FrIf\_MainFunction\_<FrIfCluster.ShortName>

void )

*Syntax* void FrIf\_MainFunction\_<FrIfCluster.ShortName> (

This cyclically executed API service of the FlexRay Interface serves the following pur-

• Program the absolute timer interrupt in order to start the execution of FrIf\_JobList Exec\_<FrIfCluster.ShortName>() if the CC does not support asynchronous buffer

• Monitoring the proper (in time) execution of the FrIf\_JobListExec\_<FrIfClus-

Pre condition: The function FrIf\_MainFunction\_<FrIfCluster.ShortName> is cyclically

Since the duration of a FlexRay Cycle may be different for two Clusters of an ECU, the calling period (parameter FrIfMainFunctionPeriod) of this API service shall be config-

The parameter FrIfMainFunctionPeriod determines for each FlexRay cluster of a Flex Ray Interface module the calling period, which is provided for the BSW scheduler mod-

**[SWS\_FrIf\_05278]** dThe function FrIf\_MainFunction\_<FrIfCluster.ShortName> shall

**[SWS\_FrIf\_05279]** dThe function name of each instance of FrIf\_MainFunction\_<FrIf Cluster.ShortName> shall contain the short name of the respective FlexRay Cluster

This chapter defines all API services which are required from other BSW modules to

102 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

ter.ShortName>() and resynchronize the Joblist if necessary.

Please refer to chapter [Section](#page-24-0) [7.3](#page-24-0) for a detailed description.

called from a task body provided by the BSW Scheduler module.

urable independently for each Cluster at system configuration time.

exist once per FlexRay Cluster of a FlexRay Interface module.c

This chapter lists all API services required from other BSW modules.

Note:

poses:

ule.

(FrIfCluster).c

<span id="page-101-0"></span>**8.8 Expected interfaces**

<span id="page-101-1"></span>**8.8.1 Mandatory Interfaces**

fulfill the core functionality of the FlexRay Interface.

access.

been configured then this callout shall be called.

Important Note: Fr\_GetGlobalTime may be called

<span id="page-102-1"></span>**[SWS\_FrIf\_05043] Definition of mandatory interfaces required by module FrIf** d

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Fr\_AckAbsoluteTimerIRQ Fr.h Resets the interrupt condition of an absolute timer.

COLDSTART'.

within an exclusive area.

transceiver.

Fr\_AbortCommunication Fr.h Invokes the CC CHI command 'FREEZE'.

Fr\_AllowColdstart Fr.h Invokes the CC CHI command 'ALLOW\_

Fr\_CheckTxLPduStatus Fr.h Checks the transmit status of the LSdu.

Fr\_GetAbsoluteTimerIRQStatus Fr.h Gets IRQ status of an absolute timer. Fr\_GetGlobalTime Fr.h Gets the current global FlexRay time.

Fr\_DisableAbsoluteTimerIRQ Fr.h Disables the interrupt line of an absolute timer. Fr\_EnableAbsoluteTimerIRQ Fr.h Enables the interrupt line of an absolute timer.

Fr\_HaltCommunication Fr.h Invokes the CC CHI command 'DEFERRED\_HALT'.

Fr\_ReceiveRxLPdu Fr.h Receives data from the FlexRay network. Fr\_SendWUP Fr.h Invokes the CC CHI command 'WAKEUP'.

Fr\_TransmitTxLPdu Fr.h Transmits data on the FlexRay network.

FrTrcv\_GetTransceiverWUReason FrTrcv.h This function returns the wakeup reason. FrTrcv\_SetTransceiverMode FrTrcv.h This service sets the transceiver mode.

FrTrcv\_ClearTransceiverWakeup FrTrcv.h This function clears a pending wake up event. FrTrcv\_GetTransceiverMode FrTrcv.h This function returns the actual state of the

This chapter defines all API services which are required from other BSW modules to

103 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Fr\_SetAbsoluteTimer Fr.h Sets the absolute FlexRay timer.

Fr\_SetWakeupChannel Fr.h Sets a wakeup channel. Fr\_StartCommunication Fr.h Starts communication.

FrTrcv\_CheckWakeupByTransceiver FrTrcv.h --

fulfill an optional functionality of the FlexRay Interface

c

<span id="page-102-0"></span>**8.8.2 Optional Interfaces**

Fr\_CancelAbsoluteTimer Fr.h Stops an absolute timer.

Fr\_ControllerInit Fr.h Initialzes a FlexRay CC.

Fr\_GetPOCStatus Fr.h Gets the POC status.

*API Function Header File Description*

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

contained in a controllers physical transmit resource

variables vInterimRateCorrection and vInterimOffset

the cluster. See variable vStartupPairs of [12] for

channel A and channel B via the even and odd communication cycle. See variables vsSyncIdListA

for a particular FlexRay controller out of the

addressed (active star) transceiver.

addressed (active star) transceiver.

communication interface module.

parameters (FrameId, Channel, CycleRepetition, CycleOffset, PayloadLength, HeaderCRC) at

which are supported by the FlexRay transceiver hardware can be accessed via this API:In addition to errors on the physical layer and local to the ECU hardware, a global error flag is provided.

and vsSyncIdListB of [12] for details.

(e.g. message buffer).

transmission/reception.

Correction of [12] for details.

communication cycle.

details.

Ray controller.

runtime.

module's configuration.

<span id="page-103-0"></span>**[SWS\_FrIf\_05044] Definition of optional interfaces requested by module FrIf** d

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

Det\_ReportError Det.h Service to report development errors. Fr\_AllSlots Fr.h Invokes the CC CHI command 'ALL\_SLOTS'. Fr\_CancelTxLPdu Fr.h Cancels the already pending transmission of a LPdu

Fr\_GetChannelStatus Fr.h Gets the channel status information.

Fr\_DisableLPdu Fr.h Disables the hardware resource of a LPdu for

Fr\_GetClockCorrection Fr.h Gets the current clock correction values. See

Fr\_GetNmVector Fr.h Gets the network management vector of the last

Fr\_GetNumOfStartupFrames Fr.h Gets the current number of startup frames seen on

Fr\_GetSyncFrameList Fr.h Gets a list of syncframes received or transmitted on

Fr\_GetWakeupRxStatus Fr.h Gets the wakeup received information from the Flex

Fr\_ReadCCConfig Fr.h Reads a FlexRay protocol configuration parameter

FrTrcv\_DisableTransceiverBranch FrTrcv.h This function disables the specified branch on the

FrTrcv\_EnableTransceiverBranch FrTrcv.h This function enables the specified branch on the

LSduR\_FrIfRxIndication (draft) LSduR\_FrIf.h Indication of a received PDU from a lower layer

5

104 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrTrcv\_GetTransceiverError FrTrcv.h All mandatory errors defined by the FlexRay EPL [5]

Fr\_ReconfigLPdu Fr.h Reconfigures a given LPdu according to the

Fr\_PrepareLPdu Fr.h Prepares a LPdu.

*API Function Header File Description*

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

changing PduInfoPtr.

transmit a PDU.

a Tx conflict.

4

LSduR\_FrIfTriggerTransmit (draft) LSduR\_FrIf.h Within this API, the upper layer module (called

LSduR\_FrIfTxConfirmation (draft) LSduR\_FrIf.h The lower layer communication interface module

Mirror\_ReportFlexRayFrame Mirror.h Reports a received or transmitted FlexRay frame or

**[SWS\_FrIf\_05316] Definition of configurable interface <Free\_Op\_A>** d

*Reentrancy* Reentrant for different FrIf\_LPduIdx, non reentrant for same FrIf\_LPduIdx *Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* User defined communication operation in order to support hardware specific or additional communication controller features to increase performance.

Caveats of <Free\_Op\_A>: This API service is called during the execution of the Flex

105 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame.

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

*API Function Header File Description*

c

c

<span id="page-104-0"></span>**8.8.3 Configurable Interfaces**

*Service Name* <Free\_Op\_A>

*Sync/Async* Synchronous

*Available via* FrIf\_Externals.h

Ray Job List Execution Function.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Free\_Op\_A> (

)

<span id="page-104-1"></span>**8.8.3.1 <Free\_Op\_A>**

<span id="page-105-0"></span>**8.8.3.2 <Free\_Op\_B>**

*Service Name* <Free\_Op\_B>

*Sync/Async* Synchronous

*Available via* FrIf\_Externals.h

Ray Job List Execution Function.

<span id="page-105-1"></span>**8.8.3.3 <UL\_TxConflictNotification>**

*Service Name* <UL\_TxConflictNotification>

)

*Sync/Async* Synchronous

*Available via* FrIf\_Externals.h

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <UL\_TxConflictNotification> (

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

*Parameters (in)* FrIf\_CtrlIdx ID of the addressed FlexRay CC

*Description* Notification in case a TxConflict has been detected.

*Reentrancy* Reentrant for different FrIf\_LPduIdx. Non reentrant for the same FrIf\_LPduIdx.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**tion>** d

c

*Syntax* void <Free\_Op\_B> (

)

**[SWS\_FrIf\_05317] Definition of configurable interface <Free\_Op\_B>** d

*Reentrancy* Reentrant for different FrIf\_LPduIdx, non reentrant for same FrIf\_LPduIdx *Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* User defined communication operation in order to support hardware specific or additional communication controller features to increase performance.

Caveats of <Free\_Op\_B>: This API service is called during the execution of the Flex

**[SWS\_FrIf\_91001] Definition of configurable interface <UL\_TxConflictNotifica-**

FrIf\_LPduIdx ID of the transmitted FlexRay frame

106 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame.

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

<span id="page-106-0"></span>**9 Sequence diagrams**

ease understanding of the specification.

<span id="page-106-2"></span>**9.1.1 TransmitWithImmediateBufferAccess**

<span id="page-106-1"></span>**9.1 Data Transmission**

«module» LSduR

layer BSW module and with the underlying FlexRay Driver.

FrIf\_Transmit()

The sequence diagrams in this chapter show the basic operations carried out in a FlexRay Cluster's FlexRay Job List Execution Function when executing the various Communication Operations. They also show the interaction of the FrIf with the upper

Please note that the sequence diagrams are an extension for illustrational purposes to

FrIf: FrIf Fr: Fr

Fr\_TransmitTxLPdu()

[Pdu's TxConfCounter < PDU's CounterLimit]:Increment PDU's TxConfCounter()

Fr\_LSduLength()

Use PduInfoPtr to find out Fr\_SduPtr and

Use TxPduId to find out appropriate FlexRay Driver, Fr\_CtrlIdx and Fr\_LPDU()

opt Fr\_TransmitTxLSdu() returned E\_OK

**Figure 9.1: Transmit With Immediate Buffer Access**

107 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Determine PDU's Byte Offset in Fram and PDU-owning Upper Layer, Set FrIf\_SduPtr = Fr\_LSduPtr + ByteOffset()

Set Fr\_SduPtr to a temporary L-SDU buffer in the FrIf()

[PDU's TrigTxCounter < PDU's CounterLimit] : Increment PDU's

[Fr\_TransmitTxSdu() returned E\_NOT\_OK] : Roll back the changed values for TxConfCounter for each PDU that is uo-to-date in this Frame and the TriggerTxCounter for each PDU that is up-to-date in this Frame

[Update-Bit configured for this PDU] : Mark PDU's Update-Bit as

Decrement PDU's TrigTxCounter()

[Update-Bit configured for this PDU] : Mark PDU's Update-Bit as "outdated"()

[PDU's TxConfCounter < PDU's CounterLimit] : Increment PDU's TXConfCounter()

Fr\_TransmitTxLPdu()

"up-to-date"()

- - -

alt opt(AlwaysTransmit == TRUE) || (At least one PDU is up-to-date)

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

 

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

**Figure 9.2: Transmit With Decoupled Buffer Access**

108 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

 - 

 

-- FrIf: FrIf Fr: Fr

TrigTxCounter()

<span id="page-107-0"></span>**9.1.2 TransmitWithDecoupledBufferAccess**

alt PDU's TrigTxCounter > 0 || (FrIfNodeMode == true)

Interrupt Service Routine

FrIf\_Transmit()

LSduR\_FrIfTriggerTransmit()

«module» LSduR

loop

[YES]

[NO]

checking the TxLSdu Status()

Determine DriverIdx, Fr\_LPduIdx, and Fr\_CtrlIdx for

Set Fr\_TxLSduStatusPtr to &FrIf\_TxLSduStatus()

Use Fr\_LPduIdx to find out actual transmit buffer of

Fr\_CheckTxLPduStatus()

CC Fr\_CtrlIdx()

Check Tx Status of Buffer()

Determine FrTxPduId and PDU-owning Upper Layer()

Decrement PDU's TxConfCounter()

<span id="page-108-0"></span>**9.1.3 ProvideTxConfirmation**

Interrupt Service Routine «module»

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

opt PDU's TxConfCounter > 0 && TxConfirmation is configured for this PDU

LSduR\_FrIfTxConfirmation()

FrIf\_JobListExecution\_<ClstIdx>()

**Figure 9.3: Provide TX Confirmation**

109 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf

- 

«module» LSduR

loop For each PDU in this Frame opt Fr\_TxLSduStatus == FR\_TRANSMITTED AUTOSAR CP R24-11

«module» Fr

Interrupt Service Routine «module»

«module» FrIf

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

- 

Write the L-SDU's receive status to \*Fr\_RxLSduStatusPtr; Write the length of the recieved L-SDU to \*Fr\_LSduLengthPtr()

> Determine FrRxPduId and Byte Offset of PDU in Frame()

Fr\_ReceiveRxLPdu()

Use Fr\_LSduPtr and Fr\_LSduLength to copy L-

Use Fr\_LPduIdx to find out actual receive

SDU from CC receive buffer()

buffer of CC Fr\_CtrlIdx()

Set Fr\_LSduStatusPtr to &FrIf\_LSduStatus; Set Fr\_LSduLengthPtr to &FrIf\_LSduLength()

Set FrSduPtr to a temporary L-SDU

Determine DriverIdx, Fr\_LPduIdx, and Fr\_CtrlIdx for receiving()

buffer in the FrIf()

<span id="page-109-0"></span>**9.2 Data Reception**

<span id="page-109-1"></span>**9.2.1 ReceiveAndIndicate**

«module» LSduR

opt Fr\_LSduStatus == FR\_RECEIVED

loop For each PDU in this Frame

[FALSE]

[TRUE]

alt PDU's FRIF\_PDU\_UPDATE\_BIT\_OFFSET == .1

 

Copy PDU to internal location()

 

 -

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

LSduR\_FrIfRxIndication()

-

**Figure 9.4: Receive and Indicate**

110 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

opt PDU is marked as "up-to-date"

AUTOSAR CP R24-11

Fr

«module» Fr

<span id="page-110-0"></span>**9.2.2 ReceiveAndStore**

Interrupt Service Routine «module»

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

FrIf

the FrIf()

Determine DriverIdx, Fr\_LPduIdx, and Fr\_CtrlIdx for receiving()

- 

**Figure 9.5: Receive and Store**

111 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

opt PDU is marked as "up-to-date"

[FALSE]

opt Fr\_LSduStatus == FR\_RECEIVED

loop For each PDU in this Frame

[TRUE]

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

alt PDU's FRIF\_PDU\_UPDATE\_BIT\_OFFSET == .1

 -

Memorize that PDU's FrIf buffer has been updated()

Determine Fr\_RxPduId and ByteOffset of PDU in Frame()

Copy payload from (Fr\_LSduTempBuffer + ByteOffset) to PDU's dedicated local buffer

 

 

in the FrIf

 

Use Fr\_LPduIdx to find out actual receive buffer of

Fr\_ReceiveRxLSdu()

Set Fr\_LSduStatusPtr to &FrIf\_LSduStatus; Set Fr\_LSduLengthPtr to &FrIf\_LSduLength()

Set FrSduPtr to a temporary L-SDU buffer in

Write the L-SDU's receive status to "Fr\_RxLSduStatusPtr; Write the length of the received L-SDU to "Fr\_LSduLengthPtr()

Use Fr\_LSduPtr and Fr\_LSduLength to copy L-

CC Fr\_CtrlIdx()

SDU from CC receive buffer()

Reset Information that PDU's FrIf buffer has been updated()

Set FrIf\_SduPtr to PDU's local buffer in the FrIf()

Determine Fr\_RxPduId and PDU-owning Upper Layer()

- 

«module» FrIf

<span id="page-111-0"></span>**9.2.3 ProvideRxIndication**

«module» LSduR

opt PDU is marked as "up-to-date"

Copy PDU to internal location and process PDU()

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

**Figure 9.6: Provide Rx Indication**

112 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

loop For each PDU in this Frame

Interrupt Service Routine

LSduR\_FrIfRxIndication()

«module» Fr

Fr\_CheckTxLPduStatus(Std\_RturnType, uint\_8, uint\_16, Fr\_TxLPduStatusType\*)

Determine DriverIdx, Fr\_LPduIdx and Fr\_CtrlIdx for checking the TxLSdu Status()

Set Fr\_TxLSduStatusPtr to &FrIf\_TxLSduStatus()

Fr\_CheckTxLPduStatus()

Check Tx Status of()

Use Fr\_LPduIdx to transmit buffer of C()

Dercement PDU's TxConfCounter()

Determine FrTxPduId and PDU-owning Upper Layer()

<span id="page-112-0"></span>**9.2.4 Cancel Transmission**

 

PduR\_ComTransmit(Std\_ReturnType, const PduInfoType\*)

PduR\_ComTransmit()

Tcom: Activate timeout supervision()

«module» PduR

 

opt PDU's TxConfCounter > 0 && TxConfirmation is configured for this PDU

PduR\_FrIfTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_FrIfTxConfirmation()

**Figure 9.7: Cancel Transmission Part 1**

113 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_JobListExec()

loop For each I-PDU in this Frame

Com\_TxConfirmation()

Com\_TxConfirmation(Pdu\_Type, Std\_ReturnType) Tcom: Stop timeout supervision()

opt Fr\_TxLSduStatus [FR\_TRANSMITTED]

Interrupt Service Routine

FrIf\_Transmit(Std\_ReturnType, uint\_8, PduIdType, const PduInfoType\*)

FrIf\_Transmit()

FrIf\_JobListExec\_<CIstIdx>()

«module» FrIf

«module» Com

-

«module» FrIf

«module» Com

! " -

opt Fr\_TxLSduStatus

[TRUE]

[TRUE]

[TRUE]

[FALSE]

-

PduR\_ComCancelTransmit()

 

 

**Figure 9.8: Cancel Transmission Part 2**

114 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_CancelTransmit()

Decrement TxConfCounter if TxConfCounter > 0()

Decrement TxConfCounter()

Increment TrigTxCounter if TxConfCounter > 0()

Fr\_CancelTxLPdu() Fr\_CancelTxLPdu(Std\_returnType, uint\_8, uint\_16)

[FR\_PENDING - Timeout Occured]

opt Pre-Compile Switch [Com\_CancelTransmitSupport]

PduR\_ComCancelTransmit(Std\_ReturnType, PduIdType)

Tcom: Timer expired()

opt Pre-Compile Switch [PduR\_CancelTransmitSupport]

opt Pre-Compile Switch [FrFi\_CancelTransmitSupport]

«module» PduR

#\$ 

" " -

Interrupt Service Routine

opt TxConfCounter > 0

FrIf\_CancelTransmit(Std\_ReturnType, PduIdType)

loop For all other I-PDUs within the frame

[TRUE]

[FALSE]

AUTOSAR CP R24-11

«module» Fr

«module» Fr

Figure out the physical resource (e.g. a buffer), mapped to the processing of the FlexRay frame

Fr\_PrepareLPdu()

[Buffer reconfiguration necessary]: Configure the physical resource (a buffer) appropriate for Fr\_LPduIdx operation (SlotId, Cycle filter, payload length, header CRC, etc) if the

identified by Fr\_LPduIdx

MCG uses the reconfiguration feature

**Figure 9.9: Prepare LPdu**

115 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-114-0"></span>**9.3 Prepare LPDU**

Upper Layer for FrIf «module»

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

FrIf

<span id="page-115-0"></span>**10 Configuration specification**

<span id="page-115-1"></span>**10.1 How to read this chapter**

If.

Note:

time.

Note:

<span id="page-115-3"></span>**10.2.1 FrIf**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-115-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-115-2) specifies the structure (containers) and the parameters of the module Fr

For details refer to chapter "Introduction to configuration specification" in [\[1,](#page-11-3) General

The following chapters summarize all configuration parameters. The detailed meanings

The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool has to extract

The configuration tool must check the consistency of the configuration at configuration

These dependencies between FlexRay Interface and FlexRay Driver configuration

intend to leave Chapter [10.1](#page-115-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-177-0) specifies published information of the module FrIf.

Specification of Basic Software Modules]. in SWS\_BSWGeneral.

<span id="page-115-2"></span>**10.2 Containers and configuration parameters**

must be provided at configuration time by the configuration tools.

**Description** Configuration of the FrIf (FlexRay Interface) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

116 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**[ECUC\_FrIf\_06087] Definition of EcucModuleDef FrIf** d

<span id="page-115-4"></span>**Module Name** FrIf

**Post-Build Variant Support** true

of the parameters describe [Chapter](#page-19-0) [7](#page-19-0) and [Chapter](#page-51-0) [8.](#page-51-0)

all information to configure the FrIf module.

**Included Containers**

FrIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

FrIfConfig: EcucParamConfContainerDef

+container

upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfTransceiver: EcucParamConfContainerDef upperMultiplicity = 2 lowerMultiplicity = 1

+subContainer

upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfCluster: EcucParamConfContainerDef

c

**Container Name Multiplicity Scope / Dependency**

+container

[FrIfConfig](#page-171-2) 1 This container contains the configuration parameters and sub

[FrIfGeneral](#page-117-1) 1 This container contains the general configuration parameters of

FrIfFrameStructure: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+parameter

+subContainer

FrIfMaxPduCnt: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FrIfGeneral: EcucParamConfContainerDef

FrIfPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfController: EcucParamConfContainerDef

+subContainer

FrIfFrameTriggering: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfJobList: EcucParamConfContainerDef

+subContainer

FrIfLPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 10.1: FlexRay Interface Module**

117 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

the FlexRay Interface.

+subContainer

containers of the AUTOSAR FrIf module.

FrIfPdusInFrame: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+choice

+choice

FrIfPduDirection: EcucChoiceContainerDef

+subContainer

AUTOSAR CP R24-11

FrIfRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

FrIfTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

FrIfJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfLPduIdx: EcucIntegerParamDef

min = 0 max = 4095 withAuto = true symbolicNameValue = true

+parameter

<span id="page-117-0"></span>**10.2.2 FrIfGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-117-1"></span>**Container Name** FrIfGeneral **Parent Container** [FrIf](#page-115-4)

**[ECUC\_FrIf\_05360] Definition of EcucParamConfContainerDef FrIfGeneral** d

**Parameter Name Multiplicity ECUC ID**

[FrIfAbsTimerIdx](#page-118-0) 1 [\[ECUC\\_FrIf\\_06112\]](#page-118-1) [FrIfAllSlotsSupport](#page-118-2) 1 [\[ECUC\\_FrIf\\_06108\]](#page-118-3) [FrIfBusMirroringSupport](#page-118-4) 1 [\[ECUC\\_FrIf\\_06124\]](#page-118-5) [FrIfCancelTransmitSupport](#page-119-0) 1 [\[ECUC\\_FrIf\\_00002\]](#page-119-1) [FrIfDevErrorDetect](#page-119-2) 1 [\[ECUC\\_FrIf\\_06080\]](#page-119-3) [FrIfDisableLPduSupport](#page-120-0) 1 [\[ECUC\\_FrIf\\_06110\]](#page-120-1) [FrIfDisableTransceiverBranchSupport](#page-120-2) 1 [\[ECUC\\_FrIf\\_06102\]](#page-120-3) [FrIfEnableTransceiverBranchSupport](#page-120-4) 1 [\[ECUC\\_FrIf\\_06103\]](#page-120-5) [FrIfFreeOpAApiName](#page-121-0) 0..1 [\[ECUC\\_FrIf\\_06118\]](#page-121-1) [FrIfFreeOpBApiName](#page-121-2) 0..1 [\[ECUC\\_FrIf\\_06119\]](#page-121-3) [FrIfFreeOpsHeader](#page-122-0) 0..1 [\[ECUC\\_FrIf\\_06120\]](#page-122-1) [FrIfGetClockCorrectionSupport](#page-122-2) 1 [\[ECUC\\_FrIf\\_06106\]](#page-122-3) [FrIfGetGetChannelStatusSupport](#page-123-1) 1 [\[ECUC\\_FrIf\\_06105\]](#page-123-2) [FrIfGetNmVectorSupport](#page-123-3) 1 [\[ECUC\\_FrIf\\_06114\]](#page-123-0) [FrIfGetNumOfStartupFramesSupport](#page-123-4) 1 [\[ECUC\\_FrIf\\_06104\]](#page-123-5) [FrIfGetSyncFrameListSupport](#page-124-0) 1 [\[ECUC\\_FrIf\\_06107\]](#page-124-1) [FrIfGetTransceiverErrorSupport](#page-124-2) 1 [\[ECUC\\_FrIf\\_06101\]](#page-124-3) [FrIfGetWakeupRxStatusSupport](#page-125-0) 1 [\[ECUC\\_FrIf\\_06111\]](#page-125-1) [FrIfNumClstSupported](#page-125-2) 1 [\[ECUC\\_FrIf\\_06081\]](#page-125-3) [FrIfNumCtrlSupported](#page-125-4) 1 [\[ECUC\\_FrIf\\_06082\]](#page-125-5) [FrIfPublicCddHeaderFile](#page-126-0) 0..\* [\[ECUC\\_FrIf\\_06116\]](#page-126-1) [FrIfReadCCConfigApi](#page-126-2) 1 [\[ECUC\\_FrIf\\_06117\]](#page-126-3) [FrIfReconfigLPduSupport](#page-127-0) 1 [\[ECUC\\_FrIf\\_06109\]](#page-127-1) [FrIfTxConflictNotificationHeaderName](#page-127-2) 0..1 [\[ECUC\\_FrIf\\_06123\]](#page-127-3) [FrIfTxConflictNotificationName](#page-128-0) 0..1 [\[ECUC\\_FrIf\\_06122\]](#page-128-1) [FrIfUnusedBitValue](#page-128-2) 0..1 [\[ECUC\\_FrIf\\_00001\]](#page-128-3) [FrIfVersionInfoApi](#page-129-1) 1 [\[ECUC\\_FrIf\\_06083\]](#page-129-2)

**Description** This container contains the general configuration parameters of the FlexRay Interface.

118 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-118-1"></span>**[ECUC\_FrIf\_06112] Definition of EcucIntegerParamDef FrIfAbsTimerIdx** d

**Link time** –

<span id="page-118-2"></span>**Post-build time** –

<span id="page-118-3"></span>**[ECUC\_FrIf\_06108] Definition of EcucBooleanParamDef FrIfAllSlotsSupport** d

**Description** Configuration parameter to enable/disable FrIf support to enable/disable of switching from key-slot / single-slot mode to all slot mode.

**Link time** –

**Post-build time** –

<span id="page-118-5"></span>**[ECUC\_FrIf\_06124] Definition of EcucBooleanParamDef FrIfBusMirroringSup-**

**Description** Configuration parameter to enable/disable FrIf support to enable/disable reporting

**Link time** –

**Post-build time** –

5

119 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-118-4"></span>received/transmitted frames to the Bus Mirroring module.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-118-0"></span>**Pre-compile time** X All Variants

**Description** Maximum number of supported absolute timers.

**Parameter Name** FrIfAbsTimerIdx **Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**port** d

**Range** 1 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrIfAllSlotsSupport **Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucBooleanParamDef

**Parameter Name** FrIfBusMirroringSupport

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

4

<span id="page-119-1"></span>**[ECUC\_FrIf\_00002] Definition of EcucBooleanParamDef FrIfCancelTransmitSup-**

**Description** Configuration parameter to enable/disable FrIf support to request the cancellation of

**Pre-compile time** X All Variants

<span id="page-119-0"></span>the I-PDU transmission to FrDrv.

**Link time** –

**Post-build time** –

<span id="page-119-3"></span>**[ECUC\_FrIf\_06080] Definition of EcucBooleanParamDef FrIfDevErrorDetect** d

<span id="page-119-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

120 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parameter Name** FrIfDevErrorDetect **Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FrIfCancelTransmitSupport

**Type** EcucBooleanParamDef

c

c

c

**port** d

<span id="page-120-1"></span>**[ECUC\_FrIf\_06110] Definition of EcucBooleanParamDef FrIfDisableLPduSupport**

<span id="page-120-0"></span>**Pre-compile time** X All Variants

**Description** Configuration parameter to enable/disable FrIf support to disables the hardware resource of a LPdu for transmission/reception.

**Link time** –

**Post-build time** –

<span id="page-120-3"></span>**[ECUC\_FrIf\_06102] Definition of EcucBooleanParamDef FrIfDisableTransceiver**

**Description** Configuration parameter to enable/disable FrIf support to disable branches of an active

**Link time** –

**Post-build time** –

<span id="page-120-5"></span>**[ECUC\_FrIf\_06103] Definition of EcucBooleanParamDef FrIfEnableTransceiver**

**Description** Configuration parameter to enable/disable FrIf support to enable branches of an active

<span id="page-120-4"></span>5

121 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X All Variants

d

c

c

**Parameter Name** FrIfDisableLPduSupport

**Type** EcucBooleanParamDef

**Parameter Name** FrIfDisableTransceiverBranchSupport

**Parameter Name** FrIfEnableTransceiverBranchSupport

star.

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-120-2"></span>star.

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**BranchSupport** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**BranchSupport** d

<span id="page-121-0"></span>4

**Link time** – **Post-build time** –

<span id="page-121-1"></span>**[ECUC\_FrIf\_06118] Definition of EcucStringParamDef FrIfFreeOpAApiName** d

**Description** API name that is called when FREE\_OP\_A is selected as communication operation. See also chapter 8.8.3 Configurable Interfaces.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-121-2"></span>**Post-build time** –

<span id="page-121-3"></span>**[ECUC\_FrIf\_06119] Definition of EcucStringParamDef FrIfFreeOpBApiName** d

**Description** API name that is called when FREE\_OP\_B is selected as communication operation. See also chapter 8.8.3 Configurable Interfaces.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

122 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** FrIfFreeOpAApiName

**Type** EcucStringParamDef

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parameter Name** FrIfFreeOpBApiName

**Type** EcucStringParamDef

**Parent Container** [FrIfGeneral](#page-117-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-122-0"></span>4

<span id="page-122-1"></span>**[ECUC\_FrIf\_06120] Definition of EcucStringParamDef FrIfFreeOpsHeader** d

**Description** Defines header file for configurable FREE\_OP\_A / FREE\_OP\_B functions.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-122-3"></span>**[ECUC\_FrIf\_06106] Definition of EcucBooleanParamDef FrIfGetClockCorrection**

**Description** Configuration parameter to enable/disable FrIf support to enable/disable of polling the FlexRay Driver to getting CC clock correction values.

**Link time** –

**Post-build time** –

123 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-122-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** FrIfFreeOpsHeader

**Type** EcucStringParamDef

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** FrIfGetClockCorrectionSupport

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

c

**Support** d

<span id="page-123-2"></span>**[ECUC\_FrIf\_06105] Definition of EcucBooleanParamDef FrIfGetGetChannelSta-**

**Description** Configuration parameter to enable/disable FrIf support to enable/disable of polling the

**Link time** –

**Post-build time** –

**Description** Configuration parameter to enable/disable FrIf support to request the FlexRay

**Link time** –

**Post-build time** –

<span id="page-123-5"></span>**[ECUC\_FrIf\_06104] Definition of EcucBooleanParamDef FrIfGetNumOfStartup**

**Description** Configuration parameter to enable/disable FrIf support to enable/disable of polling the

<span id="page-123-4"></span>5

124 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FlexRay Driver for the actual number of received startup frames on the bus.

<span id="page-123-3"></span>hardware NMVector.

<span id="page-123-0"></span>**[ECUC\_FrIf\_06114] Definition of EcucBooleanParamDef FrIfGetNmVectorSup-**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-123-1"></span>FlexRay Driver to getting error information about the FlexRay communications bus.

**tusSupport** d

**Parameter Name** FrIfGetGetChannelStatusSupport

**Type** EcucBooleanParamDef

**Parameter Name** FrIfGetNmVectorSupport

**Type** EcucBooleanParamDef

**Parameter Name** FrIfGetNumOfStartupFramesSupport

**Value Configuration Class Pre-compile time** X All Variants

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**FramesSupport** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**port** d

4

<span id="page-124-1"></span>**[ECUC\_FrIf\_06107] Definition of EcucBooleanParamDef FrIfGetSyncFrameList**

**Description** Configuration parameter to enable/disable FrIf support to enable/disable of polling the

**Link time** –

**Post-build time** –

<span id="page-124-3"></span>**[ECUC\_FrIf\_06101] Definition of EcucBooleanParamDef FrIfGetTransceiverError**

**Description** Configuration parameter to enable/disable FrIf support to get the FlexRay Transceiver errors by calling the FlexRay Transceiver module.

**Link time** –

**Post-build time** –

125 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-124-2"></span>**Pre-compile time** X All Variants

<span id="page-124-0"></span>FlexRay Driver to getting a list of actual received sync frames.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** FrIfGetSyncFrameListSupport

**Type** EcucBooleanParamDef

**Parameter Name** FrIfGetTransceiverErrorSupport

**Type** EcucBooleanParamDef

c

c

c

**Support** d

**Support** d

<span id="page-125-1"></span>**[ECUC\_FrIf\_06111] Definition of EcucBooleanParamDef FrIfGetWakeupRxStatus**

**Description** Configuration parameter to enable/disable FrIf support to get the wakeup received information from the FlexRay controller.

**Link time** –

<span id="page-125-2"></span>**Post-build time** –

**Description** Maximum number of FlexRay Clusters that the FlexRay Interface supports.

**Link time** –

<span id="page-125-4"></span>**Post-build time** –

**Description** Maximum number of FlexRay CCs that the FlexRay Interface supports

**Link time** –

5

126 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-125-5"></span>**[ECUC\_FrIf\_06082] Definition of EcucIntegerParamDef FrIfNumCtrlSupported** d

<span id="page-125-3"></span>**[ECUC\_FrIf\_06081] Definition of EcucIntegerParamDef FrIfNumClstSupported** d

**Pre-compile time** X All Variants

<span id="page-125-0"></span>**Pre-compile time** X All Variants

**Parameter Name** FrIfGetWakeupRxStatusSupport

**Type** EcucBooleanParamDef

**Parameter Name** FrIfNumClstSupported

**Type** EcucIntegerParamDef

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 15 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Multiplicity** 1

**Range** 1 .. 15 **Default value** – **Post-Build Variant Value** false

**Parameter Name** FrIfNumCtrlSupported

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Support** d

c

c

4

<span id="page-126-1"></span>**[ECUC\_FrIf\_06116] Definition of EcucStringParamDef FrIfPublicCddHeaderFile** d

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-126-2"></span>**Post-build time** –

<span id="page-126-3"></span>**[ECUC\_FrIf\_06117] Definition of EcucBooleanParamDef FrIfReadCCConfigApi** d

**Pre-compile time** X All Variants

**Description** Configuration parameter to enable/disable the optional FrIf\_ReadCCConfig API.

**Link time** –

**Post-build time** –

127 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-126-0"></span>Range of characters is 1.. 32.

**Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parameter Name** FrIfReadCCConfigApi

**Type** EcucBooleanParamDef

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FrIfPublicCddHeaderFile

**Type** EcucStringParamDef

c

c

c

<span id="page-127-1"></span>**[ECUC\_FrIf\_06109] Definition of EcucBooleanParamDef FrIfReconfigLPduSup-**

<span id="page-127-0"></span>reconfiguration of a given LPdu according to the parameters (FrameId, Channel, Cycle

Repetition, CycleOffset, PayloadLength, HeaderCRC) at runtime.

**Pre-compile time** X All Variants

**Description** Configuration parameter to enable/disable FrIf support to enable/disable the

**Link time** –

<span id="page-127-2"></span>**Post-build time** –

<span id="page-127-3"></span>**[ECUC\_FrIf\_06123] Definition of EcucStringParamDef FrIfTxConflictNotification**

**Description** Configuration of the header file name that defines the UL\_TxConflictNotification.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

dependency: FrIfTxConflictNotificationName

128 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**port** d

c

c

**Parameter Name** FrIfReconfigLPduSupport

**Type** EcucBooleanParamDef

**Parameter Name** FrIfTxConflictNotificationHeaderName

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**HeaderName** d

<span id="page-128-1"></span>**[ECUC\_FrIf\_06122] Definition of EcucStringParamDef FrIfTxConflictNotification**

**Description** Configuration of the API name that is called in case a TxConflict has been detected.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-128-3"></span>**[ECUC\_FrIf\_00001] Definition of EcucIntegerParamDef FrIfUnusedBitValue** d

**Description** Set unused bits of transmitted Pdus to a defined value.

<span id="page-128-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

129 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-128-2"></span>dependency: FrIfTxConflictNotificationHeaderName

**Parameter Name** FrIfTxConflictNotificationName

**Parent Container** [FrIfGeneral](#page-117-1)

**Scope / Dependency** scope: local

**Parameter Name** FrIfUnusedBitValue **Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 1 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Name** d

<span id="page-129-2"></span>**[ECUC\_FrIf\_06083] Definition of EcucBooleanParamDef FrIfVersionInfoApi** d

**Pre-compile time** X All Variants

<span id="page-129-1"></span>true: FrIf\_GetVersionInfo() API service exists false: FrIf\_GetVersionInfo() API service

**Description** Enables/disables the existence of the FrIf\_GetVersionInfo() API service

**Link time** –

**Post-build time** –

**[ECUC\_FrIf\_05366] Definition of EcucParamConfContainerDef FrIfCluster** d

**Description** This container specifies a FrIf Cluster and all related data which is required to enable

**Link time** –

**Post-build time** –

5

130 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Parameter Name Multiplicity ECUC ID**

[FrIfClstIdx](#page-131-0) 1 [\[ECUC\\_FrIf\\_06002\]](#page-131-1) [FrIfDetectNITError](#page-131-2) 1 [\[ECUC\\_FrIf\\_00003\]](#page-131-3) [FrIfGChannels](#page-131-4) 1 [\[ECUC\\_FrIf\\_06006\]](#page-131-5) [FrIfGColdStartAttempts](#page-132-0) 1 [\[ECUC\\_FrIf\\_06008\]](#page-132-1) [FrIfGCycleCountMax](#page-132-2) 1 [\[ECUC\\_FrIf\\_06086\]](#page-132-3) [FrIfGdActionPointOffset](#page-133-0) 1 [\[ECUC\\_FrIf\\_06020\]](#page-133-1) [FrIfGdBit](#page-133-2) 1 [\[ECUC\\_FrIf\\_06021\]](#page-133-3) [FrIfGdCasRxLowMax](#page-133-4) 1 [\[ECUC\\_FrIf\\_06024\]](#page-133-5) [FrIfGdCycle](#page-134-0) 1 [\[ECUC\\_FrIf\\_06025\]](#page-134-1) [FrIfGdDynamicSlotIdlePhase](#page-134-2) 1 [\[ECUC\\_FrIf\\_06026\]](#page-134-3)

<span id="page-129-3"></span>communication of the Cluster. A Cluster may consist of more than one Controller.

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

does not exist

**Parameter Name** FrIfVersionInfoApi **Parent Container** [FrIfGeneral](#page-117-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-129-0"></span>**10.2.3 FrIfCluster**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** FrIfCluster **Parent Container** [FrIfConfig](#page-171-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FrIfController](#page-145-5) 1..\* This container contains the configuration of FlexRay CC. [FrIfJobList](#page-156-1) 1 This container specifies a list of all FlexRay Jobs of the Cluster

131 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

0..1 Container for the references to DemEventParameter elements

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

to be performed by FrIf\_JobListExec\_<FrIfCluster.ShortName>().

can be extended by vendor-specific error references.

[FrIfGdIgnoreAfterTx](#page-135-0) 1 [\[ECUC\\_FrIf\\_00012\]](#page-135-1) [FrIfGdMacrotick](#page-135-2) 1 [\[ECUC\\_FrIf\\_06027\]](#page-135-3) [FrIfGdMinislot](#page-135-4) 1 [\[ECUC\\_FrIf\\_06033\]](#page-135-5) [FrIfGdMiniSlotActionPointOffset](#page-136-0) 1 [\[ECUC\\_FrIf\\_06032\]](#page-136-1) [FrIfGdNit](#page-136-2) 1 [\[ECUC\\_FrIf\\_06034\]](#page-136-3) [FrIfGdSampleClockPeriod](#page-137-0) 1 [\[ECUC\\_FrIf\\_06035\]](#page-137-1) [FrIfGdStaticSlot](#page-137-2) 1 [\[ECUC\\_FrIf\\_06036\]](#page-137-3) [FrIfGdSymbolWindow](#page-137-4) 1 [\[ECUC\\_FrIf\\_06037\]](#page-137-5) [FrIfGdSymbolWindowActionPointOffset](#page-138-0) 1 [\[ECUC\\_FrIf\\_00011\]](#page-138-1) [FrIfGdTSSTransmitter](#page-138-2) 1 [\[ECUC\\_FrIf\\_06038\]](#page-138-3) [FrIfGdWakeupRxIdle](#page-139-0) 1 [\[ECUC\\_FrIf\\_06039\]](#page-139-1) [FrIfGdWakeupRxLow](#page-139-2) 1 [\[ECUC\\_FrIf\\_06040\]](#page-139-3) [FrIfGdWakeupRxWindow](#page-139-4) 1 [\[ECUC\\_FrIf\\_06041\]](#page-139-5) [FrIfGdWakeupTxActive](#page-140-0) 1 [\[ECUC\\_FrIf\\_06043\]](#page-140-1) [FrIfGdWakeupTxIdle](#page-140-2) 1 [\[ECUC\\_FrIf\\_06042\]](#page-140-3) [FrIfGListenNoise](#page-141-0) 1 [\[ECUC\\_FrIf\\_06009\]](#page-141-1) [FrIfGMacroPerCycle](#page-141-2) 1 [\[ECUC\\_FrIf\\_06010\]](#page-141-3) [FrIfGMaxWithoutClockCorrectFatal](#page-142-0) 1 [\[ECUC\\_FrIf\\_06011\]](#page-142-1) [FrIfGMaxWithoutClockCorrectPassive](#page-142-2) 1 [\[ECUC\\_FrIf\\_06012\]](#page-142-3) [FrIfGNetworkManagementVectorLength](#page-142-4) 1 [\[ECUC\\_FrIf\\_06013\]](#page-142-5) [FrIfGNumberOfMinislots](#page-143-0) 1 [\[ECUC\\_FrIf\\_06014\]](#page-143-1) [FrIfGNumberOfStaticSlots](#page-143-2) 1 [\[ECUC\\_FrIf\\_06015\]](#page-143-3) [FrIfGPayloadLengthStatic](#page-144-0) 1 [\[ECUC\\_FrIf\\_06018\]](#page-144-1) [FrIfGSyncFrameIDCountMax](#page-144-2) 1 [\[ECUC\\_FrIf\\_06019\]](#page-144-3) [FrIfMainFunctionPeriod](#page-145-1) 1 [\[ECUC\\_FrIf\\_06003\]](#page-145-2) [FrIfSafetyMargin](#page-145-3) 1 [\[ECUC\\_FrIf\\_00004\]](#page-145-4)

**Included Parameters**

**Included Containers**

[Refs](#page-173-0)

c

[FrIfClusterDemEventParameter](#page-173-0)

<span id="page-131-1"></span>**[ECUC\_FrIf\_06002] Definition of EcucIntegerParamDef FrIfClstIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-131-3"></span>**[ECUC\_FrIf\_00003] Definition of EcucBooleanParamDef FrIfDetectNITError** d

<span id="page-131-5"></span>**[ECUC\_FrIf\_06006] Definition of EcucEnumerationParamDef FrIfGChannels** d

<span id="page-131-4"></span>Implementation Type: Fr\_ChannelType

FR\_CHANNEL\_A Cluster uses channel A FR\_CHANNEL\_AB Cluster uses channel A and B

FR\_CHANNEL\_B Cluster uses channel B

5

132 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Implementation Type: Fr\_ChannelType

**Description** Indicates whether NIT error status of each cluster shall be detected or not.

<span id="page-131-2"></span>withAuto = true

**Description** This parameter provides a zero-based consecutive index of the FlexRay Clusters.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-131-0"></span>Upper layer BSW modules and the FrIf itself use this index to identify a FlexRay Cluster.

**Parameter Name** FrIfClstIdx **Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrIfDetectNITError **Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGChannels **Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Description** The channels that are used by the cluster.

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4

<span id="page-132-1"></span>**[ECUC\_FrIf\_06008] Definition of EcucIntegerParamDef FrIfGColdStartAttempts** d

**Description** Maximum number of times a node in the cluster is permitted to attempt to start the cluster by initiating schedule synchronization

<span id="page-132-3"></span>**[ECUC\_FrIf\_06086] Definition of EcucIntegerParamDef FrIfGCycleCountMax** d

**Description** Maximum cycle counter value in a given cluster. Remark: Set to 63 for FlexRay Protocol 2.1 Rev. A compliance.

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGCycleCountMax

**Type** EcucIntegerParamDef

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 7 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGColdStartAttempts

**Type** EcucIntegerParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-132-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-132-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

133 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-133-1"></span>**[ECUC\_FrIf\_06020] Definition of EcucIntegerParamDef FrIfGdActionPointOffset**

**Description** Number of macroticks the action point is offset from the beginning of a static slot.

<span id="page-133-3"></span>**[ECUC\_FrIf\_06021] Definition of EcucEnumerationParamDef FrIfGdBit** d

<span id="page-133-2"></span>T100NS – T200NS –

T400NS –

<span id="page-133-5"></span>**[ECUC\_FrIf\_06024] Definition of EcucIntegerParamDef FrIfGdCasRxLowMax** d

5

134 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-133-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-133-4"></span>Remark: Range 67 to 99 for FlexRay Protocol 2.1 Rev. A compliance

d

c

**Range**

c

**Parameter Name** FrIfGdActionPointOffset

**Type** EcucIntegerParamDef

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** FrIfGdBit **Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdCasRxLowMax

**Type** EcucIntegerParamDef

**Description** Upper limit of the CAS acceptance windows [gdBit]

**Parent Container** [FrIfCluster](#page-129-3)

**Range** 28 .. 254 **Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Description** Nominal bit time in seconds

**Type** EcucEnumerationParamDef

4

<span id="page-134-1"></span>**[ECUC\_FrIf\_06025] Definition of EcucFloatParamDef FrIfGdCycle** d

<span id="page-134-0"></span>Protocol 3.0 compliance.

**Description** Duration of the idle phase within a dynamic slot [Minislots].

**Description** Length of the cycle, expressed in [s] Remark: Lower limit 0.000024 for FlexRay

**Value Configuration Class**

c

c

c

**Phase** d

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdCycle **Parent Container** [FrIfCluster](#page-129-3)

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 2 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdDynamicSlotIdlePhase

**Type** EcucIntegerParamDef

**Type** EcucFloatParamDef **Range** [2.4E-5 .. 0.016]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-134-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-134-3"></span>**[ECUC\_FrIf\_06026] Definition of EcucIntegerParamDef FrIfGdDynamicSlotIdle**

135 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-135-1"></span>**[ECUC\_FrIf\_00012] Definition of EcucIntegerParamDef FrIfGdIgnoreAfterTx** d

<span id="page-135-0"></span>Remark: Set to 0 for FlexRay Protocol 2.1 Rev. A compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-135-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-135-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

**Description** Duration for which the bitstrobing is paused after transmission [gdBit].

<span id="page-135-3"></span>**[ECUC\_FrIf\_06027] Definition of EcucFloatParamDef FrIfGdMacrotick** d

<span id="page-135-5"></span>**[ECUC\_FrIf\_06033] Definition of EcucIntegerParamDef FrIfGdMinislot** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

136 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Duration of the cluster wide nominal macrotick, expressed in s

**Parameter Name** FrIfGdIgnoreAfterTx

**Type** EcucIntegerParamDef

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdMacrotick **Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucFloatParamDef **Range** [1E-6 .. 6E-6]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdMinislot **Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 2 .. 63 **Default value** – **Post-Build Variant Value** true

**Description** Duration of a minislot [Macroticks]

**Value Configuration Class**

4

<span id="page-136-1"></span>**[ECUC\_FrIf\_06032] Definition of EcucIntegerParamDef FrIfGdMiniSlotAction**

**Description** Number of Macroticks the Minislot action point is offset from the beginning of a Minislot

**Scope / Dependency** scope: ECU

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 31 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdNit **Parent Container** [FrIfCluster](#page-129-3)

**Range** 2 .. 15978

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** FrIfGdMiniSlotActionPointOffset

**Type** EcucIntegerParamDef

<span id="page-136-0"></span>[Macroticks].

<span id="page-136-3"></span>**[ECUC\_FrIf\_06034] Definition of EcucIntegerParamDef FrIfGdNit** d

**Description** Duration of the Network Idle Time [Macroticks]

c

c

c

**PointOffset** d

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-136-2"></span>Remark: Upper limit 805 for FlexRay Protocol 2.1 Rev. A compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

137 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-137-1"></span>**[ECUC\_FrIf\_06035] Definition of EcucEnumerationParamDef FrIfGdSampleClock**

<span id="page-137-0"></span>T12\_5NS – T25NS –

T50NS –

<span id="page-137-3"></span>**[ECUC\_FrIf\_06036] Definition of EcucIntegerParamDef FrIfGdStaticSlot** d

<span id="page-137-2"></span>Rev. A compliance.

**Description** Duration of a static slot [Macroticks]. Remark: Range 4-661 for FlexRay Protocol 2.1

<span id="page-137-5"></span>**[ECUC\_FrIf\_06037] Definition of EcucIntegerParamDef FrIfGdSymbolWindow** d

5

138 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-137-4"></span>Remark: Range 0-142 for FlexRay Protocol 2.1 Rev. A compliance.

**Period** d

**Range**

c

c

**Parameter Name** FrIfGdSampleClockPeriod

**Type** EcucEnumerationParamDef

**Description** Sample clock period

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdStaticSlot **Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 3 .. 664 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Range** 0 .. 162 **Default value** –

**Parameter Name** FrIfGdSymbolWindow

**Type** EcucIntegerParamDef

**Description** Duration of the symbol window [Macroticks].

**Value Configuration Class**

4

<span id="page-138-1"></span>**[ECUC\_FrIf\_00011] Definition of EcucIntegerParamDef FrIfGdSymbolWindowAc-**

**Description** Number of macroticks the action point offset is from the beginning of the symbol

<span id="page-138-3"></span>**[ECUC\_FrIf\_06038] Definition of EcucIntegerParamDef FrIfGdTSSTransmitter** d

**Description** Number of bits in the Transmission Start Sequence [gdBits]. Remark: Lower limit 3 for FlexRay Protocol 2.1 Rev. A compliance.

139 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-138-0"></span>window [Macroticks].

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Remark: Set to GdActionPointOffset for FlexRay Protocol 2.1 Rev. A compliance.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-138-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdTSSTransmitter

**Type** EcucIntegerParamDef

**Parameter Name** FrIfGdSymbolWindowActionPointOffset

**Value Configuration Class**

**tionPointOffset** d

c

c

c

<span id="page-139-1"></span>**[ECUC\_FrIf\_06039] Definition of EcucIntegerParamDef FrIfGdWakeupRxIdle** d

**Description** Number of bits used by the node to test the duration of the 'idle' or HIGH phase of a

<span id="page-139-3"></span>**[ECUC\_FrIf\_06040] Definition of EcucIntegerParamDef FrIfGdWakeupRxLow** d

**Description** Number of bits used by the node to test the duration of the LOW phase of a received

<span id="page-139-5"></span>**[ECUC\_FrIf\_06041] Definition of EcucIntegerParamDef FrIfGdWakeupRxWindow**

**Description** The size of the window used to detect wakeups [gdBit]. Remarks: This parameter

limit 301 for FlexRay Protocol 2.1 Rev. A compliance.

<span id="page-139-4"></span>5

140 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-139-0"></span>received wakeup [gdBit]. Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeupSymbolRxIdle. Lower limit 14 for FlexRay Protocol 2.1 Rev. A

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-139-2"></span>wakeup [gdBit]. Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeupSymbolRxLow. Lower limit 11 for FlexRay Protocol 2.1 Rev. A

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeupSymbolRxWindow. Upper

**Parameter Name** FrIfGdWakeupRxIdle

**Type** EcucIntegerParamDef

compliance.

compliance.

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

c

c

d

**Range** 8 .. 59 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdWakeupRxLow

**Type** EcucIntegerParamDef

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 8 .. 59 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Parameter Name** FrIfGdWakeupRxWindow

4

<span id="page-140-1"></span>**[ECUC\_FrIf\_06043] Definition of EcucIntegerParamDef FrIfGdWakeupTxActive** d

**Description** Number of bits used by the node to transmit the LOW phase of awakeup symbol and the HIGH and LOW phases of a WUDOP [gdBit].

<span id="page-140-3"></span>**[ECUC\_FrIf\_06042] Definition of EcucIntegerParamDef FrIfGdWakeupTxIdle** d

**Description** Number of bits used by the node to transmit the 'idle' part of a wakeup symbol [gdBit].

5

141 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

SymbolTxLow.

SymbolTxIdle.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-140-0"></span>Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeup

<span id="page-140-2"></span>Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeup

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 76 .. 485 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 15 .. 60 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGdWakeupTxIdle

**Type** EcucIntegerParamDef

**Parent Container** [FrIfCluster](#page-129-3)

**Range** 45 .. 180 **Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** FrIfGdWakeupTxActive

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

4

<span id="page-141-1"></span>**[ECUC\_FrIf\_06009] Definition of EcucIntegerParamDef FrIfGListenNoise** d

**Description** Upper limit for the start up listen timeout and wake up listen timeout in the presence of

<span id="page-141-3"></span>**[ECUC\_FrIf\_06010] Definition of EcucIntegerParamDef FrIfGMacroPerCycle** d

<span id="page-141-0"></span>noise. It is used as a multiplier of the node parameter pdListenTimeout.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-141-2"></span>Note: Lower limit 10 for FlexRay Protocol 2.1 Rev. A compliance

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

142 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Scope / Dependency** scope: local

**Parameter Name** FrIfGListenNoise **Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 16 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGMacroPerCycle

**Type** EcucIntegerParamDef

**Description** Number of macroticks in a communication cycle.

**Parent Container** [FrIfCluster](#page-129-3)

**Range** 8 .. 16000

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

c

<span id="page-142-1"></span>**[ECUC\_FrIf\_06011] Definition of EcucIntegerParamDef FrIfGMaxWithoutClock**

**Description** Threshold used for testing the vClockCorrectionFailed counter. Defines the number of

<span id="page-142-3"></span>**[ECUC\_FrIf\_06012] Definition of EcucIntegerParamDef FrIfGMaxWithoutClock**

**Description** Threshold used for testing the vClockCorrectionFailed counter. Defines the number of

<span id="page-142-5"></span>**[ECUC\_FrIf\_06013] Definition of EcucIntegerParamDef FrIfGNetworkManage-**

<span id="page-142-4"></span>5

143 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

state. [Even/Odd cycle pairs]

the POC:halt state. [Even/odd cycle pairs].

<span id="page-142-0"></span>consecutive even/odd Cycle pairs with missing clock correction terms that will cause the protocol to transition from the POC:normal active or POC:normal passive state into

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-142-2"></span>consecutive even/odd Cycle pairs with missing clock correction terms that will cause the protocol to transition from the POC:normal active state to the POC:normal passive

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**CorrectFatal** d

**Parameter Name** FrIfGMaxWithoutClockCorrectFatal

**Parameter Name** FrIfGMaxWithoutClockCorrectPassive

**Parameter Name** FrIfGNetworkManagementVectorLength

**Description** Length of the Network Management vector in a cluster [bytes]

**Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**CorrectPassive** d

c

c

**Range** 1 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**mentVectorLength** d

**Range** 1 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

4

<span id="page-143-1"></span>**[ECUC\_FrIf\_06014] Definition of EcucIntegerParamDef FrIfGNumberOfMinislots**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-143-0"></span>Remark: Upper limit 7986 for FlexRay Protocol 2.1 Rev. A compliance

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-143-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-143-3"></span>**[ECUC\_FrIf\_06015] Definition of EcucIntegerParamDef FrIfGNumberOfStatic**

5

144 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Slots** d

**Range** 0 .. 12 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Range** 0 .. 7988 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Range** 2 .. 1023 **Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** FrIfGNumberOfStaticSlots

**Type** EcucIntegerParamDef

**Description** Number of static slots in the static segment

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** FrIfGNumberOfMinislots

**Type** EcucIntegerParamDef

**Description** Number of minislots in the dynamic segment

**Type** EcucIntegerParamDef

<span id="page-144-0"></span>4

<span id="page-144-1"></span>**[ECUC\_FrIf\_06018] Definition of EcucIntegerParamDef FrIfGPayloadLengthStatic**

<span id="page-144-3"></span>**[ECUC\_FrIf\_06019] Definition of EcucIntegerParamDef FrIfGSyncFrameIDCount**

**Description** Maximum number of distinct syncframe identifiers present in a given cluster. This

145 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-144-2"></span>parameter maps to FlexRay Protocol 2.1 Rev. A parameter gSyncNodeMax.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 2 .. 15 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfGSyncFrameIDCountMax

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Parameter Name** FrIfGPayloadLengthStatic

**Type** EcucIntegerParamDef

**Description** Payload length of a static frame [16 bit words]

c

d

c

c

**Max** d

VARIANT-POST-BUILD

<span id="page-145-2"></span>**[ECUC\_FrIf\_06003] Definition of EcucFloatParamDef FrIfMainFunctionPeriod** d

**Description** The execution cycle of the FrIf\_MainFunction\_<FrIfCluster.ShortName>() in seconds.

**Post-build time** –

<span id="page-145-4"></span>**[ECUC\_FrIf\_00004] Definition of EcucIntegerParamDef FrIfSafetyMargin** d

**Description** Additional timespan in macroticks which takes jitter into account to be able to set the

List Execution Function has be resynchronized.

**[ECUC\_FrIf\_05363] Definition of EcucParamConfContainerDef FrIfController** d

<span id="page-145-5"></span>5

146 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** This container contains the configuration of FlexRay CC.

cluster main functions, needs it in order to plan its tasks.

<span id="page-145-1"></span>The FrIf does not require this information but the BSW scheduler, which invokes the

<span id="page-145-3"></span>JobListPointer to the next possible job which can be executed in case the FlexRay Job

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** FrIfMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [FrIfCluster](#page-129-3)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrIfSafetyMargin **Parent Container** [FrIfCluster](#page-129-3)

**Type** EcucIntegerParamDef

**Range** 0 .. 1024000

**Scope / Dependency** scope: local

**Container Name** FrIfController **Parent Container** [FrIfCluster](#page-129-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-145-0"></span>**10.2.4 FrIfController**

**Multiplicity** 1

**Value Configuration Class**

c

c

VARIANT-LINK-TIME, VARIANT-POST-BUILD

the FlexRay Frame as well as a reference to the Frame

Cluster. This container realizes a Controller-Transceiver

<span id="page-146-0"></span>Communication Controllers. Upper layer BSW modules and the FrIf itself use this index

4

**Link time** –

**Post-build time** –

[FrIfFrameTriggering](#page-152-0) 1..\* A Frame triggering contains the communication parameters of

[FrIfTransceiver](#page-149-1) 1..2 Up to two FlexRay Transceivers may connect a Controller to a

Construction Plan.

assignment.

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FrIfLPdu](#page-150-2) 1..\* Reference to a L-PDU index

[FrIfCtrlIdx](#page-146-0) 1 [\[ECUC\\_FrIf\\_06045\]](#page-146-1) [FrIfFrCtrlRef](#page-147-0) 1 [\[ECUC\\_FrIf\\_06044\]](#page-147-1)

<span id="page-146-1"></span>**[ECUC\_FrIf\_06045] Definition of EcucIntegerParamDef FrIfCtrlIdx** d

to identify a FlexRay CC.

withAuto = true

**Description** This parameter provides a zero-based consecutive index of the FlexRay

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

147 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Post-Build Variant Multiplicity** false

**Parameter Name** FrIfCtrlIdx **Parent Container** [FrIfController](#page-145-5)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 31 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

FrController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrCtrlIdx: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

FRIF\_CHANNEL\_A: EcucEnumerationLiteralDef

+literal

+destination

+literal

+destination

FRIF\_CHANNEL\_B: EcucEnumerationLiteralDef

FrTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-147-1"></span>**[ECUC\_FrIf\_06044] Definition of EcucReferenceDef FrIfFrCtrlRef** d

<span id="page-147-0"></span>unique for the ECU.

**Type** Symbolic name reference to FrController

+reference

+reference

+parameter

+parameter

**Description** Reference to a Controller, which is handled by a specific Driver. This reference is

FrIfCtrlIdx: EcucIntegerParamDef

FrIfFrCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

> FrIfFrTrcvChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

FrIfClusterChannel: EcucEnumerationParamDef

**Figure 10.2: FlexRay Interface Controller (hardware reference)**

148 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

min = 0 max = 31 withAuto = true symbolicNameValue = true

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrIfFrCtrlRef **Parent Container** [FrIfController](#page-145-5)

**Multiplicity** 1

**Post-Build Variant Value** true

FrIfController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfTransceiver: EcucParamConfContainerDef upperMultiplicity = 2 lowerMultiplicity = 1

+subContainer

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

FrIfFrameStructure: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfLPduIdx: EcucIntegerParamDef

+reference

min = 0 max = 4095 withAuto = true symbolicNameValue = true

FrIfReconfigurable: EcucBooleanParamDef

> FrIfCycleRepetition: EcucIntegerParamDef

FrIfLSduLength: EcucIntegerParamDef

max = 64

max = 254 min = 0

FRIF\_CHANNEL\_B: EcucEnumerationLiteralDef

FRIF\_CHANNEL\_AB: EcucEnumerationLiteralDef

> FrIfMessageId: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

+reference

FRIF\_E\_LPDU\_SLOTSTATUS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

FRIF\_CHANNEL\_A: EcucEnumerationLiteralDef

FrIfLPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> FrIfFrameStructureRef: EcucReferenceDef

FrIfBaseCycle: EcucIntegerParamDef

FrIfChannel: EcucEnumerationParamDef

FrIfAlwaysTransmit: EcucBooleanParamDef

FrIfAllowDynamicLSduLength: EcucBooleanParamDef

> FrIfPayloadPreamble: EcucBooleanParamDef

upperMultiplicity = 1 lowerMultiplicity = 0

FrIfFrameTriggeringDemEventParameterRefs: EcucParamConfContainerDef

**Figure 10.3: FlexRay Interface Controller (data reference)**

149 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

min = 1 FrIfSlotId: EcucIntegerParamDef

+destination

+parameter

+parameter

+parameter

+parameter

+parameter

+literal

+literal

+literal

max = 63 min = 0

+parameter

+reference

+destination

+subContainer

+parameter

+parameter

+subContainer

+parameter

+parameter

+parameter

max = 2047 min = 1

FrIfFrameTriggering: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AUTOSAR CP R24-11

FrIfVBTriggeringRef: EcucReferenceDef

**[ECUC\_FrIf\_05391] Definition of EcucParamConfContainerDef FrIfTransceiver** d

**Description** Up to two FlexRay Transceivers may connect a Controller to a Cluster. This container realizes a Controller-Transceiver assignment.

<span id="page-149-3"></span>**[ECUC\_FrIf\_06062] Definition of EcucEnumerationParamDef FrIfClusterChannel**

**Description** This parameter identifies to which one of the two Channels (A, B, A and B) of the

FRIF\_CHANNEL\_B Channel B

<span id="page-149-5"></span>**[ECUC\_FrIf\_06061] Definition of EcucReferenceDef FrIfFrTrcvChannelRef** d

**Description** Reference to a Transceiver Driver Channel. This reference is unique for the ECU.

<span id="page-149-4"></span>5

150 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FR\_CHANNEL\_AB shall not be used.

<span id="page-149-2"></span>Cluster the Transceiver is connected. FrIfClusterChannel shall map to Fr\_ChannelType: FRIF\_CHANNEL\_A == FR\_CHANNEL\_A FRIF\_CHANNEL\_B == FR\_CHANNEL\_B

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[FrIfClusterChannel](#page-149-2) 1 [\[ECUC\\_FrIf\\_06062\]](#page-149-3) [FrIfFrTrcvChannelRef](#page-149-4) 1 [\[ECUC\\_FrIf\\_06061\]](#page-149-5)

<span id="page-149-0"></span>**10.2.5 FrIfTransceiver**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

<span id="page-149-1"></span>**Container Name** FrIfTransceiver **Parent Container** [FrIfController](#page-145-5)

**Parameter Name** FrIfClusterChannel **Parent Container** [FrIfTransceiver](#page-149-1)

**Type** EcucEnumerationParamDef

**Range** FRIF\_CHANNEL\_A Channel A

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**Parameter Name** FrIfFrTrcvChannelRef **Parent Container** [FrIfTransceiver](#page-149-1)

**Type** Symbolic name reference to FrTrcvChannel

**Value Configuration Class**

4

**[ECUC\_FrIf\_05364] Definition of EcucParamConfContainerDef FrIfLPdu** d

**Parameter Name Multiplicity ECUC ID**

[FrIfLPduIdx](#page-150-3) 1 [\[ECUC\\_FrIf\\_06058\]](#page-150-1) [FrIfReconfigurable](#page-151-1) 1 [\[ECUC\\_FrIf\\_00008\]](#page-151-2) [FrIfVBTriggeringRef](#page-151-3) 1 [\[ECUC\\_FrIf\\_06057\]](#page-151-4)

<span id="page-150-1"></span>**[ECUC\_FrIf\_06058] Definition of EcucIntegerParamDef FrIfLPduIdx** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-150-3"></span>FlexRay Driver.

**Value Configuration Class Pre-compile time** X All Variants

**Description** This parameter identifies the L-PDU in the interaction between FlexRay Interface and

5

151 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-150-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Container Name** FrIfLPdu **Parent Container** [FrIfController](#page-145-5)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FrIfLPduIdx **Parent Container** [FrIfLPdu](#page-150-2)

**Multiplicity** 1

**Range** 0 .. 4095 **Default value** – **Post-Build Variant Value** false

c

**Description** Reference to a L-PDU index

**Value Configuration Class**

<span id="page-150-0"></span>**10.2.6 FrIfLPdu**

c

4

**Link time** – **Post-build time** –

<span id="page-151-2"></span>**[ECUC\_FrIf\_00008] Definition of EcucBooleanParamDef FrIfReconfigurable** d

**Description** This parameter specifies that this LPdu is reconfigurable using FrIf\_ReconfigLPdu. This

LPdu cannot be reconfigured.

<span id="page-151-4"></span>**[ECUC\_FrIf\_06057] Definition of EcucReferenceDef FrIfVBTriggeringRef** d

<span id="page-151-1"></span>means that this LPdu can be assigned to a different FrameTriggering at runtime. However, this reconfiguration is limited by hardware constraints. The direction of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-151-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_FrIf\_06090] Definition of EcucParamConfContainerDef FrIfFrameTrigger-**

152 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

withAuto = true

**Scope / Dependency** scope: local

**Parameter Name** FrIfReconfigurable

**Type** EcucBooleanParamDef

**Parent Container** [FrIfLPdu](#page-150-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfVBTriggeringRef

**Description** Reference to the assigned Frame triggering.

**Type** Reference to [FrIfFrameTriggering](#page-152-0)

**Parent Container** [FrIfLPdu](#page-150-2)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-151-0"></span>**10.2.7 FrIfFrameTriggering**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**ing** d

**Container Name** FrIfFrameTriggering **Parent Container** [FrIfController](#page-145-5)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[ParameterRefs](#page-176-1)

c

**Length** d

[FrIfFrameTriggeringDemEvent](#page-176-1)

**Description** A Frame triggering contains the communication parameters of the FlexRay Frame as well as a reference to the Frame Construction Plan.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrIfAllowDynamicLSduLength

**Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

[FrIfAllowDynamicLSduLength](#page-152-1) 1 [\[ECUC\\_FrIf\\_06049\]](#page-152-2) [FrIfAlwaysTransmit](#page-153-0) 1 [\[ECUC\\_FrIf\\_00013\]](#page-153-1) [FrIfBaseCycle](#page-153-2) 1 [\[ECUC\\_FrIf\\_06051\]](#page-153-3) [FrIfChannel](#page-153-4) 1 [\[ECUC\\_FrIf\\_06052\]](#page-153-5) [FrIfCycleRepetition](#page-154-1) 1 [\[ECUC\\_FrIf\\_06053\]](#page-154-2) [FrIfLSduLength](#page-154-3) 1 [\[ECUC\\_FrIf\\_06054\]](#page-154-0) [FrIfMessageId](#page-155-0) 0..1 [\[ECUC\\_FrIf\\_00010\]](#page-155-1) [FrIfPayloadPreamble](#page-155-2) 1 [\[ECUC\\_FrIf\\_06055\]](#page-155-3) [FrIfSlotId](#page-156-2) 1 [\[ECUC\\_FrIf\\_06056\]](#page-156-3) [FrIfFrameStructureRef](#page-156-4) 1 [\[ECUC\\_FrIf\\_06048\]](#page-156-5)

<span id="page-152-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

0..1 Container for the references to DemEventParameter elements

that the related CC buffer has to be reconfigured for the actual length and Header-CRC

**Link time** X VARIANT-LINK-TIME

<span id="page-152-2"></span>**[ECUC\_FrIf\_06049] Definition of EcucBooleanParamDef FrIfAllowDynamicLSdu**

**Description** Allows L-PDU length reduction ('FrIfLSduLength' defines max. length) and indicates

5

153 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

before transmission of the L-PDU.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-152-1"></span>can be extended by vendor-specific error references.

4

<span id="page-153-1"></span>**[ECUC\_FrIf\_00013] Definition of EcucBooleanParamDef FrIfAlwaysTransmit** d

**Description** Defines whether the driver's API function Fr\_TransmitTxLPdu() shall always be called

<span id="page-153-3"></span>**[ECUC\_FrIf\_06051] Definition of EcucIntegerParamDef FrIfBaseCycle** d

**Description** This parameter contains the FlexRay Base Cycle used to transmit this FlexRay Frame.

<span id="page-153-5"></span>**[ECUC\_FrIf\_06052] Definition of EcucEnumerationParamDef FrIfChannel** d

**Description** This parameter contains the FlexRay Channel used to transmit this FlexRay Frame.

<span id="page-153-4"></span>5

154 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-153-0"></span>for this L-PDU.

**Scope / Dependency** scope: local

**Parameter Name** FrIfAlwaysTransmit **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfBaseCycle **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfChannel **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-153-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

FRIF\_CHANNEL\_A Channel A FRIF\_CHANNEL\_AB Channel A and B

FRIF\_CHANNEL\_B Channel B

<span id="page-154-2"></span>**[ECUC\_FrIf\_06053] Definition of EcucIntegerParamDef FrIfCycleRepetition** d

**Description** This parameter contains the FlexRay Cycle Repetition used to transmit this FlexRay

<span id="page-154-0"></span>**[ECUC\_FrIf\_06054] Definition of EcucIntegerParamDef FrIfLSduLength** d

**Description** The payload length of the Frame is given here. This parameter is required for validation

5

155 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FlexRay Protocol version 3.0: 1,2,4,5,8,10,16,20,32,40,50,64

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-154-3"></span>if configured PDUs and update information fits into the Frame at configuration time

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

Possible values for FlexRay Protocol version 2.1: 1,2,4,8,16,32,64 Possible values for

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfCycleRepetition **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfLSduLength **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** true

<span id="page-154-1"></span>Frame.

[bytes].

**Value Configuration Class**

**Range**

c

c

4

<span id="page-155-1"></span>**[ECUC\_FrIf\_00010] Definition of EcucIntegerParamDef FrIfMessageId** d

message ID.

**Description** The first two bytes of the payload segment of the FlexRay frame format for frames

dependency: The parameter depends on the low level parameters of the FlexRay CC.

<span id="page-155-0"></span>transmitted in the dynamic segment can be used as receiver filterable data called the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-155-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-155-3"></span>**[ECUC\_FrIf\_06055] Definition of EcucBooleanParamDef FrIfPayloadPreamble** d

156 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Scope / Dependency** scope: local

**Parameter Name** FrIfMessageId **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FrIfPayloadPreamble **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Switching the Payload Preamble bit.

c

c

c

<span id="page-156-3"></span>**[ECUC\_FrIf\_06056] Definition of EcucIntegerParamDef FrIfSlotId** d

**Description** This parameter contains the FlexRay Slot ID used to transmit this FlexRay Frame.

<span id="page-156-5"></span>**[ECUC\_FrIf\_06048] Definition of EcucReferenceDef FrIfFrameStructureRef** d

**[ECUC\_FrIf\_05367] Definition of EcucParamConfContainerDef FrIfJobList** d

**Parameter Name Multiplicity ECUC ID**

[FrIfAbsTimerRef](#page-157-0) 1 [\[ECUC\\_FrIf\\_06063\]](#page-157-1)

**Description** This container specifies a list of all FlexRay Jobs of the Cluster to be performed by FrIf\_ JobListExec\_<FrIfCluster.ShortName>().

157 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Reference to the Construction Plan of the FlexRay Frame.

<span id="page-156-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-156-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-156-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrIfSlotId

**Range** 1 .. 2047 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** FrIfJobList **Parent Container** [FrIfCluster](#page-129-3)

**Value Configuration Class**

<span id="page-156-0"></span>**10.2.8 FrIfJobList**

**Configuration Parameters**

**Included Parameters**

**Parameter Name** FrIfFrameStructureRef **Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** Reference to [FrIfFrameStructure](#page-163-1)

**Multiplicity** 1

**Value Configuration Class**

c

c

**Parent Container** [FrIfFrameTriggering](#page-152-0)

**Type** EcucIntegerParamDef

**Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

**Type** Symbolic name reference to FrAbsoluteTimer

**Parameter Name** FrIfAbsTimerRef **Parent Container** [FrIfJobList](#page-156-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

[FrIfJob](#page-159-1) 1..\* A job may contain more than one operation that are executed at

**Description** Reference to the absolute timer to be used to trigger the interrupt whose ISR contains the FrIf\_JobListExec\_<FrIfCluster.ShortName>() function.

158 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-157-1"></span>**[ECUC\_FrIf\_06063] Definition of EcucReferenceDef FrIfAbsTimerRef** d

<span id="page-157-0"></span>a specific point in time.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

FrAbsTimerIdx: EcucIntegerParamDef

min = 0 max = 254 withAuto = true symbolicNameValue = true

FrIfMacrotick: EcucIntegerParamDef

DECOUPLED\_TRANSMISSION: EcucEnumerationLiteralDef TX\_CONFIRMATION: EcucEnumerationLiteralDef

min = 0 max = 10240000

+parameter

+parameter

FrIfCommunicationAction: EcucEnumerationParamDef

max = 255 min = 0

+parameter

+parameter

FrIfCommunicationOperationIdx: EcucIntegerParamDef

min = 0 max = 10240000

max = 63 min = 0

FrIfAbsTimerRef: EcucReferenceDef requiresSymbolicNameValue = true

FrAbsoluteTimer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

+parameter

+parameter

+reference

FrIfCycle: EcucIntegerParamDef

FrIfMaxIsrDelay: EcucIntegerParamDef

FrIfLPduIdxRef: EcucReferenceDef

**Figure 10.4: FlexRay Interface Joblist**

159 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

FrIfRxComOpMaxLoop: EcucIntegerParamDef min = 1 max = 512 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

RX\_INDICATION: EcucEnumerationLiteralDef

RECEIVE\_AND\_STORE: EcucEnumerationLiteralDef

PREPARE\_LPDU: EcucEnumerationLiteralDef

FREE\_OP\_A: EcucEnumerationLiteralDef FREE\_OP\_B: EcucEnumerationLiteralDef

FrIfLPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

RECEIVE\_AND\_INDICATE: EcucEnumerationLiteralDef

FrIfJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfJobList: EcucParamConfContainerDef

> FrIfCommunicationOperation: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

<span id="page-159-0"></span>**10.2.9 FrIfJob**

**Container Name** FrIfJob **Parent Container** [FrIfJobList](#page-156-1)

**Post-Build Variant Multiplicity** true

**Parameter Name** FrIfCycle **Parent Container** [FrIfJob](#page-159-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**[ECUC\_FrIf\_05368] Definition of EcucParamConfContainerDef FrIfJob** d

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FrIfCycle](#page-159-2) 1 [\[ECUC\\_FrIf\\_06064\]](#page-159-3) [FrIfMacrotick](#page-160-1) 1 [\[ECUC\\_FrIf\\_06065\]](#page-160-2) [FrIfMaxIsrDelay](#page-160-3) 1 [\[ECUC\\_FrIf\\_06004\]](#page-160-4)

<span id="page-159-3"></span>**[ECUC\_FrIf\_06064] Definition of EcucIntegerParamDef FrIfCycle** d

**Description** The FlexRay Cycle in which the communication operation will execute this job

**Description** A job may contain more than one operation that are executed at a specific point in time.

[FrIfCommunicationOperation](#page-160-5) 1..\* A separate operation which is part of a FlexRay Job and defines

<span id="page-159-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-159-2"></span>what type of action is executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

160 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-160-2"></span>**[ECUC\_FrIf\_06065] Definition of EcucIntegerParamDef FrIfMacrotick** d

<span id="page-160-4"></span>**[ECUC\_FrIf\_06004] Definition of EcucIntegerParamDef FrIfMaxIsrDelay** d

**Description** The maximum delay in macroticks the FrIf\_JobListExec\_<FrIfCluster.ShortName>()

**[ECUC\_FrIf\_05369] Definition of EcucParamConfContainerDef FrIfCommunica-**

**Description** A separate operation which is part of a FlexRay Job and defines what type of action is

<span id="page-160-5"></span>5

161 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-160-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-160-3"></span>function is processed after the absolute timer interrupt was triggered.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrIfMacrotick **Parent Container** [FrIfJob](#page-159-1)

**Range** 0 .. 10240000

**Scope / Dependency** scope: local

**Parameter Name** FrIfMaxIsrDelay

**Type** EcucIntegerParamDef

**Range** 0 .. 10240000

**Scope / Dependency** scope: local

<span id="page-160-0"></span>**10.2.10 FrIfCommunicationOperation**

**Container Name** FrIfCommunicationOperation

executed.

**Parent Container** [FrIfJob](#page-159-1)

**Post-Build Variant Multiplicity** true

**Parent Container** [FrIfJob](#page-159-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**tionOperation** d

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Description** Macrotick offset in the Cycle [Macrotick]

4

<span id="page-161-0"></span>**[ECUC\_FrIf\_06067] Definition of EcucEnumerationParamDef FrIfCommunication**

<span id="page-161-1"></span>DECOUPLED\_TRANSMISSION Decoupled transmission

RECEIVE\_AND\_INDICATE Immediate reception RECEIVE\_AND\_STORE Decoupled reception RX\_INDICATION Reception indication

PREPARE\_LPDU Prepare message buffer of CC

FREE\_OP\_A User defined communication operation. FREE\_OP\_B User defined communication operation.

TX\_CONFIRMATION Transmission confirmation with optional Tx Conflict check

dependency: FrIfCommunicationAction can be configured as PREPARE\_LPDU only if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

FrPrepareLPduSupport (ECUC\_Fr\_00453) is configured as TRUE.

162 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Parameter Name Multiplicity ECUC ID**

**Description** The action to be performed in the FlexRay Operation

[FrIfCommunicationAction](#page-161-1) 1 [\[ECUC\\_FrIf\\_06067\]](#page-161-0) [FrIfCommunicationOperationIdx](#page-162-0) 1 [\[ECUC\\_FrIf\\_06068\]](#page-162-1) [FrIfRxComOpMaxLoop](#page-162-2) 0..1 [\[ECUC\\_FrIf\\_00007\]](#page-162-3) [FrIfLPduIdxRef](#page-163-2) 1 [\[ECUC\\_FrIf\\_06066\]](#page-163-3)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FrIfCommunicationAction **Parent Container** [FrIfCommunicationOperation](#page-160-5)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Action** d

**Range**

c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-1"></span>**[ECUC\_FrIf\_06068] Definition of EcucIntegerParamDef FrIfCommunicationOper-**

Operation in the respective FlexRay Communication Job.

<span id="page-162-3"></span>**[ECUC\_FrIf\_00007] Definition of EcucIntegerParamDef FrIfRxComOpMaxLoop** d

**Description** Defines the maximum number of loops for the receive RECEIVE\_AND\_INDICATE (Use

operations this parameter can be ignored.

<span id="page-162-0"></span>consecutive values and thus defines the order of the FlexRay Communication

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-162-2"></span>case: emptying a FIFO). Please note that the parameter is mandatory if FrIf CommunicationAction parameter is set to RECEIVE\_AND\_INDICATE. For all other

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

163 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** For each FlexRay Communication Job, this index spans a range of zero-based

**Parameter Name** FrIfCommunicationOperationIdx **Parent Container** [FrIfCommunicationOperation](#page-160-5)

**Type** EcucIntegerParamDef

**ationIdx** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 512 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfRxComOpMaxLoop **Parent Container** [FrIfCommunicationOperation](#page-160-5)

**Type** EcucIntegerParamDef

<span id="page-163-3"></span>**[ECUC\_FrIf\_06066] Definition of EcucReferenceDef FrIfLPduIdxRef** d

<span id="page-163-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-163-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_FrIf\_05370] Definition of EcucParamConfContainerDef FrIfFrameStruc-**

**Description** The Frame structure specifies a Construction Plan how a Frame is assembled with PDUs and their respective Update-Bits.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FrIfByteOrder](#page-164-1) 1 [\[ECUC\\_FrIf\\_06113\]](#page-164-2)

[FrIfPdusInFrame](#page-164-3) 1..\* This container holds all the information about a PDU in a Flex

164 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

Ray Frame.

**Parameter Name** FrIfLPduIdxRef

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-163-0"></span>**10.2.11 FrIfFrameStructure**

**Container Name** FrIfFrameStructure

**Parent Container** [FrIfConfig](#page-171-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**ture** d

**Parent Container** [FrIfCommunicationOperation](#page-160-5) **Description** Reference to a L-PDu index

**Type** Reference to [FrIfLPdu](#page-150-2)

<span id="page-164-2"></span>**[ECUC\_FrIf\_06113] Definition of EcucEnumerationParamDef FrIfByteOrder** d

**Description** This parameter defines the ByteOrder of all Pdus that are mapped into the Frame.

LITTLE\_ENDIAN –

**[ECUC\_FrIf\_05371] Definition of EcucParamConfContainerDef FrIfPdusInFrame**

**Description** This container holds all the information about a PDU in a FlexRay Frame.

**Parameter Name Multiplicity ECUC ID**

[FrIfPduOffset](#page-165-0) 1 [\[ECUC\\_FrIf\\_06070\]](#page-165-1) [FrIfPduUpdateBitOffset](#page-165-2) 0..1 [\[ECUC\\_FrIf\\_06071\]](#page-165-3) [FrIfPduRef](#page-166-2) 1 [\[ECUC\\_FrIf\\_06069\]](#page-166-3)

165 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-164-1"></span>The absolute position of a Pdu in the Frame is determined by the definition of the Byte Order parameter: If BIG\_ENDIAN is specified, the FrIfPduOffset indicates the position of the most significant bit in the Frame. If LITTLE\_ENDIAN is specified, the FrIfPdu

Offset indicates the position of the least significant bit in the Frame.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-164-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FrIfByteOrder **Parent Container** [FrIfFrameStructure](#page-163-1)

**Type** EcucEnumerationParamDef

**Range** BIG\_ENDIAN –

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-164-0"></span>**10.2.12 FrIfPdusInFrame**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Scope / Dependency** scope: local

**Container Name** FrIfPdusInFrame **Parent Container** [FrIfFrameStructure](#page-163-1)

**Value Configuration Class**

c

d

c

<span id="page-165-1"></span>**[ECUC\_FrIf\_06070] Definition of EcucIntegerParamDef FrIfPduOffset** d

**Description** The value specifies the offset of the PDU within the Frame [bytes].

<span id="page-165-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

166 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

dependency: This parameter depends on the number of PDUs contained in the Frame, PDU length, and Update-Bits of other PDUs in the Frame. In addition, if the Frame will is sent in static segment, this parameter depends on GPayloadLengthStatic.

<span id="page-165-3"></span>**[ECUC\_FrIf\_06071] Definition of EcucIntegerParamDef FrIfPduUpdateBitOffset** d

**Description** This value specifies where the PDU's Update-Bit is stored in the Frame (bit location of PDU's Update-Bit in the FlexRay Frame).

<span id="page-165-2"></span>dependency: This parameter depends on the number of PDUs contained in the Frame, PDU length, and Update-Bits of other PDUs in the Frame. In addition, if the Frame will is sent in static segment, this parameter depends on GPayloadLengthStatic.

**Parameter Name** FrIfPduOffset **Parent Container** [FrIfPdusInFrame](#page-164-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 253 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfPduUpdateBitOffset **Parent Container** [FrIfPdusInFrame](#page-164-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 2031 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-166-3"></span>**[ECUC\_FrIf\_06069] Definition of EcucReferenceDef FrIfPduRef** d

**[ECUC\_FrIf\_05372] Definition of EcucParamConfContainerDef FrIfPdu** d

<span id="page-166-4"></span>PDU.

**Container Name Multiplicity Scope / Dependency**

[FrIfPduDirection](#page-171-3) 1 A PDU is either transmit or receive

<span id="page-166-5"></span>**[ECUC\_FrIf\_05374] Definition of EcucParamConfContainerDef FrIfTxPdu** d

167 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Contains PDU information. A PDU may be either a transmission PDU or a reception

<span id="page-166-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This is the reference to the local definition of a PDU.

**Parameter Name** FrIfPduRef **Parent Container** [FrIfPdusInFrame](#page-164-3)

**Type** Reference to [FrIfPdu](#page-166-4)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** FrIfPdu **Parent Container** [FrIfConfig](#page-171-2)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

<span id="page-166-1"></span>**10.2.14 FrIfTxPdu**

**Included Containers**

c

**Value Configuration Class**

<span id="page-166-0"></span>**10.2.13 FrIfPdu**

c

<span id="page-167-4"></span>**Container Name** FrIfTxPdu **Parent Container** [FrIfPduDirection](#page-171-3)

**Parameter Name** FrIfConfirm **Parent Container** [FrIfTxPdu](#page-167-4)

**Scope / Dependency** scope: local

**Parameter Name** FrIfCounterLimit **Parent Container** [FrIfTxPdu](#page-167-4)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 1 .. 255

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** This container specifies transmission PDUs.

**Parameter Name Multiplicity ECUC ID**

[FrIfConfirm](#page-167-1) 1 [\[ECUC\\_FrIf\\_06075\]](#page-167-2) [FrIfCounterLimit](#page-167-0) 0..1 [\[ECUC\\_FrIf\\_06076\]](#page-167-3) [FrIfImmediate](#page-168-0) 1 [\[ECUC\\_FrIf\\_06077\]](#page-168-1) [FrIfNoneMode](#page-168-2) 0..1 [\[ECUC\\_FrIf\\_06050\]](#page-168-3) [FrIfTxPduId](#page-169-0) 1 [\[ECUC\\_FrIf\\_06078\]](#page-169-1) [FrIfTxPduRef](#page-169-2) 1 [\[ECUC\\_FrIf\\_06074\]](#page-169-3)

<span id="page-167-2"></span>**[ECUC\_FrIf\_06075] Definition of EcucBooleanParamDef FrIfConfirm** d

dependency: FrIfUserTxUL

of the PDU.

<span id="page-167-3"></span>**[ECUC\_FrIf\_06076] Definition of EcucIntegerParamDef FrIfCounterLimit** d

**Description** This value states the maximum number of indication of ready PDU data to the FrIf (i.e.

5

168 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Defines whether the transmission of a PDU should be checked and confirmed to the

parameter has to be set to FALSE for this PDU.

<span id="page-167-1"></span>PDU owning BSW module. If "FrIfUserTxUL" is configured as FR\_TSYN then this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-167-0"></span>maximum number of invocations of FrIf\_Transmit) without an intermediate transmission

4

<span id="page-168-1"></span>**[ECUC\_FrIf\_06077] Definition of EcucBooleanParamDef FrIfImmediate** d

<span id="page-168-3"></span>**[ECUC\_FrIf\_06050] Definition of EcucBooleanParamDef FrIfNoneMode** d

<span id="page-168-2"></span>upper layer for this PDU.

dependency: FrIfImmediate

169 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Using the "None-Mode" which means that there is no API FrIf\_Transmit call of the

**Description** Defines whether the PDU is transmitted immediate or decoupled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-168-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrIfImmediate **Parent Container** [FrIfTxPdu](#page-167-4)

**Scope / Dependency** scope: ECU

**Parameter Name** FrIfNoneMode **Parent Container** [FrIfTxPdu](#page-167-4)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

c

c

c

<span id="page-169-1"></span>**[ECUC\_FrIf\_06078] Definition of EcucIntegerParamDef FrIfTxPduId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-169-2"></span>withAuto = true

**Description** Reference to the external PDU definition.

<span id="page-169-3"></span>**[ECUC\_FrIf\_06074] Definition of EcucReferenceDef FrIfTxPduRef** d

**Description** The global PDU identifier, which has to be used by the upper layer BSW module. The identifier has to be zero based and consecutive.

<span id="page-169-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

170 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Parameter Name** FrIfTxPduId **Parent Container** [FrIfTxPdu](#page-167-4)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** FrIfTxPduRef **Parent Container** [FrIfTxPdu](#page-167-4)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

FrIfPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

FrIfConfig: EcucParamConfContainerDef

FrIfPduDirection: EcucChoiceContainerDef

> FrIfRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> FrIfTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

**Container Name** FrIfRxPdu **Parent Container** [FrIfPduDirection](#page-171-3) **Description** Receive PDU

<span id="page-170-0"></span>**10.2.15 FrIfRxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

FrIfTxPduRef: EcucReferenceDef

FrIfConfirm: EcucBooleanParamDef

+parameter +destination

FrIfCounterLimit: EcucIntegerParamDef

> FrIfRxPduRef: EcucReferenceDef

FrIfImmediate: EcucBooleanParamDef

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

FrIfTxPduId: EcucIntegerParamDef

FrIfNoneMode: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+parameter

+reference

+parameter

+parameter

+reference

<span id="page-170-2"></span>**[ECUC\_FrIf\_05373] Definition of EcucParamConfContainerDef FrIfRxPdu** d

**Parameter Name Multiplicity ECUC ID**

[FrIfRxPduRef](#page-171-4) 1 [\[ECUC\\_FrIf\\_06073\]](#page-171-5)

171 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-170-1"></span>**Figure 10.5: FlexRay Interface Pdu**

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-171-5"></span>**[ECUC\_FrIf\_06073] Definition of EcucReferenceDef FrIfRxPduRef** d

<span id="page-171-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-171-3"></span>**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_FrIf\_06072] Definition of EcucChoiceContainerDef FrIfPduDirection** d

**Parameter Name** FrIfRxPduRef **Parent Container** [FrIfRxPdu](#page-170-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Choice Container Name** FrIfPduDirection

**Description** A PDU is either transmit or receive

[FrIfRxPdu](#page-170-1) 0..1 Receive PDU

**Container Name Multiplicity Scope / Dependency**

[FrIfTxPdu](#page-167-4) 0..1 This container specifies transmission PDUs.

**[ECUC\_FrIf\_06001] Definition of EcucParamConfContainerDef FrIfConfig** d

**Description** This container contains the configuration parameters and sub containers of the

172 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-171-2"></span>AUTOSAR FrIf module.

**Parent Container** [FrIfPdu](#page-166-4)

**No Included Parameters**

<span id="page-171-1"></span>**10.2.17 FrIfConfig**

**Configuration Parameters**

**Container Name** FrIfConfig **Parent Container** [FrIf](#page-115-4)

**Container Choices**

c

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-171-0"></span>**10.2.16 FrIfPduDirection**

**Value Configuration Class**

**Description** Reference to the external PDU definition.

c

c

is required to enable communication of the Cluster. A Cluster

is assembled with PDUs and their respective Update-Bits.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

may consist of more than one Controller.

PDU or a reception PDU.

**Included Parameters**

**Included Containers**

c

c

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrIfMaxPduCnt **Parent Container** [FrIfConfig](#page-171-2)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-172-0"></span>**10.2.18 FrIfClusterDemEventParameterRefs**

**Multiplicity Configuration Class**

**Value Configuration Class**

**EventParameterRefs** d

[FrIfMaxPduCnt](#page-172-1) 0..1 [\[ECUC\\_FrIf\\_06121\]](#page-172-2)

[FrIfCluster](#page-129-3) 1..\* This container specifies a FrIf Cluster and all related data which

[FrIfFrameStructure](#page-163-1) 1..\* The Frame structure specifies a Construction Plan how a Frame

[FrIfPdu](#page-166-4) 1..\* Contains PDU information. A PDU may be either a transmission

<span id="page-172-2"></span>**[ECUC\_FrIf\_06121] Definition of EcucIntegerParamDef FrIfMaxPduCnt** d

**Description** Maximum number of Pdus. This parameter is needed only in case of post-build

**Post-build time** –

**Post-build time** –

**[ECUC\_FrIf\_06091] Definition of EcucParamConfContainerDef FrIfClusterDem**

173 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-172-1"></span>loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Container Name** FrIfClusterDemEventParameterRefs

**Description** Container for the references to DemEventParameter elements which shall be invoked

vendor-specific error references.

[FRIF\\_E\\_ACS\\_CH\\_A](#page-173-1) 0..1 [\[ECUC\\_FrIf\\_06097\]](#page-173-2) [FRIF\\_E\\_ACS\\_CH\\_B](#page-174-0) 0..1 [\[ECUC\\_FrIf\\_06098\]](#page-174-1) [FRIF\\_E\\_NIT\\_CH\\_A](#page-174-2) 0..1 [\[ECUC\\_FrIf\\_06093\]](#page-174-3) [FRIF\\_E\\_NIT\\_CH\\_B](#page-175-0) 0..1 [\[ECUC\\_FrIf\\_06094\]](#page-175-1) [FRIF\\_E\\_SW\\_CH\\_A](#page-175-2) 0..1 [\[ECUC\\_FrIf\\_06095\]](#page-175-3) [FRIF\\_E\\_SW\\_CH\\_B](#page-176-2) 0..1 [\[ECUC\\_FrIf\\_06096\]](#page-176-3)

<span id="page-173-2"></span>**[ECUC\_FrIf\_06097] Definition of EcucReferenceDef FRIF\_E\_ACS\_CH\_A** d

**Description** Reference to the DemEventParameter which shall be issued when an error in ACS on

174 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-173-1"></span>channel A was detected. If the reference is not configured the error shall not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

<span id="page-173-0"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Parent Container** [FrIfCluster](#page-129-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** FRIF\_E\_ACS\_CH\_A

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FrIfClusterDemEventParameterRefs](#page-173-0)

reported.

**Type** Symbolic name reference to DemEventParameter

c

c

<span id="page-174-1"></span>**[ECUC\_FrIf\_06098] Definition of EcucReferenceDef FRIF\_E\_ACS\_CH\_B** d

<span id="page-174-3"></span>**[ECUC\_FrIf\_06093] Definition of EcucReferenceDef FRIF\_E\_NIT\_CH\_A** d

**Description** Reference to the DemEventParameter which shall be issued when an error in NIT on

175 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Reference to the DemEventParameter which shall be issued when an error in ACS on

<span id="page-174-0"></span>channel B was detected. If the reference is not configured the error shall not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-174-2"></span>channel A was detected. If the reference is not configured the error shall not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FRIF\_E\_ACS\_CH\_B

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FRIF\_E\_NIT\_CH\_A

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FrIfClusterDemEventParameterRefs](#page-173-0)

reported.

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Parent Container** [FrIfClusterDemEventParameterRefs](#page-173-0)

reported.

**Type** Symbolic name reference to DemEventParameter

<span id="page-175-1"></span>**[ECUC\_FrIf\_06094] Definition of EcucReferenceDef FRIF\_E\_NIT\_CH\_B** d

<span id="page-175-3"></span>**[ECUC\_FrIf\_06095] Definition of EcucReferenceDef FRIF\_E\_SW\_CH\_A** d

**Description** Reference to the DemEventParameter which shall be issued when an error in SW on

176 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

**Description** Reference to the DemEventParameter which shall be issued when an error in NIT on

<span id="page-175-0"></span>channel B was detected. If the reference is not configured the error shall not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-175-2"></span>channel A was detected. If the reference is not configured the error shall not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FRIF\_E\_NIT\_CH\_B

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FRIF\_E\_SW\_CH\_A

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FrIfClusterDemEventParameterRefs](#page-173-0)

reported.

**Type** Symbolic name reference to DemEventParameter

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Parent Container** [FrIfClusterDemEventParameterRefs](#page-173-0)

reported.

**Type** Symbolic name reference to DemEventParameter

<span id="page-176-3"></span>**[ECUC\_FrIf\_06096] Definition of EcucReferenceDef FRIF\_E\_SW\_CH\_B** d

**Description** Reference to the DemEventParameter which shall be issued when an error in SW on

**[ECUC\_FrIf\_06099] Definition of EcucParamConfContainerDef FrIfFrameTrigger-**

**Description** Container for the references to DemEventParameter elements which shall be invoked

177 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

vendor-specific error references.

[FRIF\\_E\\_LPDU\\_SLOTSTATUS](#page-177-1) 0..1 [\[ECUC\\_FrIf\\_00009\]](#page-177-2)

**Parameter Name Multiplicity ECUC ID**

<span id="page-176-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

<span id="page-176-2"></span>channel B was detected. If the reference is not configured the error shall not be

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FRIF\_E\_SW\_CH\_B

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**ingDemEventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parent Container** [FrIfFrameTriggering](#page-152-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Parent Container** [FrIfClusterDemEventParameterRefs](#page-173-0)

reported.

**Type** Symbolic name reference to DemEventParameter

<span id="page-176-0"></span>**10.2.19 FrIfFrameTriggeringDemEventParameterRefs**

**Container Name** FrIfFrameTriggeringDemEventParameterRefs

<span id="page-177-2"></span>**[ECUC\_FrIf\_00009] Definition of EcucReferenceDef FRIF\_E\_LPDU\_SLOTSTATUS**

**Description** Reference to DEM event Id that is reported when FlexRay driver module detects slot

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

178 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-177-1"></span>errors. If this parameter is not configured, no event reporting happens.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** FRIF\_E\_LPDU\_SLOTSTATUS

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-177-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parent Container** [FrIfFrameTriggeringDemEventParameterRefs](#page-176-1)

**Type** Symbolic name reference to DemEventParameter

d

c

<span id="page-178-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00416, SRS\_BSW\_-

179 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_- 00417, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_- 00413, SRS\_BSW\_00347, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_- 00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_-

00010, SRS\_BSW\_00333, SRS\_BSW\_00341, SRS\_Fr\_05009

**[SWS\_FrIf\_NA\_06118]**

<span id="page-179-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R23-11**

<span id="page-179-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-179-3"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-179-4"></span>**B.1.3 Deleted Specification Items in R23-11**

**TOSAR Release R24-11**

<span id="page-179-6"></span>**B.2.1 Added Specification Items in R24-11**

[FrIf\\_05324\]](#page-48-0) [\[SWS\\_FrIf\\_05325\]](#page-48-1) [\[SWS\\_FrIf\\_05326\]](#page-49-0)

<span id="page-179-7"></span>**B.2.2 Changed Specification Items in R24-11**

[FrIf\\_05705\]](#page-87-1) [\[SWS\\_FrIf\\_05757\]](#page-71-2)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-179-1"></span>**B.1 Traceable item history of this document according to AU-**

<span id="page-179-5"></span>**B.2 Traceable item history of this document according to AU-**

[\[SWS\\_FrIf\\_05320\]](#page-45-3) [\[SWS\\_FrIf\\_05321\]](#page-46-0) [\[SWS\\_FrIf\\_05322\]](#page-46-1) [\[SWS\\_FrIf\\_05323\]](#page-47-0) [\[SWS\\_-](#page-48-0)

[\[ECUC\\_FrIf\\_05373\]](#page-170-2) [\[ECUC\\_FrIf\\_05374\]](#page-166-5) [\[SWS\\_FrIf\\_05001\]](#page-51-3) [\[SWS\\_FrIf\\_05043\]](#page-102-1) [\[SWS\\_FrIf\\_05044\]](#page-103-0) [\[SWS\\_FrIf\\_05093\]](#page-31-1) [\[SWS\\_FrIf\\_05146\]](#page-45-4) [\[SWS\\_FrIf\\_05207\]](#page-71-1) [\[SWS\\_-](#page-36-3) [FrIf\\_05287\]](#page-36-3) [\[SWS\\_FrIf\\_05288\]](#page-38-1) [\[SWS\\_FrIf\\_05291\]](#page-40-2) [\[SWS\\_FrIf\\_05293\]](#page-41-1) [\[SWS\\_FrIf\\_-](#page-95-1) [05423\]](#page-95-1) [\[SWS\\_FrIf\\_05426\]](#page-46-2) [\[SWS\\_FrIf\\_05427\]](#page-46-3) [\[SWS\\_FrIf\\_05428\]](#page-47-1) [\[SWS\\_FrIf\\_05429\]](#page-48-2) [\[SWS\\_FrIf\\_05430\]](#page-49-1) [\[SWS\\_FrIf\\_05431\]](#page-48-3) [\[SWS\\_FrIf\\_05435\]](#page-37-0) [\[SWS\\_FrIf\\_05501\]](#page-25-3) [\[SWS\\_-](#page-87-1)

180 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

<span id="page-180-0"></span>**B.2.3 Deleted Specification Items in R24-11**

[ECUC\_FrIf\_00014] [ECUC\_FrIf\_00015] [ECUC\_FrIf\_00016] [ECUC\_FrIf\_00017] [ECUC\_FrIf\_06084] [SWS\_FrIf\_05045] [SWS\_FrIf\_05046] [SWS\_FrIf\_05047] [SWS\_- FrIf\_05434] [SWS\_FrIf\_05729] [SWS\_FrIf\_05730] [SWS\_FrIf\_05731] [SWS\_FrIf\_- 05732] [SWS\_FrIf\_05733] [SWS\_FrIf\_05734] [SWS\_FrIf\_05735] [SWS\_FrIf\_05736] [SWS\_FrIf\_05737] [SWS\_FrIf\_05738] [SWS\_FrIf\_05739] [SWS\_FrIf\_05740] [SWS\_-

181 of 181 Document ID 27: AUTOSAR\_CP\_SWS\_FlexRayInterface

FrIf\_05741] [SWS\_FrIf\_05742] [SWS\_FrIf\_05743] [SWS\_FrIf\_05759]