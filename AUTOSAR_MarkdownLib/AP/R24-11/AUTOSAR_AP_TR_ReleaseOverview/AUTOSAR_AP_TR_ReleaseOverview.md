• Release Life Cycle Status: R24-11 is in Evolution, R24-11 supersedes R23-11

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 782

Overview

**Document Change History**

1 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[1.1 Scope of This Document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Terminology and Licenses](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Terminology Statement](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.2 Usage of W3C XML Schema](#page-5-4) . . . . . . . . . . . . . . . . . . . 6 [1.3 AUTOSAR Standards](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.1 Introduction](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.2 Definition](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [1.3.3 Overview of AUTOSAR's Standards](#page-7-0) . . . . . . . . . . . . . . . 8 [1.3.3.1 Adaptive Platform](#page-7-1) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.2 Classic Platform](#page-7-2) . . . . . . . . . . . . . . . . . . . . . 8 [1.3.3.3 Foundation](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.3.4 Dependencies Between Standards](#page-7-4) . . . . . . . . . . . . . . . . 8 [1.3.5 Dependencies to Other Standards](#page-8-0) . . . . . . . . . . . . . . . . 9 [1.4 Release Numbering and Life Cycle](#page-8-1) . . . . . . . . . . . . . . . . . . . . . 9 [1.4.1 Release Life Cycle of a Major Release](#page-8-2) . . . . . . . . . . . . . 9 [1.4.2 Life Cycle States of Specification Items and Requirements](#page-9-0) . . 10 [1.4.3 Platform Release Number](#page-9-1) . . . . . . . . . . . . . . . . . . . . 10 [1.4.4 Internal Release Number](#page-10-0) . . . . . . . . . . . . . . . . . . . . . 11

[1.4.5 Overview of AUTOSAR Releases and Corresponding](#page-10-1)

[1.5 Introduction to the Adaptive Platform](#page-11-0) . . . . . . . . . . . . . . . . . . . . 12 [1.5.1 Specification Depth](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5.2 Release Strategy](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.5.3 Adaptive Platform Stabilization](#page-12-0) . . . . . . . . . . . . . . . . . . 13 [1.5.4 Parallel Validation of Specification via Implementation](#page-13-0) . . . . . 14 [1.6 Content of Chapters](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[2 Summary of Changes in Release R24-11](#page-15-0) 16

3 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

[2.1 Concepts](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.1.1 Introduced Concepts](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [2.1.1.1 Automotive API](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . 16 [2.1.1.2 Safe API for Hardware Accelerators](#page-15-4) . . . . . . . . . . 16 [2.1.1.3 Adaptive Platform Machine Configuration](#page-15-5) . . . . . . . 16 [2.1.1.4 DDS Protocols](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [2.1.1.5 Deterministic Communication with TSN](#page-16-1) . . . . . . . . 17 [2.1.2 Impact of Concepts](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.1.3 Validated Concepts](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.2 Specifications](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.2.1 New Specifications](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.2.2 Migrated Specifications](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . 19 [2.2.3 Obsolete Specifications](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [2.2.4 Removed Specifications](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . 20 [2.2.5 Reworked Specifications](#page-19-2) . . . . . . . . . . . . . . . . . . . . . 20

[AUTOSAR Schema Versions](#page-10-1) . . . . . . . . . . . . . . . . . . . 11

**Contents**

[2.2.6 Moved Specification Parts](#page-19-3) . . . . . . . . . . . . . . . . . . . . . 20 [2.2.7 Renamed Specifications](#page-19-4) . . . . . . . . . . . . . . . . . . . . . 20 [2.2.8 Life Cycle State of Metamodel](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [2.3 Release Documentation](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[3 Specification Overview](#page-21-0) 22

[4 Remarks to Known Technical Deficiencies](#page-24-0) 25

[5 Release History](#page-27-0) 28

4 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

[5.1 Release R24-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[4.1 Specification of Network Management](#page-24-1) . . . . . . . . . . . . . . . . . . . 25 [4.2 Specification of Persistency](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [4.3 Specification of Platform Health Management](#page-24-3) . . . . . . . . . . . . . . . 25 [4.4 Specification of Adaptive Platform Core](#page-25-0) . . . . . . . . . . . . . . . . . . 26 [4.5 Specification of Time Synchronization](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [4.6 Specification of Diagnostics](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [4.7 Specification of Intrusion Detection System Manager for Adaptive Platform2](#page-26-2)7

**References**

<span id="page-4-0"></span>[1] Requirements on Manifest Specification

<span id="page-4-1"></span>[2] Standardization Template

AUTOSAR\_AP\_RS\_ManifestSpecification

AUTOSAR\_FO\_TPS\_StandardizationTemplate

5 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

<span id="page-5-0"></span>**1 Introduction**

release R24-11.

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

6 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

isting specifications have to be reviewed and updated in parallel.

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g., ARXML, UML models, XML

7 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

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

Each release of Classic and Adaptive Platform relies on a dedicated version of Foun-

8 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Standard Abbreviation

Adaptive Platform AP Classic Platform CP Foundation FO

<span id="page-7-1"></span>**1.3.3.1 Adaptive Platform**

<span id="page-7-2"></span>**1.3.3.2 Classic Platform**

and safety constraints.

<span id="page-7-3"></span>**1.3.3.3 Foundation**

AUTOSAR platforms.

compatibility between

• Classic- and Adaptive Platform

<span id="page-7-4"></span>**1.3.4 Dependencies Between Standards**

• Non-AUTOSAR platforms to AUTOSAR platforms.

dation. The specific dependency is documented in chapter [1.4.5.](#page-10-1)

tonomous driving.

**Foundation**

**Figure 1.1: Dependencies of AUTOSAR standards**

This release of the Adaptive Platform depends on the standard Foundation in release

• contains the project objectives and the common requirements from which the

• contains common specification parts which apply to both, the Adaptive Platform

These dependencies are refined in the trace information of the requirements in the

Each major release goes through four consecutive steps within its life cycle (examples

1. Development: Between start of life cycle and the initial release (e.g., R4.0.1)

2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new content is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g., R3.2.2) is provided

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e., up-

9 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

<span id="page-8-0"></span>**1.3.5 Dependencies to Other Standards**

and the Classic Platform

respective specifications.

• defines protocols implemented by Adaptive Platform

features of the Adaptive Platform are derived

<span id="page-8-1"></span>**1.4 Release Numbering and Life Cycle**

based on the internal release numbering scheme):

and/or revisions (e.g., R4.0.2, R4.1.1)

dates of the list of known issues until end of life cycle.

<span id="page-8-2"></span>**1.4.1 Release Life Cycle of a Major Release**

R24-11, which

**Classic Platform Adaptive Platform**

**Major Release Minor Release Revisions Issue Notice**

Development Evolution Maintenance Issue Notice

Bug fixes Bug fixes List of known issues

Maturity level

Backward compatible extensions

<span id="page-9-0"></span>**1.4.2 Life Cycle States of Specification Items and Requirements**

**e.g. Rel. 4.0.1 e.g. Rel. 4.2.1 e.g. Rel. 4.2.2 t Corresponding internal** 

**Figure 1.2: Life cycle model of AUTOSAR standards**

The life cycle state of a specification item is found after the specification item ID sur-

**VALID** This indicates that the related entity is a valid part of the document. This is

**DRAFT** This indicates that the related entity is newly introduced but still experimental.

**OBSOLETE** This indicates that the related entity is subject to be removed in one of

The life cycle state of a requirement is found in the attribute "Status". The states are

AUTOSAR applies a four-digit numbering scheme Ryy-mm to identify releases. The identifiers "yy" and "mm" depict the year and month of the release date, e.g., R20-11

10 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

the default and also applies if no dedicated life cycle status is annotated for the

This information is published but is subject to change without backward compati-

Non-backward compatible extensions Backward compatible extensions Bug fixes

rounded by curly brackets. The states are:

the same as the specification item states.

<span id="page-9-1"></span>**1.4.3 Platform Release Number**

for the November 2020 release.

the following releases without further notice.

related entity.

bility guarantee.

**release number**

AUTOSAR AP R24-11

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

11 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

versions and the corresponding platform releases they can be used for.

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

releases are mentioned for the sake of completeness.

therefore come along with one schema version.

patibly. Draft specification parts may be changed backward incompatibly.

this leads to a discontinuation of the former numbering pattern (e.g., R1.5.0).

Schema Version Platform release Internal release number

According to the release life cycle of AUTOSAR the release R24-11 is a minor release.

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high speed

The Adaptive Platform differs in a number of aspects from the standardization ap-

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

The Adaptive Platform has changed its life cycle state to "Evolution" according to AUTOSAR's life cycle model for its standards (as depicted in chapter [1.4.1\)](#page-8-2). Since R19-11, AUTOSAR releases the Adaptive Platform together with the Classic Platform and Foundation in a yearly cycle. The life cycle state "Evolution" implies that users of the Adaptive Platform have a guarantee on backward compatibility for certain parts of the specifications. The differentiation is handled by the life cycle state of the require-

12 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Parallel validation of specification via software implementation

• Specification of functional clusters instead of modules

ments and specification items according to chapter [1.4.2.](#page-9-0)

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0 AUTOSAR\_00050 R21-11 R4.7.0 AUTOSAR\_00051 R22-11 R4.8.0 AUTOSAR\_00052 R23-11 R4.9.0 **AUTOSAR\_00053 R24-11 R4.10.0**

<span id="page-11-0"></span>**1.5 Introduction to the Adaptive Platform**

on-board and off-board communication.

proach of the Classic Platform:

<span id="page-11-1"></span>**1.5.1 Specification Depth**

<span id="page-11-2"></span>**1.5.2 Release Strategy**

<span id="page-12-0"></span>**1.5.3 Adaptive Platform Stabilization**

dors

patible changes. To name a few:

can find details in chapter [4.](#page-24-0)

safety)

AUTOSAR sees the market need to have interfaces to the applications that are stable throughout the different releases of AUTOSAR. Therefore, AUTOSAR decided to

• Achieve a stable and consistent set of APIs for production-grade applications

• Increase interoperability by improving the compatibility across releases and ven-

To assure these goals, a life-cycle support with efficient management of long-term sup-

In R24-11 AUTOSAR set the priority for the Adaptive Platform on bug fixes with neces-

• Specificatiion of thread safety is mandatory for all APIs including callbacks

In addition, several single bugs throughout all Functional Clusters have been solved.

Some issues remain for further stabilization in R25-11 and might lead to incom-

• Some leftovers of architectural decisions in single clusters (e.g. about thread

• For some APIs and for all move, copy, and converting constructors thread safety

The affected specification items will keep the life-cycle status "draft". In addition you

Please be aware, that newly introduced concepts (see chapter [2.1.1\)](#page-15-2), which have not

13 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

declare the R24-11 a stabilization release. The main goals are

• Provide a more predictable software environment

• Increase predictability for AUTOSAR partners

port and maintenance will be introduced after R24-11.

sary incompatible changes to avoid those in future. To name a few:

• Introduction of rollback semantics for each error code

• Most APIs are (conditional) noexcept to assure exception safety

• The stabilization of the Specification of Cryptography (883, SWS)

is currently implementation defined and will be speficied in future

• Violations and log messages stay draft in all specifications

• Recoverability class is not specified for some APIs

• The minimum C++ version is going to be set to C++17

been validated, are introduced with the life cycle state "draft" as well.

<span id="page-13-0"></span>**1.5.4 Parallel Validation of Specification via Implementation**

ment.

validation aspect.

ments. These tests are also part of the release.

The Adaptive Platform is partially validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. The Demonstrator release is available to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Adaptive Platform Demonstrator is an exemplary implementation of the Adaptive Platform specifications. All further usage based on the Demonstrator (e.g. in production) will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the Development Agree-

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the

The Demonstrator comes with traceability up to the specifications to document the

Additionally AUTOSAR develops System Test specifications and implementation to support the test of the demonstrator implementation against the AUTOSAR require-

**Figure 1.3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

14 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

quality assurance significantly to ensure the quality criteria given by the project.

<span id="page-14-0"></span>**1.6 Content of Chapters**

Adaptive Platform.

This document is structured as follows:

Platform and its standardization approach.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy, the Adaptive

• Chapter [2](#page-15-0) provides a summary of changes since the previous release of the

• Chapter [3](#page-21-0) contains the overview of specifications comprising the release R24-11. This chapter is structured according to the clusters of AUTOSAR release R24-11.

• Chapter [5](#page-27-0) contains the detailed release history of all released specifications.

15 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Chapter [4](#page-24-0) contains remarks about known technical deficiencies.

<span id="page-15-0"></span>**2 Summary of Changes in Release R24-11**

The following concepts in [2.1.1.1-](#page-15-3) [2.1.1.5](#page-16-1) have been introduced.

R24-11 thereby adding functionality to the platform.

interaction between the two platforms.

previous release R23-11.

<span id="page-15-1"></span>**2.1 Concepts**

<span id="page-15-2"></span>**2.1.1 Introduced Concepts**

<span id="page-15-3"></span>**2.1.1.1 Automotive API**

the most effective way.

concept.

described in the released Technical Report.

<span id="page-15-4"></span>**2.1.1.2 Safe API for Hardware Accelerators**

tency with all other documents related to the concept.

<span id="page-15-5"></span>**2.1.1.3 Adaptive Platform Machine Configuration**

This chapter contains a summary of changes which have been implemented since the

Several concepts affecting the Adaptive Platform have been introduced with release

Additionally one concept targets the Classic and Adaptive Platform, strengthening the

Concept introduces new functional cluster Automotive API Gateway. It offers interface that allows standardized data-centric communication with the vehicle using VISS protocol. Such functional cluster requires ARXML representation of the VSS data model

The generic API for Safe Hardware Accelerators utilization has been introduced in the AUTOSAR Adaptive Platform. It allows to utilize the hardware for heavy algorithms in

The new Requirements document for Safe Hardware Acceleration in AUTOSAR AP was provided in a 'Draft' status. Explanatory document was renamed to be in consis-

The configuration of a machine on the AUTOSAR adaptive platform by means of an M2-based modeling exposes several significant drawbacks that are addressed by the

The stated objective of the concept is to provide an alternative modeling approach that overcomes existing drawbacks and restrictions and provides domain experts with a

16 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

better and more flexible approach to describe the machine/target configuration on the

In comparison to an equivalent implementation of the configuration model for the AUTOSAR adaptive platform on the M2 level, the chosen approach provides various

The results of the concept will change the canonical way for machine configuration on the AUTOSAR adaptive platform, but not immediately after the concept has been

It is planned to keep the existing M2-based configuration model for some time to give all stakeholders time to switch to the new configuration approach at a convenient point

The big picture of the manifest configuration on the AUTOSAR adaptive platform looks very similar to the configuration model on the AUTOSAR classic platform, as described

The difference between the ApmC and EcuC is that the approach on the AUTOSAR adaptive platform is simpler because it is not constrained by some of the boundary

The goal of this concept part is to centralize and homogenize DDS Service-oriented

1. Identifying Service-oriented usages of DDS in Classic and Adaptive Platforms, such as Service Instance Discovery and Provided-Required Service Instance

2. Defining mappings of usages to DDS concepts (entities, types, topics, QoS poli-

3. Refactoring the DDS Network Binding or Adaptive Platform Communications Management Functional Cluster to rely upon and reference mappings where nec-

This concept part "Extension for AP" introduced support for a subset of the IEEE1722 specified transport protocols (AAF, 61883\_IIDC, RVF, CRF, TSCF and NTSCF) on AP. An application can utilize the transport of data via Raw Data Streams, where the whole subset of IEEE1722 specified transport protocol is supported. An application can utilize TSCF and NTSCF transport protocol via signal to service translation, where signals

17 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

AUTOSAR adaptive platform.

by the TPS Ecu Configuration.

<span id="page-16-0"></span>**2.1.1.4 DDS Protocols**

Communication

essary

communication protocols by means of:

conditions that apply for the AUTOSAR classic platform.

cies) and mechanisms (standard API calls)

<span id="page-16-1"></span>**2.1.1.5 Deterministic Communication with TSN**

finalized.

in time.

benefits that are explained in TPS APMC.

draft

draft

draft

draft

draft

transported as IEEE1722 encapsulated bus frames (CAN or LIN) are mapped to ser-

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

• If specifications or models like the BSW UML model or the ECUC model are only indirectly affected because they just provide artifacts for other specifications, they

> Adaptive Platform, Foundation

> Adaptive Platform, Foundation

> Adaptive Platform, Foundation

Platform

5

18 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Adaptive Platform, Classic Platform, Foundation

Adaptive Platform, Classic

Please note that some of the specifications are marked by special text formatting:

Concept Name Specification Long Name Affected Standard Concept Lifecycle

**Requirements on Automotive API Gateway**

**Specification of Automotive API Gateway Explanation of Automotive**

**Representation**

Platform Core

Platform

**Technical Report on VSS**

Specification of Adaptive

Explanation of Adaptive Platform Design

Explanation of Adaptive Platform Software Architecture

Design guidelines for using parallel processing technologies on Adaptive

**Requirements on Safe Hardware Acceleration**

**Adaptive Platform Machine Configuration**

Communication Management

Requirements on Communication Management

Specification of Communication Management

Explanation of Safe API for hardware accelerators

**API**

vices.

<span id="page-17-0"></span>**2.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

are not listed here.

Automotive API

Safe API for hardware accelerators

Adaptive Platform Machine

Communication with TSN

DDS Protocols Specification of

Configuration

Deterministic

4

**Table 2.1: Impact of concepts**

Concept Name Specification Long Name Affected Standard Concept Lifecycle

Explanation of Adaptive Platform Software Architecture

Specification of Manifest Specification of Raw Data

Explanation of Adaptive Platform Design Guidelines for using Adaptive Platform interfaces

The following new specifications have been introduced via concepts:

• Adaptive Platform Machine Configuration (UID 1112, TPS)

• Requirements on Automotive API Gateway (UID 1115, RS)

• Specification of Automotive API Gateway (UID 1116, SWS)

In addition to the above listed new specifications, the following documents have been

19 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

With this release, the following specifications have been moved from ... to ...:

• Technical Report on Demands and Constraints on Base Software (UID 1120, TR)

• Technical Report on VSS Representation (UID 1117, TR)

• Explanation of Automotive API (UID 1121, EXP)

• Requirements on Safe Hardware Acceleration (UID 1087, RS)

Stream

The following concepts have been validated:

<span id="page-18-0"></span>**2.1.3 Validated Concepts**

<span id="page-18-1"></span>**2.2 Specifications**

added with this release:

<span id="page-18-3"></span>**2.2.2 Migrated Specifications**

<span id="page-18-2"></span>**2.2.1 New Specifications**

• DDS Enhanced Discovery

• Tracing for Adaptive Platform

• none

• none

• none

ments.

• none

<span id="page-19-0"></span>**2.2.3 Obsolete Specifications**

<span id="page-19-1"></span>**2.2.4 Removed Specifications**

<span id="page-19-2"></span>**2.2.5 Reworked Specifications**

<span id="page-19-3"></span>**2.2.6 Moved Specification Parts**

<span id="page-19-4"></span>**2.2.7 Renamed Specifications**

documents of the AUTOSAR Adaptive Platform:

• Specification of Manifest (UID 713, TPS)

• Specification of Time Synchronization (UID 880, SWS)

The following specification has been set to status "obsolete" in this release:

The following specification has been set to status "removed" in this release:

The following specifications have been changed fundamentally in this release:

This release removes support for Offset Time Bases because AUTOSAR does no longer see relevant use cases. All traceable items that only related to Offset Time Bases are removed. From traceable items that related to both Synchronized and Offset Time Bases, the part related to Offset Time Bases is removed. Any explanatory text that related to Offset Time Bases is removed. This change affects the following

For effects on the other AUTOSAR platforms, refer to their release overview docu-

The following specification parts have been moved to other documents in this release:

20 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Models used for the Definition of AUTOSAR (UID 636, MOD)

The following specifications have been renamed in this release:

• List of Adaptive Platform Functional Clusters (UID 862, TR) to Standardized M1

<span id="page-20-0"></span>**2.2.8 Life Cycle State of Metamodel**

didate" are used within the Metamodel.

<span id="page-20-1"></span>**2.3 Release Documentation**

The life cycle of several Adaptive Platform elements in the Metamodel were kept in "draft" until release R21-11. Due to increasing market demands to keep AUTOSAR's XML schema stable, these parts of the model have been set to "valid" in release

Please be aware that according to [\[2\]](#page-4-1), only the life cycle states "valid" and "can-

21 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

R22-11. This has an impact on the TPS\_Manifest specification [\[1\]](#page-4-0).

There are no major changes in the Release Documentation.

<span id="page-21-0"></span>**3 Specification Overview**

• ReleaseDocumentation

• MethodologyAndManifests

• AdaptiveFoundation

• AdaptiveServices

• General

**ReleaseDocumentation**

**AdaptiveFoundation**

Guidelines

Management

Vehicle Diagnostics

Management

Management

Management

Management

Management

Management

Platform

Interface

AUTOSAR Adaptive Platform Specification Hashes

Explanation of IPsec Implementation

Explanation of Identity and Access

Explanation of MACsec and MKA Protocols implementation and configuration guidelines

Explanation of Service-Oriented

Requirements on Communication

Requirements on Identity and Access

Requirements on Operating System

Requirements on Platform Health

Specification of Communication

Specification of Execution

Specification of Firewall for Adaptive

Requirements on Execution

The published specifications are divided into the clusters:

Adaptive Platform Release Overview AUTOSAR\_AP\_TR\_ReleaseOverview

Explanation of ara::com API AUTOSAR\_AP\_EXP\_ARAComAPI

Requirements on Cryptography AUTOSAR\_AP\_RS\_Cryptography

Requirements on Persistency AUTOSAR\_AP\_RS\_Persistency

Specification of Adaptive Platform Core AUTOSAR\_AP\_SWS\_Core

Specification of Cryptography AUTOSAR\_AP\_SWS\_Cryptography Specification of Diagnostics AUTOSAR\_AP\_SWS\_Diagnostics

Hashes

The assignment of the specifications to these clusters is shown below.

Long Name File Name Life cycle changes

AUTOSAR\_AP\_TR\_Specification

AUTOSAR\_AP\_EXP\_IPsec ImplementationGuidelines

AccessManagement

Management

Management

Management

Management

Management

Management

Interface

AUTOSAR\_AP\_EXP\_IdentityAnd

AUTOSAR\_AP\_EXP\_MACsec

AUTOSAR\_AP\_EXP\_SOVD

AUTOSAR\_AP\_RS\_Execution

AUTOSAR\_AP\_RS\_Communication

AUTOSAR\_AP\_RS\_IdentityAndAccess

AUTOSAR\_AP\_RS\_OperatingSystem

AUTOSAR\_AP\_RS\_PlatformHealth

AUTOSAR\_AP\_SWS\_Execution

AUTOSAR\_AP\_SWS\_Firewall

5

22 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

AUTOSAR\_AP\_SWS\_Communication

initial release

initial release

initial release

initial release

4

AUTOSAR\_AP\_SWS\_Intrusion DetectionSystemManager

AUTOSAR\_AP\_SWS\_Language BindingForModeledAPdatatypes

AUTOSAR\_AP\_SWS\_Operating

AUTOSAR\_AP\_SWS\_PlatformHealth

AUTOSAR\_AP\_EXP\_SafeHardware

AUTOSAR\_AP\_RS\_AutomatedDriving

AUTOSAR\_AP\_RS\_Automotive

AUTOSAR\_AP\_RS\_UpdateAnd ConfigurationManagement

AUTOSAR\_AP\_SWS\_Automotive

AUTOSAR\_AP\_SWS\_UpdateAnd ConfigurationManagement

AUTOSAR\_AP\_SWS\_VehicleUpdate AndConfigurationManagement

AUTOSAR\_AP\_TR\_OperatingSystem

AUTOSAR\_AP\_EXP\_ARARust

5

23 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

ConfigurationManagement

AUTOSAR\_AP\_RS\_VehicleUpdateAnd

AUTOSAR\_AP\_RS\_SafeHardware

Long Name File Name Life cycle changes

Management

Management

Synchronization

Integration

Explanation of Automotive API AUTOSAR\_AP\_EXP\_AutomotiveAPI initial release

Interfaces

APIGateway

Acceleration

APIGateway

Interfaces

Management

TracingInterface

Applications

AUTOSAR\_AP\_TR\_ VSSRepresentation

AccelerationAPI

SystemInterface

Specification of Log and Trace AUTOSAR\_AP\_SWS\_LogAndTrace Specification of Network Management AUTOSAR\_AP\_SWS\_Network

Specification of Persistency AUTOSAR\_AP\_SWS\_Persistency

Specification of Time Synchronization AUTOSAR\_AP\_SWS\_Time

Integration of DDS Security AUTOSAR\_AP\_TR\_DDSSecurity

Specification of Raw Data Stream AUTOSAR\_AP\_SWS\_RawDataStream

Explanation of Sensor Interfaces AUTOSAR\_AP\_EXP\_SensorInterfaces

Requirements of State Management AUTOSAR\_AP\_RS\_StateManagement

Specification of Sensor Interfaces AUTOSAR\_AP\_SWS\_Sensor

Specification of State Management AUTOSAR\_AP\_SWS\_State

Specification of Intrusion Detection System Manager for Adaptive Platform

Specification of Language Binding for

Specification of Operating System

Specification of Platform Health

Explanation of Safe API for hardware

Requirements on Automated Driving

Requirements on Automotive API

Requirements on Safe Hardware

Requirements on Update and Configuration Management

Configuration Management

Specification of Update and Configuration Management

Tracing Interface

**General**

Rust

Technical Report on VSS Representation

Specification of Vehicle Update and Configuration Management

Explanation of ARA Applications in

Technical Report on Operating System

Specification of Automotive API

Requirements on Vehicle Update and

modeled AP data types

Interface

Management

**AdaptiveServices**

accelerators

Interfaces

Gateway

Gateway

Acceleration

initial release

4

AUTOSAR\_AP\_EXP\_PlatformDesign

AUTOSAR\_AP\_EXP\_SWArchitecture

AUTOSAR\_AP\_EXP\_Interfaces

AUTOSAR\_AP\_EXP\_Parallel ProcessingGuidelines

AUTOSAR\_AP\_RS\_General

AUTOSAR\_AP\_TR\_Demands ConstraintsBaseSW

AUTOSAR\_AP\_TR\_SystemTests

AUTOSAR\_AP\_MOD\_General

AUTOSAR\_AP\_RS\_Manifest

AUTOSAR\_AP\_TPS\_Machine

AUTOSAR\_AP\_TPS\_Timing

AUTOSAR\_AP\_SWS\_PlatformTypes

**Table 3.1: Specification overview**

24 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Long Name File Name Life cycle changes

Guidelines

Blueprints

Specification

Configuration

Specification

Extensions

Specification of Manifest AUTOSAR\_AP\_TPS\_Manifest

Methodology for Adaptive Platform AUTOSAR\_AP\_TR\_Methodology

Guidelines for using Adaptive Platform

Design guidelines for using parallel processing technologies on Adaptive

Explanation of Adaptive Platform

Explanation of Adaptive Platform

General Requirements specific to

Technical Report on Demands and Constraints on Base Software

System Tests for Adaptive Platform

Collection of blueprints for AUTOSAR Adaptive Platform M1 models

Specification of Platform Types for

Specification of Timing Extensions for

**MethodologyAndManifests**

Requirements on Manifest

Adaptive Platform Machine

Software Architecture

Adaptive Platform

Demonstrator

Specification

Configuration

Adaptive Platform

Adaptive Platform

interfaces

Platform

Design

SWS [4.7](#page-26-2)

<span id="page-24-0"></span>**4 Remarks to Known Technical Deficiencies**

reference will bring you to the respective document:

978 Specification of Intrusion Detection System Manager for Adaptive

<span id="page-24-1"></span>**4.1 Specification of Network Management**

• cannot be configured as the master network coordinator

• does not support passive mode and passive startup

been opened with ara::per::FileStorage::OpenFileWriteOnly.

<span id="page-24-3"></span>**4.3 Specification of Platform Health Management**

tents.

Document UID

Platform

The Adaptive Network Management

• is only supporting UdpNM

<span id="page-24-2"></span>**4.2 Specification of Persistency**

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document Type Section

**Table 4.1: Overview of known technical deficiencies**

• does not allow node detection but handles incoming repeat message requests

Although a Key-Value Storage and File Storage can be configured as write-only, the current API always allows read access. Read access is even possible when a file has

25 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• does not support coordinated shutdown using the information in CBV

• does not provide service interfaces to update and access user data

 Specification of Network Management SWS [4.1](#page-24-1) Specification of Persistency SWS [4.2](#page-24-2) Specification of Platform Health Management SWS [4.3](#page-24-3) Specification of Adaptive Platform Core SWS [4.4](#page-25-0) Specification of Time Synchronization SWS [4.5](#page-26-0) Specification of Diagnostics SWS [4.6](#page-26-1)

AUTOSAR AP R24-11

Reference

• Daisy chaining (i.e. forwarding Supervision Status or Checkpoint information to an entity external to PHM or another PHM instance) is currently not supported in

• The configuration attribute for the alive notification cycle time (with respect to PHM sending AliveNotification to watchdog interface) is not specified for this re-

• A change in the value of Supervision (Alive/Deadline/Logical) configuration parameters between two Function Group States wherein the process being supervised continues to execute on switching between these states is not considered. The Supervision continues as per configuration in the Supervision Mode corre-

• Similar to above limitation, dynamic change between Supervision exclusion (disable) and Supervision inclusion (enable) on Function Group State change wherein the process under consideration continues to execute on change in Function Group State is not supported. Supervision exclusion or inclusion can be applied starting with the Function Group State in which execution of the pro-

• Currently specified mechanism of Notifying State Management on Global Supervision Status reaching state kStopped is insufficient in case of multiple failures. It could happen that the Global Supervision Status remains in state kStopped without further notification to State Management about successive failures. Thereby

• "PowerMode" dependent Supervision configuration is not supported in this re-

• Supervision is not supported for non-reporting processes. Rationale: Supervision depends on process states. Non-reporting process is not expected to report its Execution State to Execution Management. Hence, Platform Health Management cannot be informed about the necessary process states by Execution

• Handling of multiple hardware watchdog instances is up to implementation and

• State machine of Elementary Supervision Status is not specified for inter process supervisions (inter process Deadline Supervision and Logical Supervision) in this

26 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

cess begins and the same is applied until termination of the process.

• Interface with the Diagnostic Manager is not specified in this release.

this document release.

sponding to old Function Group State.

the recovery might be hindered.

not standardized in the specification.

<span id="page-25-0"></span>**4.4 Specification of Adaptive Platform Core**

lease.

lease.

Management.

release.

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter Functional specification describes some behavior informally that should

• Some parts of the chapter API specification (SynchronizedPoolResource, UnsynchronizedPoolResource, Executor, String, some constructors) have not been assigned a thread safety category as specified in the chapter Thread-safety.

<span id="page-26-2"></span>**4.7 Specification of Intrusion Detection System Manager for**

27 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Open errors regarding thread safety and arerror are accepted.

this term.

"implementation-defined".

rather be given as specification items.

<span id="page-26-0"></span>**4.5 Specification of Time Synchronization**

• Thread safety is missing for all callbacks

<span id="page-26-1"></span>**4.6 Specification of Diagnostics**

• Thread safety is not fully defined

**Adaptive Platform**

<span id="page-27-0"></span>**5 Release History**

The following deliverables had major changes.

Design guidelines for using parallel processing technologies

Name Specification history entry

Explanation of ARA Applications in Rust • No content changes

Explanation of Automotive API • Initial release Explanation of IPsec Implementation Guidelines • No content changes Explanation of Identity and Access Management • No content changes

Explanation of Safe API for hardware accelerators • No content changes Explanation of Sensor Interfaces • No content changes Explanation of Service-Oriented Vehicle Diagnostics • No content changes

Integration of DDS Security • No content changes

Explanation of MACsec and MKA Protocols implementation

and configuration guidelines

Adaptive Platform Machine Configuration • Initial release of the document

Adaptive Platform Release Overview • Release Life Cycle Status: R24-11 is in Evolution, R24-11

Explanation of Adaptive Platform Design • Introduction of Automotive API Gateway chapter.

Explanation of Adaptive Platform Software Architecture • Added the Functional Cluster Automotive API Gateway.

Explanation of ara::com API • Updated tutorial examples to use complete ARXML

General Requirements specific to Adaptive Platform • Clarifications in relation to AP stabilization

Guidelines for using Adaptive Platform interfaces • Updates of Raw Data Stream, Platform Health

5

28 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

supersedes R23-11

• Minor narrative text updates

• Updates of State Management, Update and Config Management, Persistency, Log and Trace, Raw Data Stream, Time Synchronization, Adaptive Core chapters

Management from Platform Health Management chapter.

• Extended the Use Case View and Runtime View with use

• Added information about supported bus types and

• Described design principles and patterns used in the

according to the respective SWS changes. • Removal of Health Channels and System Health

• Various clean-ups and minor updates.

cases and scenarios.

Adaptive Platform.

• Editorial changes

• The use of noexcept • Thread Safety

• MISRA C++ 2023

• Various clean-ups.

• Versioning of Service Interface • Definition of rollback semantics

• Own namespace for Platform Extension interfaces

Management, Update and Config Management, Adaptive Core chapters according to the respective SWS changes.

protocols.

<span id="page-27-1"></span>**5.1 Release R24-11**

on Adaptive Platform

4

Requirements on Execution Management • Requirements for deterministic execution are removed

Requirements on Persistency • Replaced chapter Conventions by external artifact Requirements on Platform Health Management • Removed obsolete Health Channel requirements RS\_

Requirements on Update and Configuration Management • Introduced suspend and resume requirement

Specification of Adaptive Platform Core • Extend specification of ara::core::MemoryResource and

5

29 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

derived classes

ara::core::Result

Future/Promise

Chapter 8

• IEEE1722 Streams • Editorial changes

• Minor changes, document clean up

PHM\_00108 and RS\_PHM\_00109

PHM\_00002 and RS\_PHM\_00003 • Clarified requirement RS\_PHM\_00107

• Removed requirements RS\_PHM\_00001, RS\_

• Introduced standardized trace points requirement

• Introduced standardized trace points requirements

• Specify exception safety and thread safety of ARA APIs • Mandate ara::core::ErrorCode as ErrorType of Result and

• Various extensions and fixes to the C++ data types • Adapt the document to the new template with a generated

• Refine specification about platform initialization

• Refine Violation specification of ARA APIs with

standardized Violation messages

• Enable ara::core::Initialize() take command line arguments

• Add full specification of ara::core::Optional, ara::core::Variant, and ara::core::StringView • Add T& specializations of ara::core::Optional and

• Added requirement for Firewall configuration;

• minor corrections, clarifications and editorial changes;

PHM\_00102, RS\_PHM\_09255 and RS\_PHM\_09257 • Removed obsolete Daisy Chaining requirements RS\_

Name Specification history entry Methodology for Adaptive Platform • Editorial changes

Requirements on Automated Driving Interfaces • No content changes; Requirements on Automotive API Gateway • Initial release

Requirements on Cryptography • No content changes

Requirements on Identity and Access Management • No content changes

Requirements on Safe Hardware Acceleration • Initial release

Specification of Automotive API Gateway • Initial release

Requirements on Vehicle Update and Configuration

Management

Requirements of State Management • Remove support for DiagnosticReset

Requirements on Communication Management • Communication Groups Removed

Requirements on Manifest Specification • Changed status of requirements to valid;

Requirements on Operating System Interface • Minor changes, document clean up

• Fixed interoperability issues between AP and CP

• Harmonized error codes and violations for all ara::com

using out parameter instead of returning ara::core::vector

• Formalized generated interface classes for DID, RID and

• Improve Keyslot and Certificate access control • Improve UpdatesObserver functional specification

• Add Log and Trace functionality to Crypto API

• Term Reentrancy is changed to Concurrency • Support DoIP amendment 2023 protocol version 4

• Explicit no-debouncing for ara::diag::monitor

thread-safety, error recoverability, ...)

• Updated SEv context data specification table

• Introduce QualifiedEventsReceiver and ReportingMode

• Added C++ language binding of ApApplicationErrors • Moved all header file specification to chapter 8

• Migration to new SW template

• Support versioning of context data. • Update document structure.

• Refactoring and editorial changes

Adaptive Application

Provider.

• Added support for Function Group access control

• API refinement (define lifetime of arguments, error codes, removed thread-safety information, return values) • Added clarification on Execution Dependencies

regarding SOME/IP Error responses • Added handling of Transport Fault Conditions • Added support for MACsec cryptograhic protection • Reworked ara::com C++ API decriptions based on header

files with generated API Tables

• Editorial changes and bugfixes

• Improve Signature handling

• Document structure updated

• Standardized Violations added

• Harmonization with CP

• SecurityEvents added

4

binding

APIs

bugs

DataElements

Specification of Communication Management • Added IEEE1722 Signal-Service-Translation network

Specification of Cryptography • Improve Crypto APIs by removing default values and

Specification of Diagnostics • Document quality improvement, clarifications and fixing

Specification of Execution Management • Requirements for deterministic execution are removed

Specification of Firewall for Adaptive Platform • Various API changes (specification of error domain,

Specification of Log and Trace • Application term and references deleted and replaced by

5

30 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Specification of Intrusion Detection System Manager for

Specification of Language Binding for modeled AP data

Adaptive Platform

types

Name Specification history entry

• Improve configuration of IEEE 1722-related transport

• minor corrections / clarifications / editorial changes

• Reworked ara::com C++ API decriptions based on header

• Storage access type no longer dependent on port type • Renamed error kIsEof as ara::per::PerErrc.kEof, added

PER\_00049.ara::per::KeyValueStorage::SyncToStorage

• Offset Time Base Feature Removal

files with generated API Tables

• Minor changes, document clean up

production errors and log messages • Clarified synchronous behavior of SWS\_

and SWS\_PER\_00122.ara::per::ReadWrite

• ara::per::ReadWriteAccessor changed to "final"

• Changed return type of RecoveryHandler API to

• Set SupervisedEntity class and RecoveryAction APIs to

• Update of threadsafety and exception safety information

• Introduction of violation messages to ReportCheckpoint()

• Remove obsolete mentionings of CommunicationGroups

• Remove non-implementable requirements for customer-specific StateManagement implementation

• Adapted V-UCM to UCM new suspend and resume

• Adopt document to new SWS template

• Progress monitoring refactoring

• Refactored progress monitoring

requirement

updates of configuration

Accessor::SyncToFile

ara::core::Future

and constructors

• Editorial changes and bugfixes

final

Specification of Raw Data Stream • Added API for IEEE 1722 Audio Video Transport Protocol

Specification of Sensor Interfaces • fixed missing service interface versions; Specification of State Management • Remove support for DiagnosticReset

Specification of Time Synchronization • Offset Time Base feature removed

Specification of Update and Configuration Management • New suspend and resume requirements introduction

5

31 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

Specification of Timing Extensions for Adaptive Platform • No content changes

Specification of Vehicle Update and Configuration

Management

on APIs

streams

4

Specification of Manifest • Improve configuration of diagnostic transport layers

Specification of Network Management • Added NetworkManagementPortInterface and Port

Specification of Operating System Interface • Extended ARTI tracing interface and related Log

Specification of Platform Health Management • Removed Health Channels from specification

Specification of Platform Types for Adaptive Platform • No content changes

Specification of Persistency • Improved update sequence, allowing for independent

Prototype

• Editorial changes

messages.

Name Specification history entry

• Correction of API syntax(ArtiVersionInfoType, Calling

4

**Table 5.1: Overview of specification release histories**

32 of 32 Document ID 782: AUTOSAR\_AP\_TR\_ReleaseOverview

• Updated CM test scenarios

• Minor editorial changes

• Initial Release

Context)

System Tests for Adaptive Platform Demonstrator • Removed test case for PHM related to health channel

Technical Report on Operating System Tracing Interface • Removed 'draft' state from Specification Items

Name Specification history entry

Technical Report on VSS Representation • Initial release

Technical Report on Demands and Constraints on Base

Software