• Release Life Cycle Status: R23-11 is in Evolution, R23-11 supersedes R22-11

**Document Title** Classic Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 0

2023-11-23 R23-11

Overview

**Document Change History**

1 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of This Document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology Statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML Schema](#page-5-4) . . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview of AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Naming Scheme for Files and Specification Items](#page-7-4) . . . . . . . 8 [1.3.5 Dependencies Between Standards](#page-8-0) . . . . . . . . . . . . . . . . 9 [1.3.6 Dependencies to Other Standards](#page-8-1) . . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-2) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Release Life Cycle of a Major Release](#page-8-3) . . . . . . . . . . . . . 9 [1.4.2 Life Cycle States of Specification Items and Requirements](#page-9-0) . . 10 [1.4.3 Platform Release Number](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [1.4.4 Internal Release Number](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR Releases and Corresponding](#page-10-2)

[1.5 Content of Chapters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Concepts](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Introduced Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Charging Interface](#page-12-3) . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Secure SOME/IP-ACL](#page-12-4) . . . . . . . . . . . . . . . . . . 13 [2.1.1.3 Firewall in Classic AUTOSAR](#page-12-5) . . . . . . . . . . . . . . 13 [2.1.1.4 DDS Support on CP](#page-12-6) . . . . . . . . . . . . . . . . . . . 13 [2.1.1.5 Deterministic Communication with TSN](#page-13-0) . . . . . . . . 14 [2.1.1.6 Time Validation](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.1.7 Service Discovery Control for Application Software](#page-14-0) . . 15 [2.1.2 Impact of Concepts](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2 Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.1 New Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.2 Migrated Specifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.3 Obsolete Specifications](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.4 Removed Specifications](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.5 Reworked Specifications](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18 [2.2.6 Moved Specification Parts](#page-17-4) . . . . . . . . . . . . . . . . . . . . . 18 [2.3 Release Documentation](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[2 Summary of Changes in Release R23-11](#page-12-0) 13

3 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

[AUTOSAR Schema Versions](#page-10-2) . . . . . . . . . . . . . . . . . . . 11

**Contents**

[3 Specification Overview](#page-18-0) 19

[4 Remarks to Known Technical Deficiencies](#page-27-0) 28

[4.5 Specification of a Diagnostic Communication Manager for SAE J1939](#page-30-0)

[4.1 Specification of Bus Mirroring \(UID 873 SWS\)](#page-27-1) . . . . . . . . . . . . . . . 28 [4.2 Specification of Vehicle-2-X Facilities \(UID 795 SWS\)](#page-28-0) . . . . . . . . . . . 29 [4.3 Specification of Network Management for SAE J1939 \(UID 612 SWS\)](#page-29-0) . 30 [4.4 Specification of a Request Manager for SAE J1939 \(UID 611 SWS\)](#page-29-1) . . . 30

[4.6 Specification of a Transport Layer for SAE J1939 \(UID 425 SWS\)](#page-30-1) . . . . 31 [4.7 Specification of UDP Network Management \(UID 414 SWS\)](#page-30-2) . . . . . . . 31 [4.8 Specification of Watchdog Manager \(UID 80 SWS\)](#page-31-0) . . . . . . . . . . . . 32 [4.9 Specification of FlexRay Transceiver Driver \(UID 74 SWS\)](#page-31-1) . . . . . . . . 32 [4.10 Specification of LIN Interface \(UID 73 SWS\)](#page-32-0) . . . . . . . . . . . . . . . . 33 [4.11 Requirements on LIN \(UID 42 SRS\)](#page-32-1) . . . . . . . . . . . . . . . . . . . . 33 [4.12 Specification of PWM Driver \(UID 37 SWS\)](#page-32-2) . . . . . . . . . . . . . . . . 33 [4.13 Specification of I-PDU Multiplexer \(UID 182 SWS\)](#page-33-0) . . . . . . . . . . . . . 34 [4.14 Specification of CAN Driver \(UID 11 SWS\)](#page-33-1) . . . . . . . . . . . . . . . . . 34 [4.15 Specification of LIN State Manager \(UID 255 SWS\)](#page-33-2) . . . . . . . . . . . . 34 [4.16 Specification of IEEE1722 Transport Protocol Module \(UID 1093 SWS\)](#page-33-3) . 34 [4.17 Specification of Linklayer Sdu Routing Module \(UID 1094 SWS\)](#page-34-0) . . . . . 35

[5 Release History](#page-35-0) 36

4 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

[5.1 Release R23-11](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36

[\(UID 610 SWS\)](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

5 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

lease R23-11.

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

6 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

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

AUTOSAR has extended the naming scheme for files and specification items. The objective is to consistently include the AUTOSAR Standard to which the file or specification item belongs in the name. This addition also provides namespaces for the three AUTOSAR Standards and avoids conflicting names for specifications on the same topic in different AUTOSAR Standards. According to the new naming scheme, the abbreviation of the AUTOSAR Standard (AP, CP or FO) is added as first part of specification

8 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

item IDs and as second part of file names. For details, please refer to [\[1\]](#page-4-0).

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

<span id="page-7-4"></span>**1.3.4 Naming Scheme for Files and Specification Items**

tonomous driving.

From R23-11 onwards, the names of all files that are part of the release follow the new naming scheme. The IDs of existing specification items are not changed to avoid

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

**Classic Platform Adaptive Platform**

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR standards**

This release of the Classic Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

9 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

issues and migrations for AUTOSAR Partners that use these IDs internally.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-2)

<span id="page-8-0"></span>**1.3.5 Dependencies Between Standards**

<span id="page-8-1"></span>**1.3.6 Dependencies to Other Standards**

and the Classic Platform.

respective specifications.

• defines protocols implemented by Classic Platform

features of the Classic Platform are derived

<span id="page-8-2"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

<span id="page-8-3"></span>**1.4.1 Release Life Cycle of a Major Release**

R23-11, which

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

and/or revisions (e.g., R4.0.2, R4.1.1)

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

compatibility guarantee.

same as the specification item states.

of the following releases without further notice.

**release number**

dates of the list of known issues until end of life cycle.

Backward compatible extensions

<span id="page-9-0"></span>**1.4.2 Life Cycle States of Specification Items and Requirements**

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

10 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR CP R23-11

(LoKI)

**STOP**

<span id="page-10-0"></span>**1.4.3 Platform Release Number**

for the November 2020 release.

<span id="page-10-1"></span>**1.4.4 Internal Release Number**

pose is to identify a release as

incompatibly.

**Versions**

(e.g., usage in BSW modules in Classic Platform).

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-10-2) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

<span id="page-10-2"></span>**1.4.5 Overview of AUTOSAR Releases and Corresponding AUTOSAR Schema**

Until the Releases CP R4.4.0 and AP R19-03, AUTOSAR released the platforms separately where a Foundation release went along with each platform release. Since compatibility between the platforms is essential to be able to have AP and CP ECUs within one vehicle project, an XML schema needs to be available that works with the different releases. The following table gives an overview about the different schema

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

5

11 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0

releases are mentioned for the sake of completeness.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

4

Starting with release R19-11, all platforms are released as one AUTOSAR release and

According to the release life cycle of AUTOSAR the release R23-11 is a minor release.

• Chapter [1](#page-5-0) introduces AUTOSAR's release strategy and its standardization ap-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-18-0) contains the overview of specifications comprising the AUTOSAR release R23-11. This chapter is structured according to the clusters of AUTOSAR

• Chapter [5](#page-35-0) contains the detailed revision history of all released specifications.

12 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Chapter [4](#page-27-0) contains remarks about known technical deficiencies.

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 AUTOSAR\_00051 R22-11 R4.8.0 **AUTOSAR\_00052 R23-11 R4.9.0**

therefore come along with one schema version.

<span id="page-11-0"></span>**1.5 Content of Chapters**

Classic Platform.

release R23-11.

proach.

This document is structured as follows:

<span id="page-12-0"></span>**2 Summary of Changes in Release R23-11**

The following concepts in [2.1.1.1](#page-12-3) - [2.1.1.7](#page-14-0) have been introduced.

the previous release R22-11.

<span id="page-12-2"></span>**2.1.1 Introduced Concepts**

<span id="page-12-3"></span>**2.1.1.1 Charging Interface**

<span id="page-12-4"></span>**2.1.1.2 Secure SOME/IP-ACL**

Consumed) by defined partners.

Security Events to the IdsM.

<span id="page-12-6"></span>**2.1.1.4 DDS Support on CP**

Publishers, Subscribers, DataWriters, DataReaders.

<span id="page-12-5"></span>**2.1.1.3 Firewall in Classic AUTOSAR**

sages as defined in the standard ISO15118-2.

<span id="page-12-1"></span>**2.1 Concepts**

This chapter contains a summary of the changes that have been implemented since

Charging Interface: [CP] Support for ISO-15118-2:2014 standard focusses on wired AC\_DC charging which will be controlled using the module ChrgM using a set of mes-

This concept introduces the possibility to limit the SOME/IP communication from only known permitted listed authenticated communication partners to specific service instance, so secured service instance can only be accessed (Offered, Subscribed or

The concept introduces a firewall to inspect and filter Ethernet traffic based on predefined firewall rules. The firewall supports stateless packet inspection, stateful packet inspection and deep packet inspection as well as rate-based filtering of network packets. Furthermore, the firewall also supports the Intrusion Detection System by raising

DDS on CP – concept part 5 – adds the DDS configuration parameters into the system template model. The DDS configuration at SystemTemplate level shall be used to derive the EcuC configuration of the DDS Entities, e.g. DDS DomainParticipants,

13 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Besides a DDS EcuC model refactoring has been done in order to have a more read-

The concept part "Support of PTP physical clock adjustment" focused to support accuracy for syntonization/synchronization of the local clock to master clock, which is required for time sensitive use cases in an Ethernet switched network. Therefore rate ratio calculation, support of multiple PTP hardware clocks and PTP hardware clock

The concept part "Introduce IEEE 1722 related features handling of streams and tunneling legacy communication (CAN and LIN)" focused to support IEEE1722 streams. Therefore a new transport layer has been introduced which provide the possibility to use IEEE1722-2016 standardized transport protocol for time-sensitive applications in a bridged local area network on classic platform in AUTOSAR. The transport layer fully support processing of audio / video streams and distribution of a generated clock rate provided by so called media clock. The transport layer support encapsulation of bus frames (e.g. CAN frames) transported via AVTP stream across the network (a.k.a. tunneling of legacy communication). Please note: Lower layer needs to be extended to fully support transportation of encapsulation of bus frames via an AVTP stream. The Ethernet communication stack has been extended to support efficient data handling (e.g. hardware supported data transfer (e.g. DMA), direct data provision, configurable

egress/ingress data processing), which are relevant for time-sensitive use cases.

The Time Validation for the AUTOSAR Classic Platform is to perform all. the checks that can be done locally within the ECU in order to verity that the local instance of the

• The Time Validation Component monitors the synchronization process, itself.

• The Time Validation Component monitors the progress of the (local instance of)

• The Time Validation Component makes the integrity status information of the

• The Time Validation Component ensures continuous time progression of the validated time base after detected errors by providing a local fallback extrapolation.

14 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

timebase available to other Software Components.

able model, and to add configuration of queues used to interact with PduRouter.

<span id="page-13-0"></span>**2.1.1.5 Deterministic Communication with TSN**

adjustment where introduced.

<span id="page-13-1"></span>**2.1.1.6 Time Validation**

synchronized time is safe.

GlobalTime.

Basic Functions:

<span id="page-14-0"></span>**2.1.1.7 Service Discovery Control for Application Software**

the Service Discovery behavior.

<span id="page-14-1"></span>**2.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Charging Interface

Service Discovery Control for Application Software

Time Validation

actually impacted specifications.

Layered Software Architecture

Specification of Ethernet State Manager

Specification of Socket

Specification of TCP/IP

List of Basic Software

**Requirements on Charging Manager**

Management

Specification of Synchronized Time-Base

Manager

AUTOSAR

Secure SOME/IP-ACL Foundation

Requirements on Mode

Specification of Basic Software Mode Manager

Requirements on Time Synchronization

Main Requirements Standardized M1 Models used for the Definition of

Guide to Mode Management

System Template Classic Platform

5

15 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

**Specification of Charging**

Adaptor

Stack

Modules

**Manager**

The concept introduces a standardized application interface for controling Service Discovery. It provides an interface between BswM and Application SwC and a generation of configurations for the existing rules and actionlists capabilities in BswM to control

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Classic Platform draft

Classic Platform draft

Classic Platform draft

draft

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle

draft

4

Classic Platform draft

Classic Platform

Foundation

5

16 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Classic Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Socket

Specification of Data Distribution Service for Classic Platform

System Template

Specification of

Interface

Manager

Driver

Ethernet

Template

Driver

Modules

**Module**

Glossary

**features**

Firewall in Classic AUTOSAR

Switch Driver

Requirements on Ethernet Support in AUTOSAR Specification of Service

Communication Stack Types Specification of Ethernet

Requirements on Ethernet Support in AUTOSAR Specification of Synchronized Time-Base

Specification of Ethernet

Requirements on Gateway

Requirements on System

Specification of Ethernet

Specification for CAN XL

**Specification of IEEE1722 Transport Protocol**

**Specification of Linklayer Sdu Routing Module**

Time Synchronization Protocol Specification Requirements on Time Synchronization Main Requirements

**Explanation of Time Sensitive Network**

**Requirements on IEEE1722**

Layered Software Architecture

System Template

List of Basic Software

Specification of Time Synchronization over

System Template Specification of ECU Configuration

Adaptor

Discovery

DDS Support on CP

Communication with TSN

Deterministic

4

Foundation

**Table 2.1: Impact of concepts**

• Classic Platform Flexibility, only the R20-11 feature set of Classic Platform Flexi-

Concept Name Specification Long Name Standard Concept Lifecycle

List of Basic Software

Specification of Basic Software Mode Manager Specification of Ethernet

Specification of Ethernet

**Specification of Firewall for Classic Platform** Standardized M1 Models used for the Definition of

Requirements on Firewall

The following new specifications have been introduced via concepts:

• Specification of Firewall for Classic Platform (UID 1084, SWS)

• Specification of Linklayer Sdu Routing Module (UID 1094, SWS)

• Specification of Charging Manager (UID 1095, SWS)

• Requirements on Charging Manager (UID 1096, RS)

• Specification of IEEE1722 Transport Protocol Module (UID 1093, SWS)

In addition to the above listed new specifications, the following documents have been

17 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Modules

Interface

Switch Driver

AUTOSAR

The following concepts have been validated:

<span id="page-16-0"></span>**2.1.3 Validated Concepts**

<span id="page-16-1"></span>**2.2 Specifications**

added with R23-11:

• none

<span id="page-16-2"></span>**2.2.1 New Specifications**

bility has been validated

<span id="page-17-0"></span>**2.2.2 Migrated Specifications**

<span id="page-17-1"></span>**2.2.3 Obsolete Specifications**

<span id="page-17-2"></span>**2.2.4 Removed Specifications**

hence are not released anymore:

<span id="page-17-3"></span>**2.2.5 Reworked Specifications**

<span id="page-17-4"></span>**2.2.6 Moved Specification Parts**

<span id="page-17-5"></span>**2.3 Release Documentation**

There are no major changes in the Release Documentation.

• none

• none

• none

• none

sic Platform to the AUTOSAR Foundation standard:

With this release, the following specifications have been moved from AUTOSAR Clas-

The following specifications have been set to status "obsolete" in this release:

• Explanation of Interrupt Handling within AUTOSAR (UID 307, EXP)

The following documents have been changed fundamentally in R23-11:

The following specification parts have been moved to other documents in R23-11.

18 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Requirements on Free Running Timer (UID 211, SRS)

The following specifications have been set to status "removed" in this release and

<span id="page-18-0"></span>**3 Specification Overview**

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

**Release Documentation**

AUTOSAR Classic Platform Specification Hashes

Requirements on BSW Modules for

**Communication**

SAE J1939

• Global Time

• Diagnostics

• BSW General

• Methodology and Templates

The assignment of the specifications to these clusters is shown below.

Classic Platform Release Overview AUTOSAR\_CP\_TR\_ReleaseOverview

Requirements on Bus Mirroring AUTOSAR\_CP\_SRS\_BusMirroring

General Specification of Transformers AUTOSAR\_CP\_ASWS\_

Hashes

Long Name File Name Life cycle changes

TransformerGeneral

AUTOSAR\_CP\_TR\_Specification

AUTOSAR\_CP\_SRS\_SAEJ1939

5

19 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Mode Management

• Application Interfaces

• IO

The published specifications are divided into the clusters:

4

Long Name File Name Life cycle changes

AUTOSAR\_CP\_SRS\_ ChineseV2XCommunication

AUTOSAR\_CP\_SRS\_ SecureOnboardCommunication

AUTOSAR\_CP\_SRS\_ V2XCommunication

AUTOSAR\_CP\_SWS\_ SAEJ1939RequestManager

AUTOSAR\_CP\_SWS\_ SAEJ1939TransportLayer

AUTOSAR\_CP\_SWS\_ CANNetworkManagement

CANStateManager

CANTransceiverDriver

CANTransportLayer

AUTOSAR\_CP\_SWS\_ CANXLTransceiverDriver

AUTOSAR\_CP\_SWS\_ CellularV2XDriver

AUTOSAR\_CP\_SWS\_ ChineseV2XManagement

AUTOSAR\_CP\_SWS\_ ChineseV2XMessage

AUTOSAR\_CP\_SWS\_ ChineseV2XNetwork

AUTOSAR\_CP\_SWS\_ ChineseV2XSecurity

AUTOSAR\_CP\_SWS\_ COMBasedTransformer

5

20 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Initial release

ChargingManager

SPIHandlerDriver

AUTOSAR\_CP\_SRS\_Ethernet

Requirements on Charging Manager AUTOSAR\_CP\_RS\_ChargingManager Initial release

Requirements on CAN AUTOSAR\_CP\_SRS\_CAN

Requirements on Communication AUTOSAR\_CP\_SRS\_COM

Requirements on FlexRay AUTOSAR\_CP\_SRS\_FlexRay Requirements on Gateway AUTOSAR\_CP\_SRS\_Gateway Requirements on I-PDU Multiplexer AUTOSAR\_CP\_SRS\_IPDUMultiplexer

Requirements on LIN AUTOSAR\_CP\_SRS\_LIN Requirements on Module XCP AUTOSAR\_CP\_SRS\_XCP

Requirements on SPI Handler/Driver AUTOSAR\_CP\_SRS\_

Requirements on Transformer AUTOSAR\_CP\_SRS\_Transformer Requirements on TTCAN AUTOSAR\_CP\_SRS\_TTCAN

Specification for CAN XL Driver AUTOSAR\_CP\_SWS\_CANXLDriver

Specification of Bus Mirroring AUTOSAR\_CP\_SWS\_BusMirroring Specification of CAN Driver AUTOSAR\_CP\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_CP\_SWS\_CANInterface

Specification of CAN State Manager AUTOSAR\_CP\_SWS\_

Specification of CAN Transceiver Driver AUTOSAR\_CP\_SWS\_

Specification of CAN Transport Layer AUTOSAR\_CP\_SWS\_

Specification of Charging Manager AUTOSAR\_CP\_SWS\_

Requirements on Chinese Vehicle-2-X

Requirements on Ethernet Support in

Requirements on Secure Onboard

Requirements on Vehicle-2-X

Specification of a Request Manager for

Specification of a Transport Layer for

Specification of CAN Network

Specification of CAN XL Transceiver

Specification of Cellular Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of Chinese Vehicle-2-X

Specification of COM Based

Communication

Communication

Communication

SAE J1939

SAE J1939

Management

Driver

Driver

Management

Message

Network

Security

Transformer

AUTOSAR

Initial release

4

Long Name File Name Life cycle changes

AUTOSAR\_CP\_SWS\_ DataDistributionService

AUTOSAR\_CP\_SWS\_ DiagnosticLogAndTrace

DiagnosticOverIP

EthernetInterface

AUTOSAR\_CP\_SWS\_ EthernetStateManager

EthernetSwitchDriver

AUTOSAR\_CP\_SWS\_ EthernetTransceiverDriver

AUTOSAR\_CP\_SWS\_ FlexRayARTransportLayer

AUTOSAR\_CP\_SWS\_ FlexRayISOTransportLayer

AUTOSAR\_CP\_SWS\_ FlexRayNetworkManagement

AUTOSAR\_CP\_SWS\_ FlexRayStateManager

AUTOSAR\_CP\_SWS\_ FlexRayTransceiverDriver

AUTOSAR\_CP\_SWS\_ IEEE1722TransportLayer

LINStateManager

LINTransceiverDriver

AUTOSAR\_CP\_SWS\_ MACsecKeyAgreement

AUTOSAR\_CP\_SWS\_ SAEJ1939NetworkManagement

AUTOSAR\_CP\_SWS\_ NetworkManagementInterface

AUTOSAR\_CP\_SWS\_E2ETransformer

5

21 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR\_CP\_SWS\_LSduRouter Initial release

FlexRayInterface

Specification of Communication AUTOSAR\_CP\_SWS\_COM

Specification of Diagnostic over IP AUTOSAR\_CP\_SWS\_

Specification of Ethernet Interface AUTOSAR\_CP\_SWS\_

Specification of Ethernet Switch Driver AUTOSAR\_CP\_SWS\_

Specification of FlexRay Interface AUTOSAR\_CP\_SWS\_

Specification of LIN State Manager AUTOSAR\_CP\_SWS\_

Specification of LIN Transceiver Driver AUTOSAR\_CP\_SWS\_

Specification of Module XCP AUTOSAR\_CP\_SWS\_XCP

Specification of PDU Router AUTOSAR\_CP\_SWS\_PDURouter

Specification of Ethernet Driver AUTOSAR\_CP\_SWS\_EthernetDriver

Specification of FlexRay Driver AUTOSAR\_CP\_SWS\_FlexRayDriver

Specification of I-PDU Multiplexer AUTOSAR\_CP\_SWS\_IPDUMultiplexer Specification of Large Data COM AUTOSAR\_CP\_SWS\_LargeDataCOM Specification of LIN Driver AUTOSAR\_CP\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_CP\_SWS\_LINInterface

Specification of Data Distribution Service for Classic Platform

Specification of Ethernet State

Specification of Ethernet Transceiver

Specification of FlexRay AUTOSAR

Specification of FlexRay ISO Transport

Specification of FlexRay Network

Specification of FlexRay Transceiver

Specification of IEEE1722 Transport

Specification of Linklayer Sdu Routing

Specification of Network Management

Specification of Network Management

Specification of MACsec Key

Specification of Module E2E

Specification of FlexRay State

Trace

Manager

Driver

Layer

Management

Protocol Module

Manager

Driver

Module

Agreement

Transformer

for SAE J1939

Interface

Transport Layer

Specification of Diagnostic Log and

4

Long Name File Name Life cycle changes

ServiceDiscovery

SOMEIPTransformer

AUTOSAR\_CP\_SWS\_ UDPNetworkManagement

AUTOSAR\_CP\_SWS\_ V2XBasicTransport

AUTOSAR\_CP\_SWS\_ V2XDataManager

AUTOSAR\_CP\_SWS\_ V2XGeoNetworking

AUTOSAR\_CP\_SWS\_ V2XManagement

AUTOSAR\_CP\_SWS\_ WirelessEthernetDriver

AUTOSAR\_CP\_SWS\_

AUTOSAR\_CP\_SWS\_ SOMEIPTransportProtocol

FirmwareOverTheAir

AUTOSAR\_CP\_RS\_ FirmwareOverTheAir

AUTOSAR\_CP\_SRS\_ MemoryHWAbstractionLayer

EEPROMAbstraction

AUTOSAR\_CP\_SWS\_ FlashEEPROMEmulation

AUTOSAR\_CP\_SWS\_ MemoryAbstractionInterface

5

22 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

WirelessEthernetTransceiverDriver

SPIHandlerDriver

AUTOSAR\_CP\_SWS\_ SecureOnboardCommunication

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

Specification of Memory Abstraction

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

Interface

Specification of Service Discovery AUTOSAR\_CP\_SWS\_

Specification of SOME/IP Transformer AUTOSAR\_CP\_SWS\_

Specification of SPI Handler/Driver AUTOSAR\_CP\_SWS\_

Specification of TCP/IP Stack AUTOSAR\_CP\_SWS\_TcpIp Specification of TTCAN Driver AUTOSAR\_CP\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_CP\_SWS\_TTCANInterface

Specification of Vehicle-2-X Facilities AUTOSAR\_CP\_SWS\_V2XFacilities

Explanation of Firmware Over-The-Air AUTOSAR\_CP\_EXP\_

Specification of EEPROM Abstraction AUTOSAR\_CP\_SWS\_

NV Data Handling Guideline AUTOSAR\_CP\_EXP\_NVDataHandling Requirements on EEPROM Driver AUTOSAR\_CP\_SRS\_EEPROMDriver

Requirements on Flash Driver AUTOSAR\_CP\_SRS\_FlashDriver Requirements on Flash Test AUTOSAR\_CP\_SRS\_FlashTest

Requirements on Memory Services AUTOSAR\_CP\_SRS\_MemoryServices Requirements on RAM Test AUTOSAR\_CP\_SRS\_RAMTest

Specification of EEPROM Driver AUTOSAR\_CP\_SWS\_EEPROMDriver Specification of Flash Driver AUTOSAR\_CP\_SWS\_FlashDriver

Specification of Flash Test AUTOSAR\_CP\_SWS\_FlashTest

Specification of Socket Adaptor AUTOSAR\_CP\_SWS\_SocketAdaptor

Communication

4

AUTOSAR\_CP\_EXP\_SwClusterDesig-

AUTOSAR\_CP\_SRS\_HWTestManager

HWTestManagementIntegrationGuide

AUTOSAR\_CP\_SWS\_COMManager

Long Name File Name Life cycle changes

MemoryMapping

NVRAMManager

nAndIntegrationGuideline

AUTOSAR\_CP\_SRS\_ FunctionInhibitionManager

AUTOSAR\_CP\_SRS\_ SoftwareClusterConnection

AUTOSAR\_CP\_TR\_

DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ FunctionInhibitionManager

AUTOSAR\_CP\_SWS\_ HWTestManager

AUTOSAR\_CP\_SWS\_ SoftwareClusterConnection

AUTOSAR\_CP\_SRS\_ IOHWAbstraction

5

23 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Memory Access AUTOSAR\_CP\_SWS\_MemoryAccess Specification of Memory Driver AUTOSAR\_CP\_SWS\_MemoryDriver

Specification of Memory Mapping AUTOSAR\_CP\_SWS\_

Specification of NVRAM Manager AUTOSAR\_CP\_SWS\_

Requirements on Operating System AUTOSAR\_CP\_SRS\_OS

Specification of Default Error Tracer AUTOSAR\_CP\_SWS\_

Specification of Operating System AUTOSAR\_CP\_SWS\_OS

Specification of Time Service AUTOSAR\_CP\_SWS\_TimeService

General Requirements on SPAL AUTOSAR\_CP\_SRS\_SPALGeneral Requirements on Core Test AUTOSAR\_CP\_SRS\_CoreTest Requirements on GPT Driver AUTOSAR\_CP\_SRS\_GPTDriver Requirements on MCU Driver AUTOSAR\_CP\_SRS\_MCUDriver Specification of Core Test AUTOSAR\_CP\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_CP\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_CP\_SWS\_MCUDriver

Requirements on ADC Driver AUTOSAR\_CP\_SRS\_ADCDriver Requirements on DIO Driver AUTOSAR\_CP\_SRS\_DIODriver

Requirements on ICU Driver AUTOSAR\_CP\_SRS\_ICUDriver Requirements on OCU Driver AUTOSAR\_CP\_SRS\_OCUDriver Requirements on Port Driver AUTOSAR\_CP\_SRS\_PortDriver

Requirements on Time Service AUTOSAR\_CP\_SRS\_TimeService

**System Services**

Connection module

and shutdown

Manager

Manager

**MCAL**

**IO**

Abstraction

Platform

Manager

Explanation of Software Cluster Design And Integration Guideline for Classic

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

Specification of RAM Test AUTOSAR\_CP\_SWS\_RAMTest

4

AUTOSAR\_CP\_EXP\_MacroEncapsu-

AUTOSAR\_CP\_SWS\_EFXLibrary

AUTOSAR\_CP\_SWS\_IFXLibrary

AUTOSAR\_CP\_SWS\_MFXLibrary

AUTOSAR\_CP\_SWS\_IFLLibrary

AUTOSAR\_CP\_SWS\_MFLLibrary

AUTOSAR\_CP\_SWS\_E2ELibrary

DiagnosticCommunicationManager

AUTOSAR\_CP\_SWS\_ SAEJ1939Diagnostic CommunicationManager

AUTOSAR\_CP\_SWS\_

AUTOSAR\_CP\_SWS\_ DiagnosticEventManager

AUTOSAR\_CP\_EXP\_ FunctionalSafetyMeasures

WatchdogInterface

WatchdogManager

AUTOSAR\_CP\_EXP\_

CDDDesignAndIntegrationGuideline 5

24 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Requirements on Watchdog Driver AUTOSAR\_CP\_SRS\_WatchdogDriver Safety Use Case Example AUTOSAR\_CP\_EXP\_SafetyUseCase Specification of Watchdog Driver AUTOSAR\_CP\_SWS\_WatchdogDriver

Basic Software UML Model AUTOSAR\_CP\_MOD\_BSWUMLModel

Specification of Watchdog Interface AUTOSAR\_CP\_SWS\_

Specification of Watchdog Manager AUTOSAR\_CP\_SWS\_

Long Name File Name Life cycle changes

AUTOSAR\_CP\_SWS\_ IOHardwareAbstraction

lationofInterpolationCalls

AUTOSAR\_CP\_SWS\_ BSWMulticoreLibrary

Requirements on PWM Driver AUTOSAR\_CP\_SRS\_PWMDriver Specification of ADC Driver AUTOSAR\_CP\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_CP\_SWS\_DIODriver

Specification of ICU Driver AUTOSAR\_CP\_SWS\_ICUDriver Specification of OCU Driver AUTOSAR\_CP\_SWS\_OCUDriver Specification of Port Driver AUTOSAR\_CP\_SWS\_PortDriver Specification of PWM Driver AUTOSAR\_CP\_SWS\_PWMDriver

Requirements on Libraries AUTOSAR\_CP\_SRS\_Libraries

Specification of Bit Handling Routines AUTOSAR\_CP\_SWS\_BFXLibrary Specification of CRC Routines AUTOSAR\_CP\_SWS\_CRCLibrary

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

4

AUTOSAR\_CP\_EXP\_ErrorDescription

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SWS\_BSWGeneral

Long Name File Name Life cycle changes

AUTOSAR\_CP\_EXP\_ ApplicationLevelErrorHandling

BSWDistributionGuide

AUTOSAR\_CP\_TR\_

AUTOSAR\_CP\_SWS\_ CommunicationStackTypes

BSWUMLModelModelingGuide

LayeredSoftwareArchitecture

BulkNvDataManager

AUTOSAR\_CP\_TPS\_

ModelingShowCases

ModelingShowCases

AUTOSAR\_CP\_RS\_

AUTOSAR\_CP\_RS\_ DiagnosticExtractTemplate

AUTOSAR\_CP\_RS\_ ECUResourceTemplate

AUTOSAR\_CP\_RS\_ SoftwareComponentTemplate

ECUConfiguration

SoftwareComponentTemplate

5

25 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

BSWModuleDescriptionTemplate

DiagnosticExtractTemplate

BSWModuleDescriptionTemplate

AUTOSAR\_CP\_TR\_FrancaIntegration

AUTOSAR\_CP\_SWS\_PlatformTypes

Description of the AUTOSAR standard

Modeling Guidelines of Basic Software

Specification of Communication Stack

Specification of Platform Types for

**Methodology and Templates** Basic Software Module Description

Integration of Franca IDL Software Component Descriptions

Requirements on Basic Software Module Description Template

Requirements on ECU Resource

Requirements on Software Component

Requirements on Diagnostic Extract

Guide to BSW Distribution AUTOSAR\_CP\_EXP\_

Layered Software Architecture AUTOSAR\_CP\_EXP\_

Specification of Bulk NvData Manager AUTOSAR\_CP\_SWS\_

Diagnostic Extract Template AUTOSAR\_CP\_TPS\_

Modeling Show Cases Examples AUTOSAR\_CP\_EXP\_

Modeling Show Cases Report AUTOSAR\_CP\_TR\_

Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

Requirements on ECU Configuration AUTOSAR\_CP\_RS\_ECUConfiguration

Requirements on System Template AUTOSAR\_CP\_RS\_SystemTemplate

Software Component Template AUTOSAR\_CP\_TPS\_

Specification of ECU Configuration AUTOSAR\_CP\_TPS\_

Virtual Functional Bus AUTOSAR\_CP\_EXP\_VFB

List of Basic Software Modules AUTOSAR\_CP\_TR\_BSWModuleList

Specification of Standard Types AUTOSAR\_CP\_SWS\_StandardTypes

Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features obsolete

Explanation of Error Handling on

General Requirements on Basic

General Specification of Basic

errors

Application Level

Software Modules

Software Modules

EA UML Model

Classic Platform

Types

**General**

Template

Template

Template

Template

4

Long Name File Name Life cycle changes

AUTOSAR\_CP\_MOD\_ ECUConfigurationParameters

AUTOSAR\_CP\_TPS\_ ECUResourceTemplate

AUTOSAR\_CP\_TPS\_ TimingExtensions

AUTOSAR\_CP\_TR\_ GeneralBlueprintsSupplement

ModeManagementGuide

ModeManagement

ECUStateManager

AUTOSAR\_CP\_SWS\_ BSWModeManager

AUTOSAR\_CP\_SRS\_RTE

AIDesignPatternsCatalogue

AISpecificationExamples

AUTOSAR\_CP\_EXP\_ AIADASAndVMC

AUTOSAR\_CP\_EXP\_

AUTOSAR\_CP\_EXP\_ AIBodyAndComfort

AUTOSAR\_CP\_EXP\_ AIHMIMultimediaAndTelematics

SWCModelingGuide

AUTOSAR\_CP\_TR\_

AIOccupantAndPedestrianSafety

AUTOSAR\_CP\_EXP\_AIChassis

AUTOSAR\_CP\_EXP\_AIPowertrain

AUTOSAR\_CP\_RS\_SWCModeling

AIMeasurementCalibrationDiagnostics

AUTOSAR\_CP\_MOD\_AISpecification

5

26 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

System Template AUTOSAR\_CP\_TPS\_SystemTemplate

Guide to Mode Management AUTOSAR\_CP\_EXP\_

Requirements on Mode Management AUTOSAR\_CP\_SRS\_

Specification of ECU State Manager AUTOSAR\_CP\_SWS\_

Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

Application Design Patterns Catalogue AUTOSAR\_CP\_TR\_

Application Interface Examples AUTOSAR\_CP\_MOD\_

SW-C and System Modeling Guide AUTOSAR\_CP\_TR\_

Application Interfaces User Guide AUTOSAR\_CP\_EXP\_AIUserGuide

Specification of ECU Configuration

Specification of Timing Extensions for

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

Requirements on Runtime

**Application Interfaces**

Systems Domain

the Chassis Domain

Domain

Modeling

Interfaces

**Crypto**

Specification of ECU Resource

Parameters (XML)

Classic Platform

blueprints for AUTOSAR

**Mode Management**

Template

Manager

Environment

**RTE**

4

Long Name File Name Life cycle changes

AUTOSAR\_CP\_SWS\_ CryptoServiceManager

UtilizationOfCryptoServices

AUTOSAR\_CP\_SWS\_ SynchronizedTimeBaseManager

AUTOSAR\_CP\_SWS\_ TimeSyncOverCAN

AUTOSAR\_CP\_SWS\_ TimeSyncOverEthernet

AUTOSAR\_CP\_SWS\_ TimeSyncOverFlexRay

AUTOSAR\_CP\_EXP\_ARTI

AUTOSAR\_CP\_SWS\_ARTI

AUTOSAR\_CP\_SWS\_

IntrusionDetectionSystemManager **Table 3.1: Specification overview**

27 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

AUTOSAR\_CP\_RS\_DebugTraceProfile

AUTOSAR\_CP\_SWS\_Firewall Initial release

Requirements on Crypto Stack AUTOSAR\_CP\_SRS\_CryptoStack Specification of Crypto Driver AUTOSAR\_CP\_SWS\_CryptoDriver Specification of Crypto Interface AUTOSAR\_CP\_SWS\_CryptoInterface

Specification of Key Manager AUTOSAR\_CP\_SWS\_KeyManager

Utilization of Crypto Services AUTOSAR\_CP\_EXP\_

Specification of Crypto Service

Specification of Synchronized Time-Base Manager

Specification of Time Synchronization

Specification of Time Synchronization

Specification of Time Synchronization

Explanatory Document for usage of AUTOSAR RunTimeInterface

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Specification of AUTOSAR Run-Time

Specification of Firewall for Classic

Specification of Intrusion Detection

Manager

**Global Time**

over CAN

over Ethernet

over FlexRay

Components

Interface

**Security**

Platform

System Manager

**SWArch**

<span id="page-27-0"></span>**4 Remarks to Known Technical Deficiencies**

reference will bring you to the respective document:

tents.

Document UID

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

**Table 4.1: Overview of known technical deficiencies**

• The Bus Mirroring module cannot be used to influence the traffic on one of the buses configured as a source bus. To ensure this and to avoid loop-back of messages leading to bus overload, the generation tool shall ensure that no bus is connected to the Bus Mirroring module both as source and destination bus (see

• The Bus Mirroring module is controlled by a diagnostic control application through the dedicated (service) API listed in chapter 8. The control functionality is made accessible to a diagnostic tester by special diagnostic services, which are handled by the DCM and implemented by the diagnostic control application. The DCM provides the necessary security to exclude inadvertent activation of the Bus Mirroring. The Bus Mirroring module does not provide another control interface,

28 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

and it does not receive control messages on the destination bus.

<span id="page-27-1"></span>**4.1 Specification of Bus Mirroring (UID 873 SWS)**

[SWS\_Mirror\_00001]).

 Specification of Bus Mirroring SWS [4.1](#page-27-1) Specification of Vehicle-2-X Facilities SWS [4.2](#page-28-0) Specification of Network Management for SAE J1939 SWS [4.3](#page-29-0) Specification of a Request Manager for SAE J1939 SWS [4.4](#page-29-1) Specification of a Diagnostic Communication Manager for SAE J1939 SWS [4.5](#page-30-0) Specification of a Transport Layer for SAE J1939 SWS [4.6](#page-30-1) Specification of UDP Network Management SWS [4.7](#page-30-2) Specification of Watchdog Manager SWS [4.8](#page-31-0) Specification of FlexRay Transceiver Driver SWS [4.9](#page-31-1) Specification of LIN Interface SWS [4.10](#page-32-0) Requirements on LIN SRS [4.11](#page-32-1) Specification of PWM Driver SWS [4.12](#page-32-2) Specification of I-PDU Multiplexer SWS [4.13](#page-33-0) Specification of CAN Driver SWS [4.14](#page-33-1) Specification of LIN State Manager SWS [4.15](#page-33-2) Specification of IEEE1722 Transport Protocol Module SWS [4.16](#page-33-3) Specification of Linklayer Sdu Routing Module SWS [4.17](#page-34-0)

AUTOSAR CP R23-11

Reference

• In general, the Bus Mirroring module does not support source buses that have a larger frame size or more additional information than the destination bus can carry, e.g. CAN XL to CAN-FD, CAN-FD to CAN, CAN to LIN, FlexRay to CAN, Ethernet to CAN, or Ethernet to FlexRay. The Bus Mirroring module does not

• The Bus Mirroring module will only mirror traffic that is actually received or transmitted by the bus interface modules. For CAN this means that besides the transmitted frames only those data frames that pass the hardware filter will be mirrored, and that remote frames and error frames will not be mirrored. For LIN, slave-to-slave communication will not be mirrored by a LIN master. And for FlexRay, only transmitted frames and those received frames for which reception

• Another limitation of the mirroring from a FlexRay source bus concerns the reported time stamps and cycles. The Timestamp reported for a FlexRay frame contains the time when the corresponding job list entry was executed. The actual transmission time has to be calculated from the slot ID contained in the reported FrameID. The cycle contained in the reported FrameID is accurate only for received frames and frames transmitted in the static segment. For frames transmitted in the dynamic segment, the reported cycle can be inaccurate because it can happen that a frame cannot be transmitted in the expected cycle, it is then

• A re-serialization of received serialized frames shall not be done by the Bus Mirroring module, because that would require too much resources. Instead, the

• The Bus Mirroring module will also not support the forwarding from Ethernet to Ethernet. This use case is already covered by the Port Mirroring feature of the

There are currently 80 errors. These errors appeared after the "no new AR" deadline.

These problems exist since R21-11 when we introduced the V2X Data Manager (DM) component in the V2X architecture and were not noticed thanks to the tooling because

Thirteen errors could be fixed because they corresponds to features and service API

29 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

serialized PDUs shall be routed directly to the destination bus.

<span id="page-28-0"></span>**4.2 Specification of Vehicle-2-X Facilities (UID 795 SWS)**

that are not any more performed by the Facilities layer but the V2X DM:

buffers are assigned (possibly as a FIFO) will be mirrored.

fragment mirrored frames.

deferred to the next suitable cycle.

AUTOSAR Ethernet Switch Driver.

the document was a Word document.

• V2xFac\_IviS\_MainFunction

• V2xFac\_RltS\_MainFunction

• V2xFac\_TlmS\_MainFunction

• V2xFac\_Port\_V2xFac\_V2xApplRxIndication\_CAM

• V2xFac\_Port\_V2xFac\_V2xApplRxIndication\_DENM

• V2xFac\_Port\_V2xFac\_V2xApplRxIndication\_MAPEM

• V2xFac\_Port\_V2xFac\_V2xApplRxIndication\_SPATEM

• V2xFac\_SenderReceiverInterface\_V2xApplRxIndicationCam

• V2xFac\_SenderReceiverInterface\_V2xApplRxIndicationDenm

• V2xFac\_SenderReceiverInterface\_V2xApplRxIndicationMapem

• V2xFac\_SenderReceiverInterface\_V2xApplRxIndicationSpatem

The 67 other errors correspond to data types. This is linked to an overengineered API with the VDP that was forgotten. This must be reworked. Following the recommandation from Friedebert, I added a comment in the document to precise that the API must

<span id="page-29-0"></span>**4.3 Specification of Network Management for SAE J1939 (UID 612**

The J1939 Network Management module does not support all features defined in SAE

• Changing the NAME of a node using the Name Management protocol.

• Detection of address violations by messages other than AddressClaimed.

<span id="page-29-1"></span>**4.4 Specification of a Request Manager for SAE J1939 (UID 611**

The J1939 Request Manager only implements Request, Request2, and Acknowledge-

30 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Changing the address of a node after reception of CommandedAddress or after

• V2xFac\_SenderReceiverInterface\_V2xApplRxIndicationIvim

These can be removed safely. AR for R24-11 created: AR-122239

be reworked and I created an AR for R24-11 AR-122237.

ment PGs. It does not provide support for the Transfer PG.

**SWS)**

J1939-81, especially:

**SWS)**

an address loss.

• V2xFac\_Port\_V2xFac\_V2xApplRxIndication\_IVIM

<span id="page-30-0"></span>**4.5 Specification of a Diagnostic Communication Manager for**

• The J1939 Diagnostic Communication Manager implements only the subset of

• NACK is not provided for received DMx messages that are not supported or not

• The DM13 does not support "Suspend Signal" and "Suspend Duration".

configured. This restriction mainly affects handling of DM07 and DM13.

<span id="page-30-1"></span>**4.6 Specification of a Transport Layer for SAE J1939 (UID 425**

• The AUTOSAR architecture contains several communication system specific transport layers (J1939Tp, CanTp, FrTp, etc.). All of these modules need to have identical APIs, with the exception of API functions for which the PduR has sepa-

• The J1939Tp module does not implement the TriggerTransmit API, because it is

• One instance of UdpNm is associated with only one NM-Cluster in one network.

• One instance of UdpNm is associated with only one network within the same

Figure [4.1](#page-31-2) presents an AUTOSAR NM stack within an example ECU belonging to two

31 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

<span id="page-30-2"></span>**4.7 Specification of UDP Network Management (UID 414 SWS)**

One NM-Cluster can have only one instance of UdpNm in one node.

**SAE J1939 (UID 610 SWS)**

**SWS)**

ECU.

UDP NM-clusters.

rate configuration abilities.

"Diagnostic Messages" defined in Table 7.1.

only needed for time triggered bus architectures.

• UdpNm is only applicable for TCP/IP based systems.

<span id="page-31-2"></span>**Figure 4.1: AUTOSAR NM stack within an example ECU belonging to two UDP NM-**

• There're limitations for the Watchdog Manager module (WdgM). For details, see

• Uptraces: AUTOSAR Foundation documents related to Health Monitoring (which are to be applicable to both AP PHM and CP WdgM) are not referred yet. Planned to make full updates (incl. uptraces to inappropriate documents such as CP SRS

• Behavior of MainFunciton-based Supervision Algorithms (Alive, Timeout part of Deadline) right after Mode Switch (incl. right after calling WdgM\_Init) and resulting updates of the states (Local Supervision Status and Global Supervision

• Statemachine of Global Supervision Status: Transition numbers in parenthesis such as "(5)" have been broken since R21-11 by some trouble during updating the BSW UML model. Not fixed at R23-11, as the model wasn't updated and the

• The FlexRay Transceiver must provide functionality and an interface, mapped to the operation mode model assumed for the AUTOSAR FlexRay Transceiver

[SWS\_FrTrcv\_00231] dThe FlexRay Transceiver Driver shall use the APIs of un-

32 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

<span id="page-31-1"></span>**4.9 Specification of FlexRay Transceiver Driver (UID 74 SWS)**

Driver. See 7.1 AUTOSAR FlexRay Transceiver Operation Modes.

derlying DIO drivers synchronously.c(SRS\_Fr\_05138)

<span id="page-31-0"></span>**4.8 Specification of Watchdog Manager (UID 80 SWS)**

chap. 4 of CP SWS WdgM.

Status) requires further clarification.

figure is automatically generated one.

MemHwAb).

**clusters**

[SWS\_FrTrcv\_00433] dThe FlexRay Transceiver Driver should use the APIs of underlying SPI drivers synchronously if possible and asynchronously where re-

[SWS\_FrTrcv\_00441] dThe FlexRay transceiver requires a LEVEL 2, Enhanced

[SWS\_FrTrcv\_00238] dThe FlexRay Transceiver Driver shall handle the

The communication between the C and the transceiver is performed via ports or SPI or both. If ports are used, applying values in a predefined sequence and with a given timing to the ports are used to communicate and change the hardware operation modes. These sequences and timings must be handled within

• There're limitations for the LIN Interface module (LinIf incl. LinTp submodule).

**–** LIN stack control path (by LinIf, LinSM and ComM): Needs rework for due to

**–** SRF header transmission at LIN master: Currently no retry mechanisms,

• As SWS\_Lin\_00021 is contradicting with ISO/TR 17987-5:2016, clause 4.5.6.2 ld\_send\_message, therefore LIN stack behavior (incl. LinIf) is also not compliant

• As SWS\_Lin\_00021 is contradicting with ISO/TR 17987-5:2016, clause 4.5.6.2 ld\_send\_message, therefore LIN stack behavior (incl. LinIf) is also not compliant

• [SWS\_Pwm\_00001] The Pwm SWS does not cover PWM emulation on general

• Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by

33 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

transceiverspecific timing requirements internally.c(SRS\_Fr\_05152)

(Synchronous/Asynchronous) SPI Handler/Driverc()

<span id="page-32-0"></span>**4.10 Specification of LIN Interface (UID 73 SWS)**

inconsistent requirements between relevant modules.

with ISO, in contrast to SRS\_Lin\_01577 and SRS\_Lin\_01578.

with ISO, in contrast to SRS\_Lin\_01577 and SRS\_Lin\_01578.

<span id="page-32-2"></span>**4.12 Specification of PWM Driver (UID 37 SWS)**

For details, see chap. 4 of CP SWS LinIf.

after no response from LIN slaves.

<span id="page-32-1"></span>**4.11 Requirements on LIN (UID 42 SRS)**

purpose I/O. (SRS\_Pwm\_12386)

other MCAL modules.

• For LIN Slave (introduced at R4.4.0)

quired.c()

the FlexRay Transceiver

<span id="page-33-0"></span>**4.13 Specification of I-PDU Multiplexer (UID 182 SWS)**

<span id="page-33-1"></span>**4.14 Specification of CAN Driver (UID 11 SWS)**

• The Can module does not support CAN remote frames.

remote transmission requests. (SRS\_Can\_01147)

remote transmission requests. (SRS\_Can\_01147)

there are no schedule tables for LIN slave node.

**–** audio and video streaming: AAF, RVF, 61883\_IIDC

<span id="page-33-2"></span>**4.15 Specification of LIN State Manager (UID 255 SWS)**

the concerned CAN controllers separately.

the Can module.

on more than one cluster.

**1093 SWS)**

specified by IEEE1722:

• For transmission of multiplexed I-PDUs, minimum delay time observation cannot

• For transmission of container PDUs with static layout, minimum delay time cannot be ensured if two or more contained PDUs have each MDT configuration.

• A CAN controller always corresponds to one physical channel. It is allowed to connect physical channels on bus side. Regardless the CanIf module will treat

• A few CAN hardware units support the possibility to combine several CAN controllers by using the CAN RAM, to extend the number of message objects for one CAN controller. These combined CAN controller are handled as one controller by

• [SWS\_Can\_00237] The Can module shall not transmit messages triggered by

• [SWS\_Can\_00236] The Can module shall initialize the CAN HW to ignore any

• There is at most one instance of the LinSM in each ECU. If the underlying LIN Driver [5] supports multiple networks, the LinSM may be LIN master or LIN slave

• All references to (switching of) schedule tables do only apply to LIN master node;

<span id="page-33-3"></span>**4.16 Specification of IEEE1722 Transport Protocol Module (UID**

• The IEEE1722Tp module support a subset of the AVTP stream data subtypes

**–** distribution of a generated clock rate provided by a media clock: CRF

34 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

be taken into account. For more details, see [3] and Chapter 7.2.4.1.

**–** transport of encapsulated bus frames (ACF\_CAN, ACF\_CAN\_BRIEF and ACF\_-LIN) via an ACF-stream, where the time-synchronous TSCF or the non-time-synchronous NTSCF AVTP stream data subtype is used in the

• The IEEE1722Tp module is responsible to forward 1722Tp streams from the lower layers to stream data consumers, and from stream data producer to the lower layers. The time synchronous handling of the transported data with respect to the given AVTP presentation time is in responsibility of the according stream data consumer. Thus, the IEEE1722Tp module cannot ensure time synchronous handling with the accuracy of the AVTP presentation time in units of nanoseconds. An ACF-stream with ACF-header set to TSCF (time-synchronous control format)carries an AVTP presentation time. The AVTP presentation time is given in units of nanoseconds. The IEEE1722Tp module can only perform a forwarding of bus frames with a resolution accuracy of the main function period (e.g. 5 ms). Please note, synchronicity of forwarded bus frames across multiple bus cluster highly depends on the surrounding infrastructur and software implementation, e.g. internal data processing, accuracy of the synchronized global time,

<span id="page-34-0"></span>**4.17 Specification of Linklayer Sdu Routing Module (UID 1094**

**–** have mechanisms for signal extraction or conversion,

**–** make any L-SDU payload dependent routing decisions,

**–** Gateway functionality is excluded from the L-SDU router

**–** The L-SDU router interacts only with IEEE1722Tp and the EthIf

35 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

**–** have mechanisms for data integrity checking (like checksums),

In R23-11 the L-SDU Router is considered to act a pass-trough module between

ACF-header.

busload.

**SWS)**

• The L-SDU Router module does not:

**–** change or modify the L-SDU,

Limitations on supported functionality

the IEEE1722Tp and the EthIf

• 4.1.1 of UID 1094 SWS

<span id="page-35-0"></span>**5 Release History**

The following deliverables had major changes.

Explanation of Application Interface of AD/ADAS vehicle

Explanation of Application Interfaces of Occupant and

Explanation of Application Interfaces of the Body and

Explanation of Application Interfaces of the Powertrain

Explanation of Software Cluster Design And Integration

Explanatory Document for usage of AUTOSAR

Explanation of Application Interfaces of the HMI, Multimedia

Pedestrian Safety Systems Domain

motion control

Comfort Domain

Engine Domain

and Telematics Domain

Guideline for Classic Platform

RunTimeInterface

Name Specification history entry Application Design Patterns Catalogue • Editorial changes Application Interfaces User Guide • No content changes

Complex Driver design and integration guideline • No content changes

Explanation of Application Interfaces of the Chassis Domain • No content changes

Explanation of Firmware Over-The-Air • No content changes

General Requirements on SPAL • Editorial changes

General Specification of Transformers • Editorial changes

Basic Software Module Description Template • Added BswInterruptEvent class

Diagnostic Extract Template • Improved diagnostic authentication

Explanation of Error Handling on Application Level • Replaced symbols RESTART and

General Requirements on Basic Software Modules • Removed (ARTI related) requirement

General Specification of Basic Software Modules • Update permissions for GetApplicationID

Guide to BSW Distribution • Cleanup of outdated parameter references Guide to Mode Management • Service Discovery Control for Application Software

5

36 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Editorial changes

supersedes R22-11

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• NO\_RESTART by

• No content changes

• OS\_OSAPPLICATION\_RESTART and • OS\_OSAPPLICATION\_NO\_RESTART.

• Updated ARTI macro example code

• Add chapter "Debugging, Tracing, and Profiling Support of

• Minor corrections / clarifications / editorial changes

• Provide Interface to Ecu Mode Handling via BswM

• Updated ARXML examples • Minor corrections and updates

([SRS\_BSW\_00495])

BasicSoftwareComponents"

• minor corrections / clarifications / editorial changes

Classic Platform Release Overview • Release Life Cycle Status: R23-11 is in Evolution, R23-11

Description of the AUTOSAR standard errors • Updated the names of the referred CP SWS documents.

<span id="page-35-1"></span>**5.1 Release R23-11**

4

Layered Software Architecture • Added information about charging management (ChrgM)

Methodology for Classic Platform • Be specific when using the term cluster (e.g. BSW cluster)

Modeling Guidelines of Basic Software EA UML Model • introduced stereotype «symbol» for symbol definitions

Overview of Functional Safety Measures in AUTOSAR • Fixed AUTOSAR specification references

Requirements on BSW Modules for SAE J1939 • Changed document name to include "CP"

Requirements on Bus Mirroring • Changed document name to include "CP"

and firewall • Editorial changes

• Added Firewal

return values

• No content changes

• No content changes

Parts 1, 4 and 6 (DRAFT)

from the document

• Added HWTestManager

• Clarify activity Create ECU System Description

• described modeling of bsw.sequenceOffset

• Changes in image and tables layout

• Support for dynamic address allocation

• Introduction of Deterministic Communication with TSN:

• Replaced references to BS BRF with RS BRF

• support for API functions with multiple Service IDs • described modeling of links from API functions to possible

Name Specification history entry Integration of Franca IDL Software Component Descriptions • Editorial changes

List of Basic Software Modules • Added ChrgM

Macro Encapsulation of Interpolation Calls • No content changes

Modeling Show Cases Report • No content changes NV Data Handling Guideline • No content changes

Requirements on ADC Driver • No content changes

Requirements on CAN • No content changes Requirements on Charging Manager • Initial release Requirements on Chinese Vehicle-2-X Communication • No content changes Requirements on Communication • Editorial changes Requirements on Core Test • No content changes Requirements on Crypto Stack • No content changes

Requirements on Diagnostic Extract Template • No content changes Requirements on DIO Driver • Editorial changes Requirements on ECU Configuration • No content changes Requirements on ECU Resource Template • No content changes Requirements on EEPROM Driver • Editorial changes

Requirements on Firmware Over-The-Air • No content changes Requirements on Flash Driver • Editorial changes

Requirements on Ethernet Support in AUTOSAR • Introduction of Secure SOME/IP-ACL

Requirements on Flash Test • References to "AUTOSAR SWS RAMTest.pdf" removed

5

37 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Requirements on Basic Software Module Description

Requirements on Debugging, Tracing and Profiling support

of AUTOSAR Components

Template

4

Requirements on Gateway • Added support for Linklayer Sdu Routing Module

Requirements on Mode Management • Added chapter Service Discovery Control for SWCs

Requirements on Software Cluster Connection module • Requirements of R20-11 functionality are set to valid

Requirements on System Template • Added IEEE1722Tp Stream support requirement

5

38 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Requirements on Transformer • Editorial Changes - No content changes

• Editorial Changes

• Editorial changes

• No content changes

• Editorial Changes

• Set Requirements related to RTE\_Implementation\_Plug-ins and ClassicPlatformFlexibility to valid

items"

• Added chapter "Change history of AUTOSAR traceable

• Added Ethernet Switch Filtering and Policing requirement • For details please refer to the ChangeDocumentation

Name Specification history entry Requirements on FlexRay • No content changes Requirements on Function Inhibition Manager • No content changes

Requirements on GPT Driver • No content changes

Requirements on I/O Hardware Abstraction • No content changes Requirements on ICU Driver • No content changes Requirements on I-PDU Multiplexer • No content changes Requirements on Libraries • No content changes Requirements on LIN • No content changes Requirements on MCU Driver • No content changes Requirements on Memory Hardware Abstraction Layer • Editorial changes Requirements on Memory Services • Editorial changes

Requirements on Module XCP • No content changes Requirements on OCU Driver • Editorial changes Requirements on Operating System • No content changes Requirements on Port Driver • Editorial Changes Requirements on PWM Driver • No content changes Requirements on RAM Test • No content changes Requirements on Runtime Environment • Removed PartitionRestart

Requirements on Secure Onboard Communication • No content changes

Requirements on Software Component Template • No content changes. Requirements on SPI Handler/Driver • No content changes Requirements on SW-C and System Modeling • No content changes

Requirements on Time Service • Editorial changes

Requirements on TTCAN • Editorial changes Requirements on Vehicle-2-X Communication • No content changes Requirements on Watchdog Driver • No content changes Safety Use Case Example • No content changes

Requirements on Hardware Test Manager on start up and

shutdown

• minor corrections / clarifications / editorial changes

• Fixed non-diagnostic channels and return values of Dem\_J1939DcmGetNumberOfFilteredDTC

• Added missing service ports and interfaces for DM13 • Added information about automatic handle IDs to

• Converted to LATEX and changed document name to

• Fixed reference to J1939Rm\_CheckReceivedComIPdu, fixed name of J1939RmRequest2QueueSize, fixed

• J1939Rm\_AckCode and J1939Rm\_ExtIdType changed to

• Added references to ComMChannels to configuration • Added information about automatic handle IDs to

• Removed direct references to tables from SWS items • Added information about automatic handle IDs to

• Added information about automatic handle IDs to

deprecate CanXL\_GetCurrentTime()

• No content changes

• Editorial changes

configuration

include "CP"

configuration

configuration

• Added imported types • Editorial changes

Application Software

• Editorial Changes

• Bugfixes

configuration

• Added new action to set firewall state

• Mirror\_NetworkType changed to uint8

uint8

• Update optional interfaces • Update imported datatypes

description of destAddress of J1939Rm\_CancelRequestTimeout

4

Specification for CAN XL Driver • Introduce CanXL\_GetCurrentTimeTuple() as draft and

Specification of a Request Manager for SAE J1939 • Fixed include file for configurable callouts

Specification of a Transport Layer for SAE J1939 • Changed document name to include "CP"

Specification of AUTOSAR Run-Time Interface • Extended stopwatch to allow nesting

Specification of Basic Software Multicore Library • Added note for MemoryAllocation

Specification of Bit Handling Routines • Fixed CheckDocumentSource errors.

Specification of Bus Mirroring • Changed document name to include "CP"

Specification of Basic Software Mode Manager • Added BswM support for Service Discovery Control for

5

39 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of ADC Driver • No content changes

Specification of Bulk NvData Manager • No content changes

Name Specification history entry

Specification and Integration of Hardware Test Management

Specification of a Diagnostic Communication Manager for

at start up and shutdown

SAE J1939

Software Component Template • Improve data type configuration

• Changed document name to include "CP" • Added information about automatic handle IDs to

• Improvements and harmonization

• Clarification of "Available via: Configurable"

• Introduced validation findings of concept

• Added TimeTupleType, TimeStampType,

• Changed the size of PNCHandleType

• Add support for KeyWrap / KeyUnwrap

• Removed CRYPTO\_E\_QUEUE\_FULL from

TimeStampQualType

SWS\_CryIf\_91003 • Minor changes

"ReworkOfPNCrelatedComMandNM handling (part2)"

• Minor corrections / clarifications / editorial changes

• Added SWS IDs for "mandatory interfaces" & "optional

• Removed dependency of the addressing format for shared

4

configuration • Converted to LATEX

• Editorial changes

interfaces • Editorial changes

and errors

PDUs/SDUs

Specification of CAN Driver • Support for selective WakeUp via CAN-Controller

Specification of CAN Interface • Support for selective WakeUp via CAN-Controller

Specification of CAN State Manager • Support for selective WakeUp via CAN-Controller

Specification of CAN Transport Layer • Added Extended Production Errors to indicate timeouts

Specification of Communication • Minor corrections / clarifications / editorial changes

Specification of CRC Routines • Removed hardware supported CRC calculation

Specification of Crypto Interface • Changed pubValueLengthPtr into publicValueLengthPtr

• 5

40 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Name Specification history entry

Specification of CAN Network Management • Editorial changes

Specification of CAN Transceiver Driver • Editorial changes

Specification of CAN XL Transceiver Driver • Editorial changes Specification of Cellular Vehicle-2-X Driver • No content changes Specification of Charging Manager • Initial release Specification of Chinese Vehicle-2-X Management • No content changes Specification of Chinese Vehicle-2-X Message • Editorial Cleanup Specification of Chinese Vehicle-2-X Network • No content changes Specification of Chinese Vehicle-2-X Security • No content changes Specification of COM Based Transformer • No content changes

Specification of Communication Manager • Document structure rework

Specification of Communication Stack Types • Added ListElemStructType

Specification of Core Test • No content changes

Specification of Crypto Driver • Editorial Changes

• Remove inconsistency in parameter types and const type

• Added details on Tx and Rx path and queue management

• Reworked the structure of elements in SecurityEvents to

• minor corrections / clarifications / editorial changes; For

Frame / Dem\_CallbackEventSync StorageProcessed

• Introduce IUMPR Denominator for evaporative system

• Added configuration for Complex Drivers, which interact

• Changes in specification items and constraints: for details

• Assigned new ID [SWS\_Eep\_00247] to a duplicate ID

• Added Pdu Meta-Data used for IEEE1722Tp

please see the change history

• Minor content changes, clarifications

under EEP\_E\_ERASE\_FAILED

• Extend HwPin attributes

• Introduce DemResetPendingBitOnOverflow

• Remove key location check in Csm\_KeyCopy()

• Improved description of safety requirements and

• Added Authentication TransmitCertificate • Introduced Secure Variant Coding

enable usage in multiple platforms

• refer to the ChangeDocumentation

4

modifier

• Editorial changes

management

details please

purge flow monitor • Adapt range for EDR 0xFE

• Minor corrections • Editorial changes

module

with the L-Sdu • Router module

Specification of Diagnostic Event Manager • Remove draft API Dem\_SetEventFailedWithSyncFreeze

Specification of ECU Configuration • Added EcucPartitionId and EcucPartitionCoreRef to Ecuc

5

41 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Diagnostic Log and Trace • Added Message Tags specifications

Specification of Diagnostic over IP • incorporated DoIP Multiplexed Testers

Specification of ECU Resource Template • Editorial: wrap tables in specification items

Specification of ECU State Manager • Correct broken references

Specification of EEPROM Abstraction • Editorial Changes Specification of EEPROM Driver • Editorial Changes

Specification of DIO Driver • Editorial changes

• EcuC model refactoring

• API renaming and clarification

Name Specification history entry Specification of Crypto Service Manager • Add AES Key Wrap support

Specification of Default Error Tracer • Editorial Changes Specification of Diagnostic Communication Manager • Fixed StartOfReception

Specification of Data Distribution Service for Classic

Platform

interaction with a TcpIp module for the EthSm Network

• Removed unnecessary requirements:

[SWS\_EthSM\_00010],[SWS\_EthSM\_00013]

• Interaction with the Firewall module added

• Removed uptrace from [SWS\_Fls\_NA\_00366] to SRS\_BSW\_00371 and SRS\_BSW\_00361

Fee\_InvalidateBlock and Fee\_EraseImmediateBlock

[SWS\_EthSM\_00008],

• withAuto=TRUE for EthTrcvIdx

incorporated

• Editorial changes

resolution.

and errors

• Minor corrections

• Naming harmonized

parameters.

• Specification IDs for production errors

• withAuto tag set to true for Index and ID configuration

• Editorial update of main function definition table

4

Specification of Ethernet Driver • Adaptation to the Deterministic Communication with TSN

Specification of Ethernet State Manager • Add new Paramter EthSMTcpIpUsed to enable/disable

Specification of Ethernet Switch Driver • Concept 710 (Deterministic communication with TSN)

Specification of Extended Fixed Point Routines • A statement has been added to define the T1rec

Specification of Fixed Point Interpolation Routines • Fixed CheckDocumentSource errors.

Specification of Flash EEPROM Emulation • Fixed incorrect description of return value in

Specification of FlexRay Driver • Removed all HandleId configuration parameters

Specification of FlexRay Network Management • Removed all HandleId configuration parameters

Specification of FlexRay ISO Transport Layer • Added Extended Production Errors to indicate timeouts

5

42 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

• Editorial changes

• Firewall support • Communication • Editorial changes

Name Specification history entry

Specification of Ethernet Transceiver Driver • Missing run time error added

Specification of Firewall for Classic Platform • Initial release

Specification of Fixed Point Math Routines • No content changes. Specification of Flash Driver • Editorial changes

Specification of Flash Test • Editorial changes Specification of FlexRay AUTOSAR Transport Layer • No content changes

Specification of FlexRay Interface • No content changes

Specification of FlexRay State Manager • Editorial changes

Specification of FlexRay Transceiver Driver • editorial cleanup.

Specification of Floating Point Interpolation Routines • No content changes. Specification of Floating Point Math Routines • Updated SWS\_Mfl\_00305.

Specification of Ethernet Interface • New chapters for:

• Added chapter "Change history of AUTOSAR traceable

• New Security Event no Qualified Event Buffer available • New Type Definition IdsM ExternalSecurityEventIdType

• Misleading note regarding Lin\_CheckWakeup removed

• Added a note after [SWS\_LinIf\_00503] for clarification on

• Clarification of "Available via: Configurable" in API tables

• Editorial changes (incl. correcting typos in spec. items)

• Removed Chapter 7.1.8.1 Wakeup repetitions for slave

• Added new parameter [ECUC\_LinSM\_00212] in Chapter

• Removed Obsolete status of SWS\_MemIf\_00065

implementation of LinIf\_CheckWakeup API

• Editorial Changes in Chapter 8.5.1 & 8.5.2

• Corrected Figure in Chapter 9.1

10.3.2

• Editorial changes

• Changed document name to include "CP"

4

items"

• No content changes

configuration

• Minor bugfixes • Editorial changes.

• Editorial Changes

timeouts and relevant errors

(Header File Cleanup) • Refined configuration structure

• Set Requirements related to RTE\_Implementation\_Plug-ins and ClassicPlatformFlexibility to valid

Name Specification history entry Specification of Function Inhibition Manager • Removed PartitionRestart

Specification of GPT Driver • No content changes

Specification of I/O Hardware Abstraction • No content changes Specification of ICU Driver • No content changes Specification of IEEE1722 Transport Protocol Module • Initial release

Specification of Intrusion Detection System Manager • Introduction of Qualified Event Buffer

Specification of Key Manager • Supported certificate encodings in KeyM

Specification of I-PDU Multiplexer • Added information about automatic handle IDs to

Specification of Large Data COM • Removed all HandleId configuration parameters Specification of LIN Driver • LIN\_E\_TIMEOUT removed as Production Error

Specification of LIN Interface • Added Extended Production Errors regarding LinTp

Specification of LIN State Manager • Updated Chapter 7.1.8 & 8.3.2

Specification of MACsec Key Agreement • MKA Security Events incorporated

Specification of Memory Abstraction Interface • Updated SWS\_MemIf\_00047

Specification of Memory Access • Fixed inconsistencies

Specification of MCU Driver • Cleaned up unresolved references in traceability

5

43 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of LIN Transceiver Driver • Editorial changes Specification of Linklayer Sdu Routing Module • Initial release

Specification of Hardware Test Manager on start up and

shutdown

4

• Improve document readability

configuration

• Editorial changes

• Memory mapping update

been improved • Editorial changes

SRS\_BSW\_00371

• Added ACL support.

• Description of E2E state machine results updated

• Added configuration of dynamic addressing • Added information about automatic handle IDs to

• NvM\_Externals.h provided conditionally

• Added new API isOsStarted, configuration change in OS-Application/EcuPartition/Core assignment

• Minor correction / clarification / editorial changes

• Removed uptrace from [SWS\_Port\_NA\_00227] to

• Support for termination and restart of partitions removed

• VFB tracing of mode switch request completion • Minor corrections / clarifications/ editorial changes

• Minor corrections / clarifications / editorial changes

SoAdSocketIpAddrAssignmentChgNotifUpperLayerRef.

• Minor bugfixes and editorial changes

• Improved TCP stream handling. • Improved nPdu transmit requirements

• Removed module prefix from security events.

[SWS\_SoAd\_00734] and [SWS\_SoAd\_00747]. • Resolved contradiction in [SWS\_SoAd\_00683].

Specification of Memory Mapping • Clarify usage of GLOBAL and LOCAL coreScope

Specification of Module XCP • Removed all HandleId configuration parameters Specification of Network Management for SAE J1939 • Changed document name to include "CP"

Specification of PDU Router • Sequence diagram chapters for TP Gatewaying have

Specification of Module E2E Transformer • Rework flowcharts, sequence charts and explaining text

Name Specification history entry Specification of Memory Driver • Fixed inconsistencies

Specification of Network Management Interface • NM harmonization

Specification of OCU Driver • Editorial changes

Specification of Platform Types for Classic Platform • No content changes. Specification of Port Driver • Editorial changes

Specification of PWM Driver • No content changes Specification of RAM Test • Editorial changes

Specification of RTE Software • Extended support for Software Clusters

Specification of Secure Onboard Communication • Updated naming of Security Events for IdsM

5

44 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Service Discovery • Added Secure SOME/IP-ACL

Specification of Socket Adaptor • Added

Specification of NVRAM Manager • NvM\_SetBlockLockStatus removed

Specification of Operating System • Renaming of restart symbols

• Requirements of R20-11 functionality are set to valid • Corrections and editorial changes of existing feature

• Removed chapter "Header file structure"

• Corrections of Length type in P44m

newly introduced Type parameter

• Wildcards descriptions improvement

and TLS updates for Charging Interface

• Clarification of / refinement of Timesync message transmission and debouncing behavior

• Clarification of / refinement of Timesync message transmission and debouncing behavior

• mprove identification and constraints of root in

• Incorporation of validation findings for "Secured Time

• Incorporation of validation findings for "Secured Time

• Added information about use of maximum number of array

• Clarification on byte order for SOME/IP header fields, additional fields in the payload and parameters in the

• Time Validation enhanced: Fallback Virtual Local Time, rate validation and time progression monitoring added • Validation findings for "Secured Time Synchronization"

• Type of Time Base no longer depends on the ID but on the

• Introduction of IND, TCP window scale option, TCP SACK

4

Specification of Software Cluster Connection module • Support SW Cluster individual configuration ID check in

Specification of SPI Handler/Driver • SWS\_Spi\_00389 moved to mandatory interfaces

Specification of Standard Types • Added Safety Transformer Error Codes in

Specification of Synchronized Time-Base Manager • Support for a Disciplined HW Clock added

Specification of TCP/IP Stack • Minor corrections and clarifications

Specification of Time Service • Editorial changes

Specification of SW-C End-to-End Communication

Protection Library

NVM proxy

elements

payload

• Editorial changes

incorporated

• Editorial changes

Synchronization"

Synchronization"

repetitiveEOC

hierarchicalEOC

• Introduce Intra-LET paradigms • Remove EOC.ignoreOrderAllowed

Specification of Time Synchronization over CAN • Clarification of / refinement of sequence counter validation

Specification of Time Synchronization over Ethernet • Integrated Support of PTP physical clock adjustment Specification of Time Synchronization over FlexRay • Clarification of / refinement of sequence counter validation

Specification of Timing Extensions for Classic Platform • Change primitive type of maxSlots/maxCycles in

5

45 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

[SWS\_Std\_00028] • Editorial Changes

Name Specification history entry

Specification of SOME/IP Transformer • Restrict SOME/IP session handling

• Add Definition of datatype Can\_TTTURType

• Fix Can\_TTReceive Service ID

• Clarification of upper layer interface of

• Renamed V2Btp\_GetVersionInfo to V2xBtp\_GetVersionInfo

• Removal of Verification on Demand

• Various corrections in service API and V2XFac API

• WEthCtrlId no anymore manually configured

• Specified behavior of PduR\_SomeIpTpTransmit in case of

• Added support for modeling of IEEE1722Tp streams and

no anymore manually configured

• Added support for Firewall configuration

Ethernet Switch Filtering and Policing

• Added support for ACL checks

• No content changes

requirement.

• Editorial changes

Communication • Editorial changes

mapping

E\_NOT\_OK

<User>\_RxIndication()

4

Specification of TTCAN Interface • Extended Production Errors integrate table into

Specification of Vehicle-2-X Basic Transport • Removal of Tx confirmation and transaction ID

Specification of Vehicle-2-X Data Manager • List non-applicable requirements from SRS V2x

Specification of Vehicle-2-X Facilities • Removal of Tx confirmation and transaction ID

Specification of Vehicle-2-X Geo Networking • Removal of Tx confirmation and transaction ID Specification of Vehicle-2-X Management • Removal of Tx confirmation and transaction ID

Specification of Wireless Ethernet Driver • Removal of Tx confirmation and transaction ID

SW-C and System Modeling Guide • Changed semantics of valid short name System Template • Added support for DDS configuration

Virtual Functional Bus • Fixed specification items with colliding ID-s

**Table 5.1: Overview of specification release histories**

46 of 46 Document ID 0: AUTOSAR\_CP\_TR\_ReleaseOverview

Specification of Wireless Ethernet Transceiver Driver • WEthTrcvId, WEthTrcvRadioId and WEthTrcvAntennaId

Name Specification history entry Specification of TTCAN Driver • Editorial changes

Specification of UDP Network Management • NM harmonization

Specification of Watchdog Driver • No content changes Specification of Watchdog Interface • No content changes Specification of Watchdog Manager • Editorial changes

Specification on SOME/IP Transport Protocol • Several minor bugfixes

Supplementary material of general blueprints for AUTOSAR • No content changes

Utilization of Crypto Services • Editorial changes

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including

Automatic Generation