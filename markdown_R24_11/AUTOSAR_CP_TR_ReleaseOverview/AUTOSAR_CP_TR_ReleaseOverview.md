• Release Life Cycle Status: R24-11 is in Evolution, R24-11 supersedes R23-11

**Document Title** Classic Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 0

2024-11-27 R24-11

Overview

**Document Change History**

1 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of This Document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology Statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML Schema](#page-5-4) . . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview of AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Dependencies Between Standards](#page-7-4) . . . . . . . . . . . . . . . . 8 [1.3.5 Dependencies to Other Standards](#page-8-0) . . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Release Life Cycle of a Major Release](#page-8-2) . . . . . . . . . . . . . 9 [1.4.2 Life Cycle States of Specification Items and Requirements](#page-9-0) . . 10 [1.4.3 Platform Release Number](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [1.4.4 Internal Release Number](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR Releases and Corresponding](#page-10-1)

[1.5 Content of Chapters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Concepts](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Introduced Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Charging Interface](#page-12-3) . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Deterministic Communication with TSN](#page-12-4) . . . . . . . . 13 [2.1.1.3 I2CDriver](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.4 DDS Protocols](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.2 Impact of Concepts](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.3 Validated Concepts](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2 Specifications](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.1 New Specifications](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.2 Migrated Specifications](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.3 Obsolete Specifications](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.4 Removed Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.5 Reworked Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . . . 17 [2.2.6 Moved Specification Parts](#page-16-3) . . . . . . . . . . . . . . . . . . . . . 17 [2.2.7 Renamed Specifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . 18 [2.3 Release Documentation](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[2 Summary of Changes in Release R24-11](#page-12-0) 13

[3 Specification Overview](#page-18-0) 19

3 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

[AUTOSAR Schema Versions](#page-10-1) . . . . . . . . . . . . . . . . . . . 11

**Contents**

[4 Remarks to Known Technical Deficiencies](#page-27-0) 28

[4.12 Specification of a Functional Safety Communication Protocol Handler](#page-31-1)

[for SAE J1939](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[4.13 Specification of Network Management for SAE J1939](#page-32-0) . . . . . . . . . . . 33 [4.14 Specification of a Request Manager for SAE J1939](#page-32-1) . . . . . . . . . . . . 33 [4.15 Specification of a Transport Layer for SAE J1939](#page-32-2) . . . . . . . . . . . . . 33 [4.16 Specification of Software Cluster Connection module](#page-32-3) . . . . . . . . . . . 33 [4.17 Specification of Watchdog Manager](#page-32-4) . . . . . . . . . . . . . . . . . . . . . 33 [4.18 Specification of NVRAM Manager](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . 34 [4.19 Specification of Memory Driver](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . 34 [4.20 Specification of Memory Access](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . 35

[5 Release History](#page-35-0) 36

4 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

[5.1 Release R24-11](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[4.1 Guide to BSW Distribution](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [4.2 Specification of Bus Mirroring](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.3 Specification of CAN State Manager](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [4.4 Specification of Ethernet Interface](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . 30 [4.5 Specification of FlexRay AUTOSAR Transport Layer](#page-29-2) . . . . . . . . . . . 30 [4.6 Specification of FlexRay Network Management](#page-29-3) . . . . . . . . . . . . . . 30 [4.7 Specification of I-PDU Multiplexer](#page-29-4) . . . . . . . . . . . . . . . . . . . . . . 30 [4.8 Specification of LIN Driver](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.9 Specification of LIN Interface](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . 31 [4.10 Specification of LIN State Manager](#page-30-2) . . . . . . . . . . . . . . . . . . . . . 31 [4.11 Specification of a Diagnostic Communication Manager for SAE J1939](#page-31-0) . 32

**References**

<span id="page-4-0"></span>[1] Specification of Communication AUTOSAR\_CP\_SWS\_COM

AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-4-2"></span>[3] SAE J1939-81 Network Management

5 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

<span id="page-4-1"></span>[2] Specification of LIN Driver

<span id="page-5-0"></span>**1 Introduction**

lease R24-11.

License

<span id="page-5-1"></span>**1.1 Scope of This Document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology Statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML Schema**

(MIT, ERCIM, Keio, Beihang)."

This document provides an overview of the AUTOSAR standard Classic Platform Re-

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR has started a discussion with all the working groups to replace these terms. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of ex-

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

At the time of release, AUTOSAR ensures that dependencies are fulfilled.

in this work will at all times remain with copyright holders.

Packaging its deliverables into different "standards"

• allows AUTOSAR to scale with market needs.

• eases the access to AUTOSAR solutions for users and

Disclaimers

OR OTHER RIGHTS.

WARE OR DOCUMENT.

<span id="page-6-1"></span>**1.3.1 Introduction**

technical solutions.

<span id="page-6-2"></span>**1.3.2 Definition**

following kinds:

• textual explanations

• textual specifications

• test specifications

• source code

Schemata)

<span id="page-6-0"></span>**1.3 AUTOSAR Standards**

<span id="page-7-0"></span>**1.3.3 Overview of AUTOSAR's Standards**

AUTOSAR delivers the following standards:

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and au-

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-time

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains the generic artifacts that are common for AP and CP to ensure

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

8 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Standard Abbreviation

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-7-1"></span>**1.3.3.1 Adaptive Platform**

<span id="page-7-2"></span>**1.3.3.2 Classic Platform**

and safety constraints.

<span id="page-7-3"></span>**1.3.3.3 Foundation**

AUTOSAR platforms.

compatibility between

• Classic- and Adaptive Platform

<span id="page-7-4"></span>**1.3.4 Dependencies Between Standards**

• Non-AUTOSAR platforms to AUTOSAR platforms.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-1)

tonomous driving.

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR standards**

This release of the Classic Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

9 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

<span id="page-8-0"></span>**1.3.5 Dependencies to Other Standards**

and the Classic Platform.

respective specifications.

• defines protocols implemented by Classic Platform

features of the Classic Platform are derived

<span id="page-8-1"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

and/or revisions (e.g., R4.0.2, R4.1.1)

dates of the list of known issues until end of life cycle.

<span id="page-8-2"></span>**1.4.1 Release Life Cycle of a Major Release**

R24-11, which

**Classic Platform Adaptive Platform**

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

Backward compatible extensions

<span id="page-9-0"></span>**1.4.2 Life Cycle States of Specification Items and Requirements**

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

**VALID** This indicates that the related entity is a valid part of the document. This is

**DRAFT** This indicates that the related entity is newly introduced but still experimental.

**OBSOLETE** This indicates that the related entity is subject to be removed in one of

The life cycle state of a requirement is found in the attribute "Status". The states are

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

10 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

the default and also applies if no dedicated life cycle status is annotated for the

This information is published but is subject to change without backward compati-

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

the same as the specification item states.

<span id="page-9-1"></span>**1.4.3 Platform Release Number**

for the November 2020 release.

the following releases without further notice.

related entity.

bility guarantee.

**release number**

AUTOSAR CP R24-11

(LoKI)

**STOP**

<span id="page-10-0"></span>**1.4.4 Internal Release Number**

pose is to identify a release as

incompatibly.

**Versions**

(e.g., usage in BSW modules in Classic Platform).

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-10-1) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

<span id="page-10-1"></span>**1.4.5 Overview of AUTOSAR Releases and Corresponding AUTOSAR Schema**

Until the Releases CP R4.4.0 and AP R19-03, AUTOSAR released the platforms separately where a Foundation release went along with each platform release. Since compatibility between the platforms is essential to be able to have AP and CP ECUs within one vehicle project, an XML schema needs to be available that works with the different releases. The following table gives an overview about the different schema

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

Starting with release R19-11, all platforms are released as one AUTOSAR release and

11 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

Schema Version Platform release Internal release number

According to the release life cycle of AUTOSAR the release R24-11 is a minor release.

• Chapter [1](#page-5-0) introduces AUTOSAR's release strategy and its standardization ap-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-18-0) contains the overview of specifications comprising the AUTOSAR release R24-11. This chapter is structured according to the clusters of AUTOSAR

• Chapter [5](#page-35-0) contains the detailed revision history of all released specifications.

12 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Chapter [4](#page-27-0) contains remarks about known technical deficiencies.

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 AUTOSAR\_00051 R22-11 R4.8.0 AUTOSAR\_00052 R23-11 R4.9.0 **AUTOSAR\_00053 R24-11 R4.10.0**

<span id="page-11-0"></span>**1.5 Content of Chapters**

Classic Platform.

release R24-11.

proach.

This document is structured as follows:

<span id="page-12-0"></span>**2 Summary of Changes in Release R24-11**

The following concepts in [2.1.1.1-](#page-12-3) [2.1.1.4](#page-12-6) have been introduced.

<span id="page-12-4"></span>**2.1.1.2 Deterministic Communication with TSN**

and is widely used in the automotive industry.

communication protocols by means of:

the previous release R23-11.

<span id="page-12-2"></span>**2.1.1 Introduced Concepts**

<span id="page-12-3"></span>**2.1.1.1 Charging Interface**

AUTOSAR Classic Platform.

future.

<span id="page-12-5"></span>**2.1.1.3 I2CDriver**

<span id="page-12-6"></span>**2.1.1.4 DDS Protocols**

<span id="page-12-1"></span>**2.1 Concepts**

This chapter contains a summary of the changes that have been implemented since

This concept incorporates the ISO15118-2 electrical charging standard into the

The concept part "Completion of IEEE1722 specified tunneling process within the AUTOSAR communication stack for legacy communication (CAN and LIN)" focused on completely supporting handling of IEEE1722 streams of sub type "TSCF" and "NTSCF" on AUTOSAR classic platform. Thus, the classic platform communication stack is able to handle IEEE1722 encapsulated bus frames (e.g. CAN frames) transported as ACF messages via AVTP stream across the network (a.k.a. tunneling of legacy communication). Please note: AUTOSAR supports the transport of IEEE1722 encapsulated CAN and LIN frames as ACF messages. Other bus types (e.g. FlexRay) may be added in

I2C (Inter-Integrated Circuit) is a 2-wire serial data bus. It was developed by Philips Semiconductors (now NXP Semiconductors). I2C is a simply structured bus system

The goal of this concept part is to centralize and homogenize DDS Service-oriented

13 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

1. Identifying Service-oriented usages of DDS in Classic and Adaptive Platforms, such as Service Instance Discovery and Provided-Required Service Instance

2. Defining mappings of usages to DDS concepts (entities, types, topics, QoS poli-

3. Refactoring the DDS Network Binding or Adaptive Platform Communications Management Functional Cluster to rely upon and reference mappings where nec-

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• If specifications or models like the BSW UML model or the ECUC model are only indirectly affected because they just provide artifacts for other specifications, they

Classic Platform draft

Classic Platform draft

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of ISO15118

Software Component

General Specification of Basic Software Modules

Specification of TTCAN

Requirements on Module

Specification of CAN

Classic Platform Specification of FlexRay AUTOSAR Transport Layer Specification of FlexRay

Transport Layer

Specification of Module XCP

Specification of Firewall for

Specification of FlexRay ISO

5

14 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Layered Software Architecture

Charging

Template

Interface

XCP

Interface

Interface

Communication

<span id="page-13-0"></span>**2.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

are not listed here.

Charging Interface

Deterministic

Communication with TSN

essary

cies) and mechanisms (standard API calls)

4

Concept Name Specification Long Name Standard Concept Lifecycle

Requirements on Ethernet Support in AUTOSAR Requirements on

Vehicle-2-X Communication Specification of CAN Network Management Specification of CAN Transport Layer

Specification for CAN XL

Specification of Chinese Vehicle-2-X Network Specification of Ethernet

Specification of Ethernet

Specification of FlexRay Network Management Specification of IEEE1722 Transport Protocol Module Specification of LIN

Specification of Linklayer Sdu Routing Module Specification of MACsec Key Agreement

Specification of PDU Router Specification of Network Management for SAE J1939 Specification of a Transport Layer for SAE J1939 Specification of TCP/IP

Specification of Time Synchronization over CAN Specification of Time Synchronization over

Specification of Time Synchronization over

Geo Networking

Specification of Vehicle-2-X

**Specification of I2C Driver**

Classic Platform, Foundation

5

15 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

draft

Specification of Wireless Ethernet Driver Specification of ECU Configuration System Template Requirements on CAN Requirements on LIN **Requirements on I2C**

Driver

Driver

Interface

Interface

Stack

Ethernet

FlexRay

**Driver**

I2CDriver

draft

4

**Table 2.1: Impact of concepts**

Classic Platform, Adaptive Platform, Foundation

Concept Name Specification Long Name Standard Concept Lifecycle

Layered Software Architecture

DDS Protocols Specification of Data

The following concepts have been validated:

• Secured Time Synchronization

• DDS support on Classic Platform

<span id="page-15-0"></span>**2.1.3 Validated Concepts**

<span id="page-15-1"></span>**2.2 Specifications**

added with this release:

• none

J1939 (UID 1106, SWS)

<span id="page-15-3"></span>**2.2.2 Migrated Specifications**

<span id="page-15-2"></span>**2.2.1 New Specifications**

General Specification of Basic Software Modules

Distribution Service for Classic Platform

The following new specifications have been introduced via concepts:

In addition to the above listed new specifications, the following documents have been

• Specification of a Functional Safety Communication Protocol Handler for SAE

With this release, the following specifications have been moved from CP to AP, FO:

16 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Requirements on I2C Driver (UID 1100, RS)

• Specification of I2C Driver (UID 1101, SWS)

• Specification of MSFLibrary (UID 1085, SWS)

<span id="page-16-0"></span>**2.2.3 Obsolete Specifications**

<span id="page-16-1"></span>**2.2.4 Removed Specifications**

hence are not released anymore:

<span id="page-16-2"></span>**2.2.5 Reworked Specifications**

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release and

This release removes support for Offset Time Bases because AUTOSAR does no longer see relevant use cases. All traceable items that only related to Offset Time Bases are removed. From traceable items that related to both Synchronized and Offset Time Bases, the part related to Offset Time Bases is removed. Any explanatory text that related to Offset Time Bases is removed. This change affects the following

• Specification of Synchronized Time-Base Manager (UID 421, SWS)

• Specification of Time Synchronization over FlexRay (UID 675, SWS)

• Specification of Time Synchronization over Ethernet (UID 676, SWS)

For effects on the other AUTOSAR platforms, refer to their release overview docu-

The following specification parts have been moved to other documents in this release:

17 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• List of Basic Software Modules (UID 150, TR) to General Specification of Basic

• Specification of Time Synchronization over CAN (UID 674, SWS)

• Specification of EEPROM Driver (UID 21, SWS)

• Specification of Flash Driver (UID 25, SWS)

• List of Basic Software Modules (UID 150, TR)

documents of the AUTOSAR Classic Platform:

• System Template (UID 063, TPS)

<span id="page-16-3"></span>**2.2.6 Moved Specification Parts**

Software Modules (UID 578, SWS)

ments.

<span id="page-17-0"></span>**2.2.7 Renamed Specifications**

<span id="page-17-1"></span>**2.3 Release Documentation**

The following specifications have been renamed in this release:

• Specification of ISO15118 Charging (UID 1095, SWS)

There are no major changes in the Release Documentation.

18 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

<span id="page-18-0"></span>**3 Specification Overview**

• ReleaseDocumentation

• ApplicationInterfaces

• BSWGeneral

• Diagnostics

• GlobalTime

• Crypto

• General

• Libraries

• MCAL

• RTE

• SWArch

• Security

**ReleaseDocumentation**

AUTOSAR Classic Platform Specification Hashes

Explanation of Application Interface of AD/ADAS vehicle motion control

Explanation of Application Interfaces of the Body and Comfort Domain

**ApplicationInterfaces**

• SystemServices

• Safety

• Memory

• MethodologyAndTemplates

The assignment of the specifications to these clusters is shown below.

Classic Platform Release Overview AUTOSAR\_CP\_TR\_ReleaseOverview

Hashes

VMC

Comfort

Long Name File Name Life cycle changes

AUTOSAR\_CP\_TR\_Specification

AUTOSAR\_CP\_EXP\_AIADASAnd

AUTOSAR\_CP\_EXP\_AIBodyAnd

5

19 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• ModeManagement

• IO

• Communication

The published specifications are divided into the clusters:

4

AUTOSAR\_CP\_EXP\_AIOccupantAnd

AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_CP\_MOD\_AISpecification

AUTOSAR\_CP\_RS\_SWCModeling

AUTOSAR\_CP\_TR\_AIMeasurement

AUTOSAR\_CP\_EXP\_ApplicationLevel

AUTOSAR\_CP\_EXP\_CDDDesignAnd

AUTOSAR\_CP\_EXP\_ErrorDescription

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_Communication

AUTOSAR\_CP\_SWS\_PlatformTypes

AUTOSAR\_CP\_TR\_BSWUMLModel

AUTOSAR\_CP\_RS\_Chinese V2XCommunication

5

20 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR\_CP\_EXP\_AIChassis

Long Name File Name Life cycle changes

AUTOSAR\_CP\_EXP\_ AIHMIMultimediaAndTelematics

PedestrianSafety

Application Interfaces User Guide AUTOSAR\_CP\_EXP\_AIUserGuide

Application Interface Examples AUTOSAR\_CP\_MOD\_AISpecification

Application Design Patterns Catalogue AUTOSAR\_CP\_TR\_AIDesignPatterns

SW-C and System Modeling Guide AUTOSAR\_CP\_TR\_SWCModeling

Guide to BSW Distribution AUTOSAR\_CP\_EXP\_BSWDistribution

Basic Software UML Model AUTOSAR\_CP\_MOD\_BSWUMLModel

Specification of Standard Types AUTOSAR\_CP\_SWS\_StandardTypes

General Specification of Transformers AUTOSAR\_CP\_ASWS\_Transformer

Requirements on Charging Manager AUTOSAR\_CP\_RS\_ChargingManager

Requirements on Bus Mirroring AUTOSAR\_CP\_RS\_BusMirroring

Requirements on CAN AUTOSAR\_CP\_RS\_CAN Requirements on Communication AUTOSAR\_CP\_RS\_COM

Examples

Catalogue

Guide

Guide

ErrorHandling

StackTypes

ModelingGuide

General

IntegrationGuideline

CalibrationDiagnostics

Explanation of Application Interfaces of

Explanation of Application Interfaces of the HMI, Multimedia and Telematics

Explanation of Application Interfaces of Occupant and Pedestrian Safety

Explanation of Application Interfaces of the Powertrain Engine Domain

XML Specification of Application

Requirements on SW-C and System

Modeling and Naming Aspects for Documentation, Measurement, and

Explanation of Error Handling on

Complex Driver design and integration

Description of the AUTOSAR standard

Specification of Communication Stack

Modeling Guidelines of Basic Software

Requirements on Chinese Vehicle-2-X

Specification of Platform Types for

General Requirements on Basic

General Specification of Basic

the Chassis Domain

Systems Domain

Domain

Interfaces

Modeling

Calibration

**BSWGeneral**

guideline

errors

Types

Application Level

Software Modules

Software Modules

Classic Platform

EA UML Model

**Communication**

Communication

4

Long Name File Name Life cycle changes

Communication

Management

Manager

Layer

Transformer

V2XDriver

V2XManagement

V2XMessage

V2XNetwork

V2XSecurity

Service

AndTrace

Specification of Diagnostic over IP AUTOSAR\_CP\_SWS\_DiagnosticOver IP

AUTOSAR\_CP\_SWS\_ CANXLTransceiverDriver

AUTOSAR\_CP\_SWS\_COMBased

AUTOSAR\_CP\_SWS\_Cellular

AUTOSAR\_CP\_SWS\_Chinese

AUTOSAR\_CP\_SWS\_Chinese

AUTOSAR\_CP\_SWS\_Chinese

AUTOSAR\_CP\_SWS\_Chinese

AUTOSAR\_CP\_SWS\_DataDistribution

AUTOSAR\_CP\_SWS\_DiagnosticLog

5

21 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR\_CP\_RS\_ V2XCommunication

Requirements on FlexRay AUTOSAR\_CP\_RS\_FlexRay Requirements on Gateway AUTOSAR\_CP\_RS\_Gateway Requirements on I2C Driver AUTOSAR\_CP\_RS\_I2CDriver Requirements on I-PDU Multiplexer AUTOSAR\_CP\_RS\_IPDUMultiplexer

Requirements on LIN AUTOSAR\_CP\_RS\_LIN

Requirements on TTCAN AUTOSAR\_CP\_RS\_TTCAN Requirements on Transformer AUTOSAR\_CP\_RS\_Transformer

Requirements on Module XCP AUTOSAR\_CP\_RS\_XCP

Specification of Bus Mirroring AUTOSAR\_CP\_SWS\_BusMirroring Specification of CAN Driver AUTOSAR\_CP\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_CP\_SWS\_CANInterface

Specification of CAN State Manager AUTOSAR\_CP\_SWS\_CANState

Specification of CAN Transceiver Driver AUTOSAR\_CP\_SWS\_CANTransceiver Driver

Specification of CAN Transport Layer AUTOSAR\_CP\_SWS\_CANTransport

Specification for CAN XL Driver AUTOSAR\_CP\_SWS\_CANXLDriver

Specification of Communication AUTOSAR\_CP\_SWS\_COM

Requirements on SPI Handler/Driver AUTOSAR\_CP\_RS\_SPIHandlerDriver

AUTOSAR\_CP\_RS\_Ethernet

AUTOSAR\_CP\_RS\_SAEJ1939

AUTOSAR\_CP\_RS\_SecureOnboard

AUTOSAR\_CP\_SWS\_CANNetwork

Requirements on Ethernet Support in

Requirements on BSW Modules for

Requirements on Secure Onboard

Requirements on Vehicle-2-X

Specification of CAN Network

Specification of CAN XL Transceiver

Specification of Cellular Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Data Distribution Service for Classic Platform

Specification of Diagnostic Log and

Specification of COM Based

AUTOSAR

SAE J1939

Communication

Communication

Management

Driver

Driver

Transformer

Management

Message

Network

Security

Trace

initial release

initial release

4

AUTOSAR\_CP\_SWS\_E2ETransformer

AUTOSAR\_CP\_SWS\_EthernetState

AUTOSAR\_CP\_SWS\_Ethernet

AUTOSAR\_CP\_SWS\_FlexRay

AUTOSAR\_CP\_SWS\_FlexRay

AUTOSAR\_CP\_SWS\_FlexRayNetwork

AUTOSAR\_CP\_SWS\_FlexRayState

AUTOSAR\_CP\_SWS\_FlexRay

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_SWS\_MACsecKey

AUTOSAR\_CP\_SWS\_Network ManagementInterface

SAEJ1939FunctionalSafetyComm

5

22 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR\_CP\_SWS\_

AUTOSAR\_CP\_SWS\_ SAEJ1939NetworkManagement

AUTOSAR\_CP\_SWS\_ SAEJ1939RequestManager

AUTOSAR\_CP\_SWS\_ SAEJ1939TransportLayer

Long Name File Name Life cycle changes

Interface

Manager

TransceiverDriver

ARTransportLayer

ISOTransportLayer

Interface

Manager

Management

TransceiverDriver

AUTOSAR\_CP\_SWS\_ IEEE1722TransportLayer

ISO15118Charging

Manager

Agreement

Protocol

Driver

Specification of I2C Driver AUTOSAR\_CP\_SWS\_I2CDriver initial release

Driver

Specification of Ethernet Driver AUTOSAR\_CP\_SWS\_EthernetDriver Specification of Ethernet Interface AUTOSAR\_CP\_SWS\_Ethernet

Specification of Ethernet Switch Driver AUTOSAR\_CP\_SWS\_EthernetSwitch

Specification of FlexRay Driver AUTOSAR\_CP\_SWS\_FlexRayDriver

Specification of I-PDU Multiplexer AUTOSAR\_CP\_SWS\_IPDUMultiplexer

Specification of LIN Driver AUTOSAR\_CP\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_CP\_SWS\_LINInterface Specification of LIN State Manager AUTOSAR\_CP\_SWS\_LINState

Specification of LIN Transceiver Driver AUTOSAR\_CP\_SWS\_LINTransceiver

Specification of Large Data COM AUTOSAR\_CP\_SWS\_LargeDataCOM

Specification of PDU Router AUTOSAR\_CP\_SWS\_PDURouter

Specification of ISO15118 Charging AUTOSAR\_CP\_SWS\_

Specification of FlexRay Interface AUTOSAR\_CP\_SWS\_FlexRay

Specification of Module E2E

Specification of Ethernet State

Specification of Ethernet Transceiver

Specification of FlexRay AUTOSAR

Specification of FlexRay ISO Transport

Specification of FlexRay Network

Specification of FlexRay Transceiver

Specification of IEEE1722 Transport

Specification of Linklayer Sdu Routing

Specification of Network Management

Specification of a Functional Safety Communication Protocol Handler for

Specification of Network Management

Specification of a Request Manager for

Specification of a Transport Layer for

Specification of MACsec Key

Specification of FlexRay State

Transformer

Manager

Driver

Layer

Transport Layer

Management

Protocol Module

Manager

Driver

Module

Agreement

Interface

SAE J1939

SAE J1939

SAE J1939

for SAE J1939

4

AUTOSAR\_CP\_SWS\_SecureOnboard

AUTOSAR\_CP\_SWS\_UDPNetwork

AUTOSAR\_CP\_SWS\_V2XBasic

AUTOSAR\_CP\_SWS\_V2XData

AUTOSAR\_CP\_SWS\_V2XGeo

AUTOSAR\_CP\_SWS\_Wireless

AUTOSAR\_CP\_SWS\_Wireless EthernetTransceiverDriver

AUTOSAR\_CP\_SWS\_CryptoService

AUTOSAR\_CP\_SWS\_Diagnostic CommunicationManager

AUTOSAR\_CP\_SWS\_DiagnosticEvent

SAEJ1939DiagnosticCommunication

5

23 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR\_CP\_SWS\_ V2XManagement

Long Name File Name Life cycle changes

SOMEIPTransformer

AUTOSAR\_CP\_SWS\_ SOMEIPTransportProtocol

Specification of SOME/IP Transformer AUTOSAR\_CP\_SWS\_

Specification of SPI Handler/Driver AUTOSAR\_CP\_SWS\_SPIHandler

Specification of Service Discovery AUTOSAR\_CP\_SWS\_Service

Specification of TCP/IP Stack AUTOSAR\_CP\_SWS\_TcpIp

Specification of Socket Adaptor AUTOSAR\_CP\_SWS\_SocketAdaptor Specification of TTCAN Driver AUTOSAR\_CP\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_CP\_SWS\_TTCANInterface

Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

Specification of Module XCP AUTOSAR\_CP\_SWS\_XCP

Utilization of Crypto Services AUTOSAR\_CP\_EXP\_UtilizationOf

Requirements on Crypto Stack AUTOSAR\_CP\_RS\_CryptoStack Specification of Crypto Driver AUTOSAR\_CP\_SWS\_CryptoDriver Specification of Crypto Interface AUTOSAR\_CP\_SWS\_CryptoInterface

Specification of Key Manager AUTOSAR\_CP\_SWS\_KeyManager

Driver

Communication

Discovery

Management

Transport

Manager

Networking

EthernetDriver

CryptoServices

Manager

Manager

Manager

Architecture

Layered Software Architecture AUTOSAR\_CP\_EXP\_LayeredSoftware

Virtual Functional Bus AUTOSAR\_CP\_EXP\_VFB

AUTOSAR\_CP\_SWS\_

Specification on SOME/IP Transport

Specification of Secure Onboard

Specification of UDP Network

Specification of Vehicle-2-X Basic

Specification of Vehicle-2-X Data

Specification of Vehicle-2-X Geo

Specification of Wireless Ethernet

Specification of Wireless Ethernet

Specification of Crypto Service

Specification of Diagnostic Communication Manager

Specification of Diagnostic Event

Specification of a Diagnostic Communication Manager for SAE

Specification of Vehicle-2-X

Protocol

Communication

Management

Transport

Manager

Networking

Management

Transceiver Driver

Driver

**Crypto**

Manager

Manager

J1939

**General**

**Diagnostics**

4

AUTOSAR\_CP\_SWS\_Synchronized

AUTOSAR\_CP\_SWS\_TimeSyncOver

AUTOSAR\_CP\_SWS\_TimeSyncOver

AUTOSAR\_CP\_SWS\_TimeSyncOver

AUTOSAR\_CP\_RS\_IOHWAbstraction

AUTOSAR\_CP\_SWS\_IOHardware

AUTOSAR\_CP\_EXP\_Macro EncapsulationofInterpolationCalls

AUTOSAR\_CP\_SWS\_BSWMulticore

AUTOSAR\_CP\_SWS\_E2ELibrary

AUTOSAR\_CP\_SWS\_EFXLibrary

AUTOSAR\_CP\_SWS\_IFLLibrary

AUTOSAR\_CP\_SWS\_IFXLibrary

AUTOSAR\_CP\_SWS\_MFLLibrary

AUTOSAR\_CP\_SWS\_MFXLibrary

5

24 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of MSFLibrary AUTOSAR\_CP\_SWS\_MSFLibrary initial release

Long Name File Name Life cycle changes

TimeBaseManager

Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features obsolete

Manager

CAN

Ethernet

FlexRay

Abstraction

Library

Specification of Bulk NvData Manager AUTOSAR\_CP\_SWS\_BulkNvData

Requirements on ADC Driver AUTOSAR\_CP\_RS\_ADCDriver Requirements on DIO Driver AUTOSAR\_CP\_RS\_DIODriver Requirements on ICU Driver AUTOSAR\_CP\_RS\_ICUDriver

Requirements on OCU Driver AUTOSAR\_CP\_RS\_OCUDriver Requirements on PWM Driver AUTOSAR\_CP\_RS\_PWMDriver Requirements on Port Driver AUTOSAR\_CP\_RS\_PortDriver Specification of ADC Driver AUTOSAR\_CP\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_CP\_SWS\_DIODriver Specification of ICU Driver AUTOSAR\_CP\_SWS\_ICUDriver

Specification of OCU Driver AUTOSAR\_CP\_SWS\_OCUDriver Specification of PWM Driver AUTOSAR\_CP\_SWS\_PWMDriver Specification of Port Driver AUTOSAR\_CP\_SWS\_PortDriver

Requirements on Libraries AUTOSAR\_CP\_RS\_Libraries Specification of Bit Handling Routines AUTOSAR\_CP\_SWS\_BFXLibrary

Specification of CRC Routines AUTOSAR\_CP\_SWS\_CRCLibrary

**GlobalTime**

over CAN

over Ethernet

over FlexRay

Abstraction

Abstraction

**Libraries**

Calls

**IO**

Specification of Synchronized Time-Base Manager

Specification of Time Synchronization

Specification of Time Synchronization

Specification of Time Synchronization

Requirements on I/O Hardware

Specification of I/O Hardware

Macro Encapsulation of Interpolation

Specification of Basic Software

Specification of SW-C End-to-End Communication Protection Library

Specification of Floating Point Interpolation Routines

Specification of Fixed Point Interpolation Routines

Specification of Extended Fixed Point

Specification of Floating Point Math

Specification of Fixed Point Math

Multicore Library

Routines

Routines

Routines

4

AUTOSAR\_CP\_RS\_FirmwareOverThe

AUTOSAR\_CP\_RS\_Memory HWAbstractionLayer

EEPROMAbstraction

AbstractionInterface

AUTOSAR\_CP\_SWS\_Flash EEPROMEmulation

AUTOSAR\_CP\_SWS\_Memory

Specification of EEPROM Driver AUTOSAR\_CP\_SWS\_EEPROMDriver obsolete Specification of Flash Driver AUTOSAR\_CP\_SWS\_FlashDriver obsolete

Mapping

Cases

Template

Template

NVRAMManager

AUTOSAR\_CP\_MOD\_ ECUConfigurationParameters

DescriptionTemplate

AUTOSAR\_CP\_RS\_BSWModule

AUTOSAR\_CP\_RS\_DiagnosticExtract

AUTOSAR\_CP\_RS\_ECUResource

5

25 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Long Name File Name Life cycle changes

Requirements on Core Test AUTOSAR\_CP\_RS\_CoreTest Requirements on GPT Driver AUTOSAR\_CP\_RS\_GPTDriver Requirements on MCU Driver AUTOSAR\_CP\_RS\_MCUDriver General Requirements on SPAL AUTOSAR\_CP\_RS\_SPALGeneral Specification of Core Test AUTOSAR\_CP\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_CP\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_CP\_SWS\_MCUDriver

Explanation of Firmware Over-The-Air AUTOSAR\_CP\_EXP\_FirmwareOver

Requirements on Flash Driver AUTOSAR\_CP\_RS\_FlashDriver Requirements on Flash Test AUTOSAR\_CP\_RS\_FlashTest

Requirements on Memory Services AUTOSAR\_CP\_RS\_MemoryServices Requirements on RAM Test AUTOSAR\_CP\_RS\_RAMTest Specification of EEPROM Abstraction AUTOSAR\_CP\_SWS\_

Specification of Flash Test AUTOSAR\_CP\_SWS\_FlashTest

Specification of NVRAM Manager AUTOSAR\_CP\_SWS\_

Specification of RAM Test AUTOSAR\_CP\_SWS\_RAMTest

Modeling Show Cases Examples AUTOSAR\_CP\_EXP\_ModelingShow

Requirements on ECU Configuration AUTOSAR\_CP\_RS\_ECUConfiguration

Specification of Memory Access AUTOSAR\_CP\_SWS\_MemoryAccess Specification of Memory Driver AUTOSAR\_CP\_SWS\_MemoryDriver Specification of Memory Mapping AUTOSAR\_CP\_SWS\_Memory

NV Data Handling Guideline AUTOSAR\_CP\_EXP\_NVDataHandling Requirements on EEPROM Driver AUTOSAR\_CP\_RS\_EEPROMDriver

TheAir

Air

**MCAL**

**Memory**

Over-The-Air

Abstraction Layer

Emulation

Interface

Requirements on Firmware

Requirements on Memory Hardware

Specification of Flash EEPROM

**MethodologyAndTemplates**

Parameters (XML)

Template

Template

Specification of ECU Configuration

Requirements on Basic Software Module Description Template

Requirements on ECU Resource

Requirements on Diagnostic Extract

Specification of Memory Abstraction

4

Long Name File Name Life cycle changes

DescriptionTemplate

ExtractTemplate

ECUConfiguration

ComponentTemplate

AUTOSAR\_CP\_TPS\_Timing

Template

Extensions

Supplement

ManagementGuide

AUTOSAR\_CP\_SWS\_BSWMode

AUTOSAR\_CP\_RS\_RTE

AUTOSAR\_CP\_EXP\_ARTI

AUTOSAR\_CP\_SWS\_ARTI

AUTOSAR\_CP\_RS\_DebugTraceProfile

AUTOSAR\_CP\_EXP\_FunctionalSafety

5

26 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Management

Manager

Manager

Measures

Interface

Safety Use Case Example AUTOSAR\_CP\_EXP\_SafetyUseCase Requirements on Watchdog Driver AUTOSAR\_CP\_RS\_WatchdogDriver Specification of Watchdog Driver AUTOSAR\_CP\_SWS\_WatchdogDriver Specification of Watchdog Interface AUTOSAR\_CP\_SWS\_Watchdog

Cases

Requirements on System Template AUTOSAR\_CP\_RS\_SystemTemplate

Diagnostic Extract Template AUTOSAR\_CP\_TPS\_Diagnostic

Software Component Template AUTOSAR\_CP\_TPS\_Software

System Template AUTOSAR\_CP\_TPS\_SystemTemplate

Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology Modeling Show Cases Report AUTOSAR\_CP\_TR\_ModelingShow

Guide to Mode Management AUTOSAR\_CP\_EXP\_Mode

Requirements on Mode Management AUTOSAR\_CP\_RS\_Mode

Specification of ECU State Manager AUTOSAR\_CP\_SWS\_ECUState

Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

Specification of ECU Configuration AUTOSAR\_CP\_TPS\_

AUTOSAR\_CP\_RS\_Software ComponentTemplate

AUTOSAR\_CP\_TPS\_BSWModule

AUTOSAR\_CP\_TPS\_ECUResource

AUTOSAR\_CP\_TR\_FrancaIntegration

AUTOSAR\_CP\_TR\_GeneralBlueprints

Requirements on Software Component

Basic Software Module Description

Specification of ECU Resource

Specification of Timing Extensions for

Integration of Franca IDL Software Component Descriptions

Supplementary material of general

Specification of Basic Software Mode

Explanatory Document for usage of AUTOSAR RunTimeInterface

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Specification of AUTOSAR Run-Time

Overview of Functional Safety Measures in AUTOSAR

Requirements on Runtime

blueprints for AUTOSAR

**ModeManagement**

Manager

Environment

Components

Interface

**Safety**

**SWArch**

**RTE**

Template

Template

Template

Classic Platform

4

AUTOSAR\_CP\_SWS\_Firewall

AUTOSAR\_CP\_SWS\_Intrusion DetectionSystemManager

AUTOSAR\_CP\_EXP\_SwCluster DesignAndIntegrationGuideline

AUTOSAR\_CP\_RS\_FunctionInhibition

AUTOSAR\_CP\_RS\_HWTestManager

AUTOSAR\_CP\_RS\_SoftwareCluster

AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_SWS\_Function

AUTOSAR\_CP\_SWS\_HWTest

AUTOSAR\_CP\_TR\_HWTest ManagementIntegrationGuide

AUTOSAR\_CP\_SWS\_SoftwareCluster

**Table 3.1: Specification overview**

27 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Long Name File Name Life cycle changes

Manager

Manager

Connection

Tracer

Manager

Connection

InhibitionManager

Specification of Watchdog Manager AUTOSAR\_CP\_SWS\_Watchdog

Requirements on Operating System AUTOSAR\_CP\_RS\_OS

Requirements on Time Service AUTOSAR\_CP\_RS\_TimeService

Specification of Default Error Tracer AUTOSAR\_CP\_SWS\_DefaultError

Specification of Time Service AUTOSAR\_CP\_SWS\_TimeService

Specification of Operating System AUTOSAR\_CP\_SWS\_OS

**Security**

Platform

Platform

Manager

Manager

Manager

System Manager

**SystemServices**

Connection module

Specification of Firewall for Classic

Specification of Intrusion Detection

Explanation of Software Cluster Design And Integration Guideline for Classic

Requirements on Function Inhibition

Requirements on Hardware Test Manager on start up and shutdown

Requirements on Software Cluster

Specification of Communication

Specification of Function Inhibition

Specification of Hardware Test Manager on start up and shutdown

Specification of Software Cluster

Specification and Integration of Hardware Test Management at start up

Connection module

and shutdown

SWS [4.12](#page-31-1)

<span id="page-27-0"></span>**4 Remarks to Known Technical Deficiencies**

reference will bring you to the respective document:

1106 Specification of a Functional Safety Communication Protocol Handler

for SAE J1939

<span id="page-27-1"></span>**4.1 Guide to BSW Distribution**

dardized.

tents.

Document UID

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

 Guide to BSW Distribution EXP [4.1](#page-27-1) Specification of Bus Mirroring SWS [4.2](#page-28-0) Specification of CAN State Manager SWS [4.3](#page-29-0) Specification of Ethernet Interface SWS [4.4](#page-29-1) Specification of FlexRay AUTOSAR Transport Layer SWS [4.5](#page-29-2) Specification of FlexRay Network Management SWS [4.6](#page-29-3) Specification of I-PDU Multiplexer SWS [4.7](#page-29-4) Specification of LIN Driver SWS [4.8](#page-30-0) Specification of LIN Interface SWS [4.9](#page-30-1) Specification of LIN State Manager SWS [4.10](#page-30-2) Specification of a Diagnostic Communication Manager for SAE J1939 SWS [4.11](#page-31-0)

 Specification of Network Management for SAE J1939 SWS [4.13](#page-32-0) Specification of a Request Manager for SAE J1939 SWS [4.14](#page-32-1) Specification of a Transport Layer for SAE J1939 SWS [4.15](#page-32-2) Specification of Software Cluster Connection module SWS [4.16](#page-32-3) Specification of Watchdog Manager SWS [4.17](#page-32-4) Specification of NVRAM Manager SWS [4.18](#page-33-0) Specification of Memory Driver SWS [4.19](#page-33-1) Specification of Memory Access SWS [4.20](#page-34-0)

**Table 4.1: Overview of known technical deficiencies**

The support for Basic Software Allocation in AUTOSAR is currently limited to backward compatible changes (w.r.t. AUTOSAR 4.0.3). This currently results in the following

• BSW functional clusters and their AUTOSAR BSW Cluster Interface are not stan-

Since concept Memory Stack Rework is still draft, this also applies to the properties of

28 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

restrictions, which may not apply to future releases of AUTOSAR:

the Mem driver mentioned in Section 2.5.8 of the EXP document.

• Communication between master and satellites is not standardized.

AUTOSAR CP R24-11

Reference

<span id="page-28-0"></span>**4.2 Specification of Bus Mirroring**

receive control messages on the destination bus.

shall be routed directly to the destination bus.

frames.

will be mirrored.

Ethernet Switch Driver.

The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus

The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in Chapter 8 of the specification. The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface, and it does not

In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN XL to CAN FD, CAN FD to CAN, CAN to LIN, FlexRay to CAN or CAN FD, Ethernet to CAN, or Ethernet to FlexRay. The Bus Mirroring module does not fragment mirrored

The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception buffers are assigned (possibly as a FIFO)

Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The Timestamp reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported FrameID. The cycle contained in the reported FrameID is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be

A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the serialized PDUs

The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the AUTOSAR

29 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

transmitted in the expected cycle, it is then deferred to the next suitable cycle.

Mirroring module both as source and destination bus (see SWS\_Mirror\_00001).

<span id="page-29-0"></span>**4.3 Specification of CAN State Manager**

<span id="page-29-1"></span>**4.4 Specification of Ethernet Interface**

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

The Ethernet Interface is conceptually able to access one or more Ethernet Driver and one or more Ethernet Transceiver Driver. It is not possible to transmit data which exceeds the available buffer size of the used Ethernet controller. Longer data has to be transmitted using the Internet Protocol (IP) or Transmission Control Protocol (TCP).

AUTOSAR architecture defines protocol specific transport layer (CanTp, LinTp, Fr[Ar]Tp, etc.). The FlexRay AUTOSAR Transport Layer covers only FlexRay transport protocol specifics. The FlexRay AUTOSAR Transport Layer has an interface to a

• FlexRay NM can be applied to FlexRay communication systems that support bus sleep mode and that are implemented with appropriate wakeup mechanisms.

• One instance of FlexRay NM can be applied to only one instance of FlexRay

• One instance of FlexRay NM can be applied to only one FlexRay NM-Cluster in one FlexRay network. One FlexRay NM-Cluster can have only one instance of

• FlexRay NM can be applied to both FlexRay channels of the same FlexRay Bus

For transmission of multiplexed I-PDUs, minimum delay time observation cannot be taken into account. For more details, see [\[1\]](#page-4-0) and Chapter 7.2.4.1 of the specification.

For transmission of container PDUs with static layout, minimum delay time cannot be

30 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

ensured if two or more contained PDUs have each MDT configuration.

<span id="page-29-2"></span>**4.5 Specification of FlexRay AUTOSAR Transport Layer**

single underlying Linklayer SDU Router and a single upper PDU Router.

<span id="page-29-3"></span>**4.6 Specification of FlexRay Network Management**

Interface within the same ECU.

<span id="page-29-4"></span>**4.7 Specification of I-PDU Multiplexer**

FlexRay NM.

at the same time.

<span id="page-30-0"></span>**4.8 Specification of LIN Driver**

channels is equal to the number of LIN clusters.

In the context of Lin driver the following apply:

similar LIN channels.

Requirements on Basic Software Module.

i.e. calling the correct function.

<span id="page-30-2"></span>**4.10 Specification of LIN State Manager**

are no schedule tables for LIN slave node.

<span id="page-30-1"></span>**4.9 Specification of LIN Interface**

be fixed in next release(s).

than one cluster.

definitions with the same name are generated.

mentation.

Only one LIN channel of an ECU is allowed to connect to a particular LIN cluster. Unless there are unused (not connected) channels in the ECU, the number of LIN

• One LIN driver provides access to one LIN hardware unit type (simple UART or

• Each different LIN hardware units requires a separate LIN driver instance imple-

**–** It is up to the implementer to adapt the driver to the different instances of

**–** Several LIN driver instances implemented in one ECU, from same or different vendor, special naming convention rules apply as specified in General

**–** API names and published parameters must be modified such that no two

**–** The LIN Interface is responsible for handling several LIN driver instances,

If LinTpScheduleChangeDiag was set to TRUE, simultaneous Schedule Table Switch requests originated from LinTp and from Non-LinTp (BswM or CDD) must be avoided, to prevent premature termination of diagnostic connections. This issue will

There is at most one instance of the LinSM in each ECU. If the underlying LIN Driver [\[2\]](#page-4-1) supports multiple networks, the LinSM may be LIN master or LIN slave on more

All references to (switching of) schedule tables do only apply to LIN master node; there

31 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

dedicated LIN hardware) that may consist of several LIN channels.

<span id="page-31-0"></span>**4.11 Specification of a Diagnostic Communication Manager for**

The J1939 Diagnostic Communication Manager implements only the subset of Diagnostic Messages defined in SWS\_J1939Dcm\_00238. The DM13 does not support Suspend Signal and Suspend Duration. NACK is not provided for received DMx messages that are not supported or not configured. This restriction mainly affects handling

<span id="page-31-1"></span>**4.12 Specification of a Functional Safety Communication Protocol**

The SAE J1939 Functional Safety Communication Protocol is specified in accordance with SAE J1939-76, which is able to satisfy the functional safety standards IEC 61508- 2:2010 (up to SIL 3) and the industrial safety communication standard IEC 61784- 3:2016. It is up to the system designer to perform the analysis and determine if the SAE J1939 Functional Safety Communication Protocol, the E2E protection layers and their integration into the AUTOSAR architecture satisfy the functional safety goals. Some limitations are described in sections 4.3 Limitations and 4.4 SAE J1939 PG Constraints

Please note that due to the architecture of AUTOSAR, the SAE J1939 Functional Safety Communication Protocol can only detect a subset of the IEC 61784-3 Communication Errors listed in table A1 in appendix A.1 Qualitative Analysis of SAE J1939-76. The majority of the communication errors are detected by the E2E protection layers, and only these can be reported directly to the application alongside the data as over-

The following communication errors are detected directly by the SAE J1939 Functional

Unacceptable Delay is detected only for the SRVT, and is reported via runtime error J1939FSCP\_E\_TIMEOUT\_RX\_SRVT. The SCT has to be measured and supervised

Addressing may be reported via runtime errors J1939FSCP\_E\_UNKNOWN\_PGN, J1939FSCP\_E\_NO\_SDM\_RECEIVED, or J1939FSCP\_E\_NO\_SHM\_RECEIVED, or may result in silently dropping a message, depending on the actually observed prob-

An AUTOSAR ECU may also entirely ignore the SHM by configuring the SDM as ordi-

32 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

**SAE J1939**

**Handler for SAE J1939**

of SAE J1939-76 of the specification.

Safety Communication Protocol:

directly by the application.

nary communication message.

of DM07 and DM13.

layed errors.

lem.

<span id="page-32-0"></span>**4.13 Specification of Network Management for SAE J1939**

• Changing the NAME of a node using the Name Management protocol.

<span id="page-32-1"></span>**4.14 Specification of a Request Manager for SAE J1939**

<span id="page-32-2"></span>**4.15 Specification of a Transport Layer for SAE J1939**

ment PGs. It does not provide support for the Transfer PG.

needed for time triggered bus architectures.

VFB communication features are restricted.

moved in upcoming versions of this document:

<span id="page-32-4"></span>**4.17 Specification of Watchdog Manager**

• Detection of address violations by messages other than AddressClaimed.

The J1939 Request Manager only implements Request, Request2, and Acknowledge-

The AUTOSAR architecture contains several communication system specific transport layers (J1939Tp, CanTp, FrTp, etc.). All of these modules need to have identical APIs, with the exception of API functions for which the PduR has separate configuration

The J1939Tp module does not implement the TriggerTransmit API, because it is only

The specification currently supports a limited number of BSW modules. Furthermore, for the supported BSW modules, the functionality and APIs available for Application Software Clusters is only subset of the overall functionality. In addition, the available

The main limitations of Watchdog Manager design are as follows. They may be re-

33 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• {DRAFT} A Supervised Entity cannot span over multiple EcucPartitions.

<span id="page-32-3"></span>**4.16 Specification of Software Cluster Connection module**

SAE J1939-81], especially:

an address loss.

abilities.

The J1939 Network Management module does not support all features defined in [\[3,](#page-4-2)

• Changing the address of a node after reception of CommandedAddress or after

• {DRAFT} Handling of unconnected transition proxies for Logical Supervision based on Cross-Cluster External Graph by Watchdog Manager is un-

• As libraries cannot call BSWs, libraries cannot be supervised by Watchdog Man-

• The nesting of Deadline Supervision (i.e. start 1, start 2, end 2, end 1) is not

• The Alive Supervision function with more than one Checkpoint per Supervised Entity is not consistently specified within the document. For now, it is recommended to support only one Alive Supervision Checkpoint per Supervised En-

• IDs in the arrows in the figures in SWS\_WdgM\_91005 Global Supervision Status

Limitations are given mainly by the finite number of "Block Management Types" and their individual treatment of NV data. These limits can be reduced by an enhanced user defined management information, which can be stored as a structured part of the real NV data. In this case the user defined management information has to be

• Block based memory devices like NAND flash devices are out of scope of this

**–** The Mem driver does not provide any strategy for write accesses smaller than the physical segmentation, i.e. pages and sectors for flash memory

**–** The Mem driver does not provide mechanisms for providing data integrity

34 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• The following implementation limitations apply for the Mem driver:

since it does not use any internal buffers.

(e.g. checksums, redundant storage, etc.).

specified in this release.

Also, there're known inconsistencies between:

<span id="page-33-0"></span>**4.18 Specification of NVRAM Manager**

interpreted and handled by the application at least.

<span id="page-33-1"></span>**4.19 Specification of Memory Driver**

and SWS\_WdgM\_91006 Local Supervision Status, and

• IDs in the spec items which references SWS\_WdgM\_91005.

They will be fixed in the next release(s) together with other improvements.

ager.

tity.

General Limitations

specification.

Implementation Limitations

supported.

**–** The size of Mem driver service requests is limited to 32-Bits to avoid a re-

• The Mem driver does not provide any general APIs for performing background memory tests since the memory test capabilities are very hardware dependent. To implement memory tests, the Mem driver's hardware specific request service

• The MemAcc module is targeted for address based memory access. File based access is not considered. Block based memory devices like NAND flash devices which require an explicit bad block management are out of scope of this specifi-

• It's not possible to perform a memory-mapped access on a shared memory resource while at the same time, the AUTOSAR memory stack performs an access on a shared memory resource. This restriction applies to memory devices like flash or EEPROM where the memory must be put into a special programming mode in which a concurrent read access is not possible. This restriction applies to internal and external shared memory devices and also affects hardwarebased flash EEPROM emulations. In case a memory-mapped access is needed, MemAcc coordination must be implemented at the application level. The application must ensure that no concurrent access is performed on the shared memory.

35 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

source overhead for 32-Bit microcontroller.

<span id="page-34-0"></span>**4.20 Specification of Memory Access**

Memory Test Capabilities

API can be used.

General Limitations

cation.

Memory Mapped Access

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

<span id="page-35-0"></span>**5 Release History**

The following deliverables had major changes.

Explanation of Application Interface of AD/ADAS vehicle

Explanation of Application Interfaces of Occupant and

Explanation of Application Interfaces of the Body and

Explanation of Application Interfaces of the Powertrain

Explanation of Software Cluster Design And Integration

Explanatory Document for usage of AUTOSAR RunTime

Explanation of Application Interfaces of the HMI, Multimedia

Pedestrian Safety Systems Domain

motion control

Comfort Domain

Engine Domain

Interface

and Telematics Domain

Guideline for Classic Platform

Name Specification history entry Application Design Patterns Catalogue • Editorial changes Application Interfaces User Guide • No content changes

Basic Software Module Description Template • Added imposition times to constraints

Diagnostic Extract Template • Improved handling of variants

Explanation of Application Interfaces of the Chassis Domain • No content changes

Explanation of Firmware Over-The-Air • No content changes

General Requirements on Basic Software Modules • Removed Transient Faults

General Requirements on SPAL • No content changes General Specification of Basic Software Modules • Removal of Transient Faults

Guide to BSW Distribution • Removed partition restart

Classic Platform Release Overview • Release Life Cycle Status: R24-11 is in Evolution, R24-11

Complex Driver design and integration guideline • Clarifications regarding names of include files. Description of the AUTOSAR standard errors • Removed the description of Transient Faults.

Explanation of Error Handling on Application Level • Cleanup after removal of partition restart option

General Specification of Transformers • Changed transformers Init and DeInit from "reentrant" to

5

36 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

supersedes R23-11

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

([SRS\_BSW\_00334])

• Editorial changes

"non reentrant"

• Improved handling of security events

• minor corrections / clarifications / editorial changes

• Clarified meaning of machine readable module description

• Allowed callbacks with void return ([SRS\_BSW\_00359])

• ECUC\_Xfrm\_00014 Supported Config Variants: updated from VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRECOMPILE to VARIANT-PRECOMPILE

• Added Appendix "List of Basic Software Modules" • Minor corrections / clarifications / editorial changes

<span id="page-35-1"></span>**5.1 Release R24-11**

• Description of mode managers and mode users improved.

• Incorporated J1939Fscp transformer into comm stack

• Incorporated migration of BSWModuleList to BSWGeneral

• Improve documentation about error handling and usage

• Added changes in memory manipulation library: Copy,

• support for explicitly modeling dependencies between

• support to mark model elements as externally modelled (i.e. use definition from other standards, see TR\_

• support to mark ClientServerInterfaces as unmapped to

• Reflected the deprecation of E2E protection wrapper from

• Modified from draf to valid SRS\_Can\_02001, SRS\_

• Introduced Deterministic Communication with TSN :Obsolete requirements SRS\_Can\_01002, SRS\_ Can\_01003, SRS\_Can\_01111Added Requirements SRS\_Can\_02004, SRS\_Can\_02005, SRS\_Can\_02006,

• Incorporated Partitioning examples

• Cleanup remains of partition restart

• removed modeling of "Transient Faults"

datatypes (TR\_BSWMG\_00933)

any API (TR\_BSWMG\_00932)

BSWMG\_00930)

• No content changes

• Introduced Trace Groups

Can\_02002, SRS\_Can\_02003

• No content changes

SRS\_Can\_02007

AUTOSAR

Overview of Functional Safety Measures in AUTOSAR • Reflected the removal of partition restart from AUTOSAR

Requirements on CAN • Minor corrections / clarifications / editorial changes

5

37 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Added I2C in Comm Drivers

Set, Move, Compare • Remove E2EPW support • Added changes to error handling

4

• Editorial changes.

extensions

Name Specification history entry Guide to Mode Management • Partition restart removed.

Integration of Franca IDL Software Component Descriptions • Editorial changes Layered Software Architecture • Added L-SDU Router

Macro Encapsulation of Interpolation Calls • No content changes Methodology for Classic Platform • Editorial changes

Modeling Show Cases Report • No content changes

NV Data Handling Guideline • No content changes

Requirements on ADC Driver • No content changes Requirements on BSW Modules for SAE J1939 • Support for J1939-76

Requirements on Bus Mirroring • Added support for CAN FD

Modeling and Naming Aspects for Documentation,

Requirements on Basic Software Module Description

Measurement, and Calibration

Template

Modeling Guidelines of Basic Software EA UML Model • restructured chapters of the document

ChrgM\_00002, CP\_RS\_ChrgM\_00003

• EthSwt - Specification is lacking of SRS requirement to access Ethernet switch internal configuration

• EthSwt - The specification is lacking of a SRS requirement to support handling of low power mode for an Ethernet

• Deterministic Communication with TSN - Concept Part 8

• Add EgressSchedulerAlgorithm at Ethernet driver • Deterministic Communication with TSN Concept Part 2, Concept Part 3 - frame preemption is missing in the Eth

• Introduce independent VLAN learning

switch

Swt datamodel

• Editorial Changes

• Editorial changes

• Editorial changes

• No content changes

items

Requirements on Gateway • Clarification for Linklayer Sdu Routing Module related

5

38 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Removal of "transient faults"

4

Requirements on Charging Manager • Editorial changes to CP\_RS\_ChrgM\_00001, CP\_RS\_

Name Specification history entry

Requirements on Chinese Vehicle-2-X Communication • No content changes Requirements on Communication • Editorial changes Requirements on Core Test • No content changes Requirements on Crypto Stack • No content changes Requirements on DIO Driver • Editorial changes

Requirements on Diagnostic Extract Template • Cleaned up upstream traces

Requirements on Ethernet Support in AUTOSAR • DoIP - Trace links from AP to CP

Requirements on ECU Configuration • No content changes Requirements on ECU Resource Template • Editorial changes Requirements on EEPROM Driver • No content changes

Requirements on Firmware Over-The-Air • No content changes Requirements on Flash Driver • No content changes Requirements on Flash Test • No content changes Requirements on FlexRay • No content changes Requirements on Function Inhibition Manager • SRS\_Fim\_04700 extended

Requirements on GPT Driver • No content changes

Requirements on I-PDU Multiplexer • No content changes Requirements on I/O Hardware Abstraction • No content changes Requirements on I2C Driver • Initial release Requirements on ICU Driver • No content changes

Requirements on LIN • Support IEEE 1722 Tunneling

Requirements on Libraries • Addition of MSF library Requirements on MCU Driver • No content changes Requirements on Memory Hardware Abstraction Layer • No content changes Requirements on Memory Services • No content changes

Requirements on Hardware Test Manager on start up and

shutdown

Requirements on Debugging, Tracing and Profiling support

of AUTOSAR Components

PduR and make use of the data transmit and receive APIs

• Replaced several requirements by a general variant handling requirement. For details please refer to the

• Add further constraints to refine model semantics • minor corrections / clarifications / editorial changes

• CanXL\_SetControllerMode() change to Synchronous

• Update mandatory interfaces and imported types

• Changed handling of Arti in RTE generation

StateChangRequest and BswMIdsMBlockStateChange

ChangeDocumentation.

• No content changes

• Fix Service IDs

Request • Editorial Changes

ImmediateTransmit() as draft

• Datatype definition updated

4

Requirements on Module XCP • The AUTOSAR XCP module shall be located above the

of the PduR

Requirements on Mode Management • Use case based rework of EcuM requirements

Name Specification history entry

Requirements on OCU Driver • Editorial changes

Requirements on TTCAN • Editorial changes Requirements on Time Service • No content changes

Requirements on Watchdog Driver • No content changes SW-C and System Modeling Guide • No content changes Safety Use Case Example • No content changes

Specification and Integration of Hardware Test Management

at start up and shutdown

Requirements on Transformer • Editorial Changes - No content changes Requirements on Vehicle-2-X Communication • New requirement to support L-SDU router

Software Component Template • Improve calibration data description

Specification for CAN XL Driver • Introduce CanXL\_ReleaseRxBuffer() and CanXL\_

Specification of AUTOSAR Run-Time Interface • Added ARTI description for schedule tables and spinlocks

5

39 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Basic Software Mode Manager • Added new BswM Actions for BswMIdsMTransmission

Specification of ADC Driver • Not applicable requirements list updated

Specification of Basic Software Multicore Library • Service IDs cleaned up Specification of Bit Handling Routines • No content change Specification of Bulk NvData Manager • No content changes

Requirements on Operating System • Removed partition restart Requirements on PWM Driver • No content changes Requirements on Port Driver • No content changes Requirements on RAM Test • Editorial changes Requirements on Runtime Environment • Editorial changes Requirements on SPI Handler/Driver • No content changes Requirements on SW-C and System Modeling • No content changes Requirements on Secure Onboard Communication • No content changes Requirements on Software Cluster Connection module • No content changes Requirements on Software Component Template • No content changes. Requirements on System Template • Added Firewall requirement

• Added Change history of AUTOSAR traceable items

• Change the Header file name SWS\_Can\_00234, SWS\_

• Removed SWS\_Can\_CONSTR\_00508

• Changed available via header file • Enhanced chapter Security Events

• Added detection of header violations

communication (CAN and LIN)

• Minor corrections / clarifications / editorial changes

within the AUTOSAR communication stack for legacy

• Minor corrections / clarifications / editorial changes

• Harmonized names of possible erros at service interfaces

• List CRYPTO\_E\_KEY\_EMPTY as a return value of Csm\_

PNCrelatedComMandNM handling (part2)

• Update Custom service and function profile1.

• Update CryptoDriverObject for multicore/partitions

Can\_00235

• Editorial changes

• Editorial changes

• Fix Service IDs

• Minor bug fixes

• Editorial changes

RandomSeed() API.

support.

Standard

4

Specification of CAN Driver • Minor corrections / clarifications / editorial changes

Specification of CAN Interface • Replaced upper communication layers by LSduR

Specification of CAN Network Management • adapted interaction with lower layer to LSduR

Name Specification history entry

Specification of CAN State Manager • Editorial changes Specification of CAN Transceiver Driver • Editorial changes

Specification of CAN XL Transceiver Driver • Editorial changes

Specification of Cellular Vehicle-2-X Driver • No content changes Specification of Chinese Vehicle-2-X Management • No content changes

Specification of Chinese Vehicle-2-X Security • No content changes Specification of Communication • Security event handling

Specification of Communication Stack Types • No content changes

Specification of Core Test • Removed SWS\_CorTst\_01007

Specification of CAN Transport Layer • Changed lower layer to LSduR

Specification of COM Based Transformer • Changed Reentrancy of Init and DeInit.

Specification of Chinese Vehicle-2-X Message • Align information of scheduled functions

Specification of CRC Routines • Introduction of a new CRC-32 based on SAE J1939-76

Specification of Chinese Vehicle-2-X Network • Completion of IEEE1722 specified tunneling process

Specification of Communication Manager • Introduced validation findings of concept "ReworkOf

Specification of Crypto Driver • Add KeyWrap / KeyUnwrap to CryptoPrimitiveService.

5

40 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Bus Mirroring • Support for serialization to CAN FD

for AES KeyWrap and KeyUnwrap Csm\_JobKeyWrap()

• Add CRYPTO\_E\_KEY\_EMPTY error for Csm\_Random Seed() and CsmJobRandomSeed service interface • Add CRYPTO\_E\_CUSTOM\_ERROR error for reporting

• Added details on reception and transmission requirements

4

Specification of Crypto Interface • Add CRYPTO\_E\_KEY\_EMPTY as a return value for Cry

Specification of Crypto Service Manager • Add configuration, cryptographic primitives and schemes

If\_RandomSeed API • Minor changes

Csm\_JobKeyUnwrap()

custom processing failure

• Refinement of some specification item

• Clarification regarding remote participants • Validation of all specification items

• Improvement of various Requirements related to

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Configurability of the ControlDTCSetting action to specific

• Added error code DLT\_E\_NOT\_SUPPORTED to SWS\_

• Editorial changes

• Editorial Changes

event memories

• Editorial changes

Ea\_NA\_00999.

• update related documents

• Correct uptraces to SRS document • Correct some document syntax issues

Dlt\_91011 • Minor corrections • Editorial changes

Authentification Service 0x29

• Remove protocol type and related APIs

Name Specification history entry

Specification of DIO Driver • Editorial changes

Specification of Default Error Tracer • Transient faults removed.

Specification of Diagnostic Communication Manager • DCM Context Data for IdsM event

Specification of Diagnostic Event Manager • Support of FunctionalGroupIdentifier 0x33 (OBD)

Specification of Diagnostic over IP • New API: DoIP\_AllowNonTlsDoIPConnection

Specification of ECU Configuration • Minor changes Specification of ECU Resource Template • No content changes Specification of ECU State Manager • Correct broken references

Specification of Diagnostic Log and Trace • Added error code DLT\_E\_ERROR to SWS\_Dlt\_00736

Specification of EEPROM Abstraction • Remove the up-trace to SRS\_BSW\_00334 from SWS\_

41 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Ethernet Driver • Add EgressSchedulerAlgorithm at Ethernet driver 5

Specification of EEPROM Driver • Marked the document as obsolete

Specification of Data Distribution Service for Classic

Platform

• Independent VLAN learning support

• Added frame preemption support

TrcvGeneral to EthTrcvConfig

• Added multi-gigabit interface support

• Support for clause 45 MII register access

• Corrected typos in specific math formulas

• Updated SEv context data specification table

• Figures moved out of specification items • Adapted lower layer communication to LSduR

• Fixed include file for callback functions

• Change the container of EthTrcvEnablePLCA from Eth

• Removed unreachable branch in psuedo code of Efx Lp

• Editorial changes

Communication

• Added MMD support

• Multicore Support

• Editorial changes

FilterFac1

Fee\_00105

• Editorial updates

• Added SWS\_Mfl\_91006.

4

Specification of Ethernet State Manager • EthSM state diagram changes in regard to Silent

Specification of Ethernet Switch Driver • Added shared and independent VLAN learning modes

Specification of Ethernet Transceiver Driver • Support of multi-gigabite( 2.5Gbit/s, 5Gbit/s, 10Gbit/s)

Specification of Extended Fixed Point Routines • Changed Service ID of specific APIs to prevent conflict

Specification of Firewall for Classic Platform • Changed reception interface from TcpIp to LSduR

Specification of Flash EEPROM Emulation • Removed draft status of MemAcc\_Compare in SWS\_

Specification of FlexRay Interface • Replaced upper communications layers by LSduR

5

42 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Fixed Point Interpolation Routines • Fixed CheckDocumentSource errors

Specification of Flash Driver • Marked the document as obsolete

Specification of FlexRay AUTOSAR Transport Layer • Changed lower layer to LSduR

Specification of FlexRay ISO Transport Layer • Migration from word to Latex

Specification of FlexRay Network Management • Changed lower layer to LSduR

Specification of FlexRay Transceiver Driver • Clarification of multicore support.

Specification of Floating Point Math Routines • New function added SWS\_Mfl\_91007.

Specification of Fixed Point Math Routines • No content changes.

Specification of Flash Test • No content changes

Specification of FlexRay Driver • No content changes

Specification of FlexRay State Manager • Editorial changes

Specification of Floating Point Interpolation Routines • Added import type

Name Specification history entry Specification of Ethernet Interface • IEEE1722 streams support

• ECUC\_FiM\_00096 description of enumeration changed

• Remove multicore constraint SWS\_Gpt\_CONSTR\_00005. • Remove reference of SRS\_BSW\_00334 from list of Non

• Naming of BSW module component is defined into CP SWS BSWGeneral instead of CP TR BSWModuleList.

• ECUC\_FiM\_00039 changed/extended

available into header Gpt\_Externals.h.

applicable requirements (Appendix A).

communication layers by LSduR

• requirements updated with service interfaces

• Removed appendix A with no applicable requirements • changed lowercase to uppercase starting letters in bullet

• Introduction of new Reporting API for Security Events • Storage of Security Events remove draft status and add

• Use BswM transistion to start/stop transmission of QSEvs

• Introduce Severity of Security Events

• Revised diagrams in chapter 9 • replaced ChrgM with ISO15118Chrg

• Section 3.2 updated • Added missing references • Fixed the scale of figures

points

description

• Editorial changes.

5

43 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Editorial changes

• No content changes

4

Specification of GPT Driver • Gpt notification defined in SWS\_Gpt\_00292 shall be

Specification of IEEE1722 Transport Protocol Module • Update module for a fully integration with the

Specification of Intrusion Detection System Manager • Introduction of Context Data Version

Specification of Key Manager • Add security events.

• ECUC\_FiM\_00614 added • SWS\_Fim\_00109 added • SWS\_Fim\_00110 added • SWS\_Fim\_91001 added • SWS\_Fim\_91002 added • SWS\_Fim\_91003 added • SWS\_Fim\_91004 added • SWS\_Fim\_00101 changed

Name Specification history entry Specification of Function Inhibition Manager • ECUC\_FiM\_00613 added

Specification of Hardware Test Manager on start up and

Specification of I-PDU Multiplexer • No content changes Specification of I/O Hardware Abstraction • Editorial changes Specification of I2C Driver • Initial release Specification of ICU Driver • Editorial Changes

Specification of ISO15118 Charging • Added chapter 8

shutdown

4

Specification of LIN Driver • Clarification of configuration data structure for multicore

Specification of LIN Interface • Support IEEE 1722 Tunneling – Changed the upper layer

Specification of Linklayer Sdu Routing Module • LSduR is a mandatory upper layer for all communication

Specification of MCU Driver • Cleaned up unresolved references in traceability.

Specification of MSFLibrary • Initial release Specification of Memory Abstraction Interface • Editorial changes

Specification of Memory Access • Removed all draft markings

Specification of Memory Driver • Removed all draft markings

Specification of Module E2E Transformer • No content changes

Specification of Memory Mapping • Simplify MemMap header implementation

5

44 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

support

• Editorial Changes

• Editorial changes

direct linked modules.

• Editorial changes

• Editorial changes

(in the PDU path) from PduR / CDD to LSduR

interface modules and a mandatory lower layer for all

• 2 Jobs Reference to Csm Encrypt added (ECUC\_

• CP\_SWS\_Mka\_91019, CP\_SWS\_Mka\_91024, CP\_ SWS\_Mka\_91031, CP\_SWS\_Mka\_91032, CP\_SWS\_ Mka\_91033, CP\_SWS\_Mka\_91001, CP\_SWS\_ Mka\_91014, CP\_SWS\_Mka\_91008 revised • Description of callback notifications is changed

• Security event context data definition tables incorporated

• CONC 710 (Deterministic Communication with TSN -

• Moved MemAccUseMemFuncPtrTable, MemAccMem NamePrefix and MemAccMemInvocation to MemDrv

• Added MemUseFuncPtrTable, MemNamePrefix and Mem

• removed uptrace to SRS\_BSW\_00334

• Added support for Multicore Distribution

Mka\_00074, ECUC\_Mka\_00075)

• CP\_SWS\_Mka\_00303 removed

Concept Part 8) incorporated • Description of return values modified

• Added SynchronizationGroups

• Minor corrections and bugfixes

• Minor corrections and bugfixes

• Add requirements for function level tracing

• Add and rework examples

Invocation

• Removed SWS\_Mcu\_CONSTR\_00001

• Titles added to TraceItems

Name Specification history entry

Specification of LIN State Manager • Editorial Changes

Specification of LIN Transceiver Driver • Clarified multicore support Specification of Large Data COM • Cleaned up header references

Specification of MACsec Key Agreement • Configurable interface added

• Corresponding API mentioned for each Client-Server

• Clarification of CallTrustedFunction, added new column to

• Clarification for buffering in case of fan-in and multicast

• Removed uptrace from SWS\_Port\_NA\_00227 to SRS\_

• Configuration of VFB Tracing enhanced

• Clarified handling of UTF-8 and UTF-16

• Fix of Uptraces and Editioral Changes

• Minor corrections / clarifications/ editorial changes

• New section 'De-serialization of Parameters and Data

details please refer to the Change Documentation

• Configuration parameter with Max number of IP

• Change the Callback from SD to SoAd • Minor bugfixes and editorial changes

• Remove option to restart a OS-Application • Minor correction / clarification / editorial changes

4

Specification of Operating System • Clarification on PRO\_IGNORE, new PRO\_PREVENT\_

operation

ARRIVAL\_RATE

table 7.1

routings • Editorial changes

BSW\_00334

• NvM corrections

and ERROR(0x81)

• E2EPW Support removed

• Change Interfaces of Profile 22

Structures'

• Profile 76 added

addresses in ACL

Specification of RTE Software • Cleanup of header files for interaction with Basic Software

Specification of SOME/IP Transformer • Clarified handling of Message Types RESPONSE(0x80)

Specification of SPI Handler/Driver • SRS\_BSW\_00334 removed from SWS\_Spi\_NA\_00999

Specification of Secure Onboard Communication • Minor corrections / clarifications / editorial changes; For

5

45 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Service Discovery • Enable/Disable ACL at runtime

Specification of Module XCP • adapted interaction with lower layer to LSduR Specification of NVRAM Manager • NvMBlockEcucPartitionRef multiplicity changed to 1

Name Specification history entry

Specification of Network Management Interface • Editorial changes

Specification of OCU Driver • Editorial changes

Specification of PWM Driver • No content changes Specification of Platform Types for Classic Platform • No content changes. Specification of Port Driver • Editorial changes

Specification of RAM Test • Editorial changes

Specification of SW-C End-to-End Communication

Protection Library

Specification of Network Management for SAE J1939 • Changed lower layer to LSduR

Specification of PDU Router • Added support for Linklayer SDU Router

• Added SoAdSocketConnectionGroup.SoAdSocketTimeTo

• Corrected occurrence of TpTp in Up\_SoAdTpTx Confirmation and Up\_SoAdTpRxIndication

• Corrections and editorial changes of existing features

• Description update of TCP retransmissions handling

• SRS\_BSW\_00334 removed from SWS\_Tm\_NA\_00059

• Changed lower layer from CanIf to LSduR

• CRC calculation specification corrected

• Retry strategy for transmission added • Clarification for configuration of VLAN

• Changed lower layer from FrIf to LSduR

• Annotation of imposition times to constraints

• Clarification of ordering of TimingDescriptionEventChain

• Static link delay on CAN added

• Offset Time Bases removed

4

Specification of Socket Adaptor • Replaced Sd\_AclPolicyCheck() by Sd\_RequestRouting

Specification of Software Cluster Connection module • Remove NvM\_SetBlockLockStatus API support

Specification of TTCAN Interface • Replaced upper communication layers by LSduR

Specification of Time Service • Major rework of whole specification, added service

Specification of Time Synchronization over CAN • Offset Time Domains removed

Specification of Time Synchronization over Ethernet • Changed lower layer to LSduR

Specification of Time Synchronization over FlexRay • Offset Time Domains removed

Specification of Vehicle-2-X Data Manager • Definition of imported data types.

Specification of Timing Extensions for Classic Platform • Major rework of SL-LET

Specification of UDP Network Management • Editorial changes Specification of Vehicle-2-X Basic Transport • No content changes

GroupEnable.

• Clenaup EcuC spec item IDs

• Cloning of Time Bases enhanced

• DoIP - Trace links from AP to CP • Extension of Security Events for TcpIp

• Fix Service IDs

• Editorial changes • Fix Service IDs

interface

segments

5

46 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Several minor clarifications and corrections

• Error reporting scenarios update in TcpIp

• Interpretation update of SWS\_TcpIp\_00077 • Adaptations for LSduR as lower layer

Live.

Name Specification history entry

Specification of Standard Types • Editorial Changes

Specification of TTCAN Driver • Editorial changes

Specification of Synchronized Time-Base Manager • Offset Time Bases removed

Specification of TCP/IP Stack • Minor corrections and clarifications

4

Specification of Vehicle-2-X Geo Networking • Adaptation to new lower interface through L-SDU router Specification of Vehicle-2-X Management • Automatic alignment modifications of imported types and

Specification of Watchdog Driver • Added support for I2C External WDG Configuration

Specification of Watchdog Manager • Fixed uptraces to SRS ModeManagement

Specification of Wireless Ethernet Driver • Alignment of configuration to multicore partition

Specification of Wireless Ethernet Transceiver Driver • Alignment of configuration to multicore partition

Specification of a Request Manager for SAE J1939 • Clarified internal feedback of RQST(2) and ACKM

Virtual Functional Bus • References to the document "List of Basic Software

**Table 5.1: Overview of specification release histories**

47 of 47 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of a Transport Layer for SAE J1939 • Changed lower layer to LSduR Specification on SOME/IP Transport Protocol • Several minor bugfixes

System Template • Enhanced PduR Fanout chapters

Supplementary material of general blueprints for AUTOSAR • No content changes

Utilization of Crypto Services • Editorial changes

• Removal of useless data types

• Removal of mask in address filter

• Fixed "Possible Errors" of J1939Dcm\_Calibration

• Fixed included header for CDD user callouts

• Added imposition times to constraints • Introduced J1939ProtectedIPdu

• Reworked Ethernet Switch configuration: • Added Frame preemption support

(AUTOSAR\_CP\_SWS\_BSWGeneral)

• Reworked CouplingPortTrafficClassAssignment

Modules" (AUTOSAR\_CP\_TR\_BSWModuleList) changed to "General Specification of Basic Software Modules"

• Editorial changes mostly related to spacing, subtitles and

• Updated Sequence diagrams for Transmission of SOME/

• Support of L-SDU router

• Editorial corrections

Information

• Initial Release

IP segments • Editorial changes

phrasing

required interfaces

• Editorial changes

Name Specification history entry

Specification of Watchdog Interface • Editorial changes

Specification of a Diagnostic Communication Manager for

Specification of a Functional Safety Communication Protocol

SAE J1939

Handler for SAE J1939

Specification of Vehicle-2-X Facilities • Rework of VDP service API for CAM