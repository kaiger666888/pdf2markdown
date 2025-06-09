Release Life Cycle Status: R22-11 is in Evolution, R22-11 supersedes R21-11

**Document Title** Classic Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 0

Overview

**Document Change History**

1 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML schema](#page-5-4) . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview on AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Naming scheme for files and specification items](#page-7-4) . . . . . . . 8 [1.3.5 Dependencies between Standards](#page-8-0) . . . . . . . . . . . . . . . 9 [1.3.6 Dependencies to other Standards](#page-8-1) . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-9-0) . . . . . . . . . . . . . . . . . . . . 10 [1.4.1 Release life cycle of a major release](#page-9-1) . . . . . . . . . . . . . . 10 [1.4.2 Life cycle states of specification items and requirements](#page-9-2) . . . 10 [1.4.3 Platform release number](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [1.4.4 Internal release number](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR releases and corresponding](#page-10-2)

[1.5 Content of chapters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Release R22-11](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Introduced Concepts](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Impact of Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [2.1.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [2.1.2 Specifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.1.2.1 New Specifications](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [2.1.2.2 Migrated Specifications](#page-17-2) . . . . . . . . . . . . . . . . 18 [2.1.2.3 Obsolete Specifications](#page-18-0) . . . . . . . . . . . . . . . . 19 [2.1.2.4 Removed Specifications](#page-18-1) . . . . . . . . . . . . . . . . 19 [2.1.2.5 Reworked Specifications](#page-18-2) . . . . . . . . . . . . . . . . 19 [2.1.2.6 Moved Specification parts](#page-18-3) . . . . . . . . . . . . . . . 19 [2.1.3 Release Documentation](#page-18-4) . . . . . . . . . . . . . . . . . . . . . 19 [2.2 History information in AUTOSAR](#page-18-5) . . . . . . . . . . . . . . . . . . . . . 19

[2 Summary of changes](#page-12-0) 13

[3 Specification overview](#page-20-0) 21

[4 Remarks to known technical deficiencies](#page-29-0) 30

3 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

[4.1 Specification of Diagnostic Communication Manager \(UID 18, SWS\)](#page-29-1) . 30

[AUTOSAR schema versions](#page-10-2) . . . . . . . . . . . . . . . . . . 11

**Contents**

[4.2 Specification of NVRAM Manager \(UID 33, SWS\)](#page-31-0) . . . . . . . . . . . . 32 [4.3 Specification of LIN Driver \(UID 72, SWS\)](#page-32-0) . . . . . . . . . . . . . . . . 33 [4.4 Specification of ECU State Manager \(UID 78, SWS\)](#page-32-1) . . . . . . . . . . 33 [4.5 Specification of CAN State Manager \(UID 253, SWS\)](#page-33-0) . . . . . . . . . . 34 [4.6 Specification of Basic Software Mode Manager \(UID 313, SWS\)](#page-33-1) . . . . 34 [4.7 Specification of Module XCP \(UID 412, SWS\)](#page-33-2) . . . . . . . . . . . . . . 34 [4.8 Specification of UDP Network Management \(UID 414, SWS\)](#page-33-3) . . . . . . 34 [4.9 Specification of Synchronized Time-Base Manager \(UID 421, SWS\)](#page-34-0) . 35 [4.10 Specification of Ethernet Driver \(UID 430, SWS\)](#page-35-0) . . . . . . . . . . . . . 36 [4.11 Specification of Ethernet Transceiver Driver \(UID 431, SWS\)](#page-35-1) . . . . . . 36 [4.12 Guide to BSW Distribution \(UID 631, EXP\)](#page-35-2) . . . . . . . . . . . . . . . . 36 [4.13 Specification of Time Synchronization over CAN \(UID 674, SWS\)](#page-35-3) . . . 36 [4.14 Specification of Time Synchronization over FlexRay \(UID 675, SWS\)](#page-36-0) . 37 [4.15 Specification of Time Synchronization over Ethernet \(UID 676, SWS\)](#page-36-1) . 37 [4.16 Specification of Key Manager \(UID 907, SWS\)](#page-37-0) . . . . . . . . . . . . . . 38

[4.17 Explanation of Application Interface of AD/ADAS vehicle motion control](#page-37-1)

[5 Release history](#page-38-0) 39

4 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

[5.1 Release R22-11](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[\(UID 988, EXP\)](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate

5 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

lease R22-11.

License

<span id="page-5-1"></span>**1.1 Scope of this document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML schema**

(MIT, ERCIM, Keio, Beihang)."

Disclaimers

This document provides an overview of the AUTOSAR standard Classic Platform Re-

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR has started a discussion with all the working groups to replace these terms. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of ex-

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

8 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

This release of the Classic Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

9 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

new naming scheme. In R22-11, file names are not yet changed.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-2)

for AUTOSAR Partners that use these IDs internally.

<span id="page-8-0"></span>**1.3.5 Dependencies between Standards**

<span id="page-8-1"></span>**1.3.6 Dependencies to other Standards**

and the Classic Platform.

respective specifications.

• defines protocols implemented by Classic Platform

features of the Classic Platform are derived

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

10 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

AUTOSAR CP R22-11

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

11 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

• Chapter [1](#page-5-0) introduces AUTOSAR's release strategy and its standardization ap-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-20-0) contains the overview of specifications comprising the AUTOSAR release R22-11. This chapter is structured according to the clusters of AUTOSAR

• Chapter [5](#page-38-0) contains the detailed revision history of all released specifications.

12 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Chapter [4](#page-29-0) contains remarks about known technical deficiencies.

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 **AUTOSAR\_00051 R22-11 R4.8.0**

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

<span id="page-11-0"></span>**1.5 Content of chapters**

Classic Platform.

release R22-11.

proach.

This document is structured as follows:

<span id="page-12-0"></span>**2 Summary of changes**

previous release R21-11.

<span id="page-12-1"></span>**2.1 Release R22-11**

<span id="page-12-3"></span>**2.1.1.1 Introduced Concepts**

<span id="page-12-2"></span>**2.1.1 Concepts**

<span id="page-12-4"></span>**2.1.1.1.1 MACsec**

tocols:

Protocol MKA.

rules (VLAN-ID, EthTyp)).

**2.1.1.1.3 V2X support for China**

**2.1.1.1.2 CAN XL**

This chapter contains a summary of changes which have been implemented since the

Media Access Controller Security (MACsec) and MACsec Key Agreement (MKA) pro-

The concept defines and includes in AUTOSAR the Modules needed for using and configuring the security protocol in Layer 2 MACsec and its related Key Agreement

Focuses on the authentication method, secret keys agreement protocol (MKA), as well as the methods, rules, and configuration related to the protected communication (extra Header (SecTAG), extra Check Value (ICV), cryptography sets (Cypher Suites), bypass

The CAN XL concept adds the improved capabilities of the next generation of CAN to AUTOSAR, e.g., a data rate up to 20MBit/s, increased frame size of up to 2048 Bytes, the introduction of a virtual separation with a Virtual CAN ID (VCID) similar to a VLAN

The concept "V2X Support for China" specifies common software architecture and interfaces for Chinese Day-1 V2X use cases based on the Chinese Cellular-V2X standards (LTE-V2X PC5). The concept includes 5 AUTOSAR modules: CnV2xMsg, CnV2xNet, CnV2xM, CnV2xSec, and CV2x driver. CnV2xMsg implements the functionality for reception and transmission of standardized Chinese V2X messages, building the interface for vehicle specific SW-Cs. CnV2xSec implements the functionality for

13 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

and the possibility to transmit Ethernet frames over a physical CAN network.

The following concepts in [2.1.1.1.1](#page-12-4) - [2.1.1.1.7](#page-13-0) have been introduced.

security encapsulation, decapsulation, and pseudonym management of Chinese V2X messages. CnV2xNet provides services to transmit and receive V2X messages, and exchanges data with the EthIf module. CnV2xM manages cross-Layer functionality. CV2x driver provides Cellular V2X hardware independent interface to the upper layer

The concept extends Global Time Synchronization with the integrated security mechanisms that ensure the integrity and authenticity of global time on the in-vehicle communication networks (CAN, FlexRay and Ethernet). It includes error and security event detection. Secure Global Time Synchronization in the vehicle networks reduce poten-

A new service module for V2x, the V2x DataManager, has been introduced to manage the receiving data of V2x messages. This module is independent from regional V2x specifications and allows to provide a harmonized view to selected data. It allows to provide a set of data through the RTE to SW-Cs or via SOME/IP to the vehicle network.

The target of this Concept is to introduce a subset of capabilities of the OMG Data Distribution Services protocol (DDS) into the CP Platform. The protocol has been introduced as Bsw module located into the Communication Layer as Upper and Lower layer PduR module. Main features are full QoS handling with Sender/Receiver application interface with a full static configuration (e.g., no Dynamic Discovery is yet

The data model (ECUC) of the Ethernet Switch driver and Ethernet driver has been extended / re-worked to configure TSN related features (e.g., stream identification, asynchronous traffic shaping, a.s.o.) and to configure ingress and egress structure to be in line with IEEE802.1Q (e.g., scheduling algorithm, transmission selection algorithm,

14 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

(i.e., EthIf).

**2.1.1.1.4 Secure Global Time Synchronization**

tial security risk in the vehicle.

**2.1.1.1.5 V2X in AUTOSAR**

**2.1.1.1.6 DDS Support on CP**

<span id="page-13-0"></span>**2.1.1.1.7 Deterministic Communication with TSN**

supported).

a.s.o.).

draft

valid

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Adaptive Platform

Classic Platform

Foundation

Classic Platform

Specification of Manifest Adaptive Platform

5

15 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle **Requirements on MACsec** Foundation

> Specification of Manifest Explanation of ara::com API

**Specification of MACsec Key Agreement**

Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Specification of Communication Management

System Template

Switch Driver

Layered Software Architecture

List of Basic Software

Main Requirements

System Template Requirements on CAN Specification of CAN Driver Specification of CAN

**Specification for CANXL driver functionality to provide additional required interfaces Specification for CANXL transceiver driver functionality to provide additional required interfaces**

Specification of Ethernet

Interface

Modules

Glossary

Interface

Interface

<span id="page-14-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

MACsec

CAN XL

actually impacted specifications.

4

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of ECU Configuration System Template Requirements on Bus

Specification of Bus

Requirements on Ethernet Support in AUTOSAR Specification of CAN Transceiver Driver Specification of TCP/IP

Specification of Cellular Vehicle-2-X Driver Specification of Ethernet

Specification of Wireless Ethernet Driver List of Basic Software

**Requirements on Chinese**

Classic Platform draft

draft

Foundation

Classic Platform

5

16 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

**Specification of Chinese Vehicle-2-X Network Specification of Chinese Vehicle-2-X Message Specification of Chinese Vehicle-2-X Management** Specification of Ethernet

**Specification of Cellular Vehicle-2-X Driver Specification of Chinese Vehicle-2-X Security** List of Basic Software

Mirroring

Mirroring

Stack

Driver

Modules

**Vehicle-2-X Communication**

V2X support for China

Secure Global Time Synchronization

Interface

Modules

Layered Software Architecture

Main Requirements Requirements on Time Synchronization Glossary

Time Synchronization Protocol Specification

Specification of Time Synchronization over CAN

Specification of Synchronized Time-Base

Manager

Layered Software Architecture

valid

draft

4

Adaptive Platform

Classic Platform

Foundation

Foundation

Classic Platform

Classic Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Time Synchronization over

Specification of Time Synchronization over

System Template Specification of Time Synchronization

**Vehicle-2-X Remote Access Layer Protocol**

**Specification**

**Manager**

Facilities

Template

Modules

Software

Adaptor

Modules

Driver

Switch Driver

Interface

The following concepts have been validated:

Requirements on

Vehicle-2-X Communication **Specification on V2X Data**

Specification of Vehicle-2-X

Software Component

List of Basic Software

**Requirements on Data Distribution Service**

**Specification of Data Distribution Service in Classic Platform**

Specification of Socket

List of Basic Software

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

**Table 2.1: Impact of Concepts**

17 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Layered Software Architecture

Specification of PDU Router Specification of RTE

Layered Software Architecture

Ethernet

FlexRay

V2X in AUTOSAR

DDS Support on CP

Derterministic

Communication with TSN

• CAN XL

<span id="page-16-0"></span>**2.1.1.3 Validated Concepts**

• Ethernet WakeUp On DataLine - Support of OA-TC10 compliant hardware to

• V2X in AUTOSAR

<span id="page-17-0"></span>**2.1.2 Specifications**

<span id="page-17-1"></span>**2.1.2.1 New Specifications**

faces (UID 1014, SWS)

<span id="page-17-2"></span>**2.1.2.2 Migrated Specifications**

added with R22-11:

• none

• none

quired interfaces (UID 1015, SWS)

sic Platform to the AUTOSAR Foundation standard:

• Memory Stack Rework

wake-up and sleep on dataline

• Rework of PNC related ComM and NM handling

The following new specifications have been introduced via concepts:

• Specification of Chinese Vehicle-2-X Message (UID 990, SWS)

• Specification of Chinese Vehicle-2-X Network (UID 991, SWS)

• Specification of Cellular Vehicle-2-X Driver (UID 1030, SWS)

• Specification of Chinese Vehicle-2-X Security (UID 1032, SWS)

• Specification of MACsec Key Agreement (UID 1066, SWS)

• Specification of Chinese Vehicle-2-X Management (UID 1031, SWS)

• Specification of Data Distribution Service in Classic Platform (UID 1069, SWS)

• Specification for CANXL driver functionality to provide additional required inter-

• Specification for CANXL transceiver driver functionality to provide additional re-

In addition to the above listed new specifications, the following documents have been

With this release, the following specifications have been moved from AUTOSAR Clas-

18 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Specification of V2X Data Manager (UID 1023, SWS)

• Requirements on Chinese Vehicle-2-X Communication (UID 989, SRS)

<span id="page-18-0"></span>**2.1.2.3 Obsolete Specifications**

<span id="page-18-1"></span>**2.1.2.4 Removed Specifications**

hence are not released anymore:

<span id="page-18-2"></span>**2.1.2.5 Reworked Specifications**

<span id="page-18-3"></span>**2.1.2.6 Moved Specification parts**

cisions (UID 1078, EXP)

<span id="page-18-4"></span>**2.1.3 Release Documentation**

• none

11.

The following specifications have been set to status "obsolete" in this release:

• Explanation of Interrupt Handling within AUTOSAR (UID 307, EXP)

The following specifications have been set to status "removed" in this release and

• Requirements on Free Running Timer (UID 211, SRS)

• Specification of Compiler Abstraction (UID 51, SWS)

• Requirements on Safety Extensions (UID 670, RS)

• Specification of Safety Extensions (UID 671, TPS)

There are no major changes in the Release Documentation.

The following diagram shows the location of documentation of changes.

The Change Documentation is also available for Adaptive Platform since release R20-

19 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-18-5"></span>**2.2 History information in AUTOSAR**

The following documents have been changed fundamentally in R22-11:

The following specification parts have been moved to other documents in R22-11.

• Explanation of Classic Platform Software Architectural Decisions (UID 1028, EXP) to Explanation of Adaptive and Classic Platform Software Architectural De-

**Number of entries**

**Change Documentation**

**Release Overview**

**Document external history**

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

20 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

<span id="page-20-0"></span>**3 Specification overview**

• Release Documentation

• Communication

• System Services

• Memory

• MCAL

• Libraries

• Safety

• General

• RTE

• Crypto

• SWArch

• Security

• Global Time

• Diagnostics

• BSW General

• Methodology and Templates

The assignment of the specifications to these clusters is shown below.

21 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Mode Management

• Application Interfaces

• IO

The published specifications are divided into the clusters

Initial release

Initial release

Long Name File Name Life cycle changes

ReleaseOverview

SpecificationHashes

TransformerGeneral

AUTOSAR\_SRS\_

AUTOSAR\_SRS\_

AUTOSAR\_SWS\_ SAEJ1939RequestManager

AUTOSAR\_SWS\_ SAEJ1939TransportLayer

AUTOSAR\_SWS\_ CANNetworkManagement

CANTransceiverDriver

AUTOSAR\_SWS\_ CANXLTransceiverDriver

AUTOSAR\_SWS\_CANXLDriver Initial release

AUTOSAR\_SWS\_CellularV2XDriver Initial release

5

22 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

SecureOnboardCommunication

AUTOSAR\_SRS\_V2XCommunication

AUTOSAR\_SRS\_SAEJ1939

ChineseV2XCommunication

AUTOSAR\_SRS\_Ethernet

AUTOSAR\_TR\_ClassicPlatform

Classic Platform Release Overview AUTOSAR\_TR\_ClassicPlatform

Requirements on Bus Mirroring AUTOSAR\_SRS\_BusMirroring

General Specification of Transformers AUTOSAR\_ASWS\_

Requirements on CAN AUTOSAR\_SRS\_CAN

Requirements on Communication AUTOSAR\_SRS\_COM

Requirements on FlexRay AUTOSAR\_SRS\_FlexRay Requirements on Gateway AUTOSAR\_SRS\_Gateway Requirements on I-PDU Multiplexer AUTOSAR\_SRS\_IPDUMultiplexer

Requirements on LIN AUTOSAR\_SRS\_LIN Requirements on Module XCP AUTOSAR\_SRS\_XCP

Requirements on SPI Handler/Driver AUTOSAR\_SRS\_SPIHandlerDriver Requirements on Transformer AUTOSAR\_SRS\_Transformer Requirements on TTCAN AUTOSAR\_SRS\_TTCAN

Specification of Bus Mirroring AUTOSAR\_SWS\_BusMirroring Specification of CAN Driver AUTOSAR\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_SWS\_CANInterface

Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager

Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer

Specification of CAN Transceiver Driver AUTOSAR\_SWS\_

**Release Documentation**

AUTOSAR Classic Platform Specification Hashes

Requirements on BSW Modules for

Requirements on Chinese Vehicle-2-X

Requirements on Ethernet Support in

Requirements on Secure Onboard

Requirements on Vehicle-2-X

Specification of CAN Network

Specification for CANXL driver functionality to provide additional

Specification for CANXL transceiver driver functionality to provide additional

Specification of Cellular Vehicle-2-X

required interfaces

required interfaces

Driver

Specification of a Request Manager for

Specification of a Transport Layer for

**Communication**

SAE J1939

Communication

Communication

Communication

SAE J1939

SAE J1939

Management

AUTOSAR

Initial release

Initial release

Initial release

4

AUTOSAR\_SWS\_ChineseV2XMessage Initial release

AUTOSAR\_SWS\_ChineseV2XNetwork Initial release

AUTOSAR\_SWS\_ChineseV2XSecurity Initial release

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ ChineseV2XManagement

AUTOSAR\_SWS\_ COMBasedTransformer

AUTOSAR\_SWS\_ DiagnosticLogAndTrace

AUTOSAR\_SWS\_ EthernetStateManager

EthernetSwitchDriver

AUTOSAR\_SWS\_ EthernetTransceiverDriver

AUTOSAR\_SWS\_ FlexRayARTransportLayer

AUTOSAR\_SWS\_ FlexRayISOTransportLayer

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ FlexRayStateManager

AUTOSAR\_SWS\_ FlexRayTransceiverDriver

LINTransceiverDriver

AUTOSAR\_SWS\_E2ETransformer

SAEJ1939NetworkManagement 5

23 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_SWS\_ MACsecKeyAgreement

AUTOSAR\_SWS\_

FlexRayNetworkManagement

DataDistributionService

AUTOSAR\_SWS\_ClassicPlatform-

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Communication AUTOSAR\_SWS\_COM

Specification of Ethernet Switch Driver AUTOSAR\_SWS\_

Specification of Diagnostic over IP AUTOSAR\_SWS\_DiagnosticOverIP Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface

Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRayDriver Specification of FlexRay Interface AUTOSAR\_SWS\_FlexRayInterface

Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer Specification of Large Data COM AUTOSAR\_SWS\_LargeDataCOM Specification of LIN Driver AUTOSAR\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_SWS\_LINInterface Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager

Specification of LIN Transceiver Driver AUTOSAR\_SWS\_

Specification of Module XCP AUTOSAR\_SWS\_XCP

Specification of COM Based

Specification of Data Distribution Service in Classic Platform

Specification of Ethernet State

Specification of Ethernet Transceiver

Specification of FlexRay AUTOSAR

Specification of FlexRay ISO Transport

Specification of FlexRay Network

Specification of FlexRay Transceiver

Specification of FlexRay State

Specification of MACsec Key

Specification of Module E2E

Specification of Network Management

Specification of Diagnostic Log and

Management

Message

Network

Security

Trace

Manager

Driver

Layer

Management

Manager

Agreement

Transformer

for SAE J1939

Driver

Transport Layer

Transformer

4

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ UDPNetworkManagement

AUTOSAR\_SWS\_ WirelessEthernetDriver

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ SOMEIPTransportProtocol

AUTOSAR\_SRS\_

EEPROMAbstraction

AUTOSAR\_SWS\_ FlashEEPROMEmulation

MemoryHWAbstractionLayer

Specification of PDU Router AUTOSAR\_SWS\_PDURouter

Specification of TCP/IP Stack AUTOSAR\_SWS\_TcpIp Specification of TTCAN Driver AUTOSAR\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_SWS\_TTCANInterface

Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities

Explanation of Firmware Over-The-Air AUTOSAR\_EXP\_FirmwareOverTheAir NV Data Handling Guideline AUTOSAR\_EXP\_NVDataHandling Requirements on EEPROM Driver AUTOSAR\_SRS\_EEPROMDriver

Requirements on Flash Driver AUTOSAR\_SRS\_FlashDriver Requirements on Flash Test AUTOSAR\_SRS\_FlashTest

Requirements on Memory Services AUTOSAR\_SRS\_MemoryServices Requirements on RAM Test AUTOSAR\_SRS\_RAMTest

Specification of EEPROM Driver AUTOSAR\_SWS\_EEPROMDriver Specification of Flash Driver AUTOSAR\_SWS\_FlashDriver

Specification of Flash Test AUTOSAR\_SWS\_FlashTest

Specification of EEPROM Abstraction AUTOSAR\_SWS\_

Specification of Service Discovery AUTOSAR\_SWS\_ServiceDiscovery Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor Specification of SOME/IP Transformer AUTOSAR\_SWS\_SOMEIPTransformer Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver

NetworkManagementInterface

SecureOnboardCommunication

AUTOSAR\_SWS\_V2XBasicTransport

AUTOSAR\_SWS\_V2XGeoNetworking

AUTOSAR\_SWS\_V2XManagement

WirelessEthernetTransceiverDriver

AUTOSAR\_RS\_FirmwareOverTheAir

5

24 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_SWS\_V2XDataManager Initial release

Specification of Network Management

Specification of Secure Onboard

Specification of UDP Network

Specification of Vehicle-2-X Basic

Specification of Vehicle-2-X Data

Specification of Vehicle-2-X Geo

Specification of Wireless Ethernet

Specification of Wireless Ethernet

Specification on SOME/IP Transport

Specification of Vehicle-2-X

Requirements on Firmware

Requirements on Memory Hardware

Specification of Flash EEPROM

Interface

Communication

Management

Transport

Manager

Networking

Management

Transceiver Driver

Driver

Protocol

**Memory**

Over-The-Air

Abstraction Layer

Emulation

4

AUTOSAR\_EXP\_CPSwClusterDesig-

AUTOSAR\_SRS\_HWTestManager

HWTestManagementIntegrationGuide

AUTOSAR\_SWS\_COMManager

AUTOSAR\_SWS\_HWTestManager

AUTOSAR\_SRS\_IOHWAbstraction

5

25 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

nAndIntegrationGuideline

AUTOSAR\_SRS\_ FunctionInhibitionManager

AUTOSAR\_SRS\_ SoftwareClusterConnection

AUTOSAR\_TR\_

AUTOSAR\_SWS\_ FunctionInhibitionManager

AUTOSAR\_SWS\_ SoftwareClusterConnection

Requirements on Free Running Timer AUTOSAR\_SRS\_FreeRunningTimer obsolete

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ MemoryAbstractionInterface

Specification of Memory Access AUTOSAR\_SWS\_MemoryAccess Specification of Memory Driver AUTOSAR\_SWS\_MemoryDriver Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager Specification of RAM Test AUTOSAR\_SWS\_RAMTest

Requirements on Operating System AUTOSAR\_SRS\_OS

Specification of Operating System AUTOSAR\_SWS\_OS

Specification of Time Service AUTOSAR\_SWS\_TimeService

General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral Requirements on Core Test AUTOSAR\_SRS\_CoreTest Requirements on GPT Driver AUTOSAR\_SRS\_GPTDriver Requirements on MCU Driver AUTOSAR\_SRS\_MCUDriver Specification of Core Test AUTOSAR\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_SWS\_MCUDriver

Requirements on ADC Driver AUTOSAR\_SRS\_ADCDriver Requirements on DIO Driver AUTOSAR\_SRS\_DIODriver

Requirements on ICU Driver AUTOSAR\_SRS\_ICUDriver Requirements on OCU Driver AUTOSAR\_SRS\_OCUDriver Requirements on Port Driver AUTOSAR\_SRS\_PortDriver

Requirements on Time Service AUTOSAR\_SRS\_TimeService

Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

Specification of Memory Abstraction

Explanation of CP Software Cluster Design And Integration Guideline

Requirements on Function Inhibition

Requirements on Hardware Test Manager on start up and shutdown

Requirements on Software Cluster

Specification and Integration of Hardware Test Management at start up

Specification of Communication

Specification of Function Inhibition

Specification of Hardware Test Manager on start up and shutdown

Specification of Software Cluster

Requirements on I/O Hardware

Connection module

Interface

**System Services**

Connection module

and shutdown

Manager

Manager

**MCAL**

**IO**

Abstraction

Manager

4

AUTOSAR\_EXP\_MacroEncapsula-

tionofInterpolationCalls

AUTOSAR\_SWS\_EFXLibrary

AUTOSAR\_SWS\_IFXLibrary

AUTOSAR\_SWS\_MFXLibrary

AUTOSAR\_SWS\_IFLLibrary

AUTOSAR\_SWS\_MFLLibrary

AUTOSAR\_SWS\_E2ELibrary

SAEJ1939DiagnosticCommunication

DiagnosticCommunicationManager

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ DiagnosticEventManager

AUTOSAR\_EXP\_ FunctionalSafetyMeasures

AUTOSAR\_EXP\_

CDDDesignAndIntegrationGuideline 5

26 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Manager

Requirements on Watchdog Driver AUTOSAR\_SRS\_WatchdogDriver Safety Use Case Example AUTOSAR\_EXP\_SafetyUseCase Specification of Watchdog Driver AUTOSAR\_SWS\_WatchdogDriver Specification of Watchdog Interface AUTOSAR\_SWS\_WatchdogInterface Specification of Watchdog Manager AUTOSAR\_SWS\_WatchdogManager

Basic Software UML Model AUTOSAR\_MOD\_BSWUMLModel

AUTOSAR\_SWS\_ BSWMulticoreLibrary

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ IOHardwareAbstraction

Requirements on PWM Driver AUTOSAR\_SRS\_PWMDriver Specification of ADC Driver AUTOSAR\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_SWS\_DIODriver

Specification of ICU Driver AUTOSAR\_SWS\_ICUDriver Specification of OCU Driver AUTOSAR\_SWS\_OCUDriver Specification of Port Driver AUTOSAR\_SWS\_PortDriver Specification of PWM Driver AUTOSAR\_SWS\_PWMDriver

Requirements on Libraries AUTOSAR\_SRS\_Libraries

Specification of Bit Handling Routines AUTOSAR\_SWS\_BFXLibrary Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

Specification of I/O Hardware

Macro Encapsulation of Interpolation

Specification of Extended Fixed Point

Specification of Basic Software

Specification of Fixed Point Interpolation Routines

Specification of Fixed Point Math

Specification of Floating Point Math

Specification of SW-C End-to-End Communication Protection Library

Specification of a Diagnostic Communication Manager for SAE

Specification of Diagnostic Communication Manager

Specification of Diagnostic Event

Overview of Functional Safety Measures in AUTOSAR

Complex Driver design and integration

Specification of Floating Point Interpolation Routines

Abstraction

**Libraries**

Routines

Routines

Routines

**Diagnostics**

J1939

Manager

**BSW General**

guideline

**Safety**

Multicore Library

Calls

obsolete

4

AUTOSAR\_EXP\_ErrorDescription

ApplicationLevelErrorHandling

InterruptHandlingExplanation

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_SWS\_BSWGeneral

BSWUMLModelModelingGuide

LayeredSoftwareArchitecture

BSWModuleDescriptionTemplate

AUTOSAR\_TR\_FrancaIntegration

BSWModuleDescriptionTemplate

DiagnosticExtractTemplate

SoftwareComponentTemplate

SoftwareComponentTemplate

ECUConfigurationParameters

5

27 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

DiagnosticExtractTemplate

BSWDistributionGuide

AUTOSAR\_TR\_

AUTOSAR\_SWS\_ CommunicationStackTypes

Requirements on AUTOSAR Features AUTOSAR\_RS\_Features obsolete

AUTOSAR\_TPS\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_ ECUResourceTemplate

AUTOSAR\_RS\_

AUTOSAR\_MOD\_

Specification of Bulk NvData Manager AUTOSAR\_SWS\_BulkNvDataManager

Long Name File Name Life cycle changes

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_

Description of the AUTOSAR standard

Explanation of Interrupt Handling within

Modeling Guidelines of Basic Software

Specification of Communication Stack

**Methodology and Templates** Basic Software Module Description

Integration of Franca IDL Software Component Descriptions

Requirements on Basic Software Module Description Template

Requirements on ECU Resource

Requirements on Software Component

Specification of ECU Configuration

Parameters (XML)

Requirements on Diagnostic Extract

Guide to BSW Distribution AUTOSAR\_EXP\_

Layered Software Architecture AUTOSAR\_EXP\_

Virtual Functional Bus AUTOSAR\_EXP\_VFB

Diagnostic Extract Template AUTOSAR\_TPS\_

Methodology for Classic Platform AUTOSAR\_TR\_Methodology

Modeling Show Cases Examples AUTOSAR\_EXP\_ModelingShowCases Modeling Show Cases Report AUTOSAR\_TR\_ModelingShowCases

Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

Requirements on System Template AUTOSAR\_RS\_SystemTemplate

Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

Software Component Template AUTOSAR\_TPS\_

List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes Specification of Standard Types AUTOSAR\_SWS\_StandardTypes

Explanation of Error Handling on

General Requirements on Basic

General Specification of Basic

errors

Application Level

Software Modules

Software Modules

EA UML Model

Types

**General**

Template

Template

Template

Template

AUTOSAR

4

Long Name File Name Life cycle changes

AUTOSAR\_TPS\_ ECUResourceTemplate

AUTOSAR\_TR\_

GeneralBlueprintsSupplement

ModeManagementGuide

AUTOSAR\_SRS\_RTE

AIDesignPatternsCatalogue

AUTOSAR\_EXP\_AIADASAndVMC

AIOccupantAndPedestrianSafety

AUTOSAR\_EXP\_AIChassis

AIHMIMultimediaAndTelematics

AUTOSAR\_EXP\_AIPowertrain

AUTOSAR\_RS\_SWCModeling

AIMeasurementCalibrationDiagnostics

5

28 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_EXP\_AIBodyAndComfort

AISpecificationExamples

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_

AUTOSAR\_TR\_

AUTOSAR\_SWS\_ CryptoServiceManager

AUTOSAR\_SWS\_BSWModeManager

Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

System Template AUTOSAR\_TPS\_SystemTemplate

Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

Guide to Mode Management AUTOSAR\_EXP\_

Specification of RTE Software AUTOSAR\_SWS\_RTE

Application Design Patterns Catalogue AUTOSAR\_TR\_

Application Interface Examples AUTOSAR\_MOD\_

Application Interfaces User Guide AUTOSAR\_EXP\_AIUserGuide

SW-C and System Modeling Guide AUTOSAR\_TR\_SWCModelingGuide

Requirements on Crypto Stack AUTOSAR\_SRS\_CryptoStack Specification of Crypto Driver AUTOSAR\_SWS\_CryptoDriver Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface

Specification of ECU Resource

Supplementary material of general

Specification of Basic Software Mode

Explanation of Application Interface of AD/ADAS vehicle motion control

Explanation of Application Interfaces of Occupant and Pedestrian Safety

Explanation of Application Interfaces of the Body and Comfort Domain

Explanation of Application Interfaces of

Explanation of Application Interfaces of the HMI, Multimedia and Telematics

Explanation of Application Interfaces of the Powertrain Engine Domain

Requirements on SW-C and System

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

XML Specification of Application

Specification of Crypto Service

blueprints for AUTOSAR

Requirements on Runtime

**Application Interfaces**

Systems Domain

the Chassis Domain

Domain

Modeling

Interfaces

**Crypto**

Manager

**Mode Management**

Template

Manager

Environment

**RTE**

4

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ TimeSyncOverEthernet

AUTOSAR\_SWS\_ TimeSyncOverFlexRay

AUTOSAR\_RS\_

AUTOSAR\_SWS\_

UtilizationOfCryptoServices

SynchronizedTimeBaseManager

AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR\_EXP\_ClassicPlatformARTI

AUTOSAR\_SWS\_ClassicPlatformARTI

ClassicPlatformDebugTraceProfile

IntrusionDetectionSystemManager **Table 3.1: Specification Overview**

29 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Key Manager AUTOSAR\_SWS\_KeyManager

Utilization of Crypto Services AUTOSAR\_EXP\_

**Global Time**

over CAN

over Ethernet

over FlexRay

Components

Interface

**Security**

System Manager

**SWArch**

Specification of Synchronized Time-Base Manager

Specification of Time Synchronization

Specification of Time Synchronization

Specification of Time Synchronization

Explanatory Document for usage of AUTOSAR RunTimeInterface

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Specification of AUTOSAR Run-Time

Specification of Intrusion Detection

EXP [4.17](#page-37-1)

<span id="page-29-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

988 Explanation of Application Interface of AD/ADAS vehicle motion

Therefore no support for this service is planned.

control

**SWS)**

prioritization.

tents.

Document UID

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

<span id="page-29-1"></span>**4.1 Specification of Diagnostic Communication Manager (UID 18,**

The Dcm module does not provide any diagnostic multi-channel capabilities. This means that parallel requests of a tester addressed to different independent functionalities cannot be processed by a single Dcm module. Furthermore, the concept currently implemented does not take more than one instance of a Dcm module residing in one ECU into account. As the legislator requires that emission-related service requests according to ISO 15031-5 [2] shall be processed prior to any enhanced diagnostic requests, the Dcm module provides a protocol switching mechanism based on protocol

• UDS Service AccessTimingParameter (0x83) is not supported by the ISO standards in CAN and LIN. Also, it is not planned to support this service with FlexRay.

30 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

 Specification of Diagnostic Communication Manager SWS [4.1](#page-29-1) Specification of NVRAM Manager SWS [4.2](#page-31-0) Specification of LIN Driver SWS [4.3](#page-32-0) Specification of ECU State Manager SWS [4.4](#page-32-1) Specification of CAN State Manager SWS [4.5](#page-33-0) Specification of Basic Software Mode Manager SWS [4.6](#page-33-1) Specification of Module XCP SWS [4.7](#page-33-2) Specification of UDP Network Management SWS [4.8](#page-33-3) Specification of Synchronized Time-Base Manager SWS [4.9](#page-34-0) Specification of Ethernet Driver SWS [4.10](#page-35-0) Specification of Ethernet Transceiver Driver SWS [4.11](#page-35-1) Guide to BSW Distribution EXP [4.12](#page-35-2) Specification of Time Synchronization over CAN SWS [4.13](#page-35-3) Specification of Time Synchronization over FlexRay SWS [4.14](#page-36-0) Specification of Time Synchronization over Ethernet SWS [4.15](#page-36-1) Specification of Key Manager SWS [4.16](#page-37-0)

AUTOSAR CP R22-11

Reference

• Subfunction onComparisionOfValues of Service ResponseOnEvent is not sup-

• Subfunction onTimerInterrupt of Service ResponseOnEvent is not supported in

• UDS Service SecuredDataTransmission (0x84) is not supported in the current

• The Dcm SWS does not cover any SAE J1939 related diagnostic requirements.

• Due to DEM limitation, the diagnostic service \$19 05 is limited to the OBD leg-

• Management of IOControl service without InputOutputControlParameter in re-

• The length of controlState parameter in IOControl request and response has to be of same size (due to the one configuration parameter DcmDspDataByteSize)

• The user optional parameter DTCSettingControlOptionRecord in the ControlDTCSetting request is only supported if it corresponds to a groupOfAllDTCs(0xFFFFFF) value. In other cases, it has to be managed in a vendor

• The handling of infrastructure errors reported by the RTE during DCM/DEM <- > SW-C interactions is missing from the SWS and might have to be taken into

• DID range feature cannot be applied for services DynamicallyDefineDataIdenti-

• PeriodicTransmission is not possible on FlexRay, as ISO 14229-4 demands header information (address information (source and target address) and FPL (Frame Payload length)). This information cannot be filled with the specified con-

• The specification of the transformer for intra ecu communication between the Dcm module and the NvBlockSoftwareComponentType is not standardized in the current AUTOSAR release. For this scenario custom transformers implemented by a complex driver can be used. To elaborate on this the responsible stakeholder (usually the OEM) needs to specify the custom transformer from a

31 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Same layout of a DID which is used in RDBI, WDBI or IOCBI services

• Only the ControlDTCSetting sub-functions 0x01 and 0x02 are supported.

• The ROE ServiceToRespondTo does not support PageBuffering

fier, ReadDataByPeriodicIdentifier and InputOutputControlById

• AUTOSAR Dcm is not intended to be used in the bootloader

ported in the current release.

the current release.

islative freeze frame.

specific implementation.

cept of IF interface.

quest and response is not supported

account by implementers if they need it.

• ROE only supports sub-function listed in Table 2

• The Dcm does not support DLT for ROE

release.

behavioral point of view in a separate document (this might include definition of byte-ordering or alignment). If there is the necessity to define transformer specific attributes in the model this can be done using special data groups in UserDefined-TransformationDescription and UserDefinedTransformationISignalProps. For the configuration of this scenario, a DataPrototypeMapping shall exist for the affected SenderReceiverInterfaces of the Dcm module and the NvBlockSoftwareComponentType which refers to a DataTransformation in the role firstToSecondData-Transformation. This DataTransformation shall reference exactly one TransformationTechnology in the role transformerChain with the transformerClass attribute set to "serializer" and may compose a UserDefinedTransformationDescription in

• In certain situations, the Dcm module is capable to process diagnostic requests in parallel. This possibility is explicitly limited of OBD in parallel to UDS protocol processing. No other protocol combination can be processed in parallel. Particularly the use case of parallel processing of two or more UDS protocol requests or

• For UDS service 0x29, the Dcm supports only the sub-functions for PKI. Authen-

• For UDS service 0x29, secure diagnostic communication with Diffie-Hellmann

• For UDS service 0x29, the Dcm does not support NRC 'Certificate verification

• AUTOSAR PduR architecture allows the use of streaming protocols. As diagnostic protocols do not use streaming protocols, the Dcm does not support it either and therefore the Dcm StartOfReception with TpSduLength equal to zero is not

• The Dcm has a different order of NRCs for UDS service 0x36. The ISO14229-1 [1] defined NRC order for that service would require further APIs that would make the overall service processing more complicated. Details can be found in chapter

Limitations are given mainly by the finite number of "Block Management Types" and their individual treatment of NV data. These limits can be reduced by an enhanced user defined management information, which can be stored as a structured part of

32 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-31-0"></span>**4.2 Specification of NVRAM Manager (UID 33, SWS)**

∗ The Dcm supports only selected subset of functionality according to ISO 14229-1:2020 [8]. Unless explicitly stated the Dcm follows the ISO

the role transformationDescription.

key exchange is not supported.

14229-1:2013 [1].

**–** Invalid Content'.

failed

supported.

7.6.2.21

WWH-OBD and UDS protocols is not supported.

tication via challenge response is not supported.

the real NV data. In this case the user defined management information has to be

Only one LIN channel of an ECU is allowed to connect to a particular LIN cluster. Unless there are unused (not connected) channels in the ECU, the number of LIN

[SWS\_Lin\_00045] dOne LIN driver provides access to one LIN hardware unit type (simple UART or dedicated LIN hardware) that may consist of several LIN

[SWS\_Lin\_00201] dFor different LIN hardware units a separate LIN driver needs to be implemented. It is up to the implementer to adapt the driver to the different instances

[SWS\_Lin\_00177] dIn case several LIN driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be modified such that no two definitions with the same name are generated. The name shall be extended according to SRS\_BSW\_00347 with a Vendor Id (needed to distinguish LIN drivers from different vendors) and a Vendor specific name (needed to distinguish different hardware units implemented by one Vendor): <Module abbrevia-

The LIN Interface is responsible for calling the correct function. The necessary information shall be given in an XML file during configuration. See [8] for description how

Rationale: The shutdown target OFF can only be reached using ECU special hardware (e.g., a power hold circuit). If this hardware is not available, this specification proposes

33 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-32-1"></span>**4.4 Specification of ECU State Manager (UID 78, SWS)**

to issue a reset instead. Other default behaviors are permissible, however.

ECUs cannot always be switched off (i.e., zero power consumption).

interpreted and handled by the application at least.

channels is equal to the number of LIN clusters.

tion><Vendor Id><Vendor specific name>.c()

the LIN Interface handles several LIN drivers.

Driver scope

channels.c(SRS\_BSW\_00347)

of similar LIN channels.c()

<span id="page-32-0"></span>**4.3 Specification of LIN Driver (UID 72, SWS)**

<span id="page-33-0"></span>**4.5 Specification of CAN State Manager (UID 253, SWS)**

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e., LIN or FlexRay) are not supported.

<span id="page-33-1"></span>**4.6 Specification of Basic Software Mode Manager (UID 313, SWS)**

• The SET\_DAQ\_ID command according to the XCP CAN Transport Layer Speci-

• Currently, the AUTOSAR RTE does not offer APIs for direct communication with

• For further details concerning the supported feature set, please refer to [13]

<span id="page-33-3"></span>**4.8 Specification of UDP Network Management (UID 414, SWS)**

One NM-Cluster can have only one instance of UdpNm in one node.

• One instance of UdpNm is associated with only one NM-Cluster in one network.

• One instance of UdpNm is associated with only one network within the same

[SWS\_UdpNm\_00131] dThe AUTOSAR UdpNm algorithm shall support up to 250

Note: The AUTOSAR UdpNm algorithm can support an arbitrary number of nodes per NM-cluster (even more than default 250 nodes per cluster, if necessary) - it is only a matter of configuration, since the upper limit is not fixed and depends on the tradeoff between response time, fault-tolerance and resulted bus load configured for the AUTOSAR UdpNm coordination algorithm. This might depend on the physical layer

34 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• NAX is only configurable through the ASAM configuration file A2L.

Maximum one instance of the BSW Mode Manager may be used within a partition.

<span id="page-33-2"></span>**4.7 Specification of Module XCP (UID 412, SWS)**

The following XCP features are currently out of scope:

XCP

Please note:

ECU.

used.

nodes per NM-Cluster by default.c()

fication is not part of the AUTOSAE XCP module

For the communications bus LIN, no ASAM XCP is specified.

• UdpNm is only applicable for TCP/IP based systems.

<span id="page-34-0"></span>**4.9 Specification of Synchronized Time-Base Manager (UID 421,**

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the StbM considers only the case when the targeted OS ScheduleTable is explicitly synchronized. The implicit synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to the Specification of Operating System (SWS OS). Thus, when talking in the following about

The StbMSynchronizedTimeBaseIdentifier range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers).

The Synchronized Time-Base Manager does not deal with mode switches during run-

Post-build configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to StbMIsSystemWide-

• Errors, which occurred during Global Time establishment, and which are not caused by the module itself (e.g., loss of FlexRay global time is a FlexRay is-

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter counterValue and the OS internal counter is higher than the tolerance range of affected expiry points. Dealing with this exception is an OS issue, not an issue of the Synchronized Time-Base Man-

35 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

sue and is not an issue of the Synchronized Time-Base Manager).

• Errors, which occurred during interaction with customers.

synchronization of OS ScheduleTables, always the explicit one is meant.

The ID range will however be reassigned to new features in the next release.

**SWS)**

**OS ScheduleTable**

**Mode switches**

**Configuration**

**Out of scope**

GlobalTimeMaster).

time.

ager.

**Synchronized Time Base Identifier**

Legacy applications will then no longer be supported.

<span id="page-35-0"></span>**4.10 Specification of Ethernet Driver (UID 430, SWS)**

cution. The execution must not be pre-empted by itself.

<span id="page-35-2"></span>**4.12 Guide to BSW Distribution (UID 631, EXP)**

mission Control Protocol (TCP).

dardized.

**SWS)**

mentioned in subsection 2.5.8.

It is not possible to transmit data which exceeds the available buffer size of the used controller. Longer data has to be transmitted using the Internet Protocol (IP) or Trans-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behavior.

<span id="page-35-1"></span>**4.11 Specification of Ethernet Transceiver Driver (UID 431, SWS)**

The Ethernet Transceiver Driver module is only able to handle a single thread of exe-

The support for Basic Software Allocation in AUTOSAR is currently limited to backward compatible changes (with respect to AUTOSAR 4.0.3). This currently results in the

• BSW functional clusters and their AUTOSAR BSW Cluster Interface are not stan-

Since CONC 691 is still draft, this also applies to the properties of the Mem driver

<span id="page-35-3"></span>**4.13 Specification of Time Synchronization over CAN (UID 674,**

• The Time Base in the SYNC and OFS messages is limited to 32 bit, wherefore

• Time Masters, Time Gateways and Time Slaves shall work with a Time Base

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

• The authentication protection mechanism of the time is not supported on classic

• The authentication protection mechanism is complex to achieve on classic CAN busses due to payload limitation and any solution incorporated will leave the se-

36 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

the maximum supported time value is 4294967295 seconds (2<sup>32</sup>-1).

reference clock with a worst-case accuracy of 2µs.

curity vulnerabilities (e.g., cryptographic attacks, DoS).

CAN busses, due to below reasons.

following restrictions, which may not apply to future releases of AUTOSAR:

• Communication between master and satellites is not standardized.

• Today's ECUs in vehicle E/E architecture supports both classic CAN and CanFD

<span id="page-36-0"></span>**4.14 Specification of Time Synchronization over FlexRay (UID 675,**

• Time Masters, Time Gateways and Time Slaves shall work with a Time Base

• The Time Base in the OFS messages is limited to 32 bit, wherefore the maximum

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

<span id="page-36-1"></span>**4.15 Specification of Time Synchronization over Ethernet (UID**

• No support of Announce and Signaling messages, like specified in [4, IEEE 802.1

• The reception of a Pdelay\_Req is not taken as a pre-condition to start with the

• The Rate Correction will be performed by the StbM, (refer to [2]) based on Sync messages, which does not require the Pdelay mechanism, though the IEEE Standard mandates to calculate the rate correction based on Pdelay messages. This is considered to be a deviation from the IEEE-Standard, but it is considered to be interoperable. For some applications, for example, for Audio/Video, it might be necessary to use Pdelay based Rate Correction performed by EthTSyn itself,

• The Time Validation use case (Time Validation enabled) requires that the Pdelay measurement appears for a higher layer Validation application as if it was performed with timestamps from that Global Time Base that needs to be validated. The relevant timestamps are therefore mapped to the local instance of that Global Time. This is not considered to be a deviation from the IEEE-Standard, as no restrictions on the on-wire timestamps arise, i.e., one can still put Virtual Local Time into the PTP messages for each and every Pdelay measurement; only the

• No support of BMCA protocol, like specified in [4, IEEE 802.1 AS].

which is optional and not considered by this specification.

corresponding instances of Global Time must be made available.

37 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

reference clock with a worst-case accuracy of 2µs.

supported time value is 4294967295 seconds (2<sup>32</sup>-1).

• No support of securing the messages of PDelay protocol.

channels.

**SWS)**

**676, SWS)**

transmission of Sync messages.

AS].

• EthTSyn will not maintain the Ethernet HW clock but may use it as a source for

• While [4, IEEE 802.1 AS] states, that IEEE 802.1AS messages shall not have a VLAN tag nor a priority tag, EthTSyn would allow Time Synchronization on VLANs under the condition, that the switch HW supports forwarding of reserved

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

• While multidrop topology is used, pDelay measurement are not supported and

The Key Management module shall be used with a Crypto Service Manager and its

<span id="page-37-1"></span>**4.17 Explanation of Application Interface of AD/ADAS vehicle mo-**

The logical architectures proposed do not restrict the development or products of com-

38 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

multicast address using the range of 01:80:C2:00:00:00 .. 0F.

• No support of securing the messages of PDelay protocol.

<span id="page-37-0"></span>**4.16 Specification of Key Manager (UID 907, SWS)**

**tion control (UID 988, EXP)**

panies or organizations participating in AUTOSAR.

Only a single KeyElement (with ID = 1) per CsmKey is currently supported.

the Virtual Local Time.

shall be set to static value.

underlying modules.

• Usage options for SensorActuator-Pattern

• Modified compatibility for client server entries

• Editorial changes

• Minor corrections • Editorial changes

• Rework of ROE

Application

description

• No content changes

• No content changes

• No content changes

• No content changes

• Editorial changes:

R22-11 supersedes R21-11

files hierarchy of a CDD module

and PDU counter error handling

• Add definition of PLN2 and VMC1

• Improvement of environmental condition

• Revision of Functional description of ADAS

• Add Appendix A and revision of Appendix B

• minor corrections / clarifications / editorial changes

• Revision of ADAS Manager functions and function

• Minor corrections / clarifications / editorial changes

• Document converted from Word to LaTeX. • Document structure adjusted to the standard.

• Document Status changed to obsolete

<span id="page-38-0"></span>**5 Release history**

<span id="page-38-1"></span>**5.1 Release R22-11**

Explanation of Application Interface of AD/ADAS vehicle

Explanation of Application Interfaces of Occupant and

Explanation of Application Interfaces of the Body and

Explanation of Application Interfaces of the Powertrain

Explanation of Application Interfaces of the HMI, Multimedia

Explanation of CP Software Cluster Design And Integration

Pedestrian Safety Systems Domain

motion control

Comfort Domain

Engine Domain

Guideline

and Telematics Domain

Name Specification history entry

Application Interfaces User Guide • No content changes

Application Design Patterns Catalogue • Table for interface definitionsintroduced

Basic Software Module Description Template • Added constraints for Lower Multiplicity

Classic Platform Release Overview • Release Life Cycle Status: R22-11 is in Evolution,

Complex Driver design and integration guideline • Update of the figure which describes the header

Description of the AUTOSAR standard errors • Removed the description of PDU replication error

Diagnostic Extract Template • Support for nested data structures

Explanation of Application Interfaces of the Chassis Domain • No content changes

Explanation of Error Handling on Application Level • No content changes.

Explanation of Firmware Over-The-Air • No content changes Explanation of Interrupt Handling within AUTOSAR • No content changes

5

39 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

development error table (SRS\_BSW\_00385, SRS\_

• Older requirements set to valid (were draft before) • New (ARTI related) requirement (SRS\_BSW\_

• Minor corrections / clarifications / editorial changes;

• Changed Document Status from Final to published

• Deprecated compiler abstraction • Minor corrections and updates

BSW\_00386, SRS\_BSW\_00490)

• Add Security events chapter

• Editorial Changes

• Editorial Changes

for China • Editorial changes

• Added CAN XL

BSWUMLModel

tagged values

bitfields

00016

5

40 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

For details please refer to the ChangeDocumentation

related ComM and NM handling

Manager, MACsec, CAN XL, DDS,

• Added Vehicle-2-X Data Manager • Added MACsec Key Agreement

• Added Data Distribution Service • Added Chinese Vehicle-2-X

• Secured Time Synchronization, Vehicle-2-X Support

• added appendix with all supported stereotypes and

• clarified and simplified modeling of bitrange in

• Updated "supporting material" for RS\_BSWMD\_

00495)

4

General Requirements on Basic Software Modules • Clarifications related to security events and

General Specification of Transformers • Removed section 8.2.1 Std\_TransformerForward

Layered Software Architecture • Incorporated new concepts for Vehicle-2-X Data

Guide to BSW Distribution • Updated multicore type for CanXL and Wdg Guide to Mode Management • Added explanatory content for rework of PNC

Name Specification history entry

General Requirements on SPAL • No content changes

Integration of Franca IDL Software Component Descriptions • No content changes

Macro Encapsulation of Interpolation Calls • No content changes

Modeling Show Cases Report • No content changes NV Data Handling Guideline • No content changes Overview of Functional Safety Measures in AUTOSAR • No content changes Requirements on ADC Driver • No content changes Requirements on AUTOSAR Features • Updated to C9

Requirements on Basic Software Module Description

Template

List of Basic Software Modules • Removed Compiler Abstraction

Methodology for Classic Platform • Deprecate compiler abstraction

Modeling Guidelines of Basic Software EA UML Model • described adapted package structure in

General Specification of Basic Software Modules • Removed compiler abstraction

Explanatory Document for usage of AUTOSAR

RunTimeInterface

• Minor corrections / clarifications / editorial changes

schedulables, VFB tracing hooks and BSW module

• Made FS\_HTMSS\_00001 as dependency instead of

• Added requirements for tracing runnables,

• Remove superfluous requirement

entries/exits.

• Editorial changes

uptrace

4

Requirements on Crypto Stack • Add support of certificate formats CVC and X.509

Requirements on Gateway • Added support for Data Distribution Service (DDS)

Requirements on I-PDU Multiplexer • Fixed number of possible multiplexed PDUs

5

41 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Name Specification history entry Requirements on BSW Modules for SAE J1939 • No content changes Requirements on Bus Mirroring • Support for CAN XL

Requirements on Chinese Vehicle-2-X Communication • Initial release Requirements on Communication • Editorial changes Requirements on Core Test • No content changes

Requirements on Debugging, Tracing and Profiling support

Requirements on Hardware Test Manager on start up and

of AUTOSAR Components

shutdown

Requirements on CAN • CanXL requirements were added

Requirements on Diagnostic Extract Template • Support for nested data structures

Requirements on DIO Driver • No content changes Requirements on ECU Configuration • No content changes Requirements on ECU Resource Template • Editorial changes Requirements on EEPROM Driver • No content changes Requirements on Ethernet Support in AUTOSAR • Introduction of CAN XL Requirements on Firmware Over-The-Air • No content changes Requirements on Flash Driver • No content changes Requirements on Flash Test • No content changes Requirements on FlexRay • No content changes Requirements on Free Running Timer • Document set to obsolete Requirements on Function Inhibition Manager • No content changes

Requirements on GPT Driver • No content changes

Requirements on I/O Hardware Abstraction • No content changes Requirements on ICU Driver • No content changes

Requirements on Libraries • No content changes Requirements on LIN • No content changes Requirements on MCU Driver • No content changes

**–** SRS\_MemHwAb\_14034 **–** SRS\_MemHwAb\_14035 **–** SRS\_MemHwAb\_14036 **–** SRS\_MemHwAb\_14037 **–** SRS\_MemHwAb\_14038 **–** SRS\_MemHwAb\_14039 **–** SRS\_MemHwAb\_14040 **–** SRS\_MemHwAb\_14041 **–** SRS\_MemHwAb\_14042 **–** SRS\_MemHwAb\_14043 **–** SRS\_MemHwAb\_14044 **–** SRS\_MemHwAb\_14045 **–** SRS\_MemHwAb\_14046 **–** SRS\_MemHwAb\_14047 **–** SRS\_MemHwAb\_14048 **–** SRS\_MemHwAb\_14049 **–** SRS\_MemHwAb\_14050 **–** SRS\_MemHwAb\_14051 **–** SRS\_MemHwAb\_14052 **–** SRS\_MemHwAb\_14053 **–** SRS\_MemHwAb\_14054 **–** SRS\_MemHwAb\_14055 **–** SRS\_MemHwAb\_14056 **–** SRS\_MemHwAb\_14057

• Removed "DRAFT"-tag from SRS\_ModeMgm\_

Software Cluster to Application Software Cluster

4

Name Specification history entry

Requirements on Memory Services • No content changes

Requirements on Module XCP • No content changes Requirements on OCU Driver • No content changes

Requirements on Port Driver • Editorial Changes Requirements on PWM Driver • No content changes Requirements on RAM Test • No content changes

Requirements on Secure Onboard Communication • No content changes

Requirements on Software Component Template • No content changes. Requirements on SPI Handler/Driver • No content changes Requirements on SW-C and System Modeling • No content changes Requirements on System Template • Updated RS\_SYST\_00042

Requirements on Mode Management • Rework of PNC related ComM and NM handling

Requirements on Operating System • Narrowed scope to cores running AUTOSAR OS

Requirements on Runtime Environment • Removed Support for Compiler Abstraction

Requirements on Software Cluster Connection module • fixed the terminology by rephrasing Applicative

5

42 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

09249

• Editorial Changes

Requirements on Memory Hardware Abstraction Layer • Set items from draft to valid:

4

Requirements on Vehicle-2-X Communication • Added concept for V2X Data Manager, V2X Remote

Access Layer

• No content changes

• Initial release

• Initial release

• Clarification of the role of SwBaseType

• Clarification of LampStatus in DM1

• Limited retransmission of messages

• Introduced ARTI macro with several event

BswMWdgMRequestPartitionReset

• Introduced ARTI class for tracing RTE API and BSW

• Splitted "arti.h" in module depending header files

• Reworked APIs to make use of Atomic Datatypes

• SWS\_Bfx\_91002, SWS\_Bfx\_00134, SWS\_Bfx\_ 00135, SWS\_Bfx\_91003, SWS\_Bfx\_00137, SWS\_ Bfx\_91004, SWS\_Bfx\_00139, SWS\_Bfx\_91005 and

• Minor corrections / clarifications / editorial changes

• Fixed ACK code for DM19

TPS\_STDT\_00042

parameters

• Editorial Changes

• Cleaned up library

SWS\_Bfx\_00141

• Editorial changes

API

• minor corrections / clarifications / editorial changes

Name Specification history entry Requirements on Time Service • No content changes Requirements on Transformer • No content changes Requirements on TTCAN • Editorial changes

Requirements on Watchdog Driver • No content changes Safety Use Case Example • No content changes

Specification of a Request Manager for SAE J1939 • No content changes

Specification of a Transport Layer for SAE J1939 • Fixed not applicable SWS items

Specification of AUTOSAR Run-Time Interface • Corrected Error Classification

Specification of Basic Software Mode Manager • Removal of obsolete event request

Specification of Basic Software Multicore Library • Introduced BMC Atomic Datatypes

Specification of CAN Driver • CanXL requirements were added

5

43 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Bit Handling Routines • New Functions added:

Specification of Bulk NvData Manager • editorial changes Specification of Bus Mirroring • Support for CAN XL

Specification of CAN Interface • CAN XL Support

Specification of ADC Driver • SWS\_ADC\_00460 editorially adapted according to

Specification and Integration of Hardware Test Management

Specification for CANXL driver functionality to provide

Specification for CANXL transceiver driver functionality to

Specification of a Diagnostic Communication Manager for

at start up and shutdown

SAE J1939

additional required interfaces

provide additional required interfaces

Software Component Template • Support for service discovery

• Minor corrections / clarifications / editorial changes

"ReworkOfPNCrelatedComMandNM handling

• Introduced validation findings of concept "VNSM

• Add support for custom service and related API

• Updated CRYPTO\_E\_PARAM\_HANDLE to CRYIF\_

• Removed return values after reporting Det errors

• Removal of certificate functionality (moved to KeyM and replaced by CsmCustom services)

for vendor customized security services.

• Removed obsolete marked requirements of concept "ReworkOfPNCrelatedComMandNM handling (part1/part2)" and "EthernetWakeOnDataLine

4

• Improved traceability

error

(part2)"

(part1)"

(part1)"

NA\_00999

•

Crypto\_KeyElementSet API

E\_PARAM\_HANDLE

• Editorial changes

• Editorial Changes

00999

ComTxModeTimePeriod

Specification of CAN Network Management • Fixes for Partial Networking and PNC Shutdown

Specification of CAN Transport Layer • Clarification of PduR result value in case of transmit

Specification of CAN State Manager • ComTxModeTimePeriodFactor replaced with

Name Specification history entry

Specification of Cellular Vehicle-2-X Driver • Initial release Specification of Chinese Vehicle-2-X Management • Initial release Specification of Chinese Vehicle-2-X Message • Initial release Specification of Chinese Vehicle-2-X Network • Initial release Specification of Chinese Vehicle-2-X Security • Initial release Specification of COM Based Transformer • No content changes

Specification of CAN Transceiver Driver • Added support for CanXL

Specification of Communication • Removed obsolete elements

Specification of Communication Manager • Introduced validation findings of concept

Specification of Communication Stack Types • Removed reference to CompilerAbstraction Specification of Core Test • Changed SWS\_CorTst\_00999 to SWS\_CorTst\_

Specification of Crypto Interface • Added CRYPTO\_CUSTOM service

Specification of Data Distribution Service in Classic Platform • Initial release

Specification of CRC Routines • Minor corrections / clarifications / editorial changes Specification of Crypto Driver • Clarification on handling the Key state during

Specification of Crypto Service Manager • New Feature: Addition of the CsmCustom service

Specification of Default Error Tracer • Added not applicable requirement SWS\_Det\_NA\_

5

44 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

multi-dimensional arrays and arrays with complex

• minor corrections / clarifications / editorial changes;

• Update RoE to match latest ISO 14229-1

GetNumberOfFreezeFrameRecords

• Rename DemDebounceTimeBaseClass to DemDebounceTimeBasedClass • Rename DemDebounceTimeBaseRef to DemDebounceTimeBasedClassRef • Add API Dem\_ResetMonitorStatus

• Added Privacy flags and message tags

• Added origin flag to EcucContainerDef

Definition UML model is expressed

• Minor content changes, clarifications

trees that include references

• Improved description how optionality of containers, parameters and references in the Ecuc Parameter

• Clarified semantic of multiple aggregated container

• Changed SWS\_EthIf\_00498 and SWS\_EthIf\_00504

For details please refer to the ChangeDocumentation

• Support J1979-02 use case

4

Specification of Diagnostic Communication Manager • Diagnostic Extract shall be completed to describe

Specification of Diagnostic Event Manager • Add Interface Intrusion Detection System Manager

Specification of DIO Driver • Minor corrections / clarifications / editorial changes Specification of ECU Configuration • Clarified usage of apiServicePrefix for Xfrm module

Specification of Diagnostic Log and Trace • Added DltProtocolVersion Parameter

Specification of Diagnostic over IP • No content changes

Specification of ECU Resource Template • No content changes

Specification of Ethernet Driver • Entrency limitation

Specification of ECU State Manager • Added uptraces to SRS document

Specification of Ethernet Interface • Migration from word document to

Specification of EEPROM Abstraction • Removal of obsolete items from R21-11

Specification of EEPROM Driver • Proper implementation of TPS\_STDT\_00042

5

45 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

data types

• Handling of Dem\_

• Editorial changes

defintions

• Editorial changes

• Editorial changes

• CellularV2x (V2X for China)

• LaTex

to Valid • New chapters for:

• CAN-XL • MACSec

• Editorial changes

Name Specification history entry

• Removal of obsolete items

**–** SWS\_EthSM\_00216 **–** SWS\_EthSM\_00217 **–** SWS\_EthSM\_00220 **–** ECUC\_EthSM\_00110

• Implemented Derterministic Communication with

00435, SWS\_Efx\_00412, SWS\_Efx\_10001, SWS\_ Efx\_10002, SWS\_Efx\_10003, SWS\_Efx\_10004, SWS\_Efx\_10005, SWS\_Efx\_00423, SWS\_Efx\_ 10006, SWS\_Efx\_10007, SWS\_Efx\_10008, SWS\_ Efx\_10009, SWS\_Efx\_10010, SWS\_Efx\_00426, SWS\_Efx\_00434, SWS\_Efx\_10015, SWS\_Efx\_ 10011, SWS\_Efx\_10012, SWS\_Efx\_10013 and

• Functions updated: SWS\_Efx\_00005, SWS\_Efx\_ 00178, SWS\_Efx\_00181, SWS\_Efx\_00175, SWS\_ Efx\_00178, SWS\_Efx\_00181, SWS\_Efx\_00210, SWS\_Efx\_00213 and SWS\_Efx\_00216

• SWS\_Ifx\_00014, SWS\_Ifx\_00017, SWS\_Ifx\_00022, SWS\_Ifx\_00027, SWS\_Ifx\_00032, SWS\_Ifx\_00209, SWS\_Ifx\_00041, SWS\_Ifx\_00051, SWS\_Ifx\_00062, SWS\_Ifx\_00077, SWS\_Ifx\_00087, SWS\_Ifx\_00097, SWS\_Ifx\_00110, SWS\_Ifx\_00122, SWS\_Ifx\_00222, • SWS\_Ifx\_00136, SWS\_Ifx\_00151, SWS\_Ifx\_00236, SWS\_Ifx\_00166, SWS\_Ifx\_00181, SWS\_Ifx\_00247, SWS\_Ifx\_00185, SWS\_Ifx\_00186, SWS\_Ifx\_00006

• Functions added: SWS\_Ifx\_91002, SWS\_Ifx\_ 91003, SWS\_Ifx\_91004 and SWS\_Ifx\_91005.

• Corrected the datatype of Mfx\_Add\_u32s32\_u8

• Correct parameter description for (SWS\_Mfx\_

• Proper implementation of TPS\_STDT\_00042

• New Signum function Mfx\_Sgn\_s32\_s8 is added

0x152 to 0x156 with the new "Associated maximum

• Set items to valid:

definition

TSN

• Implemented MACSec

• Editorial changes

SWS\_Efx\_10014.

and SWS\_Ifx\_00821.

function (SWS\_Mfx\_00008)

shift" value

00053)

•

Specification of Fixed Point Math Routines • Update SWS\_Mfx\_00064 for the Function IDs

Specification of Flash Driver • Migrated FLS\_E\_BUSY to runtime error

5

46 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

4

Specification of Ethernet Switch Driver • Remodel EthSwtPort MAC address and VLAN

Specification of Extended Fixed Point Routines • Functions added: SWS\_Efx\_91002, SWS\_Efx\_

Name Specification history entry

Specification of Ethernet Transceiver Driver • MACSec support

Specification of Fixed Point Interpolation Routines • Functions updated:

Specification of Ethernet State Manager • Update state machine behaviour

• Changed SWS\_Fee\_00999 to SWS\_Fee\_NA\_

• Changed SWS\_Fr\_00602 to SWS\_Fr\_NA\_00602

• Requirements added SWS\_Ifl\_00226, SWS\_Ifl\_ 00228, SWS\_Ifl\_00229, SWS\_Ifl\_00231, WS\_Ifl\_ 00232, SWS\_Ifl\_00234, SWS\_Ifl\_00235 • Modified SWS\_Ifl\_00170 , SWS\_Ifl\_00011 and

• New function added SWS\_Mfl\_00820 and updated

• SWS\_Mfl\_00142, SWS\_Mfl\_00152, • SWS\_Mfl\_00157, SWS\_Mfl\_00163, • SWS\_Mfl\_91000, SWS\_Mfl\_91001, • SWS\_Mfl\_00854, SWS\_Mfl\_91003

4

Specification of Flash Test • Changed SWS\_FlsTst\_00166 to SWS\_FlsTst\_NA\_

Specification of Floating Point Interpolation Routines • Requirements added SWS\_Ifl\_91000 to SWS\_Ifl\_

Specification of Floating Point Math Routines • Updated SWS\_Mfl\_00285 and SWS\_Mfl\_00289.

Specification of GPT Driver • Rename SWS\_Gpt\_00381 into SWS\_Gpt\_NA\_

Specification of I/O Hardware Abstraction • Changed SWS\_IoHwAb\_00145 to SWS\_IoHwAb\_

Specification of ICU Driver • Changed SWS\_Icu\_00380 to SWS\_Icu\_NA\_00380 Specification of Intrusion Detection System Manager • Security Events - Added additional context data

5

47 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of I-PDU Multiplexer • Improved retransmission of PDUs

Specification of FlexRay Driver • Changed "Kind" and "Derived from" of Fr\_

00999

00166

ConfigType

• Traceability changes

SWS\_Ifl\_00221

the following:

• and SWS\_Mfl\_91004

• Editorial changes

00381

NA\_00145

• Added SWS\_IdsM\_01034

• Fixed error tables

• Clarified priority handling for contained PDUs

91003

• Set items to valid:

**–** SWS\_Fee\_00194 **–** SWS\_Fee\_00195 **–** SWS\_Fee\_00196

Name Specification history entry Specification of Flash EEPROM Emulation • Removed obsolete items

Specification of FlexRay AUTOSAR Transport Layer • No content changes

Specification of FlexRay Interface • No content changes Specification of FlexRay ISO Transport Layer • No content changes

Specification of FlexRay State Manager • Improved traceability Specification of FlexRay Transceiver Driver • No content changes

Specification of Function Inhibition Manager • No content changes

Specification of Hardware Test Manager • No content changes

Specification of FlexRay Network Management • Changes to Partial Networking

• Add new configuration parameter to KeyMCertificate

• Renamed the arguments "Schedule" (SWS\_LinIf\_ 00202 LinIf\_ScheduleRequest) and "schedule"

• Renamed the arguments "Schedule" (SWS\_LinSM\_ 00113 LinSM\_ScheduleRequest) and "schedule"

• Add new format for representing certificate.

4

Specification of LIN Driver • Clarification of Lin\_CheckWakeup return values

Specification of LIN State Manager • Changed ID from SWS\_LinSM\_00211 to SWS\_

Specification of LIN Transceiver Driver • Updated LinTrcv\_CheckWakeup return values

Specification of MCU Driver • Cleaned up unresolved references in traceability. Specification of Memory Abstraction Interface • Changed SWS\_MemIf\_00999 to SWS\_MemIf\_NA\_

Specification of Memory Access • Renamed MemAcc\_MemApiType in MemAcc\_

Specification of Memory Driver • Renamed MEM\_JOB\_PENDING into MEM\_E\_

Specification of Memory Mapping • Correction of inconsistent MAKW patterns and

5

48 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of MACsec Key Agreement • Initial release

Specification of LIN Interface • Changed upper limit of LinTpP2Timing and

container.

• Editorial changes.

• Minor corrections

• Editorial changes

LinTpP2Max

LinSM\_NA\_00211

00999

(SWS\_LinIf\_00520 <User>\_ ScheduleRequestConfirmation)

(SWS\_LinSM\_00129 LinSM\_ ScheduleRequestConfirmation)

MemBinaryHeaderType • Additional DET checks added

• Corrected Service IDs

• Editorial changes

• Editorial changes

examples

• Minor corrections and bugfixes

JOB\_PENDING for DET errors • Additional DET checks added • Minor corrections and bugfixes

• Resolve incompatibility to constr\_4103

• Add 64bit alignment support • Deprecate compiler abstraction

• Updated Configurable Interface chapter

Specification of Key Manager • Add the certificate handling to keyM.

Specification of Large Data COM • Migrate from Word to LaTeX

Name Specification history entry

• Correction of transformer call in SWS\_E2EXf\_

• Use consistent function names (e.g. E2EXf\_ handling\_PXXm\_server, E2EXf\_handling\_PXXm\_

• Correction of transformer status forwarding • Correction of MaxDataLength and Offset in profile

• Immediate block with CRC condition was transitioned to recommendation

codes, applicability of multi-core, ARTI

• Additional memory allocation keywords • Added further uptraces to SRS requirements • Removal of StartNonAutosarCore API

• Clarification for fan-in support

• Added support for Data Distribution Service (DDS)

implemented using the C99 build-in type \_Bool. • Introduced limit macros for integer and float types.

• Minor corrections / clarifications / editorial changes

• Counter handling for client/server communication

00203, SWS\_E2EXf\_00196

(methods) updated

4

00195

client)

P07m

• Editorial changes

removed

• updates)

handling

• Editorial changes

Pwm\_NA\_00153

• Compiler abstraction removed

NA\_00999

Specification of Module E2E Transformer • Remove duplicated requirement SWS\_E2EXf\_

Name Specification history entry

Specification of Module XCP • Editorial changes

Specification of OCU Driver • Editorial changes

Specification of Network Management for SAE J1939 • Fixed generic component names Specification of Network Management Interface • Refined Partial Network Cluster handling

Specification of NVRAM Manager • Obsolete requirements related to Mode Switch are

Specification of Operating System • Several minor issues and clarifications (IOC error

Specification of PDU Router • Introduced production error for buffer overflow

Specification of Platform Types • The standard AUTOSAR type boolean shall now be

Specification of RAM Test • Changed SWS\_RamTst\_00999 to SWS\_RamTst\_

Specification of Secure Onboard Communication • Minor corrections / clarifications / editorial changes

5

49 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Port Driver • Proper implementation of TPS\_STDT\_00042 Specification of PWM Driver • Changed ID from SWS\_Pwm\_00153 to SWS\_

Specification of RTE Software • Extended support for Software Clusters

Specification of Service Discovery • Editorials clean up;

• Improved nPdu requirements SWS\_SoAd\_00691

• Reworked SWS\_SomeIpXf\_00054 with regards to

• Clarified byte order of length fields within SOME/IP

• Extended SWS\_SomeIpXf\_00300 to support uint64 • Distinguished in SWS\_SomeIpXf\_00200 use of error messages with Messade ID ERROR • not clearly distinguished from use of autonoumous

• Bugs resolved within SWS\_SomeIpXf\_00244 and

• Resolved mismatch in the size of Method-ID on

• PRS\_SOMEIPProtocol. Removed chapters 7.2.3.1 "Message ID 32 bit", 7.2.3.2 "Length 32 bit, 7.1 "Definition of Identifiers" and 7.4 "Reserved and special identifiers for SOME/IP and SOME/IP-SD"

• SWS\_Spi\_NA\_00999, SWS\_Spi\_00126, SWS\_Spi\_ 00151, ECUC\_Spi\_00220, SWS\_Spi\_00377, SWS\_ Spi\_00389, SWS\_Spi\_00150, ECUC\_Spi\_00214

• Introduced Not applicable requirement SWS\_Std\_

• Removed use of deprecate "compiler abstraction"

• Corrections of MinDataLength in P04m and P07m • Correction of syntax errors in profiles P11 and P22 • Chapters 8 and Annex B: Make Service IDs of

• API StbM\_GetCurrentTime modified to query the

• Restorage of Global Time from persistent memory

• Added NA infix to "not applicable" requirement

SomeIpXf\_00239 set to OSOLETE)

4

Specification of Socket Adaptor • Improved SoAd\_TcpIpEvent() requirement SWS\_

Specification of Software Cluster Connection module • Corrections and editorial changes of existing

Specification of SOME/IP Transformer • implementsSOMEIPStringHandling (SWS\_

Specification of SPI Handler/Driver • Reworked or rephrased requirements:

Specification of SW-C End-to-End Communication

Protection Library

Specification of Standard Types • Added Std\_TransformerForwardCode and removed

Specification of Synchronized Time-Base Manager • Support for "Secured Time Synchronization" added

5

50 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

SoAd\_00688

features

UTF-8

payload

error responses

• Editorial Changes

• Editorial changes

NA\_00999

SWS\_Std\_00027

from SWS\_Std\_00031 • Editorial Changes

functions unique

Time Tuple

enhanced

SWS\_SomeIpXf\_00303

SWS\_SOMEIPTransformer and

and SWS\_SoAd\_00735

SWS\_SoAd\_NA\_00296

Name Specification history entry

• Transition OFFLINE to ONLINE

• Support for rate corrected Sync reception delay

• Minor content changes, clarifications

• AUTOSAR TLV processing enhanced • Several minor clarifications and corrections

• Minor content changes, clarifications

• Removal of obsolete requirements • Bug fixes and editorial changes

• Rework document structure

• Editorial changes

V2xDM

V2XDM

V2xDM

NA\_00175

segments • Editorial changes

security configuration

• Added V2xM module id and missing ECUC id • Editorial changes to reflect the introduction of

• Fixed text alignment of some artifacts. • Fixed some incorrect trace references.

• Fixed text alignment of some artifacts. • Fixed some incorrect trace references

• Editorial changes

4

Specification of Time Service • Changed SWS\_Tm\_00059 to SWS\_Tm\_NA\_00059

Specification of Time Synchronization over CAN • Support for "Secured Time Synchronization" added

Specification of Time Synchronization over Ethernet • Support for "Secured Time Synchronization" added

Specification of Time Synchronization over FlexRay • Support for "Secured Time Synchronization" added

Specification of TTCAN Interface • Rework of Chapter <User\_TriggerTransmit>

Specification of UDP Network Management • Fixes for Partial Networking and PNC Shutdown

Specification of Vehicle-2-X Basic Transport • Editorial changes to reflect the introduction of

Specification of Vehicle-2-X Geo Networking • Editorial changes to reflect the introduction of

Specification of Vehicle-2-X Management • Modification of ECUC configuration related to

Specification of Watchdog Driver • Changed ID from SWS\_Wdg\_00175 to SWS\_Wdg\_

Specification of Wireless Ethernet Driver • Figures are now at the begin of a chapter.

Specification of Wireless Ethernet Transceiver Driver • Figures are now at the begin of a chapter.

Specification on SOME/IP Transport Protocol • Updated Sequence for Transmission of SOME/IP

5

51 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Vehicle-2-X Facilities • New architectitecture with V2x DM

Name Specification history entry

Specification of TCP/IP Stack • ARP defensive processing

Specification of Timing Extensions • Added SL-LET feature

Specification of TTCAN Driver • Editorial changes

Specification of Vehicle-2-X Data Manager • Initial release

Specification of Watchdog Interface • Editorial changes Specification of Watchdog Manager • Editorial changes

Supplementary material of general blueprints for AUTOSAR • No content changes SW-C and System Modeling Guide • No content changes

• Clarification of usage of transfer property for signal

• Minor corrections / clarifications / editorial changes;

• Changed the caption of "Figure 2.2" to "Concept of

• Rephrased references to the obsolete step called

• Added support for Can XL

groups and group signals

• No content changes

For details please refer to the ChangeDocumentation

"Figure 2.9" from TR\_Methodology

the virtual functional bus"

"Configure System"

4

Utilization of Crypto Services • Bugfix done to ensure secure counter removal Virtual Functional Bus • Replaced "Figure 2.1" in the document with the

52 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Name Specification history entry

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including

Automatic Generation

System Template • Added support for MACsec