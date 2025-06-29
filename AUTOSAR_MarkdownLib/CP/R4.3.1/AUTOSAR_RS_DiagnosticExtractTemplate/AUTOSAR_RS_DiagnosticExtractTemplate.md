**Document Title** Requirements on Diagnostic

**Document Change History**

• Editorial changes

Fim

J1939

• Initial Release.

— AUTOSAR CONFIDENTIAL —

• Add requirements for OBD

• Add requirements for the support of

• Add requirements for the support of

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications /

• Minor corrections / clarifications /

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 681

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

1 of 41

Extract Template

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 41

writing from the publisher.

[1 Introduction](#page-6-0) 7

[2 Requirements](#page-10-0) 11

[2.1 Relation to AUTOSAR Features](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11 [2.2 General Requirements](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[RS\\_DEXT\\_00001\] Diagnostic data exchange](#page-10-3) . . . . . . . . . . . . . . . 11 [\[RS\\_DEXT\\_00044\] Derivation of related ECU-C parameter](#page-11-0) . . . . . . . 12 [\[RS\\_DEXT\\_00046\] Variants](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [\[RS\\_DEXT\\_00048\] Diagnostic Properties that are specific for one ECU](#page-12-0) 13 [\[RS\\_DEXT\\_00058\] Indicate that an ECU supports ODB](#page-12-1) . . . . . . . . . 13 [\[RS\\_DEXT\\_00059\] Support for different protocols](#page-12-2) . . . . . . . . . . . . 13 [2.3 Requirements against the Support for UDS Diagnostic Services](#page-13-0) . . . . 14 [\[RS\\_DEXT\\_00003\] SessionControl](#page-13-1) . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_DEXT\\_00004\] ECUReset](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_DEXT\\_00005\] ClearDiagnosticInformation](#page-13-3) . . . . . . . . . . . . . . 14 [\[RS\\_DEXT\\_00006\] ReadDTCInformation](#page-13-4) . . . . . . . . . . . . . . . . . 14 [\[RS\\_DEXT\\_00007\] ReadDataByIdentifier](#page-14-0) . . . . . . . . . . . . . . . . . 15 [\[RS\\_DEXT\\_00008\] ReadMemoryByAddress](#page-14-1) . . . . . . . . . . . . . . . 15 [\[RS\\_DEXT\\_00009\] SecurityAccess](#page-14-2) . . . . . . . . . . . . . . . . . . . . . 15 [\[RS\\_DEXT\\_00010\] CommunicationControl](#page-14-3) . . . . . . . . . . . . . . . . 16 [\[RS\\_DEXT\\_00011\] ReadDataByPeriodicIdentifier](#page-15-0) . . . . . . . . . . . . . 16 [\[RS\\_DEXT\\_00012\] DynamicallyDefineDataIdentifier](#page-15-1) . . . . . . . . . . . 16 [\[RS\\_DEXT\\_00013\] WriteDataByIdentifier](#page-15-2) . . . . . . . . . . . . . . . . . 16 [\[RS\\_DEXT\\_00014\] IOControl](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00015\] RoutineControl](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00016\] RequestDownload](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_DEXT\\_00017\] RequestUpload](#page-16-3) . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00018\] TransferData](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00019\] RequestTransferExit](#page-17-1) . . . . . . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00020\] WriteMemoryByAddress](#page-17-2) . . . . . . . . . . . . . . . 18 [\[RS\\_DEXT\\_00021\] ControlDTCSetting](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00022\] ResponseOnEvent](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00057\] RequestFileTransfer](#page-18-2) . . . . . . . . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00047\] Custom Diagnostic Service](#page-18-3) . . . . . . . . . . . . . . 19 [\[RS\\_DEXT\\_00049\] Properties of individual diagnostic services](#page-19-0) . . . . . 20 [\[RS\\_DEXT\\_00050\] Properties of all diagnostic services of a given kind](#page-19-1) 20 [\[RS\\_DEXT\\_00051\] Subfunctions of Diagnostic Services](#page-19-2) . . . . . . . . . 20

[\[RS\\_DEXT\\_00052\] Mapping of diagnostic services to the PortProto-](#page-20-0)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_DEXT\\_00043\] Description of data elements](#page-20-1) . . . . . . . . . . . . . 21

[types of ApplicationSwComponentTypes](#page-20-0) . . . . . . . . . . . 21

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[1.1 Scope of this document](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.2 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3 Guidelines](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [1.4 Requirements Tracing](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

3 of 41

[\[RS\\_DEXT\\_00038\] Description of array data types](#page-20-2) . . . . . . . . . . . . 21 [\[RS\\_DEXT\\_00039\] Diagnostic Service Table](#page-21-0) . . . . . . . . . . . . . . . 22 [2.4 Requirements against Event Handling](#page-21-1) . . . . . . . . . . . . . . . . . . 22 [\[RS\\_DEXT\\_00023\] Configuration of events](#page-21-2) . . . . . . . . . . . . . . . . 22 [\[RS\\_DEXT\\_00024\] Configuration of DTCs](#page-21-3) . . . . . . . . . . . . . . . . . 22 [\[RS\\_DEXT\\_00025\] Combined Events](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [\[RS\\_DEXT\\_00026\] Enable Conditions](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [\[RS\\_DEXT\\_00027\] Storage Conditions](#page-22-2) . . . . . . . . . . . . . . . . . . 23 [\[RS\\_DEXT\\_00028\] Enable Condition Groups](#page-23-0) . . . . . . . . . . . . . . . 24 [\[RS\\_DEXT\\_00029\] Storage Condition Groups](#page-23-1) . . . . . . . . . . . . . . 24 [\[RS\\_DEXT\\_00030\] Assignment of Enable Condition Groups](#page-23-2) . . . . . . 24 [\[RS\\_DEXT\\_00031\] Assignment of Storage Condition Group](#page-24-0) . . . . . . . 25 [\[RS\\_DEXT\\_00032\] Configuration of Extended Data Records](#page-24-1) . . . . . . 25 [\[RS\\_DEXT\\_00033\] Configuration of Snapshot Records](#page-24-2) . . . . . . . . . 25 [\[RS\\_DEXT\\_00034\] Description of Data Identifiers](#page-25-0) . . . . . . . . . . . . 26 [\[RS\\_DEXT\\_00035\] Description of Dynamic Data Identifiers](#page-25-1) . . . . . . . 26 [\[RS\\_DEXT\\_00036\] Description of Routine Identifiers](#page-25-2) . . . . . . . . . . . 26 [\[RS\\_DEXT\\_00037\] Description of I/O Identifiers](#page-25-3) . . . . . . . . . . . . . 26 [\[RS\\_DEXT\\_00053\] Debouncing of diagnostic events](#page-26-0) . . . . . . . . . . . 27 [\[RS\\_DEXT\\_00054\] Operation cycles](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 [\[RS\\_DEXT\\_00055\] Aging](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [\[RS\\_DEXT\\_00056\] Indicator](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [\[RS\\_DEXT\\_00045\] Textual descriptions](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [\[RS\\_DEXT\\_00078\] Support for In Use Monitor Performance Ratio](#page-27-2) . . . 28 [2.5 Requirements against Sessions and Security](#page-28-0) . . . . . . . . . . . . . . 29 [\[RS\\_DEXT\\_00040\] Diagnostic Sessions](#page-28-1) . . . . . . . . . . . . . . . . . . 29 [\[RS\\_DEXT\\_00041\] Access Permissions](#page-28-2) . . . . . . . . . . . . . . . . . . 29 [\[RS\\_DEXT\\_00042\] Security Levels](#page-28-3) . . . . . . . . . . . . . . . . . . . . . 29 [\[RS\\_DEXT\\_00079\] Support for environment conditions](#page-28-4) . . . . . . . . . 29 [2.6 Requirements against the Support for Function Inhibition](#page-29-0) . . . . . . . . 30 [\[RS\\_DEXT\\_00060\] Function](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [\[RS\\_DEXT\\_00061\] Relationship between functions and diagnostic events](#page-29-2) 30

[\[RS\\_DEXT\\_00062\] Pre-configuration of the Fim when the Dem configu-](#page-30-0)

[\[RS\\_DEXT\\_00063\] Relation between functions on Fim level and](#page-30-1)

[2.7 Requirements against the Support for diagnostics on J1939](#page-30-2) . . . . . . 31 [\[RS\\_DEXT\\_00064\] Definition of an SPN](#page-30-3) . . . . . . . . . . . . . . . . . . 32 [\[RS\\_DEXT\\_00065\] Definition of freeze frames on J1939](#page-31-0) . . . . . . . . . 32

[\[RS\\_DEXT\\_00066\] Mapping between a J1939 controller application and](#page-31-1)

[\[RS\\_DEXT\\_00069\] Support for OBD Mode 0x01 \(RequestCurrentPow-](#page-32-2)

— AUTOSAR CONFIDENTIAL —

4 of 41

[\[RS\\_DEXT\\_00067\] Definition of J1939 DTC](#page-31-2) . . . . . . . . . . . . . . . . 32 [2.8 Requirements against the Support for OBD Diagnostic Services](#page-32-0) . . . . 33 [\[RS\\_DEXT\\_00068\] Definition of a Diagnostic Parameter Identifier](#page-32-1) . . . . 33

[ration is not yet available](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31

[software-components](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31

[a software-component](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . 32

[ertrainDiagnosticData\)](#page-32-2) . . . . . . . . . . . . . . . . . . . . . 33

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00070\] Support for OBD Mode 0x02 \(RequestPowertrain-](#page-32-3)

[\[RS\\_DEXT\\_00071\] Support for OBD ModeModes 0x03 / 0x07 / 0x0A](#page-33-0)

[\[RS\\_DEXT\\_00072\] Support for OBD Mode 0x04 \(ClearResetEmission-](#page-33-1)

[\[RS\\_DEXT\\_00073\] Support for OBD Mode 0x06 \(RequestOnBoard-](#page-33-2)

[\[RS\\_DEXT\\_00074\] Support for OBD Mode 0x08 \(RequestControlOfOn-](#page-34-0)

[\[RS\\_DEXT\\_00075\] Support for OBD Mode 0x09 \(RequestVehicleInfor-](#page-34-1)

[\[RS\\_DEXT\\_00077\] Description of the utilization of UDS for supporting](#page-34-3)

[A.1 Constraint History of this Document according to AUTOSAR R4.2.1](#page-36-1) . . 37 [A.1.1 Added Traceables in R4.2.1](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [A.1.2 Added Traceables in 4.2.1](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [A.1.3 Deleted Traceables in 4.2.1](#page-37-1) . . . . . . . . . . . . . . . . . . . 38 [A.2 Constraint History of this Document according to AUTOSAR R4.2.2](#page-37-2) . . 38 [A.2.1 Added Traceables in 4.2.2](#page-37-3) . . . . . . . . . . . . . . . . . . . . 38 [A.2.2 Changed Traceables in 4.2.2](#page-37-4) . . . . . . . . . . . . . . . . . . 38 [A.2.3 Deleted Traceables in 4.2.2](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [A.2.4 Added Constraints in 4.2.2](#page-38-1) . . . . . . . . . . . . . . . . . . . 39 [A.2.5 Changed Constraints in 4.2.2](#page-38-2) . . . . . . . . . . . . . . . . . . 39 [A.2.6 Deleted Constraints in 4.2.2](#page-38-3) . . . . . . . . . . . . . . . . . . 39 [A.3 Constraint History of this Document according to AUTOSAR R4.3.0](#page-38-4) . . 39 [A.3.1 Added Traceables in 4.3.0](#page-38-5) . . . . . . . . . . . . . . . . . . . . 39 [A.3.2 Changed Traceables in 4.3.0](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [A.3.3 Deleted Traceables in 4.3.0](#page-40-0) . . . . . . . . . . . . . . . . . . . 41 [A.3.4 Added Constraints in 4.3.0](#page-40-1) . . . . . . . . . . . . . . . . . . . 41 [A.3.5 Changed Constraints in 4.3.0](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [A.3.6 Deleted Constraints in 4.3.0](#page-40-3) . . . . . . . . . . . . . . . . . . 41

[A History of Constraints and Specification Items](#page-36-0) 37

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

5 of 41

[\[RS\\_DEXT\\_00076\] Definition of Diagnostic Test Identifier](#page-34-2) . . . . . . . . 35

[FreezeFrameData\)](#page-32-3) . . . . . . . . . . . . . . . . . . . . . . . . 33

[\(RequestEmissionRelatedDiagnosticTroubleCodes\)](#page-33-0) . . . . . 34

[RelatedDiagnosticInformation\)](#page-33-1) . . . . . . . . . . . . . . . . . 34

[MonitoringTestResults\)](#page-33-2) . . . . . . . . . . . . . . . . . . . . . 34

[BoardDevice\)](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[mation\)](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[WWH-OBD](#page-34-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

**Bibliography**

<span id="page-5-0"></span>[1] Standardization Template

lease 2006-12) <http://www.iso.org>

<http://www.iso.org>

<http://www.iso.org>

6 of 41

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-5-3"></span>[4] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-5-5"></span>[6] Specification of Function Inhibition Manager AUTOSAR\_SWS\_FunctionInhibitionManager

<span id="page-5-4"></span>[5] Motor Vehicle Pollution Control Devices

<span id="page-5-2"></span>[3] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager

<span id="page-5-1"></span>[2] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

<span id="page-5-6"></span>[7] Road vehicles – Communication between vehicle and external equipment for emission-related diagnostic – Part 5: Emission-related diagnostic services.

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-6-0"></span>**1 Introduction**

for diagnostic functionality.

7 of 41

<span id="page-6-1"></span>**1.1 Scope of this document**

This document collects the requirements on the Diagnostic Extract.

code generation process for diagnostic modules DCM and DEM.

• Support of distributed development for diagnostic functionality

• Exchange of diagnostic data for DCM and DEM

The main goal of the Diagnostic Extract is to exchange diagnostic data between the different parties involved in the diagnostic development process to support the automatic

Further, the Diagnostic Extract is used to support the distributed development process

Below, the key aspects for the usage of the Diagnostic Extract are mentioned again:

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-7-0"></span>**1.2 Document Conventions**

([\[1\]](#page-5-0)).

8 of 41

Traceability ([\[1\]](#page-5-0)).

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

Each Requirement shall only contain one requirement. A Requirement is atomic

<span id="page-8-0"></span>**1.3 Guidelines**

• Redundancy

ments.

• Clearness

• Atomicity

• Testability

• Traceability

9 of 41

ments shall have the following properties:

terms that are not in the glossary must be defined.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

if it cannot be split up in further requirements.

Currently no requirements tracing is provided for this document. Requirement tracing

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-9-0"></span>**1.4 Requirements Tracing**

will be included in later revision.

10 of 41

<span id="page-10-0"></span>**2 Requirements**

ality.

<span id="page-10-1"></span>**2.1 Relation to AUTOSAR Features**

by the requirements on the Diagnostic Extract.

<span id="page-10-3"></span>**[RS\_DEXT\_00001] Diagnostic data exchange** d

information.

supplier.

<span id="page-10-2"></span>**2.2 General Requirements**

the Diagnostic Extract.

*Type:* valid

*Rationale:*

*Use Case:*

11 of 41

*Dependencies:* –

The section describes a list of features that should be addressed by the requirements:

work-share in large inter and intra-company development. groups

• [RS\_BRF\_01112] AUTOSAR shall offer interfaces to boot loaders.

• [RS\_Main\_00300] AUTOSAR shall provide data exchange formats to support

• [RS\_BRF\_01440] AUTOSAR services shall support system diagnostic function-

This is a short selection of features and main requirements which need to be fulfilled

This chapter contains a collection of general requirements that apply for all aspects of

The configuration of the AUTOSAR diagnostics stack, in the vast majority of cases, is a joint effort with contributions from the OEM and the respective ECU

For this purpose, the OEM and the supplier need to be able to exchange configuration information with as little friction as possible. In general, arbitrary combinations of particular OEMs and specific suppliers are possible. To make this work it is necessary to standardize the data exchanged between the

0. OEM delivers a partial configuration to a supplier that in turn is expected to fill in the missing pieces and/or review and (where applicable)

organization parts. By this means a distributed software development is

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

0. Supplier feeds back reviewed diagnostics configuration to the OEM. 0. Supplier delivers the final configuration of the diagnostics stack back to the OEM such that the latter is able to derive a tester configuration from

0. Suppliers or OEMs use the Diagnostic Extract to exchange the information within the company between related responsible

*Description:* The diagnostic extract shall support the exchange of diagnostics-related

overwrite configuration done by the OEM.

— AUTOSAR CONFIDENTIAL —

affected parties to the necessary extent.

supported within the company.

this data.

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Use Case:*

12 of 41

*Dependencies:* –

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

<span id="page-11-1"></span>**[RS\_DEXT\_00046] Variants** d

c*()*

*Material:* –

*Type:* valid

projects.

<span id="page-11-0"></span>**[RS\_DEXT\_00044] Derivation of related ECU-C parameter** d

parameters for Dcm, Fim and Dem.

description can be exchanged.

*Description:* The Diagnostic Extract shall support variants.

these variants and react accordingly.

corresponding system description.

*Description:* The Diagnostic Extract shall support the derivation of related ECU-C

A concrete configuration of an AUTOSAR diagnostic stack on the level of ECUC is, by definition, not portable. It is very much focused on specific details that reflect the specific implementation of the particular diagnostic stack. This approach is reasonable because it allows for a deeper optimization of the software stack than a general and more abstract approach would support. However, the more abstract approach has other benefits in terms of being exchangeable across different organizations and, to some extent, even

Therefore, it is reasonable to define a general and more abstract way of configuring the diagnostic stack for which the ultimate goal is to derive the

A user wants the specify configuration of the diagnostic stack in a general way that can be exchanged with project partners in the same way that e.g. a system

The user wants to specify the diagnostic information on the same conceptual level as the system extract and the user wants to relate from the diagnostic configuration to elements of a system extract where applicable. Finally, someone wants to take this information that is described on a higher

conceptual level and use if for the derivation of configuration information on the much more specific (and, consequently, less portable) level that is ECUC.

AUTOSAR models in general may consist of different variants of the same aspect. The modeling of different variants on one end may have an impact on an other end, i.e. the other end also needs variants in order to properly implement model consistency. In other words, if the configuration of an ECU (e.g. in terms of a system description) has variants it is more or less likely that also the configuration of the diagnostic stack on the ECU needs to consider

On top of that, the diagnostic extract may need to define variants out of a totally different motivation that is not connected to the existence of variants in the

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The user needs to consider existing variants in the corresponding system description and therefore introduce variant points that bind with the same expressions as the applicable variation points in the system description.

— AUTOSAR CONFIDENTIAL —

concrete and non-portable specific configuration to a large extent.

<span id="page-12-0"></span>**[RS\_DEXT\_00048] Diagnostic Properties that are specific for one ECU** d

are specific for a given ECU.

<span id="page-12-1"></span>**[RS\_DEXT\_00058] Indicate that an ECU supports ODB** d

ECU supports OBD

<span id="page-12-2"></span>**[RS\_DEXT\_00059] Support for different protocols** d

protocols.

properties individually.

ECUs.

*Description:* The Diagnostic Extract shall support the definition of diagnostic properties that

*Description:* The diagnostic extract shall allow for the definition of whether (and how) a given

depend on the information about the OBD capabilities of a given ECU.

protocols (e.g. UDS, OBD, etc.) and their priority in relation to each other.

Different protocols shall be handled with different priorities. This requires a formal definition of a diagnostic protocol and its relation to further model

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* There are certain switches to be set in the downstream configuration that

*Description:* The diagnostic extract shall support the definition of different diagnostic

elements that are already part of the diagnostic extract. *Use Case:* The user wants to define a diagnostic extract that supports different diagnostic

— AUTOSAR CONFIDENTIAL —

*Use Case:* The user wants to specify the applicability of OBD for a given ECU

Some properties differ from ECU to ECU. In case the diagnostic extract covers multiple ECUs at the same time it is necessary to express their diagnostic

The user wants to specify a diagnostic extract consisting of several ECUs and the user wants to define certain properties individually for each of the included

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

c*()*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

13 of 41

c*()*

*Material:* –

*Type:* valid

<span id="page-13-0"></span>**2.3 Requirements against the Support for UDS Diagnostic Ser-**

This chapter contains a collection of requirements against the context of UDS diagnos-

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x10

*Rationale:* The usage of different diagnostic sessions is very common and therefore needs to be supported by the Diagnostic Extract Template.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x11

*Rationale:* The ability to reset the server is crucial for conducing a diagnostic session.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x14

*Rationale:* The service allows for clearing the diagnostic memory of a server. This is a

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x19

— AUTOSAR CONFIDENTIAL —

*Use Case:* The user wants to clear diagnostic memory on the connected server.

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Use Case:* Support the switching from one diagnostic session to another.

**vices**

tic services according to [\[2\]](#page-5-1).

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Supporting Material:*

<span id="page-13-2"></span>**[RS\_DEXT\_00004] ECUReset** d

*Supporting Material:*

c*()*

c*()*

c*()*

14 of 41

<span id="page-13-1"></span>**[RS\_DEXT\_00003] SessionControl** d

(SessionControl).

ISO specification [\[2\]](#page-5-1).

(ECUReset).

*Use Case:* The user wants to reset the connected server.

(ClearDiagnosticInformation).

frequently used functionality.

ISO specification [\[2\]](#page-5-1).

(ReadDTCInformation).

<span id="page-13-4"></span>**[RS\_DEXT\_00006] ReadDTCInformation** d

ISO specification [\[2\]](#page-5-1).

<span id="page-13-3"></span>**[RS\_DEXT\_00005] ClearDiagnosticInformation** d

*Rationale:* The service allows for accessing the status of a diagnostic trouble code on the

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x22

*Rationale:* The service allows for reading values on the server according to the definition of a given data identifier. This is a frequently used functionality.

*Use Case:* The user wants to read the values associated with a given data identifier from

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x23

*Rationale:* The service allows for accessing the content of a piece of memory on the server. This is a frequently used functionality. *Use Case:* The user wants to read memory content from the diagnostic server.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x27

*Rationale:* This service allows for data and diagnostic services for which specific security

— AUTOSAR CONFIDENTIAL —

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

The application of security restrictions limits the access to data and diagnostic services to authorized personnel. The restriction may be applied for safety

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

server. This is a frequently used functionality. *Use Case:* The user wants to access DTC information via a tester on the server.

ISO specification [\[2\]](#page-5-1).

(ReadDataByIdentifier).

ISO specification [\[2\]](#page-5-1).

(ReadMemoryByAddress).

ISO specification [\[2\]](#page-5-1).

(SecurityAccess).

restrictions apply.

and/or security reasons.

ISO specification [\[2\]](#page-5-1).

<span id="page-14-2"></span>**[RS\_DEXT\_00009] SecurityAccess** d

<span id="page-14-0"></span>**[RS\_DEXT\_00007] ReadDataByIdentifier** d

the server.

<span id="page-14-1"></span>**[RS\_DEXT\_00008] ReadMemoryByAddress** d

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

<span id="page-14-3"></span>c*()*

15 of 41

*Supporting Material:*

c*()*

c*()*

*Supporting Material:*

c*()*

**[RS\_DEXT\_00010] CommunicationControl** d

(CommunicationControl).

ISO specification [\[2\]](#page-5-1).

<span id="page-15-0"></span>**[RS\_DEXT\_00011] ReadDataByPeriodicIdentifier** d

ISO specification [\[2\]](#page-5-1).

<span id="page-15-1"></span>**[RS\_DEXT\_00012] DynamicallyDefineDataIdentifier** d

(DynamicallyDefineDataIdentifier).

diagnostic session is ongoing.

ISO specification [\[2\]](#page-5-1).

(WriteDataByIdentifier).

<span id="page-15-2"></span>**[RS\_DEXT\_00013] WriteDataByIdentifier** d

functionality.

(ReadDataByPeriodicIdentifier).

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x28

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2A

*Rationale:* The service allows for requesting the periodic transmission of diagnostic data

*Use Case:* The user wants to get access to diagnostic data that is transmitted periodically without the necessity to request each transmission individually.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2C

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2E

— AUTOSAR CONFIDENTIAL —

accessed by the respective diagnostic services.

*Rationale:* The service allows for the ad-hoc definition of a data identifier that can then be

In contrast to the case where data identifiers are defined in advance of a diagnostic session, this service allows for defining data identifiers while a

More information about this diagnostic service can be found in the respective

The service allows for transmitting diagnostic data identified by the association with a diagnostic data identifier to a diagnostic server. This is a frequently used

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

by the server according to the definition of a periodic data identifier.

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Rationale:* This service allows for switching on and off the communication of certain messages (e.g. application-related communication).

*Use Case:* The user wants to switch off normal communication messages.

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

16 of 41

c*()*

c*()*

*Supporting Material:*

c*()*

*Use Case:* The user wants to transmit data associated with a given data identifier to the

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x2F

*Rationale:* The service allows for substituting values of the I/O layer with values provided

*Use Case:* The user wants to bypass a sensor and feeds substitution values instead. The user wants to substitute values provided to a given actuator.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x31

*Rationale:* The service can be used to execute specific code on the server according.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x34

*Use Case:* The user wants to transmit a piece of (mostly complex) data from the client to

— AUTOSAR CONFIDENTIAL —

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

The user wants to execute code on the remote server in order to achieve a given functionality that goes beyond the capabilities provided by any of the

More information about this diagnostic service can be found in the respective

This service has the ability to request the server to accept the transfer of a piece of data from the client (e.g. tester) to the server. Support for this service is the prerequisite for a support of the service described in [\[RS\\_DEXT\\_00018\]](#page-17-0).

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

diagnostic server.

ISO specification [\[2\]](#page-5-1).

by the diagnostic tester.

ISO specification [\[2\]](#page-5-1).

(RoutineControl).

ISO specification [\[2\]](#page-5-1).

(RequestDownload).

ISO specification [\[2\]](#page-5-1).

<span id="page-16-2"></span>**[RS\_DEXT\_00016] RequestDownload** d

the server.

"simple" data exchange services.

(IOControl).

<span id="page-16-1"></span>**[RS\_DEXT\_00015] RoutineControl** d

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-16-3"></span>c*()*

17 of 41

c*()*

c*()*

<span id="page-16-0"></span>**[RS\_DEXT\_00014] IOControl** d

*Supporting Material:*

c*()*

**[RS\_DEXT\_00017] RequestUpload** d

(RequestUpload).

ISO specification [\[2\]](#page-5-1).

(TransferData).

ISO specification [\[2\]](#page-5-1).

(RequestTransferExit).

ISO specification [\[2\]](#page-5-1).

(WriteMemoryByAddress).

transmission).

<span id="page-17-2"></span>**[RS\_DEXT\_00020] WriteMemoryByAddress** d

server.

server.

<span id="page-17-1"></span>**[RS\_DEXT\_00019] RequestTransferExit** d

the client.

<span id="page-17-0"></span>**[RS\_DEXT\_00018] TransferData** d

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x35

*Use Case:* The user wants to transmit a piece of (mostly complex) data from the server to

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x36

*Rationale:* This service is used to actually execute a data transfer between client and

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x37

*Use Case:* The user wants to actively end a data transmission between client and server.

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x3D

— AUTOSAR CONFIDENTIAL —

*Rationale:* The service can be used to write a piece of data to the server's memory. *Use Case:* The user wants to overwrite the values in a given piece of server memory.

*Use Case:* The user wants to transmit a piece of (mostly complex) data between client and

This service has the ability to request the server to accept the transfer of a piece of data from the server to a client (e.g. tester). Support for this service is the prerequisite for a support of the service described in [\[RS\\_DEXT\\_00018\]](#page-17-0).

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

The service can be taken to request the termination of a data transmission

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

between server and client (independent of the direction of the data

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

18 of 41

c*()*

*Rationale:*

*Supporting Material:*

c*()*

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x85

*Rationale:* The service can be used to control the updating of status bits of diagnostic

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x86

*Rationale:* The service can be used to control the behavior of the server with respect to the transmission of data in response to a given event. *Use Case:* The user wants to control the behavior of the server in terms of how the server

*Description:* The Diagnostic Extract shall support the configuration of UDS service 0x38

*Rationale:* The service RequestFileTransfer is part of the subset of UDS services

*Description:* The Diagnostic Extract shall support the definition of custom diagnostic

— AUTOSAR CONFIDENTIAL —

supported by the Diagnostic Extract. *Use Case:* The user wants to specify a file transfer to/from the server.

sends response messages according to the existence of a given event.

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Use Case:* The user wants to either stop or resume the updating of status bits of

diagnostic trouble codes in the server.

*Supporting Material:*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Supporting Material:*

c*()*

c*()*

19 of 41

*Supporting Material:*

c*()*

c*()*

ISO specification [\[2\]](#page-5-1).

(ControlDTCSetting).

ISO specification [\[2\]](#page-5-1).

(ResponseOnEvent).

ISO specification [\[2\]](#page-5-1).

(RequestFileTransfer).

ISO specification [\[2\]](#page-5-1).

<span id="page-18-3"></span>**[RS\_DEXT\_00047] Custom Diagnostic Service** d

services.

<span id="page-18-2"></span>**[RS\_DEXT\_00057] RequestFileTransfer** d

trouble codes in the server.

<span id="page-18-0"></span>**[RS\_DEXT\_00021] ControlDTCSetting** d

<span id="page-18-1"></span>**[RS\_DEXT\_00022] ResponseOnEvent** d

*Rationale:* In some cases diagnostic services beyond the set of services standardized in

*Description:* The Diagnostic Extract shall support the definition of properties that are specific

every instance of a given class of diagnostic service, e.g. ReadDataByIdentifier.

Some properties of diagnostic services are common for all instances of the specific diagnostic service. If these were specifiable on an individual basis there would be potential for inconsistencies in the specification of different

*Rationale:* Some properties of diagnostic services need to be individually fine-tuned for

*Use Case:* The user wants to define specific properties differently for all instances of a

<span id="page-19-1"></span>**[RS\_DEXT\_00050] Properties of all diagnostic services of a given kind** d

*Description:* The Diagnostic Extract shall support the definition of properties that are common for all instances of a kind of diagnostic service.

*Use Case:* The user wants to define specific properties that are shared among all

*Description:* The Diagnostic Extract shall support the definition of subfunctions of diagnostic

— AUTOSAR CONFIDENTIAL —

regulated by the applicable ISO 14229-1 [\[2\]](#page-5-1). *Use Case:* The user wants to specify subfunctions for given diagnostic services.

The definition of subfunctions is an important part of the definition of diagnostic services. Also, the existence of subfunctions for certain diagnostic services is

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

instances of the diagnostic service.

<span id="page-19-2"></span>**[RS\_DEXT\_00051] Subfunctions of Diagnostic Services** d

services.

instances of a given diagnostic service.

*Use Case:* The user wants to execute a diagnostic functionality that is not part of the

ISO14229 are needed.

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

20 of 41

c*()*

c*()*

*Supporting*

c*()*

specification of ISO 14229 [\[2\]](#page-5-1)

for a given diagnostic service.

given diagnostic service.

<span id="page-19-0"></span>**[RS\_DEXT\_00049] Properties of individual diagnostic services** d

<span id="page-20-0"></span>**[RS\_DEXT\_00052] Mapping of diagnostic services to the PortPrototypes of Ap-**

The mapping of diagnostic services to the the PortPrototypes of

information for the integration of the software on a given ECU.

services are mapped to the PortPrototypes of ApplicationSwComponentTypes

ApplicationSwComponentTypes connects the definition of diagnostic services with the actual application software that these services are about. Therefore, this mapping is an important step in the workflow and also provides essential

The user wants to map diagnostic services to application software in order to express the conceptual connection between these two aspects of the ECU

Data elements represent a formal specification of the content of diagnostic messages exchanged between a client and a server. The formal definition of the elements of the messages allows for a clearer idea of what is actually exchanged. Plus, it is possible to check the consistency of data elements defined in the diagnostic extract to data elements in the application software to

*Description:* The Diagnostic Extract shall support the specification of how diagnostic

*Description:* The Diagnostic Extract shall support the description of data elements for

which the diagnostic service is finally connected to. *Use Case:* The user wants to create a fine-grained model of the content of diagnostic messages exchanged between client and server.

*Description:* The Diagnostic Extract shall support the usage of array data types for the DID

— AUTOSAR CONFIDENTIAL —

sender/receiver interaction between the Dcm and application software.

Consequently, the AUTOSAR diagnostic stack and, by extension, the

The user wants to access an array data type in a PortPrototype of the application to be used in the description of diagnostic content (e.g. the

Array data types are a commonly used case in AUTOSAR application software.

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

Diagnostic Extract needs to support this case for the interaction between the

c*()*

**plicationSwComponentTypes** d

configuration.

<span id="page-20-1"></span>**[RS\_DEXT\_00043] Description of data elements** d

diagnostic services.

<span id="page-20-2"></span>**[RS\_DEXT\_00038] Description of array data types** d

Dcm and application software.

definition of a Diagnostic Data Identifier).

*Type:* valid

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Use Case:*

21 of 41

*Dependencies:* –

c*()*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

More information can be found in the specification of the AUTOSAR Diagnostic

The Diagnostic Service Table represents the amount of services necessary for the applicable Diagnostic Protocol. The service table is a central aspect of the configuration of the diagnostic stack and shall therefore be supported by the

More information can be found in the specification of the AUTOSAR Diagnostic

The definition of diagnostic events is key for the configuration of the AUTOSAR Dem. Diagnostic events are rich with additional information that needs to be provided as part of the definition of the diagnostic event. Furthermore,

diagnostic events have relations to other entities that also need to be expressed

More information can be found in the specification of the AUTOSAR Diagnostic

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

The user wants to define a specific Diagnostic protocol in the context of a project. As far as the Diagnostic Extract is concerned, this requires the

Communication Manager [\[3\]](#page-5-2).

*Description:* The Diagnostic Extract shall support the capability to specify a Diagnostic

This chapter contains a collection of requirements against the general context of diag-

*Description:* The Diagnostic Extract shall support the configuration of diagnostic events.

*Use Case:* The user wants to formally define the result of a diagnostic monitor. This is a typical task of (but not restricted to) the supplier's workflow.

— AUTOSAR CONFIDENTIAL —

definition of a Diagnostic Service Table.

Communication Manager [\[3\]](#page-5-2).

<span id="page-21-1"></span>**2.4 Requirements against Event Handling**

as part of the diagnostic extract.

*Description:* The Diagnostic Extract shall support the configuration of DTCs.

Event Manager [\[4\]](#page-5-3).

<span id="page-21-3"></span>**[RS\_DEXT\_00024] Configuration of DTCs** d

nostic events and diagnostic trouble codes.

<span id="page-21-2"></span>**[RS\_DEXT\_00023] Configuration of events** d

<span id="page-21-0"></span>**[RS\_DEXT\_00039] Diagnostic Service Table** d

Service Table.

Diagnostic Extract.

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Rationale:*

*Supporting Material:*

c*()*

22 of 41

*Type:* valid

c*()*

The diagnostic stack foresees the existence of entities called diagnostic trouble codes (DTC) that, from a simplified point of view, represent reportable incidents towards a diagnostic tester. In reality, a DTC has more complex features that

More information can be found in the specification of the AUTOSAR Diagnostic

There are cases where the results of several diagnostic monitors contribute to a single diagnostic trouble code. For this purpose the diagnostic extract needs to

More information can be found in the specification of the AUTOSAR Diagnostic

AUTOSAR foresees the existence of conditions that govern the processing of a diagnostic event. It shall be possible to define conditions that control how specific diagnostic events are enabled (i.e. will be processed) or disabled (i.e.

More information can be found in the specification of the AUTOSAR Diagnostic

AUTOSAR foresees the existence of conditions that control whether or not a diagnostic event is stored in event memory. These conditions are part of the configuration of the diagnostic stack. It is therefore necessary to also be able to

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

be able to allow for an n:1 relationship between the model elements for

need to be supported by the diagnostic extract as well. *Use Case:* The user wants too define a unique identifier that represents a given fault

situation, which in turn can be reported to a diagnostic tester.

*Description:* The Diagnostic Extract shall support the configuration of events mapping to a

*Use Case:* The user wants to wire the results of several diagnostic monitors to a single

*Description:* The Diagnostic Extract shall support the configuration of Enable Conditions.

*Use Case:* The user wants to define a diagnostic enable condition that impacts the

*Description:* The Diagnostic Extract shall support the configuration of Storage Conditions.

— AUTOSAR CONFIDENTIAL —

define storage conditions in the diagnostic extract.

diagnostic events and diagnostic trouble codes.

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

23 of 41

c*()*

c*()*

c*()*

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

Event Manager [\[4\]](#page-5-3).

<span id="page-22-0"></span>**[RS\_DEXT\_00025] Combined Events** d

single DTC.

diagnostic trouble code.

processing will be blocked).

Event Manager [\[4\]](#page-5-3).

<span id="page-22-2"></span>**[RS\_DEXT\_00027] Storage Conditions** d

processing of diagnostic events.

Event Manager [\[4\]](#page-5-3).

<span id="page-22-1"></span>**[RS\_DEXT\_00026] Enable Conditions** d

The user wants to define storage conditions for a given event. These storage conditions shall later be taken to derive the configuration of the AUTOSAR

More information can be found in the specification of the AUTOSAR Diagnostic

The definition of an Enable Condition Group facilitates the handling of Enable Conditions in general. This applies in particular for Diagnostic Events that depend on a shared collection of enable conditions. It is therefore required that the Diagnostic Extract supports the definition of Enable Condition Groups that can later be taken to contribute to the configuration of the AUTOSAR diagnostic

The user wants to group several Diagnostic Enable Conditions to a single Enable Condition Group that can then be used to express the relation of given Diagnostic Events to the definition of Enable Conditions in a single step.

More information can be found in the specification of the AUTOSAR Diagnostic

The definition of an Storage Condition Group facilitates the handling of Storage Conditions in general. This applies in particular for Diagnostic Events that depend on a shared collection of Storage conditions. It is therefore required that the Diagnostic Extract supports the definition of Storage Condition Groups that can later be taken to contribute to the configuration of the AUTOSAR

The user wants to group several Diagnostic Storage Conditions to a single Storage Condition Group that can then be used to express the relation of given Diagnostic Events to the definition of Storage Conditions in a single step.

More information can be found in the specification of the AUTOSAR Diagnostic

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Description:* The Diagnostic Extract shall support the collection of Enable Conditions by

*Description:* he Diagnostic Extract shall support the collection of Storage Conditions by

means of Storage Condition Groups.

means of Enable Condition Groups.

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

24 of 41

*Dependencies:* –

*Type:* valid

c*()*

*Dependencies:* –

*Type:* valid

c*()*

*Dependencies:* –

*Type:* valid

diagnostic stack.

Event Manager [\[4\]](#page-5-3).

<span id="page-23-0"></span>**[RS\_DEXT\_00028] Enable Condition Groups** d

stack.

Event Manager [\[4\]](#page-5-3).

<span id="page-23-1"></span>**[RS\_DEXT\_00029] Storage Condition Groups** d

diagnostic stack.

Event Manager [\[4\]](#page-5-3).

Groups to an event.

<span id="page-23-2"></span>**[RS\_DEXT\_00030] Assignment of Enable Condition Groups** d

*Description:* The Diagnostic Extract shall support the assignment of Enable Condition

— AUTOSAR CONFIDENTIAL —

A consequence of the existence of Diagnostic Enable Condition and Enable Condition Groups is that it should be possible to establish a relation of one with

The user wants to collect several Diagnostic Enable Conditions in the context of one Enable Condition Group. This way, the configuration of the relation of Diagnostic Events to Enable Conditions can be significantly facilitated.

More information can be found in the specification of the AUTOSAR Diagnostic

A consequence of the existence of Diagnostic Storage Condition and Storage Condition Groups is that it should be possible to establish a relation of one with

The user wants to collect several Diagnostic Storage Conditions in the context of one Storage Condition Group. This way, the configuration of the relation of Diagnostic Events to Storage Conditions can be significantly facilitated.

More information can be found in the specification of the AUTOSAR Diagnostic

Extended Data Records, like Freeze Frames, are used to store additional information related to a Diagnostic Event and shall therefore also be supported

More information can be found in the specification of the AUTOSAR Diagnostic

Freeze Frames, like Extended Data Records, are used to store additional information related to a Diagnostic Event and shall therefore also be supported

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

25 of 41

c*()*

c*()*

*Type:* valid

*Type:* valid

*Dependencies:* –

*Type:* valid

c*()*

the other.

Event Manager [\[4\]](#page-5-3).

Groups to an event.

Event Manager [\[4\]](#page-5-3).

the other.

Records.

*Dependencies:* [\[RS\\_DEXT\\_00029\]](#page-23-1)

<span id="page-24-0"></span>**[RS\_DEXT\_00031] Assignment of Storage Condition Group** d

<span id="page-24-1"></span>**[RS\_DEXT\_00032] Configuration of Extended Data Records** d

Diagnostic Event in event memory.

by the Diagnostic Extract.

<span id="page-24-2"></span>**[RS\_DEXT\_00033] Configuration of Snapshot Records** d

by the Diagnostic Extract.

Event Manager [\[4\]](#page-5-3).

(Freeze Frames).

*Description:* The Diagnostic Extract shall support the configuration of Extended Data

*Use Case:* The user wants to define additional information to be stored along with a given

*Description:* The Diagnostic Extract shall support the configuration of Snapshot Records

— AUTOSAR CONFIDENTIAL —

*Description:* The Diagnostic Extract shall support the assignment of Storage Condition

*Dependencies:* [\[RS\\_DEXT\\_00028\]](#page-23-0)

*Use Case:* The user wants to define the content of a Freeze frame to be stored along with

*Description:* The Diagnostic Extract shall support the description of Data Identifiers for

*Rationale:* The definition of Data Identifiers is a central part of the configuration of the

*Use Case:* The user wants to define a Diagnostic Data Identifier with a given content.

*Description:* The Diagnostic Extract shall support the description of Dynamic Data Identifiers

*Rationale:* The definition of Dynamic Data Identifiers is a central part of the configuration

*Use Case:* The user wants to specify that a Diagnostic Data Identifier can be used as a

*Description:* The Diagnostic Extract shall support the description of Routine Identifiers for

*Rationale:* The definition of Routine Identifiers is a central part of the configuration of the

*Use Case:* The user wants to define a Routine Identifier associated with a given Diagnostic

— AUTOSAR CONFIDENTIAL —

More information can be found in the specification of the AUTOSAR Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

Routine. This typically extend to the modeling of the Diagnostic Routine itself.

More information can be found in the specification of the AUTOSAR Diagnostic

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

a given Diagnostic Event in event memory.

Event Manager [\[4\]](#page-5-3).

<span id="page-25-0"></span>**[RS\_DEXT\_00034] Description of Data Identifiers** d

Diagnostic Services.

AUTOSAR diagnostic stack.

Communication Manager [\[3\]](#page-5-2).

<span id="page-25-1"></span>**[RS\_DEXT\_00035] Description of Dynamic Data Identifiers** d

of the AUTOSAR diagnostic stack.

Diagnostic Dynamic Data Identifier.

Communication Manager [\[3\]](#page-5-2).

<span id="page-25-2"></span>**[RS\_DEXT\_00036] Description of Routine Identifiers** d

Diagnostic Services.

<span id="page-25-3"></span>**[RS\_DEXT\_00037] Description of I/O Identifiers** d

AUTOSAR diagnostic stack.

Communication Manager [\[3\]](#page-5-2).

for Diagnostic Services.

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

c*()*

26 of 41

*Supporting Material:*

c*()*

*Supporting Material:*

*Supporting Material:*

c*()*

c*()*

*Description:* The Diagnostic Extract shall support the description of I/O Identifiers for

*Rationale:* The definition of I/O Identifiers is a central part of the configuration of the

*Description:* The Diagnostic Extract shall support the specification of how Diagnostic Events

*Use Case:* The user wants to define how debouncing shall be applied to a given

*Description:* The Diagnostic Extract shall support the specification of operation cycles.

*Use Case:* The user wants to assign a specific operation cycle to a diagnostic event

depending on the project needs.

*Description:* The Diagnostic Extract shall support the specification of aging.

*Rationale:* The AUTOSAR diagnostic stack supports the configuration of operation cycles.

*Use Case:* The user wants to specify the way in which specific Diagnostic Events shall be

— AUTOSAR CONFIDENTIAL —

This aspect shall therefore be supported by the Diagnostic Extract.

More information can be found in the specification of the AUTOSAR Diagnostic

Typically, a debouncing algorithm (as defined by the SWS Dem) is applied to the occurrence of Diagnostic Events in order to avoid the existence of false positives. This aspect shall be supported by the Diagnostic Extract as well.

More information can be found in the specification of the AUTOSAR Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

It is common practice that events are removed from fault memory after a certain succession of "passed" reports for this event. This aspect shall be supported by

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Use Case:* The user wants to define an I/O Identifier. This typically extends to the modeling of the Diagnostic Data Identifier.

Diagnostic Services.

AUTOSAR diagnostic stack.

Communication Manager [\[3\]](#page-5-2).

<span id="page-26-0"></span>**[RS\_DEXT\_00053] Debouncing of diagnostic events** d

shall be debounced.

Diagnostic Event.

Event Manager [\[4\]](#page-5-3).

Event Manager [\[4\]](#page-5-3).

the Diagnostic Extract.

subject to aging.

<span id="page-26-1"></span>**[RS\_DEXT\_00054] Operation cycles** d

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

<span id="page-26-2"></span>**[RS\_DEXT\_00055] Aging** d

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Rationale:*

27 of 41

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

c*()*

More information can be found in the specification of the AUTOSAR Diagnostic

The diagnostic stack is supposed to support the signaling of certain Diagnostic

More information can be found in the specification of the AUTOSAR Diagnostic

The ability to attach textual descriptions to the definition of diagnostic model elements allows for a better transport of knowledge about the purpose and the

Events to the driver of a vehicle. The signaling shall be modeled as a

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting*

c*()*

c*()*

28 of 41

<span id="page-27-0"></span>**[RS\_DEXT\_00056] Indicator** d

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

c*()*

c*()*

Event Manager [\[4\]](#page-5-3).

diagnostic indicator.

Event Manager [\[4\]](#page-5-3).

<span id="page-27-1"></span>**[RS\_DEXT\_00045] Textual descriptions** d

*Description:* The Diagnostic Extract shall support the specification of indicators.

*Description:* The Diagnostic Extract shall support the capability to specify textual descriptions for Diagnostic Events and DTC attributes.

semantics of the respective model elements.

<span id="page-27-2"></span>**[RS\_DEXT\_00078] Support for In Use Monitor Performance Ratio** d

Performance Ratio (IUMPR).

publication [\[5\]](#page-5-4).

*Description:* The diagnostic extract shall support the definition of In Use Monitor

*Rationale:* The definition of IUMPR is an integral part of the application of OBD.

*Use Case:* The user wants to specify the IUMPR with respect to given diagnostic events.

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

More information about this aspect can be found in the respective law

*Use Case:* The user wants to provide a proper textual documentation of specific model elements related to the description of a Diagnostic Extract.

*Use Case:* The user wants to specify how Diagnostic Events are indicated to the driver.

<span id="page-28-0"></span>**2.5 Requirements against Sessions and Security**

sessions and security.

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

29 of 41

c*()*

<span id="page-28-1"></span>**[RS\_DEXT\_00040] Diagnostic Sessions** d

Sessions.

<span id="page-28-2"></span>**[RS\_DEXT\_00041] Access Permissions** d

Permissions.

ISO specification [\[2\]](#page-5-1).

ISO specification [\[2\]](#page-5-1).

<span id="page-28-4"></span>**[RS\_DEXT\_00079] Support for environment conditions** d

<span id="page-28-3"></span>**[RS\_DEXT\_00042] Security Levels** d

ISO specification [\[2\]](#page-5-1).

This chapter contains a collection of requirements against the context of diagnostic

The configuration of Diagnostic Sessions represents an important angle of the configuration of the AUTOSAR diagnostic stack. Therefore, the Diagnostic

More information about this diagnostic service can be found in the respective

The configuration of Access Permissions represents an important angle of the configuration of the AUTOSAR diagnostic stack. Therefore, the Diagnostic

More information about this diagnostic service can be found in the respective

The configuration of Security Levels represents an important angle of the configuration of the AUTOSAR diagnostic stack. Therefore, the Diagnostic

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Description:* The Diagnostic Extract shall support the capability to specify Diagnostic

Extract needs to support the modeling of this aspect.

*Use Case:* The user wants to define Diagnostic Sessions as part of a project.

*Description:* The Diagnostic Extract shall support the capability to specify Access

require Access Permissions as part of a project.

Extract needs to support the modeling of this aspect.

*Use Case:* The user wants to define specific diagnostic functionality, e.g. DIDs or RIDs that

*Description:* The Diagnostic Extract shall support the capability to specify Security Levels.

— AUTOSAR CONFIDENTIAL —

Extract needs to support the modeling of this aspect.

*Use Case:* The user wants to define Security Levels as part of a project.

*Description:* The Diagnostic Extract shall support the formulation of environment conditions that enable the processing of diagnostic functionality.

diagnostic functionalities on the level of the diagnostic extract. *Use Case:* The user wants to execute a diagnostic functionality that requires the vehicle to be stopped (i.e. the condition is that vehicle speed == 0).

<span id="page-29-0"></span>**2.6 Requirements against the Support for Function Inhibition**

identified further downstream the configuration.

elements that represent a function.

function inhibition.

inhibited.

extract.

of diagnostic events.

Inhibition Manager [\[6\]](#page-5-5).

*Rationale:* In order to be able to define function inhibition, it is essential to have model

*Use Case:* The user wants to specify a function that can then be used in the scope of

<span id="page-29-2"></span>**[RS\_DEXT\_00061] Relationship between functions and diagnostic events** d

*Rationale:* The disabling of reporting of diagnostic events is a core functionality of the Fim. It shall be possible to describe this aspect in the diagnostic extract

— AUTOSAR CONFIDENTIAL —

This chapter contains a collection of requirements against the support for function in-

Communication Manager [\[3\]](#page-5-2).

Some diagnostic functionalities are only safe if the vehicle is in a certain state.

More information can be found in the specification of the AUTOSAR Diagnostic

The Diagnostic Extract shall support the definition of a function for the purpose of function inhibition. The function shall have an identification by which it can be

More information can be found in the specification of the AUTOSAR Function

The Diagnostic Extract shall support the relationship between a function and the diagnostic events that are no longer reported if the respective function is

It shall be possible to express the relationship between a function and the corresponding events on different levels of granularity. This means that it shall be possible to refer to single diagnostic events as well as to an entire collection

The user wants to specify how a specific function inhibits the reporting of a given collection of diagnostic events. Instead of having to refer to every single intended diagnostic event the user wants to have the ability to shortcut this effort by referring to a group of events formalized by means of the diagnostic

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

Therefore, it should be possible to specify the conditions for executing

*Rationale:*

*Supporting Material:*

c*()*

*Dependencies:* –

<span id="page-29-1"></span>hibition in the diagnostic extract. **[RS\_DEXT\_00060] Function** d

*Type:* valid

*Dependencies:* –

*Type:* valid

*Description:*

*Supporting Material:*

*Description:*

*Use Case:*

30 of 41

c*()*

More information can be found in the specification of the AUTOSAR Function

At the point in time when the configuration of the Fim in the diagnostic extract is created it may be possible that the configuration of the Dem in the diagnostic

Therefore, there are no formalized representation of diagnostic events available

Therefore, the diagnostic extract shall provide the ability to define placeholders for diagnostic events that can be used in the pre-configuration of the Fim and later be replaced by the real diagnostic events when the Dem configuration in

The concept of a decentralized configuration supports the idea the certain parts of the diagnostic extract shall be defined independently from each other and then later merged to form the configuration of an entire diagnostic stack.

More information can be found in the specification of the AUTOSAR Function

The concept of a function with in the Fim is quite abstract and needs further clarification as to which part of the application software on an AUTOSAR ECU

More information can be found in the specification of the AUTOSAR Function

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-30-0"></span>**[RS\_DEXT\_00062] Pre-configuration of the Fim when the Dem configuration is**

that could be taken for the creation of the Fim's pre-configuration.

*Use Case:* The user wants to model the relation between functions and diagnostic events before the definition of the actual diagnostic events is available.

<span id="page-30-1"></span>**[RS\_DEXT\_00063] Relation between functions on Fim level and software-**

*Description:* The diagnostic extract shall provide means to define the mapping of a function

*Use Case:* The user wants to specify which function in terms of the Fim is represented by

<span id="page-30-2"></span>**2.7 Requirements against the Support for diagnostics on J1939**

This chapter contains a collection of requirements against the support for diagnostics

— AUTOSAR CONFIDENTIAL —

*Dependencies:* –

**not yet available** d

*Description:*

*Rationale:*

*Supporting Material:*

**components** d

*Rationale:*

*Supporting Material:*

c*()*

31 of 41

*Type:* valid

*Dependencies:* –

<span id="page-30-3"></span>on J1939 in the diagnostic extract.

c*()*

*Dependencies:* –

*Type:* valid

Inhibition Manager [\[6\]](#page-5-5).

extract does not exist yet.

Inhibition Manager [\[6\]](#page-5-5).

to a software-component.

actually corresponds to it.

Inhibition Manager [\[6\]](#page-5-5).

which part of the application software.

the diagnostic extract becomes available.

*Supporting Material:*

c*()*

The diagnostic extract shall support the definition of an SPN as well as the representation of a communication item in the system description along with its

The user wants to specify a J1939 SPN by means of the diagnostic extract. The user wants to specify how the SPN is represented in the system

description. The user wants to make sure that the intended physical properties

*Rationale:* The so-called *Suspect Parameter Number* (SPN) is a prominent concept inside J1939 diagnostics. The SPN can also refer to physical properties.

*Description:* The diagnostic extract shall support the definition of freeze frames (both regular

<span id="page-31-1"></span>**[RS\_DEXT\_00066] Mapping between a J1939 controller application and a**

*Use Case:* The user wants to specify the mapping between a *controller application* and a

— AUTOSAR CONFIDENTIAL —

The diagnostic extract shall support the specification of the mapping between the concept of a J1939 *controller application* and a part of the AUTOSAR application software represented by a single software-component.

The mapping between *controller application*s and software-component is an important part of "bridging the gap" between the technical domains of

AUTOSAR and J1939. The different approaches to the definition of a functional

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Rationale:* The definition of freeze frames on J1939 is an important part of the configuration of a J1939 diagnostics stack. *Use Case:* The user wants to define the content of J1939 freeze frames.

unit shall be mapped onto each other.

<span id="page-31-2"></span>**[RS\_DEXT\_00067] Definition of J1939 DTC** d

part of the AUTOSAR application software.

are available in the system description.

<span id="page-31-0"></span>**[RS\_DEXT\_00065] Definition of freeze frames on J1939** d

and expanded) on J1939

**[RS\_DEXT\_00064] Definition of an SPN** d

physical properties.

*Type:* valid

*Description:*

*Use Case:*

*Supporting*

c*()*

c*()*

*Dependencies:* –

*Material:* –

*Type:* valid

*Dependencies:* –

*Material:* –

**software-component** d

*Type:* valid

*Dependencies:* –

*Material:* –

*Type:* valid

*Supporting*

*Description:*

*Rationale:*

*Supporting*

c*()*

32 of 41

*Description:* The diagnostic extract shall support the definition of a DTC in the domain of

<span id="page-32-0"></span>**2.8 Requirements against the Support for OBD Diagnostic Ser-**

This chapter contains a collection of requirements against the context of OBD diagnos-

The diagnostic extract shall support the formal definition of diagnostic

numerical identifier that shall be used for downstream configuration.

*Rationale:* A PID plays a central role in the modeling of OBD services. The definition of

<span id="page-32-2"></span>**[RS\_DEXT\_00069] Support for OBD Mode 0x01 (RequestCurrentPowertrainDiag-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x01, a.k.a.

<span id="page-32-3"></span>**[RS\_DEXT\_00070] Support for OBD Mode 0x02 (RequestPowertrainFreeze-**

— AUTOSAR CONFIDENTIAL —

parameter identifiers (PID). The formal representation of the PID shall have a

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

*Use Case:* The user wants to specify a DTC within the configuration of the J1939

diagnostic stack in the diagnostic extract.

<span id="page-32-1"></span>**[RS\_DEXT\_00068] Definition of a Diagnostic Parameter Identifier** d

PIDs is key for the support of OBD services. *Use Case:* The user wants to define a PID in order to model OBD services.

RequestCurrentPowertrainDiagnosticData.

*Rationale:* The OBD mode 0x01 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x01 in the diagnostic extract.

ISO specification [\[7\]](#page-5-6).

ISO specification [\[7\]](#page-5-6).

The definition of a DTC is an important part of a diagnostic stack. The DTCs in the J1939 domain have specific properties that are clearly separate from the

J1939 with all its specific properties.

properties of e.g. UDS DTCs.

*Rationale:*

*Supporting*

c*()*

*Dependencies:* –

*Material:* –

**vices**

tic services according to [\[7\]](#page-5-6).

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* [\[RS\\_DEXT\\_00068\]](#page-32-1)

*Description:*

*Supporting Material:*

**nosticData)** d

*Supporting Material:*

**FrameData)** d

c*()*

33 of 41

c*()*

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x02, a.k.a.

<span id="page-33-0"></span>**[RS\_DEXT\_00071] Support for OBD ModeModes 0x03 / 0x07 / 0x0A (RequestE-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x03 / 0x07 / 0x0A, a.k.a. RequestEmissionRelatedDiagnosticTroubleCodes.

*Use Case:* The user wants to model the OBD services 0x03 / 0x07 / 0x0A in the diagnostic

<span id="page-33-1"></span>**[RS\_DEXT\_00072] Support for OBD Mode 0x04 (ClearResetEmissionRelatedDi-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x04, a.k.a.

<span id="page-33-2"></span>**[RS\_DEXT\_00073] Support for OBD Mode 0x06 (RequestOnBoardMonitor-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x06, a.k.a.

— AUTOSAR CONFIDENTIAL —

RequestOnBoardMonitoringTestResults.

*Rationale:* The OBD mode 0x06 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x06 in the diagnostic extract.

ClearResetEmissionRelatedDiagnosticInformation. *Rationale:* The OBD mode 0x04 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x04 in the diagnostic extract.

The OBD modes 0x03 / 0x07 / 0x0A are mandatory parts of the OBD functionality and therefore a representation of this mode is required in the

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

*Rationale:* The OBD mode 0x02 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x02 in the diagnostic extract.

RequestPowertrainFreezeFrameData.

*Type:* valid

*Type:* valid

*Dependencies:* –

**agnosticInformation)** d

*Type:* valid

*Dependencies:* –

**ingTestResults)** d

*Type:* valid

*Supporting Material:*

c*()*

34 of 41

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c*()*

c*()*

*Dependencies:* [\[RS\\_DEXT\\_00068\]](#page-32-1)

ISO specification [\[7\]](#page-5-6).

**missionRelatedDiagnosticTroubleCodes)** d

diagnostic extract.

ISO specification [\[7\]](#page-5-6).

ISO specification [\[7\]](#page-5-6).

extract.

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

therefore a representation of this mode is required in the diagnostic extract.

More information about this diagnostic service can be found in the respective

More information about this diagnostic service can be found in the respective

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

<span id="page-34-0"></span>**[RS\_DEXT\_00074] Support for OBD Mode 0x08 (RequestControlOfOnBoardDe-**

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x08, a.k.a.

*Rationale:* The OBD mode 0x08 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x08 in the diagnostic extract.

<span id="page-34-1"></span>**[RS\_DEXT\_00075] Support for OBD Mode 0x09 (RequestVehicleInformation)** d

*Description:* The diagnostic extract shall support the modeling of the OBD mode 0x09, a.k.a.

*Description:* The diagnostic extract shall support the definition of a Diagnostic Test Identifier

<span id="page-34-3"></span>**[RS\_DEXT\_00077] Description of the utilization of UDS for supporting WWH-OBD**

— AUTOSAR CONFIDENTIAL —

*Rationale:* The definition of a TID is required for the definition of the OBD model 0x09. *Use Case:* The user wants to define a TID that later shall be used in the definition of the

*Rationale:* The OBD mode 0x09 is a mandatory part of the OBD functionality and

*Use Case:* The user wants to model the OBD service 0x09 in the diagnostic extract.

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Dependencies:* [\[RS\\_DEXT\\_00076\]](#page-34-2)

(TID)

*Supporting Material:*

*Supporting Material:*

c*()*

c*()*

c*()*

d

35 of 41

ISO specification [\[7\]](#page-5-6).

ISO specification [\[7\]](#page-5-6).

RequestVehicleInformation.

ISO specification [\[7\]](#page-5-6).

OBD service 0x09.

ISO specification [\[7\]](#page-5-6).

<span id="page-34-2"></span>**[RS\_DEXT\_00076] Definition of Diagnostic Test Identifier** d

RequestControlOfOnBoardDevice.

*Supporting Material:*

c*()*

**vice)** d

*Description:* The diagnostic extract shall specify how the UDS diagnostic services shall be

The implementation of WWH-OBD basically means to use UDS services to emulate the behavior of OBD services. In order to harmonize the usage of UDS services for this purpose the diagnostic extract shall provide a specification that

The user wants to utilize WWH-OBD on an ECU that in general supports the UDS diagnostic services. The user wants to take advantage of specifications that clarify how UDS services shall be configured in the diagnostic extract for

eliminates ambiguous configuration variants as good as possible.

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

utilized in order to implement WWH-OBD.

this purpose.

*Rationale:*

*Use Case:*

*Supporting*

c*()*

36 of 41

*Dependencies:* –

*Material:* –

<span id="page-36-0"></span>**A History of Constraints and Specification Items**

**R4.2.1**

<span id="page-36-2"></span>**A.1.1 Added Traceables in R4.2.1**

[\[RS\\_DEXT\\_00003\]](#page-13-1) SessionControl [\[RS\\_DEXT\\_00004\]](#page-13-2) ECUReset

[\[RS\\_DEXT\\_00009\]](#page-14-2) SecurityAccess

[\[RS\\_DEXT\\_00014\]](#page-16-0) IOControl [\[RS\\_DEXT\\_00015\]](#page-16-1) RoutineControl [\[RS\\_DEXT\\_00016\]](#page-16-2) RequestDownload [\[RS\\_DEXT\\_00017\]](#page-16-3) RequestUpload [\[RS\\_DEXT\\_00018\]](#page-17-0) TransferData

[\[RS\\_DEXT\\_00010\]](#page-14-3) CommunicationControl [\[RS\\_DEXT\\_00011\]](#page-15-0) ReadDataByPeriodicIdentifier [\[RS\\_DEXT\\_00012\]](#page-15-1) DynamicallyDefineDataIdentifier

[\[RS\\_DEXT\\_00013\]](#page-15-2) WriteDataByIdentifier

[\[RS\\_DEXT\\_00019\]](#page-17-1) RequestTransferExit [\[RS\\_DEXT\\_00020\]](#page-17-2) WriteMemoryByAddress [\[RS\\_DEXT\\_00021\]](#page-18-0) ControlDTCSetting [\[RS\\_DEXT\\_00022\]](#page-18-1) ResponseOnEvent [\[RS\\_DEXT\\_00023\]](#page-21-2) Configuration of events [\[RS\\_DEXT\\_00024\]](#page-21-3) Configuration of DTCs [\[RS\\_DEXT\\_00025\]](#page-22-0) Combined Events [\[RS\\_DEXT\\_00026\]](#page-22-1) Enable Conditions [\[RS\\_DEXT\\_00027\]](#page-22-2) Storage Conditions [\[RS\\_DEXT\\_00028\]](#page-23-0) Enable Condition Groups [\[RS\\_DEXT\\_00029\]](#page-23-1) Storage Condition Groups

[\[RS\\_DEXT\\_00030\]](#page-23-2) Assignment of Enable Condition Groups [\[RS\\_DEXT\\_00031\]](#page-24-0) Assignment of Storage Condition Group [\[RS\\_DEXT\\_00032\]](#page-24-1) Configuration of Extended Data Records [\[RS\\_DEXT\\_00033\]](#page-24-2) Configuration of Snapshot Records [\[RS\\_DEXT\\_00034\]](#page-25-0) Description of Data Identifiers

[\[RS\\_DEXT\\_00035\]](#page-25-1) Description of Dynamic Data Identifiers [\[RS\\_DEXT\\_00036\]](#page-25-2) Description of Routine Identifiers [\[RS\\_DEXT\\_00037\]](#page-25-3) Description of I/O Identifiers [\[RS\\_DEXT\\_00038\]](#page-20-2) Description of array data types [\[RS\\_DEXT\\_00039\]](#page-21-0) Diagnostic Service Table [\[RS\\_DEXT\\_00040\]](#page-28-1) Diagnostic Sessions [\[RS\\_DEXT\\_00041\]](#page-28-2) Access Permissions [\[RS\\_DEXT\\_00042\]](#page-28-3) Security Levels

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00043\]](#page-20-1) Description of data elements

37 of 41

[\[RS\\_DEXT\\_00001\]](#page-10-3) Diagnostic Data Exchange

[\[RS\\_DEXT\\_00005\]](#page-13-3) ClearDiagnosticInformation [\[RS\\_DEXT\\_00006\]](#page-13-4) ReadDTCInformation [\[RS\\_DEXT\\_00007\]](#page-14-0) ReadDataByIdentifier [\[RS\\_DEXT\\_00008\]](#page-14-1) ReadMemoryByAddress

[RS\_DEXT\_00002] Distributed software development process

**Id Heading**

<span id="page-36-1"></span>**A.1 Constraint History of this Document according to AUTOSAR**

[\[RS\\_DEXT\\_00044\]](#page-11-0) Derivation of related ECU-C parameter

[\[RS\\_DEXT\\_00049\]](#page-19-0) Properties of individual diagnostic services

[\[RS\\_DEXT\\_00051\]](#page-19-2) Subfunctions of Diagnostic Services

ponentTypes [\[RS\\_DEXT\\_00053\]](#page-26-0) Debouncing of diagnostic events

[\[RS\\_DEXT\\_00048\]](#page-12-0) Diagnostic Properties that are specific for one ECU

[\[RS\\_DEXT\\_00050\]](#page-19-1) Properties of all diagnostic services of a given kind

[\[RS\\_DEXT\\_00052\]](#page-20-0) Mapping of diagnostic services to the PortPrototypes of ApplicationSwCom-

**Table A.1: Added Traceables in R4.2.1**

<span id="page-37-2"></span>**A.2 Constraint History of this Document according to AUTOSAR**

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00045\]](#page-27-1) Textual descriptions

[\[RS\\_DEXT\\_00054\]](#page-26-1) Operation cycles

<span id="page-37-0"></span>**A.1.2 Added Traceables in 4.2.1**

<span id="page-37-1"></span>**A.1.3 Deleted Traceables in 4.2.1**

<span id="page-37-3"></span>**A.2.1 Added Traceables in 4.2.2**

<span id="page-37-4"></span>**A.2.2 Changed Traceables in 4.2.2**

[\[RS\\_DEXT\\_00009\]](#page-14-2) SecurityAccess

[\[RS\\_DEXT\\_00010\]](#page-14-3) CommunicationControl [\[RS\\_DEXT\\_00011\]](#page-15-0) ReadDataByPeriodicIdentifier

[\[RS\\_DEXT\\_00005\]](#page-13-3) ClearDiagnosticInformation [\[RS\\_DEXT\\_00006\]](#page-13-4) ReadDTCInformation [\[RS\\_DEXT\\_00007\]](#page-14-0) ReadDataByIdentifier [\[RS\\_DEXT\\_00008\]](#page-14-1) ReadMemoryByAddress

**Id Heading** [\[RS\\_DEXT\\_00003\]](#page-13-1) SessionControl [\[RS\\_DEXT\\_00004\]](#page-13-2) ECUReset

**R4.2.2**

[\[RS\\_DEXT\\_00057\]](#page-18-2) RequestFileTransfer

[\[RS\\_DEXT\\_00055\]](#page-26-2) Aging [\[RS\\_DEXT\\_00056\]](#page-27-0) Indicator

none

none

none

38 of 41

[\[RS\\_DEXT\\_00047\]](#page-18-3) Custom Diagnostic Service

[\[RS\\_DEXT\\_00046\]](#page-11-1) Variants

[\[RS\\_DEXT\\_00012\]](#page-15-1) DynamicallyDefineDataIdentifier

**Table A.2: Changed Traceables in 4.2.2**

<span id="page-38-4"></span>**A.3 Constraint History of this Document according to AUTOSAR**

[\[RS\\_DEXT\\_00062\]](#page-30-0) Pre-configuration of the Fim when the Dem configuration is not yet available

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00063\]](#page-30-1) Relation between functions on Fim level and software-components

[\[RS\\_DEXT\\_00013\]](#page-15-2) WriteDataByIdentifier

[\[RS\\_DEXT\\_00019\]](#page-17-1) RequestTransferExit [\[RS\\_DEXT\\_00020\]](#page-17-2) WriteMemoryByAddress [\[RS\\_DEXT\\_00021\]](#page-18-0) ControlDTCSetting [\[RS\\_DEXT\\_00022\]](#page-18-1) ResponseOnEvent

<span id="page-38-0"></span>**A.2.3 Deleted Traceables in 4.2.2**

<span id="page-38-1"></span>**A.2.4 Added Constraints in 4.2.2**

<span id="page-38-2"></span>**A.2.5 Changed Constraints in 4.2.2**

<span id="page-38-3"></span>**A.2.6 Deleted Constraints in 4.2.2**

<span id="page-38-5"></span>**A.3.1 Added Traceables in 4.3.0**

[\[RS\\_DEXT\\_00058\]](#page-12-1) Indicate that an ECU supports ODB [\[RS\\_DEXT\\_00059\]](#page-12-2) Support for different protocols

[\[RS\\_DEXT\\_00061\]](#page-29-2) Relationship between functions and diagnostic events

**Id Heading**

[\[RS\\_DEXT\\_00060\]](#page-29-1) Function

[\[RS\\_DEXT\\_00064\]](#page-30-3) Definition of an SPN

none

none

none

none

39 of 41

**R4.3.0**

[\[RS\\_DEXT\\_00014\]](#page-16-0) IOControl [\[RS\\_DEXT\\_00015\]](#page-16-1) RoutineControl [\[RS\\_DEXT\\_00016\]](#page-16-2) RequestDownload [\[RS\\_DEXT\\_00017\]](#page-16-3) RequestUpload [\[RS\\_DEXT\\_00018\]](#page-17-0) TransferData

[\[RS\\_DEXT\\_00065\]](#page-31-0) Definition of freeze frames on J1939

[\[RS\\_DEXT\\_00068\]](#page-32-1) Definition of a Diagnostic Parameter Identifier

DiagnosticTroubleCodes)

[\[RS\\_DEXT\\_00067\]](#page-31-2) Definition of J1939 DTC

tion)

[\[RS\\_DEXT\\_00076\]](#page-34-2) Definition of Diagnostic Test Identifier

[\[RS\\_DEXT\\_00079\]](#page-28-4) Support for environment conditions

[\[RS\\_DEXT\\_00030\]](#page-23-2) Assignment of Enable Condition Groups [\[RS\\_DEXT\\_00031\]](#page-24-0) Assignment of Storage Condition Group [\[RS\\_DEXT\\_00032\]](#page-24-1) Configuration of Extended Data Records [\[RS\\_DEXT\\_00033\]](#page-24-2) Configuration of Snapshot Records [\[RS\\_DEXT\\_00034\]](#page-25-0) Description of Data Identifiers

[\[RS\\_DEXT\\_00035\]](#page-25-1) Description of Dynamic Data Identifiers [\[RS\\_DEXT\\_00036\]](#page-25-2) Description of Routine Identifiers [\[RS\\_DEXT\\_00037\]](#page-25-3) Description of I/O Identifiers [\[RS\\_DEXT\\_00038\]](#page-20-2) Description of array data types [\[RS\\_DEXT\\_00039\]](#page-21-0) Diagnostic Service Table [\[RS\\_DEXT\\_00040\]](#page-28-1) Diagnostic Sessions [\[RS\\_DEXT\\_00041\]](#page-28-2) Access Permissions [\[RS\\_DEXT\\_00042\]](#page-28-3) Security Levels

[\[RS\\_DEXT\\_00044\]](#page-11-0) Derivation of related ECU-C parameter

[\[RS\\_DEXT\\_00049\]](#page-19-0) Properties of individual diagnostic services

[\[RS\\_DEXT\\_00048\]](#page-12-0) Diagnostic Properties that are specific for one ECU

[\[RS\\_DEXT\\_00050\]](#page-19-1) Properties of all diagnostic services of a given kind

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate

[\[RS\\_DEXT\\_00043\]](#page-20-1) Description of data elements

[\[RS\\_DEXT\\_00047\]](#page-18-3) Custom Diagnostic Service

[\[RS\\_DEXT\\_00045\]](#page-27-1) Textual descriptions

[\[RS\\_DEXT\\_00046\]](#page-11-1) Variants

40 of 41

<span id="page-39-0"></span>**A.3.2 Changed Traceables in 4.3.0**

[\[RS\\_DEXT\\_00001\]](#page-10-3) Diagnostic data exchange [\[RS\\_DEXT\\_00023\]](#page-21-2) Configuration of events [\[RS\\_DEXT\\_00024\]](#page-21-3) Configuration of DTCs [\[RS\\_DEXT\\_00025\]](#page-22-0) Combined Events [\[RS\\_DEXT\\_00026\]](#page-22-1) Enable Conditions [\[RS\\_DEXT\\_00027\]](#page-22-2) Storage Conditions [\[RS\\_DEXT\\_00028\]](#page-23-0) Enable Condition Groups [\[RS\\_DEXT\\_00029\]](#page-23-1) Storage Condition Groups

**Id Heading**

[\[RS\\_DEXT\\_00078\]](#page-27-2) Support for In Use Monitor Performance Ratio

[\[RS\\_DEXT\\_00066\]](#page-31-1) Mapping between a J1939 controller application and a software-component

[\[RS\\_DEXT\\_00069\]](#page-32-2) Support for OBD Mode 0x01 (RequestCurrentPowertrainDiagnosticData) [\[RS\\_DEXT\\_00070\]](#page-32-3) Support for OBD Mode 0x02 (RequestPowertrainFreezeFrameData)

[\[RS\\_DEXT\\_00071\]](#page-33-0) Support for OBD ModeModes 0x03 / 0x07 / 0x0A (RequestEmissionRelated-

[\[RS\\_DEXT\\_00072\]](#page-33-1) Support for OBD Mode 0x04 (ClearResetEmissionRelatedDiagnosticInforma-

**Table A.3: Added Traceables in 4.3.0**

[\[RS\\_DEXT\\_00073\]](#page-33-2) Support for OBD Mode 0x06 (RequestOnBoardMonitoringTestResults) [\[RS\\_DEXT\\_00074\]](#page-34-0) Support for OBD Mode 0x08 (RequestControlOfOnBoardDevice) [\[RS\\_DEXT\\_00075\]](#page-34-1) Support for OBD Mode 0x09 (RequestVehicleInformation)

[\[RS\\_DEXT\\_00077\]](#page-34-3) Description of the utilization of UDS for supporting WWH-OBD

[\[RS\\_DEXT\\_00051\]](#page-19-2) Subfunctions of Diagnostic Services

ponentTypes [\[RS\\_DEXT\\_00053\]](#page-26-0) Debouncing of diagnostic events

[RS\_DEXT\_00002] Distributed software development process

[\[RS\\_DEXT\\_00054\]](#page-26-1) Operation cycles

<span id="page-40-0"></span>**A.3.3 Deleted Traceables in 4.3.0**

<span id="page-40-1"></span>**A.3.4 Added Constraints in 4.3.0**

<span id="page-40-2"></span>**A.3.5 Changed Constraints in 4.3.0**

<span id="page-40-3"></span>**A.3.6 Deleted Constraints in 4.3.0**

**Id Heading**

none

none

none

41 of 41

[\[RS\\_DEXT\\_00057\]](#page-18-2) RequestFileTransfer

[\[RS\\_DEXT\\_00055\]](#page-26-2) Aging [\[RS\\_DEXT\\_00056\]](#page-27-0) Indicator

[\[RS\\_DEXT\\_00052\]](#page-20-0) Mapping of diagnostic services to the PortPrototypes of ApplicationSwCom-

**Table A.4: Changed Traceables in 4.3.0**

**Table A.5: Deleted Traceables in 4.3.0**

— AUTOSAR CONFIDENTIAL —

Document ID 681: AUTOSAR\_RS\_DiagnosticExtractTemplate