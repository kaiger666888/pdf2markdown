Specification of a Diagnostic

J1939

**Document Change History**

Communication Manager for SAE

• Fixed "Possible Errors" of [J1939Dcm\\_-](#page-72-0)

J1939DcmGetNumberOfFilteredDTC

[CalibrationInformation](#page-72-0)

return values of Dem\_-

interfaces for DM13

• Fixed non-diagnostic channels and

• Added missing service ports and

• Added information about automatic

handle IDs to configuration

• Fixed [ACK](#page-9-1) code for [DM19](#page-17-1)

• Converted to LATEX and changed document name to include "CP"

• Clarification of [LampStatus](#page-9-0) in [DM01](#page-17-0)

• Limited retransmission of messages

• Fixed description of return values

• Unification of [DM01](#page-17-0) configuration

• Replaced error descriptions with

generated tables

5

1 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

• Improved structure of error sections

**Document Title**

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 610

• Added generic [DMx](#page-9-2) support

published

checks

Optimization

configurable

enumerators

• Clarifications

• Optimizations

• Refinement of

• Editorial changes

• Smaller corrections

• Editorial changes

5

2 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

• Fixed tracing to RS Diagnostics

• Changed header file structure

• Fixed "[SPN](#page-10-0) support type" bit value

• Fixed instance reference to application data elements used for environmental

• Separate buffer for [DM35](#page-18-0)

• Fixed API towards [DEM](#page-9-3)

• Retry of failed transmissions

• Introduction of runtime errors

• Clarifications, Corrections and

• [DM1](#page-17-0) max number of [DTC](#page-9-4) to be set to

• Support of [DM53](#page-18-1), [DM54](#page-18-2), and [DM55](#page-18-3)

• Extend [J1939DcmBusType](#page-94-0) with new

• [DM01](#page-17-0) handling on multiple networks

• [DM19](#page-17-1) updated negative response code

[J1939Dcm\\_DemTriggerOnDTCStatus](#page-63-0)

• Improved API and service port tables

• Changed Document Status from Final to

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

• Introduction of formal descriptions of

• Configuration of further [DMx](#page-9-2) messages

service interfaces

• Revised [DEM](#page-9-3) interface

• Editorial changes

4

Administration • Initial Release

3 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

AUTOSAR Release Management

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and Functional Overview](#page-8-0) 9

[2 Glossary, Acronyms, and Abbreviations](#page-9-5) 10

[3 Related Documentation](#page-11-0) 12

[4 Constraints and Assumptions](#page-13-0) 14

[5 Dependencies to Other Modules](#page-14-0) 15

[6 Requirements Tracing](#page-16-0) 17

[7 Functional Specification](#page-17-2) 18

[7.1 Overview](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.1 Supported Diagnostic Messages](#page-17-4) . . . . . . . . . . . . . . . . 18 [7.2 Module Handling](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Initialization](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Error Handling](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Message Processing](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.1 Reception of Requests](#page-19-4) . . . . . . . . . . . . . . . . . . . . . 20 [7.3.2 Failed Message Transmission](#page-21-0) . . . . . . . . . . . . . . . . . 22 [7.3.3 Termination of Message](#page-21-1) . . . . . . . . . . . . . . . . . . . . . 22 [7.3.4 Handling of Meta Data](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [7.4 Communication State Handling](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 Mode Dependent Request Execution](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [7.6 J1939Dcm - DEM Interaction](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.1 DTC Status](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.6.2 FreezeFrame](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.6.2.1 FreezeFrameKind equals](#page-26-1)

[DEM\\_J1939DCM\\_FREEZEFRAME or](#page-26-1)

[7.6.2.2 FreezeFrameKind equals](#page-27-0) [DEM\\_J1939DCM\\_SPNS\\_IN\\_EXPANDED\\_](#page-27-0)

[7.6.3 Ratio](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [7.6.4 Service Only DTCs](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 [7.7 Diagnostic Messages](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

5 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[DEM\\_J1939DCM\\_EXPANDED\\_FREEZEFRAME](#page-26-1) . . 27

[FREEZEFRAME](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28

[3.1 Input Documents & Related Standards and Norms](#page-11-1) . . . . . . . . . . . 12 [3.2 Related Specifications](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[4.1 Limitations](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.2 Applicability to Automotive Domains](#page-13-2) . . . . . . . . . . . . . . . . . . . 14

[5.1 File Structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.1 Code File Structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.2 Header File Structure](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . 15

[1.1 Diagnostics according to SAE J1939](#page-8-1) . . . . . . . . . . . . . . . . . . . 9

**Contents**

[Message](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . 31

[\(DM03\)](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[7.7.1 Active Diagnostic Trouble Codes \(DM01\)](#page-30-1) . . . . . . . . . . . 31 [7.7.1.1 Periodic Collection and Transmission of the DM01](#page-30-2)

[7.7.2 Previously Active Diagnostic Trouble Codes \(DM02\)](#page-32-0) . . . . . 33

[7.7.4 Freeze Frame Parameters \(DM04\)](#page-33-0) . . . . . . . . . . . . . . . 34 [7.7.5 Diagnostic Readiness 1 \(DM05\)](#page-33-1) . . . . . . . . . . . . . . . . 34 [7.7.6 Emission Related Pending DTCs \(DM06\)](#page-34-0) . . . . . . . . . . . 35 [7.7.7 Diagnostic Data Clear/Reset for Active DTCs \(DM11\)](#page-34-1) . . . . 35 [7.7.8 Emissions Related Active DTCs \(DM12\)](#page-35-0) . . . . . . . . . . . . 36 [7.7.9 Stop Start Broadcast \(DM13\)](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [7.7.10 Calibration Information \(DM19\)](#page-37-0) . . . . . . . . . . . . . . . . . 38 [7.7.11 Monitor Performance Ratio \(DM20\)](#page-38-0) . . . . . . . . . . . . . . 39 [7.7.12 Diagnostic Readiness 2 \(DM21\)](#page-38-1) . . . . . . . . . . . . . . . . 39 [7.7.13 Previously Active Emission Related Faults \(DM23\)](#page-39-0) . . . . . . 40 [7.7.14 SPN Support \(DM24\)](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . 40 [7.7.15 Expanded Freeze Frame \(DM25\)](#page-40-0) . . . . . . . . . . . . . . . . 41 [7.7.16 Diagnostic Readiness 3 \(DM26\)](#page-40-1) . . . . . . . . . . . . . . . . 41 [7.7.17 Permanent DTCs \(DM28\)](#page-40-2) . . . . . . . . . . . . . . . . . . . . 41 [7.7.18 Regulated DTC Counts \(DM29\)](#page-41-0) . . . . . . . . . . . . . . . . 42 [7.7.19 DTC to Lamp Association \(DM31\)](#page-42-0) . . . . . . . . . . . . . . . 43 [7.7.20 Immediate Fault Status \(DM35\)](#page-43-0) . . . . . . . . . . . . . . . . . 44 [7.7.21 Active Service Only DTCs \(DM53\)](#page-43-1) . . . . . . . . . . . . . . . 44 [7.7.22 Previously Active Service Only DTCs \(DM54\)](#page-44-0) . . . . . . . . . 45 [7.7.23 Diagnostic Data Clear/Reset for all Service Only DTCs \(DM55\)](#page-44-1) 45 [7.8 Error Classification](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.8.1 Development Errors](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [7.8.2 Runtime Errors](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.8.3 Production Errors](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.8.4 Extended Production Errors](#page-46-3) . . . . . . . . . . . . . . . . . . . 47

[7.7.3 Diagnostic Data Clear/Reset for Previously Active DTCs](#page-32-1)

[8 API Specification](#page-47-0) 48

6 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[8.1 Imported Types](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [8.2 Type Definitions](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [8.2.1 J1939Dcm\\_ConfigType](#page-48-1) . . . . . . . . . . . . . . . . . . . . . 49 [8.2.2 J1939Dcm\\_StateType](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . 49 [8.3 Function Definitions](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.1 J1939Dcm\\_Init](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.2 J1939Dcm\\_DeInit](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . 50 [8.3.3 J1939Dcm\\_GetVersionInfo](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [8.3.4 J1939Dcm\\_SetState](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . 51 [8.3.5 J1939Dcm\\_GenericDMxTransmit](#page-52-0) . . . . . . . . . . . . . . . 53 [8.4 Callback Notifications](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.4.1 J1939Dcm\\_RequestIndication](#page-53-1) . . . . . . . . . . . . . . . . . 54 [8.4.2 J1939Dcm\\_RxIndication](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56

[8.4.3 J1939Dcm\\_TxConfirmation](#page-56-0) . . . . . . . . . . . . . . . . . . . 57 [8.4.4 J1939Dcm\\_StartOfReception](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [8.4.5 J1939Dcm\\_CopyRxData](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [8.4.6 J1939Dcm\\_TpRxIndication](#page-59-0) . . . . . . . . . . . . . . . . . . . 60 [8.4.7 J1939Dcm\\_CopyTxData](#page-60-0) . . . . . . . . . . . . . . . . . . . . 61 [8.4.8 J1939Dcm\\_TpTxConfirmation](#page-62-0) . . . . . . . . . . . . . . . . . 63 [8.4.9 Callback Notifications from DEM](#page-63-1) . . . . . . . . . . . . . . . . 64 [8.4.9.1 J1939Dcm\\_DemTriggerOnDTCStatus](#page-63-2) . . . . . . . . 64

[8.5 Scheduled Functions](#page-63-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.5.1 J1939Dcm\\_MainFunction](#page-63-4) . . . . . . . . . . . . . . . . . . . . 64 [8.6 Expected Interfaces](#page-64-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.6.1 Mandatory Interfaces](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . 65 [8.6.2 Optional Interfaces](#page-64-2) . . . . . . . . . . . . . . . . . . . . . . . . 65 [8.6.3 Configurable interfaces](#page-66-0) . . . . . . . . . . . . . . . . . . . . . 67 [8.6.3.1 <GenericDMxRequestIndication>](#page-66-1) . . . . . . . . . . . 67 [8.6.3.2 <GenericDMxCopyTxData>](#page-67-0) . . . . . . . . . . . . . . 68 [8.6.3.3 <GenericDMxTxConfirmation>](#page-68-0) . . . . . . . . . . . . 69 [8.6.3.4 <GenericDMxStartOfReception>](#page-69-0) . . . . . . . . . . . 70 [8.6.3.5 <GenericDMxCopyRxData>](#page-70-0) . . . . . . . . . . . . . . 71 [8.6.3.6 <GenericDMxRxIndication>](#page-70-1) . . . . . . . . . . . . . . 71

[8.7 Service Interfaces](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [8.7.1 Implementation Data Types](#page-71-1) . . . . . . . . . . . . . . . . . . . 72 [8.7.1.1 CalibrationIDArrayType](#page-71-2) . . . . . . . . . . . . . . . . . 72 [8.7.2 Client-Server-Interfaces](#page-72-1) . . . . . . . . . . . . . . . . . . . . . 73 [8.7.2.1 J1939Dcm\\_CalibrationInformation](#page-72-2) . . . . . . . . . . 73 [8.7.3 Sender-Receiver-Interfaces](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [8.7.3.1 DataCondition](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . 74 [8.7.4 Ports](#page-73-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74 [8.7.4.1 J1939Dcm\\_CalibrationInformation](#page-73-3) . . . . . . . . . . 74 [8.7.4.2 DataCondition](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . 75 [8.7.4.3 ModeCondition](#page-74-1) . . . . . . . . . . . . . . . . . . . . . 75

[9 Sequence Diagrams](#page-76-0) 77

[10 Configuration Specification](#page-77-0) 78

7 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[10.1 Containers and Configuration Parameters](#page-77-1) . . . . . . . . . . . . . . . . 78 [10.1.1 J1939Dcm](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.1.2 J1939DcmGeneral](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.1.3 J1939DcmConfigSet](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . 94 [10.1.4 J1939DcmChannel](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . . 94 [10.1.5 J1939DcmNode](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.1.6 J1939DcmDiagnosticMessageSupport](#page-101-0) . . . . . . . . . . . . 102 [10.1.7 J1939DcmRxPdu](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . . 105 [10.1.8 J1939DcmTxPdu](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.1.9 J1939DcmProcessingConditions](#page-107-0) . . . . . . . . . . . . . . . . 108 [10.1.10 J1939DcmModeRule](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . 109 [10.1.11 J1939DcmModeCondition](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111

[10.1.12 J1939DcmSwcSRDataElementValue](#page-112-0) . . . . . . . . . . . . . 113 [10.1.13 J1939DcmSwcSRDataElementPrimitive](#page-113-0) . . . . . . . . . . . . 114 [10.1.14 J1939DcmSwcSRDataElementArray](#page-114-0) . . . . . . . . . . . . . . 115 [10.1.15 J1939DcmSwcSRDataElementArrayElement](#page-114-1) . . . . . . . . . 115 [10.1.16 J1939DcmDspExternalSRDataElementClass](#page-115-0) . . . . . . . . . 116 [10.1.17 J1939DcmDataElementInstance](#page-116-0) . . . . . . . . . . . . . . . . 117 [10.1.18 J1939DcmSubElementInDataElementInstance](#page-117-0) . . . . . . . . 118 [10.1.19 J1939DcmSubElementInImplDataElementInstance](#page-118-0) . . . . . 119

[A Not Applicable Requirements](#page-120-0) 121

[B Change History of AUTOSAR Traceable Items](#page-121-0) 122

8 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[lease R24-11](#page-121-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 122 [B.1.1 Added Specification Items in R24-11](#page-121-2) . . . . . . . . . . . . . . 122 [B.1.2 Changed Specification Items in R24-11](#page-121-3) . . . . . . . . . . . . 122 [B.1.3 Deleted Specification Items in R24-11](#page-121-4) . . . . . . . . . . . . . 122 [B.1.4 Added Constraints in R24-11](#page-121-5) . . . . . . . . . . . . . . . . . . 122 [B.1.5 Changed Constraints in R24-11](#page-121-6) . . . . . . . . . . . . . . . . 122 [B.1.6 Deleted Constraints in R24-11](#page-121-7) . . . . . . . . . . . . . . . . . 122

[B.1 Traceable Item History of this Document According to AUTOSAR Re-](#page-121-1)

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

<span id="page-8-1"></span>**1.1 Diagnostics according to SAE J1939**

driver status of the vehicle using different [lamp status](#page-9-9).

networks.

This specification specifies the functionality, API and the configuration of the AUTOSAR

[SAE J1939-73](#page-10-1) defines the message structures and behavior of so-called '[Diagnos](#page-9-8)[tic Messages](#page-9-8)' ([DMs](#page-9-2)) which are used for diagnostic communication in [SAE J1939](#page-10-2)

Beside the communication when the vehicle is being repaired, it is also used during vehicle operation to report immediate diagnostic information into the vehicle like periodically broadcasting active [DTCs](#page-9-4) to the instrument cluster to communicate to the

9 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[Basic Software](#page-9-6) module [J1939 Diagnostic Communication Manager](#page-9-7).

<span id="page-9-5"></span>**2 Glossary, Acronyms, and Abbreviations**

<span id="page-9-12"></span>ACKM [J1939](#page-10-2) Acknowledgement [PG](#page-10-3) ([PGN](#page-10-4) = 0x0E800)

<span id="page-9-42"></span>CanIf CAN Interface, see [\[3,](#page-11-4) SWS CAN Interface]

<span id="page-9-38"></span><span id="page-9-20"></span>Configuration]

<span id="page-9-39"></span>[transport layer](#page-9-13) ComM Communication Manager, [\[6,](#page-11-7) SWS Communication Manager]

<span id="page-9-34"></span><span id="page-9-27"></span><span id="page-9-8"></span>Default Error Tracer]

<span id="page-9-24"></span>DP Data Page, the most significant bit (MSB) of the 18 bit [PGN](#page-10-4)

<span id="page-9-23"></span><span id="page-9-15"></span>EDP Extended Data Page, the second bit (after MSB) of the 18 bit [PGN](#page-10-4) FMI Failure Mode Indicator, identifying the problem with an [SPN](#page-10-0) in a [DTC](#page-9-4) J1939Dcm [SAE J1939](#page-10-2) Diagnostic Communication Manager (this module)

<span id="page-9-28"></span><span id="page-9-19"></span><span id="page-9-18"></span><span id="page-9-13"></span><span id="page-9-9"></span>part of [diagnostic messages](#page-9-8)

<span id="page-9-22"></span>PDU2 [J1939](#page-10-2) PDU Type 2, this kind of [PG](#page-10-3) can only be sent as broadcast

<span id="page-9-26"></span>NACK [J1939](#page-10-2) [Acknowledgement](#page-9-11) [PG](#page-10-3) ([ACKM](#page-9-12)) with control byte set to 1, negative

MetaDataItem A single item of [meta data](#page-9-19) of defined type and size

<span id="page-9-43"></span><span id="page-9-16"></span>acknowledgement

reset of a [DTC](#page-9-4)

physical unit

known as I-PDU

<span id="page-9-33"></span>[counter](#page-9-16) ([OC](#page-9-17)) EcuM ECU State Manager, see [\[9,](#page-11-10) SWS ECU State Manager]

Acronym / Abbreviation Description

<span id="page-9-14"></span>BSW Basic Software (module)

[J1939Dcm](#page-9-10) module that are not included in the [\[1,](#page-11-2) AUTOSAR Glossary].

The glossary below includes terms and acronyms and abbreviations relevant to the

<span id="page-9-1"></span>ACK [J1939](#page-10-2) [Acknowledgement](#page-9-11) [PG](#page-10-3) ([ACKM](#page-9-12)) with control byte set to 0, positive acknowledgement

<span id="page-9-37"></span>CDD Complex Driver, any software that interfaces directly with AUTOSAR [BSW](#page-9-14), but is not defined

CMDT Connection Mode Data Transfer, a.k.a. RTS/CTS, peer-to-peer variant of [SAE J1939](#page-9-13)

<span id="page-9-3"></span>DEM Diagnostic Event Manager, stores [DTCs](#page-9-4) containing diagnostic events and test results, and associated information, see [\[7,](#page-11-8) SWS Diagnostic Event Manager]

<span id="page-9-2"></span>DM [SAE J1939](#page-10-2) Diagnostic Message defined in [SAE J1939-73](#page-10-1), many of these consisting of the [Lamp Status](#page-9-9) and a variable number of [DTCs](#page-9-4)

<span id="page-9-4"></span>DTC Diagnostic Trouble Code, transmitted inside a [diagnostic message](#page-9-8) and containing the

<span id="page-9-44"></span><span id="page-9-10"></span>J1939Nm [SAE J1939](#page-10-2) Network Management, see [\[10,](#page-11-11) SWS SAE J1939 Network Management]

<span id="page-9-0"></span>LampStatus The Lamp Status contains information about the severity of active errors, transmitted as

<span id="page-9-17"></span>OC Occurrence Counter, counting how often a problem with an [SPN](#page-10-0) occurred since the last

PDU Protocol Data Unit, a message transferred between the layers of the AUTOSAR stack, also

5

10 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-9-21"></span>PDU1 [J1939](#page-10-2) PDU Type 1, this kind of [PG](#page-10-3) can be sent to a specific [destination address](#page-9-20)

<span id="page-9-25"></span>Parameter Parameter, [SAE J1939](#page-10-2) term for a signal, including defined scale, limits, offset, and

<span id="page-9-45"></span>MetaData Meta data transferred alongside a PDU, consisting of a set of [meta data items](#page-9-18)

<span id="page-9-40"></span><span id="page-9-29"></span>J1939Rm [SAE J1939](#page-10-2) Request Manager, see [\[11,](#page-11-12) SWS SAE J1939 Request Manager] J1939Tp [SAE J1939](#page-10-2) Transport Layer, see [\[12,](#page-11-13) SWS SAE J1939 Transport Layer]

<span id="page-9-35"></span>DET Default Error Tracer, supports development and runtime error reporting, see [\[8,](#page-11-9) SWS

<span id="page-9-47"></span><span id="page-9-41"></span><span id="page-9-36"></span><span id="page-9-30"></span><span id="page-9-11"></span><span id="page-9-6"></span>by AUTOSAR, see [\[4,](#page-11-5) CDD Design And Integration Guideline] and [\[5,](#page-11-6) TPS ECU

<span id="page-9-32"></span><span id="page-9-7"></span>source of the problem ([SPN](#page-10-0)), the kind of the problem ([FMI](#page-9-15)), and an [occurrence](#page-9-16)

<span id="page-9-46"></span>BAM Broadcast Announce Message, broadcast variant of [SAE J1939 transport layer](#page-9-13)

<span id="page-9-31"></span>BswM Basic Software Mode Manager, see [\[2,](#page-11-3) SWS Basic Software Mode Manager]

DA Destination Address, part of the 29 bit identifier of [SAE J1939](#page-10-2) messages

4

<span id="page-10-5"></span>PDUF PDU Format, the middle byte of the 18 bit [PGN](#page-10-4) which identifies the [PG](#page-10-3) and determines the

<span id="page-10-6"></span>PDUS PDU Specific, the lower byte of the 18 bit [PGN](#page-10-4) which further identifies [PDU2](#page-9-22) [PG](#page-10-3) which do

<span id="page-10-4"></span>PGN Parameter Group Number, unique identifier (18 bits: [EDP](#page-9-23), [DP](#page-9-24), [PDUF](#page-10-5), [PDUS](#page-10-6)) of an [SAE](#page-10-2)

<span id="page-10-2"></span>SAE J1939 Serial control and communications standard for heavy duty vehicle networks created by the

11 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-10-7"></span>[J1939](#page-10-2) [Parameter Group](#page-10-7) that is contained in the payload of many [J1939](#page-10-2) protocol

<span id="page-10-17"></span><span id="page-10-15"></span><span id="page-10-14"></span>messages and in the 29bit CAN identifier of [SAE J1939](#page-10-2) messages.

<span id="page-10-12"></span>layout ([PDU1](#page-9-21)/[PDU2](#page-9-22)) of the [PGN](#page-10-4)

PRI Priority, part of the 29 bit identifier of [SAE J1939](#page-10-2) messages

<span id="page-10-22"></span><span id="page-10-20"></span><span id="page-10-19"></span><span id="page-10-16"></span><span id="page-10-10"></span>[SAE](#page-10-8), see [\[15,](#page-11-16) SAE J1939]

<span id="page-10-8"></span>SA Source Address, part of the 29 bit identifier of [SAE J1939](#page-10-2) messages SAE Society of Automotive Engineers (in charge of [J1939](#page-10-2) specification)

<span id="page-10-21"></span><span id="page-10-1"></span>SAE J1939-21 Data link layer for CAN 2.0 created by the [SAE](#page-10-8), see [\[16,](#page-11-17) SAE J1939-21] SAE J1939-73 Diagnostics application layer created by the [SAE](#page-10-8), see [\[17,](#page-11-18) SAE J1939-73]

<span id="page-10-18"></span>Service SW-C Service [Software Component](#page-10-10), the [SW-C](#page-10-11) that represents the [BSW](#page-9-14) module SNA Signal Not Available, all bits set to 1 in [SAE J1939](#page-10-2) [PGs](#page-10-3)/[Parameters](#page-9-25) SPN Suspect Parameter Number, unique identifier of an [SAE J1939](#page-10-2) [Parameter](#page-9-25)

<span id="page-10-9"></span>RTE AUTOSAR Runtime Environment, see [\[14,](#page-11-15) SWS RTE]

SchM Basic Software Schedule Manager, part of the [RTE](#page-10-9)

<span id="page-10-11"></span><span id="page-10-0"></span>SW-C AUTOSAR Software Component (of the Application)

<span id="page-10-3"></span>cannot have a [destination address](#page-9-20) PG Parameter Group, [SAE J1939](#page-10-2) term for a specific message layout

<span id="page-10-13"></span>PduR PDU Router, see [\[13,](#page-11-14) SWS PDU Router]

RQST [J1939](#page-10-2) Request [PG](#page-10-3) ([PGN](#page-10-4) = 0x0EA00)

Acronym / Abbreviation Description

<span id="page-11-0"></span>**3 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-11-4"></span>[3] Specification of CAN Interface

<span id="page-11-3"></span>[2] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-11-5"></span>[4] Complex Driver design and integration guideline

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-11-7"></span>[6] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

<span id="page-11-8"></span>[7] Specification of Diagnostic Event Manager

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

<span id="page-11-11"></span>[10] Specification of Network Management for SAE J1939

<span id="page-11-12"></span>[11] Specification of a Request Manager for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939RequestManager

<span id="page-11-13"></span>[12] Specification of a Transport Layer for SAE J1939 AUTOSAR\_CP\_SWS\_SAEJ1939TransportLayer

<span id="page-11-19"></span>[17] SAE J1939-73 Application Layer – Diagnostics

[18] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_SAEJ1939NetworkManagement

<span id="page-11-17"></span><span id="page-11-16"></span>[15] SAE J1939 – Serial Control and Communications Heavy Duty Vehicle Network

12 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

AUTOSAR\_CP\_SWS\_CANInterface

<span id="page-11-6"></span>[5] Specification of ECU Configuration

<span id="page-11-9"></span>[8] Specification of Default Error Tracer

<span id="page-11-10"></span>[9] Specification of ECU State Manager

<span id="page-11-14"></span>[13] Specification of PDU Router

<span id="page-11-15"></span>[14] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-11-18"></span>[16] SAE J1939-21 Data Link Layer

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-11-2"></span>[1] Glossary

<span id="page-11-1"></span>**3.1 Input Documents & Related Standards and Norms**

AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-12-3"></span>[21] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on [Basic Software](#page-9-6) modules [\[18,](#page-11-19) SWS BSW General], which is also valid for [SAE J1939 Diagnostic Communication](#page-9-7)

Thus, the specification [\[18,](#page-11-19) SWS BSW General] shall be considered as additional and required specification for [SAE J1939 Diagnostic Communication Manager](#page-9-7).

13 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-12-1"></span>[19] Layered Software Architecture

<span id="page-12-2"></span>[20] Requirements on Diagnostics

<span id="page-12-5"></span>[23] Specification of Standard Types

<span id="page-12-0"></span>**3.2 Related Specifications**

<span id="page-12-6"></span>[24] System Template

[Manager](#page-9-7).

AUTOSAR\_FO\_RS\_Diagnostics

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-12-4"></span>[22] Specification of Communication Stack Types

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_TPS\_SystemTemplate

<span id="page-13-0"></span>**4 Constraints and Assumptions**

The [J1939 Diagnostic Communication Manager](#page-9-7) implements only the subset

[NACK](#page-9-26) is not provided for received [DMx](#page-9-2) messages that are not supported or not config-

[J1939](#page-10-2) is developed by the [SAE](#page-10-8) as a standard for heavy duty on-highway, farming, and construction vehicles. It is not applicable to passenger cars or light trucks. The [J1939 Diagnostic Communication Manager](#page-9-7) will mainly be used in heavy duty

14 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

of '[Diagnostic Messages](#page-9-8)' defined in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5).

ured. This restriction mainly affects handling of DM07 and [DM13](#page-17-6).

<span id="page-13-2"></span>**4.2 Applicability to Automotive Domains**

The [DM13](#page-17-6) does not support "Suspend Signal" and "Suspend Duration".

<span id="page-13-1"></span>**4.1 Limitations**

on-highway vehicles.

<span id="page-14-0"></span>**5 Dependencies to Other Modules**

modules of the [J1939 Diagnostic Communication Manager](#page-9-7).

[J1939Tp](#page-9-40)), and the [CAN Interface](#page-9-41) ([CanIf](#page-9-42)). See also [Figure](#page-15-0) [5.1.](#page-15-0)

[Tracer](#page-9-34).

General].

General].

<span id="page-14-1"></span>**5.1 File Structure**

<span id="page-14-2"></span>**5.1.1 Code File Structure**

<span id="page-14-3"></span>**5.1.2 Header File Structure**

The [\[19,](#page-12-1) EXP Layered Software Architecture] shows an overview of the neighboring

The [J1939 Diagnostic Communication Manager](#page-9-7) module ([J1939Dcm](#page-9-10)) has direct interfaces and/or configuration dependencies towards the [Diagnostic](#page-9-27) [Event Manager](#page-9-27) ([DEM](#page-9-3)), the [PDU Router](#page-10-12) ([PduR](#page-10-13)), the [J1939 Request Manager](#page-9-28) ([J1939Rm](#page-9-29)), the [Basic Software Mode Manager](#page-9-30) ([BswM](#page-9-31)), the [ECU State Man](#page-9-32)[ager](#page-9-32) ([EcuM](#page-9-33)), and the [Default Error Tracer](#page-9-34) ([DET](#page-9-35)), and also to application software components ([SW-Cs](#page-10-11)) via the [AUTOSAR Runtime Environment](#page-10-14) ([RTE](#page-10-9) and to [Complex Drivers](#page-9-36) ([CDD](#page-9-37)). Besides these, there are also indirect dependencies towards the [Communication Manager](#page-9-38) ([ComM](#page-9-39)), the [J1939 Transport Layer](#page-9-13) [\(](#page-9-40)

The [J1939 Diagnostic Communication Manager](#page-9-7) module includes header files of the [Diagnostic Event Manager](#page-9-27), the [PDU Router](#page-10-12), the [Basic Soft](#page-9-30)[ware Mode Manager](#page-9-30), the [J1939 Request Manager](#page-9-28), and the [Default Error](#page-9-34)

For details, refer to the subsection 5.1.6 "Code file structure" of the [\[18,](#page-11-19) SWS BSW

For details, refer to the subsection 5.1.7 "Header file structure" of the [\[18,](#page-11-19) SWS BSW

15 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

Dem\_J1939DcmClearDTC

Dem\_J1939DcmFirstDTCwithLampStatus

Dem\_J1939DcmGetNextDTCwithLampStatus

«derived\_generic\_interface» PduR\_J1939DcmTransmit

Dem\_J1939DcmGetNextFilteredDTC

«derived\_generic\_interface» PduR\_J1939DcmCancelTransmit

Dem\_J1939DcmGetNextFilteredRatio

Dem\_J1939DcmGetNextFreezeFrame

Dem\_J1939DcmGetNextSPNInFreezeFrame

Dem\_J1939DcmGetNumberOfFilteredDTC

Dem\_J1939DcmReadDiagnosticReadiness1

J1939Rm\_SendAck

Dem\_J1939DcmReadDiagnosticReadiness2

Dem\_J1939DcmReadDiagnosticReadiness3

Dem\_J1939DcmSetDTCFilter

Dem\_J1939DcmSetFreezeFrameFilter

Dem\_J1939DcmSetRatioFilter

«derived\_generic\_interface» PduR\_J1939DcmCancelReceive

BswM\_J1939DcmBroadcastStatus

<GenericDMxCopyTxData> Det\_ReportRuntimeError

**Figure 5.1: Module Dependencies of the J1939Dcm Module**

16 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«module» J1939Dcm

«derived\_generic\_interface» Det\_ReportError

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

J1939Dcm\_Types

«derived\_generic\_interface» J1939Dcm\_TpTxConfirmation

«derived\_generic\_interface» J1939Dcm\_TpRxIndication

«derived\_generic\_interface» J1939Dcm\_StartOfReception

J1939Dcm\_GenericDMxTransmit

<GenericDMxRequestIndication>

«realize»

«configurable»

«configurable»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

<GenericDMxStartOfReception>

«configurable»

<span id="page-15-0"></span>«configurable»

«configurable»

«configurable»

<GenericDMxCopyRxData>

<GenericDMxRxIndication>

<GenericDMxTxConfirmation>

J1939Dcm\_DeInit

J1939Dcm\_Init

«derived\_generic\_interface» J1939Dcm\_CopyRxData

«derived\_generic\_interface» J1939Dcm\_RxIndication

J1939Dcm\_RequestIndication

«derived\_generic\_interface» J1939Dcm\_TxConfirmation

«derived\_generic\_interface» J1939Dcm\_CopyTxData

J1939Dcm\_GetVersionInfo

J1939Dcm\_MainFunction

J1939Dcm\_SetState

[\[SWS\\_J1939Dcm\\_00048\]](#page-34-2) [\[SWS\\_J1939Dcm\\_00049\]](#page-34-3) [\[SWS\\_J1939Dcm\\_00177\]](#page-30-3) [\[SWS\\_J1939Dcm\\_00178\]](#page-43-2) [\[SWS\\_J1939Dcm\\_00179\]](#page-44-2) [\[SWS\\_J1939Dcm\\_00180\]](#page-44-3) [\[SWS\\_J1939Dcm\\_00181\]](#page-44-4) [\[SWS\\_J1939Dcm\\_00182\]](#page-44-5) [\[SWS\\_J1939Dcm\\_00183\]](#page-45-1) [\[SWS\\_J1939Dcm\\_00184\]](#page-45-2)

[\[SWS\\_J1939Dcm\\_00209\]](#page-17-7) [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)

[\[SWS\\_J1939Dcm\\_00204\]](#page-18-4) [\[SWS\\_J1939Dcm\\_00205\]](#page-18-5) [\[SWS\\_J1939Dcm\\_00206\]](#page-52-1) [\[SWS\\_J1939Dcm\\_00207\]](#page-53-2) [\[SWS\\_J1939Dcm\\_00208\]](#page-53-3) [\[SWS\\_J1939Dcm\\_91001\]](#page-66-2) [\[SWS\\_J1939Dcm\\_91002\]](#page-70-2) [\[SWS\\_J1939Dcm\\_91003\]](#page-68-1) [\[SWS\\_J1939Dcm\\_91004\]](#page-69-1) [\[SWS\\_J1939Dcm\\_91005\]](#page-67-1) [\[SWS\\_J1939Dcm\\_91006\]](#page-70-3) [\[SWS\\_J1939Dcm\\_91007\]](#page-52-2)

[\[SWS\\_J1939Dcm\\_00197\]](#page-21-3)

The following tables reference the requirements specified in [\[20,](#page-12-2) RS Diagnostics] (Requirements on Diagnostics) and [\[21,](#page-12-3) SRS BSW General] and links to the fulfillment of

**Table 6.1: Requirements Tracing**

17 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-16-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

according to SAE J1939

<span id="page-16-3"></span>**[RS\_Diag\_04112]** The DEM module shall support DTCs

DM-messages

<span id="page-16-2"></span>**[RS\_Diag\_04241]** Support for unsupported SAE J1939 DM-messages

<span id="page-16-1"></span>**[RS\_Diag\_04113]** Support a set of SAE J1939

these.

<span id="page-17-2"></span>**7 Functional Specification**

<span id="page-17-4"></span>**7.1.1 Supported Diagnostic Messages**

*Upstream requirements:* [RS\\_Diag\\_04113](#page-16-1)

*Upstream requirements:* [RS\\_Diag\\_04113](#page-16-1)

[tic messages](#page-9-8) ([DMx](#page-9-2)) shown in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5).c

<span id="page-17-5"></span>**[SWS\_J1939Dcm\_00238] Supported DMx Messages**

<span id="page-17-7"></span>**[SWS\_J1939Dcm\_00209]**

(Hexadecimal)

defined in [Chapter](#page-77-0) [10.](#page-77-0)

<span id="page-17-3"></span>**7.1 Overview**

[PGs](#page-10-3).

d

Name PGN

This chapter defines the behavior of the [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7). The API of the module is defined in [Chapter](#page-47-0) [8,](#page-47-0) while the configuration is

The [J1939 Diagnostic Communication Manager](#page-9-7) is responsible to process the diagnostic [request](#page-10-15) messages and the sending of the appropriate response [ACKM](#page-9-12)

dThe [J1939 Diagnostic Communication Manager](#page-9-7) shall support the [diagnos-](#page-9-8)

Size Received Transmitted Description

Codes

DTCs

Previously Active DTCs

J1939-73 Revised SEP2006

<span id="page-17-10"></span><span id="page-17-0"></span>DM01 FECA Var. - Cyclic 1s Active Diagnostic Trouble Codes DM02 FECB Var. - On Request Previously Active Diagnostic Trouble

<span id="page-17-8"></span>DM03 FECC - - On Request Diagnostic Data Clear/Reset for

<span id="page-17-11"></span><span id="page-17-9"></span>DM06 FECF Var. - On Request Emission Related Pending DTCs DM11 FED3 - - On Request Diagnostic Data Clear/Reset for Active

<span id="page-17-12"></span>DM12 FED4 Var. - On Request Emissions Related Active DTCs

<span id="page-17-15"></span>DM20 C200 Var. - On Request Monitor Performance Ratio SAE

5

18 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-17-6"></span><span id="page-17-1"></span>DM13 DF00 8 X - Stop Start Broadcast DM19 D300 Var. - On Request Calibration Information

<span id="page-17-16"></span>DM21 C100 8 - On Request Diagnostic Readiness 2

<span id="page-17-14"></span><span id="page-17-13"></span>DM04 FECD Var. - On Request Freeze Frame Parameters DM05 FECE 8 - On Request Diagnostic Readiness 1

Permanent, MIL-On, PMIL-On)

Service Only DTCs

Faults

4

<span id="page-18-6"></span>DM23 FDB5 Var. - On Request Previously Active Emission Related

<span id="page-18-11"></span><span id="page-18-7"></span>DM29 9E00 8 - On Request Regulated DTC Counts (Pending,

<span id="page-18-3"></span><span id="page-18-2"></span><span id="page-18-1"></span>DM54 FCD2 Var. - On Request Previously Active Service Only DTCs DM55 FCD3 Var. - On Request Diagnostic Data Clear/Reset for all

dIf [J1939DcmGenericDMxSupport](#page-90-0) is enabled, [Requests](#page-10-15) for [DMx](#page-9-2) messages that are not listed in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5) shall be forwarded via the callout configured as [J1939DcmGenericDMxRequestFunction](#page-97-0). They can be answered using [J1939Dcm\\_GenericDMxTransmit](#page-52-3), which will trigger the callbacks configured via [J1939DcmGenericDMxCopyTxDataFunction](#page-96-0) and

dIf [J1939DcmGenericDMxSupport](#page-90-0) is enabled, received [DMx](#page-9-2) messages that are not listed in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5) shall be forwarded to the application using the callbacks configured via [J1939DcmGenericDMxStartOfReceptionFunction](#page-98-1),

**[SWS\_J1939Dcm\_00193]** d[DMx](#page-9-2) message with variable size are exchanged with the [J1939Tp](#page-9-40), using the TP API (PduR\_J1939DcmTransmit, [J1939Dcm\\_CopyTxData](#page-60-1), [J1939Dcm\\_TpTxConfirmation](#page-62-1) for transmission and [J1939Dcm\\_StartOfRecep](#page-57-1)[tion](#page-57-1), [J1939Dcm\\_CopyRxData](#page-58-1), [J1939Dcm\\_TpRxIndication](#page-59-1) for reception). [DMx](#page-9-2) message with a fixed size of 8 bytes are exchanged with the [CanIf](#page-9-42), using the IF API (PduR\_J1939DcmTransmit, [J1939Dcm\\_TxConfirmation](#page-56-1) for transmission and

19 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[J1939DcmGenericDMxCopyRxDataFunction](#page-96-1), and

<span id="page-18-9"></span>DM24 FDB6 8 - On Request SPN Support

<span id="page-18-10"></span><span id="page-18-8"></span>DM25 FDB7 Var. - On Request Expanded Freeze Frame DM26 FDB8 Var. - On Request Diagnostic Readiness 3 DM28 FD80 Var. - On Request Permanent DTCs

<span id="page-18-12"></span><span id="page-18-0"></span>DM31 A300 Var. - On Request DTC to Lamp Association DM35 9F00 Var. - On Request Immediate Fault Status DM53 FCD1 Var. - On Request Active Service Only DTCs

Size Received Transmitted Description

Name PGN

c

(Hexadecimal)

<span id="page-18-4"></span>**[SWS\_J1939Dcm\_00204]**

<span id="page-18-5"></span>**[SWS\_J1939Dcm\_00205]**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

[J1939DcmGenericDMxTxConfirmationFunction](#page-98-0).c

[J1939DcmGenericDMxRxIndicationFunction](#page-97-1).c

[J1939Dcm\\_RxIndication](#page-55-1) for reception).c

This section contains description of auxiliary functionality of the [J1939 Diagnostic](#page-9-7)

The [J1939 Diagnostic Communication Manager](#page-9-7) is initialized via [J1939Dcm\\_-](#page-49-3) [Init](#page-49-3), and de-initialized via [J1939Dcm\\_DeInit](#page-49-4). Except for [J1939Dcm\\_GetVer](#page-50-2)[sionInfo](#page-50-2) and [J1939Dcm\\_Init](#page-49-3), the API functions of the [J1939 Diagnostic](#page-9-7) [Communication Manager](#page-9-7) may only be called when the module has been properly

**[SWS\_J1939Dcm\_00002]** dA call to [J1939Dcm\\_Init](#page-49-3) initializes all internal variables and sets the [J1939 Diagnostic Communication Manager](#page-9-7) to the initialized

**[SWS\_J1939Dcm\_00003]** dA call to [J1939Dcm\\_DeInit](#page-49-4) sets the [J1939 Diagnos-](#page-9-7)

**[SWS\_J1939Dcm\_00005]** dWhen [J1939Dcm\\_Init](#page-49-3) is called in initialized state, the [J1939 Diagnostic Communication Manager](#page-9-7) shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code [J1939DCM\\_-](#page-46-4)

**[SWS\_J1939Dcm\_00089]** dOn errors and exceptions, the [J1939Dcm](#page-9-10) module shall not

The [J1939 Diagnostic Communication Manager](#page-9-7) receives most requests for the [DMx](#page-9-2) [PGs](#page-10-3) via [J1939Dcm\\_RequestIndication](#page-53-4) from the [J1939 Request Man](#page-9-28)[ager](#page-9-28). Exceptions are the command messages (marked in "received" column in

20 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[E\\_REINIT](#page-46-4) if [DET](#page-9-35) reporting is enabled (see [J1939DcmDevErrorDetect](#page-88-0)).c

modify its current module state but shall simply report the error event.c

[tic Communication Manager](#page-9-7) back to the uninitialized state.c

<span id="page-19-0"></span>**7.2 Module Handling**

[Communication Manager](#page-9-7).

<span id="page-19-1"></span>**7.2.1 Initialization**

<span id="page-19-2"></span>**7.2.2 Error Handling**

<span id="page-19-3"></span>**7.3 Message Processing**

<span id="page-19-4"></span>**7.3.1 Reception of Requests**

[\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)).

initialized.

state.c

<span id="page-20-1"></span>**[SWS\_J1939Dcm\_00091]** dThe configured [DMx](#page-9-2) messages in [J1939Dcm](#page-9-10) shall match the J1939RmUserRequestPGN configured for a J1939RmDcmUser in [J1939Rm](#page-9-29).c

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_RequestIndi](#page-53-4)[cation](#page-53-4) shall check if the [requestedPgn](#page-53-5) parameter addresses a configured [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1) and the corresponding [PGN](#page-10-4) could be found in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5) in table column "PGN (Hexadecimal)"). In case of an error, the function [J1939Dcm\\_RequestIndication](#page-53-4) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error

<span id="page-20-2"></span>**[SWS\_J1939Dcm\_00007]** dWhen [J1939Dcm\\_RequestIndication](#page-53-4) is called and the requested [diagnostic message](#page-9-8) is supported (configured via [DMx](#page-9-2) specific configuration switch in container [J1939DcmDiagnosticMessageSupport](#page-101-1)); the [J1939](#page-9-7) [Diagnostic Communication Manager](#page-9-7) shall, except for [DM01](#page-17-0) and [DM35](#page-18-0) messages, lock the common buffer (of [\[SWS\\_J1939Dcm\\_00115\]](#page-20-0)) and start to process it

Note: A [NACK](#page-9-26) by [J1939Dcm\\_RequestIndication](#page-53-4) will not be called because the [J1939Rm](#page-9-29) will send the [NACK](#page-9-26) for not supported [DMx](#page-9-2) messages due to

**[SWS\_J1939Dcm\_00173]** dIf the newly received [Diagnostic Message](#page-9-8) is not allowed in the current mode condition (according to the configuration parameter [J1939DcmDiagnosticMessageModeRuleRef](#page-103-0)), the [J1939Dcm](#page-9-10) shall ignore the cur-

<span id="page-20-0"></span>**[SWS\_J1939Dcm\_00115]** dThe [J1939Dcm](#page-9-10) shall provide a buffer in size of [J1939DcmCommonBufferSize](#page-88-1) for the common [DMx](#page-9-2) message processing including

**[SWS\_J1939Dcm\_00008]** dWhen [J1939Dcm\\_RequestIndication](#page-53-4) is called and any other [diagnostic message](#page-9-8) (apart from [DM01](#page-17-0) and [DM35](#page-18-0)) is currently processed, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_CANNOT\_RESPOND to send a [nega-](#page-9-43)

[SAE J1939](#page-10-2) diagnostics do not require positive or negative [acknowledgement](#page-9-11) after

21 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

a semaphore to lock the buffer to prevent a multiple usage of this buffer.c

[tive acknowledgement](#page-9-43) (considering [\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

<span id="page-20-3"></span>**[SWS\_J1939Dcm\_00006]** dIf the configuration parameter

code [J1939DCM\\_E\\_INVALID\\_PGN](#page-46-5).c

[\[SWS\\_J1939Dcm\\_00091\]](#page-20-1).

request to the global address.

rent [request](#page-10-15).c

with next execution of [J1939Dcm\\_MainFunction](#page-63-5).c

See [Section](#page-30-1) [7.7.1](#page-30-1) for [DM01](#page-17-0) and [Section](#page-43-0) [7.7.20](#page-43-0) for [DM35](#page-18-0) handling.

<span id="page-21-4"></span>**[SWS\_J1939Dcm\_00113]** dWhen [J1939Dcm\\_RequestIndication](#page-53-4) is called with [destination address](#page-9-20) ([destAddress](#page-54-0)) is set to the global address (0xFF), the

dWhen PduR\_J1939DcmTransmit returns anything but E\_OK, or when [J1939Dcm\\_-](#page-62-1) [TpTxConfirmation](#page-62-1) or [J1939Dcm\\_TxConfirmation](#page-56-1) reports E\_NOT\_OK, the [J1939Dcm](#page-9-10) shall retry the failed transmission from the next main function up to

**[SWS\_J1939Dcm\_00009]** dFor messages sent via TP ("Size" in the table in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5) is "variable"), the transmission is terminated when [J1939Dcm\\_TpTxConfirmation](#page-62-1) is called after transmission of a requested message which has been accepted and processed according to [\[SWS\\_J1939Dcm\\_00007\]](#page-20-2), the [J1939 Diagnostic Communication Manager](#page-9-7) shall then release the buffer of

**[SWS\_J1939Dcm\_00164]** dFor messages sent via IF ("Size" in the table in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5) is 8), the transmission is terminated when [J1939Dcm\\_-](#page-56-1) [TxConfirmation](#page-56-1) is called after transmission of a requested message which has been accepted and processed according to [\[SWS\\_J1939Dcm\\_00007\]](#page-20-2). The [J1939 Diagnostic Communication Manager](#page-9-7) shall then release the buffer of

**[SWS\_J1939Dcm\_00194]** dMeta data items of type CAN\_ID\_32 contain the [source](#page-10-16)

**[SWS\_J1939Dcm\_00195]** dMeta data items of type CAN\_ID\_32 contain the [desti-](#page-9-20)

22 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[J1939Dcm](#page-9-10) shall not call J1939Rm\_SendAck to send an [acknowledgement](#page-9-11).c

<span id="page-21-0"></span>**7.3.2 Failed Message Transmission**

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

[J1939DcmMaxTransmitRetries](#page-92-0) times.c

<span id="page-21-1"></span>**7.3.3 Termination of Message**

[\[SWS\\_J1939Dcm\\_00115\]](#page-20-0).c

[\[SWS\\_J1939Dcm\\_00115\]](#page-20-0).c

<span id="page-21-2"></span>**7.3.4 Handling of Meta Data**

[address](#page-10-16) in the fourth (least significant) byte.c

[nation address](#page-9-20) in the third byte.c

<span id="page-21-3"></span>**[SWS\_J1939Dcm\_00197]**

**[SWS\_J1939Dcm\_00196]** dMeta data items of type CAN\_ID\_32 contain the [prior](#page-10-17)[ity](#page-10-17) in the bits 2-4 of the first (most significant) byte, where bit 0 is the least significant

In general, diagnostics is only active and available when the ECU is set to to online by [J1939Nm](#page-9-44). The [J1939 Diagnostic Communication Manager](#page-9-7) provides an API that is used by the [BSW Mode Manager](#page-9-30) ([BswM](#page-9-31)) to notify the [J1939](#page-10-2) communication

**[SWS\_J1939Dcm\_00125]** dDuring initialization via [J1939Dcm\\_Init](#page-49-3), the [J1939 Di-](#page-9-7)

**[SWS\_J1939Dcm\_00126]** dA call to [J1939Dcm\\_SetState](#page-50-3) sets the [J1939 Diag-](#page-9-7)

**[SWS\_J1939Dcm\_00127]** dIn the offline state, the [J1939 Diagnostic Communi-](#page-9-7)

Note: The [J1939Rm](#page-9-29) does not forward any request message to [J1939Dcm](#page-9-10) when it

The execution of a [request](#page-10-15) can be limited depending on mode condition. This en-

**[SWS\_J1939Dcm\_00168]** dThe [J1939DcmModeRule](#page-108-1) shall evaluate all referenced [J1939DcmModeCondition](#page-110-1)s and/or nested [J1939DcmModeRule](#page-108-1)s either by a logical AND in case [J1939DcmLogicalOperator](#page-108-2) is set to [J1939DCM\\_AND](#page-108-3) or by a logical OR in case the [J1939DcmLogicalOperator](#page-108-2) is set to [J1939DCM\\_OR](#page-108-4). In case only a single [J1939DcmModeCondition](#page-110-1) or [J1939DcmModeRule](#page-108-1) is referenced, the

[J1939DcmLogicalOperator](#page-108-2) shall not be present and therefore not be used.c

**[SWS\_J1939Dcm\_CONSTR\_06201]** d[J1939DcmModeCondition](#page-110-1) shall have either a [J1939DcmBswModeRef](#page-111-0) or a [J1939DcmSwcModeRef](#page-111-1) or a

23 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[agnostic Communication Manager](#page-9-7) assumes the offline state.c

[nostic Communication Manager](#page-9-7) to online or offline state.c

[cation Manager](#page-9-7) shall not progress any periodic messages.c

<span id="page-22-1"></span>**7.5 Mode Dependent Request Execution**

ables the [J1939Dcm](#page-9-10) to formalize environmental checks.

[J1939DcmSwcSRDataElementRef](#page-112-1) as external reference.c

assumes J1939RM\_STATE\_OFFLINE.

bit of a byte.c

state.

<span id="page-22-0"></span>**7.4 Communication State Handling**

**[SWS\_J1939Dcm\_00169]** dThe [J1939DcmSwcModeRef](#page-111-1) and

**[SWS\_J1939Dcm\_00170]** dThe [J1939DcmSwcSRDataElementRef](#page-112-1) of [J1939DcmModeCondition](#page-110-1) shall be evaluated if the referenced data element

in case of [J1939DcmConditionType](#page-110-2) is set to [J1939DCM\\_EQUALS](#page-110-3),

• is unequal to the value represented by the

• is greater than the value represented by the

• is greater than or equal to the value represented by the [J1939DcmSwcSRDataElementValue](#page-112-2) in case of [J1939DcmConditionType](#page-110-2)

• is less than the value represented by the [J1939DcmSwcSRDataElementValue](#page-112-2) in case of [J1939DcmConditionType](#page-110-2) is set to [J1939DCM\\_LESS\\_THAN](#page-111-4),

[J1939DcmSwcSRDataElementValue](#page-112-2) in case of [J1939DcmConditionType](#page-110-2)

• is less than or equal to the value represented by the

**[SWS\_J1939Dcm\_CONSTR\_06202]** dThe values [J1939DCM\\_GREATER\\_THAN](#page-111-2), [J1939DCM\\_GREATER\\_OR\\_EQUAL](#page-111-3), [J1939DCM\\_LESS\\_OR\\_EQUAL](#page-111-5), and [J1939DCM\\_-](#page-111-4) [LESS\\_THAN](#page-111-4) shall not be used with a Mode reference ([J1939DcmBswModeRef](#page-111-0) or

Note: The current mode of the referenced ModeDeclarationGroupPrototypes could be read by either the API SchM\_Mode (in case of [J1939DcmBswModeRef](#page-111-0)) or by

**[SWS\_J1939Dcm\_00171]** dIn case multiple [J1939DcmModeCondition](#page-110-1)s are referenced within a [J1939DcmModeRule](#page-108-1), they shall be evaluated in order of the index

24 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

attributes of the EcucReferenceValues for [J1939DcmArgumentRef](#page-109-0).c

• is equal to the value represented by the [J1939DcmSwcSRDataElementValue](#page-112-2)

[J1939DcmSwcSRDataElementValue](#page-112-2) in case of [J1939DcmConditionType](#page-110-2)

[J1939DcmSwcSRDataElementValue](#page-112-2) in case of [J1939DcmConditionType](#page-110-2)

(by [J1939DcmDspExternalSRDataElementClass](#page-116-1))

is set to [J1939DCM\\_EQUALS\\_NOT](#page-110-4),

is set to [J1939DCM\\_GREATER\\_THAN](#page-111-2),

is set to [J1939DCM\\_GREATER\\_OR\\_EQUAL](#page-111-3),

is set to [J1939DCM\\_LESS\\_OR\\_EQUAL](#page-111-5).

the API Rte\_Mode (in case of [J1939DcmSwcModeRef](#page-111-1)).

[J1939DcmSwcModeRef](#page-111-1)).c

c

[J1939DCM\\_EQUALS\\_NOT](#page-110-4).c

[J1939DcmBswModeRef](#page-111-0) of [J1939DcmModeCondition](#page-110-1)s shall evaluate if the referenced Mode-Declaration is set in case of [J1939DcmConditionType](#page-110-2) is set to [J1939DCM\\_EQUALS](#page-110-3) or is not set in case of [J1939DcmConditionType](#page-110-2) is set to

**[SWS\_J1939Dcm\_00172]** dThe [J1939Dcm](#page-9-10) shall create for commonly used ModeDeclarationGroupPrototype of each [J1939DcmSwcModeRef](#page-111-1) of [J1939DcmModeCondition](#page-110-1)s a required mode switch port referencing this ModeDeclarationGroupPrototype. The name pattern of this port prototype shall be "J1939DcmModeUser\_<ModeDeclarationGroupPrototype>" in case the ModeDeclarationGroupPrototype short name is unique. Otherwise, the name pattern is implementation specific, except the required prefix "J1939DcmModeUser\_".c

Note: ModeDeclarationGroupPrototypes are not necessarily unique, wherefore the exception is required to avoid name clashes in the [J1939Dcm](#page-9-10) [Service SWC](#page-10-18).

Many [diagnostic messages](#page-9-8) report [DTC](#page-9-4) information from [Diagnostic Event](#page-9-27) [Manager](#page-9-27). Most of these messages are structured identically, wherefore the same

**[SWS\_J1939Dcm\_00133]** dThe [J1939Dcm](#page-9-10) shall ensure that access to the [DEM](#page-9-3) is

Note: This is implicitly achieved by locking the global buffer (see [\[SWS\\_J1939Dcm\\_00007\]](#page-20-2)) for all diagnostic messages apart from [DM01](#page-17-0), [DM03](#page-17-8), [DM11](#page-17-9), and [DM35](#page-18-0). Thus, the implementation must take care that [DM01](#page-17-0), [DM03](#page-17-8), [DM11](#page-17-9), and [DM35](#page-18-0) execution does not start while the global buffer is locked, and vice versa.

DTCStatusFilter DTCKind DTCOrigin

DTCS

DTCS

DEM\_DTC\_KIND\_ALL\_-

DEM\_DTC\_KIND\_ALL\_-

DEM\_DTC\_KIND\_- EMISSION\_REL\_DTCS

DEM\_DTC\_KIND\_- EMISSION\_REL\_DTCS

DEM\_DTC\_KIND\_- EMISSION\_REL\_DTCS

DEM\_DTC\_KIND\_- EMISSION\_REL\_DTCS DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

strictly serialized, i.e. that only one [DEM](#page-9-3) sequence is executed in parallel.c

<span id="page-24-2"></span>**[SWS\_J1939Dcm\_00236] Filter Criteria for Diagnostic Messages** d

DEM\_J1939DTC\_-

DEM\_J1939DTC\_- PREVIOUSLY\_ACTIVE

DEM\_J1939DTC\_- PENDING

DEM\_J1939DTC\_-

DEM\_J1939DTC\_- PREVIOUSLY\_ACTIVE

5

25 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

ACTIVE

ACTIVE

PERMANENT

Permanent DTCs DEM\_J1939DTC\_-

Diagnostic message Dem\_J1939DcmSetDTCFilter Parameters

<span id="page-24-0"></span>**7.6 J1939Dcm - DEM Interaction**

API sequences are used.

<span id="page-24-1"></span>**7.6.1 DTC Status**

Codes

DTCs

DTCs

Trouble Codes

Related Faults

Active Diagnostic Trouble

Previously Active Diagnostic

Emission Related Pending

Emissions Related Active

Previously Active Emission

[DM01](#page-17-0)

[DM02](#page-17-10)

[DM06](#page-17-11)

[DM12](#page-17-12)

[DM23](#page-18-6)

[DM28](#page-18-7)

4

**[SWS\_J1939Dcm\_00010]** dOn start of [DTC](#page-9-4) status sequence, the [J1939 Diagnos](#page-9-7)[tic Communication Manager](#page-9-7) shall call the Dem\_J1939DcmSetDTCFilter with the parameters DTCStatusFilter and DTCKind defined by the [DMx](#page-9-2) message that triggered the sequence, as well as the assigned ClientId of the requested [node](#page-53-6).c

**[SWS\_J1939Dcm\_00011]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_- J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK, the values in parameter LampStatus shall be encoded into the response mes-

The high byte is the Byte 1 in the response message. The low byte is the Byte 2 of the

Note: The bit-structure of parameter LampStatus is already structured according [SAE](#page-10-1) [J1939-73](#page-10-1) by [DEM](#page-9-3) module, wherefore no rearrangement is required by [J1939Dcm](#page-9-10).

**[SWS\_J1939Dcm\_00012]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_- J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_- NEGATIVE to send a [negative acknowledgement](#page-9-43) ([NACK](#page-9-26)) (considering

The [J1939 Diagnostic Communication Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredDTC, till the returned

**[SWS\_J1939Dcm\_00014]** dIf the returned value is E\_OK, the parameters J1939DTC and OccurenceCounter shall be copied to the response message defined by the

26 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The calls may be distributed over several calls of [J1939Dcm\\_MainFunction](#page-63-5).

CURRENTLY\_ACTIVE

DEM\_J1939DTC\_- PREVIOUSLY\_ACTIVE

DTCStatusFilter DTCKind DTCOrigin

DTCS

DTCS

DTCS

DEM\_DTC\_KIND\_ALL\_-

DEM\_DTC\_KIND\_ALL\_-

DEM\_DTC\_KIND\_ALL\_-

Diagnostic message Dem\_J1939DcmSetDTCFilter Parameters

ACTIVE

Immediate Fault Status DEM\_J1939DTC\_-

Active Service Only DTCs DEM\_J1939DTC\_-

sage layout according to [SAE J1939-73](#page-10-1).

Previously Active Service

Only DTCs

response message.c

[\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

value is DEM\_NO\_SUCH\_ELEMENT.

[DMx](#page-9-2) message that triggered the sequence.c

[DM35](#page-18-0)

[DM53](#page-18-1)

[DM54](#page-18-2)

c

Manager for SAE J1939 AUTOSAR CP R24-11

> DEM\_DTC\_ORIGIN\_- PRIMARY\_MEMORY

Origin definition from [J1939DcmServiceOnly](#page-100-0) [DTCsMemory](#page-100-0) [DestinationRef](#page-100-0)

Origin definition from [J1939DcmServiceOnly](#page-100-0) [DTCsMemory](#page-100-0) [DestinationRef](#page-100-0)

**[SWS\_J1939Dcm\_00015]** dThe [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextFilteredDTC, except the maximum sequence counter threshold per MainFunction is reached (see [J1939DcmMaxDTCsPerMainFunction](#page-91-0)) or the returned value is DEM\_PENDING. In this case, the execution is postponed to the next

**[SWS\_J1939Dcm\_00016]** dIf the returned value is DEM\_NO\_SUCH\_ELE-MENT, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call PduR\_- J1939DcmTransmit with the PduId of the requested message and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [request](#page-10-15) was 0xFF, or to 0xFF

Note: In case the same [DTC](#page-9-4) needs to be reported from different nodes, each node

**[SWS\_J1939Dcm\_00017]** dOn start of FreezeFrame sequence, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call the Dem\_- J1939DcmSetFreezeFrameFilter with the parameter FreezeFrameKind defined by the [DMx](#page-9-2) message that triggered the sequence, as well as the assigned

**[SWS\_J1939Dcm\_00018]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_- J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_- NEGATIVE to send a [negative acknowledgement](#page-9-43) ([NACK](#page-9-26)) (considering

<span id="page-26-1"></span>**7.6.2.1 FreezeFrameKind equals DEM\_J1939DCM\_FREEZEFRAME or**

**[SWS\_J1939Dcm\_00201]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_- J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK and the FreezeFrameKind is set to DEM\_J1939DCM\_FREEZEFRAME or

27 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME**

This FreezeFrameKind is used by [DM04](#page-17-13) and [DM25](#page-18-8).

[J1939Dcm\\_MainFunction](#page-63-5) call.c

would require its own EventId.

ClientId of the requested [node](#page-53-6).c

[\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

<span id="page-26-0"></span>**7.6.2 FreezeFrame**

(broadcast) for spontaneous [DM01](#page-17-0) messages.c

DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME, the [J1939 Diagnostic Communi](#page-9-7)[cation Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextFreezeFrame, till the returned value is DEM\_NO\_SUCH\_ELE-

**[SWS\_J1939Dcm\_00020]** dIf the returned value is E\_OK and the FreezeFrameKind is set to DEM\_J1939DCM\_FREEZEFRAME or DEM\_J1939DCM\_EXPANDED\_FREEZE-FRAME, the parameters BufSize, DestBuffer, J1939DTC and Occurence-Counter shall be encoded into the response message layout according to [SAE](#page-10-1)

**[SWS\_J1939Dcm\_00021]** dThe [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextFreezeFrame, except the maximum sequence counter threshold per MainFunction is reached (see [J1939DcmMaxFreezeFramesPerMainFunction](#page-91-1))

**[SWS\_J1939Dcm\_00022]** dIf the returned value is DEM\_NO\_SUCH\_ELEMENT and the FreezeFrameKind is set to DEM\_J1939DCM\_FREEZEFRAME or DEM\_J1939DCM\_- EXPANDED\_FREEZEFRAME the [J1939 Diagnostic Communication Manager](#page-9-7) shall trigger PduR\_J1939DcmTransmit with the PduId of the requested message and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [request](#page-10-15) was 0xFF.c

<span id="page-27-0"></span>**7.6.2.2 FreezeFrameKind equals DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_**

**[SWS\_J1939Dcm\_00202]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK and the FreezeFrameKind is set to DEM\_J1939DCM\_SPNS\_- IN\_EXPANDED\_FREEZEFRAME, the [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextSPNInFreezeFrame, till the returned value is DEM\_NO\_-

28 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The calls may spread over several calls of [J1939Dcm\\_MainFunction](#page-63-5).c

The calls may spread over several calls of [J1939Dcm\\_MainFunction](#page-63-5).c

MENT.

[J1939-73](#page-10-1).c

or the returned value is DEM\_PENDING.c

**FREEZEFRAME**

SUCH\_ELEMENT.

This FreezeFrameKind is used by [DM24](#page-18-9).

<span id="page-28-1"></span>**[SWS\_J1939Dcm\_00094]** dIf the returned value is E\_OK and the FreezeFrameKind is set to DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME, the parameter "SPN-Supported" and "SPNDataLength" shall be encoded into the response message layout according to [SAE J1939-73](#page-10-1) and the bit 1 "Supported in Expanded Freeze Frame" in

**[SWS\_J1939Dcm\_00095]** dIn addition to [\[SWS\\_J1939Dcm\\_00094\]](#page-28-1) the bit 2 "Supported in Data Stream" in "SPN support type" shall be set to 0 in case the [SPN](#page-10-0) is also contained in the list of configuration parameters [J1939DcmSPNsInDataStream](#page-99-0).c

**[SWS\_J1939Dcm\_00096]** dIf the returned value is DEM\_NO\_SUCH\_ELEMENT and the FreezeFrameKind is set to DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME the [J1939 Diagnostic Communication Manager](#page-9-7) shall add to the response message all [SPNs](#page-10-0) which are only supported in [J1939DcmSPNsInDataStream](#page-99-0) and

The bit 2 "Supported in Data Stream" in "SPN support type" shall be set to 0 and the

Afterwards PduR\_J1939DcmTransmit shall be triggered with the PduId of the requested message and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the

**[SWS\_J1939Dcm\_00165]** dIf the returned value is DEM\_BUFFER\_TOO\_SMALL, the [J1939Dcm](#page-9-10) shall report this error to the [Default Error Tracer](#page-9-34) with the error code [J1939DCM\\_E\\_BUFFER\\_TOO\\_SMALL](#page-46-6), and shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_NEGATIVE to send a [negative acknowledge-](#page-9-43)

**[SWS\_J1939Dcm\_00023]** dOn start of Ratio sequence, the [J1939 Diagnostic](#page-9-7) [Communication Manager](#page-9-7) shall call the Dem\_J1939DcmSetRatioFilter with the

**[SWS\_J1939Dcm\_00024]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_- J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK, the values in parameter IgnitionCycleCounter and OBDMonitoringConditionsEncountered shall be encoded into the response message layout according

29 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

not in the ExpandedFreezeFrame (returned by [\[SWS\\_J1939Dcm\\_00094\]](#page-28-1)).

"SPN support type" shall be set to 0.c

"SPN Data Length" shall be set to 0x00.

[ment](#page-9-43) ([NACK](#page-9-26)) (considering [\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

assigned ClientId of the requested [node](#page-53-6).c

[request](#page-10-15) was 0xFF.c

<span id="page-28-0"></span>**7.6.3 Ratio**

to [SAE J1939-73](#page-10-1).c

**[SWS\_J1939Dcm\_00025]** dIn case the Dem\_J1939DcmSetRatioFilter, Dem\_- J1939DcmSetDTCFilter, or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_- NEGATIVE to send a [negative acknowledgement](#page-9-43) ([NACK](#page-9-26)) (considering

**[SWS\_J1939Dcm\_00203]** dThe [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextFilteredRatio, till the returned value is DEM\_NO\_SUCH\_-

<span id="page-29-1"></span>**[SWS\_J1939Dcm\_00027]** dIf the returned value is E\_OK, the parameters SPN, Numerator, and Denominator shall be copied to the response message defined by the

**[SWS\_J1939Dcm\_00028]** dThe [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextFilteredRatio, except the maximum sequence counter threshold per MainFunction is reached (see [J1939DcmMaxRatiosPerMainFunction](#page-92-1)) or

**[SWS\_J1939Dcm\_00029]** dIf the returned value is DEM\_NO\_SUCH\_ELE-MENT, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call PduR\_- J1939DcmTransmit with the PduId of the requested message and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the

[J1939](#page-10-2) has the concept of "Service only DTCs". These [DTCs](#page-9-4) are considered to be stored in any of the user defined fault memories of the [DEM](#page-9-3) (Dem\_DTCOriginType with DEM\_DTC\_ORIGIN\_USERDEFINED\_MEMORY\_<Name>). All other [DTCs](#page-9-4) are considered to be stored in the primary fault memory (Dem\_DTCOriginType with DEM\_-

30 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [request](#page-10-15) was 0xFF.c

The calls may spread over several calls of [J1939Dcm\\_MainFunction](#page-63-5).c

[\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

[DMx](#page-9-2) message that triggered the sequence.c

the returned value is DEM\_PENDING.c

<span id="page-29-0"></span>**7.6.4 Service Only DTCs**

DTC\_ORIGIN\_PRIMARY\_MEMORY).

ELEMENT.

<span id="page-30-3"></span>**[SWS\_J1939Dcm\_00177]**

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

[ServiceOnlyDTCsMemoryDestinationRef.](#page-100-0)c

[J1939Dcm](#page-9-10)/[DEM](#page-9-3) interaction in the [J1939Dcm](#page-9-10):

the current [J1939DcmDemClientRef](#page-99-1).c

summarized [lamp status](#page-9-9) of this ECU.

columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

[\[SWS\\_J1939Dcm\\_00114\]](#page-31-0).c

<span id="page-30-1"></span>**7.7.1 Active Diagnostic Trouble Codes (DM01)**

<span id="page-30-0"></span>**7.7 Diagnostic Messages**

dWhile processing [DM53](#page-18-1), [DM54](#page-18-2), or [DM55](#page-18-3), the [J1939Dcm](#page-9-10) shall call the [DEM](#page-9-3) APIs Dem\_- J1939DcmClearDTC and Dem\_J1939DcmSetDTCFilter with the Dem\_DTCOriginType corresponding to the DemUserDefinedMemory referenced by [J1939Dcm](#page-100-0)

**[SWS\_J1939Dcm\_CONSTR\_06203]** dThe [J1939DcmServiceOnlyDTCsMemoryDes](#page-100-0)[tinationRef](#page-100-0) shall reference an event memory assigned to the DemEventMemorySet of

The [DM01](#page-17-0) is used to broadcast periodically and on change the active [DTCs](#page-9-4) and the

**[SWS\_J1939Dcm\_00030]** dOn reception of [request](#page-10-15) for [DM01](#page-17-0) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)), the [J1939 Diag](#page-9-7)[nostic Communication Manager](#page-9-7) shall lock the dedicated [DM01](#page-17-0) buffer (see [\[SWS\\_J1939Dcm\\_00114\]](#page-31-0)) and use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corresponding table

<span id="page-30-4"></span>**[SWS\_J1939Dcm\_00031]** dThe [J1939 Diagnostic Communication Manager](#page-9-7) shall lock the dedicated [DM01](#page-17-0) buffer (see [\[SWS\\_J1939Dcm\\_00114\]](#page-31-0)), collect all active [DTCs](#page-9-4) and the [lamp status](#page-9-9) in this buffer according to [SAE J1939-](#page-10-1) [-73](#page-10-1), and transmit the [DM01](#page-17-0) message with a period of 1s as defined by [\[SWS\\_J1939Dcm\\_00032\]](#page-31-1), [\[SWS\\_J1939Dcm\\_00033\]](#page-31-2), [\[SWS\\_J1939Dcm\\_00034\]](#page-31-3), and

31 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

<span id="page-30-2"></span>**7.7.1.1 Periodic Collection and Transmission of the DM01 Message**

<span id="page-31-0"></span>**[SWS\_J1939Dcm\_00114]** dThe [J1939Dcm](#page-9-10) shall provide a buffer in size of [J1939DcmDM01BufferSize](#page-88-2) for the parallel [DM01](#page-17-0) processing to support

<span id="page-31-1"></span>**[SWS\_J1939Dcm\_00032]** dWhen [DEM](#page-9-3) calls [J1939Dcm\\_DemTriggerOnDTCStatus](#page-63-0), the [DM01](#page-17-0) message shall be transmitted (additionally to the regular periodic transmission) for the corresponding [J1939DcmNmNodeRef](#page-99-2) of the reported [ClientId](#page-63-6) for all configured channels, except [J1939Dcm\\_DemTriggerOnDTCStatus](#page-63-0) for the same [DTC](#page-9-4) is triggered more than once per second. The separate [DM01](#page-17-0) buffer (see

<span id="page-31-2"></span>**[SWS\_J1939Dcm\_00033]** dThe [DM01](#page-17-0) shall use for all configured [DM01](#page-17-0) messages ([J1939DcmDmxSupport](#page-101-2) == [J1939DCM\\_DM01\\_SUPPORT](#page-101-3)) on all nodes [\(](#page-95-1) [J1939DcmNode](#page-95-1)) and on all channels [\(J1939DcmDiagnosticMessageSupportChan](#page-104-1)[nelRef\)](#page-104-1) the common "DTC status" sequence with the parameters DTCStatus-Filter and DTCKind set according to the corresponding table columns in

Note: The periodic [DM01](#page-17-0) messages is broadcast on all configured networks for all

Example: Node\_A will transmit periodically DTC\_A and DTC\_B on channel\_1 and

The requested [DM01](#page-17-0) message is only transmitted on the requested [channel](#page-53-7) for the

<span id="page-31-3"></span>**[SWS\_J1939Dcm\_00034]** dThe return values J1939DTC and OccurenceCounter

To enable the ECU to use [BAM](#page-9-46) for anything else than cyclic [DM01](#page-17-0) transmission, the maximum number of [DTCs](#page-9-4) shall be restricted. 20 [DTCs](#page-9-4) require about 2/3 of the avail-

**[SWS\_J1939Dcm\_00116]** dAfter transmission of configured [DTCs](#page-9-4) in parameter

Note: The transmit request to [PduR](#page-10-13) is covered by the common "DTC status" sequence

32 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

channel\_2, but node\_B will only transmit DTC\_C on channel\_2.

shall be encoded into the [DM01](#page-17-0) layout according to [SAE J1939-73](#page-10-1).c

[J1939DcmDM01MaxDTCs](#page-89-0) the transmission shall be stopped.c

[\[SWS\\_J1939Dcm\\_00031\]](#page-30-4).c

[\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

configured nodes.

requested [node](#page-53-6).

able bandwidth of [BAM](#page-9-46).

described in [Section](#page-24-1) [7.6.1.](#page-24-1)

[\[SWS\\_J1939Dcm\\_00114\]](#page-31-0)) shall be used.c

Note: The exception prevents a too high busload.

<span id="page-32-0"></span>**7.7.2 Previously Active Diagnostic Trouble Codes (DM02)**

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

shall be encoded into the [DM02](#page-17-10) layout according to [SAE J1939-73](#page-10-1).c

<span id="page-32-1"></span>**7.7.3 Diagnostic Data Clear/Reset for Previously Active DTCs (DM03)**

TypeFilter set to DEM\_J1939DTC\_CLEAR\_PREVIOUSLY\_ACTIVE.c

**[SWS\_J1939Dcm\_00035]** dOn reception of [request](#page-10-15) for [DM02](#page-17-10) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corresponding table

**[SWS\_J1939Dcm\_00036]** dThe return values J1939DTC and OccurenceCounter

**[SWS\_J1939Dcm\_00037]** dOn reception of [request](#page-10-15) for [DM03](#page-17-8) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall trigger Dem\_J1939DcmClearDTC with parameter DTC-

**[SWS\_J1939Dcm\_00038]** dIf the return value of the function Dem\_- J1939DcmClearDTC is DEM\_PENDING, the [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCType-Filter set to DEM\_J1939DTC\_CLEAR\_PREVIOUSLY\_ACTIVE) in the next call of

**[SWS\_J1939Dcm\_00039]** dIf the return value of the function Dem\_- J1939DcmClearDTC is E\_OK, the [J1939 Diagnostic Communication Man](#page-9-7)[ager](#page-9-7) shall send a [positive acknowledgement](#page-9-47) ([ACK](#page-9-1)) by J1939Rm\_SendAck with

**[SWS\_J1939Dcm\_00040]** dIf return value Std\_ReturnType is other than E\_OK or DEM\_PENDING, the [J1939 Diagnostic Communication Manager](#page-9-7) shall send a [negative acknowledgement](#page-9-43) ([NACK](#page-9-26)) by J1939Rm\_SendAck with parameter ack-

33 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The [DM02](#page-17-10) message reports previously active [DTCs](#page-9-4).

The [DM03](#page-17-8) message clears previously active [DTCs](#page-9-4).

parameter ackCode set to J1939RM\_ACK\_POSITIVE.c

Code set to J1939RM\_ACK\_NEGATIVE.c

[J1939Dcm\\_MainFunction](#page-63-5).c

columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

Note: In case the [destination address](#page-9-20) of the [request](#page-10-15) was broadcast (0xFF), no [acknowledgement](#page-9-11) shall be send according to [SAE J1939-73](#page-10-1) (refer

**[SWS\_J1939Dcm\_00041]** dOn reception of [request](#page-10-15) for [DM04](#page-17-13) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "FreezeFrame" sequence with the pa-

**[SWS\_J1939Dcm\_00042]** dOn reception of [request](#page-10-15) for [DM05](#page-17-14) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall call Dem\_J1939DcmReadDiagnosticReadiness1 with the assigned ClientId of the requested [node](#page-53-6) latest on next [J1939Dcm\\_Main-](#page-63-5)

**[SWS\_J1939Dcm\_00043]** dIf the return value of Dem\_- J1939DcmReadDiagnosticReadiness1 is E\_OK, the return parameter DataValue

Afterwards PduR\_J1939DcmTransmit with the PduId of the requested message shall be called with the [destination address](#page-9-20) (via [MetaData](#page-9-45)) set according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [re-](#page-10-15)

**[SWS\_J1939Dcm\_00045]** dIf the return value of Dem\_- J1939DcmReadDiagnosticReadiness1 is unequal E\_OK, the [J1939 Diag](#page-9-7)[nostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_NEGATIVE to send a [negative acknowledgement](#page-9-43)

34 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

rameter FreezeFrameKind set to DEM\_J1939DCM\_FREEZEFRAME.c

The common "FreezeFrame" sequence is described in [Section](#page-26-0) [7.6.2.](#page-26-0)

shall be encoded into the [DM05](#page-17-14) layout according to [SAE J1939-73](#page-10-1).

[\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).

<span id="page-33-0"></span>**7.7.4 Freeze Frame Parameters (DM04)**

<span id="page-33-1"></span>**7.7.5 Diagnostic Readiness 1 (DM05)**

[Function](#page-63-5).c

[quest](#page-10-15) was 0xFF.c

The [DM05](#page-17-14) message reports the diagnostic readiness.

([NACK](#page-9-26)) (considering [\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

The [DM04](#page-17-13) message reports the stored FreezeFrame(s).

<span id="page-34-0"></span>**7.7.6 Emission Related Pending DTCs (DM06)**

columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

<span id="page-34-2"></span>**[SWS\_J1939Dcm\_00048]**

J1939DTC\_CLEAR\_ACTIVE.c

<span id="page-34-3"></span>**[SWS\_J1939Dcm\_00049]**

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

call of [J1939Dcm\\_MainFunction](#page-63-5).c

parameter ackCode set to J1939RM\_ACK\_POSITIVE.c

The [DM06](#page-17-11) message reports OBD-relevant pending [DTCs](#page-9-4).

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

shall be encoded into the [DM06](#page-17-11) layout according to [SAE J1939-73](#page-10-1).c

<span id="page-34-1"></span>**7.7.7 Diagnostic Data Clear/Reset for Active DTCs (DM11)**

active [DTCs](#page-9-4) (further affected diagnostic data refer [SAE J1939-73](#page-10-1)).

**[SWS\_J1939Dcm\_00046]** dOn reception of [request](#page-10-15) for [DM06](#page-17-11) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corresponding table

**[SWS\_J1939Dcm\_00047]** dThe return values J1939DTC and OccurenceCounter

The [DM11](#page-17-9) message should at least clear all applicable diagnostic data pertaining to

dOn reception of [request](#page-10-15) for [DM11](#page-17-9) (call of [J1939Dcm\\_RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Communication Manager](#page-9-7) shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to DEM\_-

dIf return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the [J1939](#page-9-7) [Diagnostic Communication Manager](#page-9-7) shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter set to DEM\_J1939DTC\_CLEAR\_ACTIVE) in the next

**[SWS\_J1939Dcm\_00050]** dIf the return value of the function Dem\_- J1939DcmClearDTC is E\_OK, the [J1939 Diagnostic Communication Man](#page-9-7)[ager](#page-9-7) shall send a [positive acknowledgement](#page-9-47) ([ACK](#page-9-1)) by J1939Rm\_SendAck with

35 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00051]** dIf return value of the function Dem\_J1939DcmClearDTC is other than E\_OK, the [J1939 Diagnostic Communication Manager](#page-9-7) shall send a [negative acknowledgement](#page-9-43) ([NACK](#page-9-26)) by J1939Rm\_SendAck with parameter

Note: In case the [destination address](#page-9-20) of the [request](#page-10-15) was broadcast (0xFF), no [acknowledgement](#page-9-11) shall be sent according to [SAE J1939-73](#page-10-1) (refer

**[SWS\_J1939Dcm\_00052]** dOn reception of request for [DM12](#page-17-12) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corresponding table

**[SWS\_J1939Dcm\_00053]** dThe return values J1939DTC and OccurenceCounter

The [DM13](#page-17-6) message stops and starts the broadcast of messages to certain networks.

36 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

ackCode set to J1939RM\_ACK\_NEGATIVE.c

<span id="page-35-0"></span>**7.7.8 Emissions Related Active DTCs (DM12)**

columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

<span id="page-35-1"></span>**7.7.9 Stop Start Broadcast (DM13)**

The following networks are available:

• J1939 Network #1, Primary vehicle network

• Other, Manufacture Specified Port

• J1587

• J1922

• ISO 9141

• J1850

• J1939 Network #2

• SAE J1939 Network #3

The [DM12](#page-17-12) message reports OBD-relevant active [DTCs](#page-9-4).

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

shall be encoded into the [DM12](#page-17-12) layout according to [SAE J1939-73](#page-10-1).c

[\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).

**[SWS\_J1939Dcm\_00129]** dThe [J1939Dcm](#page-9-10) shall maintain the broadcast status information of the [DM13](#page-17-6) command message. The initial value of the broadcast status infor-

<span id="page-36-4"></span>**[SWS\_J1939Dcm\_00054]** dOn reception of [DM13](#page-17-6) command message via call of [J1939Dcm\\_RxIndication](#page-55-1) with parameter [RxPduId](#page-55-2) set to the configured [J1939DcmRxPduId](#page-105-1) and the hold signal set to [not available](#page-10-19), the [J1939 Diag](#page-9-7)[nostic Communication Manager](#page-9-7) shall start timeout supervision and call BswM\_- J1939DcmBroadcastStatus with the updated broadcast status information; see also [\[SWS\\_J1939Dcm\\_00055\]](#page-36-0), [\[SWS\\_J1939Dcm\\_00056\]](#page-36-1), [\[SWS\\_J1939Dcm\\_00057\]](#page-36-2),

<span id="page-36-0"></span>**[SWS\_J1939Dcm\_00055]** dFor network "Current Data Link", the corresponding ComM-ChannelId of received [DM13](#page-17-6) command message determines the network bit reported

**[SWS\_J1939Dcm\_00092]** dFor other bus types in the [DM13](#page-17-6) command message, if there is an adequate [J1939DcmBusType](#page-94-0) the corresponding referenced ComMChannelId of [J1939DcmComMChannelRef](#page-95-2) shall represent the network bit in the Net-

<span id="page-36-1"></span>**[SWS\_J1939Dcm\_00056]** dA "Stop Broadcast" shall result in a 0 in the bit associated

<span id="page-36-2"></span>**[SWS\_J1939Dcm\_00057]** dA "Start Broadcast" shall result in a 1 in the bit associated

<span id="page-36-3"></span>**[SWS\_J1939Dcm\_00058]** dA "Don't Care/take no action (leave as is)" in the bit associated with the network in the broadcast status information shall not update the

**[SWS\_J1939Dcm\_00134]** dOn reception of [DM13](#page-17-6) command message via call of [J1939Dcm\\_RxIndication](#page-55-1) with parameter [RxPduId](#page-55-2) set to the configured [J1939DcmRxPduId](#page-105-1) and the hold signal set to "all devices" or to "devices whose broadcast state has been modified", the [J1939 Diagnostic Communication Manager](#page-9-7)

37 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

workMask reported to [BswM](#page-9-31). Otherwise the request is ignored.c

with the network in the broadcast status information provided to [BswM](#page-9-31).c

with the network in the broadcast status information provided to [BswM](#page-9-31).c

[J1939Dcm](#page-9-10) internal broadcast status information.c

shall restart timeout supervision.c

mation is the normal broadcasting mode for all networks.c

• Proprietary Network #1

• Proprietary Network #2

• J1939 Network #4

See also [J1939DcmBusType](#page-94-0).

and [\[SWS\\_J1939Dcm\\_00058\]](#page-36-3).c

to [BswM](#page-9-31).c

Note: Timeout supervision is only started when the node has been addressed as described by [\[SWS\\_J1939Dcm\\_00054\]](#page-36-4). When the node was not addressed by a [DM13](#page-17-6) message without hold signal, it will therefore not be affected by the hold signal "devices

**[SWS\_J1939Dcm\_00135]** dWhen timeout occurs after 6 seconds without another [DM13](#page-17-6) message, all buses shall be set back to broadcast mode by calling BswM\_- J1939DcmBroadcastStatus with a broadcast status information where all buses

Note: It's up to the application to use the broadcast state reported to [BswM](#page-9-31) in order to avoid setting diagnostic trouble codes because some signals where not received in

**[SWS\_J1939Dcm\_00059]** dOn reception of [request](#page-10-15) for [DM19](#page-17-1) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic](#page-9-7) [Communication Manager](#page-9-7) shall trigger the operation [GetCalibrationVerifica](#page-72-3)[tionNumber](#page-72-3) of port prototype [J1939Dcm\\_CalibrationInformation](#page-74-2) to collect the

**[SWS\_J1939Dcm\_00060]** dIf the returned value is [E\\_NOT\\_READY](#page-72-4), the [J1939](#page-9-7) [Diagnostic Communication Manager](#page-9-7) shall send the [acknowledgement](#page-9-11) by J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_CANNOT\_RE-

**[SWS\_J1939Dcm\_00210]** dIf the returned value is [E\\_NOT\\_OK](#page-72-5), the [J1939 Diagnos](#page-9-7)[tic Communication Manager](#page-9-7) shall ignore the return parameters and report "CalibrationVerificationNumber" with zeros (0x00) and "CalibrationID" with high values (i.e.

Afterwards, PduR\_J1939DcmTransmit with the PduId of the requested message shall be triggered and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the

Note: Some regulations require that the last computed value be stored and reported while a current cycle calculation is underway. For this case, the application needs to

38 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

whose broadcast state has been modified".

<span id="page-37-0"></span>**7.7.10 Calibration Information (DM19)**

SPOND (considering [\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

0xFF) according to [SAE J1939-73](#page-10-1).

store the last calculated CVN(s).

[request](#page-10-15) was 0xFF.c

The [DM19](#page-17-1) message reports the Calibration Verification Number.

are set to 1.c

time.

CVN.c

**[SWS\_J1939Dcm\_00061]** dIf the returned value is [E\\_NEXT](#page-72-6), the [J1939 Diagnos](#page-9-7)[tic Communication Manager](#page-9-7) shall encode the return parameter "CalibrationVerificationNumber" and "CalibrationID" into the DM19 layout according to [SAE J1939-73](#page-10-1). Afterwards the operation [GetCalibrationVerificationNumber](#page-72-3) of port prototype [J1939Dcm\\_CalibrationInformation](#page-74-2) shall be re-triggered to collect the next part

**[SWS\_J1939Dcm\_00062]** dIf the returned value is [E\\_OK](#page-72-7), the [J1939 Diagnostic](#page-9-7) [Communication Manager](#page-9-7) shall encode the return parameter [CalibrationVer](#page-72-8)[ificationNumber](#page-72-8) and [CalibrationID](#page-72-9) into the [DM19](#page-17-1) layout according to [SAE](#page-10-1)

Afterwards, PduR\_J1939DcmTransmit with the PduId of the requested message shall be triggered and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the

The [DM20](#page-17-15) message reports the In-Use-Monitor Performance Ratio (IUMPR).

[munication Manager](#page-9-7) shall use the common "Ratio" sequence.c

The common "Ratio" sequence is described in [Section](#page-28-0) [7.6.3.](#page-28-0)

The [DM21](#page-17-16) message reports the diagnostic readiness.

**[SWS\_J1939Dcm\_00063]** dOn reception of request for [DM20](#page-17-15) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com-](#page-9-7)

**[SWS\_J1939Dcm\_00064]** dOn reception of [request](#page-10-15) for [DM21](#page-17-16) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmReadDiagnosticReadiness2 with the assigned ClientId of the requested [node](#page-53-6) latest on next [J1939Dcm\\_MainFunction](#page-63-5)

**[SWS\_J1939Dcm\_00065]** dIf the return value of Dem\_- J1939DcmReadDiagnosticReadiness2 is E\_OK, the return parameter DataValue

39 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

shall be encoded into the [DM21](#page-17-16) layout according to [SAE J1939-73](#page-10-1).

of the CVN.c

[J1939-73](#page-10-1).

cycle.c

[request](#page-10-15) was 0xFF.c

<span id="page-38-0"></span>**7.7.11 Monitor Performance Ratio (DM20)**

<span id="page-38-1"></span>**7.7.12 Diagnostic Readiness 2 (DM21)**

Afterwards PduR\_J1939DcmTransmit with the PduId of [DM21](#page-17-16) shall be triggered and the [destination address](#page-9-20) shall be set (via [MetaData](#page-9-45)) to the [source address](#page-10-16) of

**[SWS\_J1939Dcm\_00067]** dIf the return value of Dem\_- J1939DcmReadDiagnosticReadiness2 is unequal E\_OK, the [J1939 Diag](#page-9-7)[nostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_NEGATIVE to send a [negative acknowledgement](#page-9-43)

**[SWS\_J1939Dcm\_00068]** dOn reception of [request](#page-10-15) for [DM23](#page-18-6) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corresponding table

**[SWS\_J1939Dcm\_00069]** dThe return values J1939DTC and OccurenceCounter

**[SWS\_J1939Dcm\_00118]** dOn reception of [request](#page-10-15) for [DM24](#page-18-9) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "FreezeFrame" sequence with the parameter FreezeFrameKind set to DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZE-

40 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [request](#page-10-15) was 0xFF.c

([NACK](#page-9-26)) (considering [\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

<span id="page-39-1"></span>**7.7.14 SPN Support (DM24)**

FRAME.c

<span id="page-39-0"></span>**7.7.13 Previously Active Emission Related Faults (DM23)**

The [DM23](#page-18-6) message reports OBD-relevant previously-active [DTCs](#page-9-4).

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

shall be encoded into the [DM23](#page-18-6) layout according to [SAE J1939-73](#page-10-1).c

The [DM24](#page-18-9) message reports supported [SPNs](#page-10-0) of [DM25](#page-18-8) and DataStream.

The common "FreezeFrame" sequence is described in [Section](#page-26-0) [7.6.2.](#page-26-0)

<span id="page-40-0"></span>**7.7.15 Expanded Freeze Frame (DM25)**

<span id="page-40-1"></span>**7.7.16 Diagnostic Readiness 3 (DM26)**

[Function](#page-63-5) cycle.c

The [DM26](#page-18-10) message reports the diagnostic readiness.

([NACK](#page-9-26)) (considering [\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).c

The [DM28](#page-18-7) message reports OBD-relevant permanent [DTCs](#page-9-4).

<span id="page-40-2"></span>**7.7.17 Permanent DTCs (DM28)**

The [DM25](#page-18-8) reports the data of the expanded Freeze Frame

The common "FreezeFrame" sequence is described in [Section](#page-26-0) [7.6.2.](#page-26-0)

shall be encoded into the [DM26](#page-18-10) layout according to [SAE J1939-73](#page-10-1).

**[SWS\_J1939Dcm\_00117]** dOn reception of [request](#page-10-15) for [DM25](#page-18-8) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "FreezeFrame" sequence with the parameter FreezeFrameKind set to DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME.c

**[SWS\_J1939Dcm\_00070]** dOn reception of [request](#page-10-15) for [DM26](#page-18-10) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall call Dem\_J1939DcmReadDiagnosticReadiness3 with the assigned ClientId of the requested [node](#page-53-6) latest on next [J1939Dcm\\_Main-](#page-63-5)

**[SWS\_J1939Dcm\_00071]** dIf the return value of Dem\_- J1939DcmReadDiagnosticReadiness3 is E\_OK, the return parameter DataValue

Afterwards PduR\_J1939DcmTransmit with the PduId of [DM26](#page-18-10) shall be triggered and the [destination address](#page-9-20) (via [MetaData](#page-9-45)) set according to the [source address](#page-10-16) of the [request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [request](#page-10-15) was 0xFF.c

**[SWS\_J1939Dcm\_00073]** dIf the return value of Dem\_- J1939DcmReadDiagnosticReadiness3 is unequal E\_OK, the [J1939 Diag](#page-9-7)[nostic Communication Manager](#page-9-7) shall call J1939Rm\_SendAck with parameter ackCode set to J1939RM\_ACK\_NEGATIVE to send a [negative acknowledgement](#page-9-43)

41 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00074]** dOn reception of [request](#page-10-15) for [DM28](#page-18-7) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corresponding table

**[SWS\_J1939Dcm\_00075]** dThe return values J1939DTC and OccurenceCounter

**[SWS\_J1939Dcm\_00076]** dOn reception of [request](#page-10-15) for [DM29](#page-18-11) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall call for each byte in the response message the Dem\_- J1939DcmSetDTCFilter with the parameters DTCStatusFilter and DTCKind as

DTCStatusFilter DTCKind

PREVIOUSLY\_ACTIVE

PERMANENT

EMISSION\_REL\_DTCS

EMISSION\_REL\_DTCS

DEM\_DTC\_KIND\_- EMISSION\_REL\_DTCS

DEM\_DTC\_KIND\_- EMISSION\_REL\_DTCS

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

shall be encoded into the [DM28](#page-18-7) layout according to [SAE J1939-73](#page-10-1).c

The [DM29](#page-18-11) message reports the count of [DTCs](#page-9-4) in each category.

<span id="page-41-1"></span>**[SWS\_J1939Dcm\_00237] Response Message Structure of DM29** d

Byte 4 Previously MIL-On DTCs DEM\_J1939DTC\_-

Byte 5 Permanent DTCs DEM\_J1939DTC\_-

Byte Position Counting Dem\_J1939DcmSetDTCFilter Parameters

Byte 1 Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_-

Byte 3 MIL-On DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_-

Byte 2 All Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_ALL\_DTCS

42 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

<span id="page-41-0"></span>**7.7.18 Regulated DTC Counts (DM29)**

defined in [\[SWS\\_J1939Dcm\\_00237\]](#page-41-1).c

Byte 6 0xFF Byte 7 0xFF Byte 8 0xFF

c

**[SWS\_J1939Dcm\_00077]** dAfter each call of Dem\_J1939DcmSetDTCFilter, the [J1939 Diagnostic Communication Manager](#page-9-7) shall call Dem\_- J1939DcmGetNumberOfFilteredDTC to get the current count of matching

**[SWS\_J1939Dcm\_00078]** dIf the returned value is E\_OK, the [J1939 Diagnostic](#page-9-7) [Communication Manager](#page-9-7) shall copy the value returned in parameter NumberOf-

**[SWS\_J1939Dcm\_00079]** dIf the returned value is DEM\_PENDING, the [J1939 Diagnostic Communication Manager](#page-9-7) shall re-trigger Dem\_- J1939DcmGetNumberOfFilteredDTC in the next call of [J1939Dcm\\_Main-](#page-63-5)

**[SWS\_J1939Dcm\_00080]** dOn reception of [request](#page-10-15) for [DM31](#page-18-12) (call of [J1939Dcm\\_RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Communication Manager](#page-9-7) shall call the function Dem\_-

**[SWS\_J1939Dcm\_00120]** dThe [J1939 Diagnostic Communication](#page-9-7) [Manager](#page-9-7) shall continue the sequence by subsequent calling the Dem\_- J1939DcmGetNextDTCwithLampStatus, except the maximum sequence counter threshold per MainFunction is reached (see [J1939DcmMaxDTCsPerMainFunction](#page-91-0)) or the returned value is DEM\_PENDING. In this case, the execution is postponed to the

**[SWS\_J1939Dcm\_00081]** dThe return values J1939DTC, OccurenceCounter and LampStatus of each function call Dem\_J1939DcmGetNextDTCwithLampStatus shall be subsequently encoded into the [DM31](#page-18-12) layout according to [SAE J1939-73](#page-10-1).c

**[SWS\_J1939Dcm\_00121]** dIf the returned value is DEM\_NO\_SUCH\_ELE-MENT the [J1939 Diagnostic Communication Manager](#page-9-7) shall call PduR\_- J1939DcmTransmit with the PduId of the requested message and set the [destination address](#page-9-20) (via [MetaData](#page-9-45)) according to the [source address](#page-10-16) of the

43 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[request](#page-10-15), or to 0xFF when the [destination](#page-9-20) of the [request](#page-10-15) was 0xFF.c

J1939DcmFirstDTCwithLampStatus to start the data streaming.c

FilteredDTC to the corresponding byte in the response message of [DM29](#page-18-11).c

[DTCs](#page-9-4).c

[Function](#page-63-5).

The unused bytes 6 to 8 shall be set to 0xFF.c

<span id="page-42-0"></span>**7.7.19 DTC to Lamp Association (DM31)**

next [J1939Dcm\\_MainFunction](#page-63-5) call.c

The [DM31](#page-18-12) message reports [DTC](#page-9-4) to [Lamp](#page-9-9) Association.

<span id="page-43-0"></span>**7.7.20 Immediate Fault Status (DM35)**

[\[SWS\\_J1939Dcm\\_00082\]](#page-43-4).c

<span id="page-43-2"></span>**[SWS\_J1939Dcm\_00178]**

[\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

The [DM35](#page-18-0) message reports the immediate fault status.

sponding table columns in [\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

<span id="page-43-1"></span>**7.7.21 Active Service Only DTCs (DM53)**

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

The [DM53](#page-18-1) message reports active service only [DTCs](#page-9-4).

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

shall be encoded into the [DM35](#page-18-0) layout according to [SAE J1939-73](#page-10-1).c

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

<span id="page-43-4"></span>**[SWS\_J1939Dcm\_00082]** dOn reception of [request](#page-10-15) for [DM35](#page-18-0) (call of [J1939Dcm\\_-](#page-53-4) [RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) shall start to collect all immediate [DTCs](#page-9-4) and the summarized [lamp status](#page-9-9) using the separate [DM35](#page-18-0) buffer (see [\[SWS\\_J1939Dcm\\_00200\]](#page-43-3)) and

Note: AUTOSAR has chosen the option to transmit this message only once per second.

<span id="page-43-3"></span>**[SWS\_J1939Dcm\_00200]** dThe [J1939Dcm](#page-9-10) shall provide a buffer in size of [J1939DcmDM35BufferSize](#page-89-1) for the parallel [DM35](#page-18-0) processing to support

**[SWS\_J1939Dcm\_00083]** dThe [DM35](#page-18-0) shall use the common "DTC status" sequence with the parameters DTCStatusFilter and DTCKind set according to the corre-

**[SWS\_J1939Dcm\_00084]** dThe return values J1939DTC and OccurenceCounter

dOn reception of [request](#page-10-15) for [DM53](#page-18-1) (call of [J1939Dcm\\_RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Communication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter, DTCOrigin, and DTCKind set according to the corresponding table columns in

44 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

transmit the [DM35](#page-18-0) message with a period of 1s until module shutdown.c

<span id="page-44-2"></span>**[SWS\_J1939Dcm\_00179]**

<span id="page-44-3"></span>**[SWS\_J1939Dcm\_00180]**

[\[SWS\\_J1939Dcm\\_00236\]](#page-24-2).c

<span id="page-44-4"></span>**[SWS\_J1939Dcm\_00181]**

<span id="page-44-5"></span>**[SWS\_J1939Dcm\_00182]**

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

[DM54](#page-18-2) layout according to [SAE J1939-73](#page-10-1).c

The [DM55](#page-18-3) message clears all service only [DTCs](#page-9-4).

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

[DM53](#page-18-1) layout according to [SAE J1939-73](#page-10-1).c

<span id="page-44-0"></span>**7.7.22 Previously Active Service Only DTCs (DM54)**

The [DM54](#page-18-2) message reports previously active service only [DTCs](#page-9-4).

The common "DTC status" sequence is described in [Section](#page-24-1) [7.6.1.](#page-24-1)

dThe return values J1939DTC and OccurenceCounter shall be encoded into the

dOn reception of [request](#page-10-15) for [DM54](#page-18-2) (call of [J1939Dcm\\_RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Communication Manager](#page-9-7) shall use the common "DTC status" sequence with the parameters DTCStatusFilter, DTCOrigin, and DTCKind set according to the corresponding table columns in

dThe return values J1939DTC and OccurenceCounter shall be encoded into the

dOn reception of [request](#page-10-15) for [DM55](#page-18-3) (call of [J1939Dcm\\_RequestIndication](#page-53-4) with parameter [requestedPgn](#page-53-5) set according to table column "PGN (Hexadecimal)" in [\[SWS\\_J1939Dcm\\_00238\]](#page-17-5)) the [J1939 Diagnostic Communication Manager](#page-9-7) shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to DEM\_- J1939DTC\_CLEAR\_ACTIVE\_AND\_PREVIOUSLY\_ACTIVE and DTCOrigin set to def-

45 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-44-1"></span>**7.7.23 Diagnostic Data Clear/Reset for all Service Only DTCs (DM55)**

inition from [J1939DcmServiceOnlyDTCsMemoryDestinationRef](#page-100-0).c

<span id="page-45-1"></span>**[SWS\_J1939Dcm\_00183]**

<span id="page-45-2"></span>**[SWS\_J1939Dcm\_00184]**

J1939RM\_ACK\_POSITIVE.c

J1939RM\_ACK\_NEGATIVE.c

[\[SWS\\_J1939Dcm\\_00113\]](#page-21-4)).

<span id="page-45-0"></span>**7.8 Error Classification**

spective subsections below.

[Function](#page-63-5).c

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

*Upstream requirements:* [RS\\_Diag\\_04112](#page-16-3)

dIf the return value of the function Dem\_J1939DcmClearDTC is DEM\_PEND-ING, the [J1939 Diagnostic Communication Manager](#page-9-7) shall retrigger Dem\_- J1939DcmClearDTC (with parameter DTCTypeFilter set to DEM\_J1939DTC\_- CLEAR\_ACTIVE\_AND\_PREVIOUSLY\_ACTIVE) in the next call of [J1939Dcm\\_Main-](#page-63-5)

dIf the return value of the function Dem\_J1939DcmClearDTC is E\_OK or DEM\_PEND-ING, the [J1939 Diagnostic Communication Manager](#page-9-7) shall send a [positive](#page-9-47) [acknowledgement](#page-9-47) ([ACK](#page-9-1)) by J1939Rm\_SendAck with parameter ackCode set to

**[SWS\_J1939Dcm\_00185]** dIf return value is other than E\_OK or DEM\_PENDING, the [J1939 Diagnostic Communication Manager](#page-9-7) shall send a [negative ac](#page-9-43)[knowledgement](#page-9-43) ([NACK](#page-9-26)) by J1939Rm\_SendAck with parameter ackCode set to

Note: In case the [destination address](#page-9-20) of the [request](#page-10-15) was broadcast (0xFF), no [acknowledgement](#page-9-11) shall be send according to [SAE J1939-73](#page-10-1) (refer

The section 7.2 "Error Handling" of the [\[18,](#page-11-19) SWS BSW General] describes the error handling of the [Basic Software](#page-9-6) in detail. Above all, it constitutes a classification

Based on this foundation, this section specifies particular errors arranged in the re-

46 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

scheme consisting of five error types which may occur in [BSW](#page-9-14) modules.

**[SWS\_J1939Dcm\_00090] Definiton of development errors in module J1939Dcm** d

<span id="page-46-10"></span><span id="page-46-9"></span><span id="page-46-8"></span><span id="page-46-7"></span><span id="page-46-5"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU. J1939DCM\_E\_INVALID\_PDU\_SDU\_ID 0x01 API service called with or in a wrong state J1939DCM\_E\_INVALID\_STATE 0x06 API service called with wrong node parameter J1939DCM\_E\_INVALID\_NODE 0x08 API service called with wrong channel parameter J1939DCM\_E\_INVALID\_CHANNEL 0x0B API service called with wrong PGN parameter J1939DCM\_E\_INVALID\_PGN 0x0D API function called with a NULL Pointer J1939DCM\_E\_PARAM\_POINTER 0x11 J1939Dcm initialisation failed J1939DCM\_E\_INIT\_FAILED 0x14 API service used in un-initialized state J1939DCM\_E\_UNINIT 0x20 J1939Dcm\_Init used in initialized state J1939DCM\_E\_REINIT 0x21

**[SWS\_J1939Dcm\_00198] Definiton of runtime errors in module J1939Dcm** d

<span id="page-46-6"></span>*Type of error Related error code Error value* Buffer too small J1939DCM\_E\_BUFFER\_TOO\_SMALL 0x0E

47 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-46-0"></span>**7.8.1 Development Errors**

<span id="page-46-1"></span>**7.8.2 Runtime Errors**

<span id="page-46-2"></span>**7.8.3 Production Errors**

There are no production errors.

<span id="page-46-3"></span>**7.8.4 Extended Production Errors**

There are no extended production errors.

<span id="page-46-4"></span>c

c

This section lists all types used by the [J1939 Diagnostic Communication Man-](#page-9-7)

**[SWS\_J1939Dcm\_00085] Definition of imported datatypes of module J1939Dcm**

Dem.h Dem\_J1939DcmDTCStatusFilterType Dem.h Dem\_J1939DcmDiagnosticReadiness1Type Dem.h Dem\_J1939DcmDiagnosticReadiness2Type Dem.h Dem\_J1939DcmDiagnosticReadiness3Type

Dem.h Dem\_J1939DcmLampStatusType Dem.h Dem\_J1939DcmSetClearFilterType

Dem.h Dem\_J1939DcmSetFreezeFrameFilterType

ComStack\_Types.h BufReq\_ReturnType ComStack\_Types.h NetworkHandleType

ComStack\_Types.h TpDataStateType

Dem\_J1939Dcm.h Dem\_DTCKindType

Rte\_Dem\_Type.h Dem\_DTCOriginType Rte\_J1939Rm\_Type.h J1939Rm\_AckCode Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdType

Std\_Types.h Std\_VersionInfoType

The types that are declared in ComStack\_Types.h are defined in [\[22,](#page-12-4) SWS Communication Stack Types], while the types declared in Std\_Types.h are defined in [\[23,](#page-12-5)

48 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType ComStack\_Types.h PduLengthType ComStack\_Types.h RetryInfoType

<span id="page-47-0"></span>**8 API Specification**

[ager](#page-9-7) together with the defining module.

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

<span id="page-47-1"></span>**8.1 Imported Types**

d

Comtype

Dem

J1939Rm

SWS Standard Types].

c

«enumeration» J1939Dcm\_Types:: J1939Dcm\_StateType literals J1939DCM\_STATE\_ONLINE = 0x00 J1939DCM\_STATE\_OFFLINE = 0x01

**Figure 8.1: Overview of Type Definitions**

**[SWS\_J1939Dcm\_00111] Definition of datatype J1939Dcm\_ConfigType** d

*Description* This is the base type for the configuration of the J1939 Diagnostic Communication Manager.

**[SWS\_J1939Dcm\_00123] Definition of datatype J1939Dcm\_StateType** d

*Description* This type represents the communication state of the J1939 Diagnostic Communication Manager.

49 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Range* 0x00 Normal communication

A pointer to an instance of this structure will be used in the initialization of the J1939 Diagnostic

<span id="page-48-4"></span>0x01 No diagnostic communication

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-48-0"></span>**8.2 Type Definitions**

<span id="page-48-1"></span>**8.2.1 J1939Dcm\_ConfigType**

*Name* J1939Dcm\_ConfigType

<span id="page-48-3"></span>implementation specific *Type* –

*Comment* –

Communication Manager.

*Kind* Structure

*Available via* J1939Dcm.h

<span id="page-48-2"></span>**8.2.2 J1939Dcm\_StateType**

*Name* J1939Dcm\_StateType

J1939DCM\_STATE\_

J1939DCM\_STATE\_

ONLINE

OFFLINE

*Kind* Enumeration

*Available via* J1939Dcm.h

*Elements*

c

c

«structure» J1939Dcm\_Types:: J1939Dcm\_ConfigType «bswNoModeledType» + implementation specific

<span id="page-49-0"></span>**8.3 Function Definitions**

*Service Name* J1939Dcm\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* J1939Dcm.h

See [Section](#page-19-1) [7.2.1](#page-19-1) for details.

<span id="page-49-2"></span>**8.3.2 J1939Dcm\_DeInit**

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* J1939Dcm.h

*Service Name* J1939Dcm\_DeInit

*Syntax* void J1939Dcm\_DeInit (

<span id="page-49-4"></span>void )

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

c

*Syntax* void J1939Dcm\_Init (

)

<span id="page-49-1"></span>**8.3.1 J1939Dcm\_Init**

This is a list of functions provided for upper layer modules.

**[SWS\_J1939Dcm\_00098] Definition of API function J1939Dcm\_Init** d

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Diagnostic Communication Manager.

**[SWS\_J1939Dcm\_00099] Definition of API function J1939Dcm\_DeInit** d

*Description* This function resets the J1939 Diagnostic Communication Manager to the uninitialized state.

50 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-49-3"></span>[const J1939Dcm\\_ConfigType\\*](#page-48-3) configPtr

See [Section](#page-19-1) [7.2.1](#page-19-1) for details.

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c

*Available via* J1939Dcm.h

defined in [\[18,](#page-11-19) SWS BSW General].

*Service Name* J1939Dcm\_SetState

)

<span id="page-50-1"></span>**8.3.4 J1939Dcm\_SetState**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-50-0"></span>**8.3.3 J1939Dcm\_GetVersionInfo**

*Service Name* J1939Dcm\_GetVersionInfo

)

*Syntax* void J1939Dcm\_GetVersionInfo (

*Description* Returns the version information of this module.

*Syntax* Std\_ReturnType J1939Dcm\_SetState (

uint8 node,

**[SWS\_J1939Dcm\_00100] Definition of API function J1939Dcm\_GetVersionInfo** d

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

See subsection 8.3.4 "Get Version Information" of [\[18,](#page-11-19) SWS BSW General] for details. The module ID of the [SAE J1939 Diagnostic Communication Manager](#page-9-7) is also

**[SWS\_J1939Dcm\_00124] Definition of API function J1939Dcm\_SetState** d

<span id="page-50-6"></span><span id="page-50-5"></span>channel Channel for which the state shall be changed. node Node for which the state shall be changed.

5

51 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-50-4"></span>newState New state the J1939Dcm shall enter, see definition of

J1939Dcm\_StateType for available states.

<span id="page-50-3"></span>NetworkHandleType channel,

[J1939Dcm\\_StateType](#page-48-4) newState

<span id="page-50-2"></span>Std\_VersionInfoType \* versioninfo

E\_NOT\_OK: Communication state was not changed due to wrong value in NewState or wrong initialization state of the module.

4

**[SWS\_J1939Dcm\_00130]** dThe [J1939 Diagnostic Communication Manager](#page-9-7) shall reject the state change by returning E\_NOT\_OK when the [newState](#page-50-4) is not in the valid range. If development error detection is enabled via [J1939DcmDevErrorDetect](#page-88-0), the development error [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7)

**[SWS\_J1939Dcm\_00147]** dIf the configuration parameter

**[SWS\_J1939Dcm\_00148]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_-](#page-50-3) [SetState](#page-50-3) shall check if the [channel](#page-50-6) parameter is configured [\(](#page-104-1) [J1939DcmDiagnosticMessageSupportChannelRef](#page-104-1)) for the requested [node](#page-50-5) parameter. In case of an error, the function [J1939Dcm\\_SetState](#page-50-3) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error

52 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_SetState](#page-50-3) shall check if the [node](#page-50-5) parameter is configured ([J1939DcmNmNodeRef](#page-99-2)). In case of an error, the function [J1939Dcm\\_SetState](#page-50-3) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error code

*Return value* Std\_ReturnType E\_OK: New communication state was set

*Description* Changes the communication state of J1939Dcm to offline or online.

*Parameters (out)* None

shall be reported.c

c

*Available via* J1939Dcm.h

[J1939DCM\\_E\\_INVALID\\_NODE](#page-46-8).c

code [J1939DCM\\_E\\_INVALID\\_CHANNEL](#page-46-9).c

<span id="page-52-0"></span>**8.3.5 J1939Dcm\_GenericDMxTransmit**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Service Name* J1939Dcm\_GenericDMxTransmit

)

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None

*Available via* J1939Dcm.h

<span id="page-52-1"></span>**[SWS\_J1939Dcm\_00206]**

[\[SWS\\_J1939Dcm\\_00238\]](#page-17-5).

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType J1939Dcm\_GenericDMxTransmit ( uint8 dmId, uint8 node,

> uint8 destAddress, uint8 priority

<span id="page-52-3"></span>NetworkHandleType channel,

*Return value* Std\_ReturnType E\_OK: Transmit request has been accepted.

*Description* Requests transmission of a diagnostic message

with the error code [J1939DCM\\_E\\_INVALID\\_PGN](#page-46-5).c

**Transmit**

d

c

<span id="page-52-2"></span>**[SWS\_J1939Dcm\_91007] Definition of API function J1939Dcm\_GenericDMx**

<span id="page-52-5"></span><span id="page-52-4"></span>dmId Number of the J1939 diagnostic message. node Node by which the message shall be sent.

priority Priority of the diagnostic message.

dIf the configuration parameter [J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_GenericDMxTransmit](#page-52-3) shall check if the [dmId](#page-52-4) parameter addresses a configured (via [J1939DcmDiagnosticMessageSupport](#page-101-1)) but unsupported [DMx](#page-9-2) message. In case of an error, the function [J1939Dcm\\_GenericDMxTransmit](#page-52-3) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34)

The currently supported [diagnostic messages](#page-9-8) are listed in

53 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-52-6"></span>channel Channel on which the message shall be transmitted

0xFF for broadcast.

destAddress Address of the node that shall receive the diagnostic message or

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-53-2"></span>**[SWS\_J1939Dcm\_00207]**

<span id="page-53-3"></span>**[SWS\_J1939Dcm\_00208]**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

<span id="page-53-0"></span>**8.4 Callback Notifications**

<span id="page-53-1"></span>**8.4.1 J1939Dcm\_RequestIndication**

*Service Name* J1939Dcm\_RequestIndication

)

*Service ID [hex]* 0x47

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

**cation** d

This is a list of functions provided for other modules.

*Syntax* void J1939Dcm\_RequestIndication ( uint8 node,

> <span id="page-53-4"></span>NetworkHandleType channel, uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

dIf the configuration parameter [J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_GenericDMxTransmit](#page-52-3) shall check if the [node](#page-52-5) parameter is configured [\(](#page-99-2) [J1939DcmNmNodeRef](#page-99-2)). In case of an error, the function [J1939Dcm\\_GenericDMx-](#page-52-3)[Transmit](#page-52-3) shall return without any effect and shall report the error to the [Default](#page-9-34)

dIf the configuration parameter [J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_GenericDMxTransmit](#page-52-3) shall check if the [channel](#page-52-6) parameter is configured ([J1939DcmDiagnosticMessageSupportChannelRef](#page-104-1)) for the requested [node](#page-52-5) parameter. In case of an error, the function [J1939Dcm\\_GenericDMxTrans](#page-52-3)[mit](#page-52-3) shall return without any effect and shall report the error to the [Default Error](#page-9-34)

**[SWS\_J1939Dcm\_00101] Definition of callback function J1939Dcm\_RequestIndi-**

const J1939Rm\_ExtIdInfoType\* extIdInfo,

<span id="page-53-5"></span>requestedPgn PGN of the requested PG.

<span id="page-53-7"></span><span id="page-53-6"></span>node Node by which the request was received. channel Channel on which the request was received.

5

54 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[Error Tracer](#page-9-34) with the error code [J1939DCM\\_E\\_INVALID\\_NODE](#page-46-8).c

[Tracer](#page-9-34) with the error code [J1939DCM\\_E\\_INVALID\\_CHANNEL](#page-46-9).c

4

**[SWS\_J1939Dcm\_00138]** dWhen the interface [J1939Dcm\\_RequestIndication](#page-53-4) is called while the [J1939Dcm](#page-9-10) is in offline state (refer to [J1939Dcm\\_SetState](#page-50-3)), the [J1939 Diagnostic Communication Manager](#page-9-7) shall ignore the [request](#page-10-15) message. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if the configuration parameter [J1939DcmDevErrorDetect](#page-88-0) is enabled.c

**[SWS\_J1939Dcm\_00149]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_RequestIndi](#page-53-4)[cation](#page-53-4) shall check if the [node](#page-53-6) parameter is configured ([J1939DcmNmNodeRef](#page-99-2)). In case of an error, the function [J1939Dcm\\_RequestIndication](#page-53-4) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error

**[SWS\_J1939Dcm\_00150]** dThe function [J1939Dcm\\_RequestIndi](#page-53-4)[cation](#page-53-4) shall check if the [channel](#page-53-7) parameter is configured [\(](#page-104-1) [J1939DcmDiagnosticMessageSupportChannelRef](#page-104-1)) for the requested [node](#page-53-6) parameter. If the channel is not configured, the function [J1939Dcm\\_RequestIndi-](#page-53-4)

The parameter [destAddress](#page-54-0) is only used to check for the broadcast address (0xFF)

The parameter [sourceAddress](#page-54-1) is used to set the [destination address](#page-9-20) for the

The parameter [priority](#page-54-2) needs not to be verified, because it is not considered at all.

55 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The parameter [requestedPgn](#page-53-5) is verified in [\[SWS\\_J1939Dcm\\_00006\]](#page-20-3).

<span id="page-54-1"></span><span id="page-54-0"></span>sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

extIdInfo Extended identifier bytes.

<span id="page-54-2"></span>priority Priority of the Request PG.

*Description* Indicates reception of a Request or Request2 PG.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

*Available via* J1939Dcm.h

code [J1939DCM\\_E\\_INVALID\\_NODE](#page-46-8).c

[cation](#page-53-4) shall return without any effect.c

and requires therefore no special verification.

transmission, but is already verified in [J1939Rm](#page-9-29).

**[SWS\_J1939Dcm\_00128] Definition of callback function J1939Dcm\_RxIndication**

<span id="page-55-2"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

<span id="page-55-0"></span>**8.4.2 J1939Dcm\_RxIndication**

*Service Name* J1939Dcm\_RxIndication

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Dcm.h

[J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

*Sync/Async* Synchronous

*Syntax* void J1939Dcm\_RxIndication (

)

<span id="page-55-1"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

the configuration parameter [J1939DcmDevErrorDetect](#page-88-0) is enabled.c

**[SWS\_J1939Dcm\_00151]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_RxIndica](#page-55-1)[tion](#page-55-1) shall check if the [RxPduId](#page-55-2) parameter is not configured ([J1939DcmRxPduId](#page-105-1)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error, the function [J1939Dcm\\_RxIndication](#page-55-1) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error code

56 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00139]** dWhen the interface [J1939Dcm\\_RxIndication](#page-55-1) is called while the [J1939Dcm](#page-9-10) is in offline state (refer to [J1939Dcm\\_SetState](#page-50-3)), the [J1939](#page-9-7) [Diagnostic Communication Manager](#page-9-7) shall ignore the command message. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if

d

c

**[SWS\_J1939Dcm\_00145] Definition of callback function J1939Dcm\_TxConfirma-**

<span id="page-56-2"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**[SWS\_J1939Dcm\_00146]** dWhen the interface [J1939Dcm\\_TxConfirmation](#page-56-1) is called while the [J1939Dcm](#page-9-10) is in offline state (refer to [J1939Dcm\\_Set-](#page-50-3)[State](#page-50-3)), the [J1939 Diagnostic Communication Manager](#page-9-7) shall release the buffer (of [\[SWS\\_J1939Dcm\\_00115\]](#page-20-0)). Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if the configuration parameter

**[SWS\_J1939Dcm\_00162]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_TxConfir](#page-56-1)[mation](#page-56-1) shall check if the [TxPduId](#page-56-2) parameter is not configured ([J1939DcmTxPduId](#page-106-0)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error, the function [J1939Dcm\\_TxConfirmation](#page-56-1) shall return without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error code

**[SWS\_J1939Dcm\_00163]** dThe function [J1939Dcm\\_TxConfirmation](#page-56-1) shall check if it is called out of context i.e. if the [J1939Dcm](#page-9-10) is currently transmitting a response message over TP protocol. In case of an error, the function [J1939Dcm\\_TxCon](#page-56-1)[firmation](#page-56-1) shall return without any effect. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if the configuration parameter

57 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-56-0"></span>**8.4.3 J1939Dcm\_TxConfirmation**

*Service Name* J1939Dcm\_TxConfirmation

)

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Dcm.h

[J1939DcmDevErrorDetect](#page-88-0) is enabled.c

[J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

[J1939DcmDevErrorDetect](#page-88-0) is enabled.c

*Sync/Async* Synchronous

*Syntax* void J1939Dcm\_TxConfirmation (

<span id="page-56-1"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

**tion** d

c

**[SWS\_J1939Dcm\_00102] Definition of callback function J1939Dcm\_StartOfRe-**

<span id="page-57-2"></span>id Identification of the I-PDU.

<span id="page-57-3"></span>TpSduLength Total length of the N-SDU to be received.

protocol module.

*Parameters (out)* bufferSizePtr Available receive buffer in the receiving module. This parameter

*Description* This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into

**[SWS\_J1939Dcm\_00140]** dWhen the interface [J1939Dcm\\_StartOfReception](#page-57-1) is called while the [J1939Dcm](#page-9-10) is in offline state (refer to [J1939Dcm\\_SetState](#page-50-3)), the [J1939 Diagnostic Communication Manager](#page-9-7) shall reject this command message by returning BUFREQ\_E\_NOT\_OK. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if the configuration parameter

**[SWS\_J1939Dcm\_00152]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_StartOfRe](#page-57-1)[ception](#page-57-1) shall check if the [id](#page-57-2) parameter is not configured ([J1939DcmRxPduId](#page-105-1)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error,

58 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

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

<span id="page-57-0"></span>**8.4.4 J1939Dcm\_StartOfReception**

*Service Name* J1939Dcm\_StartOfReception

)

Length equal to 0.

*Service ID [hex]* 0x46

*Parameters (inout)* None

*Available via* J1939Dcm.h

[J1939DcmDevErrorDetect](#page-88-0) is enabled.c

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType J1939Dcm\_StartOfReception ( PduIdType id,

> <span id="page-57-1"></span>const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

**ception** d

*Parameters (in)*

the function [J1939Dcm\\_StartOfReception](#page-57-1) shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with

**[SWS\_J1939Dcm\_00153]** dThe function [J1939Dcm\\_StartOfReception](#page-57-1) shall check if the [TpSduLength](#page-57-3) parameter is smaller or equal as the configured buffer size ([J1939DcmCommonBufferSize](#page-88-1)). In case of an error, the function [J1939Dcm\\_-](#page-57-1)

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_StartOfRe](#page-57-1)[ception](#page-57-1) shall check if the [J1939Dcm](#page-9-10) is the right state to receive a command message over TP protocol. In case of an error, the function [J1939Dcm\\_StartOfRe](#page-57-1)[ception](#page-57-1) shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error code [J1939DCM\\_E\\_IN-](#page-46-7)

**[SWS\_J1939Dcm\_00186]** dWhen the API [J1939Dcm\\_StartOfReception](#page-57-1) is invoked with [TpSduLength](#page-57-3) equal to 0, the value BUFREQ\_E\_NOT\_OK shall be returned

**[SWS\_J1939Dcm\_00103] Definition of callback function J1939Dcm\_CopyRxData**

<span id="page-58-2"></span>info Provides the source buffer (SduDataPtr) and the number of bytes

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

**[SWS\_J1939Dcm\_00155]** dIf the configuration parameter

the error code [J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

[StartOfReception](#page-57-1) shall return with BUFREQ\_E\_OVFL.c

[VALID\\_STATE](#page-46-7).c

d

and no further action shall be taken.c

<span id="page-58-0"></span>**8.4.5 J1939Dcm\_CopyRxData**

*Service Name* J1939Dcm\_CopyRxData

*Service ID [hex]* 0x44

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* BufReq\_ReturnType J1939Dcm\_CopyRxData ( PduIdType id,

> <span id="page-58-1"></span>const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (in)* id Identification of the received I-PDU.

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

5

59 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

4

occurred. *Description* This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper

remaining buffer is written to the position indicated by bufferSizePtr.

**[SWS\_J1939Dcm\_00141]** dThe function [J1939Dcm\\_CopyRxData](#page-58-1) shall check if it is called out of context i.e. if the [J1939Dcm](#page-9-10) is currently receiving a command message over TP protocol. In case of an error, the function [J1939Dcm\\_CopyRxData](#page-58-1) shall return BUFREQ\_E\_NOT\_OK. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_-](#page-46-7) [STATE](#page-46-7) shall be triggered if the configuration parameter [J1939DcmDevErrorDetect](#page-88-0)

**[SWS\_J1939Dcm\_00154]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_CopyRxData](#page-58-1) shall check if the [id](#page-58-2) parameter is not configured ([J1939DcmRxPduId](#page-105-1)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error, the function [J1939Dcm\\_CopyRxData](#page-58-1) shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error

**[SWS\_J1939Dcm\_00104] Definition of callback function J1939Dcm\_TpRxIndica-**

<span id="page-59-2"></span>result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the

PDU failed.

5

60 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

layer. Each call to this function provides the next part of the I-PDU data. The size of the

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully

*Available via* J1939Dcm.h

code [J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

<span id="page-59-0"></span>**8.4.6 J1939Dcm\_TpRxIndication**

*Service Name* J1939Dcm\_TpRxIndication

)

*Service ID [hex]* 0x45

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void J1939Dcm\_TpRxIndication (

<span id="page-59-1"></span>PduIdType id,

Std\_ReturnType result

*Parameters (in)* id Identification of the received I-PDU.

c

is enabled.c

**tion** d

4

**[SWS\_J1939Dcm\_00142]** dThe function [J1939Dcm\\_TpRxIndication](#page-59-1) shall check if it is called out of context i.e. if the [J1939Dcm](#page-9-10) is currently receiving a response message over TP protocol. In case of an error, the function [J1939Dcm\\_TpRxIndi](#page-59-1)[cation](#page-59-1) shall return without any effect. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if the configuration parameter

**[SWS\_J1939Dcm\_00156]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_TpRxIndi](#page-59-1)[cation](#page-59-1) shall check if the [id](#page-59-2) parameter is not configured ([J1939DcmRxPduId](#page-105-1)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error, the function [J1939Dcm\\_TpRxIndication](#page-59-1) shall return and without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error code

**[SWS\_J1939Dcm\_00105] Definition of callback function J1939Dcm\_CopyTxData**

<span id="page-60-2"></span>info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

5

61 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

*Description* Called after an I-PDU has been received via the TP API, the result indicates whether the

transmission was successful or not.

*Available via* J1939Dcm.h

[J1939DcmDevErrorDetect](#page-88-0) is enabled.c

[J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

<span id="page-60-0"></span>**8.4.7 J1939Dcm\_CopyTxData**

*Service Name* J1939Dcm\_CopyTxData

)

*Service ID [hex]* 0x43

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* BufReq\_ReturnType J1939Dcm\_CopyTxData ( PduIdType id,

> <span id="page-60-1"></span>const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

*Parameters (in)* id Identification of the transmitted I-PDU.

c

d

4

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

*Description* This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to

**[SWS\_J1939Dcm\_00143]** dThe function [J1939Dcm\\_CopyTxData](#page-60-1) shall check if it is called out of context i.e. if the [J1939Dcm](#page-9-10) is currently transmitting a response message over TP protocol. In case of an error, the function [J1939Dcm\\_CopyTxData](#page-60-1) shall return BUFREQ\_E\_NOT\_OK. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_-](#page-46-7) [STATE](#page-46-7) shall be triggered if the configuration parameter [J1939DcmDevErrorDetect](#page-88-0)

**[SWS\_J1939Dcm\_00158]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_CopyTxData](#page-60-1) shall check if the [id](#page-60-2) parameter is not configured ([J1939DcmTxPduId](#page-106-0)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error, the function [J1939Dcm\\_CopyTxData](#page-60-1) shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error

62 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

the position indicated by availableDataPtr.

*Parameters (inout)* None

*Available via* J1939Dcm.h

code [J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

c

is enabled.c

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_ DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to

to determine the size of the following CFs.

retransmit data after transmission problems.

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

**[SWS\_J1939Dcm\_00106] Definition of callback function J1939Dcm\_TpTxConfir-**

<span id="page-62-2"></span>result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates

whether the transmission was successful or not.

**[SWS\_J1939Dcm\_00160]** dIf the configuration parameter

[J1939DcmDevErrorDetect](#page-88-0) is enabled, the function [J1939Dcm\\_TpTxCon](#page-62-1)[firmation](#page-62-1) shall check if the [id](#page-62-2) parameter is not configured ([J1939DcmTxPduId](#page-106-0)) on any [DMx](#page-9-2) message ([J1939DcmDiagnosticMessageSupport](#page-101-1)). In case of an error, the function [J1939Dcm\\_TpTxConfirmation](#page-62-1) shall return and without any effect and shall report the error to the [Default Error Tracer](#page-9-34) with the error code

**[SWS\_J1939Dcm\_00161]** dThe function [J1939Dcm\\_TpTxConfirmation](#page-62-1) shall check if it is called out of context i.e. if the [J1939Dcm](#page-9-10) is currently transmitting a response message over TP protocol. In case of an error, the function [J1939Dcm\\_TpTx-](#page-62-1)[Confirmation](#page-62-1) shall return and without any effect. Further a call to [DET](#page-9-35) with parameter [J1939DCM\\_E\\_INVALID\\_STATE](#page-46-7) shall be triggered if the configuration parameter

63 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-62-0"></span>**8.4.8 J1939Dcm\_TpTxConfirmation**

*Service Name* J1939Dcm\_TpTxConfirmation

)

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Dcm.h

[J1939DCM\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-46-10).c

[J1939DcmDevErrorDetect](#page-88-0) is enabled.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void J1939Dcm\_TpTxConfirmation ( PduIdType id,

<span id="page-62-1"></span>Std\_ReturnType result

*Parameters (in)* id Identification of the transmitted I-PDU.

**mation** d

c

<span id="page-63-1"></span>**8.4.9 Callback Notifications from DEM**

**OnDTCStatus** d

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**tion** d

*Sync/Async* Synchronous

*Available via* J1939Dcm\_Dem.h

<span id="page-63-3"></span>**8.5 Scheduled Functions**

<span id="page-63-4"></span>**8.5.1 J1939Dcm\_MainFunction**

*Service Name* J1939Dcm\_MainFunction

*Service ID [hex]* 0x04

*Syntax* void J1939Dcm\_MainFunction ( void )

and timeout supervision.

<span id="page-63-2"></span>**8.4.9.1 J1939Dcm\_DemTriggerOnDTCStatus**

*Service Name* J1939Dcm\_DemTriggerOnDTCStatus

)

*Syntax* void J1939Dcm\_DemTriggerOnDTCStatus ( uint32 DTC, uint8 ClientId

*Reentrancy* Re-entrant for different ClientIDs, Non re-entrant for same ClientId. *Parameters (in)* DTC Diagnostic Trouble Code in UDS format.

*Description* Trigger for DM01 message that a UDS status change has happened.

**[SWS\_J1939Dcm\_00122] Definition of callback function J1939Dcm\_DemTrigger**

<span id="page-63-0"></span>the DTC.

These functions are directly called by [Basic Software Scheduler](#page-10-20). The following functions have no return value and no parameters. All functions are non-reentrant.

**[SWS\_J1939Dcm\_00107] Definition of scheduled function J1939Dcm\_MainFunc-**

*Description* Main function of the J1939 Diagnostic Communication Manager. Used for scheduling purposes

<span id="page-63-5"></span>5

64 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-63-6"></span>ClientId DemClientId value that references the fault memory assigned to

been configured then this callout shall be called.

status of the available networks. The status will typically be activated via COM I-PDU group

4

**[SWS\_J1939Dcm\_00108]** dThe frequency of invocations of [J1939Dcm\\_-](#page-63-5) [MainFunction](#page-63-5) is determined by the configuration parameter

This chapter defines all external interfaces which are required to fulfill a mandatory

**[SWS\_J1939Dcm\_00199] Definition of mandatory interfaces required by module**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

This chapter defines all external interfaces which are required to fulfill an optional func-

**[SWS\_J1939Dcm\_00132] Definition of optional interfaces requested by module**

BswM\_J1939DcmBroadcastStatus BswM\_J1939Dcm.h This API tells the BswM the desired communication

5

65 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

switches.

In this chapter all external interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

*Available via* SchM\_J1939Dcm.h

[J1939DcmMainFunctionPeriod](#page-90-1).c

<span id="page-64-0"></span>**8.6 Expected Interfaces**

<span id="page-64-1"></span>**8.6.1 Mandatory Interfaces**

functionality of the module.

<span id="page-64-2"></span>**8.6.2 Optional Interfaces**

tionality of the module.

**J1939Dcm** d

**J1939Dcm** d

c

c

specified DTC(s), as well as all associated event

for the DM31 response for a specific node.

the function Dem\_J1939DcmSetDTCFilter.

and returns the composite lamp status of the filtered

and returns the corresponding Ignition Cycle Counter and General Denominator.

PDU in a lower layer transport protocol module.

a PDU in a lower layer communication module.

memory entries for these event(s).

data in the provided DestBuffer.

1 (DM05) computed by the Dem.

2 (DM21) computed by the Dem.

3 (DM26) computed by the Dem.

Dem\_J1939Dcm.h The function sets the filter to the first applicable DTC

Dem\_J1939Dcm.h Gets the next filtered J1939 DTC for DM31 including current LampStatus.

Dem\_J1939Dcm.h Gets the number of currently filtered DTCs set by

Dem\_J1939Dcm.h Service to report the value of Diagnostic Readiness

Dem\_J1939Dcm.h Service to report the value of Diagnostic Readiness

Dem\_J1939Dcm.h Service to report the value of Diagnostic Readiness

DTCs.

specific node.

4

Dem\_J1939DcmGetNextFreezeFrame Dem\_J1939Dcm.h Gets next freeze frame data. The function stores the

Dem\_J1939DcmSetDTCFilter Dem\_J1939Dcm.h The function sets the DTC filter for a specific node

Dem\_J1939DcmSetRatioFilter Dem\_J1939Dcm.h The function sets the Ratio filter for a specific node

J1939Rm\_SendAck J1939Rm.h Requests transmission of an Acknowledgement PG. PduR\_J1939DcmCancelReceive PduR\_J1939Dcm.h Requests cancellation of an ongoing reception of a

PduR\_J1939DcmCancelTransmit PduR\_J1939Dcm.h Requests cancellation of an ongoing transmission of

**[SWS\_J1939Dcm\_00167]** dThe parameter broadcast of J1939Rm\_SendAck shall

**[SWS\_J1939Dcm\_00187]** dThe parameter extIdInfo of J1939Rm\_SendAck shall

Background: The [ACKM](#page-9-12) message is never sent as response to a broadcast [request](#page-10-15). This is precluded by [SAE J1939-21](#page-10-21) for [negative acknowledgements](#page-9-43), and by [SAE J1939-73](#page-10-1) for [positive acknowledgements](#page-9-47) of [DM03](#page-17-8), [DM11](#page-17-9), and [DM55](#page-18-3).

66 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

Dem\_J1939DcmSetFreezeFrameFilter Dem\_J1939Dcm.h The function sets the FreezeFrame filter for a

Det\_ReportError Det.h Service to report development errors.

PduR\_J1939DcmTransmit PduR\_J1939Dcm.h Requests transmission of a PDU.

Dem\_J1939Dcm.h Gets next SPN.

Dem\_J1939DcmClearDTC Dem\_J1939Dcm.h Clears the status of all event(s) related to the

Dem\_J1939DcmGetNextFilteredDTC Dem\_J1939Dcm.h Gets the next filtered J1939 DTC. Dem\_J1939DcmGetNextFilteredRatio Dem\_J1939Dcm.h Gets the next filtered Ratio.

*API Function Header File Description*

Dem\_J1939DcmFirstDTCwithLamp

Dem\_J1939DcmGetNextDTCwith

Dem\_J1939DcmGetNextSPNInFreeze

Dem\_J1939DcmGetNumberOfFiltered

Dem\_J1939DcmReadDiagnostic

Dem\_J1939DcmReadDiagnostic

Dem\_J1939DcmReadDiagnostic

always be set to FALSE.c

always be set to NULL\_PTR.c

Status

Frame

DTC

Readiness1

Readiness2

Readiness3

c

LampStatus

This section lists all interfaces where the target function can be configured. The target function is usually a call-back function. The name of this kind of interfaces is not fixed

<span id="page-66-2"></span>**[SWS\_J1939Dcm\_91001] Definition of configurable interface <GenericDMxRe-**

dmId Number of the requested J1939 diagnostic message.

channel Channel on which the request was received. sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

priority Priority of the Request PG.

*Description* Indicates reception of a Request or Request2 PG for an unsupported diagnostic message.

67 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-66-0"></span>**8.6.3 Configurable interfaces**

because they are configurable.

**questIndication>**

*Parameters (in)*

d

c

<span id="page-66-1"></span>**8.6.3.1 <GenericDMxRequestIndication>**

*Service Name* <GenericDMxRequestIndication>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Dcm.h

*Syntax* void <GenericDMxRequestIndication> ( uint8 dmId,

> NetworkHandleType channel, uint8 sourceAddress, uint8 destAddress, uint8 priority

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

<span id="page-67-1"></span>**[SWS\_J1939Dcm\_91005] Definition of configurable interface <GenericDMxCopy**

dmId Number of the J1939 diagnostic message channel Channel on which the message is transmitted

info Provides the destination buffer (SduDataPtr) and the number of

DataPtr may be a NULL\_PTR.

retry This parameter is used to acknowledge transmitted data or to

valid RetryInfoType element.

current data copy position.

completely as requested.

to determine the size of the following CFs.

*Parameters (out)* availableDataPtr Indicates the remaining number of bytes that are available in the

5

68 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

retransmit data after transmission problems.

bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the Sdu

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp)

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been copied. BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

<span id="page-67-0"></span>**8.6.3.2 <GenericDMxCopyTxData>**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Service Name* <GenericDMxCopyTxData>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Syntax* BufReq\_ReturnType <GenericDMxCopyTxData> ( uint8 dmId,

> NetworkHandleType channel, const PduInfoType info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

**TxData>**

*Parameters (in)*

d

4 *Description* This function is called to acquire the transmit data of a diagnostic message segment. Each call

<span id="page-68-1"></span>**[SWS\_J1939Dcm\_91003] Definition of configurable interface <GenericDMxTx**

dmId Number of the J1939 diagnostic message. channel Channel on which the message is transmitted.

the PDU failed.

*Description* Called after a diagnostic message has been transmitted, the result indicates whether the

69 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

data is written to the position indicated by availableDataPtr.

*Available via* J1939Dcm.h

<span id="page-68-0"></span>**8.6.3.3 <GenericDMxTxConfirmation>**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Service Name* <GenericDMxTxConfirmation>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Dcm.h

*Syntax* void <GenericDMxTxConfirmation> ( uint8 dmId,

> NetworkHandleType channel, Std\_ReturnType result

transmission was successful or not.

c

d

c

**Confirmation>**

*Parameters (in)*

to this function provides the next part of the diagnostic message data unless retry->TpData State is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated by bufferSizePtr. BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr

<span id="page-69-0"></span>**8.6.3.4 <GenericDMxStartOfReception>**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Service Name* <GenericDMxStartOfReception>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* J1939Dcm.h

*Syntax* BufReq\_ReturnType <GenericDMxStartOfReception> (

uint8 sourceAddress, uint8 priority

*Parameters (out)* bufferSizePtr Available receive buffer.

*Description* This function is called at the start of receiving an diagnostic message.

NetworkHandleType channel, PduLengthType length, PduLengthType bufferSizePtr,

uint8 mId,

**OfReception>**

*Parameters (in)*

d

c

<span id="page-69-1"></span>**[SWS\_J1939Dcm\_91004] Definition of configurable interface <GenericDMxStart**

mId Number of the J1939 diagnostic message. channel Channel on which the message is received.

priority Priority of the diagnostic message.

70 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Return value* BufReq\_ReturnType BUFREQ\_OK: Connection has been accepted. bufferSizePtr

length Total length of the diagnostic message to be received. sourceAddress Address of the node that sent the diagnostic message.

remains unchanged.

<span id="page-70-2"></span>**[SWS\_J1939Dcm\_91002] Definition of configurable interface <GenericDMxCopy**

dmId Number of the J1939 diagnostic message. channel Channel on which the message is received.

info Provides the source buffer (SduDataPtr) and the number of bytes

was not copied because an error occurred.

upper layer. Each call to this function provides the next part of the diagnostic message data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the SduDataPtr may be a NULL\_PTR.

<span id="page-70-0"></span>**8.6.3.5 <GenericDMxCopyRxData>**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Service Name* <GenericDMxCopyRxData>

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None

*Available via* J1939Dcm.h

<span id="page-70-1"></span>**8.6.3.6 <GenericDMxRxIndication>**

*Upstream requirements:* [RS\\_Diag\\_04241](#page-16-2)

*Service Name* <GenericDMxRxIndication>

)

*Syntax* void <GenericDMxRxIndication> ( uint8\* dmId,

> NetworkHandleType channel, Std\_ReturnType result

*Syntax* BufReq\_ReturnType <GenericDMxCopyRxData> ( uint8 dmId,

> NetworkHandleType channel, const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Parameters (out)* bufferSizePtr Available receive buffer after data has been copied.

*Return value* BufReq\_ReturnType BUFREQ\_OK: Data copied successfully BUFREQ\_E\_NOT\_OK: Data

<span id="page-70-3"></span>**[SWS\_J1939Dcm\_91006] Definition of configurable interface <GenericDMxRxIn-**

5

71 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Description* This function is called to provide the received data of a diagnostic message segment to the

**RxData>**

*Parameters (in)*

d

c

d

**dication>**

4

result Result of the reception.

*Description* Called after a diagnostic message has been received, the result indicates whether the

The [J1939Dcm](#page-9-10) [Service Component](#page-10-22) shall provide the implementation data type [CalibrationIDArrayType](#page-71-3), if [DM19](#page-17-1) is configured (refer to [J1939DcmDmxSupport](#page-101-2)

**[SWS\_J1939Dcm\_00136] Definition of ImplementationDataType CalibrationIDAr-**

72 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

reception was successful or not.

dmId Number of the J1939 diagnostic message. channel Channel on which the message is received.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* J1939Dcm.h

<span id="page-71-0"></span>**8.7 Service Interfaces**

<span id="page-71-1"></span>**8.7.1 Implementation Data Types**

<span id="page-71-2"></span>**8.7.1.1 CalibrationIDArrayType**

== [J1939DCM\\_DM19\\_SUPPORT](#page-102-0)).

<span id="page-71-3"></span>*Name* CalibrationIDArrayType

*Available via* Rte\_J1939Dcm\_Type.h

*Size* 16 Elements

*Description* – *Variation* –

*Kind* Array *Element type* uint8

*Parameters (in)*

c

**rayType** d

c

<span id="page-72-1"></span>**8.7.2 Client-Server-Interfaces**

== [J1939DCM\\_DM19\\_SUPPORT](#page-102-0)).

**tionInformation** d

*Possible Errors*

*Parameters*

c

*Comment* – *IsService* true

*Comment* – *Mapped to API* – *Variation* –

*Possible Errors* [E\\_OK](#page-72-7)

<span id="page-72-2"></span>**8.7.2.1 J1939Dcm\_CalibrationInformation**

*Name* J1939Dcm\_CalibrationInformation

*Operation* GetCalibrationVerificationNumber

CalibrationVerificationNumber *Type* uint32 *Direction* OUT *Comment* – *Variation* – CalibrationID

*Direction* OUT *Comment* –

*Variation* –

[E\\_NOT\\_OK](#page-72-5) [E\\_NEXT](#page-72-6) [E\\_NOT\\_READY](#page-72-4)

<span id="page-72-9"></span>*Type* [CalibrationIDArrayType](#page-71-3)

73 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

The [J1939Dcm](#page-9-10) [Service Component](#page-10-22) shall provide the port interface [J1939Dcm\\_-](#page-72-0) [CalibrationInformation](#page-72-0), if [DM19](#page-17-1) is configured (refer to [J1939DcmDmxSupport](#page-101-2)

<span id="page-72-10"></span>**[SWS\_J1939Dcm\_00097] Definition of ClientServerInterface J1939Dcm\_Calibra-**

*Variation* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmNode/J1939DcmDiagnosticMessage Support.J1939DcmDmxSupport)} == J1939DcmDm19Support 0 E\_OK Operation successful 1 E\_NOT\_OK Operation failed

<span id="page-72-7"></span><span id="page-72-6"></span>2 E\_NEXT E\_NEXT is used if the CVN calculation is finished,

3 E\_NOT\_READY E\_NOT\_READY is used if the CVN calculation is not

<span id="page-72-8"></span><span id="page-72-3"></span>again.

<span id="page-72-5"></span><span id="page-72-4"></span><span id="page-72-0"></span>but not all CVNs returned yet.

finished yet. The tool needs to send the request

**[SWS\_J1939Dcm\_91010] Definition of SenderReceiverInterface DataCondi-**

*Variation* ({ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/J1939DcmMode Condition/J1939DcmSwcSRDataElementRef)} != NULL)

J1939DcmModeCondition.SHORT-NAME)}

InstanceRef)}

InstanceRef)} != NULL)

ElementInstanceRef)}

ElementInstanceRef)} != NULL)

The [J1939Dcm](#page-9-10) [Service Component](#page-10-22) shall provide the port prototype [J1939Dcm\\_-](#page-74-2) [CalibrationInformation](#page-74-2), if [DM19](#page-17-1) is configured (refer to [J1939DcmDmxSupport](#page-101-2)

74 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

ModeCondition = {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Type* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Type* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Variation* ({ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Type* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Variation* ({ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

DataElementInstance/J1939DcmDataElementInstanceRef)} *Variation* ({ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

<span id="page-73-4"></span>J1939DcmModeCondition/J1939DcmSwcSRDataElementRef->J1939Dcm

J1939DcmModeCondition/J1939DcmSwcSRDataElementRef->J1939Dcm DataElementInstance/J1939DcmDataElementInstanceRef)} != NULL)

J1939DcmModeCondition/J1939DcmSwcSRDataElementRef->J1939DcmSub ElementInDataElementInstance/J1939DcmSubElementInDataElement

J1939DcmModeCondition/J1939DcmSwcSRDataElementRef->J1939DcmSub ElementInDataElementInstance/J1939DcmSubElementInDataElement

J1939DcmModeCondition/J1939DcmSwcSRDataElementRef->J1939DcmSub ElementInImplDataElementInstance/J1939DcmSubElementInImplData

J1939DcmModeCondition/J1939DcmSwcSRDataElementRef->J1939DcmSub ElementInImplDataElementInstance/J1939DcmSubElementInImplData

<span id="page-73-0"></span>**8.7.3 Sender-Receiver-Interfaces**

*Name* DataCondition\_{ModeCondition}

data

data

data

<span id="page-73-3"></span>**8.7.4.1 J1939Dcm\_CalibrationInformation**

== [J1939DCM\\_DM19\\_SUPPORT](#page-102-0)).

<span id="page-73-1"></span>**8.7.3.1 DataCondition**

**tion\_{ModeCondition}** d

*Comment* – *IsService* false

*Data Elements*

c

<span id="page-73-2"></span>**8.7.4 Ports**

**[SWS\_J1939Dcm\_00137] Definition of Port J1939Dcm\_CalibrationInformation re-**

**[SWS\_J1939Dcm\_91008] Definition of Port DataCondition\_{ModeCondition} re-**

*Variation* ({ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/J1939DcmMode Condition/J1939DcmSwcSRDataElementRef)} != NULL)

The [J1939Dcm](#page-9-10) [Service Component](#page-10-22) shall provide the port prototype [ModeCondi-](#page-74-3)

**[SWS\_J1939Dcm\_91009] Definition of Port ModeCondition\_{ModeCondition} re-**

<span id="page-74-3"></span>5

75 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Interface-Ref* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/J1939DcmMode

Condition/J1939DcmSwcModeRef)}.parent

ModeCondition = {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Kind* RequiredPort *Interface* [J1939Dcm\\_CalibrationInformation](#page-72-0) *Description* Port to retrieve the Calibration Verification Numbers (CVNs) from the application. *Variation* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmNode/J1939DcmDiagnosticMessage Support.J1939DcmDmxSupport)} == J1939DcmDm19Support

*Kind* RequiredPort *Interface* [DataCondition\\_{ModeCondition}](#page-73-4)

J1939DcmModeCondition.SHORT-NAME)}

**quired by module J1939Dcm** d

<span id="page-74-0"></span>**8.7.4.2 DataCondition**

*Description* –

<span id="page-74-1"></span>**8.7.4.3 ModeCondition**

**quired by module J1939Dcm** d

*Name* DataCondition\_{ModeCondition}

[tion](#page-74-3) for each [J1939DcmSwcModeRef](#page-111-1).

*Name* ModeCondition\_{ModeCondition}

**quired by module J1939Dcm** d

*Kind* RequiredPort

*Description* –

c

c

<span id="page-74-2"></span>*Name* J1939Dcm\_CalibrationInformation

4

76 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

ModeCondition = {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/

*Variation* ({ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmProcessingConditions/J1939DcmMode

Condition/J1939DcmSwcModeRef)} != NULL)

J1939DcmModeCondition.SHORT-NAME)}

c

<span id="page-76-0"></span>**9 Sequence Diagrams**

This version of the J1939 SWS does not include sequence diagrams.

77 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-77-0"></span>**10 Configuration Specification**

<span id="page-77-1"></span>**10.1 Containers and Configuration Parameters**

[\[21,](#page-12-3) SWS BSW General].

described in chapters [7](#page-17-2) and [8.](#page-47-0)

[J1939Dcm](#page-9-10).

[J1939Dcm](#page-9-10).

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the section 10.1 "Introduction to configuration specification" in [\[18,](#page-11-19) SWS BSW General]. For details about published information of the [J1939 Diagnostic Com](#page-9-7)[munication Manager](#page-9-7) module, refer to the section 10.3 "Published Information" in

The [Section](#page-77-1) [10.1](#page-77-1) specifies the structure (containers) and the parameters of the module

The following subsections summarize all configuration parameters of the [J1939 Di](#page-9-7)[agnostic Communication Manager](#page-9-7). The detailed meaning of the parameters is

Some of these containers and parameters are derived from classes and attributes of the [\[24,](#page-12-6) TPS System Template], which also contains the rules for these derivations.

The following pictures show an overview of the configuration parameters available for

78 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

defaultValue = false J1939DcmDevErrorDetect:

+parameter

J1939DcmMaxDTCsPerMainFunction: EcucIntegerParamDef

+parameter

J1939DcmMaxFreezeFramesPerMainFunction: EcucIntegerParamDef

J1939DcmMaxRatiosPerMainFunction: EcucIntegerParamDef

> J1939DcmCommonBufferSize: EcucIntegerParamDef

J1939DcmDM01BufferSize: EcucIntegerParamDef

J1939DcmDM01MaxDTCs: EcucIntegerParamDef

J1939DcmDM35BufferSize: EcucIntegerParamDef

EcucBooleanParamDef defaultValue = false

> min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 255 defaultValue = 20 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 J1939DcmGenericDMxSupport: EcucBooleanParamDef defaultValue = false J1939DcmMaxTransmitRetries: EcucIntegerParamDef

> min = 0 max = 255 defaultValue = 10

+parameter

**Figure 10.1: Module Configuration**

79 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+parameter

+parameter

+parameter

J1939Dcm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

J1939DcmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

Manager for SAE J1939 AUTOSAR CP R24-11

> J1939DcmVersionInfoApi: EcucBooleanParamDef

J1939DcmMainFunctionPeriod: EcucFloatParamDef

> max = INF min = 0

J1939DcmNode: EcucParamConfContainerDef

J1939DcmChannel: EcucParamConfContainerDef

J1939DcmProcessingConditions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

**Figure 10.2: Configuration Set**

80 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmConfigSet: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+parameter

EcucEnumerationLiteralDef

+destination

J1939DCM\_J1922: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_1: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_2: EcucEnumerationLiteralDef

J1939DCM\_ISO9141: EcucEnumerationLiteralDef

J1939DCM\_J1850: EcucEnumerationLiteralDef

J1939DCM\_OTHER: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_3: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

**Figure 10.3: Configuration of Channels**

81 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+literal

J1939DCM\_J1939\_NETWORK\_4: EcucEnumerationLiteralDef

J1939DCM\_PROPRIETARY\_NETWORK\_1: EcucEnumerationLiteralDef

J1939DCM\_PROPRIETARY\_NETWORK\_2: EcucEnumerationLiteralDef

J1939DcmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmComMChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucEnumerationParamDef J1939DCM\_J1587:

+literal

+literal

+literal

+literal

+literal

J1939DcmBusType:

+parameter

+reference

Manager for SAE J1939 AUTOSAR CP R24-11

> ComMChannelId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

J1939NmNodeId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true (from J1939Nm)

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmServiceOnlyDTCsMemoryDestinationRef: EcucReferenceDef

J1939DcmNodeRmUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmDemClientRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmGenericDMxRequestFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmGenericDMxTxConfirmationFunction: EcucFunctionNameDef

J1939DcmGenericDMxCopyRxDataFunction: EcucFunctionNameDef

**Figure 10.4: Configuration of Nodes - Part 1**

82 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+reference

+reference

+reference

+parameter

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmSPNsInDataStream: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = \* min = 0 max = 524287

(from J1939Nm)

+destination

+parameter

+destination

DemUserDefinedMemory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 30

(from Dem)

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

(from J1939Rm)

lowerMultiplicity = 1 upperMultiplicity = 255 (from Dem)

DemClient: EcucParamConfContainerDef

J1939DcmGenericDMxCopyTxDataFunction: EcucFunctionNameDef

J1939DcmGenericDMxStartOfReceptionFunction: EcucFunctionNameDef

J1939DcmGenericDMxRxIndicationFunction: EcucFunctionNameDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+destination

+destination

J1939DcmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmRxPduId: EcucIntegerParamDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939DcmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

J1939DcmTxPduId: EcucIntegerParamDef

J1939DcmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+destination

+destination

J1939DcmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

J1939DcmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.5: Configuration of Nodes - Part 2**

83 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+subContainer

+subContainer

J1939DCM\_DM02\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM04\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM06\_SUPPORT: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

J1939DCM\_DM12\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM14\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

**Figure 10.6: Configuration of Diagnostic Messages - Part 1**

84 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM16\_SUPPORT: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

J1939DCM\_DM20\_SUPPORT:

J1939DCM\_DM22\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM18\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM24\_SUPPORT:

J1939DCM\_DM26\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM28\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM57\_SUPPORT: EcucEnumerationLiteralDef

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmDmxSupport: EcucEnumerationParamDef

+parameter

EcucEnumerationLiteralDef J1939DCM\_DM08\_SUPPORT:

EcucEnumerationLiteralDef J1939DCM\_DM10\_SUPPORT:

EcucEnumerationLiteralDef J1939DCM\_DM21\_SUPPORT:

EcucEnumerationLiteralDef J1939DCM\_DM25\_SUPPORT:

J1939DCM\_DM01\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM03\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM05\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM07\_SUPPORT:

J1939DCM\_DM09\_SUPPORT:

J1939DCM\_DM11\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM13\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM15\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM19\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM17\_SUPPORT: EcucEnumerationLiteralDef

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

+literal

+literal

+literal

EcucEnumerationLiteralDef

J1939DCM\_DM23\_SUPPORT: EcucEnumerationLiteralDef

EcucEnumerationLiteralDef

J1939DCM\_DM27\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM51\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM53\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM55\_SUPPORT: EcucEnumerationLiteralDef

Manager for SAE J1939 AUTOSAR CP R24-11

> J1939DCM\_DM29\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM31\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM35\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM37\_SUPPORT: EcucEnumerationLiteralDef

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

J1939DCM\_DM39\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM41\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM43\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM45\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM47\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM33\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM30\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM49\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM32\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM34\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

J1939DCM\_DM36\_SUPPORT: EcucEnumerationLiteralDef

J1939DcmDmxSupport: EcucEnumerationParamDef

+parameter

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939DCM\_DM38\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM40\_SUPPORT: EcucEnumerationLiteralDef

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

J1939DcmDiagnosticMessageModeRuleRef: EcucReferenceDef

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1

J1939DCM\_DM42\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM44\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM46\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM48\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM50\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM52\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM54\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM56\_SUPPORT: EcucEnumerationLiteralDef

**Figure 10.7: Configuration of Diagnostic Messages - Part 2**

85 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R24-11

J1939DcmModeRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_EQUALS: EcucEnumerationLiteralDef J1939DCM\_EQUALS\_NOT: EcucEnumerationLiteralDef J1939DCM\_GREATER\_THAN: EcucEnumerationLiteralDef

J1939DCM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef J1939DCM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef

J1939DCM\_LESS\_THAN: EcucEnumerationLiteralDef

J1939DCM\_AND: EcucEnumerationLiteralDef J1939DCM\_OR: EcucEnumerationLiteralDef

J1939DcmModeRuleNrcValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 1 max = 255

+literal

+parameter

+literal

J1939DcmModeCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+destination

J1939DcmConditionType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939DcmLogicalOperator: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.8: Configuration of Processing Conditions - Part 1**

86 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+parameter

+reference

+destination

+subContainer

J1939DcmArgumentRef: EcucChoiceReferenceDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

J1939DcmProcessingConditions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> J1939DcmModeRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+choice

+parameter

+parameter

+parameter

J1939DcmSwcSRDataElementPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmSwcSRDataElementPrimitiveValue: EcucIntegerParamDef

J1939DcmSwcSRDataElementArrayElementIndex: EcucIntegerParamDef

J1939DcmSwcSRDataElementArrayElementValue: EcucIntegerParamDef

> --

-

 -  - -

 

 -

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef

J1939DcmSwcModeRef: EcucInstanceReferenceDef

J1939DcmBswModeRef: EcucInstanceReferenceDef

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE P-PORT-PROTOTYPE MODE-DECLARATION-GROUP-PROTOTYPE

J1939DcmSubElementInDataElementInstance: EcucParamConfContainerDef

+reference

J1939DcmDataElementInstanceRef: EcucInstanceReferenceDef

J1939DcmSubElementInDataElementInstanceRef: EcucInstanceReferenceDef

J1939DcmSubElementInImplDataElementInstanceRef: EcucInstanceReferenceDef

**Figure 10.9: Configuration of Processing Conditions - Part 2**

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

**Figure 10.10: Configuration of External Data Element Class**

87 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

+reference

+choice

J1939DcmProcessingConditions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> J1939DcmModeCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

destinationType = MODE-DECLARATION

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

J1939DcmSubElementInImplDataElementInstance: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+choice

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

destinationType = MODE-DECLARATION

destinationContext = MODE-DECLARATION-GROUP-PROTOTYPE

J1939DcmSwcSRDataElementRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+subContainer

J1939DcmSwcSRDataElementValue: EcucChoiceContainerDef

J1939DcmSwcSRDataElementArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

J1939DcmSwcSRDataElementArrayElement: EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-87-3"></span><span id="page-87-2"></span>containers of the AUTOSAR J1939Dcm module.

<span id="page-87-0"></span>**10.1.1 J1939Dcm**

**Included Containers**

c

**General** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Module Name** J1939Dcm

**Post-Build Variant Support** true

<span id="page-87-1"></span>**10.1.2 J1939DcmGeneral**

**Container Name** J1939DcmGeneral **Parent Container** [J1939Dcm](#page-87-3)

**Description** The SAE J1939 Dcm module

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_J1939Dcm\_00005] Definition of EcucModuleDef J1939Dcm** d

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[J1939DcmConfigSet](#page-93-2) 1 This container contains the configuration parameters and sub

[J1939DcmGeneral](#page-87-2) 1 Contains the general configuration parameters of the module.

**[ECUC\_J1939Dcm\_00001] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** Contains the general configuration parameters of the module.

**Parameter Name Multiplicity ECUC ID**

[J1939DcmCommonBufferSize](#page-88-1) 1 [\[ECUC\\_J1939Dcm\\_00040\]](#page-88-3) [J1939DcmDevErrorDetect](#page-88-0) 1 [\[ECUC\\_J1939Dcm\\_00003\]](#page-88-4) [J1939DcmDM01BufferSize](#page-88-2) 0..1 [\[ECUC\\_J1939Dcm\\_00041\]](#page-88-5) [J1939DcmDM01MaxDTCs](#page-89-0) 0..1 [\[ECUC\\_J1939Dcm\\_00050\]](#page-89-2) [J1939DcmDM35BufferSize](#page-89-1) 0..1 [\[ECUC\\_J1939Dcm\\_00073\]](#page-89-3) [J1939DcmGenericDMxSupport](#page-90-0) 1 [\[ECUC\\_J1939Dcm\\_00081\]](#page-90-2) [J1939DcmMainFunctionPeriod](#page-90-1) 1 [\[ECUC\\_J1939Dcm\\_00004\]](#page-90-3) [J1939DcmMaxDTCsPerMainFunction](#page-91-0) 0..1 [\[ECUC\\_J1939Dcm\\_00006\]](#page-91-2) [J1939DcmMaxFreezeFramesPerMainFunction](#page-91-1) 0..1 [\[ECUC\\_J1939Dcm\\_00007\]](#page-91-3) [J1939DcmMaxRatiosPerMainFunction](#page-92-1) 0..1 [\[ECUC\\_J1939Dcm\\_00008\]](#page-92-2) [J1939DcmMaxTransmitRetries](#page-92-0) 1 [\[ECUC\\_J1939Dcm\\_00088\]](#page-92-3) [J1939DcmVersionInfoApi](#page-92-4) 1 [\[ECUC\\_J1939Dcm\\_00002\]](#page-92-5)

88 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-88-3"></span>**[ECUC\_J1939Dcm\_00040] Definition of EcucIntegerParamDef J1939DcmCom-**

**Description** Size of common buffer (in Bytes). The buffer size should be as large as the longest

**Pre-compile time** X All Variants

<span id="page-88-1"></span>command or response message.

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-88-4"></span>**[ECUC\_J1939Dcm\_00003] Definition of EcucBooleanParamDef J1939DcmDevEr-**

<span id="page-88-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-88-5"></span>**[ECUC\_J1939Dcm\_00041] Definition of EcucIntegerParamDef J1939Dcm**

**Description** Size of DM01 buffer (in Bytes). The buffer size should be as large as the longest DM01

<span id="page-88-2"></span>5

89 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

response message.

**Pre-compile time** X All Variants

**monBufferSize** d

**Parameter Name** J1939DcmCommonBufferSize

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**DM01BufferSize** d

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**rorDetect** d

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmDevErrorDetect **Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucBooleanParamDef

**Parameter Name** J1939DcmDM01BufferSize **Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-89-2"></span>**[ECUC\_J1939Dcm\_00050] Definition of EcucIntegerParamDef J1939Dcm**

**Pre-compile time** X All Variants

SUPPORT for at least one J1939DcmDiagnosticMessageSupport.

**Description** Configuration value of limitation of maximum DTCs to be reported in the DM01

**Link time** –

**Post-build time** –

<span id="page-89-3"></span>**[ECUC\_J1939Dcm\_00073] Definition of EcucIntegerParamDef J1939Dcm**

**Description** Size of DM35 buffer (in Bytes). The buffer size should be as large as the longest DM35

<span id="page-89-1"></span>5

90 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

response message.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

SUPPORT for at least one J1939DcmDiagnosticMessageSupport.

dependency: Shall be present if J1939DcmDmxSupport is set to J1939DCM\_DM01\_

dependency: Shall be present if J1939DcmDmxSupport is set to J1939DCM\_DM01\_

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmDM01MaxDTCs **Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

<span id="page-89-0"></span>message.

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**DM01MaxDTCs** d

**Value Configuration Class**

**DM35BufferSize** d

**Multiplicity** 0..1

**Range** 1 .. 65535

**Multiplicity** 0..1

**Range** 1 .. 255 **Default value** 20 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmDM35BufferSize **Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-90-2"></span>**[ECUC\_J1939Dcm\_00081] Definition of EcucBooleanParamDef J1939Dcm**

Unsupported DMx messages are ignored/rejected.

**Pre-compile time** X All Variants

<span id="page-90-0"></span>J1939Dcm. True: Unsupported DMx messages are handled by a CDD. False:

**Description** Switches the support for all DMx messages that are not directly implemented in

**Link time** –

**Post-build time** –

**Post-build time** –

5

91 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-90-3"></span>**[ECUC\_J1939Dcm\_00004] Definition of EcucFloatParamDef J1939DcmMain**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-90-1"></span>VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmGenericDMxSupport

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucBooleanParamDef

**Parameter Name** J1939DcmMainFunctionPeriod

**Description** Call cycle in seconds of J1939Dcm\_MainFunction.

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**GenericDMxSupport** d

**Multiplicity** 1

**Value Configuration Class**

**FunctionPeriod** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

<span id="page-91-0"></span>4

<span id="page-91-2"></span>**[ECUC\_J1939Dcm\_00006] Definition of EcucIntegerParamDef J1939DcmMax**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-91-1"></span>**Post-build time** –

**Description** Maximum threshold of FreezeFrames filtered in a single MainFunction cycle.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

92 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-91-3"></span>**[ECUC\_J1939Dcm\_00007] Definition of EcucIntegerParamDef J1939DcmMax**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Maximum threshold of DTCs filtered in a single MainFunction cycle.

**Scope / Dependency** scope: ECU

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

**Parameter Name** J1939DcmMaxDTCsPerMainFunction

**DTCsPerMainFunction** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**FreezeFramesPerMainFunction** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

**Parameter Name** J1939DcmMaxFreezeFramesPerMainFunction

c

c

c

<span id="page-92-2"></span>**[ECUC\_J1939Dcm\_00008] Definition of EcucIntegerParamDef J1939DcmMaxRa-**

<span id="page-92-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-92-3"></span>**[ECUC\_J1939Dcm\_00088] Definition of EcucIntegerParamDef J1939DcmMax**

**Description** Maximum number of retries to send a diagnostic message in case PduR\_J1939Dcm

**Link time** –

**Post-build time** –

**Description** Pre-processor switch for enabling version info API support.

<span id="page-92-5"></span>**[ECUC\_J1939Dcm\_00002] Definition of EcucBooleanParamDef J1939DcmVer-**

<span id="page-92-4"></span>5

93 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

<span id="page-92-0"></span>Transmit returns E\_NOT\_OK.

**Description** Maximum threshold of Ratios filtered in a single MainFunction cycle.

**tiosPerMainFunction** d

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**TransmitRetries** d

c

c

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmMaxTransmitRetries

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**sionInfoApi** d

**Range** 0 .. 255 **Default value** 10 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmVersionInfoApi **Parent Container** [J1939DcmGeneral](#page-87-2)

**Parameter Name** J1939DcmMaxRatiosPerMainFunction

**Parent Container** [J1939DcmGeneral](#page-87-2)

**Type** EcucIntegerParamDef

4

**Link time** –

**Post-build time** –

**[ECUC\_J1939Dcm\_00009] Definition of EcucParamConfContainerDef J1939Dcm**

0..1 This container defines the source of data in a provided port

port which shall be written.

functionality of the J1939Dcm

[J1939DcmNode](#page-95-1) 1..\* Contains the parameters for the support of a logical J1939 node. [J1939DcmProcessingConditions](#page-107-1) 0..1 This container contains the configuration for mode arbitration

**[ECUC\_J1939Dcm\_00011] Definition of EcucParamConfContainerDef J1939Dcm**

94 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

which shall be read respectively the target of data in a required

This container shall contain either one J1939DcmSubElementIn DataElementInstance OR J1939DcmDataElementInstance OR J1939DcmSubElementInImplDataElementInstance reference.

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-93-2"></span>AUTOSAR J1939Dcm module.

[J1939DcmChannel](#page-94-1) 1..\* Contains the J1939DcmChannel parameters.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

c

**ConfigSet** d

**Configuration Parameters**

**No Included Parameters**

[J1939DcmDspExternalSRData](#page-116-1)

<span id="page-93-1"></span>**10.1.4 J1939DcmChannel**

**Included Containers**

[ElementClass](#page-116-1)

**Channel** d

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-93-0"></span>**10.1.3 J1939DcmConfigSet**

**Container Name** J1939DcmConfigSet

**Parent Container** [J1939Dcm](#page-87-3)

**Type** EcucBooleanParamDef

<span id="page-94-1"></span>**Container Name** J1939DcmChannel **Parent Container** [J1939DcmConfigSet](#page-93-2)

**Parameter Name** J1939DcmBusType **Parent Container** [J1939DcmChannel](#page-94-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

**Description** Identifies the communication port

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**BusType** d

**Range**

**Description** Contains the J1939DcmChannel parameters.

**Parameter Name Multiplicity ECUC ID**

[J1939DcmBusType](#page-94-0) 1 [\[ECUC\\_J1939Dcm\\_00039\]](#page-94-2) [J1939DcmComMChannelRef](#page-95-2) 1 [\[ECUC\\_J1939Dcm\\_00038\]](#page-95-3)

<span id="page-94-2"></span>**[ECUC\_J1939Dcm\_00039] Definition of EcucEnumerationParamDef J1939Dcm**

J1939DCM\_PROPRIETARY\_

J1939DCM\_PROPRIETARY\_

**Link time** –

**Post-build time** –

95 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

NETWORK\_1

NETWORK\_2

<span id="page-94-0"></span>J1939DCM\_ISO9141 Identifies the ISO 9141 communications port. J1939DCM\_J1587 Identifies the J1587 communication port. J1939DCM\_J1850 Identifies the J1850 communication port. J1939DCM\_J1922 Identifies the J1922 communication port.

J1939DCM\_J1939\_NETWORK\_1 Identifies the J1939 Network #1, Primary Vehicle

J1939DCM\_J1939\_NETWORK\_2 Identifies the J1939 Network #2 communication port. J1939DCM\_J1939\_NETWORK\_3 Identifies the J1939 Network #3 communication port. J1939DCM\_J1939\_NETWORK\_4 Identifies the J1939 Network #4 communication port. J1939DCM\_OTHER Identifies the "Other, Manufacture Specified Port" communication port.

Network communication port.

Identifies the Proprietary Network #1

Identifies the Proprietary Network #2

communication port.

communication port.

<span id="page-95-3"></span>**[ECUC\_J1939Dcm\_00038] Definition of EcucReferenceDef J1939DcmCom**

**[ECUC\_J1939Dcm\_00010] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** Contains the parameters for the support of a logical J1939 node.

[J1939DcmGenericDMxCopyRxDataFunction](#page-96-1) 0..1 [\[ECUC\\_J1939Dcm\\_00086\]](#page-96-2) [J1939DcmGenericDMxCopyTxDataFunction](#page-96-0) 0..1 [\[ECUC\\_J1939Dcm\\_00083\]](#page-96-3) [J1939DcmGenericDMxRequestFunction](#page-97-0) 0..1 [\[ECUC\\_J1939Dcm\\_00082\]](#page-97-2) [J1939DcmGenericDMxRxIndicationFunction](#page-97-1) 0..1 [\[ECUC\\_J1939Dcm\\_00087\]](#page-97-3) [J1939DcmGenericDMxStartOfReceptionFunction](#page-98-1) 0..1 [\[ECUC\\_J1939Dcm\\_00085\]](#page-98-2) [J1939DcmGenericDMxTxConfirmationFunction](#page-98-0) 0..1 [\[ECUC\\_J1939Dcm\\_00084\]](#page-98-3) [J1939DcmSPNsInDataStream](#page-99-0) 0..\* [\[ECUC\\_J1939Dcm\\_00047\]](#page-99-3) [J1939DcmDemClientRef](#page-99-1) 1 [\[ECUC\\_J1939Dcm\\_00072\]](#page-99-4) [J1939DcmNmNodeRef](#page-99-2) 1 [\[ECUC\\_J1939Dcm\\_00013\]](#page-99-5) [J1939DcmNodeRmUserRef](#page-100-1) 1 [\[ECUC\\_J1939Dcm\\_00049\]](#page-100-2) [J1939DcmServiceOnlyDTCsMemoryDestinationRef](#page-100-0) 0..1 [\[ECUC\\_J1939Dcm\\_00051\]](#page-100-3)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-95-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-95-1"></span>**Post-build time** X VARIANT-POST-BUILD

1..\* Contains parameters to configure the diagnostic message

support

96 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**MChannelRef** d

**Parameter Name** J1939DcmComMChannelRef

**Description** Reference to the ComMChannel.

**Type** Symbolic name reference to ComMChannel

**Parent Container** [J1939DcmChannel](#page-94-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Container Name** J1939DcmNode **Parent Container** [J1939DcmConfigSet](#page-93-2)

**Value Configuration Class**

<span id="page-95-0"></span>**10.1.5 J1939DcmNode**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[Support](#page-101-1)

c

[J1939DcmDiagnosticMessage](#page-101-1)

c

**Node** d

<span id="page-96-2"></span>**[ECUC\_J1939Dcm\_00086] Definition of EcucFunctionNameDef J1939Dcm**

**Description** Provides part of the data of an unsupported DMx message. Required if J1939Dcm

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-96-3"></span>**[ECUC\_J1939Dcm\_00083] Definition of EcucFunctionNameDef J1939Dcm**

**Description** Requests to provide part of the data of an unsupported DMx message, following a call

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

97 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-96-0"></span>to J1939Dcm\_GenericDMxTransmit. Required if J1939DcmGenericDMxSupport is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-96-1"></span>GenericDMxSupport is enabled.

**GenericDMxCopyRxDataFunction** d

**Parent Container** [J1939DcmNode](#page-95-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**GenericDMxCopyTxDataFunction** d

**Parent Container** [J1939DcmNode](#page-95-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** J1939DcmGenericDMxCopyTxDataFunction

enabled.

**Value Configuration Class**

c

c

**Parameter Name** J1939DcmGenericDMxCopyRxDataFunction

<span id="page-97-2"></span>**[ECUC\_J1939Dcm\_00082] Definition of EcucFunctionNameDef J1939Dcm**

**Description** Indicates the reception of a request for an unsupported DMx message. Required if J1939DcmGenericDMxSupport is enabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-97-3"></span>**[ECUC\_J1939Dcm\_00087] Definition of EcucFunctionNameDef J1939Dcm**

**Description** Confirms complete reception of an unsupported DMx message. Required if J1939Dcm

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-97-1"></span>GenericDMxSupport is enabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

98 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-97-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**GenericDMxRequestFunction** d

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**GenericDMxRxIndicationFunction** d

**Parent Container** [J1939DcmNode](#page-95-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** J1939DcmGenericDMxRxIndicationFunction

**Value Configuration Class**

c

c

**Parent Container** [J1939DcmNode](#page-95-1)

**Type** EcucFunctionNameDef

**Parameter Name** J1939DcmGenericDMxRequestFunction

<span id="page-98-2"></span>**[ECUC\_J1939Dcm\_00085] Definition of EcucFunctionNameDef J1939Dcm**

**Description** Indicates reception of an unsupported DMx message. Required if J1939DcmGeneric

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_J1939Dcm\_00084] Definition of EcucFunctionNameDef J1939Dcm**

**Description** Confirms transmission of an unsupported DMx message. Required if J1939Dcm

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

99 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-98-0"></span>GenericDMxSupport is enabled.

**GenericDMxStartOfReceptionFunction** d

**Type** EcucFunctionNameDef

**Parent Container** [J1939DcmNode](#page-95-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**GenericDMxTxConfirmationFunction** d

**Parent Container** [J1939DcmNode](#page-95-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** J1939DcmGenericDMxTxConfirmationFunction

**Value Configuration Class**

c

c

**Parameter Name** J1939DcmGenericDMxStartOfReceptionFunction

<span id="page-98-1"></span>DMxSupport is enabled.

<span id="page-99-3"></span>**[ECUC\_J1939Dcm\_00047] Definition of EcucIntegerParamDef J1939DcmSPNsIn**

<span id="page-99-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Post-build time** –

<span id="page-99-5"></span>**[ECUC\_J1939Dcm\_00013] Definition of EcucReferenceDef J1939DcmNmNode**

<span id="page-99-2"></span>5

100 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-99-4"></span>**[ECUC\_J1939Dcm\_00072] Definition of EcucReferenceDef J1939DcmDemClient**

<span id="page-99-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**DataStream** d

**Parameter Name** J1939DcmSPNsInDataStream

**Description** Defines the SPNs available in data stream for use in DM24.

**Parent Container** [J1939DcmNode](#page-95-1)

**Range** 0 .. 524287

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmNmNodeRef **Parent Container** [J1939DcmNode](#page-95-1)

**Description** Reference to the corresponding J1939Nm node.

**Type** Symbolic name reference to J1939NmNode

**Parameter Name** J1939DcmDemClientRef **Parent Container** [J1939DcmNode](#page-95-1)

**Description** Reference to the corresponding Dem Client.

**Type** Symbolic name reference to DemClient

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

**Ref** d

VARIANT-POST-BUILD

4

<span id="page-100-2"></span>**[ECUC\_J1939Dcm\_00049] Definition of EcucReferenceDef J1939DcmNodeRm**

<span id="page-100-3"></span>**[ECUC\_J1939Dcm\_00051] Definition of EcucReferenceDef J1939DcmService**

**Description** Reference to the user defined memory used for the Service Only DTCs handled by

**Link time** –

**Post-build time** –

101 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

dependency: The referenced event memory shall be assigned to the DemEvent MemorySet of the DemClient referenced by J1939DcmDemClientRef.

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-100-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmNodeRmUserRef

**Description** Reference to the J1939RmUser used by J1939Dcm.

**Parameter Name** J1939DcmServiceOnlyDTCsMemoryDestinationRef

**Type** Symbolic name reference to DemUserDefinedMemory

<span id="page-100-0"></span>DM53, DM54, and DM55.

**Type** Symbolic name reference to J1939RmDcmUser

**Parent Container** [J1939DcmNode](#page-95-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**OnlyDTCsMemoryDestinationRef** d

**Parent Container** [J1939DcmNode](#page-95-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

c

**UserRef** d

<span id="page-101-1"></span>This PDU consumes meta data items of type CAN\_ID\_32 for

This PDU produces meta data items of type CAN\_ID\_32 for PDUs transmitted via CanIf, and of type SOURCE\_

ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8 for

ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8 for

PDUs received from CanIf, and of type SOURCE\_

PDUs received from J1939Tp.

<span id="page-101-2"></span>PDUs transmitted via J1939Tp.

J1939DCM\_DM01\_SUPPORT DM01: Active Diagnostic Trouble Codes J1939DCM\_DM02\_SUPPORT DM02: Previously Active Diagnostic Trouble Codes J1939DCM\_DM03\_SUPPORT DM03: Diagnostic Data Clear/Reset for

J1939DCM\_DM04\_SUPPORT DM04: Freeze Frame Parameters J1939DCM\_DM05\_SUPPORT DM05: Diagnostic Readiness 1

J1939DCM\_DM06\_SUPPORT DM06: Emission Related Pending DTCs

<span id="page-101-3"></span>Previously Active DTCs

<span id="page-101-0"></span>**10.1.6 J1939DcmDiagnosticMessageSupport**

**Container Name** J1939DcmDiagnosticMessageSupport

**DiagnosticMessageSupport** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**DmxSupport** d

**Range**

**Parameter Name** J1939DcmDmxSupport

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Parent Container** [J1939DcmDiagnosticMessageSupport](#page-101-1)

**Description** This parameter is used to identify the actual DMx message.

c

**Parent Container** [J1939DcmNode](#page-95-1)

**[ECUC\_J1939Dcm\_00014] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** Contains parameters to configure the diagnostic message support

[J1939DcmDmxSupport](#page-101-2) 1 [\[ECUC\\_J1939Dcm\\_00042\]](#page-101-4) [J1939DcmDiagnosticMessageModeRuleRef](#page-103-0) 0..1 [\[ECUC\\_J1939Dcm\\_00070\]](#page-103-1) [J1939DcmDiagnosticMessageSupportChannelRef](#page-104-1) 1 [\[ECUC\\_J1939Dcm\\_00048\]](#page-104-2)

[J1939DcmRxPdu](#page-104-3) 0..1 Contains parameters to configure the J1939DcmRxPdu.

[J1939DcmTxPdu](#page-106-1) 0..1 Contains parameters to configure the J1939DcmTxPdu.

<span id="page-101-4"></span>**[ECUC\_J1939Dcm\_00042] Definition of EcucEnumerationParamDef J1939Dcm**

5

102 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

J1939DCM\_DM07\_SUPPORT DM07: Command Non-continuously Monitored Test J1939DCM\_DM08\_SUPPORT DM08: Test Results for Non-continuously

J1939DCM\_DM10\_SUPPORT DM10: Non-continuously Monitored System Test Identifiers Support

J1939DCM\_DM11\_SUPPORT DM11: Diagnostic Data Clear/Reset for Active DTCs J1939DCM\_DM12\_SUPPORT DM12: Emissions Related Active DTCs

J1939DCM\_DM09\_SUPPORT DM09: Oxygen Sensor Test Results

J1939DCM\_DM13\_SUPPORT DM13: Stop Start Broadcast J1939DCM\_DM14\_SUPPORT DM14: Memory Access Request J1939DCM\_DM15\_SUPPORT DM15: Memory Access Response J1939DCM\_DM16\_SUPPORT DM16: Binary Data Transfer J1939DCM\_DM17\_SUPPORT DM17: Boot Load Data J1939DCM\_DM18\_SUPPORT DM18: Data Security

J1939DCM\_DM19\_SUPPORT DM19: Calibration Information J1939DCM\_DM20\_SUPPORT DM20: Monitor Performance Ratio J1939DCM\_DM21\_SUPPORT DM21: Diagnostic Readiness 2

J1939DCM\_DM25\_SUPPORT DM25: Expanded Freeze Frame J1939DCM\_DM26\_SUPPORT DM26: Diagnostic Readiness 3 J1939DCM\_DM27\_SUPPORT DM27: All Pending DTCs J1939DCM\_DM28\_SUPPORT DM28: Permanent DTCs J1939DCM\_DM29\_SUPPORT DM29: Regulated DTC Counts J1939DCM\_DM30\_SUPPORT DM30: Scaled Test Results J1939DCM\_DM31\_SUPPORT DM31: DTC to Lamp Association

J1939DCM\_DM24\_SUPPORT DM24: SPN Support

J1939DCM\_DM34\_SUPPORT DM34: NTE Status

J1939DCM\_DM35\_SUPPORT iDM35: Immediate Fault Status

J1939DCM\_DM41\_SUPPORT DM41: DTCs - A, Pending

5

103 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

J1939DCM\_DM22\_SUPPORT DM22: Individual Clear/Reset of Active and

J1939DCM\_DM32\_SUPPORT DM32: Regulated Exhaust Emission Level Exceedance J1939DCM\_DM33\_SUPPORT DM33: Emission Increasing Auxiliary Emission

J1939DCM\_DM36\_SUPPORT DM36: Harmonized Roadworthiness - Vehicle (HRWV) J1939DCM\_DM37\_SUPPORT DM37: Harmonized Roadworthiness - System (HRWS)

J1939DCM\_DM38\_SUPPORT DM38: Harmonized Global Regulation

J1939DCM\_DM39\_SUPPORT DM39: Harmonized Cumulative Continuous

J1939DCM\_DM42\_SUPPORT DM42: DTCs - A, Confirmed and Active J1939DCM\_DM43\_SUPPORT DM43: DTCs - A, Previously Active J1939DCM\_DM44\_SUPPORT DM44: DTCs - B1, Pending

J1939DCM\_DM40\_SUPPORT DM40: Harmonized B1 Failure Counts (HB1C)

J1939DCM\_DM23\_SUPPORT DM23: Emission Related Previously Active DTCs

<span id="page-102-0"></span>Previously Active DTC

Control Device Active Time

Description (HGRD)

Malfunction Indicator - System (HCMI)

Monitored Systems

4

4

J1939DCM\_DM45\_SUPPORT DM45: DTCs - B1, Confirmed and Active J1939DCM\_DM46\_SUPPORT DM46: DTCs - B1, Previously Active

J1939DCM\_DM48\_SUPPORT DM48: DTCs - B2, Confirmed and Active J1939DCM\_DM49\_SUPPORT DM49: DTCs - B2, Previously Active

J1939DCM\_DM51\_SUPPORT DM51: DTCs - C, Confirmed and Active J1939DCM\_DM52\_SUPPORT DM52: DTCs - C, Previously Active J1939DCM\_DM53\_SUPPORT DM53: Active Service Only DTCs

J1939DCM\_DM54\_SUPPORT DM54: Previously Active Service Only DTCs

Information

J1939DCM\_DM55\_SUPPORT DM55: Clear All Service Only DTCs J1939DCM\_DM56\_SUPPORT DM56: Engine Emissions Certification

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

<span id="page-103-0"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

J1939DCM\_DM47\_SUPPORT DM47: DTCs - B2, Pending

J1939DCM\_DM50\_SUPPORT DM50: DTCs - C, Pending

J1939DCM\_DM57\_SUPPORT DM57: OBD Information

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-103-1"></span>**[ECUC\_J1939Dcm\_00070] Definition of EcucReferenceDef J1939DcmDiagnostic**

**Description** Reference to a J1939DcmModeRule which controls the execution of a Diagnostic

**Post-build time** –

**Post-build time** –

104 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmDiagnosticMessageModeRuleRef **Parent Container** [J1939DcmDiagnosticMessageSupport](#page-101-1)

Message.

**Type** Reference to [J1939DcmModeRule](#page-108-1)

**Value Configuration Class**

**MessageModeRuleRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-104-1"></span>VARIANT-POST-BUILD

<span id="page-104-2"></span>**[ECUC\_J1939Dcm\_00048] Definition of EcucReferenceDef J1939DcmDiagnostic**

**Description** Reference to J1939DcmChannel for which this diagnostic message is supported.

**Post-build time** –

**[ECUC\_J1939Dcm\_00046] Definition of EcucParamConfContainerDef J1939Dcm**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-104-3"></span>This PDU consumes meta data items of type CAN\_ID\_32 for PDUs received from Can If, and of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8

**Parameter Name** J1939DcmDiagnosticMessageSupportChannelRef

**Parent Container** [J1939DcmDiagnosticMessageSupport](#page-101-1)

**Type** Reference to [J1939DcmChannel](#page-94-1)

**MessageSupportChannelRef** d

**Multiplicity** 1

<span id="page-104-0"></span>**10.1.7 J1939DcmRxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

c

**RxPdu** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** J1939DcmRxPdu

**Parent Container** [J1939DcmDiagnosticMessageSupport](#page-101-1)

**Description** Contains parameters to configure the J1939DcmRxPdu.

**Parameter Name Multiplicity ECUC ID**

for PDUs received from J1939Tp.

[J1939DcmRxPduId](#page-105-1) 1 [\[ECUC\\_J1939Dcm\\_00016\]](#page-105-2) [J1939DcmRxPduRef](#page-105-3) 1 [\[ECUC\\_J1939Dcm\\_00017\]](#page-105-4)

105 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-105-2"></span>**[ECUC\_J1939Dcm\_00016] Definition of EcucIntegerParamDef J1939DcmRxPdu**

<span id="page-105-1"></span>**Pre-compile time** X All Variants

**Description** The I-PDU identifier used for communication with PduR.

withAuto = true

**Description** Reference to the global Pdu element in the Ecuc module.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-105-4"></span>**[ECUC\_J1939Dcm\_00017] Definition of EcucReferenceDef J1939DcmRxPduRef**

**[ECUC\_J1939Dcm\_00045] Definition of EcucParamConfContainerDef J1939Dcm**

106 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-105-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Id** d

c

d

c

**TxPdu** d

**Parameter Name** J1939DcmRxPduId **Parent Container** [J1939DcmRxPdu](#page-104-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939DcmRxPduRef **Parent Container** [J1939DcmRxPdu](#page-104-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-105-0"></span>**10.1.8 J1939DcmTxPdu**

**Value Configuration Class**

<span id="page-106-1"></span>This PDU produces meta data items of type CAN\_ID\_32 for PDUs transmitted via Can If, and of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8

**Container Name** J1939DcmTxPdu

**Parameter Name** J1939DcmTxPduId **Parent Container** [J1939DcmTxPdu](#page-106-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** J1939DcmTxPduRef **Parent Container** [J1939DcmTxPdu](#page-106-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

c

d

**Parent Container** [J1939DcmDiagnosticMessageSupport](#page-101-1)

**Description** Contains parameters to configure the J1939DcmTxPdu.

**Parameter Name Multiplicity ECUC ID**

**Description** The I-PDU identifier used to identify the Tx message.

withAuto = true

**Description** Reference to the global Pdu element in the Ecuc module.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-106-4"></span>**[ECUC\_J1939Dcm\_00043] Definition of EcucReferenceDef J1939DcmTxPduRef**

<span id="page-106-3"></span>5

107 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

for PDUs transmitted via J1939Tp.

[J1939DcmTxPduId](#page-106-0) 1 [\[ECUC\\_J1939Dcm\\_00044\]](#page-106-2) [J1939DcmTxPduRef](#page-106-3) 1 [\[ECUC\\_J1939Dcm\\_00043\]](#page-106-4)

<span id="page-106-2"></span>**[ECUC\_J1939Dcm\_00044] Definition of EcucIntegerParamDef J1939DcmTxPdu**

<span id="page-106-0"></span>**Pre-compile time** X All Variants

an environmental conditions which can be used as argument in

Please note that the J1939Dcm acts as well as mode manager. Therefore the references J1939DcmSwcModeRef or one J1939DcmBswModeRef might point to provided Mode

DeclarationGroupPrototypes of the J1939Dcm itself as well as to provided ModeDeclarationGroupPrototypes of other Bsw

In case of a configured J1939DcmSwcModeRef or J1939Dcm BswModeRef only the J1939DcmConditionType J1939DCM\_ EQUALS or J1939DCM\_EQUALS\_NOT are applicable. In case of J1939DcmSwcSRDataElementRef all literals of

represents a logical expression with J1939DcmModeConditions

All arguments are processed with the operator defined by Dcm LogicalOperator, for instance: Argument\_A AND Argument\_B

One J1939DcmModeCondition shall contain either one J1939DcmSwcModeRef or one J1939DcmBswModeRef or one

4

**[ECUC\_J1939Dcm\_00052] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** This container contains the configuration for mode arbitration functionality of the

[J1939DcmModeCondition](#page-110-1) 1..\* This container contains the configuration of a mode condition or

[J1939DcmModeRule](#page-108-1) 1..\* This container contains the configuration of a mode rule which

108 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

AND Argument\_C

J1939DcmModeRules.

J1939DcmSwcSRDataElementRef.

Modules or software components.

J1939DcmConditionType are possible.

or other J1939DcmModeRules as arguments.

**Scope / Dependency** scope: local

**ProcessingConditions** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

<span id="page-107-0"></span>**10.1.9 J1939DcmProcessingConditions**

**Container Name** J1939DcmProcessingConditions

<span id="page-107-1"></span>J1939Dcm

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [J1939DcmConfigSet](#page-93-2)

c

**Link time** X VARIANT-LINK-TIME **Post-build time** X VARIANT-POST-BUILD

**[ECUC\_J1939Dcm\_00053] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** This container contains the configuration of a mode rule which represents a logical

[J1939DcmLogicalOperator](#page-108-2) 0..1 [\[ECUC\\_J1939Dcm\\_00054\]](#page-108-5) [J1939DcmModeRuleNrcValue](#page-109-1) 0..1 [\[ECUC\\_J1939Dcm\\_00056\]](#page-109-2) [J1939DcmArgumentRef](#page-109-0) 1..\* [\[ECUC\\_J1939Dcm\\_00055\]](#page-109-3)

<span id="page-108-5"></span>**[ECUC\_J1939Dcm\_00054] Definition of EcucEnumerationParamDef J1939Dcm**

**Description** This parameter specifies the logical operator to be used in the logical expression. If the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-108-4"></span><span id="page-108-3"></span>J1939DCM\_OR –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

109 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-108-2"></span>expression only consists of a single condition this parameter shall not be used.

instance: Argument\_A AND Argument\_B AND Argument\_C

<span id="page-108-1"></span>expression with J1939DcmModeConditions or other J1939DcmModeRules as

All arguments are processed with the operator defined by DcmLogicalOperator, for

<span id="page-108-0"></span>**10.1.10 J1939DcmModeRule**

**Container Name** J1939DcmModeRule

**Parent Container** [J1939DcmProcessingConditions](#page-107-1)

**Parameter Name** J1939DcmLogicalOperator **Parent Container** [J1939DcmModeRule](#page-108-1)

**Type** EcucEnumerationParamDef

**Range** J1939DCM\_AND –

arguments.

**Parameter Name Multiplicity ECUC ID**

**ModeRule** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**LogicalOperator** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-109-2"></span>**[ECUC\_J1939Dcm\_00056] Definition of EcucIntegerParamDef J1939DcmMode**

**Description** Optional parameter which defines the NRC to be sent in case the mode rule condition

**Post-build time** –

**Post-build time** –

<span id="page-109-3"></span>**[ECUC\_J1939Dcm\_00055] Definition of EcucChoiceReferenceDef J1939DcmAr-**

**Description** This is a choice reference either to a mode condition or a an other mode rule serving

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-109-0"></span>as sub-expression.

**Attributes:** requiresIndex=true

**Type** Choice reference to [ [J1939DcmModeCondition,](#page-110-1) [J1939DcmModeRule](#page-108-1) ]

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

110 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**RuleNrcValue** d

**Parameter Name** J1939DcmModeRuleNrcValue

<span id="page-109-1"></span>is not valid.

**Parent Container** [J1939DcmModeRule](#page-108-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**gumentRef** d

**Range** 1 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** J1939DcmArgumentRef **Parent Container** [J1939DcmModeRule](#page-108-1)

**[ECUC\_J1939Dcm\_00071] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** This container contains the configuration of a mode condition or an environmental

<span id="page-110-1"></span>conditions which can be used as argument in J1939DcmModeRules.

J1939DcmBswModeRef or one J1939DcmSwcSRDataElementRef.

One J1939DcmModeCondition shall contain either one J1939DcmSwcModeRef or one

In case of a configured J1939DcmSwcModeRef or J1939DcmBswModeRef only the J1939DcmConditionType J1939DCM\_EQUALS or J1939DCM\_EQUALS\_NOT are

In case of J1939DcmSwcSRDataElementRef all literals of J1939DcmConditionType

1 This container contains the configuration of a S/R compare

Please note that the J1939Dcm acts as well as mode manager. Therefore the references J1939DcmSwcModeRef or one J1939DcmBswModeRef might point to provided ModeDeclarationGroupPrototypes of the J1939Dcm itself as well as to provided ModeDeclarationGroupPrototypes of other Bsw Modules or software

<span id="page-110-0"></span>**10.1.11 J1939DcmModeCondition**

**Container Name** J1939DcmModeCondition **Parent Container** [J1939DcmProcessingConditions](#page-107-1)

components.

applicable.

are possible.

**Container Name Multiplicity Scope / Dependency**

<span id="page-110-2"></span>mode condition.

**Parameter Name** J1939DcmConditionType **Parent Container** [J1939DcmModeCondition](#page-110-1)

**Type** EcucEnumerationParamDef

**Range** J1939DCM\_EQUALS –

**Parameter Name Multiplicity ECUC ID**

[J1939DcmConditionType](#page-110-2) 1 [\[ECUC\\_J1939Dcm\\_00057\]](#page-110-5) [J1939DcmBswModeRef](#page-111-0) 0..1 [\[ECUC\\_J1939Dcm\\_00059\]](#page-111-6) [J1939DcmSwcModeRef](#page-111-1) 0..1 [\[ECUC\\_J1939Dcm\\_00058\]](#page-111-7) [J1939DcmSwcSRDataElementRef](#page-112-1) 0..1 [\[ECUC\\_J1939Dcm\\_00060\]](#page-112-3)

value.

<span id="page-110-5"></span>**[ECUC\_J1939Dcm\_00057] Definition of EcucEnumerationParamDef J1939Dcm**

**Description** This parameter specifies what kind of comparison that is made for the evaluation of the

<span id="page-110-4"></span><span id="page-110-3"></span>5

111 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

J1939DCM\_EQUALS\_NOT –

**ModeCondition** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

**ConditionType** d

**Multiplicity** 1

[Value](#page-112-2)

c

[J1939DcmSwcSRDataElement](#page-112-2)

4

**Pre-compile time** X All Variants

<span id="page-111-5"></span><span id="page-111-4"></span><span id="page-111-2"></span>–

<span id="page-111-0"></span>Please note that such ModeDeclarationGroupPrototype are owned by a Basic Software

J1939DCM\_GREATER\_OR\_

J1939DCM\_GREATER\_THAN – J1939DCM\_LESS\_OR\_EQUAL – J1939DCM\_LESS\_THAN –

**Link time** –

**Post-build time** –

<span id="page-111-6"></span>**[ECUC\_J1939Dcm\_00059] Definition of EcucInstanceReferenceDef J1939Dcm**

**Description** This parameter references a mode of a ModeDeclarationGroupPrototype provided by a Basic Software Module used for the condition.

Module Description in the role providedModeGroup.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

MODE-DECLARATION-GROUP-PROTOTYPE

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-111-7"></span>**[ECUC\_J1939Dcm\_00058] Definition of EcucInstanceReferenceDef J1939Dcm**

**Description** This parameter references a mode in a particular mode request port of a software component that is used for the condition.

<span id="page-111-1"></span>5

112 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Type** Instance reference to MODE-DECLARATION context:

<span id="page-111-3"></span>EQUAL

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Parameter Name** J1939DcmSwcModeRef **Parent Container** [J1939DcmModeCondition](#page-110-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SwcModeRef** d

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmBswModeRef **Parent Container** [J1939DcmModeCondition](#page-110-1)

**Value Configuration Class**

**BswModeRef** d

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-112-3"></span>**[ECUC\_J1939Dcm\_00060] Definition of EcucReferenceDef J1939DcmSwcSR-**

**Description** Reference to environmental conditions. It is possible to reference a S/R Receiver-Port

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-112-2"></span>**Post-build time** –

**[ECUC\_J1939Dcm\_00074] Definition of EcucChoiceContainerDef J1939DcmSwc**

113 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** This container contains the configuration of a S/R compare value.

value that is defined by J1939DcmSwcSRDataElementValue.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-112-1"></span>to read physical values and compare (equal, greater, less,...) them with a configured

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE P-PORT-PROTOTYPE MODE-DECLARATION-GROUP-PROTOTYPE

**Type** Instance reference to MODE-DECLARATION context:

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** J1939DcmSwcSRDataElementRef **Parent Container** [J1939DcmModeCondition](#page-110-1)

**Type** Reference to [J1939DcmDspExternalSRDataElementClass](#page-116-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**DataElementRef** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.1.12 J1939DcmSwcSRDataElementValue**

**Choice Container Name** J1939DcmSwcSRDataElementValue

**Parent Container** [J1939DcmModeCondition](#page-110-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SRDataElementValue** d

c

c

0..1 This container contains the configuration of a array SR data

0..1 This container contains the configuration of a primitive SR data

element compare value.

<span id="page-113-1"></span>element compare value.

**[ECUC\_J1939Dcm\_00075] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** This container contains the configuration of a primitive SR data element compare value.

<span id="page-113-3"></span>**[ECUC\_J1939Dcm\_00077] Definition of EcucIntegerParamDef J1939DcmSwcSR-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-113-2"></span>5

114 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[J1939DcmSwcSRDataElementPrimitiveValue](#page-113-2) 1 [\[ECUC\\_J1939Dcm\\_00077\]](#page-113-3)

**No Included Parameters**

[J1939DcmSwcSRDataElement](#page-114-2)

[J1939DcmSwcSRDataElement](#page-113-1)

**SwcSRDataElementPrimitive** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**DataElementPrimitiveValue** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

c

**Container Name Multiplicity Scope / Dependency**

<span id="page-113-0"></span>**10.1.13 J1939DcmSwcSRDataElementPrimitive**

**Container Name** J1939DcmSwcSRDataElementPrimitive **Parent Container** [J1939DcmSwcSRDataElementValue](#page-112-2)

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** J1939DcmSwcSRDataElementPrimitiveValue **Parent Container** [J1939DcmSwcSRDataElementPrimitive](#page-113-1)

**Description** Reference to a primitive SR data element compare value.

**Container Choices**

[Array](#page-114-2)

c

[Primitive](#page-113-1)

4

**[ECUC\_J1939Dcm\_00076] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** This container contains the configuration of a array SR data element compare value.

**[ECUC\_J1939Dcm\_00080] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** This container contains the configuration of a array element SR data element compare

115 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[J1939DcmSwcSRDataElementArrayElementIndex](#page-115-1) 1 [\[ECUC\\_J1939Dcm\\_00078\]](#page-115-2) [J1939DcmSwcSRDataElementArrayElementValue](#page-115-3) 1 [\[ECUC\\_J1939Dcm\\_00079\]](#page-115-4)

0..\* This container contains the configuration of a array element SR

<span id="page-114-2"></span>data element compare value.

**Scope / Dependency**

**SwcSRDataElementArray** d

**Configuration Parameters**

**No Included Parameters**

[J1939DcmSwcSRDataElement](#page-114-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Included Containers**

[ArrayElement](#page-114-3)

c

<span id="page-114-0"></span>**10.1.14 J1939DcmSwcSRDataElementArray**

**Container Name** J1939DcmSwcSRDataElementArray **Parent Container** [J1939DcmSwcSRDataElementValue](#page-112-2)

**Container Name Multiplicity Scope / Dependency**

<span id="page-114-1"></span>**10.1.15 J1939DcmSwcSRDataElementArrayElement**

**Container Name** J1939DcmSwcSRDataElementArrayElement

<span id="page-114-3"></span>value.

**Parameter Name Multiplicity ECUC ID**

**Parent Container** [J1939DcmSwcSRDataElementArray](#page-114-2)

**SwcSRDataElementArrayElement** d

c

<span id="page-115-2"></span>**[ECUC\_J1939Dcm\_00078] Definition of EcucIntegerParamDef J1939DcmSwcSR-**

<span id="page-115-1"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-115-3"></span>**Post-build time** –

<span id="page-115-4"></span>**[ECUC\_J1939Dcm\_00079] Definition of EcucIntegerParamDef J1939DcmSwcSR-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_J1939Dcm\_00062] Definition of EcucChoiceContainerDef J1939DcmDsp**

116 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**DataElementArrayElementIndex** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**DataElementArrayElementValue** d

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**ExternalSRDataElementClass** d

**Value Configuration Class**

**Scope / Dependency**

c

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name** J1939DcmSwcSRDataElementArrayElementIndex **Parent Container** [J1939DcmSwcSRDataElementArrayElement](#page-114-3)

**Parameter Name** J1939DcmSwcSRDataElementArrayElementValue **Parent Container** [J1939DcmSwcSRDataElementArrayElement](#page-114-3) **Description** Value of an array SR data element compare value.

<span id="page-115-0"></span>**10.1.16 J1939DcmDspExternalSRDataElementClass**

**Description** Index to an array SR data element.

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Choice Container Name** J1939DcmDspExternalSRDataElementClass

**Container Name Multiplicity Scope / Dependency**

Instance reference.

**Description** This container defines the source of data in a provided port which shall be read

[J1939DcmDataElementInstance](#page-116-2) 0..1 Instance Reference to the primitive data in a port where the data

**[ECUC\_J1939Dcm\_00064] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** Instance Reference to the primitive data in a port where the data element is typed with

117 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

[J1939DcmDataElementInstanceRef](#page-117-2) 1 [\[ECUC\\_J1939Dcm\\_00067\]](#page-117-3)

<span id="page-116-2"></span>an ApplicationPrimitveDataType or an ImplementationDataType.

<span id="page-116-1"></span>respectively the target of data in a required port which shall be written.

ImplementationDataType.

ImplementationDataType.

ApplicationCompositeDataType.

This container shall contain either one J1939DcmSubElementInDataElementInstance OR J1939DcmDataElementInstance OR J1939DcmSubElementInImplDataElement

0..1 Instance Reference to the primitve sub-element (at any level) of

0..1 Instance Reference to the primitve sub-element (at any level) of

element is typed with an ApplicationPrimitveDataType or an

composite data in a port where the data element is typed with an

composite data in a port where the data element is typed with an

**Parent Container** [J1939DcmConfigSet](#page-93-2)

<span id="page-116-0"></span>**10.1.17 J1939DcmDataElementInstance**

**Container Name** J1939DcmDataElementInstance

**Parent Container** [J1939DcmDspExternalSRDataElementClass](#page-116-1)

**Parameter Name Multiplicity ECUC ID**

**No Included Parameters**

[J1939DcmSubElementInData](#page-117-1)

[J1939DcmSubElementInImplData](#page-118-1)

**DataElementInstance** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Choices**

[ElementInstance](#page-117-1)

[ElementInstance](#page-118-1)

c

<span id="page-117-3"></span>**[ECUC\_J1939Dcm\_00067] Definition of EcucInstanceReferenceDef J1939Dcm**

**Description** Instance Reference to the primitive data which shall be read or written. Supported are

<span id="page-117-2"></span>VariableDataPrototypes in SenderReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces (read only). This reference is applicable if the AutosarDataPrototype is typed with a ApplicationPrimitiveDataType of category VALUE or BOOLEAN or if the AutosarDataPrototype is typed with a ImplementationDataType of category VALUE or TYPE\_REFERENCE that in turn boils

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_J1939Dcm\_00063] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** Instance Reference to the primitve sub-element (at any level) of composite data in a

[J1939DcmSubElementInDataElementInstanceRef](#page-118-2) 1 [\[ECUC\\_J1939Dcm\\_00066\]](#page-118-3)

118 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-117-1"></span>port where the data element is typed with an ApplicationCompositeDataType.

**DataElementInstanceRef** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency**

c

**Parameter Name** J1939DcmDataElementInstanceRef **Parent Container** [J1939DcmDataElementInstance](#page-116-2)

down to VALUE

**Type** Instance reference to AUTOSAR-DATA-PROTOTYPE context:

PORT-PROTOTYPE

<span id="page-117-0"></span>**10.1.18 J1939DcmSubElementInDataElementInstance**

**Container Name** J1939DcmSubElementInDataElementInstance **Parent Container** [J1939DcmDspExternalSRDataElementClass](#page-116-1)

**Parameter Name Multiplicity ECUC ID**

**SubElementInDataElementInstance** d

<span id="page-118-3"></span>**[ECUC\_J1939Dcm\_00066] Definition of EcucInstanceReferenceDef J1939Dcm**

**Description** Instance Reference to the primitve sub-element (at any level) of composite data in a

**Type** Instance reference to APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE

**Link time** –

**Post-build time** –

<span id="page-118-0"></span>**10.1.19 J1939DcmSubElementInImplDataElementInstance**

**Container Name** J1939DcmSubElementInImplDataElementInstance **Parent Container** [J1939DcmDspExternalSRDataElementClass](#page-116-1)

**Parameter Name Multiplicity ECUC ID**

**SubElementInImplDataElementInstance** d

PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE\*

**[ECUC\_J1939Dcm\_00065] Definition of EcucParamConfContainerDef J1939Dcm**

**Description** Instance Reference to the primitve sub-element (at any level) of composite data in a

[J1939DcmSubElementInImplDataElementInstanceRef](#page-119-0) 1 [\[ECUC\\_J1939Dcm\\_00068\]](#page-119-1)

119 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-118-1"></span>port where the data element is typed with an ImplementationDataType.

**Pre-compile time** X All Variants

ApplicationCompositeDataType.

<span id="page-118-2"></span>port which shall be read. Supported are VariableDataPrototypes in SenderReceiver Interfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces (read only). This reference is applicable if the AutosarDataPrototype is typed with a

context: ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

**SubElementInDataElementInstanceRef** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency**

c

**Parameter Name** J1939DcmSubElementInDataElementInstanceRef **Parent Container** [J1939DcmSubElementInDataElementInstance](#page-117-1)

<span id="page-119-1"></span>**[ECUC\_J1939Dcm\_00068] Definition of EcucInstanceReferenceDef J1939Dcm**

**Description** Instance Reference to the primitve sub-element (at any level) of composite data in a

**Type** Instance reference to IMPLEMENTATION-DATA-TYPE-ELEMENT context:

**Link time** –

**Post-build time** –

PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE IMPLEMENTATION-DATA-TYPE-ELEMENT\*

120 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

<span id="page-119-0"></span>port which shall be read. Supported are VariableDataPrototypes in SenderReceiver Interfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces (read only). This reference is applicable if the AutosarDataPrototype is typed with a ImplementationDataType of category STRUCTURE or ARRAY. Please note that in case of ARRAY the index attribute in the target reference has to be set to select a single

ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE

**SubElementInImplDataElementInstanceRef** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name** J1939DcmSubElementInImplDataElementInstanceRef **Parent Container** [J1939DcmSubElementInImplDataElementInstance](#page-118-1)

array element.

<span id="page-120-0"></span>**A Not Applicable Requirements**

dThese requirements are not applicable to this specification.c

**[SWS\_J1939Dcm\_NA\_00001] Requirements Not Applicable to this Specification**

121 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-121-0"></span>**B Change History of AUTOSAR Traceable Items**

links in the document.

none

none

none

none

none

**AUTOSAR Release R24-11**

<span id="page-121-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-121-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-121-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-121-5"></span>**B.1.4 Added Constraints in R24-11**

<span id="page-121-6"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-121-7"></span>**B.1.6 Deleted Constraints in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-121-1"></span>**B.1 Traceable Item History of this Document According to**

[\[SWS\\_J1939Dcm\\_00027\]](#page-29-1) [\[SWS\\_J1939Dcm\\_00091\]](#page-20-1) [\[SWS\\_J1939Dcm\\_00097\]](#page-72-10)

122 of 122 Document ID 610: AUTOSAR\_CP\_SWS\_SAEJ1939DiagnosticCommunicationManager