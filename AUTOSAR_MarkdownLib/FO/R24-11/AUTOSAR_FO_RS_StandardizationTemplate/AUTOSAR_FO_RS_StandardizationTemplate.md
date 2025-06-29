**Document Title** Requirements on Standardization Template

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

published

• editorial changes

• editorial changes

5

1 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

• Migration of document to standard FO

• Changed Document Status from Final to

• Advisory item

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 536

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Profiles for Data Exchange Points

• extend traceability to new document

• improvement of document traceability

• improvement of document traceability

• restructure chapters

• editorial changes

• editorial changes

• editorial changes

• editorial changes

• editorial changes

artefacts

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

Administration • Initial Release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

**Disclaimer**

writing from the publisher.

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

[1 Introduction](#page-5-0) 6

[2 Use Cases](#page-9-0) 10

[3 Requirements](#page-15-0) 16

[A Change History](#page-46-0) 47

[A.6 CChange History of this document according to AUTOSAR Release](#page-49-2)

[A.7 Change History of this document according to AUTOSAR Release](#page-50-2)

3 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

[R4.3.1](#page-49-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [A.6.1 Added Requirements in 4.3.1](#page-49-3) . . . . . . . . . . . . . . . . . . . 50 [A.6.2 Changed Requirements in 4.3.1](#page-50-0) . . . . . . . . . . . . . . . . . 51 [A.6.3 Deleted Requirements in 4.3.1](#page-50-1) . . . . . . . . . . . . . . . . . . 51

[R21-11](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [A.7.1 Added Requirements in R21-11](#page-50-3) . . . . . . . . . . . . . . . . . 51 [A.7.2 Changed Requirements in R21-11](#page-50-4) . . . . . . . . . . . . . . . . 51

[A.1 Change History of this document according to AUTOSAR Release R4.1.24](#page-46-1)7 [A.1.1 Added Use Cases](#page-46-2) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.1.2 Added Requirements](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . 47 [A.2 Change History of this document according to AUTOSAR Release R4.1.34](#page-46-4)7 [A.2.1 Added Use Cases](#page-46-5) . . . . . . . . . . . . . . . . . . . . . . . . . 47 [A.2.2 Added Requirements](#page-46-6) . . . . . . . . . . . . . . . . . . . . . . . 47 [A.3 Change History of this document according to AUTOSAR Release R4.2.14](#page-46-7)7 [A.3.1 Added Requirements in 4.2.1](#page-46-8) . . . . . . . . . . . . . . . . . . . 47 [A.3.2 Changed Requirements in 4.2.1](#page-47-0) . . . . . . . . . . . . . . . . . 48 [A.3.3 Deleted Requirements in 4.2.1](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [A.4 Change History of this document according to AUTOSAR Release R4.2.24](#page-48-1)9 [A.4.1 Added Requirements in 4.2.2](#page-48-2) . . . . . . . . . . . . . . . . . . . 49 [A.4.2 Changed Requirements in 4.2.2](#page-48-3) . . . . . . . . . . . . . . . . . 49 [A.4.3 Deleted Requirements in 4.2.2](#page-48-4) . . . . . . . . . . . . . . . . . . 49 [A.5 Change History of this document according to AUTOSAR Release R4.3.04](#page-48-5)9 [A.5.1 Added Requirements in 4.3.0](#page-48-6) . . . . . . . . . . . . . . . . . . . 49 [A.5.2 Changed Requirements in 4.3.0](#page-49-0) . . . . . . . . . . . . . . . . . 50 [A.5.3 Deleted Requirements in 4.3.0](#page-49-1) . . . . . . . . . . . . . . . . . . 50

[3.1 Blueprints](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [3.2 Keywords](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [3.3 AUTOSAR Integration and Lifecycle](#page-27-1) . . . . . . . . . . . . . . . . . . . . 28 [3.4 Traceability](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [3.5 Documentation of Specification Elements](#page-30-0) . . . . . . . . . . . . . . . . . 31 [3.6 Profiles for Data Exchange Points](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . 36

[1.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Guidelines](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3 Use Case Tracing](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.4 Requirements Tracing](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[A.7.3 Deleted Requirements in R21-11](#page-50-5) . . . . . . . . . . . . . . . . . 51

[R22-11](#page-50-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [A.8.1 Added Requirements in R22-11](#page-50-7) . . . . . . . . . . . . . . . . . 51 [A.8.2 Changed Requirements in R22-11](#page-50-8) . . . . . . . . . . . . . . . . 51 [A.8.3 Deleted Requirements in R22-11](#page-51-0) . . . . . . . . . . . . . . . . . 52

[R23-11](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [A.9.1 Added Requirements in R23-11](#page-51-2) . . . . . . . . . . . . . . . . . 52 [A.9.2 Changed Requirements in R23-11](#page-51-3) . . . . . . . . . . . . . . . . 52 [A.9.3 Deleted Requirements in R23-11](#page-51-4) . . . . . . . . . . . . . . . . . 52

[R24-11](#page-51-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [A.10.1 Added Requirements in R24-11](#page-51-6) . . . . . . . . . . . . . . . . . 52 [A.10.2 Changed Requirements in R24-11](#page-51-7) . . . . . . . . . . . . . . . . 52 [A.10.3 Deleted Requirements in R24-11](#page-51-8) . . . . . . . . . . . . . . . . . 52

[A.8 Change History of this document according to AUTOSAR Release](#page-50-6)

[A.9 Change History of this document according to AUTOSAR Release](#page-51-1)

[A.10 Change History of this document according to AUTOSAR Release](#page-51-5)

4 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

**References**

<span id="page-4-0"></span>[1] Software Component Template

<span id="page-4-2"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

<span id="page-4-1"></span>[2] Standardization Template

AUTOSAR\_FO\_RS\_Main

<span id="page-4-6"></span>[7] Generic Structure Template

<span id="page-4-4"></span>[5] Specification of ECU Configuration

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-4-7"></span>[8] XML Specification of Application Interfaces AUTOSAR\_CP\_MOD\_AISpecification

AUTOSAR\_CP\_TR\_SWCModelingGuide

<span id="page-4-8"></span>[9] SW-C and System Modeling Guide

<span id="page-4-5"></span>[6] Specification of Platform Types for Classic Platform

AUTOSAR\_FO\_TPS\_GenericStructureTemplate

5 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

<span id="page-4-3"></span>[4] Main Requirements

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_FO\_TPS\_StandardizationTemplate

AUTOSAR models are in many cases not created from scratch but existing content is taken as the basis. The existing content could be contributed by the AUTOSAR

This document specifies the requirements for the Standardization Template. This template is intended to support the delivery of standardized model elements by AUTOSAR.

AUTOSAR already specifies the blueprint approach for standardization. This approach is continued and refined by the Standardization Template. It thereby will replace Ap-

As an particular example, let us consider the standardization of application interfaces. That is, in terms of the AUTOSAR meta-model the standardization mainly applies to

Due to the structure of the AUTOSAR meta-model it is not possible to merely express a standardized PortPrototype because for good reasons the latter does not exist

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

Existing specifications shall be referenced (in form of a single requirement). Differences to these specifications are specified as additional requirements. All Require-

Requirements shall not be repeated within one requirement or in other require-

All requirements shall allow one possibility of interpretation only. Used technical

6 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The Standardization Template specifies the approach to overcome this situation.

initiative itself in form of standardized model elements.

the definition of PortPrototypes for specific purposes.

on its own but is always owned by a SwComponentType.

pendix A in Software Component Template [\[1\]](#page-4-0).

<span id="page-5-1"></span>**1.1 Document Conventions**

ments shall have the following properties:

terms that are not in the glossary must be defined.

([\[2\]](#page-4-1)).

Traceability ([\[2\]](#page-4-1)).

<span id="page-5-2"></span>**1.2 Guidelines**

• Redundancy

ments.

• Clearness

<span id="page-5-0"></span>**1 Introduction**

Each Requirement shall only contain one requirement. A Requirement is atomic

if it cannot be split up in further requirements.

Requirements shall be testable by analysis, review or test.

The source and status of a requirement shall be visible at all times.

**Use Case Description Satisfied by** [\[UC\\_STDT\\_00001\]](#page-9-1) Support of Application Interfaces [\[RS\\_STDT\\_00001\]](#page-15-2)

[\[UC\\_STDT\\_00002\]](#page-10-0) Express parts of SWS [\[RS\\_STDT\\_00001\]](#page-15-2)

[\[UC\\_STDT\\_00003\]](#page-10-1) Standardize ECUC Parameters [\[RS\\_STDT\\_00001\]](#page-15-2)

[\[UC\\_STDT\\_00004\]](#page-10-2) Express predefined Paths [\[RS\\_STDT\\_00001\]](#page-15-2)

[\[UC\\_STDT\\_00005\]](#page-10-3) Express Platform Types [\[RS\\_STDT\\_00001\]](#page-15-2) [\[UC\\_STDT\\_00006\]](#page-10-4) Express Examples of applied Standards [\[RS\\_STDT\\_00001\]](#page-15-2)

[\[UC\\_STDT\\_00008\]](#page-11-0) Support reusable Documentation [\[RS\\_STDT\\_00001\]](#page-15-2)

7 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

[\[UC\\_STDT\\_00007\]](#page-10-5) Support Verification if an Implementation adheres

to defined Standard

Following table references the use cases specified and links to the related require-

• Atomicity

• Testability

• Traceability

ments.

<span id="page-6-0"></span>**1.3 Use Case Tracing**

AUTOSAR FO R24-11

[\[RS\\_STDT\\_00003\]](#page-16-0) [\[RS\\_STDT\\_00005\]](#page-27-2) [\[RS\\_STDT\\_00006\]](#page-27-3) [\[RS\\_STDT\\_00007\]](#page-28-0) [\[RS\\_STDT\\_00016\]](#page-28-1) [\[RS\\_STDT\\_00019\]](#page-21-0) [\[RS\\_STDT\\_00020\]](#page-21-1) [\[RS\\_STDT\\_00021\]](#page-22-0) [\[RS\\_STDT\\_00022\]](#page-22-1) [\[RS\\_STDT\\_00026\]](#page-23-0) [\[RS\\_STDT\\_00035\]](#page-26-0)

[\[RS\\_STDT\\_00002\]](#page-16-1) [\[RS\\_STDT\\_00018\]](#page-20-0) [\[RS\\_STDT\\_00041\]](#page-33-0)

[\[RS\\_STDT\\_00010\]](#page-17-0) [\[RS\\_STDT\\_00029\]](#page-24-0)

[\[RS\\_STDT\\_00013\]](#page-18-0) [\[RS\\_STDT\\_00030\]](#page-24-1)

[\[RS\\_STDT\\_00001\]](#page-15-2) [\[RS\\_STDT\\_00008\]](#page-29-1) [\[RS\\_STDT\\_00009\]](#page-30-1) [\[RS\\_STDT\\_00015\]](#page-19-0) [\[RS\\_STDT\\_00017\]](#page-20-1)

[\[RS\\_STDT\\_00002\]](#page-16-1) [\[RS\\_STDT\\_00003\]](#page-16-0) [\[RS\\_STDT\\_00023\]](#page-22-2) [\[RS\\_STDT\\_00026\]](#page-23-0) [\[RS\\_STDT\\_00041\]](#page-33-0)

**Use Case Description Satisfied by** [\[UC\\_STDT\\_00009\]](#page-11-1) Define name Conventions [\[RS\\_STDT\\_00001\]](#page-15-2)

[\[UC\\_STDT\\_00013\]](#page-12-1) Integrate compile test [\[RS\\_STDT\\_00027\]](#page-23-1)

[\[UC\\_STDT\\_00015\]](#page-12-3) Handle General Specification Items [\[RS\\_STDT\\_00031\]](#page-32-0)

[\[UC\\_STDT\\_00016\]](#page-12-4) Manage requirements in AUTOSAR [\[RS\\_STDT\\_00036\]](#page-32-1) [\[UC\\_STDT\\_00017\]](#page-13-0) Manage specification items in AUTOSAR [\[RS\\_STDT\\_00037\]](#page-32-2) [\[UC\\_STDT\\_00018\]](#page-13-1) Manage constraint items in AUTOSAR [\[RS\\_STDT\\_00038\]](#page-33-1) [\[UC\\_STDT\\_00019\]](#page-13-2) Manage test items in AUTOSAR [\[RS\\_STDT\\_00039\]](#page-33-2) [\[UC\\_STDT\\_00020\]](#page-13-3) Describe Data Exchange Point [\[RS\\_STDT\\_00101\]](#page-35-1)

[\[UC\\_STDT\\_00021\]](#page-14-0) Manage advisory items in AUTOSAR [\[RS\\_STDT\\_00043\]](#page-34-1)

**Table 1.1: Use Case Tracing**

8 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

[\[UC\\_STDT\\_00010\]](#page-11-2) STDT shall be applicable beyond the Scope of

[\[UC\\_STDT\\_00011\]](#page-11-3) Derive objects from Blueprints by adding missing

[\[UC\\_STDT\\_00012\]](#page-12-0) Derive Objects from Blueprints in a completely standardized Way

[\[UC\\_STDT\\_00014\]](#page-12-2) Generate BSW "Standard AUTOSAR Interface" description from model

AUTOSAR

Information

AUTOSAR FO R24-11

[\[RS\\_STDT\\_00004\]](#page-17-1) [\[RS\\_STDT\\_00014\]](#page-19-1) [\[RS\\_STDT\\_00023\]](#page-22-2) [\[RS\\_STDT\\_00024\]](#page-30-2) [\[RS\\_STDT\\_00025\]](#page-31-0) [\[RS\\_STDT\\_00042\]](#page-34-0)

[\[RS\\_STDT\\_00011\]](#page-17-2) [\[RS\\_STDT\\_00012\]](#page-18-1) [\[RS\\_STDT\\_00024\]](#page-30-2) [\[RS\\_STDT\\_00025\]](#page-31-0) [\[RS\\_STDT\\_00032\]](#page-25-0) [\[RS\\_STDT\\_00033\]](#page-25-1)

[\[RS\\_STDT\\_00015\]](#page-19-0) [\[RS\\_STDT\\_00029\]](#page-24-0) [\[RS\\_STDT\\_00040\]](#page-26-1)

[\[RS\\_STDT\\_00015\]](#page-19-0) [\[RS\\_STDT\\_00029\]](#page-24-0) [\[RS\\_STDT\\_00040\]](#page-26-1)

[\[RS\\_STDT\\_00028\]](#page-31-1)

[\[RS\\_STDT\\_00041\]](#page-33-0)

[\[RS\\_STDT\\_00102\]](#page-35-2) [\[RS\\_STDT\\_00103\]](#page-36-0) [\[RS\\_STDT\\_00104\]](#page-36-1) [\[RS\\_STDT\\_00105\]](#page-37-0) [\[RS\\_STDT\\_00106\]](#page-37-1) [\[RS\\_STDT\\_00107\]](#page-38-0) [\[RS\\_STDT\\_00108\]](#page-38-1) [\[RS\\_STDT\\_00109\]](#page-39-0) [\[RS\\_STDT\\_00110\]](#page-39-1) [\[RS\\_STDT\\_00111\]](#page-40-0) [\[RS\\_STDT\\_00113\]](#page-40-1) [\[RS\\_STDT\\_00115\]](#page-41-0) [\[RS\\_STDT\\_00116\]](#page-42-0) [\[RS\\_STDT\\_00117\]](#page-42-1) [\[RS\\_STDT\\_00118\]](#page-43-0) [\[RS\\_STDT\\_00119\]](#page-44-0) [\[RS\\_STDT\\_00120\]](#page-43-1) [\[RS\\_STDT\\_00121\]](#page-44-1) [\[RS\\_STDT\\_00122\]](#page-45-0) [\[RS\\_STDT\\_00123\]](#page-45-1) [\[RS\\_STDT\\_00125\]](#page-29-2)

The following table references the requirements specified in [\[3\]](#page-4-2), [\[4\]](#page-4-3) and links to the

[\[RS\\_STDT\\_00042\]](#page-34-0)

[\[RS\\_STDT\\_00028\]](#page-31-1)

[\[RS\\_STDT\\_00018\]](#page-20-0)

[\[RS\\_STDT\\_00041\]](#page-33-0)

[\[RS\\_STDT\\_00040\]](#page-26-1)

[\[RS\\_STDT\\_00043\]](#page-34-1)

[\[RS\\_STDT\\_00035\]](#page-26-0)

[\[RS\\_STDT\\_00125\]](#page-29-2)

**Table 1.2: Requirements Tracing**

9 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

[\[RS\\_STDT\\_00013\]](#page-18-0) [\[RS\\_STDT\\_00030\]](#page-24-1)

[\[RS\\_STDT\\_00002\]](#page-16-1) [\[RS\\_STDT\\_00004\]](#page-17-1) [\[RS\\_STDT\\_00005\]](#page-27-2) [\[RS\\_STDT\\_00006\]](#page-27-3) [\[RS\\_STDT\\_00007\]](#page-28-0) [\[RS\\_STDT\\_00008\]](#page-29-1) [\[RS\\_STDT\\_00009\]](#page-30-1) [\[RS\\_STDT\\_00011\]](#page-17-2) [\[RS\\_STDT\\_00012\]](#page-18-1) [\[RS\\_STDT\\_00014\]](#page-19-1) [\[RS\\_STDT\\_00016\]](#page-28-1) [\[RS\\_STDT\\_00020\]](#page-21-1) [\[RS\\_STDT\\_00023\]](#page-22-2) [\[RS\\_STDT\\_00024\]](#page-30-2) [\[RS\\_STDT\\_00025\]](#page-31-0) [\[RS\\_STDT\\_00031\]](#page-32-0) [\[RS\\_STDT\\_00036\]](#page-32-1) [\[RS\\_STDT\\_00037\]](#page-32-2) [\[RS\\_STDT\\_00038\]](#page-33-1) [\[RS\\_STDT\\_00039\]](#page-33-2)

[\[RS\\_STDT\\_00001\]](#page-15-2) [\[RS\\_STDT\\_00003\]](#page-16-0) [\[RS\\_STDT\\_00010\]](#page-17-0) [\[RS\\_STDT\\_00015\]](#page-19-0) [\[RS\\_STDT\\_00017\]](#page-20-1) [\[RS\\_STDT\\_00019\]](#page-21-0) [\[RS\\_STDT\\_00021\]](#page-22-0) [\[RS\\_STDT\\_00022\]](#page-22-1) [\[RS\\_STDT\\_00026\]](#page-23-0) [\[RS\\_STDT\\_00027\]](#page-23-1) [\[RS\\_STDT\\_00029\]](#page-24-0) [\[RS\\_STDT\\_00032\]](#page-25-0) [\[RS\\_STDT\\_00033\]](#page-25-1) [\[RS\\_STDT\\_00034\]](#page-25-2)

[\[RS\\_STDT\\_00101\]](#page-35-1) [\[RS\\_STDT\\_00102\]](#page-35-2) [\[RS\\_STDT\\_00103\]](#page-36-0) [\[RS\\_STDT\\_00104\]](#page-36-1) [\[RS\\_STDT\\_00105\]](#page-37-0) [\[RS\\_STDT\\_00106\]](#page-37-1) [\[RS\\_STDT\\_00107\]](#page-38-0) [\[RS\\_STDT\\_00108\]](#page-38-1) [\[RS\\_STDT\\_00109\]](#page-39-0) [\[RS\\_STDT\\_00110\]](#page-39-1) [\[RS\\_STDT\\_00111\]](#page-40-0) [\[RS\\_STDT\\_00113\]](#page-40-1) [\[RS\\_STDT\\_00114\]](#page-41-1) [\[RS\\_STDT\\_00115\]](#page-41-0) [\[RS\\_STDT\\_00116\]](#page-42-0) [\[RS\\_STDT\\_00117\]](#page-42-1) [\[RS\\_STDT\\_00118\]](#page-43-0) [\[RS\\_STDT\\_00119\]](#page-44-0) [\[RS\\_STDT\\_00120\]](#page-43-1) [\[RS\\_STDT\\_00121\]](#page-44-1) [\[RS\\_STDT\\_00122\]](#page-45-0) [\[RS\\_STDT\\_00123\]](#page-45-1)

<span id="page-8-0"></span>**1.4 Requirements Tracing**

**Requirement Description Satisfied by**

upper layer modules

support traceability

provide standardized interfaces

support consistency and quality

and documentation guidelines

applying the specifications

exchange formats to support work-share in large inter and intra company development groups

callback functions in order to access

<span id="page-8-8"></span>**[RS\_BRF\_01024]** AUTOSAR shall provide naming rules for public symbols

<span id="page-8-7"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-8-4"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-8-3"></span>**[RS\_BRF\_04000]** AUTOSAR documentation shall

<span id="page-8-5"></span>**[RS\_BRF\_04008]** AUTOSAR documentation shall

<span id="page-8-2"></span>**[RS\_BRF\_04016]** AUTOSAR shall support modeling

assurance

<span id="page-8-1"></span>**[RS\_BRF\_04024]** AUTOSAR shall support guidance for

<span id="page-8-6"></span>**[RS\_Main\_00300]** AUTOSAR shall provide data

fulfillment of these.

This chapter describes use-cases for the Standardization Template. The intention of these uses cases is to point out the potential applications of the Standardization Template. In general, the use case of the Standardization Template is to express items standardized by AUTOSAR as AUTOSAR XML artifact. This artifact can subsequently

Each use-case defined in this document has its unique identifier starting with the prefix

<span id="page-9-1"></span>**[UC\_STDT\_00001] Support Application Interfaces** dAUTOSAR : provides standardized, openly disclosed interfaces for different domains such as chassis, powertrain, body etc. The definition of these interfaces can be handled on various levels of deep-

**L8** Complete description of the SW-Cs including behavioral model and ports

**L5** Complete description of all ports including data qualities of the interfaces

**L7** Complete description of all ports including interface behavior and data qualities

**L6** Complete description of all ports including textual description of interface behavior

**L4** Complete description of all ports including within-AUTOSAR-agreed data qualities

**L3** Partial description of ports/interfaces of a SWC including within-AUTOSAR-agreed

**L2** Dictionary of interfaces including a set of within-AUTOSAR-agreed data qualities

As of Release 4.0, AUTOSAR standardization covers the level L0 ... L3. Nevertheless vendor internal applications might use Standardization Template for higher levels too.

Applying this formal description will improve consistency and usability of the AUTOSAR Application Interfaces and empower formal checks e.g. of backward compatibility of

10 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Note that this partial description includes the fact that only some of the ports are described, as well as the fact that this description of a port is incomplete and is also separated from the applicable component. This is also known as

be used to support the development of AUTOSAR compliant products.

"UC\_STDT\_" (meaning Standardization Template Use Case).

and the data qualities of the interfaces

**L1** Dictionary of data elements including types and ranges.

This use case mainly covers the application software aspects.

<span id="page-9-0"></span>**2 Use Cases**

data qualities

PortBluePrint.

**L0** Dictionary of names

application interfaces.c

ness:

<span id="page-10-0"></span>**[UC\_STDT\_00002] Express Parts of SWS** dThe Standardization Template shall allow to express parts of SWS for basic software modules formally using the AUTOSAR

Applying this formal description will improve consistency and usability of the AUTOSAR

<span id="page-10-1"></span>**[UC\_STDT\_00003] Standardize ECUCParamdefs** dPart of the AUTOSAR SWS is also the set of ECU configuration parameter definitions. These parameter definitions are the basis of the so called vendor specific parameters which are used in particular

Even if this is specified in great detail in [\[5\]](#page-4-4) it is also in the scope of Standardization

<span id="page-10-2"></span>**[UC\_STDT\_00004] Express predefined Paths** dDevelopment partners may mutually agree on a particular package layout and thus share AUTOSAR artifacts in a later phase of the development. For this use case it is helpful to initially express a set of predefined resp. partly predefined reference paths respective referenceBase which

This use case covers the beginning or the end of a reference path. For example the usecase is to standardize the substructure after a variable path: <My-Path>/PortInterfaces. In this case only PortInterfaces is standardized.c

<span id="page-10-3"></span>**[UC\_STDT\_00005] Express PlatformTypes** dThe platform types defined in [\[6\]](#page-4-5) need to be available in processable format for AUTOSAR development tools. This approach

<span id="page-10-4"></span>**[UC\_STDT\_00006] Express Examples of applied Standards** dIn addition to the application interfaces [\[8\]](#page-4-7) AUTOSAR provides examples how to apply the standardized

<span id="page-10-5"></span>**[UC\_STDT\_00007] Support Verification if an implementation adheres to defined Standard** dWhen an AUTOSAR product is developed an initial verification can be per-

11 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

formed by verifying the product against the formalized standard. This includes

SWS and empower formal checks e.g. of backward compatibility of interfaces.c

• Standardized AUTOSAR Interfaces (Ports, PortInterfaces, ...)

• Definition of ECUC-Parameters (see [\[UC\\_STDT\\_00003\]](#page-10-1))

can be loaded in individual AUTOSAR authoring tools.

improves consistency and quality of AUTOSAR products.

The details of [\[7\]](#page-4-6) chapter 3.1 apply.c

elements, in particular blueprints.

The details of [\[7\]](#page-4-6) chapter 3.1 apply.c

schema. This includes (but is not restricted to):

• Standardized interfaces (i.e. C-APIs)

AUTOSAR implementations.

Template.c

• the check of compatibility rules between blueprints and derived model elements. These compatibility rules are to be defined for each meta class eligible to

• tracing between model elements and SWS respectively blueprints in order to

Note that this use case is a very initial verification and does not compete or even

The compatibility rules need only to be described in the document, e.g. in form of constraints. There is no formal representation of the compatibility rules in the meta-

The compatibility rules are specified individually for each meta-class eligible for

<span id="page-11-0"></span>**[UC\_STDT\_00008] Support reusable Documentation** dParts of the AUTOSAR SWS may be published such that it can be reused for the actual product documentation. The vendor of an implementation then takes such parts out of an Instance of a Standard-

<span id="page-11-1"></span>**[UC\_STDT\_00009] Define name conventions** dAUTOSAR has modeling guides and naming conventions. If these conventions are published as instance of the Standard-

The use case also covers the ability to express various levels of obligation. This may for example be expressed similar to the keywords "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY",

<span id="page-11-2"></span>**[UC\_STDT\_00010] Perform Standardization on Levels beyond the AUTOSAR Scope** dThe Standardization Template shall be applicable for company internal standardization respectively for mutual agreements which go beyond the AUTOSAR stan-

<span id="page-11-3"></span>**[UC\_STDT\_00011] Derive Objects from Blueprints by manually changing properties** dThe user makes a kind of copy of the blueprint and is allowed to add his own things (e.g. adding own field to a standardized enum-type). Example is the usage of

In case of Standardized PortInterfaces of AUTOSAR Services the Standardization template shall mention the use case that in this case a PortInteface based on the "Standardized PortInterface Blueprint" might contain a subset of ClientServerOperations.c

12 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

blueprinting. For example all port blueprints follow the same compatibility rules.c

ization Template and incorporates it in his own software documentation.

ization Template, they can be utilized to configure e.g. modeling tools.

dardization on meta level[1](#page-11-4) M1 (see [\[UC\\_STDT\\_00001\]](#page-9-1)).c

ApplicationInterfaces and ConfigurationParamaters.

<span id="page-11-4"></span><sup>1</sup>For more details of Meta levels see Chapter 2.2 in [\[7\]](#page-4-6)

The same approach may apply to the explanation of Application Interfaces.c

replace conformance test specification. It rather contributes to conformance test.

blueprints.

and "OPTIONAL".c

model.

check if all blueprints were implemented.

<span id="page-12-0"></span>**[UC\_STDT\_00012] Derive Objects from Blueprints in a completely standardized Way** dThe user can only configure or otherwise influence the content of the copied "blueprint" in a completely standardized way, (e.g. configuring the fields of an enum-

This could even go so far, that only the rules of configuration are standardized (like in the case of DCM-PortInterfaces) - but this nonetheless completely determines the

<span id="page-12-1"></span>**[UC\_STDT\_00013] Integrate compile test** dUntil Release 4.0 all APIs of the BSW are modeled and chapter 8 of the SWS is mainly generated out of the model. Additionally we propose to generate empty C functions (and data structures/consts/...) out of the model and link all these functions together. If the compile or link process fails the

<span id="page-12-2"></span>**[UC\_STDT\_00014] Generate BSW "Standard AUTOSAR Interface" description from model** dUntil Release 4.0 the "Standard AUTOSAR Interface" is part of each SWS which offers this interface (Typically contained in an own chapter of sub chapter of 7 or 8). The description is mostly plain text with some pseudo language to show the usage of the interface (including constants, etc.). Furthermore the description of the services often uses "elements" from the meta-model which are not up-to-date or their

It is intended to standardize this part of the SWS, e.g. via an own model (and then the generated descriptions can be imported into the SWS like chapter 8) OR via a -standardized- language to clarify the understanding of the interface and allow an au-

<span id="page-12-3"></span>**[UC\_STDT\_00015] Handle General Specification Items** dThere might be a set of general requirements which need to fulfilled by all SWS document. On the other hand there might be a general specification which summarizes all common specification

• Tracing shall use both requirements documents, the general one as well as the

• General Requirements may be satisfied by the general specification or by the

• General Requirements may be fully satisfied only by both the general together

<span id="page-12-4"></span>**[UC\_STDT\_00016] Manage requirements in AUTOSAR** dIn AUTOSAR all requirements are formally captured in requirement documents (RS/Feature/SRS) with a

13 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

• General Requirements may not be applicable for a particular specification.

type according to the "needs" of the software) but he cannot add own things.

consistency (e.g. between different SWS) is violated and needs to be fixed.c

outcome in a concrete project.c

meaning has changed.

individual one

c

individual specifications.

with an individual specification.

tomatic conversation for RTE purposes.c

items. This situation shall be handled by tracing:

unique id. Specification documents (SWS) contain specification items that formally trace to requirements. Dependencies between requirements on the same level are expressed in the requirement block itself by providing references to the requirements.c

<span id="page-13-0"></span>**[UC\_STDT\_00017] Manage specification items in AUTOSAR** dIn AUTOSAR all specification items are formally captured in specification documents (TPS, SWS) with

<span id="page-13-1"></span>**[UC\_STDT\_00018] Manage constraint items in AUTOSAR** dIn AUTOSAR all constraint items are formally captured in specification documents (TPS, SWS) with a

<span id="page-13-2"></span>**[UC\_STDT\_00019] Manage test items in AUTOSAR** dIn AUTOSAR all test items are

The following use case is dedicated to the special topic of Data Exchange Points [3.6.](#page-35-0)

**Description** Machine readable language that allows the description of a data ex-

**Post Conditions** The description of a Data Exchange Point is available.

(e.g. reference to artifact "ECU System Description")

change point. This language essentially selects a subset of the AUTOSAR tem-

(e.g. tool, in/out, referenced assets, referenced AUTOSAR revision(s))

(e.g. informally describe as free text "Create an ECU Extract and configure the CAN Communication Stack for unsegmented sending and receiving")

(e.g. list of meta-class and meta-attribute names that might be relevant for

14 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

a unique id. Specification items formally trace to requirements.c

formally captured in specification documents with a unique id.c

<span id="page-13-3"></span>**[UC\_STDT\_00020] Describe Data Exchange Point** d

**Basic Flow** 1. Describe Overview and Admin Data

2. Describe Artifact in the Methodology

4. Describe relevant subset of the meta-model

plates for an intended use.

**Guidelines** Profile Authoring Tool

3. Describe Intended Use

the intended use)

5. Describe relevant constraints

6. Describe relevant spec items

(e.g. list of relevant constraint IDs)

(e.g. list of relevant spec item IDs)

**Actors** Profile Author

unique id.c

(e.g. identification of root elements and queries that show how to find the

(e.g. explicitly exclude meta-classes, meta-attributes, enumeration values,

(e.g. condition when to apply the AUTOSAR defined default value. "do not apply", "always apply if value is missing", "apply on revision update from

(e.g. via queries that identify the subset of the model the consumer guaran-

(e.g. a set of references to parts of the profile which belong together. The

7. Describe relevant subset of the model

(e.g. description of min multiplicities or constraints)

model that was not able to express the value", ...)

12. Document rationales of decisions for maintainability and reuse

group contains a documentation such as "required for feature a")

<span id="page-14-0"></span>**[UC\_STDT\_00021] Manage advisory items in AUTOSAR** dIn AUTOSAR all advisory

15 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

items are formally captured in specification documents (TPS) with a unique id.c

relevant parts of the model)

8. Describe excluded patterns

CATEGORYs, etc.)

9. Describe completeness

10. Describe default values

11. Describe responsibilities

c

tees completeness for)

This chapter describes all requirements driving the work to define the *Standardization*

Each requirement in this document has its unique identifier starting with the prefix

The standardization template shall support blueprints. Blueprint is a kind of "incomplete" model" which is copied and refined lateron. The principles of

• Define proper terminology for blueprints and blueprinted model elements.

• define the rules how to derive objects from blueprints, in particular the

blueprinting. Blueprinting non-eligible parts of the meta-model shall count as

strategy, which properties may be added / removed / redefined. These rules shall be defined individually for each meta-class eligible for blueprinting.

• "Instantiation" is done by copy rather than referenced. Downstream

• How are the elements named that are created out of blueprints? • Shall clearly define which parts of the meta-model are eligible for

"RS\_STDT\_" (meaning Requirement Specification for Standardization Template).

<span id="page-15-2"></span>**[RS\_STDT\_00001] Shall support and explain Blueprints in general**

processing excludes the usage of blueprints.

Necessary facilities of the Meta Model shall be defined:

*Rationale:* This helps to understand the concept and application of blueprints as blueprints

16 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

• mapping blueprints and derived objects

are the main mean of standardization.

blueprints shall be defined:

a "validation error".

• specific blueprints

<span id="page-15-0"></span>**3 Requirements**

*Template* specification [\[2\]](#page-4-1).

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

<span id="page-15-1"></span>**3.1 Blueprints**

d

*Description:*

*Dependencies:* –

–

*Supporting Material:*

c

AUTOSAR FO R24-11

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1),[\[UC\\_STDT\\_00002\]](#page-10-0),[\[UC\\_STDT\\_00003\]](#page-10-1),[\[UC\\_STDT\\_00004\]](#page-10-2),[\[UC\\_STDT\\_00005\]](#page-10-3),[\[UC\\_STDT\\_00006\]](#page-10-4),[\[UC\\_STDT\\_00007\]](#page-10-5),[\[UC\\_STDT\\_00008\]](#page-11-0),[\[UC\\_STDT\\_00009\]](#page-11-1)

The standardization Template shall be able to publish formalized parts of a

The Standardization Template shall provide means to describe standardized

The Standardization Template must support the specification of variants of the

Especially the "Standard AUTOSAR Interface" is part of each SWS which offers this interface (Typically contained in an own chapter of subchapter of 7 or 8). The description is mostly plain text with some pseudo language to show the usage of the interface (including constants, etc.). Furthermore the description of the services often uses "elements" from the meta-model which are not up-to-date or their meaning has changed. The current state causes several problems when the RTE "routes" calls between the BSWs and SWC. The

"SWC-Description". If people try to mix modules from different vendors it is not

standardized. We propose to standardize this part of the SWS, e.g. via an own model (and then the generated descriptions can be imported into the SWS like chapter 8) OR via a -standardized- language to clarify the understanding of the

The Standardization Template shall allow the description standardized

pseudo language must be manually transferred into some sort of

interface and allow an automatic conversation for RTE purposes.

*Description:* AUTOSAR standardizes so called "Application Interfaces". These Interfaces in

17 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

clear how this can work. In our understanding the format needs to be

SWS which then acts as a blueprint of the specified Module.

<span id="page-16-1"></span>**[RS\_STDT\_00002] Formalized description of BSW SWS**

Interfaces (C-APIs).

AUTOSAR Interfaces.

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-10-0),[\[UC\\_STDT\\_00008\]](#page-11-0)

<span id="page-16-0"></span>**[RS\_STDT\_00003] Shall allow to represent port blueprints**

fact result in port blueprints.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1),[\[UC\\_STDT\\_00008\]](#page-11-0)

*Rationale:* AUTOSAR publishes standardized Models as ARXML.

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

–

interfaces.

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

d

*Description:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

c

d

c

<span id="page-17-1"></span>**[RS\_STDT\_00004] Shall allow to represent shortName patterns**

*Rationale:* AUTOSAR publishes the Application Interfaces Modeling guide

*Dependencies:* TR\_SWCModelingGuide [\[9\]](#page-4-8) might need to be adapted.

<span id="page-17-0"></span>**[RS\_STDT\_00010] Shall refer to ECUC parameter definition**

BluePrintMappingSet.

*Description:* Blueprints shall allow to represent shortName patterns that describes how to determine the shortName of an derived element.

> ECUC parameter definitions are also standardized by AUTOSAR. Therefore it is in the scope of the Standardization Template. Strictly speaking, these standardizes ECUC Parameter Definitions act as blueprints for the vendor

specific parameters, even if these are not mapped using the

AUTOSAR 4.0, but reflect the relationships.

*Rationale:* This maintains the overall scope and the applied patterns.

<span id="page-17-2"></span>**[RS\_STDT\_00011] Shall be able to standardize components**

AUTOSAR does not standardize components.

This requirement covers a set of individual components.

*Rationale:* This allows to leverage AUTOSAR standardization principles inside a company. 5

18 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Standardization Template shall not change the approaches at least for

STDT shall be able to express standardization of components, even if

No compatibility rules shall hardwired in STDT. Support is provided by the fact that it only allows to specify SwComponentType as eligible for blueprinting.

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-11-1)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00003\]](#page-10-1)

[\[5\]](#page-4-4)

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

d

c

d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

c

d

*Dependencies:* –

4

The Standardization Template shall be able to express standardization of components and communication, even if AUTOSAR does not standardize architecture of application software. This requirement covers a set of

*Rationale:* This allows to leverage AUTOSAR standardization principles inside a company.

<span id="page-18-0"></span>**[RS\_STDT\_00013] Shall be able to express parts of reference paths resp. pack-**

*Rationale:* This allows to leverage AUTOSAR standardization principles inside a company.

19 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The Standardization Template shall be able to express standardized reference

beginning respectively the end of a package hierarchy. See UC\_STDT\_004 for

paths resp. parts of reference paths. It shall be possible to specify the

<span id="page-18-1"></span>**[RS\_STDT\_00012] Shall be able to standardize architecture**

communicating components.

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-11-2)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-11-2)

–

*Upstream requirements:* [RS\\_BRF\\_04000](#page-8-3)

*Use Case:* [\[UC\\_STDT\\_00004\]](#page-10-2)

–

an example.

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

**age hierarchies**

*Description:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c

d

c

d

c

The level of obligation shall be expressed by key words "MUST", "MUST NOT",

"REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT",

<span id="page-19-1"></span>**[RS\_STDT\_00014] Shall be able to express levels of obligation**

"RECOMMENDED", "MAY", and "OPTIONAL".

*Rationale:* This allows to use Standardization Models to evaluate conformity of an

<span id="page-19-0"></span>**[RS\_STDT\_00015] Shall support different Approaches to derive from Blueprints**

Shall support different approaches to derive from blueprints.

things (e.g. adding own field to a standardized enum-type).

*Rationale:* This allows to use Standardization Models to evaluate conformity of an

20 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-10-5),[\[UC\\_STDT\\_00011\]](#page-11-3),[\[UC\\_STDT\\_00012\]](#page-12-0)

1. The user makes a kind of copy of the blueprint and is allowed to add his own

2. The user can only configure or otherwise influence the content of the copied "blueprint" in a completely standardized way, (e.g. configuring the fields of an enum-type according to the "needs" of the software) but he cannot add own

implementation. Conformity depends on the approach to derive objects

Such different approaches are

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-11-1)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

things.

–

implementation

d

c

d

*Description:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*Supporting Material:*

c

*Dependencies:* –

<span id="page-20-1"></span>**[RS\_STDT\_00017] Shall cover the compatibility of blueprints and derived objects**

individually for each meta class eligible for blueprinting.

<span id="page-20-0"></span>**[RS\_STDT\_00018] Shall allow to describe the dependencies of APIs (e.g. invoca-**

*Description:* The Standardization Template shall allow to describe the dependencies of

21 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

parameters shall be described via blueprints.

invocation interfaces and the corresponding callback or polling interfaces.

Standardized interfaces consist in many cases of invocation interfaces (C-APIs) and callback or polling interfaces. In many cases it is configurable, which communication pattern is used. This configurable dependency and the

*Rationale:* This supports a continues evolution of a standard

The Standardization Template shall describe the compatibility rules between blueprints and derived objects. These compatibility shall be described

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-10-5) *Dependencies:* [\[RS\\_STDT\\_00001\]](#page-15-2)

–

**tion and callback/polling interfaces)** *Upstream requirements:* [RS\\_BRF\\_01064](#page-8-4)

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-10-0) *Dependencies:* [\[RS\\_STDT\\_00002\]](#page-16-1)

–

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-21-0"></span>**[RS\_STDT\_00019] Shall define the mandatory semantics for a Blueprint**

a subset of ClientServeOperations.

*Rationale:* Helps to have a common understanding on blueprint model element.

<span id="page-21-1"></span>**[RS\_STDT\_00020] Shall support variants of a VariableDataprototype**

the same instance of PortInterface.

*Description:* The PortBlueprint should be able to map to different VariableDataprototype of

variants at data type level instead of creating new blueprints.

22 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Variant handling for WP10.3 is mostly intended for reusing the definition between passenger cars and trucks. Therefore it's probably useful to have

For a given model element,the template must define which attributes of the

For e.g which information of a PortInterface must be present to be called as

PortInteface based on the "Standardized PortInterface Blueprint" might contain

model element must be standardized to be entitled as a blueprint.

In case of Standardized PortInterfaces of AUTOSAR Services the Standardization template shall mention the use case that in this case a

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

blueprint ?

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

d

*Description:*

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

<span id="page-22-0"></span>**[RS\_STDT\_00021] Shall support multiple instantiation for an example SWC with**

*Description:* It should be possible for the PortBlueprint to support multiple instantiation.

<span id="page-22-1"></span>**[RS\_STDT\_00022] Means of exchange format between stakeholders for**

AUTOSAR methodology shall define the exchange of the PortInterfaceMapping for a given SWCdescription file, i.e The RTE and the VFB in principle ignores the blueprints but how should the exchange be established between the stakeholders with the blueprint information, while creating the PortPrototypes

e.g. used for system constants in measurement and calibration system

5

23 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Necessary if system constants will be standardized in future (what is not yet

**PortBlueprint**

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

**blueprints**

*Description:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

d

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

out of it?.

<span id="page-22-2"></span>**[RS\_STDT\_00023] Shall be able to standardize Alias Names**

*Description:* STDT shall be able to standardize alias names.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

decided)

*Use Case:* [\[UC\\_STDT\\_00008\]](#page-11-0),[\[UC\\_STDT\\_00009\]](#page-11-1)

4

*Description:* AUTOSAR standardizes so called "Application Interfaces". These Interfaces in

between different SWS) is violated and needs to be fixed.

did not exists at all). In the compile test such errors will be found.

24 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

fact result in port blueprints and appropriate port interface blueprints

Until Release 4.0 all APIs of the BSW are modeled and chapter 8 of the SWS is mainly generated out of the model. Additionally we propose to generate empty C functions (and data structures/consts/...) out of the model and link all these functions together. If the compile or link process fails the consistency (e.g.

In the past we had often problems that some SWS assume specific services (of structs/consts/...) from other modules and the interface did not match (or even

<span id="page-23-0"></span>**[RS\_STDT\_00026] Shall allow to represent port interface blueprints**

<span id="page-23-1"></span>**[RS\_STDT\_00027] Shall allow to evaluate the integrity of Blueprints**

*Rationale:* AUTOSAR publishes standardized Models as ARXML.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1),[\[UC\\_STDT\\_00008\]](#page-11-0)

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

c

d

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00013\]](#page-12-1)

–

<span id="page-24-0"></span>**[RS\_STDT\_00029] Shall be able to represent further Blueprints**

• AliasNameSet (see RS\_STDT\_00023)

• CompuMethod - to enhance enumerators

restrict : Wp: Not allowed to change the range

• ModeDeclarationGroup - to add addtional modes

• PortPrototypeBlueprints (see RS\_STDT\_00003)

*Use Case:* [\[UC\\_STDT\\_00003\]](#page-10-1),[\[UC\\_STDT\\_00011\]](#page-11-3),[\[UC\\_STDT\\_00012\]](#page-12-0)

<span id="page-24-1"></span>**[RS\_STDT\_00030] Shall allow to standardize package structures**

*Description:* STDT shall be able to represent blueprints of package structures in particular to

5

25 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

• ApplicationDatatype • BswModuleEntry

• BswModuleDescription

derived ones from blueprint

• EcucDefintionCollection • ImplementationDatatype

RS\_STDT\_00026)

• SwComponentType

*Dependencies:* See also [\[RS\\_STDT\\_00003\]](#page-16-0), [\[RS\\_STDT\\_00026\]](#page-23-0)

predefine access paths.

• EcucModuleDef

• BaseType

STDT shall be able to represent blueprints for the following elements:

• DataConstr - to widen ranges as long as it fits in the BaseType not allowed to

• DatatypeMappingSet - mapped types in derived Mappings set must be the

• PortInterfaces (for sender receiver and client server interfaces) (see

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

d

*Description:*

*Rationale:* –

*Rationale:* –

*Dependencies:* –

–

*Upstream requirements:* [RS\\_BRF\\_04000](#page-8-3)

*Use Case:* [\[UC\\_STDT\\_00004\]](#page-10-2)

*Supporting Material:*

c

d

4

<span id="page-25-0"></span>**[RS\_STDT\_00032] Shall be able to provide Blueprints for Roles and Rights**

*Description:* Standardization Template shall support blueprinting of roles and rights

<span id="page-25-1"></span>**[RS\_STDT\_00033] Shall be able to provide Blueprints for Build Action Manifest**

*Description:* Standardization Template shall support blueprinting of Processor Manfest.

<span id="page-25-2"></span>**[RS\_STDT\_00034] Blueprinting of Implicit Communication Behavior**

The AUTOSAR Templates and Methodology shall support blueprinting of the Implicit Communication Behavior descriptions. Grouping of data shall be possible before the RunnableEntitys with all the details (data access points) are known. In a top down approach the grouping of DataPrototypes can already be used to design the system in a way that consistency properties are

guaranteed and that consistency is not required for unrelated

5

26 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

c

d

c

d

c

d

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-11-2)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00010\]](#page-11-2)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

DataPrototypes.

4

*Description:* Keywords shall be blueprintable in order to support vendor specific extensions.

*Description:* The standardization template shall support for elements with upper multiplicity > 1 the description of the expected number of derived objects.

27 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

*Rationale:* Define Implicit Communication Behavior requirements in a top down design

approach

<span id="page-26-0"></span>**[RS\_STDT\_00035] Shall support blueprinting of keywords**

*Dependencies:* TR\_SWCModelingGuide [\[9\]](#page-4-8) might need to be adapted.

<span id="page-26-1"></span>**[RS\_STDT\_00040] Multiplicity of elements in derived objects**

*Rationale:* This supports the task Derive From Blueprint.

*Use Case:* [\[UC\\_STDT\\_00011\]](#page-11-3),[\[UC\\_STDT\\_00012\]](#page-12-0)

–

*Upstream requirements:* [RS\\_BRF\\_04024](#page-8-1)

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

*Upstream requirements:* [RS\\_BRF\\_04008](#page-8-5)

–

*Rationale:* Support AUTOSAR publication

*Use Case:* – *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

c

d

c

d

c

<span id="page-27-0"></span>**3.2 Keywords**

*Description:*

*Supporting Material:*

**ing template**

*Dependencies:* –

*Supporting Material:*

c

d

c

d

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

abbreviation.

*Rationale:* Support AUTOSAR publication

<span id="page-27-1"></span>**3.3 AUTOSAR Integration and Lifecycle**

*Dependencies:* TR\_SWCModelingGuide [\[9\]](#page-4-8) might need to be adapted.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

<span id="page-27-2"></span>**[RS\_STDT\_00005] Shall support keywords and keyword abbreviations**

In [\[9\]](#page-4-8) AUTOSAR publishes building rules for ShortName as sequence of Keywords. These keywords need to be expressed by Standardization Template.

The existing Keyword identifiable should be extended with a ShortLabel.

As Keywords are identifiables, this would lead to a conflict.

<span id="page-27-3"></span>**[RS\_STDT\_00006] Shall be implemented without compatibility problems to exist-**

*Description:* New templates shall ensure that they are compatible with existing templates. *Rationale:* Maintenance of backwards compatibility of the Schema as requested for 4.0

28 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Semantics of SHORT-LABEL: used instead of ShortName. Necessary in case there are several nampe parts that are to be abbreviated by the same keyword

The Standardization Template shall be described using the same mechanisms as the other templates. This includes the modelling in the AUTOSAR meta model and the specification of the XML representation in the AUTOSAR XML

<span id="page-28-0"></span>**[RS\_STDT\_00007] Shall be based on the AUTOSAR XML schema**

*Rationale:* General approach of having one Meta Model for all templates

<span id="page-28-1"></span>**[RS\_STDT\_00016] Shall be able to express information about the state of model**

29 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

It would be beneficial, if the STDT would also support information about the

Example: Due to backward compatibility it will be difficult to delete exiting

If some of the model elements are no longer "state of the art", they can be

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

Schema.

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00001\]](#page-9-1)

–

state of model elements.

application interfaces for future releases.

marked as being e.g. "obsolete". *Rationale:* This supports a continues evolution of a standard

d

c

d

*Description:*

*Supporting Material:*

**elements**

*Description:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

<span id="page-29-2"></span>**[RS\_STDT\_00125] Support of AUTOSAR Specific Modeling Patterns**

handle AUTOSAR specific modeling patterns such as

The template for describing profiles for data exchange points shall be able to

• Pseudo Primitive Datatypes (e.g. Identifier, Verbatim String, Limit)

<span id="page-29-1"></span>**[RS\_STDT\_00008] Shall provide means to support analyzing the conformity of**

30 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The Standardization Template should enable the implementer to check if its description (e.g. BSWM) is in conformance with AUTOSAR standards specified

This establishes traceability between AUTOSAR Implementations and defined standard. And is also a precondition to check the application compatibility

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

• VariationPoints

• xml.sequenceOffset • mixed and mixedString

• Type / InstanceRef references • Relative references in XML

• Splitable

• Formulas

**implementations with the AUTOSAR standards**

on M1 level (SWS).

between different releases.

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-10-5)

–

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

d

*Description:*

*Rationale:* –

*Dependencies:* –

<span id="page-29-0"></span>**3.4 Traceability**

*Supporting Material:*

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

<span id="page-30-0"></span>**3.5 Documentation of Specification Elements**

Implementation, Constraint}

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00007\]](#page-10-5)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

–

• documentation

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-11-1),[\[UC\\_STDT\\_00010\]](#page-11-2)

d

*Description:*

*Supporting Material:*

c

d

**Names**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

*Dependencies:* –

<span id="page-30-1"></span>**[RS\_STDT\_00009] Shall be able to represent requirements stated in SWS**

SWS document (specification items of SWSs).

*Rationale:* This feature enables a automated tracking of changes of requirements, which is

<span id="page-30-2"></span>**[RS\_STDT\_00024] Shall be able to standardize Unique Names and Display**

support standardization of unique names, e.g. for

31 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

• calibration and measurement tools

To improve requirements traceability a formalized description of a SWS shall contain textual representatives of each requirement contained in the respective

The statements shall be categorized as one of {Requirement, Specification,

the basis for a improved change management and compatibility assessment.

STDT shall be able to standardize Unique Names and Display Names e.g. in documentation (the complete instance reference would not be readable) and in

measurement and calibration systems (standardized measurement and calibration formats like A2L require unique names for sw signals).

<span id="page-31-0"></span>**[RS\_STDT\_00025] Shall be able to standardize life cycle states**

*Description:* STDT shall be able to standardize life the states of a particular lifecycle.

to change the model element without notification.

<span id="page-31-1"></span>**[RS\_STDT\_00028] Shall allow to generate BSW "Standard AUTOSAR Interface"**

Since AUTOSAR has the goal of being backward compatible it is not possible to just delete a standardized model element and add a new one or - even worse -

"Standard AUTOSAR Interface" is part of each SWS which offers this interface (Typically contained in an own chapter of subchapter of 7 or 8). The description is mostly plain text with some pseudo language to show the usage of the interface (including constants, etc.). Furthermore the description of the services often uses "elements" from the meta-model which are not up-to-date

STDT shall provide support to standardize this part of the SWS, e.g. via an own model (and then the generated descriptions can be imported into the SWS like chapter 8) OR via a -standardized- language to clarify the understanding of the

interface and allow an automatic conversation for RTE purposes.

32 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

–

*Upstream requirements:* [RS\\_BRF\\_01056](#page-8-7)

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-11-1),[\[UC\\_STDT\\_00010\]](#page-11-2)

or their meaning has changed.

d

c

d

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:* –

*Dependencies:* –

*Supporting Material:*

c

*Use Case:* [\[UC\\_STDT\\_00014\]](#page-12-2)

–

*Dependencies:* –

**description from model**

<span id="page-32-0"></span>**[RS\_STDT\_00031] Shall support general specification items**

support the explicit indication of non applicable requirements and

<span id="page-32-1"></span>**[RS\_STDT\_00036] StandardizationTemplate shall specify the representation of**

requirements in AUTOSAR documents and AUTOSAR meta model.

*Description:* Specify content and prefered graphical representation of structured

*Rationale:* Consistent specification and representation of requirements and specifcation

<span id="page-32-2"></span>**[RS\_STDT\_00037] StandardizationTemplate shall specify the representation of**

*Description:* Specify content of specification items in AUTOSAR documents and AUTOSAR

*Rationale:* Consistent specification and representation of specification items in AUTOSAR.

33 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

complementary specification items. In particular allow the specifc trace-Indexes

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

–

**requirements in AUTOSAR documents** *Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00016\]](#page-12-4)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00017\]](#page-13-0)

–

*Dependencies:* –

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

"NA" and "SPEC".

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-10-0),[\[UC\\_STDT\\_00015\]](#page-12-3)

items in AUTOSAR.

**specification items in AUTOSAR documents**

meta model.

d

c

d

c

d

c

*Description:*

*Supporting Material:*

*Rationale:* –

*Dependencies:* –

<span id="page-33-1"></span>**[RS\_STDT\_00038] StandardizationTemplate shall specify the representation of**

*Description:* Specify content of constraint items in AUTOSAR documents and AUTOSAR

*Rationale:* Consistent specification and representation of constraint items in AUTOSAR.

<span id="page-33-2"></span>**[RS\_STDT\_00039] StandardizationTemplate shall specify the representation of**

*Description:* Specify content of test items in AUTOSAR documents and AUTOSAR meta

*Description:* The standardization template shall be able to publish formalized parts of a

general SWS which then are inherited by derived specific SWSs.

5

34 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Groups of BSW SWSs often share a common set of specification elements. These general specification elements should not be stated multiple times in order to avoid redundancy. Therefore a specific SWS should be able to inherit the general parts from an abstract SWS and focus on those elements that have

*Rationale:* Consistent specification and representation of test items in AUTOSAR.

<span id="page-33-0"></span>**[RS\_STDT\_00041] Formalized description of BSW Abstract SWS**

to be specified in particular.

*Use Case:* [\[UC\\_STDT\\_00002\]](#page-10-0),[\[UC\\_STDT\\_00008\]](#page-11-0),[\[UC\\_STDT\\_00015\]](#page-12-3)

**constraint items in AUTOSAR documents**

meta model.

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00018\]](#page-13-1)

–

**test items in AUTOSAR documents** *Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

model.

*Use Case:* [\[UC\\_STDT\\_00019\]](#page-13-2)

–

*Upstream requirements:* [RS\\_BRF\\_04000](#page-8-3)

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

d

c

d

c

d

4

<span id="page-34-0"></span>**[RS\_STDT\_00042] Shall provide the ability to define naming conventions for pub-**

The standardization template shall provide the ability to define naming conventions for public symbols. This especially includes requirement ids, module abbreviations, meta data and configuration symbols used in the

Avoid ambiguities and name clashes inside the specification. Provide a consistent uniform presentation of meta data to the reader of the specification.

Allow automatic processing of specification elements.

<span id="page-34-1"></span>**[RS\_STDT\_00043] StandardizationTemplate shall specify the representation of**

*Description:* Specify content of advisory items in AUTOSAR documents and AUTOSAR

*Rationale:* Consistent specification and representation of advisory items in AUTOSAR.

35 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

*Supporting Material:*

**lic symbols**

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

d

c

–

*Upstream requirements:* [RS\\_BRF\\_01024](#page-8-8)

*Use Case:* [\[UC\\_STDT\\_00009\]](#page-11-1)

–

*Upstream requirements:* [RS\\_BRF\\_04016](#page-8-2)

*Use Case:* [\[UC\\_STDT\\_00021\]](#page-14-0)

–

*Dependencies:* –

*Supporting Material:*

document of a release

**advisory items in AUTOSAR template documents**

meta-model.

<span id="page-35-0"></span>**3.6 Profiles for Data Exchange Points**

**Readable High-Level Overview**

d

c

d

c

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**uct in Methodology**

*Dependencies:* –

*Description:*

*Supporting Material:*

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

free text.

point.

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

applies.

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

<span id="page-35-1"></span>**[RS\_STDT\_00101] Description of Data Exchange Point Shall Provide a Human**

<span id="page-35-2"></span>**[RS\_STDT\_00102] Description of Data Exchange Point Shall Describe Work Prod-**

referencing the artifact in the methodology model

*Rationale:* It should be clear to which artifacts in the AUTOSAR methodology the profile

36 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The standardization template shall support description of a human readable **abstract overview** of the data exchange point. This overview is expected to be

Provide brief information to the user about the scope of the profile. Enable the user to decide whether a profile is applicable to an intended data exchange

The standardization template shall support description of the work product (i.e.

artifact or deliverable) in the methodology which is represented by the description of data exchange point. E.g. via free text in combination with

<span id="page-36-0"></span>**[RS\_STDT\_00103] Description of Data Exchange Point Shall Describe Intended**

*Rationale:* Define the scope of a profile and the process step in the methodology where it

VFB specification - section "VFB Features and Profiles",

<span id="page-36-1"></span>**[RS\_STDT\_00104] Description of Data Exchange Point Shall Describe Tool and**

The standardization template shall support the description of the tools and

• Profile P1 describes the possible output of tool A in version B that was used

• Profile P2 describes a harmonized reference profile of a consumer that is

• Profile P3 describes the harmonized subset of a data exchange point that is supported by a list of tools with specific versions and configurations.

organizations that are represented by the profile. Examples are:

*Rationale:* Administrative Data that helps relating profiles with actual tools, organizations

37 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The standardization template shall support description of the intended use. (e.g. via free text in combination with referencing the work definitions (activities and tasks) in the methodology model, the BSW module or even the list of BSW

**Use**

*Description:*

*Supporting Material:*

**Organization**

*Description:*

*Dependencies:* –

*Supporting Material:*

c

*Dependencies:* –

d

c

d

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

Requirements)

RS / SRS requirements

by organization C in project D

defined by AUTOSAR

or projects

ASAM ProjectData

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

applies.

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

<span id="page-37-0"></span>**[RS\_STDT\_00105] Description of Data Exchange Point Shall Describe AUTOSAR**

*Description:* The standardization template shall support description of the AUTOSAR

*Rationale:* Specify the AUTOSAR revision that is used as a baseline of the whole profile.

<span id="page-37-1"></span>**[RS\_STDT\_00106] Description of Data Exchange Point Shall Describe Relevant**

*Description:* The standardization template shall support description of the subset of the meta-model that is relevant for the data exchange point.

> methodology. Helps to avoid interoperability issues: • Application of strict XML schema without tailoring

• Multiple possibilities for expressing the same thing

38 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

• Structures without content and orphans - undefined behavior

• Missing implementation of AUTOSAR feature or modeling pattern • Configuration in ECU Configuration instead of upstream templates,

Document which parts of the meta-model are involved at a specific step in the

revision the rules in the profile relates to.

**Revision**

d

c

d

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Dependencies:* –

*Supporting Material:*

c

**or Excluded Subset of the AUTOSAR Meta-Model**

• Missing elements/attributes

• Loss of information

*Dependencies:* –

*Supporting Material:*

*Rationale:*

<span id="page-38-0"></span>**[RS\_STDT\_00107] Description of Data Exchange Point Shall Describe Relevant**

(e.g. by explicitly defining how to navigate through the model)

• Structures without content and orphans - undefined behavior

• Missing implementation of AUTOSAR feature or modeling pattern • Configuration in ECU Configuration instead of upstream templates,

model that is relevant for the data exchange point.

• Application of strict XML schema without tailoring

• Multiple possibilities for expressing the same thing

<span id="page-38-1"></span>**[RS\_STDT\_00108] Description of Data Exchange Point Shall Describe Relevant**

*Description:* The standardization template shall support description of constraints that are

Reduce risk of interoperability issues that are cause by • different interpretation or selection of constraints

• not having implemented required AUTOSAR functionality

39 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

relevant for the data exchange point.

doesn't require validation.

• Loss of information

• Missing elements/attributes

Helps to avoid interoperability issues:

The standardization template shall support description of the subset of the

Distinguish between data that is required for execution of the intended step in the methodology that requires validation and data that is not (yet) used and

**or Excluded Subset of Model**

d

*Description:*

*Rationale:*

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Dependencies:* –

*Supporting Material:*

**Constraints**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

<span id="page-39-0"></span>**[RS\_STDT\_00109] Description of Data Exchange Point Shall Describe Relevant**

*Description:* The standardization template shall support description of spec items from all

Reduce risk of interoperability issues that are cause by • different interpretation or selection of spec items

• not having implemented required AUTOSAR functionality

<span id="page-39-1"></span>**[RS\_STDT\_00110] Description of Data Exchange Point Shall Describe Model**

The standardization template shall support description the completeness of

If the completeness is not specified for a data exchange point, then consuming tools in a tool chain might require information that is not provided by the

Avoid interoperability issues that are caused by different interpretation about

(e.g. by refining the semantics of the lower multiplicity of meta-model

40 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

template specifications that are relevant for the data exchange point.

Some Spec Items have the character of a checkable constraint. Or the selection of spec items document supported AUTOSAR capabilities.

**Spec Items**

*Rationale:*

*Supporting Material:*

**Completeness**

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

d

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

data at a data exchange point.

producing tool.

references and attributes per exchange point)

required model elements and features.

<span id="page-40-0"></span>**[RS\_STDT\_00111] Description of Data Exchange Point Shall Describe Applica-**

on revision update", "never apply", "always apply".

*Rationale:* Overcome the weak semantics of the current AUTOSAR defined default values

<span id="page-40-1"></span>**[RS\_STDT\_00113] Description of Data Exchange Point Shall Describe Limitation**

41 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

The standardization template shall support the description of restrictions of values of attributes with primitive data types in specific contexts of the specific data exchange point (e.g. limit the values of category or an enumeration)

The consuming tool may only support a subset of the enumeration values or a limited parameter range. E.g. The consuming tool only supports a subset of

The standardization template shall support describing when a consumer of an AUTOSAR model should apply AUTOSAR defined default values. E.g. "apply

**bility of Default Values**

d

c

d

c

*Description:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

**of Values of Primitive Attributes**

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

possible CATEGORY values.

<span id="page-41-1"></span>**[RS\_STDT\_00114] Description of Data Exchange Point Shall Support Severity**

The standardization template shall support the description of severities of each

**info** when the rule applies, but has no influence on the process step, e.g. "no

Not every inconsistency of a model with the profile shall block the workflow. In an early stage of the development it may be acceptable for the consumer that some data is missing. Nevertheless such issues shall be reported as warnings.

**error** model element is considered to be incompatible to the profile

<span id="page-41-0"></span>**[RS\_STDT\_00115] Description of Data Exchange Point Shall Describe Rationales**

*Description:* The standardization template shall support description of rationales for any

discussions about tool incompatibilities.

decision that is documented in the specific data exchange point.

42 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Provide additional information on why a specific rule is part of the profile and why the decision was taken. This supports maintainability and helps during

**warning** model element is suspect, but process step can be continued.

**Levels for Compliance with Individual Rules of the Profile**

unit specified for variable x"

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

rule:

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

d

*Description:*

*Rationale:*

*Supporting Material:*

**of Decisions**

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Dependencies:* –

<span id="page-42-0"></span>**[RS\_STDT\_00116] Description of Data Exchange Point Shall Describe Usage of**

classes in newer version of AUTOSAR specifications.

<span id="page-42-1"></span>**[RS\_STDT\_00117] AUTOSAR Shall Provide Guidelines for Comparison of Profiles**

43 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

of a composed profile that simplifies comparison.

on attribute level is no longer necessary.

The standardization template shall define guidelines for comparing / diffing profiles on different abstraction levels. These guidelines provide hints on how to efficiently interpret the diff of two profiles or how to create a normalized version

The language for the description of profiles supports different degrees of formalization. While some parts are intentionally described as free text other parts are optimized for being processed by tools. This allows determining e.g. modifications between different versions of the same tool. Additionally, the rules can limit the effort for analysis of the differences between profiles: e.g. if the comparison on the feature level finds big incompatibilities the comparison

The standardization template shall support description of the usage of AUTOSAR Extension Mechanisms (Category, SDGs) for the specific data exchange point. This includes the textual documentation of the intended use of the extensions including cross references to related spec items and meta

Categories and SDGs are a standard pattern in the AUTOSAR meta model. This provides a solution for project-specific workflows when something is not foreseen in the standard. Nevertheless such extensions are relevant for the interoperability at a data exchange points and it should be possible to validate

**AUTOSAR Extension Mechanisms** *Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

them with a profile.

d

*Description:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*Dependencies:* –

c

d

*Dependencies:* –

**for Data Exchange Points**

<span id="page-43-0"></span>**[RS\_STDT\_00118] AUTOSAR Shall Provide Guidelines for Compatibility of Pro-**

Similar to the interface compatibility in programming languages it is not always required to have the same interface. Often it is sufficient if the interfaces are

E.g.: Two tools are incompatible if the consumer requires some data that is not

E.g.: A producer may provide more data than required by a consumer

Additionally, the rules can limit the effort for analysis of incompatibilities between profiles: e.g.: if the profiles are incompatible on the feature level, the discussion can start on this level before dealing with individual attributes or

<span id="page-43-1"></span>**[RS\_STDT\_00120] AUTOSAR Shall Provide Support for Handling of Incomplete**

*Description:* The Standardization Template Shall define rules for how to compare, check compatibility or check composability of incomplete profiles.

groups that further refine the profile provided by AUTOSAR.

44 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

It might not be possible to agree on all aspects of a profile in the context of AUTOSAR. However, it might be possible to agree in the context of smaller

*Description:* The Standardization template shall define guidelines for checking the compatibility of profiles on different abstraction levels.

**files for Data Exchange Points**

d

*Rationale:*

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c

d

c

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

compatible.

constraints.

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

**Profiles for Data Exchange Points** *Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

provided by the producer

<span id="page-44-1"></span>**[RS\_STDT\_00121] AUTOSAR Shall Provide Guidance for Checking Compliance**

*Rationale:* Check if the exchanged data complies with the agreed contract. Overcome the limitations of checks against the strict XML schema.

<span id="page-44-0"></span>**[RS\_STDT\_00119] AUTOSAR Shall provide Rules for Composition of Profiles for**

*Description:* The Standardization template shall define rules for composing multiple profiles.

45 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Modularization of profiles, combining profiles of multiple consuming tools. e.g.: it is acceptable if one tool requires some data while another considers this

e.g.: a conflict occurs if one tool requires some data while another tool

**of AUTOSAR Model Against Profiles for Data Exchange Points**

*Description:* The Standardization Template shall define guidance for checking the compliance of AUTOSAR models against a given profile

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

data as don't care.

excludes it.

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Dependencies:* –

**Data Exchange Points**

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

d

c

d

c

<span id="page-45-0"></span>**[RS\_STDT\_00122] AUTOSAR Shall Provide Guidance for Identification of Not Yet**

*Description:* The standardization template shall specify guidelines that help to identify not

<span id="page-45-1"></span>**[RS\_STDT\_00123] AUTOSAR Shall Provide Guidance for Consistency of Profiles**

*Description:* The Standardization Template shall define consistency guidelines for profiles

46 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

Parts of a profile depend on each other. E.g. statements on default values are only required if the related attributes are relevant. Statements on completeness of meta-classes are only required if the meta-class is reachable from class

The profile allows for referencing spec items, constraints, meta classes, etc. that are mentioned in AUTOSAR specifications. The guidelines e.g. provides guidance on how to leverage existing information in AUTOSAR specifications in order to find related information (e.g. via upstream mapping, cross references,

yet described aspects of a data exchange point.

**Described Aspects within Profiles for Data Exchange Points**

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

*Upstream requirements:* [RS\\_Main\\_00300](#page-8-6)

*Use Case:* [\[UC\\_STDT\\_00020\]](#page-13-3)

–

technical terms, ...)

for data exchange points

AUTOSAR via containment references.

d

c

d

c

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

**for Data Exchange Points**

<span id="page-46-1"></span>**A.1 Change History of this document according to AUTOSAR Re-**

**Table A.1: Added Use Cases in 4.1.2**

[\[RS\\_STDT\\_00037\]](#page-32-2) StandardizationTemplate shall specify the representation of specification

[\[RS\\_STDT\\_00038\]](#page-33-1) StandardizationTemplate shall specify the representation of constraint

**Table A.2: Added Requirements in 4.1.2**

<span id="page-46-4"></span>**A.2 Change History of this document according to AUTOSAR Re-**

<span id="page-46-7"></span>**A.3 Change History of this document according to AUTOSAR Re-**

[\[RS\\_STDT\\_00039\]](#page-33-2) StandardizationTemplate shall specify the representation of test items in

47 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

AUTOSAR documents [\[RS\\_STDT\\_00040\]](#page-26-1) Multiplicity of elements in derived objects

items in AUTOSAR documents

items in AUTOSAR documents

<span id="page-46-0"></span>**A Change History**

**lease R4.1.2**

**Number Heading**

<span id="page-46-3"></span>**A.1.2 Added Requirements**

**lease R4.1.3**

<span id="page-46-6"></span>**A.2.2 Added Requirements**

**lease R4.2.1**

**Id Heading**

<span id="page-46-8"></span>**A.3.1 Added Requirements in 4.2.1**

<span id="page-46-5"></span>**A.2.1 Added Use Cases**

none

none

**Number Heading**

[\[UC\\_STDT\\_00017\]](#page-13-0) Manage specification items in AUTOSAR [\[UC\\_STDT\\_00018\]](#page-13-1) Manage constraint items in AUTOSAR

<span id="page-46-2"></span>**A.1.1 Added Use Cases**

[\[RS\\_STDT\\_00041\]](#page-33-0) Formalized description of BSW Abstract SWS

[\[RS\\_STDT\\_00001\]](#page-15-2) Shall support and explain Blueprints in general

[\[RS\\_STDT\\_00002\]](#page-16-1) Formalized description of BSW SWS [\[RS\\_STDT\\_00003\]](#page-16-0) Shall allow to represent port blueprints [\[RS\\_STDT\\_00004\]](#page-17-1) Shall allow to represent shortName patterns [\[RS\\_STDT\\_00005\]](#page-27-2) Shall support keywords and keyword abbreviations

[\[RS\\_STDT\\_00007\]](#page-28-0) Shall be based on the AUTOSAR schema

[\[RS\\_STDT\\_00010\]](#page-17-0) Shall refer to ECUC parameter definition [\[RS\\_STDT\\_00011\]](#page-17-2) Shall be able to standardize components [\[RS\\_STDT\\_00012\]](#page-18-1) Shall be able to standardize architecture

[\[RS\\_STDT\\_00014\]](#page-19-1) Shall be able to express levels of obligation

back/polling interfaces) [\[RS\\_STDT\\_00019\]](#page-21-0) Shall define the mandatory semantics for a Blueprint [\[RS\\_STDT\\_00020\]](#page-21-1) Shall support variants of a VariableDataprototype

[\[RS\\_STDT\\_00023\]](#page-22-2) Shall be able to standardize Alias Names

model

[\[RS\\_STDT\\_00025\]](#page-31-0) Shall be able to standardize life cycle states [\[RS\\_STDT\\_00026\]](#page-23-0) Shall allow to represent port interface blueprints [\[RS\\_STDT\\_00027\]](#page-23-1) Shall allow to evaluate the integrity of Blueprints

[\[RS\\_STDT\\_00029\]](#page-24-0) Shall be able to represent further Blueprints [\[RS\\_STDT\\_00030\]](#page-24-1) Shall allow to standardize package structures [\[RS\\_STDT\\_00031\]](#page-32-0) Shall support general specification items

[\[RS\\_STDT\\_00032\]](#page-25-0) Shall be able to provide Blueprints for Roles and Rights [\[RS\\_STDT\\_00033\]](#page-25-1) Shall be able to provide Blueprints for Build Action Manifest

items in AUTOSAR documents

[\[RS\\_STDT\\_00034\]](#page-25-2) Blueprinting of Implicit Communication Behavior

AUTOSAR documents

in AUTOSAR documents

[\[RS\\_STDT\\_00035\]](#page-26-0) Shall support blueprinting of keywords

with the AUTOSAR standards [\[RS\\_STDT\\_00009\]](#page-30-1) Shall be able to represent requirements stated in SWS

[\[RS\\_STDT\\_00015\]](#page-19-0) Shall support different Approaches to derive from Blueprints

[\[RS\\_STDT\\_00017\]](#page-20-1) Shall cover the compatibility of blueprints and derived objects

[\[RS\\_STDT\\_00022\]](#page-22-1) Means of exchange format between stakeholders for blueprints

[\[RS\\_STDT\\_00024\]](#page-30-2) Shall be able to standardize Unique Names and Display Names

[\[UC\\_STDT\\_00019\]](#page-13-2) Manage test items in AUTOSAR

<span id="page-47-0"></span>**A.3.2 Changed Requirements in 4.2.1**

**Id Heading**

[\[RS\\_STDT\\_00042\]](#page-34-0) Shall provide the ability to define naming conventions for public symbols

[\[RS\\_STDT\\_00006\]](#page-27-3) Shall be implemented without compatibility problems to existing template

[\[RS\\_STDT\\_00008\]](#page-29-1) Shall provide means to support analyzing the conformity of implementations

[\[RS\\_STDT\\_00013\]](#page-18-0) Shall be able to express parts of reference paths resp. package hierarchies

[\[RS\\_STDT\\_00018\]](#page-20-0) Shall allow to describe the dependencies of APIs (e.g. invocation and call-

[\[RS\\_STDT\\_00021\]](#page-22-0) Shall support multiple instantiation for an example SWC with PortBlueprint

[\[RS\\_STDT\\_00028\]](#page-31-1) Shall allow to generate BSW "Standard AUTOSAR Interface" description from

[\[RS\\_STDT\\_00036\]](#page-32-1) StandardizationTemplate shall specify the representation of requirements in

[\[RS\\_STDT\\_00037\]](#page-32-2) StandardizationTemplate shall specify the representation of specification

[\[RS\\_STDT\\_00038\]](#page-33-1) StandardizationTemplate shall specify the representation of constraint items

48 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

[\[RS\\_STDT\\_00016\]](#page-28-1) Shall be able to express information about the state of model elements

**Table A.3: Added Traceables in 4.2.1**

[\[UC\\_STDT\\_00006\]](#page-10-4) Express Examples of applied Standards

<span id="page-48-0"></span>**A.3.3 Deleted Requirements in 4.2.1**

<span id="page-48-2"></span>**A.4.1 Added Requirements in 4.2.2**

<span id="page-48-3"></span>**A.4.2 Changed Requirements in 4.2.2**

<span id="page-48-4"></span>**A.4.3 Deleted Requirements in 4.2.2**

<span id="page-48-6"></span>**A.5.1 Added Requirements in 4.3.0**

Level Overview

Subset of Model

ology

**lease R4.3.0**

**Id Heading**

**lease R4.2.2**

none

none

none

none

**Table A.4: Changed Traceables in 4.2.1**

<span id="page-48-1"></span>**A.4 Change History of this document according to AUTOSAR Re-**

<span id="page-48-5"></span>**A.5 Change History of this document according to AUTOSAR Re-**

[\[RS\\_STDT\\_00101\]](#page-35-1) Description of Data Exchange Point Shall Provide a Human Readable High-

[\[RS\\_STDT\\_00102\]](#page-35-2) Description of Data Exchange Point Shall Describe Work Product in Method-

[\[RS\\_STDT\\_00104\]](#page-36-1) Description of Data Exchange Point Shall Describe Tool and Organization [\[RS\\_STDT\\_00105\]](#page-37-0) Description of Data Exchange Point Shall Describe AUTOSAR Revision [\[RS\\_STDT\\_00106\]](#page-37-1) Description of Data Exchange Point Shall Describe Relevant or Excluded

[\[RS\\_STDT\\_00107\]](#page-38-0) Description of Data Exchange Point Shall Describe Relevant or Excluded

[\[RS\\_STDT\\_00108\]](#page-38-1) Description of Data Exchange Point Shall Describe Relevant Constraints [\[RS\\_STDT\\_00109\]](#page-39-0) Description of Data Exchange Point Shall Describe Relevant Spec Items

49 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

[\[RS\\_STDT\\_00103\]](#page-36-0) Description of Data Exchange Point Shall Describe Intended Use

Subset of the AUTOSAR Meta-Model

[\[RS\\_STDT\\_00110\]](#page-39-1) Description of Data Exchange Point Shall Describe Model Completeness [\[RS\\_STDT\\_00111\]](#page-40-0) Description of Data Exchange Point Shall Describe Applicability of Default

[\[RS\\_STDT\\_00113\]](#page-40-1) Description of Data Exchange Point Shall Describe Limitation of Values of

[\[RS\\_STDT\\_00114\]](#page-41-1) Description of Data Exchange Point Shall Support Severity Levels for Com-

[\[RS\\_STDT\\_00115\]](#page-41-0) Description of Data Exchange Point Shall Describe Rationales of Decisions [\[RS\\_STDT\\_00116\]](#page-42-0) Description of Data Exchange Point Shall Describe Usage of AUTOSAR Ex-

[\[RS\\_STDT\\_00117\]](#page-42-1) AUTOSAR Shall Provide Guidelines for Comparison of Profiles for Data Ex-

[\[RS\\_STDT\\_00118\]](#page-43-0) AUTOSAR Shall Provide Guidelines for Compatibility of Profiles for Data Ex-

[\[RS\\_STDT\\_00119\]](#page-44-0) AUTOSAR Shall provide Rules for Composition of Profiles for Data Exchange

[\[RS\\_STDT\\_00120\]](#page-43-1) AUTOSAR Shall Provide Support for Handling of Incomplete Profiles for Data

[\[RS\\_STDT\\_00121\]](#page-44-1) AUTOSAR Shall Provide Guidance for Checking Compliance of AUTOSAR Model Against Profiles for Data Exchange Points [\[RS\\_STDT\\_00122\]](#page-45-0) AUTOSAR Shall Provide Guidance for Identification of Not Yet Described Aspects within Profiles for Data Exchange Points [\[RS\\_STDT\\_00123\]](#page-45-1) AUTOSAR Shall Provide Guidance for Consistency of Profiles for Data Ex-

**Table A.5: Added Traceables in 4.3.0**

**Table A.6: Changed Traceables in 4.3.0**

<span id="page-49-2"></span>**A.6 CChange History of this document according to AUTOSAR**

50 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

pliance with Individual Rules of the Profile

Values

Primitive Attributes

tension Mechanisms

change Points

change Points

Exchange Points

change Points

<span id="page-49-0"></span>**A.5.2 Changed Requirements in 4.3.0**

<span id="page-49-1"></span>**A.5.3 Deleted Requirements in 4.3.0**

**Release R4.3.1**

<span id="page-49-3"></span>**A.6.1 Added Requirements in 4.3.1**

**Id Heading**

none

none

[\[RS\\_STDT\\_00125\]](#page-29-2) Support of AUTOSAR Specific Modeling Patterns

[\[RS\\_STDT\\_00007\]](#page-28-0) Shall be based on the AUTOSAR XML schema

Points

<span id="page-50-0"></span>**A.6.2 Changed Requirements in 4.3.1**

<span id="page-50-1"></span>**A.6.3 Deleted Requirements in 4.3.1**

<span id="page-50-3"></span>**A.7.1 Added Requirements in R21-11**

<span id="page-50-4"></span>**A.7.2 Changed Requirements in R21-11**

<span id="page-50-5"></span>**A.7.3 Deleted Requirements in R21-11**

<span id="page-50-7"></span>**A.8.1 Added Requirements in R22-11**

<span id="page-50-8"></span>**A.8.2 Changed Requirements in R22-11**

**lease R22-11**

**Number Heading**

[\[RS\\_STDT\\_00043\]](#page-34-1)

**lease R21-11**

<span id="page-50-2"></span>**A.7 Change History of this document according to AUTOSAR Re-**

<span id="page-50-6"></span>**A.8 Change History of this document according to AUTOSAR Re-**

**Table A.7: Added Requirements in R22-11**

51 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

AUTOSAR template documents

[\[UC\\_STDT\\_00021\]](#page-14-0) Manage advisory items in AUTOSAR

StandardizationTemplate shall specify the representation of advisory items in

none

none

none

none

none

none

<span id="page-51-0"></span>**A.8.3 Deleted Requirements in R22-11**

<span id="page-51-2"></span>**A.9.1 Added Requirements in R23-11**

<span id="page-51-3"></span>**A.9.2 Changed Requirements in R23-11**

<span id="page-51-4"></span>**A.9.3 Deleted Requirements in R23-11**

<span id="page-51-6"></span>**A.10.1 Added Requirements in R24-11**

<span id="page-51-7"></span>**A.10.2 Changed Requirements in R24-11**

<span id="page-51-8"></span>**A.10.3 Deleted Requirements in R24-11**

**lease R24-11**

**lease R23-11**

<span id="page-51-1"></span>**A.9 Change History of this document according to AUTOSAR Re-**

<span id="page-51-5"></span>**A.10 Change History of this document according to AUTOSAR Re-**

52 of 52 Document ID 536: AUTOSAR\_FO\_RS\_StandardizationTemplate

none

none

none

none

none

none

none