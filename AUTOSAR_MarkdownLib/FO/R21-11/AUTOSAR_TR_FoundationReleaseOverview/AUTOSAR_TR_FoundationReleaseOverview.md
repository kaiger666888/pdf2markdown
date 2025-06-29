Release Life Cycle Status: R21-11 is in Evolution, R21-11 supersedes R20-11

**Document Title** Foundation Release Overview

**Document Change History**

1 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Document Identification No** 781

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

**Table of Contents**

[1 Introduction](#page-5-0) 6

[1.1 Scope of this document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML schema](#page-5-4) . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview on AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Dependencies between Standards](#page-7-4) . . . . . . . . . . . . . . . 8 [1.4 Release Numbering and Life Cycle](#page-8-0) . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Platform release number](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [1.4.2 Internal release number](#page-8-2) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.3 Release life cycle of a major release](#page-8-3) . . . . . . . . . . . . . . 9 [1.4.4 Life cycle states of specification items and requirements](#page-9-0) . . . 10

[1.4.5 Overview of AUTOSAR schema versions and corresponding](#page-10-0)

[1.4.6 Overview of AUTOSAR schema versions and corresponding](#page-10-1)

[1.5 Content of chapters](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[2.1 Release R21-11](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Introduced Concepts](#page-12-3) . . . . . . . . . . . . . . . . . . 13 [2.1.1.2 Impact of Concepts](#page-14-0) . . . . . . . . . . . . . . . . . . . 15 [2.1.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [2.1.2 Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.1.2.1 New Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [2.1.2.2 Renamed Specifications](#page-16-3) . . . . . . . . . . . . . . . . 17 [2.1.2.3 Migrated Specifications](#page-16-4) . . . . . . . . . . . . . . . . 17 [2.1.2.4 Obsolete Specifications](#page-17-0) . . . . . . . . . . . . . . . . 18 [2.1.2.5 Removed Specifications](#page-17-1) . . . . . . . . . . . . . . . . 18 [2.1.2.6 Reworked Specifications](#page-17-2) . . . . . . . . . . . . . . . . 18 [2.1.2.7 Moved Specification parts](#page-17-3) . . . . . . . . . . . . . . . 18 [2.1.3 Release Documentation](#page-17-4) . . . . . . . . . . . . . . . . . . . . . 18 [2.2 History information in AUTOSAR](#page-17-5) . . . . . . . . . . . . . . . . . . . . . 18

[2 Summary of changes](#page-12-0) 13

[3 Specification overview](#page-19-0) 20

[4 Remarks to known technical deficiencies](#page-22-0) 23

3 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[internal AUTOSAR releases](#page-10-0) . . . . . . . . . . . . . . . . . . 11

[valid AUTOSAR releases](#page-10-1) . . . . . . . . . . . . . . . . . . . . 11

[4.1 Log and Trace Protocol Specification \(UID 787, PRS\)](#page-22-1) . . . . . . . . . 23

[Classic Platform \(UID 986, RS\)](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . 23

[4.2 Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR](#page-22-2)

[5 Release history](#page-23-0) 24

4 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

[5.1 Release R21-11](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

**References**

<span id="page-4-0"></span>[1] Log and Trace Protocol Specification with protocol version "2" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R21-11

<span id="page-4-1"></span>[2] Log and Trace Protocol Specification with protocol version "1" AUTOSAR\_PRS\_LogAndTraceProtocol from Release R20-11

5 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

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

6 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

7 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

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

8 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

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

dation. The specific dependency is documented in chapter [1.4.6.](#page-10-1)

tonomous driving.

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR Standards**

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g. R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release numbers can be found in chapter [1.4.5.](#page-10-0) The internal release number uses a three-digit numbering scheme R<major>.<minor>.<revision> to identify releases. Its primary pur-

• a major release: Valid and draft specification parts may be changed backward

• a minor release: Valid specification parts may only be changed backward com-

• a revision: Does not contain extensions but only backward compatible bugfixes.

Each major release goes through four consecutive steps within its life cycle (examples

9 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g. R1.5.0).

<span id="page-8-0"></span>**1.4 Release Numbering and Life Cycle**

(e.g. usage in BSW modules in Classic Platform).

<span id="page-8-3"></span>**1.4.3 Release life cycle of a major release**

based on the internal release numbering scheme):

<span id="page-8-1"></span>**1.4.1 Platform release number**

for the November 2020 release.

<span id="page-8-2"></span>**1.4.2 Internal release number**

pose is to identify a release as

incompatibly.

**Classic Platform Adaptive Platform**

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1)

and/or revisions (e.g. R4.0.2, R4.1.1)

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

compatibility guarantee.

same as the specification item states.

**release number**

dates of the list of known issues until end of life cycle.

Backward compatible extensions

<span id="page-9-0"></span>**1.4.4 Life cycle states of specification items and requirements**

of the following releases without further notice.

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

10 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g. R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e. up-

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

AUTOSAR FO R21-11

(LoKI)

**STOP**

<span id="page-10-0"></span>**1.4.5 Overview of AUTOSAR schema versions and corresponding internal**

According to the release life cycle of AUTOSAR the release R21-11 is a minor release.

<span id="page-10-1"></span>**1.4.6 Overview of AUTOSAR schema versions and corresponding valid**

The AUTOSAR schema does not have an impact on the Foundation. The Foundation

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-19-0) contains the overview of specifications comprising the AUTOSAR Foundation Release R21-11. This chapter is structured according to the clus-

11 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

ters being in use in AUTOSAR Foundation Release R21-11.

• Chapter [4](#page-22-0) contains remarks about known technical deficiencies.

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0

**AUTOSAR releases**

**AUTOSAR releases**

releases are mentioned for the sake of completeness.

Schema Version AUTOSAR release

AUTOSAR\_00048 R19-11 AUTOSAR\_00049 R20-11 AUTOSAR\_00050 R21-11

<span id="page-10-2"></span>**1.5 Content of chapters**

dardization approach.

Foundation.

This document is structured as follows:

• Chapter [5](#page-23-0) contains the detailed revision history of all released specifications.

12 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

<span id="page-12-0"></span>**2 Summary of changes**

previous release R20-11.

<span id="page-12-1"></span>**2.1 Release R21-11**

<span id="page-12-2"></span>**2.1.1 Concepts**

Function Group States.

"Mode Dependent Supervision".

**2.1.1.1.2 System Health Management**

changing Health Information and Health Indicators.

particular mode.

pervision".

<span id="page-12-3"></span>**2.1.1.1 Introduced Concepts**

<span id="page-12-4"></span>**2.1.1.1.1 Mode Dependent Configuration**

This chapter contains a summary of changes which have been implemented since the

The purpose of the Foundation standard is to enforce interoperability between the AUTOSAR platforms and therefore contains common requirements and technical spec-

This concept provides the facility to configure Mode Dependent Supervision (Alive Supervision, Deadline Supervision and Logical Supervision). The modes are derived from

Note: It is also possible to disable Supervision of a Supervised Entity Instance in a

Additionally, this concept provides "Failed Reference Cycles Tolerance" per "Alive Supervision". Earlier, "Failed Reference Cycles Tolerance" was available per "Local Su-

The concept is applicable for "Adaptive Platform" only. "Classic Platform" already has

This concept extends the System Health Monitoring with application interfaces for ex-

13 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

ifications (e.g. protocols) shared between the AUTOSAR platforms.

The following concepts in [2.1.1.1.1](#page-12-4) - [2.1.1.1.7](#page-13-0) have been introduced.

With the current release, this goal has been pursued once more.

**2.1.1.1.3 Classic Platform Flexibility**

**2.1.1.1.4 Service Discovery Harmonization**

technology agnostic memory driver interface.

fields and the notification of subscriber applications.

<span id="page-13-0"></span>**2.1.1.1.7 Rework of PNC related ComM and NM**

**2.1.1.1.5 Memory Stack Rework**

**2.1.1.1.6 E2E For Fields**

ogy.

each Software Cluster.

The concept supports signal and SOME/IP based communication from Software Components located in an Applicative Software Cluster - independently buildable from the Host Software Cluster with its communication stack. The Software Cluster Connection supports now the connection to diagnostic services as Dem, FiM, Dcm. The supervision of safety related functionality is supported with an individual WdgM instance in

The concept SDHarmonization cleans-up the Service Discovery specification, by removing duplicate content and fixing contradicting statements in the documents FO PRS

The concept extends the existing memory stack by the lower layer components MemAcc and Mem to support new use cases like over the air (OTA) software update by providing memory access coordination for multiple upper layer modules and a memory

This concept extends the E2E protection to fields, the publisher subscriber pattern of AUTOSAR applications. The E2E protection is applied to Getter/Setter functions of

Replaced synchronization of PN information via ComSignals between ComM and Nm with dedicated APIs and introduced simplification of PNC related functionalities in ComM, NmInterface and <Bus>Nms (e.g. PN timer handling). Clarified the supported PNC gateway use cases and introduced according configuration extensions in ComM. Clarified the handling of multiple top-level PNC coordinators within the same PN topol-

14 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

SOMEIPServiceDiscoveryProtocol and CP SWS ServiceDiscovery.

draft

draft

<span id="page-14-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Mode Dependent Configuration

System Health Management

Classic Platform Flexibility

actually impacted specifications.

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Foundation

Foundation

Classic Platform

Adaptive Platform

Foundation draft

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Health

Requirements on Health

Specification of Platform Health Management Specification of Manifest

Requirements on Platform Health Management

Specification of Health

Requirements on Health

Explanation of System Health Monitoring

Requirements on Software Cluster Connection module Specification of Software Cluster Connection module Explanation of CP Software Cluster Design And Integration Guideline System Template Specification of RTE

Specification of Large Data

Specification of Diagnostic Communication Manager Specification of Diagnostic

Diagnostic Extract Template

5

15 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Event Manager

Requirements on Diagnostics

Monitoring

Monitoring

Monitoring

Monitoring

Software Requirements on Communication Specification of Communication

COM

draft

draft

draft

4

Classic Platform

Foundation

Classic Platform

Adaptive Platform

Classic Platform

Classic Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of PDU Router Specification of Watchdog

Communication Stack Types SOME/IP Service Discovery Protocol Specification

Specification of Service

Specification of NVRAM

Requirements on Memory Hardware Abstraction Layer List of Basic Software

Specification of Memory Abstraction Interface Specification of Flash EEPROM Emulation Specification of EEPROM

Guide to BSW Distribution Specification of Memory

Specification of Memory

Explanation of Diagram

Specification of Module E2E

Requirements on Network

Glossary Foundation

5

16 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Layered Software Architecture

Manager Specification of

Service Discovery Foundation

Discovery

Manager

Modules

Abstraction

Access

Driver

Source

Transformer

Specification of Communication Management

Management Specification of CAN Network Management Specification of FlexRay Network Management Specification of FlexRay Transport Layer System Template Requirements on Mode

Management Specification of Communication Manager

Specification of UDP Network Management

Harmonization

E2E For Fields

Rework of PNC related ComM and NM

Memory Stack Rework

4

**Table 2.1: Impact of Concepts**

• Rework of PNC related ComM and NM handling (Part 1) - all features have been

With this release, the following specification has been moved from Adaptive Platform

With this release, the following specification has been moved from Classic Platform to

17 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• Requirements on Network Management (UID 3, SRS) to Requirements on

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Ethernet State Manager

Specification of Ethernet

Specification of Ethernet

Specification of FlexRay Network Management

• Unified AUTOSAR Timing and Tracing Approach (Part 2)

validated, except feature "SLAVE\_PASSIVE"

• Log And Trace Extract Template (UID 1024, TPS)

AUTOSAR Network Management (UID 927, RS)

Interface

Driver

The following concepts have been validated:

<span id="page-16-0"></span>**2.1.1.3 Validated Concepts**

<span id="page-16-1"></span>**2.1.2 Specifications**

• none

• none

<span id="page-16-2"></span>**2.1.2.1 New Specifications**

<span id="page-16-3"></span>**2.1.2.2 Renamed Specifications**

<span id="page-16-4"></span>**2.1.2.3 Migrated Specifications**

to the Foundation standard:

the Foundation standard:

<span id="page-17-0"></span>**2.1.2.4 Obsolete Specifications**

<span id="page-17-1"></span>**2.1.2.5 Removed Specifications**

<span id="page-17-2"></span>**2.1.2.6 Reworked Specifications**

in this document.

<span id="page-17-3"></span>**2.1.2.7 Moved Specification parts**

<span id="page-17-4"></span>**2.1.3 Release Documentation**

• none

• none

• none

11.

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release:

• Main Requirements (UID 054, RS): Chapter 5 (Platform Level Candidates) has

The requirements in this chapter will potentially be moved to a new requirements

A harmonized set of rules for requirements have been applied to all requirements

been added and several requirements have been moved to that chapter.

The following specification parts have been moved to other documents in R21-11

The following documents have been changed significantly in R21-11

specification which is currently under discussion.

There are no major changes in the Release Documentation.

The following diagram shows the location of documentation of changes.

The Change Documentation is also available for Adaptive Platform since release R20-

18 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

<span id="page-17-5"></span>**2.2 History information in AUTOSAR**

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

19 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

<span id="page-19-0"></span>**3 Specification overview**

• Release Documentation

• Diagnostics

• Health Monitoring

• System Services

AUTOSAR Foundation Specification

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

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

**Health Monitoring**

Monitoring

Explanation of System Health

**General**

• Communication Management

• Methodology and Templates

The published specifications are divided into the clusters

The assignment of the specifications to these clusters is shown below.

Overview

Foundation Release Overview AUTOSAR\_TR\_FoundationRelease

Requirements on E2E AUTOSAR\_RS\_E2E

Requirements on Log and Trace AUTOSAR\_RS\_LogAndTrace

Requirements on Diagnostics AUTOSAR\_RS\_Diagnostics

Glossary AUTOSAR\_TR\_Glossary Main Requirements AUTOSAR\_RS\_Main

Explanation of Diagram Source AUTOSAR\_EXP\_DiagramSource

Predefined Names in AUTOSAR AUTOSAR\_TR\_PredefinedNames Project Objectives AUTOSAR\_RS\_ProjectObjectives

Requirements on Health Monitoring AUTOSAR\_RS\_HealthMonitoring

Long Name File Name Life cycle changes

AUTOSAR\_RS\_

AUTOSAR\_EXP\_ SystemHealthMonitoring

5

20 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_TR\_Foundation SpecificationHashes

FoundationDebugTraceProfile

AUTOSAR\_RS\_NetworkManagement

4

Long Name File Name Life cycle changes

AUTOSAR\_TPS\_

AUTOSAR\_RS\_

AUTOSAR\_TPS\_

AUTOSAR\_TR\_ AutosarModelConstraints

ARXMLSerializationRules

FeatureModelExchangeFormat

FeatureModelExchangeFormat

AUTOSAR\_MOD\_MiscSupport

XMLSchemaProductionRules

GenericStructureTemplate

AUTOSAR\_RS\_Methodology

tosarToolsSupplement

Log And Trace Extract Template AUTOSAR\_TPS\_LogAndTraceExtract Initial release

AUTOSAR\_RS\_ SecurityExtractTemplate

AUTOSAR\_RS\_ StandardizationTemplate

SecurityExtractTemplate

StandardizationTemplate

AUTOSAR\_TR\_ XMLSchemaSupplement

LogAndTraceProtocol

AUTOSAR\_RS\_

AbstractPlatformSpecification

AUTOSAR\_MOD\_GeneralDefinitions

SOMEIPServiceDiscoveryProtocol

5

21 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_RS\_TimeSync

AUTOSAR\_MOD\_GeneralBlueprints

AUTOSAR\_TR\_InteroperabilityOfAu-

Specification of Health Monitoring AUTOSAR\_ASWS\_HealthMonitoring

ARXML Serialization Rules AUTOSAR\_TPS\_

Generic Structure Template AUTOSAR\_TPS\_

Meta Model AUTOSAR\_MMOD\_MetaModel Meta Model-generated XML Schema AUTOSAR\_MMOD\_XMLSchema

Requirements on Timing Extensions AUTOSAR\_RS\_TimingExtensions

E2E Protocol Specification AUTOSAR\_PRS\_E2EProtocol

Requirements on IPsec Protocol AUTOSAR\_RS\_IPsecProtocol Requirements on SOME/IP Protocol AUTOSAR\_RS\_SOMEIPProtocol

SOME/IP Protocol Specification AUTOSAR\_PRS\_SOMEIPProtocol

Security Extract Template AUTOSAR\_TPS\_

Specification of Abstract Platform AUTOSAR\_TPS\_

Standardization Template AUTOSAR\_TPS\_

Log and Trace Protocol Specification AUTOSAR\_PRS\_

**Methodology and Templates**

Format

Files

Rules

M1 models

M1 models

Supplement

Template

Template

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

Requirements on SOME/IP Service

Discovery Protocol

Requirements on Time Synchronization

Definition of AUTOSAR

**Protocols**

Supplementary material of the AUTOSAR XML Schema

Format Requirements

4

SOMEIPServiceDiscoveryProtocol

AUTOSAR\_PRS\_SecOcProtocol

NetworkManagementProtocol

AUTOSAR\_PRS\_TimeSyncProtocol

AUTOSAR\_TR\_ListOfKnownIssuesSe-

Long Name File Name Life cycle changes

AUTOSAR\_PRS\_

AUTOSAR\_PRS\_ IntrusionDetectionSystem

AUTOSAR\_PRS\_

AUTOSAR\_RS\_Safety

cureHardwareExtensions

SecureHardwareExtensions

AUTOSAR\_TR\_TimingAnalysis

**Table 3.1: Specification Overview**

22 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

AUTOSAR\_RS\_ IntrusionDetectionSystem

AUTOSAR\_TR\_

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

<span id="page-22-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

986 Safety Requirements for AUTOSAR Adaptive Platform and

AUTOSAR Classic Platform

tents.

Document UID

and Trace Protocol [\[2\]](#page-4-1).

CommonFiles

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

Although Log and Trace Protocol version "2" (compare [\[1\]](#page-4-0)) is already available, the Dlt module in AUTOSAR Classic Platform currently only supports version "1" of the Log

<span id="page-22-2"></span>**4.2 Safety Requirements for AUTOSAR Adaptive Platform and**

• Description Field in Chapter 5: Requirements Tracing contain 'No Description'

23 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

• Trace Synopis Warning on local BuildSystem after UpdateTooling and Update-

787 Log and Trace Protocol Specification PRS [4.1](#page-22-1)

<span id="page-22-1"></span>**4.1 Log and Trace Protocol Specification (UID 787, PRS)**

**AUTOSAR Classic Platform (UID 986, RS)**

AUTOSAR FO R21-11

Reference

RS [4.2](#page-22-2)

<span id="page-23-0"></span>**5 Release history**

<span id="page-23-1"></span>**5.1 Release R21-11**

Name Specification history entry

ARXML Serialization Rules • no content changes

E2E Protocol Specification • New profiles 08m,44m

Generic Structure Template • Improve Collection

List of known Issues of Secure Hardware Extensions • No content changes Log And Trace Extract Template • Initial release

Foundation Release Overview • Release Life Cycle Status: R21-11 is in Evolution,

AUTOSAR Feature Model Exchange Format • Changed all lower multiplicities in the meta-model to

AUTOSAR XML Schema Production Rules • minor corrections / clarifications / editorial changes

Explanation of System Health Monitoring • Added the architecture for each platform to handle

Glossary • Added terms for Intermediate PNC coordinator, PN

Log and Trace Protocol Specification • Add support for specific format and precision coding

5

24 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Main Requirements • Requirements reworked with experts

Predefined Names in AUTOSAR • Added abbreviations for AIDSM

Project Objectives • No content changes

R21-11 supersedes R20-11

• New protocol independent flowcharts

HoS idea

• Restructure UML Tags • Update Life Cycle States

PNC leaf node

(TYFM & TYPR).

pattern

quality criteria • RS\_Main\_00700 added

• Removed ARTI definitions

• Fix "RestoreToFactoryDefault()" to

parameter of "GetLogInfo()". • Introduction of v2 of the protocol.

TPS\_LogAndTrace\_Extract.

0 and introduced constraints that define at which time which model elements need to be available. For details please refer to the ChangeDocumentation.

shutdown message, Top-level PNC coordinator,

"ResetToFactoryDefault()" and fixes in response

• Non-VerboseMessage-format-ARXML is now in

• Requirements rephrased according sentence

• Requirements checked according requirements

• Added terms for Logging, Tracing, Profiling • Improved definition of System term

• Added "Timing Requirements and Abstraction

• Added TIMEX to ARTI mapping in appendix B

• Extended description of Timing Reference Platform

• Node detection bit has been replaced with Repeat

• Shifted internal glossary to AUTOSAR glossary

• Add requirements for Mode Dependent

• Update of CanTSyn module for supporting of

• add classic platform requirements chapter • add requirements for CP WDG, CP OS, CP E2E • rework top level safety requirements structure

• Correction of requirement assignment to CP and AP • Additional requirement for SW Cluster support in

Levels" in section 2.1

(TRP) in appendix A

Message Request bit • Editorial changes/clarifications

AUTOSAR Classic

Configuration

• No content changes

introduced

• Trace IDs update

hardware timestamping

• add TLSR RS\_SAF\_00006

• update PHM, EM, SM requirements • update functional safety requirements to be AUTOSAR Platform and Foundation

• Minor updates and improvements

incorporated into this document • NM handling has been reworked

4

Requirements on AUTOSAR Network Management • AUTOSAR\_SRS\_NetworkManagement has been

Requirements on Health Monitoring • Update requirements for SystemHealthMonitoring

Requirements on Time Synchronization • New function allowing to clone a timebase

5

25 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Requirements on Diagnostics • New requirements for CP and AP

Requirements on E2E • No content changes

Requirements on Intrusion Detection System • no content change Requirements on IPsec Protocol • no content changes Requirements on Log and Trace • Fix references to RS\_Main

Requirements on Security Extract Template • no content change Requirements on SOME/IP Protocol • No content changes Requirements on SOME/IP Service Discovery Protocol • No content changes Requirements on Standardization Template • No content changes

Requirements on Timing Extensions • No content changes

Security Extract Template • No content changes

Name Specification history entry

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

Requirements on Debugging, Tracing and Profiling support

Requirements on Methodology for Classic and Adaptive

Safety Requirements for AUTOSAR Adaptive Platform and

AUTOSAR Classic Platform

of AUTOSAR Components

Platform

• Added Restriction of Client Connection to Server • Clarification on String Handling in SOME/IP • SOME/IP Header shall be encoded in network byte

• Introduced optional functionality to subscribe to a multicast address pre-defined by a ClientService • Consideration of the connection status of a security associations for clients and servers was added

SOMEIPServiceDiscoveryProtocol based on harmonization activities of both document

• support for attributes in an ApplicationInterface

• Increased consistency between overview and

• Updates for the rework of PNC related ComM and

• Updates for AP and CP NetworkManagement

• Moved specification item from CP SWS ServiceDiscovery to FO PRS

4

SOME/IP Protocol Specification • Added Restriction of Server Connection from Clients

SOME/IP Service Discovery Protocol Specification • Removal of Explicit Initial Data Control Flag and

Specification of Abstract Platform • CompositeInterface renamed to ApplicationInterface

Time Synchronization Protocol Specification • Inconsistent handling of Sequence Counter jumps

26 of 26 Document ID 781: AUTOSAR\_TR\_FoundationReleaseOverview

Specification of Health Monitoring • Add Application Interfaces for

Specification of Secure Hardware Extensions • no content changes Specification of Secure Onboard Communication Protocol • no content changes

Standardization Template • update life cycle states

Specification of the AUTOSAR Network Management

Protocol

Specification of Intrusion Detection System Protocol • Improved explanations of protocol fields

order

• Editorial Change

Initial Data Requested Flag

SystemHealthMonitoring

detailed tables

NM handling

harmonization

resolved • Trace IDs clean-up

• Add Mode Dependent Configuration

• Corrections in frame size calculation

• improve traceability to RS document

Name Specification history entry