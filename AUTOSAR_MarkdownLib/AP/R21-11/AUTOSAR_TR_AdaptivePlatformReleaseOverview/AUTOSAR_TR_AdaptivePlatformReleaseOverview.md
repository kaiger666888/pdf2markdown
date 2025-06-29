Release Life Cycle Status: R21-11 is in Evolution, R21-11 supersedes R20-11

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 782

Overview

**Document Change History**

1 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

[1.5 Introduction to the Adaptive Platform](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [1.5.1 Release strategy](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5.2 Parallel validation of specification via implementation](#page-11-2) . . . . 12 [1.5.3 Specification depth](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [1.6 Content of chapters](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[2 Summary of changes](#page-14-0) 15

3 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[2.1 Release R21-11](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1 Concepts](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1.1 Introduced Concepts](#page-14-3) . . . . . . . . . . . . . . . . . . 15 [2.1.1.2 Impact of Concepts](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [2.1.1.3 Validated Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [2.1.2 Specifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.1.2.1 New Specifications](#page-16-2) . . . . . . . . . . . . . . . . . . . 17 [2.1.2.2 Migrated Specifications](#page-16-3) . . . . . . . . . . . . . . . . 17 [2.1.2.3 Obsolete Specifications](#page-16-4) . . . . . . . . . . . . . . . . 17 [2.1.2.4 Removed Specifications](#page-17-0) . . . . . . . . . . . . . . . . 18 [2.1.2.5 Reworked Specifications](#page-17-1) . . . . . . . . . . . . . . . . 18 [2.1.2.6 Moved Specification parts](#page-17-2) . . . . . . . . . . . . . . . 18 [2.1.2.7 Renamed Specifications](#page-17-3) . . . . . . . . . . . . . . . . 18 [2.1.3 Release Documentation](#page-17-4) . . . . . . . . . . . . . . . . . . . . . 18

[internal AUTOSAR releases](#page-10-1) . . . . . . . . . . . . . . . . . . 11

[valid AUTOSAR releases](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[2.2 History information in AUTOSAR](#page-17-5) . . . . . . . . . . . . . . . . . . . . . 18

[3 Specification overview](#page-19-0) 20

[4 Remarks to known technical deficiencies](#page-22-0) 23

[5 Release history](#page-25-0) 26

4 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[5.1 Release R21-11](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[4.1 Specification of Communication Management \(UID 717, SWS\)](#page-22-1) . . . . 23 [4.2 Specification of Execution Management \(UID 721, SWS\)](#page-23-0) . . . . . . . . 24 [4.3 Explanation of ara::com API \(UID 846, EXP\)](#page-23-1) . . . . . . . . . . . . . . . 24 [4.4 Specification of Platform Health Management \(UID 851, SWS\)](#page-23-2) . . . . 24 [4.5 Specification of Persistency \(UID 858, SWS\)](#page-24-0) . . . . . . . . . . . . . . . 25

5 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**References**

<span id="page-5-0"></span>**1 Introduction**

release R21-11.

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

6 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

7 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

8 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

This release of the Adaptive Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g. R20-11

AUTOSAR additionally maintains an internal release number for different purposes

The internal release number is used for all platforms and follows up on the Classic Platform release number. In Adaptive Platform this is newly introduced. In Foundation

A mapping list between Platform Releases and corresponding internal release num-

9 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

this leads to a discontinuation of the former numbering pattern (e.g. R1.5.0).

<span id="page-8-0"></span>**1.3.5 Dependencies to other Standards**

and the Classic Platform

<span id="page-8-2"></span>**1.4.1 Platform release number**

for the November 2020 release.

<span id="page-8-3"></span>**1.4.2 Internal release number**

respective specifications.

• defines protocols implemented by Adaptive Platform

features of the Adaptive Platform are derived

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

10 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

11 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0

Schema Version AUTOSAR release

<span id="page-11-0"></span>**1.5 Introduction to the Adaptive Platform**

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high speed

The Adaptive Platform differs in a number of aspects from the standardization ap-

The Adaptive Platform has changed its life cycle state to "Evolution" according to AUTOSAR's life cycle model for its standards (as depicted in chapter [1.4.3\)](#page-9-0). Since R19-11, AUTOSAR releases the Adaptive Platform together with the Classic Platform and Foundation in a yearly cycle. The life cycle state "Evolution" implies that users of the Adaptive Platform have a guarantee on backward compatibility for certain parts of the specifications. The differentiation is handled by the life cycle state of the require-

The Adaptive Platform is partially validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. The Demonstrator release is available to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Adaptive Platform Demonstrator is an exemplary implementation of the Adaptive Platform specifications. All further usage based on the Demonstrator (e.g. in production) will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the Development Agree-

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the

12 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

quality assurance significantly to ensure the quality criteria given by the project.

• Parallel validation of specification via software implementation

• Specification of functional clusters instead of modules

ments and specification items according to chapter [1.4.4.](#page-10-0)

<span id="page-11-2"></span>**1.5.2 Parallel validation of specification via implementation**

AUTOSAR\_00048 R19-11 AUTOSAR\_00049 R20-11 AUTOSAR\_00050 R21-11

on-board and off-board communication.

proach of the Classic Platform:

<span id="page-11-1"></span>**1.5.1 Release strategy**

ment.

The Demonstrator comes with traceability up to the specifications to document the

Additionally AUTOSAR develops System Test specifications and implementation to support the test of the demonstrator implementation against the AUTOSAR require-

**Figure 1.3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy, the Adaptive

13 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

validation aspect.

<span id="page-12-0"></span>**1.5.3 Specification depth**

<span id="page-12-1"></span>**1.6 Content of chapters**

This document is structured as follows:

Platform and its standardization approach.

ments. These tests are also part of the release.

• Chapter [2](#page-14-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-19-0) contains the overview of specifications comprising the release R21-11. This chapter is structured according to the clusters of AUTOSAR release R21-11.

• Chapter [5](#page-25-0) contains the detailed release history of all released specifications.

14 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Chapter [4](#page-22-0) contains remarks about known technical deficiencies.

Adaptive Platform.

<span id="page-14-0"></span>**2 Summary of changes**

interaction between the two platforms.

<span id="page-14-3"></span>**2.1.1.1 Introduced Concepts**

<span id="page-14-4"></span>**2.1.1.1.1 Mode Dependent Configuration**

R21-11 thereby adding functionality to the platform.

and DDS Enhanced Discovery) or safety (E2E for Fields).

The following concepts in [2.1.1.1.1](#page-14-4) - [2.1.1.1.4](#page-15-1) have been introduced.

previous release R20-11.

<span id="page-14-1"></span>**2.1 Release R21-11**

<span id="page-14-2"></span>**2.1.1 Concepts**

Function Group States.

"Mode Dependent Supervision".

particular mode.

pervision".

This chapter contains a summary of changes which have been implemented since the

Several concepts affecting the Adaptive Platform have been introduced with release

Those concepts are e.g. related to the communication protocol DDS (DDS Security

Additionally one concept targets the Classic and Adaptive Platform, strengthening the

This concept provides the facility to configure Mode Dependent Supervision (Alive Supervision, Deadline Supervision and Logical Supervision). The modes are derived from

Note: It is also possible to disable Supervision of a Supervised Entity Instance in a

Additionally, this concept provides "Failed Reference Cycles Tolerance" per "Alive Supervision". Earlier, "Failed Reference Cycles Tolerance" was available per "Local Su-

The concept is applicable for "Adaptive Platform" only. "Classic Platform" already has

**2.1.1.1.2 DDS Security in Communications Management DDS Network Binding**

The concept achieves distributed security capabilities in the context of and Identity and Access Management, through specific DDS Security standard mappings in the DDS

15 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Network Binding of Communications Management Functional Cluster.

draft

**2.1.1.1.3 DDS Enhanced Discovery**

fields and the notification of subscriber applications.

<span id="page-15-1"></span>**2.1.1.1.4 E2E For Fields**

<span id="page-15-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

Mode Dependent Configuration

DDS Security in Communications

Binding

Management DDS Network

actually impacted specifications.

scalable.

This concept improves the DDS Network Binding functional specification and related meta-model packages to make service instance discovery more flexible, efficient and

This concept extends the E2E protection to fields, the publisher subscriber pattern of AUTOSAR applications. The E2E protection is applied to Getter/Setter functions of

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• Specifications in *italic* font are affected indirectly as they provide artifacts for the

5

16 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Foundation

Adaptive Platform

Adaptive Platform draft

Adaptive Platform draft

Foundation draft

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Health

Requirements on Health

Specification of Platform Health Management Specification of Manifest

Requirements on Platform Health Management

Specification of Manifest

**Integration of DDS**

Specification of Communication Management

Specification of Communication Management

Source

Monitoring

Monitoring

**Security**

DDS Enhanced Discovery Specification of Manifest

E2E For Fields Explanation of Diagram

4

**Table 2.1: Impact of Concepts**

In addition to the above listed new specifications, the following documents have been

• Specification of Language Binding for modeled AP data types (UID 994, SWS)

With this release, the following specifications have been moved from AUTOSAR Adap-

17 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The following specification has been set to status "obsolete" in this release:

• Specification of RESTful Communication (UID 876, SWS)

Classic Platform

Adaptive Platform

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of Module E2E

The following new specifications have been introduced via concepts:

• Integration of DDS Security (UID 1027, TR)

tive Platform to the AUTOSAR Foundation standard:

Transformer

<span id="page-16-0"></span>**2.1.1.3 Validated Concepts**

• 10BASE-T1S (Part 1)

<span id="page-16-2"></span>**2.1.2.1 New Specifications**

<span id="page-16-3"></span>**2.1.2.2 Migrated Specifications**

<span id="page-16-4"></span>**2.1.2.3 Obsolete Specifications**

<span id="page-16-1"></span>**2.1.2 Specifications**

added with R21-11:

• none

The following concept has been validated:

Specification of Communication Management

<span id="page-17-0"></span>**2.1.2.4 Removed Specifications**

<span id="page-17-1"></span>**2.1.2.5 Reworked Specifications**

<span id="page-17-2"></span>**2.1.2.6 Moved Specification parts**

<span id="page-17-3"></span>**2.1.2.7 Renamed Specifications**

<span id="page-17-4"></span>**2.1.3 Release Documentation**

• none

• none

• none

11.

The following specification has been set to status "removed" in this release:

The following specifications have been changed fundamentally in R21-11

The following specification has been renamed in this release:

There are no major changes in the Release Documentation.

<span id="page-17-5"></span>**2.2 History information in AUTOSAR**

• (UID 888) AUTOSAR\_SWS\_UpdateAndConfigManagement to AUTOSAR\_SWS\_UpdateAndConfigurationManagement

• (UID 887) AUTOSAR\_RS\_UpdateAndConfigManagement to AUTOSAR\_RS\_UpdateAndConfigurationManagement

The following diagram shows the location of documentation of changes.

The Change Documentation is also available for Adaptive Platform since release R20-

18 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The following specification parts have been moved to other documents in R21-11.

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

19 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

Initial release

<span id="page-19-0"></span>**3 Specification overview**

• Release Documentation

• Methodology and Manifests

• Adaptive Foundation

• Adaptive Services

• General

**Release Documentation**

AUTOSAR Adaptive Platform Specification Hashes

Explanation of IPsec Implementation

Requirements on Communication

Requirements on Identity and Access

Requirements on Operating System

Requirements on Platform Health

Specification of Communication

Requirements on Security Management for Adaptive Platform

Specification of Execution

Specification of Identity and Access

Requirements on Execution

**Adaptive Foundation**

Guidelines

Management

Management

Management

Management

Management

Management

Management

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

AUTOSAR\_RS\_

AUTOSAR\_RS\_ ExecutionManagement

AUTOSAR\_RS\_

AUTOSAR\_RS\_ OperatingSystemInterface

AUTOSAR\_RS\_

DDSSecurityIntegration

CommunicationManagement

IdentityAndAccessManagement

PlatformHealthManagement

CommunicationManagement

IdentityAndAccessManagement 5

20 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AdaptivePlatformCore

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ ExecutionManagement

AUTOSAR\_SWS\_

AUTOSAR\_RS\_SecurityManagement

SpecificationHashes

AUTOSAR\_TR\_AdaptivePlatform

IPsecImplementationGuidelines

Initial release

obsolete

4

AUTOSAR\_SWS\_AdaptiveIntrusion-

AUTOSAR\_SWS\_LanguageBinding-

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ OperatingSystemInterface

AUTOSAR\_SWS\_ PlatformHealthManagement

AUTOSAR\_SWS\_ RESTfulCommunication

TimeSynchronization

AUTOSAR\_RS\_

AUTOSAR\_RS\_

NetworkManagement

AUTOSAR\_SWS\_

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_ SWArchitecturalDecisions

ParallelProcessingGuidelines

AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_EXP\_SWArchitecture

FunctionalClusterShortnames

AdaptivePlatformInterfacesGuidelines

AdaptivePlatformGeneralBlueprints 5

21 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AdaptivePlatformSystemTests

AUTOSAR\_RS\_CPP14Guidelines obsolete

AUTOSAR\_RS\_General

AUTOSAR\_EXP\_

AUTOSAR\_MOD\_

AutomatedDrivingInterfaces

UpdateAndConfigurationManagement

UpdateAndConfigurationManagement

Specification of Log and Trace AUTOSAR\_SWS\_LogAndTrace

Specification of Persistency AUTOSAR\_SWS\_Persistency

Explanation of Sensor Interfaces AUTOSAR\_EXP\_SensorInterfaces Requirements of State Management AUTOSAR\_RS\_StateManagement

Specification of Sensor Interfaces AUTOSAR\_SWS\_SensorInterfaces Specification of State Management AUTOSAR\_SWS\_StateManagement

Explanation of Safety Overview AUTOSAR\_EXP\_SafetyOverview

Functional Cluster Shortnames AUTOSAR\_TR\_

System Tests of Adaptive Platform AUTOSAR\_TR\_

Specification of Time Synchronization AUTOSAR\_SWS\_

Specification of Network Management AUTOSAR\_SWS\_

DetectionSystemManager

ForModeledAPdatatypes

Specification of Intrusion Detection System Manager for Adaptive Platform

Specification of Language Binding for

Specification of Operating System

Specification of Platform Health

Requirements on Automated Driving

Requirements on Update and Configuration Management

Specification of Update and Configuration Management

Design guidelines for using parallel processing technologies on Adaptive

Explanation of Adaptive Platform

Explanation of Adaptive Platform Software Architectural Decisions

Explanation of Adaptive Platform

General Requirements specific to

Guidelines for the use of the C++14 language in critical and safety-related

Guidelines for using Adaptive Platform

**Methodology and Manifests** Collection of blueprints for AUTOSAR Adaptive Platform M1 models

Software Architecture

Adaptive Platform

systems

interfaces

Specification of RESTful Communication

**Adaptive Services**

Interfaces

**General**

Platform

Design

modeled AP data types

Interface

Management

4

AUTOSAR\_RS\_ManifestSpecification

AdaptivePlatformTimingExtensions **Table 3.1: Specification Overview**

22 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_ AdaptivePlatformTypes

AUTOSAR\_TPS\_

Methodology for Adaptive Platform AUTOSAR\_TR\_AdaptiveMethodology

Specification of Manifest AUTOSAR\_TPS\_ManifestSpecification

Requirements on Manifest

Specification of Platform Types for

Specification of Timing Extension for

Specification

Adaptive Platform

Adaptive Platform

<span id="page-22-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

tents.

Document UID

code:

ment:

• Local Buffer Overruns

described in chapter 7.3.1 and 7.2.1.

• Optional method arguments

serialization principle described in [5] and [6] apply:

support the existence of optional method arguments.c

• E2E protection of ServiceInterface.triggers

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

<span id="page-22-1"></span>**4.1 Specification of Communication Management (UID 717, SWS)**

The current version of this document is missing some functionality which is not standardized and specified within the SWS Communication Management document but described in Explanation of ara::com API [1] and implemented in the demonstrator

Currently it is not specified what happens if local buffers are full because the application

The general limitations regarding E2E protection and the detectable failure modes are described in [4]. Additional, platform specific limitations regarding E2E protection are

The following limitations regarding optionality introduced with the Tag-Length-Value

[SWS\_CM\_CONSTR\_00001]DRAFT Communication Management does currently not

In addition the following features are not supported in the current version of this docu-

23 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

accesses data slower than they are received over the network.

 Specification of Communication Management SWS [4.1](#page-22-1) Specification of Execution Management SWS [4.2](#page-23-0) Explanation of ara::com API EXP [4.3](#page-23-1) Specification of Platform Health Management SWS [4.4](#page-23-2) Specification of Persistency SWS [4.5](#page-24-0)

AUTOSAR AP R21-11

Reference

<span id="page-23-0"></span>**4.2 Specification of Execution Management (UID 721, SWS)**

• The following topics need to be addressed in the upcoming releases:

**–** Error handling in Deterministic Client to be described

this document but is not fully specified in this release.

Software Lockstep will be specified in a later release.

to give more details on the state machine

<span id="page-23-1"></span>**4.3 Explanation of ara::com API (UID 846, EXP)**

currently not supported in this document release.

is not fully supported in this document release.

pool

in the next release

lease.

• The functionality "Resource Limitation" and "Fault Tolerance" is mentioned within

• Section 7.6.4 describes synchronization requirements for redundant deterministic execution that were required but not elaborated in 7.6.2. The interface of using communication APIs other than ara::com is not in the scope of the specification. We focus on the single domain synchronization for the current release, i.e. the redundant deterministic execution is in the same OS or ECU. The models and configuration for deterministic synchronization and the details of interaction with

**–** Further enhancements of chapter 7.6.3.1 Control of Cyclic Executions need

**–** Explanations to be given how GetRandom() shall determine if a process is executed redundantly within runnable objects being processed by a worker

The document is currently under major rework and will be replaced with a new version

<span id="page-23-2"></span>**4.4 Specification of Platform Health Management (UID 851, SWS)**

• Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health Channel information to an entity external to PHM or another PHM instance) is

• Platform Health Management configuration related to Supervision Modes

• Health Channels (HealthChannelExternalStatus) are set to obsolete. They are

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

24 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Interface with the Diagnostic Manager is not specified in this release.

expected to be introduced at State Management in the next release.

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two Function Group states wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the Supervision Mode corre-

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on Function Group state change wherein the process under consideration continues to execute on change in Function Group state is not supported. Supervision exclusion or inclusion can be applied starting with the Function Group state in which execution of the process begins

• Currently specified mechanism of Notifying State Management on Global Supervision Status reaching state kStopped is insufficient in case of multiple failures. It could happen that the Global Supervision Status remains in state kStopped without further notification to State Management about successive failures. Thereby

• "PowerMode" dependent Supervision configuration is not supported in this re-

• Exact point in time at which Alive Supervision is to be started and stopped is not

Although a Key-Value Storage and File Storage can be configured as writeonly, the current API always allows read access. Read access is even possible when a file has been opened with ara::per::FileStorage::OpenFileWriteOnly.

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter FunctionalSpecification describes some behavior informally that should

25 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

sponding to old Function Group state.

the recovery might be hindered.

yet specified.

this term.

"implementation-defined".

rather be given as specification items.

and the same is applied until termination of the process.

lease. See [9] for information on "PowerMode".

<span id="page-24-0"></span>**4.5 Specification of Persistency (UID 858, SWS)**

R21-11 supersedes R20-11

Management) chapter

in the PHM chapter

their interactions

R21-11

Block View.

Failure)

Manager

• No content changes (only converted to LaTex)

• Introduction of a IDSM (Intrusion Detection System

• Introduction of SHM (System Health Management)

• Refreshed contents in the Persistency chapter • Refreshed UCM and SM contents with regard to

• Minor updates in the Exection Management, Diagnostics, Time Sychronization

• Added architectural decisions made for release

• Updated the list of affected functional clusters

• Added functional cluster Adaptive Intrusion

• Added section for clarification of diagnostic

document is going to be released in R22-11.

• chapter 4.2: remove malfunction, keep failure only • rename abbreviation AP-HA to TLF (Top Level

• New Functional Cluster: Intrusion Detection System

• update table 5.2: Feature -> Use-Case • update table 5.2: Malfunction -> Failure

• remove hazard from table title • remove references to ara:res

communication removed

• Editorial changes in cluster titles

Detection System Manager

deployment options

functional clusters and interfaces in the Building

• Removed functional cluster RESTful Communication

<span id="page-25-0"></span>**5 Release history**

<span id="page-25-1"></span>**5.1 Release R21-11**

on Adaptive Platform

Decisions

Design guidelines for using parallel processing technologies

Explanation of Adaptive Platform Software Architectural

Name Specification history entry

Explanation of Adaptive Platform Design • Removal of the REST chapter

Adaptive Platform Release Overview • Release Life Cycle Status: R21-11 is in Evolution,

Explanation of Adaptive Platform Software Architecture • Applied a more fine-grained description schema for

Explanation of ara::com API • No changes. Fully reworked version of this

Explanation of Sensor Interfaces • Add the reference to ISO 23150:2021

Functional Cluster Shortnames • Functional Cluster shortname rest for RESTful

5

26 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Explanation of Safety Overview • updates in chapters 4 and 5, tables 4.1, 4.2, 5.2, 5.1

Explanation of IPsec Implementation Guidelines • No content changes

• More design guidelines added

• Added the obsolete statement

vendor-specific use

• the sub-namespace ::internal is reserved for

• Minor updates in the Persistency chapter

• Introduced top-down and bottom-up usage

description, task and artifact names etc.

• Add the reference to ISO 23150:2021

• Removed RESTful communication

• RS\_CRYPTO\_02001 • RS\_CRYPTO\_02003 • RS\_CRYPTO\_02003 • RS\_CRYPTO\_02004 • RS\_CRYPTO\_02008 • RS\_CRYPTO\_02009 • RS\_CRYPTO\_02106 • RS\_CRYPTO\_02113

• RS\_CRYPTO\_02209

• Removed support of removal of persistent data • Harmonized names between SWS and RS • Improved formal aspects of requirements

Updated (req. text):

data

• spec.items kept their ID and semantics but have been heavily reworked as per updated methodology

Platform, starting with the big picture of the work flow to give an overall view of the methodology flow.

4

Guidelines for using Adaptive Platform interfaces • A new chapter "Common Regulations" added

Methodology for Adaptive Platform • New description of the Use Cases for the Adaptive

Requirements of State Management • Requirements from RS-Safety considered Requirements on Automated Driving Interfaces • Add LC-State Draft for all requirements;

•

scenarios

Name Specification history entry

Integration of DDS Security • Initial release

Requirements on Communication Management • Editorial changes

Requirements on Cryptography Updated (upward traceability):

Requirements on Execution Management • Added: RS\_EM\_00015 Requirements on Identity and Access Management • No content changes

Requirements on Operating System Interface • Added RS\_OSI\_00209

Requirements on Manifest Specification • Removed requirement for REST

Requirements on Persistency • Re-introduced support of finalization of persistent

5

27 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Guidelines for the use of the C++14 language in critical and

safety-related systems

General Requirements specific to Adaptive Platform • Guidance on error handling added

RS\_PHM\_09240, RS\_PHM\_09241 (moved from

RS\_UpdateAndConfigurationManagement

• Add specifications for ScaleLinearAndTexttable, taken over from SWS\_CommunicationManagement

• Adapt some APIs to C++14's enhanced capabilities • Align Span with std::span from the C++20 standard

• Reduce requirements imposed on handling

• Rename document into 'Adaptive Platform Core'

• Added E2E communication protection for Fields

• Added new ServiceInterface element Trigger • Extend DDS Serialization of Payload chapter • Extend DDS Network binding chapter • Added Signal-Based Static Network binding • \* Added Freshness Value Management (FVM) • \* Minor vocabulary improvements and bugfixes

• Improved traceability between chapters 7 and 8

• Incorporated Quality Scope Review Findings • Introduced UDS service 29 Introduced Event

• ara::exec::StateClient API updated (constructor

• Invalid state transitions identified and handling

• ara::exec::-DeterministicClient API and behaviour

Combination in chapter 7

• Added E2E profile P44m and P08m

4

FO)

Violations

testability

termination

defined

clarified

• Initial release

token removed)

• No content changes

RawDataStreams

• Removed RS\_PHM\_00110 • Cleanup of requirement trace

• Document Conventions added

• Refine scope of ara::core::Initialize

Requirements on Platform Health Management • Added RS\_PHM\_09255, RS\_PHM\_09257,

Specification of Adaptive Platform Core • Add spec items for error handling definitions

Specification of Communication Management • Specified use cases and endpoint configuration for

Specification of Cryptography • Reworked SWS items in chapter 7 to improve

Specification of Diagnostics • Document quality improvement and fixing bugs

Specification of Execution Management • Clarified handling of unexpected Process

5

28 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Identity and Access Management • No content changes

Specification of Intrusion Detection System Manager for

Specification of Language Binding for modeled AP data

Adaptive Platform

types

Name Specification history entry

Requirements on Update and Configuration Management • Renamed to

Requirements on Security Management for Adaptive

Platform

• Provided a logmode to logchannel mapping

• Header files, c++ syntax errors clean-up • Validation sets, typos and up-traces updates

• Rework of signal-to-service conversion • Rework of raw data stream configuration

• minor corrections / clarifications / editorial changes

• Improved configuration of storage location and

• Removed retry after failed notification to State

• Removed GetLocalSupervisionStatus() and GetGlobalSupervisionStatus() APIs from

Foundation SWS\_HealthMonitoring

• Introduction of PhmErrorDomain • Introduction of WatchdogInterface

such that typeEmitter is set to FUNDAMENTAL\_TYPE.

• Set document status to obsolete.

• Add the reference to ISO 23150:2021

• Added Determination of Supervision Status from

• Added Mode Dependent Configuration Concept • Alignment of Enumeration Literal Indices of SupervisionStatus with Classic Platform WdgM

• Rework of diagnostic mapping

• kNotInitialized was removed

SupervisedEntity class

• Deleted move constructors/operators

• Removed chapter 10

behavior

versioning

Management

types

23150:2021;

configuration possibility

4

Specification of Log and Trace • Removed useless exceptionalsafety elements

Specification of Persistency • Clarified and extended specification of Persistency

Specification of Platform Types for Adaptive Platform • Updated the xml representation of bool and float

Specification of Sensor Interfaces • Update the service interface according to ISO

5

29 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of RESTful Communication • R21-11 APD Release

Name Specification history entry

Specification of Manifest • Removal of REST support

Specification of Network Management • Several quality improvements

Specification of Platform Health Management • Health Channels are set to obsolete

Specification of Operating System Interface • Uptrace update

• Added new error codes in Interface towards Update

• Fixed error handling in Interface towards Update

• Removed timeout supervision for update session • Removed items regarding LastResetCause in Interface towards Diagnostic Management • Added references from chapter 7 to chapter 9

• Chapter "9 Sequence diagrams" temporarily deleted

• Review findings (terminology, typos, etc.) resolved

SWS\_UpdateAndConfigurationManagement

• Added new sections for Health Management and

• Vehicle State Manager API detailing

identifier numbers to make the number unique and indicated correct status by setting it to DRAFT

And Configuration Management

And Configuration Management

And Configuration Management

for clean-up purposes • Uptraces updated

• Corrected spelling errors

• UCM errors ordering

State Management • Removed REST test cases

4

Specification of State Management • Updated method name in Interface towards Update

Specification of Timing Extension for Adaptive Platform • Corrected specification item numbers and constraint

System Tests of Adaptive Platform • Added test cases for LT, E2E and CRYPTO

30 of 30 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Time Synchronization • Document clean-up, Title changed

Name Specification history entry

Specification of Update and Configuration Management • Renamed to