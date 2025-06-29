• Release Life Cycle Status: R24-11 is in Evolution, R24-11 supersedes R23-11

**Document Title** Foundation Release Overview

**Document Change History**

1 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 781

2024-11-27 R24-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-4-0) 5

[1.1 Scope of This Document](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Terminology and Licenses](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Terminology Statement](#page-4-3) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.2 Usage of W3C XML Schema](#page-4-4) . . . . . . . . . . . . . . . . . . . 5 [1.3 AUTOSAR Standards](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Introduction](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.2 Definition](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.3 Overview of AUTOSAR's Standards](#page-6-0) . . . . . . . . . . . . . . . 7 [1.3.3.1 Adaptive Platform](#page-6-1) . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3.2 Classic Platform](#page-6-2) . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3.3 Foundation](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.4 Dependencies Between Standards](#page-6-4) . . . . . . . . . . . . . . . . 7 [1.4 Release Numbering and Life Cycle](#page-7-0) . . . . . . . . . . . . . . . . . . . . . 8 [1.4.1 Release Life Cycle of a Major Release](#page-7-1) . . . . . . . . . . . . . 8 [1.4.2 Life Cycle States of Specification Items and Requirements](#page-8-0) . . 9 [1.4.3 Platform Release Number](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [1.4.4 Internal Release Number](#page-8-2) . . . . . . . . . . . . . . . . . . . . . 9

[1.4.5 Overview of AUTOSAR Releases and Corresponding](#page-9-0)

[1.5 Content of Chapters](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[2.1 Concepts](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1 Introduced Concepts](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1.1 Automotive API](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1.2 Safe API for Hardware Accelerators](#page-11-4) . . . . . . . . . . 12 [2.1.1.3 I2CDriver](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.1.1.4 Adaptive Platform Machine Configuration](#page-12-0) . . . . . . . 13 [2.1.1.5 DDS Protocols](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.6 Vehicle Data Protocol](#page-13-0) . . . . . . . . . . . . . . . . . . 14 [2.1.1.7 Feature Graph](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.2 Impact of Concepts](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.3 Validated Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.2 Specifications](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.2.1 New Specifications](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.2.2 Migrated Specifications](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.3 Obsolete Specifications](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.4 Removed Specifications](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . 16 [2.2.5 Reworked Specifications](#page-15-3) . . . . . . . . . . . . . . . . . . . . . 16 [2.2.6 Moved Specification Parts](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17 [2.2.7 Renamed Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17 [2.3 Release Documentation](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[2 Summary of Changes in Release R24-11](#page-11-0) 12

3 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

[AUTOSAR Schema Versions](#page-9-0) . . . . . . . . . . . . . . . . . . . 10

**Contents**

[3 Specification Overview](#page-17-0) 18

[4 Remarks to Known Technical Deficiencies](#page-20-0) 21

[5 Release History](#page-21-0) 22

4 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

[4.1 Specification of Secure Onboard Communication Protocol](#page-20-1) . . . . . . . . 21 [4.2 Specification of Health Monitoring](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . 21

[5.1 Release R24-11](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

<span id="page-4-0"></span>**1 Introduction**

R24-11.

License

<span id="page-4-1"></span>**1.1 Scope of This Document**

<span id="page-4-2"></span>**1.2 Terminology and Licenses**

<span id="page-4-3"></span>**1.2.1 Terminology Statement**

<span id="page-4-4"></span>**1.2.2 Usage of W3C XML Schema**

(MIT, ERCIM, Keio, Beihang)."

This document provides an overview of the AUTOSAR standard Foundation Release

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR has started a discussion with all the working groups to replace these terms. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of ex-

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

5 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

6 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

At the time of release, AUTOSAR ensures that dependencies are fulfilled.

in this work will at all times remain with copyright holders.

Packaging its deliverables into different "standards"

• allows AUTOSAR to scale with market needs.

• eases the access to AUTOSAR solutions for users and

Disclaimers

OR OTHER RIGHTS.

WARE OR DOCUMENT.

<span id="page-5-1"></span>**1.3.1 Introduction**

technical solutions.

<span id="page-5-2"></span>**1.3.2 Definition**

following kinds:

• textual explanations

• textual specifications

• test specifications

• source code

Schemata)

<span id="page-5-0"></span>**1.3 AUTOSAR Standards**

<span id="page-6-0"></span>**1.3.3 Overview of AUTOSAR's Standards**

AUTOSAR delivers the following standards:

The Adaptive Platform is AUTOSAR's solution for high-performance computing ECUs to build safety-related systems for use cases such as highly automated and au-

The Classic Platform is AUTOSAR's solution for embedded systems with hard real-time

The purpose of the Foundation standard is to enforce interoperability between the

Foundation contains the generic artifacts that are common for AP and CP to ensure

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

7 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Standard Abbreviation

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-6-1"></span>**1.3.3.1 Adaptive Platform**

<span id="page-6-2"></span>**1.3.3.2 Classic Platform**

and safety constraints.

<span id="page-6-3"></span>**1.3.3.3 Foundation**

AUTOSAR platforms.

compatibility between

• Classic- and Adaptive Platform

<span id="page-6-4"></span>**1.3.4 Dependencies Between Standards**

• Non-AUTOSAR platforms to AUTOSAR platforms.

dation. The specific dependency is documented in chapter [1.4.5.](#page-9-0)

tonomous driving.

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR standards**

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

(LoKI)

**STOP**

<span id="page-7-0"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

and/or revisions (e.g., R4.0.2, R4.1.1)

Non-backward compatible extensions Backward compatible extensions Bug fixes

**release number**

dates of the list of known issues until end of life cycle.

Backward compatible extensions

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

8 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

<span id="page-7-1"></span>**1.4.1 Release Life Cycle of a Major Release**

**Classic Platform Adaptive Platform**

<span id="page-8-0"></span>**1.4.2 Life Cycle States of Specification Items and Requirements**

rounded by curly brackets. The states are:

the same as the specification item states.

<span id="page-8-1"></span>**1.4.3 Platform Release Number**

for the November 2020 release.

<span id="page-8-2"></span>**1.4.4 Internal Release Number**

pose is to identify a release as

incompatibly.

(e.g., usage in BSW modules in Classic Platform).

the following releases without further notice.

related entity.

bility guarantee.

The life cycle state of a specification item is found after the specification item ID sur-

**VALID** This indicates that the related entity is a valid part of the document. This is

**DRAFT** This indicates that the related entity is newly introduced but still experimental.

**OBSOLETE** This indicates that the related entity is subject to be removed in one of

The life cycle state of a requirement is found in the attribute "Status". The states are

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-9-0) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

9 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

the default and also applies if no dedicated life cycle status is annotated for the

This information is published but is subject to change without backward compati-

<span id="page-9-0"></span>**1.4.5 Overview of AUTOSAR Releases and Corresponding AUTOSAR Schema**

Until the Releases CP R4.4.0 and AP R19-03, AUTOSAR released the platforms separately where a Foundation release went along with each platform release. Since compatibility between the platforms is essential to be able to have AP and CP ECUs within one vehicle project, an XML schema needs to be available that works with the different releases. The following table gives an overview about the different schema

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

Starting with release R19-11, all platforms are released as one AUTOSAR release and

According to the release life cycle of AUTOSAR the release R24-11 is a minor release.

• Chapter [1](#page-4-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-11-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-17-0) contains the overview of specifications comprising the AUTOSAR Foundation Release R24-11. This chapter is structured according to the clus-

10 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

ters being in use in AUTOSAR Foundation Release R24-11.

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 AUTOSAR\_00051 R22-11 R4.8.0 AUTOSAR\_00052 R23-11 R4.9.0 **AUTOSAR\_00053 R24-11 R4.10.0**

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

<span id="page-9-1"></span>**1.5 Content of Chapters**

dardization approach.

Foundation.

This document is structured as follows:

**Versions**

• Chapter [4](#page-20-0) contains remarks about known technical deficiencies.

• Chapter [5](#page-21-0) contains the detailed revision history of all released specifications.

11 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

<span id="page-11-0"></span>**2 Summary of Changes in Release R24-11**

The following concepts in [2.1.1.1](#page-11-3) - [2.1.1.7](#page-13-1) have been introduced.

platforms.

<span id="page-11-1"></span>**2.1 Concepts**

<span id="page-11-2"></span>**2.1.1 Introduced Concepts**

<span id="page-11-3"></span>**2.1.1.1 Automotive API**

the most effective way.

<span id="page-11-5"></span>**2.1.1.3 I2CDriver**

described in the released Technical Report.

<span id="page-11-4"></span>**2.1.1.2 Safe API for Hardware Accelerators**

tency with all other documents related to the concept.

and is widely used in the automotive industry.

This chapter contains a summary of changes which have been implemented since the previous release R23-11. The purpose of the Foundation standard is to enforce interoperability between the AUTOSAR platforms and therefore contains common requirements and technical specifications (e.g. protocols) shared between the AUTOSAR

Concept introduces new functional cluster Automotive API Gateway. It offers interface that allows standardized data-centric communication with the vehicle using VISS protocol. Such functional cluster requires ARXML representation of the VSS data model

The generic API for Safe Hardware Accelerators utilization has been introduced in the AUTOSAR Adaptive Platform. It allows to utilize the hardware for heavy algorithms in

The new Requirements document for Safe Hardware Acceleration in AUTOSAR AP was provided in a 'Draft' status. Explanatory document was renamed to be in consis-

I2C (Inter-Integrated Circuit) is a 2-wire serial data bus. It was developed by Philips Semiconductors (now NXP Semiconductors). I2C is a simply structured bus system

12 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

<span id="page-12-0"></span>**2.1.1.4 Adaptive Platform Machine Configuration**

concept.

finalized.

in time.

AUTOSAR adaptive platform.

by the TPS Ecu Configuration.

<span id="page-12-1"></span>**2.1.1.5 DDS Protocols**

Communication

essary

communication protocols by means of:

conditions that apply for the AUTOSAR classic platform.

cies) and mechanisms (standard API calls)

benefits that are explained in TPS APMC.

The configuration of a machine on the AUTOSAR adaptive platform by means of an M2-based modeling exposes several significant drawbacks that are addressed by the

The stated objective of the concept is to provide an alternative modeling approach that overcomes existing drawbacks and restrictions and provides domain experts with a better and more flexible approach to describe the machine/target configuration on the

In comparison to an equivalent implementation of the configuration model for the AUTOSAR adaptive platform on the M2 level, the chosen approach provides various

The results of the concept will change the canonical way for machine configuration on the AUTOSAR adaptive platform, but not immediately after the concept has been

It is planned to keep the existing M2-based configuration model for some time to give all stakeholders time to switch to the new configuration approach at a convenient point

The big picture of the manifest configuration on the AUTOSAR adaptive platform looks very similar to the configuration model on the AUTOSAR classic platform, as described

The difference between the ApmC and EcuC is that the approach on the AUTOSAR adaptive platform is simpler because it is not constrained by some of the boundary

The goal of this concept part is to centralize and homogenize DDS Service-oriented

1. Identifying Service-oriented usages of DDS in Classic and Adaptive Platforms, such as Service Instance Discovery and Provided-Required Service Instance

2. Defining mappings of usages to DDS concepts (entities, types, topics, QoS poli-

3. Refactoring the DDS Network Binding or Adaptive Platform Communications Management Functional Cluster to rely upon and reference mappings where nec-

13 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

<span id="page-13-0"></span>**2.1.1.6 Vehicle Data Protocol**

in-vehicle data collection.

<span id="page-13-1"></span>**2.1.1.7 Feature Graph**

<span id="page-13-2"></span>**2.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

are not listed here.

Automotive API

Safe API for hardware accelerators

The concept introduces the Vehicle Data Protocol (VDP) as a new in-vehicle communication mechanism to efficiently and controllably collect data from distributed Electronic Control Units. VDP addresses the needs of highly volatile data collection use cases in production vehicles by decoupling sampling from transmission. This allows for flexible and resource-efficient data collection strategies, making it well-suited for dynamic

This concept introduces the feature graph, which addresses challenges in understanding, specifying, and maintaining the standard by introducing a structured and visual overview. The feature graph tackles the problem of complexity and hidden dependencies by organizing the standard as a browsable graph, which provides a marketoriented perspective, allowing users to navigate seamlessly from a high-level view to a detailed representation. Moreover, the feature graph illustrates cross-cutting features, and their relationships across different documents. The concept delivers a model in a

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• If specifications or models like the BSW UML model or the ECUC model are only indirectly affected because they just provide artifacts for other specifications, they

> Adaptive Platform, Foundation

Foundation

draft

draft

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Affected Standard Concept Lifecycle

Glossary Adaptive Platform,

5

14 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Technical Report on AUTOSAR Features AUTOSAR Feature Model Standardized M1 Models used for the Definition of

AUTOSAR

Glossary

machine-readable format and a technical report, which explains the features.

draft

draft

draft

4

**Table 2.1: Impact of concepts**

Classic Platform, Foundation

Adaptive Platform, Foundation

Adaptive Platform, Classic Platform, Foundation

Foundation draft

Foundation draft

Concept Name Specification Long Name Affected Standard Concept Lifecycle

Glossary

Glossary

AUTOSAR

AUTOSAR

**Protocol**

**Protocol**

Feature Graph **AUTOSAR Feature Model**

The following concepts have been validated:

• Secured Time Synchronization

• Tracing for Adaptive Platform

<span id="page-14-0"></span>**2.1.3 Validated Concepts**

<span id="page-14-1"></span>**2.2 Specifications**

<span id="page-14-2"></span>**2.2.1 New Specifications**

**Data Protocol**

I2CDriver

Configuration

DDS Protocols

Vehicle Data Protocol

Adaptive Platform Machine

AUTOSAR Feature Model

Technical Report on AUTOSAR Features

Predefined Names in

Standardized M1 Models used for the Definition of

**Specification of DDS Service Communication**

**Specification of DDS Service Discovery**

**Requirements on Vehicle**

**Vehicle Data Protocol Specification**

**Technical Report on AUTOSAR Features**

• Unified AUTOSAR Timing and Tracing Approach

The following new specifications have been introduced via concepts:

• Specification of DDS Service Communication Protocol (UID 1110, PRS)

15 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

• Specification of DDS Service Discovery Protocol (UID 1111, PRS)

• Technical Report on AUTOSAR Features (UID 1104, TR)

• AUTOSAR Feature Model (UID 1105, MOD)

• Requirements on Vehicle Data Protocol (UID 1118, RS)

In addition to the above listed new specifications, the following documents have been

With this release, the following specifications have been moved from FO to AP, CP:

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release and

This release removes support for Offset Time Bases because AUTOSAR does no longer see relevant use cases. All traceable items that only related to Offset Time Bases are removed. From traceable items that related to both Synchronized and Offset Time Bases, the part related to Offset Time Bases is removed. Any explanatory text that related to Offset Time Bases is removed. This change affects the following

• Standardized M1 Models used for the Definition of AUTOSAR (UID 636, MOD)

For effects on the other AUTOSAR platforms, refer to their release overview docu-

16 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

• Time Synchronization Protocol Specification (UID 897, PRS)

• Requirements on Time Synchronization (UID 906, RS)

• Technical Report on Security Events Specification (UID 1122, TR)

• Vehicle Data Protocol Specification (UID 1119, PRS)

added with this release:

• none

• none

ments.

<span id="page-15-0"></span>**2.2.2 Migrated Specifications**

<span id="page-15-1"></span>**2.2.3 Obsolete Specifications**

<span id="page-15-2"></span>**2.2.4 Removed Specifications**

hence are not released anymore:

<span id="page-15-3"></span>**2.2.5 Reworked Specifications**

documents of the AUTOSAR Foundation:

• Main Requirements (UID 54, RS)

<span id="page-16-0"></span>**2.2.6 Moved Specification Parts**

<span id="page-16-1"></span>**2.2.7 Renamed Specifications**

<span id="page-16-2"></span>**2.3 Release Documentation**

• none

• none

The following specification parts have been moved to other documents in this release:

17 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

The following specifications have been renamed in this release:

There are no major changes in the Release Documentation.

<span id="page-17-0"></span>**3 Specification Overview**

• ReleaseDocumentation

• Diagnostics

• HealthMonitoring

• SystemServices

AUTOSAR Foundation Specification

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Requirements on AUTOSAR Network

Explanation of Adaptive and Classic Platform Software Architectural

**CommunicationManagement** Explanation of Time Sensitive Network

• General

• Protocols

• Safety

• Security

**ReleaseDocumentation**

Hashes

features

Components

Management

**Diagnostics**

**General**

Decisions

• CommunicationManagement

• MethodologyAndTemplates

The published specifications are divided into the clusters:

The assignment of the specifications to these clusters is shown below.

Foundation Release Overview AUTOSAR\_FO\_TR\_ReleaseOverview

Requirements on E2E AUTOSAR\_FO\_RS\_E2E Requirements on IEEE1722 AUTOSAR\_FO\_RS\_IEEE1722 Requirements on Log and Trace AUTOSAR\_FO\_RS\_LogAndTrace Requirements on MACsec AUTOSAR\_FO\_RS\_MACsec

Requirements on Diagnostics AUTOSAR\_FO\_RS\_Diagnostics

Explanation of Diagram Source AUTOSAR\_FO\_EXP\_DiagramSource

Explanation of Safety Overview AUTOSAR\_FO\_EXP\_SafetyOverview Explanation of Security Overview AUTOSAR\_FO\_EXP\_Security

Hashes

Long Name File Name Life cycle changes

NetworkFeatures

Management

Decisions

Overview

AUTOSAR\_FO\_TR\_Specification

AUTOSAR\_FO\_EXP\_TimeSensitive

AUTOSAR\_FO\_RS\_Network

AUTOSAR\_FO\_EXP\_SWArchitectural

5

18 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

AUTOSAR\_FO\_RS\_DebugTraceProfile

initial release

4

AUTOSAR\_FO\_EXP\_SystemHealth

AUTOSAR\_FO\_MOD\_General

AUTOSAR\_FO\_MOD\_General

AUTOSAR\_FO\_MOD\_MiscSupport

AUTOSAR\_FO\_RS\_FeatureModel

AUTOSAR\_FO\_RS\_Methodology

AUTOSAR\_FO\_RS\_SecurityExtract

AUTOSAR\_FO\_RS\_Standardization

AUTOSAR\_FO\_TPS\_FeatureModel

AUTOSAR\_FO\_TPS\_XMLSchema

AUTOSAR\_FO\_TR\_AutosarModel

AutosarToolsSupplement

AUTOSAR\_FO\_TR\_InteroperabilityOf

5

19 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

ARXMLSerializationRules

AUTOSAR\_FO\_TR\_Features initial release

Long Name File Name Life cycle changes

Main Requirements AUTOSAR\_FO\_RS\_Main obsolete

Monitoring

Monitoring

Blueprints

Definitions

Template

Template

Specification

Template

Extract

Template

Template

Constraints

ProductionRules

ExchangeFormat

Requirements on Timing Extensions AUTOSAR\_FO\_RS\_TimingExtensions

Specification of Abstract Platform AUTOSAR\_FO\_TPS\_AbstractPlatform

Generic Structure Template AUTOSAR\_FO\_TPS\_GenericStructure

Log And Trace Extract Template AUTOSAR\_FO\_TPS\_LogAndTrace

Security Extract Template AUTOSAR\_FO\_TPS\_SecurityExtract

Standardization Template AUTOSAR\_FO\_TPS\_Standardization

ARXML Serialization Rules AUTOSAR\_FO\_TPS\_

ExchangeFormat

AUTOSAR Feature Model AUTOSAR\_FO\_MOD\_Features

Glossary AUTOSAR\_FO\_TR\_Glossary

Specification of Health Monitoring AUTOSAR\_FO\_ASWS\_Health

Technical Report on AUTOSAR

Explanation of System Health

**MethodologyAndTemplates**

Definition of AUTOSAR

Format Requirements

Collection of blueprints for AUTOSAR

Standardized M1 Models used for the

AUTOSAR Miscellaneous Support

AUTOSAR Feature Model Exchange

Requirements on Methodology for Classic and Adaptive Platform

Requirements on Security Extract

Requirements on Standardization

AUTOSAR Feature Model Exchange

AUTOSAR XML Schema Production

Collection of constraints on AUTOSAR

Interoperability of Autosar Tools

Features

Monitoring

M1 models

Files

Template

Template

Format

Rules

M1 models

Supplement

**HealthMonitoring**

Project Objectives AUTOSAR\_FO\_RS\_ProjectObjectives

Predefined Names in AUTOSAR AUTOSAR\_FO\_TR\_PredefinedNames

Requirements on Health Monitoring AUTOSAR\_FO\_RS\_HealthMonitoring

Meta Model AUTOSAR\_FO\_MMOD\_MetaModel Meta Model-generated XML Schema AUTOSAR\_FO\_MMOD\_XMLSchema

initial release

initial release

initial release

4

AUTOSAR\_FO\_TR\_XMLSchema

AUTOSAR\_FO\_PRS\_DDSService

AUTOSAR\_FO\_PRS\_Intrusion

AUTOSAR\_FO\_PRS\_Network ManagementProtocol

AUTOSAR\_FO\_PRS\_SOMEIPService

AUTOSAR\_FO\_PRS\_SecOcProtocol

AUTOSAR\_FO\_PRS\_TimeSync

AUTOSAR\_FO\_PRS\_V2XRemote

AUTOSAR\_FO\_RS\_DataDistribution

AUTOSAR\_FO\_RS\_SOMEIPService

AUTOSAR\_FO\_RS\_IntrusionDetection

AUTOSAR\_FO\_TR\_SecureHardware

AUTOSAR\_FO\_TR\_SecurityEvents

**Table 3.1: Specification overview**

20 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

AUTOSAR\_FO\_TR\_ListOfKnown IssuesSecureHardwareExtensions

AUTOSAR\_FO\_RS\_TimeSync

AUTOSAR\_FO\_RS\_Safety

Long Name File Name Life cycle changes

AUTOSAR\_FO\_PRS\_ DDSCommunicationProtocol

DiscoveryProtocol

DetectionSystem

SOMEIPProtocol

DiscoveryProtocol

Protocol

Protocol

Service

Requirements on IPsec Protocol AUTOSAR\_FO\_RS\_IPsecProtocol Requirements on SOME/IP Protocol AUTOSAR\_FO\_RS\_SOMEIPProtocol

Requirements on Firewall AUTOSAR\_FO\_RS\_Firewall

Timing Analysis and Design AUTOSAR\_FO\_TR\_TimingAnalysis

AccessLayer Vehicle Data Protocol Specification AUTOSAR\_FO\_PRS\_VDP initial release

DiscoveryProtocol

Requirements on Vehicle Data Protocol AUTOSAR\_FO\_RS\_VDP initial release

System

Extensions

Specification

E2E Protocol Specification AUTOSAR\_FO\_PRS\_E2EProtocol

Log and Trace Protocol Specification AUTOSAR\_FO\_PRS\_LogAndTrace

SOME/IP Protocol Specification AUTOSAR\_FO\_PRS\_

Supplement

Supplementary material of the AUTOSAR XML Schema

Specification of DDS Service Communication Protocol

Specification of DDS Service

Specification of Intrusion Detection

Specification of the AUTOSAR Network

SOME/IP Service Discovery Protocol

Specification of Secure Onboard Communication Protocol

Time Synchronization Protocol

Vehicle-2-X Remote Access Layer

Requirements on Data Distribution

Requirements on SOME/IP Service

Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR

Requirements on Intrusion Detection

List of known Issues of Secure Hardware Extensions

Specification of Secure Hardware

Technical Report on Security Events

Discovery Protocol

System Protocol

Specification

Specification

Service

**Safety**

**Security**

System

Extensions

Specification

**SystemServices**

Protocol Specification

Discovery Protocol

Classic Platform

Requirements on Time Synchronization

Management Protocol

**Protocols**

<span id="page-20-0"></span>**4 Remarks to Known Technical Deficiencies**

reference will bring you to the respective document:

<span id="page-20-2"></span>**4.2 Specification of Health Monitoring**

tents.

Document UID

specification).

AUTOSAR.

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

**Table 4.1: Overview of known technical deficiencies**

<span id="page-20-1"></span>**4.1 Specification of Secure Onboard Communication Protocol**

The protocol specification aims to ensure compatibility between AP and CP, and it assumes the communication is realized over ethernet. Depending of the communication paradigm between AP and CP, the functionality of the protocol is limited. In the case of SOME/IP, the protocol will not support separate transmission of Authentic PDU and Cryptographic PDU and will not support usage of part of the payload as freshness information (the details are described in the chapter Configuration Parameters of the

The logic for determination of Health Indicator values is not standardized as a part of

21 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

969 Specification of Secure Onboard Communication Protocol PRS [4.1](#page-20-1) 850 Specification of Health Monitoring ASWS [4.2](#page-20-2)

AUTOSAR FO R24-11

Reference

<span id="page-21-0"></span>**5 Release History**

The following deliverables had major changes.

Explanation of Adaptive and Classic Platform Software

Name Specification history entry ARXML Serialization Rules • No content changes

AUTOSAR Feature Model Exchange Format Requirements • No content changes AUTOSAR XML Schema Production Rules • Editorial changes

Explanation of Safety Overview • Editorial changes

Explanation of System Health Monitoring • No content changes Explanation of Time Sensitive Network features • No content changes

List of known Issues of Secure Hardware Extensions • No content changes

Main Requirements • set document to obsolete

Project Objectives • No content changes Requirements on AUTOSAR Network Management • No content changes Requirements on Data Distribution Service • Editorial changes

E2E Protocol Specification • E2EPW Support removed

AUTOSAR Feature Model Exchange Format • Added imposition time to constraints.

Explanation of Security Overview • Added chapter Isolated Runtime Environment.

Generic Structure Template • Improve Splitable due to merging aspects

Foundation Release Overview • Release Life Cycle Status: R24-11 is in Evolution, R24-11

Glossary • Added terms for Trusted Platform, Adaptive Platform

Log And Trace Extract Template • Adapted definition of Strings as networkRepresentation of

Predefined Names in AUTOSAR • Added list of available Imposition Times (Chapter chapter\_

5

22 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Log and Trace Protocol Specification • Add missing elements in Extension Header table

• Profile 76 added

• Update figure 3.6

supersedes R23-11

Automotive API (Gateway)

• Extended abbreviation list

• Improved descriptions of examples • Added imposition times to constraints

a DltArgument

messages

ImpositionTimes)

InformationCategories)

• Removed obsolete decisions

• Added architectural decisions for release R24-11 • Clarified the use of the final specifier in dec\_3a\_ar94700

• Added chapter Global Platform Standards. • Added chapter Secure Communication.

• Introduce Definition and Application of Imposition Time

• Clarification of constant/variable elements in non-Verbose

• Removed obsolete information categories (Table table\_

Machine Configuration, Inter-Integrated Circuit,

• Changed definition for Adaptive Application

<span id="page-21-1"></span>**5.1 Release R24-11**

Architectural Decisions

4

Requirements on Log and Trace • Removed 'draft' state for RS\_LT\_00059, RS\_LT\_00060,

SOME/IP Protocol Specification • Protocol updates for interoperability issues between AP

• No content changes

Diagnostic

• Correction of requirement assignment to CP and AP • Relocation of requirements from SRS Ethernet to RS

RS\_LT\_00061 and RS\_LT\_00062

and CP regarding SOME/IP Error responses • Added configurable timer for SOME/IP-TP reception

• Clarification on Context Data Length

document and not relavant for PRS.

according to the PRS relevance.

• No content changes

• Removal of configuration parameters not used in the

• Added new spec items and refined the existing spec items

• No content changes

timeout time • Editorial Changes

• Fix editorial issues • Add change history

Name Specification history entry

Requirements on Diagnostics • New requirements for CP and AP

Requirements on E2E • E2E timeout detection rephrased

Requirements on Firewall • Editorial changes Requirements on Health Monitoring • No content changes Requirements on IEEE1722 • No content changes Requirements on IPsec Protocol • No content changes Requirements on Intrusion Detection System • No content changes

Requirements on MACsec • No content changes

Requirements on SOME/IP Protocol • No content changes Requirements on SOME/IP Service Discovery Protocol • No content changes Requirements on Security Extract Template • No content changes Requirements on Standardization Template • No content changes

Requirements on Timing Extensions • No content changes Requirements on Vehicle Data Protocol • Initial release

Requirements on Time Synchronization • Removal of Offset Time Bases

SOME/IP Service Discovery Protocol Specification • Editorial changes and bug fixes

Specification of Intrusion Detection System Protocol • Introduction of Context Data Version

Specification of Secure Onboard Communication Protocol • Removal of implementation specific contents

5

23 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Security Extract Template • Reporting Security Events Specification of Abstract Platform • No content changes Specification of DDS Service Communication Protocol • Initial release Specification of DDS Service Discovery Protocol • Initial release Specification of Health Monitoring • No content changes

Specification of Secure Hardware Extensions • No content changes

Requirements on Debugging, Tracing and Profiling support

Requirements on Methodology for Classic and Adaptive

Safety Requirements for AUTOSAR Adaptive Platform and

Specification of the AUTOSAR Network Management

AUTOSAR Classic Platform

Protocol

of AUTOSAR Components

Platform

4

Timing Analysis and Design • Updated TIMEX to ARTI mapping in appendix chap\_3a\_

**Table 5.1: Overview of specification release histories**

24 of 24 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

STDT\_00098

TIMEXARTI

• Updated MetaClass used for SL-LET

Standardization Template • Obsolete categories of traceable removed in TPS\_

Name Specification history entry

Time Synchronization Protocol Specification • Offset Time Bases removed

Technical Report on AUTOSAR Features • Initial release Technical Report on Security Events Specification • Initial release

Vehicle Data Protocol Specification • Initial release Vehicle-2-X Remote Access Layer Protocol Specification • No content changes