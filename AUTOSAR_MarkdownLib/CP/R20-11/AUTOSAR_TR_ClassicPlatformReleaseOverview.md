Release Life Cycle Status: R20-11 is in Evolution, R20-11 supersedes R19-11

**Document Title** Classic Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 0

Overview

**Document Change History**

1 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

[2.1 Release R20-11](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Introduced Concepts](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Impact of Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [2.1.1.3 Validated Concepts](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [2.1.2 Specifications](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.1.2.1 New Specifications](#page-18-2) . . . . . . . . . . . . . . . . . . . 19 [2.1.2.2 Migrated Specifications](#page-19-0) . . . . . . . . . . . . . . . . 20 [2.1.2.3 Obsolete Specifications](#page-19-1) . . . . . . . . . . . . . . . . 20 [2.1.2.4 Removed Specifications](#page-19-2) . . . . . . . . . . . . . . . . 20 [2.1.2.5 Reworked Specifications](#page-20-0) . . . . . . . . . . . . . . . . 21 [2.1.2.6 Moved Specification parts](#page-20-1) . . . . . . . . . . . . . . . 21 [2.1.3 Release Documentation](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [2.2 History information in AUTOSAR](#page-20-3) . . . . . . . . . . . . . . . . . . . . . 21

[2 Summary of changes](#page-12-0) 13

[3 Specification overview](#page-21-0) 22

[4 Remarks to known technical deficiencies](#page-30-0) 31

3 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

[internal AUTOSAR releases](#page-10-1) . . . . . . . . . . . . . . . . . . 11

[valid AUTOSAR releases](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[4.1 Key Management](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [4.2 Specification of Crypto Service Manager \(UID 402, SWS\)](#page-32-0) . . . . . . . 33 [4.3 Specification of Diagnostic Log and Trace \(UID 351, SWS\)](#page-32-1) . . . . . . . 33 [4.4 Specification of TCP/IP Stack \(UID 617, SWS\)](#page-32-2) . . . . . . . . . . . . . . 33 [4.5 Specification of Software Cluster Connection module \(UID 974, SWS\)](#page-33-0) 34 [4.6 Specification of CAN State Manager \(UID 253, SWS\)](#page-33-1) . . . . . . . . . . 34 [4.7 Specification of ECU State Manager \(UID 78, SWS\)](#page-33-2) . . . . . . . . . . 34 [4.8 Specification of Operating System \(UID 34, SWS\)](#page-33-3) . . . . . . . . . . . . 34 [4.9 Guide to BSW Distribution \(UID 631, EXP\)](#page-34-0) . . . . . . . . . . . . . . . . 35 [4.10 Specification of LIN Interface \(UID 73, SWS\)](#page-34-1) . . . . . . . . . . . . . . . 35 [4.11 Specification of Watchdog Manager \(UID 80, SWS\)](#page-35-0) . . . . . . . . . . . 36 [4.12 Specification of Function Inhibition Manager \(UID 82, SWS\)](#page-35-1) . . . . . . 36 [4.13 Specification of FlexRay State Manager \(UID 254, SWS\)](#page-35-2) . . . . . . . . 36 [4.14 Specification of Network Management Interface \(UID 228, SWS\)](#page-36-0) . . . 37 [4.15 Specification of Ethernet Switch Driver \(UID 656, SWS\)](#page-36-1) . . . . . . . . 37 [4.16 Specification of Time Synchronization over FlexRay \(UID 675, SWS\)](#page-36-2) . 37 [4.17 Specification of Time Synchronization over CAN \(UID 674, SWS\)](#page-37-0) . . . 38 [4.18 Specification of Synchronized Time-Base Manager \(UID 420, SWS\)](#page-37-1) . 38 [4.19 Specification of ADC Driver \(UID 10, SWS\)](#page-38-0) . . . . . . . . . . . . . . . 39 [4.20 Specification of CAN Network Management \(UID 13, SWS\)](#page-38-1) . . . . . . 39 [4.21 Specification of Bus Mirroring \(UID 873, SWS\)](#page-38-2) . . . . . . . . . . . . . . 39

[4.22 Specification of a Diagnostic Communication Manager for SAE J1939](#page-39-0)

[4.29 Specification of SW-C End-to-End Communication Protection Library](#page-42-1)

[\(UID 610, SWS\)](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

[\(UID 428, SWS\)](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

[4.30 Specification of Module E2E Transformer \(UID 650, SWS\)](#page-43-0) . . . . . . . 44 [4.31 Specification of FlexRay Driver \(UID 26, SWS\)](#page-44-0) . . . . . . . . . . . . . . 45 [4.32 Specification of Socket Adaptor \(UID 416, SWS\)](#page-44-1) . . . . . . . . . . . . 45 [4.33 Specification of LIN Driver \(UID 72, SWS\)](#page-45-0) . . . . . . . . . . . . . . . . 46 [4.34 Specification of Wireless Ethernet Driver \(UID 798, SWS\)](#page-45-1) . . . . . . . 46 [4.35 Specification of Wireless Ethernet Transceiver Driver \(UID 799, SWS\)](#page-46-0) 47 [4.36 Specification of Ethernet State Manager \(UID 415, SWS\)](#page-46-1) . . . . . . . . 47 [4.37 Specification of Large Data COM \(UID 326, SWS\)](#page-46-2) . . . . . . . . . . . 47 [4.38 Specification of MCU Driver \(UID 31, SWS\)](#page-47-0) . . . . . . . . . . . . . . . 48 [4.39 Specification of Flash EEPROM Emulation \(UID 286, SWS\)](#page-47-1) . . . . . . 48 [4.40 Specification of Ethernet Driver \(UID 430, SWS\)](#page-47-2) . . . . . . . . . . . . . 48 [4.41 Specification of Ethernet Transceiver Driver \(UID 431, SWS\)](#page-47-3) . . . . . . 48

[5 Release history](#page-48-0) 49

4 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

[5.1 Release R20-11](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49

[4.23 Specification of Network Management for SAE J1939 \(UID 612, SWS\)](#page-40-0) 41 [4.24 Specification of a Request Manager for SAE J1939 \(UID 611, SWS\)](#page-40-1) . 41 [4.25 Specification of a Transport Layer for SAE J1939 \(UID 425, SWS\)](#page-40-2) . . . 41 [4.26 Specification of PDU Router \(UID 35, SWS\)](#page-40-3) . . . . . . . . . . . . . . . 41 [4.27 Specification of Ethernet Interface \(UID 417, SWS\)](#page-41-0) . . . . . . . . . . . 42 [4.28 Specification of FlexRay Interface \(UID 27, SWS\)](#page-42-0) . . . . . . . . . . . . 43

**References**

<span id="page-4-0"></span>[1] Specification of Operating System

[3] SOME/IP Protocol Specification

AUTOSAR\_SWS\_LINInterface

<span id="page-4-3"></span>[4] Specification of LIN Interface

<span id="page-4-2"></span><span id="page-4-1"></span>[2] SAE J1939-81 Network Management

AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-4-4"></span>[5] OPEN Sleep/Wake-up Specification for Automotive Ethernet <http://www.opensig.org/Automotive-Ethernet-Specifications/>

5 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_SWS\_OS

<span id="page-5-0"></span>**1 Introduction**

lease R20-11.

parallel.

License

<span id="page-5-1"></span>**1.1 Scope of this document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML schema**

(MIT, ERCIM, Keio, Beihang)."

This document provides an overview of the AUTOSAR standard Classic Platform Re-

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR is currently planning a discussion with all the working groups to replace these terms starting in R21-11. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of existing specifications have to be reviewed and updated in

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

7 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

<span id="page-7-0"></span>**1.3.3 Overview on AUTOSAR's Standards**

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and au-

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-time

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains the generic artifacts that are common for AP and CP to ensure

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

8 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

9 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

R20-11, which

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

10 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

According to the release life cycle of AUTOSAR the release R20-11 is a minor release.

<span id="page-10-2"></span>**1.4.6 Overview of AUTOSAR schema versions and corresponding valid**

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

11 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0

Schema Version AUTOSAR release

AUTOSAR\_00048 R19-11 AUTOSAR\_00049 R20-11

<span id="page-11-0"></span>**1.5 Content of chapters**

dardization approach.

Classic Platform.

release R20-11.

This document is structured as follows:

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-21-0) contains the overview of specifications comprising the AUTOSAR release R20-11. This chapter is structured according to the clusters of AUTOSAR

• Chapter [5](#page-48-0) contains the detailed revision history of all released specifications.

12 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• Chapter [4](#page-30-0) contains remarks about known technical deficiencies.

<span id="page-12-0"></span>**2 Summary of changes**

the interaction between the two platforms.

previous release R19-11.

<span id="page-12-1"></span>**2.1 Release R20-11**

dling).

<span id="page-12-2"></span>**2.1.1 Concepts**

<span id="page-12-3"></span>**2.1.1.1 Introduced Concepts**

**2.1.1.1.2 Classic Platform Flexibility**

oped, integrated, tested, and programmed.

**2.1.1.1.3 Vehicle Motion Control Interface**

the layer achitecture between AD/ADAS, VMC and actuators.

<span id="page-12-4"></span>**2.1.1.1.1 10BASE-T1S**

well as Adaptive.

This chapter contains a summary of changes which have been implemented since the

Several concepts mainly affecting the Classic Platform have been introduced with release R20-11 thereby adding functionalities to the platform (Ethernet Wakeup On Dataline, Vehicle Motion Control Interface, Vehicle Network State Management, 10BASE-T1S, Classic Platform Flexibility, Rework of PNC related ComM and NM han-

Additionally some concepts target the Classic and Adaptive Platform, strengthening

Those concepts are related to security (Intrusion Detection System Manager) and development methodology and mechanisms (Unified Timing and Tracing Approach).

This concept introduces the support of Ethernet 10BASE-T1S specified by IEEE802.3cg and enables bus topologies in Ethernet networks. This new extension localized on layers 1 and 2 of the OSI model is to be supported by Classic Platform as

The concept of Classic Platform Flexibility aims to split today's monolithic AUTOSAR Classic Platform binary into several software clusters that can be independently devel-

This concept is for the application interface of AD/ADAS and VMC. It also introduces

13 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The following concepts in [2.1.1.1.1](#page-12-4) - [2.1.1.1.8](#page-13-0) have been introduced.

**2.1.1.1.4 Ethernet Wakeup On Dataline**

**2.1.1.1.5 Unified Timing and Tracing Approach**

**2.1.1.1.6 Vehicle Network State Management**

communication channels of a PNC gateway.

<span id="page-13-0"></span>**2.1.1.1.8 Intrusion Detection System Manager**

application or diagnostic.

and to extend the timing description to different abstraction levels.

**2.1.1.1.7 Rework of PNC related ComM and NM handling**

behaviour.

The concept extends the Ethernet communication stack to use OA TC10 compliant Ethernet hardware (PHY) in combination with existing communication features, e.g. partial network. OA TC10 compliant PHY's provide the possibility to wake up and sleep on dataline and to forward a received wake up to neighbouring PHY's. This support a Ethernet switched network, where a wake up could be propagate across the whole network. The essential properties is to trigger a wake up on the network upon an active communication request (e.g. a PNC request), to trigger a sleep if a communication channel shutdown and to configure a PHY properly regarding the wake up forwarding

The concept elaborates a unified approach for timing analysis, design, validation and verification, including the definition of suitable tracing methods, which can be applied to the Classic and Adaptive platform. This covers to build up a timing reference platform

The concept extends the existing PNC coordination algorithm which is based on static routings by the possibility to learn additional routings dynamically. This learning is implemented as a special phase within the PNC algorithm and can be triggered by

Concept part 1 extends the network management protocol for partial network functionality to ensure a synchronized PNC shutdown across the partial network topology from the top-level PNC coordinator down to the subordinated PNC nodes. The essential property is a synchronized PNC shutdown even if one or multiple intermediate PNC coordinators are involved. This should avoid abnormalities in the network, e.g. timeout failure of expected data reception on application level or unexpected restart of

The concept "Intrusion Detection System Manager" specifies a framework for an AUTOSAR based Intrusion Detection System (IDS). This includes the BSW components "Intrusion Detection System Manager (IdsM)" and "Adaptive Intrusion Detection System Manager (Adaptive IdsM)". Furthermore extensions of basic software modules

14 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

are specified to enable reporting of security events to the IdsM. A protocol specification for transmitting qualified security events over the vehicle network was released. The security extract template specified by concept "Intrusion Detection System Manager"

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Classic Platform

Foundation

5

15 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle Glossary Foundation

allows to model properties of the IDS on system level.

<span id="page-14-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Ethernet Wakeup On

Dataline

Approach

actually impacted specifications.

System Template Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Specification of Ethernet State Manager

Specification of Ethernet

Driver

Switch Driver

Interface Specification of Communication Manager

Specification of Communication Manager Specification of Basic Software Mode Manager Requirements on Mode

Management

Process

Requirements on Ethernet Support in AUTOSAR

Guide to Mode Management

Specification of AUTOSAR Run-Time Interface Unified Timing and Tracing Classic Platform

> Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development

AUTOSAR CP R20-11

draft

draft

Classic Platform draft

4

Adaptive Platform

Classic Platform

Foundation

Classic Platform

Foundation

5

16 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Concept Name Specification Long Name Standard Concept Lifecycle

**Explanation of Application Interface of AD/ADAS vehicle motion control**

Specification of Network

Requirements on Network

Requirements on Mode

Requirements on AUTOSAR Network Management

Specification of Manifest Adaptive Platform

Specification of the AUTOSAR Network Management Protocol

Specification of Time Synchronization over

Specification of TCP/IP

Specification of Network Management Interface Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Requirements on Ethernet Support in AUTOSAR

Specification of Socket

Main Requirements

Requirements on Timing

System Template

Ethernet

Switch Driver

Interface

Driver

Adaptor

Glossary

Classic Platform Flexibility Foundation

Extensions

Stack

Management

Management

Specification of UDP Network Management Specification of Network Management Interface Specification of FlexRay Network Management Specification of Communication Manager Specification of CAN Network Management System Template

Management

Vehicle Motion Control

Vehicle Network State

Interface

Manager

10BASE-T1S

AUTOSAR CP R20-11

draft

draft

draft

4

Classic Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

List of Basic Software

Specification of Timing

Basic Software Module Description Template Specification of RTE

Specification of Operating

**Requirements on Software Cluster Connection**

Requirements on Runtime

Requirements on System

**Specification of Intrusion Detection System Protocol**

Foundation

Classic Platform

5

17 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

**Requirements on Security Extract Template**

**Security Extract Template**

Requirements on Diagnostic

Requirements on AUTOSAR

Specification of Socket

Specification of Secure Onboard Communication

**Specification of Software Cluster Connection**

Modules

Classic Platform Flexibility

Intrusion Detection System

Manager

**module**

Extensions System Template Software Component

Template

Software

System

**module**

Environment

Layered Software Architecture

**Explanation of CP Software Cluster Design And Integration Guideline**

**Requirements on Intrusion Detection**

**System**

Glossary

Features

Adaptor

Manager

Extract Template

Layered Software Architecture Specification of Key

Template

AUTOSAR CP R20-11

partially validated

4

Classic Platform

Adaptive Platform

Foundation

Classic Platform

5

18 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Concept Name Specification Long Name Standard Concept Lifecycle

General Requirements on Basic Software Modules General Specification of Basic Software Modules Specification of CAN Driver Specification of CAN

Specification of Diagnostic Communication Manager Specification of Diagnostic

Specification of Ethernet

Specification of NVRAM

Specification of TCP/IP

List of Basic Software

Requirements on Manifest

**Specification of Intrusion Detection System Manager for Adaptive**

Cryptography for Adaptive

Specification of Manifest

Requirements on Mode

Requirements on Network

Management

Management Specification of CAN Network Management

Specification of Communication Manager

Specification of the AUTOSAR Network Management Protocol Requirements on AUTOSAR Network Management

Diagnostic Extract Template Software Component

**Specification of Intrusion Detection System Manager**

Interface

Intrusion Detection System

Rework Of PNC related ComM and NM handling

Manager

Interface

Manager

Template

Modules

**Platform** Specification of Communication Management Specification of

Platform

Specification

Stack

Event Manager

AUTOSAR CP R20-11

partially validated

draft

Classic Platform draft

4

**Table 2.1: Impact of Concepts**

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Ethernet

Specification of FlexRay Network Management Specification of Network Management Interface

Specification of UDP Network Management

Driver

Rework Of PNC related ComM and NM handling

<span id="page-18-0"></span>**2.1.1.3 Validated Concepts**

• DoIP Extension

<span id="page-18-1"></span>**2.1.2 Specifications**

EXP)

SXP)

• none

added with R20-11:

<span id="page-18-2"></span>**2.1.2.1 New Specifications**

• BSW Multicore Distribution

• Signal Service Translation

• Firmware over the Air (FOTA)

The following concepts have been validated:

• AUTOSAR Run Time Interface (ARTI)

• Non-Volatile Data Handling Enhancements

The following new specifications have been introduced via concepts:

• Requirements on Software Cluster Connection module (UID 973, SRS)

• Specification of Software Cluster Connection module (UID 974, SWS)

• Specification of Intrusion Detection System Manager (UID 977, SWS)

• Explanation of CP Software Cluster Design And Integration Guideline (UID 975,

• Explanation of Application Interface of AD/ADAS vehicle motion control (UID 988,

In addition to the above listed new specifications, the following documents have been

19 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-19-0"></span>**2.1.2.2 Migrated Specifications**

• Meta Model (UID 59, MMOD)

sic Platform to the AUTOSAR Foundation standard:

AUTOSAR Development Process (UID 645, TR)

• XML Schema Production Rules (UID 122, TPS)

• Predefined Names in AUTOSAR (UID 600, TR)

• ARXML Serialization Rules (UID 779, TPS)

<span id="page-19-1"></span>**2.1.2.3 Obsolete Specifications**

<span id="page-19-2"></span>**2.1.2.4 Removed Specifications**

hence are not released anymore:

• Meta Model-generated XML Schema (UID 230, MMOD)

• Requirements on Standardization Template (UID 536, RS)

• AUTOSAR Miscellaneous Support Files (UID 603, MOD)

• AUTOSAR Feature Model Exchange Format (UID 606, TPS)

• Interoperability of Autosar Tools Supplement (UID 786, TR)

• Requirements on AUTOSAR Features (UID 294, RS)

• Collection of blueprints for AUTOSAR M1 models (UID 621, MOD)

• Collection of constraints on AUTOSAR M1 models (UID 635, TR)

• Supplementary material of the AUTOSAR XML Schema (UID 649, TR)

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release and

20 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• General Requirements on Methodology and Templates (UID 604, RS)

• AUTOSAR Feature Model Exchange Format Requirements (UID 605, RS)

• Standardized M1 Models used for the Definition of AUTOSAR (UID 636, MOD)

• Generic Structure Template (UID 202, TPS)

• Standardization Template (UID 535, TPS)

With this release, the following specifications have been moved from AUTOSAR Clas-

• Recommended Methods and Practices for Timing Analysis and Design within the

<span id="page-20-0"></span>**2.1.2.5 Reworked Specifications**

<span id="page-20-1"></span>**2.1.2.6 Moved Specification parts**

<span id="page-20-2"></span>**2.1.3 Release Documentation**

• none

• none

11.

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

The following documents have been changed fundamentally in R20-11:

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

21 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The Change Documentation will be available for Adaptive Platform starting with R20-

<span id="page-20-3"></span>**2.2 History information in AUTOSAR**

**Release Overview**

**Document external history**

**Number of entries**

**Change Documentation**

The following specification parts have been moved to other documents in R20-11.

<span id="page-21-0"></span>**3 Specification overview**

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

22 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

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

AUTOSAR\_SRS\_ NetworkManagement

AUTOSAR\_SRS\_

AUTOSAR\_SWS\_ SAEJ1939RequestManager

AUTOSAR\_SWS\_ SAEJ1939TransportLayer

AUTOSAR\_SWS\_ CANNetworkManagement

CANTransceiverDriver

AUTOSAR\_SWS\_ COMBasedTransformer

AUTOSAR\_SWS\_ DiagnosticLogAndTrace

5

23 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

SecureOnboardCommunication

AUTOSAR\_SRS\_V2XCommunication

AUTOSAR\_TR\_ClassicPlatform

Classic Platform Release Overview AUTOSAR\_TR\_ClassicPlatform

Requirements on Bus Mirroring AUTOSAR\_SRS\_BusMirroring

General Specification of Transformers AUTOSAR\_ASWS\_

Requirements on CAN AUTOSAR\_SRS\_CAN Requirements on Communication AUTOSAR\_SRS\_COM

Requirements on FlexRay AUTOSAR\_SRS\_FlexRay Requirements on Gateway AUTOSAR\_SRS\_Gateway Requirements on I-PDU Multiplexer AUTOSAR\_SRS\_IPDUMultiplexer

Requirements on LIN AUTOSAR\_SRS\_LIN Requirements on Module XCP AUTOSAR\_SRS\_XCP

Requirements on SPI Handler / Driver AUTOSAR\_SRS\_SPIHandlerDriver Requirements on Transformer AUTOSAR\_SRS\_Transformer Requirements on TTCAN AUTOSAR\_SRS\_TTCAN

Specification of Bus Mirroring AUTOSAR\_SWS\_BusMirroring Specification of CAN Driver AUTOSAR\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_SWS\_CANInterface

Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager

Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer

Specification of Diagnostic over IP AUTOSAR\_SWS\_DiagnosticOverIP

Specification of CAN Transceiver Driver AUTOSAR\_SWS\_

Specification of Communication AUTOSAR\_SWS\_COM

**Release Documentation**

AUTOSAR Classic Platform Specification Hashes

Requirements on BSW Modules for

Requirements on Ethernet Support in

Requirements on Network

Requirements on Secure Onboard

Requirements on Vehicle-2-X

Specification of CAN Network

Specification of COM Based

Specification of Diagnostic Log and

Specification of a Request Manager for

Specification of a Transport Layer for

**Communication**

SAE J1939

AUTOSAR

Management

Communication

Communication

SAE J1939

SAE J1939

Management

Transformer

Trace

4

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ EthernetStateManager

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

5

24 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

FlexRayNetworkManagement

Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface

Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRayDriver Specification of FlexRay Interface AUTOSAR\_SWS\_FlexRayInterface

Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer Specification of Large Data COM AUTOSAR\_SWS\_LargeDataCOM Specification of LIN Driver AUTOSAR\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_SWS\_LINInterface Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager

Specification of LIN Transceiver Driver AUTOSAR\_SWS\_

Specification of Module XCP AUTOSAR\_SWS\_XCP

Specification of PDU Router AUTOSAR\_SWS\_PDURouter

Specification of TCP/IP Stack AUTOSAR\_SWS\_TcpIp Specification of TTCAN Driver AUTOSAR\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_SWS\_TTCANInterface

Specification of Service Discovery AUTOSAR\_SWS\_ServiceDiscovery Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor Specification of SOME/IP Transformer AUTOSAR\_SWS\_SOMEIPTransformer Specification of SPI Handler / Driver AUTOSAR\_SWS\_SPIHandlerDriver

Specification of Ethernet Switch Driver AUTOSAR\_SWS\_

Specification of Ethernet State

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

Transformer

for SAE J1939

Communication

Management

Transport

Interface

Manager

Driver

Layer

Management

Manager

Driver

Transport Layer

4

AUTOSAR\_SWS\_V2XGeoNetworking

AUTOSAR\_SWS\_V2XManagement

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

5

25 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Initial release

Initial release

nAndIntegrationGuideline

AUTOSAR\_SRS\_ FunctionInhibitionManager

AUTOSAR\_SRS\_ SoftwareClusterConnection

MemoryHWAbstractionLayer

Specification of Vehicle-2-X Facilities AUTOSAR\_SWS\_V2XFacilities

Explanation of Firmware Over-The-Air AUTOSAR\_EXP\_FirmwareOverTheAir NV Data Handling Guideline AUTOSAR\_EXP\_NVDataHandling Requirements on EEPROM Driver AUTOSAR\_SRS\_EEPROMDriver

Requirements on Flash Driver AUTOSAR\_SRS\_FlashDriver Requirements on Flash Test AUTOSAR\_SRS\_FlashTest

Requirements on Memory Services AUTOSAR\_SRS\_MemoryServices Requirements on RAM Test AUTOSAR\_SRS\_RAMTest

Specification of EEPROM Driver AUTOSAR\_SWS\_EEPROMDriver Specification of Flash Driver AUTOSAR\_SWS\_FlashDriver

Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager Specification of RAM Test AUTOSAR\_SWS\_RAMTest

Requirements on Free Running Timer AUTOSAR\_SRS\_FreeRunningTimer

Requirements on Operating System AUTOSAR\_SRS\_OS

Requirements on Time Service AUTOSAR\_SRS\_TimeService

Specification of Flash Test AUTOSAR\_SWS\_FlashTest

Specification of EEPROM Abstraction AUTOSAR\_SWS\_

Specification of Vehicle-2-X Geo

Specification of Wireless Ethernet

Specification of Wireless Ethernet

Specification on SOME/IP Transport

Specification of Vehicle-2-X

Requirements on Firmware

Requirements on Memory Hardware

Specification of Flash EEPROM

Specification of Memory Abstraction

Explanation of CP Software Cluster Design And Integration Guideline

Requirements on Function Inhibition

Requirements on Hardware Test Manager on start up and shutdown

Requirements on Software Cluster

Networking

Management

Transceiver Driver

Driver

Protocol

**Memory**

Over-The-Air

Abstraction Layer

Emulation

Interface

Manager

**System Services**

Connection module

Initial release

4

HWTestManagementIntegrationGuide

AUTOSAR\_SWS\_COMManager

AUTOSAR\_SWS\_HWTestManager

AUTOSAR\_SRS\_IOHWAbstraction

AUTOSAR\_EXP\_MacroEncapsula-

5

26 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

tionofInterpolationCalls

AUTOSAR\_SWS\_ BSWMulticoreLibrary

AUTOSAR\_SWS\_ IOHardwareAbstraction

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ FunctionInhibitionManager

AUTOSAR\_SWS\_ SoftwareClusterConnection

AUTOSAR\_TR\_

Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

Specification of Operating System AUTOSAR\_SWS\_OS

Specification of Time Service AUTOSAR\_SWS\_TimeService

General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral Requirements on Core Test AUTOSAR\_SRS\_CoreTest Requirements on GPT Driver AUTOSAR\_SRS\_GPTDriver Requirements on MCU Driver AUTOSAR\_SRS\_MCUDriver Specification of Core Test AUTOSAR\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_SWS\_MCUDriver

Requirements on ADC Driver AUTOSAR\_SRS\_ADCDriver Requirements on DIO Driver AUTOSAR\_SRS\_DIODriver

Requirements on ICU Driver AUTOSAR\_SRS\_ICUDriver Requirements on OCU Driver AUTOSAR\_SRS\_OCUDriver Requirements on Port Driver AUTOSAR\_SRS\_PortDriver Requirements on PWM Driver AUTOSAR\_SRS\_PWMDriver Specification of ADC Driver AUTOSAR\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_SWS\_DIODriver

Specification of ICU Driver AUTOSAR\_SWS\_ICUDriver Specification of OCU Driver AUTOSAR\_SWS\_OCUDriver Specification of Port Driver AUTOSAR\_SWS\_PortDriver Specification of PWM Driver AUTOSAR\_SWS\_PWMDriver

Requirements on Libraries AUTOSAR\_SRS\_Libraries

Specification of Bit Handling Routines AUTOSAR\_SWS\_BFXLibrary

Specification and Integration of Hardware Test Management at start up

Specification of Communication

Specification of Function Inhibition

Specification of Hardware Test Manager on start up and shutdown

Specification of Software Cluster

Requirements on I/O Hardware

Specification of I/O Hardware

Macro Encapsulation of Interpolation

Specification of Basic Software

Connection module

and shutdown

Manager

Manager

**MCAL**

**IO**

Abstraction

Abstraction

**Libraries**

Multicore Library

Calls

4

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_EFXLibrary

AUTOSAR\_SWS\_IFXLibrary

AUTOSAR\_SWS\_MFXLibrary

AUTOSAR\_SWS\_IFLLibrary

AUTOSAR\_SWS\_MFLLibrary

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_SWS\_SAEJ1939 DiagnosticCommunicationManager

DiagnosticCommunicationManager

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

BSWUMLModelModelingGuide 5

27 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

BSWDistributionGuide

AUTOSAR\_TR\_

Requirements on Safety Extensions AUTOSAR\_RS\_SafetyExtensions Requirements on Watchdog Driver AUTOSAR\_SRS\_WatchdogDriver Safety Use Case Example AUTOSAR\_EXP\_SafetyUseCase Specification of Safety Extensions AUTOSAR\_TPS\_SafetyExtensions Specification of Watchdog Driver AUTOSAR\_SWS\_WatchdogDriver Specification of Watchdog Interface AUTOSAR\_SWS\_WatchdogInterface Specification of Watchdog Manager AUTOSAR\_SWS\_WatchdogManager

Basic Software UML Model AUTOSAR\_MOD\_BSWUMLModel

Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

Specification of Extended Fixed Point

Specification of Fixed Point Interpolation Routines

Specification of Fixed Point Math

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

Guide to BSW Distribution AUTOSAR\_EXP\_

List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

Explanation of Error Handling on

General Requirements on Basic

General Specification of Basic

Specification of Floating Point Interpolation Routines

Routines

Routines

Routines

**Diagnostics**

J1939

Manager

**BSW General**

Application Level

Software Modules

Software Modules

EA UML Model

AUTOSAR

guideline

errors

**Safety**

4

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ CommunicationStackTypes

Requirements on AUTOSAR Features AUTOSAR\_RS\_Features obsolete

AUTOSAR\_TPS\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_ ECUResourceTemplate

AUTOSAR\_RS\_

AUTOSAR\_MOD\_

AUTOSAR\_TPS\_ ECUResourceTemplate

AUTOSAR\_TR\_

LayeredSoftwareArchitecture

BSWModuleDescriptionTemplate

AUTOSAR\_TR\_FrancaIntegration

BSWModuleDescriptionTemplate

DiagnosticExtractTemplate

SoftwareComponentTemplate

SoftwareComponentTemplate

ECUConfigurationParameters

GeneralBlueprintsSupplement

ModeManagementGuide

AUTOSAR\_SWS\_BSWModeManager

5

28 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

DiagnosticExtractTemplate

Specification of Compiler Abstraction AUTOSAR\_SWS\_CompilerAbstraction Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes Specification of Standard Types AUTOSAR\_SWS\_StandardTypes

Specification of Bulk NvData Manager AUTOSAR\_SWS\_BulkNvDataManager

Layered Software Architecture AUTOSAR\_EXP\_

Virtual Functional Bus AUTOSAR\_EXP\_VFB

Diagnostic Extract Template AUTOSAR\_TPS\_

Methodology AUTOSAR\_TR\_Methodology

Modeling Show Cases Examples AUTOSAR\_EXP\_ModelingShowCases Modeling Show Cases Report AUTOSAR\_TR\_ModelingShowCases

Requirements on ECU Configuration AUTOSAR\_RS\_ECUConfiguration

Requirements on System Template AUTOSAR\_RS\_SystemTemplate

Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration

Specification of Timing Extensions AUTOSAR\_TPS\_TimingExtensions

System Template AUTOSAR\_TPS\_SystemTemplate

Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement

Software Component Template AUTOSAR\_TPS\_

Guide to Mode Management AUTOSAR\_EXP\_

Specification of Communication Stack

**Methodology and Templates** Basic Software Module Description

Integration of Franca IDL Software Component Descriptions

Requirements on Basic Software Module Description Template

Requirements on ECU Resource

Requirements on Software Component

Specification of ECU Configuration

Supplementary material of general

Specification of Basic Software Mode

blueprints for AUTOSAR

**Mode Management**

Specification of ECU Resource

Parameters (XML)

Requirements on Diagnostic Extract

Types

**General**

Template

Template

Template

Template

Template

Manager

4

Long Name File Name Life cycle changes

AUTOSAR\_SRS\_RTE

AIDesignPatternsCatalogue

AIOccupantAndPedestrianSafety

AUTOSAR\_EXP\_AIChassis

AIHMIMultimediaAndTelematics

AUTOSAR\_EXP\_AIPowertrain

AUTOSAR\_RS\_SWCModeling

AIMeasurementCalibrationDiagnostics

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_EXP\_AIADASAndVMC Initial release

AUTOSAR\_EXP\_AIBodyAndComfort

AISpecificationExamples

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_

AUTOSAR\_TR\_

AUTOSAR\_SWS\_ CryptoServiceManager

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ TimeSyncOverEthernet

UtilizationOfCryptoServices

SynchronizedTimeBaseManager

AUTOSAR\_SWS\_TimeSyncOverCAN

5

29 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

SW-C and System Modeling Guide AUTOSAR\_TR\_SWCModelingGuide

Requirements on Crypto Stack AUTOSAR\_SRS\_CryptoStack Specification of Crypto Driver AUTOSAR\_SWS\_CryptoDriver Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface

Specification of Key Manager AUTOSAR\_SWS\_KeyManager

Utilization of Crypto Services AUTOSAR\_EXP\_

Application Interfaces User Guide AUTOSAR\_EXP\_AIUserGuide obsolete

Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager

Specification of RTE Software AUTOSAR\_SWS\_RTE

Application Design Patterns Catalogue AUTOSAR\_TR\_

Application Interface Examples AUTOSAR\_MOD\_

**RTE**

Environment

Requirements on Runtime

**Application Interfaces**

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

Explanation of Application Interfaces of Occupant and Pedestrian Safety

Explanation of Application Interfaces of the Body and Comfort Domain

Explanation of Application Interfaces of

Explanation of Application Interfaces of the HMI, Multimedia and Telematics

Explanation of Application Interface of AD/ADAS vehicle motion control

Explanation of Application Interfaces of the Powertrain Engine Domain

Requirements on SW-C and System

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

XML Specification of Application

Specification of Crypto Service

Specification of Synchronized Time-Base Manager

Specification of Time Synchronization

Specification of Time Synchronization

Initial release

4

AUTOSAR\_EXP\_ClassicPlatformARTI

AUTOSAR\_SWS\_ClassicPlatformARTI

ClassicPlatformDebugTraceProfile

IntrusionDetectionSystemManager

**Table 3.1: Specification Overview**

30 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ TimeSyncOverFlexRay

AUTOSAR\_RS\_

AUTOSAR\_SWS\_

Specification of Time Synchronization

Explanatory Document for usage of AUTOSAR RunTimeInterface

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Specification of AUTOSAR Run-Time

Specification of Intrusion Detection

over FlexRay

Components

Interface

**Security**

System Manager

**SWArch**

Type

<span id="page-30-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

tents.

Document UID

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document

31 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

 Specification of ADC Driver SWS [4.19](#page-38-0) Specification of CAN Network Management SWS [4.20](#page-38-1) Specification of FlexRay Driver SWS [4.31](#page-44-0) Specification of FlexRay Interface SWS [4.28](#page-42-0) Specification of MCU Driver SWS [4.38](#page-47-0) Specification of Operating System SWS [4.8](#page-33-3) Specification of PDU Router SWS [4.26](#page-40-3) Specification of LIN Driver SWS [4.33](#page-45-0) Specification of LIN Interface SWS [4.10](#page-34-1) Specification of ECU State Manager SWS [4.7](#page-33-2) Specification of Watchdog Manager SWS [4.11](#page-35-0) Specification of Function Inhibition Manager SWS [4.12](#page-35-1) Specification of Network Management Interface SWS [4.14](#page-36-0) Specification of CAN State Manager SWS [4.6](#page-33-1) Specification of FlexRay State Manager SWS [4.13](#page-35-2) Specification of Flash EEPROM Emulation SWS [4.39](#page-47-1) Specification of Large Data COM SWS [4.37](#page-46-2) Specification of Diagnostic Log and Trace SWS [4.3](#page-32-1) Specification of Crypto Service Manager SWS [4.1](#page-31-0) [4.2](#page-32-0) Specification of Ethernet State Manager SWS [4.36](#page-46-1) Specification of Socket Adaptor SWS [4.32](#page-44-1) Specification of Ethernet Interface SWS [4.27](#page-41-0) Specification of Synchronized Time-Base Manager SWS [4.18](#page-37-1) Specification of a Transport Layer for SAE J1939 SWS [4.25](#page-40-2) Specification of SW-C End-to-End Communication Protection Library SWS [4.29](#page-42-1) Specification of Ethernet Driver SWS [4.40](#page-47-2) Specification of Ethernet Transceiver Driver SWS [4.41](#page-47-3) Specification of a Diagnostic Communication Manager for SAE J1939 SWS [4.22](#page-39-0) Specification of a Request Manager for SAE J1939 SWS [4.24](#page-40-1) Specification of Network Management for SAE J1939 SWS [4.23](#page-40-0) Specification of TCP/IP Stack SWS [4.4](#page-32-2) Guide to BSW Distribution EXP [4.9](#page-34-0) Specification of Module E2E Transformer SWS [4.30](#page-43-0) Specification of Ethernet Switch Driver SWS [4.15](#page-36-1)

AUTOSAR CP R20-11

Section Reference

Type

4

**Table 4.1: Overview of known technical deficiencies**

In AUTOSAR release R19-11, the parts of the specification related to Certificate handling have been moved from Crypto Service Manager (UID 402, SWS), Crypto Interface (UID 806, SWS) and Crypto Driver (UID 807, SWS) to the Key Manager (UID 907, SWS). Details of the changes are described in Classic Platform Release Overview for

However, due to this change, some specific features were removed. The design of the interfaces from Crypto Service Manager allowed to hold and operate certificates in a

• parse the certificate in the HSM and validate its contents against another certificate that was stored in a key element (which might be held in the HSM as well)

• after parsing a certificate, read back parts of the certificate with Csm\_KeyElementGet(). The part to be read was indicated by key ele-

With the move of the APIs from Crypto Service Manager to Key Manager , the functionality described above is no longer available since R19-11. Only the storage of

This functionality will be reintroduced with upcoming releases. Meanwhile, if this functionality is needed for R20-11 we recommend to use the features specified in CSM from AUTOSAR Release 4.4 aligned with AUTOSAR release R20-11 architecture.

32 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Long Name Document

 Specification of Time Synchronization over CAN SWS [4.17](#page-37-0) Specification of Time Synchronization over FlexRay SWS [4.16](#page-36-2) Specification of Wireless Ethernet Driver SWS [4.34](#page-45-1) Specification of Wireless Ethernet Transceiver Driver SWS [4.35](#page-46-0) Specification of Crypto Interface SWS [4.1](#page-31-0) Specification of Crypto Driver SWS [4.1](#page-31-0) Specification of Bus Mirroring SWS [4.21](#page-38-2) Specification of Key Manager SWS [4.1](#page-31-0) Specification of Software Cluster Connection module SWS [4.5](#page-33-0)

Document UID

<span id="page-31-0"></span>**4.1 Key Management**

Hardware Security Module (HSM).

The former interfaces allowed to:

• permanently store the certificate in the HSM

ment IDs (see [SWS\_Csm\_01022])

certificates in an HSM is still possible with the Key Manager.

release R19-11.

AUTOSAR CP R20-11

Section Reference

<span id="page-32-0"></span>**4.2 Specification of Crypto Service Manager (UID 402, SWS)**

duced (see chapter 8.3.9: "Cryptographic Primitives and Schemes").

identifier from the API, is not clear.

the arguments to the trace message.

the arguments.

tion will be provided in an upcoming release.

With AUTOSAR Release 4.4, job-based APIs for key management has been intro-

These introduced functions have a parameter for the key identifier. However, they use at the same time an identifier to a job, that itself allows key assignment in the job configuration. Which key to be used, the key identifier configured in the job or the key

This unclear situation will be addressed and discussed inside AUTOSAR and clarifica-

VFB Tracing: Currently, VFB Trace only supports the non-verbose mode. I.e., the Dlt module will send out the arguments in a raw format, simply doing a memory copy of

Note: Currently, the Dlt data type model does NOT support arbitrarily nested complex data types, which AUTOSAR does. So there is no generic way to transform arguments given to the VFB Trace hook functions into Dlt data types needed for the verbose mode.

Also an ASAM Fibex description cannot be generated by the Dlt module as the inmemory representation might not be compliant to the SWCD data type description of

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementer's responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

Although a CDD interface is specified, allowing additional upper layer modules, a fanout of one socket to multiple upper layer modules is not intended to be supported.

• A TLS implementation shall not support data compression or decompression.

33 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

This specification does not prescribe a certain physical layer or data rate.

The AUTOSAR TLS implementation has the following limitations:

• No support for secure connection over UDP (e.g. for DTLS)

• Session renegotiation shall not be supported.

<span id="page-32-2"></span>**4.4 Specification of TCP/IP Stack (UID 617, SWS)**

responsible for managing the used port numbers.

<span id="page-32-1"></span>**4.3 Specification of Diagnostic Log and Trace (UID 351, SWS)**

• No support of FQDN

• IPv6 is not supported

**974, SWS)**

• Multicast is not supported

• No client Hello padding extension IETF RFC7685

• No support for TLS versions lower than 1.2.

available VFB communication features are restricted.

• No session hash and extended master secret IETF RFC 7627

TLS connection to a plain TCP connection (without TLS)

The AUTOSAR IPsec implementation has the following limitations:

from different clients) to the same server port is not possible.

• IPsec in "tunnel mode" is not supported right now. Transport mode only.

<span id="page-33-0"></span>**4.5 Specification of Software Cluster Connection module (UID**

The specification currently supports a limited number of BSW modules. In addition, the

The CanSM module can be used for CAN communication only. Its task is to operate with the CanIf module to control one or multiple underlying CAN Controllers and CAN Transceiver Drivers. Other protocols than CAN (i.e. LIN or FlexRay) are not supported.

• The core AUTOSAR operating system assumes free access to hardware re-

34 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-33-1"></span>**4.6 Specification of CAN State Manager (UID 253, SWS)**

<span id="page-33-2"></span>**4.7 Specification of ECU State Manager (UID 78, SWS)**

ECUs cannot always be switched off (i.e. zero power consumption).

<span id="page-33-3"></span>**4.8 Specification of Operating System (UID 34, SWS)**

sources (e.g. registers), which are managed by the OS itself.

• No support for dynamic "downgrading" of a TCP connection with an established

• Static TLS connection assignment is bound to the port configuration of the server. Thus, using different TLS settings for different connections (possibly originating

• Specific (extended) features of the core operating system extend the requirements on hardware resource (e..g memory protection or timing protection)

• In general hardware failures in the processor are not detected by the operating

The support for Basic Software Allocation in AUTOSAR is currently limited to backward compatible changes (w.r.t. AUTOSAR 4.0.3). This currently results in the following

• BSW functional clusters and their AUTOSAR BSW Cluster Interface are not stan-

The LIN Interface module (LinIf) supports ISO 17987 series of standards (which also covers ISO 14229-7:2015, SAE J2602 and the behavior of previous versions of LIN specifications: LIN 2.2, LIN 2.1, LIN 2.0 and LIN 1.3 by LIN Consortium as far as they are identical to ISO 17987, see Annex B of ISO 17987-3 for compatibility information),

**–** ConditionalChangeNAD (SID 0xB3, defined in the LIN 2.1 specification; ob-

**–** ReadByIdentifier with identifier unequal to 0 and 2 (SID 0xB2, mandatory in

**–** the Serial Number (defined in the ISO 17987-3, clause 6.2.2). It means that there's no corresponding configuration nor API for accessing Serial Number

**–** AutoAddressingSlave (SID 0xB8, optional in ISO 17987-3), Slave node po-

**–** Transmission of Reserved Frames (defined in the LIN 2.1 specification)

• Following services are not supported by the LinIf, for LIN Slave Nodes:

sition detection (SID 0xB5, optional in LIN 2.x specification)

• Following services are not supported by the LinIf, for LIN Master Nodes:

35 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

**–** ReadByIdentifier (SID 0xB2, mandatory in ISO 17987-3)

<span id="page-34-0"></span>**4.9 Guide to BSW Distribution (UID 631, EXP)**

• There is only one QM BSW partition per core.

restrictions, which may not apply to future releases of AUTOSAR:

<span id="page-34-1"></span>**4.10 Specification of LIN Interface (UID 73, SWS)**

• Following services are not supported by the LinIf:

**–** DataDump (SID 0xB4, optional in ISO 17987-3)

solete in ISO 17987-3)

ISO 17987-3)

• Communication between master and satellites is not standardized.

system.

dardized.

but with some limitations, e.g.

The Specification of LIN Interface (SWS LinIf) defines the Behavior of LIN Schedule Table Manager which is not defined in the ISO 17987 series of standards. But if LinTp-ScheduleChangeDiag was set to TRUE, simultaneous Schedule Table Switch requests originated from LinTp and from Non-LinTp (BswM or CDD) must be avoided, to prevent premature terminations of diagnostic connections. This issue will be fixed in next

• There're many long-lasting limitations for the Watchdog Manager module

• Uptraces: AUTOSAR Foundation documents related to Health Monitoring (which are to be applicable to both AP PHM and CP WdgM) are not referred yet.

• Behavior of MainFunciton-based Supervision Algorithms (Alive, Timeout part of

• Behavior of Partition Restart / Shutdown requires further clarification (incl. restart

<span id="page-35-1"></span>**4.12 Specification of Function Inhibition Manager (UID 82, SWS)**

Timing constrains have to be considered for the whole system. Note that the process and response times strongly depend on the implementation of the FiM module. Hence, if there are explicit needs for faster responses of the FiM than the cycle (time slice of the task) these needs have to be considered by the FiM implementation specifically by the affected application. Special measures have to be implemented by the FiM which are not explicitly specified in this AUTOSAR document, since here, the implementation

The FiM shall compute the permission of a FID independently of the state of other

Interdependencies between FIDs are not supported by the FiM. That means an FID

This specification only defines the straightforward case for starting and stopping the

36 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

<span id="page-35-2"></span>**4.13 Specification of FlexRay State Manager (UID 254, SWS)**

• New concept System Health Monitor is not incorporated to CP WdgM yet.

<span id="page-35-0"></span>**4.11 Specification of Watchdog Manager (UID 80, SWS)**

Deadline) right after Mode Switch requires further clarification.

of statemachines of Global/Local Supervision Status).

is - on purpose - not prescribed.

does not influence another FID.

communication on a FlexRay cluster.

FIDs.

(WdgM). For details, see chap. 4 of SWS WdgM.

release(s).

For the case of multiple CC of one ECU assigned to one FlexRay cluster some items

<span id="page-36-0"></span>**4.14 Specification of Network Management Interface (UID 228,**

• The Generic Network Management Interface can only be applied to communication systems that support broadcast communication and 'bus-sleep mode'.

• There is only one instance of the Generic Network Management Interface layer for all NM-Clusters. This instance manages all channels where a NM is used.

• The Generic Network Management Interface shall only include the common

• If 10BASE-T1S is used in combination with PLCA media access, then Nm Coordinator functionality are not supported. Note: Consequently, the configuration

modes, definitions and return values of different bus specific NM layers.

parameter NmCoordinatorSupportEnabled shall be set to false.

<span id="page-36-1"></span>**4.15 Specification of Ethernet Switch Driver (UID 656, SWS)**

The Ethernet Switch Driver module is only able to handle a single thread of execution. The execution must not be pre-empted by itself. The implementation is limited to 10Mbit/s, 100MBit/s and 1000Mbit/s Ethernet and transceivers connected via (gigabit) Media Independent Interface (xMII). Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behavior. The switch driver does not support the following

• MAC-based Ingress Filtering: No filtering options for Ethernet frames based on

<span id="page-36-2"></span>**4.16 Specification of Time Synchronization over FlexRay (UID 675,**

• Time Masters, Time Gateways and Time Slaves shall work with a Time Base

• The Time Base in the OFS messages is limited to 32 bit, wherefore the maximum

37 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

reference clock with a worst-case accuracy of 2µs.

supported time value is 4294967295 seconds (232-1).

are left open for the implementation:

**SWS)**

features:

**SWS)**

MAC-addresses is supported

• Which CC is used to transmit the wakeup pattern

• Handling of inconsistent POC states in the CCs

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

<span id="page-37-0"></span>**4.17 Specification of Time Synchronization over CAN (UID 674,**

• The current version of CanTSyn does not support hardware timestamping capa-

**–** The first consequence is that the Time Synchronization is less accurate due to Rx-/Tx-ISR latencies and execution time until the Virtual Local Time is

**–** The second consequence is the need of not nested interrupts in the CAN driver for the Global Time PDUs (i.e., it is strongly recommended not to invoke the TX confirmation and RX indication functions in polling mode).

• The Time Base in the SYNC and OFS messages is limited to 32 bit, wherefore

• Time Masters, Time Gateways and Time Slaves shall work with a Time Base

• "CRC secured" in the context of this document refers to CRC integrity protection mechanism and does not imply that CRC is used as a cybersecurity solution.

<span id="page-37-1"></span>**4.18 Specification of Synchronized Time-Base Manager (UID 420,**

The Synchronized Time-Base Manager shall perform the functionality of synchronizing OS ScheduleTables with a respective Synchronized Time Base. However, the StbM considers only the case when the targeted OS ScheduleTable is explicitly synchronized. The implicit synchronization does not affect the StbM, because the synchronization mechanism bypasses the module (for more information about the difference between explicit and implicit synchronization, please refer to [\[1\]](#page-4-0)). Thus, when talking in the following about synchronization of OS ScheduleTables,

The StbMSynchronizedTimeBaseIdentifier range (128 .. 65535) is currently reserved and might still be used by legacy applications (implementing Triggered Customers). The ID range will however be reassigned to new features in the next

38 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

release. Legacy applications will then no longer be supported.

the maximum supported time value is 4294967295 seconds (232-1).

reference clock with a worst-case accuracy of 2µs.

**SWS)**

retrieved.

**SWS)**

• OS ScheduleTable

always the explicit one is meant.

• Synchronized Time Base Identifier

bilities.

The Synchronized Time-Base Manager does not deal with mode switches during

Postbuild configuration of the StbM is limited to enabling or disabling the functionality of a system wide Global Time Master for a Time Base (refer to [ECUC\_-

**–** Errors, which occurred during Global Time establishment and which are not caused by the module itself (e.g. loss of FlexRay global time is a FlexRay

Example: Calling the explicit OS ScheduleTable synchronization may cause an exception, because the delta between the submitted parameter "counterValue" and the OS internal counter is higher than the tolerance range of affected expiry points. Dealing with this exception is an OS issue, not an

issue and is not an issue of the Synchronized Time-Base Manager).

Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by other MCAL

<span id="page-38-1"></span>**4.20 Specification of CAN Network Management (UID 13, SWS)**

• One channel of CanNm is associated with only one network management cluster in one network. One network management cluster can have only one channel of

• One channel of CanNm is associated with only one network within the same ECU.

The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus Mirroring module both as source and destination bus (see [SWS\_Mirror\_00001]).

39 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

**–** Errors, which occurred during interaction with customers.

issue of the Synchronized Time-Base Manager.

<span id="page-38-0"></span>**4.19 Specification of ADC Driver (UID 10, SWS)**

• Mode switches

runtime.

• Configuration

• Out of scope

modules.

CanNm in one node.

• CanNm is only applicable for CAN systems.

<span id="page-38-2"></span>**4.21 Specification of Bus Mirroring (UID 873, SWS)**

StbM\_00036]).

The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in chapter 8. The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface, and it does not receive

In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN-FD to CAN, CAN to LIN, FlexRay to CAN, Ethernet to CAN, or Ethernet to FlexRay.

The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception buffers are assigned (possibly as a FIFO)

Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The Timestamp reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported FrameID. The cycle contained in the reported FrameID is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be

A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the serialized PDUs

The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the AUTOSAR

<span id="page-39-0"></span>**4.22 Specification of a Diagnostic Communication Manager for**

The J1939 Diagnostic Communication Manager implements only a subset of 'Diagnos-

NACK is not provided for received DMx messages that are not supported or not con-

40 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

transmitted in the expected cycle, it is then deferred to the next suitable cycle.

control messages on the destination bus.

shall be routed directly to the destination bus.

**SAE J1939 (UID 610, SWS)**

tic messages' as defined in Table 1: Supported DMx messages.

The DM13 does not support "Suspend Signal" "Suspend Duration".

figured. This restriction mainly affects handling of DM07 and DM13.

will be mirrored.

Ethernet Switch Driver.

The Bus Mirroring module does not fragment mirrored frames.

<span id="page-40-0"></span>**4.23 Specification of Network Management for SAE J1939 (UID**

The J1939 Network Management module does not support all features defined in [\[2\]](#page-4-1),

• Changing the NAME of a node using the Name Management protocol.

• Detection of address violations by messages other than AddressClaimed.

<span id="page-40-1"></span>**4.24 Specification of a Request Manager for SAE J1939 (UID 611,**

The J1939 Request Manager only implements Request, Request2, and Acknowledge-

<span id="page-40-2"></span>**4.25 Specification of a Transport Layer for SAE J1939 (UID 425,**

The AUTOSAR architecture contains several communication system specific transport layers (J1939Tp, CanTp, FrTp, etc.). All of these modules need to have identical APIs, with the exception of API functions for which the PduR has separate configuration

The J1939Tp module does not implement the TriggerTransmit API, because it is only

• support routing between TP modules and communication interface modules or

41 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

ment PGs. It does not provide support for the Transfer PG.

<span id="page-40-3"></span>**4.26 Specification of PDU Router (UID 35, SWS)**

• have mechanisms for signal extraction or conversion,

• make any PDU payload dependent routing decisions,

• have mechanisms for data integrity checking (like checksums).

needed for time triggered bus architectures.

The PDU Router module does not:

• change or modify the I-PDU,

vice versa,

• Changing the address of a node after reception of CommandedAddress or after

**612, SWS)**

an address loss.

**SWS)**

**SWS)**

abilities.

especially:

• support routing of I-PDUs between communication interface modules with rate conversion. (This functionality will be supported in cooperation with an upper

The PDU Router module supports fan-out of I-PDUs transmitted from a local module (e.g. Com module). There are some limitations if the I-PDU shall be transmitted to more than one destination (i.e. fan-out 1:n; n>1), because the upper layer module is

• The PDU Router reports E\_OK for a transmit request from an upper layer if at

• The PDU Router gives a transmit confirmation to the upper layer when it receives

• The PDU Router returns E\_OK for a transmit cancellation requested from the

• The Tx confirmation of the communication interface API will be handled in the way that the local module (e.g. Com module) will be informed when the last destination has confirmed the transmission. This means that deadline monitoring is made with respect to the last Tx confirmation (i.e. there is no difference if all

Note that above limitations are not set as requirements since they do not concern functionality provided by the PduR module. But implication of the use of the PduR

The Ethernet Interface is conceptually able to access one or more Ethernet Driver and

It is not possible to transmit data which exceeds the available buffer size of the used Ethernet controller. Longer data has to be transmitted using the Internet Protocol (IP)

42 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

If the I-PDU fan-out is performed by the PDU Router, this has further consequences

layer module, e.g. the Com module).

not aware how many destinations there are:

for the Com as upper layer module:

module will affect these functionalities.

one or more Ethernet Transceiver Driver.

or Transmission Control Protocol (TCP).

• I-PDU sequence counter will not work

the I-PDUs were transmitted successfully or not).

• Starting and stopping of I-PDU groups affects all destinations.

<span id="page-41-0"></span>**4.27 Specification of Ethernet Interface (UID 417, SWS)**

• Update bits will not work

least one destination lower layer reports E\_OK.

the last transmit confirmation from destination lower layer.

upper layer only if all destination lower layers return E\_OK.

<span id="page-42-0"></span>**4.28 Specification of FlexRay Interface (UID 27, SWS)**

Function.

cisions.

ing).

**Cycle Number = (B + n \* 2R)mod64**

• Cycle Repetition **2R** ; R ∈ [0 .. 6]

• Base Cycle **B** ∈ [0 .. 63]

• Variable **n** = 0 .. 63

• **B < 2R**

tiplicities.

with exactly one tuple of values for B and 2R, where:

**tion Library (UID 428, SWS)**

these I-PDUs shall have the same layout.

are mapped for data transmission.

in FlexRay Communications System Protocol Specification V3.0.

The FlexRay BSW modules are only able to handle a single thread of execution per Cluster. The execution for a particular Cluster must not be pre-empted by itself for the same Cluster. The same applies to the execution of the FlexRay Job List Execution

It is not possible to transmit signals, PDUs, and/or L-SDUs, which exceed the available buffer size of the used FlexRay CC during normal operation. Longer signals, PDUs,

Note: The FlexRay Interface does not make any PDU payload-dependent routing de-

Note: In order for the AUTOSAR FlexRay BSW (FrIf and FlexRay Driver) modules to be able to control a FlexRay CC, this CC must allow for configuring its transmit/receive buffers to support the Cycle Counter Filter Criterion / (Support of Slot/Cycle Muliplex-

For 3.0 FlexRay Hardware, the Cycle Counter Filtering shall be possible as described

<span id="page-42-1"></span>**4.29 Specification of SW-C End-to-End Communication Protec-**

If the E2E Library is invoked from SW-Cs or from E2E Protection Wrapper, then the communication shall be an explicit sender-receiver communication, in 1:1 and 1:N mul-

If the E2E Library is invoked at the level of data elements and 1:N communication model is used and the data elements are sent using more than one I-PDU, then all

For each 1:N sender-receiver relationship the user of AUTOSAR shall define one specific layout to which the data elements that are going to be protected by E2E-Library

43 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

and/or L-SDUs have to be transmitted using the FlexRay Transport Protocol.

For 2.1 FlexRay Hardware, the following Cycle Counter Filtering is possible

In case a user of AUTOSAR needs protected intra-ECU communication and protected inter-ECU communication to implement a safety-related sender-receiver relationship, the defined inter-ECU communication I-PDU layout shall be used for both transmis-

If a user of AUTOSAR needs a protected intra-ECU communication to implement a safety-related sender-receiver relationship, then a specific layout (not restricted to the

Currently AUTOSAR does not provide the functionality to describe and handle more than one layout for the same data element (e.g. within the RTE) by using different protection mechanisms depending on Intra-ECU and Inter-ECU communication. Thus, for a 1:N sender-receiver relationship the user of E2E-Library is responsible to select one appropriate layout for the to be protected data elements. E.g. for a 1:N senderreceiver relationship the COM I-PDU layout can be used for the transmission of data elements protected by E2E-Library to receivers located within and without the ECU.

<span id="page-43-0"></span>**4.30 Specification of Module E2E Transformer (UID 650, SWS)**

ware Components is considered (no event-based)

nication and Sender-Receiver Communication

The E2E protection for methods is limited to idempotent functions.

former to use cases meeting these constraints.

The current solution for E2E communication protection is based on some use case constraints. Possibly, they will be reduced or they will be removed in future document

• For sender/receiver communication only cyclic communication of/between Soft-

• Only inter-ECU communication is considered (communication that is exchanged

• Only non-blocking characteristics of queued sender-receiver communication is considered (blocking characteristic for queued communication is not supported)

• No New Data checks are only supported for polling-based Client-Server Commu-

• E2E Profiles 1 and 2 do not support Client-Server Communication at all

Please note that these constraints do not necessarily limit the use of the E2E Trans-

Further, the following limitations are known: Error reporting to DEM not yet specified.

Cyclic invocation is needed because the E2E\_Check is responsible (among others) to detect losses and delays, so in case of loss or delay, the E2E\_Check is not invoked, resulting with potentially lost error detection. The cyclic invocation of E2E Transformer is ensured by cyclic invocation of corresponding RTE functions by Software Components.

44 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

needs of COM I-PDUs) can be defined and used.

sions.

versions:

over COM stack)

<span id="page-44-0"></span>**4.31 Specification of FlexRay Driver (UID 26, SWS)**

<span id="page-44-1"></span>**4.32 Specification of Socket Adaptor (UID 416, SWS)**

scheme is included in this specification as an option.

responsible for managing the used port numbers.

unacceptably high percentage.

dedicated routing paths.

SOAD\_E\_INV\_PDUHEADER\_ID is raised.

In the dynamic segment of each FlexRay Communication Cycle, a transmit/receive buffer of a FlexRay Communication Controller shall be used only one particular LPdu. This limits the reconfiguration possibilities and thus restricts the number of transmittable (sent and received) LPdus per dynamic segment to the accumulated number (over all CCs on one ECU) of transmit/receive buffers connected to one cluster. This limitation results from the unpredictability of the time of transmission of an LPdu within the dynamic segment. Because of that a point in time for the reconfiguration of a certain buffer for multiple usages within the dynamic segment cannot be predetermined.

The transmission of data using TCP/IP over Ethernet requires about 60 bytes of header information. This implies that for small messages the header overhead may reach an

To avoid further protocol overhead, the use of a single socket connection per PDU is described here. However, this solution is very resource intensive, particularly if many small PDUs are to be transmitted. One solution described here as an option is to add a small PDU header, containing an ID and length information. This enables transmission of multiple PDUs via one socket connection. Additionaly a resource conservation

This document does not cover the assignment of UDP or TCP port numbers. There is no reserved space within the IANA assigned number range. Each implementer is

This document does not cover the management of IP addresses. This might be done dynamically, e.g. by using DHCP, or statically. It is the implementers responsibility to prevent address conflicts and achieve compliance with IANA address assignments.

SOME/IP Protocol Specification [\[3\]](#page-4-2) specifies to check Protocol Version prior to the check of Service ID and Method ID to be valid. SoAd does not check Protocol Version. Independent of future version It will always interpret the first 4 bytes as message ID

SOME/IP Protocol Specification [\[3\]](#page-4-2) specifies to check Interface Version prior to the check of Method ID to be valid. SoAd does not check Interface Version. SoAd performs routing to configured Message IDs independent of the contained Interface Version on

SOME/IP Protocol Specification [\[3\]](#page-4-2) specifies to check Service ID and Method ID to be

SoAd checks the SOME/IP message ID (header ID in this document) which is a combination of service ID and method ID. If the ID is not valid the module is not capable to respond with corresponding error codes. Instead, runtime error

45 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

This specification does not prescribe a certain physical layer or data rate.

(header ID in this document) and the second 4 bytes as payload length.

valid. Invalid IDs shall be responded with corresponding error codes.

<span id="page-45-0"></span>**4.33 Specification of LIN Driver (UID 72, SWS)**

channels is equal to the number of LIN clusters.

the LIN Interface handles several LIN drivers.

releases of the AUTOSAR standard.

Driver scope

LIN channels.

used controller.

information.

Only one LIN channel of an ECU is allowed to connect to a particular LIN cluster. Unless there are unused (not connected) channels in the ECU, the number of LIN

• One LIN driver provides access to one LIN hardware unit type (simple UART or

• For different LIN hardware units a separate LIN driver needs to be implemented. It is up to the implementer to adapt the driver to the different instances of similar

• In case several LIN driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be modified such that no two definitions with the same name are generated. The name shall be extended according to [SRS\_BSW\_00347] with a Vendor Id (needed to distinguish LIN drivers from different vendors) and a Vendor specific name (needed to distinguish different hardware units implemented by one Ven-

dedicated LIN hardware) that may consist of several LIN channels.

dor): <Module abbreviation>\_<Vendor Id>\_<Vendor specific name>.

<span id="page-45-1"></span>**4.34 Specification of Wireless Ethernet Driver (UID 798, SWS)**

TCP/IP) can be extended in future releases of the AUTOSAR standard.

the Basic System Standards Profile from Car-2-Car-Consortium.

• It is not possible to transmit data which exceeds the available buffer size of the

• AUTOSAR supports currently only wireless communication using IEEE 802.11p. Other 802.11 standards (e.g. for infrastructure networks and integration with

• The V2X modules follow the guidance regarding the Day-1 scenarios defined by

• AUTOSAR R20-11 only focuses on the European version of car-to-car communication as defined by ETSI. Extension to other regions are planned for future

• The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented as "draft" in this software specification. Refer to chapter 10 for more

46 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

The LIN Interface is responsible for calling the correct function. The necessary information shall be given in an XML file during configuration. See [\[4\]](#page-4-3) for description how

<span id="page-46-0"></span>**4.35 Specification of Wireless Ethernet Transceiver Driver (UID**

The Microcontroller Abstraction Layer Multi-Core Distribution Concept is implemented

The EthSM can be used for Ethernet communication only. Its dedication is to operate with the EthIf to control one or multiple underlying Ethernet Controllers and Ethernet Transceiver Drivers. Other protocols than Ethernet (i.e. CAN, LIN or FlexRay) are not

• Wake on LAN. (Please note, wake-up and sleep on dataline according to the OA

The actual EthSM requires an IP-based communication stack. To get FULL\_COMMUNICATION it is necessary to get an active IP communication. In further specifications, an alternative "low level" state machine will be introduced. This state machine only works on driver/transceiver level (without IP communication). This

Efficient COM supports communication of linear opaque byte wise data in a very resource-saving way. It does so by skipping all functionality not required for event

Efficient COM does not apply any changes like for instance endianness conversion to

47 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

as "draft" in this software specification. Refer to chapter 10 for more information.

<span id="page-46-1"></span>**4.36 Specification of Ethernet State Manager (UID 415, SWS)**

The following items are not supported by the current version of this specification:

is necessary to realize other communication protocols (e.g. IEEE 1722).

<span id="page-46-2"></span>**4.37 Specification of Large Data COM (UID 326, SWS)**

• The Signal is of type byte array with either fixed or dynamic length

• Transmission mode is either triggered or triggered without repetition

TC10 specification (see [\[5\]](#page-4-4)) is supported)

based non-cyclic communication.

• No update bit is used

Prerequisites for usage of Efficient COM:

• No minimum delay time is used

• No timeout supervision is used

• PDU contains only 1 Signal and no ISignalGroup

• Transmission mode selection is not used

the data it transports.

**799, SWS)**

supported.

• No byte order conversion is used

tory within AUTOSAR standardization.

This is to be handled by the upper layer.

execution must not be preempted by itself.

cution. The execution must not be preempted by itself.

mission Control Protocol (TCP).

<span id="page-47-0"></span>**4.38 Specification of MCU Driver (UID 31, SWS)**

underlying flash driver is not part of this AUTOSAR release.

<span id="page-47-2"></span>**4.40 Specification of Ethernet Driver (UID 430, SWS)**

In general the activation and configuration of MCU reduced power mode is not manda-

Enabling/disabling of the ECU or µC power supply is not the task of the MCU driver.

<span id="page-47-1"></span>**4.39 Specification of Flash EEPROM Emulation (UID 286, SWS)**

The synchronization of a potential parallel access (e.g. BulkNvDataManager) to the

The Ethernet Driver module is only able to handle a single thread of execution. The

It is not possible to transmit data which exceeds the available buffer size of the used controller. Longer data has to be transmitted using the Internet Protocol (IP) or Trans-

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the asynchronous/synchronous behaviour.

<span id="page-47-3"></span>**4.41 Specification of Ethernet Transceiver Driver (UID 431, SWS)**

The Ethernet Transceiver Driver module is only able to handle a single thread of exe-

48 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

• No Rx/Tx Filtering

• No Signal Invalidation

R20-11 supersedes R19-11

• CanDrv\_CONSTR\_00512 was added • Updated ECUC\_Can\_00471 descripton • Add new parameter: CanObjectPayloadLength • A note was added to SWS\_Can\_00403 • SWS\_Can\_00222 was changed

• Rework of Error classification chapters • Removal of pretended networking • Minor corrections/clarifications

• Partial Networking extensions introduced

• minor corrections / clarifications / editorial changes

• Added DcmDspExternalSRDataElementClass • Updated the Error Classification chapter

For details please refer to the ChangeDocumentation

• minor corrections / clarifications /editorial changes;

added

• Clarifications

System Manager

• Minor corrections / clarifications / editorial changes; • Added Reporting of CAN Error Types chapter. Requirement SWS\_Can\_91021 was added. • CanEnableSecurityEventReporting container was

<span id="page-48-0"></span>**5 Release history**

<span id="page-48-1"></span>**5.1 Release R20-11**

Name Specification history entry

Requirements on CAN • Editorial changes Requirements on Communication • No content changes

Requirements on FlexRay • No content changes Requirements on Gateway • No content changes Requirements on Memory Services • No content changes Requirements on Operating System • Added ARTI requirements General Requirements on SPAL • No content changes

Classic Platform Release Overview • Release Life Cycle Status: R20-11 is in Evolution,

Requirements on Network Management • Refined PNC related ComM and NM handling

Specification of ADC Driver • Error classification tables updated Specification of CAN Driver • Removed Pretended Networking

Specification of CAN Interface • Introduction of Security Events

Specification of CAN Network Management • Harmonizing error sections

Specification of Communication • BSW Multicore Distribution (CONC\_643)

Specification of CRC Routines • Improved the structure of the "error sections"

Specification of Diagnostic Communication Manager • Incorporation of Concept 671 Intrusion Detection

5

49 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of CAN Transport Layer • Improve Error sections

Specification of Default Error Tracer • Editorial Changes

DemEventFailureCycleCounterThreshold removed

• Add Dem\_GetDTCSelectionResultForClearDTC to

• Minor corrections / clarifications / editorial changes

• Moved SWS\_Icu\_00022 to new requirement number

• Configurable interfaces moved from Chapter 8.6.2 to

• PRS\_NetworkManagementProtocol added as input

• Replace requirements defined for each error by global requirement for each error table defined in

• Move chapter Error detection in chapter 8

• Remove Dem\_J1939DcmClearDTC from

the list of API's in SWS\_Dem\_01253

• Removed "7.y Error Detection"'

in "8.3 Function definitions"

added.

8.6.3

document.

chapter 7.4.

• Editorial Changes

• Removal for DET error

NVM\_E\_PARAM\_BLOCK\_TYPE • NvM partitioning for multi-core

• Ioc: correction regarding N:M communication • Minor correction / clarification / editorial changes

exclusive

• Changed exposure of Fr\_ConfigType

• Chapter 7.13 Error notification removed. • SWS\_FrNm\_00056, SWS\_FrNm\_00057, SWS\_FrNm\_00051 moved to Chapter 8. • Specification for synchronized PNC shutdown

SWS\_Dem\_01101

4

Name Specification history entry Specification of Diagnostic Event Manager • Referenced

Specification of DIO Driver • Cleaned error classification

Specification of ICU Driver • Error table cleanup in Error classification

Specification of FlexRay Driver • Reworked chapter "error classification"

Specification of FlexRay Network Management • Chapter 7.12 Error detection removed

Specification of GPT Driver • Delete requirement Sws\_Gpt\_00270

Specification of MCU Driver • Enum and Error related modifications

Specification of NVRAM Manager • InitBlockCallback and ROM block are mutually

Specification of Operating System • Updates to ARTI description and configuration

5

50 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of EEPROM Driver • Editorial Changes

Specification of Flash Driver • Editorial changes

Specification of FlexRay Interface • Editorial changes

PduRRoutingPathGroup has been updated • Cancel Transmit for gateways has been clarified • Error classification has been harmonized • Structure of "Error Section" has been improved • "Draft" tags have been removed from Multicore

• New configuration parameters: SWS\_Spi\_00247,

• Removed requirements: SWS\_Spi\_00008, SWS\_Spi\_00009, SWS\_Spi\_00010, SWS\_Spi\_00063 and SWS\_Spi\_00064 • Chapter 8.2: enumeration types have the values

• Introduced IDSM concept (SRS\_BSW\_00488 -

• Clarification about no return after development error

• Added TransformerError and TransformerForward

IcomSwitch\_ErrorType from Type definitions

• Added caveats for E2E Protection Wrapper • Layer Interaction Matrix: Allow Crypto Driver to

• Incorporated new concepts for Intrusion Detection System Manager, CP Software Clusters

Distribution spec. items

SWS\_Spi\_00248

specified

sections

• Editorial changes

SRS\_BSW\_00493)

(SRS\_BSW\_00369)

protection for methods

• Editorial Changes

• Fixed missing Type definitions

access Memory Services

• Updated enum examples with values (SRS\_BSW\_00441, SRS\_BSW\_00377)

• "VoidPtr" and "ConstVoidPtr" added • Document converted from Word to LaTeX

4

Specification of PDU Router • Description of and requirements related to

Specification of PWM Driver • Minor corrections in section Error Classification

Specification of Watchdog Driver • Editorial - reshaped "Error classification" chapter Specification of Port Driver • Added Enum values for Port\_PinDirectionType

Specification of Watchdog Interface • Updated the structure and tables of the error

General Requirements on Basic Software Modules • New naming convention (SRS\_BSW\_00494)

Specification of Platform Types • Chapter 7.6 "Error classification added"

Specification of Communication Stack Types • Removed IcomConfigIdType and

Layered Software Architecture • Removed Pretended Networking

Specification of Compiler Abstraction • Editorial changes

Specification of Standard Types • Fixed Design issues with E2E communication

5

51 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Name Specification history entry

Specification of SPI Handler / Driver • Error sections refactored

Requirements on LIN • No content changes

Specification of I/O Hardware Abstraction • No content changes

• Fixed topmost table on frontpage (removed

• Optimization of Return Type for RTE APIs

• Introduced modeling approach for Service Discovery Service Interfaces on VFB level

• Concept "EthernetWakeUpOnDataLine"

• Concept "Rework of PNC related ComM and NM

• SOME/IP transformation props missing is added. • Clean up of APIs with return type void, that specify a

• CanTrcv Operation Mode Inconsistencies corrected.

table switch (with limitations) and LinTp P2 timeout

• Updated the structure and tables of the error

• Changed Service ID of LinTp\_Transmit API • Reformulated negative requirements which are not

• Corrected header filename for the imported type

• Improve the structure of the "error sections" of the

• Added support for Software Clusters

• minor corrections / clarifications / editorial changes

• Improved RTE Fan-in and RTE Fan-out description

additional column)

• New Service Use Cases

incorporated

incorporated

return value.

removed • Editorial change

monitoring

sections

testable

sections • Editorial changes

LinTrcv\_TrcvModeType

and Transient Faults

SWS documents

handling" incorporated

and Transient Faults.

4

Virtual Functional Bus • Added docproperty ConfidentialityInformation

Software Component Template • In-place Strategy for Array Data Type

System Template • Added support for 10-BASE-T1S

Methodology • Minor corrections and editorial changes

Requirements on Mode Management • Concept "VNSM (Vehicle Network Stage Manager)"

Specification of CAN Transceiver Driver • Modeling of Development Errors, Runtime Errors,

Specification of LIN Driver • Modified SWS\_Lin\_00266, Lin\_GeneralTypes

Specification of LIN Interface • Corrected behavior of LinTp-originated schedule

Specification of FlexRay Transceiver Driver • Modeling of Development Errors, Runtime Errors,

Specification of RAM Test • Updated the structure and tables of the error

5

52 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Requirements on I/O Hardware Abstraction • No content changes

Name Specification history entry

Specification of ECU Resource Template • No content changes

• EcuM\_UserType handling improved

configuration, values)

mapping

lower layers

sections

• Minor content changes, clarifications (multi-core,

communication request (either active or passive) to

ComM\_GetCurrentComMode, to obtain the PNC

• Added restriction for ComM users according the assignment of managed and managing channels

WdgMDeadlineMin and WdgMDeadlineMax • Updated the structure and tables of the error

• Added optional handling to transfer kind of

• Extend ComM service interface

• Editorial/Minor Corrections

explanatory description

[SRS\_Rte\_00322] • Data filtering on sender side

• No content changes

ChangeDocumentation.

• Editorial changes

• requirement SWS\_Fim\_00062 removed

[SRS\_Rte\_00318] -[SRS\_Rte\_00321]

• Optimization of return type for RTE APIs

• Added missing requirement for MetaData support

• Minor corrections / clarifications / editorial changes

• Removed "Rules for Configuration Editors" chapter

• Changed all lower multiplicities in the Ecuc meta-model to 0 and introduced constraints that define at which time which model elements need to be available. For details please refer to the

state of the mapped ComMUser

4

Specification of Communication Manager • Added optional feature for dynamic PNC-to-channel

Name Specification history entry Requirements on SPI Handler / Driver • No content changes

Specification of ECU State Manager • Corrected broken chapter structure

Specification of Watchdog Manager • Clarified the meaning of thresholds

Specification of Function Inhibition Manager • requirement SWS\_Fim\_00010 degraded to

Requirements on Runtime Environment • Added support for ClassicPlatfromFlexibility

Specification of RTE Software • Support for Software Clusters

Specification of ECU Configuration • Introduced CddModuleId parameter

5

53 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Requirements on ECU Configuration • No content changes

Basic Software Module Description Template • Added Use-Cases

Requirements on ADC Driver • No content changes Requirements on ICU Driver • No content changes Requirements on PWM Driver • No content changes Requirements on RAM Test • Editorial changes

Requirements on Basic Software Module Description

Template

Requirements on Function Inhibition Manager • No content changes

• Clarified IpduMRxDynamicPart lower multiplicity

• For details please refer to the • ChangeDocumentation

and PNC Learning algorithm

• Introduction of Dynamic PNC-to-channel-mapping

• Added limitation regarding Nm Coordinator functionality when using 10BASE-T1S in combination with PLCA media access • Support for passing NM state change to SwC

functionality

• Editorial changes

• Editorial changes

• No content changes

• Version update, No content changes

4

Modeling Guidelines of Basic Software EA UML Model • described modeling of Generic Std\_ReturnType

Specification of I-PDU Multiplexer • Improved the structure of the Error sections

Requirements on System Template • Added Software Cluster requirements;

Specification of Network Management Interface • Support for synchronized PNC shutdown

Requirements on ECU Resource Template • No content changes

Requirements on Flash Test • No content changes

Requirements on SW-C and System Modeling • No content changes

Explanation of Application Interfaces of the Body and

Explanation of Application Interfaces of the Powertrain

Comfort Domain

Engine Domain

Specification of CAN State Manager • Pretended Networking removed

Specification of FlexRay State Manager • Improved Error Handling Sections Specification of LIN State Manager • Cleanup error sections in chapter 7 Specification of LIN Transceiver Driver • Cleaned error classification Requirements on Core Test • No content changes

Specification of Core Test • Clean up of Error Classification chapter

Specification of Flash Test • Included Development Errors as artifact

5

54 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Extension

Name Specification history entry Requirements on Memory Hardware Abstraction Layer • No content changes

Specification of Memory Mapping • No content changes List of Basic Software Modules • No content changes Requirements on I-PDU Multiplexer • No content changes

Requirements on GPT Driver • No content changes. Requirements on DIO Driver • No content changes Requirements on EEPROM Driver • No content changes Requirements on Flash Driver • No content changes Requirements on MCU Driver • No content changes Requirements on Port Driver • No content changes Requirements on Watchdog Driver • No content changes SW-C and System Modeling Guide • No content changes Requirements on Free Running Timer • No content changes Requirements on Software Component Template • No content changes

4

Specification of Memory Abstraction Interface • Chapter "7.1 Error classification" was reshaped

Specification of Diagnostic Log and Trace • Added subcontainer and definition for parameter

Specification of Flash EEPROM Emulation • Fixed inconsistency in the example of

Specification of EEPROM Abstraction • EA\_E\_INIT\_FAILED is removed Requirements on AUTOSAR Features • Added Intrusion Detection

Explanation of Interrupt Handling within AUTOSAR • No content changes Specification of Basic Software Mode Manager • Added new notifications

Requirements on Libraries • No content changes

Description of the AUTOSAR standard errors • No content changes Explanation of Error Handling on Application Level • No content changes

Specification of Floating Point Math Routines Added:

Specification of Extended Fixed Point Routines Added :

Specification of Fixed Point Math Routines • Chapter 7.1 Error sections updated Specification of Fixed Point Interpolation Routines • Chapter 7.1 Error sections were updated

Specification of Floating Point Interpolation Routines • Chapter 7.1 Error sections updated Specification of Bit Handling Routines • Chapter 7.1 Error sections updated

• No content changes

• No content changes

SWS\_Fee\_00100

• Removed FEE\_E\_INIT\_FAILED

• Updated ISO 26262 version

BswMEthIfStartAllPorts

DltLogLevelThreshold and for DltGeneralNvRAMSupport.

• Minor corrections and bugfixes

switching

duplicated ID

• Editorial changes

SWS\_Efx\_00533,

Modified:

5

55 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

BswMNmStateChangeNotification and BswMSwitchAckNotification; Added new action

• Added support for Ethernet switch port group

• Removed support for pretended networking • Reinstated the EcuM<->BswM APIs: BswM\_EcuM\_CurrentState and BswM\_EcuM\_RequestedState

• Assigned new ID for Imported Types because of

• New function added Mfl\_DivLim\_f32 with the requirements SWS\_Mfl\_00844, SWS\_Mfl\_00845,

SWS\_Mfl\_00846 and SWS\_Mfl\_00847.

• Updated Chapter 7.1 Error classification.

• New function added Efx\_Pt1Typ1Calc with the requirements SWS\_Efx\_00531, SWS\_Efx\_00532,

5

Name Specification history entry Explanation of Application Interfaces of the Chassis Domain • No content changes

Explanation of Application Interfaces of Occupant and

Explanation of Application Interfaces of the HMI, Multimedia

Pedestrian Safety Systems Domain

and Telematics Domain

4

SWS\_Efx\_00825 - Requirements related to saturation has been added for the functions

• Updated Chapter 7.1 Error classification

• Removal of Efx\_Cast and Efx\_Gt functions

• New feature: KeyGetStatus and KeySetInvalid

• Removing inconsistency in parameter names.

"COMM\_FULL\_COMMUNICATION\_WITH\_

• Added limitations for checking SomeIP protocol

• Introduction of EthernetWakeupOnDataline

• Introduction of EthernetWakeupOnDataline

• Introduction of Ethernet Wake on data line (DRAFT)

• Introduction of 10BASE-T1S (DRAFT)

• Introduction of 10BASE-T1S (DRAFT)

AUTOSAR Classic Platform Flexibility

• SWS\_Efx\_00534, SWS\_Efx\_00535 • SWS\_Efx\_00823, SWS\_Efx\_00824

Efx\_Add,Efx\_Mul,Efx\_Div

crypto operation

• Editorial changes

• Minor changes

header.

(DRAFT)

(DRAFT)

• Updated Algorithm Families • Support of Multicore

• Updates for Light CONC 685

• Added handling for request of

• Cleaned up the document structure

• Added state switch in context of SoAd\_ReleaseRemoteAddr()

WAKEUP\_REQUEST"

4

Specification of Crypto Service Manager • New feature: Save and Restore Context for running

Specification of Timing Extensions • Added support for AUTOSAR Software Clusters and

Specification of Ethernet State Manager • Reworked the statemachine specification of EthSM

Specification of Ethernet Interface • Introduction of Security Event reporting (DRAFT)

Specification of Diagnostic over IP • Introduction of Security Event reporting (DRAFT)

5

56 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Requirements on Ethernet Support in AUTOSAR • Introduction of 10BASE-T1S (DRAFT)

Specification of Module XCP • Improve the structure of the "error sections"

Specification of Socket Adaptor • Introduction of Security Event reporting

Specification of UDP Network Management • Updates for CONC 641 VSNM

Modified :

Removed :

Name Specification history entry

**–** support for time gateways **–** ring buffer added to pDelay data • New interface Set/GetBusProtocolParam added to access bus specific protocol parameters

MeasurementNotification and DET Error from

• Replaced error descriptions with generated tables

• Attribute "Variation" of the R-Port

• New profiles 4m,7m,08,44

• Extension of E2E State Machine

• EthGetDropCountApi renamed to EthGetCounterValuesApi

• Details MII Read/Right for Clause 22

• Introduction WakeOnDataLine • Introduction 10BASE-T1S

EthTrcvSetTransceiverModeApi obsolete • Eth\_GeneralTypes removed from imported module

ProvidedModeDeclarationGroupPrototypes and Configurable ModeSwitchPorts section

• Set Document to obsolete, as methodology is implemented in AI-Tool incl. online help

• E2E for methods

• Buffer handling • WakeOnDataLine

incorporated • Updated PPorts,

• No content changes

list

StbM\_BusGetCurrentTime() and StbM\_BusSetGlobalTime() APIs corrected • Timesync definitions moved to RS\_TimeSync

4

Name Specification history entry

Specification of Synchronized Time-Base Manager • Update for Time Validation feature

Specification of a Transport Layer for SAE J1939 • Improved structure of error sections

Specification of Ethernet Driver • Eth\_GeneralTypes removed from module list.

Specification of Ethernet Transceiver Driver • EthTrcvGetTransceiverModeApi and

Guide to Mode Management • Concept "EthernetWakeUpOnDataLine"

5

57 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Requirements on Crypto Stack • Updated supported algorithms

Requirements on Module XCP • No content changes

Specification of TTCAN Driver • Editorial changes Specification of TTCAN Interface • No content changes

Requirements on TTCAN • No content changes Application Interfaces User Guide • Editorial changes

Specification of SW-C End-to-End Communication

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including

Automatic Generation

Protection Library

• Minor corrections / clarifications / editorial changes;

• Changed Document Status from Final to published

• Replaced error descriptions with generated tables

• Replaced error descriptions with generated tables

• Replaced error descriptions with generated tables

• Updated return value for Ocu\_StartChannel

• Minor changes in Error Tables

• Minor corrections and clarifications

• Updated/added drawings of functions

• Updated API Specification

specification • Several minor bugfixes • Editorial changes

• Editorial changes

modules

artifact

methods)

• SWS\_FrTp\_01106 moved to Chapter 7.4 • Structure of Chapter 7.7 changed.

• Chapter 7.8 Error notification removed • SWS\_FrArTp\_00291 moved to Chapter 8.

• Unification of DM01 configuration • Improved structure of error sections

4

Manager concept

For details please refer to the ChangeDocumentation

General Specification of Basic Software Modules • Incorporation of Intrusion Detection System

Specification of FlexRay ISO Transport Layer • Removed SWS\_FrTp\_01132, SWS\_FrTp\_01111

Specification of FlexRay AUTOSAR Transport Layer • Chapter 7.7 Error detection removed

Specification of a Request Manager for SAE J1939 • Improved structure of error sections

Specification of Network Management for SAE J1939 • Improved structure of error sections

Specification of OCU Driver • Added missing specification for enum values

Specification of Service Discovery • Alignments with Service Discovery Protocol

Complex Driver design and integration guideline • Update for Module IDs for non-AUTOSAR BSW

Guide to BSW Distribution • Added chapter on crypto-stack distribution

Specification of Time Service • Included Development Errors and Runtime Errors as

Specification of Module E2E Transformer • Added Description of Profile 4m and 7m (E2E for

5

58 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of TCP/IP Stack • Introduction of IdsM (DRAFT)

Requirements on Time Service • No content changes

Safety Use Case Example • No content changes

Requirements on Secure Onboard Communication • No content changes

Utilization of Crypto Services • No content changes

Requirements on BSW Modules for SAE J1939 • No content changes Requirements on OCU Driver • No content changes

Specification of a Diagnostic Communication Manager for

SAE J1939

Name Specification history entry

• Added additional freshness value use case • Added separate Mainfunction container for multi

• editorial changes; For details please refer to the

• Changed Document Status from Final to published

• Changed Document Status from Final to published

• Modified description of return values in EthSwt\_StoreConfiguration, EthSwt\_ResetConfiguration

• Updated the types for ReTaggingVlanId and

EthSwt\_DeletePortMirrorConfiguration, EthSwt\_PortLinkStateRequest, EthSwt\_GetMaxFIFOBufferFillLevel

• Moved TransformerError and TransformerForward to

• Constraint added for data type of length field of

• Added E\_E2E Error to Table 7.11: Return Codes • Requirement added in case unvailability of optional member in the received serialized byte stream • Reworked E2E communication protection for

• sizeOfStringLengthField introduced for the size of the length field for dynamic length strings • sizeOfArrayLengthField introduced for the size of the length field for variable size arrays • Fixed design issues with E2E communication

• Minor corrections / clarifications /

Change Documentation

DoubleTaggingVlanId • Fix service IDs for

protection for methods • Added Error Codes for E2E

SWS\_StandardTypes • Editorial changes

requirements

variable Strings

methods

protection for methods • Editorial Changes

• Editorial changes

4

core

Name Specification history entry

Specification of Large Data COM • Clean up error section

Requirements on Transformer • Editorial changes

Specification of COM Based Transformer • No content changes Integration of Franca IDL Software Component Descriptions • No content changes Overview of Functional Safety Measures in AUTOSAR • No content changes

Specification of Ethernet Switch Driver • Support for Ethernet wake on data line

General Specification of Transformers • Fixed design issues with E2E communication

Specification of SOME/IP Transformer • Added call/response context to Client Server

5

59 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Specification of Secure Onboard Communication • Added Security Events for IdsM

• Added History of Constraints and Specification

• Extension of definition of electrical sensor interface

• minor corrections / clarifications / editorial changes

• Time out handling of Synchronized and Offset Time

CanTSynGlobalTimeMasterConfirmationHandleId and CanTSynGlobalTimeSlaveHandleId

• Clarification of Safety validation service interface

• Improvement the structure of the Error classification

• Chapter 7.3.1 generated from BSW UML model

• References to the Ethernet Driver substituted by

4

Requirements on Safety Extensions • Updated ISO 26262 references to the latest version Specification of Safety Extensions • Updated ISO 26262 references to the latest version

Items

messages corrected

• Post build variant value corrected for

• Post build variant value corrected for FrTSynGlobalTimeMasterHandleId and FrTSynGlobalTimeSlaveHandleId

• Sequence Counter specified

• Clarification of EthTSynPortConfig

• Chapter 7.1 structure updated

• No content changes

• Editorial Changes

memory alignment

• No content changes

their content.

Name Specification history entry

Application Design Patterns Catalogue • Signal quality states introduction

Specification of Time Synchronization over CAN • Time Validation updated for gateways

Specification of Time Synchronization over FlexRay • Time Validation updated for Time Gateways

Specification of Time Synchronization over Ethernet • Clarification of Follow\_Up information TLV message

Requirements on Diagnostic Extract Template • Add requirements for security event reporting

Specification of Vehicle-2-X Facilities • Corrections of typos in chap. 8 definitions

Specification of Wireless Ethernet Driver • Relaxed requirements on base address and

5

60 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Supplementary material of general blueprints for AUTOSAR • No content changes

Modeling Show Cases Report • No content changes Requirements on Vehicle-2-X Communication • Editorial changes Specification of Vehicle-2-X Geo Networking • Editorial changes Specification of Vehicle-2-X Basic Transport • Editorial changes

Specification of Vehicle-2-X Management • Editorial changes

Specification of Wireless Ethernet Transceiver Driver • Editorial changes

Specification of Hardware Test Manager on start up and

Requirements on Hardware Test Manager on start up and

Specification and Integration of Hardware Test Management

shutdown

shutdown

at start up and shutdown

Diagnostic Extract Template • Handling of Security Events

• Improve flexibility of crypto stack for multi core • Clarifications on requirements, API and

• Support to save and restore workspace.

• Harmonize and extend crypto config • Consistent custom configuration for CryptoAlgorithmFamily and -Mode. • Key element handling in NVM.

• Add function to get and invalidate the overall key

• Replaced error descriptions with generated tables

Mirror\_FlexRayChannelType by native types

• Introduced chapter Example Implementations • Updated chapter Example Configuration with ECUC

• Align functions, parameters and return values for

• Changed document status from draft to valid

• Changed document status from draft to valid

configuration parameters • Add functionality for key status

status.

• Editorial changes

changes

container

• Added ARTI for RTE

• Editorial reworks

• Multi-partition support finalized • Replaced Mirror\_CanIdType and

• Add security events for IdsM • Detail order of certificate verification

C-API and service interfaces • Signing request reference for CSR

• Rework of update dependencies • Refined Rollback procedure description

4

Name Specification history entry

Macro Encapsulation of Interpolation Calls • No content changes Specification on SOME/IP Transport Protocol • Several minor bugfixes

Requirements on Bus Mirroring • No content changes

Explanatory Document for usage of AUTOSAR

Requirements on Debugging, Tracing and Profiling support

RunTimeInterface

of AUTOSAR Components

Specification of Crypto Interface • Improve structure of error handling

Specification of Crypto Driver • Minor corrections and editorial changes.

NV Data Handling Guideline • Effective utilization of Block Fragmentation Specification of Bus Mirroring • Improved structure of error sections

Specification of Key Manager • Editorial changes, improve error section

Specification of AUTOSAR Run-Time Interface • Merged EcuC ArtiXxx containers into one Arti

5

61 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Requirements on Firmware Over-The-Air • Restructuring of requirements chapters

• Refined FOTA state machine

• specification item prefix adapted

• Editorial reworks

• limitation added

• editorial changes

• Intitial release

Applications

• Intitial release

SWS documents

• Refined Rollback procedure description

• CONC\_643 "BSW Multicore Distribution" finalized

• Added IAM for Platform Health Management

4

Specification of Basic Software Multicore Library • Improved the structure of the "error sections" of the

Specification of Intrusion Detection System Manager • Introduced policy enforcement in Adaptive

**Table 5.1: Release History**

62 of 62 Document ID 0: AUTOSAR\_TR\_ClassicPlatformReleaseOverview

Explanation of Firmware Over-The-Air • Rework FOTA internal buffer handling

Specification of Bulk NvData Manager • callback functions renamed

Requirements on Software Cluster Connection module • Intitial release Specification of Software Cluster Connection module • Intitial release

Explanation of CP Software Cluster Design And Integration

Explanation of Application Interface of AD/ADAS vehicle

Guideline

motion control

Name Specification history entry