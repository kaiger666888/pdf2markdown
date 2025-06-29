Release Life Cycle Status: R20-11 is in Evolution, R20-11 supersedes R19-11

**Document Title** Adaptive Platform Release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 782

Overview

**Document Change History**

1 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

3 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[2.1 Release R20-11](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1 Concepts](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.1.1.1 Introduced Concepts](#page-14-3) . . . . . . . . . . . . . . . . . . 15 [2.1.1.2 Impact of Concepts](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [2.1.1.3 Validated Concepts](#page-20-0) . . . . . . . . . . . . . . . . . . . 21 [2.1.2 Specifications](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [2.1.2.1 New Specifications](#page-20-2) . . . . . . . . . . . . . . . . . . . 21 [2.1.2.2 Migrated Specifications](#page-20-3) . . . . . . . . . . . . . . . . 21 [2.1.2.3 Obsolete Specifications](#page-21-0) . . . . . . . . . . . . . . . . 22 [2.1.2.4 Removed Specifications](#page-21-1) . . . . . . . . . . . . . . . . 22 [2.1.2.5 Reworked Specifications](#page-21-2) . . . . . . . . . . . . . . . . 22 [2.1.2.6 Moved Specification parts](#page-21-3) . . . . . . . . . . . . . . . 22 [2.1.3 Release Documentation](#page-21-4) . . . . . . . . . . . . . . . . . . . . . 22 [2.2 History information in AUTOSAR](#page-21-5) . . . . . . . . . . . . . . . . . . . . . 22

[internal AUTOSAR releases](#page-10-1) . . . . . . . . . . . . . . . . . . 11

[valid AUTOSAR releases](#page-10-2) . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[3 Specification overview](#page-23-0) 24

[4 Remarks to known technical deficiencies](#page-26-0) 27

[4.4 Specification of Platform Health Management for Adaptive Platform](#page-29-0)

[4.1 Specification of Communication Management \(UID 717, SWS\)](#page-26-1) . . . . 27 [4.2 Specification of Execution Management \(UID 721, SWS\)](#page-27-0) . . . . . . . . 28 [4.3 Specification of Diagnostics \(UID 723, SWS\)](#page-27-1) . . . . . . . . . . . . . . . 28

[4.5 Specification of Persistency \(UID 858, SWS\)](#page-29-1) . . . . . . . . . . . . . . . 30 [4.6 Specification of Cryptography for Adaptive Platform \(UID 883, SWS](#page-29-2) . . 30 [4.7 Specification of Update and Configuration Management \(UID 888, SWS\)](#page-30-0) 31 [4.8 Specification of Network Management \(UID 898, SWS\)](#page-31-0) . . . . . . . . . 32 [4.9 Specification of Identity and Access Management \(UID 900, SWS\)](#page-31-1) . . 32 [4.10 Specification of the Adaptive Core \(UID 903, SWS\)](#page-31-2) . . . . . . . . . . . 32

[5 Release history](#page-32-0) 33

4 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

[5.1 Release R20-11](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[\(UID 851, SWS\)](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

**References**

<span id="page-4-0"></span>[1] Explanation of ara::com API

<span id="page-4-1"></span>[2] E2E Protocol Specification

<span id="page-4-3"></span>[4] Specification of Manifest

<http://www.iso.org>

lease 2013-03) <http://www.iso.org>

AUTOSAR\_EXP\_ARAComAPI

AUTOSAR\_PRS\_E2EProtocol

AUTOSAR\_PRS\_SOMEIPProtocol

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_SWS\_ExecutionManagement

<span id="page-4-6"></span>[7] Unified diagnostic services (UDS) – Part 1: Application layer (Release 2020-02)

<span id="page-4-7"></span>[8] Unified diagnostic services (UDS) – Part 1: Specification and requirements (Re-

5 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-4-4"></span>[5] Specification of Execution Management

<span id="page-4-5"></span>[6] Requirements on Execution Management AUTOSAR\_RS\_ExecutionManagement

<span id="page-4-2"></span>[3] SOME/IP Protocol Specification

<span id="page-5-0"></span>**1 Introduction**

release R20-11.

parallel.

License

<span id="page-5-1"></span>**1.1 Scope of this document**

<span id="page-5-2"></span>**1.2 Terminology and Licenses**

<span id="page-5-3"></span>**1.2.1 Terminology statement**

<span id="page-5-4"></span>**1.2.2 Usage of W3C XML schema**

(MIT, ERCIM, Keio, Beihang)."

This document provides an overview of the AUTOSAR standard Adaptive Platform

AUTOSAR has identified a use of previously common terminology that can be considered oppressive or racist, such as master/slave and black/white list, or in other contexts such as gender or age as harmful connotations. AUTOSAR is currently planning a discussion with all the working groups to replace these terms starting in R21-11. AUTOSAR is committed to provide all specification documents without these terminology in the coming and future releases. Nevertheless, it may take several releases before the terms are completely replaced, as AUTOSAR has to continue its operations and thousands of pages of existing specifications have to be reviewed and updated in

The AUTOSAR XML Schema requires the XML namespace definition file xml.xsd.

[Consortium/Legal/2015/copyright-software-and-document](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document).

understood, and will comply with the following terms and conditions.

There are several occurrences of the "xml.xsd" file within this release. For all occurrences the W3C license applies which can be found on [https://www.w3.org/](https://www.w3.org/Consortium/Legal/2015/copyright-software-and-document)

By obtaining and/or copying this work, you (the licensee) agree that you have read,

Permission to copy, modify, and distribute this work, with or without modification, for any purpose and without fee or royalty is hereby granted, provided that you include the

The full text of this NOTICE in a location viewable to users of the redistributed or derivative work. Any pre-existing intellectual property disclaimers, notices, or terms and conditions. If none exist, the W3C Software and Document Short Notice should be included. Notice of any changes or modifications, through a copyright statement on the new code or document such as "This software or document includes material copied from or derived from [title and URI of the W3C document]. Copyright c [YEAR] W3C <sup>R</sup>

6 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

following on ALL copies of the work or portions thereof, including modifications:

THIS WORK IS PROVIDED "AS IS," AND COPYRIGHT HOLDERS MAKE NO REP-RESENTATIONS OR WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO, WARRANTIES OF MERCHANTABILITY OR FITNESS FOR ANY PAR-TICULAR PURPOSE OR THAT THE USE OF THE SOFTWARE OR DOCUMENT WILL NOT INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS

COPYRIGHT HOLDERS WILL NOT BE LIABLE FOR ANY DIRECT, INDIRECT, SPE-CIAL OR CONSEQUENTIAL DAMAGES ARISING OUT OF ANY USE OF THE SOFT-

The name and trademarks of copyright holders may NOT be used in advertising or publicity pertaining to the work without specific, written prior permission. Title to copyright

AUTOSAR addresses a wide range of use cases in automotive software development with its standards. These use cases have different requirements and lead to different

An AUTOSAR standard is a consistent set of AUTOSAR deliverables, which are released at the same time. AUTOSAR deliverables can, but are not limited to be of the

• other formal or semi-formal textual formats (e.g. ARXML, UML models, XML

7 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

8 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

9 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

10 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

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

11 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Schema Version Classic Platform release Adaptive Platform release Foundation release

AUTOSAR\_00042 R4.3.0 R17-03 R1.1.0 AUTOSAR\_00043 R4.3.0 R17-10 R1.2.0 AUTOSAR\_00044 R4.3.1 R17-10 R1.3.0 AUTOSAR\_00045 R4.3.1 R18-03 R1.4.0 AUTOSAR\_00046 R4.4.0 R18-10 R1.5.0 AUTOSAR\_00047 R4.4.0 R19-03 R1.5.1

Schema Version Platform release Internal release number

AUTOSAR\_00048 R19-11 R4.5.0 AUTOSAR\_00049 R20-11 R4.6.0

Schema Version AUTOSAR release

<span id="page-11-0"></span>**1.5 Introduction to the Adaptive Platform**

The AUTOSAR Adaptive Platform is the standardized platform for microprocessorbased ECUs supporting use cases like highly automated driving as well as high speed

The Adaptive Platform differs in a number of aspects from the standardization ap-

The Adaptive Platform has changed its life cycle state to "Evolution" according to AUTOSAR's life cycle model for its standards (as depicted in chapter [1.4.3\)](#page-9-0). Since R19-11, AUTOSAR releases the Adaptive Platform together with the Classic Platform and Foundation in a yearly cycle. The life cycle state "Evolution" implies that users of the Adaptive Platform have a guarantee on backward compatibility for certain parts of the specifications. The differentiation is handled by the life cycle state of the require-

The Adaptive Platform is partially validated through an AUTOSAR-internal implementation: the Adaptive Platform Demonstrator. This Demonstrator is available to all the partners and can provide further details to understand the underlying concepts of the Adaptive Platform. The Adaptive Platform Demonstrator is an exemplary implementation of the Adaptive Platform specifications. All further usage based on the Demonstrator (e.g. in series development) will become the responsibility of the respective partner. For legal constraints see the dedicated paragraphs in the Development Agreement.

For the current releases, the Demonstrator software implementation has undergone only informal reviews with no strict quality assurance. AUTOSAR is increasing the

The Demonstrator comes with traceability up to the specifications to document the

12 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

quality assurance significantly to ensure the quality criteria given by the project.

• Parallel validation of specification via software implementation

• Specification of functional clusters instead of modules

ments and specification items according to chapter [1.4.4.](#page-10-0)

<span id="page-11-2"></span>**1.5.2 Parallel validation of specification via implementation**

AUTOSAR\_00048 R19-11 AUTOSAR\_00049 R20-11

on-board and off-board communication.

proach of the Classic Platform:

<span id="page-11-1"></span>**1.5.1 Release strategy**

validation aspect.

Additionally AUTOSAR develops System Test specifications and implementation to support the test of the demonstrator implementation against the AUTOSAR require-

**Figure 1.3: Overview of the AUTOSAR Adaptive Platform Demonstrator**

Based on the development history of the Classic Platform, AUTOSAR has decided to specify functional clusters instead of a specific software architecture to provide the implementers with options to find efficient solutions for the standardized features.

• Chapter [1](#page-5-0) provides an introduction to AUTOSAR's release strategy, the Adaptive

• Chapter [2](#page-14-0) provides a summary of changes since the previous release of the

13 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

ments. These tests are also part of the release.

<span id="page-12-0"></span>**1.5.3 Specification depth**

<span id="page-12-1"></span>**1.6 Content of chapters**

Adaptive Platform.

This document is structured as follows:

Platform and its standardization approach.

• Chapter [3](#page-23-0) contains the overview of specifications comprising the release R20-11. This chapter is structured according to the clusters of AUTOSAR release R20-11.

• Chapter [5](#page-32-0) contains the detailed release history of all released specifications.

14 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Chapter [4](#page-26-0) contains remarks about known technical deficiencies.

<span id="page-14-0"></span>**2 Summary of changes**

R20-11 thereby adding functionality to the platform.

the interaction between the two platforms.

<span id="page-14-4"></span>**2.1.1.1.1 Vehicle Network State Management**

or communication (10BASE-T1S, ara Communication Groups).

The following concepts in [2.1.1.1.1](#page-14-4) - [2.1.1.1.10](#page-16-1) have been introduced.

previous release R19-11.

<span id="page-14-1"></span>**2.1 Release R20-11**

<span id="page-14-2"></span>**2.1.1 Concepts**

<span id="page-14-3"></span>**2.1.1.1 Introduced Concepts**

application or diagnostic.

ment" is introduced.

**2.1.1.1.2 Integration of IAM**

be introduced in future releases.

This chapter contains a summary of changes which have been implemented since the

Several concepts affecting the Adaptive Platform have been introduced with release

Those concepts are e.g. related to security (Integration of IAM, Crypto API, SCREIAM)

Additionally some concepts target the Classic and Adaptive Platform, strengthening

Those concepts are related to security (Intrusion Detection System Manager) and development methodology and mechanisms (Unified Timing and Tracing Approach).

The concept extends the existing PNC coordination algorithm which is based on static routings by the possibility to learn additional routings dynamically. This learning is implemented as a special phase within the PNC algorithm and can be triggered by

AUTOSAR AP's Identity and Access Management is applied to Functional Clusters by the concept "Integration of IAM". For each Functional Cluster that implements an API under access control, according requirements and modelling elements are introduced by concepts parts. In the release R20-11 the concept part "Platform Health Manage-

Requirements deducted from an analysis of attack scenario in the domain of Platform Health Management have been elaborated and specified. Further concept parts will

15 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The concept "CryptoAPI" describes the functionality and the configuration for the Adaptive Functional Cluster Cryptography (FC Crypto) and its API (CryptoAPI), which is part of the AUTOSAR Adaptive Platform Foundation. The goal of this concept is to standardize a software API which lists cryptographic services and provides an interface for AUTOSAR applications. This concept provides a solution to allow the OEM handling encrypted and / or signed data and validating ECUs, communication partners, or services. Therefore, the FC Crypto offers applications and other Adaptive AUTOSAR Functional Cluster a standardized interface which provides operations for cryptographic and related calculations. These operations include cryptographic operations, key management, and certificate handling. The standardized interface is

The concept of "RS Safety" aims to provide safety requirements for the AUTOSAR Adaptive Platform within a requirement specification (RS) document: RS Safety. Providing safety requirements in this form allows the derivation and detailing of safety requirements from RS Main in a generic fashion: as Functional Safety Requirements (FSRs), and targeting the platform and the respective functional clusters as Technical Safety Requirements (TSRs). The TSRs can then be traced to from the requirement

This concept introduces the support of Ethernet 10BASE-T1S specified by IEEE802.3cg and enables bus topologies in Ethernet networks. This new extension localized on layers 1 and 2 of the OSI model is to be supported by Classic Platform as

This concept is to provide well-defined sensor service interfaces as Adaptive Platform Services, which is compliant to ISO 23150 "Road vehicles - Data communication between sensors and data fusion unit for automated driving functions - Logical interface".

The concept "Intrusion Detection System Manager" specifies a framework for an AUTOSAR based Intrusion Detection System (IDS). This includes the BSW compo-

16 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The reflected sensors are Radar, Lidar, Camera and Ultra-Sonic Sensors.

specifications of functional clusters towards RS Safety.

**2.1.1.1.3 Crypto API**

exposed by the CryptoAPI.

**2.1.1.1.4 RS Safety**

**2.1.1.1.5 10BASE-T1S**

**2.1.1.1.6 AD Sensor Interfaces**

**2.1.1.1.7 Intrusion Detection System Manager**

well as Adaptive.

nents "Intrusion Detection System Manager (IdsM)" and "Adaptive Intrusion Detection System Manager (Adaptive IdsM)". Furthermore extensions of basic software modules are specified to enable reporting of security events to the IdsM. A protocol specification for transmitting qualified security events over the vehicle network was released. The security extract template specified by concept "Intrusion Detection System Manager"

The concept extends the synchronization behaviors for redundant execution using DeterministicClient APIs on Adaptive Platform. It allows several redundant processes running with synchronized cycles, which also enables the possibility of integrating re-

**2.1.1.1.9 Static Configuration of Remote ECU Identity and Access Management**

The concept limits the impact of compromised communicating nodes running the AUTOSAR Adaptive Platform. The goal is to prevent an attacker, who gains control of an ECU, from going beyond the ECU's intended functionality. This paradigm is realized by SCREIAM through provisioning of access control checks on the receiver side, based on the identity of the communicating remote peers and pre-defined policies.

The concept allows a set of Processes to implement a synchronized behavior. This is achieved by enabling a server within such a group of Processes to broadcast messages to all other Processes(clients) within the group and receive their answers to this request. The messages and answers are can be defined as template, from where all

StateMangement defines the PowerModes based on the CommunicationGroup pattern to achieve a synchonized behavior between StateMangement and all running Autosar

The introduced concepts had impact on several specifications. The following table

• Specifications in **bold** font are completely new specifications originating from the

17 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Please note that some of the specifications are marked by special text formatting:

allows to model properties of the IDS on system level.

dundant execution with additional Software Lockstep functionality.

**2.1.1.1.8 Deterministic Synchronization**

<span id="page-16-1"></span>**2.1.1.1.10 ara Communication Groups**

<span id="page-16-0"></span>**2.1.1.2 Impact of Concepts**

provides a detailed overview.

particular concept.

the necessary methods and events can be generated.

Adaptive Applications for a more flexible shutdown behavior.

• Specifications in *italic* font are affected indirectly as they provide artefacts for the

Foundation

Adaptive Platform

Classic Platform

Adaptive Platform draft

Adaptive Platform draft

Concept Name Specification Long Name Standard Concept Lifecycle

**Safety Requirements for AUTOSAR Adaptive Platform and AUTOSAR Classic Platform** Requirements on Log and

Requirements on IPsec

Requirements on Health

Requirements on Update and Configuration Management Requirements on Persistency

Requirements on Operating

Requirements on Execution

Specification of Manifest Adaptive Platform

System Interface

Requirements on Communication Management

Specification of Time Synchronization over

Specification of TCP/IP

Specification of Network Management Interface Specification of Ethernet Transceiver Driver Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Requirements on Ethernet Support in AUTOSAR

Specification of Socket

Specification of Execution

Health Management for Adaptive Platform

Crypto API Specification of Manifest Adaptive Platform draft

5

18 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

System Template

Management

Ethernet

Switch Driver

Interface

Driver

Adaptor

Integration of IAM Specification of Platform

Management

Stack

actually impacted specifications.

RS Safety

10BASE-T1S

Deterministic Synchronization Trace

Protocol

Monitoring

AUTOSAR AP R20-11

draft

draft

Adaptive Platform draft

Adaptive Platform draft

Adaptive Platform draft

Adaptive Platform draft

Foundation partially validated

4

Adaptive Platform

Classic Platform

Foundation

Concept Name Specification Long Name Standard Concept Lifecycle

Specification of

Requirements on Cryptography

Management

Platform

Crypto API

Manager

Vehicle Network State

AD Sensor Interfaces

Remote ECU Identity and

Intrusion Detection System

ara Communications

Groups

Manager

Cryptography for Adaptive

Specification of Network

Requirements on Network

Requirements on Mode

Requirements on AUTOSAR Network Management

**Specification of Sensor**

**Requirements on Automated Driving Interfaces**

Communication Management

Requirements on Communication Management Specification of Communication Management

Specification of Manifest

**Requirements on Intrusion Detection**

**System**

**Specification of Intrusion Detection System Protocol**

**Requirements on Security Extract Template**

5

19 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of the AUTOSAR Network Management Protocol

Management

Management

**Interfaces**

Static Configuration of Specification of Manifest

Access Management Specification of

Specification of UDP Network Management Specification of Network Management Interface Specification of FlexRay Network Management Specification of Communication Manager Specification of CAN Network Management System Template

AUTOSAR AP R20-11

draft

4

Foundation

Classic Platform

Adaptive Platform

5

20 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Concept Name Specification Long Name Standard Concept Lifecycle

**Security Extract Template**

Requirements on Diagnostic

Requirements on AUTOSAR

Specification of Socket

Specification of Secure Onboard Communication General Requirements on Basic Software Modules General Specification of Basic Software Modules Specification of CAN Driver Specification of CAN

Specification of Diagnostic Communication Manager Specification of Diagnostic

Specification of Ethernet

Specification of NVRAM

Specification of TCP/IP

List of Basic Software

Requirements on Manifest

**Specification of Intrusion Detection System Manager for Adaptive**

Cryptography for Adaptive

Diagnostic Extract Template Software Component

**Specification of Intrusion Detection System Manager**

Glossary

Intrusion Detection System

Manager

Features

Adaptor

Manager

Interface

Interface

Manager

Template

Modules

**Platform** Specification of Communication Management

Platform

Specification of

Specification

Stack

Event Manager

Extract Template

Layered Software Architecture Specification of Key AUTOSAR AP R20-11

partially validated

4

**Table 2.1: Impact of Concepts**

• Specification of Intrusion Detection System Manager for Adaptive Platform (UID

In addition to the above listed new specifications, the following documents have been

• Explanation of Adaptive Platform Software Architectural Decisions (UID 983,

• Explanation of Adaptive Platform Software Architecture (UID 982, EXP)

• Specification of Timing Extension for Adaptive Platform (UID 968, TPS)

• Supplementary material of the AUTOSAR XML Schema (UID 649, TR)

With this release, the following specifications have been moved from AUTOSAR Adap-

21 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Manifest Adaptive Platform partially validated

Concept Name Specification Long Name Standard Concept Lifecycle

IdsM (Intrusion Detection System Manager)

<span id="page-20-0"></span>**2.1.1.3 Validated Concepts**

<span id="page-20-1"></span>**2.1.2 Specifications**

978, SWS)

added with R20-11:

EXP)

<span id="page-20-3"></span>**2.1.2.2 Migrated Specifications**

• Meta Model (UID 59, MMOD)

<span id="page-20-2"></span>**2.1.2.1 New Specifications**

The following concept has been validated:

• Socket-Network Binding for ARA::com

The following new specifications have been introduced via concepts:

• Requirements on Automated Driving Interfaces (UID 911, RS)

• Specification of Sensor Interfaces (UID 912)

tive Platform to the AUTOSAR Foundation standard:

• Meta Model-generated XML Schema (UID 230, MMOD)

• Specification of Abstract Platform (UID 947, TPS)

<span id="page-21-0"></span>**2.1.2.3 Obsolete Specifications**

tems (UID 839, RS)

used by AUTOSAR.

<span id="page-21-1"></span>**2.1.2.4 Removed Specifications**

<span id="page-21-2"></span>**2.1.2.5 Reworked Specifications**

<span id="page-21-3"></span>**2.1.2.6 Moved Specification parts**

<span id="page-21-4"></span>**2.1.3 Release Documentation**

fication of the Adaptive Core" (UID 903, SWS).

There are no major changes in the Release Documentation.

The following diagram shows the location of documentation of changes.

The Change Documentation will be available for Adaptive Platform starting with R20-

22 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-21-5"></span>**2.2 History information in AUTOSAR**

• none

11.

The following specification has been set to status "obsolete" in this release:

The following specification has been set to status "removed" in this release:

The following specifications have been changed fundamentally in R19-11

The following specification parts have been moved to other documents in R20-11.

• The "Specification of Core Types" (UID 903, SWS) has been renamed to "Speci-

• The content of "General Specification of Adaptive Platform (UID 715, SWS)" has been integrated into the "Specification of the Adaptive Core"(UID 903, SWS).

• General Specification of Adaptive Platform (UID 715, SWS)

• Guidelines for the use of the C++14 language in critical and safety-related sys-

This specification will be released by MISRA in their future release but will still be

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

23 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**Scope / abstraction**

**Specification (all docs)**

**Requirement**

**Document**

Initial release

<span id="page-23-0"></span>**3 Specification overview**

• Release Documentation

• Adaptive Foundation

• Adaptive Services

**Release Documentation**

AUTOSAR Adaptive Platform Specification Hashes

Design guidelines for using parallel processing technologies on Adaptive

Explanation of Adaptive Platform

Explanation of Adaptive Platform Software Architectural Decisions

Explanation of Adaptive Platform

General Requirements specific to

Guidelines for the use of the C++14 language in critical and safety-related

Guidelines for using Adaptive Platform

**Methodology and Manifests** Collection of blueprints for AUTOSAR Adaptive Platform M1 models

Requirements on Manifest

Specification of Platform Types for

Software Architecture

Adaptive Platform

systems

interfaces

Specification

Adaptive Platform

**General**

Platform

Design

• Methodology and Manifests

• General

The published specifications are divided into the clusters

Adaptive Platform Release Overview AUTOSAR\_TR\_AdaptivePlatform

Explanation of Safety Overview AUTOSAR\_EXP\_SafetyOverview

Methodology for Adaptive Platform AUTOSAR\_TR\_AdaptiveMethodology

Specification of Manifest AUTOSAR\_TPS\_ManifestSpecification

Functional Cluster Shortnames AUTOSAR\_TR\_

System Tests of Adaptive Platform AUTOSAR\_TR\_

The assignment of the specifications to these clusters is shown below.

Long Name File Name Life cycle changes

ReleaseOverview

AUTOSAR\_EXP\_

AUTOSAR\_EXP\_ SWArchitecturalDecisions

SpecificationHashes

AUTOSAR\_TR\_AdaptivePlatform

ParallelProcessingGuidelines

FunctionalClusterShortnames

AdaptivePlatformInterfacesGuidelines

AdaptivePlatformGeneralBlueprints

AUTOSAR\_RS\_ManifestSpecification

5

24 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AdaptivePlatformSystemTests

AUTOSAR\_RS\_General

AUTOSAR\_EXP\_

AUTOSAR\_MOD\_

AUTOSAR\_SWS\_ AdaptivePlatformTypes

AUTOSAR\_EXP\_PlatformDesign

AUTOSAR\_EXP\_SWArchitecture Initial release

AUTOSAR\_RS\_CPP14Guidelines obsolete

Initial release

Initial release

Initial release

4

AdaptivePlatformTimingExtensions

IPsecImplementationGuidelines

IdentityAndAccessManagement

PlatformHealthManagement

CommunicationManagement

AUTOSAR\_SWS\_Cryptography

IdentityAndAccessManagement

DetectionSystemManager

AUTOSAR\_SWS\_AdaptiveIntrusion-

AUTOSAR\_RS\_SecurityManagement

CommunicationManagement

Long Name File Name Life cycle changes

AUTOSAR\_TPS\_

AUTOSAR\_EXP\_

AUTOSAR\_RS\_

AUTOSAR\_RS\_ ExecutionManagement

AUTOSAR\_RS\_

AUTOSAR\_RS\_ OperatingSystemInterface

AUTOSAR\_RS\_

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ ExecutionManagement

AUTOSAR\_SWS\_

AUTOSAR\_SWS\_ OperatingSystemInterface

AUTOSAR\_SWS\_ PlatformHealthManagement

AUTOSAR\_SWS\_ TimeSynchronization

AUTOSAR\_RS\_

AUTOSAR\_RS\_

AutomatedDrivingInterfaces

UpdateAndConfigManagement 5

25 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

AUTOSAR\_SWS\_REST

Explanation of ara::com API AUTOSAR\_EXP\_ARAComAPI

Requirements on Cryptography AUTOSAR\_RS\_Cryptography

Requirements on Persistency AUTOSAR\_RS\_Persistency

Specification of Diagnostics AUTOSAR\_SWS\_Diagnostics

Specification of Log and Trace AUTOSAR\_SWS\_LogAndTrace

Specification of Persistency AUTOSAR\_SWS\_Persistency

Specification of the Adaptive Core AUTOSAR\_SWS\_AdaptiveCore

Explanation of Sensor Interfaces AUTOSAR\_EXP\_SensorInterfaces Requirements of State Management AUTOSAR\_RS\_StateManagement

Specification of Timing Extension for

Explanation of IPsec Implementation

Requirements on Identity and Access

Requirements on Operating System

Requirements on Platform Health Management for Adaptive Platform

Specification of Communication

Specification of Cryptography for

Specification of Identity and Access

Specification of Intrusion Detection System Manager for Adaptive Platform

Specification of Operating System

Specification of Platform Health Management for Adaptive Platform

Specification of Time Synchronization

Requirements on Automated Driving

Requirements on Update and Configuration Management

Specification of RESTful communication

for Adaptive Platform

**Adaptive Services**

Interfaces

Requirements on Security Management for Adaptive Platform

Specification of Execution

Requirements on Communication

Requirements on Execution

Adaptive Platform

Guidelines

Management

Management

Management

Management

Management

Management

Interface

Adaptive Platform

Interface

**Adaptive Foundation**

4

Long Name File Name Life cycle changes

AUTOSAR\_SWS\_

UpdateAndConfigManagement

**Table 3.1: Specification Overview**

26 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Sensor Interfaces AUTOSAR\_SWS\_SensorInterfaces Initial release

Specification of State Management AUTOSAR\_SWS\_StateManagement

NetworkManagement

Specification of Network Management AUTOSAR\_SWS\_

Specification of Update and Configuration Management

Type

<span id="page-26-0"></span>**4 Remarks to known technical deficiencies**

reference will bring you to the respective document:

tents.

Document UID

code:

• **Local Buffer Overruns**

described in chapter E2EForMethodsLimitations.

serialization principle described in [\[3\]](#page-4-2) and [\[4\]](#page-4-3) apply:

• **Optional method arguments**

The technical deficiencies per specification are - if applicable - mentioned inside the respective specification in a chapter "Known Limitations" located after the table of con-

The following technical deficiencies are to be mentioned, where clicking on the section

Long Name Document

**Table 4.1: Overview of known technical deficiencies**

<span id="page-26-1"></span>**4.1 Specification of Communication Management (UID 717, SWS)**

The current version of this document is missing some functionality which is not standardized and specified within the *SWS Communication Management* document but described in *Explanation of ara::com API* [\[1\]](#page-4-0) and implemented in the demonstrator

Currently it is not specified what happens if local buffers are full because the

application accesses data slower than they are received over the network.

The general limitations regarding E2E protection and the detectable failure modes are described in [\[2\]](#page-4-1). Additional, platform specific limitations regarding E2E protection are

The following limitations regarding optionality introduced with the Tag-Length-Value

27 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

The Specification does not support the existence of optional method arguments.

 Specification of Communication Management SWS [4.1](#page-26-1) Specification of Execution Management SWS [4.2](#page-27-0) Specification of Diagnostics SWS [4.3](#page-27-1) Specification of Platform Health Management for Adaptive Platform SWS [4.4](#page-29-0) Specification of Persistency SWS [4.5](#page-29-1) Specification of Cryptography for Adaptive Platform SWS [4.6](#page-29-2) Specification of Update and Configuration Management SWS [4.7](#page-30-0) Specification of Network Management SWS [4.8](#page-31-0) Specification of Identity and Access Management SWS [4.9](#page-31-1) Specification of the Adaptive Core SWS [4.10](#page-31-2)

AUTOSAR AP R20-11

Section Reference

<span id="page-27-0"></span>**4.2 Specification of Execution Management (UID 721, SWS)**

be expanded with more properties and formal requirements in the next release.

in this release:

be specified in later release.

leases of the AUTOSAR Adaptive Platform.

inclusion in a future release of this document.

are not specified in detail.

• *DoIP edge node* is not supported by the DM.

**–** 0x24 ReadScalingDataByIdentifier

**–** 0x2F InputOutputControlByIdentifier

**–** 0x23 ReadMemoryByAddress

**–** 0x38 RequestFileTransfer

**–** 0x3D WriteMemoryByAddress

<span id="page-27-1"></span>**4.3 Specification of Diagnostics (UID 723, SWS)**

• Only scheduler type 1 from [\[7\]](#page-4-6) is supported for service 0x2A

• The following UDS services are not implemented by the DM:

The following functionality is mentioned within this document but is not fully specified

Section 7.7 Resource Limitation and Section 7.8 Fault Tolerance of [\[5\]](#page-4-4) – these sections have been expanded in this release but are not complete. In particular the contents will

Section 7.6.4 describes synchronization requirements for redundant deterministic execution that were required but not elaborated in 7.6.2. The interface of using a communication API other than ara::com is not in the scope of the specification. We focus on the single domain synchronization for the current release, i.e. the redundant deterministic execution is in the same OS or ECU. The models and configuration for deterministic synchronization and the details of interaction with Software Lockstep will

Section 6.1 details requirements from Execution Management Requirement Specification [\[6\]](#page-4-5) that are not elaborated within this specification. The presence of these requirements in this document ensures that the requirement tracing is complete and also provides an indication of how Execution Management will evolve in future re-

The functionality described above is subject to modification and will be considered for

• Subfunction 'defineByMemoryAddress' for service 0x2C is not supported

• OBD ISO 15031 and WWH OBD ISO 27145 is not supported by the DM.

• *Software Cluster*/*Diagnostic Server instances* are supported by DM interfaces but

28 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**–** 0x83 AccessTimingParameter

**–** 0x87 LinkControl

unless explicitly stated.

DTCNumber)

not support the UDS service

Mask)

Mask)

ported:

**–** 0x84 SecuredDataTransmission

DM does not support the UDS service

• Sub-functions of UDS services are implemented according to ISO 14229-1[\[8\]](#page-4-7)

• The UDS mirror event memory is not supported by the DM. As a result of this, the

**–** 0x19 with subfunction 0x0F (reportMirrorMemoryDTCByStatusMask)

**–** 0x19 with subfunction 0x10 (reportMirrorMemoryDTCExtDataRecordBy-

**–** 0x19 with subfunction 0x11 (reportNumberOfMirrorMemoryDTCByStatus-

**–** 0x19 with subfunction 0x12 (reportNumberOfEmissionsOBDDTCByStatus-

• The OBD/WWH OBD is not supported by the DM. As a result of this, the DM does

**–** 0x19 with subfunction 0x05 (reportDTCStoredDataByRecordNumber)

**–** 0x19 with subfunction 0x13 (reportEmissionsOBDDTCByStatusMask)

**–** 0x19 with subfunction 0x55 (reportWWHOBDDTCWithPermanentStatus)

• The following general UDS services of ReadDTCInformation are not sup-

**–** 0x19 with subfunction 0x42 (reportWWHOBDDTCByMaskRecord)

**–** 0x19 with subfunction 0x03 (reportDTCSnapshotIdentification)

**–** 0x19 with subfunction 0x08 (reportDTCBySeverityMaskRecord)

**–** 0x19 with subfunction 0x09 (reportSeverityInformationOfDTC)

**–** 0x19 with subfunction 0x0D (reportMostRecentTestFailedDTC)

**–** 0x19 with subfunction 0x0E (reportMostRecentConfirmedDTC)

**–** 0x19 with subfunction 0x15 (reportDTCWithPermanentStatus)

**–** 0x19 with subfunction 0x16 (reportDTCExtDataRecordByRecordNumber)

• Event Memory: Variant handling at runtime for events/DTCs is not supported.

29 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

**–** 0x19 with subfunction 0x0B (reportFirstTestFailedDTC)

**–** 0x19 with subfunction 0x0C (reportFirstConfirmedDTC)

• Event Memory: Details for combined events are not specified.

Autosar.

**SWS**

sion of Crypto API specification:

• **Asynchronous interfaces**

**Platform (UID 851, SWS)**

currently not supported in this document release.

is not fully supported in this document release.

<span id="page-29-1"></span>**4.5 Specification of Persistency (UID 858, SWS)**

• Persistent Storage of failed attempts to change security level: After each increment of the attempt counter, it shall be persisted to survive accidental or intended resets. Here the option to select the persistent storage is mandatory in Adaptive

<span id="page-29-0"></span>**4.4 Specification of Platform Health Management for Adaptive**

• Daisy chaining (i.e. forwarding Supervision Status, Checkpoint or Health Channel information to an entity external to PHM or another PHM instance) is

• Platform Health Management configuration related to Supervision Modes

• An API to inform Supervised Entities about the Supervision states is available only in polling mode. No API using notification mode is available in this release.

Although a Key-Value Storage and File Storage can be configured as writeonly, the current API always allows read access. Read access is even possible when a file has been opened with ara::per::FileStorage::OpenFileWriteOnly.

<span id="page-29-2"></span>**4.6 Specification of Cryptography for Adaptive Platform (UID 883,**

The following functional domains and descriptions are still missing in the current ver-

• **Full X.509 certificate support incl. OCSP and OCSP stabling**

Currently there is only a synchronous API specification and asynchronous behavior (if required) should be implemented on the consumer application level. It can be done via utilization of dedicated execution threads for long-time operations.

CryptoAPI doesn't provide complete specification of the X.509 certificates management on the client (ECU) side yet. Current version of Crypto API specifies only minimal subset of interfaces responsible for basic X.509 functionality and related on utilization of cryptographic algorithms. Current API supports extraction and

30 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Interface with the Diagnostic Manager is not specified in this release.

parsing of only basic attributes of X.509 certificates and certification requests. An extension of the API specification by additional interfaces dedicated for complete support of X.509 extensions is planned for the next release of this specification. **Note:** Generally current specification of the X.509 Provider API is preliminary

Current version of CryptoAPI has minimal support of well-known cryptographic formats encoding/decoding: support of only DER and PEM encoding for X.509 certificates and certificate signing requests is required from any implementation of CryptoAPI. For other cryptographic objects an implementation can support only "raw" formats. Following extension of the CryptoAPI by unified interfaces for encoding/decoding of complex objects to standard formats is planned for the

<span id="page-30-0"></span>**4.7 Specification of Update and Configuration Management (UID**

UCM is not responsible to initiate the update process. UCM realizes a service interface to achieve this operation. The user of this service interface is responsible to verify that the vehicle is in a updatable state before executing a software update procedure on demand. It is also in the responsibility of the user to communicate with other AUTOSAR

The UCM receives a locally available software package for processing. The software package is usually downloaded from the OEM backend. The download of the software packages has to be done by another application, i.e. UCM does not manage the connection to the OEM backend. Prior to triggering their processing, the software packages

The UCM update process is designed to cover updates on use case with single AUTOSAR Adaptive Platform. UCM can update Adaptive Applications, the AUTOSAR Adaptive Platform itself, including all functional clusters and the under-

The UCM is not responsible for enforcing authentication and access control to the provided interfaces. The document currently does not provide any mechanism for the confidentiality protection as well as measures against denial of service attacks. The assumption is that the platform preserves the integrity of parameters exchanged be-

The UCM do not support update of ECUs not supporting ARA::COM or UDS with aligned

31 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Adaptive Platforms or AUTOSAR Classic Platforms within the vehicle.

have to be transferred to UCM by using the provided ara::com interface.

and subject for extensions and changes.

• **Formats of certificate objects**

next release of this specification.

**888, SWS)**

lying OS.

tween UCM and its user.

diagnostic flash sequence support.

<span id="page-31-0"></span>**4.8 Specification of Network Management (UID 898, SWS)**

The Adaptive Network Management does not allow node detection (Repeat Message

The Adaptive Network Management cannot be configured as the master network co-

The Adaptive Network Management does not support coordinated shutdown using the

The Adaptive Network Management does not support passive mode and passive startup. Passive start-up would mean that a node has started (i.e. goes to Normal mode),

Modeling part for mapping the logical networks to the BitVector positions as defined in

Update and access of User Data has been removed as the service interface to Applications has been removed. State Management will control the network request/release and it must be clarified if user data changes/indications shall be done via State Man-

<span id="page-31-1"></span>**4.9 Specification of Identity and Access Management (UID 900,**

• For other Functional Clusters, implementation on Policy Enforcement Points are

• The specification of some data types (Array, Map, Optional, String, StringView, Variant) mentions "supporting constructs", but lacks a precise scope definition of

• The specification of some data types (Map, Vector, String) is lacking a comprehensive definition of memory allocation behavior; it currently only describes it as

• Chapter FunctionalSpecification describes some behavior informally that should

32 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

<span id="page-31-2"></span>**4.10 Specification of the Adaptive Core (UID 903, SWS)**

The Adaptive Network Management currently only supports UdpNM.

State) but only handles incoming requests.

chapter 7.3 is not available in the manifest.

agement or directly by applications.

• Currently limited to ara::com

"implementation-defined".

rather be given as specification items.

envisaged for a future release.

but the network has been woken up by another node.

• A detailed API will be added in a future release

ordinator.

information in CBV.

**SWS)**

this term.

Management, Update and Configuration Management, Cryptography, and Safety • Minor changes in Execution Management, Diagnostics, Persistency, Identity and Access

• Minor changes in the architecture logical view

• removed obsolete signal-based Service Interface • removed obsolete appendix "Used classes in

• minor corrections / clarifications / editorial changes

**–** Traceability to Safety Requirements • Service uniqueness: Offered service with Fully

• Raw Data Streaming requirements set to valid

• Standardized API Error Codes for ara::com API

• Updated E2E Support for methods and events • Updated Raw Data Streaming chapters

• Moved magic numbers for "entry type" field to

• Introduced optional execution context parameter to

Management

and Machine)

Manifest files"

Deployment

functions added • Support of C++ 14 added

Qualified Service ID

• Communication Groups (draft)

Management to specification

• Added unique ErrorDomain identifiers • Added Named Constructor Approach

APIs with an asynchronous callback • Changed kCapabilityEnforcmentError to

PRS\_SOMEIPServiceDiscovery

kGrantEnforcementError

• Editorial Changes

• Reporting of Security Events

• Support for cryptographic Operations • Remodeling of Diagnostic Mapping

**–** Events and methods

<span id="page-32-0"></span>**5 Release history**

<span id="page-32-1"></span>**5.1 Release R20-11**

Name Specification history entry

Explanation of Adaptive Platform Design • Moderate amount of changes in the State

Requirements on Manifest Specification • Added requirements for Raw Data Stream

General Requirements specific to Adaptive Platform • More design guidelines for special member

Specification of Communication Management • Added SecOC Behaviour, API and Freshness Value

5

33 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Manifest • Remodeling of Phm contribution

Requirements on Communication Management • E2E protection

Methodology for Adaptive Platform • editorial changes (consolidated usage of terms ECU

• Clarified Execution Management description

• Clarified Execution Management description

• Update process lifecycle (terminating report

• Added Deterministic Synchronization support

• Incorporated Quality Scope Review Findings • Validated requirements from concept DoIPExtension

• no changes since document is set to obsolete

• Add Instance Specifier to Instance Identifier

• Use new APIs for getting events with SOME/IP.

• Clarified the usage and transferation of "Instance

• Changed role of PHM to a monitor who notifies State Management, thus rework of logic and interfaces. • Integration of Identity and Access Management for

• Moving specification of Health Channel Supervision

• Introduced UDS services 2A & 2C

R20-11 supersedes R19-11

• Add Fire and Forget methods. • Add support for Fields in DDS. • Add Service Versioning.

• Updated known limitations • Minor editorial changes

• Removed the reference to

"AUTOSAR\_RS\_CPP14Guidelines"

from Foundation to Adaptive Platform • Reintroduced Enum for Checkpoints and Health

formulations

Specifier"

PHM

Status

• Remove ara::per usage in ara::com. • Add support for invalid values.

• Removed undefined mention of Unrecoverable State

• Moved time-triggered execution to RS\_ExecutionManagement[2]

semantics

optional)

translation.

• EM-PHM interaction

4

Specification of Execution Management • Further refinement of State Management API and

Specification of Diagnostics • Document quality improvement and fixing bugs

Adaptive Platform Release Overview • Release Life Cycle Status: R20-11 is in Evolution,

Explanation of ara::com API • Replaced term "(Un)Checked Exception" by proper

5

34 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Name Specification history entry

Specification of Operating System Interface • Uptrace update

Guidelines for the use of the C++14 language in critical and

Demonstrator Design of Functional Cluster Communication

Demonstrator Design of Functional Cluster Execution

Specification of Platform Health Management for Adaptive

safety-related systems

Management

Management

Platform

Requirements on Execution Management • Added: RS\_EM\_00150

Demonstrator Design of Functional Cluster Diagnostics • No content changes

Requirements on Operating System Interface • Uptrace to RS\_Safety[1] document

• Added RS\_PHM\_09255, RS\_PHM\_09257, RS\_PHM\_09240, RS\_PHM\_09241 (moved from

messages to Chapter 7.3 Log Messages • Introduced Logger::WithLevel() API, to log messages and pass the LogLevel as an API

• Refactoring and editorial changes

• Adapted to common document structure

improved error handling and symmetry of other APIs

• Full support for encryption and redundancy by

• Added information to application about safety

• Improved installation/update and redundancy

• Introduced storage location identification through

• Added up-traces to RS Safety

• Added requirement history

hashes using Crypto API

ara::per::ifc::Deinitialize

ara::core::InstanceSpecifier

• Refactoring and editorial changes

• Harmomized with CP and RS Documents • Document adapted to new template • Terminology clarification and cleanup

• Reworded PEE requirement [RS\_SEC\_05019] • Added chapter "Conventions" and "Acronyms" • Minor editorial changes to comply with AUTOSAR

• Update of Crypto API according to WG-SEC

ara::core::Initialize

RS template

standard

feedback

• Fix spelling in [RS\_SEC\_05012]

• Introduced mechanisms for handling CppImplementationDataTypes

related problems

• Removed RS\_PHM\_00110 • Cleanup of requirement trace

4

Specification of Log and Trace • Introduced Non-modeled messages and Modeled

Requirements on Persistency • Added support for file meta-data

Specification of Persistency • Replaced POSIX based file access API and

Demonstrator Design of Functional Cluster Persistency • Introduced ara::per::ifc::Initialize and

Demonstrator Design of Functional Cluster Log and Trace • Removed InitLogging() and implemented usage of

Functional Cluster Shortnames • Renaming of Core Types to Adaptive Core

Specification of Time Synchronization for Adaptive Platform • TSYNC API redesign and requirments updates

Specification of Cryptography for Adaptive Platform • Rewrote the document to align with AUTOSAR

5

35 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Specification of Platform Types for Adaptive Platform • editorial changes Specification of RESTful communication • No functional changes

Requirements on Security Management for Adaptive

Platform

FO)

parameter

Name Specification history entry

Requirements on Platform Health Management for Adaptive

Platform

4

Requirements on Update and Configuration Management • Added traceability to RS SAFETY document Specification of Update and Configuration Management • Classic Plaftorm update specification for UCM

System Tests of Adaptive Platform • Added test cases for CM, REST, EMO, DIAG, PER,

Explanation of Safety Overview • moved functional and technical safety requirements

Specification of Network Management • Several quality improvments

Requirements on Identity and Access Management • Capability renamed to Intent

Specification of Identity and Access Management • Introduced policy enforcement in Adaptive

5

36 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Requirements on Cryptography • Removed: [RS\_CRYPTO\_02406]

• No content changes

• Refactored UCM Master API

• Updated: [RS\_CRYPTO\_02201]

Configuration in the test cases • Updated limitations for CRYPTO

IAM, UCM and CRYPTO

AUTOSAR glossary

to RS\_Safety • editorial changes

Adaptive Platform

NetworkStateType

Applications

capabilities

purposes

processes

• Reworked document structure

• correction of typos and layout • updated abbreviation table

• Simplified UCM Master State Machine • Detailed campaign history information

• Added cross reference links to corresponding Test

• Partial implementation of vehicle package manager • Migrated shared code of UCM and VPM into library

• update of identified safety artifacts in AUTOSAR

• Changed NetworkState DataType from bool to

• Changes in architecture regarding process separation reflected in document

• Added IAM for Platform Health Management

• Usage of the execution manager to identify

• Rework of the Access Manager and removal of

• Introduction of separate grant for demonstrational

• Removed acronyms which are already part of

• Improved state machine implementation

Master

Name Specification history entry

Design guidelines for using parallel processing technologies

Demonstrator Design of Functional Cluster Update and

Demonstrator Design of Functional Identity and Acess

Management

Configuration Management

on Adaptive Platform

• Add specification about reserved symbol prefixes

• Add section about async signal safety of ARA APIs • Extend error domain scope with vendor-defined

• Add specifications about defining own error domains • Various extensions and fixes to the C++ data types

• Add specification of class SteadyClock

• Incorporate contents of SWS\_General • Rename document into "Adaptive Core"

• Known Limitations chapter clean-up

• Introduced Diagnostic Reset based on

• Interface towards adaptive Diagnostics updated

• Interface towards Platform Health Management

• Error reactions for supervised entity failures moved

• Introduced PowerModes based on Communication

• RequestState and ReleaseRequest interface

• Implementation of APIs for Recovery and Health Channel to SM has been introduced

• Health Monitoring (i.e. Chapter 7) from ASWS\_HM

Core" and some minor changes in the chapter • Moderate changes in the State Management

• Changed Document Status from Final to published

• Minor changes in the Persistency Chapter

• Implementation of PHM Daemon

is moved to SWS\_PHM

Management updated

Communication Groups

to State Management

updated

Groups

removed

chapter

• Initial release

4

Abortion"

error domains

Specification of the Adaptive Core • Add specifications about "Explicit Operation

Specification of State Management • Interface towards Update And Configuration

Explanation of Sensor Interfaces • Updated optional elements supporting in section 5.3

Guidelines for using Adaptive Platform interfaces • The name of the chapter "Core Types" to "Adaptive

5

37 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

Name Specification history entry

Demonstrator Design of Functional Cluster RESTful • No content changes

Requirements of State Management • No content changes Requirements on Automated Driving Interfaces • Initial release Specification of Sensor Interfaces • Initial release

Explanation of IPsec Implementation Guidelines • No content changes

Specification of Timing Extension for Adaptive Platform • Initial release

Explanation of Adaptive Platform Software Architecture • Initial release

Demonstrator Design of Functional Cluster Time

Demonstrator Design of Functional Platform Health

Specification of Intrusion Detection System Manager for

Synchronization

Management

Adaptive Platform

4

**Table 5.1: Release History**

38 of 38 Document ID 782: AUTOSAR\_TR\_AdaptivePlatformReleaseOverview

• Initial release

Name Specification history entry

Explanation of Adaptive Platform Software Architectural

Decisions