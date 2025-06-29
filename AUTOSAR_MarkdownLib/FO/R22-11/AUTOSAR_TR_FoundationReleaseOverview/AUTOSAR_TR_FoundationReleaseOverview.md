Release Life Cycle Status: R22-11 is in Evolution, R22-11 supersedes R21-11

**Document Title** Foundation Release Overview

**Document Change History**

1 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Document Identification No** 781

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML schema](#page-5-4) . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview on AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Naming scheme for files and specification items](#page-7-4) . . . . . . . 8 [1.3.5 Dependencies between Standards](#page-8-0) . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Release life cycle of a major release](#page-8-2) . . . . . . . . . . . . . . 9 [1.4.2 Life cycle states of specification items and requirements](#page-9-0) . . . 10 [1.4.3 Platform release number](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [1.4.4 Internal release number](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR releases and corresponding](#page-10-1)

[1.5 Content of chapters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Release R22-11](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Introduced Concepts](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Impact of Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [2.1.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [2.1.2 Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.1.2.1 New Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [2.1.2.2 Renamed Specifications](#page-17-0) . . . . . . . . . . . . . . . . 18 [2.1.2.3 Migrated Specifications](#page-17-1) . . . . . . . . . . . . . . . . 18 [2.1.2.4 Obsolete Specifications](#page-17-2) . . . . . . . . . . . . . . . . 18 [2.1.2.5 Removed Specifications](#page-17-3) . . . . . . . . . . . . . . . . 18 [2.1.2.6 Reworked Specifications](#page-17-4) . . . . . . . . . . . . . . . . 18 [2.1.2.7 Moved Specification parts](#page-18-0) . . . . . . . . . . . . . . . 19 [2.1.3 Release Documentation](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [2.2 History information in AUTOSAR](#page-18-2) . . . . . . . . . . . . . . . . . . . . . 19

[2 Summary of changes](#page-12-0) 13

[3 Specification overview](#page-19-0) 20

[4 Remarks to known technical deficiencies](#page-22-0) 23

3 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[4.1 Time Synchronization Protocol Specification \(UID 897\), PRS](#page-22-1) . . . . . 23

[AUTOSAR schema versions](#page-10-1) . . . . . . . . . . . . . . . . . . 11

**Contents**

[5 Release history](#page-23-0) 24

4 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[5.1 Release R22-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate

5 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

R21-11.

License

<span id="page-5-1"></span>**1.1 Scope of this document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML schema**

(MIT, ERCIM, Keio, Beihang)."

Disclaimers

This document provides an overview of the AUTOSAR standard Foundation Release

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR has started a discussion with all the working groups to replace these terms. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of ex-

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

At the time of release, AUTOSAR ensures that dependencies are fulfilled.

in this work will at all times remain with copyright holders.

Packaging its deliverables into different "standards"

• allows AUTOSAR to scale with market needs.

• eases the access to AUTOSAR solutions for users and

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

<span id="page-7-0"></span>**1.3.3 Overview on AUTOSAR's Standards**

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and au-

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-time

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains the generic artifacts that are common for AP and CP to ensure

AUTOSAR is in the course of extending the naming scheme for files and specification items. The objective is to consistently include the AUTOSAR Standard to which the file or specification item belongs in the name. This addition also provides namespaces for the three AUTOSAR Standards and avoids conflicting names for specifications on the same topic in different AUTOSAR Standards. According to the new naming scheme, the abbreviation of the AUTOSAR Standard (AP, CP or FO) is added as first part of specification item IDs and as second part of file names. For details, please refer to [\[1\]](#page-4-0).

8 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR delivers the following standards:

Standard Abbreviation

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-7-1"></span>**1.3.3.1 Adaptive Platform**

<span id="page-7-2"></span>**1.3.3.2 Classic Platform**

and safety constraints.

<span id="page-7-3"></span>**1.3.3.3 Foundation**

AUTOSAR platforms.

compatibility between

• Classic- and Adaptive Platform

• Non-AUTOSAR platforms to AUTOSAR platforms

<span id="page-7-4"></span>**1.3.4 Naming scheme for files and specification items**

tonomous driving.

From R22-11 onwards, specification items in newly introduced specifications follow the

From R23-11 onwards, the names of all files that are part of the release will follow the

The IDs of existing specification items are not changed to avoid issues and migrations

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

**Classic Platform Adaptive Platform**

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR Standards**

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

9 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

new naming scheme. In R22-11, file names are not yet changed.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-1)

for AUTOSAR Partners that use these IDs internally.

<span id="page-8-1"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

and/or revisions (e.g., R4.0.2, R4.1.1)

dates of the list of known issues until end of life cycle.

<span id="page-8-2"></span>**1.4.1 Release life cycle of a major release**

<span id="page-8-0"></span>**1.3.5 Dependencies between Standards**

new naming scheme.

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

Backward compatible extensions

<span id="page-9-0"></span>**1.4.2 Life cycle states of specification items and requirements**

of the following releases without further notice.

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

10 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

compatibility guarantee.

same as the specification item states.

<span id="page-9-1"></span>**1.4.3 Platform release number**

for the November 2020 release.

**release number**

AUTOSAR FO R22-11

(LoKI)

**STOP**

<span id="page-10-0"></span>**1.4.4 Internal release number**

pose is to identify a release as

incompatibly.

**versions**

(e.g., usage in BSW modules in Classic Platform).

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-10-1) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

<span id="page-10-1"></span>**1.4.5 Overview of AUTOSAR releases and corresponding AUTOSAR schema**

Until the Releases CP R4.4.0 and AP R19-03, AUTOSAR released the platforms separately where a Foundation release went along with each platform release. Since compatibility between the platforms is essential to be able to have AP and CP ECUs within one vehicle project, an XML schema needs to be available that works with the different releases. The following table gives an overview about the different schema

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

Starting with release R19-11, all platforms are released as one AUTOSAR release and

11 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

Schema Version Platform release Internal release number

According to the release life cycle of AUTOSAR the release R22-11 is a minor release.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-19-0) contains the overview of specifications comprising the AUTOSAR Foundation Release R21-11. This chapter is structured according to the clus-

• Chapter [5](#page-23-0) contains the detailed revision history of all released specifications.

12 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

ters being in use in AUTOSAR Foundation Release R21-11.

• Chapter [4](#page-22-0) contains remarks about known technical deficiencies.

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 **AUTOSAR\_00051 R22-11 R4.8.0**

<span id="page-11-0"></span>**1.5 Content of chapters**

dardization approach.

Foundation.

This document is structured as follows:

<span id="page-12-0"></span>**2 Summary of changes**

previous release R21-11.

<span id="page-12-1"></span>**2.1 Release R22-11**

<span id="page-12-2"></span>**2.1.1 Concepts**

**2.1.1.1.2 CAN XL**

**2.1.1.1.3 MACsec**

tocols:

Protocol MKA.

<span id="page-12-3"></span>**2.1.1.1 Introduced Concepts**

This chapter contains a summary of changes which have been implemented since the

The purpose of the Foundation standard is to enforce interoperability between the AUTOSAR platforms and therefore contains common requirements and technical spec-

The concept elaborates a unified approach for timing analysis, design, validation and verification, including the definition of suitable tracing methods, which can be applied to the Classic and Adaptive platform. This covers to build up a timing reference platform

The CAN XL concept adds the improved capabilities of the next generation of CAN to AUTOSAR, e.g., a data rate up to 20MBit/s, increased frame size of up to 2048 Bytes, the introduction of a virtual separation with a Virtual CAN ID (VCID) similar to a VLAN

Media Access Controller Security (MACsec) and MACsec Key Agreement (MKA) pro-

The concept defines and includes in AUTOSAR the Modules needed for using and configuring the security protocol in Layer 2 MACsec and its related Key Agreement

13 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

and the possibility to transmit Ethernet frames over a physical CAN network.

ifications (e.g. protocols) shared between the AUTOSAR platforms.

The following concepts in [2.1.1.1.1](#page-12-4) - [2.1.1.1.8](#page-13-0) have been introduced.

<span id="page-12-4"></span>**2.1.1.1.1 Unified AUTOSAR Timing and Tracing Approach**

and to extend the timing description to different abstraction levels.

With the current release, this goal has been pursued once more.

Focuses on the authentication method, secret keys agreement protocol (MKA), as well as the methods, rules, and configuration related to the protected communication (extra Header (SecTAG), extra Check Value (ICV), cryptography sets (Cypher Suites), bypass

The protocol specification "Remote Access Layer" has been introduced to Foundation to allow the separation of a V2x stack from the access layer, so that a radio network

The concept introduces a firewall to inspect and filter Ethernet traffic based on predefined firewall rules. The firewall supports stateless packet inspection, stateful packet inspection and deep packet inspection as well as rate-based filtering of network packets. Furthermore, the firewall supports also the Intrusion Detection System by raising

SOVD (Service-oriented Vehicle Diagnostics) allows the usage of the "ASAM SOVD" standard in the context of AUTOSAR Adaptive. This covers the use cases for HCP diagnostics as well as the UDS adapter to access ECUs using AUTOSAR Classic.

The target of this Concept is to introduce a subset of capabilities of the OMG Data Distribution Services protocol (DDS) into the CP Platform. The protocol has been introduced as Bsw module located into the Communication Layer as Upper and Lower layer PduR module. Main features are full QoS handling with Sender/Receiver application interface with a full static configuration (e.g., no Dynamic Discovery is yet

The concept SOME/IP Harmonization will clean-up the SOME/IP specification for all AUTOSAR Platforms (FO, CP, AP), by removing duplicate content and aligning contradicting specifications related documents. The current concept

14 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

layer and the V2x stack can be located in different ECUs.

**2.1.1.1.6 Service Oriented Vehicle Diagnostics**

rules (VLAN-ID, EthTyp)).

**2.1.1.1.5 Firewall**

Security Events to the IdsM.

**2.1.1.1.7 DDS Support on CP**

<span id="page-13-0"></span>**2.1.1.1.8 SOME/IP Harmonization**

supported).

**2.1.1.1.4 V2X in AUTOSAR**

part is harmonizing the documents PRS\_SOMEIPServiceDiscoveryProtocol and

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Foundation

Classic Platform

Foundation draft

valid

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Manifest Adaptive Platform

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development

Main Requirements

System Template Requirements on CAN Specification of CAN Driver Specification of CAN

**Specification for CANXL driver functionality to provide additional required interfaces Specification for CANXL transceiver driver functionality to provide additional required interfaces**

Specification of Ethernet

Specification of ECU Configuration System Template Requirements on Bus

Specification of Bus

Requirements on Ethernet Support in AUTOSAR

5

15 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

SWS\_CommunicationManagement.

<span id="page-14-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Unified AUTOSAR Timing and Tracing Approach

CAN XL

actually impacted specifications.

Process

Glossary

Interface

Interface

Mirroring

Mirroring

draft

valid

draft

4

Concept Name Specification Long Name Standard Concept Lifecycle

**Requirements on MACsec** Foundation

Adaptive Platform

Classic Platform

Foundation

Classic Platform

Adaptive Platform

5

16 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Specification of CAN Transceiver Driver Specification of TCP/IP

Specification of Cellular Vehicle-2-X Driver Specification of Ethernet

Specification of Wireless Ethernet Driver List of Basic Software

Specification of Manifest Explanation of ara::com API

**Specification of MACsec Key Agreement**

Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Stack

Driver

Modules

MACsec

V2X in AUTOSAR

Layered Software Architecture

Specification of Communication Management

System Template

Switch Driver

Layered Software Architecture

List of Basic Software

**Vehicle-2-X Remote Access Layer Protocol**

**Specification**

Requirements on

Vehicle-2-X Communication **Specification on V2X Data**

Specification of Vehicle-2-X

Software Component

List of Basic Software

Layered Software Architecture

Main Requirements

**Requirements on Firewall**

Explanation of Adaptive Platform Design

Interface

Modules

**Manager**

Facilities

Template

Modules

Glossary

Firewall Foundation

draft

draft

draft

4

Foundation

Foundation

Classic Platform

Adaptive Platform

**Table 2.1: Impact of Concepts**

17 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Adaptive Platform

Concept Name Specification Long Name Standard Concept Lifecycle

Explanation of Adaptive Platform Software Architecture

**Explanation of Service Oriented Vehicle Diagnostics**

Specification of Manifest Requirements on Manifest

Specification of Diagnostics

**Requirements on Data Distribution Service**

**Specification of Data Distribution Service in Classic Platform**

Specification of Socket

List of Basic Software

SOME/IP Service Discovery Protocol Specification

Layered Software Architecture

Specification of PDU Router Specification of RTE

Diagnostic Extract Template Classic Platform

Specification

Software

Adaptor

Modules

SOME/IP Harmonization Foundation

<span id="page-16-0"></span>**2.1.1.3 Validated Concepts**

• none

<span id="page-16-1"></span>**2.1.2 Specifications**

<span id="page-16-2"></span>**2.1.2.1 New Specifications**

The following concepts have been validated:

Specification of Communication Management

• Explanation of Security Overview (UID 1077, EXP)

Service Oriented Vehicle

DDS Support on CP

Diagnostics

**Specification of Firewall in Adaptive Platform** Specification of Manifest Requirements on Diagnostics

• Explanation of Adaptive and Classic Platform Software Architectural Decisions

• Protocol specification to exchange data between V2x-stack and Remote Antenna

With this release, the following specification has been moved from Adaptive Platform

With this release, the following specification has been moved from Classic Platform to

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release:

18 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The following documents have been changed significantly in R22-11

(UID 1078, EXP)

(UID 1033, PRS)

<span id="page-17-0"></span>**2.1.2.2 Renamed Specifications**

<span id="page-17-1"></span>**2.1.2.3 Migrated Specifications**

<span id="page-17-2"></span>**2.1.2.4 Obsolete Specifications**

<span id="page-17-3"></span>**2.1.2.5 Removed Specifications**

<span id="page-17-4"></span>**2.1.2.6 Reworked Specifications**

to the Foundation standard:

the Foundation standard:

• none

• none

• none

• none

• none

• Requirements on Firewall (UID 1062, RS)

• Requirements on MACsec (UID 1065, RS)

• Explanation of Safety Overview (UID 895, EXP)

• Requirements on Data Distribution Service (UID 1068, RS)

<span id="page-18-0"></span>**2.1.2.7 Moved Specification parts**

<span id="page-18-1"></span>**2.1.3 Release Documentation**

• none

11.

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

The following specification parts have been moved to other documents in R22-11

There are no major changes in the Release Documentation.

The following diagram shows the location of documentation of changes.

*Release only:*

*Release only:*

*Release and revision:*

Changes / impact on document by concepts

Changes by concepts (lists also affected documents)

*Chapter "Specification Overview":* list of released specifications

*Chapter "Release History":* subset of external histories of documents

Put a standard entry: "minor corrections/clarifications/editorial changes"

*Chapter "Summary of changes":* Maintenance work, changes in document structure

*Chapter "Remarks to known technical deficiencies":* global technical deficiencies and

*Guidance for document owner:* State major changes with high impact or

deficiencies from documents

Changes on CR granularity

**Figure 2.1: History information in AUTOSAR**

19 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The Change Documentation is also available for Adaptive Platform since release R20-

<span id="page-18-2"></span>**2.2 History information in AUTOSAR**

**Release Overview**

**Document external history**

**Number of entries**

**Change Documentation**

<span id="page-19-0"></span>**3 Specification overview**

• Release Documentation

• Diagnostics

• Health Monitoring

• System Services

AUTOSAR Foundation Specification

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Explanation of Adaptive and Classic Platform Software Architectural

**Communication Management** Requirements on AUTOSAR Network

• General

• Protocols

• Safety

• Security

**Release Documentation**

Hashes

Management

Components

**Diagnostics**

**General**

Decisions

• Communication Management

• Methodology and Templates

The published specifications are divided into the clusters

The assignment of the specifications to these clusters is shown below.

Overview

Foundation Release Overview AUTOSAR\_TR\_FoundationRelease

Requirements on E2E AUTOSAR\_RS\_E2E

Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

Requirements on Diagnostics AUTOSAR\_RS\_Diagnostics

Explanation of Diagram Source AUTOSAR\_EXP\_DiagramSource Explanation of Safety Overview AUTOSAR\_EXP\_SafetyOverview

Predefined Names in AUTOSAR AUTOSAR\_TR\_PredefinedNames

Glossary AUTOSAR\_TR\_Glossary Main Requirements AUTOSAR\_RS\_Main

Long Name File Name Life cycle changes

AUTOSAR\_RS\_

Requirements on MACsec AUTOSAR\_RS\_MACsec Initial release

AUTOSAR\_EXP\_ SWArchitecturalDecisions

Explanation of Security Overview AUTOSAR\_EXP\_SecurityOverview Initial release

AUTOSAR\_TR\_Foundation SpecificationHashes

FoundationDebugTraceProfile

AUTOSAR\_RS\_NetworkManagement

5

20 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Initial release

4

Long Name File Name Life cycle changes

AUTOSAR\_EXP\_ SystemHealthMonitoring

ARXMLSerializationRules

FeatureModelExchangeFormat

FeatureModelExchangeFormat

AUTOSAR\_MOD\_MiscSupport

XMLSchemaProductionRules

GenericStructureTemplate

AUTOSAR\_RS\_Methodology

tosarToolsSupplement

AUTOSAR\_RS\_ SecurityExtractTemplate

AUTOSAR\_RS\_ StandardizationTemplate

SecurityExtractTemplate

StandardizationTemplate

AUTOSAR\_TR\_ XMLSchemaSupplement

LogAndTraceProtocol

AUTOSAR\_PRS\_ V2XRemoteAccessLayer

AbstractPlatformSpecification

AUTOSAR\_MOD\_GeneralDefinitions

5

21 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Initial release

AUTOSAR\_MOD\_GeneralBlueprints

AUTOSAR\_TR\_InteroperabilityOfAu-

AUTOSAR\_TPS\_

AUTOSAR\_RS\_

AUTOSAR\_TPS\_

AUTOSAR\_TR\_ AutosarModelConstraints

Project Objectives AUTOSAR\_RS\_ProjectObjectives

Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring Specification of Health Monitoring AUTOSAR\_ASWS\_HealthMonitoring

ARXML Serialization Rules AUTOSAR\_TPS\_

Generic Structure Template AUTOSAR\_TPS\_

Log And Trace Extract Template AUTOSAR\_TPS\_LogAndTraceExtract Meta Model AUTOSAR\_MMOD\_MetaModel Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

E2E Protocol Specification AUTOSAR\_PRS\_E2EProtocol

Security Extract Template AUTOSAR\_TPS\_

Specification of Abstract Platform AUTOSAR\_TPS\_

Standardization Template AUTOSAR\_TPS\_

Log and Trace Protocol Specification AUTOSAR\_PRS\_

**Health Monitoring**

Monitoring

Format

Files

Rules

M1 models

M1 models

Supplement

Template

Template

Explanation of System Health

**Methodology and Templates**

AUTOSAR Feature Model Exchange

AUTOSAR Feature Model Exchange

AUTOSAR Miscellaneous Support

AUTOSAR XML Schema Production

Collection of blueprints for AUTOSAR

Collection of constraints on AUTOSAR

Interoperability of Autosar Tools

Requirements on Methodology for Classic and Adaptive Platform

Requirements on Security Extract

Requirements on Standardization

Standardized M1 Models used for the

Definition of AUTOSAR

Protocol Specification

**Protocols**

Supplementary material of the AUTOSAR XML Schema

Vehicle-2-X Remote Access Layer

Format Requirements

Initial release

4

SOMEIPServiceDiscoveryProtocol

SOMEIPServiceDiscoveryProtocol

AUTOSAR\_PRS\_SecOcProtocol

NetworkManagementProtocol

AUTOSAR\_PRS\_TimeSyncProtocol

AUTOSAR\_TR\_ListOfKnownIssuesSe-

AUTOSAR\_RS\_TimeSync

Long Name File Name Life cycle changes

AUTOSAR\_RS\_ DataDistributionService

AUTOSAR\_RS\_

AUTOSAR\_PRS\_

AUTOSAR\_PRS\_ IntrusionDetectionSystem

AUTOSAR\_PRS\_

AUTOSAR\_RS\_Safety

cureHardwareExtensions

SecureHardwareExtensions

AUTOSAR\_TR\_TimingAnalysis

**Table 3.1: Specification Overview**

22 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Requirements on Firewall AUTOSAR\_RS\_Firewall Initial release

AUTOSAR\_RS\_ IntrusionDetectionSystem

AUTOSAR\_TR\_

Requirements on IPsec Protocol AUTOSAR\_RS\_IPsecProtocol Requirements on SOME/IP Protocol AUTOSAR\_RS\_SOMEIPProtocol

SOME/IP Protocol Specification AUTOSAR\_PRS\_SOMEIPProtocol

Requirements on Data Distribution

Requirements on SOME/IP Service

SOME/IP Service Discovery Protocol

Specification of Intrusion Detection

Specification of Secure Onboard Communication Protocol

Time Synchronization Protocol

List of known Issues of Secure Hardware Extensions

Requirements on Intrusion Detection

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

Specification of Secure Hardware

Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR

Specification of the AUTOSAR Network

Service

Discovery Protocol

Specification

Specification

Classic Platform

**Safety**

**Security**

System

Extensions

**System Services**

System Protocol

Management Protocol

Requirements on Time Synchronization

<span id="page-22-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

transmission of Sync messages.

ered by this specification.

tents.

Document UID

802.1AS].

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

<span id="page-22-1"></span>**4.1 Time Synchronization Protocol Specification (UID 897), PRS**

• No support of Announce and Signaling messages, like specified in [1, IEEE

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• The Rate Correction will be performed by the Time synchronization protocol, which does not require the Pdelay mechanism. For some applications, e.g. for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by Time synchronization protocol itself, which is optional and not consid-

• Because of (4), the Time synchronization protocol will not maintain the Ethernet

• While IEEE 802.1AS states, that IEEE 802.1 AS message shall not have a VLAN tag nor a priority tag, the Time synchronization protocol would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved multicast addresses using the range of 01:80:C2:00:00:00 .. 0F

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

23 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

897 Time Synchronization Protocol Specification PRS [4.1](#page-22-1)

• No support of BMCA protocol, like specified in [1, IEEE 802.1 AS]

HW clock but may use it as a source for the Virtual Local Time.

• No support of securing the messages of Pdelay protocol.

AUTOSAR FO R22-11

Reference

• clarified when to produce xsd:groups

and SWS items for non method profiles. • Protocol specific flowcharts and SWS items for method (P04m and P07m) and non method profiles replaced by generalized flowcharts and items • Use consistent function names (e.g. E2EXf\_ handling\_PXXm\_server, E2EXf\_handling\_PXXm\_

• minor corrections / clarifications / editorial changes

• Corrections of Min/MaxDataLength in P04m, P07m

• Corrections of errors in state machine specification • Counter handling for client/server communication

<span id="page-23-0"></span>**5 Release history**

<span id="page-23-1"></span>**5.1 Release R22-11**

The following deliverables had major changes.

Explanation of Adaptive and Classic Platform Software

Architectural Decisions

Name Specification history entry ARXML Serialization Rules • Minor clarifications AUTOSAR Feature Model Exchange Format • No content changes AUTOSAR Feature Model Exchange Format Requirements • No content changes

AUTOSAR XML Schema Production Rules • clarified usage of the term "properties"

E2E Protocol Specification • New chapter 6.3 added with generalized flowcharts

Explanation of Safety Overview • Changed AUTOSAR Standard to Foundation

Foundation Release Overview • Release Life Cycle Status: R22-11 is in Evolution,

Glossary • Added terms for Can XL, Integrity Check Value,

Log And Trace Extract Template • Added modeling support for PrivacyFlags

5

24 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Explanation of Security Overview • Initial release Explanation of System Health Monitoring • No content changes

Generic Structure Template • Rework ReferenceBase

List of known Issues of Secure Hardware Extensions • No content changes

client)

and P08m

updated

• Initial release

• Glossary updated • Update chapter 3.2.5.1

• rephrase safety goal to safety needs

R22-11 supersedes R21-11

• Improve Upstream Mapping Tags • Variant Dependency of Instance Ref

• Improved definitions of Foundation, Software Cluster (Adaptive Platform), Gateway, Use Case

• Variant-Rich Model Violates

Firewall

• Optional fragmentation (segmentation) header

• Support of long Appl-IDs and Context IDs added

• OBSOLETE requirements and traces to OSOLETE

• Added definition of explicity backward compability

• New introduction of timing on functional level in 4 • Added description of Timing Reference Platform on

• Reworked end-to-end, network and ECU use-cases.

• Changed ARTI information and ARTI hook items to

• Correction of requirement assignment to CP and AP

• Added use case for RS\_HM\_09125 and RS\_HM\_

• Reserved Log Context IDs for the framework

functional level(TRP) in appendix A

• Corrected "Dependencies" of some items

• Additional requirements for SOVD suppor

RS\_SAF\_21105 with RS\_HM\_09222

• Minor updates and improvements

• Editorial changes/clarifications

be more generic

09235

• Editorial changes

• No content changes

SOMEIPSD\_00026)

4

allowed

• RS\_Main\_00129 added

requirements removed • CANXL support added • Firewall support added

for AUTOSAR extensions

Log and Trace Protocol Specification • Context IDs for the framework reserved

Name Specification history entry

Main Requirements • RS\_Main\_00513 removed

Predefined Names in AUTOSAR • Editorial and minor changes Project Objectives • No content changes

Requirements on Data Distribution Service • Initial release

Requirements on E2E • Editorial changes Requirements on Firewall • Initial release

Requirements on Intrusion Detection System • No content changes Requirements on IPsec Protocol • No content changes

Requirements on Security Extract Template • No content changes Requirements on SOME/IP Protocol • No content changes

Requirements on MACsec • Initial release

Requirements on Standardization Template • Advisory item

Requirements on Log and Trace • Support of harmonized logging

Requirements on AUTOSAR Network Management • Refined Partial Network Cluster handling

Requirements on Diagnostics • New requirements for CP and AP

Requirements on Health Monitoring • Merged RS\_SAF\_21104 with RS\_HM\_09125 and

Requirements on SOME/IP Service Discovery Protocol • New requirement on grouping eventgroups (RS\_

5

25 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

Requirements on Debugging, Tracing and Profiling support

Requirements on Methodology for Classic and Adaptive

of AUTOSAR Components

Platform

• Support for time synchronization on peer-to-peer

• Remove uptrace to defunct requirements RS\_Main\_ 00160, RS\_Main\_00161, RS\_Main\_00480

• renamed safety goal to top level safety requirement • added safety need for recovery upon failure • added support to include extracted requirements from component requirement specification

• Removed implementsSOMEIPStringHandling • PRS\_SOMEIP\_00300 extended by uint64

• Corrected serialization with BOM in PRS\_SOMEIP\_

• Added PRS\_SOMEIP\_00245 to correct mismatch in

• Determination of Supervision Status is now platform

and multidrop topologies added • AUTOSAR TLV processing enhanced

• Use case table added

00374

• Corrected multiple Bugs in

size of Method-ID • Editorial Changes

• Editorial changes

Adaptive platform

• Editorial changes

• Update of configuration parameters

• Added definitions for network states

Networking NM protocol

• Added definitions and clarifications for Partial

specific

**–** PRS\_SOMEIP\_00043, **–** PRS\_SOMEIP\_00739, **–** PRS\_SOMEIP\_00043, **–** PRS\_SOMEIP\_00241, **–** PRS\_SOMEIP\_00101, **–** PRS\_SOMEIP\_00942 and **–** PRS\_SOMEIP\_00922

4

Requirements on Time Synchronization • Support for "Secured Time Synchronization" added

Name Specification history entry

Requirements on Timing Extensions • Added RS\_TIMEX\_00026

Security Extract Template • Filtering of security events

SOME/IP Protocol Specification • Clarification of SOME/IP-TP segmentation

SOME/IP Service Discovery Protocol Specification • Contradicting requirements improved

Specification of Health Monitoring • Introduced Elementary Supervision Status for

Specification of Secure Onboard Communication Protocol • Removal of implementation specific contents

5

26 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Specification of Abstract Platform • No content changes

Specification of Intrusion Detection System Protocol • No content changes Specification of Secure Hardware Extensions • No content changes

Specification of the AUTOSAR Network Management

Protocol

Safety Requirements for AUTOSAR Adaptive Platform and

AUTOSAR Classic Platform

4

Time Synchronization Protocol Specification • Support for "Secured Time Synchronization" added

27 of 27 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• Sentence pattern

• Extension of namePattern for platform

and multidrop topologies added • AUTOSAR TLV processing enhanced

• Use case table removed

• Support for time synchronization on peer-to-peer

Name Specification history entry Standardization Template • Advisory item

Vehicle-2-X Remote Access Layer Protocol Specification • Initial release