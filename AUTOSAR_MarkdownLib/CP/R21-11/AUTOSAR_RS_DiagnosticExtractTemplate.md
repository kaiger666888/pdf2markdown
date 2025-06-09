**Document Title** Requirements on Diagnostic

**Document Change History**

• No content changes

• No content changes

Final to published

• Editorial changes

• Editorial changes

Fim

1 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

J1939

• Add requirements for OBD

• Add requirements for the support of

• Add requirements for the support of

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications /

• Minor corrections / clarifications /

reporting

• Add requirements for security event

• Changed Document Status from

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

2015-07-31 4.2.2

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 681

Extract Template

• Initial Release.

2 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

2014-10-31 4.2.1

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-8-0) 9

[2 Requirements](#page-12-0) 13

[2.1 Relation to AUTOSAR Features](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [2.2 General Requirements](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [\[RS\\_DEXT\\_00001\] Diagnostic data exchange](#page-12-3) . . . . . . . . . . . . . . . 13 [\[RS\\_DEXT\\_00044\] Derivation of related ECU-C parameter](#page-13-0) . . . . . . . 14 [\[RS\\_DEXT\\_00046\] Variants](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_DEXT\\_00048\] Diagnostic Properties that are specific for one ECU](#page-14-0) 15 [\[RS\\_DEXT\\_00058\] Indicate that an ECU supports ODB](#page-14-1) . . . . . . . . . 15 [\[RS\\_DEXT\\_00059\] Support for different protocols](#page-15-0) . . . . . . . . . . . . 16 [2.3 Requirements against the Support for UDS Diagnostic Services](#page-15-1) . . . . 16 [\[RS\\_DEXT\\_00003\] SessionControl](#page-15-2) . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_DEXT\\_00004\] ECUReset](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_DEXT\\_00005\] ClearDiagnosticInformation](#page-16-0) . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00006\] ReadDTCInformation](#page-16-1) . . . . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00007\] ReadDataByIdentifier](#page-16-2) . . . . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00008\] ReadMemoryByAddress](#page-16-3) . . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00009\] SecurityAccess](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00010\] CommunicationControl](#page-17-1) . . . . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00011\] ReadDataByPeriodicIdentifier](#page-17-2) . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00012\] DynamicallyDefineDataIdentifier](#page-18-0) . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00013\] WriteDataByIdentifier](#page-18-1) . . . . . . . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00014\] IOControl](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00015\] RoutineControl](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_DEXT\\_00016\] RequestDownload](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_DEXT\\_00017\] RequestUpload](#page-19-2) . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_DEXT\\_00018\] TransferData](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21 [\[RS\\_DEXT\\_00019\] RequestTransferExit](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [\[RS\\_DEXT\\_00020\] WriteMemoryByAddress](#page-20-2) . . . . . . . . . . . . . . . 21 [\[RS\\_DEXT\\_00021\] ControlDTCSetting](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [\[RS\\_DEXT\\_00022\] ResponseOnEvent](#page-21-1) . . . . . . . . . . . . . . . . . . . 22 [\[RS\\_DEXT\\_00057\] RequestFileTransfer](#page-21-2) . . . . . . . . . . . . . . . . . . 22 [\[RS\\_DEXT\\_00047\] Custom Diagnostic Service](#page-22-0) . . . . . . . . . . . . . . 23 [\[RS\\_DEXT\\_00049\] Properties of individual diagnostic services](#page-22-1) . . . . . 23 [\[RS\\_DEXT\\_00050\] Properties of all diagnostic services of a given kind](#page-22-2) 23 [\[RS\\_DEXT\\_00051\] Subfunctions of Diagnostic Services](#page-22-3) . . . . . . . . . 23

[\[RS\\_DEXT\\_00052\] Mapping of diagnostic services to the PortProto-](#page-23-0)

4 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00043\] Description of data elements](#page-23-1) . . . . . . . . . . . . . 24

[types of ApplicationSwComponentTypes](#page-23-0) . . . . . . . . . . . 24

[1.1 Scope of this document](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.2 Document Conventions](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [1.3 Guidelines](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [1.4 Requirements Tracing](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Table of Contents**

[\[RS\\_DEXT\\_00038\] Description of array data types](#page-24-0) . . . . . . . . . . . . 25 [\[RS\\_DEXT\\_00039\] Diagnostic Service Table](#page-24-1) . . . . . . . . . . . . . . . 25 [2.4 Requirements against Event Handling](#page-24-2) . . . . . . . . . . . . . . . . . . 25 [\[RS\\_DEXT\\_00023\] Configuration of events](#page-24-3) . . . . . . . . . . . . . . . . 25 [\[RS\\_DEXT\\_00024\] Configuration of DTCs](#page-25-0) . . . . . . . . . . . . . . . . . 26 [\[RS\\_DEXT\\_00025\] Combined Events](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [\[RS\\_DEXT\\_00026\] Enable Conditions](#page-25-2) . . . . . . . . . . . . . . . . . . . 26 [\[RS\\_DEXT\\_00027\] Storage Conditions](#page-26-0) . . . . . . . . . . . . . . . . . . 27 [\[RS\\_DEXT\\_00028\] Enable Condition Groups](#page-26-1) . . . . . . . . . . . . . . . 27 [\[RS\\_DEXT\\_00029\] Storage Condition Groups](#page-27-0) . . . . . . . . . . . . . . 28 [\[RS\\_DEXT\\_00030\] Assignment of Enable Condition Groups](#page-27-1) . . . . . . 28 [\[RS\\_DEXT\\_00031\] Assignment of Storage Condition Group](#page-27-2) . . . . . . . 28 [\[RS\\_DEXT\\_00032\] Configuration of Extended Data Records](#page-28-0) . . . . . . 29 [\[RS\\_DEXT\\_00033\] Configuration of Snapshot Records](#page-28-1) . . . . . . . . . 29 [\[RS\\_DEXT\\_00034\] Description of Data Identifiers](#page-28-2) . . . . . . . . . . . . 29 [\[RS\\_DEXT\\_00035\] Description of Dynamic Data Identifiers](#page-29-0) . . . . . . . 30 [\[RS\\_DEXT\\_00036\] Description of Routine Identifiers](#page-29-1) . . . . . . . . . . . 30 [\[RS\\_DEXT\\_00037\] Description of I/O Identifiers](#page-29-2) . . . . . . . . . . . . . 30 [\[RS\\_DEXT\\_00053\] Debouncing of diagnostic events](#page-30-0) . . . . . . . . . . . 31 [\[RS\\_DEXT\\_00054\] Operation cycles](#page-30-1) . . . . . . . . . . . . . . . . . . . . 31 [\[RS\\_DEXT\\_00055\] Aging](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [\[RS\\_DEXT\\_00056\] Indicator](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . 31 [\[RS\\_DEXT\\_00045\] Textual descriptions](#page-31-0) . . . . . . . . . . . . . . . . . . 32 [\[RS\\_DEXT\\_00078\] Support for In Use Monitor Performance Ratio](#page-31-1) . . . 32 [\[RS\\_DEXT\\_00080\] Support for persisting Security Events](#page-31-2) . . . . . . . . 32 [2.5 Requirements against Sessions and Security](#page-32-0) . . . . . . . . . . . . . . 33 [\[RS\\_DEXT\\_00040\] Diagnostic Sessions](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [\[RS\\_DEXT\\_00041\] Access Permissions](#page-32-2) . . . . . . . . . . . . . . . . . . 33 [\[RS\\_DEXT\\_00042\] Security Levels](#page-32-3) . . . . . . . . . . . . . . . . . . . . . 33 [\[RS\\_DEXT\\_00079\] Support for environment conditions](#page-33-0) . . . . . . . . . 34 [2.6 Requirements against the Support for Function Inhibition](#page-33-1) . . . . . . . . 34 [\[RS\\_DEXT\\_00060\] Function](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . 34 [\[RS\\_DEXT\\_00061\] Relationship between functions and diagnostic events](#page-34-0) 35

[\[RS\\_DEXT\\_00062\] Pre-configuration of the Fim when the Dem configu-](#page-34-1)

[\[RS\\_DEXT\\_00063\] Relation between functions on Fim level and](#page-34-2)

[2.7 Requirements against the Support for diagnostics on J1939](#page-35-0) . . . . . . 36 [\[RS\\_DEXT\\_00064\] Definition of an SPN](#page-35-1) . . . . . . . . . . . . . . . . . . 36 [\[RS\\_DEXT\\_00065\] Definition of freeze frames on J1939](#page-35-2) . . . . . . . . . 36

[\[RS\\_DEXT\\_00066\] Mapping between a J1939 controller application and](#page-36-0)

5 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00067\] Definition of J1939 DTC](#page-36-1) . . . . . . . . . . . . . . . . 37 [2.8 Requirements against the Support for OBD Diagnostic Services](#page-36-2) . . . . 37 [\[RS\\_DEXT\\_00068\] Definition of a Diagnostic Parameter Identifier](#page-36-3) . . . . 37

[ration is not yet available](#page-34-1) . . . . . . . . . . . . . . . . . . . . 35

[software-components](#page-34-2) . . . . . . . . . . . . . . . . . . . . . . 35

[a software-component](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . 37

[\[RS\\_DEXT\\_00069\] Support for OBD Mode 0x01 \(RequestCurrentPow-](#page-37-0)

[\[RS\\_DEXT\\_00070\] Support for OBD Mode 0x02 \(RequestPowertrain-](#page-37-1)

[\[RS\\_DEXT\\_00071\] Support for OBD ModeModes 0x03 / 0x07 / 0x0A](#page-37-2)

[\[RS\\_DEXT\\_00072\] Support for OBD Mode 0x04 \(ClearResetEmission-](#page-38-0)

[\[RS\\_DEXT\\_00073\] Support for OBD Mode 0x06 \(RequestOnBoard-](#page-38-1)

[\[RS\\_DEXT\\_00074\] Support for OBD Mode 0x08 \(RequestControlOfOn-](#page-38-2)

[\[RS\\_DEXT\\_00075\] Support for OBD Mode 0x09 \(RequestVehicleInfor-](#page-39-0)

[\[RS\\_DEXT\\_00077\] Description of the utilization of UDS for supporting](#page-39-2)

[2.9 Miscellaneous Requirements](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [\[RS\\_DEXT\\_00081\] Support for updating the Reporting Mode of Security](#page-40-1)

[A History of Constraints and Specification Items](#page-41-0) 42

6 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[A.1 Constraint History of this Document according to AUTOSAR R4.2.1](#page-41-1) . . 42 [A.1.1 Added Traceables in R4.2.1](#page-41-2) . . . . . . . . . . . . . . . . . . . 42 [A.1.2 Added Traceables in 4.2.1](#page-42-0) . . . . . . . . . . . . . . . . . . . . 43 [A.1.3 Deleted Traceables in 4.2.1](#page-42-1) . . . . . . . . . . . . . . . . . . . 43 [A.2 Constraint History of this Document according to AUTOSAR R4.2.2](#page-42-2) . . 43 [A.2.1 Added Traceables in 4.2.2](#page-42-3) . . . . . . . . . . . . . . . . . . . . 43 [A.2.2 Changed Traceables in 4.2.2](#page-42-4) . . . . . . . . . . . . . . . . . . 43 [A.2.3 Deleted Traceables in 4.2.2](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [A.2.4 Added Constraints in 4.2.2](#page-43-1) . . . . . . . . . . . . . . . . . . . 44 [A.2.5 Changed Constraints in 4.2.2](#page-43-2) . . . . . . . . . . . . . . . . . . 44 [A.2.6 Deleted Constraints in 4.2.2](#page-43-3) . . . . . . . . . . . . . . . . . . 44 [A.3 Constraint History of this Document according to AUTOSAR R4.3.0](#page-43-4) . . 44 [A.3.1 Added Traceables in 4.3.0](#page-43-5) . . . . . . . . . . . . . . . . . . . . 44 [A.3.2 Changed Traceables in 4.3.0](#page-44-0) . . . . . . . . . . . . . . . . . . 45 [A.3.3 Deleted Traceables in 4.3.0](#page-45-0) . . . . . . . . . . . . . . . . . . . 46 [A.3.4 Added Constraints in 4.3.0](#page-45-1) . . . . . . . . . . . . . . . . . . . 46 [A.3.5 Changed Constraints in 4.3.0](#page-45-2) . . . . . . . . . . . . . . . . . . 46 [A.3.6 Deleted Constraints in 4.3.0](#page-45-3) . . . . . . . . . . . . . . . . . . 46 [A.4 Constraint History of this Document according to AUTOSAR R4.3.1](#page-45-4) . . 46 [A.4.1 Added Traceables in R4.3.1](#page-45-5) . . . . . . . . . . . . . . . . . . . 46 [A.4.2 Changed Traceables in R4.3.1](#page-45-6) . . . . . . . . . . . . . . . . . 46 [A.4.3 Deleted Traceables in R4.3.1](#page-46-0) . . . . . . . . . . . . . . . . . . 47 [A.5 Constraint History of this Document according to AUTOSAR R4.4.0](#page-46-1) . . 47 [A.5.1 Added Traceables in R4.4.0](#page-46-2) . . . . . . . . . . . . . . . . . . . 47

[\[RS\\_DEXT\\_00076\] Definition of Diagnostic Test Identifier](#page-39-1) . . . . . . . . 40

[ertrainDiagnosticData\)](#page-37-0) . . . . . . . . . . . . . . . . . . . . . 38

[FreezeFrameData\)](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . 38

[\(RequestEmissionRelatedDiagnosticTroubleCodes\)](#page-37-2) . . . . . 38

[RelatedDiagnosticInformation\)](#page-38-0) . . . . . . . . . . . . . . . . . 39

[MonitoringTestResults\)](#page-38-1) . . . . . . . . . . . . . . . . . . . . . 39

[BoardDevice\)](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[mation\)](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[WWH-OBD](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[Events](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[A.5.2 Changed Traceables in R4.4.0](#page-46-3) . . . . . . . . . . . . . . . . . 47 [A.5.3 Deleted Traceables in R4.4.0](#page-46-4) . . . . . . . . . . . . . . . . . . 47 [A.6 Constraint History of this Document according to AUTOSAR R19-11](#page-46-5) . 47 [A.6.1 Added Traceables in R19-11](#page-46-6) . . . . . . . . . . . . . . . . . . 47 [A.6.2 Changed Traceables in R19-11](#page-46-7) . . . . . . . . . . . . . . . . . 47 [A.6.3 Deleted Traceables in R19-11](#page-46-8) . . . . . . . . . . . . . . . . . 47 [A.7 Constraint History of this Document according to AUTOSAR R20-11](#page-47-0) . 48 [A.7.1 Added Traceables in R20-11](#page-47-1) . . . . . . . . . . . . . . . . . . 48 [A.7.2 Changed Traceables in R20-11](#page-47-2) . . . . . . . . . . . . . . . . . 48 [A.7.3 Deleted Traceables in R20-11](#page-47-3) . . . . . . . . . . . . . . . . . 48 [A.8 Constraint History of this Document according to AUTOSAR R21-11](#page-47-4) . 48 [A.8.1 Added Traceables in R21-11](#page-47-5) . . . . . . . . . . . . . . . . . . 48 [A.8.2 Changed Traceables in R21-11](#page-47-6) . . . . . . . . . . . . . . . . . 48 [A.8.3 Deleted Traceables in R21-11](#page-47-7) . . . . . . . . . . . . . . . . . 48

7 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

**References**

<span id="page-7-0"></span>[1] Standardization Template

lease 2006-12) <http://www.iso.org>

<http://www.iso.org>

<http://www.iso.org>

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-7-3"></span>[4] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-7-5"></span>[6] Specification of Function Inhibition Manager AUTOSAR\_SWS\_FunctionInhibitionManager

<span id="page-7-4"></span>[5] Motor Vehicle Pollution Control Devices

<span id="page-7-2"></span>[3] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager

<span id="page-7-1"></span>[2] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

<span id="page-7-6"></span>[7] Road vehicles – Communication between vehicle and external equipment for emission-related diagnostic – Part 5: Emission-related diagnostic services.

8 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-8-0"></span>**1 Introduction**

for diagnostic functionality.

<span id="page-8-1"></span>**1.1 Scope of this document**

This document collects the requirements on the Diagnostic Extract.

code generation process for diagnostic modules DCM and DEM.

• Support of distributed development for diagnostic functionality

• Exchange of diagnostic data for DCM and DEM

The main goal of the Diagnostic Extract is to exchange diagnostic data between the different parties involved in the diagnostic development process to support the automatic

Further, the Diagnostic Extract is used to support the distributed development process

Below, the key aspects for the usage of the Diagnostic Extract are mentioned again:

9 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

10 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-9-0"></span>**1.2 Document Conventions**

([\[1\]](#page-7-0)).

Traceability ([\[1\]](#page-7-0)).

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-10-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

11 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

if it cannot be split up in further requirements.

Currently no requirements tracing is provided for this document. Requirement tracing

12 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-11-0"></span>**1.4 Requirements Tracing**

will be included in later revision.

<span id="page-12-0"></span>**2 Requirements**

ality.

<span id="page-12-1"></span>**2.1 Relation to AUTOSAR Features**

by the requirements on the Diagnostic Extract.

<span id="page-12-3"></span>**[RS\_DEXT\_00001] Diagnostic data exchange** d

information.

supplier.

<span id="page-12-2"></span>**2.2 General Requirements**

the Diagnostic Extract.

*Rationale:*

*Use Case:*

*Dependencies:* –

The section describes a list of features that should be addressed by the requirements:

work-share in large inter and intra-company development groups

• [RS\_BRF\_01112] AUTOSAR shall offer interfaces to boot loaders.

• [RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support

• [RS\_BRF\_01440] AUTOSAR services shall support system diagnostic function-

This is a short selection of features and main requirements which need to be fulfilled

This chapter contains a collection of general requirements that apply for all aspects of

The configuration of the AUTOSAR diagnostics stack, in the vast majority of cases, is a joint effort with contributions from the OEM and the respective ECU

For this purpose, the OEM and the supplier need to be able to exchange configuration information with as little friction as possible. In general, arbitrary combinations of particular OEMs and specific suppliers are possible. To make this work it is necessary to standardize the data exchanged between the

1. OEM delivers a partial configuration to a supplier that in turn is expected to fill in the missing pieces and/or review and (where applicable)

organization parts. By this means a distributed software development is

2. Supplier feeds back reviewed diagnostics configuration to the OEM. 3. Supplier delivers the final configuration of the diagnostics stack back to the OEM such that the latter is able to derive a tester configuration from

4. Suppliers or OEMs use the Diagnostic Extract to exchange the information within the company between related responsible

*Description:* The diagnostic extract shall support the exchange of diagnostics-related

overwrite configuration done by the OEM.

5

13 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

affected parties to the necessary extent.

supported within the company.

this data.

4

A concrete configuration of an AUTOSAR diagnostic stack on the level of ECUC is, by definition, not portable. It is very much focused on specific details that reflect the specific implementation of the particular diagnostic stack. This approach is reasonable because it allows for a deeper optimization of the software stack than a general and more abstract approach would support. However, the more abstract approach has other benefits in terms of being exchangeable across different organizations and, to some extent, even

Therefore, it is reasonable to define a general and more abstract way of configuring the diagnostic stack for which the ultimate goal is to derive the

A user wants the specify configuration of the diagnostic stack in a general way that can be exchanged with project partners in the same way that e.g. a system

The user wants to specify the diagnostic information on the same conceptual level as the system extract and the user wants to relate from the diagnostic configuration to elements of a system extract where applicable. Finally, someone wants to take this information that is described on a higher

conceptual level and use if for the derivation of configuration information on the much more specific (and, consequently, less portable) level that is ECUC.

concrete and non-portable specific configuration to a large extent.

5

14 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-13-0"></span>**[RS\_DEXT\_00044] Derivation of related ECU-C parameter** d

parameters for Dcm, Fim and Dem.

description can be exchanged.

*Description:* The Diagnostic Extract shall support variants.

*Description:* The Diagnostic Extract shall support the derivation of related ECU-C

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

–

<span id="page-13-1"></span>**[RS\_DEXT\_00046] Variants** d

c*()*

–

projects.

4

these variants and react accordingly.

corresponding system description.

are specific for a given ECU.

<span id="page-14-1"></span>**[RS\_DEXT\_00058] Indicate that an ECU supports ODB** d

ECU supports OBD

properties individually.

ECUs.

–

<span id="page-14-0"></span>**[RS\_DEXT\_00048] Diagnostic Properties that are specific for one ECU** d

*Description:* The Diagnostic Extract shall support the definition of diagnostic properties that

*Description:* The diagnostic extract shall allow for the definition of whether (and how) a given

15 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

depend on the information about the OBD capabilities of a given ECU.

*Rationale:* There are certain switches to be set in the downstream configuration that

*Use Case:* The user wants to specify the applicability of OBD for a given ECU

AUTOSAR models in general may consist of different variants of the same aspect. The modeling of different variants on one end may have an impact on an other end, i.e. the other end also needs variants in order to properly implement model consistency. In other words, if the configuration of an ECU (e.g. in terms of a system description) has variants it is more or less likely that also the configuration of the diagnostic stack on the ECU needs to consider

On top of that, the diagnostic extract may need to define variants out of a totally different motivation that is not connected to the existence of variants in the

Some properties differ from ECU to ECU. In case the diagnostic extract covers multiple ECUs at the same time it is necessary to express their diagnostic

The user wants to specify a diagnostic extract consisting of several ECUs and the user wants to define certain properties individually for each of the included

The user needs to consider existing variants in the corresponding system description and therefore introduce variant points that bind with the same expressions as the applicable variation points in the system description.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

c*()*

*Dependencies:* –

–

<span id="page-15-0"></span>**[RS\_DEXT\_00059] Support for different protocols** d

protocols.

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

**vices**

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

<span id="page-15-3"></span>**[RS\_DEXT\_00004] ECUReset** d

*Supporting Material:*

c*()*

c*()*

tic services according to [\[2\]](#page-7-1).

<span id="page-15-2"></span>**[RS\_DEXT\_00003] SessionControl** d

(SessionControl).

ISO specification [\[2\]](#page-7-1).

(ECUReset).

*Use Case:* The user wants to reset the connected server.

ISO specification [\[2\]](#page-7-1).

*Description:* The diagnostic extract shall support the definition of different diagnostic

elements that are already part of the diagnostic extract.

*Use Case:* The user wants to define a diagnostic extract that supports different diagnostic

<span id="page-15-1"></span>**2.3 Requirements against the Support for UDS Diagnostic Ser-**

This chapter contains a collection of requirements against the context of UDS diagnos-

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x10

*Rationale:* The usage of different diagnostic sessions is very common and therefore needs to be supported by the Diagnostic Extract Template.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x11

*Rationale:* The ability to reset the server is crucial for conducing a diagnostic session.

16 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Use Case:* Support the switching from one diagnostic session to another.

protocols (e.g. UDS, OBD, etc.) and their priority in relation to each other.

Different protocols shall be handled with different priorities. This requires a formal definition of a diagnostic protocol and its relation to further model

<span id="page-16-0"></span>**[RS\_DEXT\_00005] ClearDiagnosticInformation** d

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

(ClearDiagnosticInformation).

frequently used functionality.

ISO specification [\[2\]](#page-7-1).

(ReadDTCInformation).

ISO specification [\[2\]](#page-7-1).

(ReadDataByIdentifier).

ISO specification [\[2\]](#page-7-1).

(ReadMemoryByAddress).

<span id="page-16-3"></span>**[RS\_DEXT\_00008] ReadMemoryByAddress** d

<span id="page-16-2"></span>**[RS\_DEXT\_00007] ReadDataByIdentifier** d

the server.

<span id="page-16-1"></span>**[RS\_DEXT\_00006] ReadDTCInformation** d

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x14

*Rationale:* The service allows for clearing the diagnostic memory of a server. This is a

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x19

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x22

*Rationale:* The service allows for reading values on the server according to the definition of a given data identifier. This is a frequently used functionality.

*Use Case:* The user wants to read the values associated with a given data identifier from

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x23

5

17 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

server. This is a frequently used functionality. *Use Case:* The user wants to access DTC information via a tester on the server.

*Rationale:* The service allows for accessing the status of a diagnostic trouble code on the

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Use Case:* The user wants to clear diagnostic memory on the connected server.

4

More information about this diagnostic service can be found in the respective

The application of security restrictions limits the access to data and diagnostic services to authorized personnel. The restriction may be applied for safety

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Rationale:* The service allows for accessing the content of a piece of memory on the server. This is a frequently used functionality. *Use Case:* The user wants to read memory content from the diagnostic server.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x27

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x28

*Rationale:* This service allows for switching on and off the communication of certain messages (e.g. application-related communication).

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2A

*Rationale:* The service allows for requesting the periodic transmission of diagnostic data

5

18 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

by the server according to the definition of a periodic data identifier.

*Use Case:* The user wants to switch off normal communication messages.

*Rationale:* This service allows for data and diagnostic services for which specific security

ISO specification [\[2\]](#page-7-1).

(SecurityAccess).

restrictions apply.

and/or security reasons.

ISO specification [\[2\]](#page-7-1).

(CommunicationControl).

ISO specification [\[2\]](#page-7-1).

<span id="page-17-2"></span>**[RS\_DEXT\_00011] ReadDataByPeriodicIdentifier** d

(ReadDataByPeriodicIdentifier).

<span id="page-17-1"></span>**[RS\_DEXT\_00010] CommunicationControl** d

<span id="page-17-0"></span>**[RS\_DEXT\_00009] SecurityAccess** d

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

c*()*

4 *Use Case:* The user wants to get access to diagnostic data that is transmitted periodically without the necessity to request each transmission individually.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2C

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2E

*Use Case:* The user wants to transmit data associated with a given data identifier to the

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2F

*Rationale:* The service allows for substituting values of the I/O layer with values provided

5

19 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

accessed by the respective diagnostic services.

*Rationale:* The service allows for the ad-hoc definition of a data identifier that can then be

In contrast to the case where data identifiers are defined in advance of a diagnostic session, this service allows for defining data identifiers while a

More information about this diagnostic service can be found in the respective

The service allows for transmitting diagnostic data identified by the association with a diagnostic data identifier to a diagnostic server. This is a frequently used

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Dependencies:* –

ISO specification [\[2\]](#page-7-1).

<span id="page-18-0"></span>**[RS\_DEXT\_00012] DynamicallyDefineDataIdentifier** d

(DynamicallyDefineDataIdentifier).

diagnostic session is ongoing.

ISO specification [\[2\]](#page-7-1).

(WriteDataByIdentifier).

<span id="page-18-1"></span>**[RS\_DEXT\_00013] WriteDataByIdentifier** d

functionality.

(IOControl).

by the diagnostic tester.

diagnostic server.

ISO specification [\[2\]](#page-7-1).

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

<span id="page-18-2"></span>**[RS\_DEXT\_00014] IOControl** d

c*()*

*Dependencies:* –

c*()*

4

*Use Case:* The user wants to bypass a sensor and feeds substitution values instead. The user wants to substitute values provided to a given actuator.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x31

*Rationale:* The service can be used to execute specific code on the server according.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x34

*Use Case:* The user wants to transmit a piece of (mostly complex) data from the client to

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x35

5

20 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

ISO specification [\[2\]](#page-7-1).

(RoutineControl).

ISO specification [\[2\]](#page-7-1).

(RequestDownload).

ISO specification [\[2\]](#page-7-1).

(RequestUpload).

<span id="page-19-1"></span>**[RS\_DEXT\_00016] RequestDownload** d

the server.

<span id="page-19-2"></span>**[RS\_DEXT\_00017] RequestUpload** d

"simple" data exchange services.

<span id="page-19-0"></span>**[RS\_DEXT\_00015] RoutineControl** d

More information about this diagnostic service can be found in the respective

The user wants to execute code on the remote server in order to achieve a given functionality that goes beyond the capabilities provided by any of the

More information about this diagnostic service can be found in the respective

This service has the ability to request the server to accept the transfer of a piece of data from the client (e.g. tester) to the server. Support for this service is the prerequisite for a support of the service described in [\[RS\\_DEXT\\_00018\]](#page-20-0).

More information about this diagnostic service can be found in the respective

This service has the ability to request the server to accept the transfer of a piece of data from the server to a client (e.g. tester). Support for this service is the prerequisite for a support of the service described in [\[RS\\_DEXT\\_00018\]](#page-20-0).

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

c*()*

4 *Use Case:* The user wants to transmit a piece of (mostly complex) data from the server to

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x36

*Rationale:* This service is used to actually execute a data transfer between client and

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x37

*Use Case:* The user wants to actively end a data transmission between client and server.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x3D

5

21 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The service can be used to write a piece of data to the server's memory. *Use Case:* The user wants to overwrite the values in a given piece of server memory.

*Use Case:* The user wants to transmit a piece of (mostly complex) data between client and

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

The service can be taken to request the termination of a data transmission

More information about this diagnostic service can be found in the respective

between server and client (independent of the direction of the data

the client.

<span id="page-20-0"></span>**[RS\_DEXT\_00018] TransferData** d

ISO specification [\[2\]](#page-7-1).

(TransferData).

ISO specification [\[2\]](#page-7-1).

(RequestTransferExit).

ISO specification [\[2\]](#page-7-1).

(WriteMemoryByAddress).

transmission).

<span id="page-20-2"></span>**[RS\_DEXT\_00020] WriteMemoryByAddress** d

server.

server.

<span id="page-20-1"></span>**[RS\_DEXT\_00019] RequestTransferExit** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

c*()*

*Supporting Material:*

c*()*

4

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x85

*Rationale:* The service can be used to control the updating of status bits of diagnostic

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x86

*Rationale:* The service can be used to control the behavior of the server with respect to the transmission of data in response to a given event.

*Use Case:* The user wants to control the behavior of the server in terms of how the server

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x38

22 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The service RequestFileTransfer is part of the subset of UDS services

supported by the Diagnostic Extract. *Use Case:* The user wants to specify a file transfer to/from the server.

sends response messages according to the existence of a given event.

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Use Case:* The user wants to either stop or resume the updating of status bits of

diagnostic trouble codes in the server.

ISO specification [\[2\]](#page-7-1).

(ControlDTCSetting).

ISO specification [\[2\]](#page-7-1).

(ResponseOnEvent).

ISO specification [\[2\]](#page-7-1).

(RequestFileTransfer).

ISO specification [\[2\]](#page-7-1).

<span id="page-21-2"></span>**[RS\_DEXT\_00057] RequestFileTransfer** d

trouble codes in the server.

<span id="page-21-0"></span>**[RS\_DEXT\_00021] ControlDTCSetting** d

<span id="page-21-1"></span>**[RS\_DEXT\_00022] ResponseOnEvent** d

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

c*()*

<span id="page-22-0"></span>**[RS\_DEXT\_00047] Custom Diagnostic Service** d

ISO14229 are needed.

specification of ISO 14229 [\[2\]](#page-7-1)

<span id="page-22-1"></span>**[RS\_DEXT\_00049] Properties of individual diagnostic services** d

for a given diagnostic service.

given diagnostic service.

services.

–

–

–

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

c*()*

*Supporting Material:*

c*()*

*Description:* The Diagnostic Extract shall support the definition of custom diagnostic

*Rationale:* In some cases diagnostic services beyond the set of services standardized in

*Description:* The Diagnostic Extract shall support the definition of properties that are specific

every instance of a given class of diagnostic service, e.g. ReadDataByIdentifier.

Some properties of diagnostic services are common for all instances of the specific diagnostic service. If these were specifiable on an individual basis there would be potential for inconsistencies in the specification of different

*Rationale:* Some properties of diagnostic services need to be individually fine-tuned for

*Use Case:* The user wants to define specific properties differently for all instances of a

<span id="page-22-2"></span>**[RS\_DEXT\_00050] Properties of all diagnostic services of a given kind** d

*Description:* The Diagnostic Extract shall support the definition of properties that are common for all instances of a kind of diagnostic service.

*Use Case:* The user wants to define specific properties that are shared among all

23 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

instances of the diagnostic service.

<span id="page-22-3"></span>**[RS\_DEXT\_00051] Subfunctions of Diagnostic Services** d

instances of a given diagnostic service.

*Use Case:* The user wants to execute a diagnostic functionality that is not part of the

*Description:* The Diagnostic Extract shall support the definition of subfunctions of diagnostic

<span id="page-23-0"></span>**[RS\_DEXT\_00052] Mapping of diagnostic services to the PortPrototypes of Ap-**

The mapping of diagnostic services to the the PortPrototypes of

information for the integration of the software on a given ECU.

*Description:* The Diagnostic Extract shall support the specification of how diagnostic

*Description:* The Diagnostic Extract shall support the description of data elements for

which the diagnostic service is finally connected to.

*Use Case:* The user wants to create a fine-grained model of the content of diagnostic messages exchanged between client and server.

24 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

regulated by the applicable ISO 14229-1 [\[2\]](#page-7-1). *Use Case:* The user wants to specify subfunctions for given diagnostic services.

The definition of subfunctions is an important part of the definition of diagnostic services. Also, the existence of subfunctions for certain diagnostic services is

services are mapped to the PortPrototypes of ApplicationSwComponentTypes

ApplicationSwComponentTypes connects the definition of diagnostic services with the actual application software that these services are about. Therefore, this mapping is an important step in the workflow and also provides essential

The user wants to map diagnostic services to application software in order to express the conceptual connection between these two aspects of the ECU

Data elements represent a formal specification of the content of diagnostic messages exchanged between a client and a server. The formal definition of the elements of the messages allows for a clearer idea of what is actually exchanged. Plus, it is possible to check the consistency of data elements defined in the diagnostic extract to data elements in the application software to

services.

–

**plicationSwComponentTypes** d

configuration.

<span id="page-23-1"></span>**[RS\_DEXT\_00043] Description of data elements** d

diagnostic services.

–

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

–

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

c*()*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

<span id="page-24-0"></span>**[RS\_DEXT\_00038] Description of array data types** d

Dcm and application software.

Communication Manager [\[3\]](#page-7-2).

<span id="page-24-1"></span>**[RS\_DEXT\_00039] Diagnostic Service Table** d

Service Table.

Diagnostic Extract.

definition of a Diagnostic Data Identifier).

definition of a Diagnostic Service Table.

Communication Manager [\[3\]](#page-7-2).

<span id="page-24-2"></span>**2.4 Requirements against Event Handling**

nostic events and diagnostic trouble codes.

<span id="page-24-3"></span>**[RS\_DEXT\_00023] Configuration of events** d

*Description:* The Diagnostic Extract shall support the capability to specify a Diagnostic

This chapter contains a collection of requirements against the general context of diag-

25 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Description:* The Diagnostic Extract shall support the usage of array data types for the DID

sender/receiver interaction between the Dcm and application software.

Consequently, the AUTOSAR diagnostic stack and, by extension, the

The user wants to access an array data type in a PortPrototype of the application to be used in the description of diagnostic content (e.g. the

Array data types are a commonly used case in AUTOSAR application software.

More information can be found in the specification of the AUTOSAR Diagnostic

The Diagnostic Service Table represents the amount of services necessary for the applicable Diagnostic Protocol. The service table is a central aspect of the configuration of the diagnostic stack and shall therefore be supported by the

More information can be found in the specification of the AUTOSAR Diagnostic

The user wants to define a specific Diagnostic protocol in the context of a project. As far as the Diagnostic Extract is concerned, this requires the

Diagnostic Extract needs to support this case for the interaction between the

*Description:* The Diagnostic Extract shall support the configuration of diagnostic events.

*Use Case:* The user wants to formally define the result of a diagnostic monitor. This is a typical task of (but not restricted to) the supplier's workflow.

as part of the diagnostic extract.

*Description:* The Diagnostic Extract shall support the configuration of DTCs.

need to be supported by the diagnostic extract as well. *Use Case:* The user wants too define a unique identifier that represents a given fault

situation, which in turn can be reported to a diagnostic tester.

*Description:* The Diagnostic Extract shall support the configuration of events mapping to a

*Use Case:* The user wants to wire the results of several diagnostic monitors to a single

26 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

diagnostic events and diagnostic trouble codes.

Event Manager [\[4\]](#page-7-3).

Event Manager [\[4\]](#page-7-3).

<span id="page-25-1"></span>**[RS\_DEXT\_00025] Combined Events** d

single DTC.

diagnostic trouble code.

Event Manager [\[4\]](#page-7-3).

<span id="page-25-2"></span>**[RS\_DEXT\_00026] Enable Conditions** d

<span id="page-25-0"></span>**[RS\_DEXT\_00024] Configuration of DTCs** d

The definition of diagnostic events is key for the configuration of the AUTOSAR Dem. Diagnostic events are rich with additional information that needs to be provided as part of the definition of the diagnostic event. Furthermore,

diagnostic events have relations to other entities that also need to be expressed

More information can be found in the specification of the AUTOSAR Diagnostic

The diagnostic stack foresees the existence of entities called diagnostic trouble codes (DTC) that, from a simplified point of view, represent reportable incidents towards a diagnostic tester. In reality, a DTC has more complex features that

More information can be found in the specification of the AUTOSAR Diagnostic

There are cases where the results of several diagnostic monitors contribute to a single diagnostic trouble code. For this purpose the diagnostic extract needs to

More information can be found in the specification of the AUTOSAR Diagnostic

be able to allow for an n:1 relationship between the model elements for

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

*Description:* The Diagnostic Extract shall support the configuration of Enable Conditions.

*Use Case:* The user wants to define a diagnostic enable condition that impacts the

*Description:* The Diagnostic Extract shall support the configuration of Storage Conditions.

define storage conditions in the diagnostic extract.

*Description:* The Diagnostic Extract shall support the collection of Enable Conditions by

means of Enable Condition Groups.

processing will be blocked).

Event Manager [\[4\]](#page-7-3).

diagnostic stack.

Event Manager [\[4\]](#page-7-3).

<span id="page-26-1"></span>**[RS\_DEXT\_00028] Enable Condition Groups** d

stack.

Event Manager [\[4\]](#page-7-3).

<span id="page-26-0"></span>**[RS\_DEXT\_00027] Storage Conditions** d

processing of diagnostic events.

AUTOSAR foresees the existence of conditions that govern the processing of a diagnostic event. It shall be possible to define conditions that control how specific diagnostic events are enabled (i.e. will be processed) or disabled (i.e.

More information can be found in the specification of the AUTOSAR Diagnostic

AUTOSAR foresees the existence of conditions that control whether or not a diagnostic event is stored in event memory. These conditions are part of the configuration of the diagnostic stack. It is therefore necessary to also be able to

The user wants to define storage conditions for a given event. These storage conditions shall later be taken to derive the configuration of the AUTOSAR

More information can be found in the specification of the AUTOSAR Diagnostic

The definition of an Enable Condition Group facilitates the handling of Enable Conditions in general. This applies in particular for Diagnostic Events that depend on a shared collection of enable conditions. It is therefore required that the Diagnostic Extract supports the definition of Enable Condition Groups that can later be taken to contribute to the configuration of the AUTOSAR diagnostic

The user wants to group several Diagnostic Enable Conditions to a single Enable Condition Group that can then be used to express the relation of given Diagnostic Events to the definition of Enable Conditions in a single step.

27 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

More information can be found in the specification of the AUTOSAR Diagnostic

*Rationale:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

c*()*

*Dependencies:* –

<span id="page-27-0"></span>**[RS\_DEXT\_00029] Storage Condition Groups** d

diagnostic stack.

Event Manager [\[4\]](#page-7-3).

Groups to an event.

Event Manager [\[4\]](#page-7-3).

Groups to an event.

the other.

*Dependencies:* [\[RS\\_DEXT\\_00029\]](#page-27-0)

the other.

*Dependencies:* [\[RS\\_DEXT\\_00028\]](#page-26-1)

<span id="page-27-1"></span>**[RS\_DEXT\_00030] Assignment of Enable Condition Groups** d

<span id="page-27-2"></span>**[RS\_DEXT\_00031] Assignment of Storage Condition Group** d

*Description:* The Diagnostic Extract shall support the assignment of Enable Condition

*Description:* The Diagnostic Extract shall support the assignment of Storage Condition

5

28 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

c*()*

c*()*

*Dependencies:* –

*Description:* he Diagnostic Extract shall support the collection of Storage Conditions by

The definition of an Storage Condition Group facilitates the handling of Storage Conditions in general. This applies in particular for Diagnostic Events that depend on a shared collection of Storage conditions. It is therefore required that the Diagnostic Extract supports the definition of Storage Condition Groups that can later be taken to contribute to the configuration of the AUTOSAR

The user wants to group several Diagnostic Storage Conditions to a single Storage Condition Group that can then be used to express the relation of given Diagnostic Events to the definition of Storage Conditions in a single step.

More information can be found in the specification of the AUTOSAR Diagnostic

A consequence of the existence of Diagnostic Enable Condition and Enable Condition Groups is that it should be possible to establish a relation of one with

The user wants to collect several Diagnostic Enable Conditions in the context of one Enable Condition Group. This way, the configuration of the relation of Diagnostic Events to Enable Conditions can be significantly facilitated.

More information can be found in the specification of the AUTOSAR Diagnostic

A consequence of the existence of Diagnostic Storage Condition and Storage Condition Groups is that it should be possible to establish a relation of one with

The user wants to collect several Diagnostic Storage Conditions in the context of one Storage Condition Group. This way, the configuration of the relation of Diagnostic Events to Storage Conditions can be significantly facilitated.

means of Storage Condition Groups.

4

*Description:* The Diagnostic Extract shall support the configuration of Extended Data

*Use Case:* The user wants to define additional information to be stored along with a given

*Description:* The Diagnostic Extract shall support the configuration of Snapshot Records

*Use Case:* The user wants to define the content of a Freeze frame to be stored along with

*Description:* The Diagnostic Extract shall support the description of Data Identifiers for

*Rationale:* The definition of Data Identifiers is a central part of the configuration of the

*Use Case:* The user wants to define a Diagnostic Data Identifier with a given content.

5

29 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

a given Diagnostic Event in event memory.

Event Manager [\[4\]](#page-7-3).

Records.

<span id="page-28-0"></span>**[RS\_DEXT\_00032] Configuration of Extended Data Records** d

Diagnostic Event in event memory.

by the Diagnostic Extract.

<span id="page-28-1"></span>**[RS\_DEXT\_00033] Configuration of Snapshot Records** d

by the Diagnostic Extract.

Event Manager [\[4\]](#page-7-3).

(Freeze Frames).

Event Manager [\[4\]](#page-7-3).

<span id="page-28-2"></span>**[RS\_DEXT\_00034] Description of Data Identifiers** d

Diagnostic Services.

AUTOSAR diagnostic stack.

More information can be found in the specification of the AUTOSAR Diagnostic

Extended Data Records, like Freeze Frames, are used to store additional information related to a Diagnostic Event and shall therefore also be supported

More information can be found in the specification of the AUTOSAR Diagnostic

Freeze Frames, like Extended Data Records, are used to store additional information related to a Diagnostic Event and shall therefore also be supported

More information can be found in the specification of the AUTOSAR Diagnostic

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

c*()*

*Dependencies:* –

c*()*

4

*Description:* The Diagnostic Extract shall support the description of Dynamic Data Identifiers

*Rationale:* The definition of Dynamic Data Identifiers is a central part of the configuration

*Use Case:* The user wants to specify that a Diagnostic Data Identifier can be used as a

*Description:* The Diagnostic Extract shall support the description of Routine Identifiers for

*Rationale:* The definition of Routine Identifiers is a central part of the configuration of the

*Use Case:* The user wants to define a Routine Identifier associated with a given Diagnostic

*Description:* The Diagnostic Extract shall support the description of I/O Identifiers for

*Rationale:* The definition of I/O Identifiers is a central part of the configuration of the

30 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Use Case:* The user wants to define an I/O Identifier. This typically extends to the modeling of the Diagnostic Data Identifier.

Communication Manager [\[3\]](#page-7-2).

<span id="page-29-0"></span>**[RS\_DEXT\_00035] Description of Dynamic Data Identifiers** d

of the AUTOSAR diagnostic stack.

Diagnostic Dynamic Data Identifier.

Communication Manager [\[3\]](#page-7-2).

<span id="page-29-1"></span>**[RS\_DEXT\_00036] Description of Routine Identifiers** d

AUTOSAR diagnostic stack.

Communication Manager [\[3\]](#page-7-2).

<span id="page-29-2"></span>**[RS\_DEXT\_00037] Description of I/O Identifiers** d

Diagnostic Services.

AUTOSAR diagnostic stack.

Communication Manager [\[3\]](#page-7-2).

Diagnostic Services.

for Diagnostic Services.

More information can be found in the specification of the AUTOSAR Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

Routine. This typically extend to the modeling of the Diagnostic Routine itself.

More information can be found in the specification of the AUTOSAR Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c*()*

*Supporting Material:*

c*()*

c*()*

c*()*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

<span id="page-30-2"></span>**[RS\_DEXT\_00055] Aging** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

<span id="page-30-3"></span>**[RS\_DEXT\_00056] Indicator** d

c*()*

<span id="page-30-0"></span>**[RS\_DEXT\_00053] Debouncing of diagnostic events** d

shall be debounced.

Diagnostic Event.

Event Manager [\[4\]](#page-7-3).

Event Manager [\[4\]](#page-7-3).

the Diagnostic Extract.

subject to aging.

Event Manager [\[4\]](#page-7-3).

<span id="page-30-1"></span>**[RS\_DEXT\_00054] Operation cycles** d

*Description:* The Diagnostic Extract shall support the specification of how Diagnostic Events

*Use Case:* The user wants to define how debouncing shall be applied to a given

*Description:* The Diagnostic Extract shall support the specification of operation cycles.

*Use Case:* The user wants to assign a specific operation cycle to a diagnostic event

depending on the project needs.

*Description:* The Diagnostic Extract shall support the specification of aging.

*Use Case:* The user wants to specify the way in which specific Diagnostic Events shall be

31 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The AUTOSAR diagnostic stack supports the configuration of operation cycles.

This aspect shall therefore be supported by the Diagnostic Extract.

Typically, a debouncing algorithm (as defined by the SWS Dem) is applied to the occurrence of Diagnostic Events in order to avoid the existence of false positives. This aspect shall be supported by the Diagnostic Extract as well.

More information can be found in the specification of the AUTOSAR Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

It is common practice that events are removed from fault memory after a certain succession of "passed" reports for this event. This aspect shall be supported by

More information can be found in the specification of the AUTOSAR Diagnostic

*Description:* The Diagnostic Extract shall support the specification of indicators.

*Description:* The Diagnostic Extract shall support the capability to specify textual descriptions for Diagnostic Events and DTC attributes.

semantics of the respective model elements.

<span id="page-31-1"></span>**[RS\_DEXT\_00078] Support for In Use Monitor Performance Ratio** d

Performance Ratio (IUMPR).

queried by a diagnostic tester.

analysis of an intrusion.

publication [\[5\]](#page-7-4).

*Description:* The diagnostic extract shall support the definition of In Use Monitor

*Rationale:* The definition of IUMPR is an integral part of the application of OBD.

<span id="page-31-2"></span>**[RS\_DEXT\_00080]**{DRAFT} **Support for persisting Security Events** d

*Use Case:* The user wants to specify the IUMPR with respect to given diagnostic events.

*Description:* In some cases, security events need to be persisted such that they can later be

*Rationale:* The occurence of security events can be a very important part of a forensical

5

32 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

More information about this aspect can be found in the respective law

*Use Case:* The user wants to provide a proper textual documentation of specific model elements related to the description of a Diagnostic Extract.

*Use Case:* The user wants to specify how Diagnostic Events are indicated to the driver.

diagnostic indicator.

Event Manager [\[4\]](#page-7-3).

<span id="page-31-0"></span>**[RS\_DEXT\_00045] Textual descriptions** d

–

The diagnostic stack is supposed to support the signaling of certain Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

The ability to attach textual descriptions to the definition of diagnostic model elements allows for a better transport of knowledge about the purpose and the

Events to the driver of a vehicle. The signaling shall be modeled as a

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

c*()*

*Dependencies:* –

4

This chapter contains a collection of requirements against the context of diagnostic

The configuration of Diagnostic Sessions represents an important angle of the configuration of the AUTOSAR diagnostic stack. Therefore, the Diagnostic

More information about this diagnostic service can be found in the respective

The configuration of Access Permissions represents an important angle of the configuration of the AUTOSAR diagnostic stack. Therefore, the Diagnostic

More information about this diagnostic service can be found in the respective

*Description:* The Diagnostic Extract shall support the capability to specify Diagnostic

Extract needs to support the modeling of this aspect.

*Use Case:* The user wants to define Diagnostic Sessions as part of a project.

*Description:* The Diagnostic Extract shall support the capability to specify Access

require Access Permissions as part of a project.

Extract needs to support the modeling of this aspect.

*Use Case:* The user wants to define specific diagnostic functionality, e.g. DIDs or RIDs that

33 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Use Case:* The user wants to specify which security events shall be persisted in the Security Event Memory that is part of the Dem

<span id="page-32-0"></span>**2.5 Requirements against Sessions and Security**

*Dependencies:* –

sessions and security.

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

c*()*

<span id="page-32-1"></span>**[RS\_DEXT\_00040] Diagnostic Sessions** d

Sessions.

<span id="page-32-2"></span>**[RS\_DEXT\_00041] Access Permissions** d

Permissions.

ISO specification [\[2\]](#page-7-1).

<span id="page-32-3"></span>**[RS\_DEXT\_00042] Security Levels** d

ISO specification [\[2\]](#page-7-1).

*Supporting Material:*

c*()*

*Description:* The Diagnostic Extract shall support the capability to specify Security Levels.

*Description:* The Diagnostic Extract shall support the formulation of environment conditions that enable the processing of diagnostic functionality.

diagnostic functionalities on the level of the diagnostic extract.

*Use Case:* The user wants to execute a diagnostic functionality that requires the vehicle to be stopped (i.e. the condition is that vehicle speed == 0).

<span id="page-33-1"></span>**2.6 Requirements against the Support for Function Inhibition**

identified further downstream the configuration.

elements that represent a function.

function inhibition.

Inhibition Manager [\[6\]](#page-7-5).

*Rationale:* In order to be able to define function inhibition, it is essential to have model

*Use Case:* The user wants to specify a function that can then be used in the scope of

34 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

This chapter contains a collection of requirements against the support for function in-

Extract needs to support the modeling of this aspect.

*Use Case:* The user wants to define Security Levels as part of a project.

ISO specification [\[2\]](#page-7-1).

<span id="page-33-0"></span>**[RS\_DEXT\_00079] Support for environment conditions** d

Communication Manager [\[3\]](#page-7-2).

The configuration of Security Levels represents an important angle of the configuration of the AUTOSAR diagnostic stack. Therefore, the Diagnostic

More information about this diagnostic service can be found in the respective

Some diagnostic functionalities are only safe if the vehicle is in a certain state.

More information can be found in the specification of the AUTOSAR Diagnostic

The Diagnostic Extract shall support the definition of a function for the purpose of function inhibition. The function shall have an identification by which it can be

More information can be found in the specification of the AUTOSAR Function

Therefore, it should be possible to specify the conditions for executing

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

c*()*

*Dependencies:* –

hibition in the diagnostic extract.

<span id="page-33-2"></span>**[RS\_DEXT\_00060] Function** d

c*()*

*Dependencies:* –

<span id="page-34-0"></span>**[RS\_DEXT\_00061] Relationship between functions and diagnostic events** d

*Rationale:* The disabling of reporting of diagnostic events is a core functionality of the Fim. It shall be possible to describe this aspect in the diagnostic extract

<span id="page-34-1"></span>**[RS\_DEXT\_00062] Pre-configuration of the Fim when the Dem configuration is**

that could be taken for the creation of the Fim's pre-configuration.

*Use Case:* The user wants to model the relation between functions and diagnostic events before the definition of the actual diagnostic events is available.

<span id="page-34-2"></span>**[RS\_DEXT\_00063] Relation between functions on Fim level and software-**

35 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The Diagnostic Extract shall support the relationship between a function and the diagnostic events that are no longer reported if the respective function is

It shall be possible to express the relationship between a function and the corresponding events on different levels of granularity. This means that it shall be possible to refer to single diagnostic events as well as to an entire collection

The user wants to specify how a specific function inhibits the reporting of a given collection of diagnostic events. Instead of having to refer to every single intended diagnostic event the user wants to have the ability to shortcut this effort by referring to a group of events formalized by means of the diagnostic

More information can be found in the specification of the AUTOSAR Function

At the point in time when the configuration of the Fim in the diagnostic extract is created it may be possible that the configuration of the Dem in the diagnostic

Therefore, there are no formalized representation of diagnostic events available

Therefore, the diagnostic extract shall provide the ability to define placeholders for diagnostic events that can be used in the pre-configuration of the Fim and later be replaced by the real diagnostic events when the Dem configuration in

The concept of a decentralized configuration supports the idea the certain parts of the diagnostic extract shall be defined independently from each other and then later merged to form the configuration of an entire diagnostic stack.

More information can be found in the specification of the AUTOSAR Function

c*()*

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

**not yet available** d

*Description:*

*Rationale:*

*Supporting Material:*

**components** d

c*()*

*Dependencies:* –

inhibited.

extract.

of diagnostic events.

Inhibition Manager [\[6\]](#page-7-5).

extract does not exist yet.

Inhibition Manager [\[6\]](#page-7-5).

the diagnostic extract becomes available.

*Description:* The diagnostic extract shall provide means to define the mapping of a function

*Use Case:* The user wants to specify which function in terms of the Fim is represented by

<span id="page-35-0"></span>**2.7 Requirements against the Support for diagnostics on J1939**

This chapter contains a collection of requirements against the support for diagnostics

*Rationale:* The so-called *Suspect Parameter Number* (SPN) is a prominent concept inside J1939 diagnostics. The SPN can also refer to physical properties.

*Description:* The diagnostic extract shall support the definition of freeze frames (both regular

5

36 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The definition of freeze frames on J1939 is an important part of the configuration of a J1939 diagnostics stack. *Use Case:* The user wants to define the content of J1939 freeze frames.

are available in the system description.

<span id="page-35-2"></span>**[RS\_DEXT\_00065] Definition of freeze frames on J1939** d

and expanded) on J1939

The concept of a function with in the Fim is quite abstract and needs further clarification as to which part of the application software on an AUTOSAR ECU

More information can be found in the specification of the AUTOSAR Function

The diagnostic extract shall support the definition of an SPN as well as the representation of a communication item in the system description along with its

The user wants to specify a J1939 SPN by means of the diagnostic extract. The user wants to specify how the SPN is represented in the system

description. The user wants to make sure that the intended physical properties

to a software-component.

actually corresponds to it.

Inhibition Manager [\[6\]](#page-7-5).

which part of the application software.

*Rationale:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Dependencies:* –

c*()*

*Dependencies:* –

on J1939 in the diagnostic extract.

–

<span id="page-35-1"></span>**[RS\_DEXT\_00064] Definition of an SPN** d

physical properties.

4

<span id="page-36-0"></span>**[RS\_DEXT\_00066] Mapping between a J1939 controller application and a**

*Use Case:* The user wants to specify the mapping between a *controller application* and a

*Description:* The diagnostic extract shall support the definition of a DTC in the domain of

*Use Case:* The user wants to specify a DTC within the configuration of the J1939

<span id="page-36-2"></span>**2.8 Requirements against the Support for OBD Diagnostic Ser-**

This chapter contains a collection of requirements against the context of OBD diagnos-

37 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

diagnostic stack in the diagnostic extract.

<span id="page-36-3"></span>**[RS\_DEXT\_00068] Definition of a Diagnostic Parameter Identifier** d

unit shall be mapped onto each other.

J1939 with all its specific properties.

properties of e.g. UDS DTCs.

part of the AUTOSAR application software.

The diagnostic extract shall support the specification of the mapping between the concept of a J1939 *controller application* and a part of the AUTOSAR application software represented by a single software-component.

The mapping between *controller application*s and software-component is an important part of "bridging the gap" between the technical domains of

AUTOSAR and J1939. The different approaches to the definition of a functional

The definition of a DTC is an important part of a diagnostic stack. The DTCs in the J1939 domain have specific properties that are clearly separate from the

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

**vices**

tic services according to [\[7\]](#page-7-6).

c*()*

*Dependencies:* –

–

–

<span id="page-36-1"></span>**[RS\_DEXT\_00067] Definition of J1939 DTC** d

**software-component** d

c*()*

–

The diagnostic extract shall support the formal definition of diagnostic

numerical identifier that shall be used for downstream configuration.

*Rationale:* A PID plays a central role in the modeling of OBD services. The definition of

<span id="page-37-0"></span>**[RS\_DEXT\_00069] Support for OBD Mode 0x01 (RequestCurrentPowertrainDiag-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x01, a.k.a.

<span id="page-37-1"></span>**[RS\_DEXT\_00070] Support for OBD Mode 0x02 (RequestPowertrainFreeze-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x02, a.k.a.

<span id="page-37-2"></span>**[RS\_DEXT\_00071] Support for OBD ModeModes 0x03 / 0x07 / 0x0A (RequestE-**

38 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The OBD mode 0x02 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x02 in the diagnostic extract.

RequestPowertrainFreezeFrameData.

PIDs is key for the support of OBD services. *Use Case:* The user wants to define a PID in order to model OBD services.

RequestCurrentPowertrainDiagnosticData.

*Rationale:* The OBD mode 0x01 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x01 in the diagnostic extract.

ISO specification [\[7\]](#page-7-6).

ISO specification [\[7\]](#page-7-6).

ISO specification [\[7\]](#page-7-6).

**missionRelatedDiagnosticTroubleCodes)** d

parameter identifiers (PID). The formal representation of the PID shall have a

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

*Description:*

*Supporting Material:*

**nosticData)** d

*Supporting Material:*

**FrameData)** d

*Supporting Material:*

c*()*

c*()*

*Dependencies:* [\[RS\\_DEXT\\_00068\]](#page-36-3)

*Dependencies:* [\[RS\\_DEXT\\_00068\]](#page-36-3)

c*()*

*Dependencies:* –

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x03 / 0x07 / 0x0A, a.k.a. RequestEmissionRelatedDiagnosticTroubleCodes.

*Use Case:* The user wants to model the OBD services 0x03 / 0x07 / 0x0A in the diagnostic

<span id="page-38-0"></span>**[RS\_DEXT\_00072] Support for OBD Mode 0x04 (ClearResetEmissionRelatedDi-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x04, a.k.a.

<span id="page-38-1"></span>**[RS\_DEXT\_00073] Support for OBD Mode 0x06 (RequestOnBoardMonitor-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x06, a.k.a.

<span id="page-38-2"></span>**[RS\_DEXT\_00074] Support for OBD Mode 0x08 (RequestControlOfOnBoardDe-**

39 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

RequestOnBoardMonitoringTestResults.

*Rationale:* The OBD mode 0x06 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x06 in the diagnostic extract.

ClearResetEmissionRelatedDiagnosticInformation. *Rationale:* The OBD mode 0x04 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x04 in the diagnostic extract.

diagnostic extract.

ISO specification [\[7\]](#page-7-6).

ISO specification [\[7\]](#page-7-6).

ISO specification [\[7\]](#page-7-6).

extract.

The OBD modes 0x03 / 0x07 / 0x0A are mandatory parts of the OBD functionality and therefore a representation of this mode is required in the

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

**agnosticInformation)** d

*Dependencies:* –

**ingTestResults)** d

*Dependencies:* –

*Supporting Material:*

c*()*

**vice)** d

*Supporting Material:*

c*()*

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x08, a.k.a.

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Rationale:* The OBD mode 0x08 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x08 in the diagnostic extract.

<span id="page-39-0"></span>**[RS\_DEXT\_00075] Support for OBD Mode 0x09 (RequestVehicleInformation)** d

*Rationale:* The OBD mode 0x09 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x09 in the diagnostic extract.

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x09, a.k.a.

*Description:* The diagnostic extract shall support the definition of a Diagnostic Test Identifier

<span id="page-39-2"></span>**[RS\_DEXT\_00077] Description of the utilization of UDS for supporting WWH-OBD**

*Description:* The diagnostic extract shall specify how the UDS diagnostic services shall be

5

40 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

utilized in order to implement WWH-OBD.

*Rationale:* The definition of a TID is required for the definition of the OBD model 0x09. *Use Case:* The user wants to define a TID that later shall be used in the definition of the

RequestControlOfOnBoardDevice.

ISO specification [\[7\]](#page-7-6).

RequestVehicleInformation.

ISO specification [\[7\]](#page-7-6).

OBD service 0x09.

ISO specification [\[7\]](#page-7-6).

<span id="page-39-1"></span>**[RS\_DEXT\_00076] Definition of Diagnostic Test Identifier** d

*Dependencies:* [\[RS\\_DEXT\\_00076\]](#page-39-1)

(TID)

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

c*()*

d

c*()*

c*()*

4

<span id="page-40-1"></span>**[RS\_DEXT\_00081]**{DRAFT} **Support for updating the Reporting Mode of Security**

*Description:* In some cases, it is necessary to update the reporting mode of certain security

41 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The reporting mode of security events can be a very important part of a

*Use Case:* The user wants to update the reporting mode of a given security event.

eliminates ambiguous configuration variants as good as possible.

The implementation of WWH-OBD basically means to use UDS services to emulate the behavior of OBD services. In order to harmonize the usage of UDS services for this purpose the diagnostic extract shall provide a specification that

The user wants to utilize WWH-OBD on an ECU that in general supports the UDS diagnostic services. The user wants to take advantage of specifications that clarify how UDS services shall be configured in the diagnostic extract for

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

**Events** d

*Dependencies:* –

*Supporting Material:*

c*()*

*Dependencies:* –

this purpose.

<span id="page-40-0"></span>**2.9 Miscellaneous Requirements**

This chapter contains a collection of miscellaneous requirements.

events via diagnostic services.

forensical analysis of an intrusion.

–

<span id="page-41-0"></span>**A History of Constraints and Specification Items**

**R4.2.1**

<span id="page-41-2"></span>**A.1.1 Added Traceables in R4.2.1**

[\[RS\\_DEXT\\_00003\]](#page-15-2) SessionControl [\[RS\\_DEXT\\_00004\]](#page-15-3) ECUReset

[\[RS\\_DEXT\\_00009\]](#page-17-0) SecurityAccess

[\[RS\\_DEXT\\_00014\]](#page-18-2) IOControl [\[RS\\_DEXT\\_00015\]](#page-19-0) RoutineControl [\[RS\\_DEXT\\_00016\]](#page-19-1) RequestDownload [\[RS\\_DEXT\\_00017\]](#page-19-2) RequestUpload [\[RS\\_DEXT\\_00018\]](#page-20-0) TransferData

[\[RS\\_DEXT\\_00010\]](#page-17-1) CommunicationControl [\[RS\\_DEXT\\_00011\]](#page-17-2) ReadDataByPeriodicIdentifier [\[RS\\_DEXT\\_00012\]](#page-18-0) DynamicallyDefineDataIdentifier

[\[RS\\_DEXT\\_00013\]](#page-18-1) WriteDataByIdentifier

[\[RS\\_DEXT\\_00019\]](#page-20-1) RequestTransferExit [\[RS\\_DEXT\\_00020\]](#page-20-2) WriteMemoryByAddress [\[RS\\_DEXT\\_00021\]](#page-21-0) ControlDTCSetting [\[RS\\_DEXT\\_00022\]](#page-21-1) ResponseOnEvent [\[RS\\_DEXT\\_00023\]](#page-24-3) Configuration of events [\[RS\\_DEXT\\_00024\]](#page-25-0) Configuration of DTCs [\[RS\\_DEXT\\_00025\]](#page-25-1) Combined Events [\[RS\\_DEXT\\_00026\]](#page-25-2) Enable Conditions [\[RS\\_DEXT\\_00027\]](#page-26-0) Storage Conditions [\[RS\\_DEXT\\_00028\]](#page-26-1) Enable Condition Groups [\[RS\\_DEXT\\_00029\]](#page-27-0) Storage Condition Groups

[\[RS\\_DEXT\\_00030\]](#page-27-1) Assignment of Enable Condition Groups [\[RS\\_DEXT\\_00031\]](#page-27-2) Assignment of Storage Condition Group [\[RS\\_DEXT\\_00032\]](#page-28-0) Configuration of Extended Data Records [\[RS\\_DEXT\\_00033\]](#page-28-1) Configuration of Snapshot Records [\[RS\\_DEXT\\_00034\]](#page-28-2) Description of Data Identifiers

[\[RS\\_DEXT\\_00035\]](#page-29-0) Description of Dynamic Data Identifiers [\[RS\\_DEXT\\_00036\]](#page-29-1) Description of Routine Identifiers [\[RS\\_DEXT\\_00037\]](#page-29-2) Description of I/O Identifiers [\[RS\\_DEXT\\_00038\]](#page-24-0) Description of array data types [\[RS\\_DEXT\\_00039\]](#page-24-1) Diagnostic Service Table [\[RS\\_DEXT\\_00040\]](#page-32-1) Diagnostic Sessions [\[RS\\_DEXT\\_00041\]](#page-32-2) Access Permissions [\[RS\\_DEXT\\_00042\]](#page-32-3) Security Levels

42 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00043\]](#page-23-1) Description of data elements

[\[RS\\_DEXT\\_00001\]](#page-12-3) Diagnostic Data Exchange

[\[RS\\_DEXT\\_00005\]](#page-16-0) ClearDiagnosticInformation [\[RS\\_DEXT\\_00006\]](#page-16-1) ReadDTCInformation [\[RS\\_DEXT\\_00007\]](#page-16-2) ReadDataByIdentifier [\[RS\\_DEXT\\_00008\]](#page-16-3) ReadMemoryByAddress

[RS\_DEXT\_00002] Distributed software development process

**Id Heading**

<span id="page-41-1"></span>**A.1 Constraint History of this Document according to AUTOSAR**

[\[RS\\_DEXT\\_00044\]](#page-13-0) Derivation of related ECU-C parameter

[\[RS\\_DEXT\\_00049\]](#page-22-1) Properties of individual diagnostic services

[\[RS\\_DEXT\\_00051\]](#page-22-3) Subfunctions of Diagnostic Services

ponentTypes [\[RS\\_DEXT\\_00053\]](#page-30-0) Debouncing of diagnostic events

[\[RS\\_DEXT\\_00048\]](#page-14-0) Diagnostic Properties that are specific for one ECU

[\[RS\\_DEXT\\_00050\]](#page-22-2) Properties of all diagnostic services of a given kind

[\[RS\\_DEXT\\_00052\]](#page-23-0) Mapping of diagnostic services to the PortPrototypes of ApplicationSwCom-

**Table A.1: Added Traceables in R4.2.1**

<span id="page-42-2"></span>**A.2 Constraint History of this Document according to AUTOSAR**

43 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00045\]](#page-31-0) Textual descriptions

[\[RS\\_DEXT\\_00054\]](#page-30-1) Operation cycles

<span id="page-42-0"></span>**A.1.2 Added Traceables in 4.2.1**

<span id="page-42-1"></span>**A.1.3 Deleted Traceables in 4.2.1**

<span id="page-42-3"></span>**A.2.1 Added Traceables in 4.2.2**

<span id="page-42-4"></span>**A.2.2 Changed Traceables in 4.2.2**

[\[RS\\_DEXT\\_00009\]](#page-17-0) SecurityAccess

[\[RS\\_DEXT\\_00010\]](#page-17-1) CommunicationControl [\[RS\\_DEXT\\_00011\]](#page-17-2) ReadDataByPeriodicIdentifier

[\[RS\\_DEXT\\_00005\]](#page-16-0) ClearDiagnosticInformation [\[RS\\_DEXT\\_00006\]](#page-16-1) ReadDTCInformation [\[RS\\_DEXT\\_00007\]](#page-16-2) ReadDataByIdentifier [\[RS\\_DEXT\\_00008\]](#page-16-3) ReadMemoryByAddress

**Id Heading** [\[RS\\_DEXT\\_00003\]](#page-15-2) SessionControl [\[RS\\_DEXT\\_00004\]](#page-15-3) ECUReset

**R4.2.2**

[\[RS\\_DEXT\\_00057\]](#page-21-2) RequestFileTransfer

[\[RS\\_DEXT\\_00055\]](#page-30-2) Aging [\[RS\\_DEXT\\_00056\]](#page-30-3) Indicator

none

none

none

[\[RS\\_DEXT\\_00047\]](#page-22-0) Custom Diagnostic Service

[\[RS\\_DEXT\\_00046\]](#page-13-1) Variants

[\[RS\\_DEXT\\_00012\]](#page-18-0) DynamicallyDefineDataIdentifier

**Table A.2: Changed Traceables in 4.2.2**

<span id="page-43-4"></span>**A.3 Constraint History of this Document according to AUTOSAR**

[\[RS\\_DEXT\\_00062\]](#page-34-1) Pre-configuration of the Fim when the Dem configuration is not yet available

44 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00063\]](#page-34-2) Relation between functions on Fim level and software-components

[\[RS\\_DEXT\\_00013\]](#page-18-1) WriteDataByIdentifier

[\[RS\\_DEXT\\_00019\]](#page-20-1) RequestTransferExit [\[RS\\_DEXT\\_00020\]](#page-20-2) WriteMemoryByAddress [\[RS\\_DEXT\\_00021\]](#page-21-0) ControlDTCSetting [\[RS\\_DEXT\\_00022\]](#page-21-1) ResponseOnEvent

<span id="page-43-0"></span>**A.2.3 Deleted Traceables in 4.2.2**

<span id="page-43-1"></span>**A.2.4 Added Constraints in 4.2.2**

<span id="page-43-2"></span>**A.2.5 Changed Constraints in 4.2.2**

<span id="page-43-3"></span>**A.2.6 Deleted Constraints in 4.2.2**

<span id="page-43-5"></span>**A.3.1 Added Traceables in 4.3.0**

[\[RS\\_DEXT\\_00058\]](#page-14-1) Indicate that an ECU supports ODB [\[RS\\_DEXT\\_00059\]](#page-15-0) Support for different protocols

[\[RS\\_DEXT\\_00061\]](#page-34-0) Relationship between functions and diagnostic events

**Id Heading**

[\[RS\\_DEXT\\_00060\]](#page-33-2) Function

[\[RS\\_DEXT\\_00064\]](#page-35-1) Definition of an SPN

none

none

none

none

**R4.3.0**

[\[RS\\_DEXT\\_00014\]](#page-18-2) IOControl [\[RS\\_DEXT\\_00015\]](#page-19-0) RoutineControl [\[RS\\_DEXT\\_00016\]](#page-19-1) RequestDownload [\[RS\\_DEXT\\_00017\]](#page-19-2) RequestUpload [\[RS\\_DEXT\\_00018\]](#page-20-0) TransferData

[\[RS\\_DEXT\\_00065\]](#page-35-2) Definition of freeze frames on J1939

[\[RS\\_DEXT\\_00068\]](#page-36-3) Definition of a Diagnostic Parameter Identifier

DiagnosticTroubleCodes)

[\[RS\\_DEXT\\_00067\]](#page-36-1) Definition of J1939 DTC

tion)

[\[RS\\_DEXT\\_00076\]](#page-39-1) Definition of Diagnostic Test Identifier

[\[RS\\_DEXT\\_00079\]](#page-33-0) Support for environment conditions

[\[RS\\_DEXT\\_00030\]](#page-27-1) Assignment of Enable Condition Groups [\[RS\\_DEXT\\_00031\]](#page-27-2) Assignment of Storage Condition Group [\[RS\\_DEXT\\_00032\]](#page-28-0) Configuration of Extended Data Records [\[RS\\_DEXT\\_00033\]](#page-28-1) Configuration of Snapshot Records [\[RS\\_DEXT\\_00034\]](#page-28-2) Description of Data Identifiers

[\[RS\\_DEXT\\_00035\]](#page-29-0) Description of Dynamic Data Identifiers [\[RS\\_DEXT\\_00036\]](#page-29-1) Description of Routine Identifiers [\[RS\\_DEXT\\_00037\]](#page-29-2) Description of I/O Identifiers [\[RS\\_DEXT\\_00038\]](#page-24-0) Description of array data types [\[RS\\_DEXT\\_00039\]](#page-24-1) Diagnostic Service Table [\[RS\\_DEXT\\_00040\]](#page-32-1) Diagnostic Sessions [\[RS\\_DEXT\\_00041\]](#page-32-2) Access Permissions [\[RS\\_DEXT\\_00042\]](#page-32-3) Security Levels

[\[RS\\_DEXT\\_00044\]](#page-13-0) Derivation of related ECU-C parameter

[\[RS\\_DEXT\\_00049\]](#page-22-1) Properties of individual diagnostic services

[\[RS\\_DEXT\\_00048\]](#page-14-0) Diagnostic Properties that are specific for one ECU

[\[RS\\_DEXT\\_00050\]](#page-22-2) Properties of all diagnostic services of a given kind

45 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00043\]](#page-23-1) Description of data elements

[\[RS\\_DEXT\\_00047\]](#page-22-0) Custom Diagnostic Service

[\[RS\\_DEXT\\_00045\]](#page-31-0) Textual descriptions

[\[RS\\_DEXT\\_00046\]](#page-13-1) Variants

<span id="page-44-0"></span>**A.3.2 Changed Traceables in 4.3.0**

[\[RS\\_DEXT\\_00001\]](#page-12-3) Diagnostic data exchange [\[RS\\_DEXT\\_00023\]](#page-24-3) Configuration of events [\[RS\\_DEXT\\_00024\]](#page-25-0) Configuration of DTCs [\[RS\\_DEXT\\_00025\]](#page-25-1) Combined Events [\[RS\\_DEXT\\_00026\]](#page-25-2) Enable Conditions [\[RS\\_DEXT\\_00027\]](#page-26-0) Storage Conditions [\[RS\\_DEXT\\_00028\]](#page-26-1) Enable Condition Groups [\[RS\\_DEXT\\_00029\]](#page-27-0) Storage Condition Groups

**Id Heading**

[\[RS\\_DEXT\\_00078\]](#page-31-1) Support for In Use Monitor Performance Ratio

[\[RS\\_DEXT\\_00066\]](#page-36-0) Mapping between a J1939 controller application and a software-component

[\[RS\\_DEXT\\_00069\]](#page-37-0) Support for OBD Mode 0x01 (RequestCurrentPowertrainDiagnosticData) [\[RS\\_DEXT\\_00070\]](#page-37-1) Support for OBD Mode 0x02 (RequestPowertrainFreezeFrameData)

[\[RS\\_DEXT\\_00071\]](#page-37-2) Support for OBD ModeModes 0x03 / 0x07 / 0x0A (RequestEmissionRelated-

[\[RS\\_DEXT\\_00072\]](#page-38-0) Support for OBD Mode 0x04 (ClearResetEmissionRelatedDiagnosticInforma-

**Table A.3: Added Traceables in 4.3.0**

[\[RS\\_DEXT\\_00073\]](#page-38-1) Support for OBD Mode 0x06 (RequestOnBoardMonitoringTestResults) [\[RS\\_DEXT\\_00074\]](#page-38-2) Support for OBD Mode 0x08 (RequestControlOfOnBoardDevice) [\[RS\\_DEXT\\_00075\]](#page-39-0) Support for OBD Mode 0x09 (RequestVehicleInformation)

[\[RS\\_DEXT\\_00077\]](#page-39-2) Description of the utilization of UDS for supporting WWH-OBD

[\[RS\\_DEXT\\_00051\]](#page-22-3) Subfunctions of Diagnostic Services

ponentTypes [\[RS\\_DEXT\\_00053\]](#page-30-0) Debouncing of diagnostic events

[RS\_DEXT\_00002] Distributed software development process

[\[RS\\_DEXT\\_00054\]](#page-30-1) Operation cycles

<span id="page-45-0"></span>**A.3.3 Deleted Traceables in 4.3.0**

<span id="page-45-1"></span>**A.3.4 Added Constraints in 4.3.0**

<span id="page-45-2"></span>**A.3.5 Changed Constraints in 4.3.0**

<span id="page-45-3"></span>**A.3.6 Deleted Constraints in 4.3.0**

<span id="page-45-5"></span>**A.4.1 Added Traceables in R4.3.1**

<span id="page-45-6"></span>**A.4.2 Changed Traceables in R4.3.1**

**Id Heading**

none

none

none

none

none

**R4.3.1**

[\[RS\\_DEXT\\_00057\]](#page-21-2) RequestFileTransfer

[\[RS\\_DEXT\\_00055\]](#page-30-2) Aging [\[RS\\_DEXT\\_00056\]](#page-30-3) Indicator

[\[RS\\_DEXT\\_00052\]](#page-23-0) Mapping of diagnostic services to the PortPrototypes of ApplicationSwCom-

**Table A.4: Changed Traceables in 4.3.0**

**Table A.5: Deleted Traceables in 4.3.0**

<span id="page-45-4"></span>**A.4 Constraint History of this Document according to AUTOSAR**

46 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-46-1"></span>**A.5 Constraint History of this Document according to AUTOSAR**

<span id="page-46-5"></span>**A.6 Constraint History of this Document according to AUTOSAR**

47 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-46-0"></span>**A.4.3 Deleted Traceables in R4.3.1**

<span id="page-46-2"></span>**A.5.1 Added Traceables in R4.4.0**

<span id="page-46-3"></span>**A.5.2 Changed Traceables in R4.4.0**

<span id="page-46-4"></span>**A.5.3 Deleted Traceables in R4.4.0**

<span id="page-46-6"></span>**A.6.1 Added Traceables in R19-11**

<span id="page-46-7"></span>**A.6.2 Changed Traceables in R19-11**

<span id="page-46-8"></span>**A.6.3 Deleted Traceables in R19-11**

none

none

none

none

none

none

none

**R4.4.0**

**R19-11**

<span id="page-47-0"></span>**A.7 Constraint History of this Document according to AUTOSAR**

**Table A.6: Added Traceables in R20-11**

<span id="page-47-4"></span>**A.8 Constraint History of this Document according to AUTOSAR**

48 of 48 Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

**R20-11**

none

none

none

none

none

**R21-11**

<span id="page-47-1"></span>**A.7.1 Added Traceables in R20-11**

<span id="page-47-2"></span>**A.7.2 Changed Traceables in R20-11**

<span id="page-47-3"></span>**A.7.3 Deleted Traceables in R20-11**

<span id="page-47-5"></span>**A.8.1 Added Traceables in R21-11**

<span id="page-47-6"></span>**A.8.2 Changed Traceables in R21-11**

<span id="page-47-7"></span>**A.8.3 Deleted Traceables in R21-11**

[\[RS\\_DEXT\\_00080\]](#page-31-2) Support for persisting Security Events

[\[RS\\_DEXT\\_00081\]](#page-40-1) Support for updating the Reporting Mode of Security Events

**Number Heading**