• Release Life Cycle Status: R23-11 is in Evolution, R23-11 supersedes R22-11

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 782

Overview

**Document Change History**

1 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of This Document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology Statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML Schema](#page-5-4) . . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview of AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Naming Scheme for Files and Specification Items](#page-7-4) . . . . . . . 8 [1.3.5 Dependencies Between Standards](#page-8-0) . . . . . . . . . . . . . . . . 9 [1.3.6 Dependencies to Other Standards](#page-8-1) . . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-2) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Release Life Cycle of a Major Release](#page-8-3) . . . . . . . . . . . . . 9 [1.4.2 Life Cycle States of Specification Items and Requirements](#page-9-0) . . 10 [1.4.3 Platform Release Number](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [1.4.4 Internal Release Number](#page-10-1) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR Releases and Corresponding](#page-10-2)

[1.5 Introduction to the Adaptive Platform](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [1.5.1 Release Strategy](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5.2 Parallel Validation of Specification via Implementation](#page-12-0) . . . . . 13 [1.5.3 Specification Depth](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [1.6 Content of Chapters](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[2 Summary of Changes in Release R23-11](#page-14-0) 15

3 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

[2.1 Concepts](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1 Introduced Concepts](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1.1 MACsec](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1.2 Service Oriented Vehicle Diagnostics](#page-14-4) . . . . . . . . . . 15 [2.1.1.3 Safe API for Hardware Accelerators](#page-14-5) . . . . . . . . . . 15 [2.1.1.4 Tracing for Adaptive Platform](#page-15-0) . . . . . . . . . . . . . . 16 [2.1.2 Impact of Concepts](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2 Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.1 New Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.2.2 Migrated Specifications](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.3 Obsolete Specifications](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.4 Removed Specifications](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . 18 [2.2.5 Reworked Specifications](#page-17-3) . . . . . . . . . . . . . . . . . . . . . 18 [2.2.6 Moved Specification Parts](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19

[AUTOSAR Schema Versions](#page-10-2) . . . . . . . . . . . . . . . . . . . 11

**Contents**

[2.2.7 Renamed Specifications](#page-18-1) . . . . . . . . . . . . . . . . . . . . . 19 [2.2.8 Life Cycle State of Metamodel](#page-18-2) . . . . . . . . . . . . . . . . . . 19 [2.3 Release Documentation](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[3 Specification Overview](#page-19-0) 20

[4 Remarks to Known Technical Deficiencies](#page-22-0) 23

[5 Release History](#page-25-0) 26

4 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

[5.1 Release R23-11](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[4.1 Specification of Sensor Interfaces \(UID 912 SWS\)](#page-22-1) . . . . . . . . . . . . 23 [4.2 Specification of Persistency \(UID 858 SWS\)](#page-23-0) . . . . . . . . . . . . . . . . 24 [4.3 Specification of Platform Health Management \(UID 851 SWS\)](#page-23-1) . . . . . . 24

**References**

<span id="page-4-0"></span>[1] Standardization Template

AUTOSAR\_FO\_TPS\_StandardizationTemplate

5 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

<span id="page-4-1"></span>[2] Requirements on Manifest Specification

AUTOSAR\_AP\_RS\_ManifestSpecification

<span id="page-5-0"></span>**1 Introduction**

release R23-11.

License

<span id="page-5-1"></span>**1.1 Scope of This Document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology Statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML Schema**

(MIT, ERCIM, Keio, Beihang)."

This document provides an overview of the AUTOSAR standard Adaptive Platform

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR has started a discussion with all the working groups to replace these terms. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of ex-

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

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

8 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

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

This release of the Adaptive Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

9 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

issues and migrations for AUTOSAR Partners that use these IDs internally.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-2)

<span id="page-8-0"></span>**1.3.5 Dependencies Between Standards**

<span id="page-8-1"></span>**1.3.6 Dependencies to Other Standards**

and the Classic Platform

respective specifications.

• defines protocols implemented by Adaptive Platform

features of the Adaptive Platform are derived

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

10 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

AUTOSAR AP R23-11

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

11 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0

releases are mentioned for the sake of completeness.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

4

Starting with release R19-11, all platforms are released as one AUTOSAR release and

According to the release life cycle of AUTOSAR the release R23-11 is a minor release.

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high speed

The Adaptive Platform differs in a number of aspects from the standardization ap-

The Adaptive Platform has changed its life cycle state to "Evolution" according to AUTOSAR's life cycle model for its standards (as depicted in chapter [1.4.1\)](#page-8-3). Since R19-11, AUTOSAR releases the Adaptive Platform together with the Classic Platform and Foundation in a yearly cycle. The life cycle state "Evolution" implies that users of the Adaptive Platform have a guarantee on backward compatibility for certain parts of the specifications. The differentiation is handled by the life cycle state of the require-

12 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Parallel validation of specification via software implementation

• Specification of functional clusters instead of modules

ments and specification items according to chapter [1.4.2.](#page-9-0)

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 AUTOSAR\_00051 R22-11 R4.8.0 **AUTOSAR\_00052 R23-11 R4.9.0**

<span id="page-11-0"></span>**1.5 Introduction to the Adaptive Platform**

on-board and off-board communication.

proach of the Classic Platform:

<span id="page-11-1"></span>**1.5.1 Release Strategy**

therefore come along with one schema version.

<span id="page-12-0"></span>**1.5.2 Parallel Validation of Specification via Implementation**

ment.

validation aspect.

ments. These tests are also part of the release.

The Adaptive Platform is partially validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. The Demonstrator release is available to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Adaptive Platform Demonstrator is an exemplary implementation of the Adaptive Platform specifications. All further usage based on the Demonstrator (e.g. in production) will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the Development Agree-

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the

The Demonstrator comes with traceability up to the specifications to document the

Additionally AUTOSAR develops System Test specifications and implementation to support the test of the demonstrator implementation against the AUTOSAR require-

**Figure 1.3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

13 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

quality assurance significantly to ensure the quality criteria given by the project.

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy, the Adaptive

• Chapter [2](#page-14-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-19-0) contains the overview of specifications comprising the release R23-11. This chapter is structured according to the clusters of AUTOSAR release R23-11.

• Chapter [5](#page-25-0) contains the detailed release history of all released specifications.

14 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Chapter [4](#page-22-0) contains remarks about known technical deficiencies.

<span id="page-13-0"></span>**1.5.3 Specification Depth**

<span id="page-13-1"></span>**1.6 Content of Chapters**

Adaptive Platform.

This document is structured as follows:

Platform and its standardization approach.

<span id="page-14-0"></span>**2 Summary of Changes in Release R23-11**

The following concepts in [2.1.1.1](#page-14-3) - [2.1.1.4](#page-15-0) have been introduced.

R23-11 thereby adding functionality to the platform.

interaction between the two platforms.

instances on Adaptive Platform devices.

<span id="page-14-4"></span>**2.1.1.2 Service Oriented Vehicle Diagnostics**

<span id="page-14-5"></span>**2.1.1.3 Safe API for Hardware Accelerators**

previous release R22-11.

<span id="page-14-1"></span>**2.1 Concepts**

<span id="page-14-3"></span>**2.1.1.1 MACsec**

RESTful approach.

the most effective way.

• The API guidelines

• Detailed API description

<span id="page-14-2"></span>**2.1.1 Introduced Concepts**

This chapter contains a summary of changes which have been implemented since the

Several concepts affecting the Adaptive Platform have been introduced with release

Additionally one concept targets the Classic and Adaptive Platform, strengthening the

The concept part 2 includes a new explanatory document to clarify the interaction between the AUTOSAR Adaptive Platform with MKA and MACsec capable operative systems. It aims to help implementers and integrators to configure the MKA and MACsec

The concept extends the Diagnostic Manager to support an SOVD interface according

This allows the implementation of diagnostics based on the HTTPS protocol resp. the

The generic API for Safe Hardware Accelerators utilization has been introduced in the AUTOSAR Adaptive Platform. It allows to utilize the hardware for heavy algorithms in

An Explanatory document for AUTOSAR AP was provided with the following items:

15 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

to the ASAM SOVD standard beside the already existing UDS interface.

draft

• API Architecture

• Safety approach

<span id="page-15-1"></span>**2.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Platform

actually impacted specifications.

<span id="page-15-0"></span>**2.1.1.4 Tracing for Adaptive Platform**

• Explanation and Examples for AP application developers

The concept introduces a tracing approach to capture timing information of software. It provides a mechanism to specify trace points in functional clusters or applications. The trace data can be collected with tracing tools with minimal runtime overhead. The trace points are configurable at compile time and tracing can be generally enabled or disabled at runtime using the manifest. It also provides a mechanism for low level

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artifacts for the

Foundation

5

16 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Manifest **Technical Report on Operating System Tracing**

Requirements on Operating

Specification of Operating System Interface

Requirements on Execution

Specification of Execution

Specification of Log and

**Interface**

System Interface

Tracing for Adaptive Adaptive Platform

Management

Management

Requirements on Debugging, Tracing and Profiling support of AUTOSAR Components

Trace

tracing of operating system events at Kernel-Level with minimal overhead.

draft

4

**Table 2.1: Impact of Concepts**

Foundation

Adaptive Platform

Adaptive Platform draft

Adaptive Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

Requirements on Log and

Standardized M1 Models used for the Definition of

Service-Oriented Vehicle

Specification of Manifest

List of Adaptive Platform Functional Clusters

**Explanation of Safe API for hardware accelerators**

The following new specifications have been introduced via concepts:

• Specification of Raw Data Stream (UID 1098, SWS)

• Specification of Vehicle Update and Configuration Management

• Explanation of Safe API for hardware accelerators (UID 1086, EXP)

• Technical Report on Operating System Tracing Interface (UID 1083, TR)

• Explanation of MACsec and MKA Protocols implementation and configuration

In addition to the above listed new specifications, the following documents have been

17 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

**and MKA Protocols implementation and configuration guidelines**

Specification of Diagnostics

Trace

Service Oriented Vehicle

Safe API for hardware accelerators

Diagnostics

AUTOSAR Explanation of

Diagnostics Requirements on Diagnostics

MACsec **Explanation of MACsec**

The following concepts have been validated:

• Firewall for Adaptive Platform

<span id="page-16-0"></span>**2.1.3 Validated Concepts**

<span id="page-16-1"></span>**2.2 Specifications**

<span id="page-16-2"></span>**2.2.1 New Specifications**

guidelines (UID 1067)

(UID 1090, SWS):

added with R23-11:

**–** The Specification of Update and Configuration Management (UID 888) has been split. Specification items have been taken over and the prefix has been

• Requirements of Vehicle Update and Configuration Management (UID 1097, RS)

With this release, the following specifications have been moved from AUTOSAR Adap-

• Specification of Timing Extensions for Adaptive Platform (UID 968) is de-facto frozen and shall be marked as obsolete in R24-11. The content shall be merged together with the content from document Specification of Timing Extensions for Classic Platform (UID 411) to provide a unified CP/AP Timing Extensions speci-

• Guidelines for the use of the C++14 language in critical and safety-related sys-

18 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

changed from SWS\_UCM\_ to SWS\_VUCM\_

• Explanation of ARA Applications in Rust (UID 1079, EXP)

tive Platform to the AUTOSAR Foundation standard:

<span id="page-17-0"></span>**2.2.2 Migrated Specifications**

<span id="page-17-1"></span>**2.2.3 Obsolete Specifications**

fication in R24-11.

<span id="page-17-2"></span>**2.2.4 Removed Specifications**

tems (UID 839, RS)

<span id="page-17-3"></span>**2.2.5 Reworked Specifications**

• none

• none

• Explanation of Identity and Access Management (UID 1071, EXP)

The following specification has been set to status "obsolete" in this release:

The following specification has been set to status "removed" in this release:

• Specification of Identity and Access Management" (UID 900, SWS)

The following specifications have been changed fundamentally in R23-11

<span id="page-18-0"></span>**2.2.6 Moved Specification Parts**

<span id="page-18-1"></span>**2.2.7 Renamed Specifications**

<span id="page-18-2"></span>**2.2.8 Life Cycle State of Metamodel**

didate" are used within the Metamodel.

<span id="page-18-3"></span>**2.3 Release Documentation**

• none

The following specification parts have been moved to other documents in R23-11.

The life cycle of several Adaptive Platform elements in the Metamodel were kept in "draft" until release R21-11. Due to increasing market demands to keep AUTOSAR's XML schema stable, these parts of the model have been set to "valid" in release

Please be aware that according to [\[1\]](#page-4-0), only the life cycle states "valid" and "can-

19 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

The following specification has been renamed in this release:

• List of Adaptive Platform Functional Clusters (TUID 862, TR)

R22-11. This has an impact on the TPS\_Manifest specification [\[2\]](#page-4-1).

There are no major changes in the Release Documentation.

Initial release

<span id="page-19-0"></span>**3 Specification Overview**

• Release Documentation

• Methodology and Manifests

• Adaptive Foundation

• Adaptive Services

• General

**Release Documentation**

**Adaptive Foundation**

Management

Guidelines

AUTOSAR Adaptive Platform Specification Hashes

Explanation of Identity and Access

Explanation of IPsec Implementation

Explanation of MACsec and MKA Protocols implementation and configuration guidelines

Explanation of Service-Oriented

Requirements on Communication

Requirements on Identity and Access

Requirements on Operating System

Requirements on Platform Health

Specification of Communication

Specification of Execution

Requirements on Execution

Vehicle Diagnostics

Management

Management

Management

Management

Management

Management

Interface

The published specifications are divided into the clusters:

Adaptive Platform Release Overview AUTOSAR\_AP\_TR\_ReleaseOverview

Explanation of ara::com API AUTOSAR\_AP\_EXP\_ARAComAPI

Integration of DDS Security AUTOSAR\_AP\_TR\_

Requirements on Cryptography AUTOSAR\_AP\_RS\_Cryptography

Requirements on Persistency AUTOSAR\_AP\_RS\_Persistency

Specification of Cryptography AUTOSAR\_AP\_SWS\_Cryptography Specification of Diagnostics AUTOSAR\_AP\_SWS\_Diagnostics

Specification of Adaptive Platform Core AUTOSAR\_AP\_SWS\_Core

Hashes

Long Name File Name Life cycle changes

AUTOSAR\_AP\_EXP\_ IdentityAndAccessManagement

AUTOSAR\_AP\_EXP\_ IPsecImplementationGuidelines

AUTOSAR\_AP\_EXP\_SOVD

DDSSecurityIntegration

AUTOSAR\_AP\_RS\_ CommunicationManagement

AUTOSAR\_AP\_RS\_ ExecutionManagement

AUTOSAR\_AP\_RS\_

AUTOSAR\_AP\_RS\_ OperatingSystemInterface

AUTOSAR\_AP\_RS\_ PlatformHealthManagement

AUTOSAR\_AP\_SWS\_ CommunicationManagement

AUTOSAR\_AP\_SWS\_ ExecutionManagement

5

20 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

IdentityAndAccessManagement

AUTOSAR\_AP\_TR\_Specification

AUTOSAR\_AP\_EXP\_MACsec Initial release

Initial release

Initial release

Initial release

Initial release

Initial release

4

AUTOSAR\_AP\_SWS\_Firewall

ingForModeledAPdatatypes

IntrusionDetectionSystemManager

AUTOSAR\_AP\_SWS\_LanguageBind-

Long Name File Name Life cycle changes

AUTOSAR\_AP\_SWS\_

NetworkManagement

AUTOSAR\_AP\_SWS\_ OperatingSystemInterface

AUTOSAR\_AP\_SWS\_ PlatformHealthManagement

TimeSynchronization

AUTOSAR\_AP\_EXP\_ SafeAPIHardwareAccelerators

AUTOSAR\_AP\_RS\_ AutomatedDrivingInterfaces

AUTOSAR\_AP\_RS\_

SensorInterfaces

StateManagement

AUTOSAR\_AP\_SWS\_

AUTOSAR\_AP\_TR\_

AUTOSAR\_AP\_EXP\_ ParallelProcessingGuidelines

AUTOSAR\_AP\_EXP\_ ARARustApplications

AUTOSAR\_AP\_EXP\_ InterfacesGuidelines

AUTOSAR\_AP\_RS\_General

UpdateAndConfigurationManagement

UpdateAndConfigurationManagement

AUTOSAR\_AP\_SWS\_VehicleUpdate-AndConfigurationManagement

OperatingSystemTracingInterface

AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_EXP\_SWArchitecture

5

21 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

AUTOSAR\_AP\_RS\_VehicleUpdate-AndConfigurationManagement

Specification of Raw Data Stream AUTOSAR\_AP\_SWS\_RawDataStream Initial release

Specification of Log and Trace AUTOSAR\_AP\_SWS\_LogAndTrace

Specification of Persistency AUTOSAR\_AP\_SWS\_Persistency

Explanation of Sensor Interfaces AUTOSAR\_AP\_EXP\_SensorInterfaces Requirements of State Management AUTOSAR\_AP\_RS\_StateManagement

Specification of Network Management AUTOSAR\_AP\_SWS\_

Specification of Time Synchronization AUTOSAR\_AP\_SWS\_

Specification of Sensor Interfaces AUTOSAR\_AP\_SWS\_

Specification of State Management AUTOSAR\_AP\_SWS\_

Specification of Firewall for Adaptive

Specification of Intrusion Detection System Manager for Adaptive Platform

Specification of Language Binding for

Specification of Operating System

Specification of Platform Health

Explanation of Safe API for hardware

Requirements on Automated Driving

Requirements on Vehicle Update and

Requirements on Update and Configuration Management

Configuration Management

Specification of Update and Configuration Management

Tracing Interface

**General**

Platform

Design

Rust

interfaces

Specification of Vehicle Update and Configuration Management

Design guidelines for using parallel processing technologies on Adaptive

Explanation of Adaptive Platform

Explanation of Adaptive Platform

Explanation of ARA Applications in

General Requirements specific to

Guidelines for using Adaptive Platform

Software Architecture

Adaptive Platform

Technical Report on Operating System

modeled AP data types

Platform

Interface

Management

accelerators

Interfaces

**Adaptive Services**

4

AUTOSAR\_AP\_TR\_SystemTests

Long Name File Name Life cycle changes

AUTOSAR\_AP\_TR\_ FunctionalClusterList

AUTOSAR\_AP\_MOD\_ GeneralBlueprints

AUTOSAR\_AP\_RS\_ ManifestSpecification

ManifestSpecification

AUTOSAR\_AP\_TPS\_ TimingExtensions

AUTOSAR\_AP\_SWS\_PlatformTypes

**Table 3.1: Specification Overview**

22 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

Specification of Manifest AUTOSAR\_AP\_TPS\_

List of Adaptive Platform Functional

System Tests for Adaptive Platform

**Methodology and Manifests** Collection of blueprints for AUTOSAR Adaptive Platform M1 models

Requirements on Manifest

Specification of Platform Types for

Specification of Timing Extensions for

Clusters

Demonstrator

Specification

Adaptive Platform

Adaptive Platform

<span id="page-22-0"></span>**4 Remarks to Known Technical Deficiencies**

reference will bring you to the respective document:

tents.

Document UID

• 4.1.1 ISO Optionals

• 4.1.2 Sensor Control Interfaces

the run time.

and calibration.

• 4.1.3 Sensor Capabilities

angle and detection range.

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

All the ISO optionals are supported in the service definition, but the presence of an optional signal is decided during the design time. The optional signal presence is indicated by a capability vector. There is no change of optional presence during

Sensor control interfaces are not supported, e.g. actions like reset, initialization,

• The configuration of sensor capabilities is not supported, e.g. sensor opening

23 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

912 Specification of Sensor Interfaces SWS [4.1](#page-22-1) 858 Specification of Persistency SWS [4.2](#page-23-0) 851 Specification of Platform Health Management SWS [4.3](#page-23-1)

<span id="page-22-1"></span>**4.1 Specification of Sensor Interfaces (UID 912 SWS)**

AUTOSAR AP R23-11

Reference

<span id="page-23-0"></span>**4.2 Specification of Persistency (UID 858 SWS)**

been opened with ara::per::FileStorage::OpenFileWriteOnly.

supported in this document release.

sponding to old Function Group state.

the recovery might be hindered.

lease.

Although a Key-Value Storage and File Storage can be configured as write-only, the current API always allows read access. Read access is even possible when a file has

<span id="page-23-1"></span>**4.3 Specification of Platform Health Management (UID 851 SWS)**

• Interface with the Diagnostic Manager is not specified in this release.

• Health Channels (HealthChannelExternalStatus) is set to obsolete.

belongs to, that is expected to be resolved for the next release.

and the same is applied until termination of the process.

lease. See [9] for information on "PowerMode".

• Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health Channel information to an entity external to PHM or another PHM instance) is currently not

Note: It is not intended to remove this feature from AUTOSAR Adaptive Platform overall. Rather, it is an architectural question to which Functional Cluster this feature

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two Function Group states wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the Supervision Mode corre-

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on Function Group state change wherein the process under consideration continues to execute on change in Function Group state is not supported. Supervision exclusion or inclusion can be applied starting with the Function Group state in which execution of the process begins

• Currently specified mechanism of Notifying State Management on Global Supervision Status reaching state kStopped is insufficient in case of multiple failures. It could happen that the Global Supervision Status remains in state kStopped without further notification to State Management about successive failures. Thereby

• "PowerMode" dependent Supervision configuration is not supported in this re-

24 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Supervision is not supported for non-reporting processes (for information regarding what is a non-reporting process, please refer [10]). Rationale: Supervision depends on process states. Non-reporting process is not expected to report its Execution State to Execution Management. Hence, Platform Health Management cannot be informed about the necessary process states by Execution Manage-

• Handling of multiple hardware watchdog instances is up to implementation and

• State machine of Elementary Supervision Status is not specified for inter process supervisions (inter process Deadline Supervision and Logical Supervision) in this

25 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

ment.

release.

not standardized in the specification.

<span id="page-25-0"></span>**5 Release History**

The following deliverables had major changes.

Design guidelines for using parallel processing technologies

Name Specification history entry

Explanation of ARA Applications in Rust • Initial release

Explanation of Identity and Access Management • Initial release Explanation of IPsec Implementation Guidelines • No content changes

Explanation of Safe API for hardware accelerators • Initial release Explanation of Sensor Interfaces • No content changes

General Requirements specific to Adaptive Platform • Clarifications

Explanation of MACsec and MKA Protocols implementation

and configuration guidelines

Adaptive Platform Release Overview • Release Life Cycle Status: R23-11 is in Evolution, R23-11

Explanation of Adaptive Platform Design • An update of the logical architectural view and introduction

Explanation of Adaptive Platform Software Architecture • Extended the Use Case View and Runtime View with use

Explanation of Service-Oriented Vehicle Diagnostics • Update for R23-11 with alignment to supported SOVD use

5

26 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Explanation of ara::com API • CommunicationGroups is now OBSOLETE

supersedes R22-11

of protocol, safety,

change in the State • Management chapter

Client' description in

Trace chapter

Trace chapter

Management.

InterfaceGuidelines)

• Initial release

case

• Removal of Deterministic Execution

• the Execution Management chapter

• and security features illustrations in the logical view. • An overall update according to the latest specification

• Removal of obsolete 'Recovery Action' and 'Deterministic

• An update of the architecture diagram in the Log and

• An update of the architecture diagram in the Log and

cases and scenarios for the Functional Clusters Time Synchronization and Platform Health Management. • Removed Functional Cluster Identity and Access

• Removed Raw Data Stream chapters (moved to AP EXP

• Minor updates in the Architecture, Platform Health Management, Update and Configuration Management, Persistency, Identity and Access Management, Operating

System Interface and Core Types chapters • Introduction of the Raw Data Stream chapter, and its removal from the Communication Management chapter.

• Added Functional Clusters Vehicle Update and Configuration Management and Raw Data Stream.

<span id="page-25-1"></span>**5.1 Release R23-11**

on Adaptive Platform

Management, and the Raw Data Streams chapter • Overall improvement of the Execution Management, Update and Configuration Management, and Persistency

• Overall update of the State Management chapter • Removal of the Deterministic Execution Client in the

• Minor updates of Adaptive Core and Platform Health

([TR\_DDSS\_00204], [TR\_DDSS\_00005], [TR\_DDSS\_00104], [TR\_DDSS\_00202],

• Functional Cluster ucm split into ucm and vucm • Functional Cluster shwa reserved for future releases

• The right to create child processes can be configured by

[RS\_OSI\_00203], [RS\_OSI\_00206] to point to appropriate

• Added [RS\_OSI\_00210], [RS\_OSI\_00211] about tracing

• Rewrote the document according to new requirements

• RS\_PHM\_00105: Supervised Entities replaced by

• Migration of document from standard RS Update And

• Added support for standardized trace points

Execution Management chapter

Management chapters

[TR\_DDSS\_00205])

Management removed

4

chapters

Guidelines for using Adaptive Platform interfaces • Introduction of the Common Regulations, Diagnostics

Integration of DDS Security • ID format updated, model references fixed

List of Adaptive Platform Functional Clusters • Functional Cluster iam for Identity and Access

Requirements on Communication Management • Communication Groups marked as OBSOLETE

Requirements on Operating System Interface • Changed [RS\_OSI\_00201], [RS\_OSI\_00202],

Requirements on Persistency • Changed document name to include "AP"

Requirements on Platform Health Management • Added requirements RS\_PHM\_00118 and

Requirements on Update and Configuration Management • Split document with RS Vehicle Update And Configuration

5

27 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Requirements on Execution Management • Requirements for deterministic execution are set to

obsolete

integrator

support.

style

• Deterministic Client

RS\_PHM\_00119

Supervisions

Management

• Removed RS\_PHM\_00103

Configuration Management

RS\_Safety[1] requirements.

• Added handling of authentication

Methodology for Adaptive Platform • clean up in chapters 3.9, 3.10, 3.11

Requirements of State Management • No content changes Requirements on Automated Driving Interfaces • No content changes

Requirements on Cryptography • No content changes

Requirements on Identity and Access Management • No content changes Requirements on Manifest Specification • Removed requirement for

Requirements on Vehicle Update and Configuration

Management

Name Specification history entry

4

• Remove specification of

performing checked access

• Reworked usage of Access

other functional clusters

• Service 0x29 refinements

obsolete

integrator

across various C++ data types

to error handling

skeleton side

ara::core::ScaleLinearAndTexttable

• Refine specification about platform initialization

• Extend Array specification with accessor functions

• Refine specification of Future, and Promise with regards

• Make undefined behavior explicit by mandating Violations

• Rework of chapter 5 with dependencies to other modules

• Removed Raw Data Stream functionality from ara::com • Added new API for checking Subscription state on

• Added clarifications for SOME/IP-SD protocol usage

• Specified lifetime requirements for event sample data

• Added initial version from Chapter 5. Dependencies to

• The right to create child processes can be configured by

• API Refinement (ExecutionClient termination handler, remove FunctionGroup, C++ Core Guidelines compliance)

• Clarifications regarding event ordering, interaction with

• between PortPrototype and SecurityEventType.

• Harmonization of ara::com API Error Codes

• Management grants in the ara::com API

• Structural changes for better overview • Editorial changes and bugfixes

• Improved Chapter 8. API specification

• SOVD Concept Part 2 implemented

• Incorporated Quality Scope Review Findings

• Added support for standardized trace points

• Clarification of Unrecoverable State

• Introduce ContextDataProvider. • Introduce TimestampProvider.

DM, and the relationship

Specification of Adaptive Platform Core • Add specification of ara::core::MemoryResource

Specification of Communication Management • Communication Groups are now OBSOLETE

Specification of Cryptography • Improved Crypto API Functional specification in Chapter 7

Specification of Diagnostics • Document quality improvement and fixing bugs

Specification of Execution Management • Requirements for deterministic execution are set to

5

28 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Specification of Firewall for Adaptive Platform • Minor bugfixes

Specification of Intrusion Detection System Manager for

Adaptive Platform

Name Specification history entry

• Rewording of "Orthogonal" to "Outside" for better clarity

• Dependencies to other Functional Clusters • Interface for sending log messages added

• minor corrections / clarifications / editorial changes

• Removed local handling of minimumSustainedSize • Removed constraints regarding storage sync

• Formal description of dependencies to other Functional

4

Specification of Log and Trace • AP Tracing with modeled Messages incorporated

Specification of Network Management • Replaced Network Management Service Interface with

Specification of Operating System Interface • Added ARTI tracing interface and related Log messages. Specification of Persistency • Improved the clean up and the version handling during

Specification of Platform Health Management • Addition of thread safety information to PHM APIs

Specification of Sensor Interfaces • Adaption of ASAM and ADI enumerations;

Specification of State Management • Add Update and Configuration Management support to

Specification of Time Synchronization • Start of transmission of sync message updated

Specification of Update and Configuration Management • Split UCM Master into SWS Vehicle Update Configuration

5

29 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Specification of Platform Types for Adaptive Platform • No content changes Specification of Raw Data Stream • Initial release

Specification of Timing Extensions for Adaptive Platform • Editorial changes

• API Table generation completed

• Improve firewall configuration

• Several quality improvements

• Renaming of PHM security event

• Added "k" prefix to enum TypeOfSupervision • Addition of explanations and examples

• Add Network Management support to StateMachine

• Extend StartStartMachine feature of StateMachine

• List of Adaptive Platform Functional Clusters added

• Replace Network Management service Interface by C++

• Add Controller/Agent StateMachine approach

• Add UpdateAllowed service interface

• Editorial changes

C++ API

update

Clusters

• Editorials clean up;

approach

approach

API

StateMachine approach

• Application errors added

Management

• See Disclaimer note in "AP TR AdaptivePlatformReleaseOverview"

Name Specification history entry

Specification of Manifest • Improve diagnostic configuration

Specification of Language Binding for modeled AP data

types

• Initial release from split of SWS UCM document

• Vehicle dependency handling • VSM interface refactoring

4

**Table 5.1: Overview of specification release histories**

30 of 30 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Name Specification history entry

Technical Report on Operating System Tracing Interface • Initial release

System Tests for Adaptive Platform Demonstrator • Removal of DeterministicClient API

Specification of Vehicle Update and Configuration

Management