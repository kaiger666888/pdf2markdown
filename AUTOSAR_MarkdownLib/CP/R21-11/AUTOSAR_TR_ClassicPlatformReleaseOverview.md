Release Life Cycle Status: R21-11 is in Evolution, R21-11 supersedes R20-11

**Document Title** Classic Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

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

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML schema](#page-5-4) . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview on AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Dependencies between Standards](#page-7-4) . . . . . . . . . . . . . . . 8 [1.3.5 Dependencies to other Standards](#page-8-0) . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Platform release number](#page-8-2) . . . . . . . . . . . . . . . . . . . . 9 [1.4.2 Internal release number](#page-8-3) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.3 Release life cycle of a major release](#page-9-0) . . . . . . . . . . . . . . 10 [1.4.4 Life cycle states of specification items and requirements](#page-10-0) . . . 11

[1.4.5 Overview of AUTOSAR schema versions and corresponding](#page-10-1)

[1.4.6 Overview of AUTOSAR schema versions and corresponding](#page-10-2)

[1.5 Content of chapters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Release R21-11](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Introduced Concepts](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Impact of Concepts](#page-13-0) . . . . . . . . . . . . . . . . . . . 14 [2.1.1.3 Validated Concepts](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [2.1.2 Specifications](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.1.2.1 New Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . 17 [2.1.2.2 Migrated Specifications](#page-16-2) . . . . . . . . . . . . . . . . 17 [2.1.2.3 Obsolete Specifications](#page-16-3) . . . . . . . . . . . . . . . . 17 [2.1.2.4 Removed Specifications](#page-16-4) . . . . . . . . . . . . . . . . 17 [2.1.2.5 Reworked Specifications](#page-17-0) . . . . . . . . . . . . . . . . 18 [2.1.2.6 Moved Specification parts](#page-17-1) . . . . . . . . . . . . . . . 18 [2.1.3 Release Documentation](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [2.2 History information in AUTOSAR](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18

[2 Summary of changes](#page-12-0) 13

[3 Specification overview](#page-19-0) 20

[4 Remarks to known technical deficiencies](#page-28-0) 29

3 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

[internal AUTOSAR releases](#page-10-1) . . . . . . . . . . . . . . . . . . 11

[valid AUTOSAR releases](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[4.1 Specification of LIN Driver \(UID 72, SWS\)](#page-28-1) . . . . . . . . . . . . . . . . 29 [4.2 Specification of LIN Interface \(UID 73, SWS\)](#page-29-0) . . . . . . . . . . . . . . . 30 [4.3 Specification of FlexRay Transceiver Driver \(UID 74, SWS\)](#page-30-0) . . . . . . . 31 [4.4 Specification of Watchdog Manager \(UID 80, SWS\)](#page-30-1) . . . . . . . . . . . 31 [4.5 Specification of CAN State Manager \(UID 253, SWS\)](#page-31-0) . . . . . . . . . . 32 [4.6 Specification of FlexRay State Manager \(UID 254, SWS\)](#page-31-1) . . . . . . . . 32 [4.7 Specification of Basic Software Mode Manager \(UID 313, SWS\)](#page-31-2) . . . . 32 [4.8 Specification of Diagnostic Log and Trace \(UID 351, SWS\)](#page-31-3) . . . . . . . 32 [4.9 Specification of UDP Network Management \(UID 414, SWS\)](#page-32-0) . . . . . . 33 [4.10 Specification of Socket Adaptor \(UID 416, SWS\)](#page-32-1) . . . . . . . . . . . . 33 [4.11 Specification of a Transport Layer for SAE J1939 \(UID 425, SWS\)](#page-33-0) . . . 34 [4.12 Specification of Ethernet Driver \(UID 430, SWS\)](#page-33-1) . . . . . . . . . . . . . 34 [4.13 Specification of Ethernet Transceiver Driver \(UID 431, SWS\)](#page-34-0) . . . . . . 35

[4.14 Specification of a Diagnostic Communication Manager for SAE J1939](#page-34-1)

[4.24 Explanation of Application Interface of AD/ADAS vehicle motion control](#page-38-1)

[5 Release history](#page-39-0) 40

4 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

[5.1 Release R21-11](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[\(UID 610, SWS\)](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[\(UID 988, EXP\)](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[4.15 Specification of a Request Manager for SAE J1939 \(UID 611, SWS\)](#page-34-2) . 35 [4.16 Specification of Network Management for SAE J1939 \(UID 612, SWS\)](#page-34-3) 35 [4.17 Specification of TCP/IP Stack \(UID 617, SWS\)](#page-34-4) . . . . . . . . . . . . . . 35 [4.18 Guide to BSW Distribution \(UID 631, EXP\)](#page-35-0) . . . . . . . . . . . . . . . . 36 [4.19 Specification of Large Data COM \(UID 655, SWS\)](#page-36-0) . . . . . . . . . . . 37 [4.20 Specification of Wireless Ethernet Driver \(UID 798, SWS\)](#page-36-1) . . . . . . . 37 [4.21 Specification of Wireless Ethernet Transceiver Driver \(UID 799, SWS\)](#page-37-0) 38 [4.22 Specification of Bus Mirroring \(UID 873, SWS\)](#page-37-1) . . . . . . . . . . . . . . 38 [4.23 Specification of Software Cluster Connection module \(UID 974, SWS\)](#page-38-0) 39

**References**

<span id="page-4-0"></span>[1] Specification of LIN Interface

AUTOSAR\_SWS\_LINInterface

<span id="page-4-3"></span>[4] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-4-4"></span>[5] SAE J1939-81 Network Management

<span id="page-4-1"></span>[2] Log and Trace Protocol Specification with protocol version "2" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R21-11

<span id="page-4-2"></span>[3] Log and Trace Protocol Specification with protocol version "1" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R20-11

5 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

lease R21-11.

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

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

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

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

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

<span id="page-7-4"></span>**1.3.4 Dependencies between Standards**

• Non-AUTOSAR platforms to AUTOSAR platforms

dation. The specific dependency is documented in chapter [1.4.6.](#page-10-2)

tonomous driving.

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR Standards**

This release of the Classic Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g. R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release num-

9 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

this leads to a discontinuation of the former numbering pattern (e.g. R1.5.0).

<span id="page-8-0"></span>**1.3.5 Dependencies to other Standards**

and the Classic Platform.

<span id="page-8-2"></span>**1.4.1 Platform release number**

for the November 2020 release.

<span id="page-8-3"></span>**1.4.2 Internal release number**

respective specifications.

• defines protocols implemented by Classic Platform

features of the Classic Platform are derived

<span id="page-8-1"></span>**1.4 Release Numbering and Life Cycle**

(e.g. usage in BSW modules in Classic Platform).

R21-11, which

**Classic Platform Adaptive Platform**

bers can be found in chapter [1.4.5.](#page-10-1) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g. R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e. up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

(LoKI)

**STOP**

patibly. Draft specification parts may be changed backward incompatibly.

pose is to identify a release as

<span id="page-9-0"></span>**1.4.3 Release life cycle of a major release**

based on the internal release numbering scheme):

and/or revisions (e.g. R4.0.2, R4.1.1)

Non-backward compatible extensions Backward compatible extensions Bug fixes

**release number**

dates of the list of known issues until end of life cycle.

Backward compatible extensions

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

10 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

incompatibly.

<span id="page-10-0"></span>**1.4.4 Life cycle states of specification items and requirements**

of the following releases without further notice.

rounded by curly brackets. The states are:

related entity.

compatibility guarantee.

same as the specification item states.

**AUTOSAR releases**

**AUTOSAR releases**

releases are mentioned for the sake of completeness.

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

<span id="page-10-1"></span>**1.4.5 Overview of AUTOSAR schema versions and corresponding internal**

According to the release life cycle of AUTOSAR the release R21-11 is a minor release.

<span id="page-10-2"></span>**1.4.6 Overview of AUTOSAR schema versions and corresponding valid**

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

11 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0

Schema Version AUTOSAR release

AUTOSAR\_00048 R19-11 AUTOSAR\_00049 R20-11 AUTOSAR\_00050 R21-11

<span id="page-11-0"></span>**1.5 Content of chapters**

dardization approach.

Classic Platform.

release R21-11.

This document is structured as follows:

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-19-0) contains the overview of specifications comprising the AUTOSAR release R21-11. This chapter is structured according to the clusters of AUTOSAR

• Chapter [5](#page-39-0) contains the detailed revision history of all released specifications.

12 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Chapter [4](#page-28-0) contains remarks about known technical deficiencies.

<span id="page-12-0"></span>**2 Summary of changes**

interaction between the two platforms.

<span id="page-12-3"></span>**2.1.1.1 Introduced Concepts**

<span id="page-12-4"></span>**2.1.1.1.1 10BASE-T1S**

well as Adaptive.

• PHYs over MII

mode is also considered.

**2.1.1.1.2 Classic Platform Flexibility**

previous release R20-11.

<span id="page-12-1"></span>**2.1 Release R21-11**

ComM and NM).

<span id="page-12-2"></span>**2.1.1 Concepts**

This chapter contains a summary of changes which have been implemented since the

Several concepts mainly affecting the Classic Platform have been introduced with release R21-11 thereby adding functionalities to the platform (10BASE-T1S, Classic Platform Flexibility, SD Harmonization, Memory Stack Rework, Rework of PNC related

Additionally one concept targets the Classic and Adaptive Platform, strengthening the

This concept introduces the support of Ethernet 10BASE-T1S specified by IEEE802.3cg and enables bus topologies in Ethernet networks. This new extension localized on layers 1 and 2 of the OSI model is to be supported by Classic Platform as

Additionally the concept provides an optional buffer handling for HW that does not support several HW queues. The handling of link-up for 10BASE-T1S in multidrop

The concept supports signal and SOME/IP based communication from Software Components located in an Applicative Software Cluster - independently buildable from the Host Software Cluster with its communication stack. The Software Cluster Connection

13 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The following concepts in [2.1.1.1.1](#page-12-4) - [2.1.1.1.6](#page-13-1) have been introduced.

Currently the support is for the two available HW solutions:

• for external MAC controller for 10BASE-T1S over SPI

supports now the connection to diagnostic services as Dem, FiM, Dcm. The supervision of safety related functionality is supported with an individual WdgM instance in

Replaced synchronization of PN information via ComSignals between ComM and Nm with dedicated APIs and introduced simplification of PNC related functionalities in ComM, NmInterface and <Bus>Nms (e.g. PN timer handling). Clarified the supported PNC gateway use cases and introduced according configuration extensions in ComM. Clarified the handling of multiple top-level PNC coordinators within the same PN topol-

The concept SDHarmonization cleans-up the Service Discovery specification, by removing duplicate content and fixing contradicting statements in the documents FO PRS

The concept extends the existing memory stack by the lower layer components MemAcc and Mem to support new use cases like over the air (OTA) software update by providing memory access coordination for multiple upper layer modules and a memory

This concept extends the E2E protection to fields, the publisher subscriber pattern of AUTOSAR applications. The E2E protection is applied to Getter/Setter functions of

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

14 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Please note that some of the specifications are marked by special text formatting:

SOMEIPServiceDiscoveryProtocol and CP SWS ServiceDiscovery.

each Software Cluster.

ogy.

**2.1.1.1.3 Rework of PNC related ComM and NM**

**2.1.1.1.4 Service Discovery Harmonization**

technology agnostic memory driver interface.

fields and the notification of subscriber applications.

<span id="page-13-2"></span>**2.1.1.1.5 Memory Stack Rework**

<span id="page-13-1"></span>**2.1.1.1.6 E2E For Fields**

<span id="page-13-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

draft

draft

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Foundation

Classic Platform

Classic Platform

5

15 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Classic Platform draft

Classic Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet Transceiver Driver

Requirements on Software Cluster Connection module Specification of Software Cluster Connection module Explanation of CP Software Cluster Design And Integration Guideline System Template Specification of RTE

Specification of Large Data

Specification of Diagnostic Communication Manager Specification of Diagnostic

Diagnostic Extract Template Specification of PDU Router Specification of Watchdog

Communication Stack Types

SOME/IP Service Discovery Protocol Specification

Specification of Service

Specification of NVRAM

Requirements on Memory Hardware Abstraction Layer

List of Basic Software

Layered Software Architecture

Event Manager

Specification of

Manager

Service Discovery Foundation

Discovery

Manager

Modules

Requirements on SPI Handler/Driver

Requirements on Diagnostics

Software Requirements on Communication Specification of Communication

COM

actually impacted specifications.

10BASE-T1S

Classic Platform Flexibility

Harmonization

Memory Stack Rework

Driver

Interface

Switch Driver

draft

draft

4

Foundation

Classic Platform

Adaptive Platform

Classic Platform

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Memory Abstraction Interface Specification of Flash EEPROM Emulation Specification of EEPROM

Guide to BSW Distribution **Specification of Memory**

**Specification of Memory**

Specification of Module E2E

Requirements on Network

Glossary Foundation

Explanation of Diagram

Abstraction

**Access**

**Driver**

E2E For Fields

Rework of PNC related ComM and NM

Source

Transformer

Specification of Communication Management

Management Specification of CAN Network Management Specification of FlexRay Network Management Specification of FlexRay Transport Layer System Template Requirements on Mode

Management Specification of Communication Manager Specification of UDP Network Management Specification of Ethernet State Manager

Interface

Driver

The following concepts have been validated:

<span id="page-15-0"></span>**2.1.1.3 Validated Concepts**

• 10BASE-T1S (Part 1)

Specification of Ethernet

Specification of Ethernet

Specification of FlexRay Network Management

• Unified AUTOSAR Timing and Tracing Approach (Part 2)

**Table 2.1: Impact of Concepts**

16 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Ethernet WakeUp On DataLine

<span id="page-16-0"></span>**2.1.2 Specifications**

added with R21-11:

EXP)

<span id="page-16-1"></span>**2.1.2.1 New Specifications**

<span id="page-16-2"></span>**2.1.2.2 Migrated Specifications**

<span id="page-16-3"></span>**2.1.2.3 Obsolete Specifications**

<span id="page-16-4"></span>**2.1.2.4 Removed Specifications**

hence are not released anymore:

validated, except feature "SLAVE\_PASSIVE"

The following new specifications have been introduced via concepts:

• Specification of Memory Access (UID 1017, SWS)

• Specification of Memory Driver (UID 1018, SWS)

sic Platform to the AUTOSAR Foundation standard:

AUTOSAR Network Management (UID 927, RS)

• Requirements on Safety Extensions (UID 670, RS)

• Specification of Safety Extensions (UID 671, TPS)

• Specification of Compiler Abstraction (UID 51, SWS)

• Requirements on AUTOSAR Features (UID 294, RS)

• Rework of PNC related ComM and NM handling (Part 1) - all features have been

In addition to the above listed new specifications, the following documents have been

With this release, the following specifications have been moved from AUTOSAR Clas-

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release and

17 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Requirements on Network Management (UID 3, SRS) to Requirements on

• Explanation of Classic Platform Software Architectural Decisions (UID 1028,

• General Requirements on Methodology and Templates (UID 604, RS)

The following specification parts have been moved to other documents in R21-11.

The following documents have been changed fundamentally in R21-11:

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

18 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The Change Documentation is also available for Adaptive Platform since release R20-

<span id="page-17-3"></span>**2.2 History information in AUTOSAR**

**Release Overview**

**Document external history**

**Number of entries**

**Change Documentation**

<span id="page-17-0"></span>**2.1.2.5 Reworked Specifications**

<span id="page-17-1"></span>**2.1.2.6 Moved Specification parts**

<span id="page-17-2"></span>**2.1.3 Release Documentation**

• none

• none

11.

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

19 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-19-0"></span>**3 Specification overview**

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

20 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Mode Management

• Application Interfaces

• IO

The published specifications are divided into the clusters

Long Name File Name Life cycle changes

ReleaseOverview

SpecificationHashes

TransformerGeneral

AUTOSAR\_SRS\_SAEJ1939

AUTOSAR\_SRS\_Ethernet

AUTOSAR\_SRS\_

AUTOSAR\_SWS\_ SAEJ1939RequestManager

AUTOSAR\_SWS\_ SAEJ1939TransportLayer

AUTOSAR\_SWS\_ CANNetworkManagement

CANTransceiverDriver

AUTOSAR\_SWS\_ COMBasedTransformer

AUTOSAR\_SWS\_ DiagnosticLogAndTrace

AUTOSAR\_SWS\_ EthernetStateManager

5

21 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

SecureOnboardCommunication

AUTOSAR\_SRS\_V2XCommunication

AUTOSAR\_TR\_ClassicPlatform

Classic Platform Release Overview AUTOSAR\_TR\_ClassicPlatform

Requirements on Bus Mirroring AUTOSAR\_SRS\_BusMirroring

General Specification of Transformers AUTOSAR\_ASWS\_

Requirements on CAN AUTOSAR\_SRS\_CAN Requirements on Communication AUTOSAR\_SRS\_COM

Requirements on FlexRay AUTOSAR\_SRS\_FlexRay Requirements on Gateway AUTOSAR\_SRS\_Gateway Requirements on I-PDU Multiplexer AUTOSAR\_SRS\_IPDUMultiplexer

Requirements on LIN AUTOSAR\_SRS\_LIN Requirements on Module XCP AUTOSAR\_SRS\_XCP

Requirements on SPI Handler/Driver AUTOSAR\_SRS\_SPIHandlerDriver Requirements on Transformer AUTOSAR\_SRS\_Transformer Requirements on TTCAN AUTOSAR\_SRS\_TTCAN

Specification of Bus Mirroring AUTOSAR\_SWS\_BusMirroring Specification of CAN Driver AUTOSAR\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_SWS\_CANInterface

Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager

Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer

Specification of Diagnostic over IP AUTOSAR\_SWS\_DiagnosticOverIP Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface

Specification of CAN Transceiver Driver AUTOSAR\_SWS\_

Specification of Communication AUTOSAR\_SWS\_COM

**Release Documentation**

AUTOSAR Classic Platform Specification Hashes

Requirements on BSW Modules for

Requirements on Ethernet Support in

Requirements on Secure Onboard

Requirements on Vehicle-2-X

Specification of CAN Network

Specification of COM Based

Specification of Diagnostic Log and

Specification of Ethernet State

Specification of a Request Manager for

Specification of a Transport Layer for

**Communication**

SAE J1939

AUTOSAR

Communication

Communication

SAE J1939

SAE J1939

Management

Transformer

Trace

Manager

4

Long Name File Name Life cycle changes

EthernetSwitchDriver

AUTOSAR\_SWS\_ EthernetTransceiverDriver

AUTOSAR\_SWS\_ FlexRayARTransportLayer

AUTOSAR\_SWS\_ FlexRayISOTransportLayer

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ FlexRayStateManager

AUTOSAR\_SWS\_ FlexRayTransceiverDriver

LINTransceiverDriver

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ UDPNetworkManagement

AUTOSAR\_SWS\_E2ETransformer

SAEJ1939NetworkManagement

NetworkManagementInterface

SecureOnboardCommunication

AUTOSAR\_SWS\_V2XBasicTransport

AUTOSAR\_SWS\_V2XGeoNetworking

AUTOSAR\_SWS\_V2XManagement

5

22 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

FlexRayNetworkManagement

Specification of Ethernet Switch Driver AUTOSAR\_SWS\_

Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRayDriver Specification of FlexRay Interface AUTOSAR\_SWS\_FlexRayInterface

Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer Specification of Large Data COM AUTOSAR\_SWS\_LargeDataCOM Specification of LIN Driver AUTOSAR\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_SWS\_LINInterface Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager

Specification of LIN Transceiver Driver AUTOSAR\_SWS\_

Specification of Module XCP AUTOSAR\_SWS\_XCP

Specification of PDU Router AUTOSAR\_SWS\_PDURouter

Specification of TCP/IP Stack AUTOSAR\_SWS\_TcpIp Specification of TTCAN Driver AUTOSAR\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_SWS\_TTCANInterface

Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities

Specification of Service Discovery AUTOSAR\_SWS\_ServiceDiscovery Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor Specification of SOME/IP Transformer AUTOSAR\_SWS\_SOMEIPTransformer Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver

Specification of Ethernet Transceiver

Specification of FlexRay AUTOSAR

Specification of FlexRay ISO Transport

Specification of FlexRay Network

Specification of FlexRay Transceiver

Specification of FlexRay State

Specification of Module E2E

Specification of Network Management

Specification of Network Management

Specification of Secure Onboard

Specification of UDP Network

Specification of Vehicle-2-X Basic

Specification of Vehicle-2-X Geo

Specification of Vehicle-2-X

Transformer

for SAE J1939

Communication

Management

Transport

Networking

Management

Interface

Driver

Layer

Management

Manager

Driver

Transport Layer

4

WirelessEthernetTransceiverDriver

AUTOSAR\_RS\_FirmwareOverTheAir

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ WirelessEthernetDriver

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ SOMEIPTransportProtocol

AUTOSAR\_SRS\_

EEPROMAbstraction

AUTOSAR\_SWS\_ FlashEEPROMEmulation

AUTOSAR\_SWS\_ MemoryAbstractionInterface

AUTOSAR\_EXP\_CPSwClusterDesig-

AUTOSAR\_SRS\_HWTestManager

HWTestManagementIntegrationGuide

5

23 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_SWS\_COMManager

nAndIntegrationGuideline

AUTOSAR\_SRS\_ FunctionInhibitionManager

AUTOSAR\_SRS\_ SoftwareClusterConnection

AUTOSAR\_TR\_

Specification of Memory Access AUTOSAR\_SWS\_MemoryAccess Initial release Specification of Memory Driver AUTOSAR\_SWS\_MemoryDriver Initial release

MemoryHWAbstractionLayer

Explanation of Firmware Over-The-Air AUTOSAR\_EXP\_FirmwareOverTheAir NV Data Handling Guideline AUTOSAR\_EXP\_NVDataHandling Requirements on EEPROM Driver AUTOSAR\_SRS\_EEPROMDriver

Requirements on Flash Driver AUTOSAR\_SRS\_FlashDriver Requirements on Flash Test AUTOSAR\_SRS\_FlashTest

Requirements on Memory Services AUTOSAR\_SRS\_MemoryServices Requirements on RAM Test AUTOSAR\_SRS\_RAMTest

Specification of EEPROM Driver AUTOSAR\_SWS\_EEPROMDriver Specification of Flash Driver AUTOSAR\_SWS\_FlashDriver

Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager Specification of RAM Test AUTOSAR\_SWS\_RAMTest

Requirements on Free Running Timer AUTOSAR\_SRS\_FreeRunningTimer

Requirements on Operating System AUTOSAR\_SRS\_OS

Requirements on Time Service AUTOSAR\_SRS\_TimeService

Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

Specification of Flash Test AUTOSAR\_SWS\_FlashTest

Specification of EEPROM Abstraction AUTOSAR\_SWS\_

Specification of Wireless Ethernet

Specification of Wireless Ethernet

Specification on SOME/IP Transport

Requirements on Firmware

Requirements on Memory Hardware

Specification of Flash EEPROM

Specification of Memory Abstraction

Explanation of CP Software Cluster Design And Integration Guideline

Requirements on Function Inhibition

Requirements on Hardware Test Manager on start up and shutdown

Requirements on Software Cluster

Specification and Integration of Hardware Test Management at start up

Specification of Communication

Driver

Protocol

**Memory**

Over-The-Air

Abstraction Layer

Emulation

Interface

**System Services**

Connection module

and shutdown

Manager

Manager

Transceiver Driver

4

AUTOSAR\_SWS\_HWTestManager

AUTOSAR\_SRS\_IOHWAbstraction

AUTOSAR\_EXP\_MacroEncapsula-

tionofInterpolationCalls

AUTOSAR\_SWS\_EFXLibrary

AUTOSAR\_SWS\_IFXLibrary

AUTOSAR\_SWS\_MFXLibrary

AUTOSAR\_SWS\_IFLLibrary

5

24 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_SWS\_ BSWMulticoreLibrary

AUTOSAR\_SWS\_ IOHardwareAbstraction

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ FunctionInhibitionManager

AUTOSAR\_SWS\_ SoftwareClusterConnection

Specification of Function Inhibition

Specification of Operating System AUTOSAR\_SWS\_OS

Specification of Time Service AUTOSAR\_SWS\_TimeService

General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral Requirements on Core Test AUTOSAR\_SRS\_CoreTest Requirements on GPT Driver AUTOSAR\_SRS\_GPTDriver Requirements on MCU Driver AUTOSAR\_SRS\_MCUDriver Specification of Core Test AUTOSAR\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_SWS\_MCUDriver

Requirements on ADC Driver AUTOSAR\_SRS\_ADCDriver Requirements on DIO Driver AUTOSAR\_SRS\_DIODriver

Requirements on ICU Driver AUTOSAR\_SRS\_ICUDriver Requirements on OCU Driver AUTOSAR\_SRS\_OCUDriver Requirements on Port Driver AUTOSAR\_SRS\_PortDriver Requirements on PWM Driver AUTOSAR\_SRS\_PWMDriver Specification of ADC Driver AUTOSAR\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_SWS\_DIODriver

Specification of ICU Driver AUTOSAR\_SWS\_ICUDriver Specification of OCU Driver AUTOSAR\_SWS\_OCUDriver Specification of Port Driver AUTOSAR\_SWS\_PortDriver Specification of PWM Driver AUTOSAR\_SWS\_PWMDriver

Requirements on Libraries AUTOSAR\_SRS\_Libraries

Specification of Bit Handling Routines AUTOSAR\_SWS\_BFXLibrary Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

Specification of Hardware Test Manager on start up and shutdown

Specification of Software Cluster

Requirements on I/O Hardware

Specification of I/O Hardware

Macro Encapsulation of Interpolation

Specification of Extended Fixed Point

Specification of Basic Software

Specification of Fixed Point Interpolation Routines

Specification of Fixed Point Math

Specification of Floating Point Interpolation Routines

Connection module

Manager

**MCAL**

**IO**

Abstraction

Abstraction

**Libraries**

Routines

Routines

Multicore Library

Calls

4

SAEJ1939DiagnosticCommunicationManager

DiagnosticCommunicationManager

AUTOSAR\_SWS\_MFLLibrary

AUTOSAR\_SWS\_E2ELibrary

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ DiagnosticEventManager

AUTOSAR\_EXP\_ FunctionalSafetyMeasures

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_

CDDDesignAndIntegrationGuideline

AUTOSAR\_EXP\_ErrorDescription

ApplicationLevelErrorHandling

InterruptHandlingExplanation

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_SWS\_BSWGeneral

BSWUMLModelModelingGuide

BSWDistributionGuide

AUTOSAR\_TR\_

AUTOSAR\_SWS\_ CommunicationStackTypes

AUTOSAR\_EXP\_

CPSWArchitecturalDecisions

LayeredSoftwareArchitecture

5

25 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Initial release

Specification of Compiler Abstraction AUTOSAR\_SWS\_CompilerAbstraction obsolete

Requirements on Safety Extensions AUTOSAR\_RS\_SafetyExtensions obsolete

Specification of Safety Extensions AUTOSAR\_TPS\_SafetyExtensions obsolete

Requirements on Watchdog Driver AUTOSAR\_SRS\_WatchdogDriver Safety Use Case Example AUTOSAR\_EXP\_SafetyUseCase

Specification of Watchdog Driver AUTOSAR\_SWS\_WatchdogDriver Specification of Watchdog Interface AUTOSAR\_SWS\_WatchdogInterface Specification of Watchdog Manager AUTOSAR\_SWS\_WatchdogManager

Basic Software UML Model AUTOSAR\_MOD\_BSWUMLModel

Specification of Floating Point Math

Specification of SW-C End-to-End Communication Protection Library

Specification of a Diagnostic Communication Manager for SAE

Specification of Diagnostic Communication Manager

Specification of Diagnostic Event

Overview of Functional Safety Measures in AUTOSAR

Complex Driver design and integration

Description of the AUTOSAR standard

Explanation of Interrupt Handling within

Modeling Guidelines of Basic Software

Specification of Communication Stack

Explanation of Classic Platform Software Architectural Decisions

Guide to BSW Distribution AUTOSAR\_EXP\_

Layered Software Architecture AUTOSAR\_EXP\_

List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes Specification of Standard Types AUTOSAR\_SWS\_StandardTypes

Explanation of Error Handling on

General Requirements on Basic

General Specification of Basic

Routines

**Diagnostics**

J1939

Manager

**BSW General**

Application Level

Software Modules

Software Modules

EA UML Model

Types

**General**

AUTOSAR

guideline

errors

**Safety**

4

Long Name File Name Life cycle changes

AUTOSAR\_TPS\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_ ECUResourceTemplate

AUTOSAR\_RS\_

AUTOSAR\_MOD\_

AUTOSAR\_TPS\_ ECUResourceTemplate

AUTOSAR\_TR\_

BSWModuleDescriptionTemplate

AUTOSAR\_TR\_FrancaIntegration

BSWModuleDescriptionTemplate

DiagnosticExtractTemplate

SoftwareComponentTemplate

SoftwareComponentTemplate

ECUConfigurationParameters

GeneralBlueprintsSupplement

ModeManagementGuide

AUTOSAR\_SRS\_RTE

AIDesignPatternsCatalogue

5

26 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AISpecificationExamples

AUTOSAR\_SWS\_BSWModeManager

DiagnosticExtractTemplate

Requirements on AUTOSAR Features AUTOSAR\_RS\_Features obsolete

Specification of Bulk NvData Manager AUTOSAR\_SWS\_BulkNvDataManager

Virtual Functional Bus AUTOSAR\_EXP\_VFB

Diagnostic Extract Template AUTOSAR\_TPS\_

Methodology for Classic Platform AUTOSAR\_TR\_Methodology

Modeling Show Cases Examples AUTOSAR\_EXP\_ModelingShowCases Modeling Show Cases Report AUTOSAR\_TR\_ModelingShowCases

Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

Requirements on System Template AUTOSAR\_RS\_SystemTemplate

Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

System Template AUTOSAR\_TPS\_SystemTemplate

Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

Software Component Template AUTOSAR\_TPS\_

Guide to Mode Management AUTOSAR\_EXP\_

Specification of RTE Software AUTOSAR\_SWS\_RTE

Application Design Patterns Catalogue AUTOSAR\_TR\_

Application Interface Examples AUTOSAR\_MOD\_

**Methodology and Templates** Basic Software Module Description

Integration of Franca IDL Software Component Descriptions

Requirements on Basic Software Module Description Template

Requirements on ECU Resource

Requirements on Software Component

Specification of ECU Configuration

Supplementary material of general

Specification of Basic Software Mode

blueprints for AUTOSAR

Requirements on Runtime

**Application Interfaces**

**Mode Management**

Specification of ECU Resource

Parameters (XML)

Requirements on Diagnostic Extract

Template

Template

Template

Template

Template

Manager

Environment

**RTE**

4

Application Interfaces User Guide AUTOSAR\_EXP\_AIUserGuide back from obsolete to published

AUTOSAR\_EXP\_AIADASAndVMC

AIOccupantAndPedestrianSafety

AUTOSAR\_EXP\_AIChassis

AIHMIMultimediaAndTelematics

AUTOSAR\_EXP\_AIPowertrain

AUTOSAR\_RS\_SWCModeling

AIMeasurementCalibrationDiagnostics

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_EXP\_AIBodyAndComfort

Long Name File Name Life cycle changes

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_

AUTOSAR\_TR\_

AUTOSAR\_SWS\_ CryptoServiceManager

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ TimeSyncOverEthernet

AUTOSAR\_SWS\_ TimeSyncOverFlexRay

AUTOSAR\_RS\_

UtilizationOfCryptoServices

SynchronizedTimeBaseManager

AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR\_EXP\_ClassicPlatformARTI

AUTOSAR\_SWS\_ClassicPlatformARTI

5

27 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

ClassicPlatformDebugTraceProfile

SW-C and System Modeling Guide AUTOSAR\_TR\_SWCModelingGuide

Requirements on Crypto Stack AUTOSAR\_SRS\_CryptoStack Specification of Crypto Driver AUTOSAR\_SWS\_CryptoDriver Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface

Specification of Key Manager AUTOSAR\_SWS\_KeyManager

Utilization of Crypto Services AUTOSAR\_EXP\_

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

Specification of Synchronized Time-Base Manager

Specification of Time Synchronization

Specification of Time Synchronization

Specification of Time Synchronization

Explanatory Document for usage of AUTOSAR RunTimeInterface

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Specification of AUTOSAR Run-Time

Systems Domain

the Chassis Domain

Domain

Modeling

Interfaces

**Crypto**

Manager

**Global Time**

over CAN

over Ethernet

over FlexRay

Components

Interface

**Security**

**SWArch**

4

28 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

IntrusionDetectionSystemManager **Table 3.1: Specification Overview**

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_

Specification of Intrusion Detection

System Manager

EXP [4.24](#page-38-1)

<span id="page-28-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

988 Explanation of Application Interface of AD/ADAS vehicle motion

<span id="page-28-1"></span>**4.1 Specification of LIN Driver (UID 72, SWS)**

channels is equal to the number of LIN clusters.

Only one LIN channel of an ECU is allowed to connect to a particular LIN cluster. Unless there are unused (not connected) channels in the ECU, the number of LIN

• One LIN driver provides access to one LIN hardware unit type (simple UART or

29 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

dedicated LIN hardware) that may consist of several LIN channels.

control

Driver scope

tents.

Document UID

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

 Specification of LIN Driver SWS [4.1](#page-28-1) Specification of LIN Interface SWS [4.2](#page-29-0) Specification of FlexRay Transceiver Driver SWS [4.3](#page-30-0) Specification of Watchdog Manager SWS [4.4](#page-30-1) Specification of CAN State Manager SWS [4.5](#page-31-0) Specification of FlexRay State Manager SWS [4.6](#page-31-1) Specification of Basic Software Mode Manager SWS [4.7](#page-31-2) Specification of Diagnostic Log and Trace SWS [4.8](#page-31-3) Specification of UDP Network Management SWS [4.9](#page-32-0) Specification of Socket Adaptor SWS [4.10](#page-32-1) Specification of a Transport Layer for SAE J1939 SWS [4.11](#page-33-0) Specification of Ethernet Driver SWS [4.12](#page-33-1) Specification of Ethernet Transceiver Driver SWS [4.13](#page-34-0) Specification of a Diagnostic Communication Manager for SAE J1939 SWS [4.14](#page-34-1) Specification of a Request Manager for SAE J1939 SWS [4.15](#page-34-2) Specification of Network Management for SAE J1939 SWS [4.16](#page-34-3) Specification of TCP/IP Stack SWS [4.17](#page-34-4) Guide to BSW Distribution EXP [4.18](#page-35-0) Specification of Large Data COM SWS [4.19](#page-36-0) Specification of Wireless Ethernet Driver SWS [4.20](#page-36-1) Specification of Wireless Ethernet Transceiver Driver SWS [4.21](#page-37-0) Specification of Bus Mirroring SWS [4.22](#page-37-1) Specification of Software Cluster Connection module SWS [4.23](#page-38-0)

AUTOSAR CP R21-11

Reference

• For different LIN hardware units a separate LIN driver needs to be implemented. It is up to the implementer to adapt the driver to the different instances of similar

• In case several LIN driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be modified such that no two definitions with the same name are generated. The name shall be extended according to [SRS\_BSW\_00347] with a Vendor Id (needed to distinguish LIN drivers from different vendors) and a Vendor specific name (needed to distinguish different hardware units implemented by one Ven-

dor): <Module abbreviation>\_<Vendor Id>\_<Vendor specific name>.

The LIN Interface is responsible for calling the correct function. The necessary information shall be given in an XML file during configuration. See [\[1\]](#page-4-0) for description how

The LIN Interface module (LinIf) supports ISO 17987 series of standards (which also covers ISO 14229-7:2015, SAE J2602 and the behavior of previous versions of LIN specifications: LIN 2.2, LIN 2.1, LIN 2.0 and LIN 1.3 by LIN Consortium as far as they are identical to ISO 17987, see Annex B of ISO 17987-3 for compatibility information),

**–** ConditionalChangeNAD (SID 0xB3, defined in the LIN 2.1 specification; ob-

**–** ReadByIdentifier with identifier unequal to 0 and 2 (SID 0xB2, mandatory in

**–** the Serial Number (defined in the ISO 17987-3, clause 6.2.2). It means that there's no corresponding configuration nor API for accessing Serial Number

**–** AutoAddressingSlave (SID 0xB8, optional in ISO 17987-3), Slave node po-

**–** Transmission of Reserved Frames (defined in the LIN 2.1 specification)

• Following services are not supported by the LinIf, for LIN Slave Nodes:

sition detection (SID 0xB5, optional in LIN 2.x specification)

• Following services are not supported by the LinIf, for LIN Master Nodes:

The Specification of LIN Interface (SWS LinIf) defines the Behavior of LIN Schedule Table Manager which is not defined in the ISO 17987 series of standards. But if LinTp-ScheduleChangeDiag was set to TRUE, simultaneous Schedule Table Switch requests

30 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

**–** ReadByIdentifier (SID 0xB2, mandatory in ISO 17987-3)

LIN channels.

the LIN Interface handles several LIN drivers.

solete in ISO 17987-3)

ISO 17987-3)

but with some limitations, e.g.

<span id="page-29-0"></span>**4.2 Specification of LIN Interface (UID 73, SWS)**

• Following services are not supported by the LinIf:

**–** DataDump (SID 0xB4, optional in ISO 17987-3)

originated from LinTp and from Non-LinTp (BswM or CDD) must be avoided, to prevent premature terminations of diagnostic connections. This issue will be fixed in next release(s). The Specification of LIN Interface (SWS LinIf) defines the Behavior of LIN Schedule Table Manager which is not defined in the ISO 17987 series of standards. But if LinTpScheduleChangeDiag was set to TRUE, simultaneous Schedule Table Switch requests originated from LinTp and from Non-LinTp (BswM or CDD) must be avoided, to prevent premature terminations of diagnostic connections. This issue will be fixed in

<span id="page-30-0"></span>**4.3 Specification of FlexRay Transceiver Driver (UID 74, SWS)**

7.1 AUTOSAR FlexRay Transceiver Operation Modes.

chronous) SPI Handler\_Driver

quirements internally.

The FlexRay Transceiver must provide functionality and an interface, mapped to the operation mode model assumed for the AUTOSAR FlexRay Transceiver Driver. See

• The FlexRay Transceiver Driver shall use the APIs of underlying DIO drivers syn-

• The FlexRay Transceiver Driver should use the APIs of underlying SPI drivers

• The FlexRay transceiver requires a LEVEL 2, Enhanced (Synchronous/Asyn-

• The FlexRay Transceiver Driver shall handle the transceiver-specific timing re-

• There're many long-lasting limitations for the Watchdog Manager module

• Uptraces: AUTOSAR Foundation documents related to Health Monitoring (which are to be applicable to both AP PHM and CP WdgM) are not referred yet.

• Behavior of MainFunciton-based Supervision Algorithms (Alive, Timeout part of Deadline) right after Mode Switch (incl. right after calling WdgM\_Init) and resulting updates of the states (Local Supervision Status and Global Supervision

31 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The communication between the driver and the transceiver is performed via ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must be handled within the FlexRay Transceiver

synchronously if possible and asynchronously where required.

<span id="page-30-1"></span>**4.4 Specification of Watchdog Manager (UID 80, SWS)**

(WdgM). For details, see chap. 4 of SWS WdgM.

Status) requires further clarification.

next release(s).

chronously.

Driver.

<span id="page-31-0"></span>**4.5 Specification of CAN State Manager (UID 253, SWS)**

<span id="page-31-1"></span>**4.6 Specification of FlexRay State Manager (UID 254, SWS)**

communication on a FlexRay cluster.

are left open for the implementation:

the arguments to the trace message.

arguments.

• Which CC is used to transmit the wakeup pattern

• Handling of inconsistent POC states in the CCs

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

This specification only defines the straightforward case for starting and stopping the

For the case of multiple CC of one ECU assigned to one FlexRay cluster some items

<span id="page-31-2"></span>**4.7 Specification of Basic Software Mode Manager (UID 313, SWS)**

Maximum one instance of the BSW Mode Manager may be used within a partition.

<span id="page-31-3"></span>**4.8 Specification of Diagnostic Log and Trace (UID 351, SWS)**

VFB Tracing: Currently, VFB Trace only supports the non-verbose mode. I.e., the Dlt module will send out the arguments in a raw format, simply doing a memory copy of

The Dlt data type model does NOT support arbitrarily nested complex data types, which AUTOSAR does. So there is no generic way to transform arguments given to

An ASAM Fibex description cannot be generated by the Dlt module as the in-memory representation might not be compliant to the SWCD data type description of the

Although Log and Trace Protocol version "2" (compare [\[2\]](#page-4-1)) is already available, the Dlt

32 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

module currently only supports version "1" of the Log and Trace Protocol [\[3\]](#page-4-2).

the VFB Trace hook functions into Dlt data types needed for the verbose mode.

<span id="page-32-0"></span>**4.9 Specification of UDP Network Management (UID 414, SWS)**

One NM-Cluster can have only one instance of UdpNm in one node.

• UdpNm is only applicable for TCP/IP based systems.

<span id="page-32-1"></span>**4.10 Specification of Socket Adaptor (UID 416, SWS)**

scheme is included in this specification as an option.

responsible for managing the used port numbers.

ECU.

default.

used.

unacceptably high percentage.

• One instance of UdpNm is associated with only one NM-Cluster in one network.

• One instance of UdpNm is associated with only one network within the same

The AUTOSAR UdpNm algorithm shall support up to 250 nodes per NM-Cluster by

Note: The AUTOSAR UdpNm algorithm can support an arbitrary number of nodes per NM-cluster (even more than default 250 nodes per cluster, if necessary) - it is only a matter of configuration, since the upper limit is not fixed and depends on the trade off between response time, fault-tolerance and resulted bus load configured for the AUTOSAR UdpNm coordination algorithm. This might depend on the physical layer

The transmission of data using TCP/IP over Ethernet requires about 60 bytes of header information. This implies that for small messages the header overhead may reach an

To avoid further protocol overhead, the use of a single socket connection per PDU is described here. However, this solution is very resource intensive, particularly if many small PDUs are to be transmitted. One solution described here as an option is to add a small PDU header, containing an ID and length information. This enables transmission of multiple PDUs via one socket connection. Additionally, a resource conservation

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementers responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

SOME/IP Protocol Specification [\[4\]](#page-4-3) specifies to check Protocol Version prior to the check of Service ID and Method ID to be valid. SoAd does not check Protocol Version. Independent of future version It will always interpret the first 4 bytes as message ID

33 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

This specification does not prescribe a certain physical layer or data rate.

(header ID in this document) and the second 4 bytes as payload length.

SOME/IP Protocol Specification [\[4\]](#page-4-3) specifies to check Interface Version prior to the check of Method ID to be valid. SoAd does not check Interface Version. SoAd performs routing to configured Message IDs independent of the contained Interface Version on

SOME/IP Protocol Specification [\[4\]](#page-4-3) specifies to check Service ID and Method ID to be

SoAd checks the SOME/IP message ID (header ID in this document) which is a combination of service ID and method ID. If the ID is not valid the module is not capable to respond with corresponding error codes. Instead, runtime error

SOME/IP Protocol Specification [\[4\]](#page-4-3) specifies with [PRS\_SOMEIP\_00535] that all Transport Protocol Bindings shall support transporting more than one SOME/IP message in a Transport Layer PDU. In case of TCP this requirement is out of SoAd scope since the message packing and transportation over a TCP stream can not be influenced by SoAd. In case of UDP collecting of SOME/IP message is limited to IF API only. According to [SWS\_SoAd\_00553] a SOME/IP message will be retrieved from upper layer via TP API and immediately sent over UDP. Packing of messages is not

<span id="page-33-0"></span>**4.11 Specification of a Transport Layer for SAE J1939 (UID 425,**

The AUTOSAR architecture contains several communication system specific transport layers (J1939Tp, CanTp, FrTp, etc.). All of these modules need to have identical APIs, with the exception of API functions for which the PduR has separate configuration

The J1939Tp module does not implement the TriggerTransmit API, because it is only

The Ethernet Driver module is only able to handle a single thread of execution. The

It is not possible to transmit data which exceeds the available buffer size of the used controller. Longer data has to be transmitted using the Internet Protocol (IP) or Trans-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behavior.

34 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-33-1"></span>**4.12 Specification of Ethernet Driver (UID 430, SWS)**

valid. Invalid IDs shall be responded with corresponding error codes.

dedicated routing paths.

SOAD\_E\_INV\_PDUHEADER\_ID is raised.

foreseen and not supported in this case.

needed for time triggered bus architectures.

execution must not be preempted by itself.

mission Control Protocol (TCP).

**SWS)**

abilities.

<span id="page-34-0"></span>**4.13 Specification of Ethernet Transceiver Driver (UID 431, SWS)**

The Ethernet Transceiver Driver module is only able to handle a single thread of exe-

<span id="page-34-1"></span>**4.14 Specification of a Diagnostic Communication Manager for**

The J1939 Diagnostic Communication Manager implements only a subset of 'Diagnos-

NACK is not provided for received DMx messages that are not supported or not con-

<span id="page-34-2"></span>**4.15 Specification of a Request Manager for SAE J1939 (UID 611,**

The J1939 Request Manager only implements Request, Request2, and Acknowledge-

<span id="page-34-3"></span>**4.16 Specification of Network Management for SAE J1939 (UID**

The J1939 Network Management module does not support all features defined in [\[5\]](#page-4-4),

• Changing the NAME of a node using the Name Management protocol.

<span id="page-34-4"></span>**4.17 Specification of TCP/IP Stack (UID 617, SWS)**

responsible for managing the used port numbers.

• Detection of address violations by messages other than AddressClaimed.

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

35 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Changing the address of a node after reception of CommandedAddress or after

cution. The execution must not be preempted by itself.

**SAE J1939 (UID 610, SWS)**

**SWS)**

**612, SWS)**

an address loss.

especially:

tic messages' as defined in Table 1: Supported DMx messages.

The DM13 does not support "Suspend Signal" "Suspend Duration".

figured. This restriction mainly affects handling of DM07 and DM13.

ment PGs. It does not provide support for the Transfer PG.

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementer's responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

Although a CDD interface is specified, allowing additional upper layer modules, a fanout of one socket to multiple upper layer modules is not intended to be supported.

• A TLS implementation shall not support data compression or decompression.

• No support for dynamic "downgrading" of a TCP connection with an established

• Static TLS connection assignment is bound to the port configuration of the server. Thus, using different TLS settings for different connections (possibly originating

This specification does not prescribe a certain physical layer or data rate.

The AUTOSAR TLS implementation has the following limitations:

• No support for secure connection over UDP (e.g. for DTLS)

• No session hash and extended master secret IETF RFC 7627

TLS connection to a plain TCP connection (without TLS)

The AUTOSAR IPsec implementation has the following limitations:

<span id="page-35-0"></span>**4.18 Guide to BSW Distribution (UID 631, EXP)**

restrictions, which may not apply to future releases of AUTOSAR:

the properties of the Mem driver mentioned in subsection 2.5.8.

• Communication between master and satellites is not standardized.

from different clients) to the same server port is not possible.

• IPsec in "tunnel mode" is not supported right now. Transport mode only.

The support for Basic Software Allocation in AUTOSAR is currently limited to backward compatible changes (w.r.t. AUTOSAR 4.0.3). This currently results in the following

• BSW functional clusters and their AUTOSAR BSW Cluster Interface are not stan-

Since the concept "Memory Stack Rework" [2.1.1.1.5](#page-13-2) is still draft, this also applies to

36 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Session renegotiation shall not be supported.

• No client Hello padding extension IETF RFC7685

• No support for TLS versions lower than 1.2.

• No support of FQDN

• IPv6 is not supported.

dardized.

• Multicast is not supported.

<span id="page-36-0"></span>**4.19 Specification of Large Data COM (UID 655, SWS)**

• The Signal is of type byte array with either fixed or dynamic length

• Transmission mode is either triggered or triggered without repetition

<span id="page-36-1"></span>**4.20 Specification of Wireless Ethernet Driver (UID 798, SWS)**

TCP/IP) can be extended in future releases of the AUTOSAR standard.

the Basic System Standards Profile from Car-2-Car-Consortium.

• It is not possible to transmit data which exceeds the available buffer size of the

• AUTOSAR supports currently only wireless communication using IEEE 802.11p. Other 802.11 standards (e.g. for infrastructure networks and integration with

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

• AUTOSAR R20-11 only focuses on the European version of car-to-car communication as defined by ETSI. Extension to other regions are planned for future

• The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented as "draft" in this software specification. Refer to chapter 10 for more

37 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• PDU contains only 1 Signal and no ISignalGroup

• Transmission mode selection is not used

• No update bit is used

• No Rx/Tx Filtering

• No TP Fan-out

used controller.

information.

• No Signal Invalidation

• No minimum delay time is used

• No timeout supervision is used

• No byte order conversion is used

releases of the AUTOSAR standard.

Efficient COM:

Large data COM supports communication of linear opaque byte wise data in a very resource-saving way. It does so by skipping all functionality not required for event based non-cyclic communication. Large data COM does not apply any changes like for instance endianness conversion to the data it transports. Prerequisites for usage of

<span id="page-37-0"></span>**4.21 Specification of Wireless Ethernet Transceiver Driver (UID**

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented

The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus Mirroring module both as source and destination bus (see [SWS\_Mirror\_00001]).

The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in chapter 8. The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface, and it does not receive

In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN-FD to CAN, CAN to LIN, FlexRay to CAN, Ethernet to CAN, or Ethernet to FlexRay.

The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception buffers are assigned (possibly as a FIFO)

Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The Timestamp reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported FrameID. The cycle contained in the reported FrameID is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be

A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the serialized PDUs

38 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

transmitted in the expected cycle, it is then deferred to the next suitable cycle.

as "draft" in this software specification. Refer to chapter 10 for more information.

<span id="page-37-1"></span>**4.22 Specification of Bus Mirroring (UID 873, SWS)**

The Bus Mirroring module does not fragment mirrored frames.

**799, SWS)**

control messages on the destination bus.

shall be routed directly to the destination bus.

will be mirrored.

The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the AUTOSAR

<span id="page-38-0"></span>**4.23 Specification of Software Cluster Connection module (UID**

The specification currently supports a limited number of BSW modules. Furthermore, for the supported BSW modules, the functionality and APIs available for Applicative Software Clusters is only subset of the overall functionality. In addition, the available

<span id="page-38-1"></span>**4.24 Explanation of Application Interface of AD/ADAS vehicle mo-**

The logical architectures proposed do not restrict the development or products of com-

39 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Ethernet Switch Driver.

**974, SWS)**

VFB communication features are restricted.

**tion control (UID 988, EXP)**

panies or organizations participating in AUTOSAR.

R21-11 supersedes R20-11

• Support for CpSoftwareCluster

• Add Curvature request interface • Add interface list as appendix

• No content changes

• No content changes

• No content changes

• No content changes

• Initial release

• minor corrections / clarifications / editorial changes

• Expand ADAS function scope: ACC to include standstill, LKA to remove speed limit

• Minor corrections / clarifications / editorial changes

• Added examples showing static debugging, CAT1

interrupts, and VFB Hooks • Minor corrections and updates

(SRS\_BSW\_00304)

(SRS\_BSW\_00477)

• Exclusive use of AUTOSAR data types

• Introduction of C99 standard in AUTOSAR

• Minor corrections • Editorial changes

<span id="page-39-0"></span>**5 Release history**

<span id="page-39-1"></span>**5.1 Release R21-11**

Name Specification history entry

Application Design Patterns Catalogue • Editorial changes Application Interfaces User Guide • No content changes

Complex Driver design and integration guideline • No content changes Description of the AUTOSAR standard errors • No content changes

Explanation of Application Interfaces of the Chassis Domain • No content changes

Explanation of Error Handling on Application Level • No content changes Explanation of Firmware Over-The-Air • No content changes Explanation of Interrupt Handling within AUTOSAR • No content changes

General Requirements on SPAL • No content changes

General Requirements on Basic Software Modules • Allowance of function pointers (SRS\_BSW\_00371)

5

40 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Explanation of Application Interface of AD/ADAS vehicle

Explanation of Application Interfaces of Occupant and

Explanation of Application Interfaces of the Body and

Explanation of Application Interfaces of the Powertrain

Explanation of Classic Platform Software Architectural

Explanatory Document for usage of AUTOSAR

Explanation of CP Software Cluster Design And Integration

Explanation of Application Interfaces of the HMI, Multimedia

Pedestrian Safety Systems Domain

motion control

Comfort Domain

Engine Domain

RunTimeInterface

Decisions

Guideline

and Telematics Domain

Basic Software Module Description Template • Modified compiler abstraction

Diagnostic Extract Template • Support for Authentication service

Classic Platform Release Overview • Release Life Cycle Status: R21-11 is in Evolution,

corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation • Changed Document Status from Final to published

• Contradiction solved in SWS\_Xfrm\_00108

• Added Memory Driver, Memory Access

• redesigned modeling of Virtual Interfaces • described modeling of BSW Module Extensions • described modeling of union datatypes and function

• changed document title to: Methodology for Classic

• Extended acronyms / abbreviations and references

• Added support for independent development of CP

• Removed restriction for BSW partitions per core

/Asynchronous"

switching • Editorial Changes

Platform

pointer datatypes

• No content changes

• Improved linking of terms

• Added detailed change history

mapping

• Editorial changes

Software Clusters

and Memory Access

4

General Specification of Basic Software Modules • Introduce C99 standard in AUTOSARMinor

General Specification of Transformers • Clarification of APIs defined as "Synchronous

Guide to Mode Management • Added chapter on PduR routing path group

List of Basic Software Modules • Added AUTOSAR Run-Time Interface

Methodology for Classic Platform • Minor corrections and editorial changes

Modeling Guidelines of Basic Software EA UML Model • redesigned modeling of Generic Interfaces

Requirements on Bus Mirroring • Added missing requirement for CAN ID and LIN PID

Requirements on CAN • Added requirement for hardware time stamping

Requirements on Communication • Removed I-PDU counter and I-PDU replication

5

41 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Layered Software Architecture • Incorporated draft concept for new Memory Driver

Guide to BSW Distribution • Clarified partition scope of MCAL

Integration of Franca IDL Software Component Descriptions • No content changes

Macro Encapsulation of Interpolation Calls • No content changes

Modeling Show Cases Report • No content changes NV Data Handling Guideline • No content changes Overview of Functional Safety Measures in AUTOSAR • No content changes Requirements on ADC Driver • No content changes Requirements on AUTOSAR Features • Updated to C9

Requirements on BSW Modules for SAE J1939 • Converted to LATEX

Requirements on Core Test • No content changes Requirements on Crypto Stack • Editorial changes

Requirements on Basic Software Module Description

Template

Name Specification history entry

• Added functional requirements on Tracing • Removed some superfluous requirements • Adjusted spec items to module name

• Validation of Ethernet Wake on data line

• No content changes

(SRS\_MemHwAb\_14033 to

SRS\_ModeMgm\_09268

the available Partial Networks)

coordination functionality)

• Editorial Changes

obsolete

rework

SRS\_MemHwAb\_14056) due to Memory stack

• Removed SRS\_ModeMgm\_09252 (BswM shall be able to directly request communication modes for

• SRS\_ModeMgm\_09249 (PNC gateway and

4

Name Specification history entry

Requirements on Diagnostic Extract Template • No content changes Requirements on DIO Driver • No content changes Requirements on ECU Configuration • No content changes Requirements on ECU Resource Template • Editorial changes Requirements on EEPROM Driver • No content changes Requirements on Ethernet Support in AUTOSAR • Validation of 10BASE-T1S

Requirements on Firmware Over-The-Air • No content changes Requirements on Flash Driver • No content changes Requirements on Flash Test • No content changes Requirements on FlexRay • No content changes Requirements on Free Running Timer • No content changes Requirements on Function Inhibition Manager • No content changes Requirements on Gateway • No content changes Requirements on GPT Driver • No content changes.

Requirements on I/O Hardware Abstraction • No content changes Requirements on ICU Driver • No content changes Requirements on I-PDU Multiplexer • No content changes Requirements on Libraries • No content changes Requirements on LIN • No content changes Requirements on MCU Driver • No content changes

Requirements on Memory Services • No content changes

Requirements on Module XCP • No content changes Requirements on OCU Driver • No content changes Requirements on Operating System • Updated traceability Requirements on Port Driver • Editorial Changes Requirements on PWM Driver • No content changes Requirements on RAM Test • No content changes Requirements on Runtime Environment • No content changes

Requirements on Memory Hardware Abstraction Layer • Added MemAcc and Mem related requirements

Requirements on Mode Management • Removed Draft from SRS\_ModeMgm\_09266 and

Requirements on Safety Extensions • Changed Document Status from published to

5

42 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Requirements on Debugging, Tracing and Profiling support

Requirements on Hardware Test Manager on start up and

of AUTOSAR Components

shutdown

4

communication

• Editorial changes.

SRS\_Spi\_12256

• No content changes

• Support of Diagnostic Services

• Clean-up of diagnostics service needs • New writing strategy for NvRAM

• Fixed description of return values

• Fixed UserId parameter range

• Overall review and clarification

• New ARTI API and Errors

• ARTI introduced as BSW Module "Arti"

(BswM\_SoAd\_SoConModeChg)

its configuration to obsolete

• Editorial Changes

corrected

• Improved linking of terms

• minor corrections / clarifications / editorial changes

• Extended acronym and related documents tables

• Setting BswM\_WdgM\_RequestPartitionReset and

• Artifact inclusion based on ArtifactAnalysis

Requirements on Software Cluster Connection module • Support of Signal and SOME/IP based

Requirements on Software Component Template • Uptrace to RS\_Main\_00050 corrected.

Requirements on SPI Handler/Driver • Modified requirements: SRS\_Spi\_12197,

Software Component Template • Introduction of imposition times for constraints

Name Specification history entry Requirements on Secure Onboard Communication • No content changes

Requirements on SW-C and System Modeling • No content changes Requirements on System Template • No content changes Requirements on Time Service • No content changes Requirements on Transformer • No content changes Requirements on TTCAN • Editorial changes Requirements on Vehicle-2-X Communication • No content changes Requirements on Watchdog Driver • No content changes Safety Use Case Example • No content changes

Specification of a Request Manager for SAE J1939 • Converted to LATEX

Specification of a Transport Layer for SAE J1939 • No content changes Specification of ADC Driver • SWS\_ADC\_00338 modified

Specification of Basic Software Multicore Library • No content changes

Specification of Bulk NvData Manager • No content changes

Specification of Bus Mirroring • Added detailed change history

Specification of AUTOSAR Run-Time Interface • Introduced SWS items into specification

Specification of Basic Software Mode Manager • Adding new mode request for SoAd

Specification of Bit Handling Routines • No content changes (only converted to LaTex)

5

43 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification and Integration of Hardware Test Management

Specification of a Diagnostic Communication Manager for

at start up and shutdown

SAE J1939

• Removed SWS\_Can\_00485 and

• Minor corrections/clarifications

• Fixes for Partial Networking extensions

CanSM\_TransceiverModeIndication()

• Communication mode notification to ComM after

• Clean-up in CANSM\_BSM regarding REPEAT\_MAX

• Added support for independent development of CP

• minor corrections / clarifications / editorial changes

status with Nm and set the usage of ComSignals to

• Introcuded ComMChannelPerTxOnlyPnc to support

• Set requirements to valid which relates to forward an wake up request if an PNC is actively requested • Re-worked the service interfaces to support the Pn

• Changed Document Status from Final to published

• Clarification of key format description for SHE-Keys

• Input and Output be optional for AEAD encrypt and

• Changed the scope of CanIndex from local to ECU

• Minor corrections / clarifications / editorial changes;

ECUC\_Can\_00466

• Editorial changes

initialization clarified

• Editorial changes

Software Clusters

transmission-only PNCs

• Marked specification as obsolete

• Clarification about key state after Crypto\_KeyElementSet() API.

decrypt in update mode

• Clarifications

obsolete

learning phase

corrected.

/ No Never-Give-Up Strategy

global

4

Specification of CAN Driver • Timestamp requirements were added

Specification of CAN Interface • Support hardware-based timestamping

Specification of CAN Transceiver Driver • Updated state machine behavior for CanTrcv\_Init

Specification of COM Based Transformer • Updated buffer reservation in transformer chain Specification of Communication • Removed I-PDU counter and I-PDU replication

Specification of Communication Manager • Introduced dedicated APIs to synchronize the PNC

Specification of Communication Stack Types • Added CbkHandleIdType in Type definitions

Specification of Core Test • Artifact inclusion based on ArtifactAnalysis

Specification of CRC Routines • Minor corrections / clarifications / editorial changes

5

44 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Compiler Abstraction • Deleted SWS\_COMPILER\_00051

Specification of Crypto Driver • Clarification of Sync/Async for APIs

Specification of CAN Network Management • Rework of Partial Networking

Specification of CAN State Manager • Note added for

Specification of CAN Transport Layer • Improve Error handling

Name Specification history entry

4

Specification of Crypto Interface • CryIf\_KeyGenerate() and CryIf\_RandomSeed() are

Specification of Crypto Service Manager • Harmonize definition of CRYPTO\_ALGOMODE

Specification of Default Error Tracer • Inconsistency between SWS\_Det\_00024 and

Specification of Diagnostic Communication Manager • Incorporation of Concept 670 Classic Platform

Specification of Diagnostic Event Manager • OBD on UDS supported

Specification of Diagnostic Log and Trace • Bugfixes and corrections

Specification of DIO Driver • Cleaned return codes

Specification of ECU Resource Template • Editorial changes

Specification of ECU Configuration • Extend EcucParameterDefs with

Specification of Diagnostic over IP • Most APIs reporting development errors no longer

5

45 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

always synchronous

for SHE-keys

• Editorial changes

adapted.

Flexibility

14229-1:2020

14229-1:2020

• Editorial changes

• Editorial changes

return with E\_NOT\_OK • Removed obsolete elements

symbolicNameValue to support PublishedInformation. • Added withAuto support to EcucAbstractReferenceDef.

0x19

0x19

between CryptoDrv and Csm

• Added key format description in CSM/Crypto Driver

• Added Clarification on seeding and generation of

SWS\_Det\_00009 solved. Also SWS\_Det\_00208

• Clarification of APIs defined as "Synchronous /Asynchronous" (Det\_ReportError) • Editorial change (converted to LaTex)

• Separated SAE J2012\_4 DTCs and UDS DTCs

• Support subfunctions 1A and 56 for UDS services

• SAE J2012\_4 DTCs and UDS DTCs seperated • Add Pending / Busy in Dem\_GetDTCSuppression /

• Removal of the Mirror Memory following ISO

• Limit OBD DTCs to primary fault memory

• Support subfunctions 1A and 56 for UDS services

• Removed the Mirror Memory following ISO

• OBD on UDS shall be supported

Dem\_SetDTCSuppression

random numbers in the crypto stack • removed superfluous parameter keyId in CsmJobXXX interface operations

Name Specification history entry

• Updates on error handling

write operations.

modified

(no "Draft" tag)

• Updates on

COncept

• Removed section

• Editorial changes

requirements

• Editorial changes

modified

corrected

• Removed SWS\_EthIf\_00248

"ETHSM\_STATE\_ONLINE" and "ETHSM\_STATE\_WAIT\_OFFLINE"

• Detailing added in buffer handling

• Artifact inclusion based on ArtifactAnalysis

• Editorial change (converted to LaTex)

API interface to Ea.

• EepJobCallCycle renamed to

• Silent communication added • EthGetRxStatsApi added

• Minor content changes, clarifications

• Ea\_Cancel() service is now asynchronous. • Added support for buffer alignment for read and

• Replaced Eep by MemAcc module as lower layer

EepMainFunctionPeriod and moved from EepInitConfiguration to EepGeneral

• Support SPI interface for external devices

• EthernetWakeOnDataLine Specification items valid

• Clarification on Return codes and error reporting

ReworkofPNCrelatedComM-andNMhandling

EthIfSwitchTimeStampIndication-Config

• Updated uptraces of Security Event tables

• Clarified return values and development errors • Removed EthSwtMgmtInfoIndicationTimeout related

• Clarification on "Synchronous /Asynchronous" APIs

4

Specification of ECU State Manager • Updates on wakeup handling (ethernet wakeup)

Specification of EEPROM Abstraction • Ea\_SetMode() service is removed.

Specification of EEPROM Driver • Removed SWS\_Eep\_00047

Specification of Ethernet Interface • Updates on 10BASE-T1S

Specification of Ethernet State Manager • Update state machine behaviour in

Specification of Ethernet Transceiver Driver • New runtime error and return code handling

Specification of Extended Fixed Point Routines • Service ID field for specific API functions changed

5

46 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Ethernet Switch Driver • Added 10BASE-T1S support

Specification of Ethernet Driver • New runtime error and return code handling

Name Specification history entry

• Artifact inclusion based on ArtifactAnalysis

• Editorial change (converted to LaTex)

• Removed return codes for Det errors • Removed definitions of NVM functions

• Changed occurrences of

function. • Editorial changes.

FrNmPassiveModeEnabled.

SWS\_Fim\_CONSTR\_00001

regarding the data structure.

communication error

containers

• Correct sequence diagrams in chapter 9.4.

• Additional Internal Security Events signals

• Replaced handdrawn sequence charts by generated

contain ContainedIpdus with Last-is-Best semantic

• Avoid possible interpretation of queue bypass for

• clarification of Internal Security Event

• Shortening of IPDUs if possible

FRNM\_PASSIVE\_MODE\_ENABLED to

• Changes to Synchronized PNC shutdown. • Uptrace from SRS\_Nm changed to RS\_Nm

SWS\_Mfl\_00848 added for "Mfl\_FloatToIntCvrt\_f32"

of Mfx\_DivShLeft function (SWS\_Mfx\_00058) added

• FlsCallCycle renamed to FlsMainFunctionPeriod and moved it from FlsConfigSet to FlsGeneral

corrected

4

Specification of Fixed Point Math Routines • Missing input parameter and return value description

Specification of Fixed Point Interpolation Routines • No content changes (only converted to LaTex)

Name Specification history entry

Specification of Flash Driver • Removed SWS\_Fls\_00109

Specification of Flash EEPROM Emulation • Updated for new memory stack

Specification of Flash Test • SWS\_FlsTst\_00019 removed

Specification of FlexRay Interface • Clarification on shortening of L-SduLength

Specification of FlexRay Network Management • Note added under SWS\_FrNm\_00492

Specification of Floating Point Math Routines • New requirements SWS\_Mfl\_00843 and

Specification of Function Inhibition Manager • SWS\_Fim\_CONSTR\_0001 changed to

Specification of GPT Driver • Update optional interfaces relative to EcuM

Specification of ICU Driver • Clean up of ICU\_ConfigType related requirements

Specification of Intrusion Detection System Manager • Added subcontainers for Timestamp and Signature

Specification of I-PDU Multiplexer • Rework of assembly strategy of a ContainerIpdu that

5

47 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of FlexRay AUTOSAR Transport Layer • No content changes Specification of FlexRay Driver • No content changes

Specification of FlexRay ISO Transport Layer • No content changes

Specification of FlexRay State Manager • No content changes Specification of FlexRay Transceiver Driver • Header file cleanup Specification of Floating Point Interpolation Routines • Converted to LaTeX

Specification of Hardware Test Manager • No content changes Specification of I/O Hardware Abstraction • No content changes

Therefore extend the LdComUser configuration and introduced handle-id-based call-back functions

• Removed inconsistent requirements regarding availability of LinIf\_CheckWakeup and LinIf\_WakeupConfirmation APIs

SWS\_Mcu\_00035, SWS\_Mcu\_00030 and

• Cleaned up unresolved references in traceability

• Description regarding alignment is too strict for

• Added Description of Profile 8m and 44m (E2E for

• Clarification regarding validation in NvM\_WriteBlock

• Add upstream requirements

LinChannelWakeupSupport • Cleanup of Error classification chapter • Header file for EcuM\_CheckWakeup changed

• Minor corrections

SWS\_Mcu\_00031

some targets

methods)

• Removed chapter 10

MemoryStackRework

• Migration from doc to latex

specification

• Cleanup diagrams in chapter 10

ComputerRuntimeInitialization • Deprecate compiler abstraction

4

Specification of Large Data COM • Introduced the support for "Software Clusters".

Specification of LIN Interface • Added the API table of <User>\_GotoSleepIndication

Specification of LIN State Manager • Corrected Figure 7 and SWS\_LinSM\_00233

Specification of Memory Abstraction Interface • Improve the structure of the 'error sections'

Specification of Memory Mapping • POWER\_ON\_INIT behaviour does not match

Specification of Module E2E Transformer • Added Concept 700 text and figures (E2E for fields)

Specification of MCU Driver • Removed SWS\_Mcu\_00131, SWS\_Mcu\_00054,

Specification of LIN Transceiver Driver • Cleaned error codes

Specification of Memory Access • Initial release Specification of Memory Driver • Initial release

Specification of Module XCP • No content changes Specification of Network Management for SAE J1939 • No content changes

Specification of Network Management Interface • Several quality improvements

Specification of NVRAM Manager • Changes related to the concept 691

Specification of OCU Driver • Removed the Ocu\_ConfigType data structure

5

48 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of LIN Driver • Clarification of configuration parameter

Name Specification history entry Specification of Key Manager • Editorial changes

• New configuration options for placement of callouts.

• Minor correction / clarification / editorial changes

protocol module to local upper layer modules

communication interface modules to a local upper

• Cleaned up chapter 7 and clarified buffering concept • Same PduRRoutingPath may be assigned to multiple PduRRoutingPathGroups

• Inter-Partition Gateway Routing Relations are

<Modul>\_ConfigTypes are introduced as implementation specific and therefore additional requirements did not make sense anymore • Runtime error added on SWS\_Pwm\_00200

Asynchronous (RamTst\_ErrorNotification, RamTst\_TestCompletedNotification)

• Minor corrections / clarifications / editorial changes

multicast address pre-defined by a ClientService • Consideration of the connection status of a security associations for clients and servers was added • Harmonization of Specification of Service Discovery and Service Discovery Protocol specification: **–** removal of duplicate specification items **–** moving of specification items from

Discovery Protocol specification

• Minor bugfixes and editorial change

Specification of Service Discovery to Service

• Clarification and clean up of Multicast TP Tx PDU

• Update of RES\_SCHEDULER handling.

• Added fan-in (n:1) support for multiple

layer module

Forwarding • Editorial changes

described in more detail

• Requirements tracing improved.

• New writing strategy for NvRAM

obsolete

and corresponding notes

• API changes and clarifications (SetScheduleTableAsync, GetNumberOfActivatedCores)

4

Specification of PDU Router • Added multicast (1:n) support from a transport

Specification of Platform Types • Editorial changes and clarifications.

Specification of PWM Driver • SWS\_Pwm\_00061 removed as

Specification of Port Driver • Removed SWS\_Port\_00072 and SWS\_Port\_00073

Specification of RAM Test • Clarificaton on APIs defined as Synchronous /

Specification of RTE Software • Independent COM support for Software Clusters

Specification of Safety Extensions • Changed Document Status from published to

Specification of Secure Onboard Communication • Minor corrections / clarifications / editorial changes Specification of Service Discovery • Introduced optional functionality to subscribe to a

5

49 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Name Specification history entry

Specification of Operating System • Further updates to ARTI sections

SoAdSocketSoConModeChgBswM-Notification • Added limitations for SomeIP protocol handling.

• Introduced SoAd\_IsConnectionReady() to retrieve

• signal and SOME/IP based communication from Software Components located in an Applicative

• connection to diagnostic services as Dem, FiM,

• Software Cluster Service Resources for connection of WdgM instances in different Software Clusters

• SOME/IP Header encoded in network byte order • Clarification on SOMEIPLegacyStringSerialization • Optional method arguments not supported

• Clarification on processing order of header fields in

• Removed SOMEIPXF\_E\_UNKNOWN\_SERVICE and SOMEIPXF\_E\_UNKNOWN\_METHOD • Introduction on External Trigger Events

• Clarification on ISignal length of external trigger

• New configuration parameter: ECUC\_Spi\_00249

• Editorial changes, errors descriptions updated,

• Reworked or rephrased requirements: SWS\_Spi\_00128, SWS\_Spi\_00382, SWS\_Spi\_00360, SWS\_Spi\_00170, SWS\_Spi\_00150, SWS\_Spi\_00185, SWS\_Spi\_00328, SWS\_Spi\_00329, SWS\_Spi\_00154, ECUC\_Spi\_00208, ECUC\_Spi\_00214, ECUC\_Spi\_00202, ECUC\_Spi\_00204, ECUC\_Spi\_00205, ECUC\_Spi\_00234, ECUC\_Spi\_00242, ECUC\_Spi\_00197, ECUC\_Spi\_00198, ECUC\_Spi\_00199, ECUC\_Spi\_00236 • Removed requirements: SWS\_Spi\_00108, SWS\_Spi\_00155, SWS\_Spi\_00152, SWS\_Spi\_00271, SWS\_Spi\_00008, SWS\_Spi\_00009, SWS\_Spi\_00010, SWS\_Spi\_00063, SWS\_Spi\_00064,

SoAdSocketTcpRetransmissionTimeout

SoAd-SocketTcpAutoConnectTimeout

• Introduced config parameter

• Introduced config parameter

connection status from TcpIp

• Clarification on Interface Version

AUTOSAR CP

• Editorial Changes

SWS\_Spi\_00344

5

50 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

SpiDataWidth up to 64bits

event

Software Cluster

Dcm.

4

Name Specification history entry

Specification of Software Cluster Connection module added support for

Specification of Socket Adaptor • Introduced config parameter

Specification of SOME/IP Transformer • Clarification on network representation

Specification of SPI Handler/Driver • Chapter 10 diagrams updated

4

• Editorial Changes

• Editorial changes

corrected.

Time

• New profiles 8m, 44m

• API for cloning of timebases added

• Minor corrections and clarifications

• Sync reception delay corrected • Sequence Counter specified

• New parameter for handling of • Sequence Counter jumps introduced • Migration to Latex Based document

• Bugfix for Time Validation

obsolete and replaced • Traceability directly to RS\_Nm

• Scrubbing and editorial changes

development error is reported

• Corrected description of the attribute ExecutionOrderConstraint.orderedElement • Corrected spelling errors and incorrect captions

• Improved synchronized Pnc shutdown

• NM PDU filter algorithm and aggregation of internal and external requested partial networks is now

• Removed De-Init and re-Init requirments

• Rate correction of the sync reception delay added • Several minor clarifications and corrections

• Hysteresis added for sequence counter validation

• Small enhancement to improve precision of Global

Specification of Standard Types • Added SWS\_Std\_00031 (NULL\_PTR)

Specification of Synchronized Time-Base Manager • Support for CAN HW timestamping added

Specification of Time Service • Artefact inclusion based on ArtefactAnalysis

Specification of Time Synchronization over Ethernet • Origin Time Stamp calculation corrected

Specification of Time Synchronization over FlexRay • Hysteresis added for sequence counter validation

Specification of Timing Extensions • Removed some obsolete elements

Specification of UDP Network Management • Added handling of internal requested Pnc

Specification of Vehicle-2-X Geo Networking • Correction in V2xGn\_TxConfirmation prototype

5

51 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Vehicle-2-X Management • Return codes and error reporting added Specification of Watchdog Driver • Removed "E\_NOT\_OK" return code when

Specification of TTCAN Driver • No content changes Specification of TTCAN Interface • No content changes

Specification of Vehicle-2-X Basic Transport • Editorial changes Specification of Vehicle-2-X Facilities • Editorial Changes

Specification of Watchdog Interface • Editorial changes

Specification of TCP/IP Stack • Add TcpIp\_IsConnectionReady()

Specification of Time Synchronization over CAN • CAN HW timestamping added

Name Specification history entry

Specification of SW-C End-to-End Communication

Protection Library

Supervised Entity ID values, between SWS WdgM

the number of segments that shall be transmited in a burst and a SeparationTime between these bursts

• Rework of TLS modeling using IANA Parameters

• Minor corrections / clarifications / editorial changes;

• Introduction of Affinity Constraints

For details please refer to the ChangeDocumentation

• No content changes

• Set "Partition Restart / Shutdown" feature to

incl. support of multiple main functions

• Removed the redundant parameter WdgMDemStoppedSupervisionReport • Extended to support supervision for Clustered Software Architecture (Classic Platform Flexibility),

• Fixed configuration ranges

• Editorial changes

were added

• Several minor bugfixes • Editorial changes

4

Specification of Watchdog Manager • Resolved inconsistency regarding determination of

Specification on SOME/IP Transport Protocol • Optional parameters to define a BurstSize to specify

52 of 52 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

and TPS

obsolete

Name Specification history entry

Specification of Wireless Ethernet Driver • No content changes Specification of Wireless Ethernet Transceiver Driver • Header File Cleanup

Supplementary material of general blueprints for AUTOSAR • No content changes SW-C and System Modeling Guide • No content changes

Utilization of Crypto Services • No content changes Virtual Functional Bus • No content changes

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including

Automatic Generation

System Template • Rework of Log and Trace model