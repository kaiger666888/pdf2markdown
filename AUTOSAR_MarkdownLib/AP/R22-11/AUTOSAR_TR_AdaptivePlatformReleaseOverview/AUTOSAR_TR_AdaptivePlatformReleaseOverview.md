Release Life Cycle Status: R22-11 is in Evolution, R22-11 supersedes R21-11

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 782

Overview

**Document Change History**

1 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML schema](#page-5-4) . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview on AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Naming scheme for files and specification items](#page-7-4) . . . . . . . 8 [1.3.5 Dependencies between Standards](#page-8-0) . . . . . . . . . . . . . . . 9 [1.3.6 Dependencies to other Standards](#page-8-1) . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-9-0) . . . . . . . . . . . . . . . . . . . . 10 [1.4.1 Release life cycle of a major release](#page-9-1) . . . . . . . . . . . . . . 10 [1.4.2 Life cycle states of specification items and requirements](#page-9-2) . . . 10 [1.4.3 Platform release number](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [1.4.4 Internal release number](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR releases and corresponding](#page-10-2)

[1.5 Introduction to the Adaptive Platform](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [1.5.1 Release strategy](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5.2 Parallel validation of specification via implementation](#page-12-0) . . . . 13 [1.5.3 Specification depth](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [1.6 Content of chapters](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2 Summary of changes](#page-14-0) 15

3 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[2.1 Release R22-11](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1 Concepts](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1.1 Introduced Concepts](#page-14-3) . . . . . . . . . . . . . . . . . . 15 [2.1.1.2 Impact of Concepts](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [2.1.1.3 Validated Concepts](#page-17-0) . . . . . . . . . . . . . . . . . . . 18 [2.1.2 Specifications](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.1.2.1 New Specifications](#page-17-2) . . . . . . . . . . . . . . . . . . . 18 [2.1.2.2 Migrated Specifications](#page-18-0) . . . . . . . . . . . . . . . . 19 [2.1.2.3 Obsolete Specifications](#page-18-1) . . . . . . . . . . . . . . . . 19 [2.1.2.4 Removed Specifications](#page-18-2) . . . . . . . . . . . . . . . . 19 [2.1.2.5 Reworked Specifications](#page-18-3) . . . . . . . . . . . . . . . . 19 [2.1.2.6 Moved Specification parts](#page-18-4) . . . . . . . . . . . . . . . 19 [2.1.2.7 Renamed Specifications](#page-18-5) . . . . . . . . . . . . . . . . 19 [2.1.2.8 Life Cycle State of Metamodel](#page-19-0) . . . . . . . . . . . . . 20 [2.1.3 Release Documentation](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20

[AUTOSAR schema versions](#page-10-2) . . . . . . . . . . . . . . . . . . 11

**Contents**

[2.2 History information in AUTOSAR](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20

[3 Specification overview](#page-20-0) 21

[4 Remarks to known technical deficiencies](#page-23-0) 24

[4.5 Specification of Language Binding for modeled AP data types \(UID](#page-27-0)

[5 Release history](#page-28-0) 29

4 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[5.1 Release R22-11](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[4.1 Specification of Platform Health Management \(UID 851, SWS\)](#page-23-1) . . . . 24 [4.2 Specification of Time Synchronization \(UID 880, SWS\)](#page-25-0) . . . . . . . . . 26 [4.3 Specification of Update and Configuration Management \(UID 888, SWS\)](#page-26-0) 27 [4.4 Specification of State Management \(UID 908, SWS\)](#page-26-1) . . . . . . . . . . 27

[994, SWS\)](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate

5 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-4-1"></span>[2] Requirements on Manifest Specification AUTOSAR\_RS\_ManifestSpecification

<span id="page-5-0"></span>**1 Introduction**

release R22-11.

License

<span id="page-5-1"></span>**1.1 Scope of this document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML schema**

(MIT, ERCIM, Keio, Beihang)."

Disclaimers

This document provides an overview of the AUTOSAR standard Adaptive Platform

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR has started a discussion with all the working groups to replace these terms. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of ex-

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

8 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

This release of the Adaptive Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

9 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

new naming scheme. In R22-11, file names are not yet changed.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-2)

for AUTOSAR Partners that use these IDs internally.

<span id="page-8-0"></span>**1.3.5 Dependencies between Standards**

<span id="page-8-1"></span>**1.3.6 Dependencies to other Standards**

and the Classic Platform

respective specifications.

• defines protocols implemented by Adaptive Platform

features of the Adaptive Platform are derived

R22-11, which

new naming scheme.

<span id="page-9-0"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

and/or revisions (e.g., R4.0.2, R4.1.1)

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

**release number**

dates of the list of known issues until end of life cycle.

Backward compatible extensions

<span id="page-9-2"></span>**1.4.2 Life cycle states of specification items and requirements**

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

10 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

<span id="page-9-1"></span>**1.4.1 Release life cycle of a major release**

AUTOSAR AP R22-11

(LoKI)

**STOP**

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-10-2) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

<span id="page-10-2"></span>**1.4.5 Overview of AUTOSAR releases and corresponding AUTOSAR schema**

Until the Releases CP R4.4.0 and AP R19-03, AUTOSAR released the platforms separately where a Foundation release went along with each platform release. Since compatibility between the platforms is essential to be able to have AP and CP ECUs within one vehicle project, an XML schema needs to be available that works with the different releases. The following table gives an overview about the different schema

11 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

versions and the corresponding platform releases they can be used for.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

compatibility guarantee.

same as the specification item states.

<span id="page-10-0"></span>**1.4.3 Platform release number**

for the November 2020 release.

<span id="page-10-1"></span>**1.4.4 Internal release number**

pose is to identify a release as

incompatibly.

**versions**

(e.g., usage in BSW modules in Classic Platform).

of the following releases without further notice.

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

Starting with release R19-11, all platforms are released as one AUTOSAR release and

According to the release life cycle of AUTOSAR the release R22-11 is a minor release.

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high speed

The Adaptive Platform differs in a number of aspects from the standardization ap-

The Adaptive Platform has changed its life cycle state to "Evolution" according to AUTOSAR's life cycle model for its standards (as depicted in chapter [1.4.1\)](#page-9-1). Since R19-11, AUTOSAR releases the Adaptive Platform together with the Classic Platform and Foundation in a yearly cycle. The life cycle state "Evolution" implies that users of the Adaptive Platform have a guarantee on backward compatibility for certain parts of the specifications. The differentiation is handled by the life cycle state of the require-

12 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Parallel validation of specification via software implementation

• Specification of functional clusters instead of modules

ments and specification items according to chapter [1.4.2.](#page-9-2)

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 **AUTOSAR\_00051 R22-11 R4.8.0**

<span id="page-11-0"></span>**1.5 Introduction to the Adaptive Platform**

on-board and off-board communication.

proach of the Classic Platform:

<span id="page-11-1"></span>**1.5.1 Release strategy**

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

<span id="page-12-0"></span>**1.5.2 Parallel validation of specification via implementation**

ment.

validation aspect.

ments. These tests are also part of the release.

The Adaptive Platform is partially validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. The Demonstrator release is available to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Adaptive Platform Demonstrator is an exemplary implementation of the Adaptive Platform specifications. All further usage based on the Demonstrator (e.g. in production) will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the Development Agree-

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the

The Demonstrator comes with traceability up to the specifications to document the

Additionally AUTOSAR develops System Test specifications and implementation to support the test of the demonstrator implementation against the AUTOSAR require-

**Figure 1.3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

13 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

quality assurance significantly to ensure the quality criteria given by the project.

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy, the Adaptive

• Chapter [2](#page-14-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-20-0) contains the overview of specifications comprising the release R22-11. This chapter is structured according to the clusters of AUTOSAR release R22-11.

• Chapter [5](#page-28-0) contains the detailed release history of all released specifications.

14 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Chapter [4](#page-23-0) contains remarks about known technical deficiencies.

<span id="page-13-0"></span>**1.5.3 Specification depth**

<span id="page-13-1"></span>**1.6 Content of chapters**

Adaptive Platform.

This document is structured as follows:

Platform and its standardization approach.

<span id="page-14-0"></span>**2 Summary of changes**

interaction between the two platforms.

<span id="page-14-3"></span>**2.1.1.1 Introduced Concepts**

R22-11 thereby adding functionality to the platform.

previous release R22-11.

<span id="page-14-1"></span>**2.1 Release R22-11**

<span id="page-14-2"></span>**2.1.1 Concepts**

<span id="page-14-4"></span>**2.1.1.1.1 MACsec**

tocols:

Protocol MKA.

rules (VLAN-ID, EthTyp)).

**2.1.1.1.2 CAN XL**

This chapter contains a summary of changes which have been implemented since the

Several concepts affecting the Adaptive Platform have been introduced with release

Additionally one concept targets the Classic and Adaptive Platform, strengthening the

Media Access Controller Security (MACsec) and MACsec Key Agreement (MKA) pro-

The concept defines and includes in AUTOSAR the Modules needed for using and configuring the security protocol in Layer 2 MACsec and its related Key Agreement

Focuses on the authentication method, secret keys agreement protocol (MKA), as well as the methods, rules, and configuration related to the protected communication (extra Header (SecTAG), extra Check Value (ICV), cryptography sets (Cypher Suites), bypass

The CAN XL concept adds the improved capabilities of the next generation of CAN to AUTOSAR, e.g., a data rate up to 20MBit/s, increased frame size of up to 2048 Bytes, the introduction of a virtual separation with a Virtual CAN ID (VCID) similar to a VLAN

15 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

and the possibility to transmit Ethernet frames over a physical CAN network.

The following concepts in [2.1.1.1.1](#page-14-4) - [2.1.1.1.5](#page-15-1) have been introduced.

The concept introduces a firewall to inspect and filter Ethernet traffic based on predefined firewall rules. The firewall supports stateless packet inspection, stateful packet inspection and deep packet inspection as well as rate-based filtering of network packets. Furthermore, the firewall supports also the Intrusion Detection System by raising

SOVD (Service-oriented Vehicle Diagnostics) allows the usage of the "ASAM SOVD" standard in the context of AUTOSAR Adaptive. This covers the use cases for HCP diagnostics as well as the UDS adapter to access ECUs using AUTOSAR Classic.

The concept SOME/IP Harmonization will clean-up the SOME/IP specification for all AUTOSAR Platforms (FO, CP, AP), by removing duplicate content and aligning contradicting specifications related documents. The current concept part is harmonizing the documents PRS\_SOMEIPServiceDiscoveryProtocol and

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artifacts for the

Adaptive Platform

draft

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle **Requirements on MACsec** Foundation

System Template Classic Platform

5

16 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Manifest Explanation of ara::com API

Specification of Communication Management

**2.1.1.1.3 Firewall**

Security Events to the IdsM.

<span id="page-15-1"></span>**2.1.1.1.5 SOME/IP Harmonization**

SWS\_CommunicationManagement.

<span id="page-15-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

MACsec

actually impacted specifications.

**2.1.1.1.4 Service Oriented Vehicle Diagnostics**

valid

4

Foundation

Classic Platform

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Manifest Adaptive Platform

**Specification of MACsec Key Agreement**

Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Switch Driver

Layered Software Architecture

List of Basic Software

Main Requirements

System Template Requirements on CAN Specification of CAN Driver Specification of CAN

**Specification for CANXL driver functionality to provide additional required interfaces Specification for CANXL transceiver driver functionality to provide additional required interfaces**

Specification of Ethernet

Specification of ECU Configuration System Template Requirements on Bus

Specification of Bus

Requirements on Ethernet Support in AUTOSAR Specification of CAN Transceiver Driver Specification of TCP/IP

Specification of Cellular Vehicle-2-X Driver Specification of Ethernet

Specification of Wireless Ethernet Driver List of Basic Software

Firewall Main Requirements Foundation draft

5

17 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Interface

Modules

Glossary

CAN XL

Interface

Interface

Mirroring

Mirroring

Stack

Driver

Modules

Layered Software Architecture

draft

draft

4

Adaptive Platform

Foundation

Adaptive Platform

Adaptive Platform

Concept Name Specification Long Name Standard Concept Lifecycle

**Requirements on Firewall**

**Specification of Firewall in Adaptive Platform** Specification of Manifest

Requirements on Diagnostics

Service Oriented Vehicle

<span id="page-17-0"></span>**2.1.1.3 Validated Concepts**

• CAN XL

<span id="page-17-1"></span>**2.1.2 Specifications**

added with R22-11:

• none

<span id="page-17-2"></span>**2.1.2.1 New Specifications**

The following concepts have been validated:

Diagnostics

Specification

SOME/IP Harmonization Foundation

Specification of Communication Management

**Explanation of Service Oriented Vehicle Diagnostics**

Specification of Manifest Requirements on Manifest

Specification of Diagnostics

SOME/IP Service Discovery Protocol Specification

The following new specifications have been introduced via concepts:

• Specification of Firewall in Adaptive Platform (UID 1063, SWS)

• Explanation of Service Oriented Vehicle Diagnostics (UID 1064, EXP)

In addition to the above listed new specifications, the following documents have been

18 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Diagnostic Extract Template Classic Platform

**Table 2.1: Impact of Concepts**

Explanation of Adaptive Platform Design Explanation of Adaptive Platform Software Architecture

Glossary

<span id="page-18-0"></span>**2.1.2.2 Migrated Specifications**

<span id="page-18-1"></span>**2.1.2.3 Obsolete Specifications**

tems (UID 839, RS)

<span id="page-18-2"></span>**2.1.2.4 Removed Specifications**

<span id="page-18-3"></span>**2.1.2.5 Reworked Specifications**

<span id="page-18-4"></span>**2.1.2.6 Moved Specification parts**

cisions (UID 1078, EXP)

<span id="page-18-5"></span>**2.1.2.7 Renamed Specifications**

• none

• none

tive Platform to the AUTOSAR Foundation standard:

• Explanation of Safety Overview (UID 895, EXP)

With this release, the following specifications have been moved from AUTOSAR Adap-

• Guidelines for the use of the C++14 language in critical and safety-related sys-

The following specification has been set to status "obsolete" in this release:

The following specification has been set to status "removed" in this release:

The following specifications have been changed fundamentally in R22-11

The following specification parts have been moved to other documents in R22-11.

• Requirements on Security Management for Adaptive Platform (UID 881, RS) to

• Explanation of Adaptive Platform Software Architectural Decisions (UID 983, EXP) to Explanation of Adaptive and Classic Platform Software Architectural De-

19 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Specification of RESTful Communication (UID 876, SWS)

Explanation of Security Overview (UID 1077, EXP)

The following specification has been renamed in this release:

<span id="page-19-0"></span>**2.1.2.8 Life Cycle State of Metamodel**

didate" are used within the Metamodel.

<span id="page-19-1"></span>**2.1.3 Release Documentation**

11.

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

This has an impact on the TPS\_Manifest specification [\[2\]](#page-4-1).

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

20 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-19-2"></span>**2.2 History information in AUTOSAR**

**Release Overview**

**Document external history**

**Number of entries**

**Change Documentation**

The life cycle of several Adaptive Platform elements in the Metamodel were kept in "draft" until release R21-11. Due to increasing market demands to keep AUTOSAR's XML schema stable, these parts of the model have been set to "valid" in this release.

Please be aware that according to [\[1\]](#page-4-0), only the life cycle states "valid" and "can-

The Change Documentation is also available for Adaptive Platform since release R20-

<span id="page-20-0"></span>**3 Specification overview**

• Release Documentation

• Methodology and Manifests

• Adaptive Foundation

• Adaptive Services

• General

**Release Documentation**

AUTOSAR Adaptive Platform Specification Hashes

Explanation of IPsec Implementation

Explanation of Service Oriented

Requirements on Communication

Requirements on Identity and Access

Requirements on Operating System

Requirements on Platform Health

Specification of Communication

Specification of Execution

Specification of Firewall in Adaptive

Requirements on Execution

**Adaptive Foundation**

Vehicle Diagnostics

Guidelines

Management

Management

Management

Management

Management

Management

Platform

Interface

The published specifications are divided into the clusters

Adaptive Platform Release Overview AUTOSAR\_TR\_AdaptivePlatform

Explanation of ara::com API AUTOSAR\_EXP\_ARAComAPI

Requirements on Cryptography AUTOSAR\_RS\_Cryptography

Requirements on Persistency AUTOSAR\_RS\_Persistency

Specification of Cryptography AUTOSAR\_SWS\_Cryptography Specification of Diagnostics AUTOSAR\_SWS\_Diagnostics

Specification of Adaptive Platform Core AUTOSAR\_SWS\_

Integration of DDS Security AUTOSAR\_TR\_

The assignment of the specifications to these clusters is shown below.

Long Name File Name Life cycle changes

ReleaseOverview

AUTOSAR\_EXP\_

DDSSecurityIntegration

CommunicationManagement

IdentityAndAccessManagement

PlatformHealthManagement

CommunicationManagement

5

21 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AdaptivePlatformCore

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ ExecutionManagement

AUTOSAR\_SWS\_ AdaptivePlatformFirewall

AUTOSAR\_RS\_

AUTOSAR\_RS\_ ExecutionManagement

AUTOSAR\_RS\_

AUTOSAR\_RS\_ OperatingSystemInterface

AUTOSAR\_RS\_

SpecificationHashes

AUTOSAR\_TR\_AdaptivePlatform

IPsecImplementationGuidelines

AUTOSAR\_EXP\_SOVD Initial release

Initial release

4

IdentityAndAccessManagement

DetectionSystemManager

ForModeledAPdatatypes

AUTOSAR\_SWS\_ OperatingSystemInterface

AUTOSAR\_SWS\_ PlatformHealthManagement

TimeSynchronization

AUTOSAR\_RS\_

AUTOSAR\_RS\_

NetworkManagement

AUTOSAR\_SWS\_

AUTOSAR\_EXP\_

AUTOSAR\_TR\_

AUTOSAR\_EXP\_

AUTOSAR\_MOD\_

Methodology for Adaptive Platform AUTOSAR\_TR\_AdaptiveMethodology

ParallelProcessingGuidelines

AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_EXP\_SWArchitecture

FunctionalClusterShortnames

AdaptivePlatformInterfacesGuidelines

AdaptivePlatformGeneralBlueprints

AUTOSAR\_RS\_ManifestSpecification

5

22 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AdaptivePlatformSystemTests

AUTOSAR\_RS\_CPP14Guidelines obsolete

AUTOSAR\_RS\_General

AutomatedDrivingInterfaces

UpdateAndConfigurationManagement

UpdateAndConfigurationManagement

Specification of Log and Trace AUTOSAR\_SWS\_LogAndTrace

Specification of Persistency AUTOSAR\_SWS\_Persistency

Explanation of Sensor Interfaces AUTOSAR\_EXP\_SensorInterfaces Requirements of State Management AUTOSAR\_RS\_StateManagement

Specification of Sensor Interfaces AUTOSAR\_SWS\_SensorInterfaces Specification of State Management AUTOSAR\_SWS\_StateManagement

Specification of Time Synchronization AUTOSAR\_SWS\_

Specification of Network Management AUTOSAR\_SWS\_

AUTOSAR\_SWS\_AdaptiveIntrusion-

AUTOSAR\_SWS\_LanguageBinding-

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_

Specification of Identity and Access

Specification of Intrusion Detection System Manager for Adaptive Platform

Specification of Language Binding for

Specification of Operating System

Specification of Platform Health

Requirements on Automated Driving

Requirements on Update and Configuration Management

Specification of Update and Configuration Management

Design guidelines for using parallel processing technologies on Adaptive

Explanation of Adaptive Platform

Explanation of Adaptive Platform

List of Adaptive Platform Functional

General Requirements specific to

Guidelines for the use of the C++14 language in critical and safety-related

Guidelines for using Adaptive Platform

**Methodology and Manifests** Collection of blueprints for AUTOSAR Adaptive Platform M1 models

Requirements on Manifest

System Tests of Adaptive Platform AUTOSAR\_TR\_

Software Architecture

Adaptive Platform

modeled AP data types

Management

Interface

Management

Interfaces

**General**

Platform

Design

Clusters

systems

interfaces

Specification

**Adaptive Services**

4

AdaptivePlatformTimingExtensions **Table 3.1: Specification Overview**

23 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ AdaptivePlatformTypes

AUTOSAR\_TPS\_

Specification of Manifest AUTOSAR\_TPS\_ManifestSpecification

Specification of Platform Types for

Specification of Timing Extension for

Adaptive Platform

Adaptive Platform

<span id="page-23-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

supported in this document release

sponding to old Function Group state.

the recovery might be hindered

and the same is applied until termination of the process

tents.

Document UID

lease.

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

<span id="page-23-1"></span>**4.1 Specification of Platform Health Management (UID 851, SWS)**

• Interface with the Diagnostic Manager is not specified in this release

• Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health Channel information to an entity external to PHM or another PHM instance) is currently not

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two Function Group states wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the Supervision Mode corre-

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on Function Group state change wherein the process under consideration continues to execute on change in Function Group state is not supported. Supervision exclusion or inclusion can be applied starting with the Function Group state in which execution of the process begins

• Currently specified mechanism of Notifying State Management on Global Supervision Status reaching state kStopped is insufficient in case of multiple failures. It could happen that the Global Supervision Status remains in state kStopped without further notification to State Management about successive failures. Thereby

24 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

 Specification of Platform Health Management SWS [4.1](#page-23-1) Specification of Time Synchronization SWS [4.2](#page-25-0) Specification of Update and Configuration Management SWS [4.3](#page-26-0) Specification of State Management SWS [4.4](#page-26-1) Specification of Language Binding for modeled AP data types SWS [4.5](#page-27-0)

AUTOSAR AP R22-11

Reference

• "PowerMode" dependent Supervision configuration is not supported in this re-

• Supervision is not supported for non-reporting processes. Rationale: Supervision depends on process states. Non-reporting process is not expected to report its Execution State to Execution Management. Hence, Platform Health Management cannot be informed about the necessary process states by Execution

• Handling of multiple hardware watchdog instances is up to implementation and

• State machine of Elementary Supervision Status is not specified for inter process supervisions (inter process Deadline Supervision and Logical Supervision) in this

• The feature Health Channels (HealthChannelExternalStatus) will remain as "ob-

25 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Note: It is not intended to remove this feature from AUTOSAR Adaptive Platform overall (due to clear industry use cases). Rather, it is an architectural question (to which Functional Cluster this feature belongs to) that is expected to be

lease

Management

release.

solete" in this release.

resolved for the next release:

**–** SWS\_PHM\_00010

**–** SWS\_PHM\_01328

**–** SWS\_PHM\_01329

**–** SWS\_PHM\_01330

**–** SWS\_PHM\_00102

**–** SWS\_PHM\_01113

**–** SWS\_PHM\_01114

**–** SWS\_PHM\_01115

**–** SWS\_PHM\_01118

**–** SWS\_PHM\_01119

**–** SWS\_PHM\_01129

**–** SWS\_PHM\_01122

**–** SWS\_PHM\_01139

**–** SWS\_PHM\_00457

**–** SWS\_PHM\_01222

**–** SWS\_PHM\_01224

**–** SWS\_PHM\_01128

not standardized in the specification.

**–** SWS\_PHM\_01221

**–** SWS\_PHM\_01223

**–** SWS\_PHM\_01225

**–** SWS\_PHM\_01231

**–** SWS\_PHM\_01233

**–** SWS\_PHM\_01234

**–** SWS\_PHM\_01235

**–** SWS\_PHM\_01236

**–** SWS\_PHM\_01232

**–** SWS\_PHM\_01237

**–** SWS\_PHM\_01238

**–** SWS\_PHM\_01239

module for the Adaptive Platform.

Known limitations

• Configuration

• Time Gateway

• Out of Scope

• Security

form.

is ignored).

<span id="page-25-0"></span>**4.2 Specification of Time Synchronization (UID 880, SWS)**

The Time Synchronization module is bound to Adaptive Platform Systems.

but of the TSP modules) are out of the scope of this module.

Time Gateway functionality is currently not in scope of the Time Synchronization

Errors, which occurred during Global Time establishment and which are not caused by the module itself (i.e. loss of PTP global time is not an issue of the TS

Secured Time Synchronization using the AUTOSAR Sub-TLV: Time Authenticated (see PRS-TimeSync [1]) is currently not supported for the Adaptive Plat-

Note: Secured Time Synchronization messages received in AP ECUs works without verifying the security measures (i.e., AUTOSAR Sub-TLV:Time Authenticated

26 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Please refer to the corresponding model elements.

<span id="page-26-0"></span>**4.3 Specification of Update and Configuration Management (UID**

UCM is not responsible to initiate the update process. UCM realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other AUTOSAR Adaptive Platforms or AUTOSAR Classic Platforms within the vehicle. The UCM receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. UCM does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages have to be transferred to UCM by using the provided ara::com interface. The UCM update process is designed to cover updates on use case with single AUTOSAR Adaptive Platform. UCM can update Adaptive Applications, the AUTOSAR Adaptive

The UCM is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged

The possibility to restart a specific application instead of a Machine reboot depends of the kind of update and application, is therefore implementation specific and is defined

UCM does only support updates of ARA::COM and UDS (ISO-14229) compliant ECUs. UCM is not controlling any action done by diagnostic tool directly updating a Classic platform. For instance UCM cannot protect against downgrading of a Software

27 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-26-1"></span>**4.4 Specification of State Management (UID 908, SWS)**

The State Machine API is a subject for rework in a future release.

Platform itself, including all functional clusters and the underlying OS.

**888, SWS)**

between UCM and its user.

in the Software Package manifest.

Cluster in a Classic platform by a diagnostic tool.

<span id="page-27-0"></span>**4.5 Specification of Language Binding for modeled AP data types**

Although future versions of this specification may add further Language Bindings, the primary focus of the AP (and therefore this specification) is a binding to the C++

28 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**(UID 994, SWS)**

language.

R22-11 supersedes R21-11

• Introduction of State Machine in the State

• Minor updates in Platform Health Management, E2E-Protection, Persistency, Update and • Configuration Management and Diagnostics

shows the main use cases for the Functional Clusters of the AUTOSAR Adaptive Platform. • Reworked the Runtime View to show a proposed internal realization of the use cases in the Use Case

View by means of interaction diagrams.

• Added functional cluster Firewall

• Added new Tutorials chapter.

• Uptracing to RS Main fixed

• Static service connection

• Editorial changes and rephrasing

• Changed uptraces to RS\_SAF requirements

• Editorial change

• Added the obsolete statement

• Predefined Log&Trace Context IDs added

• No content changes

Management chapter

chapters

• Clarifications

Management

<span id="page-28-0"></span>**5 Release history**

<span id="page-28-1"></span>**5.1 Release R22-11**

on Adaptive Platform

safety-related systems

Design guidelines for using parallel processing technologies

Guidelines for the use of the C++14 language in critical and

Name Specification history entry

Explanation of Adaptive Platform Design • A new chapter Firewall

Adaptive Platform Release Overview • Release Life Cycle Status: R22-11 is in Evolution,

Explanation of Adaptive Platform Software Architecture • Added an initial version of the Use Case View that

Explanation of ara::com API • Fully reworked version of this document.

General Requirements specific to Adaptive Platform • Naming conventions for L&T Context ID added

Guidelines for using Adaptive Platform interfaces • A new chapter - Update and Configuraiton

Requirements of State Management • Added requirements regarding functional safety

5

29 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

List of Adaptive Platform Functional Clusters • New Functional Cluster: Firewall

Methodology for Adaptive Platform • Consolidate the usage of Glossary

Requirements on Communication Management • Added security requirements

Explanation of IPsec Implementation Guidelines • No content changes Explanation of Sensor Interfaces • No content changes Explanation of Service Oriented Vehicle Diagnostics • Initial release

Integration of DDS Security • No content changes

Requirements on Automated Driving Interfaces • Editorials clean up

Requirements on Cryptography • No content changes

Requirements on Execution Management • Added: RS\_EM\_00151

4

Requirements on Operating System Interface • Changed RS\_OSI\_00103 to point to RS\_Main\_

Requirements on Persistency • Improved tracing RS Safety and RS Main Requirements on Platform Health Management • Added RS\_PHM\_00114, RS\_PHM\_00115, RS\_

Requirements on Update and Configuration Management • Updated tracing to RS\_SAF document

Specification of Communication Management • Added Static Service Connections

Specification of Cryptography • Added:

Specification of Adaptive Platform Core • Extend ara::core::Abort to allow multiple arguments

00060

PHM\_00116 and RS\_PHM\_00117 • Modified RS\_PHM\_00111 (Replaced Local Supervision with Elementary Supervision)

• Add support for registering multiple AbortHandlers • Merge header files of ara::core::Future and ara::core:Promise into a single one • Add full specification of ara::core::String and

• Forbid user extensions of standardized AUTOSAR

• Clarified shutdown behavior for the Communication

• Added specification of data types SampleType and

• Added support for MACSec Secure Communication

• Replaced usage of SamplePtr for RawDataStreams

• Cleanup of requirement trace

ara::core::BasicString

• Added new API for ServiceStates

• Harmonization with PRS SOME/IP ServiceDiscovery Protocol document • Clarified Error codes for Fields, and E2E Error

• Editorial changes and bugfixes

**–** SWS\_CRYPT\_40984 **–** SWS\_CRYPT\_40985

**–** SWS\_CRYPT\_00502 **–** SWS\_CRYPT\_00503 **–** SWS\_CRYPT\_40983 **–** SWS\_CRYPT\_01820 **–** SWS\_CRYPT\_01821 **–** SWS\_CRYPT\_00919 **–** SWS\_CRYPT\_03303 **–** SWS\_CRYPT\_03305 **–** SWS\_CRYPT\_04204

5

namespaces

Management

FieldType

channels

Handling

• Updated:

5

30 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Requirements on Identity and Access Management • Updated (req. text): RS\_IAM\_00017 Requirements on Manifest Specification • Added requirement for SOVD

Name Specification history entry

4

• Incorporated Quality Scope Review Findings

• Standardize mapping of vendor specific error codes

• Clarification on interaction between Platform Health Management and Execution Management

• Specifications added regarding the descriptions of

• Introduced optional fragmentation (segmentation)

• minor corrections / clarifications / editorial changes

• Privacy flags and message tags added

• Specifications added regarding the supported

• Introduced DTC suppressed feature

• Introduced 0x38 RequestFileTransfer

**–** SWS\_CRYPT\_01821 **–** SWS\_CRYPT\_00919

**–** SWS\_CRYPT\_40981 **–** SWS\_CRYPT\_20746 **–** SWS\_CRYPT\_21115 **–** SWS\_CRYPT\_21312 **–** SWS\_CRYPT\_22711 **–** SWS\_CRYPT\_23012 **–** SWS\_CRYPT\_23013 **–** SWS\_CRYPT\_23014

• Updated API:

• Editorial changes

to UDS Error codes

• Introduced SOVD Concept

Group State transition • Changes to ara::exec::ExecErrc

• No content changes

Allocator Usages

header

• Diagnostic

• Support for firewall

Encodings for Strings

• InstanceSpecifier introduced

• Modeled State Management • Support for Service-oriented Vehicle

• Several quality improvements

4

Specification of Diagnostics • Document quality improvement and fixing bugs

Specification of Execution Management • Clarification on error handling during Function

Specification of Log and Trace • Specification of modeled messages finished

Specification of Network Management • Added clarifications regarding Operational Modes

5

31 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Firewall in Adaptive Platform • Initial release Specification of Identity and Access Management • No content changes

Specification of Manifest • Support for MACsec

Specification of Intrusion Detection System Manager for

Specification of Language Binding for modeled AP data

Adaptive Platform

types

Name Specification history entry

• Improved update scenarios, introducing data type

• Improved handling of large data in Key-Value

• Extended and improved error handling, splitting

• Rework of state machine for Global Supervision

• Removed API GetGlobalSupervisionStatus() from

• Introduction of PhmErrorDomain functions and

• Specification of Start and Stop of Supervisions

• Harmonized error codes for UpdateRequest

• Several minor clarifications and corrections

• Removed LastResetCause Interface

• Campaign history type consolidated • Introduced production errors

• Fixed wrong description in UpdateRequest interface

4

redundancy

migration

Storages

Supervision

Status

kOutOfStorageSpace

class RecoveryAction

PhmException

interface

memory added

• item Editorial changes

Specification of Persistency • Fixed security and improved distribution of

Specification of Platform Health Management • Replaced Local Supervision with Elementary

Name Specification history entry Specification of Operating System Interface • No content changes

Specification of Platform Types for Adaptive Platform • editorial changes Specification of Sensor Interfaces • Editorials clean up

Specification of Timing Extension for Adaptive Platform • Added SL-LET feature Specification of Update and Configuration Management • Failing rollback clarifications

System Tests of Adaptive Platform • Changed test configurations

Specification of State Management • Introduction of StateMachine design

Specification of Time Synchronization • Support for restorage of Global Time from persistent

32 of 32 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview