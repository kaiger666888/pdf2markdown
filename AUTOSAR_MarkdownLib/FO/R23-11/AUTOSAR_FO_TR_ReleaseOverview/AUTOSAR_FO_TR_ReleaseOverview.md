• Release Life Cycle Status: R23-11 is in Evolution, R23-11 supersedes R22-11

**Document Title** Foundation Release Overview

**Document Change History**

1 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 781

2023-11-23 R23-11

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of This Document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology Statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML Schema](#page-5-4) . . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview of AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Naming Scheme for Files and Specification Items](#page-7-4) . . . . . . . 8 [1.3.5 Dependencies Between Standards](#page-8-0) . . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Release Life Cycle of a Major Release](#page-8-2) . . . . . . . . . . . . . 9 [1.4.2 Life Cycle States of Specification Items and Requirements](#page-9-0) . . 10 [1.4.3 Platform Release Number](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [1.4.4 Internal Release Number](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR Releases and Corresponding](#page-10-1)

[1.5 Content of Chapters](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[2.1 Concepts](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1 Introduced Concepts](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13 [2.1.1.1 Tracing for Adaptive Platform](#page-12-3) . . . . . . . . . . . . . . 13 [2.1.1.2 Secure SOME/IP-ACL](#page-12-4) . . . . . . . . . . . . . . . . . . 13 [2.1.1.3 Firewall in Classic AUTOSAR](#page-12-5) . . . . . . . . . . . . . . 13 [2.1.1.4 Service Oriented Vehicle Diagnostics](#page-13-0) . . . . . . . . . . 14 [2.1.1.5 Deterministic Communication with TSN](#page-13-1) . . . . . . . . 14 [2.1.1.6 Time Validation](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.2 Impact of Concepts](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2 Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.1 New Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.2 Renamed Specifications](#page-16-3) . . . . . . . . . . . . . . . . . . . . . 17 [2.2.3 Migrated Specifications](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.4 Obsolete Specifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.5 Removed Specifications](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.6 Reworked Specifications](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18 [2.2.7 Moved Specification Parts](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18 [2.3 Release Documentation](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[2 Summary of Changes in Release R23-11](#page-12-0) 13

3 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

[AUTOSAR Schema Versions](#page-10-1) . . . . . . . . . . . . . . . . . . . 11

**Contents**

[3 Specification Overview](#page-18-0) 19

[4 Remarks to Known Technical Deficiencies](#page-21-0) 22

[5 Release History](#page-22-0) 23

4 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

[4.1 Explanation of Time Sensitive Network Features \(UID 1091 EXP\)](#page-21-1) . . . . 22

[5.1 Release R23-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

5 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

R23-11.

License

<span id="page-5-1"></span>**1.1 Scope of This Document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology Statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML Schema**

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

6 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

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

8 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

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

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

9 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

issues and migrations for AUTOSAR Partners that use these IDs internally.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-1)

<span id="page-8-0"></span>**1.3.5 Dependencies Between Standards**

<span id="page-8-1"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

and/or revisions (e.g., R4.0.2, R4.1.1)

dates of the list of known issues until end of life cycle.

<span id="page-8-2"></span>**1.4.1 Release Life Cycle of a Major Release**

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

Backward compatible extensions

<span id="page-9-0"></span>**1.4.2 Life Cycle States of Specification Items and Requirements**

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

• {Valid}: This indicates that the related entity is a valid part of the document. This is the default and also applies if no dedicated life cycle status is annotated for the

• {Draft}: This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without backward

• {Obsolete}: This indicates that the related entity is subject to be removed in one

The life cycle state of a requirement is found in the attribute "type". The states are the

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

10 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

related entity.

compatibility guarantee.

same as the specification item states.

<span id="page-9-1"></span>**1.4.3 Platform Release Number**

for the November 2020 release.

of the following releases without further notice.

**release number**

AUTOSAR FO R23-11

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

11 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

Schema Version Platform release Internal release number

According to the release life cycle of AUTOSAR the release R23-11 is a minor release.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy and its stan-

• Chapter [2](#page-12-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-18-0) contains the overview of specifications comprising the AUTOSAR Foundation Release R21-11. This chapter is structured according to the clus-

• Chapter [5](#page-22-0) contains the detailed revision history of all released specifications.

12 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

ters being in use in AUTOSAR Foundation Release R21-11.

• Chapter [4](#page-21-0) contains remarks about known technical deficiencies.

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 AUTOSAR\_00051 R22-11 R4.8.0 **AUTOSAR\_00052 R23-11 R4.9.0**

<span id="page-11-0"></span>**1.5 Content of Chapters**

dardization approach.

Foundation.

This document is structured as follows:

<span id="page-12-0"></span>**2 Summary of Changes in Release R23-11**

The following concepts in [2.1.1.1](#page-12-3) - [2.1.1.6](#page-13-2) have been introduced.

platforms.

<span id="page-12-1"></span>**2.1 Concepts**

<span id="page-12-2"></span>**2.1.1 Introduced Concepts**

<span id="page-12-4"></span>**2.1.1.2 Secure SOME/IP-ACL**

Consumed) by defined partners.

Security Events to the IdsM.

<span id="page-12-5"></span>**2.1.1.3 Firewall in Classic AUTOSAR**

<span id="page-12-3"></span>**2.1.1.1 Tracing for Adaptive Platform**

This chapter contains a summary of changes which have been implemented since the previous release R22-11. The purpose of the Foundation standard is to enforce interoperability between the AUTOSAR platforms and therefore contains common requirements and technical specifications (e.g. protocols) shared between the AUTOSAR

The concept introduces a tracing approach to capture timing information of software. It provides a mechanism to specify trace points in functional clusters or applications. The trace data can be collected with tracing tools with minimal runtime overhead. The trace points are configurable at compile time and tracing can be generally enabled or disabled at runtime using the manifest. It also provides a mechanism for low level

This concept introduces the possibility to limit the SOME/IP communication from only known permitted listed authenticated communication partners to specific service instance, so secured service instance can only be accessed (Offered, Subscribed or

The concept introduces a firewall to inspect and filter Ethernet traffic based on predefined firewall rules. The firewall supports stateless packet inspection, stateful packet inspection and deep packet inspection as well as rate-based filtering of network packets. Furthermore, the firewall also supports the Intrusion Detection System by raising

13 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

tracing of operating system events at Kernel-Level with minimal overhead.

<span id="page-13-0"></span>**2.1.1.4 Service Oriented Vehicle Diagnostics**

<span id="page-13-1"></span>**2.1.1.5 Deterministic Communication with TSN**

RESTful approach.

<span id="page-13-2"></span>**2.1.1.6 Time Validation**

synchronized time is safe.

GlobalTime.

<span id="page-13-3"></span>**2.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Basic Functions:

The concept extends the Diagnostic Manager to support an SOVD interface according

This allows the implementation of diagnostics based on the HTTPS protocol resp. the

The concept part "Support of PTP physical clock adjustment" focused to support accuracy for syntonization/synchronization of the local clock to master clock, which is required for time sensitive use cases in an Ethernet switched network. Therefore rate ratio calculation, support of multiple PTP hardware clocks and PTP hardware clock adjustment were introduced. Additionally, FO\_EXP\_TimeSensitiveNetworkFeatures was introduced to explain time sensitive related network features supported by AUTOSAR.

The Time Validation for the AUTOSAR Classic Platform is to perform all. the checks that can be done locally within the ECU in order to verity that the local instance of the

• The Time Validation Component monitors the synchronization process, itself.

• The Time Validation Component monitors the progress of the (local instance of)

• The Time Validation Component makes the integrity status information of the

• The Time Validation Component ensures continuous time progression of the validated time base after detected errors by providing a local fallback extrapolation.

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

14 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Please note that some of the specifications are marked by special text formatting:

timebase available to other Software Components.

to the ASAM SOVD standard beside the already existing UDS interface.

draft

draft

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Foundation

Adaptive Platform

Classic Platform

Foundation

5

15 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Concept Name Specification Long Name Standard Concept Lifecycle

actually impacted specifications.

Service Oriented Vehicle

Communication with TSN

Diagnostics

Deterministic

Explanation of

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

Switch Driver

Diagnostics Requirements on Diagnostics

Service-Oriented Vehicle

Specification of Manifest

Specification of Diagnostics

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

List of Basic Software

Specification of Time Synchronization over

System Template Specification of ECU Configuration

draft

draft

draft

4

Classic Platform

Foundation

Foundation

Foundation

Classic Platform

5

16 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Classic Platform draft

Adaptive Platform

Concept Name Specification Long Name Standard Concept Lifecycle

Layered Software Architecture System Template List of Basic Software

Specification of Basic Software Mode Manager Specification of Ethernet

Specification of Ethernet

**Specification of Firewall for Classic Platform**

Standardized M1 Models used for the Definition of

Requirements on Firewall

Specification of Manifest **Technical Report on Operating System Tracing**

Requirements on Operating

Specification of Operating System Interface

Requirements on Execution

Specification of Execution

Specification of Log and

Standardized M1 Models used for the Definition of

Main Requirements Standardized M1 Models used for the Definition of

System Template Specification of Socket

Requirements on Ethernet Support in AUTOSAR

Specification of Service

Synchronized Time-Base

Modules

Firewall in Classic AUTOSAR

Tracing for Adaptive

Secure SOME/IP-ACL

Platform

Interface

Switch Driver

AUTOSAR

**Interface**

System Interface

Management

Management

Requirements on Debugging, Tracing and Profiling support of AUTOSAR Components Requirements on Log and

Trace

Trace

AUTOSAR

AUTOSAR

Adaptor

Discovery

Manager

Time Validation Specification of

4

**Table 2.1: Impact of concepts**

• Classic Platform Flexibility, only the R20-11 feature set of Classic Platform Flexi-

Concept Name Specification Long Name Standard Concept Lifecycle

Requirements on Time Synchronization

The following new specifications have been introduced via concepts:

• Requirements on IEEE1722 (UID 1092, RS)

• Explanation of Time Sensitive Network features (UID 1091, EXP)

In addition to the above listed new specifications, the following documents have been

With this release, the following specification has been moved from Adaptive Platform

With this release, the following specification has been moved from Classic Platform to

17 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

<span id="page-16-0"></span>**2.1.3 Validated Concepts**

<span id="page-16-1"></span>**2.2 Specifications**

added with R23-11:

<span id="page-16-3"></span>**2.2.2 Renamed Specifications**

<span id="page-16-4"></span>**2.2.3 Migrated Specifications**

to the Foundation standard:

the Foundation standard:

• none

• none

• none

• none

<span id="page-16-2"></span>**2.2.1 New Specifications**

bility has been validated

The following concepts have been validated:

<span id="page-17-0"></span>**2.2.4 Obsolete Specifications**

<span id="page-17-1"></span>**2.2.5 Removed Specifications**

<span id="page-17-2"></span>**2.2.6 Reworked Specifications**

<span id="page-17-3"></span>**2.2.7 Moved Specification Parts**

<span id="page-17-4"></span>**2.3 Release Documentation**

• none

• none

• none

• none

The following specifications have been set to status "obsolete" in this release:

The following specifications have been set to status "removed" in this release:

The following specification parts have been moved to other documents in R23-11

18 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

The following documents have been changed significantly in R23-11

There are no major changes in the Release Documentation.

<span id="page-18-0"></span>**3 Specification Overview**

• Release Documentation

• Diagnostics

• Health Monitoring

• System Services

AUTOSAR Foundation Specification

Requirements on AUTOSAR Network

Requirements on Debugging, Tracing and Profiling support of AUTOSAR

Explanation of Adaptive and Classic Platform Software Architectural

**Communication Management** Explanation of Time Sensitive Network

• General

• Protocols

• Safety

• Security

**Release Documentation**

Hashes

features

Management

Components

**Diagnostics**

**General**

Decisions

• Communication Management

• Methodology and Templates

The published specifications are divided into the clusters:

The assignment of the specifications to these clusters is shown below.

Foundation Release Overview AUTOSAR\_FO\_TR\_ReleaseOverview

Requirements on E2E AUTOSAR\_FO\_RS\_E2E

Requirements on Log and Trace AUTOSAR\_FO\_RS\_LogAndTrace Requirements on MACsec AUTOSAR\_FO\_RS\_MACsec

Requirements on Diagnostics AUTOSAR\_FO\_RS\_Diagnostics

Explanation of Diagram Source AUTOSAR\_FO\_EXP\_DiagramSource Explanation of Safety Overview AUTOSAR\_FO\_EXP\_SafetyOverview

Explanation of Security Overview AUTOSAR\_FO\_EXP\_

Hashes

Long Name File Name Life cycle changes

AUTOSAR\_FO\_EXP\_ TimeSensitiveNetworkFeatures

AUTOSAR\_FO\_RS\_ NetworkManagement

Requirements on IEEE1722 AUTOSAR\_FO\_RS\_IEEE1722 Initial release

AUTOSAR\_FO\_EXP\_ SWArchitecturalDecisions

SecurityOverview

5

19 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

AUTOSAR\_FO\_TR\_Specification

AUTOSAR\_FO\_RS\_DebugTraceProfile

Initial release

4

Long Name File Name Life cycle changes

AUTOSAR\_FO\_EXP\_ SystemHealthMonitoring

HealthMonitoring

ARXMLSerializationRules

FeatureModelExchangeFormat

AUTOSAR\_FO\_MOD\_MiscSupport

AUTOSAR\_FO\_TPS\_ FeatureModelExchangeFormat

AUTOSAR\_FO\_RS\_

AUTOSAR\_FO\_TPS\_ XMLSchemaProductionRules

AUTOSAR\_FO\_MOD\_ GeneralBlueprints

AUTOSAR\_FO\_TR\_ AutosarModelConstraints

LogAndTraceExtract

AUTOSAR\_FO\_RS\_ SecurityExtractTemplate

AUTOSAR\_FO\_RS\_ StandardizationTemplate

SecurityExtractTemplate

StandardizationTemplate

AUTOSAR\_FO\_MOD\_ GeneralDefinitions

AUTOSAR\_FO\_TR\_ XMLSchemaSupplement

AbstractPlatformSpecification

5

20 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

GenericStructureTemplate

AUTOSAR\_FO\_TR\_Interoperability-OfAutosarToolsSupplement

AUTOSAR\_FO\_RS\_Methodology

Glossary AUTOSAR\_FO\_TR\_Glossary Main Requirements AUTOSAR\_FO\_RS\_Main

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

**Protocols**

Supplementary material of the AUTOSAR XML Schema

Format Requirements

Predefined Names in AUTOSAR AUTOSAR\_FO\_TR\_PredefinedNames Project Objectives AUTOSAR\_FO\_RS\_ProjectObjectives

Requirements on Health Monitoring AUTOSAR\_FO\_RS\_HealthMonitoring

Specification of Health Monitoring AUTOSAR\_FO\_ASWS\_

ARXML Serialization Rules AUTOSAR\_FO\_TPS\_

Generic Structure Template AUTOSAR\_FO\_TPS\_

Log And Trace Extract Template AUTOSAR\_FO\_TPS\_

Security Extract Template AUTOSAR\_FO\_TPS\_

Specification of Abstract Platform AUTOSAR\_FO\_TPS\_

Standardization Template AUTOSAR\_FO\_TPS\_

Meta Model AUTOSAR\_FO\_MMOD\_MetaModel Meta Model-generated XML Schema AUTOSAR\_FO\_MMOD\_XMLSchema

Requirements on Timing Extensions AUTOSAR\_FO\_RS\_TimingExtensions

4

Long Name File Name Life cycle changes

LogAndTraceProtocol

AUTOSAR\_FO\_RS\_ DataDistributionService

AUTOSAR\_FO\_RS\_

SOMEIPProtocol

AUTOSAR\_FO\_PRS\_

AUTOSAR\_FO\_PRS\_ IntrusionDetectionSystem

AUTOSAR\_FO\_PRS\_ NetworkManagementProtocol

AUTOSAR\_FO\_PRS\_ TimeSyncProtocol

AUTOSAR\_FO\_PRS\_ V2XRemoteAccessLayer

AUTOSAR\_FO\_RS\_ IntrusionDetectionSystem

AUTOSAR\_FO\_TR\_ SecureHardwareExtensions

AUTOSAR\_FO\_RS\_Safety

AUTOSAR\_FO\_TR\_ListOfKnownIssuesSecureHardwareExtensions

**Table 3.1: Specification overview**

21 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

SOMEIPServiceDiscoveryProtocol

SOMEIPServiceDiscoveryProtocol

AUTOSAR\_FO\_PRS\_SecOcProtocol

AUTOSAR\_FO\_RS\_TimeSync

E2E Protocol Specification AUTOSAR\_FO\_PRS\_E2EProtocol

Requirements on IPsec Protocol AUTOSAR\_FO\_RS\_IPsecProtocol Requirements on SOME/IP Protocol AUTOSAR\_FO\_RS\_SOMEIPProtocol

Log and Trace Protocol Specification AUTOSAR\_FO\_PRS\_

SOME/IP Protocol Specification AUTOSAR\_FO\_PRS\_

Requirements on Firewall AUTOSAR\_FO\_RS\_Firewall

Timing Analysis and Design AUTOSAR\_FO\_TR\_TimingAnalysis

Requirements on Data Distribution

Requirements on SOME/IP Service

SOME/IP Service Discovery Protocol

Specification of Intrusion Detection

Specification of Secure Onboard Communication Protocol

Time Synchronization Protocol

Vehicle-2-X Remote Access Layer

Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR

List of known Issues of Secure Hardware Extensions

Requirements on Intrusion Detection

Specification of Secure Hardware

Specification of the AUTOSAR Network

Service

Discovery Protocol

Specification

Specification

**Safety**

**Security**

System

Extensions

**System Services**

System Protocol

Management Protocol

Protocol Specification

Classic Platform

Requirements on Time Synchronization

<span id="page-21-0"></span>**4 Remarks to Known Technical Deficiencies**

reference will bring you to the respective document:

AUTOSAR does not support the following TSN features:

tents.

Document UID

**EXP)**

• time aware shapers

• frame replication

• active stream identification

unaware Ethernet switches are not supported.

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

**Table 4.1: Overview of known technical deficiencies**

<span id="page-21-1"></span>**4.1 Explanation of Time Sensitive Network Features (UID 1091**

AUTOSAR assumes that all Ethernet switches in the network are VLAN-aware. VLAN-

22 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

1091 Explanation of Time Sensitive Network features EXP [4.1](#page-21-1)

AUTOSAR FO R23-11

Reference

<span id="page-22-0"></span>**5 Release History**

The following deliverables had major changes.

Explanation of Adaptive and Classic Platform Software

Specification of the AUTOSAR Network Management

Architectural Decisions

Protocol

Name Specification history entry

Explanation of Safety Overview • Editorial changes

Explanation of Security Overview • No content changes

Explanation of System Health Monitoring • No content changes Explanation of Time Sensitive Network features • Initial release

E2E Protocol Specification • Description of E2E state machine reworked

Specification of Secure Onboard Communication Protocol • Removal of implementation specific contents

SOME/IP Protocol Specification • Clarifications in Payload Compatibility Rules table

SOME/IP Service Discovery Protocol Specification • Adaptions in IPv4/6 SD endpoint options handling for AP

Time Synchronization Protocol Specification • Integrated Support of PTP physical clock adjustment and

5

23 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Specification of Intrusion Detection System Protocol • Correct Message Header Length Log and Trace Protocol Specification • Offset corrections in Storage Header

Specification of Health Monitoring • Added Chapter History of Constraints and Specification

Items

connection"

Software Clusters

harmonization

• Editorial changes

the same service

• Editorial Changes

compatibility • Editorial changes

• Segmentation-Information refinement • LogLevel type "Information" updated

• Reintroduced Use Cases chapter

• Updates for AP and CP NetworkManagement

• Made length field required in dynamic arrays

• Changed [PRS\_SOMEIP\_00163] to allow sharing of local endpoint between different required service instances of

Introduce IEEE 1722 related features handling of streams and tunneling legacy communication (CAN and LIN) • updates of ranges in domainNumber and OfsTimeDomain

• Several editorial changes

• Update Figure 1.2 and 1.3 • add chapter 3.4 Security • update functional cluster in 6.2.x • update functional cluster list

• Added architectural decisions for release R23-11 • Clarified the expected handling of errors in architectural decision "Harmonized error handling for lost daemon

• Adapted architectural decision "Granularity of diagnostics" due to the removal of structural dependencies between

<span id="page-22-1"></span>**5.1 Release R23-11**

• List non-applicable requirements from SRS V2x

• Correction of requirement assignment to CP and AP • Added futher requirements for SOVD support (e.g. for SW

streams and tunneling legacy communication (CAN and LIN) and Methodology extension for modelling of TSN

• Editorial changes - fix uptraces to removed main

• Support of PTP physical clock adjustment incorporated

4

Requirements on Firewall • Added requirement for support for hardware-accelerated

Requirements on Health Monitoring • Added Chapter History of Constraints and Specification

Main Requirements • Introduced IEEE 1722 related features handling of

Requirements on Time Synchronization • Time Validation for Classic Platform incorporated

5

24 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

filtering

Items

related features

• No content changes

requirements

• Fix editorial issues

• Introduced Secure SOME/IP-ACL

• include linked requirements from AP\_RS\_OperatingSystemInterface

• Improve Permitted Life Cycle States

Communication

• Editorial changes

Update and Logging)

Vehicle-2-X Remote Access Layer Protocol Specification • Re-Format FO\_PRS\_V2xRAL\_00007 (editorial)

Name Specification history entry

Requirements on Diagnostics • New requirements for CP and AP

Requirements on Log and Trace • Fix "AppliesTo: (FO) -> (CP,AP)"

Requirements on AUTOSAR Network Management • Editorial changes/clarifications

Project Objectives • No content changes

Requirements on Security Extract Template • No content changes Requirements on SOME/IP Protocol • No content changes Requirements on SOME/IP Service Discovery Protocol • No content changes Requirements on Standardization Template • No content changes

Requirements on Timing Extensions • Editorial changes Specification of Abstract Platform • Editorial changes ARXML Serialization Rules • Minor clarifications AUTOSAR Feature Model Exchange Format • Editorial table updates Generic Structure Template • Improve Splitable

Requirements on Data Distribution Service • Editorial changes

Requirements on E2E • Editorial changes AUTOSAR Feature Model Exchange Format Requirements • No content changes

Requirements on IEEE1722 • Initial release Requirements on Intrusion Detection System • No content changes Requirements on IPsec Protocol • No content changes

Requirements on MACsec • No content changes

Requirements on Debugging, Tracing and Profiling support

Requirements on Methodology for Classic and Adaptive

Safety Requirements for AUTOSAR Adaptive Platform and

Platform

AUTOSAR Classic Platform

of AUTOSAR Components

details please see the change history

• Remove SAFEX traceable item category

• Reworked functional level use-cases in chapter 4 • Updated TIMEX to ARTI mapping in appendix B • Updates on use-cases and improvements

• editorial changes

• Various editorial changes

• Extended abbreviation list

supersedes R22-11

4

Log And Trace Extract Template • Changed existing statements into formal constraints; for

Foundation Release Overview • Release Life Cycle Status: R23-11 is in Evolution, R23-11

**Table 5.1: Overview of specification release histories**

25 of 25 Document ID 781: AUTOSAR\_FO\_TR\_ReleaseOverview

Standardization Template • Add chapter on AUTOSAR Imposition Times

Glossary • Improved definition of Processed Manifest

Timing Analysis and Design • Added System Level Logical Execution Time

Name Specification history entry

Security Extract Template • No content changes

AUTOSAR XML Schema Production Rules • Editorial changes

List of known Issues of Secure Hardware Extensions • No content changes Predefined Names in AUTOSAR • No content changes

Specification of Secure Hardware Extensions • No content changes